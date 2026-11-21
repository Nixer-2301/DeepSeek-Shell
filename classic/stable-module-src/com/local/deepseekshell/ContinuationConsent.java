package com.local.deepseekshell;

import android.app.Activity;
import android.app.Dialog;
import android.content.SharedPreferences;
import android.os.Build;
import android.os.SystemClock;
import android.os.Environment;
import android.util.AtomicFile;
import android.view.MotionEvent;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.net.URI;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.Iterator;
import java.util.UUID;
import java.util.WeakHashMap;
import java.util.concurrent.Executors;
import java.util.concurrent.ExecutorService;
import org.json.JSONArray;
import org.json.JSONObject;

/** Approves one exact text-only continuation request, bound to the active API connection. */
public final class ContinuationConsent {
    private static final String PREFIX = "official-cont-";
    private static final WeakHashMap<Activity, Grant> GRANTS = new WeakHashMap<>();
    private static final WeakHashMap<Activity, Dialog> DIALOGS = new WeakHashMap<>();
    private static final WeakHashMap<Activity, Long> GESTURES = new WeakHashMap<>();
    private static final ExecutorService EXPORTS = Executors.newSingleThreadExecutor();

    public static void recordGesture(Activity activity,MotionEvent event) {
        if(event.getActionMasked()==MotionEvent.ACTION_UP)GESTURES.put(activity,SystemClock.elapsedRealtime());
    }

    static boolean handle(Activity activity, JSONObject request, Object callback) {
        String action=request.optString("action");
        if ("continuation-archive".equals(action)||"continuation-archive-read".equals(action)) {
            EXPORTS.execute(() -> continuationArchive(request,callback,action.endsWith("-read")));
            return true;
        }
        if ("continuation-check".equals(action)) {
            activity.runOnUiThread(() -> {
                String conversation=request.optString("conversation");
                boolean automatic=request.optBoolean("automatic");
                Long gesture=automatic?null:GESTURES.remove(activity);
                boolean allowed=automatic
                    ? ChatFeatures.enabled(activity,ChatFeatures.NEW_CHATS)
                    : gesture!=null&&SystemClock.elapsedRealtime()-gesture<=1500;
                if(!allowed||!activity.hasWindowFocus()) {
                    fail(callback,request,"请在当前聊天页点按 API 接管按钮");return;
                }
                try {
                    reply(callback,request,activate(activity,conversation));
                } catch(Exception error) { fail(callback,request,"无法启用 API 接管，请检查已配置的 API"); }
            });
            return true;
        }
        if ("continuation-end".equals(action)) {
            activity.runOnUiThread(() -> {
                try {
                    String key=request.getString("conversation");
                    String grant=connection(activity)+":"+request.getString("approval");
                    if(grant.equals(takeovers(activity).getString(key,"")))takeovers(activity).edit().remove(key).apply();
                    reply(callback,request,"");
                } catch(Exception error) { fail(callback,request,"无法清除续聊授权"); }
            });
            return true;
        }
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
            JSONObject config = validateConnection(activity);
            URI endpoint=URI.create(config.optString("endpoint"));
            String model=config.optString("model").trim();
            JSONArray messages = request.getJSONArray("messages");
            String conversation=request.optString("conversation");
            byte[] hash = digest(messages,!conversation.isEmpty());
            String connection = connection(activity);
            long epoch = (long)field(activity,"epoch");
            if (!conversation.isEmpty()) {
                String approval=request.optString("approval");
                String key=request.optString("approvalKey");
                String saved=connection+":"+approval;
                if(!hasApproval(activity,conversation,key,approval,connection)) {
                    fail(callback,request,"当前会话的 API 连接已经改变");return;
                }
                if(!key.equals(conversation)&&!saved.equals(takeovers(activity).getString(conversation,""))
                        &&!takeovers(activity).edit().putString(conversation,saved).remove(key).commit()){
                    fail(callback,request,"无法保存 API 接管授权");return;
                }
                issue(activity,request,callback,connection,epoch,hash);
                return;
            }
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
                    issue(activity,request,callback,connection,epoch,hash);
                } catch(Exception error) {fail(callback,request,"API 连接已切换，请重试");}
                dialog.dismiss();
            });
        } catch(Exception error) {fail(callback,request,"续聊上下文不受支持或过长，未向 API 发送");}
    }

    private static JSONObject validateConnection(Activity activity) throws Exception {
        JSONObject config=(JSONObject)field(activity,"config");
        URI endpoint=URI.create(config.optString("endpoint"));
        if (activity.isFinishing()||activity.isDestroyed()||Boolean.TRUE.equals(field(activity,"api"))
                ||!"https".equalsIgnoreCase(endpoint.getScheme())||endpoint.getHost()==null||endpoint.getUserInfo()!=null
                ||config.optString("key").trim().isEmpty()||config.optString("model").trim().isEmpty()) throw new IllegalStateException();
        return config;
    }

    private static SharedPreferences takeovers(Activity activity){
        return activity.getSharedPreferences("official_api_takeovers",Activity.MODE_PRIVATE);
    }

    private static boolean hasApproval(Activity activity,String conversation,String key,String approval,String connection){
        return conversation.matches("[^|]{1,160}\\|[^|]{0,160}")&&!approval.isEmpty()
            &&(key.equals(conversation)||key.equals(conversation.substring(0,conversation.indexOf('|')+1)))
            &&((connection+":"+approval).equals(takeovers(activity).getString(key,""))
                ||(connection+":"+approval).equals(takeovers(activity).getString(conversation,"")));
    }

    public static boolean allowsAttachment(Activity activity,JSONObject request){
        String action=request.optString("action");
        if(!"attachment-import".equals(action)&&!"attachment-info".equals(action))return false;
        try{
            validateConnection(activity);
            return hasApproval(activity,request.optString("conversation"),request.optString("approvalKey"),
                request.optString("approval"),connection(activity));
        }catch(Exception ignored){return false;}
    }

    static String activate(Activity activity,String conversation) throws Exception {
        validateConnection(activity);
        if(!conversation.matches("[^|]{1,160}\\|[^|]{0,160}"))throw new IllegalArgumentException();
        String prefix=connection(activity)+":",prior=takeovers(activity).getString(conversation,"");
        if(prior.startsWith(prefix)&&prior.length()>prefix.length())return prior.substring(prefix.length());
        String grant=UUID.randomUUID().toString();
        if(!takeovers(activity).edit().putString(conversation,prefix+grant).commit())
            throw new IllegalStateException();
        return grant;
    }

    private static void issue(Activity activity,JSONObject request,Object callback,String connection,long epoch,byte[] hash) {
        String token=PREFIX+(request.optBoolean("thinking")?"medium-":"")+UUID.randomUUID();
        GRANTS.put(activity,new Grant(token,connection,epoch,hash));
        reply(callback,request,token);
    }

    private static boolean archiveKey(String key,String account) {
        return key.startsWith(account+"|")&&key.substring(account.length()+1).matches("[^|]{0,160}");
    }

    private static void continuationArchive(JSONObject request,Object callback,boolean read) {
        FileOutputStream output=null;
        AtomicFile file=null;
        try {
            String account=request.getString("account");
            if(!account.matches("[^|]{1,160}"))throw new IllegalArgumentException();
            if(Build.VERSION.SDK_INT>=30&&!Environment.isExternalStorageManager())throw new IllegalStateException();
            File documents=Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOCUMENTS);
            File path=new File(documents,"DeepSeek-Shell-API-continuations.json");
            file=new AtomicFile(path);
            JSONObject data;
            try {data=new JSONObject(new String(file.readFully(),StandardCharsets.UTF_8));}
            catch(FileNotFoundException missing){
                if(path.exists()||new File(path.getPath()+".bak").exists())throw missing;
                data=new JSONObject().put("schema",1).put("conversations",new JSONObject());
            }
            if(data.optInt("schema")!=1)throw new IllegalArgumentException();
            JSONObject conversations=data.getJSONObject("conversations");
            if(read){
                JSONObject scoped=new JSONObject();
                for(Iterator<String> keys=conversations.keys();keys.hasNext();){
                    String key=keys.next();if(archiveKey(key,account))scoped.put(key,conversations.get(key));
                }
                reply(callback,request,scoped.toString());return;
            }
            JSONObject updates=request.getJSONObject("conversations");
            for(Iterator<String> keys=updates.keys();keys.hasNext();){
                String key=keys.next();
                if(!archiveKey(key,account))throw new IllegalArgumentException();
                JSONObject record=updates.getJSONObject(key);
                JSONObject branch=record.getJSONObject("branch");
                if(record.optJSONArray("messages")==null||branch.has("approval")||branch.has("approvalKey"))throw new IllegalArgumentException();
                conversations.put(key,record);
            }
            JSONArray deleted=request.getJSONArray("removed");
            for(int i=0;i<deleted.length();i++){
                String key=deleted.getString(i);
                if(!archiveKey(key,account))throw new IllegalArgumentException();
                conversations.remove(key);
            }
            if(!documents.isDirectory()&&!documents.mkdirs())throw new IllegalStateException();
            output=file.startWrite();
            output.write(data.toString().getBytes(StandardCharsets.UTF_8));
            file.finishWrite(output);output=null;
            reply(callback,request,"Documents/DeepSeek-Shell-API-continuations.json");
        } catch(Exception error) {
            if(file!=null&&output!=null)file.failWrite(output);
            fail(callback,request,read?"无法读取 API 接管记录，请检查文档目录和文件权限"
                :"文档目录写入失败，聊天记录仍保存在应用内，请检查文件管理权限");
        }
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
                    && MessageDigest.isEqual(grant.hash,digest(request.getJSONArray("messages"),true));
        } catch(Exception error) {return false;}
    }

    private static byte[] digest(JSONArray messages,boolean attachmentsAllowed) throws Exception {
        if(messages.length()<1||messages.length()>10000)throw new IllegalArgumentException();
        boolean inConversation=false;
        for(int i=0;i<messages.length();i++){
            JSONObject row=messages.getJSONObject(i);
            String role=row.getString("role");
            boolean system="system".equals(role);
            boolean attachments=row.has("shell_attachments");
            if(row.length()!=(attachments?3:2)||!(system&&!inConversation||"user".equals(role)||"assistant".equals(role))
                    ||!(row.opt("content") instanceof String)||row.getString("content").trim().isEmpty()
                    ||i+1==messages.length()&&!"user".equals(role))throw new IllegalArgumentException();
            if(attachments){
                if(!attachmentsAllowed||!"user".equals(role))throw new IllegalArgumentException();
                JSONArray ids=row.getJSONArray("shell_attachments");
                for(int j=0;j<ids.length();j++)
                    if(!ids.getString(j).matches("[0-9a-f]{8}(?:-[0-9a-f]{4}){3}-[0-9a-f]{12}"))throw new IllegalArgumentException();
            }
            if(!system)inConversation=true;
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
