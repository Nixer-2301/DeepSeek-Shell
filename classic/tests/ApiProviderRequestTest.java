package com.local.deepseekshell;

import org.json.JSONArray;
import org.json.JSONObject;

public final class ApiProviderRequestTest {
    private static void check(boolean condition,String message){
        if(!condition)throw new AssertionError(message);
    }

    private static JSONObject request(String endpoint,String mode,JSONArray messages) throws Exception {
        JSONObject config=new JSONObject().put("endpoint",endpoint).put("model","fixture-model")
            .put("key","unused-test-key").put("apiRequestMode",mode);
        return AgentApiRequest.body(config,messages,"api-medium-plain-fixture");
    }

    public static void main(String[] args) throws Exception {
        JSONArray messages=new JSONArray()
            .put(new JSONObject().put("role","system").put("content","system instruction"))
            .put(new JSONObject().put("role","user").put("content","first question"))
            .put(new JSONObject().put("role","assistant").put("content","first answer").put("reasoning_content","legacy reasoning"))
            .put(new JSONObject().put("role","user").put("content","follow up"));
        for(String url:new String[]{"https://api.openai.com","https://generativelanguage.googleapis.com/v1beta/openai",
            "https://dashscope.aliyuncs.com/compatible-mode/v1","https://api.minimax.io/v1"}){
            JSONObject body=request(url,"chat_completions",messages);
            check(!body.has("safety_check")&&!body.has("reasoning_effort")&&!body.has("thinking"),url+" leaked a provider extension");
            check(body.getJSONArray("messages").length()==4&&!body.getJSONArray("messages").getJSONObject(2).has("reasoning_content"),url+" received a non-native message field");
        }
        JSONObject responses=request("https://api.openai.com","responses",messages);
        check(responses.has("input")&&!responses.has("messages")&&!responses.has("safety_check")&&!responses.has("reasoning"),"OpenAI Responses request body");
        check(!responses.getBoolean("store"),"OpenAI Responses must keep remote storage off");
        JSONObject qwen=request("https://ws.cn-beijing.maas.aliyuncs.com","responses",messages);
        check(qwen.has("input")&&!qwen.has("include")&&!qwen.has("store"),"Qwen Responses request body");
        for(String url:new String[]{"https://api.anthropic.com","https://api.minimax.io/anthropic"}){
            JSONObject body=request(url,"anthropic_messages",messages);
            check(body.getInt("max_tokens")>0&&body.getString("system").equals("system instruction"),url+" missing native Messages fields");
            check(!body.has("safety_check")&&!body.has("thinking")&&!body.has("input"),url+" received incompatible fields");
            check(body.getJSONArray("messages").length()==3&&body.getJSONArray("messages").getJSONObject(0).getString("role").equals("user"),url+" did not separate system from conversation");
        }
        JSONObject deepSeek=request("https://api.deepseek.com","anthropic_messages",messages);
        check("low".equals(deepSeek.getJSONObject("safety_check").getString("level")),"DeepSeek safety configuration was lost");
        JSONArray parts=new JSONArray().put(new JSONObject().put("type","text").put("text","read the attachment"))
            .put(new JSONObject().put("type","image_url").put("image_url",new JSONObject().put("url","data:image/png;base64,AA==")));
        JSONArray withAttachment=new JSONArray().put(new JSONObject().put("role","user").put("content",parts));
        JSONObject openAiImage=request("https://api.openai.com","responses",withAttachment);
        JSONArray input=openAiImage.getJSONArray("input").getJSONObject(0).getJSONArray("content");
        check("input_text".equals(input.getJSONObject(0).getString("type"))&&"data:image/png;base64,AA==".equals(input.getJSONObject(1).getString("image_url")),"Responses inline attachment format");
        JSONObject messagesImage=request("https://api.anthropic.com","anthropic_messages",withAttachment);
        JSONObject source=messagesImage.getJSONArray("messages").getJSONObject(0).getJSONArray("content").getJSONObject(1).getJSONObject("source");
        check("image/png".equals(source.getString("media_type"))&&"AA==".equals(source.getString("data")),"Messages inline attachment format");
        JSONObject chatImage=request("https://api.deepseek.com","chat_completions",withAttachment);
        check(chatImage.getJSONArray("messages").getJSONObject(0).getJSONArray("content").toString().equals(parts.toString()),"Chat Completions inline attachment format");
        JSONObject flash=new JSONObject().put("endpoint","https://api.deepseek.com").put("model","flash").put("imageMode","text");
        check("vision".equals(AgentApiRequest.imageDeliveryMode(flash,"official-cont-test")),"takeover sends inline image to DeepSeek Flash");
        check("text".equals(AgentApiRequest.imageDeliveryMode(flash,"api-test")),"ordinary API mode keeps the configured image setting");
        System.out.println("API providers: protocol-specific request bodies and isolated provider fields passed");
    }
}
