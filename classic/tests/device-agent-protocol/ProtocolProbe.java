package com.nixer.shell.agentqa;

import android.app.*;
import android.content.*;
import android.os.*;
import android.webkit.*;
import java.io.*;
import java.util.concurrent.*;
import org.json.*;

/** Runs the installed APK's assets in an isolated real WebView, with synthetic tools only. */
public final class ProtocolProbe extends Instrumentation {
    private WebView web;
    private String result;
    private final CountDownLatch completed=new CountDownLatch(1);
    @Override public void onCreate(Bundle args){super.onCreate(args);start();}
    private static String read(Context context,String path) throws Exception {
        try(InputStream in=context.getAssets().open(path);ByteArrayOutputStream out=new ByteArrayOutputStream()){
            byte[] b=new byte[8192];int n;while((n=in.read(b))!=-1)out.write(b,0,n);return out.toString("UTF-8");
        }
    }
    public final class Sink {
        @JavascriptInterface public void finish(String json){result=json;completed.countDown();}
    }
    @Override public void onStart(){
        Bundle report=new Bundle();
        try{
            Intent intent=new Intent().setClassName("com.nixer.deepseekshell.dev","com.local.deepseekshell.MainActivity").addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            Activity activity=startActivitySync(intent);waitForIdleSync();
            String protocol=read(getTargetContext(),"protocol.js"),runtime=read(getTargetContext(),"skill-runtime.js");
            String fixture=read(getContext(),"fixture.js");
            runOnMainSync(()->{
                web=new WebView(activity);web.getSettings().setJavaScriptEnabled(true);web.addJavascriptInterface(new Sink(),"Probe");
                web.setWebChromeClient(new WebChromeClient(){@Override public boolean onConsoleMessage(ConsoleMessage message){android.util.Log.i("ShellAgentQA","JS "+message.message()+" @"+message.sourceId()+":"+message.lineNumber());return true;}});
                web.setWebViewClient(new WebViewClient(){@Override public void onPageFinished(WebView view,String url){
                    view.evaluateJavascript(protocol+"\nwindow.ShellHost={load:async()=>({}),save:async()=>{}};window.ShellSkills={prompt:async()=>'',list:async()=> '[]'};\n"+runtime+"\n"+fixture,null);
                }});
                activity.setContentView(web);
                web.loadDataWithBaseURL("https://appassets.androidplatform.net/agent-qa", "<!doctype html><html><head></head><body></body></html>","text/html","UTF-8",null);
            });
            if(!completed.await(30,TimeUnit.SECONDS))throw new Exception("WebView protocol fixture timed out");
            JSONObject data=new JSONObject(result);if(!data.optBoolean("ok"))throw new Exception(result);
            android.util.Log.i("ShellAgentQA",result);report.putString("checks",result);
            finish(Activity.RESULT_OK,report);
        }catch(Throwable error){report.putString("error",android.util.Log.getStackTraceString(error));finish(Activity.RESULT_CANCELED,report);}
        finally{if(web!=null)runOnMainSync(()->{web.destroy();web=null;});}
    }
}
