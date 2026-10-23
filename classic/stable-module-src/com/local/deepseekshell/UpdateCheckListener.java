package com.local.deepseekshell;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.ProgressDialog;
import android.content.DialogInterface;
import android.content.pm.PackageInfo;
import android.os.Build;
import android.widget.Toast;

import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.concurrent.atomic.AtomicBoolean;

/** Package-isolated channel check; full APKs and resource patches use separate validators. */
public final class UpdateCheckListener implements DialogInterface.OnClickListener {
    private static final String API_ROOT = "https://shell.nixer.top/";
    private static final AtomicBoolean ENTRY_CHECK = new AtomicBoolean();
    private static volatile long lastEntryCheck;
    private final Activity activity;
    public UpdateCheckListener(Activity activity) { this.activity = activity; }

    public static void checkOnEntry(Activity activity) {
        long now = System.currentTimeMillis();
        if (now - lastEntryCheck < 10 * 60 * 1000L || !ENTRY_CHECK.compareAndSet(false, true)) return;
        lastEntryCheck = now;
        new Thread(() -> {
            try {
                JSONObject update = new UpdateCheckListener(activity).check();
                if (update != null) activity.runOnUiThread(() -> new UpdateCheckListener(activity).showUpdate(update));
            } catch (Exception ignored) {
            } finally { ENTRY_CHECK.set(false); }
        }, "shell-update-entry-check").start();
    }

    @Override public void onClick(DialogInterface dialog, int which) {
        new Thread(() -> {
            try {
                JSONObject update = check();
                activity.runOnUiThread(() -> showUpdate(update));
            } catch (Exception error) {
                showMessage("更新检查失败", error.getMessage() == null ? "暂时无法连接更新接口" : error.getMessage());
            }
        }, "shell-update-check").start();
    }

    private JSONObject check() throws Exception {
        PackageInfo info = activity.getPackageManager().getPackageInfo(activity.getPackageName(), 0);
        long code = Build.VERSION.SDK_INT >= 28 ? info.getLongVersionCode() : info.versionCode;
        String name = info.versionName == null ? "" : info.versionName;
        boolean dev = activity.getPackageName().endsWith(".dev");
        String channel = dev ? "dev" : "stable";
        String endpoint = API_ROOT + (dev ? "dev/" : "") + "api/v1/updates/check";
        String query = "?channel=" + channel + "&packageName=" + URLEncoder.encode(activity.getPackageName(), "UTF-8")
                + "&versionCode=" + code + "&versionName=" + URLEncoder.encode(name, "UTF-8")
                + "&hotPatch=1";
        HttpURLConnection connection = (HttpURLConnection) new URL(endpoint + query).openConnection();
        connection.setInstanceFollowRedirects(false); connection.setConnectTimeout(8000); connection.setReadTimeout(8000);
        connection.setRequestProperty("Accept", "application/json"); connection.setRequestProperty("User-Agent", "DeepSeek-Shell-Free/" + name);
        try {
            if (connection.getResponseCode() != 200) throw new IllegalStateException("HTTP " + connection.getResponseCode());
            String type = connection.getContentType(); if (type == null || !type.toLowerCase().contains("application/json")) throw new IllegalStateException("返回类型不是 JSON");
            if (connection.getContentLengthLong() > 65536) throw new IllegalStateException("响应过大");
            ByteArrayOutputStream out = new ByteArrayOutputStream(); try (InputStream input = connection.getInputStream()) { byte[] buffer = new byte[4096]; int count; while ((count = input.read(buffer)) != -1) { if (out.size() + count > 65536) throw new IllegalStateException("响应过大"); out.write(buffer, 0, count); } }
            JSONObject root = new JSONObject(new String(out.toByteArray(), StandardCharsets.UTF_8));
            if (!root.optBoolean("ok", false)) throw new IllegalStateException(root.optString("error", "接口未返回有效状态"));
            JSONObject update = root.optJSONObject("update");
            if (update != null && "apk".equals(update.optString("artifactType"))) {
                if (update.optLong("versionCode", -1L) <= code) return null;
                ApkUpdatePolicy.read(update, activity.getPackageName(), code);
            } else if (update != null && !"patch".equals(update.optString("artifactType"))) {
                throw new IllegalStateException("不支持的更新类型");
            }
            if (update != null && "patch".equals(update.optString("artifactType"))) {
                // Stable patches have their own monotonically increasing
                // sequence.  A patch must never be offered merely because its
                // target APK version equals the installed version; this was
                // the cause of Fix5 being offered again after installation.
                if (!channel.equals(update.optString("channel"))
                        || !"production".equals(update.optString("signingProfile"))
                        || update.optInt("patchVersion", 0) < 1
                        || update.optInt("versionCode", -1) != code) return null;
                JSONObject active = HotPatchManager.status(activity).optJSONObject("manifest");
                if (active != null && active.optString("patchId").equals(update.optString("patchId"))
                        && active.optInt("versionCode") == update.optInt("versionCode")
                        && active.optInt("patchVersion") >= update.optInt("patchVersion")) return null;
            }
            return update;
        } finally { connection.disconnect(); }
    }

    private void showUpdate(JSONObject update) {
        if (activity.isFinishing()) return;
        if (update == null) { showMessage("检查更新", "当前已是最新版本。"); return; }
        String type = update.optString("artifactType", "");
        String title = "发现新版本：" + update.optString("versionName", "未知版本") + "（" + update.optInt("versionCode", 0) + "）";
        String note = update.optString("releaseNotes", ""); if (note.length() > 1500) note = note.substring(0, 1500);
        String message = ("patch".equals(type) ? "类型：热补丁\n" : "类型：完整安装包\n") + note;
        AlertDialog.Builder builder = new AlertDialog.Builder(activity).setTitle(title).setMessage(message).setNegativeButton("稍后", null);
        if ("patch".equals(type)) builder.setPositiveButton("下载并安装", (d, w) -> download(update));
        else builder.setPositiveButton("下载完整安装包", (d, w) -> ApkUpdateManager.download(activity, update));
        MiuiStyle.applyDialog(builder.show());
    }

    private void download(JSONObject update) {
        final ProgressDialog progress = new ProgressDialog(activity); progress.setTitle("正在下载热补丁"); progress.setMessage("校验并装入中…"); progress.setIndeterminate(true); progress.setCancelable(false); ShellTheme.show(progress);
        new Thread(() -> { try { HotPatchManager.downloadAndInstall(activity, update); activity.runOnUiThread(() -> { progress.dismiss(); MiuiStyle.applyDialog(new AlertDialog.Builder(activity).setTitle("热补丁已安装").setMessage("补丁已安全装入，重启应用后生效。").setPositiveButton("立即重启", (d, w) -> activity.recreate()).setNegativeButton("稍后", null).show()); }); } catch (Exception error) { activity.runOnUiThread(() -> { progress.dismiss(); showMessage("热补丁安装失败", error.getMessage() == null ? "补丁未修改，应用保持原状" : error.getMessage()); }); } }, "shell-patch-download").start();
    }

    private void showMessage(String title, String message) { activity.runOnUiThread(() -> { if (!activity.isFinishing()) MiuiStyle.applyDialog(new AlertDialog.Builder(activity).setTitle(title).setMessage(message).setPositiveButton("知道了", null).show()); }); }
}
