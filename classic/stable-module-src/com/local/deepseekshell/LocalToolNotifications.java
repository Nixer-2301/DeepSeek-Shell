package com.local.deepseekshell;

import android.content.*;
import android.service.notification.*;
import android.app.Notification;
import android.app.NotificationManager;
import android.provider.Settings;
import android.os.Build;
import org.json.*;

public final class LocalToolNotifications extends NotificationListenerService {
    static volatile LocalToolNotifications connected;
    private volatile boolean live;
    @Override public void onListenerConnected(){super.onListenerConnected();live=true;connected=this;}
    @Override public void onListenerDisconnected(){live=false;if(connected==this)connected=null;super.onListenerDisconnected();}
    @Override public void onDestroy(){live=false;if(connected==this)connected=null;super.onDestroy();}
    enum State { NEEDS_AUTHORIZATION, WAITING_FOR_SERVICE, READY }
    static State evaluate(boolean granted,boolean callbackConnected,boolean reachable){return !granted?State.NEEDS_AUTHORIZATION:callbackConnected&&reachable?State.READY:State.WAITING_FOR_SERVICE;}
    static boolean authorized(Context c){
        ComponentName name=new ComponentName(c,LocalToolNotifications.class);
        if(Build.VERSION.SDK_INT>=27){try{return ((NotificationManager)c.getSystemService(Context.NOTIFICATION_SERVICE)).isNotificationListenerAccessGranted(name);}catch(Exception ignored){return false;}}
        String value=Settings.Secure.getString(c.getContentResolver(),"enabled_notification_listeners");
        if(value!=null)for(String item:value.split(":"))if(name.equals(ComponentName.unflattenFromString(item)))return true;return false;
    }
    static State state(Context c){
        boolean granted=authorized(c);LocalToolNotifications service=connected;boolean reachable=false;
        if(granted&&service!=null&&service.live){try{reachable=service.getActiveNotifications()!=null;}catch(Exception ignored){}}
        return evaluate(granted,service!=null&&service.live,reachable);
    }
    static String status(Context c){State s=state(c);return s==State.READY?"监听服务已就绪":s==State.NEEDS_AUTHORIZATION?"需要通知访问授权":"已授权，等待监听服务连接";}
    static void rebind(Context c){try{NotificationListenerService.requestRebind(new ComponentName(c,LocalToolNotifications.class));}catch(RuntimeException ignored){/* Keep waiting/not-ready; the user can still open the system authorization page. */}}
    static Intent authorizationIntent(Context c){return new Intent(Settings.ACTION_NOTIFICATION_LISTENER_SETTINGS).putExtra(":settings:fragment_args_key",new ComponentName(c,LocalToolNotifications.class).flattenToString());}
    static LocalToolNotifications listener(Context c) throws Exception {LocalToolNotifications service=connected;if(state(c)!=State.READY||service==null||service!=connected)throw new Exception(status(c)+"，请在本地工具中配置；不会把未连接当作没有通知");return service;}
    static JSONObject snapshot(Context c,String pkg) throws Exception {JSONArray out=new JSONArray();StatusBarNotification[] items=listener(c).getActiveNotifications();if(items==null)throw new Exception("系统没有返回通知快照");for(StatusBarNotification item:items){if(!pkg.isEmpty()&&!item.getPackageName().equals(pkg))continue;if(out.length()>=30)break;Notification n=item.getNotification();String title=String.valueOf(n.extras.getCharSequence(Notification.EXTRA_TITLE,"")),text=String.valueOf(n.extras.getCharSequence(Notification.EXTRA_BIG_TEXT,n.extras.getCharSequence(Notification.EXTRA_TEXT,"")));boolean secret=(title+text).matches("(?is).*(验证码|verification code|one.?time|OTP|校验码).*" );out.put(new JSONObject().put("key",item.getKey()).put("package",item.getPackageName()).put("title",secret?"验证码通知（已遮蔽）":clip(title,160)).put("text",secret?"[私密验证码已遮蔽]":clip(text,1000)).put("timestamp_ms",item.getPostTime()));}return LocalToolData.ok().put("items",out);}
    static String clip(String value,int length){return value.substring(0,Math.min(value.length(),length));}
}
