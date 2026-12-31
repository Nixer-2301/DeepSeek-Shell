package com.local.deepseekshell;

import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.view.View;
import android.app.Activity;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import org.json.JSONObject;

/** MIUI-like spaced protocol selector used in API settings. */
public final class ApiModeCards {
    private static final int BLUE = Color.rgb(49, 95, 239);
    private static final int TEXT = Color.rgb(35, 38, 44);
    private ApiModeCards() {}

    public static void add(final Activity activity, LinearLayout parent, final JSONObject config) {
        final RadioGroup group = new RadioGroup(activity);
        group.setOrientation(RadioGroup.VERTICAL);
        group.setPadding(dp(activity, 2), dp(activity, 4), dp(activity, 2), dp(activity, 4));
        String[] names = {"Chat Completions", "Responses", "Anthropic Messages"};
        String mode = config.optString("apiRequestMode", "chat_completions");
        int selected = "responses".equals(mode) ? 1 : ("anthropic_messages".equals(mode) ? 2 : 0);
        for (int i = 0; i < names.length; i++) {
            final RadioButton item = new RadioButton(activity);
            item.setText(names[i]);
            item.setTextSize(15);
            item.setTextColor(TEXT);
            item.setGravity(android.view.Gravity.CENTER_VERTICAL);
            item.setButtonTintList(new ColorStateList(new int[][]{new int[]{android.R.attr.state_checked}, new int[]{}}, new int[]{BLUE, Color.rgb(155, 160, 170)}));
            item.setPadding(dp(activity, 14), 0, dp(activity, 14), 0);
            item.setMinHeight(dp(activity, 54));
            item.setContentDescription("选择 API 请求方式：" + names[i]);
            item.setTag(i);
            item.setBackground(card(activity, i == selected));
            item.setId(View.generateViewId());
            LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(-1, dp(activity, 54));
            if (i > 0) params.topMargin = dp(activity, 10);
            group.addView(item, params);
        }
        group.check(group.getChildAt(selected).getId());
        group.setOnCheckedChangeListener((radioGroup, checkedId) -> {
            for (int i = 0; i < radioGroup.getChildCount(); i++) {
                View child = radioGroup.getChildAt(i);
                boolean checked = child.getId() == checkedId;
                child.setBackground(card(activity, checked));
                if (child instanceof RadioButton) ((RadioButton) child).setTextColor(checked ? BLUE : TEXT);
            }
            View checked = radioGroup.findViewById(checkedId);
            if (checked == null) return;
            int index = (Integer) checked.getTag();
            try {
                config.put("apiRequestMode", index == 1 ? "responses" : (index == 2 ? "anthropic_messages" : "chat_completions"));
            } catch (Exception ignored) {}
        });
        parent.addView(group, new LinearLayout.LayoutParams(-1, -2));
        android.widget.Switch structured = new android.widget.Switch(activity);
        structured.setText("结构化回复（JSON Schema）");
        structured.setTextSize(15);
        structured.setTextColor(TEXT);
        structured.setMinHeight(dp(activity, 48));
        structured.setChecked(ChatFeatures.enabled(activity, ChatFeatures.STRUCTURED));
        structured.setOnCheckedChangeListener((button, checked) ->
            ChatFeatures.prefs(activity).edit().putBoolean(ChatFeatures.STRUCTURED, checked).apply());
        parent.addView(structured, MarketUi.spaced(activity, -2, 10));
        parent.addView(MarketUi.text(activity,
            "仅用于独立 API 对话。支持分条回复与并行工具。格式错误时最多补请求一次，可能增加费用。",
            13, MarketUi.MUTED), MarketUi.spaced(activity, -2, 2));
        parent.addView(MarketUi.text(activity,
            "OpenAI：Chat Completions 或 Responses\nClaude：Anthropic Messages\nGemini：Chat Completions（OpenAI 兼容地址）\n千问：Chat Completions 或 Responses（按模型支持情况）\nMiniMax：Chat Completions 或 Anthropic Messages",
            13,MarketUi.MUTED),MarketUi.spaced(activity,-2,8));
    }

    private static GradientDrawable card(Activity activity, boolean selected) {
        GradientDrawable value = new GradientDrawable();
        value.setColor(selected ? Color.rgb(239, 244, 255) : Color.WHITE);
        value.setCornerRadius(dp(activity, 18));
        value.setStroke(dp(activity, 1), selected ? Color.rgb(164, 186, 255) : Color.rgb(224, 227, 233));
        return value;
    }

    private static int dp(Activity activity, int value) { return Math.round(value * activity.getResources().getDisplayMetrics().density); }
}
