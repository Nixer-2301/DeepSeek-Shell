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
        for(int i=0;i<parent.getChildCount();i++){View v=parent.getChildAt(i);String label=String.valueOf(v.getContentDescription());if(label.startsWith("API 与内核")){api=v;remove.add(v);}else if(label.startsWith("外观与背景")){appearance=v;remove.add(v);}else if(label.startsWith("关于")){remove.add(v);}}
        for(View v:remove)parent.removeView(v);
        final View apiAction=api,appearanceAction=appearance;
        LinearLayout settings=MarketUi.quickRow(owner,"设置","工具、记忆、技能与连接",size);settings.setContentDescription("打开设置目录");parent.addView(settings,Math.min(2,parent.getChildCount()),new LinearLayout.LayoutParams(-1,-2));
        settings.setOnClickListener(v->open(owner,parent,apiAction,appearanceAction,size));
        LinearLayout beauty=MarketUi.quickRow(owner,"美化","聊天样式、头像与信息设置",size);beauty.setContentDescription("打开美化目录");parent.addView(beauty,Math.min(3,parent.getChildCount()),new LinearLayout.LayoutParams(-1,-2));
        beauty.setOnClickListener(v->openBeauty(owner,parent,size));
    }
    private static void dismiss(Activity owner){try{java.lang.reflect.Field f=owner.getClass().getDeclaredField("quickPanel");f.setAccessible(true);Object p=f.get(owner);if(p instanceof PopupWindow)((PopupWindow)p).dismiss();}catch(Exception ignored){}}
    private static void update(Activity owner,LinearLayout parent){parent.requestLayout();parent.post(()->{try{java.lang.reflect.Field f=owner.getClass().getDeclaredField("quickPanel");f.setAccessible(true);Object p=f.get(owner);if(p instanceof PopupWindow){PopupWindow popup=(PopupWindow)p;int width=popup.getWidth();parent.measure(View.MeasureSpec.makeMeasureSpec(width,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(0,View.MeasureSpec.UNSPECIFIED));popup.update(width,parent.getMeasuredHeight());}}catch(Exception ignored){}});}
    static void open(Activity owner,LinearLayout parent,View api,View appearance,int size){
        List<View> home=new ArrayList<>();for(int i=0;i<parent.getChildCount();i++)home.add(parent.getChildAt(i));parent.removeAllViews();
        LinearLayout header=new LinearLayout(owner);header.setGravity(Gravity.CENTER_VERTICAL);
        ImageButton back=MarketUi.icon(owner,"back","返回快捷设置");MarketUi.clickable(back,android.graphics.Color.WHITE,16);header.addView(back,new LinearLayout.LayoutParams(MarketUi.dp(owner,44),MarketUi.dp(owner,44)));
        TextView title=MarketUi.text(owner,"设置",size+2,MarketUi.TEXT);title.setTypeface(null,android.graphics.Typeface.BOLD);header.addView(title);parent.addView(header,new LinearLayout.LayoutParams(-1,MarketUi.dp(owner,48)));
        back.setOnClickListener(v->{parent.removeAllViews();for(View original:home)parent.addView(original);parent.setContentDescription("快捷设置");update(owner,parent);animate(parent,false);});
        entry(owner,parent,"本地工具","权限与设备控制",size,()->{dismiss(owner);owner.startActivity(new Intent(owner,LocalToolsActivity.class));});
        entry(owner,parent,"记忆","对话记忆与记忆空间",size,()->{dismiss(owner);owner.startActivity(new Intent(owner,MemoryManagerActivity.class));});
        entry(owner,parent,"SKILL","管理本地技能",size,()->{dismiss(owner);owner.startActivity(new Intent(owner,SkillManagerActivity.class));});
        entry(owner,parent,"外观与背景","背景与颜色",size,()->{if(appearance!=null)appearance.performClick();});
        entry(owner,parent,"API 与内核","连接、模型与上下文",size,()->{if(api!=null)api.performClick();});
        entry(owner,parent,"关于","版本、更新与数据管理",size,()->openAbout(owner,parent,size));
        parent.setContentDescription("设置目录，六个入口");update(owner,parent);animate(parent,true);
    }
    private static void openAbout(Activity owner,LinearLayout parent,int size){
        List<View> settings=new ArrayList<>();for(int i=0;i<parent.getChildCount();i++)settings.add(parent.getChildAt(i));
        CharSequence description=parent.getContentDescription();
        int headerHeight=MarketUi.dp(owner,48),padding=parent.getPaddingTop()+parent.getPaddingBottom();
        int screenHeight=owner.getResources().getDisplayMetrics().heightPixels;
        int maximum=Math.max(MarketUi.dp(owner,80),(int)(screenHeight*.70f)-headerHeight-padding);
        int current=parent.getHeight()>headerHeight+padding?parent.getHeight()-headerHeight-padding:(int)(screenHeight*.55f);
        int scrollHeight=Math.min(maximum,Math.max(MarketUi.dp(owner,180),current));
        parent.removeAllViews();
        LinearLayout header=new LinearLayout(owner);header.setGravity(Gravity.CENTER_VERTICAL);
        ImageButton back=MarketUi.icon(owner,"back","返回设置目录");MarketUi.clickable(back,android.graphics.Color.WHITE,16);
        header.addView(back,new LinearLayout.LayoutParams(MarketUi.dp(owner,44),MarketUi.dp(owner,44)));
        TextView title=MarketUi.text(owner,"关于",size+2,MarketUi.TEXT);title.setTypeface(null,android.graphics.Typeface.BOLD);header.addView(title);
        parent.addView(header,new LinearLayout.LayoutParams(-1,headerHeight));
        ScrollView scroll=new ScrollView(owner);scroll.setContentDescription("关于内容");scroll.addView(AboutContent.view(owner));
        parent.addView(scroll,new LinearLayout.LayoutParams(-1,scrollHeight));
        back.setOnClickListener(v->{parent.removeAllViews();for(View original:settings)parent.addView(original);parent.setContentDescription(description);update(owner,parent);animate(parent,false);});
        parent.setContentDescription("关于（悬浮窗）");update(owner,parent);animate(parent,true);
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
