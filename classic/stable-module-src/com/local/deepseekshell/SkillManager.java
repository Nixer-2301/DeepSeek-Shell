package com.local.deepseekshell;
import android.app.Activity;
import android.widget.LinearLayout;

/** Kept for the pinned smali caller. Both entries now live exclusively in FloatingSettings. */
public final class SkillManager {
    private SkillManager() {}
    public static void addEntry(Activity activity,LinearLayout parent) {}
    static int dp(Activity activity,int value){return Math.round(value*activity.getResources().getDisplayMetrics().density);}
}
