package com.local.deepseekshell;

import java.net.URI;
import java.net.URL;

/** URL normalization kept separate so endpoint safety and path rules are JVM-testable. */
final class ApiModelEndpoint {
    private ApiModelEndpoint() {}

    static String responses(String chatUrl) throws Exception {
        URI uri=new URI(chatUrl);
        String path=uri.getPath()==null?"":uri.getPath();
        String suffix="/chat/completions";
        if(path.endsWith(suffix))path=path.substring(0,path.length()-suffix.length());
        if("api.deepseek.com".equalsIgnoreCase(uri.getHost()))path="/responses";
        else if(!path.endsWith("/responses"))path=path.replaceAll("/+$","")+"/responses";
        return new URI(uri.getScheme(),null,uri.getHost(),uri.getPort(),path,null,null).toASCIIString();
    }

    static String model(String endpoint,String model) throws Exception {
        URI uri=new URI(endpoint==null?"":endpoint.trim());
        boolean official="https".equalsIgnoreCase(uri.getScheme())&&"api.deepseek.com".equalsIgnoreCase(uri.getHost())
                &&(uri.getPort()==-1||uri.getPort()==443)&&uri.getRawUserInfo()==null&&uri.getRawQuery()==null&&uri.getRawFragment()==null;
        return official&&"flash".equalsIgnoreCase(model==null?"":model.trim())?"deepseek-flash":model;
    }

    static URL models(String endpoint) throws Exception {
        URI uri=new URI(endpoint==null?"":endpoint.trim());
        if(!"https".equalsIgnoreCase(uri.getScheme())||uri.getHost()==null||uri.getRawUserInfo()!=null||uri.getRawQuery()!=null||uri.getRawFragment()!=null)
            throw new IllegalArgumentException("模型列表只接受不含凭据的 HTTPS API 地址");
        String path=uri.getRawPath()==null?"":uri.getRawPath().replaceAll("/+$","");
        for(String suffix:new String[]{"/chat/completions","/responses","/messages"})if(path.endsWith(suffix)){path=path.substring(0,path.length()-suffix.length());break;}
        String target=path.endsWith("/models")?path:path.endsWith("/v1")?path+"/models":path+"/v1/models";
        return new URI(uri.getScheme(),null,uri.getHost(),uri.getPort(),target,null,null).toURL();
    }
}
