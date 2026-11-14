package com.local.deepseekshell;

import android.app.Activity;
import android.content.Context;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.DecelerateInterpolator;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import org.json.JSONObject;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

/** One-shot first-run guide. It is intentionally a native overlay so Gecko/WebView startup is untouched. */
final class OnboardingOverlay {
    private static final String PREFS="shell_onboarding";
    private static final String DONE="completed";
    private OnboardingOverlay() {}

    static void maybeShow(Activity activity) {
        if (activity==null||activity.isFinishing()||activity.isDestroyed()) return;
        if (activity.getSharedPreferences(PREFS,Context.MODE_PRIVATE).getBoolean(DONE,false)) return;
        activity.runOnUiThread(()->show(activity));
    }

    private static void show(Activity activity) {
        ViewGroup content=activity.findViewById(android.R.id.content);if(content==null||content.findViewWithTag("shell-onboarding")!=null)return;
        FrameLayout page=new FrameLayout(activity);page.setTag("shell-onboarding");page.setAlpha(0f);page.setTranslationY(dp(activity,18));page.setBackground(round(Color.WHITE,28));
        LinearLayout body=new LinearLayout(activity);body.setOrientation(LinearLayout.VERTICAL);body.setPadding(dp(activity,24),dp(activity,28),dp(activity,24),dp(activity,22));
        TextView eyebrow=text(activity,"DEEPSEEK SHELL",12,Color.rgb(123,129,144));body.addView(eyebrow,new LinearLayout.LayoutParams(-1,dp(activity,24)));
        TextView title=text(activity,"欢迎进入",30,Color.rgb(20,22,28));title.setTypeface(Typeface.DEFAULT,Typeface.BOLD);body.addView(title,new LinearLayout.LayoutParams(-1,dp(activity,48)));
        TextView subtitle=text(activity,"先完成一次初始化，之后将直接进入聊天。",15,Color.rgb(123,129,144));subtitle.setPadding(0,dp(activity,4),0,dp(activity,16));body.addView(subtitle,new LinearLayout.LayoutParams(-1,dp(activity,48)));
        LinearLayout card=card(activity);String mode=currentMode(activity);String label="api".equals(mode)?"当前将使用自接 API 模式":"默认使用 DeepSeek 官网模式";
        TextView modeText=text(activity,label+"\n官网模式会保留登录状态；API 模式请在设置中填写地址、模型与 Key。",15,Color.rgb(45,48,58));modeText.setLineSpacing(dp(activity,3),1f);card.addView(modeText);body.addView(card,margin(activity,0,0,0,14));
        TextView hint=text(activity,"初始化只出现一次。你可以稍后在悬浮窗设置中继续修改连接与人设。",13,Color.rgb(123,129,144));hint.setLineSpacing(dp(activity,2),1f);body.addView(hint,margin(activity,0,0,0,18));
        LinearLayout actions=new LinearLayout(activity);actions.setGravity(Gravity.CENTER_VERTICAL);actions.setOrientation(LinearLayout.VERTICAL);
        Button settings=button(activity,"打开 API 设置");settings.setOnClickListener(v->{activity.getSharedPreferences(PREFS,0).edit().putBoolean(DONE,true).apply();dismiss(activity,page,false);try{Method m=activity.getClass().getMethod("O4");m.invoke(activity);}catch(Exception ignored){toast(activity,"请从悬浮窗打开 API 与内核");}});actions.addView(settings,margin(activity,0,0,0,10));
        Button done=button(activity,"开始使用");done.setTextColor(Color.WHITE);done.setBackground(round(Color.rgb(47,107,255),18));done.setOnClickListener(v->{activity.getSharedPreferences(PREFS,0).edit().putBoolean(DONE,true).apply();dismiss(activity,page,true);});actions.addView(done,new LinearLayout.LayoutParams(-1,dp(activity,52)));
        body.addView(actions,new LinearLayout.LayoutParams(-1,-2));page.addView(body,new FrameLayout.LayoutParams(-1,-2,Gravity.BOTTOM));content.addView(page,new ViewGroup.LayoutParams(-1,-1));page.animate().alpha(1f).translationY(0f).setDuration(420).setInterpolator(new DecelerateInterpolator()).start();
    }

    private static String currentMode(Activity activity){try{Field f=activity.getClass().getDeclaredField("config");f.setAccessible(true);Object value=f.get(activity);if(value instanceof JSONObject)return ((JSONObject)value).optString("mode","");}catch(Exception ignored){}return "";}
    private static LinearLayout card(Activity a){LinearLayout v=new LinearLayout(a);v.setOrientation(LinearLayout.VERTICAL);v.setPadding(dp(a,16),dp(a,16),dp(a,16),dp(a,16));v.setBackground(round(Color.rgb(246,247,250),20));return v;}
    private static Button button(Activity a,String value){Button b=new Button(a);b.setText(value);b.setTextSize(15);b.setAllCaps(false);b.setMinHeight(dp(a,52));b.setPadding(dp(a,12),0,dp(a,12),0);b.setBackground(round(Color.rgb(241,244,251),18));return b;}
    private static TextView text(Activity a,String value,float size,int color){TextView v=new TextView(a);v.setText(value);v.setTextSize(size);v.setTextColor(color);v.setGravity(Gravity.CENTER_VERTICAL);return v;}
    private static GradientDrawable round(int color,float radius){GradientDrawable d=new GradientDrawable();d.setColor(color);d.setCornerRadius(radius);return d;}
    private static LinearLayout.LayoutParams margin(Activity a,int l,int t,int r,int b){LinearLayout.LayoutParams p=new LinearLayout.LayoutParams(-1,-2);p.setMargins(dp(a,l),dp(a,t),dp(a,r),dp(a,b));return p;}
    private static int dp(Activity a,int value){return Math.round(value*a.getResources().getDisplayMetrics().density);}
    private static void dismiss(Activity a,View page,boolean completed){page.animate().alpha(0f).translationY(dp(a,12)).setDuration(220).withEndAction(()->{if(page.getParent()!=null)((ViewGroup)page.getParent()).removeView(page);}).start();}
    private static void toast(Activity a,String value){android.widget.Toast.makeText(a,value,android.widget.Toast.LENGTH_SHORT).show();}
}

