package com.local.deepseekshell;

import android.icu.util.TimeZone;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.net.InetAddress;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.Locale;
import javax.net.ssl.HttpsURLConnection;
import org.json.JSONObject;

final class AccountHealthNetwork {
    private static final String IPINFO = "https://ipinfo.io/json";
    private static final String IPPURE = "https://my.ippure.com/v1/info";

    private AccountHealthNetwork() {}

    static final class Result {
        final String ip, country, zone;
        final int quality;

        Result(String ip, String country, String zone, int quality) {
            this.ip = ip;
            this.country = country;
            this.zone = zone;
            this.quality = quality;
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

    static Result check() {
        JSONObject info = request(IPINFO);
        if ("CN".equals(region(info, "country"))) return merge(info, null);
        return merge(info, request(IPPURE));
    }

    static Result merge(JSONObject info, JSONObject pure) {
        String infoIp = ip(info), pureIp = ip(pure);
        if (infoIp.isEmpty() && pureIp.isEmpty()) return null;
        // Enrich only when both services actually saw the same address.
        if (!infoIp.isEmpty() && !infoIp.equals(pureIp)) pure = null;
        if (infoIp.isEmpty()) info = null;
        String country = region(info, "country");
        if (country.isEmpty()) country = region(pure, "countryCode");
        if (country.isEmpty()) return null;
        String zone = info == null ? "" : info.optString("timezone");
        if (zone.isEmpty() && pure != null) zone = pure.optString("timezone");

        JSONObject privacy = info == null ? null : info.optJSONObject("privacy");
        boolean hosting = privacy != null && Boolean.TRUE.equals(privacy.opt("hosting"))
                || pure != null && Boolean.FALSE.equals(pure.opt("isResidential"));
        boolean broadcast = pure != null && Boolean.TRUE.equals(pure.opt("isBroadcast"));
        Object risk = pure == null ? null : pure.opt("fraudScore");
        double value = risk instanceof Number ? ((Number) risk).doubleValue() : -1;
        int quality = (hosting ? 5 : 0) + (broadcast ? 5 : 0) + (value >= 60 && value <= 100 ? 10 : 0);
        return new Result(infoIp.isEmpty() ? pureIp : infoIp, country, zone, quality);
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
        try { return InetAddress.getByName(value).getHostAddress(); }
        catch (Exception ignored) { return ""; }
    }

    private static JSONObject request(String endpoint) {
        HttpsURLConnection connection = null;
        try {
            connection = (HttpsURLConnection) new URL(endpoint).openConnection();
            connection.setInstanceFollowRedirects(false);
            connection.setUseCaches(false);
            connection.setConnectTimeout(3000);
            connection.setReadTimeout(3000);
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
