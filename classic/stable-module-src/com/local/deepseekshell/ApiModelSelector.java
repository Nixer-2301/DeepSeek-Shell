package com.local.deepseekshell;

import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.PopupWindow;
import android.widget.ScrollView;
import android.widget.EditText;
import android.widget.TextView;
import android.widget.Toast;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import org.json.JSONArray;
import org.json.JSONObject;

/** Loads model ids from the configured HTTPS API without persisting or logging credentials. */
final class ApiModelSelector {
    private static final ExecutorService WORKER=Executors.newSingleThreadExecutor();
    private ApiModelSelector() {}

    static void add(android.app.Activity activity,LinearLayout parent,JSONObject config){
        LinearLayout box=new LinearLayout(activity);box.setGravity(Gravity.CENTER_VERTICAL);
        box.setPadding(MarketUi.dp(activity,14),0,MarketUi.dp(activity,12),0);
        GradientDrawable background=MarketUi.shape(activity,Color.WHITE,14);
        background.setStroke(MarketUi.dp(activity,1),MarketUi.BORDER);
        box.setBackground(background);box.setClickable(true);box.setFocusable(true);
        TextView value=MarketUi.text(activity,modelLabel(config),14,MarketUi.TEXT);value.setTypeface(null,Typeface.BOLD);
        value.setSingleLine(true);value.setEllipsize(android.text.TextUtils.TruncateAt.END);
        box.addView(value,new LinearLayout.LayoutParams(0,MarketUi.dp(activity,50),1));
        TextView arrow=MarketUi.text(activity,"⌄",20,MarketUi.MUTED);arrow.setGravity(Gravity.CENTER);
        box.addView(arrow,new LinearLayout.LayoutParams(MarketUi.dp(activity,28),MarketUi.dp(activity,50)));
        box.setContentDescription("选择 API 模型，当前 "+config.optString("model","未选择"));
        box.setOnClickListener(view->{
            if(!box.isEnabled())return;
            box.setEnabled(false);value.setText("正在读取模型列表…");
            String endpoint=config.optString("endpoint"),key=config.optString("key"),mode=config.optString("apiRequestMode","chat_completions");
            WORKER.execute(()->{
                List<String> ids;String error="";
                try{ids=fetch(endpoint,key,mode);}catch(Exception failure){ids=new ArrayList<>();error=message(failure);}
                List<String> result=ids;String detail=error;
                activity.runOnUiThread(()->{
                    box.setEnabled(true);value.setText(modelLabel(config));
                    if(!detail.isEmpty()){Toast.makeText(activity,detail,Toast.LENGTH_LONG).show();return;}
                    if(result.isEmpty()){Toast.makeText(activity,"接口没有返回可用模型",Toast.LENGTH_SHORT).show();return;}
                    showModels(activity,box,parent,config,result,value);
                });
            });
        });
        LinearLayout.LayoutParams params=new LinearLayout.LayoutParams(-1,MarketUi.dp(activity,50));
        params.topMargin=MarketUi.dp(activity,8);parent.addView(box,params);
    }

    private static String modelLabel(JSONObject config){String selected=config.optString("model","").trim();return selected.isEmpty()?"选择 API 模型":"模型 · "+selected;}

    private static void showModels(android.app.Activity activity,View anchor,LinearLayout parent,JSONObject config,List<String> models,TextView value){
        ScrollView scroll=new ScrollView(activity);LinearLayout list=MarketUi.vertical(activity);
        for(String model:models){
            TextView item=MarketUi.text(activity,model,14,MarketUi.TEXT);item.setSingleLine(true);item.setEllipsize(android.text.TextUtils.TruncateAt.END);
            item.setGravity(Gravity.CENTER_VERTICAL);item.setPadding(MarketUi.dp(activity,14),0,MarketUi.dp(activity,14),0);item.setMinHeight(MarketUi.dp(activity,48));item.setBackgroundResource(android.R.drawable.list_selector_background);
            list.addView(item,new LinearLayout.LayoutParams(-1,-2));
            item.setOnClickListener(clicked->{
                try{config.put("model",model);}catch(Exception ignored){}
                EditText field=findModelField(parent);if(field!=null)field.setText(model);
                value.setText(modelLabel(config));anchor.setContentDescription("选择 API 模型，当前 "+model);
                Object popup=anchor.getTag();if(popup instanceof PopupWindow)((PopupWindow)popup).dismiss();
            });
        }
        scroll.addView(list);PopupWindow popup=new PopupWindow(scroll,anchor.getWidth(),Math.min(activity.getResources().getDisplayMetrics().heightPixels/2,MarketUi.dp(activity,360)),true);
        popup.setBackgroundDrawable(MarketUi.shape(activity,Color.WHITE,14));popup.setElevation(MarketUi.dp(activity,8));popup.setOutsideTouchable(true);anchor.setTag(popup);popup.showAsDropDown(anchor,0,MarketUi.dp(activity,4));
    }

    static List<String> fetch(String endpoint,String key,String mode) throws Exception {
        URL url=ApiModelEndpoint.models(endpoint,mode);HttpURLConnection connection=(HttpURLConnection)url.openConnection();
        try{
            connection.setInstanceFollowRedirects(false);connection.setConnectTimeout(12000);connection.setReadTimeout(18000);
            connection.setRequestMethod("GET");connection.setUseCaches(false);connection.setRequestProperty("Accept","application/json");
            if(!key.isEmpty()){
                if("anthropic_messages".equals(mode)){connection.setRequestProperty("x-api-key",key);connection.setRequestProperty("anthropic-version","2023-06-01");}
                else connection.setRequestProperty("Authorization","Bearer "+key);
            }
            int status=connection.getResponseCode();if(status<200||status>=300)throw new java.io.IOException("模型接口返回 HTTP "+status);
            ByteArrayOutputStream output=new ByteArrayOutputStream();
            try(InputStream input=connection.getInputStream()){
                byte[] buffer=new byte[8192];int count;
                while((count=input.read(buffer))!=-1){if(output.size()+count>1024*1024)throw new java.io.IOException("模型列表响应过大");output.write(buffer,0,count);}
            }
            JSONObject body=new JSONObject(new String(output.toByteArray(),java.nio.charset.StandardCharsets.UTF_8));
            JSONArray values=body.optJSONArray("data");if(values==null)values=body.optJSONArray("models");
            LinkedHashSet<String> ids=new LinkedHashSet<>();
            if(values!=null)for(int i=0;i<values.length();i++){
                JSONObject item=values.optJSONObject(i);if(item==null)continue;
                String id=item.optString("id",item.optString("name","")).trim();
                if(!id.isEmpty()&&id.length()<=160&&!id.contains("\n")&&!id.contains("\r"))ids.add(id);
            }
            return new ArrayList<>(ids);
        }finally{connection.disconnect();}
    }

    static URL modelsUrl(String endpoint) throws Exception {
        return ApiModelEndpoint.models(endpoint);
    }

    private static EditText findModelField(View view){
        if(view instanceof EditText&&"API 模型".contentEquals(view.getContentDescription()))return (EditText)view;
        if(view instanceof ViewGroup){ViewGroup group=(ViewGroup)view;for(int i=0;i<group.getChildCount();i++){EditText found=findModelField(group.getChildAt(i));if(found!=null)return found;}}
        return null;
    }
    private static String message(Exception error){
        if(error instanceof IllegalArgumentException)return error.getMessage();
        if(error instanceof java.io.IOException&&error.getMessage()!=null&&error.getMessage().startsWith("模型接口返回 HTTP "))return error.getMessage();
        return "无法读取模型列表，请检查 API 地址、协议和网络";
    }
}
