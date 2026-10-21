package com.local.deepseekshell;

import java.io.*;
import java.net.*;
import java.nio.charset.StandardCharsets;
import org.json.*;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class) @Config(manifest=Config.NONE,sdk=28)
public class DeepSeekSearchTest {
    public static class SearchActivity extends android.app.Activity {
        public JSONObject config;public boolean api=true,accountReady=true;public long epoch=1;
    }
    public static class Reply {JSONObject value;public void postMessage(String json) throws Exception{value=new JSONObject(json);}}
    static JSONObject config(String endpoint) throws Exception {return new JSONObject().put("endpoint",endpoint).put("key","fixture-key-not-real");}
    static class Wire extends HttpURLConnection {
        final ByteArrayOutputStream body=new ByteArrayOutputStream();boolean disconnected;
        int status=200;String type="application/json",result="{\"results\":[{\"title\":\"Example\",\"url\":\"https://example.com/a\",\"summary\":\"Fact\",\"content\":\"Text\"}]}";
        Wire() throws Exception {super(new URL(DeepSeekWebSearch.ENDPOINT));}
        @Override public void connect(){}
        @Override public void disconnect(){disconnected=true;}
        @Override public boolean usingProxy(){return false;}
        @Override public OutputStream getOutputStream(){return body;}
        @Override public int getResponseCode(){return status;}
        @Override public String getContentType(){return type;}
        @Override public InputStream getInputStream(){return new ByteArrayInputStream(result.getBytes(StandardCharsets.UTF_8));}
    }
    @Test public void onlyOfficialHttpsEndpointWithConfiguredKeyCanEnable() throws Exception {
        for(String endpoint:new String[]{"https://api.deepseek.com","https://api.deepseek.com/v1","https://api.deepseek.com/v1/chat/completions","https://api.deepseek.com/responses"})assertTrue(DeepSeekWebSearch.capability(config(endpoint),true).getBoolean("available"));
        for(String endpoint:new String[]{"http://api.deepseek.com/v1","https://api.deepseek.com.evil.test/v1","https://proxy.example/v1","https://user:pass@api.deepseek.com/v1","https://api.deepseek.com:444/v1","https://api.deepseek.com/v1?key=x","https://api.deepseek.com/v1#x"})assertFalse(DeepSeekWebSearch.capability(config(endpoint),true).getBoolean("available"));
        assertFalse(DeepSeekWebSearch.capability(config("https://api.deepseek.com"),false).getBoolean("available"));
        JSONObject c=config("https://api.deepseek.com");c.remove("key");assertFalse(DeepSeekWebSearch.capability(c,true).getBoolean("available"));
        assertFalse(DeepSeekWebSearch.capability(config("https://api.deepseek.com"),true).toString().contains("fixture-key"));
    }
    @Test public void unicodeLimitAndBodyWhitelistMatchOfficialContract() throws Exception {
        String emoji=new String(Character.toChars(0x1f680));String text=String.join("",java.util.Collections.nCopies(128,emoji));
        JSONObject body=DeepSeekWebSearch.body(new JSONObject().put("query",text).put("ori_question",text+emoji).put("localization","1.2.3.4").put("count",50).put("model","not-a-search-parameter"));
        assertEquals(text,body.getString("query"));assertEquals(5,body.getInt("count"));assertTrue(body.getBoolean("need_content"));assertEquals(3,body.length());
        for(Object invalid:new Object[]{" ",text+emoji,42})try{DeepSeekWebSearch.body(new JSONObject().put("query",invalid));fail();}catch(Exception expected){}
    }
    @Test public void searchUsesFixedJsonEndpointNoRedirectAndNeverReturnsKey() throws Exception {
        Wire wire=new Wire();final URL[] target={null};
        JSONObject result=DeepSeekWebSearch.request(config("https://api.deepseek.com/v1/chat/completions"),new JSONObject().put("query","query"),new DeepSeekWebSearch.Job(),url->{target[0]=url;return wire;});
        assertEquals(DeepSeekWebSearch.ENDPOINT,target[0].toString());assertFalse(wire.getInstanceFollowRedirects());assertEquals("POST",wire.getRequestMethod());
        assertEquals("Bearer fixture-key-not-real",wire.getRequestProperty("Authorization"));
        JSONObject body=new JSONObject(wire.body.toString("UTF-8"));assertEquals("query",body.getString("query"));assertFalse(body.has("model"));assertFalse(body.has("key"));
        assertEquals(1,result.getJSONArray("results").length());assertFalse(result.toString().contains("fixture-key"));assertTrue(wire.disconnected);
    }
    @Test public void errorsAndRedirectsNeverReadOrExposeProviderErrorBody() throws Exception {
        for(int status:new int[]{302,400,401,402,403,429,500,504}){
            Wire wire=new Wire();wire.status=status;wire.result="fixture-key-not-real";
            try{DeepSeekWebSearch.request(config("https://api.deepseek.com/v1"),new JSONObject().put("query","query"),new DeepSeekWebSearch.Job(),url->wire);fail();}
            catch(Exception expected){assertTrue(expected.getMessage().contains("HTTP "+status));assertFalse(expected.getMessage().contains("fixture-key"));}
            assertTrue(wire.disconnected);
        }
    }
    @Test public void invalidSourceSchemesAndCredentialUrlsAreDroppedAndBodiesBounded() throws Exception {
        JSONArray items=new JSONArray().put(new JSONObject().put("url","javascript:alert(1)")).put(new JSONObject().put("url","https://user:pass@example.com"))
                .put(new JSONObject().put("url","https://example.com/article").put("title","<script>not HTML</script>").put("content",String.join("",java.util.Collections.nCopies(5000,"x"))));
        JSONArray normalized=DeepSeekWebSearch.normalize(new JSONObject().put("results",items)).getJSONArray("results");assertEquals(1,normalized.length());assertTrue(normalized.getJSONObject(0).getBoolean("content_truncated"));assertEquals(4000,normalized.getJSONObject(0).getString("content").length());
        assertEquals(0,DeepSeekWebSearch.normalize(new JSONObject().put("results",new JSONArray())).getJSONArray("results").length());
        try{DeepSeekWebSearch.normalize(new JSONObject().put("error","bad"));fail();}catch(Exception expected){}
    }
    @Test public void cancelAndUnsupportedProvidersNeverOpenConnection() throws Exception {
        DeepSeekWebSearch.Job job=new DeepSeekWebSearch.Job();job.cancel();
        try{DeepSeekWebSearch.request(config("https://api.deepseek.com/v1"),new JSONObject().put("query","query"),job,url->{fail("cancel must precede IO");return null;});fail();}catch(Exception expected){}
        try{DeepSeekWebSearch.request(config("https://proxy.example/v1"),new JSONObject().put("query","query"),new DeepSeekWebSearch.Job(),url->{fail("no key sent to another provider");return null;});fail();}catch(Exception expected){}
    }
    @Test public void nonJsonAndMalformedResponsesFailClosed() throws Exception {
        for(String result:new String[]{"{bad","{\"error\":{}}","{\"results\":{}}"}){Wire wire=new Wire();wire.result=result;try{DeepSeekWebSearch.request(config("https://api.deepseek.com/v1"),new JSONObject().put("query","query"),new DeepSeekWebSearch.Job(),url->wire);fail();}catch(Exception expected){assertFalse(expected.getMessage().contains(result));}}
        Wire wire=new Wire();wire.type="text/html";try{DeepSeekWebSearch.request(config("https://api.deepseek.com/v1"),new JSONObject().put("query","query"),new DeepSeekWebSearch.Job(),url->wire);fail();}catch(Exception expected){assertTrue(expected.getMessage().contains("JSON"));}
    }
    @Test public void nativeBridgeCapabilityIsReadOnlyAndRejectsWrongMode() throws Exception {
        SearchActivity a=org.robolectric.Robolectric.buildActivity(SearchActivity.class).setup().get();a.config=config("https://api.deepseek.com/v1");
        try{Reply reply=new Reply();assertTrue(SkillBridge.handleMessage(a,new JSONObject().put("action","web-search-capability").put("id","cap"),reply));assertTrue(new JSONObject(reply.value.getString("result")).getBoolean("available"));assertFalse(reply.value.toString().contains("fixture-key"));a.api=false;
            SkillBridge.handleMessage(a,new JSONObject().put("action","web-search").put("id","blocked").put("query","q"),reply);assertEquals("error",reply.value.getString("type"));assertEquals(2,a.config.length());
        }finally{a.finish();}
    }
    @Test public void fetchUsesOfficialEndpointAndOnlyUrlBodyWithBoundedContent() throws Exception {
        Wire wire=new Wire();wire.result=new JSONObject().put("title","Original page").put("content",String.join("",java.util.Collections.nCopies(13000,"x"))).toString();
        final URL[] target={null};JSONObject result=DeepSeekWebSearch.request(config("https://api.deepseek.com/v1"),new JSONObject().put("url","https://example.com/article").put("key","ignored"),new DeepSeekWebSearch.Job(),url->{target[0]=url;return wire;},true);
        assertEquals(DeepSeekWebSearch.FETCH_ENDPOINT,target[0].toString());assertFalse(wire.getInstanceFollowRedirects());assertEquals(1,new JSONObject(wire.body.toString("UTF-8")).length());assertEquals(12000,result.getString("content").length());assertTrue(result.getBoolean("content_truncated"));assertTrue(wire.disconnected);
        for(String url:new String[]{"javascript:alert(1)","file:///etc/passwd","https://user:pass@example.com"})try{DeepSeekWebSearch.fetchBody(new JSONObject().put("url",url));fail();}catch(Exception expected){}
    }
    @Test public void searchAndFetchSchemasAreAddedOnlyWhenRequested() throws Exception {
        int base=6+LocalToolCatalog.ENTRIES.size();assertEquals(base,AgentApiRequest.definitions(false).length());JSONArray tools=AgentApiRequest.definitions(true);assertEquals(base+2,tools.length());assertEquals("search",tools.getJSONObject(base).getString("name"));assertEquals("fetch",tools.getJSONObject(base+1).getString("name"));
        try{DeepSeekWebSearch.request(config("https://api.deepseek.com/v1"),new JSONObject().put("url","https://example.com/?key=fixture-key-not-real"),new DeepSeekWebSearch.Job(),url->{fail("key must not leave in URL");return null;},true);fail();}catch(Exception expected){}
    }
    @Test public void firstUseConsentCanBeCancelledAndAcceptedWithoutSearching() throws Exception {
        SearchActivity a=org.robolectric.Robolectric.buildActivity(SearchActivity.class).setup().get();a.config=config("https://api.deepseek.com/v1");
        a.getSharedPreferences(DeepSeekWebSearch.PREFS,0).edit().clear().commit();
        try{Reply reply=new Reply();JSONObject request=new JSONObject().put("action","web-search-consent").put("id","consent");
            DeepSeekWebSearch.handleMessage(a,request,reply);org.robolectric.shadows.ShadowLooper.idleMainLooper();
            android.app.AlertDialog dialog=org.robolectric.shadows.ShadowAlertDialog.getLatestAlertDialog();assertTrue(dialog.isShowing());dialog.getButton(android.content.DialogInterface.BUTTON_NEGATIVE).performClick();org.robolectric.shadows.ShadowLooper.idleMainLooper();assertFalse(new JSONObject(reply.value.getString("result")).getBoolean("accepted"));
            DeepSeekWebSearch.handleMessage(a,request,reply);org.robolectric.shadows.ShadowLooper.idleMainLooper();org.robolectric.shadows.ShadowAlertDialog.getLatestAlertDialog().getButton(android.content.DialogInterface.BUTTON_POSITIVE).performClick();org.robolectric.shadows.ShadowLooper.idleMainLooper();assertTrue(new JSONObject(reply.value.getString("result")).getBoolean("accepted"));assertTrue(a.getSharedPreferences(DeepSeekWebSearch.PREFS,0).getBoolean("accepted",false));
        }finally{a.getSharedPreferences(DeepSeekWebSearch.PREFS,0).edit().clear().commit();a.finish();}
    }
}
