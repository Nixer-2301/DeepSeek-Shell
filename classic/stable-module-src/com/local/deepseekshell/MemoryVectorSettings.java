package com.local.deepseekshell;

import android.content.Context;
import org.json.JSONObject;
import java.net.URI;

/** An explicit embedding provider, separate from the chat model and its credentials. */
final class MemoryVectorSettings {
    static final String PREFS="shell_memory_vector_provider_v1";
    static final class Provider {
        final String source,endpoint,model,key,queryPrefix,documentPrefix;
        final int dimensions;
        Provider(String s,String e,String m,String k,int d,String q,String p){source=s;endpoint=e;model=m;key=k;dimensions=d;queryPrefix=q;documentPrefix=p;}
        String identity(){return source+"\n"+endpoint+"\n"+model+"\n"+dimensions+"\n"+queryPrefix+"\n"+documentPrefix;}
    }
    static Provider current(Context c) throws Exception {
        android.content.SharedPreferences p=c.getSharedPreferences(PREFS,0);
        if(!"custom".equals(p.getString("source","server")))return server();
        return custom(p.getString("endpoint",""),p.getString("model",""),p.getString("key",""),p.getInt("dimensions",768),p.getString("query_prefix",""),p.getString("document_prefix",""));
    }
    static Provider server(){return new Provider("server",MemoryEmbeddingClient.ENDPOINT,MemoryEmbeddingClient.MODEL,"",768,"task: search result | query: ","title: {topic} | text: ");}
    static Provider custom(String endpoint,String model,String key,int dimensions,String queryPrefix,String documentPrefix) throws Exception {
        endpoint=endpoint.trim();model=model.trim();key=key.trim();URI uri=new URI(endpoint);
        if(!"https".equalsIgnoreCase(uri.getScheme())||uri.getHost()==null||uri.getRawUserInfo()!=null||uri.getRawQuery()!=null||uri.getRawFragment()!=null||endpoint.length()>2048)throw new IllegalArgumentException("请填写完整的 HTTPS embeddings 接口地址，不包含账号、查询参数或片段");
        if(model.isEmpty()||model.length()>160||key.length()>4096||key.contains("\r")||key.contains("\n"))throw new IllegalArgumentException("模型名或 API Key 格式无效");
        if(dimensions<16||dimensions>4096)throw new IllegalArgumentException("向量维度需为 16 到 4096");
        if(queryPrefix.length()>128||documentPrefix.length()>128)throw new IllegalArgumentException("任务前缀不能超过 128 字");
        return new Provider("custom",endpoint,model,key,dimensions,queryPrefix,documentPrefix);
    }
    static void save(Context c,Provider provider) throws Exception {
        MemoryRecall.setEnabled(c,false);
        if(!c.getSharedPreferences(PREFS,0).edit().putString("source",provider.source)
            .putString("endpoint",provider.endpoint).putString("model",provider.model).putString("key",provider.key)
            .putInt("dimensions",provider.dimensions).putString("query_prefix",provider.queryPrefix).putString("document_prefix",provider.documentPrefix).commit())throw new IllegalStateException("向量配置未保存");
    }
    static JSONObject publicState(Context c) throws Exception {Provider p=current(c);return new JSONObject().put("source",p.source).put("endpoint",p.endpoint).put("model",p.model).put("dimensions",p.dimensions).put("has_key",!p.key.isEmpty()).put("local_available",false);}
}
