package com.local.deepseekshell;

import org.json.JSONArray;
import org.json.JSONObject;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;

import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class)
@Config(manifest = Config.NONE, sdk = 28)
public class AgentApiRequestTest {
    @Test public void structuredFormatOnlyOnMarkedApiRequests() throws Exception {
        JSONObject open=config("chat_completions").put("endpoint","https://api.openai.com/v1");
        String id="api-agent-none-plain-1-2-schema";
        for (String other:new String[]{"api-agent-none-plain-1-2","official-cont-1-schema","compact-none-plain-1-schema","seed-1-schema"})
            assertFalse(AgentApiRequest.body(open,history(),other).has("response_format"));
        JSONObject body=AgentApiRequest.body(open,history(),id);
        JSONObject format=body.getJSONObject("response_format").getJSONObject("json_schema");
        assertTrue(format.getBoolean("strict"));
        JSONObject schema=format.getJSONObject("schema");
        assertFalse(schema.getBoolean("additionalProperties"));
        assertEquals(2,schema.getJSONArray("required").length());
        assertEquals("string",schema.getJSONObject("properties").getJSONObject("messages").getJSONObject("items").getString("type"));
        assertTrue(body.has("tools"));
        JSONObject next=AgentApiRequest.body(open.put("apiRequestMode","responses"),history(),"api-agent-confirm-1-schema");
        assertFalse(next.has("tools"));
        assertEquals("json_schema",next.getJSONObject("text").getJSONObject("format").getString("type"));
        assertTrue(AgentApiRequest.body(config("anthropic_messages").put("endpoint","https://api.anthropic.com"),history(),id).has("output_config"));
        assertEquals("json_object",AgentApiRequest.body(config("chat_completions").put("endpoint","https://api.deepseek.com"),history(),id).getJSONObject("response_format").getString("type"));
        assertFalse(AgentApiRequest.body(config("chat_completions"),history(),id).has("response_format"));
    }

    @Test public void oneSwitchPersistsAndIsOffByDefault() throws Exception {
        android.app.Activity owner=org.robolectric.Robolectric.buildActivity(android.app.Activity.class).setup().get();
        android.widget.LinearLayout parent=new android.widget.LinearLayout(owner);
        ApiModeCards.add(owner,parent,config("chat_completions"));
        android.widget.Switch toggle=(android.widget.Switch)parent.getChildAt(1);
        assertFalse(toggle.isChecked());
        toggle.performClick();
        assertTrue(ChatFeatures.state(owner).getBoolean("structuredReplies"));
        parent.removeAllViews();
        ApiModeCards.add(owner,parent,config("responses"));
        android.widget.Switch reopened=(android.widget.Switch)parent.getChildAt(1);
        assertTrue(reopened.isChecked());
        reopened.performClick();
        assertFalse(ChatFeatures.state(owner).getBoolean("structuredReplies"));
    }

    private static JSONObject config(String mode) throws Exception {
        return new JSONObject().put("model", "fixture-model").put("endpoint", "https://api.example.test/v1/chat/completions")
                .put("apiRequestMode", mode);
    }

    private static JSONArray history() throws Exception {
        JSONObject callOne = new JSONObject().put("id", "call-1").put("type", "function")
                .put("function", new JSONObject().put("name", "search").put("arguments", "{\"query\":\"first\"}"));
        JSONObject callTwo = new JSONObject().put("id", "call-2").put("type", "function")
                .put("function", new JSONObject().put("name", "fetch").put("arguments", "{\"url\":\"https://example.test\"}"));
        return new JSONArray()
                .put(new JSONObject().put("role", "system").put("content", "Use tools when needed."))
                .put(new JSONObject().put("role", "user").put("content", "Check this."))
                .put(new JSONObject().put("role", "assistant").put("content", JSONObject.NULL)
                        .put("tool_calls", new JSONArray().put(callOne).put(callTwo)))
                .put(new JSONObject().put("role", "tool").put("tool_call_id", "call-1").put("content", "search result"))
                .put(new JSONObject().put("role", "tool").put("tool_call_id", "call-2").put("content", "page result"))
                .put(new JSONObject().put("role", "assistant").put("content", "Verified."));
    }

    @Test public void responsesUsesOnlyProviderNativeInputAndOrderedFunctionResults() throws Exception {
        JSONObject body = AgentApiRequest.body(config("responses"), history(), null);
        assertFalse("Responses must not receive Chat Completions messages", body.has("messages"));
        assertFalse("Responses must not receive Chat Completions stream options", body.has("stream_options"));
        assertFalse("Responses must not receive Chat Completions reasoning_effort", body.has("reasoning_effort"));
        assertFalse("Responses must not receive Messages max_tokens", body.has("max_tokens"));
        JSONArray input = body.getJSONArray("input");
        assertEquals("system", input.getJSONObject(0).getString("role"));
        assertEquals("function_call", input.getJSONObject(2).getString("type"));
        assertEquals("call-1", input.getJSONObject(2).getString("call_id"));
        assertEquals("function_call", input.getJSONObject(3).getString("type"));
        assertEquals("function_call_output", input.getJSONObject(4).getString("type"));
        assertEquals("call-1", input.getJSONObject(4).getString("call_id"));
        assertEquals("function_call_output", input.getJSONObject(5).getString("type"));
        assertEquals("call-2", input.getJSONObject(5).getString("call_id"));
        assertEquals("assistant", input.getJSONObject(6).getString("role"));
    }

    @Test public void deepSeekFlashAliasUsesTheOfficialModelIdOnlyForOfficialHost() throws Exception {
        JSONObject official = config("responses").put("model", "flash").put("endpoint", "https://api.deepseek.com/v1");
        assertEquals("deepseek-flash", AgentApiRequest.body(official, history(), null).getString("model"));
        assertEquals("flash", AgentApiRequest.body(config("responses").put("model", "flash"), history(), null).getString("model"));
    }

    @Test public void anthropicMessagesUsesAlternatingRolesAndNativeToolBlocks() throws Exception {
        JSONObject body = AgentApiRequest.body(config("anthropic_messages"), history(), null);
        assertFalse("Messages must not receive Responses input", body.has("input"));
        assertFalse("Messages must not receive Chat Completions stream options", body.has("stream_options"));
        assertFalse("Messages must not receive Chat Completions reasoning_effort", body.has("reasoning_effort"));
        JSONArray messages = body.getJSONArray("messages");
        assertFalse("Anthropic system instructions are top-level", messages.getJSONObject(0).getString("role").equals("system"));
        assertEquals("Use tools when needed.", body.getString("system"));
        assertEquals(8192, body.getInt("max_tokens"));
        JSONObject assistant = messages.getJSONObject(1);
        assertEquals("assistant", assistant.getString("role"));
        assertEquals("tool_use", assistant.getJSONArray("content").getJSONObject(0).getString("type"));
        assertEquals("call-1", assistant.getJSONArray("content").getJSONObject(0).getString("id"));
        JSONArray results = messages.getJSONObject(2).getJSONArray("content");
        assertEquals("user", messages.getJSONObject(2).getString("role"));
        assertEquals("tool_result", results.getJSONObject(0).getString("type"));
        assertEquals("call-1", results.getJSONObject(0).getString("tool_use_id"));
        assertEquals("call-2", results.getJSONObject(1).getString("tool_use_id"));
        assertEquals("assistant", messages.getJSONObject(3).getString("role"));
    }

    @Test public void anthropicMergesSystemMessagesOutsideConversationTurns() throws Exception {
        JSONArray input = new JSONArray()
                .put(new JSONObject().put("role", "system").put("content", "First instruction."))
                .put(new JSONObject().put("role", "system").put("content", "Second instruction."))
                .put(new JSONObject().put("role", "user").put("content", "Hello."));
        JSONObject body = AgentApiRequest.body(config("anthropic_messages"), input, null);
        assertEquals("First instruction.\n\nSecond instruction.", body.getString("system"));
        assertEquals(1, body.getJSONArray("messages").length());
        assertEquals("user", body.getJSONArray("messages").getJSONObject(0).getString("role"));
    }

    @Test public void chatCompletionsKeepsAssistantCallsAndMatchingToolMessages() throws Exception {
        JSONObject body = AgentApiRequest.body(config("chat_completions"), history(), null);
        JSONArray messages = body.getJSONArray("messages");
        assertEquals("assistant", messages.getJSONObject(2).getString("role"));
        assertEquals(2, messages.getJSONObject(2).getJSONArray("tool_calls").length());
        assertEquals("tool", messages.getJSONObject(3).getString("role"));
        assertEquals("call-1", messages.getJSONObject(3).getString("tool_call_id"));
        assertEquals("call-2", messages.getJSONObject(4).getString("tool_call_id"));
    }

    @Test public void responsesToolRoundUsesOnlyResponsesToolDefinitionShape() throws Exception {
        JSONObject body = AgentApiRequest.body(config("responses"), history(), "api-agent-round-2");
        JSONArray tools = body.getJSONArray("tools");
        assertTrue(tools.length() > 0);
        for (int i = 0; i < tools.length(); i++) {
            JSONObject tool = tools.getJSONObject(i);
            assertEquals("function", tool.getString("type"));
            assertTrue(tool.has("name"));
            assertTrue(tool.has("parameters"));
            assertFalse(tool.has("function"));
            assertFalse(tool.has("input_schema"));
        }
        assertFalse(body.has("messages"));
    }

    @Test public void anthropicToolRoundUsesOnlyMessagesToolDefinitionShape() throws Exception {
        JSONObject body = AgentApiRequest.body(config("anthropic_messages"), history(), "api-agent-round-2");
        JSONArray tools = body.getJSONArray("tools");
        assertTrue(tools.length() > 0);
        for (int i = 0; i < tools.length(); i++) {
            JSONObject tool = tools.getJSONObject(i);
            assertTrue(tool.has("name"));
            assertTrue(tool.has("description"));
            assertTrue(tool.has("input_schema"));
            assertFalse(tool.has("type"));
            assertFalse(tool.has("function"));
            assertFalse(tool.has("parameters"));
        }
        assertFalse(body.has("input"));
    }

    @Test public void materializeKeepsPlainHistoryAndCopiesOnlyImageRows() throws Exception {
        JSONArray plain=new JSONArray();
        for(int i=0;i<12000;i++)plain.put(new JSONObject().put("role","user").put("content","benchmark"+i));
        assertSame(plain,LocalToolImages.materialize(null,plain,"chat_completions"));
        JSONObject image=new JSONObject().put("role","user").put("content","fixture").put("shell_tool_images",new JSONArray());
        plain.put(image);
        JSONArray prepared=LocalToolImages.materialize(null,plain,"chat_completions");
        assertSame(plain.getJSONObject(0),prepared.getJSONObject(0));
        assertNotSame(image,prepared.getJSONObject(12000));
        assertFalse(prepared.getJSONObject(12000).has("shell_tool_images"));
        assertTrue(image.has("shell_tool_images"));assertEquals("fixture",image.getString("content"));
    }
}
