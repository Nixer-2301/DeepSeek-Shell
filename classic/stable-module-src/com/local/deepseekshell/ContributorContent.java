package com.local.deepseekshell;

import android.app.Activity;
import android.widget.LinearLayout;
import android.widget.TextView;

/** Donors are shown from the owner-provided acknowledgement list. */
final class ContributorContent {
    private ContributorContent() {}

    static LinearLayout view(Activity activity){
        LinearLayout root=MarketUi.vertical(activity);int pad=MarketUi.dp(activity,20);
        root.setPadding(pad,pad,pad,pad);
        TextView intro=MarketUi.text(activity,"感谢每一位支持 DeepSeek Shell 的用户。",14,MarketUi.TEXT);
        root.addView(intro,new LinearLayout.LayoutParams(-1,-2));
        entry(activity,root,"江","10 元 · 2026.9.24");
        entry(activity,root,"夏夏","6.66 元 · 2026.9.25");
        entry(activity,root,"東野圭吾","1 元 · 2026.10.6");
        entry(activity,root,"又见江","6.66 元 · 2026.10.6");
        entry(activity,root,"九七","2.24 元 · 2026.10.6");
        entry(activity,root,"李子饼","1 元 · 2026.10.6");
        entry(activity,root,"曹越玮（Nya_Hotaru）","5 元 · 2026.10.7");
        entry(activity,root,"梨花菠","5 元 · 2026.10.15");
        return root;
    }
    private static void entry(Activity activity,LinearLayout root,String name,String contribution){
        TextView title=MarketUi.text(activity,name,16,MarketUi.TEXT);title.setTypeface(null,android.graphics.Typeface.BOLD);
        LinearLayout.LayoutParams titleParams=new LinearLayout.LayoutParams(-1,-2);titleParams.topMargin=MarketUi.dp(activity,22);root.addView(title,titleParams);
        TextView detail=MarketUi.text(activity,contribution,13,MarketUi.MUTED);
        LinearLayout.LayoutParams detailParams=new LinearLayout.LayoutParams(-1,-2);detailParams.topMargin=MarketUi.dp(activity,5);root.addView(detail,detailParams);
    }
}
