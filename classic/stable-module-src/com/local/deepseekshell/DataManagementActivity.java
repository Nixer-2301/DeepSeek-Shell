package com.local.deepseekshell;

import android.app.Activity;
import android.graphics.Color;
import android.os.Bundle;
import android.content.Intent;
import android.net.Uri;
import android.view.Gravity;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.reflect.Field;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.Locale;
import java.util.Map;
import java.util.LinkedHashMap;
import java.util.Iterator;
import org.json.JSONArray;
import org.json.JSONObject;

/** Exports local conversation data without exporting connection credentials. */
public final class DataManagementActivity extends Activity {
    private static final int CREATE_FILE = 9217;
    private static final int OPEN_FILE = 9218;
    static final String EXTRA_IMPORT_SINGLE = "import_single_conversation";
    private static final int MAX_IMPORT_BYTES = 64 * 1024 * 1024;
    private final ArrayList<JSONObject> sessions = new ArrayList<>();
    private RadioGroup format;
    private JSONObject apiArchive = new JSONObject();
    private JSONObject officialArchive = new JSONObject();
    private boolean archivesLoaded;
    private String archiveError;
    private File pendingFile;
    private boolean pendingJson;
    private String pendingTitle;

    private int dp(int value) { return Math.round(value * getResources().getDisplayMetrics().density); }
    private TextView text(String value, int size, int color) {
        TextView view = new TextView(this); view.setText(value); view.setTextSize(size); view.setTextColor(color); return view;
    }
    private Button button(String value) {
        Button view = new Button(this); view.setText(value); view.setAllCaps(false); view.setTextSize(14); return view;
    }

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state); setTitle("数据管理");
        if (android.os.Build.VERSION.SDK_INT >= 21) { getWindow().setStatusBarColor(Color.rgb(245,246,248)); getWindow().setNavigationBarColor(Color.rgb(245,246,248)); }
        if (state != null) {
            String name=state.getString("export_pending_file");
            if(name!=null&&name.startsWith("chat-export-")&&name.equals(new File(name).getName())) {
                File restored=new File(getCacheDir(),name);
                if(restored.isFile()) pendingFile=restored;
            }
            pendingJson=state.getBoolean("export_pending_json",true);
            pendingTitle=state.getString("export_pending_title");
        }
        loadArchives();
        LinearLayout root = new LinearLayout(this); root.setOrientation(LinearLayout.VERTICAL); root.setPadding(dp(18),dp(14),dp(18),dp(18));
        root.addView(text("导出聊天记录", 22, Color.rgb(28,31,37)), new LinearLayout.LayoutParams(-1,dp(42)));
        root.addView(text("选择一个会话，或导出当前数据空间的全部本地会话（含不同 API 连接）。官网模式仅包含本机保存的恢复片段，并非完整云端记录。连接配置不会导出；聊天正文按原内容保留，请留意其中的敏感信息。", 13, Color.rgb(104,110,120)), new LinearLayout.LayoutParams(-1,-2));
        format = new RadioGroup(this); format.setOrientation(RadioGroup.HORIZONTAL); format.setPadding(0,dp(12),0,dp(8));
        RadioButton json = new RadioButton(this); json.setText("JSON"); json.setId(1); json.setChecked(true);
        RadioButton txt = new RadioButton(this); txt.setText("TXT"); txt.setId(2); format.addView(json,new RadioGroup.LayoutParams(0,dp(48),1)); format.addView(txt,new RadioGroup.LayoutParams(0,dp(48),1)); root.addView(format);
        ScrollView scroll = new ScrollView(this); LinearLayout list = new LinearLayout(this); list.setOrientation(LinearLayout.VERTICAL);
        Button all = button("导出全部会话"); all.setContentDescription("导出全部聊天记录"); all.setEnabled(archivesLoaded); all.setOnClickListener(v -> prepareAndChoose(null)); list.addView(all,new LinearLayout.LayoutParams(-1,dp(48)));
        if (!archivesLoaded) list.addView(text(archiveError,14,Color.rgb(104,110,120)),new LinearLayout.LayoutParams(-1,-2));
        else if (sessions.isEmpty()) list.addView(text("暂无可单独导出的会话；导出全部仍会保留本地记录（如有）。",14,Color.rgb(104,110,120)),new LinearLayout.LayoutParams(-1,dp(56)));
        for (JSONObject item : sessions) {
            final String id = item.optString("id"); Button row = button(item.optString("title","未命名会话")); row.setContentDescription("导出会话："+id); row.setGravity(Gravity.CENTER_VERTICAL|Gravity.START); row.setOnClickListener(v -> prepareAndChoose(id));
            LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(-1,dp(48)); p.topMargin=dp(8); list.addView(row,p);
        }
        scroll.addView(list); root.addView(scroll,new LinearLayout.LayoutParams(-1,0,1)); setContentView(root);
        UiMotion.enterPage(this,root);
        if (getIntent().getBooleanExtra(EXTRA_IMPORT_SINGLE, false)) chooseImportFile();
    }

    private void chooseImportFile() {
        Intent intent = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        intent.addCategory(Intent.CATEGORY_OPENABLE);
        intent.setType("application/json");
        intent.putExtra(Intent.EXTRA_TITLE, "选择单条聊天记录 JSON");
        startActivityForResult(intent, OPEN_FILE);
    }

    private void loadArchives() {
        Activity owner = AboutContent.dataOwner();
        archivesLoaded=false;
        archiveError="本机主数据尚未就绪，请返回后重试";
        if (owner == null) return;
        try {
            Object vault = field(owner,"vault"); Object rawScope=field(owner,"dataScope");
            if(vault==null||!(rawScope instanceof String)||((String)rawScope).isEmpty()) throw new IllegalStateException("主数据尚未就绪");
            String scope=(String)rawScope;
            String api = LegacyBackupMigration.readText(vault,"api-sessions-"+scope);
            String official = LegacyBackupMigration.readText(vault,"official-retention-"+scope);
            if (api != null && !api.trim().isEmpty()) apiArchive = new JSONObject(api);
            if (official != null && !official.trim().isEmpty()) officialArchive = new JSONObject(official);
            JSONObject rows = apiArchive.optJSONObject("sessions");
            if (rows != null) for (Iterator<String> it=rows.keys();it.hasNext();) { String id=it.next(); JSONObject row=rows.optJSONObject(id); if(row!=null){ JSONObject meta=new JSONObject(); meta.put("id",id); meta.put("title",row.optString("title","未命名会话")); sessions.add(meta); } }
            JSONObject records = officialArchive.optJSONObject("records");
            if (records != null) {
                // official-retention stores one record per message. The middle key
                // segment is the stable conversation id, so expose one export row
                // per conversation instead of one row per message.
                LinkedHashMap<String, Boolean> officialSessions = new LinkedHashMap<>();
                for (Iterator<String> it=records.keys();it.hasNext();) {
                    String recordKey=it.next();
                    JSONObject row=records.optJSONObject(recordKey);
                    if (row == null) continue;
                    String conversationId=officialSessionId(recordKey);
                    officialSessions.put(conversationId, Boolean.TRUE);
                }
                for (String conversationId : officialSessions.keySet()) {
                    JSONObject meta=new JSONObject();
                    meta.put("id","official:"+conversationId);
                    meta.put("title","官网会话 · "+conversationId);
                    sessions.add(meta);
                }
            }
            archivesLoaded=true;
        } catch (Exception ignored) {
            sessions.clear(); apiArchive=new JSONObject(); officialArchive=new JSONObject();
            archiveError="读取会话失败，已停止导出。请返回主页面后重试。";
        }
    }

    /**
     * official.js keys are scope|conversation-id|message-id. Keep malformed
     * legacy keys selectable by treating the full key as their conversation id.
     */
    static String officialSessionId(String recordKey) {
        if (recordKey == null || recordKey.isEmpty()) return "";
        String[] parts = recordKey.split("\\|", 3);
        return parts.length >= 2 && !parts[1].isEmpty() ? parts[1] : recordKey;
    }

    static boolean belongsToOfficialSession(String recordKey, String conversationId) {
        return conversationId != null && conversationId.equals(officialSessionId(recordKey));
    }

    private Object field(Activity owner,String name) throws Exception { Field f=owner.getClass().getDeclaredField(name); f.setAccessible(true); return f.get(owner); }
    private void prepareAndChoose(String sessionId) {
        if(!archivesLoaded) { Toast.makeText(this,archiveError,Toast.LENGTH_LONG).show(); return; }
        try {
            discardPending();
            pendingJson = format.getCheckedRadioButtonId() != 2;
            JSONObject out = new JSONObject(); out.put("schema",1); out.put("exported_at",new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ssXXX",Locale.US).format(new Date())); out.put("source","DeepSeek Shell");
            JSONObject rows = apiArchive.optJSONObject("sessions"), selected = new JSONObject();
            JSONObject official = officialArchive.optJSONObject("records"), officialSelected = new JSONObject();
            if (sessionId == null) {
                if (rows != null) for (Iterator<String> it=rows.keys();it.hasNext();) { String id=it.next(); selected.put(id,sanitize(rows.optJSONObject(id))); }
                if (official != null) for (Iterator<String> it=official.keys();it.hasNext();) { String id=it.next(); officialSelected.put(id,sanitize(official.optJSONObject(id))); }
            } else if (sessionId.startsWith("official:")) {
                String id=sessionId.substring("official:".length());
                if (official != null) {
                    for (Iterator<String> it=official.keys();it.hasNext();) {
                        String recordKey=it.next();
                        if (belongsToOfficialSession(recordKey,id)) {
                            officialSelected.put(recordKey,sanitize(official.optJSONObject(recordKey)));
                        }
                    }
                }
            } else if (rows != null && rows.has(sessionId)) selected.put(sessionId,sanitize(rows.optJSONObject(sessionId)));
            out.put("conversations",selected); out.put("official_records",officialSelected);
            String payload = pendingJson ? out.toString(2) : textExport(out); pendingTitle = sessionId==null?"deepseek-shell-conversations":"deepseek-shell-"+sessionId;
            pendingFile=File.createTempFile("chat-export-",".tmp",getCacheDir());
            try(OutputStream output=new FileOutputStream(pendingFile)){output.write(payload.getBytes(StandardCharsets.UTF_8));}
            Intent intent = new Intent(Intent.ACTION_CREATE_DOCUMENT); intent.addCategory(Intent.CATEGORY_OPENABLE); intent.setType(pendingJson?"application/json":"text/plain"); intent.putExtra(Intent.EXTRA_TITLE,pendingTitle+(pendingJson?".json":".txt")); startActivityForResult(intent,CREATE_FILE);
        } catch (Exception error) { discardPending(); Toast.makeText(this,"准备导出失败："+error.getMessage(),Toast.LENGTH_LONG).show(); }
    }

    private JSONObject sanitize(JSONObject input) throws Exception {
        if (input == null) return new JSONObject(); JSONObject out = new JSONObject();
        for (Iterator<String> it=input.keys();it.hasNext();) { String key=it.next(); if(key.toLowerCase(Locale.ROOT).matches(".*(apikey|api_key|authorization|cookie|password|secret|token|credential).*")) continue; Object value=input.opt(key); if(value instanceof JSONObject)value=sanitize((JSONObject)value); else if(value instanceof JSONArray)value=sanitize((JSONArray)value); out.put(key,value); }
        return out;
    }
    private JSONArray sanitize(JSONArray input) throws Exception { JSONArray out=new JSONArray(); if(input==null)return out; for(int i=0;i<input.length();i++){Object value=input.opt(i); if(value instanceof JSONObject)value=sanitize((JSONObject)value); else if(value instanceof JSONArray)value=sanitize((JSONArray)value); out.put(value);} return out; }
    private String textExport(JSONObject out) throws Exception {
        StringBuilder result=new StringBuilder(); JSONObject rows=out.optJSONObject("conversations");
        for(Iterator<String> it=rows.keys();it.hasNext();){String id=it.next(); JSONObject session=rows.optJSONObject(id); result.append("# ").append(session.optString("title",id)).append("\n\n"); JSONArray messages=session.optJSONArray("messages"); if(messages!=null)for(int i=0;i<messages.length();i++){JSONObject m=messages.optJSONObject(i);if(m==null)continue;result.append(role(m.optString("role"))).append("\n").append(messageContent(m)).append("\n\n");}}
        JSONObject official=out.optJSONObject("official_records");
        if(official != null && official.length()>0) {
            LinkedHashMap<String,StringBuilder> grouped=new LinkedHashMap<>();
            for(Iterator<String> it=official.keys();it.hasNext();) {
                String recordKey=it.next();
                String conversationId=officialSessionId(recordKey);
                StringBuilder section=grouped.get(conversationId);
                if(section==null) { section=new StringBuilder(); grouped.put(conversationId,section); }
                section.append("记录 ").append(recordKey).append("\n");
                JSONObject row=official.optJSONObject(recordKey);
                section.append(row == null ? "{}" : row.toString(2)).append("\n\n");
            }
            for(Map.Entry<String,StringBuilder> entry:grouped.entrySet()) {
                result.append("# 官网会话 · ").append(entry.getKey()).append("\n\n").append(entry.getValue());
            }
        }
        return result.toString();
    }
    private String role(String value){if("USER".equalsIgnoreCase(value)||"user".equalsIgnoreCase(value))return "我";if("ASSISTANT".equalsIgnoreCase(value)||"assistant".equalsIgnoreCase(value))return "助手";return value.isEmpty()?"消息":value;}
    private String messageContent(JSONObject message) {
        JSONArray fragments=message.optJSONArray("fragments");
        if(fragments==null)return content(message.opt("content"));
        StringBuilder text=new StringBuilder();
        for(int i=0;i<fragments.length();i++){
            JSONObject fragment=fragments.optJSONObject(i);if(fragment==null)continue;
            String value=content(fragment.opt("content"));if(value.isEmpty())continue;
            if(text.length()>0)text.append('\n');
            if("THINK".equals(fragment.optString("type")))text.append("思考：\n");
            text.append(value);
        }
        return text.toString();
    }
    private String content(Object value){if(value==null||value==JSONObject.NULL)return "";if(value instanceof String)return (String)value;if(value instanceof JSONArray)return value.toString();return String.valueOf(value);}

    @Override protected void onSaveInstanceState(Bundle state) {
        super.onSaveInstanceState(state);
        if(pendingFile!=null) { state.putString("export_pending_file",pendingFile.getName()); state.putBoolean("export_pending_json",pendingJson); state.putString("export_pending_title",pendingTitle); }
    }
    private void discardPending() { if(pendingFile!=null) pendingFile.delete(); pendingFile=null; pendingTitle=null; }
    @Override protected void onDestroy() { if(isFinishing()) discardPending(); super.onDestroy(); }
    @Override protected void onActivityResult(int requestCode,int resultCode,Intent data) {
        super.onActivityResult(requestCode,resultCode,data);
        if(requestCode==OPEN_FILE) {
            if(resultCode!=RESULT_OK||data==null||data.getData()==null)return;
            try {
                String payload=readImport(data.getData());
                importSingle(payload);
                Toast.makeText(this,"已导入单条聊天记录",Toast.LENGTH_SHORT).show();
            } catch(Exception error) {
                Toast.makeText(this,"导入失败："+safeError(error),Toast.LENGTH_LONG).show();
            }
            return;
        }
        if(requestCode!=CREATE_FILE)return;
        if(resultCode!=RESULT_OK||data==null||data.getData()==null){discardPending();return;}
        if(pendingFile==null||!pendingFile.isFile()){Toast.makeText(this,"待导出数据已失效，请重新选择会话",Toast.LENGTH_LONG).show();discardPending();return;}
        try(FileInputStream input=new FileInputStream(pendingFile);OutputStream out=getContentResolver().openOutputStream(data.getData())) {
            if(out==null)throw new IllegalStateException("无法写入目标文件");
            byte[] buffer=new byte[8192];int count;while((count=input.read(buffer))!=-1)out.write(buffer,0,count);
            Toast.makeText(this,"已导出聊天记录",Toast.LENGTH_SHORT).show();
        }catch(Exception error){Toast.makeText(this,"写入失败："+error.getMessage(),Toast.LENGTH_LONG).show();}
        finally{discardPending();}
    }

    private String readImport(Uri uri) throws Exception {
        try(InputStream input=getContentResolver().openInputStream(uri)) {
            if(input==null)throw new IllegalStateException("无法读取所选文件");
            java.io.ByteArrayOutputStream bytes=new java.io.ByteArrayOutputStream();
            byte[] buffer=new byte[8192];int count,total=0;
            while((count=input.read(buffer))!=-1){total+=count;if(total>MAX_IMPORT_BYTES)throw new IllegalArgumentException("文件超过 64 MiB");bytes.write(buffer,0,count);}
            return new String(bytes.toByteArray(),StandardCharsets.UTF_8);
        }
    }

    private void importSingle(String payload) throws Exception {
        JSONObject archive=new JSONObject(payload);
        if(archive.optInt("schema",-1)!=1)throw new IllegalArgumentException("不支持的记录格式");
        JSONObject conversations=archive.optJSONObject("conversations"), records=archive.optJSONObject("official_records");
        int apiCount=conversations==null?0:conversations.length();
        LinkedHashMap<String,Boolean> officialIds=new LinkedHashMap<>();
        if(records!=null)for(Iterator<String> it=records.keys();it.hasNext();)officialIds.put(officialSessionId(it.next()),Boolean.TRUE);
        if(apiCount==1&&officialIds.isEmpty()) { importApiConversation(conversations); return; }
        if(apiCount==0&&officialIds.size()==1&&records!=null&&records.length()>0) { importOfficialConversation(records,officialIds.keySet().iterator().next()); return; }
        throw new IllegalArgumentException("文件必须只包含一条会话记录（请选择 JSON，不支持 TXT 或全部会话文件）");
    }

    private void importApiConversation(JSONObject conversations) throws Exception {
        String sourceId=conversations.keys().next();
        JSONObject source=sanitize(conversations.optJSONObject(sourceId));
        JSONArray messages=source.optJSONArray("messages");
        String connection=source.optString("connection","");
        if(messages==null||messages.length()==0||connection.isEmpty())throw new IllegalArgumentException("会话内容不完整");
        if(messages.length()>10000)throw new IllegalArgumentException("单条会话消息数超过 10000 条");
        java.util.HashSet<String> messageIds=new java.util.HashSet<>();
        for(int i=0;i<messages.length();i++) {
            JSONObject message=messages.optJSONObject(i);
            if(message==null||message.isNull("message_id")||message.isNull("role"))throw new IllegalArgumentException("会话消息格式无效");
            String id=String.valueOf(message.opt("message_id"));
            if(!messageIds.add(id))throw new IllegalArgumentException("会话中存在重复消息编号");
        }
        for(int i=0;i<messages.length();i++) {
            JSONObject message=messages.getJSONObject(i);
            if(!message.isNull("parent_id")&&!messageIds.contains(String.valueOf(message.opt("parent_id"))))throw new IllegalArgumentException("会话消息关系不完整");
        }
        Activity owner=AboutContent.dataOwner();
        if(owner==null)throw new IllegalStateException("应用数据尚未就绪");
        String scope=dataScope(owner),key="api-sessions-"+scope;
        JSONObject current=readArchive(owner,key,"sessions");
        JSONObject currentSessions=current.getJSONObject("sessions");
        String importedId;
        do { importedId="shell-import-"+Long.toString(System.currentTimeMillis(),36)+"-"+Long.toString((long)(Math.random()*Long.MAX_VALUE),36); } while(currentSessions.has(importedId));
        source.put("id",importedId);
        if(source.optString("title","").isEmpty())source.put("title","导入的聊天记录");
        currentSessions.put(importedId,source);
        LegacyBackupMigration.writeText(field(owner,"vault"),key,current.toString());
    }

    private void importOfficialConversation(JSONObject incoming,String conversationId) throws Exception {
        Activity owner=AboutContent.dataOwner();
        if(owner==null)throw new IllegalStateException("应用数据尚未就绪");
        String scope=dataScope(owner),key="official-retention-"+scope;
        JSONObject current=readArchive(owner,key,"records");
        JSONObject currentRecords=current.getJSONObject("records"),clean=sanitize(incoming);
        for(Iterator<String> it=clean.keys();it.hasNext();) {
            String recordKey=it.next();
            if(!belongsToOfficialSession(recordKey,conversationId))throw new IllegalArgumentException("官网会话记录编号不一致");
            if(currentRecords.has(recordKey))throw new IllegalArgumentException("本机已存在该官网会话记录，未覆盖任何数据");
        }
        for(Iterator<String> it=clean.keys();it.hasNext();){String recordKey=it.next();currentRecords.put(recordKey,clean.opt(recordKey));}
        LegacyBackupMigration.writeText(field(owner,"vault"),key,current.toString());
    }

    private JSONObject readArchive(Activity owner,String key,String entries) throws Exception {
        Object vault=field(owner,"vault");String raw=LegacyBackupMigration.readText(vault,key);
        JSONObject current=raw==null||raw.trim().isEmpty()?new JSONObject():new JSONObject(raw);
        if(current.length()==0)current.put("schema",1);
        if(current.optInt("schema",-1)!=1)throw new IllegalStateException("本机记录格式不兼容，未写入数据");
        JSONObject values=current.optJSONObject(entries);
        if(values==null){if(current.has(entries))throw new IllegalStateException("本机记录结构无效，未写入数据");values=new JSONObject();current.put(entries,values);}
        return current;
    }

    private String dataScope(Activity owner) throws Exception {
        Object value=field(owner,"dataScope");
        if(!(value instanceof String)||((String)value).isEmpty())throw new IllegalStateException("应用数据空间尚未就绪");
        return (String)value;
    }

    private String safeError(Exception error) {
        String message=error.getMessage();
        return message==null||message.trim().isEmpty()?"文件无效或本机数据不可写":message;
    }
}
