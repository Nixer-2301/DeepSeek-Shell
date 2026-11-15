package com.local.deepseekshell;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.graphics.Color;
import android.net.Uri;
import android.os.Bundle;
import android.view.Gravity;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import java.util.concurrent.Future;

/** User-controlled local export for the dedicated official-tool diagnostic APK. */
public final class ToolDiagnosticsActivity extends Activity {
    private static final int CREATE_LOG = 9234;
    private static final String FILE_NAME = "shell-model-flow-diagnostics.jsonl";

    private int dp(int value) { return Math.round(value * getResources().getDisplayMetrics().density); }

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        if (!ToolDiagnostics.isEnabled(this)) { finish(); return; }
        setTitle("模型请求流程诊断");
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setGravity(Gravity.TOP);
        root.setPadding(dp(20), dp(18), dp(20), dp(20));
        TextView title = new TextView(this); title.setText("模型请求流程日志"); title.setTextSize(21); title.setTextColor(Color.rgb(28,31,37));
        root.addView(title, new LinearLayout.LayoutParams(-1, dp(42)));
        TextView note = new TextView(this);
        note.setText("日志仅保存在本机，最多保留 1 MiB。聊天页顶部会实时显示从输入框交互、提示词和附件准备、本机桥接、请求与流式响应到消息保存的过程。日志仅记录阶段、耗时、状态和数量，不记录聊天正文、提示词内容、附件名称、工具参数/结果、API Key 或认证信息。复现问题后导出 JSONL；导出前仍请自行检查。重新开始会清除当前诊断记录。" );
        note.setTextSize(13); note.setTextColor(Color.rgb(104,110,120));
        root.addView(note, new LinearLayout.LayoutParams(-1, -2));
        Button export = button("导出诊断日志");
        export.setOnClickListener(v -> {
            Intent intent = new Intent(Intent.ACTION_CREATE_DOCUMENT);
            intent.addCategory(Intent.CATEGORY_OPENABLE); intent.setType("application/x-ndjson"); intent.putExtra(Intent.EXTRA_TITLE, FILE_NAME);
            startActivityForResult(intent, CREATE_LOG);
        });
        LinearLayout.LayoutParams exportParams = new LinearLayout.LayoutParams(-1, dp(48)); exportParams.topMargin = dp(18); root.addView(export, exportParams);
        Button clear = button("清除并重新开始");
        clear.setOnClickListener(v -> new AlertDialog.Builder(this).setTitle("清除诊断日志？").setMessage("只会删除本机保存的官网工具诊断记录，不会影响聊天、设置或其他数据。")
                .setNegativeButton("取消", null).setPositiveButton("清除", (dialog, which) -> clearLogs()).show());
        LinearLayout.LayoutParams clearParams = new LinearLayout.LayoutParams(-1, dp(48)); clearParams.topMargin = dp(8); root.addView(clear, clearParams);
        setContentView(root); UiMotion.enterPage(this, root);
    }

    private Button button(String label) { Button button = new Button(this); button.setText(label); button.setAllCaps(false); button.setTextSize(14); return button; }

    private void clearLogs() {
        Future<?> future = ToolDiagnostics.clear(getApplicationContext());
        new Thread(() -> {
            try { future.get(); ToolDiagnostics.onMain(() -> Toast.makeText(this, "诊断日志已清除", Toast.LENGTH_SHORT).show()); }
            catch (Exception error) { ToolDiagnostics.onMain(() -> Toast.makeText(this, "清除失败", Toast.LENGTH_LONG).show()); }
        }, "shell-diagnostics-clear").start();
    }

    @Override protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode != CREATE_LOG || resultCode != RESULT_OK || data == null || data.getData() == null) return;
        Uri uri = data.getData(); Future<?> future = ToolDiagnostics.writeExport(getApplicationContext(), uri);
        new Thread(() -> {
            try { future.get(); ToolDiagnostics.onMain(() -> Toast.makeText(this, "诊断日志已导出", Toast.LENGTH_SHORT).show()); }
            catch (Exception error) { ToolDiagnostics.onMain(() -> Toast.makeText(this, "导出失败，请重新选择文件", Toast.LENGTH_LONG).show()); }
        }, "shell-diagnostics-export").start();
    }
}
