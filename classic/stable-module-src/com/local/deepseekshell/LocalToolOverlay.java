package com.local.deepseekshell;

import android.content.*;
import android.graphics.*;
import android.graphics.drawable.GradientDrawable;
import android.provider.Settings;
import android.view.*;
import android.widget.*;
import java.util.concurrent.CompletableFuture;
import java.util.concurrent.atomic.AtomicBoolean;

/** Explicit one-operation or current-conversation approval across apps. */
final class LocalToolOverlay {
    static boolean allowed(Context c){return Settings.canDrawOverlays(c);}
    static Runnable show(LocalToolBridge.Job job,String description,CompletableFuture<Boolean> answer) throws Exception {
        if(!allowed(job.owner))throw new Exception("跨应用控制需要你在本地工具中授予确认悬浮窗权限，或返回 Shell 后重试");
        Context c=job.owner.getApplicationContext();WindowManager wm=(WindowManager)c.getSystemService(Context.WINDOW_SERVICE);
        LinearLayout card=new LinearLayout(c);card.setOrientation(1);int padding=MarketUi.dp(c,20);card.setPadding(padding,padding,padding,padding);GradientDrawable surface=MarketUi.shape(c,Color.rgb(248,249,252),28);surface.setStroke(MarketUi.dp(c,1),Color.rgb(195,66,66));card.setBackground(surface);card.setElevation(MarketUi.dp(c,12));
        TextView title=MarketUi.text(c,"⚠️ 确认这次工具操作",19,MarketUi.TEXT);title.setTypeface(null,Typeface.BOLD);title.setPadding(0,0,0,MarketUi.dp(c,12));card.addView(title);
        ScrollView scroll=new ScrollView(c);TextView details=MarketUi.text(c,description,14,MarketUi.TEXT);details.setTextIsSelectable(true);scroll.addView(details);card.addView(scroll,new LinearLayout.LayoutParams(-1,Math.min(MarketUi.dp(c,340),c.getResources().getDisplayMetrics().heightPixels/2)));
        LinearLayout buttons=new LinearLayout(c);buttons.setPadding(0,MarketUi.dp(c,12),0,0);TextView cancel=MarketUi.action(c,"取消",false),approve=MarketUi.action(c,"确认执行这一次",true);approve.setFilterTouchesWhenObscured(true);cancel.setFilterTouchesWhenObscured(true);buttons.addView(cancel,new LinearLayout.LayoutParams(0,-2,1));LinearLayout.LayoutParams ap=new LinearLayout.LayoutParams(0,-2,2);ap.leftMargin=MarketUi.dp(c,10);buttons.addView(approve,ap);card.addView(buttons);
        AtomicBoolean removed=new AtomicBoolean();java.util.function.Consumer<Boolean> finish=value->{if(removed.compareAndSet(false,true)){try{wm.removeViewImmediate(card);}catch(Exception ignored){}answer.complete(value);}};
        TextView session=MarketUi.action(c,"本次会话内授权",false);session.setFilterTouchesWhenObscured(true);session.setContentDescription("本次会话内授权：自动同意当前对话所有已开启工具");card.addView(session,new LinearLayout.LayoutParams(-1,-2));session.setOnClickListener(v->{try{ToolSessionAuthorization.grant(job);finish.accept(true);}catch(Exception e){finish.accept(false);}});
        cancel.setOnClickListener(v->finish.accept(false));approve.setOnClickListener(v->finish.accept(true));card.setFocusableInTouchMode(true);card.setOnKeyListener((v,key,event)->{if(key==KeyEvent.KEYCODE_BACK&&event.getAction()==KeyEvent.ACTION_UP){finish.accept(false);return true;}return false;});card.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener(){public void onViewAttachedToWindow(View v){}public void onViewDetachedFromWindow(View v){finish.accept(false);}});
        WindowManager.LayoutParams params=new WindowManager.LayoutParams(Math.min(MarketUi.dp(c,600),c.getResources().getDisplayMetrics().widthPixels-MarketUi.dp(c,32)),-2,WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY,WindowManager.LayoutParams.FLAG_DIM_BEHIND,PixelFormat.TRANSLUCENT);params.gravity=Gravity.CENTER;params.dimAmount=.35f;params.setTitle("Shell：单次工具确认");
        ShellTheme.watch(card);wm.addView(card,params);card.requestFocus();return ()->finish.accept(false);
    }
}
