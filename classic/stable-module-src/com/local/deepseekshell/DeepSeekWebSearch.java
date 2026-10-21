package com.local.deepseekshell;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URI;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.Map;
import java.util.WeakHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.JSONArray;
import org.json.JSONObject;

/** Independent official Search JSON API. Keys never cross into JavaScript. */
public final class DeepSeekWebSearch {
    static final String ENDPOINT = "https://api.deepseek.com/v1/tools/search";
    static final String FETCH_ENDPOINT = "https://api.deepseek.com/v1/tools/fetch";
    static final String PREFS = "shell_deepseek_search_agent_v2";
    private static final ExecutorService WORKERS = Executors.newFixedThreadPool(2);
    private static final Map<Activity, Map<String, Job>> JOBS = new WeakHashMap<>();
    private static long nextRequest;
    private DeepSeekWebSearch() {}

    interface ConnectionFactory { HttpURLConnection open(URL url) throws Exception; }
    static final class Job {
        final AtomicBoolean cancelled = new AtomicBoolean();
        volatile HttpURLConnection connection;
        void cancel() { cancelled.set(true); HttpURLConnection c=connection;if(c!=null)c.disconnect(); }
        void check() throws Exception { if(cancelled.get())throw new Exception("已停止网页搜索"); }
    }
    static boolean official(JSONObject config) {
        try {
            URI uri=new URI(config.optString("endpoint", "").trim());
            return "https".equalsIgnoreCase(uri.getScheme()) && "api.deepseek.com".equalsIgnoreCase(uri.getHost())
                    && (uri.getPort()==-1||uri.getPort()==443) && uri.getRawUserInfo()==null
                    && uri.getRawQuery()==null && uri.getRawFragment()==null;
        } catch(Exception invalid) { return false; }
    }
    static JSONObject capability(JSONObject config, boolean api) throws Exception {
        boolean available=api&&official(config)&&!config.optString("key", "").trim().isEmpty();
        return new JSONObject().put("available", available).put("provider", "deepseek")
                .put("paid", true).put("count", 5).put("reason", available?"":"仅支持已配置官方 API Key 的 api.deepseek.com 连接");
    }
    private static JSONObject config(Activity activity) throws Exception { return PromptTurnState.copy(PromptTurnState.config(activity)); }
    private static boolean api(Activity activity) throws Exception {
        return Boolean.TRUE.equals(LegacyBackupMigration.field(activity,"api"))
                && Boolean.TRUE.equals(LegacyBackupMigration.field(activity,"accountReady"));
    }
    private static Object epoch(Activity activity) throws Exception { return LegacyBackupMigration.field(activity,"epoch"); }
    private static boolean consent(Context context) { return context.getSharedPreferences(PREFS,0).getBoolean("accepted",false); }
    static JSONObject body(JSONObject input) throws Exception {
        Object raw=input.opt("query");if(!(raw instanceof String))throw new Exception("搜索词必须是文本");
        String query=((String)raw).trim();int length=query.codePointCount(0,query.length());
        if(length<1||length>128)throw new Exception("搜索词需为 1～128 个 Unicode 字符");
        JSONObject body=new JSONObject().put("query",query).put("count",5).put("need_content",true);
        Object original=input.opt("ori_question");
        if(original instanceof String){String value=((String)original).trim();if(!value.isEmpty()&&value.codePointCount(0,value.length())<=128)body.put("ori_question",value);}
        // Never add localization: this client does not upload the user's IP.
        return body;
    }
    static JSONObject fetchBody(JSONObject input) throws Exception {
        Object value=input.opt("url");if(!(value instanceof String)||safeUrl((String)value).isEmpty())throw new Exception("浏览地址必须为不含账号密码的 HTTP/HTTPS URL");
        return new JSONObject().put("url",safeUrl((String)value));
    }
    static JSONObject normalizeFetch(JSONObject raw,String url) throws Exception {
        if(!(raw.opt("content") instanceof String))throw new Exception("网页正文格式无效");
        String content=raw.getString("content");
        return new JSONObject().put("ok",true).put("provider","deepseek").put("url",url)
            .put("title",clip(raw.optString("title",""),240)).put("content",clip(content,12000)).put("content_truncated",content.length()>12000);
    }
    static String safeUrl(String value) {
        try { URI uri=new URI(value);return (("http".equalsIgnoreCase(uri.getScheme())||"https".equalsIgnoreCase(uri.getScheme()))
                && uri.getHost()!=null && uri.getRawUserInfo()==null && value.length()<=8192)?uri.toASCIIString():""; }
        catch(Exception invalid){return "";}
    }
    private static String clip(String value,int limit){return value.length()>limit?value.substring(0,limit):value;}
    static JSONObject normalize(JSONObject raw) throws Exception {
        JSONArray source=raw.optJSONArray("results");if(source==null)throw new Exception("网页搜索响应缺少 results 数组");
        JSONArray items=new JSONArray();
        for(int i=0;i<Math.min(5,source.length());i++){
            JSONObject row=source.optJSONObject(i);if(row==null)throw new Exception("网页搜索结果格式无效");
            String url=safeUrl(row.optString("url",""));if(url.isEmpty())continue;
            String content=row.optString("content","");
            items.put(new JSONObject().put("title",clip(row.optString("title","未命名网页"),240)).put("url",url)
                    .put("snippet",clip(row.optString("snippet",""),400)).put("summary",clip(row.optString("summary",""),1200))
                    .put("content",clip(content,4000)).put("content_truncated",content.length()>4000)
                    .put("site_name",clip(row.optString("site_name",""),160)).put("date",clip(row.optString("date",""),80)));
        }
        return new JSONObject().put("ok",true).put("provider","deepseek").put("results",items);
    }
    static String httpError(int status) {
        switch(status){
            case 400:return "网页搜索参数错误（HTTP 400），未自动重试";
            case 401:return "DeepSeek 搜索 API Key 无效（HTTP 401）";
            case 402:return "DeepSeek 搜索账号余额不足（HTTP 402）";
            case 403:return "DeepSeek 搜索请求被拒绝（HTTP 403）";
            case 429:return "网页搜索请求过于频繁（HTTP 429），请稍后重试";
            default:return "网页搜索返回 HTTP "+status+"，未自动重试";
        }
    }
    static JSONObject request(JSONObject config, JSONObject input, Job job, ConnectionFactory factory) throws Exception {
        return request(config,input,job,factory,false);
    }
    static JSONObject request(JSONObject config, JSONObject input, Job job, ConnectionFactory factory,boolean fetch) throws Exception {
        if(!official(config)||config.optString("key","").trim().isEmpty())throw new Exception("仅支持 DeepSeek 官方连接的网页搜索");
        JSONObject payload=fetch?fetchBody(input):body(input);if(payload.toString().contains(config.getString("key").trim()))throw new Exception("搜索/浏览参数不能包含当前 API Key");job.check();
        HttpURLConnection connection=factory.open(new URL(fetch?FETCH_ENDPOINT:ENDPOINT));job.connection=connection;
        try {
            connection.setInstanceFollowRedirects(false);connection.setConnectTimeout(10000);connection.setReadTimeout(20000);
            connection.setRequestMethod("POST");connection.setDoOutput(true);connection.setUseCaches(false);
            connection.setRequestProperty("Content-Type","application/json");connection.setRequestProperty("Accept","application/json");
            connection.setRequestProperty("Authorization","Bearer "+config.getString("key").trim());
            byte[] bytes=payload.toString().getBytes(StandardCharsets.UTF_8);connection.setFixedLengthStreamingMode(bytes.length);job.check();
            try(OutputStream output=connection.getOutputStream()){output.write(bytes);}job.check();
            int status=connection.getResponseCode();if(status!=200){
                if(status==429){synchronized(DeepSeekWebSearch.class){nextRequest=Math.max(nextRequest,System.currentTimeMillis()+5000);}}
                throw new SearchFailure(httpError(status));
            }
            String type=connection.getContentType();if(type==null||!type.toLowerCase(java.util.Locale.ROOT).contains("application/json"))throw new SearchFailure("网页搜索响应不是 JSON");
            ByteArrayOutputStream result=new ByteArrayOutputStream();
            try(InputStream stream=connection.getInputStream()){byte[] buffer=new byte[8192];int count;while((count=stream.read(buffer))!=-1){job.check();if(result.size()+count>2*1024*1024)throw new SearchFailure("网页搜索响应过大");result.write(buffer,0,count);}}
            job.check();try{JSONObject raw=new JSONObject(result.toString("UTF-8"));return fetch?normalizeFetch(raw,payload.getString("url")):normalize(raw);}catch(SearchFailure e){throw e;}catch(Exception invalid){throw new SearchFailure("网页搜索/浏览响应格式无效");}
        } catch(SearchFailure safe){throw safe;}
        catch(Exception error){job.check();throw new SearchFailure("网页搜索连接失败或超时，未自动重试");}
        finally { job.connection=null;connection.disconnect(); }
    }
    static final class SearchFailure extends Exception { SearchFailure(String message){super(message);} }
    private static void reply(Object callback,String id,String result,String error){
        try {
            JSONObject response=new JSONObject().put("id",id).put("type",error==null?"end":"error");
            if(error==null)response.put("result",result);else response.put("message",error);
            java.lang.reflect.Method post=callback.getClass().getMethod("postMessage",String.class);post.setAccessible(true);post.invoke(callback,response.toString());
        } catch(Exception ignored) {}
    }
    public static boolean handleMessage(Activity activity,JSONObject input,Object callback){
        String action=input.optString("action"),id=input.optString("id");
        if(!action.startsWith("web-search")&&!action.equals("web-fetch"))return false;
        try {
            if(action.equals("web-search-cancel")){
                synchronized(JOBS){Map<String,Job> jobs=JOBS.get(activity);if(jobs!=null){Job job=jobs.get(input.optString("call"));if(job!=null)job.cancel();}}
                reply(callback,id,"{}",null);return true;
            }
            if(!api(activity))throw new Exception("网页搜索仅在本机 API 模式中可用");
            JSONObject config=config(activity);
            if(action.equals("web-search-capability")){reply(callback,id,capability(config,true).toString(),null);return true;}
            if(!capability(config,true).optBoolean("available"))throw new Exception("仅支持已配置官方 API Key 的 api.deepseek.com 连接");
            if(action.equals("web-search-consent")){
                if(consent(activity)){reply(callback,id,"{\"accepted\":true}",null);return true;}
                Object expected=epoch(activity);
                activity.runOnUiThread(()->{
                    if(activity.isFinishing()||activity.isDestroyed()){reply(callback,id,null,"搜索确认窗口已关闭");return;}
                    try{if(!expected.equals(epoch(activity))||!api(activity)){reply(callback,id,null,"连接已改变，请重新操作");return;}}catch(Exception error){reply(callback,id,null,"无法确认当前连接");return;}
                    AlertDialog dialog=new AlertDialog.Builder(activity).setTitle("启用 DeepSeek 网页搜索？")
                            .setMessage("开启后，模型可根据当前问题自动生成搜索词、搜索和浏览网页，再继续思考回答。搜索词和网页地址会发送给 DeepSeek；每条问题最多执行 6 次搜索/浏览、最多 5 次模型请求。成功且有结果的 Search/Fetch 按官方标准额外计费，各轮模型请求也计费。可随时停止；不会自动重试失败请求。")
                            .setPositiveButton("同意并启用",(d,w)->{activity.getSharedPreferences(PREFS,0).edit().putBoolean("accepted",true).apply();reply(callback,id,"{\"accepted\":true}",null);})
                            .setNegativeButton("取消",(d,w)->reply(callback,id,"{\"accepted\":false}",null))
                            .setOnCancelListener(d->reply(callback,id,"{\"accepted\":false}",null)).show();MiuiStyle.applyDialog(dialog);
                });return true;
            }
            boolean fetch=action.equals("web-fetch");
            if(!action.equals("web-search")&&!fetch)throw new Exception("不支持的搜索操作");
            if(!consent(activity))throw new Exception("请先确认网页搜索计费提示");
            if(fetch)fetchBody(input);else body(input);Object expected=epoch(activity);Job job=new Job();
            synchronized(JOBS){Map<String,Job> jobs=JOBS.computeIfAbsent(activity,a->new HashMap<>());if(jobs.size()>=2)throw new Exception("已有网页搜索正在进行");jobs.put(id,job);}
            WORKERS.execute(()->{
                try {
                    long wait;synchronized(DeepSeekWebSearch.class){long now=System.currentTimeMillis();wait=Math.max(0,nextRequest-now);nextRequest=Math.max(now,nextRequest)+600;}
                    if(wait>5000)throw new Exception("网页搜索请求过于频繁，请稍后重试");
                    long until=System.currentTimeMillis()+wait;while(System.currentTimeMillis()<until){job.check();Thread.sleep(Math.min(50,Math.max(1,until-System.currentTimeMillis())));}
                    JSONObject result=request(config,input,job,url->(HttpURLConnection)url.openConnection(),fetch);
                    JSONObject current=config(activity);if(!expected.equals(epoch(activity))||!api(activity)||!config.optString("endpoint").equals(current.optString("endpoint"))||!config.optString("key").equals(current.optString("key")))throw new Exception("连接已改变，搜索结果未用于新连接");
                    reply(callback,id,result.toString(),null);
                }catch(Exception error){reply(callback,id,null,error.getMessage()==null?"网页搜索未完成":error.getMessage());}
                finally{synchronized(JOBS){Map<String,Job> jobs=JOBS.get(activity);if(jobs!=null)jobs.remove(id);}}
            });return true;
        }catch(Exception error){reply(callback,id,null,error.getMessage()==null?"网页搜索不可用":error.getMessage());return true;}
    }
}
