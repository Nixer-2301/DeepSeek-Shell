package com.local.deepseekshell;

import android.content.Context;
import org.json.JSONObject;
import java.net.URI;
import java.io.File;

/** An explicit embedding provider, separate from the chat model and its credentials. */
final class MemoryVectorSettings {
    static final String PREFS="shell_memory_vector_provider_v1";
    static final class Provider {
        final String source,endpoint,model,key,queryPrefix,documentPrefix;
        final int dimensions;
        final File localFile;
        Provider(String s,String e,String m,String k,int d,String q,String p){this(s,e,m,k,d,q,p,null);}
        Provider(String s,String e,String m,String k,int d,String q,String p,File f){source=s;endpoint=e;model=m;key=k;dimensions=d;queryPrefix=q;documentPrefix=p;localFile=f;}
        String identity(){return source+"\n"+endpoint+"\n"+model+"\n"+dimensions+"\n"+queryPrefix+"\n"+documentPrefix;}
    }
    static Provider current(Context c) throws Exception {
        android.content.SharedPreferences p=c.getSharedPreferences(PREFS,0);
        String source=p.getString("source","");
        if("custom".equals(source))return custom(p.getString("endpoint",""),p.getString("model",""),p.getString("key",""),p.getInt("dimensions",768),p.getString("query_prefix",""),p.getString("document_prefix",""));
        if("local".equals(source)&&LocalEmbeddingModel.installed(c))return local(c);
        return null;
    }
    static Provider local(Context c){return new Provider("local","local://memory-embedding",LocalEmbeddingModel.ID+"@"+LocalEmbeddingModel.REVISION,"",LocalEmbeddingModel.DIMENSIONS,LocalEmbeddingModel.QUERY_PREFIX,LocalEmbeddingModel.DOCUMENT_PREFIX,LocalEmbeddingModel.requireInstalled(c));}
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
    static void saveLocal(Context c) throws Exception {
        Provider provider=local(c);MemoryRecall.setEnabled(c,false);
        if(!c.getSharedPreferences(PREFS,0).edit().putString("source",provider.source).putString("endpoint",provider.endpoint)
            .putString("model",provider.model).putString("key","").putInt("dimensions",provider.dimensions)
            .putString("query_prefix",provider.queryPrefix).putString("document_prefix",provider.documentPrefix).commit())throw new IllegalStateException("本地向量设置未保存");
    }
    static JSONObject publicState(Context c) throws Exception {
        android.content.SharedPreferences preferences=c.getSharedPreferences(PREFS,0);String source=preferences.getString("source","none");Provider p=current(c);
        return new JSONObject().put("source",p==null?source:p.source).put("endpoint",p==null?"":p.endpoint).put("model",p==null?("local".equals(source)?LocalEmbeddingModel.ID+"@"+LocalEmbeddingModel.REVISION:""):p.model).put("dimensions",p==null?("local".equals(source)?LocalEmbeddingModel.DIMENSIONS:0):p.dimensions).put("has_key",p!=null&&!p.key.isEmpty()).put("configured",p!=null);
    }
}
