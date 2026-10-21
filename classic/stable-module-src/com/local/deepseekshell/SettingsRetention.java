package com.local.deepseekshell;
import android.app.Activity;
import android.content.Intent;
/** Only settings-directory destinations participate; never the market or beauty menu. */
final class SettingsRetention {
    static final String EXTRA="shell.settings.owner";
    static void launch(Activity owner,Class<? extends Activity> type){
        owner.getPreferences(0).edit().putString("settings_last_page",type.getSimpleName()).apply();
        owner.startActivity(new Intent(owner,type).putExtra(EXTRA,owner.getLocalClassName()));
    }
    static void returned(Activity child){String owner=child.getIntent().getStringExtra(EXTRA);if(owner!=null)child.getSharedPreferences(owner,0).edit().remove("settings_last_page").apply();}
    static Class<? extends Activity> destination(Activity owner){
        String name=owner.getPreferences(0).getString("settings_last_page","");
        if(name.equals("LocalToolsActivity"))return LocalToolsActivity.class;
        if(name.equals("MemoryManagerActivity"))return MemoryManagerActivity.class;
        if(name.equals("SkillManagerActivity"))return SkillManagerActivity.class;
        return null;
    }
}
