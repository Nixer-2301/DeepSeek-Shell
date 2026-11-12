package com.local.deepseekshell;

import android.content.Context;
import android.util.AtomicFile;
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.*;
import java.util.concurrent.Semaphore;
import org.json.*;

/** Local facts + keyword/entity/vector rank fusion. No second LLM request or archive upload. */
final class MemoryRecall implements MemoryRetrievalProvider {
    static final String PREFS="shell_memory_semantic_v1";
    private static final Semaphore REMOTE=new Semaphore(1,true);
    private static final Set<MemoryEmbeddingClient.Job> JOBS=Collections.newSetFromMap(new java.util.concurrent.ConcurrentHashMap<MemoryEmbeddingClient.Job,Boolean>());
    private static final Map<Context,Cache> CACHES=new WeakHashMap<>();
    private static final java.util.concurrent.ExecutorService INDEXER=java.util.concurrent.Executors.newSingleThreadExecutor();
    private static volatile long retryAfter;
    private final Context context;
    MemoryRecall(Context c){context=c.getApplicationContext();}
    @Override public JSONArray search(String query,String conversation,int limit) throws Exception {return recall(context,query,conversation,limit,new MemoryEmbeddingClient.Job(),url->(java.net.HttpURLConnection)url.openConnection()).getJSONArray("items");}
    static boolean enabled(Context c){return c.getSharedPreferences(PREFS,0).getBoolean("enabled",false);}
    static void setEnabled(Context c,boolean value){if(!c.getSharedPreferences(PREFS,0).edit().putBoolean("enabled",value).commit())throw new IllegalStateException("记忆设置未保存");if(!value)for(MemoryEmbeddingClient.Job job:JOBS)job.cancel();}
    static JSONObject capability(Context c) throws Exception {return MemoryVectorSettings.publicState(c).put("enabled",enabled(c)).put("timeout_ms",250000).put("local_fallback",true);}
    private static synchronized Cache cache(Context c){Context app=c.getApplicationContext();Cache out=CACHES.get(app);if(out==null){out=new Cache(app);CACHES.put(app,out);}return out;}
    static String hash(String text,MemoryVectorSettings.Provider provider) throws Exception {byte[] bytes=MessageDigest.getInstance("SHA-256").digest((provider.identity()+"\n"+text).getBytes(StandardCharsets.UTF_8));StringBuilder out=new StringBuilder();for(byte b:bytes)out.append(String.format(java.util.Locale.ROOT,"%02x",b&255));return out.toString();}
    private static final class Cache {
        final AtomicFile file;final LinkedHashMap<String,float[]> vectors=new LinkedHashMap<String,float[]>(32,.75f,true){protected boolean removeEldestEntry(Map.Entry<String,float[]> e){return size()>256;}};
        Cache(Context c){file=new AtomicFile(new File(c.getNoBackupFilesDir(),"memory-vector-cache-v1.json"));
            try(InputStream input=file.openRead()){ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] b=new byte[8192];int n;while((n=input.read(b))!=-1){if(out.size()+n>20000000)throw new IOException("cache limit");out.write(b,0,n);}JSONObject all=new JSONObject(new String(out.toByteArray(),StandardCharsets.UTF_8));for(Iterator<String> keys=all.keys();keys.hasNext();){String key=keys.next();if(key.matches("[a-f0-9]{64}")){JSONArray values=all.getJSONArray(key);vectors.put(key,MemoryEmbeddingClient.normalize(values,values.length()));}}}catch(Exception ignored){vectors.clear();}}
        synchronized float[] get(String key){return vectors.get(key);}
        synchronized void put(String key,float[] vector){vectors.put(key,vector);}
        synchronized void save(){FileOutputStream out=null;try{JSONObject all=new JSONObject();for(Map.Entry<String,float[]> e:vectors.entrySet()){JSONArray v=new JSONArray();for(float f:e.getValue())v.put((double)f);all.put(e.getKey(),v);}out=file.startWrite();out.write(all.toString().getBytes(StandardCharsets.UTF_8));file.finishWrite(out);}catch(Exception ignored){if(out!=null)file.failWrite(out);}}
    }
    static double cosine(float[] a,float[] b){if(a==null||b==null||a.length!=b.length)return -1;double score=0;for(int i=0;i<a.length;i++)score+=a[i]*b[i];return Math.max(-1,Math.min(1,score));}
    private static int lexical(JSONObject item,String raw){String q=raw.toLowerCase(Locale.ROOT),text=MemoryFacts.searchable(item).toLowerCase(Locale.ROOT);if(q.isEmpty())return 1;int score=text.contains(q)?30:0;Set<String> terms=new HashSet<>();for(String t:q.split("[^\\p{L}\\p{N}]+"))if(t.length()>1)terms.add(t);for(int i=0;i+2<=q.length();i++)if(Character.UnicodeScript.of(q.charAt(i))==Character.UnicodeScript.HAN&&Character.UnicodeScript.of(q.charAt(i+1))==Character.UnicodeScript.HAN)terms.add(q.substring(i,i+2));for(String t:terms)if(text.contains(t))score++;return score;}
    private static List<JSONObject> ranked(List<JSONObject> pool,String field){List<JSONObject> out=new ArrayList<>();for(JSONObject item:pool)if(item.optDouble(field)>0)out.add(item);out.sort((a,b)->{int score=Double.compare(b.optDouble(field),a.optDouble(field));return score==0?Long.compare(b.optLong("updatedAt"),a.optLong("updatedAt")):score;});return out;}
    private static void entityScores(List<JSONObject> pool,String query) throws Exception {
        for(JSONObject item:pool)item.put("entity_score",MemoryFacts.entityScore(item,query));
        Set<String> neighbors=new HashSet<>();for(JSONObject item:pool)if(item.optInt("entity_score")>0){JSONArray links=item.optJSONArray("relations");if(links!=null)for(int i=0;i<links.length();i++){neighbors.add(links.getJSONObject(i).optString("from"));neighbors.add(links.getJSONObject(i).optString("to"));}}
        for(JSONObject item:pool)for(String neighbor:neighbors)if(!neighbor.isEmpty()&&MemoryFacts.entityScore(item,neighbor)>0)item.put("entity_score",item.optInt("entity_score")+1);
    }
    static JSONObject recall(Context c,String raw,String conversation,int limit,MemoryEmbeddingClient.Job job,MemoryEmbeddingClient.Factory factory) throws Exception {
        String query=raw==null?"":raw.trim();if(query.length()>2000)query=query.substring(0,2000);if(conversation==null)conversation="";
        MemoryVectorSettings.Provider provider=MemoryVectorSettings.current(c);
        JOBS.add(job);boolean lease=false,dirty=false;Cache cache=null;String warning="";boolean vector=false;int indexed=0;
        try{
            job.active();JSONArray visible=MemoryStore.candidates(c,conversation);List<JSONObject> pool=new ArrayList<>();
            for(int i=0;i<visible.length();i++){JSONObject item=visible.getJSONObject(i);item.put("lexical_score",lexical(item,query)).put("entity_score",MemoryFacts.entityScore(item,query));pool.add(item);}
            // Exact aliases and one-hop edges only. A relation never becomes an unproven new fact.
            entityScores(pool,query);
            if(enabled(c)&&provider!=null&&!query.isEmpty()&&!pool.isEmpty()){
                cache=cache(c);String queryText=MemoryEmbeddingClient.bounded(provider.queryPrefix+query),key=hash(queryText,provider);float[] q=cache.get(key);
                lease=REMOTE.tryAcquire();
                if(lease&&System.currentTimeMillis()>=retryAfter){
                    try{
                        if(q==null){q=MemoryEmbeddingClient.request(c,new JSONArray().put(queryText),job,factory,provider)[0];if(!enabled(c))throw new IOException("向量记忆已关闭");cache.put(key,q);dirty=true;}
                        List<JSONObject> priority=new ArrayList<>(pool);priority.sort((a,b)->{int n=Integer.compare(b.optInt("lexical_score"),a.optInt("lexical_score"));return n==0?Long.compare(b.optLong("updatedAt"),a.optLong("updatedAt")):n;});
                        List<String> missing=new ArrayList<>();for(JSONObject item:priority){String text=document(item,provider);if(cache.get(hash(text,provider))==null&&!missing.contains(text))missing.add(text);if(missing.size()>=8)break;}
                        for(int at=0;at<missing.size();at+=2){job.check();if(!enabled(c))throw new IOException("向量记忆已关闭");JSONArray batch=new JSONArray();batch.put(missing.get(at));if(at+1<missing.size())batch.put(missing.get(at+1));float[][] values=MemoryEmbeddingClient.request(c,batch,job,factory,provider);if(!enabled(c))throw new IOException("向量记忆已关闭");for(int i=0;i<values.length;i++)cache.put(hash(batch.getString(i),provider),values[i]);dirty=true;}
                    }catch(MemoryEmbeddingClient.Busy busy){retryAfter=System.currentTimeMillis()+busy.seconds*1000L;warning=busy.getMessage();}
                    catch(Exception error){if(job.cancelled.get())throw error;warning="向量检索未完成，使用可用的本地记忆";}
                }else warning=lease?"向量服务暂忙，使用本地检索":"已有向量检索正在进行，使用本地检索";
                if(enabled(c)&&q!=null)for(JSONObject item:pool){float[] document=cache.get(hash(document(item,provider),provider));if(document!=null){indexed++;double score=cosine(q,document);if(score>=.2)item.put("vector_score",score);}}vector=indexed>0;
            }
            job.active();
            MemoryVectorSettings.Provider activeProvider=MemoryVectorSettings.current(c);
            if(provider!=null&&(activeProvider==null||!provider.identity().equals(activeProvider.identity())))throw new IOException("向量来源已改变，请重新检索");
            // Revalidate after the network wait: deleted/edited facts and changed scopes cannot reappear.
            Map<String,JSONObject> current=new HashMap<>();JSONArray now=MemoryStore.candidates(c,conversation);for(int i=0;i<now.length();i++){JSONObject item=now.getJSONObject(i);current.put(item.optString("id"),item);}
            for(Iterator<JSONObject> it=pool.iterator();it.hasNext();){JSONObject item=it.next(),fresh=current.get(item.optString("id"));if(fresh==null||!fresh.toString().equals(stripScores(item).toString()))it.remove();}
            entityScores(pool,query);
            if(vector){indexed=0;for(JSONObject item:pool)if(cache.get(hash(document(item,provider),provider))!=null)indexed++;vector=indexed>0&&enabled(c);}
            Map<String,Double> scores=new HashMap<>();Map<String,JSONArray> sources=new HashMap<>();
            for(String field:new String[]{"lexical_score","entity_score","vector_score"}){List<JSONObject> order=ranked(pool,field);for(int rank=0;rank<order.size();rank++){String id=order.get(rank).optString("id");scores.put(id,scores.getOrDefault(id,0d)+1d/(61+rank));JSONArray source=sources.get(id);if(source==null){source=new JSONArray();sources.put(id,source);}source.put(field.replace("_score",""));}}
            pool.sort((a,b)->{int n=Double.compare(scores.getOrDefault(b.optString("id"),0d),scores.getOrDefault(a.optString("id"),0d));return n==0?Long.compare(b.optLong("updatedAt"),a.optLong("updatedAt")):n;});
            JSONArray items=new JSONArray();StringBuilder context=new StringBuilder();int bytes=0;
            for(JSONObject item:pool){String id=item.getString("id");if(!scores.containsKey(id))continue;String labels=(item.optString("subject")+(item.optString("topic").isEmpty()?"":" · "+item.optString("topic"))).trim();String line="- ["+id+"] "+(labels.isEmpty()?"":"["+labels+"] ")+item.getString("text")+"\n";if(context.length()+line.length()>3000)continue;
                JSONObject copy=stripScores(item).put("score",scores.get(id)).put("matched_by",sources.get(id));int cost=copy.toString().getBytes(StandardCharsets.UTF_8).length;if(bytes+cost>12288)continue;items.put(copy);bytes+=cost;context.append(line);
                JSONArray links=item.optJSONArray("relations");if(links!=null)for(int i=0;i<Math.min(4,links.length());i++){JSONObject link=links.getJSONObject(i);String edge="  相关关系："+link.optString("from")+" · "+link.optString("predicate")+" · "+link.optString("to")+"（依据记忆 "+id+"）\n";if(context.length()+edge.length()<=3000)context.append(edge);}
                if(items.length()>=Math.max(1,Math.min(12,limit)))break;}
            return new JSONObject().put("ok",true).put("items",items).put("context",context.toString()).put("revision",MemoryStore.revision(c)).put("retrieval",vector?"local-rrf-vector":"local-rrf").put("vector_available",vector).put("indexed_visible",indexed).put("visible_count",now.length()).put("warning",warning).put("context_budget_chars",3000);
        }finally{job.closeLocal();if(dirty&&cache!=null)cache.save();if(lease)REMOTE.release();JOBS.remove(job);}
    }
    private static JSONObject stripScores(JSONObject item) throws Exception {JSONObject out=new JSONObject(item.toString());for(String key:new String[]{"lexical_score","entity_score","vector_score"})out.remove(key);return out;}
    private static String document(JSONObject item,MemoryVectorSettings.Provider provider){return MemoryEmbeddingClient.bounded(provider.documentPrefix.replace("{topic}",item.optString("topic","none"))+item.optString("text"));}
    /** Read-only local visualization. Never fills the cache or starts a remote request. */
    static Map<String,float[]> cachedVectors(Context c,JSONArray visible) throws Exception {
        MemoryVectorSettings.Provider provider=MemoryVectorSettings.current(c);Map<String,float[]> out=new HashMap<>();if(provider==null)return out;Cache cache=cache(c);
        for(int i=0;i<visible.length();i++){JSONObject item=visible.getJSONObject(i);float[] v=cache.get(hash(document(item,provider),provider));if(v!=null&&v.length==provider.dimensions)out.put(item.getString("id"),v.clone());}return out;
    }

    static void scheduleIndex(Context c){
        MemoryVectorSettings.Provider provider;
        try{provider=MemoryVectorSettings.current(c);}catch(Exception ignored){return;}
        if(!enabled(c)||provider==null)return;
        final Context app=c.getApplicationContext();
        INDEXER.execute(()->{
            Cache cache=cache(app);MemoryEmbeddingClient.Job job=new MemoryEmbeddingClient.Job();JOBS.add(job);
            try{JSONArray visible=MemoryStore.list(app);JSONArray batch=new JSONArray();java.util.ArrayList<String> texts=new java.util.ArrayList<>();
                for(int i=0;i<visible.length()&&texts.size()<8;i++){String text=document(visible.getJSONObject(i),provider);if(cache.get(hash(text,provider))==null){texts.add(text);batch.put(text);}}
                JSONObject workspaces=MemoryStore.workspaces(app);for(java.util.Iterator<String> it=workspaces.keys();it.hasNext()&&texts.size()<8;){String summary=workspaces.getJSONObject(it.next()).optString("summary","").trim();if(!summary.isEmpty()){String text=document(new JSONObject().put("topic","对话摘要").put("text",summary),provider);if(cache.get(hash(text,provider))==null){texts.add(text);batch.put(text);}}}
                if(batch.length()>0&&enabled(app)&&provider.identity().equals(MemoryVectorSettings.current(app).identity())){float[][] values=MemoryEmbeddingClient.request(app,batch,job,url->(java.net.HttpURLConnection)url.openConnection(),provider);if(enabled(app)&&provider.identity().equals(MemoryVectorSettings.current(app).identity())){for(int i=0;i<values.length;i++)cache.put(hash(texts.get(i),provider),values[i]);cache.save();}}
            }catch(Exception ignored){}finally{job.closeLocal();JOBS.remove(job);}
        });
    }
}
