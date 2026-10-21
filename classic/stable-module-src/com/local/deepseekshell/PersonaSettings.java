package com.local.deepseekshell;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.view.View;
import android.widget.LinearLayout;
import org.json.JSONArray;
import org.json.JSONObject;

/** Prompt settings rows for the selected market persona and the explicit no-prompt state. */
public final class PersonaSettings {
  private PersonaSettings() {}

  public static void add(
      final Activity activity, final LinearLayout parent, final JSONObject config) {
    final LinearLayout persona =
        MarketUi.row(
            activity,
            "人设项",
            PersonaStore.selectedTitle(activity),
            FloatingMenuFontSettings.get(null));
    persona.setContentDescription("选择已保存的人设提示词");
    parent.addView(persona, params(activity, 6, 6));
    persona.setOnClickListener(
        new View.OnClickListener() {
          @Override
          public void onClick(View view) {
            JSONArray items = PersonaStore.list(activity);
            final String[] labels = new String[items.length() + 1];
            labels[0] = "未选择";
            for (int i = 0; i < items.length(); i++)
              labels[i + 1] =
                  items.optJSONObject(i) == null
                      ? "未命名人设"
                      : items.optJSONObject(i).optString("title", "未命名人设");
            AlertDialog picker =
                new AlertDialog.Builder(activity)
                    .setTitle("人设项")
                    .setSingleChoiceItems(
                        labels,
                        selectedIndex(items, PersonaStore.selectedId(activity)),
                        new DialogInterface.OnClickListener() {
                          @Override
                          public void onClick(DialogInterface dialog, int which) {
                            try {
                              if (which == 0) {
                                PersonaStore.clear(activity);
                              } else {
                                JSONObject item = items.optJSONObject(which - 1);
                                if (item != null)
                                  PersonaStore.select(activity, item.optString("id"));
                              }
                              android.widget.TextView subtitle =
                                  (android.widget.TextView)
                                      ((LinearLayout) persona.getChildAt(0)).getChildAt(1);
                              subtitle.setText(PersonaStore.selectedTitle(activity));
                              dialog.dismiss();
                            } catch (Exception error) {
                              android.widget.Toast.makeText(
                                      activity,
                                      "人设选择保存失败，原设置未改变",
                                      android.widget.Toast.LENGTH_SHORT)
                                  .show();
                            }
                          }
                        })
                    .setNeutralButton(
                        "管理人设",
                        (d, w) ->
                            activity.startActivity(
                                new android.content.Intent(activity, PersonaMarketActivity.class)))
                    .setNegativeButton("取消", null)
                    .create();
            picker.setOnShowListener(d -> MiuiStyle.applyDialog(picker));
            picker.show();
          }
        });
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
