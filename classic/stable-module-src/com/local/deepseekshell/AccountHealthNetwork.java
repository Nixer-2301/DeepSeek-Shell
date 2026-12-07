package com.local.deepseekshell;

import android.icu.util.TimeZone;
import android.os.SystemClock;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.net.InetAddress;
import java.net.URI;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.Locale;
import javax.net.ssl.HttpsURLConnection;
import org.json.JSONObject;

final class AccountHealthNetwork {
    private static final String IP_QUERY = "https://api.ipquery.io/?format=json";
    private static final String DEEPSEEK = "https://chat.deepseek.com/";

    private AccountHealthNetwork() {}

    static final class Result {
        final String ip, country, zone, note;
        final int quality;

        Result(String ip, String country, String zone, int quality, String note) {
            this.ip = ip;
            this.country = country;
            this.zone = zone;
            this.quality = quality;
            this.note = note;
        }

        String key(String account) throws Exception {
            byte[] digest = MessageDigest.getInstance("SHA-256")
                    .digest((account + ":" + ip).getBytes(StandardCharsets.UTF_8));
            return android.util.Base64.encodeToString(digest, android.util.Base64.NO_WRAP);
        }

        boolean mismatch(Locale app, Locale system, String deviceZone) {
            if ("CN".equals(country) || country.equals(app.getCountry()) || country.equals(system.getCountry())
                    || deviceZone.equals(zone)) return false;
            try { return !country.equals(TimeZone.getRegion(deviceZone)); }
            catch (IllegalArgumentException ignored) { return true; }
        }
    }

    static Result check(Locale app, Locale system, String deviceZone) {
        return classify(request(), app, system, deviceZone);
    }

    static Result classify(JSONObject info, Locale app, Locale system, String deviceZone) {
        String address = ip(info);
        if (address.isEmpty()) return unavailable("IPQuery 未返回可验证的公网出口");
        JSONObject location = info.optJSONObject("location"), risk = info.optJSONObject("risk");
        String country = location == null ? "" : location.optString("country_code");
        if (!country.matches("[A-Z]{2}")) return unavailable("IPQuery 未返回可验证的地区");
        Object hostingFlag = risk == null ? null : risk.opt("is_datacenter");
        boolean hosting = Boolean.TRUE.equals(hostingFlag);
        String label = "IPQuery 出口 " + country + " · "
                + (hosting ? "机房" : Boolean.FALSE.equals(hostingFlag) ? "未标记为机房" : "类型未知");
        Result route = new Result(address, country, location.optString("timezone"), hosting ? 5 : 0, label);
        return route.mismatch(app, system, deviceZone) ? route
                : new Result(address, country, route.zone, 0, label + " · 地区免扣");
    }

    private static Result unavailable(String note) { return new Result("", "", "", 0, note); }

    static int probe() {
        HttpsURLConnection connection = null;
        long started = SystemClock.elapsedRealtime();
        try {
            connection = open(DEEPSEEK);
            connection.setRequestMethod("HEAD");
            connection.setRequestProperty("Cache-Control", "no-cache, no-store");
            int status = connection.getResponseCode();
            return status >= 200 && status < 400
                    ? Math.max(1, (int) (SystemClock.elapsedRealtime() - started)) : -status;
        } catch (Exception ignored) {
            return 0;
        } finally {
            if (connection != null) connection.disconnect();
        }
    }

    private static String region(JSONObject result, String field) {
        String value = result == null ? "" : result.optString(field);
        return value.matches("[A-Z]{2}") ? value : "";
    }

    private static String ip(JSONObject result) {
        String value = result == null ? "" : result.optString("ip");
        if (value.length() > 45) return "";
        if (value.contains(":")) {
            if (!value.matches("[0-9a-fA-F:.]+")) return "";
        } else {
            if (!value.matches("(?:[0-9]{1,3}\\.){3}[0-9]{1,3}")) return "";
            for (String octet : value.split("\\.")) if (Integer.parseInt(octet) > 255) return "";
        }
        try {
            InetAddress address = InetAddress.getByName(value);
            byte[] bytes = address.getAddress();
            if (address.isAnyLocalAddress() || address.isLoopbackAddress() || address.isLinkLocalAddress()
                    || address.isSiteLocalAddress() || address.isMulticastAddress()) return "";
            if (bytes.length == 16 && (bytes[0] & 0xe0) != 0x20) return "";
            int first = bytes[0] & 255, second = bytes[1] & 255;
            if (bytes.length == 4 && (first == 0 || first >= 240 || first == 100 && second >= 64 && second < 128))
                return "";
            return address.getHostAddress();
        } catch (Exception ignored) { return ""; }
    }

    private static HttpsURLConnection open(String endpoint) throws Exception {
        HttpsURLConnection connection = (HttpsURLConnection) new URI(endpoint).toURL().openConnection();
        connection.setInstanceFollowRedirects(false);
        connection.setUseCaches(false);
        connection.setConnectTimeout(3000);
        connection.setReadTimeout(3000);
        return connection;
    }

    private static JSONObject request() {
        HttpsURLConnection connection = null;
        try {
            connection = open(IP_QUERY);
            connection.setRequestProperty("Accept", "application/json");
            if (connection.getResponseCode() != 200) return null;
            try (InputStream input = connection.getInputStream()) {
                ByteArrayOutputStream bytes = new ByteArrayOutputStream();
                byte[] block = new byte[512];
                int size;
                while ((size = input.read(block)) != -1) {
                    if (bytes.size() + size > 8192) return null;
                    bytes.write(block, 0, size);
                }
                return new JSONObject(new String(bytes.toByteArray(), StandardCharsets.UTF_8));
            }
        } catch (Exception ignored) {
            return null;
        } finally {
            if (connection != null) connection.disconnect();
        }
    }
}
