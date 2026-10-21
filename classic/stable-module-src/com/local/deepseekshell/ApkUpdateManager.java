package com.local.deepseekshell;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.ProgressDialog;
import android.content.ClipData;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.Signature;
import android.net.Uri;
import android.os.Build;
import android.provider.Settings;
import org.json.JSONObject;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.security.MessageDigest;
import java.util.HashSet;
import java.util.Set;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicBoolean;

/** Downloads privately, verifies identity, then asks Android's installer for user consent. */
public final class ApkUpdateManager {
    private static final AtomicBoolean DOWNLOADING = new AtomicBoolean();
    private ApkUpdateManager() {}

    public static void download(Activity activity, JSONObject metadata) {
        if (activity.isFinishing() || activity.isDestroyed()) return;
        if (!DOWNLOADING.compareAndSet(false, true)) { message(activity, "正在下载", "请等待当前下载完成。"); return; }
        final ApkUpdatePolicy.Release release;
        try {
            PackageInfo own = activity.getPackageManager().getPackageInfo(activity.getPackageName(), 0);
            release = ApkUpdatePolicy.read(metadata, activity.getPackageName(), code(own));
        } catch (Exception error) { DOWNLOADING.set(false); message(activity, "更新校验失败", error.getMessage()); return; }
        AtomicBoolean cancelled = new AtomicBoolean();
        ProgressDialog progress = new ProgressDialog(activity);
        progress.setTitle("正在下载完整安装包"); progress.setMessage("下载后将校验大小、SHA-256、包名和签名。");
        progress.setProgressStyle(ProgressDialog.STYLE_HORIZONTAL); progress.setMax(100); progress.setCancelable(false);
        progress.setButton(ProgressDialog.BUTTON_NEGATIVE, "取消", (d, w) -> cancelled.set(true));
        progress.show(); MiuiStyle.applyDialog(progress);
        new Thread(() -> {
            File partial = null;
            HttpURLConnection connection = null;
            try {
                File directory = new File(activity.getCacheDir(), "apk-updates");
                if (!directory.mkdirs() && !directory.isDirectory()) throw new IllegalStateException("无法创建下载目录");
                File archive = new File(directory, release.sha256 + ".apk");
                if (!validCached(archive, release)) {
                    if (directory.getUsableSpace() < release.size + 32L * 1024 * 1024) throw new IllegalStateException("下载空间不足");
                    partial = new File(directory, "download-" + UUID.randomUUID().toString() + ".part.apk");
                    connection = (HttpURLConnection) new URL(release.url).openConnection();
                    connection.setInstanceFollowRedirects(false); connection.setConnectTimeout(10000); connection.setReadTimeout(15000);
                    connection.setRequestProperty("Accept-Encoding", "identity");
                    if (connection.getResponseCode() != 200) throw new IllegalStateException("安装包下载 HTTP " + connection.getResponseCode());
                    long length = connection.getContentLengthLong();
                    if (length >= 0 && length != release.size) throw new IllegalStateException("服务器文件大小与更新信息不一致");
                    try (InputStream input = connection.getInputStream(); FileOutputStream output = new FileOutputStream(partial)) {
                        ApkUpdatePolicy.copyVerified(input, output, release, new ApkUpdatePolicy.Control() {
                            private long last;
                            @Override public boolean cancelled() { return cancelled.get() || activity.isFinishing() || activity.isDestroyed(); }
                            @Override public void progress(long bytes) {
                                long now = android.os.SystemClock.elapsedRealtime();
                                if (now - last < 200 && bytes != release.size) return;
                                last = now; int value = (int)(bytes * 100 / release.size);
                                activity.runOnUiThread(() -> { if (progress.isShowing()) progress.setProgress(value); });
                            }
                        });
                        output.getFD().sync();
                    }
                    verifyIdentity(activity, partial, release);
                    if (cancelled.get()) throw new InterruptedException("下载已取消");
                    if (!partial.renameTo(archive)) throw new IllegalStateException("无法保存已验证安装包");
                }
                verifyIdentity(activity, archive, release);
                if (cancelled.get()) throw new InterruptedException("下载已取消");
                activity.runOnUiThread(() -> { if (progress.isShowing()) progress.dismiss(); ready(activity, archive, release); });
            } catch (Exception error) {
                activity.runOnUiThread(() -> {
                    if (progress.isShowing()) progress.dismiss();
                    if (!cancelled.get() && !(error instanceof InterruptedException)) message(activity, "安装包下载失败", error.getMessage());
                });
            } finally {
                if (connection != null) connection.disconnect();
                if (partial != null && partial.exists()) partial.delete();
                DOWNLOADING.set(false);
            }
        }, "shell-apk-update-download").start();
    }

    private static boolean validCached(File file, ApkUpdatePolicy.Release release) throws Exception {
        if (!file.isFile() || file.length() != release.size) return false;
        MessageDigest digest = MessageDigest.getInstance("SHA-256");
        try (InputStream input = new FileInputStream(file)) { byte[] bytes = new byte[32768]; for (int n; (n = input.read(bytes)) != -1;) digest.update(bytes, 0, n); }
        return release.sha256.equals(ApkUpdatePolicy.hex(digest.digest()));
    }

    private static long code(PackageInfo info) { return Build.VERSION.SDK_INT >= 28 ? info.getLongVersionCode() : info.versionCode; }
    private static Set<String> signers(PackageInfo info) throws Exception {
        Signature[] signatures = Build.VERSION.SDK_INT >= 28 && info.signingInfo != null
                ? info.signingInfo.getApkContentsSigners() : info.signatures;
        if (signatures == null || signatures.length == 0) throw new IllegalStateException("无法读取安装包签名");
        Set<String> hashes = new HashSet<>();
        for (Signature signature : signatures) hashes.add(ApkUpdatePolicy.hex(MessageDigest.getInstance("SHA-256").digest(signature.toByteArray())));
        return hashes;
    }
    private static void verifyIdentity(Activity activity, File file, ApkUpdatePolicy.Release release) throws Exception {
        int flags = Build.VERSION.SDK_INT >= 28 ? PackageManager.GET_SIGNING_CERTIFICATES : PackageManager.GET_SIGNATURES;
        PackageManager manager = activity.getPackageManager();
        PackageInfo own = manager.getPackageInfo(activity.getPackageName(), flags);
        PackageInfo target = manager.getPackageArchiveInfo(file.getAbsolutePath(), flags);
        if (target == null || !release.packageName.equals(target.packageName)
                || code(target) != release.versionCode || code(target) <= code(own)
                || !release.versionName.equals(target.versionName)) throw new IllegalStateException("安装包身份或版本不匹配");
        if (!signers(own).equals(signers(target))) throw new IllegalStateException("安装包签名证书与当前应用不一致");
    }

    private static void ready(Activity activity, File archive, ApkUpdatePolicy.Release release) {
        if (activity.isFinishing() || activity.isDestroyed()) return;
        MiuiStyle.applyDialog(new AlertDialog.Builder(activity).setTitle("安装包已校验")
                .setMessage(release.versionName + "（" + release.versionCode + "）\n系统安装将保留本应用已有数据；安装需要你确认。")
                .setNegativeButton("稍后", null).setPositiveButton("安装", (d, w) -> {
                    try {
                        if (!activity.getPackageManager().canRequestPackageInstalls()) {
                            MiuiStyle.applyDialog(new AlertDialog.Builder(activity).setTitle("允许安装应用")
                                    .setMessage("请在系统设置中允许此应用安装更新。返回后点击安装。")
                                    .setNegativeButton("稍后", null).setPositiveButton("打开设置", (permissionDialog, which) -> {
                                        try { activity.startActivity(new Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES, Uri.parse("package:" + activity.getPackageName()))); ready(activity, archive, release); }
                                        catch (Exception error) { message(activity, "无法打开系统设置", "请在系统设置中允许此应用安装未知来源应用，再检查更新。"); }
                                    }).show());
                            return;
                        }
                        // Recheck the privately stored file just before handing it to the installer.
                        // Hash validation runs off the UI thread in download(); only APK parsing is done here.
                        verifyIdentity(activity, archive, release);
                        Uri uri = Uri.parse("content://" + activity.getPackageName() + ".apkupdate/" + archive.getName());
                        Intent install = new Intent(Intent.ACTION_VIEW).setDataAndType(uri, "application/vnd.android.package-archive");
                        install.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
                        install.setClipData(ClipData.newRawUri("verified-apk", uri));
                        activity.startActivity(install);
                    } catch (Exception error) { message(activity, "无法打开安装器", "安装包保持完整。请允许系统安装应用后再试。"); }
                }).show());
    }

    private static void message(Activity activity, String title, String body) {
        if (!activity.isFinishing() && !activity.isDestroyed()) MiuiStyle.applyDialog(new AlertDialog.Builder(activity)
                .setTitle(title).setMessage(body == null ? "应用数据未改变，请稍后重试。" : body).setPositiveButton("知道了", null).show());
    }
}
