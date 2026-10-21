package com.local.deepseekshell;

import java.net.*;
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.*;

/** Explicit embedding provider. Never reads chat API configuration or account cookies. */
final class MemoryEmbeddingClient {
    static final String ENDPOINT="https://shell.nixer.top/embedding/v1/embeddings";
    static final String MODEL="embeddinggemma-2";
    static final int DIMENSIONS=768,TIMEOUT_MS=250000;
    interface Factory {HttpURLConnection open(URL url) throws Exception;}
    interface Validator {void check() throws IOException;}
    static final class Job {
        final AtomicBoolean cancelled=new AtomicBoolean();final long deadline=System.nanoTime()+TIMEOUT_MS*1000000L;
        volatile HttpURLConnection connection;
        volatile Validator validator;
        void cancel(){cancelled.set(true);HttpURLConnection c=connection;if(c!=null)c.disconnect();}
        void active() throws IOException {if(cancelled.get()||Thread.currentThread().isInterrupted())throw new IOException("记忆检索已取消");if(validator!=null)validator.check();}
        void check() throws IOException {active();if(System.nanoTime()>=deadline)throw new IOException("记忆向量等待超时");}
        int remaining() throws IOException {check();return Math.max(1,(int)((deadline-System.nanoTime())/1000000));}
    }
    static final class Busy extends IOException {final int seconds;Busy(int status,int delay){super("向量服务暂不可用（"+status+"），已退回本地检索");seconds=delay;}}
    static String bounded(String text){
        StringBuilder out=new StringBuilder();int bytes=0;
        for(int i=0;i<text.length();){int cp=text.codePointAt(i);String part=new String(Character.toChars(cp));int n=part.getBytes(StandardCharsets.UTF_8).length;if(bytes+n>768)break;out.append(part);bytes+=n;i+=Character.charCount(cp);}return out.toString();
    }
    static String query(String text){return bounded("task: search result | query: "+text);}
    static String document(JSONObject item){return bounded("title: "+item.optString("topic","none")+" | text: "+item.optString("text"));}
    static float[] normalize(JSONArray values) throws Exception {
        return normalize(values,DIMENSIONS);
    }
    static float[] normalize(JSONArray values,int dimensions) throws Exception {
        if(values==null||values.length()!=dimensions||dimensions<16||dimensions>4096)throw new IOException("向量维度不正确");double norm=0;float[] out=new float[dimensions];
        for(int i=0;i<out.length;i++){Object value=values.get(i);if(!(value instanceof Number))throw new IOException("向量包含非数值");double d=((Number)value).doubleValue();if(!Double.isFinite(d)||Math.abs(d)>1e10)throw new IOException("向量包含无效数值");out[i]=(float)d;norm+=d*d;}
        if(norm<1e-20)throw new IOException("服务返回零向量");norm=Math.sqrt(norm);for(int i=0;i<out.length;i++)out[i]/=(float)norm;return out;
    }
    static float[][] request(JSONArray input,Job job,Factory factory) throws Exception {
        return request(input,job,factory,MemoryVectorSettings.server());
    }
    static float[][] request(JSONArray input,Job job,Factory factory,MemoryVectorSettings.Provider provider) throws Exception {
        if(input.length()<1||input.length()>2)throw new IllegalArgumentException("每次向量请求只允许一到两条文本");
        if(android.os.Looper.myLooper()==android.os.Looper.getMainLooper())throw new IOException("向量请求不能在界面线程执行");
        job.check();HttpURLConnection c=factory.open(new URL(provider.endpoint));job.connection=c;
        try{
            c.setInstanceFollowRedirects(false);c.setUseCaches(false);c.setRequestMethod("POST");c.setConnectTimeout(Math.min(15000,job.remaining()));c.setReadTimeout(job.remaining());c.setDoOutput(true);
            c.setRequestProperty("Content-Type","application/json; charset=utf-8");c.setRequestProperty("Accept","application/json");
            if(!provider.key.isEmpty())c.setRequestProperty("Authorization","Bearer "+provider.key);
            byte[] body=new JSONObject().put("model",provider.model).put("input",input).toString().getBytes(StandardCharsets.UTF_8);c.setFixedLengthStreamingMode(body.length);
            try(OutputStream output=c.getOutputStream()){job.check();output.write(body);}job.check();c.setReadTimeout(job.remaining());int status=c.getResponseCode();
            if(status==429||status==503){int retry=5;try{retry=Integer.parseInt(c.getHeaderField("Retry-After"));}catch(Exception ignored){}throw new Busy(status,Math.max(5,Math.min(300,retry)));}
            if(status!=200)throw new IOException("向量服务返回 "+status+"，未自动重试");
            ByteArrayOutputStream out=new ByteArrayOutputStream();job.check();c.setReadTimeout(job.remaining());try(InputStream stream=c.getInputStream()){byte[] buffer=new byte[8192];while(true){job.check();c.setReadTimeout(job.remaining());int n=stream.read(buffer);if(n==-1)break;if(out.size()+n>524288)throw new IOException("向量响应过大");out.write(buffer,0,n);}}
            JSONArray data=new JSONObject(new String(out.toByteArray(),StandardCharsets.UTF_8)).getJSONArray("data");if(data.length()!=input.length())throw new IOException("向量响应数量不匹配");
            float[][] vectors=new float[input.length()][];for(int i=0;i<data.length();i++){JSONObject item=data.getJSONObject(i);int index=item.getInt("index");if(index<0||index>=vectors.length||vectors[index]!=null)throw new IOException("向量顺序无效");vectors[index]=normalize(item.getJSONArray("embedding"),provider.dimensions);}job.check();return vectors;
        }finally{job.connection=null;c.disconnect();}
    }
}
