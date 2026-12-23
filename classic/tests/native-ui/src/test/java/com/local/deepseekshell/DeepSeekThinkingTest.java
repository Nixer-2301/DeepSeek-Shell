package com.local.deepseekshell;

import android.app.Activity;
import org.json.*;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.*;
import org.robolectric.annotation.Config;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class) @Config(manifest=Config.NONE,sdk=28)
public class DeepSeekThinkingTest {
    private JSONObject config(String mode) throws Exception {
        return new JSONObject().put("endpoint","https://api.deepseek.com/v1")
                .put("model","deepseek-flash").put("apiRequestMode",mode);
    }
    private JSONArray messages() throws Exception {
        return new JSONArray().put(new JSONObject().put("role","user").put("content","synthetic fixture"));
    }
    @Test public void flashHonorsSwitchInNormalAndAgentRequests() throws Exception {
        Activity activity=Robolectric.buildActivity(Activity.class).setup().get();
        try {
            for(String call:new String[]{"api-none-plain-1","api-agent-none-plain-1","api-agent-web-none-plain-1","api-agent-local-none-1","api-agent-confirm-none-1","seed-1"}) {
                JSONObject plain=AgentApiRequest.body(config("chat_completions"),messages(),call);
                JSONObject withActivity=AgentApiRequest.body(activity,config("chat_completions"),messages(),call);
                assertEquals(call,"disabled",withActivity.optJSONObject("thinking")==null?"missing":withActivity.getJSONObject("thinking").getString("type"));
                assertEquals(call,"disabled",plain.getJSONObject("thinking").getString("type"));
                assertFalse(plain.has("reasoning_effort"));
                assertEquals("deepseek-flash",plain.getString("model"));
            }
            for(String call:new String[]{"api-medium-plain-1","api-agent-medium-plain-1","api-agent-web-medium-plain-1"}) {
                JSONObject body=AgentApiRequest.body(activity,config("chat_completions"),messages(),call);
                assertEquals("enabled",body.getJSONObject("thinking").getString("type"));
                assertEquals("high",body.getString("reasoning_effort"));
            }
        } finally {activity.finish();}
    }
    @Test public void responsesAndMessagesFollowTheSameSwitchWithoutChatFields() throws Exception {
        for(String mode:new String[]{"responses","anthropic_messages"})for(boolean enabled:new boolean[]{false,true}) {
            JSONObject body=AgentApiRequest.body(config(mode),messages(),"api-agent-"+(enabled?"medium":"none")+"-plain-1");
            if("responses".equals(mode)) {
                assertEquals(enabled?"high":"none",body.getJSONObject("reasoning").getString("effort"));
                assertFalse(body.has("thinking"));assertFalse(body.has("messages"));
            } else assertEquals(enabled?"enabled":"disabled",body.getJSONObject("thinking").getString("type"));
            assertFalse(body.has("reasoning_effort"));
        }
    }
    @Test public void deepSeekResponsesDoesNotReplayUnsupportedReasoningFields() throws Exception {
        JSONObject reasoning=new JSONObject().put("type","reasoning").put("id","reasoning-fixture")
                .put("summary",new JSONArray().put(new JSONObject().put("type","summary_text").put("text","unsupported")))
                .put("encrypted_content","opaque-fixture")
                .put("content",new JSONArray().put(new JSONObject().put("type","reasoning_text").put("text","supported reasoning")));
        JSONObject empty=new JSONObject().put("type","reasoning").put("id","empty-fixture")
                .put("summary",new JSONArray()).put("encrypted_content","opaque-empty");
        JSONArray history=new JSONArray().put(new JSONObject().put("role","assistant").put("content","plan")
                .put("shell_provider_reasoning",new JSONArray().put(empty).put(reasoning)));
        JSONObject body=AgentApiRequest.body(config("responses"),history,"api-none-plain-1");
        JSONArray input=body.getJSONArray("input");
        assertEquals("reasoning",input.getJSONObject(0).getString("type"));
        assertEquals("reasoning-fixture",input.getJSONObject(0).getString("id"));
        assertFalse(input.getJSONObject(0).has("summary"));
        assertFalse(input.getJSONObject(0).has("encrypted_content"));
        assertEquals("supported reasoning",input.getJSONObject(0).getJSONArray("content").getJSONObject(0).getString("text"));
        assertEquals("assistant",input.getJSONObject(1).getString("role"));
    }
    @Test public void unrelatedProvidersKeepTheirExistingRequestContract() throws Exception {
        JSONObject config=config("chat_completions").put("endpoint","https://example.com/v1");
        JSONObject body=AgentApiRequest.body(config,messages(),"api-agent-none-plain-1");
        // Same isolated-provider contract as tests/ApiProviderRequestTest.java.
        assertFalse(body.has("thinking"));assertFalse(body.has("reasoning_effort"));
        assertFalse(body.has("safety_check"));assertTrue(body.has("tools"));
        assertEquals("synthetic fixture",body.getJSONArray("messages").getJSONObject(0).getString("content"));
    }
}

// JVM stand-in for the legacy smali base builder. Only AgentApiRequest is under
// test here; this fixture mirrors its input fields, not the HTTP transport.
class OfflineApiRequest {
    public static JSONObject body(JSONObject config,JSONArray messages,String call) throws Exception {
        JSONObject out=new JSONObject().put("model",config.getString("model")).put("stream",true);
        String mode=config.optString("apiRequestMode","chat_completions");
        boolean enabled=call!=null&&call.contains("-medium-");
        if("responses".equals(mode))return out.put("input",messages).put("reasoning",new JSONObject().put("effort",enabled?"medium":"none")).put("store",false);
        if("anthropic_messages".equals(mode)) {
            out.put("messages",messages).put("max_tokens",8192);
            if(enabled)out.put("thinking",new JSONObject().put("type","enabled").put("budget_tokens",4096));
            return out;
        }
        return out.put("messages",messages).put("reasoning_effort",enabled?"medium":"none").put("stream_options",new JSONObject().put("include_usage",true));
    }
}
