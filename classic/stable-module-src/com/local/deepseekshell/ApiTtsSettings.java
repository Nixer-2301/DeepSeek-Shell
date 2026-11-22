package com.local.deepseekshell;

import android.app.Activity;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import org.json.JSONObject;

final class ApiTtsSettings {
    private ApiTtsSettings() {}

    static void add(Activity activity, LinearLayout parent, JSONObject config) {
        parent.addView(MarketUi.text(activity,"DeepSeek API 朗读音色",16,MarketUi.TEXT),MarketUi.spaced(activity,-2,8));
        RadioGroup voices=new RadioGroup(activity);
        voices.setOrientation(RadioGroup.HORIZONTAL);
        String current=config.optString("ttsVoiceId","stella");
        RadioButton stella=button(activity,"Stella");
        RadioButton tide=button(activity,"Tide");
        stella.setId(android.view.View.generateViewId());tide.setId(android.view.View.generateViewId());
        voices.addView(stella,new RadioGroup.LayoutParams(0,-2,1));
        voices.addView(tide,new RadioGroup.LayoutParams(0,-2,1));
        voices.check("tide".equals(current)?tide.getId():stella.getId());
        voices.setOnCheckedChangeListener((group,id)->{
            try { config.put("ttsVoiceId",id==tide.getId()?"tide":"stella"); }
            catch(Exception ignored) {}
        });
        parent.addView(voices,new LinearLayout.LayoutParams(-1,-2));
        parent.addView(MarketUi.text(activity,"官网朗读按钮将使用此音色，通过已配置的 DeepSeek API Key 请求官方 TTS。",13,MarketUi.MUTED),MarketUi.spaced(activity,-2,6));
    }

    private static RadioButton button(Activity activity,String label) {
        RadioButton button=new RadioButton(activity);button.setText(label);button.setTextSize(14);button.setTextColor(MarketUi.TEXT);
        button.setButtonTintList(new ColorStateList(new int[][]{new int[]{android.R.attr.state_checked},new int[]{}},new int[]{Color.rgb(49,95,239),Color.rgb(155,160,170)}));
        button.setMinHeight(Math.round(48*activity.getResources().getDisplayMetrics().density));
        return button;
    }
}
