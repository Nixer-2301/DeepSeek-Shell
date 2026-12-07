package com.local.deepseekshell;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.SystemClock;
import android.text.InputType;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.animation.LinearInterpolator;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.text.DateFormat;
import java.util.Arrays;
import java.util.Date;
import org.json.JSONObject;

final class AccountHealthPage {
    private static final String[] TITLES = {"官网登录", "改进模型", null, "内容审核", "官网额度"};
    private final Activity owner;
    private final TextView[] status = new TextView[TITLES.length];
    private final TextView[] mute = new TextView[TITLES.length];
    private final LinearLayout body;
    private final TextView heading;
    private final TextView subtitle;
    private final TextView reset;
    private final TextView resumePrompts;
    private final TextView protection;
    private final TextView timeline;
    private final TextView badgeLabel;
    private final TextView trainingBadge;
    private final TextView trainingRead;
    private final TextView trainingDisable;
    private final TextView drawerToggle;
    private final TextView drawerSummary;
    private final LinearLayout drawerContent;
    private final TextView latencyLatest;
    private final TextView latencySummary;
    private final TextView latencyNote;
    private final TextView networkNote;
    private final LatencyChart latencyChart;
    private final Shield shield;
    private Dialog dialog;
    private String trainingNote = "";
    private long lastTrainingWrite;
    private boolean trainingBusy;
    private boolean drawerExpanded;

    static void show(Activity owner) { new AccountHealthPage(owner).open(); }

    private AccountHealthPage(Activity owner) {
        this.owner = owner;
        body = MarketUi.vertical(owner);
        int pad = MarketUi.dp(owner, 16);
        body.setPadding(pad, 0, pad, pad);

        // 1. Compact Hero card: 3D upgraded classic shield + status + inline actions
        LinearLayout hero = panel();
        FrameLayout stage = new FrameLayout(owner);
        shield = new Shield(owner);
        stage.addView(shield, new FrameLayout.LayoutParams(-1, MarketUi.dp(owner, 176)));
        badgeLabel = pill("", MarketUi.ACCENT, MarketUi.SURFACE);
        FrameLayout.LayoutParams badgeLp = new FrameLayout.LayoutParams(-2, -2, Gravity.TOP | Gravity.START);
        badgeLp.setMargins(MarketUi.dp(owner, 2), MarketUi.dp(owner, 2), 0, 0);
        stage.addView(badgeLabel, badgeLp);
        hero.addView(stage, new LinearLayout.LayoutParams(-1, MarketUi.dp(owner, 176)));

        heading = MarketUi.text(owner, "", 16, MarketUi.TEXT);
        heading.setTypeface(null, Typeface.BOLD);
        heading.setGravity(Gravity.CENTER);
        hero.addView(heading, MarketUi.spaced(owner, -2, 2));

        subtitle = MarketUi.text(owner, "", 12.5f, MarketUi.MUTED);
        subtitle.setGravity(Gravity.CENTER);
        hero.addView(subtitle, MarketUi.spaced(owner, -2, 3));

        LinearLayout heroActions = new LinearLayout(owner);
        heroActions.setOrientation(LinearLayout.HORIZONTAL);
        TextView rescan = compactAction("重新体检", true, () -> { refresh(); refreshLatency(); shield.scan(); });
        heroActions.addView(rescan, new LinearLayout.LayoutParams(0, -2, 1f));
        hero.addView(heroActions, MarketUi.spaced(owner, -2, 10));

        LinearLayout actionsPanel = panel();
        LinearLayout latencyHead = rowHeader("DeepSeek 响应延迟");
        latencyLatest = pill("", MarketUi.ACCENT, MarketUi.SURFACE);
        latencyHead.addView(latencyLatest);
        actionsPanel.addView(latencyHead);
        latencyNote = MarketUi.text(owner, "", 12, MarketUi.MUTED);
        actionsPanel.addView(latencyNote, MarketUi.spaced(owner, -2, 3));
        latencyChart = new LatencyChart(owner);
        actionsPanel.addView(latencyChart, MarketUi.spaced(owner, 66, 6));
        latencySummary = MarketUi.text(owner, "", 12, MarketUi.MUTED);
        actionsPanel.addView(latencySummary, MarketUi.spaced(owner, -2, 4));

        // 3. Collapsible passive monitoring drawer (Login / Moderation / Quota + recent 10 observations)
        LinearLayout drawerPanel = panel();
        LinearLayout drawerHeader = new LinearLayout(owner);
        drawerHeader.setOrientation(LinearLayout.HORIZONTAL);
        drawerHeader.setGravity(Gravity.CENTER_VERTICAL);
        LinearLayout drawerTitles = MarketUi.vertical(owner);
        TextView drawerName = MarketUi.text(owner, "后台被动监测收纳箱", 14.5f, MarketUi.TEXT);
        drawerName.setTypeface(null, Typeface.BOLD);
        drawerTitles.addView(drawerName);
        drawerSummary = MarketUi.text(owner, "", 12, MarketUi.MUTED);
        drawerTitles.addView(drawerSummary, MarketUi.spaced(owner, -2, 3));
        drawerHeader.addView(drawerTitles, new LinearLayout.LayoutParams(0, -2, 1f));
        drawerToggle = MarketUi.text(owner, "展开 ▾", 12.5f, MarketUi.ACCENT);
        drawerToggle.setTypeface(null, Typeface.BOLD);
        drawerToggle.setPadding(MarketUi.dp(owner, 8), MarketUi.dp(owner, 4), MarketUi.dp(owner, 2), MarketUi.dp(owner, 4));
        drawerHeader.addView(drawerToggle);
        drawerHeader.setOnClickListener(v -> {
            drawerExpanded = !drawerExpanded;
            updateDrawerVisibility();
        });
        drawerPanel.addView(drawerHeader);

        drawerContent = MarketUi.vertical(owner);
        drawerContent.setVisibility(View.GONE);
        drawerContent.addView(divider(), MarketUi.spaced(owner, MarketUi.dp(owner, 1), 10));
        protection = MarketUi.text(owner, "", 12.5f, MarketUi.MUTED);
        drawerContent.addView(protection, MarketUi.spaced(owner, -2, 8));
        resumePrompts = compactAction("恢复预注入提示词", false, this::confirmResumePrompts);
        drawerContent.addView(resumePrompts, MarketUi.spaced(owner, -2, 8));
        reset = compactAction("确认已搁置 3 天，清除本机提醒", false, this::confirmReset);
        drawerContent.addView(reset, MarketUi.spaced(owner, -2, 8));
        TextView privacy = MarketUi.text(owner, "官网实测超过 400 ms 时，应用会限频查询 IPinfo。检测到地区不匹配的机房后，才查询 IPPure。检测到的是访问查询服务的出口，不一定与官网相同。", 12, MarketUi.MUTED);
        drawerContent.addView(privacy, MarketUi.spaced(owner, -2, 8));
        networkNote = MarketUi.text(owner, "", 12, MarketUi.MUTED);
        drawerContent.addView(networkNote, MarketUi.spaced(owner, -2, 4));
        drawerContent.addView(miniChip("配置 IPinfo Core", false, this::configureIpinfo),
                MarketUi.spaced(owner, -2, 4));
        drawerContent.addView(divider(), MarketUi.spaced(owner, MarketUi.dp(owner, 1), 8));
        LinearLayout trainingBlock = MarketUi.vertical(owner);
        LinearLayout trainingHead = rowHeader(TITLES[1]);
        trainingBadge = pill("待读取", MarketUi.MUTED, MarketUi.SURFACE);
        trainingHead.addView(trainingBadge);
        trainingBlock.addView(trainingHead);
        status[1] = MarketUi.text(owner, "", 12.5f, MarketUi.MUTED);
        trainingBlock.addView(status[1], MarketUi.spaced(owner, -2, 4));
        LinearLayout trainingBtns = new LinearLayout(owner);
        trainingBtns.setOrientation(LinearLayout.HORIZONTAL);
        trainingDisable = miniChip("关闭改进模型", true, this::confirmDisableTraining);
        trainingRead = miniChip("检查当前状态", false, this::readTraining);
        mute[1] = miniChip("取消提醒", false, () -> { AccountHealth.toggle(owner, 1); refresh(); });
        addChip(trainingBtns, trainingDisable, true);
        addChip(trainingBtns, trainingRead, true);
        addChip(trainingBtns, mute[1], false);
        trainingBlock.addView(trainingBtns, MarketUi.spaced(owner, -2, 8));
        drawerContent.addView(trainingBlock, MarketUi.spaced(owner, -2, 8));
        drawerContent.addView(divider(), MarketUi.spaced(owner, MarketUi.dp(owner, 1), 8));
        addPassiveRow(drawerContent, 0, "查看登录建议", "官网登录",
                "回到官网确认登录状态。若官网显示明确限制，请使用官网提供的帮助渠道。");
        drawerContent.addView(divider(), MarketUi.spaced(owner, MarketUi.dp(owner, 1), 8));
        addPassiveRow(drawerContent, 3, "查看审核建议", "内容审核",
                "如果官网提示内容不符合规则，请停止重复提交，并查看官网提示。");
        drawerContent.addView(divider(), MarketUi.spaced(owner, MarketUi.dp(owner, 1), 8));
        addPassiveRow(drawerContent, 4, "查看额度建议", "官网额度",
                "额度用尽后请等待官网页面提示恢复，再继续使用。");
        drawerContent.addView(divider(), MarketUi.spaced(owner, MarketUi.dp(owner, 1), 8));

        TextView recentTitle = MarketUi.text(owner, "最近观测（仅本机）", 13.5f, MarketUi.TEXT);
        recentTitle.setTypeface(null, Typeface.BOLD);
        drawerContent.addView(recentTitle, MarketUi.spaced(owner, -2, 8));
        timeline = MarketUi.text(owner, "", 12, MarketUi.MUTED);
        drawerContent.addView(timeline, MarketUi.spaced(owner, -2, 4));
        drawerPanel.addView(drawerContent);
    }

    private void addPassiveRow(LinearLayout container, int item, String tipLabel, String tipTitle, String tipBody) {
        LinearLayout row = MarketUi.vertical(owner);
        LinearLayout head = rowHeader(TITLES[item]);
        LinearLayout rowActions = new LinearLayout(owner);
        rowActions.setOrientation(LinearLayout.HORIZONTAL);
        TextView tip = miniChip(tipLabel, false, () -> advice(tipTitle, tipBody));
        mute[item] = miniChip("取消提醒", false, () -> { AccountHealth.toggle(owner, item); refresh(); });
        addChip(rowActions, tip, true);
        addChip(rowActions, mute[item], false);
        head.addView(rowActions);
        row.addView(head);
        status[item] = MarketUi.text(owner, "", 12.5f, MarketUi.MUTED);
        row.addView(status[item], MarketUi.spaced(owner, -2, 4));
        container.addView(row, MarketUi.spaced(owner, -2, 8));
    }

    private void updateDrawerVisibility() {
        drawerContent.setVisibility(drawerExpanded ? View.VISIBLE : View.GONE);
        drawerToggle.setText(drawerExpanded ? "收起 ▴" : "展开 ▾");
    }

    private void open() {
        refresh();
        refreshLatency();
        dialog = ShellPage.show(owner, "防封引擎", body);
        AccountHealth.listen(owner, this::refresh, this::refreshLatency);
        dialog.setOnDismissListener(d -> {
            AccountHealth.listen(owner, null, null);
            shield.stop();
        });
        shield.scan();
    }

    private LinearLayout panel() {
        LinearLayout frame = MarketUi.vertical(owner);
        frame.setBackground(MarketUi.shape(owner, MarketUi.BACKGROUND, 20));
        int pad = MarketUi.dp(owner, 13);
        frame.setPadding(pad, pad, pad, pad);
        body.addView(frame, MarketUi.spaced(owner, -2, 9));
        return frame;
    }

    private LinearLayout rowHeader(String title) {
        LinearLayout head = new LinearLayout(owner);
        head.setOrientation(LinearLayout.HORIZONTAL);
        head.setGravity(Gravity.CENTER_VERTICAL);
        TextView name = MarketUi.text(owner, title, 14.5f, MarketUi.TEXT);
        name.setTypeface(null, Typeface.BOLD);
        head.addView(name, new LinearLayout.LayoutParams(0, -2, 1f));
        return head;
    }

    private View divider() {
        View line = new View(owner);
        line.setBackgroundColor(MarketUi.BORDER);
        return line;
    }

    private TextView pill(String label, int textColor, int bgColor) {
        TextView view = MarketUi.text(owner, label, 11, textColor);
        view.setTypeface(null, Typeface.BOLD);
        int hPad = MarketUi.dp(owner, 8), vPad = MarketUi.dp(owner, 3);
        view.setPadding(hPad, vPad, hPad, vPad);
        view.setBackground(MarketUi.shape(owner, bgColor, 12));
        return view;
    }

    private TextView compactAction(String title, boolean primary, Runnable run) {
        TextView view = MarketUi.text(owner, title, 13.5f, primary ? Color.WHITE : MarketUi.ACCENT);
        view.setGravity(Gravity.CENTER);
        view.setTypeface(null, Typeface.BOLD);
        view.setMinHeight(MarketUi.dp(owner, 42));
        view.setPadding(MarketUi.dp(owner, 12), MarketUi.dp(owner, 8), MarketUi.dp(owner, 12), MarketUi.dp(owner, 8));
        MarketUi.clickable(view, primary ? MarketUi.ACCENT : MarketUi.SOFT, 14);
        view.setOnClickListener(v -> run.run());
        return view;
    }

    private TextView miniChip(String title, boolean primary, Runnable run) {
        TextView view = MarketUi.text(owner, title, 12, primary ? Color.WHITE : MarketUi.ACCENT);
        view.setGravity(Gravity.CENTER);
        view.setTypeface(null, Typeface.BOLD);
        view.setMinHeight(MarketUi.dp(owner, 32));
        view.setPadding(MarketUi.dp(owner, 10), MarketUi.dp(owner, 5), MarketUi.dp(owner, 10), MarketUi.dp(owner, 5));
        MarketUi.clickable(view, primary ? MarketUi.ACCENT : MarketUi.SOFT, 10);
        view.setOnClickListener(v -> run.run());
        return view;
    }

    private void addChip(LinearLayout row, TextView chip, boolean rightGap) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-2, -2);
        if (rightGap) lp.rightMargin = MarketUi.dp(owner, 6);
        row.addView(chip, lp);
    }

    private void advice(String title, String message) {
        AlertDialog alert = new AlertDialog.Builder(owner)
                .setTitle(title).setMessage(message).setPositiveButton("我知道了", null).show();
        MiuiStyle.applyDialog(alert);
    }

    private void readTraining() {
        if (trainingBusy || !AccountHealth.officialMode(owner)) return;
        trainingBusy = true;
        trainingNote = "正在读取官网设置…";
        refresh();
        AccountHealth.trainingControl(owner, "read", raw -> owner.runOnUiThread(() -> {
            if (dialog == null || !dialog.isShowing() || owner.isDestroyed()) return;
            trainingBusy = false;
            applyTrainingResult(raw, false);
            refresh();
        }));
    }

    private void confirmDisableTraining() {
        if (trainingBusy || !AccountHealth.officialMode(owner)) return;
        long now = android.os.SystemClock.elapsedRealtime();
        if (lastTrainingWrite != 0 && now - lastTrainingWrite < 10000) return;
        AlertDialog alert = new AlertDialog.Builder(owner).setTitle("关闭「改进模型」")
                .setMessage("将通过当前 DeepSeek 官网页面发送设置更新请求，把「改进模型」设为关闭。若请求未成功，可随时在官网设置中手动关闭。")
                .setNegativeButton("取消", null)
                .setPositiveButton("确认关闭", (d, which) -> {
                    trainingBusy = true;
                    lastTrainingWrite = android.os.SystemClock.elapsedRealtime();
                    trainingNote = "正在提交关闭请求…";
                    refresh();
                    shield.scan();
                    AccountHealth.trainingControl(owner, "disable", raw -> owner.runOnUiThread(() -> {
                        if (dialog == null || !dialog.isShowing() || owner.isDestroyed()) return;
                        trainingBusy = false;
                        applyTrainingResult(raw, true);
                        refresh();
                    }));
                }).show();
        MiuiStyle.applyDialog(alert);
    }

    private void applyTrainingResult(String raw, boolean write) {
        try {
            if (raw != null && raw.startsWith("{")) {
                JSONObject res = new JSONObject(raw);
                String state = res.optString("state");
                if ("ok".equals(state)) {
                    String value = res.optString("training");
                    if ("off".equals(value)) {
                        trainingNote = write ? "已通过官网页面关闭「改进模型」" : "";
                        return;
                    }
                    if ("on".equals(value)) {
                        trainingNote = write ? "官网设置仍为开启，请前往官网设置手动关闭" : "";
                        return;
                    }
                }
                if ("not-logged-in".equals(state)) {
                    trainingNote = "当前官网未登录或登录已失效";
                    return;
                }
                if ("rate-limited".equals(state)) {
                    trainingNote = "官网请求受限，请稍后再试或手动关闭";
                    return;
                }
            }
        } catch (Exception ignored) { }
        trainingNote = write ? "关闭未成功，请返回官网页面在设置中手动关闭"
                : "暂时无法读取官网设置，请确认官网页面已打开";
    }

    private void configureIpinfo() {
        EditText token = new EditText(owner);
        token.setSingleLine(true);
        token.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_PASSWORD);
        token.setHint(AccountHealth.ipinfoToken(owner).isEmpty() ? "IPinfo Core Token" : "输入新 Token 以替换");
        LinearLayout fields = MarketUi.vertical(owner);
        int inset = MarketUi.dp(owner, 20);
        fields.setPadding(inset, 0, inset, 0);
        fields.addView(token);
        AlertDialog alert = new AlertDialog.Builder(owner).setTitle("配置 IPinfo Core")
                .setMessage("使用你自己的 IPinfo Core Token。仅保存于本机，只发给 IPinfo；不填时，免费查询不一定能识别机房。")
                .setView(fields)
                .setNegativeButton("取消", null)
                .setNeutralButton("移除 Token", (d, which) -> { AccountHealth.setIpinfoToken(owner, ""); refresh(); })
                .setPositiveButton("保存", null)
                .show();
        MiuiStyle.applyDialog(alert);
        alert.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(v -> {
            String value = token.getText().toString().trim();
            if (!value.matches("[A-Za-z0-9._~-]{1,128}")) {
                token.setError("请输入有效的 IPinfo Token");
                return;
            }
            AccountHealth.setIpinfoToken(owner, value);
            refresh();
            alert.dismiss();
        });
    }

    private void confirmReset() {
        AlertDialog alert = new AlertDialog.Builder(owner).setTitle("清除本机高危提醒")
                .setMessage("请先确认已按建议搁置账号至少 3 天。清除后会重新记录登录失效。")
                .setNegativeButton("取消", null)
                .setPositiveButton("确认清除", (d, which) -> { AccountHealth.reset(owner); refresh(); }).show();
        MiuiStyle.applyDialog(alert);
    }

    private void confirmResumePrompts() {
        String key = AccountHealth.accountKey(owner);
        AlertDialog alert = new AlertDialog.Builder(owner).setTitle("确认恢复预注入提示词？")
                .setMessage("只恢复你原先配置的提示词，不会恢复仍被暂停的记忆和工具调用。请确认要继续。")
                .setNegativeButton("保持暂停", null)
                .setPositiveButton("确认恢复", (d, which) -> AccountHealth.resumePrompts(owner, key)).show();
        MiuiStyle.applyDialog(alert);
    }

    private void refresh() {
        AccountHealthState state = AccountHealth.snapshot(owner);
        long now = System.currentTimeMillis();
        int moderationHour = AccountHealthState.count(state.moderation, now, AccountHealthState.HOUR);
        int moderationDay = AccountHealthState.count(state.moderation, now, AccountHealthState.DAY);
        int quotaWeek = AccountHealthState.count(state.quotas, now, 7 * AccountHealthState.DAY);
        boolean official = AccountHealth.officialMode(owner);
        boolean account = AccountHealth.hasAccount(owner);
        String checkedNetwork = AccountHealth.networkNote(owner);
        networkNote.setText(checkedNetwork.isEmpty() ? "尚无可用的网络分类结果" : checkedNetwork);
        boolean quotaActive = state.quotaActive &&
                AccountHealthState.count(state.quotas, now, AccountHealthState.DAY) > 0;
        double score = state.score(now);
        int level = state.level(now);
        heading.setText(!official ? "当前为自接 API 模式" : !account ? "等待官网账号状态"
                : "当前分数 " + (score == (int) score ? Integer.toString((int) score) : Double.toString(score)) + " / 100");
        subtitle.setText(state.high() ? AccountHealth.HIGH_MESSAGE
                : level == 3 ? "已启动强保护 · 展开下方查看"
                : official ? "本机评分，不代表官网风控结论" : "切回官网模式后恢复监测");
        shield.setState(Math.min(2, level));
        badgeLabel.setText(!account ? "● 待观测" : level == 3 ? "● 红色强预警"
                : level == 2 ? "● 红色预警" : level == 1 ? "● 黄色预警" : "● 运行平稳");
        badgeLabel.setTextColor(level >= 2 ? 0xffd74b59 : level == 1 ? 0xffd4932d : 0xff315fef);

        protection.setText(state.featuresLocked
                ? (state.promptPaused ? "预注入提示词、记忆和工具调用已暂停。" : "已确认恢复预注入提示词。记忆和工具调用仍暂停。")
                    + "分数恢复到 30 分且不再处于两次掉登录的强预警时，记忆和工具按原设置恢复。"
                : state.promptPaused ? "记忆和工具已恢复原设置；预注入提示词仍需确认恢复。" : "");
        protection.setVisibility(state.featuresLocked || state.promptPaused ? View.VISIBLE : View.GONE);
        resumePrompts.setVisibility(state.promptPaused ? View.VISIBLE : View.GONE);

        String checked = state.observedAt == 0 ? "尚无登录观测"
                : state.restricted ? "官网报告发言受限" : state.signedIn ? "上次观测时已登录" : "登录失效";
        status[0].setText(checked + (state.losses == 0 ? "" : "\n已观测到 " + state.losses + " 次独立失效 · 最近 "
                + formatTime(state.lastLoss)));

        String trainingBase = "on".equals(state.training) ? "上次官网设置 · 已开启"
                : "off".equals(state.training) ? "上次官网设置 · 已关闭" : "尚未读取官网设置";
        status[1].setText(trainingBase + (trainingNote.isEmpty() ? "" : "\n" + trainingNote));
        trainingBadge.setText("on".equals(state.training) ? "已开启" : "off".equals(state.training) ? "已关闭" : "未读取");
        trainingBadge.setTextColor("on".equals(state.training) ? 0xffd4932d : "off".equals(state.training) ? 0xff10b981 : MarketUi.MUTED);

        boolean canControl = official && !trainingBusy;
        trainingDisable.setVisibility(official && !"off".equals(state.training) ? View.VISIBLE : View.GONE);
        trainingDisable.setEnabled(canControl);
        trainingDisable.setAlpha(canControl ? 1f : 0.55f);
        trainingRead.setVisibility(official ? View.VISIBLE : View.GONE);
        trainingRead.setEnabled(canControl);
        trainingRead.setAlpha(canControl ? 1f : 0.55f);

        status[3].setText(account ? "已观测到的审核提示 · 近 1 小时 " + moderationHour + " 次，近 24 小时 " + moderationDay + " 次" : "尚无官网观测");
        status[4].setText(account ? (quotaActive ? "最近观测到额度已用尽\n" : "") + "近 7 天已观测到 " + quotaWeek + " 次额度用尽" : "尚无官网观测");

        String loginBrief = state.losses > 0 ? "登录 失效×" + state.losses : state.signedIn ? "登录 正常" : "登录 待观测";
        String modBrief = "审核 " + moderationDay + "次";
        String quotaBrief = quotaActive ? "额度 用尽" : "额度 正常";
        String trainingBrief = "on".equals(state.training) && !state.muted(1) ? " · 改进模型开启" : "";
        drawerSummary.setText(loginBrief + " · " + modBrief + " · " + quotaBrief + trainingBrief);

        StringBuilder history = new StringBuilder();
        for (int i = state.recent.length() - 1; i >= Math.max(0, state.recent.length() - 10); i--) {
            JSONObject event = state.recent.optJSONObject(i);
            if (event == null || event.optLong("at") <= 0) continue;
            String label = eventLabel(event.optString("kind"));
            if (label.isEmpty()) continue;
            if (history.length() != 0) history.append('\n');
            history.append(formatTime(event.optLong("at"))).append(" · ").append(label);
        }
        timeline.setText(history.length() == 0 ? "尚无近期观测" : history);
        reset.setVisibility(state.canReset(now) ? View.VISIBLE : View.GONE);
        for (int i = 0; i < mute.length; i++) {
            if (mute[i] == null) continue;
            mute[i].setText(state.muted(i) ? "恢复提醒" : "取消提醒");
            mute[i].setVisibility(!account || i == 0 && state.high() ? View.GONE : View.VISIBLE);
        }
        updateDrawerVisibility();
    }

    private void refreshLatency() {
        int[] values = AccountHealth.latency(owner);
        boolean sampled = values.length > 0;
        boolean official = sampled || AccountHealth.officialMode(owner);
        latencyLatest.setVisibility(sampled ? View.VISIBLE : View.GONE);
        latencyChart.setVisibility(official ? View.VISIBLE : View.GONE);
        long now = SystemClock.elapsedRealtime();
        long age = sampled ? Math.max(0, (now - AccountHealth.latencyAt(owner)) / 1000) : 0;
        String timing = "官网请求首字节耗时 · 含服务端处理";
        if (sampled) timing += age == 0 ? " · 刚刚实测" : " · " + (age < 60 ? age + " 秒" : age / 60 + " 分钟") + "前实测";
        if (!timing.contentEquals(latencyNote.getText())) latencyNote.setText(timing);
        if (!sampled) {
            String summary = official ? "等待官网请求产生样本" : "切回官网模式后开始采样";
            if (!summary.contentEquals(latencySummary.getText())) latencySummary.setText(summary);
            latencyChart.update(values, 0, now);
            return;
        }
        if (!latencyChart.updateAge(values, now)) return;

        int min = values[0], max = values[0];
        long sum = 0;
        for (int value : values) {
            min = Math.min(min, value);
            max = Math.max(max, value);
            sum += value;
        }
        latencyLatest.setText(values[values.length - 1] + " ms");
        latencyLatest.setContentDescription("最新延迟 " + latencyLatest.getText());
        latencySummary.setText("最近 " + values.length + " 次 · 平均 "
                + Math.round((double) sum / values.length) + " ms · " + min + "–" + max + " ms");
        latencyChart.update(values, max, now);
    }

    private static String eventLabel(String kind) {
        switch (kind) {
            case "signed-in": return "官网确认登录";
            case "expired": return "官网登录失效";
            case "restricted": return "官网报告发言受限";
            case "training-on": return "改进模型已开启";
            case "training-off": return "改进模型已关闭";
            case "moderation": return "观察到内容审核提示";
            case "retention": return "防撤回已生效";
            case "network-change": return "网络切换已计入本机评分";
            case "quota": return "观察到官网额度用尽";
            case "quota-cleared": return "观察到官网额度恢复";
            case "warning-cleared": return "已清除本机高危提醒";
            default: return "";
        }
    }

    static String formatTime(long time) {
        return DateFormat.getDateTimeInstance(DateFormat.SHORT, DateFormat.SHORT).format(new Date(time));
    }

    private static final class LatencyChart extends View {
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path line = new Path();
        private final Path fill = new Path();
        private final float inset;
        private int[] samples;
        private int max;
        private long tick;

        LatencyChart(Activity owner) {
            super(owner);
            inset = MarketUi.dp(owner, 5);
            paint.setStrokeCap(Paint.Cap.ROUND);
            setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        }

        boolean updateAge(int[] values, long now) {
            if (samples != values) return true;
            tick = now;
            invalidate();
            return false;
        }

        void update(int[] values, int peak, long now) {
            samples = values;
            max = Math.max(50, peak);
            tick = now;
            invalidate();
        }

        @Override protected void onDraw(Canvas canvas) {
            if (samples == null) return;
            float left = inset, right = getWidth() - inset, bottom = getHeight() - inset;
            float height = bottom - inset;
            if (right <= left || height <= 0) return;
            paint.setColor(MarketUi.BORDER);
            paint.setStrokeWidth(MarketUi.dp(getContext(), 1));
            for (int i = 0; i < 3; i++) {
                float y = bottom - height * i / 2;
                canvas.drawLine(left, y, right, y, paint);
            }

            // A separate live indicator moves even when no new request is measured.
            paint.setColor(MarketUi.ACCENT);
            float pulse = 1 - Math.abs(tick % 1800 - 900) / 900f;
            paint.setAlpha(75 + (int) (150 * pulse));
            canvas.drawCircle(right, inset, inset * (.44f + .16f * pulse), paint);
            paint.setAlpha(255);
            if (samples.length == 0) return;

            float x = right, y = bottom - height * samples[0] / max;
            if (samples.length > 1) {
                float step = (right - left) / (samples.length - 1);
                x = left;
                line.rewind();
                line.moveTo(x, y);
                for (int i = 1; i < samples.length; i++) {
                    float nextX = left + i * step, nextY = bottom - height * samples[i] / max;
                    float mid = (x + nextX) / 2;
                    line.cubicTo(mid, y, mid, nextY, nextX, nextY);
                    x = nextX;
                    y = nextY;
                }
                fill.set(line);
                fill.lineTo(right, bottom);
                fill.lineTo(left, bottom);
                fill.close();
                paint.setColor(0x18315fef);
                canvas.drawPath(fill, paint);
                paint.setColor(MarketUi.ACCENT);
                paint.setStyle(Paint.Style.STROKE);
                paint.setStrokeWidth(MarketUi.dp(getContext(), 2));
                canvas.drawPath(line, paint);
                paint.setStyle(Paint.Style.FILL);
            }
            paint.setColor(MarketUi.ACCENT);
            canvas.drawCircle(x, y, inset * .7f, paint);
        }
    }

    /** True 3D extruded evolution of the classic v1 shield + dual tilted orbital rings. */
    private static final class Shield extends View {
        private static final int RING_POINTS = 44;
        private static final float[] SHIELD_X = new float[RING_POINTS];
        private static final float[] SHIELD_Y = new float[RING_POINTS];

        static {
            int idx = 0;
            idx = pushSeg(idx, 0f, -27f, 24f, -17.5f, 6);
            idx = pushSeg(idx, 24f, -17.5f, 22f, 5.5f, 6);
            idx = pushQuad(idx, 22f, 5.5f, 17.5f, 22f, 0f, 30f, 10);
            idx = pushQuad(idx, 0f, 30f, -17.5f, 22f, -22f, 5.5f, 10);
            idx = pushSeg(idx, -22f, 5.5f, -24f, -17.5f, 6);
            pushSeg(idx, -24f, -17.5f, 0f, -27f, 6);
        }

        private static int pushSeg(int start, float x0, float y0, float x1, float y1, int n) {
            for (int i = 0; i < n; i++) {
                float u = i / (float) n;
                SHIELD_X[start] = (x0 + (x1 - x0) * u) / 44f;
                SHIELD_Y[start] = (y0 + (y1 - y0) * u) / 44f;
                start++;
            }
            return start;
        }

        private static int pushQuad(int start, float x0, float y0, float cx, float cy, float x1, float y1, int n) {
            for (int i = 0; i < n; i++) {
                float u = i / (float) n, a = 1f - u;
                SHIELD_X[start] = (a * a * x0 + 2f * a * u * cx + u * u * x1) / 44f;
                SHIELD_Y[start] = (a * a * y0 + 2f * a * u * cy + u * u * y1) / 44f;
                start++;
            }
            return start;
        }

        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path path = new Path();
        private final Path backPath = new Path();
        private final Path insetPath = new Path();
        private final float[] fx = new float[RING_POINTS], fy = new float[RING_POINTS], fz = new float[RING_POINTS];
        private final float[] bx = new float[RING_POINTS], by = new float[RING_POINTS], bz = new float[RING_POINTS];
        private final float[] fpX = new float[RING_POINTS], fpY = new float[RING_POINTS];
        private final float[] bpX = new float[RING_POINTS], bpY = new float[RING_POINTS];
        private final float[] quadZ = new float[RING_POINTS];
        private final float[] quadLight = new float[RING_POINTS];
        private final Integer[] quadOrder = new Integer[RING_POINTS];
        private final float[] rotOut = new float[3];
        private final float[] projOut = new float[3];

        private int mode; // 0 = ok, 1 = warn, 2 = high
        private int color = 0xff4778eb;
        private int accent = 0xff315fef;
        private int edgeDark = 0xff2446b2;
        private float progress = 1f;
        private float phase = 0f;
        private float yaw = 0.24f;
        private float pitch = 0.12f;
        private float velYaw = 0f;
        private float velPitch = 0f;
        private float lastTouchX;
        private float lastTouchY;
        private boolean dragging;
        private long lastFrameNs;
        private ValueAnimator animator;
        private ValueAnimator loopAnimator;

        Shield(Activity owner) {
            super(owner);
            setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
            for (int i = 0; i < RING_POINTS; i++) quadOrder[i] = i;
        }

        void setState(int nextMode) {
            mode = nextMode;
            if (nextMode == 2) {
                color = 0xffd74b59;
                accent = 0xfff43f5e;
                edgeDark = 0xff9e2436;
            } else if (nextMode == 1) {
                color = 0xffd4932d;
                accent = 0xfff59e0b;
                edgeDark = 0xffa46210;
            } else {
                color = 0xff4778eb;
                accent = 0xff315fef;
                edgeDark = 0xff2446b2;
            }
            invalidate();
        }

        void scan() {
            if (animator != null) animator.cancel();
            progress = 1f;
            if (!UiMotion.enabled()) {
                stopLoop();
                invalidate();
                return;
            }
            ensureLoop();
            animator = ValueAnimator.ofFloat(0f, 1f);
            animator.setDuration(1050);
            animator.addUpdateListener(value -> {
                progress = (float) value.getAnimatedValue();
                invalidate();
            });
            animator.start();
        }

        private void ensureLoop() {
            if (!UiMotion.enabled()) return;
            if (loopAnimator != null && loopAnimator.isRunning()) return;
            lastFrameNs = System.nanoTime();
            loopAnimator = ValueAnimator.ofFloat(0f, 1f);
            loopAnimator.setDuration(60000);
            loopAnimator.setRepeatCount(ValueAnimator.INFINITE);
            loopAnimator.setInterpolator(new LinearInterpolator());
            loopAnimator.addUpdateListener(v -> {
                long now = System.nanoTime();
                float dt = Math.min(0.05f, Math.max(0.001f, (now - lastFrameNs) / 1_000_000_000f));
                lastFrameNs = now;
                stepPhysics(dt);
                invalidate();
            });
            loopAnimator.start();
        }

        private void stopLoop() {
            if (loopAnimator != null) {
                loopAnimator.cancel();
                loopAnimator = null;
            }
        }

        void stop() {
            if (animator != null) animator.cancel();
            stopLoop();
            progress = 1f;
            invalidate();
        }

        @Override protected void onDetachedFromWindow() {
            super.onDetachedFromWindow();
            stop();
        }

        private void stepPhysics(float dt) {
            float scanBoost = progress < 1f ? (float) Math.sin(progress * Math.PI) : 0f;
            float speed = (mode == 2 ? 1.45f : mode == 1 ? 1.15f : 1.0f) + scanBoost * 1.9f;
            phase += dt * speed;
            if (!dragging) {
                yaw += velYaw;
                pitch += velPitch;
                velYaw *= 0.90f;
                velPitch *= 0.90f;
                float targetYaw = (float) Math.sin(phase * 0.72f) * 0.34f;
                float targetPitch = 0.08f + (float) Math.cos(phase * 0.55f) * 0.08f;
                float lerp = Math.min(1f, dt * 2.2f);
                yaw += (targetYaw - yaw) * lerp;
                pitch += (targetPitch - pitch) * lerp;
            }
        }

        @Override public boolean onTouchEvent(MotionEvent event) {
            switch (event.getActionMasked()) {
                case MotionEvent.ACTION_DOWN:
                    dragging = true;
                    lastTouchX = event.getX();
                    lastTouchY = event.getY();
                    if (getParent() != null) getParent().requestDisallowInterceptTouchEvent(true);
                    return true;
                case MotionEvent.ACTION_MOVE:
                    float dx = event.getX() - lastTouchX;
                    float dy = event.getY() - lastTouchY;
                    lastTouchX = event.getX();
                    lastTouchY = event.getY();
                    velYaw = dx * 0.011f;
                    velPitch = dy * 0.008f;
                    yaw += velYaw;
                    pitch = Math.max(-0.85f, Math.min(0.85f, pitch + velPitch));
                    invalidate();
                    return true;
                case MotionEvent.ACTION_UP:
                case MotionEvent.ACTION_CANCEL:
                    dragging = false;
                    if (getParent() != null) getParent().requestDisallowInterceptTouchEvent(false);
                    return true;
                default:
                    return super.onTouchEvent(event);
            }
        }

        private void rot3(float x, float y, float z, float rx, float ry, float rz) {
            float cy = (float) Math.cos(ry), sy = (float) Math.sin(ry);
            float x1 = x * cy + z * sy;
            float z1 = -x * sy + z * cy;
            float cx = (float) Math.cos(rx), sx = (float) Math.sin(rx);
            float y2 = y * cx - z1 * sx;
            float z2 = y * sx + z1 * cx;
            float cz = (float) Math.cos(rz), sz = (float) Math.sin(rz);
            rotOut[0] = x1 * cz - y2 * sz;
            rotOut[1] = x1 * sz + y2 * cz;
            rotOut[2] = z2;
        }

        private void project(float x, float y, float z, float cx, float cy, float fov, float dist) {
            float depth = Math.max(0.35f, dist - z);
            float scale = fov / depth;
            projOut[0] = cx + x * scale;
            projOut[1] = cy + y * scale;
            projOut[2] = scale;
        }

        private static float easeOutBack(float x) {
            float c1 = 1.35f, c3 = c1 + 1f;
            float xm1 = x - 1f;
            return 1f + c3 * xm1 * xm1 * xm1 + c1 * xm1 * xm1;
        }

        private static int blendRgb(int c0, int c1, float t) {
            float k = Math.max(0f, Math.min(1f, t));
            int r = Math.round(Color.red(c0) + (Color.red(c1) - Color.red(c0)) * k);
            int g = Math.round(Color.green(c0) + (Color.green(c1) - Color.green(c0)) * k);
            int b = Math.round(Color.blue(c0) + (Color.blue(c1) - Color.blue(c0)) * k);
            return Color.rgb(r, g, b);
        }

        private static int withAlpha(int rgb, float alpha) {
            int a = Math.max(0, Math.min(255, Math.round(alpha * 255f)));
            return (a << 24) | (rgb & 0x00ffffff);
        }

        private void drawOrbitalPass(Canvas canvas, float cx, float cy, float fov, float dist,
                                     float radius, float rx, float ry, float rz,
                                     float arcStart, float arcLen, int col,
                                     float strokePx, float baseAlpha, boolean frontPass) {
            float baseScale = fov / dist;
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeCap(Paint.Cap.ROUND);
            paint.setShader(null);

            int segs = 56;
            for (int i = 0; i < segs; i++) {
                float a0 = (i / (float) segs) * (float) (Math.PI * 2.0);
                float a1 = ((i + 1) / (float) segs) * (float) (Math.PI * 2.0);
                rot3((float) Math.cos(a0) * radius, (float) Math.sin(a0) * radius, 0f, rx, ry, rz);
                float x0 = rotOut[0], y0 = rotOut[1], z0 = rotOut[2];
                rot3((float) Math.cos(a1) * radius, (float) Math.sin(a1) * radius, 0f, rx, ry, rz);
                float x1 = rotOut[0], y1 = rotOut[1], z1 = rotOut[2];
                float zMid = (z0 + z1) * 0.5f;
                if (frontPass ? (zMid < 0f) : (zMid >= 0f)) continue;
                project(x0, y0, z0, cx, cy, fov, dist);
                float sx0 = projOut[0], sy0 = projOut[1], sc0 = projOut[2];
                project(x1, y1, z1, cx, cy, fov, dist);
                float sx1 = projOut[0], sy1 = projOut[1], sc1 = projOut[2];
                float depthK = Math.max(0.25f, Math.min(1f, 0.55f + zMid * 0.45f));
                paint.setColor(withAlpha(col, baseAlpha * depthK));
                paint.setStrokeWidth(Math.max(1.2f, strokePx * 0.48f * ((sc0 + sc1) * 0.5f) / baseScale));
                canvas.drawLine(sx0, sy0, sx1, sy1, paint);
            }

            int arcSegs = 24;
            for (int i = 0; i < arcSegs; i++) {
                float u0 = i / (float) arcSegs, u1 = (i + 1) / (float) arcSegs;
                float a0 = arcStart + u0 * arcLen, a1 = arcStart + u1 * arcLen;
                rot3((float) Math.cos(a0) * radius, (float) Math.sin(a0) * radius, 0f, rx, ry, rz);
                float x0 = rotOut[0], y0 = rotOut[1], z0 = rotOut[2];
                rot3((float) Math.cos(a1) * radius, (float) Math.sin(a1) * radius, 0f, rx, ry, rz);
                float x1 = rotOut[0], y1 = rotOut[1], z1 = rotOut[2];
                float zMid = (z0 + z1) * 0.5f;
                if (frontPass ? (zMid < 0f) : (zMid >= 0f)) continue;
                project(x0, y0, z0, cx, cy, fov, dist);
                float sx0 = projOut[0], sy0 = projOut[1], sc0 = projOut[2];
                project(x1, y1, z1, cx, cy, fov, dist);
                float sx1 = projOut[0], sy1 = projOut[1], sc1 = projOut[2];
                float depthK = Math.max(0.30f, Math.min(1f, 0.62f + zMid * 0.42f));
                paint.setColor(withAlpha(col, (0.18f + u1 * 0.82f) * depthK));
                paint.setStrokeWidth(Math.max(1.6f, strokePx * (0.45f + u1 * 0.65f) * ((sc0 + sc1) * 0.5f) / baseScale));
                canvas.drawLine(sx0, sy0, sx1, sy1, paint);
            }

            float aTip = arcStart + arcLen;
            rot3((float) Math.cos(aTip) * radius, (float) Math.sin(aTip) * radius, 0f, rx, ry, rz);
            if (frontPass ? (rotOut[2] >= 0f) : (rotOut[2] < 0f)) {
                project(rotOut[0], rotOut[1], rotOut[2], cx, cy, fov, dist);
                paint.setStyle(Paint.Style.FILL);
                paint.setColor(withAlpha(col, Math.max(0.45f, Math.min(1f, 0.70f + rotOut[2] * 0.35f))));
                canvas.drawCircle(projOut[0], projOut[1], Math.max(2.2f, strokePx * 0.9f * projOut[2] / baseScale), paint);
            }
        }

        private void drawShield3D(Canvas canvas, float cx, float cy, float fov, float dist,
                                  float rx, float ry, float rz, float scanBoost, float density) {
            float halfThick = 0.088f;
            float scale = 1f + (float) Math.sin(phase * 2.2f) * 0.018f + scanBoost * 0.06f;

            for (int i = 0; i < RING_POINTS; i++) {
                float sx = SHIELD_X[i] * scale, sy = SHIELD_Y[i] * scale;
                rot3(sx, sy, halfThick, rx, ry, rz);
                fx[i] = rotOut[0]; fy[i] = rotOut[1]; fz[i] = rotOut[2];
                project(fx[i], fy[i], fz[i], cx, cy, fov, dist);
                fpX[i] = projOut[0]; fpY[i] = projOut[1];

                rot3(sx, sy, -halfThick, rx, ry, rz);
                bx[i] = rotOut[0]; by[i] = rotOut[1]; bz[i] = rotOut[2];
                project(bx[i], by[i], bz[i], cx, cy, fov, dist);
                bpX[i] = projOut[0]; bpY[i] = projOut[1];
            }

            rot3(0f, 0f, 1f, rx, ry, rz);
            boolean frontFacing = rotOut[2] >= 0f;
            float fnx = frontFacing ? rotOut[0] : -rotOut[0];
            float fny = frontFacing ? rotOut[1] : -rotOut[1];
            float fnz = frontFacing ? rotOut[2] : -rotOut[2];
            float faceLight = Math.max(0f, fnx * 0.35f - fny * 0.42f + fnz * 0.84f);

            float[] nearX = frontFacing ? fpX : bpX;
            float[] nearY = frontFacing ? fpY : bpY;
            float[] farX = frontFacing ? bpX : fpX;
            float[] farY = frontFacing ? bpY : fpY;

            // 1. Far face base to seal edges cleanly
            backPath.reset();
            backPath.moveTo(farX[0], farY[0]);
            for (int i = 1; i < RING_POINTS; i++) backPath.lineTo(farX[i], farY[i]);
            backPath.close();
            paint.setShader(null);
            paint.setStyle(Paint.Style.FILL);
            paint.setColor(withAlpha(edgeDark, 0.88f));
            canvas.drawPath(backPath, paint);

            // 2. Z-sorted extruded metallic side quads
            for (int i = 0; i < RING_POINTS; i++) {
                int j = (i + 1) % RING_POINTS;
                float ex = fx[j] - fx[i], ey = fy[j] - fy[i], ez = fz[j] - fz[i];
                float tx = bx[i] - fx[i], ty = by[i] - fy[i], tz = bz[i] - fz[i];
                float nx = ey * tz - ez * ty, ny = ez * tx - ex * tz, nz = ex * ty - ey * tx;
                float nl = (float) Math.sqrt(nx * nx + ny * ny + nz * nz);
                if (nl < 1e-5f) nl = 1f;
                quadLight[i] = Math.max(0f, (nx / nl) * 0.42f - (ny / nl) * 0.42f + (nz / nl) * 0.80f);
                quadZ[i] = (fz[i] + fz[j] + bz[i] + bz[j]) * 0.25f;
                quadOrder[i] = i;
            }
            Arrays.sort(quadOrder, (a, b) -> Float.compare(quadZ[a], quadZ[b]));
            for (int k = 0; k < RING_POINTS; k++) {
                int i = quadOrder[k], j = (i + 1) % RING_POINTS;
                path.reset();
                path.moveTo(fpX[i], fpY[i]);
                path.lineTo(fpX[j], fpY[j]);
                path.lineTo(bpX[j], bpY[j]);
                path.lineTo(bpX[i], bpY[i]);
                path.close();
                paint.setColor(blendRgb(edgeDark, accent, quadLight[i]));
                canvas.drawPath(path, paint);
            }

            // 3. Near sculpted shield face
            path.reset();
            path.moveTo(nearX[0], nearY[0]);
            for (int i = 1; i < RING_POINTS; i++) path.lineTo(nearX[i], nearY[i]);
            path.close();

            boolean dark = ShellTheme.dark();
            paint.setColor(dark ? 0xff161e30 : 0xffffffff);
            canvas.drawPath(path, paint);

            float span = 46f * density;
            paint.setShader(new LinearGradient(cx - span, cy - span * 1.2f, cx + span, cy + span * 1.2f,
                    dark ? withAlpha(color, 0.50f + faceLight * 0.20f) : withAlpha(color, 0.24f + faceLight * 0.16f),
                    dark ? withAlpha(edgeDark, 0.78f) : withAlpha(accent, 0.16f + faceLight * 0.12f),
                    Shader.TileMode.CLAMP));
            canvas.drawPath(path, paint);

            // Sliding diagonal specular sheen clipped inside shield face
            canvas.save();
            canvas.clipPath(path);
            float sheenShift = ((float) Math.sin(ry * 1.4f + phase * 0.8f) * 44f + scanBoost * 34f) * density;
            paint.setShader(new LinearGradient(cx + sheenShift - 20f * density, cy - 55f * density,
                    cx + sheenShift + 20f * density, cy + 55f * density,
                    new int[]{0x00ffffff, dark ? 0x38ffffff : 0xb0ffffff, 0x00ffffff},
                    new float[]{0f, 0.5f, 1f}, Shader.TileMode.CLAMP));
            canvas.drawRect(cx - 75f * density, cy - 75f * density, cx + 75f * density, cy + 75f * density, paint);
            canvas.restore();

            // Crisp bevel border + inner inset chamfer
            paint.setShader(null);
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(2.4f * density);
            paint.setColor(accent);
            canvas.drawPath(path, paint);

            float insetZ = (frontFacing ? halfThick : -halfThick) + (frontFacing ? 0.008f : -0.008f);
            insetPath.reset();
            for (int i = 0; i < RING_POINTS; i++) {
                rot3(SHIELD_X[i] * scale * 0.84f, SHIELD_Y[i] * scale * 0.84f, insetZ, rx, ry, rz);
                project(rotOut[0], rotOut[1], rotOut[2], cx, cy, fov, dist);
                if (i == 0) insetPath.moveTo(projOut[0], projOut[1]);
                else insetPath.lineTo(projOut[0], projOut[1]);
            }
            insetPath.close();
            paint.setStrokeWidth(1.0f * density);
            paint.setColor(withAlpha(color, 0.30f));
            canvas.drawPath(insetPath, paint);

            // 4. Raised 3D checkmark (or alert exclamation in warn/high)
            float sign = frontFacing ? 1f : -1f;
            float zEmb = (halfThick + 0.036f) * sign;
            float zSh = (halfThick + 0.008f) * sign;
            paint.setStrokeCap(Paint.Cap.ROUND);
            paint.setStrokeJoin(Paint.Join.ROUND);

            drawEmblem(canvas, cx, cy, fov, dist, rx, ry, rz, scale, zSh, 0.028f,
                    withAlpha(edgeDark, 0.28f), 3.8f * density);
            drawEmblem(canvas, cx, cy, fov, dist, rx, ry, rz, scale, zEmb, 0f,
                    accent, 3.4f * density);
        }

        private void drawEmblem(Canvas canvas, float cx, float cy, float fov, float dist,
                                float rx, float ry, float rz, float scale, float z,
                                float yOffset, int col, float widthPx) {
            paint.setStyle(Paint.Style.STROKE);
            paint.setColor(col);
            paint.setStrokeWidth(widthPx);
            if (mode == 0) {
                path.reset();
                rot3((-9f / 44f) * scale, (1f / 44f) * scale + yOffset, z, rx, ry, rz);
                project(rotOut[0], rotOut[1], rotOut[2], cx, cy, fov, dist);
                path.moveTo(projOut[0], projOut[1]);
                rot3((-2f / 44f) * scale, (8f / 44f) * scale + yOffset, z, rx, ry, rz);
                project(rotOut[0], rotOut[1], rotOut[2], cx, cy, fov, dist);
                path.lineTo(projOut[0], projOut[1]);
                rot3((10f / 44f) * scale, (-5f / 44f) * scale + yOffset, z, rx, ry, rz);
                project(rotOut[0], rotOut[1], rotOut[2], cx, cy, fov, dist);
                path.lineTo(projOut[0], projOut[1]);
                canvas.drawPath(path, paint);
            } else {
                rot3(0f, (-9f / 44f) * scale + yOffset, z, rx, ry, rz);
                project(rotOut[0], rotOut[1], rotOut[2], cx, cy, fov, dist);
                float x0 = projOut[0], y0 = projOut[1];
                rot3(0f, (3f / 44f) * scale + yOffset, z, rx, ry, rz);
                project(rotOut[0], rotOut[1], rotOut[2], cx, cy, fov, dist);
                canvas.drawLine(x0, y0, projOut[0], projOut[1], paint);

                rot3(0f, (9.5f / 44f) * scale + yOffset, z, rx, ry, rz);
                project(rotOut[0], rotOut[1], rotOut[2], cx, cy, fov, dist);
                paint.setStyle(Paint.Style.FILL);
                canvas.drawCircle(projOut[0], projOut[1], widthPx * 0.55f, paint);
            }
        }

        @Override protected void onDraw(Canvas canvas) {
            int w = getWidth(), h = getHeight();
            if (w <= 0 || h <= 0) return;
            float density = getResources().getDisplayMetrics().density;
            float cx = w * 0.5f, cy = h * 0.5f + 2f * density;
            float fov = Math.min(w, h) * 1.56f, dist = 3.55f;
            boolean dark = ShellTheme.dark();

            float scanBoost = progress < 1f ? (float) Math.sin(progress * Math.PI) : 0f;
            float flipAngle = progress < 1f ? easeOutBack(progress) * (float) (Math.PI * 2.0) : 0f;

            // 1. Soft ambient glow matching v1's translucent halo
            float haloR = Math.min(w, h) * (0.40f + scanBoost * 0.06f);
            paint.setStyle(Paint.Style.FILL);
            paint.setShader(new RadialGradient(cx, cy, Math.max(1f, haloR),
                    new int[]{withAlpha(color, dark ? 0.22f : 0.14f), withAlpha(color, dark ? 0.06f : 0.04f), 0x00000000},
                    new float[]{0f, 0.65f, 1f}, Shader.TileMode.CLAMP));
            canvas.drawCircle(cx, cy, haloR, paint);

            // 2. Floating contact shadow under the 3D shield
            float shadowY = cy + Math.min(w, h) * 0.36f;
            float shadowRx = Math.min(w, h) * 0.24f;
            paint.setShader(new RadialGradient(cx, shadowY, Math.max(1f, shadowRx),
                    withAlpha(edgeDark, dark ? 0.30f : 0.16f), 0x00000000, Shader.TileMode.CLAMP));
            canvas.save();
            canvas.scale(1f, 0.22f, cx, shadowY);
            canvas.drawCircle(cx, shadowY, shadowRx, paint);
            canvas.restore();
            paint.setShader(null);

            float shieldRx = pitch;
            float shieldRy = yaw + flipAngle;
            float shieldRz = (float) Math.sin(phase * 0.65f) * 0.03f;

            float ring1Rx = 0.78f + pitch * 0.45f, ring1Ry = yaw * 0.5f + 0.32f, ring1Rz = 0.28f;
            float ring2Rx = -0.68f + pitch * 0.45f, ring2Ry = yaw * 0.5f - 0.38f, ring2Rz = -0.32f;
            float arc1 = phase * 1.35f, arc2 = -phase * 1.05f + 1.8f;

            if (progress < 1f) {
                float p = progress;
                drawOrbitalPass(canvas, cx, cy, fov, dist, 0.78f + p * 0.72f,
                        1.05f + pitch * 0.3f, yaw * 0.4f, 0f, 0f, (float) (Math.PI * 2.0),
                        accent, 2.2f * density * (1f - p), 0.55f * (1f - p), false);
            }

            // PASS 1: Back halves of the tilted 3D rings (behind shield)
            drawOrbitalPass(canvas, cx, cy, fov, dist, 1.06f, ring1Rx, ring1Ry, ring1Rz, arc1, 1.35f,
                    color, 2.8f * density, 0.20f, false);
            drawOrbitalPass(canvas, cx, cy, fov, dist, 0.90f, ring2Rx, ring2Ry, ring2Rz, arc2, 1.05f,
                    accent, 2.2f * density, 0.16f, false);

            // PASS 2: Sculpted 3D shield
            drawShield3D(canvas, cx, cy, fov, dist, shieldRx, shieldRy, shieldRz, scanBoost, density);

            // PASS 3: Front halves of the tilted 3D rings (passing in front of shield)
            drawOrbitalPass(canvas, cx, cy, fov, dist, 1.06f, ring1Rx, ring1Ry, ring1Rz, arc1, 1.35f,
                    color, 2.8f * density, 0.20f, true);
            drawOrbitalPass(canvas, cx, cy, fov, dist, 0.90f, ring2Rx, ring2Ry, ring2Rz, arc2, 1.05f,
                    accent, 2.2f * density, 0.16f, true);

            if (progress < 1f) {
                float p = progress;
                drawOrbitalPass(canvas, cx, cy, fov, dist, 0.78f + p * 0.72f,
                        1.05f + pitch * 0.3f, yaw * 0.4f, 0f, 0f, (float) (Math.PI * 2.0),
                        accent, 2.2f * density * (1f - p), 0.55f * (1f - p), true);
            }
        }
    }
}
