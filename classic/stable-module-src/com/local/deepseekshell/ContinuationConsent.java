package com.local.deepseekshell;

import android.app.Activity;
import android.app.Dialog;
import android.os.SystemClock;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.net.URI;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.UUID;
import java.util.WeakHashMap;
import org.json.JSONArray;
import org.json.JSONObject;

/** Approves one exact text-only continuation request, bound to the active API connection. */
public final class ContinuationConsent {
    private static final String PREFIX = "official-cont-";
    private static final WeakHashMap<Activity, Grant> GRANTS = new WeakHashMap<>();
    private static final WeakHashMap<Activity, Dialog> DIALOGS = new WeakHashMap<>();

    static boolean handle(Activity activity, JSONObject request, Object callback) {
        if (!"continuation-consent".equals(request.optString("action"))) return false;
        activity.runOnUiThread(() -> approve(activity, request, callback));
        return true;
    }

    private static void approve(Activity activity, JSONObject request, Object callback) {
        try {
            if (activity.isFinishing() || activity.isDestroyed() || !activity.hasWindowFocus()
                    || Boolean.TRUE.equals(field(activity,"api")) || DIALOGS.containsKey(activity)) {
                reply(callback,request,""); return;
            }
            JSONObject config = (JSONObject)field(activity,"config");
            URI endpoint=URI.create(config.optString("endpoint"));
            String model=config.optString("model").trim();
            if (!"https".equalsIgnoreCase(endpoint.getScheme()) || endpoint.getHost()==null || endpoint.getUserInfo()!=null
                    || config.optString("key").trim().isEmpty() || model.isEmpty()) {
                fail(callback,request,"请先配置 HTTPS API 地址、模型和密钥"); return;
            }
            JSONArray messages = request.getJSONArray("messages");
            byte[] hash = digest(messages);
            String connection = connection(activity);
            long epoch = (long)field(activity,"epoch");
            LinearLayout body=MarketUi.vertical(activity);
            int pad=MarketUi.dp(activity,18); body.setPadding(pad,pad,pad,pad);
            body.addView(MarketUi.text(activity,"发送至 "+endpoint.getHost()+" · "+model,16,MarketUi.TEXT));
            body.addView(MarketUi.text(activity,"将发送 "+messages.length()+" 条正文或文本附件内容给此 API，可能产生费用。不会发送思考内容，也不会发送不可读取的附件。回复在 Shell 内只保存在本机。",14,MarketUi.MUTED),MarketUi.spaced(activity,-2,10));
            String last=messages.getJSONObject(messages.length()-1).getString("content");
            body.addView(MarketUi.text(activity,"本次消息\n"+last.substring(0,Math.min(last.length(),480))+(last.length()>480?"…":""),14,MarketUi.TEXT),MarketUi.spaced(activity,-2,12));
            TextView send=MarketUi.action(activity,"确认发送至 API",true);
            body.addView(send,MarketUi.spaced(activity,-2,16));
            Dialog dialog=ShellPage.show(activity,"使用 API 续聊",body);
            DIALOGS.put(activity,dialog);
            boolean[] accepted={false};
            dialog.setOnDismissListener(d -> {DIALOGS.remove(activity);if(!accepted[0])reply(callback,request,"");});
            send.setOnClickListener(v -> {
                accepted[0]=true;
                send.setEnabled(false);
                try {
                    if ((long)field(activity,"epoch")!=epoch || !connection.equals(connection(activity)))
                        throw new IllegalStateException();
                    String token=PREFIX+UUID.randomUUID();
                    GRANTS.put(activity,new Grant(token,connection,epoch,hash));
                    reply(callback,request,token);
                } catch(Exception error) {fail(callback,request,"API 连接已切换，请重试");}
                dialog.dismiss();
            });
        } catch(Exception error) {fail(callback,request,"续聊上下文不受支持或过长，未向 API 发送");}
    }

    public static boolean consume(Activity activity,JSONObject request) {
        String call = request.optString("call");
        if (!call.startsWith(PREFIX)) return false;
        Grant grant = GRANTS.get(activity);
        if (grant == null || !grant.token.equals(call)) return false;
        GRANTS.remove(activity);
        try {
            return SystemClock.elapsedRealtime()<=grant.expires && (long)field(activity,"epoch")==grant.epoch
                    && connection(activity).equals(grant.connection)
                    && MessageDigest.isEqual(grant.hash,digest(request.getJSONArray("messages")));
        } catch(Exception error) {return false;}
    }

    private static byte[] digest(JSONArray messages) throws Exception {
        if(messages.length()<1||messages.length()>10000)throw new IllegalArgumentException();
        for(int i=0;i<messages.length();i++){
            JSONObject row=messages.getJSONObject(i);
            String role=row.getString("role");
            if(row.length()!=2||!("user".equals(role)||"assistant".equals(role))
                    ||!(row.opt("content") instanceof String)||row.getString("content").trim().isEmpty()
                    ||i+1==messages.length()&&!"user".equals(role))throw new IllegalArgumentException();
        }
        byte[] bytes=messages.toString().getBytes(StandardCharsets.UTF_8);
        if(bytes.length>2*1024*1024)throw new IllegalArgumentException();
        return MessageDigest.getInstance("SHA-256").digest(bytes);
    }

    private static Object field(Activity activity,String name) throws Exception {
        Field field=activity.getClass().getDeclaredField(name);field.setAccessible(true);return field.get(activity);
    }
    private static String connection(Activity activity) throws Exception {
        return (String)activity.getClass().getMethod("L1").invoke(activity);
    }
    private static void reply(Object callback,JSONObject request,String token) {post(callback,request,"end","result",token);}
    private static void fail(Object callback,JSONObject request,String message) {post(callback,request,"error","message",message);}
    private static void post(Object callback,JSONObject request,String type,String key,String value) {
        try {
            Method method=callback.getClass().getMethod("postMessage",String.class);method.setAccessible(true);
            method.invoke(callback,new JSONObject().put("id",request.optString("id")).put("type",type).put(key,value).toString());
        } catch(Exception ignored){}
    }
    private static final class Grant {
        final String token,connection;final long epoch,expires=SystemClock.elapsedRealtime()+15000;final byte[] hash;
        Grant(String token,String connection,long epoch,byte[] hash){this.token=token;this.connection=connection;this.epoch=epoch;this.hash=hash;}
    }
}
