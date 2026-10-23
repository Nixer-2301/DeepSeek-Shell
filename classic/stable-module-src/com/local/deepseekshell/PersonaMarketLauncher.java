package com.local.deepseekshell;

import android.app.Activity;
import android.content.Intent;
import android.view.View;
import android.widget.LinearLayout;

/** Adds the market entry using the same MIUI settings-row language as prompt settings. */
public final class PersonaMarketLauncher {
  private PersonaMarketLauncher() {}

  public static void add(final Activity activity, LinearLayout parent) {
    parent.setBackground(MarketUi.shape(activity, android.graphics.Color.WHITE, 24));
    for (int i=0;i<parent.getChildCount();i++)
      if(parent.getChildAt(i) instanceof android.widget.Button){
        MarketUi.clickable(parent.getChildAt(i),android.graphics.Color.WHITE,14);
        ((android.widget.Button)parent.getChildAt(i)).setTextColor(MarketUi.TEXT);
        if(String.valueOf(parent.getChildAt(i).getContentDescription()).startsWith("提示词与增强")){
          ((android.widget.Button)parent.getChildAt(i)).setText(android.text.Html.fromHtml("<b>提示词与增强　›</b><br><small>预注入与下一次回答</small>"));
          parent.getChildAt(i).setContentDescription("提示词与增强\n预注入与下一次回答");
        }
      }
    LinearLayout button =
        MarketUi.quickRow(activity, "人设市场", "发现与管理人设", fontSize(activity));
    button.setContentDescription("打开人设市场，浏览与导入人设");
    LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(-1, -2);
    button.setMinimumHeight(dp(activity, 60));
    params.setMargins(0, 0, 0, dp(activity,4));
    parent.addView(button, params);
    FloatingSettings.install(activity,parent,fontSize(activity));
    ShellTheme.watch(parent);
    button.setOnClickListener(
        new View.OnClickListener() {
          @Override
          public void onClick(View view) {
            activity.startActivity(new Intent(activity, PersonaMarketActivity.class));
          }
        });
  }

  private static int fontSize(Activity activity) {
    try {
      java.lang.reflect.Field field=activity.getClass().getDeclaredField("config");
      field.setAccessible(true);
      return FloatingMenuFontSettings.get((org.json.JSONObject)field.get(activity));
    } catch(Exception ignored) { return FloatingMenuFontSettings.get(null); }
  }

  private static int dp(Activity activity, int value) {
    return Math.round(value * activity.getResources().getDisplayMetrics().density);
  }
}
