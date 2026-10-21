package com.local.deepseekshell;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.os.Build;
import android.webkit.JavascriptInterface;
import android.webkit.WebView;
import android.util.Base64;

import org.json.JSONObject;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.PublicKey;
import java.security.Signature;
import java.security.cert.CertificateFactory;
import java.util.Locale;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;

/** Small, resource-only hot-patch runtime. It never replaces dex or native code. */
public final class HotPatchManager {
    private static final String DIRECTORY = "hotpatch";
    private static final String ACTIVE = "active";
    private static final int DEFAULT_PROMPT_LIMIT = 200000;
    private static final int PATCH_SCHEMA = 2;
    private static final int MAX_PATCH_BYTES = 16 * 1024 * 1024;
    private static final int MAX_ENTRY_BYTES = 4 * 1024 * 1024;
    // Dedicated production patch certificate.  The private key never ships in
    // the APK; only this public certificate is embedded for verification.
    private static final String PATCH_PUBLIC_CERT = "MIIDHDCCAgSgAwIBAgIJALLM+BUGtcsHMA0GCSqGSIb3DQEBDAUAMDwxCzAJBgNVBAYTAkNOMQ4wDAYDVQQKEwVOaXhlcjEdMBsGA1UEAxMURGVlcFNlZWsgU2hlbGwgUGF0Y2gwHhcNMjYwOTI4MTUzMTUxWhcNMzYwOTI1MTUzMTUxWjA8MQswCQYDVQQGEwJDTjEOMAwGA1UEChMFTml4ZXIxHTAbBgNVBAMTFERlZXBTZWVrIFNoZWxsIFBhdGNoMIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAycVE5ssIiF/GjeUyQFvw55a8DhL7GpEEYMIMUZQjcljGJwfC6B0UABVMfWY2elW6w4SAeJ3p/y17Tt2Hq0VnHMfCtNzJqSjQVqFO+BiDXJjh34DRaBildYxtK0HD2VoeIx38caNHa+rX2eJfFANrQagv8lhf0Dyo2YF2ZrOLLNLG1NhTSQ4rC1zZb1jb0Ep6/r6lwdqq0xvt8SPP9EBhrN8m33x6ekwSG5ni6bwwE7/uQ2cl104l0X4o20mZZlFLCa0Xwv9sBk6TFvTc7RTj0YZj9Kyczwp9Qp+6K4VbGgClnGVASCHwUCrSLmA8ZqQclY5MjpkPrfdiULcJAZJ2IQIDAQABoyEwHzAdBgNVHQ4EFgQUVmLtnogyf5KTslUzODL2YqcjiaowDQYJKoZIhvcNAQEMBQADggEBAKOCP+f0vdyv5Xwi3uk+8TihseYlR5F03WIVaDc8gkqKfYKXjQ+Mhpi21zL/mHjvzvvQat3vdpMZtO/lIRvw9oMcURZxgCeTqY/+Wp7AEiTWdLpJHaTanbBOe8Uj217wbb6m5US44xRuevbTxkAO8z912XpqrKN/9Gfx2RE+8/GdO43sVxYWIFXWmd6AKuvMRsFOHIcihum7EgLus0oSChqEwio7LGkt1fE7fbDJ9GFGu48kWLQz26J8B766fV5H/0kasLfF9+6bFJ9F+h2uliPqblv0rwZJE+asntN2PuszsRW2Z59zwPwgmJhVsiXpKhhmsNbCsi/j+alczm2FTaU=";
    private static volatile JSONObject cachedManifest;

    private HotPatchManager() {}

    public static void install(Activity activity, WebView webView) {
        webView.addJavascriptInterface(new Bridge(activity), "ShellPatch");
        scheduleInjection(activity, webView, 0);
    }

    private static void scheduleInjection(final Activity activity, final WebView webView, final int attempt) {
        if (attempt > 8) return;
        webView.postDelayed(() -> {
            injectScript(activity, webView);
            scheduleInjection(activity, webView, attempt + 1);
        }, attempt == 0 ? 700L : 900L);
    }

    private static void injectScript(Context context, WebView webView) {
        JSONObject manifest = readManifest(context);
        if (!isFormalManifest(manifest) || manifest.optLong("versionCode", -1L) != installedVersionCode(context)) return;
        File script = new File(activeDir(context), "payload.js");
        if (!script.isFile() || script.length() > MAX_ENTRY_BYTES) return;
        try {
            String code = new String(readAll(new FileInputStream(script), MAX_ENTRY_BYTES), StandardCharsets.UTF_8);
            webView.evaluateJavascript("(function(){try{" + code + "}catch(e){}})();", null);
        } catch (Exception ignored) {}
    }

    public static int promptLimit(Context context) {
        // Legacy signed patches may still declare 5000. The editor no longer
        // uses that value; report the current send-path safety bound instead.
        return DEFAULT_PROMPT_LIMIT;
    }

    /** Native resource path works in both WebView and Gecko; it never executes JS. */
    public static String builtinPromptOverride(Context context, String asset) {
        if (!BuiltinPromptResources.ASSET.equals(asset)) return null;
        JSONObject item=BuiltinPromptResources.entry(builtinPromptData(context),BuiltinPromptResources.ID);
        return item==null||item.optBoolean("deleted")?null:item.optString("content",null);
    }
    public static JSONObject builtinPromptData(Context context) {
        if(context==null)return null;
        try {
            JSONObject manifest = readManifest(context);
            long code = installedVersionCode(context);
            String channel = context.getPackageName().endsWith(".dev") ? "dev" : "stable";
            if (!isFormalManifest(manifest) || !context.getPackageName().equals(manifest.optString("packageName"))
                    || !channel.equals(manifest.optString("channel"))
                    || manifest.optLong("versionCode", -1) != code
                    || manifest.optLong("minVersionCode", Long.MAX_VALUE) > code
                    || !verifyManifest(manifest)) return null;
            File payload = new File(activeDir(context), "payload.js");
            String hash = manifest.optString("payloadSha256", "");
            if (!hash.matches("[0-9a-f]{64}") || !payload.isFile() || payload.length() > MAX_ENTRY_BYTES
                    || !hash.equals(sha256(payload))) return null;
            String text = new String(readAll(new FileInputStream(payload), MAX_ENTRY_BYTES), StandardCharsets.UTF_8);
            return BuiltinPromptResources.parseEnvelope(text);
        } catch (Exception ignored) { return null; } // Fall back to the APK's built-in copy.
    }

    public static JSONObject status(Context context) {
        JSONObject result = new JSONObject();
        try {
            JSONObject manifest = readManifest(context);
            result.put("active", isFormalManifest(manifest));
            if (isFormalManifest(manifest)) result.put("manifest", manifest);
            result.put("promptMaxLength", promptLimit(context));
        } catch (Exception ignored) {}
        return result;
    }

    public static void downloadAndInstall(Activity activity, JSONObject update) throws Exception {
        if (!"patch".equals(update.optString("artifactType"))) throw new IllegalArgumentException("不是资源补丁");
        String expectedChannel = activity.getPackageName().endsWith(".dev") ? "dev" : "stable";
        if (!expectedChannel.equals(update.optString("channel"))) throw new IllegalArgumentException("补丁通道不匹配");
        if (!"production".equals(update.optString("signingProfile")) || update.optInt("patchVersion", 0) < 1) throw new IllegalArgumentException("补丁不是正式签名版本");
        if (!activity.getPackageName().equals(update.optString("packageName"))) throw new IllegalArgumentException("补丁包名不匹配");
        String url = update.optString("downloadUrl", "");
        if (!url.startsWith("https://shell.nixer.top/")) throw new IllegalArgumentException("补丁地址不受信任");
        String expected = update.optString("sha256", "").toLowerCase(Locale.US);
        if (!expected.matches("[0-9a-f]{64}")) throw new IllegalArgumentException("补丁缺少 SHA-256");
        long declaredSize = update.optLong("sizeBytes", -1L);
        if (declaredSize <= 0 || declaredSize > MAX_PATCH_BYTES) throw new IllegalArgumentException("补丁大小不受支持");

        File root = new File(activity.getFilesDir(), DIRECTORY);
        File staging = new File(root, "staging-" + System.currentTimeMillis());
        if (!staging.mkdirs() && !staging.isDirectory()) throw new IllegalStateException("无法创建补丁暂存目录");
        File archive = new File(staging, "patch.zip");
        try {
            download(url, archive, declaredSize);
            if (!expected.equals(sha256(archive))) throw new IllegalStateException("补丁 SHA-256 校验失败");
            File unpacked = new File(staging, "payload");
            if (!unpacked.mkdirs()) throw new IllegalStateException("无法创建补丁内容目录");
            unzip(archive, unpacked);
            JSONObject manifest = parseManifest(activity, new File(unpacked, "manifest.json"), update);
            String payloadHash = manifest.optString("payloadSha256", "").toLowerCase(Locale.US);
            File payload = new File(unpacked, "payload.js");
            if (!payload.isFile() || payload.length() > MAX_ENTRY_BYTES) throw new IllegalStateException("补丁缺少有效 payload.js");
            if (!payloadHash.matches("[0-9a-f]{64}") || !payloadHash.equals(sha256(payload))) throw new IllegalStateException("补丁内容校验失败");
            File active = activeDir(activity);
            File previous = new File(root, "previous");
            delete(previous);
            if (active.exists() && !active.renameTo(previous)) throw new IllegalStateException("无法保存旧补丁");
            if (!unpacked.renameTo(active)) {
                if (previous.exists()) previous.renameTo(active);
                throw new IllegalStateException("无法启用补丁");
            }
            delete(previous);
            cachedManifest = manifest;
        } catch (Exception error) {
            delete(staging);
            throw error;
        } finally {
            delete(staging);
        }
    }

    private static JSONObject parseManifest(Context context, File file, JSONObject update) throws Exception {
        String text = new String(readAll(new FileInputStream(file), 128 * 1024), StandardCharsets.UTF_8);
        JSONObject manifest = new JSONObject(text);
        if (manifest.optInt("schema", 0) != PATCH_SCHEMA) throw new IllegalStateException("补丁清单版本不支持");
        if (!context.getPackageName().equals(manifest.optString("packageName"))) throw new IllegalStateException("补丁清单包名不匹配");
        if (!isFormalManifest(manifest)) throw new IllegalStateException("补丁不是正式签名版本");
        long installedCode = installedVersionCode(context);
        if (manifest.optInt("minVersionCode", 0) > installedCode) throw new IllegalStateException("补丁不适用于当前版本");
        if (manifest.optLong("versionCode", -1L) != installedCode) throw new IllegalStateException("补丁目标安装包版本不匹配");
        if (manifest.optInt("versionCode", 0) != update.optInt("versionCode", -1)) throw new IllegalStateException("补丁版本与清单不一致");
        if (manifest.optInt("patchVersion", 0) != update.optInt("patchVersion", -1)) throw new IllegalStateException("补丁序号与清单不一致");
        if (manifest.optString("payloadSha256", "").isEmpty()) throw new IllegalStateException("补丁清单缺少内容哈希");
        if (!verifyManifest(manifest)) throw new IllegalStateException("补丁签名校验失败");
        return manifest;
    }

    private static boolean verifyManifest(JSONObject manifest) {
        try {
            String value = manifest.optInt("schema") + "|" + manifest.optString("channel") + "|"
                    + manifest.optString("signingProfile") + "|" + manifest.optString("patchId") + "|"
                    + manifest.optInt("patchVersion") + "|" + manifest.optString("packageName") + "|"
                    + manifest.optLong("versionCode") + "|" + manifest.optInt("minVersionCode") + "|"
                    + manifest.optInt("promptMaxLength") + "|" + manifest.optString("versionName") + "|"
                    + manifest.optString("payloadSha256");
            byte[] cert = Base64.decode(PATCH_PUBLIC_CERT, Base64.DEFAULT);
            PublicKey key = CertificateFactory.getInstance("X.509")
                    .generateCertificate(new ByteArrayInputStream(cert)).getPublicKey();
            Signature signature = Signature.getInstance("SHA256withRSA");
            signature.initVerify(key); signature.update(value.getBytes(StandardCharsets.UTF_8));
            return signature.verify(Base64.decode(manifest.optString("signature", ""), Base64.DEFAULT));
        } catch (Exception ignored) { return false; }
    }

    private static boolean isFormalManifest(JSONObject manifest) {
        return manifest != null && manifest.optInt("schema", 0) == PATCH_SCHEMA
                && ("stable".equals(manifest.optString("channel")) || "dev".equals(manifest.optString("channel")))
                && "production".equals(manifest.optString("signingProfile"))
                && manifest.optInt("patchVersion", 0) > 0
                && manifest.optString("patchId", "").matches("[A-Za-z0-9._-]{3,96}")
                && manifest.optString("signature", "").length() > 40;
    }

    private static void download(String address, File output, long expectedSize) throws Exception {
        HttpURLConnection connection = (HttpURLConnection) new URL(address).openConnection();
        connection.setInstanceFollowRedirects(false);
        connection.setConnectTimeout(10000);
        connection.setReadTimeout(30000);
        connection.setRequestProperty("Accept", "application/zip,application/octet-stream");
        try {
            if (connection.getResponseCode() != 200) throw new IllegalStateException("补丁下载 HTTP " + connection.getResponseCode());
            long contentLength = connection.getContentLengthLong();
            if (contentLength > 0 && contentLength != expectedSize) throw new IllegalStateException("补丁大小与清单不一致");
            try (InputStream input = connection.getInputStream(); OutputStream out = new FileOutputStream(output)) {
                byte[] buffer = new byte[8192]; long total = 0; int count;
                while ((count = input.read(buffer)) != -1) {
                    total += count;
                    if (total > MAX_PATCH_BYTES || total > expectedSize) throw new IllegalStateException("补丁过大");
                    out.write(buffer, 0, count);
                }
                if (total != expectedSize) throw new IllegalStateException("补丁下载不完整");
            }
        } finally { connection.disconnect(); }
    }

    private static void unzip(File archive, File target) throws Exception {
        try (ZipInputStream input = new ZipInputStream(new FileInputStream(archive))) {
            ZipEntry entry; int count = 0;
            while ((entry = input.getNextEntry()) != null) {
                count++;
                if (count > 4 || entry.isDirectory()) throw new IllegalStateException("补丁文件清单过大");
                String name = entry.getName();
                if (!("manifest.json".equals(name) || "payload.js".equals(name))) throw new IllegalStateException("补丁包含未允许的文件");
                File output = new File(target, name);
                long size = 0; try (OutputStream out = new FileOutputStream(output)) {
                    byte[] buffer = new byte[8192]; int read;
                    while ((read = input.read(buffer)) != -1) { size += read; if (size > MAX_ENTRY_BYTES) throw new IllegalStateException("补丁文件过大"); out.write(buffer, 0, read); }
                }
                input.closeEntry();
            }
        }
    }

    private static JSONObject readManifest(Context context) {
        JSONObject cached = cachedManifest; if (cached != null) return cached;
        File file = new File(activeDir(context), "manifest.json");
        if (!file.isFile()) return null;
        try { cachedManifest = new JSONObject(new String(readAll(new FileInputStream(file), 128 * 1024), StandardCharsets.UTF_8)); return cachedManifest; }
        catch (Exception ignored) { return null; }
    }

    private static long installedVersionCode(Context context) {
        try {
            PackageInfo info = context.getPackageManager().getPackageInfo(context.getPackageName(), 0);
            return Build.VERSION.SDK_INT >= 28 ? info.getLongVersionCode() : info.versionCode;
        } catch (Exception ignored) { return Long.MAX_VALUE; }
    }

    private static File activeDir(Context context) { return new File(new File(context.getFilesDir(), DIRECTORY), ACTIVE); }
    private static byte[] readAll(InputStream input, int limit) throws Exception { try (InputStream in = input; ByteArrayOutputStream out = new ByteArrayOutputStream()) { byte[] buffer = new byte[8192]; int count; while ((count = in.read(buffer)) != -1) { if (out.size() + count > limit) throw new IllegalStateException("文件过大"); out.write(buffer, 0, count); } return out.toByteArray(); } }
    private static String sha256(File file) throws Exception { MessageDigest digest = MessageDigest.getInstance("SHA-256"); try (InputStream in = new FileInputStream(file)) { byte[] buffer = new byte[8192]; int count; while ((count = in.read(buffer)) != -1) digest.update(buffer, 0, count); } StringBuilder text = new StringBuilder(); for (byte value : digest.digest()) text.append(String.format(Locale.US, "%02x", value & 255)); return text.toString(); }
    private static void delete(File file) { if (!file.exists()) return; if (file.isDirectory()) { File[] children = file.listFiles(); if (children != null) for (File child : children) delete(child); } file.delete(); }

    private static final class Bridge {
        private final Activity activity;
        Bridge(Activity activity) { this.activity = activity; }
        @JavascriptInterface public String status() { return HotPatchManager.status(activity).toString(); }
        @JavascriptInterface public void restart() { activity.runOnUiThread(activity::recreate); }
    }
}
