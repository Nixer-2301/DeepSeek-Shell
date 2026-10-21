package com.local.deepseekshell;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import org.json.JSONObject;

/** The market JSON contract. No Android UI, credentials in errors, or implicit write retries. */
public final class MarketApi {
  public static final String ORIGIN = "https://shell.nixer.top";
  public static final String ROOT = "/market/api/v1";

  public interface Session {
    String cookies(String url);

    void accept(String url, List<String> values);
  }

  public interface Trace {
    void event(String method, String path, int status, String code);
  }

  public static final class Failure extends Exception {
    public final int status;
    public final String code;
    public final int retryAfter;

    Failure(int status, String code, String message, int seconds) {
      super(message);
      this.status = status;
      this.code = code;
      this.retryAfter = seconds;
    }
  }

  private final String origin;
  private final Session session;
  private final Trace trace;
  private String csrf = "";
  private long blockedUntil;

  public MarketApi(Session session, Trace trace) {
    this(ORIGIN, session, trace);
  }

  /** Package-private origin override for isolated JVM HTTP fixtures only. */
  MarketApi(String origin, Session session, Trace trace) {
    this.origin = origin;
    this.session = session;
    this.trace = trace;
  }

  public synchronized JSONObject get(String path) throws Exception {
    return request("GET", path, null, false);
  }

  public synchronized JSONObject post(String path, JSONObject body) throws Exception {
    if (csrf.isEmpty()) csrf = get(ROOT + "/auth/csrf").optString("csrf");
    if (csrf.isEmpty()) throw new Failure(403, "csrf", "无法获取账号验证信息，请稍后重试", 0);
    try {
      return request("POST", path, body, true);
    } catch (Failure error) {
      // A rejected CSRF request did not execute a write. Refresh once, never retry 422/429/IO.
      if (error.status != 403 || !"csrf".equals(error.code)) throw error;
      csrf = get(ROOT + "/auth/csrf").optString("csrf");
      if (csrf.isEmpty()) throw error;
      return request("POST", path, body, true);
    }
  }

  public JSONObject personas(String query, String sort, int page) throws Exception {
    if (!sort.equals("latest") && !sort.equals("popular") && !sort.equals("imports"))
      sort = "latest";
    return get(
        ROOT
            + "/market/personas?q="
            + URLEncoder.encode(query, "UTF-8")
            + "&sort="
            + sort
            + "&page="
            + Math.max(1, page)
            + "&pageSize=20");
  }

  public static String personaPath(String id) {
    String pid = id == null ? "" : id.trim().toUpperCase(Locale.ROOT);
    if (!pid.matches("[A-HJKMNP-Z2-9]{4,10}")) throw new IllegalArgumentException("人设编号无效");
    return ROOT + "/market/personas/" + pid;
  }

  private JSONObject request(String method, String path, JSONObject body, boolean writing)
      throws Exception {
    if (!path.startsWith("/market/")
        || path.contains("..")
        || path.contains("\\")
        || path.contains("\r")
        || path.contains("\n")) throw new IllegalArgumentException("无效的市场接口路径");
    long remaining = blockedUntil - System.currentTimeMillis();
    if (remaining > 0)
      throw new Failure(429, "rate_limited", "请求过于频繁，请稍后重试", (int) ((remaining + 999) / 1000));
    String url = origin + path;
    HttpURLConnection connection = (HttpURLConnection) new URL(url).openConnection();
    connection.setInstanceFollowRedirects(false);
    connection.setRequestMethod(method);
    connection.setConnectTimeout(12000);
    connection.setReadTimeout(20000);
    connection.setRequestProperty("Accept", "application/json");
    connection.setRequestProperty("User-Agent", "DeepSeek-Shell-Free/1.2.0-dev-1");
    String cookies = session.cookies(url);
    if (cookies != null && !cookies.isEmpty()) connection.setRequestProperty("Cookie", cookies);
    if (writing) connection.setRequestProperty("X-CSRF-Token", csrf);
    int status = 0;
    String code = "network";
    try {
      if (body != null) {
        byte[] bytes = body.toString().getBytes("UTF-8");
        connection.setDoOutput(true);
        connection.setRequestProperty("Content-Type", "application/json; charset=utf-8");
        connection.setFixedLengthStreamingMode(bytes.length);
        try (OutputStream out = connection.getOutputStream()) {
          out.write(bytes);
        }
      }
      status = connection.getResponseCode();
      for (Map.Entry<String, List<String>> header : connection.getHeaderFields().entrySet()) {
        if (header.getKey() != null && header.getKey().equalsIgnoreCase("Set-Cookie"))
          session.accept(url, header.getValue());
      }
      int wait = parseRetryAfter(connection.getHeaderField("Retry-After"));
      if (status == 429) blockedUntil = System.currentTimeMillis() + Math.max(1, wait) * 1000L;
      if (status >= 300 && status < 400)
        throw new Failure(status, "redirect", "市场接口地址发生变化，请更新客户端", 0);
      String raw;
      try (InputStream in =
          status >= 400 ? connection.getErrorStream() : connection.getInputStream()) {
        raw = read(in, 2 * 1024 * 1024);
      }
      JSONObject envelope;
      try {
        envelope = new JSONObject(raw);
      } catch (Exception invalid) {
        throw new Failure(status, "invalid_response", "市场返回了无法识别的响应（HTTP " + status + "）", wait);
      }
      if (status >= 400 || !envelope.optBoolean("ok", false)) {
        JSONObject error = envelope.optJSONObject("error");
        code = error == null ? "http" : error.optString("code", "http");
        String message =
            error == null ? "市场请求失败（HTTP " + status + "）" : error.optString("message", "请求失败");
        if (status == 401) csrf = "";
        throw new Failure(status, code, message, wait);
      }
      JSONObject data = envelope.optJSONObject("data");
      if (data == null) throw new Failure(status, "invalid_response", "市场响应缺少 data 字段", 0);
      if (data.has("csrf")) csrf = data.optString("csrf");
      code = "ok";
      return data;
    } catch (Failure error) {
      code = error.code;
      throw error;
    } finally {
      connection.disconnect();
      // Only route and status, never query, body, Cookie, email or prompt.
      if (trace != null) trace.event(method, path.split("\\?", 2)[0], status, code);
    }
  }

  static int parseRetryAfter(String text) {
    try {
      return Math.min(86400, Math.max(0, Integer.parseInt(text)));
    } catch (Exception ignored) {
      return 0;
    }
  }

  static String read(InputStream in, int maximum) throws Exception {
    if (in == null) return "";
    ByteArrayOutputStream out = new ByteArrayOutputStream();
    byte[] buffer = new byte[8192];
    int n;
    while ((n = in.read(buffer)) != -1) {
      if (out.size() + n > maximum) throw new IllegalArgumentException("市场响应过大，请缩小查询范围");
      out.write(buffer, 0, n);
    }
    return out.toString("UTF-8");
  }
}
