package com.local.deepseekshell;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import org.json.JSONObject;

/** Text-only feedback transport, separate from account and model API clients. */
final class FeedbackApi {
    static final String ENDPOINT = "https://shell.nixer.top/dev/api/v1/feedback";
    static final int MAX_LENGTH = 1000;
    private final String endpoint;
    private long blockedUntil;

    static final class Failure extends Exception {
        final int status;
        final int retryAfter;
        Failure(int status, String message, int retryAfter) {
            super(message); this.status=status; this.retryAfter=retryAfter;
        }
    }

    FeedbackApi() { endpoint=ENDPOINT; }
    /** Only loopback may override the production endpoint for isolated HTTP tests. */
    FeedbackApi(String endpoint) throws Exception {
        URL url=new URL(endpoint);
        if (!"http".equals(url.getProtocol()) || !"127.0.0.1".equals(url.getHost())
                || url.getUserInfo()!=null || url.getRef()!=null) throw new IllegalArgumentException("无效的测试接口");
        this.endpoint=endpoint;
    }

    static String validate(String value) {
        String message=value==null?"":value.trim();
        if (message.isEmpty()) throw new IllegalArgumentException("请先写一句反馈");
        if (message.codePointCount(0,message.length())>MAX_LENGTH)
            throw new IllegalArgumentException("反馈最多 1000 个字，请简要描述问题");
        return message;
    }

    synchronized String submit(String value, String key) throws Exception {
        String message=validate(value);
        if (key==null || !key.matches("[A-Za-z0-9-]{16,64}")) throw new IllegalArgumentException("提交编号无效，请重新打开反馈");
        long wait=blockedUntil-System.currentTimeMillis();
        if(wait>0) throw new Failure(429,"反馈提交较频繁，请稍后再试",(int)((wait+999)/1000));
        HttpURLConnection connection=(HttpURLConnection)new URL(endpoint).openConnection();
        connection.setRequestMethod("POST"); connection.setInstanceFollowRedirects(false);
        connection.setConnectTimeout(12000); connection.setReadTimeout(20000); connection.setUseCaches(false);
        connection.setRequestProperty("Content-Type","application/json; charset=utf-8");
        connection.setRequestProperty("Accept","application/json");
        connection.setRequestProperty("Idempotency-Key",key);
        try {
            byte[] body=new JSONObject().put("message",message).toString().getBytes(StandardCharsets.UTF_8);
            connection.setDoOutput(true); connection.setFixedLengthStreamingMode(body.length);
            try(OutputStream output=connection.getOutputStream()) { output.write(body); }
            int status=connection.getResponseCode();
            int retry=MarketApi.parseRetryAfter(connection.getHeaderField("Retry-After"));
            if(status==429) { retry=Math.max(1,retry); blockedUntil=System.currentTimeMillis()+retry*1000L; }
            if(status>=300 && status<400) throw new Failure(status,"反馈接口地址发生变化，请更新应用",0);
            String raw;
            try(InputStream input=status>=400?connection.getErrorStream():connection.getInputStream()) {
                raw=read(input);
            }
            if(status==429) throw new Failure(status,"反馈提交较频繁，请稍后再试",retry);
            if(status==413 || status==422) throw new Failure(status,"反馈内容不符合要求，请控制在 1～1000 个字",0);
            if(status>=500) throw new Failure(status,"反馈服务暂时不可用，请稍后重试",retry);
            if(status<200 || status>=300) throw new Failure(status,"反馈未被接收（HTTP "+status+"），请稍后重试",retry);
            JSONObject envelope;
            try { envelope=new JSONObject(raw); }
            catch(Exception invalid) { throw new Failure(status,"未能确认提交结果，请稍后重试",0); }
            JSONObject data=envelope.optJSONObject("data");
            if(!envelope.optBoolean("ok") || data==null || !data.optBoolean("accepted"))
                throw new Failure(status,"未能确认提交结果，请稍后重试",0);
            String id=data.optString("id");
            if(!id.matches("[A-Za-z0-9_-]{1,80}")) throw new Failure(status,"未能确认提交结果，请稍后重试",0);
            return id;
        } finally { connection.disconnect(); }
    }

    private static String read(InputStream input) throws Exception {
        if(input==null)return "";
        ByteArrayOutputStream output=new ByteArrayOutputStream(); byte[] bytes=new byte[1024]; int n;
        while((n=input.read(bytes))!=-1) {
            if(output.size()+n>8192) throw new Failure(0,"反馈服务响应异常，请稍后重试",0);
            output.write(bytes,0,n);
        }
        return new String(output.toByteArray(),StandardCharsets.UTF_8);
    }
}
