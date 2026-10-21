package com.local.deepseekshell;

import android.app.Activity;
import android.content.*;
import android.os.*;
import java.util.concurrent.*;
import org.json.*;

final class LocalToolJavascript {
    static JSONObject evaluate(Activity c,String code) throws Exception {
        CompletableFuture<JSONObject> result=new CompletableFuture<>();Handler handler=new Handler(Looper.getMainLooper());
        Messenger callback=new Messenger(new Handler(Looper.getMainLooper(),m->{try{result.complete(new JSONObject(m.getData().getString("result")));}catch(Exception e){result.completeExceptionally(e);}return true;}));
        ServiceConnection connection=new ServiceConnection(){public void onServiceConnected(ComponentName name,IBinder binder){try{Message m=Message.obtain(null,1);Bundle b=new Bundle();b.putString("code",code);m.setData(b);m.replyTo=callback;new Messenger(binder).send(m);}catch(Exception e){result.completeExceptionally(e);}}public void onServiceDisconnected(ComponentName n){result.completeExceptionally(new Exception("计算进程已退出"));}public void onNullBinding(ComponentName n){result.completeExceptionally(new Exception("计算服务未连接"));}};
        boolean bound=LocalToolBridge.ui(c,()->c.bindService(new Intent(c,LocalJavascriptService.class),connection,Context.BIND_AUTO_CREATE));if(!bound)throw new Exception("无法启动独立计算服务");
        try{return result.get(6,TimeUnit.SECONDS);}catch(TimeoutException e){throw new Exception("JavaScript 超时，独立计算进程已结束，未重试");}finally{handler.post(()->{try{c.unbindService(connection);c.stopService(new Intent(c,LocalJavascriptService.class));}catch(Exception ignored){}});}
    }
}
