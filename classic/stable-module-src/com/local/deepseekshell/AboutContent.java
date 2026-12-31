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
        layout.addView(MarketUi.text(activity,"对话记忆默认关闭。开启后才会加载、保存或调用记忆。",14,MarketUi.MUTED),MarketUi.spaced(activity,-2,16));
        layout.addView(ChatFeatures.toggle(activity,"对话记忆",ChatFeatures.MEMORY),MarketUi.spaced(activity,-2,8));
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
        TextView importRecord = MarketUi.action(activity, "导入聊天记录", false);
        importRecord.setContentDescription("数据管理：导入聊天记录");
        LinearLayout.LayoutParams importParams = new LinearLayout.LayoutParams(-1, -2);
        importParams.topMargin = MarketUi.dp(activity, 8);
        layout.addView(importRecord, importParams);
        importRecord.setOnClickListener(v -> {
            Activity owner = dataOwner.get();
            if (owner == null) owner = activity;
            try { owner.startActivity(new Intent(owner, DataManagementActivity.class).putExtra(DataManagementActivity.EXTRA_IMPORT_SINGLE, true)); }
            catch (RuntimeException error) { Toast.makeText(owner, "无法打开导入：" + error.getMessage(), Toast.LENGTH_SHORT).show(); }
        });
        if (ToolDiagnostics.isEnabled(activity)) {
            TextView diagnostics = MarketUi.action(activity, "模型请求流程日志", false);
            diagnostics.setContentDescription("查看并导出模型请求流程日志");
            LinearLayout.LayoutParams diagnosticsParams = new LinearLayout.LayoutParams(-1, -2);
            diagnosticsParams.topMargin = MarketUi.dp(activity, 8);
            layout.addView(diagnostics, diagnosticsParams);
            diagnostics.setOnClickListener(v -> activity.startActivity(new Intent(activity, ToolDiagnosticsActivity.class)));
        }
        layout.addView(MarketUi.text(activity, "协议与数据", 16, MarketUi.TEXT), MarketUi.spaced(activity, -2, 22));
        for (String[] document : new String[][]{{"用户协议", "user-agreement.md"}, {"数据条规", "data-policy.md"}}) {
            TextView button = MarketUi.action(activity, document[0], false);
            button.setContentDescription("阅读" + document[0]);
            layout.addView(button, MarketUi.spaced(activity, -2, 8));
            button.setOnClickListener(v -> AboutDocuments.show(activity, document[0], document[1]));
        }
        DonationCode.append(activity, layout);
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
        String version = "1.2.0-dev-5";
        long code = 151;
        boolean dev = true;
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
                + "欢迎使用 DeepSeek Shell v1.2.0\n"
                + "官方网站 shell.nixer.top\n"
                + "v1.2.0 更新内容\n"
                + "- 新增：接入Shell人设市场\n"
                + "- 新增：隐式工具调用\n"
                + "- 新增：API下的Web端思考展示逻辑\n"
                + "- 新增：API适配DeepSeek的搜索接口（仅支持DeepSeek端点）\n"
                + "- 新增：增加了模型可调用工具\n"
                + "- 新增：优化设置项排序\n"
                + "- 新增：增强记忆功能及可视化记忆\n"
                + "\\-修复：工具调用优化\n"
                + "- 新增：美化功能（实验性）\n"
                + "- 新增：HTTP错误将按照错误码进行对照并悬浮窗提醒\n"
                + "\\-修复：API下无法删除对话\n"
                + "\\-修复：Response API无法使用\n"
                + "\\-修复：工具调用不支持Input键入文字\n"
                + "\\-修复：自定义背景下美化头像消失 /2\n"
                + "\\-修复：自定义背景无法添加\n"
                + "- 新增：深色模式（随左侧菜单设置变化，自动检测，有些延迟）\n"
                + "\\-修复：API模式下有限流逻辑\n"
                + "\\-修复：API模式下搜索后无法继续思考（多轮搜索）\n"
                + "\\-修复：附近有500个限制且极易到达，现在没限制了\n"
                + "- 新增：记忆向量模型现在支持llama本地部署（需要几百MB的内存）\n"
                + "- 新增：Claude和ChatGPT美化\n"
                + "- 新增：贡献者名单，感谢对该项目的捐赠\n"
                + "- 新增：API页面直接选择模型（列表）\n"
                + "- 新增：从本地添加人设，不经过人设市场服务器\n"
                + "- 新增：共同设定AI与用户的人设\n"
                + "- 新增：捐赠名单（捐赠渠道请见下图，理性捐赠，实在感谢）\n"
                + "- 新增：把提示词换了一下，推荐选新一代破甲\n"
                + "- 新增：内置文笔和X商提升这两个Skill，内置可删\n"
                + "\\-删除：一些冗余的且用处不大的功能\n"
                + "\\-修复：官网连续工具调用无法使用\n"
                + "\\-修复：多轮工具调用上限与附件失败恢复\n"
                + "\\-修复：工具调用\n"
                + "- 新增：官网账号可直接更换\n"
                + "- 新增：API续聊\n"
                + "- 新增：更好的ChatGPT和Claude美化\n"
                + "- 新增：点击两次标题回到对话最上方\n"
                + "- 新增：防封引擎\n"
                + "\\-修复：本机通道超时\n"
                + "- 优化：提升性能，减少不必要的开销\n"
                + "- 新增：结构化回复（仅限API）\n\n"
                + "禁止转卖，欢迎免费分享二转！！\n"
                + "欢迎你通过下方的按钮添加官方的交流群\n"
                + "本软件完全免费，禁止倒卖!!!\n"
                + "若您是通过非官方渠道（官网，交流群群文件等与Nixer相关的渠道）下载，请添加下方群聊获取官方版本，我们不对非官方渠道的版本的安全做保障，您的数据可能泄露到其他未经验证的服务器。\n\n"
                + "对于更新：\n"
                + "1.1.9版本可以直接更新至1.2.0，包名变化，API Key等数据为了保护隐私需要重新填写，聊天记录直接继承。\n"
                + "1.2.0开发版本需要到关于导出数据，或下载迁移安装包（shell.nixer.top/move.apk）将数据导出至指定目录，正式版会读取相应位置的数据。\n\n"
                + "使用说明\n"
                + "• 官网模式访问 DeepSeek 官网，API 模式访问你配置的 HTTPS 接口。\n"
                + "• 用户消息和剧情优先于后台提示词、SKILL 命令说明与记忆。\n"
                + "• 数据保存在应用内；覆盖安装会保留。卸载前请导出备份。\n"
                + "• 更新检查只读取版本元数据，不发送 API Key 或聊天内容。\n\n"
                + "制作@Nixer\n本软件完全免费";
    }
}
