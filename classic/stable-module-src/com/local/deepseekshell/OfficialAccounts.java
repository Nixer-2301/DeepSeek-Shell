package com.local.deepseekshell;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.view.Gravity;
import android.view.inputmethod.EditorInfo;
import android.webkit.ValueCallback;
import android.webkit.WebView;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.lang.reflect.Field;
import java.util.UUID;
import org.json.JSONArray;
import org.json.JSONObject;

/** Local descriptors for Gecko partitions. No website login credentials leave Gecko. */
public final class OfficialAccounts {
    private static final String PRIMARY = "primary";
    private static final String PARTITION = "_shellOfficialPartition";
    private static final int LIMIT = 8;
    private OfficialAccounts() {}

    private static SharedPreferences store(Context context,String scope) {
        return context.getSharedPreferences("shell_official_profiles_"+scope, Context.MODE_PRIVATE);
    }

    private static JSONArray slots(SharedPreferences prefs) throws Exception {
        return new JSONArray(prefs.getString("slots","[]"));
    }

    private static String selected(SharedPreferences prefs) {
        String id=prefs.getString("active",PRIMARY);
        return valid(id)?id:PRIMARY;
    }

    private static boolean valid(String id) {
        return id!=null&&(PRIMARY.equals(id)||id.matches("[a-f0-9]{32}"));
    }

    static String partition(String base,String id,boolean api) {
        return api||!valid(id)||PRIMARY.equals(id)?base:base+"-official-"+id;
    }

    public static String browserScope(Context context,String base,boolean api) {
        return api?base:partition(base,selected(store(context,base)),false);
    }

    static String archiveScope(Activity owner,String base) {
        try {return field(owner,"embedded")==null?base:browserScope(owner,base,false);}
        catch(Exception ignored){return base;}
    }

    public static void tagArchive(Activity owner,JSONObject request,boolean api) throws Exception {
        String action=request.optString("action");
        if(!"load".equals(action)&&!"save".equals(action))return;
        // Never trust a partition identifier supplied by the page.
        request.put(PARTITION,!api&&field(owner,"embedded")!=null
                ?selected(store(owner,(String)field(owner,"dataScope"))):PRIMARY);
    }

    public static String archivePartition(String base,JSONObject taggedRequest) {
        return partition(base,taggedRequest==null?PRIMARY:taggedRequest.optString(PARTITION,PRIMARY),false);
    }

    static boolean observe(Activity owner,JSONObject request) {
        if(!"official-account-observation".equals(request.optString("action")))return false;
        try {
            if(Boolean.TRUE.equals(field(owner,"api"))||field(owner,"embedded")==null)return true;
            String kind=request.optString("kind");
            if(!"quota".equals(kind)&&!"quota-cleared".equals(kind))return true;
            SharedPreferences prefs=store(owner,(String)field(owner,"dataScope"));
            String key="quota."+selected(prefs);
            if("quota".equals(kind))prefs.edit().putLong(key,System.currentTimeMillis()).apply();
            else if(prefs.contains(key))prefs.edit().remove(key).apply();
        } catch(Exception ignored){}
        return true;
    }

    static void show(Activity owner) {
        final SharedPreferences prefs;
        try{prefs=store(owner,(String)field(owner,"dataScope"));}
        catch(Exception error){android.widget.Toast.makeText(owner,"官网账号尚未就绪",android.widget.Toast.LENGTH_SHORT).show();return;}
        LinearLayout content=MarketUi.vertical(owner);
        int pad=MarketUi.dp(owner,18);content.setPadding(pad,pad,pad,pad);
        Dialog dialog=ShellPage.show(owner,"接管设置",content);
        render(owner,prefs,dialog,content,null,true);
    }

    private static void render(Activity owner,SharedPreferences prefs,Dialog dialog,LinearLayout content,String warning,boolean autoProbe) {
        content.removeAllViews();
        content.addView(MarketUi.text(owner,"API 接管",16,MarketUi.TEXT));
        content.addView(ChatFeatures.toggle(owner,"官网额度用尽时提示接管",ChatFeatures.QUOTA,()->refreshTakeover(owner)),MarketUi.spaced(owner,-2,8));
        content.addView(ChatFeatures.toggle(owner,"官网新对话直接走 API",ChatFeatures.NEW_CHATS,()->refreshTakeover(owner)),MarketUi.spaced(owner,-2,8));
        content.addView(MarketUi.text(owner,"新对话会使用当前配置的 API，在原聊天页显示并保存。",14,MarketUi.MUTED),MarketUi.spaced(owner,-2,8));
        currentTakeover(owner,dialog,content);
        content.addView(MarketUi.text(owner,"官网账号",16,MarketUi.TEXT),MarketUi.spaced(owner,-2,20));
        content.addView(MarketUi.text(owner,"每个账号独立登录，只在你选择时切换。切换不会发送消息、附件或同步其他账号的历史。",14,MarketUi.MUTED));
        TextView notice=MarketUi.text(owner,warning==null?"":warning,14,MarketUi.ACCENT);
        content.addView(notice,MarketUi.spaced(owner,-2,8));
        try {
            boolean gecko=Boolean.TRUE.equals(owner.getClass().getMethod("i4").invoke(owner));
            boolean api=Boolean.TRUE.equals(field(owner,"api"));
            if(!gecko)notice.setText("账号切换需要 Gecko 内核。请先在「API 与内核」中启用 Gecko。");
            String current=selected(prefs);
            JSONArray rows=slots(prefs);
            for(int i=-1;i<rows.length();i++){
                JSONObject row=i<0?null:rows.optJSONObject(i);
                String id=row==null?PRIMARY:row.optString("id");
                if(!valid(id)||(row!=null&&PRIMARY.equals(id)))continue;
                String label=row==null?"原有官网账号":row.optString("label","官网账号");
                boolean activeNow=!api&&id.equals(current);
                String description=(activeNow?"正在使用 · ":"")+status(prefs,id);
                LinearLayout card=MarketUi.row(owner,label,description,15);
                card.setContentDescription(label+"，"+description);
                if(gecko&&!activeNow)card.setOnClickListener(v->switchTo(owner,prefs,dialog,notice,id,null));
                if(row==null)content.addView(card,MarketUi.spaced(owner,-2,8));
                else{
                    LinearLayout item=new LinearLayout(owner);item.setGravity(Gravity.CENTER_VERTICAL);
                    item.addView(card,new LinearLayout.LayoutParams(0,-2,1));
                    TextView remove=MarketUi.action(owner,"删除",false);
                    remove.setContentDescription("删除 "+label);
                    LinearLayout.LayoutParams button=new LinearLayout.LayoutParams(-2,-2);
                    button.setMarginStart(MarketUi.dp(owner,8));item.addView(remove,button);
                    remove.setOnClickListener(v->confirmRemoval(owner,prefs,dialog,content,notice,id,label));
                    content.addView(item,MarketUi.spaced(owner,-2,8));
                }
            }
            if(gecko&&!api){
                TextView probe=MarketUi.action(owner,"检查当前账号状态",false);
                content.addView(probe,MarketUi.spaced(owner,-2,12));
                probe.setOnClickListener(v->{
                    probe.setEnabled(false);
                    notice.setText("正在通过官网检查，不会发送消息…");
                    try {
                        final long epoch=(long)field(owner,"epoch");
                        ValueCallback<String> callback=raw->owner.runOnUiThread(()->{
                            if(!dialog.isShowing()||!current.equals(selected(prefs)))return;
                            try{
                                if(epoch!=(long)field(owner,"epoch"))return;
                                String value=probeStatus(raw);
                                if(!"unknown".equals(value)){
                                    SharedPreferences.Editor edit=prefs.edit().putString("status."+current,value);
                                    if("sign-in".equals(value))edit.remove("quota."+current);
                                    edit.apply();
                                }
                                render(owner,prefs,dialog,content,"unknown".equals(value)?"未能确认账号状态，请等官网加载完成后再检查。":null,false);
                            }catch(Exception ignored){probe.setEnabled(true);}
                        });
                        owner.getClass().getMethod("probeOnboardingGeckoLogin",ValueCallback.class).invoke(owner,callback);
                    }catch(Exception error){probe.setEnabled(true);notice.setText("暂时无法检查账号状态");}
                });
                if(autoProbe)probe.post(()->{if(dialog.isShowing()&&probe.isEnabled())probe.performClick();});
            }
            if(gecko&&rows.length()+1<LIMIT){
                EditText label=new EditText(owner);label.setSingleLine(true);label.setTextSize(14);
                int pad=MarketUi.dp(owner,14);
                label.setPadding(pad,0,pad,0);label.setMinHeight(MarketUi.dp(owner,48));
                label.setBackground(MarketUi.shape(owner,MarketUi.SURFACE,14));
                label.setTextColor(MarketUi.TEXT);label.setHintTextColor(MarketUi.MUTED);
                label.setHint("账号备注（例如：工作）");label.setImeOptions(EditorInfo.IME_ACTION_DONE);
                label.setFilters(new android.text.InputFilter[]{new android.text.InputFilter.LengthFilter(32)});
                content.addView(label,MarketUi.spaced(owner,-2,16));
                TextView add=MarketUi.action(owner,"添加账号并打开官网登录",true);
                content.addView(add,MarketUi.spaced(owner,-2,8));
                add.setOnClickListener(v->{
                    String name=label.getText().toString().trim();
                    if(name.isEmpty())name="官网账号 "+(rows.length()+2);
                    switchTo(owner,prefs,dialog,notice,UUID.randomUUID().toString().replace("-",""),name);
                });
            }
        } catch(Exception error){notice.setText("账号列表暂不可用，未修改任何登录状态。");}
    }

    private static void currentTakeover(Activity owner,Dialog dialog,LinearLayout content) {
        TextView current=MarketUi.action(owner,"当前对话 · 正在读取",false);
        current.setEnabled(false);content.addView(current,MarketUi.spaced(owner,-2,8));
        try {
            takeoverControl(owner,new JSONObject(),raw->owner.runOnUiThread(()->{
                if(!dialog.isShowing()||current.getParent()!=content)return;
                try {
                    JSONObject state=new JSONObject(raw);
                    String key=state.getString("key");
                    boolean active=state.optBoolean("active");
                    boolean canReturn=state.optBoolean("canReturn");
                    boolean needsApproval=state.optBoolean("needsApproval");
                    current.setText(active?(canReturn?"当前对话 · 回到官网":needsApproval?"重新启用 API 接管":"当前对话 · 已接管，等待官网额度恢复"):"接管当前对话");
                    current.setEnabled(!active||canReturn||needsApproval);
                    TextView reauthorize=current;
                    if(needsApproval&&canReturn){
                        reauthorize=MarketUi.action(owner,"重新启用 API 接管",false);
                        content.addView(reauthorize,content.indexOfChild(current)+1,MarketUi.spaced(owner,-2,8));
                    }
                    if(!active||needsApproval)reauthorize.setOnClickListener(v->{
                        try {
                            applyTakeoverAction(owner,dialog,key,true);
                        } catch(Exception error){((TextView)v).setText("接管不可用，请检查已配置的 API");}
                    });
                    if(active&&canReturn)current.setOnClickListener(v->{
                        try{applyTakeoverAction(owner,dialog,key,false);}
                        catch(Exception error){current.setText("暂时无法回到官网，请重试");}
                    });
                }catch(Exception error){current.setText("打开官网聊天页后可管理当前对话");}
            }));
        }catch(Exception error){current.setText("打开官网聊天页后可管理当前对话");}
    }

    private static void applyTakeoverAction(Activity owner,Dialog dialog,String key,boolean activate) throws Exception {
        JSONObject action=new JSONObject().put("key",key).put("action",activate?"activate":"restore");
        if(activate)action.put("approval",ContinuationConsent.activate(owner,key));
        dialog.dismiss();
        takeoverControl(owner,action,result->{
            if(!"true".equals(result))owner.runOnUiThread(()->android.widget.Toast.makeText(owner,"当前对话已变化，请重新打开接管设置",android.widget.Toast.LENGTH_SHORT).show());
        });
    }

    private static void takeoverControl(Activity owner,JSONObject input,ValueCallback<String> callback) throws Exception {
        Object gecko=field(owner,"embedded");
        if(gecko!=null){
            gecko.getClass().getMethod("O",String.class,JSONObject.class,ValueCallback.class)
                .invoke(gecko,"takeover-settings",input,callback);
            return;
        }
        Object web=field(owner,"web");
        if(web instanceof WebView)((WebView)web).evaluateJavascript("window.__shellOfficialTakeoverSettings?.("+input+")??null",callback);
        else callback.onReceiveValue("null");
    }

    private static void refreshTakeover(Activity owner) {
        try{takeoverControl(owner,new JSONObject().put("refresh",true),result->{});}
        catch(Exception ignored){}
    }

    private static String status(SharedPreferences prefs,String id) {
        String state=prefs.getString("status."+id,"unknown");
        if("sign-in".equals(state))return "需要登录";
        if("restricted".equals(state))return "官网报告发言受限";
        long quota=prefs.getLong("quota."+id,0);
        if(quota>0)return "上次观察：额度用尽 · "+android.text.format.DateFormat.format("MM-dd HH:mm",quota);
        return "ready".equals(state)?"上次检查：已登录":"尚未确认登录状态";
    }

    static String probeStatus(String raw) {
        try{
            JSONObject state=new JSONObject(raw);
            if(state.optBoolean("muted")||OnboardingLoginEligibility.isMutedNotice(state.optString("notice")))return "restricted";
            if(state.optBoolean("authenticated"))return "ready";
            if("waiting".equals(state.optString("state")))return "sign-in";
        }catch(Exception ignored){}
        return "unknown";
    }

    static boolean removeSlot(SharedPreferences prefs,String id) throws Exception {
        if(!valid(id)||PRIMARY.equals(id))return false;
        JSONArray rows=slots(prefs);
        for(int i=0;i<rows.length();i++){
            JSONObject row=rows.optJSONObject(i);
            if(row==null||!id.equals(row.optString("id")))continue;
            rows.remove(i);
            SharedPreferences.Editor edit=prefs.edit().putString("slots",rows.toString())
                .remove("status."+id).remove("quota."+id);
            if(id.equals(selected(prefs)))edit.putString("active",PRIMARY);
            if(!edit.commit())throw new IllegalStateException("账号列表保存失败");
            return true;
        }
        return false;
    }

    private static void confirmRemoval(Activity owner,SharedPreferences prefs,Dialog dialog,LinearLayout content,
                                       TextView notice,String id,String label) {
        if(!dialog.isShowing()||Boolean.TRUE.equals(dialog.getWindow().getDecorView().getTag()))return;
        AlertDialog confirmation=new AlertDialog.Builder(owner).setTitle("删除官网账号")
            .setMessage("从本机账号列表移除「"+label+"」？正在使用时会停止当前回复并切回原有官网账号。")
            .setNegativeButton("取消",null).setPositiveButton("删除",(d,which)->{
                if(!dialog.isShowing()||Boolean.TRUE.equals(dialog.getWindow().getDecorView().getTag()))return;
                try{
                    boolean reload=id.equals(selected(prefs))&&!Boolean.TRUE.equals(field(owner,"api"))
                        &&field(owner,"embedded")!=null;
                    if(!removeSlot(prefs,id))return;
                    if(reload){
                        owner.getClass().getMethod("k4",boolean.class).invoke(owner,false);
                        dialog.dismiss();
                    }else render(owner,prefs,dialog,content,"已删除「"+label+"」",false);
                }catch(Exception error){
                    notice.setText("账号列表更新失败，请重试。");
                }
            }).show();
        MiuiStyle.applyDialog(confirmation);
    }

    private static void switchTo(Activity owner,SharedPreferences prefs,Dialog dialog,TextView notice,String id,String label) {
        if(!valid(id)||!dialog.isShowing()||Boolean.TRUE.equals(dialog.getWindow().getDecorView().getTag()))return;
        dialog.getWindow().getDecorView().setTag(Boolean.TRUE);
        try{
            final long epoch=(long)field(owner,"epoch");
            ValueCallback<String> callback=result->owner.runOnUiThread(()->{
                if(!dialog.isShowing()||owner.isFinishing()||owner.isDestroyed())return;
                try{
                    if(!"false".equals(result)||epoch!=(long)field(owner,"epoch")) {
                        notice.setText("请等待网页就绪，并先停止正在生成的回复。");return;
                    }
                    if(!Boolean.TRUE.equals(field(owner,"accountReady"))||!Boolean.TRUE.equals(owner.getClass().getMethod("i4").invoke(owner))){
                        notice.setText("主页面或 Gecko 内核尚未就绪，请重试。");return;
                    }
                    SharedPreferences.Editor edit=prefs.edit().putString("active",id);
                    if(label!=null){
                        JSONArray rows=slots(prefs);
                        if(rows.length()+1>=LIMIT)throw new IllegalStateException();
                        edit.putString("slots",rows.put(new JSONObject().put("id",id).put("label",label)).toString());
                    }
                    if(!edit.commit())throw new IllegalStateException();
                    owner.getClass().getMethod("k4",boolean.class).invoke(owner,false);
                    dialog.dismiss();
                }catch(Exception error){notice.setText("无法打开所选账号，请重试。");}
                finally{dialog.getWindow().getDecorView().setTag(null);}
            });
            owner.getClass().getMethod("B1",ValueCallback.class).invoke(owner,callback);
        }catch(Exception error){dialog.getWindow().getDecorView().setTag(null);notice.setText("无法检查当前会话是否正在生成");}
    }

    private static Object field(Activity owner,String name) throws Exception {
        Field field=owner.getClass().getDeclaredField(name);field.setAccessible(true);return field.get(owner);
    }
}
