package com.local.deepseekshell;

import android.content.Context;
import java.io.*;
import java.net.*;
import java.nio.charset.StandardCharsets;
import java.util.*;
import java.util.concurrent.*;
import org.json.*;
import org.junit.*;
import org.junit.runner.RunWith;
import org.robolectric.*;
import org.robolectric.annotation.Config;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class) @Config(manifest=Config.NONE,sdk=28)
public class MemoryRecallTest {
    static final String ENDPOINT="https://embedding.fixture.test/v1/embeddings";
    static final String MODEL="fixture-embedding";
    Context c;final List<MockConnection> connections=new ArrayList<>();int status=200;Runnable onRequest;boolean malformed;
    @Before public void reset() throws Exception {
        c=RuntimeEnvironment.getApplication();c.getSharedPreferences("shell_memories_v1",0).edit().clear().commit();c.getSharedPreferences(MemoryRecall.PREFS,0).edit().clear().commit();
        java.lang.reflect.Field cooldown=MemoryRecall.class.getDeclaredField("retryAfter");cooldown.setAccessible(true);cooldown.setLong(null,0);
        java.lang.reflect.Field caches=MemoryRecall.class.getDeclaredField("CACHES");caches.setAccessible(true);((Map<?,?>)caches.get(null)).clear();
        c.getSharedPreferences(MemoryVectorSettings.PREFS,0).edit().clear()
                .putString("source","custom").putString("endpoint",ENDPOINT).putString("model",MODEL).putString("key","")
                .putInt("dimensions",768).putString("query_prefix","task: search result | query: ")
                .putString("document_prefix","title: ").commit();
        new File(c.getNoBackupFilesDir(),"memory-vector-cache-v1.json").delete();
    }
    JSONObject add(String text,String scope,String conversation) throws Exception{return MemoryStore.saveScoped(c,null,text,"ai",scope,conversation);}
    MemoryEmbeddingClient.Factory factory(){return url->{assertEquals(ENDPOINT,url.toString());MockConnection connection=new MockConnection(url);connections.add(connection);return connection;};}
    MemoryVectorSettings.Provider provider() throws Exception{return MemoryVectorSettings.current(c);}
    static <T> T worker(Callable<T> action) throws Exception {ExecutorService service=Executors.newSingleThreadExecutor();try{return service.submit(action).get(8,TimeUnit.SECONDS);}catch(ExecutionException e){throw (Exception)e.getCause();}finally{service.shutdownNow();}}
    JSONObject recall(String q,String scope) throws Exception{return worker(()->MemoryRecall.recall(c,q,scope,6,new MemoryEmbeddingClient.Job(),factory()));}
    class MockConnection extends HttpURLConnection {
        final ByteArrayOutputStream body=new ByteArrayOutputStream();boolean disconnected;
        MockConnection(URL url){super(url);}public void connect(){}public boolean usingProxy(){return false;}public void disconnect(){disconnected=true;}
        public OutputStream getOutputStream(){return body;}
        public int getResponseCode(){if(onRequest!=null){Runnable action=onRequest;onRequest=null;action.run();}return status;}
        public String getHeaderField(String field){return "Retry-After".equals(field)?"5":null;}
        public InputStream getInputStream() throws IOException {
            try{JSONObject payload=new JSONObject(new String(body.toByteArray(),StandardCharsets.UTF_8));assertEquals(MODEL,payload.getString("model"));JSONArray input=payload.getJSONArray("input");assertTrue(input.length()<=2);JSONArray data=new JSONArray();
                for(int i=0;i<input.length();i++){String text=input.getString(i);assertTrue(text.getBytes(StandardCharsets.UTF_8).length<=768);boolean query=text.startsWith("task: search result | query: ");assertTrue(query||text.startsWith("title: "));JSONArray vector=new JSONArray();for(int n=0;n<(malformed?767:768);n++)vector.put(n==(query||text.contains("茶")?0:1)?1d:0d);data.put(new JSONObject().put("index",i).put("embedding",vector));}
                return new ByteArrayInputStream(new JSONObject().put("data",data).toString().getBytes(StandardCharsets.UTF_8));
            }catch(Exception e){throw new IOException(e);}
        }
    }
    @Test public void defaultIsLocalAndUsesNoNetwork() throws Exception {add("喜欢红茶","global","");JSONObject r=recall("红茶","A");assertEquals(1,r.getJSONArray("items").length());assertFalse(r.getBoolean("vector_available"));assertTrue(connections.isEmpty());assertEquals("local-rrf",r.getString("retrieval"));}
    @Test public void semanticAliasMetadataAndLocalFallbackRemainScoped() throws Exception {
        JSONObject metadata=new JSONObject().put("subject","用户").put("topic","偏好").put("entities",new JSONArray().put(new JSONObject().put("name","乌龙茶").put("aliases",new JSONArray().put("oolong"))));
        MemoryStore.saveFact(c,null,"日常的首选饮品","ai","conversation","A",metadata);assertEquals(1,recall("oolong","A").getJSONArray("items").length());assertEquals(0,recall("oolong","B").getJSONArray("items").length());
    }
    @Test public void realRequestContractUsesNoCredentialsAndReusesCache() throws Exception {
        add("喜欢乌龙茶","conversation","A");add("隔离秘密茶","conversation","B");MemoryRecall.setEnabled(c,true);
        JSONObject result=recall("beverage","A");assertTrue(result.getBoolean("vector_available"));assertEquals(1,result.getJSONArray("items").length());assertTrue(result.getJSONArray("items").getJSONObject(0).getJSONArray("matched_by").toString().contains("vector"));
        for(MockConnection connection:connections){assertNull(connection.getRequestProperty("Authorization"));assertNull(connection.getRequestProperty("Cookie"));assertTrue(connection.getReadTimeout()<=250000&&connection.getReadTimeout()>240000);assertFalse(connection.getInstanceFollowRedirects());assertFalse(connection.body.toString("UTF-8").contains("隔离秘密"));}
        int count=connections.size();assertTrue(count>=2);assertTrue(recall("beverage","A").getBoolean("vector_available"));assertEquals(count,connections.size());
    }
    @Test public void queueFullFallsBackAndDoesNotRetry() throws Exception {add("喜欢红茶","global","");MemoryRecall.setEnabled(c,true);status=429;JSONObject r=recall("红茶","A");assertEquals(1,r.getJSONArray("items").length());assertFalse(r.getBoolean("vector_available"));assertFalse(r.getString("warning").isEmpty());assertEquals(1,connections.size());recall("红茶","A");assertEquals(1,connections.size());}
    @Test public void queueTimeout503DoesNotDisableLocalMemory() throws Exception {add("喜欢红茶","global","");MemoryRecall.setEnabled(c,true);status=503;assertEquals(1,recall("红茶","A").getJSONArray("items").length());assertEquals(1,connections.size());assertEquals(1,MemoryStore.list(c).length());}
    @Test public void invalidVectorsDoNotBecomeSemanticSuccess() throws Exception {add("喜欢红茶","global","");MemoryRecall.setEnabled(c,true);malformed=true;JSONObject r=recall("红茶","A");assertFalse(r.getBoolean("vector_available"));assertEquals(1,r.getJSONArray("items").length());}
    @Test public void deletingDuringRemoteWaitCannotResurrectOldFact() throws Exception {JSONObject fact=add("喜欢红茶","global","");MemoryRecall.setEnabled(c,true);onRequest=()->{try{MemoryStore.delete(c,fact.getString("id"));}catch(Exception e){throw new RuntimeException(e);}};JSONObject r=recall("红茶","A");assertEquals(0,r.getJSONArray("items").length());assertFalse(r.getBoolean("vector_available"));}
    @Test public void editingDuringRemoteWaitDoesNotInjectStaleText() throws Exception {JSONObject fact=add("喜欢红茶","global","");MemoryRecall.setEnabled(c,true);onRequest=()->{try{MemoryStore.save(c,fact.getString("id"),"喜欢咖啡","manual");}catch(Exception e){throw new RuntimeException(e);}};JSONObject r=recall("红茶","A");assertFalse(r.toString().contains("喜欢红茶"));assertEquals("喜欢咖啡",MemoryStore.list(c).getJSONObject(0).getString("text"));}
    @Test public void cancellationNeverSendsAnotherRequest() throws Exception {MemoryEmbeddingClient.Job job=new MemoryEmbeddingClient.Job();job.cancel();try{worker(()->MemoryEmbeddingClient.request(new JSONArray().put("hello"),job,factory(),provider()));fail();}catch(IOException expected){assertTrue(expected.getMessage().contains("取消"));}assertEquals(0,connections.size());}
    @Test public void revokingConsentCancelsInFlightConnection() throws Exception {add("喜欢红茶","global","");MemoryRecall.setEnabled(c,true);onRequest=()->MemoryRecall.setEnabled(c,false);try{recall("红茶","A");fail();}catch(IOException expected){assertTrue(expected.getMessage().contains("取消"));}assertTrue(connections.get(0).disconnected);assertEquals(1,MemoryStore.list(c).length());}
    @Test public void invalidRelationsAreAtomicAndManualEditRemovesOutdatedMetadata() throws Exception {
        JSONObject fact=add("旧记录","global","");long revision=MemoryStore.revision(c);
        JSONObject invalid=new JSONObject().put("entities",new JSONArray().put(new JSONObject().put("name","甲"))).put("relations",new JSONArray().put(new JSONObject().put("from","甲").put("predicate","认识").put("to","乙")));
        try{MemoryStore.saveFact(c,null,"不能保存的关系","ai","global","",invalid);fail();}catch(IllegalArgumentException expected){}assertEquals(revision,MemoryStore.revision(c));
        JSONObject meta=new JSONObject().put("subject","用户").put("topic","偏好");MemoryStore.saveFact(c,fact.getString("id"),"旧记录","manual","global","",meta);assertTrue(MemoryStore.list(c).getJSONObject(0).has("topic"));MemoryStore.save(c,fact.getString("id"),"新记录","manual");assertFalse(MemoryStore.list(c).getJSONObject(0).has("topic"));
    }
    @Test public void backupPreservesFactsAndEntityReferences() throws Exception {JSONObject metadata=new JSONObject().put("entities",new JSONArray().put(new JSONObject().put("name","甲")).put(new JSONObject().put("name","乙"))).put("relations",new JSONArray().put(new JSONObject().put("from","甲").put("predicate","负责").put("to","乙")));MemoryStore.saveFact(c,null,"甲负责乙","ai","conversation","A",metadata);JSONArray backup=MemoryStore.list(c);c.getSharedPreferences("shell_memories_v1",0).edit().clear().commit();MemoryStore.importItems(c,backup);assertEquals(1,MemoryStore.list(c).getJSONObject(0).getJSONArray("relations").length());assertEquals(0,recall("甲","B").getJSONArray("items").length());}
    @Test public void contextBudgetSkipsOversizeFactWithoutLosingShorterOne() throws Exception {StringBuilder huge=new StringBuilder("needle ");for(int i=0;i<3300;i++)huge.append('a');add(huge.toString(),"global","");add("needle short","global","");JSONObject r=recall("needle","A");assertTrue(r.getString("context").length()<=3000);assertTrue(r.getString("context").contains("short"));}
    @Test public void explicitOneHopRelationRetrievesNeighborAndKeepsSourceFact() throws Exception {
        JSONObject metadata=new JSONObject().put("entities",new JSONArray().put(new JSONObject().put("name","Alice")).put(new JSONObject().put("name","ProjectX"))).put("relations",new JSONArray().put(new JSONObject().put("from","Alice").put("predicate","负责").put("to","ProjectX")));
        JSONObject proof=MemoryStore.saveFact(c,null,"负责事项已明确","ai","conversation","A",metadata);
        MemoryStore.saveFact(c,null,"周五进行演示","ai","conversation","A",new JSONObject().put("entities",new JSONArray().put(new JSONObject().put("name","ProjectX"))));
        JSONObject r=recall("Alice","A");assertEquals(2,r.getJSONArray("items").length());assertTrue(r.getString("context").contains("Alice · 负责 · ProjectX"));assertTrue(r.getString("context").contains(proof.getString("id")));assertTrue(r.getString("context").contains("周五"));assertEquals(0,recall("Alice","B").getJSONArray("items").length());
    }
    @Test public void deletingGraphEvidenceRemovesItsOneHopBoost() throws Exception {
        JSONObject meta=new JSONObject().put("entities",new JSONArray().put(new JSONObject().put("name","Alice")).put(new JSONObject().put("name","ProjectX"))).put("relations",new JSONArray().put(new JSONObject().put("from","Alice").put("predicate","负责").put("to","ProjectX")));
        JSONObject proof=MemoryStore.saveFact(c,null,"负责事项已明确","ai","conversation","A",meta);MemoryStore.saveFact(c,null,"周五进行演示","ai","conversation","A",new JSONObject().put("entities",new JSONArray().put(new JSONObject().put("name","ProjectX"))));MemoryRecall.setEnabled(c,true);
        onRequest=()->{try{MemoryStore.delete(c,proof.getString("id"));}catch(Exception e){throw new RuntimeException(e);}};assertEquals(0,recall("Alice","A").getJSONArray("items").length());
    }
    @Test public void malformedDateAndZeroVectorAreRejected() throws Exception {try{MemoryFacts.normalize(new JSONObject().put("occurred_at","2026-99-99"));fail();}catch(IllegalArgumentException expected){}JSONArray zero=new JSONArray();for(int i=0;i<768;i++)zero.put(0);try{MemoryEmbeddingClient.normalize(zero);fail();}catch(IOException expected){}assertTrue(MemoryEmbeddingClient.bounded("😀".repeat(1000)).getBytes(StandardCharsets.UTF_8).length<=768);}
}
