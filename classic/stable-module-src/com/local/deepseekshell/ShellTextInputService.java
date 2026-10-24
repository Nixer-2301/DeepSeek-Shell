package com.local.deepseekshell;

import android.content.*;
import android.inputmethodservice.InputMethodService;
import android.os.*;
import android.provider.Settings;
import android.view.inputmethod.*;
import java.util.concurrent.*;
import org.json.JSONObject;

/** One-shot Unicode input. No exported text receiver, clipboard or input logging. */
public class ShellTextInputService extends InputMethodService {
    private static final String PREFS="shell_tool_input";
    private static volatile Request pending;
    private static volatile ShellTextInputService active;
    static final class Request {
        final String text;final CompletableFuture<Boolean> done=new CompletableFuture<>();
        final long deadline=SystemClock.elapsedRealtime()+8000;
        private boolean consumed;
        Request(String value){text=value;}
        synchronized void commit(InputConnection connection){
            if(consumed||connection==null||SystemClock.elapsedRealtime()>=deadline)return;
            consumed=true;
            try{done.complete(connection.commitText(text,1));}catch(Exception error){done.completeExceptionally(error);}
        }
        synchronized void cancel(){consumed=true;}
    }
    static void validate(String text) throws Exception {
        if(text==null||text.isEmpty()||text.length()>16000||text.indexOf('\0')>=0)throw new Exception("输入文字不能为空、含空字符或超过16000字");
    }
    private void deliver(){
        Request request=pending;
        if(request!=null){request.commit(getCurrentInputConnection());if(!request.done.isDone())return;}
        String previous=getSharedPreferences(PREFS,0).getString("previous","");
        if(!previous.isEmpty())try{switchInputMethod(previous);}catch(Exception ignored){}
    }
    @Override public void onCreate(){super.onCreate();active=this;}
    @Override public void onDestroy(){if(active==this)active=null;super.onDestroy();}
    @Override public void onStartInput(EditorInfo info,boolean restarting){super.onStartInput(info,restarting);new Handler(Looper.getMainLooper()).post(this::deliver);}
    @Override public void onStartInputView(EditorInfo info,boolean restarting){super.onStartInputView(info,restarting);deliver();}
    @Override public boolean onEvaluateInputViewShown(){return false;}
    @Override public boolean onEvaluateFullscreenMode(){return false;}
    static synchronized JSONObject type(Context context,String text) throws Exception {
        validate(text);LocalToolBridge.check();
        String own=new ComponentName(context,ShellTextInputService.class).flattenToString();
        String previous=Settings.Secure.getString(context.getContentResolver(),Settings.Secure.DEFAULT_INPUT_METHOD);
        if(own.equals(previous))previous=context.getSharedPreferences(PREFS,0).getString("previous","");
        if(previous==null||ComponentName.unflattenFromString(previous)==null||previous.equals(own))throw new Exception("无法确认原输入法，请先选择常用输入法后重试");
        boolean enabled=false;
        for(InputMethodInfo info:((InputMethodManager)context.getSystemService(INPUT_METHOD_SERVICE)).getEnabledInputMethodList())if(info.getId().equals(own))enabled=true;
        if(!context.getSharedPreferences(PREFS,0).edit().putString("previous",previous).commit())throw new Exception("无法保存原输入法，未输入文字");
        Request request=new Request(text);pending=request;String restoreWarning=null;Exception failure=null;
        try{
            JSONObject switched=LocalToolControl.run(context,"ime enable "+LocalToolControl.quote(own)+" && ime set "+LocalToolControl.quote(own));
            if(!switched.optBoolean("ok"))throw new Exception("无法启用文字输入服务，请检查 Root / Shizuku 授权："+switched.optString("output"));
            ShellTextInputService service=active;if(service!=null)new Handler(Looper.getMainLooper()).post(service::deliver);
            while(!request.done.isDone()&&SystemClock.elapsedRealtime()<request.deadline){LocalToolBridge.check();Thread.sleep(50);}
            if(!request.done.isDone())throw new Exception("没有可输入的文本框，请先点击目标输入框；未输入文字");
            if(!request.done.get())throw new Exception("目标应用拒绝输入文字，未自动重试");
        }catch(Exception error){failure=error;}finally{
            request.cancel();if(pending==request)pending=null;
            try{
                JSONObject restored=LocalToolControl.run(context,"ime set "+LocalToolControl.quote(previous)+(enabled?"":" && ime disable "+LocalToolControl.quote(own)));
                if(!restored.optBoolean("ok"))restoreWarning="文字操作已结束，但原输入法恢复失败，请在系统中手动切换输入法";
            }catch(Exception error){restoreWarning="文字操作已结束，但原输入法恢复失败，请在系统中手动切换输入法";}
        }
        if(failure!=null)throw new Exception(failure.getMessage()+(restoreWarning==null?"":"；"+restoreWarning));
        JSONObject result=new JSONObject().put("ok",true).put("characters",text.codePointCount(0,text.length())).put("method","input_connection").put("keyboard_restored",restoreWarning==null);
        if(restoreWarning!=null)result.put("warning",restoreWarning);
        return result;
    }
}
