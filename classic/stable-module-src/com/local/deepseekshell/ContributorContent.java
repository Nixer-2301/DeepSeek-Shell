package com.local.deepseekshell;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.ByteBuffer;
import java.nio.charset.StandardCharsets;
import org.json.JSONArray;
import org.json.JSONObject;
import org.json.JSONTokener;

/** The acknowledgement list is public and fetched independently of chat and account services. */
final class ContributorContent {
    static final String ASSET="about/donors.json";
    private static final String URL="https://shell.nixer.top/donors.json";
    private static final String INTRO="感谢每一位支持 DeepSeek Shell 的用户。";
    private static final int MAX_BYTES=64*1024;
    private ContributorContent() {}

    static LinearLayout view(Activity activity){
        LinearLayout root=MarketUi.vertical(activity);int pad=MarketUi.dp(activity,20);
        root.setPadding(pad,pad,pad,pad);
        root.addView(MarketUi.text(activity,INTRO,14,MarketUi.TEXT),new LinearLayout.LayoutParams(-1,-2));
        render(activity,root,saved(activity));
        return root;
    }
    static void refresh(Activity activity,LinearLayout root){
        new Thread(()->{
            JSONArray rows;
            try { rows=refreshList(activity.getApplicationContext(),new URL(URL)); }
            catch(Exception ignored) { rows=null; }
            JSONArray result=rows;
            activity.runOnUiThread(()->{
                if(!root.isAttachedToWindow()||activity.isFinishing()||activity.isDestroyed())return;
                if(result!=null)render(activity,root,result);
                else ((TextView)root.getChildAt(0)).setText(INTRO+"\n暂未能更新，显示上次可用的名单。");
            });
        },"shell-donor-list").start();
    }
    static JSONArray saved(Context context){
        try { return parse(cache(context).getString("list","")); }
        catch(Exception ignored) {}
        try(InputStream input=context.getAssets().open(ASSET)){ return parse(read(input)); }
        catch(Exception ignored) { return new JSONArray(); }
    }
    // Serialize refreshes so closing and reopening the dialog cannot reorder cache writes.
    static synchronized JSONArray refreshList(Context context,URL endpoint) throws Exception {
        HttpURLConnection connection=(HttpURLConnection)endpoint.openConnection();
        connection.setInstanceFollowRedirects(false);
        connection.setConnectTimeout(5000);
        connection.setReadTimeout(5000);
        connection.setUseCaches(false);
        connection.setRequestProperty("Cache-Control","no-cache");
        connection.setRequestProperty("Accept","application/json");
        try {
            if(connection.getResponseCode()!=200)throw new IOException("Donor list unavailable");
            try(InputStream input=connection.getInputStream()){
                JSONArray rows=parse(read(input));
                cache(context).edit().putString("list",rows.toString()).apply();
                return rows;
            }
        } finally { connection.disconnect(); }
    }
    private static SharedPreferences cache(Context context){
        return context.getSharedPreferences("shell_donor_list",Context.MODE_PRIVATE);
    }
    private static String read(InputStream input) throws IOException {
        ByteArrayOutputStream output=new ByteArrayOutputStream();
        byte[] bytes=new byte[4096];int n;
        while((n=input.read(bytes))!=-1){
            if(output.size()+n>MAX_BYTES)throw new IOException("Donor list too large");
            output.write(bytes,0,n);
        }
        return StandardCharsets.UTF_8.newDecoder().decode(ByteBuffer.wrap(output.toByteArray())).toString();
    }
    private static JSONArray parse(String text) throws Exception {
        JSONTokener parser=new JSONTokener(text);
        Object value=parser.nextValue();
        if(!(value instanceof JSONArray)||parser.nextClean()!=0)throw new IOException("Expected a donor list");
        JSONArray input=(JSONArray)value,rows=new JSONArray();
        if(input.length()>500)throw new IOException("Too many donor rows");
        for(int i=0;i<input.length();i++){
            JSONObject row=input.getJSONObject(i);
            rows.put(new JSONObject().put("name",label(row,"name",160)).put("contribution",label(row,"contribution",240)));
        }
        return rows;
    }
    private static String label(JSONObject row,String key,int max) throws Exception {
        Object value=row.get(key);
        if(!(value instanceof String))throw new IOException("Expected donor text");
        String text=((String)value).trim();
        if(text.isEmpty()||text.length()>max||text.indexOf('\n')>=0||text.indexOf('\r')>=0)
            throw new IOException("Invalid donor text");
        return text;
    }
    private static void render(Activity activity,LinearLayout root,JSONArray rows){
        root.removeViews(1,root.getChildCount()-1);
        for(int i=0;i<rows.length();i++){
            JSONObject row=rows.optJSONObject(i);
            entry(activity,root,row.optString("name"),row.optString("contribution"));
        }
    }
    private static void entry(Activity activity,LinearLayout root,String name,String contribution){
        TextView title=MarketUi.text(activity,name,16,MarketUi.TEXT);title.setTypeface(null,android.graphics.Typeface.BOLD);
        LinearLayout.LayoutParams titleParams=new LinearLayout.LayoutParams(-1,-2);titleParams.topMargin=MarketUi.dp(activity,22);root.addView(title,titleParams);
        TextView detail=MarketUi.text(activity,contribution,13,MarketUi.MUTED);
        LinearLayout.LayoutParams detailParams=new LinearLayout.LayoutParams(-1,-2);detailParams.topMargin=MarketUi.dp(activity,5);root.addView(detail,detailParams);
    }
}
