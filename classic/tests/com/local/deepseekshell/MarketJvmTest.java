package com.local.deepseekshell;

import com.sun.net.httpserver.HttpServer;
import java.net.HttpCookie;
import java.net.InetSocketAddress;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.concurrent.atomic.AtomicInteger;
import org.json.JSONArray;
import org.json.JSONObject;

/** Real local HTTP fixtures: no production accounts, uploads or telemetry writes. */
public final class MarketJvmTest {
  static void check(boolean condition, String message) {
    if (!condition) throw new AssertionError(message);
  }

  public static void main(String[] args) throws Exception {
    data();
    http();
    challenge();
    cookies();
    refreshGate();
    verification();
    phpInterop();
    System.out.println(
        "market: normalization, durable merge policy, context separation, HTTP envelope, cookies,"
            + " CSRF, 422, 429 and ALTCHA passed");
  }

  static void phpInterop() throws Exception {
    String php=System.getProperty("shell.php"), script=System.getProperty("shell.php.verifier");
    if(php==null || script==null) return;
    Process issue=new ProcessBuilder(php,script,"--issue").start();
    String challenge=MarketApi.read(issue.getInputStream(),32768);
    int issueExit=issue.waitFor();String issueError=MarketApi.read(issue.getErrorStream(),32768);
    check(issueExit==0,"PHP fixture challenge generation (exit="+issueExit+"): "+issueError);
    String proof=MarketChallenge.solve(new JSONObject(challenge));
    Process verify=new ProcessBuilder(php,script,"--verify-stdin").start();
    try(java.io.OutputStream input=verify.getOutputStream()) { input.write(proof.getBytes("UTF-8")); }
    String result=MarketApi.read(verify.getInputStream(),32768);
    check(verify.waitFor()==0 && result.contains("passed"),"Java proof must pass real PHP verifier and reject replay");
    System.out.println(result.trim());
  }

  static void refreshGate() {
    MarketRefreshGate gate = new MarketRefreshGate();
    check(!gate.begin(100, true), "loading blocks manual refresh");
    check(gate.begin(100, false), "first refresh allowed");
    int requests = 1;
    for (int i = 0; i < 20; i++) if (gate.begin(100 + i, false)) requests++;
    check(requests == 1, "rapid taps submit one refresh");
    check(gate.remaining(5099) == 1, "five second boundary");
    check(gate.begin(5100, false), "cooldown ends without automatic network requests");
    gate.rateLimited(5200, 30);
    gate.rateLimited(5200, 1);
    check(!gate.begin(35199, false), "shorter Retry-After must not shorten cooldown");
    check(gate.begin(35200, false), "server cooldown respected");
  }

  static void verification() {
    MarketVerification proof = new MarketVerification();
    int old = proof.begin(), current = proof.begin();
    check(!proof.complete(old, "stale", 100000), "old challenge cannot update current form");
    check(proof.solving(), "stale result does not unlock submit");
    check(proof.complete(current, "fixture", 100000), "current challenge accepted");
    check(proof.ready(84999) && !proof.ready(85000), "expiry safety margin");
    check(proof.take(85000).isEmpty(), "expired proof is not submitted");
    check(proof.take(1000).equals("fixture") && proof.take(1000).isEmpty(), "one proof per submit");
    current = proof.begin();
    check(!proof.fail(old) && proof.fail(current) && !proof.ready(0), "fail clears only current proof");
  }

  static void cookies() {
    MarketCookies jar = new MarketCookies();
    jar.accept(
        "https://shell.nixer.top/market/api/v1/auth/me",
        java.util.Arrays.asList(
            "mk_sess=fixture; Path=/market/; Secure; HttpOnly", "aux=1; Path=/market/; Secure"));
    check(
        jar.cookies("https://shell.nixer.top/market/api/v1/auth/me").contains("mk_sess=fixture"),
        "native cookies follow market path");
    check(
        !jar.cookies("https://shell.nixer.top/api/v1/update/check").contains("mk_sess"),
        "market cookies must not leak to update API");
    check(
        !jar.cookies("http://shell.nixer.top/market/").contains("mk_sess"),
        "secure cookies must not leak over HTTP");
    check(!jar.cookies("https://example.invalid/market/").contains("mk_sess"), "host isolation");
    jar.forget();
    check(
        jar.cookies("https://shell.nixer.top/market/").isEmpty(),
        "logout removes only dedicated market jar");
  }

  static void data() throws Exception {
    JSONObject item =
        PersonaData.normalize(
            new JSONObject()
                .put("id", "TVVKYX")
                .put("name", "示例人设")
                .put("prompt", "角色背景")
                .put("version", "1.0")
                .put("worldview", "背景介绍"));
    check(item.optString("title").equals("示例人设"), "name/title mapping");
    JSONArray old = new JSONArray();
    for (int i = 0; i < 60; i++)
      old.put(new JSONObject().put("id", "old-" + i).put("prompt", "keep"));
    JSONArray next = PersonaData.upsert(old, item);
    check(next.length() == 61, "must not evict personas over 50");
    next = PersonaData.upsert(next, item);
    check(next.length() == 61, "duplicate imports must replace, not append");
    check(PersonaData.remove(next, "TVVKYX").length() == 60, "remove only the specified persona");
    JSONObject base =
        new JSONObject()
            .put("content", "普通提示词")
            .put("source", "server")
            .put("deliveryId", "server-uuid");
    JSONObject result = PersonaData.compose(base, item);
    check(
        result.optString("content").contains("普通提示词")
            && result.optString("content").contains("角色背景"),
        "merge must retain base prompt");
    check(
        base.optString("source").equals("server") && result.optString("source").equals("market"),
        "must not mutate base settings");
    check(
        !result.has("deliveryId") && result.optString("revision").matches("[a-f0-9]{64}"),
        "market identity must not become server delivery UUID");
    check(PersonaData.compose(base, null) == base, "empty persona preserves base prompt");
    boolean rejected = false;
    try {
      PersonaData.normalize(new JSONObject().put("id", "../../").put("prompt", "x"));
    } catch (IllegalArgumentException e) {
      rejected = true;
    }
    check(rejected, "path traversal PID must be rejected");
    rejected = false;
    try {
      PersonaData.normalize(new JSONObject().put("id", "TVVKYX").put("prompt", " "));
    } catch (IllegalArgumentException e) {
      rejected = true;
    }
    check(rejected, "empty download must not be saved");
  }

  static void http() throws Exception {
    HttpServer server = HttpServer.create(new InetSocketAddress("127.0.0.1", 0), 0);
    AtomicInteger csrf = new AtomicInteger(),
        write = new AtomicInteger(),
        invalid = new AtomicInteger(),
        limited = new AtomicInteger();
    server.createContext(
        "/market/",
        exchange -> {
          String path = exchange.getRequestURI().getPath();
          int status = 200;
          String response;
          if (path.endsWith("/auth/csrf")) {
            int n = csrf.incrementAndGet();
            exchange
                .getResponseHeaders()
                .add("Set-Cookie", "mk_sess=fixture; Path=/market/; HttpOnly");
            exchange.getResponseHeaders().add("Set-Cookie", "aux=1; Path=/market/");
            response = "{\"ok\":true,\"data\":{\"csrf\":\"token" + n + "\"}}";
          } else if (path.endsWith("/test-write")) {
            write.incrementAndGet();
            String token = exchange.getRequestHeaders().getFirst("X-CSRF-Token");
            if (!"token2".equals(token)) {
              status = 403;
              response = "{\"ok\":false,\"error\":{\"code\":\"csrf\",\"message\":\"expired\"}}";
            } else {
              check(
                  exchange.getRequestHeaders().getFirst("Cookie").contains("mk_sess=fixture"),
                  "cookie must be returned to market path");
              response = "{\"ok\":true,\"data\":{\"saved\":true}}";
            }
          } else if (path.endsWith("/invalid")) {
            invalid.incrementAndGet();
            status = 422;
            response = "{\"ok\":false,\"error\":{\"code\":\"validation\",\"message\":\"参数错误\"}}";
          } else if (path.endsWith("/limited")) {
            limited.incrementAndGet();
            status = 429;
            exchange.getResponseHeaders().add("Retry-After", "5");
            response = "{\"ok\":false,\"error\":{\"code\":\"rate_limited\",\"message\":\"稍后重试\"}}";
          } else if (path.endsWith("/broken")) {
            response = "<html>error</html>";
          } else if (path.endsWith("/redirect")) {
            status = 302;
            exchange.getResponseHeaders().add("Location", "https://example.invalid/");
            response = "";
          } else {
            response = "{\"ok\":true,\"data\":{\"items\":[],\"page\":2,\"hasNext\":true}}";
          }
          byte[] bytes = response.getBytes("UTF-8");
          exchange.getResponseHeaders().set("Content-Type", "application/json");
          exchange.sendResponseHeaders(status, bytes.length);
          exchange.getResponseBody().write(bytes);
          exchange.close();
        });
    server.start();
    LinkedHashMap<String, String> jar = new LinkedHashMap<>();
    MarketApi.Session session =
        new MarketApi.Session() {
          public String cookies(String url) {
            StringBuilder out = new StringBuilder();
            for (String key : jar.keySet())
              out.append(key).append('=').append(jar.get(key)).append("; ");
            return out.toString();
          }

          public void accept(String url, List<String> values) {
            for (String value : values)
              for (HttpCookie cookie : HttpCookie.parse(value))
                jar.put(cookie.getName(), cookie.getValue());
          }
        };
    try {
      MarketApi api =
          new MarketApi("http://127.0.0.1:" + server.getAddress().getPort(), session, null);
      check(api.personas("中文 & tag", "latest", 2).optInt("page") == 2, "page/envelope parsing");
      check(
          api.post(MarketApi.ROOT + "/test-write", new JSONObject()).optBoolean("saved"),
          "CSRF refresh must recover once");
      check(
          write.get() == 2 && csrf.get() == 2 && jar.size() == 2,
          "all Set-Cookie headers and one CSRF refresh");
      try {
        api.post(MarketApi.ROOT + "/invalid", new JSONObject());
        throw new AssertionError("422 accepted");
      } catch (MarketApi.Failure e) {
        check(
            e.status == 422 && e.code.equals("validation") && e.getMessage().equals("参数错误"),
            "structured 422");
      }
      check(invalid.get() == 1, "must not retry malformed writes");
      try {
        api.get(MarketApi.ROOT + "/broken");
        throw new AssertionError("HTML accepted");
      } catch (MarketApi.Failure e) {
        check(e.code.equals("invalid_response"), "non JSON response");
      }
      try {
        api.get(MarketApi.ROOT + "/redirect");
        throw new AssertionError("redirect followed");
      } catch (MarketApi.Failure e) {
        check(e.status == 302, "must not leak cookies to redirect host");
      }
      try {
        api.get(MarketApi.ROOT + "/limited");
        throw new AssertionError("429 accepted");
      } catch (MarketApi.Failure e) {
        check(e.retryAfter == 5, "Retry-After");
      }
      try {
        api.get(MarketApi.ROOT + "/limited");
        throw new AssertionError("cooldown ignored");
      } catch (MarketApi.Failure e) {
        check(limited.get() == 1, "cooldown must prevent extra request");
      }
    } finally {
      server.stop(0);
    }
  }

  static void challenge() throws Exception {
    JSONObject p =
        new JSONObject()
            .put("algorithm", "SHA-256")
            .put("cost", 1)
            .put("nonce", "0011223344556677")
            .put("salt", "aabbccddeeff0011")
            .put("keyPrefix", "00")
            .put("keyLength", 32)
            .put("expiresAt", System.currentTimeMillis() / 1000 + 60);
    JSONObject proof =
        new JSONObject(
            MarketChallenge.solve(
                new JSONObject().put("parameters", p).put("signature", "fixture-signature")));
    check(
        proof.getJSONObject("solution").getString("derivedKey").startsWith("00"),
        "proof-of-work prefix");
    check(
        proof.getJSONObject("challenge").getString("signature").equals("fixture-signature"),
        "server signature must be preserved");
  }
}
