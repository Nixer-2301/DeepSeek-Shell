package com.local.deepseekshell;

import android.icu.util.TimeZone;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.net.InetAddress;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.Locale;
import java.util.function.BiFunction;
import javax.net.ssl.HttpsURLConnection;
import org.json.JSONObject;

final class AccountHealthNetwork {
    private static final String IPINFO = "https://ipinfo.io/json";
    private static final String IPINFO_LOOKUP = "https://api.ipinfo.io/lookup/";
    private static final String IPPURE = "https://my.ippure.com/v1/info";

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

    static Result check(String token, Locale app, Locale system, String deviceZone) {
        return check(token, app, system, deviceZone, AccountHealthNetwork::request);
    }

    static Result check(String token, Locale app, Locale system, String deviceZone,
                        BiFunction<String, String, JSONObject> fetch) {
        JSONObject observed = fetch.apply(IPINFO, "");
        String address = ip(observed);
        if (address.isEmpty() || privateAddress(observed))
            return unavailable("IPinfo 未返回可验证的公网出口");

        JSONObject lookup = token.isEmpty() ? null : fetch.apply(IPINFO_LOOKUP + address, token);
        boolean verified = address.equals(ip(lookup));
        if (verified && privateAddress(lookup)) return unavailable("IPinfo 标记为非公网地址");
        JSONObject info = verified ? lookup : observed;
        JSONObject geo = info.optJSONObject("geo"), as = info.optJSONObject("as");
        String country = region(geo, "country_code");
        String zone = geo == null ? "" : geo.optString("timezone");
        if (country.isEmpty()) {
            country = region(observed, "country");
            zone = observed.optString("timezone");
        }
        if (country.isEmpty()) return unavailable("IPinfo 未返回可验证的地区");

        String type = as == null ? "" : as.optString("type").toLowerCase(Locale.ROOT);
        JSONObject privacy = info.optJSONObject("privacy");
        Object hostingFlag = info.opt("is_hosting");
        if (!(hostingFlag instanceof Boolean) && privacy != null) hostingFlag = privacy.opt("hosting");
        boolean hosting = "hosting".equals(type) || Boolean.TRUE.equals(hostingFlag);
        boolean anycast = Boolean.TRUE.equals(info.opt("is_anycast"))
                || Boolean.TRUE.equals(info.opt("anycast")) || Boolean.TRUE.equals(observed.opt("anycast"));
        String status = hosting ? "机房" : "isp".equals(type) ? "ISP"
                : hostingFlag instanceof Boolean || type.matches("education|government|business") ? "非机房"
                : token.isEmpty() ? "类型未知（未配置 IPinfo Core）" : "类型未知（IPinfo 未返回有效分类）";
        String label = "IPinfo 出口 " + country + (anycast ? " · Anycast" : "") + " · " + status;
        Result route = new Result(address, country, zone, 0, label);
        if (!route.mismatch(app, system, deviceZone))
            return new Result(address, country, zone, 0, label + " · 地区免扣");
        if (!hosting) return route;

        // The documented IPPure endpoint observes its own connection. Never mix different egresses.
        JSONObject pure = fetch.apply(IPPURE, "");
        if (pure == null)
            return new Result(address, country, zone, 5, label + " · IPPure 查询未成功");
        if (!address.equals(ip(pure)) || privateAddress(pure))
            return new Result(address, country, zone, 5, label + " · IPPure 未验证同一出口");

        boolean broadcast = Boolean.TRUE.equals(pure.opt("isBroadcast"));
        Object risk = pure.opt("fraudScore");
        double value = risk instanceof Number ? ((Number) risk).doubleValue() : -1;
        boolean hasRisk = value >= 0 && value <= 100;
        int quality = 5 + (broadcast ? 5 : 0) + (hasRisk && value >= 60 ? 10 : 0);
        return new Result(address, country, zone, quality,
                label + (broadcast ? " · 非原生" : "")
                        + (hasRisk ? " · IPPure 风险值 " + risk + "/100" : " · IPPure 未返回有效风险值"));
    }

    private static Result unavailable(String note) { return new Result("", "", "", 0, note); }

    private static boolean privateAddress(JSONObject info) {
        return Boolean.TRUE.equals(info.opt("private")) || Boolean.TRUE.equals(info.opt("is_private"))
                || Boolean.TRUE.equals(info.opt("bogon")) || Boolean.TRUE.equals(info.opt("is_bogon"));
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

    private static JSONObject request(String endpoint, String token) {
        HttpsURLConnection connection = null;
        try {
            connection = (HttpsURLConnection) new URL(endpoint).openConnection();
            connection.setInstanceFollowRedirects(false);
            connection.setUseCaches(false);
            connection.setConnectTimeout(3000);
            connection.setReadTimeout(3000);
            connection.setRequestProperty("Accept", "application/json");
            if (!token.isEmpty()) connection.setRequestProperty("Authorization", "Bearer " + token);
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
