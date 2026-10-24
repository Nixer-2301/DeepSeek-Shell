package com.local.deepseekshell;

import android.content.*;
import android.content.pm.PackageManager;
import android.os.*;
import android.media.AudioManager;
import java.io.*;
import java.util.concurrent.*;
import org.json.*;
import rikka.shizuku.Shizuku;

final class LocalToolControl {
    private static volatile IBinder service;
    private static Shizuku.UserServiceArgs args;
    static volatile boolean rootGranted;
    static boolean shizukuGranted(){try{return Shizuku.pingBinder()&&Shizuku.checkSelfPermission()==PackageManager.PERMISSION_GRANTED;}catch(Throwable ignored){return false;}}
    static boolean probeRoot(){java.lang.Process p=null;try{p=new ProcessBuilder("su","-c","id -u").redirectErrorStream(true).start();if(!p.waitFor(8,TimeUnit.SECONDS)){p.destroyForcibly();return rootGranted=false;}byte[] bytes=new byte[1024];int n=p.getInputStream().read(bytes);return rootGranted=p.exitValue()==0&&n>0&&new String(bytes,0,n,java.nio.charset.StandardCharsets.UTF_8).trim().equals("0");}catch(Exception e){return rootGranted=false;}finally{if(p!=null)p.destroy();}}
    static String backend(Context c){return c.getSharedPreferences(LocalToolCatalog.PREFS,0).getString("backend",!shizukuGranted()&&rootGranted?"root":"shizuku");}
    static JSONObject status(Context c) throws Exception {
        boolean running=false,granted=false;int uid=-1;try{running=Shizuku.pingBinder();granted=running&&Shizuku.checkSelfPermission()==PackageManager.PERMISSION_GRANTED;if(granted)uid=Shizuku.getUid();}catch(Throwable ignored){}
        return new JSONObject().put("backend",backend(c)).put("shizuku_running",running).put("shizuku_granted",granted).put("shizuku_uid",uid).put("root_granted",rootGranted).put("root",rootGranted?"有":"无");
    }
    static synchronized void bind(Context c,CountDownLatch latch){
        args=new Shizuku.UserServiceArgs(new ComponentName(c,ShellControlService.class)).daemon(false).processNameSuffix("shell_tools").debuggable(false).version(1);
        Shizuku.bindUserService(args,new ServiceConnection(){public void onServiceConnected(ComponentName n,IBinder binder){service=binder;latch.countDown();}public void onServiceDisconnected(ComponentName n){service=null;}public void onBindingDied(ComponentName n){service=null;latch.countDown();}public void onNullBinding(ComponentName n){service=null;latch.countDown();}});
    }
    static String quote(String value){return "'"+value.replace("'","'\\''")+"'";}
    static String pkg(String value) throws Exception {if(!value.matches("[A-Za-z][A-Za-z0-9_]*(?:\\.[A-Za-z0-9_]+)+"))throw new Exception("包名无效");return quote(value);}
    static int range(JSONObject a,String key,int min,int max) throws Exception {long v=a.getLong(key);if(v<min||v>max)throw new Exception(key+" 超出范围 "+min+"～"+max);return (int)v;}
    static String command(Context c,String n,JSONObject a) throws Exception {
        switch(n){
            case "device_ui_hierarchy":return "uiautomator dump /data/local/tmp/shell-tools-ui.xml >/dev/null && cat /data/local/tmp/shell-tools-ui.xml";
            case "device_tap":return "input tap "+range(a,"x",0,16384)+" "+range(a,"y",0,16384);
            case "device_swipe":return "input swipe "+range(a,"x1",0,16384)+" "+range(a,"y1",0,16384)+" "+range(a,"x2",0,16384)+" "+range(a,"y2",0,16384)+" "+(a.has("duration_ms")?range(a,"duration_ms",50,5000):300);
            case "device_keyevent":return "input keyevent "+range(a,"code",0,400);
            case "device_shell":if(a.getString("command").trim().isEmpty()||a.getString("command").length()>8192)throw new Exception("shell 命令为空或过长");return a.getString("command");
            case "device_force_stop":if(c.getPackageName().equals(a.getString("package")))throw new Exception("请勿通过工具停止 Shell 自身");return "am force-stop "+pkg(a.getString("package"));
            case "device_install_apk":String path=a.getString("path");if(!path.startsWith("/")||!path.endsWith(".apk"))throw new Exception("需要设备上的 APK 绝对路径");return "pm install -r "+quote(path);
            case "device_uninstall_app":if(c.getPackageName().equals(a.getString("package")))throw new Exception("不能通过工具卸载 Shell 自身");return "pm uninstall "+pkg(a.getString("package"));
            case "device_setting_read":case "device_setting_write":if(!a.getString("key").matches("[a-zA-Z0-9_.-]{1,100}"))throw new Exception("设置键无效");return "settings "+(n.endsWith("read")?"get ":"put ")+a.getString("namespace")+" "+quote(a.getString("key"))+(n.endsWith("write")?" "+quote(a.getString("value")):"");
            case "device_set_volume":int max=((AudioManager)c.getSystemService(Context.AUDIO_SERVICE)).getStreamMaxVolume(AudioManager.STREAM_MUSIC);return "media volume --stream 3 --set "+range(a,"value",0,max);
            case "device_set_brightness":return "settings put system screen_brightness_mode 0 && settings put system screen_brightness "+range(a,"value",0,255);
            case "device_wifi":return "svc wifi "+(a.getBoolean("enabled")?"enable":"disable");
            case "device_bluetooth":return "svc bluetooth "+(a.getBoolean("enabled")?"enable":"disable");
            default:throw new Exception("未知控制操作");
        }
    }
    static JSONObject execute(Context c,String name,JSONObject a) throws Exception {
        if(name.equals("device_control_status"))return status(c);
        if(name.equals("device_input_text"))return ShellTextInputService.type(c,a.getString("text")).put("backend",LocalToolBridge.controlBackend(c));
        boolean screen=name.equals("device_screen_snapshot");
        JSONObject result=screen?(LocalToolBridge.controlBackend(c).equals("root")?ShellControlService.capture(new String[]{"su","-c","screencap -p"}):remote(c,"",2)):run(c,command(c,name,a));
        if(!result.optBoolean("ok"))throw new Exception(result.optBoolean("timed_out")?"控制命令超时，部分操作可能已发生；未重试":"系统返回失败，exit="+result.optInt("exit_code",-1)+"："+result.optString("output").substring(0,Math.min(1000,result.optString("output").length())));
        if(screen){JSONObject shot=LocalToolImages.store(c,result);result.remove("jpeg");result.put("screenshot",shot).put("image_sent_to_model",false).put("note","截图将作为独立图像随工具结果回传；若模型不支持视觉请如实说明，不自动重试原操作。");}
        return result.put("backend",LocalToolBridge.controlBackend(c));
    }
    static JSONObject run(Context c,String command) throws Exception {
        if(LocalToolBridge.controlBackend(c).equals("root"))return ShellControlService.run(new String[]{"su","-c",command});
        return remote(c,command,1);
    }
    private static JSONObject remote(Context c,String command,int transaction) throws Exception {
        if(!status(c).optBoolean("shizuku_granted"))throw new Exception("Shizuku 未运行或未授权，请在本地工具中授权");
        if(service==null||!service.isBinderAlive()){CountDownLatch latch=new CountDownLatch(1);new Handler(Looper.getMainLooper()).post(()->{try{bind(c,latch);}catch(Throwable error){latch.countDown();}});if(!latch.await(6000,TimeUnit.MILLISECONDS)||service==null)throw new Exception("Shizuku 用户服务未连接");}
        IBinder binder=service;Parcel input=Parcel.obtain(),output=Parcel.obtain();try{input.writeInterfaceToken(ShellControlService.DESCRIPTOR);input.writeString(command);if(!binder.transact(transaction,input,output,0))throw new Exception("Shizuku 调用未被处理");output.readException();return new JSONObject(output.readString());}finally{input.recycle();output.recycle();}
    }
}
