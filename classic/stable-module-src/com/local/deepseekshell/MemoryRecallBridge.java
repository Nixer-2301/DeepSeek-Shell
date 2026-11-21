package com.local.deepseekshell;

import android.app.Activity;
import java.util.*;
import java.util.concurrent.*;
import java.io.IOException;
import org.json.*;

/** Long queue waits belong on workers, not the Activity/UI dispatcher. Reads are cancellable. */
final class MemoryRecallBridge {
    private static final ExecutorService WORKER=new ThreadPoolExecutor(1,1,30,TimeUnit.SECONDS,new ArrayBlockingQueue<Runnable>(8));
    private static final Map<Activity,Map<String,MemoryEmbeddingClient.Job>> JOBS=new WeakHashMap<>();
    private static void reply(Object callback,String id,String result,String error){try{JSONObject value=new JSONObject().put("id",id).put("type",error==null?"end":"error");if(error==null)value.put("result",result);else value.put("message",error);java.lang.reflect.Method method=callback.getClass().getMethod("postMessage",String.class);method.setAccessible(true);method.invoke(callback,value.toString());}catch(Exception ignored){}}
    static boolean handleMessage(Activity owner,JSONObject input,Object callback){
        String action=input.optString("action"),id=input.optString("id");if(!action.equals("memory-search")&&!action.equals("memory-search-cancel")&&!action.equals("memory-capability"))return false;
        try{
            if(!action.equals("memory-search-cancel")&&!ChatFeatures.enabled(owner,ChatFeatures.MEMORY))throw new IOException("对话记忆已关闭");
            if(action.equals("memory-capability")){reply(callback,id,MemoryRecall.capability(owner).toString(),null);return true;}
            if(action.equals("memory-search-cancel")){synchronized(JOBS){Map<String,MemoryEmbeddingClient.Job> jobs=JOBS.get(owner);if(jobs!=null){MemoryEmbeddingClient.Job job=jobs.get(input.optString("call"));if(job!=null)job.cancel();}}reply(callback,id,"{}",null);return true;}
            String raw=input.optString("json");if(raw.length()>12000)throw new IllegalArgumentException("记忆检索参数过大");JSONObject request=new JSONObject(raw);
            Object q=request.opt("query");if(!(q instanceof String)||((String)q).length()>2000)throw new IllegalArgumentException("检索词需为最多 2000 字的文字");String query=(String)q,conversation=request.optString("conversation");if(conversation.length()>256)throw new IllegalArgumentException("对话标识无效");int limit=request.optInt("limit",6);if(limit<1||limit>12)throw new IllegalArgumentException("记忆返回数量无效");
            Object expected=LegacyBackupMigration.field(owner,"epoch");MemoryEmbeddingClient.Job job=new MemoryEmbeddingClient.Job();
            job.validator=()->{try{if(!ChatFeatures.enabled(owner,ChatFeatures.MEMORY)||owner.isFinishing()||owner.isDestroyed()||!expected.equals(LegacyBackupMigration.field(owner,"epoch"))||!Boolean.TRUE.equals(LegacyBackupMigration.field(owner,"accountReady")))throw new IOException("记忆已关闭或当前页面已改变，已停止检索");}catch(IOException e){throw e;}catch(Exception e){throw new IOException("无法核对当前记忆请求");}};
            synchronized(JOBS){Map<String,MemoryEmbeddingClient.Job> jobs=JOBS.computeIfAbsent(owner,a->new HashMap<>());if(jobs.size()>=2||jobs.containsKey(id))throw new IOException("已有记忆检索正在进行，请先停止或等待");jobs.put(id,job);}
            try{WORKER.execute(()->{try{job.active();JSONObject result=MemoryRecall.recall(owner.getApplicationContext(),query,conversation,limit,job,url->(java.net.HttpURLConnection)url.openConnection());job.active();reply(callback,id,result.toString(),null);}catch(Exception error){reply(callback,id,null,error.getMessage()==null?"记忆检索未完成":error.getMessage());}finally{synchronized(JOBS){Map<String,MemoryEmbeddingClient.Job> jobs=JOBS.get(owner);if(jobs!=null)jobs.remove(id);}}});}
            catch(RejectedExecutionException error){synchronized(JOBS){JOBS.get(owner).remove(id);}throw new IOException("本机记忆队列已满，未继续请求");}
        }catch(Exception error){reply(callback,id,null,error.getMessage());}return true;
    }
}
