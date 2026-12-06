package com.local.deepseekshell;

import android.app.*;
import android.content.*;
import android.graphics.*;
import android.os.*;
import android.view.*;
import android.widget.*;
import java.util.*;
import org.json.*;

/** User-visible, cancellable tool run. No notification or overlay contains arguments. */
public final class ToolRunService extends Service {
    static final String CHANNEL="shell_tool_runs";static final int NOTICE=14501;
    private static final Map<String,Run> RUNS=new LinkedHashMap<>();
    private static ToolRunService instance;
    private static final Handler MAIN=new Handler(Looper.getMainLooper());
    private View overlay;private TextView label;private WindowManager manager;private static int observations;
    static void observing(boolean start){MAIN.post(()->{observations=Math.max(0,observations+(start?1:-1));if(instance!=null)instance.refresh();});}
    static final class Run {final Activity owner;final Object callback;final String id;String text="工具调用中",error="",resume;boolean background;Run(Activity a,Object cb,String key){owner=a;callback=cb;id=key;}}
    static synchronized boolean active(Activity a){for(Run r:RUNS.values())if(r.owner==a)return true;return false;}
    static void post(Object cb,String id,String type){try{java.lang.reflect.Method m=cb.getClass().getMethod("postMessage",String.class);m.setAccessible(true);m.invoke(cb,new JSONObject().put("id",id).put("type",type).put("result","{}").toString());}catch(Exception ignored){}}
    static boolean handleMessage(Activity a,JSONObject input,Object callback){
        String action=input.optString("action");if(!action.startsWith("tool-run-"))return false;
        MAIN.post(()->{try{String id=input.optString("run",input.optString("id"));
            if(action.equals("tool-run-start")){if(AccountHealth.toolsPaused(a))throw new Exception("防封引擎已暂停工具调用");Run run=new Run(a,callback,input.getString("id"));run.background=!LocalToolBridge.visible(a);try{a.startForegroundService(new Intent(a,ToolRunService.class));synchronized(ToolRunService.class){RUNS.put(run.id,run);}}catch(Exception unavailable){post(callback,run.id,"error");return;}}
            else{Run r; synchronized(ToolRunService.class){r=RUNS.get(id);}if(r==null){post(callback,input.getString("id"),"end");return;}if(r.owner!=a)throw new Exception("工具会话已结束");
                if(action.equals("tool-run-update")){String phase=input.optString("phase");JSONArray names=input.optJSONArray("tools");List<String> titles=new ArrayList<>();if(names!=null)for(int i=0;i<Math.min(5,names.length());i++){String n=names.optString(i);titles.add(LocalToolCatalog.ENTRIES.containsKey(n)?LocalToolPresentation.title(n):n.startsWith("memory_")?"记忆工具":n.startsWith("skill_")?"SKILL 工具":n.equals("search")?"网页搜索":n.equals("fetch")?"浏览网页":"工具");}if(r.error.isEmpty())r.text=phase.equals("executing")?"正在执行："+android.text.TextUtils.join("、",titles):"正在根据工具结果继续处理";}
                else if(action.equals("tool-run-error")){String text=input.optString("message").replaceAll("\\s+"," ").trim();if(!text.isEmpty()){r.error=text.substring(0,Math.min(300,text.length()));r.text="工具调用失败："+r.error;}}
                else if(action.equals("tool-run-finish")){boolean back=r.background&&!LocalToolBridge.visible(a);synchronized(ToolRunService.class){RUNS.remove(id);}post(r.callback,r.id,"end");if(back){completed(a,r.error);if(!r.error.isEmpty())bringBack(a);}}
                post(callback,input.getString("id"),"end");
            }if(instance!=null)instance.refresh();
        }catch(Exception error){post(callback,input.optString("id"),"error");}});return true;
    }
    static void awaitingReturn(Activity a,boolean waiting){MAIN.post(()->{synchronized(ToolRunService.class){for(Run r:RUNS.values())if(r.owner==a&&r.error.isEmpty()){if(waiting){if(r.resume==null)r.resume=r.text;r.text="需要你确认操作：请返回 Shell";}else if(r.resume!=null){r.text=r.resume;r.resume=null;}}}if(instance!=null)instance.refresh();});}
    public static void visibility(Activity a,boolean visible){MAIN.post(()->{synchronized(ToolRunService.class){for(Run r:RUNS.values())if(r.owner==a&&!visible)r.background=true;}if(instance!=null)instance.refresh();});}
    private static void bringBack(Activity a){try{Intent intent=a.getPackageManager().getLaunchIntentForPackage(a.getPackageName());if(intent!=null){intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK|Intent.FLAG_ACTIVITY_REORDER_TO_FRONT|Intent.FLAG_ACTIVITY_SINGLE_TOP);a.startActivity(intent);}}catch(Exception ignored){/* Completion notification remains available if Android blocks background launch. */}}
    private static void completed(Activity a,String error){try{NotificationManager nm=a.getSystemService(NotificationManager.class);Intent launch=a.getPackageManager().getLaunchIntentForPackage(a.getPackageName());if(launch==null)return;String text=error.isEmpty()?"点击返回查看回答与执行记录":"工具调用失败："+error;PendingIntent open=PendingIntent.getActivity(a,147,launch,PendingIntent.FLAG_IMMUTABLE|PendingIntent.FLAG_UPDATE_CURRENT);nm.notify(NOTICE+1,new Notification.Builder(a,CHANNEL).setSmallIcon(android.R.drawable.stat_notify_sync_noanim).setContentTitle("Shell · 工具处理结束").setContentText(text).setStyle(new Notification.BigTextStyle().bigText(text)).setContentIntent(open).setAutoCancel(true).build());}catch(Exception ignored){}}
    public static void requestNotifications(Activity a){MiuiStyle.applyDialog(new AlertDialog.Builder(a).setTitle("工具执行通知").setMessage("仅在工具运行时显示进度和停止按钮。允许通知后，离开 Shell 也能查看状态。悬浮条需要另外授予悬浮窗权限；系统可能限制自动返回，此时可点击完成通知返回。").setNegativeButton("暂不",null).setPositiveButton("设置通知",(d,w)->{if(Build.VERSION.SDK_INT>=33&&a.checkSelfPermission(android.Manifest.permission.POST_NOTIFICATIONS)!=android.content.pm.PackageManager.PERMISSION_GRANTED)a.requestPermissions(new String[]{android.Manifest.permission.POST_NOTIFICATIONS},14502);else a.startActivity(new Intent(android.provider.Settings.ACTION_APP_NOTIFICATION_SETTINGS).putExtra(android.provider.Settings.EXTRA_APP_PACKAGE,a.getPackageName()));}).show());}
    public static void dispose(Activity a){MAIN.post(()->{List<Run> removed=new ArrayList<>();synchronized(ToolRunService.class){Iterator<Run> it=RUNS.values().iterator();while(it.hasNext()){Run r=it.next();if(r.owner==a){removed.add(r);it.remove();}}}LocalToolBridge.cancelAll(a);for(Run r:removed)post(r.callback,r.id,"cancel");if(instance!=null)instance.refresh();});}
    private void cancelAll(){List<Run> runs;synchronized(ToolRunService.class){runs=new ArrayList<>(RUNS.values());RUNS.clear();}for(Run r:runs){LocalToolBridge.cancelAll(r.owner);post(r.callback,r.id,"cancel");}refresh();}
    @Override public void onCreate(){super.onCreate();instance=this;NotificationManager nm=getSystemService(NotificationManager.class);NotificationChannel channel=new NotificationChannel(CHANNEL,"模型工具执行",NotificationManager.IMPORTANCE_LOW);channel.setDescription("工具运行期间显示进度，可随时停止");nm.createNotificationChannel(channel);}
    @Override public int onStartCommand(Intent intent,int flags,int startId){if(intent!=null&&"stop".equals(intent.getAction())){cancelAll();return START_NOT_STICKY;}refresh();return START_NOT_STICKY;}
    private void refresh(){
        List<Run> runs;synchronized(ToolRunService.class){runs=new ArrayList<>(RUNS.values());}if(runs.isEmpty()){removeOverlay();stopForeground(STOP_FOREGROUND_REMOVE);stopSelf();return;}
        Run r=runs.get(runs.size()-1);Intent launch=getPackageManager().getLaunchIntentForPackage(getPackageName());PendingIntent open=PendingIntent.getActivity(this,145,launch,PendingIntent.FLAG_IMMUTABLE|PendingIntent.FLAG_UPDATE_CURRENT);PendingIntent stop=PendingIntent.getService(this,146,new Intent(this,ToolRunService.class).setAction("stop"),PendingIntent.FLAG_IMMUTABLE|PendingIntent.FLAG_UPDATE_CURRENT);
        Notification notice=new Notification.Builder(this,CHANNEL).setSmallIcon(android.R.drawable.stat_notify_sync).setContentTitle("Shell · 工具执行中").setContentText(r.text).setStyle(new Notification.BigTextStyle().bigText(r.text)).setOngoing(true).setOnlyAlertOnce(true).setContentIntent(open).addAction(new Notification.Action.Builder(null,"停止执行",stop).build()).build();startForeground(NOTICE,notice);
        if(observations==0&&!LocalToolBridge.visible(r.owner)&&LocalToolOverlay.allowed(this))showOverlay(r.text);else removeOverlay();
    }
    private void showOverlay(String text){if(overlay==null){manager=(WindowManager)getSystemService(WINDOW_SERVICE);LinearLayout card=new LinearLayout(this);card.setGravity(Gravity.CENTER_VERTICAL);card.setPadding(20,12,12,12);card.setBackground(MarketUi.shape(this,0xf5ffffff,22));card.setElevation(12);label=MarketUi.text(this,text,12,MarketUi.TEXT);label.setMaxLines(2);card.addView(label,new LinearLayout.LayoutParams(0,-2,1));TextView stop=MarketUi.text(this,"停止",12,0xffc34242);stop.setPadding(16,14,16,14);stop.setOnClickListener(v->cancelAll());card.addView(stop);WindowManager.LayoutParams p=new WindowManager.LayoutParams(Math.min(MarketUi.dp(this,320),getResources().getDisplayMetrics().widthPixels-MarketUi.dp(this,32)),-2,WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY,WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE|WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL,PixelFormat.TRANSLUCENT);p.gravity=Gravity.TOP|Gravity.CENTER_HORIZONTAL;p.y=MarketUi.dp(this,40);p.setTitle("Shell：工具执行状态");try{manager.addView(card,p);overlay=card;UiMotion.enter(card);}catch(Exception ignored){overlay=null;}}if(label!=null)label.setText(text);}
    private void removeOverlay(){if(overlay!=null){try{manager.removeViewImmediate(overlay);}catch(Exception ignored){}overlay=null;label=null;}}
    @Override public void onDestroy(){removeOverlay();List<Run> remaining;synchronized(ToolRunService.class){remaining=new ArrayList<>(RUNS.values());RUNS.clear();observations=0;}for(Run r:remaining){LocalToolBridge.cancelAll(r.owner);post(r.callback,r.id,"cancel");}instance=null;super.onDestroy();}
    @Override public IBinder onBind(Intent intent){return null;}
}
