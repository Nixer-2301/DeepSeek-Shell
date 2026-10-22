package com.local.deepseekshell;

import android.content.Context;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.net.Uri;
import android.content.pm.PackageInfo;
import android.os.Build;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.lang.ref.WeakReference;
import android.widget.Toast;

public final class AboutContent {
    private AboutContent() {}
    private static volatile WeakReference<Activity> dataOwner = new WeakReference<>(null);
    private static final String[] GROUP_NAMES = {"NixerのAI交流群", "NixerのAI交流2群"};
    private static final String[] GROUP_NUMBERS = {"1121692703", "1126866896"};
    private static final String[] GROUP_KEYS = {"DLYTLq3A-i5qtFWZFYuLNli4GXQJNP7A", "0w9qZsevFBbALA7kkGvac6j3yOVgZpVG"};

    public static LinearLayout view(Activity activity) {
        if (!(activity instanceof AboutActivity)) dataOwner = new WeakReference<>(activity);
        LinearLayout layout = new LinearLayout(activity);
        layout.setOrientation(LinearLayout.VERTICAL);
        int padding = MarketUi.dp(activity, 18);
        layout.setPadding(padding, padding, padding, padding);
        TextView text = MarketUi.text(activity, text(activity), 14, MarketUi.TEXT);
        text.setTextIsSelectable(true);
        layout.addView(text);
        TextView heading = MarketUi.text(activity, "交流与反馈", 16, MarketUi.TEXT);
        LinearLayout.LayoutParams titleParams = new LinearLayout.LayoutParams(-1, -2);
        titleParams.topMargin = MarketUi.dp(activity, 22);
        titleParams.bottomMargin = MarketUi.dp(activity, 8);
        layout.addView(heading, titleParams);
        for (int i = 0; i < GROUP_KEYS.length; i++) {
            final int index = i;
            TextView button = MarketUi.action(activity, GROUP_NAMES[i] + "\n" + GROUP_NUMBERS[i] + " · 点击加入", false);
            button.setContentDescription("加入" + GROUP_NAMES[i] + "，群号 " + GROUP_NUMBERS[i]);
            LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(-1, -2);
            params.topMargin = MarketUi.dp(activity, 8);
            layout.addView(button, params);
            button.setOnClickListener(v -> joinGroup(activity, index));
        }
        TextView feedback = MarketUi.action(activity, "问题反馈", false);
        feedback.setContentDescription("提交问题反馈");
        layout.addView(feedback, MarketUi.spaced(activity, -2, 12));
        feedback.setOnClickListener(v -> AppFeedback.show(activity));
        TextView dataHeading = MarketUi.text(activity, "数据管理", 16, MarketUi.TEXT);
        LinearLayout.LayoutParams dataTitleParams = new LinearLayout.LayoutParams(-1, -2);
        dataTitleParams.topMargin = MarketUi.dp(activity, 22);
        dataTitleParams.bottomMargin = MarketUi.dp(activity, 8);
        layout.addView(dataHeading, dataTitleParams);
        TextView export = MarketUi.action(activity, "导出聊天记录", false);
        export.setContentDescription("数据管理：导出聊天记录");
        LinearLayout.LayoutParams exportParams = new LinearLayout.LayoutParams(-1, -2);
        layout.addView(export, exportParams);
        export.setOnClickListener(v -> {
            Activity owner = dataOwner.get();
            if (owner == null) owner = activity;
            try { owner.startActivity(new Intent(owner, DataManagementActivity.class)); }
            catch (RuntimeException error) { Toast.makeText(owner, "无法打开数据管理：" + error.getMessage(), Toast.LENGTH_SHORT).show(); }
        });
        return layout;
    }

    static Activity dataOwner() { return dataOwner.get(); }
    static void setDataOwner(Activity activity) { if (activity != null) dataOwner = new WeakReference<>(activity); }

    static Uri groupUri(int index) {
        return Uri.parse("mqqopensdkapi://bizAgent/qm/qr?url=http%3A%2F%2Fqm.qq.com%2Fcgi-bin%2Fqm%2Fqr%3Ffrom%3Dapp%26p%3Dandroid%26jump_from%3Dwebapi%26k%3D" + GROUP_KEYS[index]);
    }

    static void joinGroup(Activity activity, int index) {
        try {
            // No NEW_TASK: pressing Back in QQ returns to Shell.
            activity.startActivity(new Intent(Intent.ACTION_VIEW, groupUri(index)));
        } catch (Exception unavailable) {
            AlertDialog dialog = new AlertDialog.Builder(activity)
                    .setTitle(GROUP_NAMES[index])
                    .setMessage("未能打开 QQ，请在 QQ 中搜索群号：" + GROUP_NUMBERS[index])
                    .setPositiveButton("复制群号", (d, which) -> {
                        ClipboardManager clipboard = (ClipboardManager) activity.getSystemService(Context.CLIPBOARD_SERVICE);
                        if (clipboard != null) {
                            clipboard.setPrimaryClip(ClipData.newPlainText("QQ群号", GROUP_NUMBERS[index]));
                            Toast.makeText(activity, "群号已复制", Toast.LENGTH_SHORT).show();
                        }
                    }).setNegativeButton("关闭", null).show();
            MiuiStyle.applyDialog(dialog);
        }
    }
    public static String text() {
        return text(null);
    }

    /** Build-channel-aware about text; the APK package is the source of truth. */
    public static String text(Context context) {
        String version = "1.2.0-dev-4";
        long code = 146;
        boolean dev = false;
        if (context != null) {
            try {
                PackageInfo info = context.getPackageManager().getPackageInfo(context.getPackageName(), 0);
                if (info.versionName != null) version = info.versionName;
                code = Build.VERSION.SDK_INT >= 28 ? info.getLongVersionCode() : info.versionCode;
                dev = context.getPackageName().endsWith(".dev");
            } catch (Exception ignored) {}
        }
        String channel = dev ? "开发版" : "稳定版";
        return "DeepSeek Shell Free" + (dev ? " Dev" : "") + "\n"
                + channel + " " + version + " · 内部版本 " + code + "\n"
                + "更新通道：" + (dev ? "Dev" : "Stable") + "\n\n"
                + "v1.2.0更新内容\n"
                + "- 接入Shell人设市场 // Dev-1\n"
                + "- 隐式工具调用 // Dev-2\n"
                + "- API下的Web端思考展示逻辑\n"
                + "- API适配DeepSeek的搜索接口（仅支持DeepSeek端点）\n"
                + "- 增加了模型可调用工具 // Dev-3\n"
                + "- 优化设置项\n"
                + "- 增强记忆功能及可视化记忆\n\n"
                + "以往更新内容\n"
                + "- 太多了懒得写（doge）\n"
                + "另外，更新内容其实有这篇更新内容.txt\n"
                + "我希望应用多一点活人味，GPT在写的时候感觉毫无感情，像是个机器人一样\n"
                + "要是能让用户能在用软件的过程中为软件的设计而笑\n"
                + "以后会埋入很多很多的彩蛋和好玩的内容~\n"
                + "不要拿去售卖，二改哦\n\n"
                + "使用说明\n"
                + "• 官网模式访问 DeepSeek 官网，API 模式访问你配置的 HTTPS 接口。\n"
                + "• 用户消息和剧情优先于后台提示词、SKILL 命令说明与记忆。\n"
                + "• 数据保存在应用内；覆盖安装会保留。卸载前请导出备份。\n"
                + "• 更新检查只读取版本元数据，不发送 API Key 或聊天内容。\n\n"
                + "制作@Nixer\n本软件完全免费";
    }
}
