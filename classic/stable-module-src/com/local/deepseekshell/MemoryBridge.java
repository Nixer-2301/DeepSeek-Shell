package com.local.deepseekshell;

import android.app.Activity;
import android.webkit.JavascriptInterface;
import org.json.JSONObject;

public final class MemoryBridge {
    private final Activity activity;
    MemoryBridge(Activity activity) { this.activity = activity; }

    @JavascriptInterface public String snapshot() {
        try { return MemoryStore.snapshot(activity).toString(); }
        catch (Exception error) { return "{\"revision\":0,\"text\":\"\"}"; }
    }

    @JavascriptInterface public String addScoped(String json) {return tool("add",json);}
    @JavascriptInterface public String workspace(String json) {
        try {if(json==null||json.length()>250000)throw new IllegalArgumentException("对话记忆请求过大");JSONObject request=new JSONObject(json);String operation=request.optString("operation","snapshot"),id=MemoryWorkspace.id(request);JSONObject result;
            if(operation.equals("register"))result=MemoryWorkspace.register(activity,request);
            else if(operation.equals("compact"))result=MemoryStore.compact(activity,id,request);
            else if(operation.equals("snapshot"))result=MemoryWorkspace.snapshot(activity,id);
            else throw new IllegalArgumentException("不支持的对话记忆操作");
            return result.toString();
        }catch(Exception e){try{return new JSONObject().put("ok",false).put("error",e.getMessage()).toString();}catch(Exception ignored){return "{\"ok\":false}";}}
    }
    @JavascriptInterface public String search(String json) {return tool("search",json);}
    @JavascriptInterface public String capability(){try{return MemoryRecall.capability(activity).toString();}catch(Exception ignored){return "{}";}}
    @JavascriptInterface public String read(String json) {return tool("read",json);}
    private String tool(String operation,String json) {
        try {
            JSONObject request=new JSONObject(json);String conversation=request.optString("conversation");
            if("add".equals(operation))return new JSONObject().put("ok",true).put("item",MemoryStore.saveFact(activity,null,request.optString("value"),"ai",request.optString("scope","conversation"),conversation,request)).toString();
            if("search".equals(operation))return MemoryRecall.recall(activity,request.optString("query"),conversation,request.optInt("limit",6),new MemoryEmbeddingClient.Job(),url->(java.net.HttpURLConnection)url.openConnection()).toString();
            return MemoryStore.read(activity,request.optString("id"),conversation).toString();
        } catch(Exception error){try{return new JSONObject().put("ok",false).put("error",error.getMessage()).toString();}catch(Exception ignored){return "{\"ok\":false}";}}
    }
    @JavascriptInterface public String add(String value) {
        try {
            JSONObject result = new JSONObject();
            result.put("ok", true).put("item", MemoryStore.save(activity, null, value, "ai"));
            return result.toString();
        } catch (Exception error) {
            try { return new JSONObject().put("ok", false).put("error", error.getMessage()).toString(); }
            catch (Exception ignored) { return "{\"ok\":false}"; }
        }
    }
}
