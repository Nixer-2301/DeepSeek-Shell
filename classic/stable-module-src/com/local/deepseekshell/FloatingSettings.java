package com.local.deepseekshell;

import android.app.Activity;
import android.content.Intent;
import android.view.*;
import android.widget.*;
import java.util.*;

/** Directory navigation inside the existing PopupWindow, not a new full-screen settings Activity. */
final class FloatingSettings {
    static void install(Activity owner,LinearLayout parent,int size){
        View api=null,appearance=null;List<View> remove=new ArrayList<>();
        for(int i=0;i<parent.getChildCount();i++){View v=parent.getChildAt(i);String label=String.valueOf(v.getContentDescription());if(label.startsWith("API 与内核")){api=v;remove.add(v);}else if(label.startsWith("外观与背景")){appearance=v;remove.add(v);}}
        for(View v:remove)parent.removeView(v);
        final View apiAction=api,appearanceAction=appearance;
        LinearLayout settings=MarketUi.quickRow(owner,"设置","工具、记忆、技能与连接",size);settings.setContentDescription("打开设置目录");parent.addView(settings,Math.min(2,parent.getChildCount()),new LinearLayout.LayoutParams(-1,-2));
        settings.setOnClickListener(v->open(owner,parent,apiAction,appearanceAction,size));
        LinearLayout beauty=MarketUi.quickRow(owner,"美化","聊天样式、头像与信息设置",size);beauty.setContentDescription("打开美化目录");parent.addView(beauty,Math.min(3,parent.getChildCount()),new LinearLayout.LayoutParams(-1,-2));
        beauty.setOnClickListener(v->openBeauty(owner,parent,size));
        if(owner.getPreferences(0).getBoolean("settings_retention",true)&&owner.getPreferences(0).getBoolean("settings_last_directory",false)){
            open(owner,parent,apiAction,appearanceAction,size);Class<? extends Activity> page=SettingsRetention.destination(owner);
            if(page!=null)parent.post(()->{if(!owner.isFinishing()&&!owner.isDestroyed()){dismiss(owner);SettingsRetention.launch(owner,page);}});
            else {String last=owner.getPreferences(0).getString("settings_last_page","");View action=last.equals("api")?apiAction:last.equals("appearance")?appearanceAction:null;if(action!=null)parent.post(()->{if(!owner.isFinishing()&&!owner.isDestroyed())action.performClick();});}
        }
    }
    private static void dismiss(Activity owner){try{java.lang.reflect.Field f=owner.getClass().getDeclaredField("quickPanel");f.setAccessible(true);Object p=f.get(owner);if(p instanceof PopupWindow)((PopupWindow)p).dismiss();}catch(Exception ignored){}}
    private static void update(Activity owner,LinearLayout parent){parent.requestLayout();parent.post(()->{try{java.lang.reflect.Field f=owner.getClass().getDeclaredField("quickPanel");f.setAccessible(true);Object p=f.get(owner);if(p instanceof PopupWindow){PopupWindow popup=(PopupWindow)p;int width=popup.getWidth();parent.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(0,View.MeasureSpec.UNSPECIFIED));popup.update(width,parent.getMeasuredHeight());}}catch(Exception ignored){}});}
    static void open(Activity owner,LinearLayout parent,View api,View appearance,int size){
        owner.getPreferences(0).edit().putBoolean("settings_last_directory",true).apply();
        List<View> home=new ArrayList<>();for(int i=0;i<parent.getChildCount();i++)home.add(parent.getChildAt(i));parent.removeAllViews();
        LinearLayout header=new LinearLayout(owner);header.setGravity(Gravity.CENTER_VERTICAL);
        ImageButton back=MarketUi.icon(owner,"back","返回快捷设置");MarketUi.clickable(back,android.graphics.Color.WHITE,16);header.addView(back,new LinearLayout.LayoutParams(MarketUi.dp(owner,44),MarketUi.dp(owner,44)));
        TextView title=MarketUi.text(owner,"设置",size+2,MarketUi.TEXT);title.setTypeface(null,android.graphics.Typeface.BOLD);header.addView(title);parent.addView(header,new LinearLayout.LayoutParams(-1,MarketUi.dp(owner,48)));
        back.setOnClickListener(v->{owner.getPreferences(0).edit().putBoolean("settings_last_directory",false).remove("settings_last_page").apply();parent.removeAllViews();for(View original:home)parent.addView(original);parent.setContentDescription("快捷设置");update(owner,parent);animate(parent,false);});
        entry(owner,parent,"本地工具","权限与设备控制",size,()->{dismiss(owner);SettingsRetention.launch(owner,LocalToolsActivity.class);});
        entry(owner,parent,"记忆","对话记忆与记忆空间",size,()->{dismiss(owner);SettingsRetention.launch(owner,MemoryManagerActivity.class);});
        entry(owner,parent,"SKILL","管理本地技能",size,()->{dismiss(owner);SettingsRetention.launch(owner,SkillManagerActivity.class);});
        entry(owner,parent,"外观与背景","背景与颜色",size,()->{owner.getPreferences(0).edit().putString("settings_last_page","appearance").apply();if(appearance!=null)appearance.performClick();});
        entry(owner,parent,"API 与内核","连接、模型与上下文",size,()->{owner.getPreferences(0).edit().putString("settings_last_page","api").apply();if(api!=null)api.performClick();});
        Switch retention=new Switch(owner);retention.setText("设置滞留");retention.setTextSize(size);retention.setTextColor(MarketUi.TEXT);retention.setChecked(owner.getPreferences(0).getBoolean("settings_retention",true));retention.setMinHeight(MarketUi.dp(owner,48));retention.setContentDescription("设置滞留：重新打开时保留设置目录");retention.setOnCheckedChangeListener((v,on)->owner.getPreferences(0).edit().putBoolean("settings_retention",on).putBoolean("settings_last_directory",on).apply());parent.addView(retention,new LinearLayout.LayoutParams(-1,-2));
        parent.setContentDescription("设置目录，五个入口");update(owner,parent);animate(parent,true);
    }
    private static void openBeauty(Activity owner,LinearLayout parent,int size){
        List<View> home=new ArrayList<>();for(int i=0;i<parent.getChildCount();i++)home.add(parent.getChildAt(i));parent.removeAllViews();
        LinearLayout header=new LinearLayout(owner);header.setGravity(Gravity.CENTER_VERTICAL);ImageButton back=MarketUi.icon(owner,"back","返回快捷设置");MarketUi.clickable(back,android.graphics.Color.WHITE,16);header.addView(back,new LinearLayout.LayoutParams(MarketUi.dp(owner,44),MarketUi.dp(owner,44)));TextView title=MarketUi.text(owner,"美化",size+2,MarketUi.TEXT);title.setTypeface(null,android.graphics.Typeface.BOLD);header.addView(title);parent.addView(header,new LinearLayout.LayoutParams(-1,MarketUi.dp(owner,48)));
        back.setOnClickListener(v->{parent.removeAllViews();for(View original:home)parent.addView(original);parent.setContentDescription("快捷设置");update(owner,parent);animate(parent,false);});
        entry(owner,parent,"聊天样式","微信、抖音与其他消息样式",size,()->{dismiss(owner);BeautyAssets.open(owner);});
        entry(owner,parent,"信息设置","自己与对方的头像、名称和用户人设",size,()->{dismiss(owner);owner.startActivity(new Intent(owner,InformationSettingsActivity.class));});
        parent.setContentDescription("美化目录");update(owner,parent);animate(parent,true);
    }
    private static void entry(Activity owner,LinearLayout parent,String title,String description,int size,Runnable click){LinearLayout row=MarketUi.quickRow(owner,title,description,size);row.setContentDescription("设置："+title);row.setOnClickListener(v->click.run());parent.addView(row,new LinearLayout.LayoutParams(-1,-2));}
    private static void animate(View view,boolean forward){view.setTranslationX(0);UiMotion.enter(view);}
}
