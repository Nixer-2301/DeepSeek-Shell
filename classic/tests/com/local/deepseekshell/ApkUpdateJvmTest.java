package com.local.deepseekshell;

import org.json.JSONObject;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.security.MessageDigest;
import java.nio.charset.StandardCharsets;

public final class ApkUpdateJvmTest {
    private static int checks;
    private static final String DEV = "com.nixer.deepseekshell.dev";
    private static final byte[] BYTES = "test-apk-data".getBytes(StandardCharsets.UTF_8);
    private interface Attempt { void run() throws Exception; }
    private static void rejects(Attempt attempt) throws Exception {
        boolean rejected = false;
        try { attempt.run(); } catch (Exception expected) { rejected = true; }
        if (!rejected) throw new AssertionError("Expected validation failure");
        checks++;
    }
    private static JSONObject metadata() throws Exception {
        return new JSONObject().put("channel", "dev").put("packageName", DEV).put("versionCode", 141)
                .put("versionName", "1.2.0-dev-1").put("artifactType", "apk").put("sizeBytes", BYTES.length)
                .put("sha256", ApkUpdatePolicy.hex(MessageDigest.getInstance("SHA-256").digest(BYTES)))
                .put("downloadUrl", "https://shell.nixer.top/downloads/DeepSeek-Shell-Free-dev-141.apk");
    }
    private static ApkUpdatePolicy.Control control(boolean cancel) {
        return new ApkUpdatePolicy.Control() {
            @Override public boolean cancelled() { return cancel; }
            @Override public void progress(long bytes) { if (bytes < 0) throw new AssertionError(); }
        };
    }
    public static void main(String[] args) throws Exception {
        ApkUpdatePolicy.Release release = ApkUpdatePolicy.read(metadata(), DEV, 140);
        if (release.versionCode != 141 || !release.packageName.equals(DEV)) throw new AssertionError(); checks++;
        rejects(() -> ApkUpdatePolicy.read(metadata(), DEV, 141));
        rejects(() -> ApkUpdatePolicy.read(metadata(), DEV, 142));
        rejects(() -> ApkUpdatePolicy.read(metadata(), "com.nixer.deepseekshell", 140));
        rejects(() -> ApkUpdatePolicy.read(metadata().put("channel", "stable"), DEV, 140));
        rejects(() -> ApkUpdatePolicy.read(metadata().put("packageName", "com.local.deepseekshell.offline"), DEV, 140));
        rejects(() -> ApkUpdatePolicy.read(metadata().put("artifactType", "patch"), DEV, 140));
        for (long size : new long[]{-1, 0, ApkUpdatePolicy.MAX_BYTES + 1})
            rejects(() -> ApkUpdatePolicy.read(metadata().put("sizeBytes", size), DEV, 140));
        rejects(() -> ApkUpdatePolicy.read(metadata().put("sha256", "bad"), DEV, 140));
        rejects(() -> ApkUpdatePolicy.read(metadata().put("versionName", ""), DEV, 140));
        for (String address : new String[]{
            "http://shell.nixer.top/downloads/a.apk", "https://evil.example/downloads/a.apk",
            "https://shell.nixer.top.evil.example/downloads/a.apk", "https://user@shell.nixer.top/downloads/a.apk",
            "https://shell.nixer.top:8443/downloads/a.apk", "https://shell.nixer.top/downloads/a.apk?q=1",
            "https://shell.nixer.top/downloads/a.apk#x", "https://shell.nixer.top/downloads/../a.apk",
            "https://shell.nixer.top/downloads/%2e%2e/a.apk", "https://shell.nixer.top/market/a.apk",
            "https://shell.nixer.top/downloads/a.zip", "https://shell.nixer.top/downloads/a%2fb.apk"
        }) rejects(() -> ApkUpdatePolicy.read(metadata().put("downloadUrl", address), DEV, 140));
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        ApkUpdatePolicy.copyVerified(new ByteArrayInputStream(BYTES), out, release, control(false));
        if (!java.util.Arrays.equals(BYTES, out.toByteArray())) throw new AssertionError(); checks++;
        rejects(() -> ApkUpdatePolicy.copyVerified(new ByteArrayInputStream(new byte[0]), new ByteArrayOutputStream(), release, control(false)));
        rejects(() -> ApkUpdatePolicy.copyVerified(new ByteArrayInputStream(new byte[BYTES.length + 1]), new ByteArrayOutputStream(), release, control(false)));
        rejects(() -> ApkUpdatePolicy.copyVerified(new ByteArrayInputStream(new byte[BYTES.length]), new ByteArrayOutputStream(), release, control(false)));
        rejects(() -> ApkUpdatePolicy.copyVerified(new ByteArrayInputStream(BYTES), new ByteArrayOutputStream(), release, control(true)));
        System.out.println("APK update policy/transfer: " + checks + " checks passed");
    }
}
