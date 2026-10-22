package com.local.deepseekshell;
import android.app.Activity;
import android.content.Intent;
/** Legacy binary compatibility shim. Settings-page retention was removed. */
final class SettingsRetention {
    static final String EXTRA="shell.settings.owner";
    static void launch(Activity owner,Class<? extends Activity> type){
        owner.startActivity(new Intent(owner,type));
    }
    static void returned(Activity child) { }
    static Class<? extends Activity> destination(Activity owner){ return null; }
}
