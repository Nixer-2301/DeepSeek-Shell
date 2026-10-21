package com.local.deepseekshell;

import android.app.*;import android.os.*;import android.widget.*;import org.json.*;

/** Separate synthetic-data APK only. Never compiled into the distributed Shell APK. */
public class LocalToolHarnessActivity extends Activity {
    public long epoch=1;public boolean accountReady=true;private TextView result;
    public void onCreate(Bundle state){super.onCreate(state);LinearLayout root=new LinearLayout(this);root.setOrientation(1);root.setPadding(24,72,24,24);result=new TextView(this);result.setText("Synthetic QA only — no account, API key or private data");root.addView(result);
        button(root,"查看工具与折叠分组",()->startActivity(new android.content.Intent(this,LocalToolsActivity.class)));
        button(root,"测试当前时间",()->call("get_time_info","{}",true));
        button(root,"测试计算 2*(3+4)",()->call("calculate","{\"expression\":\"2*(3+4)\"}",true));
        button(root,"测试关闭的短信工具",()->call("sms_send","{\"number\":\"123\",\"text\":\"DO NOT SEND fixture\"}",false));
        button(root,"测试危险操作确认（请取消）",()->call("clipboard_write","{\"text\":\"fixture-only\"}",true));
        button(root,"测试独立 JavaScript",()->call("eval_javascript","{\"code\":\"[1,2,3].map(x=>x*x)\"}",true));
        button(root,"测试询问用户",()->call("ask_user","{\"question\":\"QA fixture: 请回答 test\"}",true));setContentView(root);
        button(root,"测试后台确认（请取消）",()->{startActivity(new android.content.Intent(android.content.Intent.ACTION_MAIN).addCategory(android.content.Intent.CATEGORY_HOME));new Handler(Looper.getMainLooper()).postDelayed(()->call("clipboard_write","{\"text\":\"background-fixture-DO-NOT-WRITE\"}",true),1000);});
    }
    void button(LinearLayout root,String title,Runnable action){Button b=new Button(this);b.setText(title);b.setAllCaps(false);root.addView(b);b.setOnClickListener(v->action.run());}
    void call(String name,String json,boolean enable){try{getSharedPreferences(LocalToolCatalog.PREFS,0).edit().putBoolean("enabled."+name,enable).apply();JSONObject request=new JSONObject().put("action","local-tool-run").put("id","fixture-"+System.nanoTime()).put("name",name).put("arguments",new JSONObject(json)).put("origin","Synthetic fixture, not a real user action");result.setText("WAITING "+name);LocalToolBridge.handleMessage(this,request,new Reply(this));}catch(Exception e){result.setText(e.toString());}}
    public static class Reply {private final LocalToolHarnessActivity owner;Reply(LocalToolHarnessActivity a){owner=a;}public void postMessage(String value){owner.runOnUiThread(()->owner.result.setText(value));}}
}
