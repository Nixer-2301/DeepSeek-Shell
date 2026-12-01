package com.local.deepseekshell;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.NetworkCapabilities;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import javax.net.ssl.HttpsURLConnection;
import org.json.JSONObject;

final class AccountHealthNetwork {
    private static final String ENDPOINT = "https://shell.nixer.top/api/v1/network/check";

    private AccountHealthNetwork() {}

    static String local(Context context) {
        try {
            ConnectivityManager manager = context.getSystemService(ConnectivityManager.class);
            if (manager == null) return "网络状态未知";
            NetworkCapabilities caps = manager.getNetworkCapabilities(manager.getActiveNetwork());
            if (caps == null) return "没有可用的网络";
            if (caps.hasTransport(NetworkCapabilities.TRANSPORT_VPN)) return "当前系统网络使用 VPN";
            if (caps.hasTransport(NetworkCapabilities.TRANSPORT_WIFI)) return "当前使用 Wi-Fi";
            if (caps.hasTransport(NetworkCapabilities.TRANSPORT_CELLULAR)) return "当前使用移动网络";
            return "当前使用其他网络";
        } catch (SecurityException ignored) {
            return "网络状态未知";
        }
    }

    static String probe() {
        HttpsURLConnection connection = null;
        try {
            connection = (HttpsURLConnection) new URL(ENDPOINT).openConnection();
            connection.setInstanceFollowRedirects(false);
            connection.setUseCaches(false);
            connection.setConnectTimeout(3500);
            connection.setReadTimeout(3500);
            connection.setRequestProperty("Accept", "application/json");
            String type = connection.getContentType();
            if (connection.getResponseCode() != 200 || type == null || !type.startsWith("application/json"))
                return "Shell 网络检测暂不可用";
            JSONObject result;
            try (InputStream input = connection.getInputStream()) {
                ByteArrayOutputStream bytes = new ByteArrayOutputStream();
                byte[] block = new byte[256];
                int size;
                while ((size = input.read(block)) != -1) {
                    if (bytes.size() + size > 1024) return "Shell 网络检测暂不可用";
                    bytes.write(block, 0, size);
                }
                result = new JSONObject(new String(bytes.toByteArray(), StandardCharsets.UTF_8));
            }
            String ip = result.optString("ip");
            if (!ip.matches("[0-9a-fA-F:.]{3,45}")) return "Shell 网络检测暂不可用";
            String country = result.optString("country");
            int asn = result.optInt("asn", 0);
            return "访问 Shell 的出口 · " + ip + (country.matches("[A-Z]{2}") ? " · " + country : "")
                    + (asn > 0 ? " · AS" + asn : "");
        } catch (Exception ignored) {
            return "Shell 网络检测暂不可用";
        } finally {
            if (connection != null) connection.disconnect();
        }
    }
}