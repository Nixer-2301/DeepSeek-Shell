package com.local.deepseekshell;
import android.content.Context;
import org.json.*;
import org.junit.*;
import org.junit.runner.RunWith;
import org.robolectric.*;
import org.robolectric.annotation.Config;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class) @Config(manifest=Config.NONE,sdk=28)
public class AgentMemoryTest {
    Context context;
    @Before public void reset(){context=RuntimeEnvironment.getApplication();context.getSharedPreferences("shell_memories_v1",0).edit().clear().commit();}
    @Test public void legacyMemoryRemainsGlobal() throws Exception {
        MemoryStore.save(context,null,"用户喜欢蓝色","manual");
        assertTrue(MemoryStore.snapshot(context).getString("text").contains("用户喜欢蓝色"));
        assertEquals(1,MemoryStore.search(context,"蓝色","session-B",6).getJSONArray("items").length());
    }
    @Test public void conversationScopeIsFilteredBeforeSearchAndRead() throws Exception {
        JSONObject a=MemoryStore.saveScoped(context,null,"角色爱喝红茶","ai","conversation","A");
        assertFalse(MemoryStore.snapshot(context).getString("text").contains("红茶"));
        assertEquals(1,MemoryStore.search(context,"红茶","A",6).getJSONArray("items").length());
        assertEquals(0,MemoryStore.search(context,"红茶","B",6).getJSONArray("items").length());
        try{MemoryStore.read(context,a.getString("id"),"B");fail();}catch(IllegalArgumentException expected){}
    }
    @Test public void duplicatesAreIdempotentButSeparateScopesRemainSeparate() throws Exception {
        JSONObject a=MemoryStore.saveScoped(context,null,"用户喜欢 蓝色","ai","global","");
        long revision=MemoryStore.snapshot(context).getLong("revision");
        JSONObject b=MemoryStore.saveScoped(context,null," 用户喜欢   蓝色 ","ai","global","");
        assertEquals(a.getString("id"),b.getString("id"));assertTrue(b.getBoolean("deduplicated"));
        assertEquals(revision,MemoryStore.snapshot(context).getLong("revision"));
        MemoryStore.saveScoped(context,null,"用户喜欢 蓝色","ai","conversation","A");assertEquals(2,MemoryStore.list(context).length());
    }
    @Test public void editingAndImportPreserveScope() throws Exception {
        JSONObject a=MemoryStore.saveScoped(context,null,"旧值","ai","conversation","A");
        MemoryStore.save(context,a.getString("id"),"新值","manual");assertEquals("conversation",MemoryStore.list(context).getJSONObject(0).getString("scope"));
        JSONArray backup=MemoryStore.list(context);context.getSharedPreferences("shell_memories_v1",0).edit().clear().commit();MemoryStore.importItems(context,backup);
        assertEquals(0,MemoryStore.search(context,"新值","B",6).getJSONArray("items").length());
    }
    @Test public void corruptionAndInvalidScopeNeverOverwriteData() throws Exception {
        context.getSharedPreferences("shell_memories_v1",0).edit().putString("items","broken").commit();
        try{MemoryStore.save(context,null,"test","ai");fail();}catch(Exception expected){}
        assertEquals("broken",context.getSharedPreferences("shell_memories_v1",0).getString("items",""));
    }
    @Test public void providerIsNotFalselyReportedAvailable() throws Exception {assertFalse(MemoryStore.search(context,"","A",6).getBoolean("vector_available"));}
    private JSONArray exchange() throws Exception {
        JSONObject call=new JSONObject().put("id","call-1").put("type","function").put("function",new JSONObject().put("name","skill_list").put("arguments","{}"));
        return new JSONArray().put(new JSONObject().put("role","system").put("content","fixture"))
          .put(new JSONObject().put("role","assistant").put("content",JSONObject.NULL).put("tool_calls",new JSONArray().put(call)))
          .put(new JSONObject().put("role","tool").put("tool_call_id","call-1").put("content","[]"));
    }
    @Test public void responseProtocolUsesNativeFunctionItems() throws Exception {
        JSONArray wire=AgentApiRequest.responses(exchange());assertEquals("function_call",wire.getJSONObject(1).getString("type"));assertEquals("function_call_output",wire.getJSONObject(2).getString("type"));assertEquals("call-1",wire.getJSONObject(2).getString("call_id"));
    }
    @Test public void ordinaryResponsesAndAnthropicBodiesConvertMessagesBeforeAgentToolDispatch() throws Exception {
        JSONArray source=exchange();
        JSONObject responses=AgentApiRequest.convertMessages(new JSONObject().put("input",source),"responses",source);
        assertEquals("function_call",responses.getJSONArray("input").getJSONObject(1).getString("type"));
        assertEquals("function_call_output",responses.getJSONArray("input").getJSONObject(2).getString("type"));
        JSONObject anthropic=AgentApiRequest.convertMessages(new JSONObject().put("messages",source),"anthropic_messages",source);
        assertFalse(anthropic.getJSONArray("messages").toString().contains("\"role\":\"tool\""));
        assertEquals("tool_result",anthropic.getJSONArray("messages").getJSONObject(1).getJSONArray("content").getJSONObject(0).getString("type"));
        assertFalse(anthropic.has("input"));
    }
    @Test public void anthropicProtocolUsesNativeBlocksWithoutToolRole() throws Exception {
        JSONArray wire=AgentApiRequest.anthropic(exchange());assertEquals(2,wire.length());assertEquals("assistant",wire.getJSONObject(0).getString("role"));assertEquals("tool_use",wire.getJSONObject(0).getJSONArray("content").getJSONObject(0).getString("type"));assertEquals("user",wire.getJSONObject(1).getString("role"));assertEquals("tool_result",wire.getJSONObject(1).getJSONArray("content").getJSONObject(0).getString("type"));assertEquals(6,AgentApiRequest.definitions().length());
    }
}
