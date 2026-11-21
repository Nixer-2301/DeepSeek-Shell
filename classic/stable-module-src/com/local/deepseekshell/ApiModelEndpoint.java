package com.local.deepseekshell;

import java.net.URI;
import java.net.URL;

/** URL normalization kept separate so endpoint safety and path rules are JVM-testable. */
final class ApiModelEndpoint {
    private ApiModelEndpoint() {}

    private static URI checked(String endpoint) throws Exception {
        URI uri=new URI(endpoint==null?"":endpoint.trim());
        if(!"https".equalsIgnoreCase(uri.getScheme())||uri.getHost()==null||uri.getRawUserInfo()!=null||uri.getRawQuery()!=null||uri.getRawFragment()!=null)
            throw new IllegalArgumentException("请输入不含凭据和查询参数的 HTTPS API 地址");
        return uri;
    }

    private static String basePath(URI uri) {
        return uri.getPath().replaceAll("/+$","").replaceAll("(?:(?:/chat/completions|/responses|/messages|/models))+$","");
    }

    private static boolean qwen(String host) {
        return host.matches("(?:[a-z0-9-]+\\.)*dashscope(?:-[a-z]+)?\\.aliyuncs\\.com")||host.endsWith(".maas.aliyuncs.com");
    }

    private static boolean miniMax(String host) {
        return "api.minimax.io".equals(host)||"api.minimaxi.com".equals(host);
    }

    static boolean miniMaxEndpoint(String endpoint) throws Exception {
        return miniMax(new URI(endpoint.trim()).getHost()==null?"":new URI(endpoint.trim()).getHost().toLowerCase(java.util.Locale.ROOT));
    }

    static String request(String endpoint,String mode) throws Exception {
        URI uri=checked(endpoint);
        String host=uri.getHost().toLowerCase(java.util.Locale.ROOT),base=basePath(uri);
        boolean messages="anthropic_messages".equals(mode),response="responses".equals(mode);
        String suffix=messages?"/messages":response?"/responses":"/chat/completions";
        if("api.deepseek.com".equals(host)){
            if(messages)base="/anthropic/v1";
            else if(response)base="";
        }else if("api.anthropic.com".equals(host)){
            if(!messages)throw new IllegalArgumentException("Claude 官方地址请选择 Anthropic Messages");
            if(base.isEmpty())base="/v1";
        }else if("api.openai.com".equals(host)){
            if(messages)throw new IllegalArgumentException("OpenAI 官方地址请选择 Chat Completions 或 Responses");
            if(base.isEmpty())base="/v1";
        }else if("generativelanguage.googleapis.com".equals(host)){
            if(messages||response)throw new IllegalArgumentException("Gemini 的 OpenAI 兼容地址请选择 Chat Completions");
            if(base.isEmpty()||"/v1beta".equals(base))base="/v1beta/openai";
        }else if(miniMax(host)){
            if(response)throw new IllegalArgumentException("MiniMax 请选择 Chat Completions 或 Anthropic Messages");
            if(base.isEmpty()||"/v1".equals(base)&&messages)base=messages?"/anthropic/v1":"/v1";
            else if("/anthropic".equals(base)&&messages)base="/anthropic/v1";
        }else if(qwen(host)&&base.isEmpty()){
            base="/compatible-mode/v1";
        }else if(base.isEmpty())base="/v1";
        return new URI(uri.getScheme(),null,uri.getHost(),uri.getPort(),base+suffix,null,null).toASCIIString();
    }

    static String responses(String chatUrl) throws Exception {
        return request(chatUrl,"responses");
    }

    static String model(String endpoint,String model) throws Exception {
        URI uri=new URI(endpoint==null?"":endpoint.trim());
        boolean official="https".equalsIgnoreCase(uri.getScheme())&&"api.deepseek.com".equalsIgnoreCase(uri.getHost())
                &&(uri.getPort()==-1||uri.getPort()==443)&&uri.getRawUserInfo()==null&&uri.getRawQuery()==null&&uri.getRawFragment()==null;
        return official&&"flash".equalsIgnoreCase(model==null?"":model.trim())?"deepseek-flash":model;
    }

    static URL models(String endpoint) throws Exception {
        return models(endpoint,"chat_completions");
    }

    static URL models(String endpoint,String mode) throws Exception {
        URI uri=checked(endpoint);
        String host=uri.getHost().toLowerCase(java.util.Locale.ROOT),path=basePath(uri);
        if("generativelanguage.googleapis.com".equals(host)&&(path.isEmpty()||"/v1beta".equals(path)))path="/v1beta/openai";
        else if(qwen(host)&&path.isEmpty())path="/compatible-mode/v1";
        else if(("api.deepseek.com".equals(host)||miniMax(host))&&"anthropic_messages".equals(mode))path="/anthropic/v1";
        String target=path.endsWith("/v1")||path.endsWith("/openai")?path+"/models":path+"/v1/models";
        return new URI(uri.getScheme(),null,uri.getHost(),uri.getPort(),target,null,null).toURL();
    }
}
