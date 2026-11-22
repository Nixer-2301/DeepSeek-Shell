package com.local.deepseekshell;

import android.app.Activity;
import android.util.Base64;
import org.json.JSONObject;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.reflect.Field;
import java.net.HttpURLConnection;
import java.net.URI;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.UUID;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/** Native adapter for DeepSeek's API-only ASR and TTS endpoints. */
final class SpeechApiBridge {
    private static final ExecutorService WORK = Executors.newCachedThreadPool();
    private SpeechApiBridge() {}

    static boolean handleMessage(Activity activity, JSONObject request, Object callback) {
        String action=request.optString("action");
        if (!"speech-tts".equals(action) && !"speech-asr".equals(action)) return false;
        String id=request.optString("id");
        WORK.execute(() -> {
            try {
                JSONObject result="speech-tts".equals(action)?tts(activity,request):asr(activity,request);
                reply(callback,id,result,null);
            } catch (Exception error) {
                reply(callback,id,null,error.getMessage()==null?"语音接口调用失败":error.getMessage());
            }
        });
        return true;
    }

    private static JSONObject rawConfig(Activity activity) throws Exception {
        Field field=activity.getClass().getDeclaredField("config");field.setAccessible(true);
        Object value=field.get(activity);if (!(value instanceof JSONObject)) throw new Exception("API 配置尚未就绪");
        return (JSONObject)value;
    }

    private static JSONObject config(Activity activity) throws Exception {
        JSONObject result=rawConfig(activity);
        if (!"api".equals(result.optString("mode"))) throw new Exception("语音 API 仅在自接 API 模式可用");
        if (result.optString("key").trim().isEmpty()) throw new Exception("请先配置 API Key");
        return result;
    }

    private static JSONObject ttsConfig(Activity activity) throws Exception {
        JSONObject result=rawConfig(activity);
        if (result.optString("key").trim().isEmpty()) throw new Exception("请先配置 DeepSeek API Key");
        if (!DeepSeekWebSearch.official(result)) throw new Exception("DeepSeek 官方 TTS 仅支持 api.deepseek.com 地址");
        return result;
    }

    private static String baseUrl(JSONObject config) throws Exception {
        String endpoint=config.optString("endpoint","https://api.deepseek.com").trim();
        if (!endpoint.matches("(?i)^https://[^\\s/]+(?:/[^\\s]*)?$")) throw new Exception("API 地址必须使用 HTTPS");
        URI uri=URI.create(endpoint);String path=uri.getPath()==null?"":uri.getPath();
        for(String suffix:new String[]{"/chat/completions","/responses","/messages"})if(path.endsWith(suffix)){path=path.substring(0,path.length()-suffix.length());break;}
        if(path.endsWith("/v1"))path=path.substring(0,path.length()-3);
        while(path.endsWith("/"))path=path.substring(0,path.length()-1);
        return new URI(uri.getScheme(),uri.getAuthority(),path,null,null).toString();
    }

    private static HttpURLConnection open(JSONObject config,String suffix) throws Exception {
        URL url=new URL(baseUrl(config)+"/v1/tools/"+suffix);HttpURLConnection c=(HttpURLConnection)url.openConnection();
        c.setConnectTimeout(15000);c.setReadTimeout(250000);c.setRequestProperty("Authorization","Bearer "+config.getString("key"));c.setRequestProperty("Accept","application/json");return c;
    }

    private static JSONObject tts(Activity activity,JSONObject request) throws Exception {
        JSONObject config=ttsConfig(activity);String text=request.optString("text").trim();if(text.isEmpty()||billedCharacters(text)>10000)throw new Exception("TTS 文本为空或超过 10,000 个计费字符");
        String format=request.optString("format","wav");if(!"wav".equals(format)&&!"pcm".equals(format))throw new Exception("TTS 格式仅支持 wav 或 pcm");
        String voice=request.optString("voice_id",config.optString("ttsVoiceId","stella"));if(!"stella".equals(voice)&&!"tide".equals(voice))throw new Exception("DeepSeek TTS 音色无效");
        JSONObject body=new JSONObject().put("text",text).put("voice_id",voice).put("format",format).put("filter_markdown",request.optBoolean("filter_markdown",true));
        byte[] payload=body.toString().getBytes(StandardCharsets.UTF_8);if(payload.length>64*1024)throw new Exception("TTS 请求体超过 64 KiB");
        URL url=new URL("https://api.deepseek.com/v1/tools/tts");HttpURLConnection c=(HttpURLConnection)url.openConnection();c.setConnectTimeout(15000);c.setReadTimeout(250000);c.setRequestProperty("Authorization","Bearer "+config.getString("key").trim());c.setRequestProperty("Accept","audio/wav");
        c.setDoOutput(true);c.setRequestMethod("POST");c.setRequestProperty("Content-Type","application/json");try(OutputStream out=c.getOutputStream()){out.write(payload);}
        byte[] audio=read(c);if(c.getResponseCode()/100!=2)throw new Exception("TTS API HTTP "+c.getResponseCode()+"："+new String(audio,StandardCharsets.UTF_8));
        if(audio.length>32*1024*1024)throw new Exception("TTS 音频过大");
        return new JSONObject().put("ok",true).put("format",format).put("mime","pcm".equals(format)?"audio/pcm":"audio/wav").put("base64",Base64.encodeToString(audio,Base64.NO_WRAP));
    }

    private static int billedCharacters(String text) {
        int total=0;
        for(int offset=0;offset<text.length();) {
            int codePoint=text.codePointAt(offset);
            total+=Character.UnicodeScript.of(codePoint)==Character.UnicodeScript.HAN?2:1;
            offset+=Character.charCount(codePoint);
            if(total>10000)return total;
        }
        return total;
    }

    private static JSONObject asr(Activity activity,JSONObject request) throws Exception {
        JSONObject config=config(activity);String encoded=request.optString("base64");if(encoded.isEmpty())throw new Exception("ASR 音频为空");byte[] audio=Base64.decode(encoded,Base64.DEFAULT);if(audio.length==0||audio.length>25*1024*1024)throw new Exception("ASR 音频大小无效");
        String name=request.optString("file_name","audio.wav");String mime=request.optString("mime","audio/wav");String boundary="----ShellSpeech"+UUID.randomUUID().toString().replace("-","");HttpURLConnection c=open(config,"asr");c.setDoOutput(true);c.setRequestMethod("POST");c.setRequestProperty("Content-Type","multipart/form-data; boundary="+boundary);
        try(OutputStream out=c.getOutputStream()){write(out,"--"+boundary+"\r\nContent-Disposition: form-data; name=\"file\"; filename=\""+name.replaceAll("[\\r\\n\\\"]","_")+"\"\r\nContent-Type: "+mime+"\r\n\r\n");out.write(audio);write(out,"\r\n--"+boundary+"--\r\n");}
        byte[] response=read(c);if(c.getResponseCode()/100!=2)throw new Exception("ASR API HTTP "+c.getResponseCode()+"："+new String(response,StandardCharsets.UTF_8));return new JSONObject(new String(response,StandardCharsets.UTF_8)).put("ok",true);
    }

    private static void write(OutputStream out,String value) throws Exception {out.write(value.getBytes(StandardCharsets.UTF_8));}
    private static byte[] read(HttpURLConnection c) throws Exception {InputStream input;try{input=c.getInputStream();}catch(Exception error){input=c.getErrorStream();}if(input==null)return new byte[0];try(InputStream in=input;ByteArrayOutputStream out=new ByteArrayOutputStream()){byte[] buffer=new byte[8192];int n;while((n=in.read(buffer))!=-1)out.write(buffer,0,n);return out.toByteArray();}}
    private static void reply(Object callback,String id,JSONObject result,String error){try{JSONObject value=new JSONObject().put("id",id).put("type",error==null?"end":"error");if(error==null)value.put("result",result.toString());else value.put("message",error);java.lang.reflect.Method method=callback.getClass().getMethod("postMessage",String.class);method.setAccessible(true);method.invoke(callback,value.toString());}catch(Exception ignored){}}
}
