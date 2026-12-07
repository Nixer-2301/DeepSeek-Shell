package com.local.deepseekshell;

import android.app.*;
import android.content.*;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.os.*;
import android.view.*;
import android.widget.*;
import java.lang.reflect.Method;
import java.util.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.*;

/** All tool invocations, including keyword calls, enter this native authority gate. */
public final class LocalToolBridge {
    static final ExecutorService WORKERS=Executors.newFixedThreadPool(5);
    private static final Semaphore DEVICE_LANE=new Semaphore(1,true);
    static boolean needsScreenshot(String name){return Arrays.asList("device_tap","device_swipe","device_input_text","device_keyevent","device_shell","open_app","open_url","open_settings","open_app_settings","share_text","dial_phone","compose_sms","compose_email","open_camera","set_alarm","set_timer","device_force_stop","device_install_apk","device_uninstall_app").contains(name);}
    static JSONObject executeWithObservation(Activity a,String name,JSONObject args) throws Exception {
        boolean observe=needsScreenshot(name);if(observe)DEVICE_LANE.acquire();
        try{check();JSONObject result=LocalToolData.execute(a,name,args);if(observe&&result.optBoolean("ok",true)){
            Thread.sleep(700);check();ToolRunService.observing(true);try{ui(a,()->null);JSONObject screen=LocalToolControl.execute(a,"device_screen_snapshot",new JSONObject());result.put("screenshot",screen.getJSONObject("screenshot")).put("screenshot_delay_ms",700);}
            catch(Exception e){result.put("screenshot_error","操作已执行，但截图不可用："+e.getMessage()).put("action_executed",true);}
            finally{ToolRunService.observing(false);}
        }return result;}finally{if(observe)DEVICE_LANE.release();}
    }
    private static final Map<Activity,Map<String,Job>> JOBS=new WeakHashMap<>();
    private static final Semaphore CONFIRM=new Semaphore(1,true);
    private static final ThreadLocal<Job> CURRENT=new ThreadLocal<>();
    static final class Job {
        final Activity owner;final Object epoch;final String name,backend,conversation;final AtomicBoolean cancelled=new AtomicBoolean();volatile AlertDialog dialog;volatile Runnable overlayDismiss;
        Job(Activity a,String n) throws Exception {owner=a;name=n;epoch=LegacyBackupMigration.field(a,"epoch");backend=LocalToolControl.backend(a);conversation=ToolSessionAuthorization.current(a);}
        void check() throws Exception {if(cancelled.get()||owner.isFinishing()||owner.isDestroyed()||!epoch.equals(LegacyBackupMigration.field(owner,"epoch"))||!conversation.equals(ToolSessionAuthorization.current(owner))||!Boolean.TRUE.equals(LegacyBackupMigration.field(owner,"accountReady")))throw new Exception("工具请求已取消或当前会话已改变，未继续执行");if(AccountHealth.toolsPaused(owner))throw new Exception("防封引擎已暂停工具调用");if(!LocalToolCatalog.enabled(owner,name))throw new Exception("该工具已关闭");if(name.startsWith("device_")&&!backend.equals(LocalToolControl.backend(owner)))throw new Exception("控制后端已变化，请重新发起并确认操作");}
        void dismiss(){owner.runOnUiThread(()->{if(dialog!=null)dialog.dismiss();if(overlayDismiss!=null)overlayDismiss.run();});}
        void cancel(){cancelled.set(true);dismiss();}
    }
    // A visible confirmation dialog removes the activity's window focus, so focus alone misreports parallel tools as background.
    static boolean visible(Activity a){try{Object value=LegacyBackupMigration.field(a,"foreground");if(value instanceof Boolean)return (Boolean)value||a.hasWindowFocus();}catch(Exception ignored){}return a.hasWindowFocus();}
    static void awaitVisible(Job job) throws Exception {awaitVisible(job,true);}
    static void awaitVisible(Job job,boolean overlay) throws Exception {if(visible(job.owner)||overlay&&LocalToolOverlay.allowed(job.owner))return;ToolRunService.awaitingReturn(job.owner,true);try{long deadline=System.currentTimeMillis()+120000;while(!visible(job.owner)){job.check();if(System.currentTimeMillis()>deadline)throw new Exception("等待返回 Shell 确认超时，本次工具未执行");Thread.sleep(300);}}finally{ToolRunService.awaitingReturn(job.owner,false);}Thread.sleep(250);job.check();}
    static void check() throws Exception {Job job=CURRENT.get();if(job!=null)job.check();if(Thread.currentThread().isInterrupted())throw new Exception("工具已停止");}
    static void cancelAll(Activity a){ToolSessionAuthorization.revoke(a);synchronized(JOBS){Map<String,Job> jobs=JOBS.get(a);if(jobs!=null)for(Job job:jobs.values())job.cancel();}}
    static String controlBackend(Context c){Job job=CURRENT.get();return job==null?LocalToolControl.backend(c):job.backend;}
    static <T> T ui(Activity a,Callable<T> action) throws Exception {if(Looper.myLooper()==Looper.getMainLooper())return action.call();FutureTask<T> task=new FutureTask<>(action);a.runOnUiThread(task);try{return task.get(10000,TimeUnit.MILLISECONDS);}catch(Exception error){task.cancel(false);throw new Exception("界面操作超时或未完成");}}
    static void warning(AlertDialog dialog){MiuiStyle.applyDialog(dialog);GradientDrawable shape=new GradientDrawable();shape.setColor(Color.rgb(248,249,252));shape.setCornerRadius(MarketUi.dp(dialog.getContext(),28));shape.setStroke(MarketUi.dp(dialog.getContext(),1),Color.rgb(195,66,66));dialog.getWindow().getDecorView().setBackground(shape);}
    static JSONObject question(Activity a,String question) throws Exception {check();if(!CONFIRM.tryAcquire(130,TimeUnit.SECONDS))throw new Exception("已有确认窗口，请稍后再试");Job job=CURRENT.get();try{if(job!=null)awaitVisible(job,false);CompletableFuture<JSONObject> result=new CompletableFuture<>();a.runOnUiThread(()->{try{if(job!=null)job.check();EditText answer=new EditText(a);answer.setHint("输入你的回复");answer.setMinLines(2);answer.setMaxLines(6);answer.setFilters(new android.text.InputFilter[]{new android.text.InputFilter.LengthFilter(8000)});answer.setPadding(24,16,24,16);AlertDialog dialog=new AlertDialog.Builder(a).setTitle("模型想问你").setMessage(question).setView(answer).setPositiveButton("发送回答",(d,w)->{try{result.complete(LocalToolData.ok().put("answer",answer.getText().toString()));}catch(Exception error){result.completeExceptionally(error);}}).setNegativeButton("取消",(d,w)->result.completeExceptionally(new Exception("用户取消了回答"))).create();dialog.setOnDismissListener(d->{result.completeExceptionally(new Exception("提问窗口已关闭"));});if(job!=null)job.dialog=dialog;dialog.show();MiuiStyle.applyDialog(dialog);}catch(Exception error){result.completeExceptionally(error);}});try{return result.get(120,TimeUnit.SECONDS);}finally{a.runOnUiThread(()->{if(job!=null&&job.dialog!=null)job.dialog.dismiss();});}}finally{CONFIRM.release();}}
    static void confirm(Job job,JSONObject args,String origin) throws Exception {
        job.check();if(ToolSessionAuthorization.allowed(job))return;if(!CONFIRM.tryAcquire(130,TimeUnit.SECONDS))throw new Exception("已有待确认操作，本次未执行");
        try{awaitVisible(job);}catch(Exception error){CONFIRM.release();throw error;}
        CompletableFuture<Boolean> approved=new CompletableFuture<>();AtomicBoolean choice=new AtomicBoolean(false);try{
            job.owner.runOnUiThread(()->{try{job.check();if(ToolSessionAuthorization.allowed(job)){approved.complete(true);return;}String description="工具："+LocalToolPresentation.title(job.name)+"\n执行方式："+(job.name.startsWith("device_")?("root".equals(job.backend)?"Root":"Shizuku"):"Android 本机")+"\n\n"+LocalToolPresentation.arguments(args)+(origin.isEmpty()?"":"\n\n对应用户消息：\n"+origin)+"\n\n⚠️ 此操作可能发送信息、产生费用、修改或删除数据、改变系统状态。选择“本次会话内授权”后，当前对话所有已开启工具将自动同意，直到切换对话、停止执行、退出账号或撤销。不会开启关闭的工具，也不会授予系统权限。失败不自动重试。";
                if(!visible(job.owner)){job.overlayDismiss=LocalToolOverlay.show(job,description,approved);return;}
                TextView text=MarketUi.text(job.owner,description,14,MarketUi.TEXT);text.setTextIsSelectable(true);text.setPadding(24,12,24,16);ScrollView scroll=new ScrollView(job.owner);scroll.addView(text);scroll.setFillViewport(false);
                AlertDialog dialog=new AlertDialog.Builder(job.owner).setTitle("⚠️ 确认这次工具操作").setView(scroll).setPositiveButton("仅这一次",(d,w)->choice.set(true)).setNeutralButton("本次会话内授权",(d,w)->{try{ToolSessionAuthorization.grant(job);choice.set(true);}catch(Exception e){approved.completeExceptionally(e);}}).setNegativeButton("取消",(d,w)->choice.set(false)).create();job.dialog=dialog;dialog.setOnDismissListener(d->approved.complete(choice.get()));dialog.show();warning(dialog);dialog.getButton(AlertDialog.BUTTON_POSITIVE).setFilterTouchesWhenObscured(true);dialog.getButton(AlertDialog.BUTTON_NEUTRAL).setFilterTouchesWhenObscured(true);scroll.getLayoutParams().height=Math.min(MarketUi.dp(job.owner,360),job.owner.getResources().getDisplayMetrics().heightPixels/2);
            }catch(Exception error){approved.completeExceptionally(error);}});
            if(!approved.get(120,TimeUnit.SECONDS))throw new Exception("用户未同意，本次工具未执行");Thread.sleep(180);job.check();
        }finally{job.dismiss();CONFIRM.release();}
    }
    private static void reply(Object callback,String id,JSONObject result){try{Method method=callback.getClass().getMethod("postMessage",String.class);method.setAccessible(true);method.invoke(callback,new JSONObject().put("id",id).put("type","end").put("result",result.toString()).toString());}catch(Exception ignored){}}
    static JSONObject failure(String message){try{return new JSONObject().put("ok",false).put("error",message==null?"系统未确认工具执行成功":message);}catch(Exception ignored){return new JSONObject();}}
    public static boolean handleMessage(Activity activity,JSONObject input,Object callback){
        String action=input.optString("action"),id=input.optString("id");if(!action.startsWith("local-tool-"))return false;
        try{
            if(action.equals("local-tool-context")){if(ToolSessionAuthorization.context(activity,input.optString("conversation")))cancelAll(activity);reply(callback,id,LocalToolData.ok());return true;}
            if(action.equals("local-tool-revoke")){cancelAll(activity);reply(callback,id,LocalToolData.ok());return true;}
            if(action.equals("local-tool-cancel")){ToolSessionAuthorization.revoke(activity);synchronized(JOBS){Map<String,Job> jobs=JOBS.get(activity);if(jobs!=null){Job job=jobs.get(input.optString("call"));if(job!=null)job.cancel();}}reply(callback,id,LocalToolData.ok());return true;}
            if(action.equals("local-tool-catalog")){reply(callback,id,LocalToolCatalog.state(activity));return true;}
            if(action.equals("local-tool-image")){reply(callback,id,LocalToolImages.read(activity,input.getString("image_id")));return true;}
            if(action.equals("local-tool-sticker-image")){reply(callback,id,StickerLibraryStore.image(activity,input.getString("sticker_id")));return true;}
            if(!action.equals("local-tool-run"))throw new Exception("未知本地工具桥接操作");
            if(!input.optString("conversation").equals(ToolSessionAuthorization.current(activity)))throw new Exception("当前对话已改变，工具未执行");
            String name=input.getString("name");LocalToolCatalog.Entry entry=LocalToolCatalog.entry(name);JSONObject args=new JSONObject(input.getJSONObject("arguments").toString());LocalToolCatalog.validate(entry,args);
            if(!LocalToolCatalog.enabled(activity,name))throw new Exception("工具未开启："+name+"，请由用户在悬浮窗的本地工具中开启");
            Job job=new Job(activity,name);job.check();
            synchronized(JOBS){Map<String,Job> jobs=JOBS.computeIfAbsent(activity,k->new HashMap<>());if(jobs.size()>=5||jobs.containsKey(id))throw new Exception("工具请求重复或并行数量已达五项上限");jobs.put(id,job);}
            // Durable at-most-once marker contains only a random request ID, never arguments/results.
            android.content.SharedPreferences ledger=activity.getSharedPreferences("shell_local_tool_ledger",0);synchronized(LocalToolBridge.class){if(ledger.contains(id))throw new Exception("此工具请求已处理过，不会重复执行");if(ledger.getAll().size()>256)ledger.edit().clear().commit();if(!ledger.edit().putLong(id,System.currentTimeMillis()).commit())throw new Exception("无法保存防重复执行记录");}
            String origin=input.optString("origin");if(origin.length()>4000)origin=origin.substring(0,4000);final String description=origin;
            WORKERS.execute(()->{CURRENT.set(job);boolean started=false;try{job.check();if(entry.dangerous)confirm(job,args,description);job.check();started=true;JSONObject result=executeWithObservation(activity,name,args);job.check();if(!result.has("ok"))result.put("ok",true);reply(callback,id,result);}catch(Throwable error){Throwable cause=error instanceof ExecutionException&&error.getCause()!=null?error.getCause():error;String message=cause instanceof SecurityException?"系统权限不足，请打开该工具的权限管理":cause.getMessage();if(started&&entry.dangerous)message=message+"；操作未确认完成，可能已有部分效果，不会自动重试";reply(callback,id,failure(message));}finally{CURRENT.remove();synchronized(JOBS){Map<String,Job> jobs=JOBS.get(activity);if(jobs!=null)jobs.remove(id);}}});
        }catch(Exception error){synchronized(JOBS){Map<String,Job> jobs=JOBS.get(activity);if(jobs!=null)jobs.remove(id);}reply(callback,id,failure(error.getMessage()));}
        return true;
    }
}
