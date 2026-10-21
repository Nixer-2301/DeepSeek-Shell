package com.local.deepseekshell;

import org.json.JSONObject;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.URI;
import java.security.MessageDigest;
import java.util.Locale;

/** Pure-Java validation, shared by the real download path and JVM regression tests. */
public final class ApkUpdatePolicy {
    public static final long MAX_BYTES = 512L * 1024 * 1024;
    private ApkUpdatePolicy() {}

    public static final class Release {
        public final String url, sha256, packageName, versionName;
        public final long size, versionCode;
        private Release(String url, String sha, String pkg, String name, long size, long code) {
            this.url = url; sha256 = sha; packageName = pkg; versionName = name;
            this.size = size; versionCode = code;
        }
    }

    public interface Control {
        boolean cancelled();
        void progress(long bytes);
    }

    public static Release read(JSONObject update, String ownPackage, long currentCode) throws Exception {
        if (!"apk".equals(update.optString("artifactType"))) throw new IllegalArgumentException("不是完整安装包");
        String channel = ownPackage.endsWith(".dev") ? "dev" : "stable";
        if (!channel.equals(update.optString("channel")) || !ownPackage.equals(update.optString("packageName")))
            throw new IllegalArgumentException("更新包名或通道不匹配");
        long code = update.optLong("versionCode", -1);
        if (code <= currentCode) throw new IllegalArgumentException("更新版本不高于当前版本");
        long size = update.optLong("sizeBytes", -1);
        if (size <= 0 || size > MAX_BYTES) throw new IllegalArgumentException("安装包大小不受支持");
        String sha = update.optString("sha256").toLowerCase(Locale.US);
        if (!sha.matches("[0-9a-f]{64}")) throw new IllegalArgumentException("安装包缺少有效 SHA-256");
        String name = update.optString("versionName");
        if (name.isEmpty() || name.length() > 100) throw new IllegalArgumentException("安装包版本名无效");
        String address = update.optString("downloadUrl");
        URI uri = new URI(address);
        if (!"https".equals(uri.getScheme()) || !"shell.nixer.top".equals(uri.getHost())
                || uri.getPort() != -1 || uri.getUserInfo() != null || uri.getRawQuery() != null
                || uri.getRawFragment() != null || uri.getRawPath() == null
                || !uri.getRawPath().matches("/downloads/[A-Za-z0-9._-]+\\.apk"))
            throw new IllegalArgumentException("安装包地址不受信任");
        return new Release(address, sha, ownPackage, name, size, code);
    }

    public static void copyVerified(InputStream input, OutputStream output, Release release, Control control) throws Exception {
        MessageDigest hash = MessageDigest.getInstance("SHA-256");
        byte[] buffer = new byte[32768];
        long total = 0;
        for (int count; (count = input.read(buffer)) != -1;) {
            if (control.cancelled()) throw new InterruptedException("下载已取消");
            if (count == 0) continue;
            total += count;
            if (total > release.size) throw new IllegalStateException("安装包超过声明大小");
            hash.update(buffer, 0, count); output.write(buffer, 0, count);
            control.progress(total);
        }
        if (control.cancelled()) throw new InterruptedException("下载已取消");
        if (total != release.size) throw new IllegalStateException("安装包下载不完整");
        if (!release.sha256.equals(hex(hash.digest()))) throw new IllegalStateException("安装包 SHA-256 校验失败");
        output.flush();
    }

    public static String hex(byte[] bytes) {
        StringBuilder result = new StringBuilder(bytes.length * 2);
        for (byte value : bytes) result.append(String.format(Locale.US, "%02x", value & 255));
        return result.toString();
    }
}
