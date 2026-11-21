package com.local.deepseekshell;

import java.net.URL;

public final class ApiModelEndpointTest {
    private static void equals(String expected,String actual){if(!expected.equals(actual))throw new AssertionError(expected+" != "+actual);}
    private static void rejects(String value) throws Exception {
        try{ApiModelEndpoint.models(value);throw new AssertionError("accepted unsafe endpoint: "+value);}
        catch(IllegalArgumentException expected){}
    }
    public static void main(String[] args) throws Exception {
        URL base=ApiModelEndpoint.models("https://api.deepseek.com/v1/");equals("https://api.deepseek.com/v1/models",base.toString());
        equals("https://example.com/gateway/v1/models",ApiModelEndpoint.models("https://example.com/gateway/v1/chat/completions").toString());
        equals("https://example.com/v1/models",ApiModelEndpoint.models("https://example.com/v1/models").toString());
        equals("https://api.deepseek.com/responses",ApiModelEndpoint.responses("https://api.deepseek.com/v1/chat/completions"));
        equals("https://api.deepseek.com/responses",ApiModelEndpoint.responses("https://api.deepseek.com/chat/completions"));
        equals("https://example.com/gateway/v1/responses",ApiModelEndpoint.responses("https://example.com/gateway/v1/chat/completions"));
        equals("https://example.com/v1/responses",ApiModelEndpoint.responses("https://example.com/v1/responses/chat/completions"));
        equals("https://api.deepseek.com/anthropic/v1/messages",ApiModelEndpoint.request("https://api.deepseek.com/v1","anthropic_messages"));
        equals("https://api.anthropic.com/v1/messages",ApiModelEndpoint.request("https://api.anthropic.com","anthropic_messages"));
        equals("https://api.openai.com/v1/responses",ApiModelEndpoint.request("https://api.openai.com","responses"));
        equals("https://generativelanguage.googleapis.com/v1beta/openai/chat/completions",ApiModelEndpoint.request("https://generativelanguage.googleapis.com","chat_completions"));
        equals("https://generativelanguage.googleapis.com/v1beta/openai/models",ApiModelEndpoint.models("https://generativelanguage.googleapis.com/v1beta/openai").toString());
        equals("https://dashscope.aliyuncs.com/compatible-mode/v1/chat/completions",ApiModelEndpoint.request("https://dashscope.aliyuncs.com","chat_completions"));
        equals("https://ws.cn-beijing.maas.aliyuncs.com/compatible-mode/v1/responses",ApiModelEndpoint.request("https://ws.cn-beijing.maas.aliyuncs.com","responses"));
        equals("https://api.minimax.io/anthropic/v1/messages",ApiModelEndpoint.request("https://api.minimax.io/anthropic","anthropic_messages"));
        equals("https://api.minimax.io/v1/chat/completions",ApiModelEndpoint.request("https://api.minimax.io","chat_completions"));
        try{ApiModelEndpoint.request("https://generativelanguage.googleapis.com","responses");throw new AssertionError("Gemini Responses accepted");}
        catch(IllegalArgumentException expected){}
        equals("deepseek-flash",ApiModelEndpoint.model("https://api.deepseek.com/v1","flash"));
        equals("deepseek-flash",ApiModelEndpoint.model("https://api.deepseek.com:443/v1","FLASH"));
        equals("flash",ApiModelEndpoint.model("https://example.com/v1","flash"));
        equals("other-model",ApiModelEndpoint.model("https://api.deepseek.com/v1","other-model"));
        rejects("http://example.com/v1");rejects("https://user:secret@example.com/v1");rejects("https://example.com/v1?token=secret");
        System.out.println("API model endpoint: HTTPS validation and /models/Responses normalization passed");
    }
}
