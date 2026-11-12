package com.local.deepseekshell;

import android.app.Activity;
import android.app.AlertDialog;
import android.widget.LinearLayout;
import org.json.JSONArray;
import org.json.JSONObject;

/** Shared entry for independent assistant and user persona selections. */
public final class PersonaSettings {
  private PersonaSettings() {}

  public static void add(
      final Activity activity, final LinearLayout parent, final JSONObject config) {
    final LinearLayout persona =
        MarketUi.row(
            activity,
            "人设设定",
            summary(activity),
            FloatingMenuFontSettings.get(null));
    persona.setContentDescription("人设设定，选择 AI 人设和用户人设");
    parent.addView(persona, params(activity, 6, 6));
    Runnable refresh = () -> subtitle(persona).setText(summary(activity));
    persona.getViewTreeObserver().addOnWindowFocusChangeListener(focused -> {
      if (focused) refresh.run();
    });
    persona.setOnClickListener(view -> showSettings(activity, refresh));
  }

  private static String summary(Activity activity) {
    return "AI：" + PersonaStore.selectedTitle(activity)
        + "\n用户：" + InformationStore.personaTitle(activity);
  }

  private static android.widget.TextView subtitle(LinearLayout row) {
    return (android.widget.TextView) ((LinearLayout) row.getChildAt(0)).getChildAt(1);
  }

  private static void showSettings(Activity activity, Runnable changed) {
    LinearLayout content = MarketUi.vertical(activity);
    content.setPadding(dp(activity, 12), dp(activity, 6), dp(activity, 12), 0);
    int size = FloatingMenuFontSettings.get(null);
    LinearLayout ai = MarketUi.row(activity, "AI 人设", PersonaStore.selectedTitle(activity), size);
    LinearLayout user = MarketUi.row(activity, "用户人设", InformationStore.personaTitle(activity), size);
    ai.setContentDescription("选择 AI 人设");
    user.setContentDescription("选择用户人设");
    content.addView(ai, params(activity, 6, 6));
    content.addView(user, params(activity, 6, 6));
    LinearLayout custom = MarketUi.row(activity, "自定义用户人设", "填写你或你扮演的角色", size);
    custom.setContentDescription("编辑自定义用户人设");
    custom.setOnClickListener(view -> activity.startActivity(
        new android.content.Intent(activity, InformationSettingsActivity.class)));
    content.addView(custom, params(activity, 6, 6));
    Runnable refresh = () -> {
      subtitle(ai).setText(PersonaStore.selectedTitle(activity));
      subtitle(user).setText(InformationStore.personaTitle(activity));
      changed.run();
    };
    ai.setOnClickListener(view -> showPicker(activity, false, refresh));
    user.setOnClickListener(view -> showPicker(activity, true, refresh));
    AlertDialog panel = new AlertDialog.Builder(activity)
        .setTitle("人设设定")
        .setView(content)
        .setPositiveButton("完成", null)
        .create();
    panel.setOnShowListener(d -> {
      MiuiStyle.applyDialog(panel);
      ShellTheme.dialog(panel);
    });
    panel.setOnDismissListener(d -> changed.run());
    panel.show();
    panel.getWindow().getDecorView().getViewTreeObserver()
        .addOnWindowFocusChangeListener(focused -> {
          if (focused) refresh.run();
        });
  }

  private static void showPicker(Activity activity, boolean user, Runnable changed) {
    JSONArray items = PersonaStore.list(activity);
    String[] labels = new String[items.length() + 1];
    labels[0] = user ? "未选择（使用自定义内容，留空则不设置）" : "未选择";
    for (int i = 0; i < items.length(); i++)
      labels[i + 1] = items.optJSONObject(i) == null
          ? "未命名人设" : items.optJSONObject(i).optString("title", "未命名人设");
    AlertDialog picker = new AlertDialog.Builder(activity)
        .setTitle(user ? "用户人设" : "AI 人设")
        .setSingleChoiceItems(labels,
            selectedIndex(items, user ? InformationStore.userPersonaId(activity)
                : PersonaStore.selectedId(activity)),
            (dialog, which) -> {
              try {
                String id = which == 0 ? "" : items.getJSONObject(which - 1).getString("id");
                if (user) InformationStore.select(activity, id);
                else PersonaStore.select(activity, id);
                changed.run();
                dialog.dismiss();
              } catch (Exception error) {
                android.widget.Toast.makeText(activity, "人设选择保存失败，原设置未改变",
                    android.widget.Toast.LENGTH_SHORT).show();
              }
            })
        .setNeutralButton("管理人设", (d, w) -> activity.startActivity(
            new android.content.Intent(activity, PersonaMarketActivity.class)
                .putExtra("user_persona", user)))
        .setNegativeButton("取消", null)
        .create();
    picker.setOnShowListener(d -> {
      MiuiStyle.applyDialog(picker);
      ShellTheme.dialog(picker);
    });
    picker.show();
  }

  private static int selectedIndex(JSONArray items, String id) {
    for (int i = 0; i < items.length(); i++)
      if (id.equals(items.optJSONObject(i) == null ? "" : items.optJSONObject(i).optString("id")))
        return i + 1;
    return 0;
  }

  private static LinearLayout.LayoutParams params(Activity activity, int top, int bottom) {
    LinearLayout.LayoutParams value = new LinearLayout.LayoutParams(-1, -2);
    value.setMargins(dp(activity, 6), dp(activity, top), dp(activity, 6), dp(activity, bottom));
    return value;
  }

  private static int dp(Activity activity, int value) {
    return Math.round(value * activity.getResources().getDisplayMetrics().density);
  }
}
