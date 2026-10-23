package com.local.deepseekshell;

import android.app.*;
import android.graphics.Color;
import android.view.*;
import android.widget.*;

/** One inset, rounded window for native detail pages and the About dialog. */
final class ShellPage {
    private ShellPage() {}
    static boolean isPage(Activity a) {
        return a instanceof AboutActivity || a instanceof PersonaMarketActivity
            || a instanceof LocalToolsActivity || a instanceof MemoryManagerActivity
            || a instanceof SkillManagerActivity || a instanceof InformationSettingsActivity
            || a instanceof DataManagementActivity;
    }
    private static void window(Window window, Activity owner) {
        window.setBackgroundDrawable(MarketUi.shape(owner, Color.WHITE, 32));
        window.addFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
        window.addFlags(WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN | WindowManager.LayoutParams.FLAG_LAYOUT_INSET_DECOR);
        if (android.os.Build.VERSION.SDK_INT >= 30) window.setDecorFitsSystemWindows(false);
        WindowManager.LayoutParams attrs = window.getAttributes();
        attrs.dimAmount = .42f; attrs.gravity = Gravity.CENTER;
        window.setAttributes(attrs);
        window.setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE);
        int width=owner.getResources().getDisplayMetrics().widthPixels;
        int height=owner.getResources().getDisplayMetrics().heightPixels;
        window.setLayout(Math.round(width*.92f), Math.round(height*.94f));
        View decor=window.getDecorView(); decor.setPadding(0,0,0,0);
        decor.setClipToOutline(true);
        ShellTheme.watch(decor);
    }
    static void activity(Activity owner) {
        Window window=owner.getWindow(); window(window,owner);
        ViewGroup content=owner.findViewById(android.R.id.content);
        if (content!=null) {
            LinearLayout header=header(content);
            if(header!=null && header.getChildAt(0) instanceof ImageButton) {
                ImageButton back=(ImageButton)header.getChildAt(0);
                back.setImageDrawable(MarketUi.icon(owner,"clear","关闭页面").getDrawable());
                back.setContentDescription("关闭页面");
            } else if (owner instanceof DataManagementActivity && content.getChildCount()>0) {
                LinearLayout body=(LinearLayout)content.getChildAt(0);
                View title=body.getChildAt(0);body.removeView(title);
                LinearLayout bar=new LinearLayout(owner);bar.setGravity(Gravity.CENTER_VERTICAL);
                bar.addView(title,new LinearLayout.LayoutParams(0,MarketUi.dp(owner,48),1));
                bar.addView(close(owner,owner::finish),new LinearLayout.LayoutParams(MarketUi.dp(owner,48),MarketUi.dp(owner,48)));
                body.addView(bar,0);
            }
        }
    }
    private static LinearLayout header(View view) {
        if(view instanceof LinearLayout && ((LinearLayout)view).getOrientation()==LinearLayout.HORIZONTAL
            && ((LinearLayout)view).getChildCount()>0 && ((LinearLayout)view).getChildAt(0) instanceof ImageButton) return (LinearLayout)view;
        if(view instanceof ViewGroup) {
            ViewGroup group=(ViewGroup)view;
            // Only follow the page's first content branch, never a card or a floating action.
            if(group.getChildCount()>0) return header(group.getChildAt(0));
        }
        return null;
    }
    static ImageButton close(Activity owner,Runnable dismiss) {
        ImageButton button=MarketUi.icon(owner,"clear","关闭页面");
        MarketUi.clickable(button,Color.TRANSPARENT,24);
        button.setOnClickListener(v->dismiss.run());return button;
    }
    static Dialog show(Activity owner,String title,View body) {
        Dialog dialog=new Dialog(owner,android.R.style.Theme_Material_Light_NoActionBar);
        dialog.setOwnerActivity(owner);
        dialog.setCanceledOnTouchOutside(false);
        LinearLayout page=MarketUi.vertical(owner);page.setBackground(MarketUi.shape(owner,Color.WHITE,32));page.setClipToOutline(true);
        LinearLayout bar=new LinearLayout(owner);bar.setGravity(Gravity.CENTER_VERTICAL);
        bar.setPadding(MarketUi.dp(owner,20),MarketUi.dp(owner,8),MarketUi.dp(owner,8),MarketUi.dp(owner,4));
        TextView label=MarketUi.text(owner,title,21,MarketUi.TEXT);label.setTypeface(null,android.graphics.Typeface.BOLD);
        bar.addView(label,new LinearLayout.LayoutParams(0,-2,1));
        Runnable dismiss=()->UiMotion.exit(page,dialog::dismiss);
        bar.addView(close(owner,dismiss),new LinearLayout.LayoutParams(MarketUi.dp(owner,48),MarketUi.dp(owner,48)));
        page.addView(bar);
        ScrollView scroll=new ScrollView(owner);scroll.setFillViewport(true);scroll.addView(body);
        page.addView(scroll,new LinearLayout.LayoutParams(-1,0,1));
        dialog.setContentView(page);dialog.show();window(dialog.getWindow(),owner);
        dialog.setOnKeyListener((d,key,event)->{if(key==KeyEvent.KEYCODE_BACK){if(event.getAction()==KeyEvent.ACTION_UP)dismiss.run();return true;}return false;});
        UiMotion.enter(page);return dialog;
    }
}
