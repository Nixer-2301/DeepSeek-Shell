package com.local.deepseekshell;

import android.Manifest;
import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.res.ColorStateList;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.SystemClock;
import android.provider.Settings;
import android.view.Gravity;
import android.view.View;
import android.widget.Button;
import android.text.format.DateUtils;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import com.local.deepseekshell.MigrationArchiveWriter.Step;
import java.io.File;
import java.util.Locale;

/** One-purpose transitional shell: export the current app data and stop. */
public final class MigrationExportActivity extends Activity {
    private static final String STABLE_DOWNLOAD_PAGE = "https://shell.nixer.top/?stable_download=1";
    private static final int BLUE = 0xff0965df, INK = 0xff14243c, MUTED = 0xff57677e;
    private static final Step[] STEPS = Step.values();

    // Only the main thread owns this reference. Rotation or reopening the launcher
    // reconnects to the same export, without keeping the previous Activity alive.
    private static Export active;
    private static final class Export implements MigrationArchiveWriter.Progress {
        final long started = SystemClock.elapsedRealtime();
        volatile Frame latest = new Frame(Step.FILES, "正在扫描本机文件", 0, 0);
        volatile File archive;
        volatile String failure;

        @Override public void update(Step step, String detail, long done, long total) {
            latest = new Frame(step, detail, done, total);
        }

        void start(Context application) {
            new Thread(() -> {
                try {
                    archive = MigrationArchiveWriter.exportToDocuments(application, this);
                } catch (Exception error) {
                    failure = error.getMessage() == null ? error.getClass().getSimpleName() : error.getMessage();
                }
            }, "shell-migration").start();
        }
    }

    private static final class Frame {
        final Step step;
        final String detail;
        final long done, total;
        Frame(Step step, String detail, long done, long total) {
            this.step = step;
            this.detail = detail;
            this.done = done;
            this.total = total;
        }
    }

    private final TextView[] rows = new TextView[STEPS.length];
    private LinearLayout panel, tracker;
    private TextView status, stage, detail, amount;
    private ProgressBar bar;
    private TextView clock;
    private long displayedSeconds = -1;
    private Button action;
    private String savedPath;
    private boolean resumed, permissionLaunched;
    private Frame displayed;
    private final Runnable refresh = this::render;

    @Override public void onCreate(Bundle state) {
        super.onCreate(state);
        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(true);
        scroll.setBackgroundColor(0xffffffff);
        panel = column();
        panel.setGravity(Gravity.CENTER_VERTICAL);
        panel.setPadding(dp(30), dp(28), dp(30), dp(28));
        scroll.addView(panel);

        LinearLayout header = new LinearLayout(this);
        header.setGravity(Gravity.CENTER_VERTICAL);
        ImageView icon = new ImageView(this);
        icon.setImageDrawable(getApplicationInfo().loadIcon(getPackageManager()));
        header.addView(icon, new LinearLayout.LayoutParams(dp(46), dp(46)));
        TextView title = text(23, INK);
        title.setText("数据迁移");
        title.setTypeface(Typeface.DEFAULT_BOLD);
        title.setPadding(dp(12), 0, 0, 0);
        header.addView(title);
        panel.addView(header, row(0));

        tracker = column();
        panel.addView(tracker, row(26));
        LinearLayout heading = new LinearLayout(this);
        heading.setGravity(Gravity.CENTER_VERTICAL);
        stage = text(16, BLUE);
        stage.setTypeface(Typeface.DEFAULT_BOLD);
        heading.addView(stage, new LinearLayout.LayoutParams(0, -2, 1));
        clock = text(14, MUTED);
        heading.addView(clock);
        tracker.addView(heading, row(0));
        bar = new ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal);
        bar.setMax(1000);
        bar.setProgressTintList(ColorStateList.valueOf(BLUE));
        bar.setIndeterminateTintList(ColorStateList.valueOf(BLUE));
        tracker.addView(bar, row(10));
        detail = text(16, INK);
        tracker.addView(detail, row(8));
        amount = text(14, MUTED);
        tracker.addView(amount, row(4));
        for (int i = 0; i < rows.length; i++) {
            rows[i] = text(16, MUTED);
            tracker.addView(rows[i], row(i == 0 ? 22 : 10));
        }
        tracker.setVisibility(View.GONE);

        status = text(15, MUTED);
        status.setLineSpacing(dp(3), 1);
        panel.addView(status, row(22));
        action = new Button(this);
        action.setTextColor(0xffffffff);
        action.setBackgroundTintList(ColorStateList.valueOf(BLUE));
        panel.addView(action, row(16));
        setContentView(scroll);
        action.setOnClickListener(view -> {
            if (savedPath != null) openDownloadPage();
            else requestAccessOrExport();
        });
        if (state != null) savedPath = state.getString("savedPath");
        if (active != null) showTracker();
        else if (savedPath != null) showSuccess();
        else requestAccessOrExport();
    }

    private int dp(int value) { return Math.round(value * getResources().getDisplayMetrics().density); }
    private LinearLayout column() {
        LinearLayout result = new LinearLayout(this);
        result.setOrientation(LinearLayout.VERTICAL);
        return result;
    }
    private LinearLayout.LayoutParams row(int top) {
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(-1, -2);
        params.topMargin = dp(top);
        return params;
    }
    private TextView text(int size, int color) {
        TextView view = new TextView(this);
        view.setTextSize(size);
        view.setTextColor(color);
        return view;
    }

    @Override protected void onSaveInstanceState(Bundle state) {
        super.onSaveInstanceState(state);
        state.putString("savedPath", savedPath);
    }

    @Override public void onResume() {
        super.onResume();
        resumed = true;
        if (active != null) showTracker();
        else if (permissionLaunched && hasAccess()) export();
    }

    @Override protected void onPause() {
        resumed = false;
        panel.removeCallbacks(refresh);
        super.onPause();
    }

    private boolean hasAccess() {
        if (Build.VERSION.SDK_INT >= 30) return Environment.isExternalStorageManager();
        return checkSelfPermission(Manifest.permission.WRITE_EXTERNAL_STORAGE) == PackageManager.PERMISSION_GRANTED;
    }

    private void requestAccessOrExport() {
        if (active != null || savedPath != null) return;
        if (hasAccess()) { export(); return; }
        if (Build.VERSION.SDK_INT >= 30) {
            status.setText("请允许访问文件，以便将备份写入 Documents。授权后返回这里即可开始导出。");
            action.setText("授予文件访问权限");
            permissionLaunched = true;
            try {
                startActivity(new Intent(Settings.ACTION_MANAGE_APP_ALL_FILES_ACCESS_PERMISSION,
                        Uri.parse("package:" + getPackageName())));
            } catch (Exception unavailable) {
                startActivity(new Intent(Settings.ACTION_MANAGE_ALL_FILES_ACCESS_PERMISSION));
            }
        } else {
            status.setText("需要存储权限，才能把备份写入 Documents。");
            action.setText("授予存储权限");
            requestPermissions(new String[]{Manifest.permission.READ_EXTERNAL_STORAGE, Manifest.permission.WRITE_EXTERNAL_STORAGE}, 9141);
        }
    }

    @Override public void onRequestPermissionsResult(int requestCode, String[] permissions, int[] results) {
        super.onRequestPermissionsResult(requestCode, permissions, results);
        if (requestCode == 9141) {
            if (hasAccess()) export();
            else { status.setText("未获得存储权限，尚未导出数据。"); action.setText("重新授权"); }
        }
    }

    private void export() {
        if (active != null || savedPath != null) return;
        permissionLaunched = false;
        active = new Export();
        active.start(getApplicationContext());
        showTracker();
    }

    private void showTracker() {
        action.setVisibility(View.GONE);
        tracker.setVisibility(View.VISIBLE);
        panel.setKeepScreenOn(true);
        status.setText("聊天记录较多时可能需要几分钟，请勿关闭应用。校验通过后会自动打开正式版下载页。");
        if (resumed) render();
    }

    // Sample the newest worker snapshot rather than queueing one UI event per file or ZIP chunk.
    private void render() {
        panel.removeCallbacks(refresh);
        Export job = active;
        if (!resumed || job == null) return;
        if (job.archive != null || job.failure != null) {
            active = null;
            panel.setKeepScreenOn(false);
            tracker.setVisibility(View.GONE);
            action.setVisibility(View.VISIBLE);
            if (job.archive != null) {
                savedPath = job.archive.getAbsolutePath();
                showSuccess();
                openDownloadPage();
            } else {
                status.setText("导出失败 · " + job.latest.step.title + "\n" + job.failure
                        + "\n\n本机原始数据未修改，请检查权限和存储空间后重试。");
                action.setText("重试导出");
            }
            return;
        }
        long seconds = (SystemClock.elapsedRealtime() - job.started) / 1000L;
        if (displayedSeconds != seconds) {
            displayedSeconds = seconds;
            clock.setText("已用时 " + DateUtils.formatElapsedTime(seconds));
        }
        Frame frame = job.latest;
        if (frame != displayed) {
            int index = frame.step.ordinal();
            if (displayed == null || displayed.step != frame.step) {
                stage.setText("步骤 " + (index + 1) + " / " + STEPS.length);
                for (int i = 0; i < rows.length; i++) {
                    rows[i].setText((i < index ? "✓" : Integer.toString(i + 1)) + "    " + STEPS[i].title);
                    rows[i].setTextColor(i == index ? BLUE : i < index ? 0xff08765e : MUTED);
                    rows[i].setTypeface(i == index ? Typeface.DEFAULT_BOLD : Typeface.DEFAULT);
                }
            }
            detail.setText(frame.detail);
            bar.setIndeterminate(frame.total <= 0);
            if (frame.total > 0) {
                bar.setProgress((int) (frame.done * bar.getMax() / frame.total));
                String count = frame.step.unit.isEmpty() ? byteCount(frame.done, frame.total)
                        : frame.done + " / " + frame.total + " " + frame.step.unit;
                amount.setText(count + "   ·   " + (frame.done * 100 / frame.total) + "%");
            } else amount.setText("处理中…");
            displayed = frame;
        }
        panel.postDelayed(refresh, 160);
    }

    private static String byteCount(long done, long total) {
        if (total < 1024) return done + " / " + total + " B";
        double scale = total < 1048576 ? 1024 : 1048576;
        return String.format(Locale.US, "%.1f / %.1f %s", done / scale, total / scale, scale == 1024 ? "KB" : "MB");
    }

    private void showSuccess() {
        status.setText("数据已导出并校验。\n\n" + savedPath
                + "\n\n请安装带新版导入器的正式版，确认恢复完整后再清理 ZIP。API Key 未导出，需在正式版重新填写。");
        action.setText("重新打开正式版下载页");
    }

    private void openDownloadPage() {
        try {
            startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse(STABLE_DOWNLOAD_PAGE)));
        } catch (Exception unavailable) {
            status.setText("数据已导出并校验。\n\n" + savedPath + "\n\n请在浏览器中打开：\n" + STABLE_DOWNLOAD_PAGE);
        }
    }
}
