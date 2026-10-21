package com.local.deepseekshell;

import android.app.Service;
import android.content.Intent;
import android.os.*;
import android.webkit.*;
import java.io.ByteArrayInputStream;
import org.json.*;

/** Separate Android process AND WebView data directory, with no native JS bridge. */
public final class LocalJavascriptService extends Service {
    private WebView web;
    @Override public IBinder onBind(Intent intent){return new Messenger(new Handler(Looper.getMainLooper(),message->{if(message.what!=1)return false;run(message.getData().getString("code",""),message.replyTo);return true;})).getBinder();}
    private void run(String code,Messenger callback){
        try{
            if(web!=null)throw new Exception("计算服务忙");
            if(Build.VERSION.SDK_INT>=28)WebView.setDataDirectorySuffix("local_tool_js");
            web=new WebView(this);web.getSettings().setJavaScriptEnabled(true);web.getSettings().setAllowFileAccess(false);web.getSettings().setAllowContentAccess(false);web.getSettings().setBlockNetworkLoads(true);web.getSettings().setDomStorageEnabled(false);web.getSettings().setSupportMultipleWindows(false);
            web.setWebViewClient(new WebViewClient(){boolean evaluated;@Override public WebResourceResponse shouldInterceptRequest(WebView v,WebResourceRequest r){return new WebResourceResponse("text/plain","UTF-8",new ByteArrayInputStream(new byte[0]));}@Override public boolean shouldOverrideUrlLoading(WebView v,WebResourceRequest r){return true;}@Override public void onPageFinished(WebView view,String url){if(evaluated)return;evaluated=true;view.evaluateJavascript("(()=>{try{let result=(0,eval)("+JSONObject.quote(code)+");if(result&&typeof result.then==='function')throw Error('只支持同步计算');let text=JSON.stringify(result);return JSON.stringify({ok:true,result:text===undefined?'undefined':text.slice(0,16000),truncated:!!text&&text.length>16000});}catch(e){return JSON.stringify({ok:false,error:String(e).slice(0,500)});}})()",value->{try{Object decoded=new JSONTokener(value).nextValue();send(callback,String.valueOf(decoded));}catch(Exception e){send(callback,"{\"ok\":false,\"error\":\"计算结果格式无效\"}");}});}});
            web.loadDataWithBaseURL(null,"<meta http-equiv=\"Content-Security-Policy\" content=\"default-src 'none'; script-src 'unsafe-inline' 'unsafe-eval'; connect-src 'none'; form-action 'none'; base-uri 'none'\"><body></body>","text/html","UTF-8",null);
            new Handler(Looper.getMainLooper()).postDelayed(()->{send(callback,"{\"ok\":false,\"error\":\"JavaScript 执行超过2秒\"}");stopSelf();},2500);
        }catch(Exception e){send(callback,"{\"ok\":false,\"error\":\"独立计算服务不可用\"}");}
    }
    private void send(Messenger callback,String result){try{Message m=Message.obtain(null,1);Bundle b=new Bundle();b.putString("result",result);m.setData(b);callback.send(m);}catch(Exception ignored){}}
    @Override public void onDestroy(){if(web!=null){web.stopLoading();web.destroy();web=null;}super.onDestroy();android.os.Process.killProcess(android.os.Process.myPid());}
}
