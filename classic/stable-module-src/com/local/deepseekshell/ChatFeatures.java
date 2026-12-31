package com.local.deepseekshell;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.widget.TextView;
import org.json.JSONObject;

final class ChatFeatures {
    static final String STRUCTURED="structured_replies", MEMORY="memory", QUOTA="quota_takeover", NEW_CHATS="new_chat_takeover";
    private ChatFeatures() {}

    static SharedPreferences prefs(Context owner) {
        return owner.getSharedPreferences("shell_chat_features",Context.MODE_PRIVATE);
    }

    static boolean enabled(Context owner,String key) {
        return (!MEMORY.equals(key) || !(owner instanceof Activity) || !AccountHealth.toolsPaused((Activity) owner))
            && configured(owner,key);
    }

    private static boolean configured(Context owner,String key) {
        return prefs(owner).getBoolean(key,QUOTA.equals(key));
    }

    static JSONObject state(Context owner) throws Exception {
        AccountHealthState health=owner instanceof Activity?AccountHealth.snapshot((Activity)owner):null;
        boolean locked=health!=null&&health.featuresLocked;
        return new JSONObject().put("structuredReplies",configured(owner,STRUCTURED))
            .put("memoryEnabled",!locked&&configured(owner,MEMORY))
            .put("healthToolsPaused",locked).put("healthPromptsPaused",health!=null&&health.promptPaused)
            .put("quotaTakeover",enabled(owner,QUOTA)).put("newChatTakeover",enabled(owner,NEW_CHATS));
    }

    static TextView toggle(Context owner,String label,String key) {
        return toggle(owner,label,key,()->{});
    }

    static TextView toggle(Context owner,String label,String key,Runnable changed) {
        TextView view=MarketUi.action(owner,label,false);
        Runnable update=()->{
            boolean on=configured(owner,key);
            view.setText(label+" · "+(on?"开启":"关闭"));
            view.setContentDescription(label+"，当前"+(on?"开启":"关闭"));
            view.setSelected(on);
        };
        view.setOnClickListener(v->{
            prefs(owner).edit().putBoolean(key,!configured(owner,key)).apply();
            update.run();
            changed.run();
        });
        update.run();
        return view;
    }
}
