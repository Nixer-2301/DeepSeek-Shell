package com.local.deepseekshell;

import android.app.Activity;
import android.graphics.Color;
import android.os.Bundle;
import android.content.Intent;
import android.net.Uri;
import android.widget.LinearLayout;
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
    private static final int MAX_IMPORT_MESSAGES = 100_000;
    private final ArrayList<JSONObject> sessions = new ArrayList<>();
    private boolean exportAsJson = true;
    private LinearLayout list;
    private JSONObject apiArchive = new JSONObject();
    private JSONObject officialArchive = new JSONObject();
    private boolean archivesLoaded;
    private String archiveError;
    private File pendingFile;
    private boolean pendingJson;
    private String pendingTitle;

    private int dp(int value) { return Math.round(value * getResources().getDisplayMetrics().density); }
    private TextView text(String value, int size, int color) {
        return MarketUi.text(this,value,size,color);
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
        root.addView(text("数据管理", 22, MarketUi.TEXT), new LinearLayout.LayoutParams(-1,dp(42)));
        TextView open = MarketUi.action(this,"选择档案导入",true);
        open.setOnClickListener(v -> chooseImportFile());
        root.addView(open);
        root.addView(text("支持 Shell 单会话／全部会话 JSON，以及 DeepSeek JSON／v3 ZIP。导入只追加记录，不覆盖已有内容。",13,MarketUi.MUTED), MarketUi.spaced(this,-2,10));
        TextView format = MarketUi.chip(this,"导出格式 · JSON",36);
        format.setOnClickListener(v -> {exportAsJson=!exportAsJson;format.setText(exportAsJson?"导出格式 · JSON":"导出格式 · TXT");});
        root.addView(format,MarketUi.spaced(this,-2,12));
        ScrollView scroll = new ScrollView(this); list = MarketUi.vertical(this);
        renderExportList();
        scroll.addView(list); root.addView(scroll,new LinearLayout.LayoutParams(-1,0,1)); setContentView(root);
        UiMotion.enterPage(this,root);
    }

    private void renderExportList() {
        list.removeAllViews();
        list.addView(text("导出本机记录。官网只包含本机恢复片段，不是完整云端历史。",13,MarketUi.MUTED),MarketUi.spaced(this,-2,12));
        TextView all = MarketUi.action(this,"导出全部会话",false); all.setContentDescription("导出全部聊天记录"); all.setEnabled(archivesLoaded); all.setOnClickListener(v -> prepareAndChoose(null)); list.addView(all,MarketUi.spaced(this,-2,8));
        if (!archivesLoaded) list.addView(text(archiveError,14,Color.rgb(104,110,120)),new LinearLayout.LayoutParams(-1,-2));
        else if (sessions.isEmpty()) list.addView(text("暂无可单独导出的会话；导出全部仍会保留本地记录（如有）。",14,Color.rgb(104,110,120)),new LinearLayout.LayoutParams(-1,dp(56)));
        for (JSONObject item : sessions) {
            final String id = item.optString("id");
            LinearLayout row = MarketUi.row(this,item.optString("title","未命名会话"),id.startsWith("official:")?"官网恢复片段":"API 会话",15);
            row.setContentDescription("导出会话："+item.optString("title","未命名会话"));
            row.setOnClickListener(v -> prepareAndChoose(id)); list.addView(row,MarketUi.spaced(this,-2,8));
        }
    }

    private void chooseImportFile() {
        Intent intent = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        intent.addCategory(Intent.CATEGORY_OPENABLE);
        intent.setType("*/*");
        intent.putExtra(Intent.EXTRA_TITLE, "选择聊天记录 JSON 或 ZIP");
        startActivityForResult(intent, OPEN_FILE);
    }

    private void loadArchives() {
        Activity owner = AboutContent.dataOwner();
        sessions.clear(); apiArchive=new JSONObject(); officialArchive=new JSONObject();
        archivesLoaded=false;
        archiveError="本机主数据尚未就绪，请返回后重试";
        if (owner == null) return;
        try {
            Object vault = field(owner,"vault"); Object rawScope=field(owner,"dataScope");
            if(vault==null||!(rawScope instanceof String)||((String)rawScope).isEmpty()) throw new IllegalStateException("主数据尚未就绪");
            String scope=(String)rawScope;
            String api = LegacyBackupMigration.readText(vault,"api-sessions-"+scope);
            String official = LegacyBackupMigration.readText(vault,"official-retention-"+OfficialAccounts.archiveScope(owner,scope));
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
            pendingJson = exportAsJson;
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
            previewImport(data.getData());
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

    private boolean importing;
    private void previewImport(Uri uri) {
        if (importing) return;
        importing=true;
        Thread worker=new Thread(() -> {
            try (InputStream source=getContentResolver().openInputStream(uri)) {
                if(source==null)throw new IllegalStateException("无法读取所选文件");
                java.io.BufferedInputStream input=new java.io.BufferedInputStream(source);
                input.mark(4);
                boolean zip=input.read()=='P'&&input.read()=='K'&&input.read()==3&&input.read()==4;
                input.reset();
                Object parsed=zip?DeepSeekHistoryImport.read(input):DeepSeekHistoryImport.json(readBytes(input));
                JSONObject legacy=parsed instanceof JSONObject&&((JSONObject)parsed).optInt("schema",-1)==1?(JSONObject)parsed:null;
                JSONArray rows=zip?(JSONArray)parsed:legacy==null?DeepSeekHistoryImport.fromJson(parsed):null;
                runOnUiThread(() -> {importing=false;if(!isFinishing()&&!isDestroyed())showImportPreview(rows,legacy);});
            } catch(Exception error) {
                runOnUiThread(() -> {importing=false;if(!isFinishing()&&!isDestroyed())toast("导入失败：无法读取有效的聊天档案");});
            }
        },"shell-chat-import");
        worker.start();
    }

    private byte[] readBytes(InputStream input) throws Exception {
        java.io.ByteArrayOutputStream bytes=new java.io.ByteArrayOutputStream();
        byte[] buffer=new byte[8192];int count,total=0;
        while((count=input.read(buffer))!=-1){total+=count;if(total>MAX_IMPORT_BYTES)throw new IllegalArgumentException("文件超过 64 MiB");bytes.write(buffer,0,count);}
        return bytes.toByteArray();
    }

    private void showImportPreview(JSONArray rows,JSONObject legacy) {
        Activity owner=AboutContent.dataOwner();
        if(owner==null||owner.isDestroyed()){toast("应用数据尚未就绪");return;}
        final String scope,connection;
        int shellApiCount=legacy==null?0:legacy.optJSONObject("conversations")==null?0:legacy.optJSONObject("conversations").length();
        int shellOfficialCount;
        try{shellOfficialCount=legacy==null?0:groupOfficialRecords(legacy.optJSONObject("official_records")).size();}
        catch(Exception error){toast(safeError(error));return;}
        if(legacy!=null&&shellApiCount+shellOfficialCount==0){toast("档案中没有可导入的会话");return;}
        try {scope=dataScope(owner);connection=rows!=null?activeConnection(owner):"";}
        catch(Exception error){toast(safeError(error));return;}
        LinearLayout body=MarketUi.vertical(this);
        int pad=dp(18);body.setPadding(pad,pad,pad,pad);
        body.addView(text(rows!=null?"识别为 DeepSeek 导出：追加 "+rows.length()+" 条会话到当前 API 连接。":
                "识别为 Shell 导出：追加 "+shellApiCount+" 条 API 会话和 "+shellOfficialCount+" 条官网会话。",14,MarketUi.MUTED));
        if(rows!=null)for(int i=0;i<Math.min(rows.length(),20);i++){
            JSONObject row=rows.optJSONObject(i);
            body.addView(MarketUi.row(this,row.optString("title","未命名会话"),row.optJSONArray("messages").length()+" 条消息",14),MarketUi.spaced(this,-2,6));
        }
        if(rows!=null&&rows.length()>20) body.addView(text("以及其他 "+(rows.length()-20)+" 条会话",13,MarketUi.MUTED));
        TextView confirm=MarketUi.action(this,"确认导入",true);
        body.addView(confirm,MarketUi.spaced(this,-2,14));
        android.app.Dialog dialog=ShellPage.show(this,"预览导入",body);
        confirm.setOnClickListener(view -> {
            confirm.setEnabled(false);
            android.webkit.ValueCallback<String> commit=busy -> {
                if(isFinishing()||!dialog.isShowing())return;
                try {
                    if(owner!=AboutContent.dataOwner()||!"false".equals(busy)||!scope.equals(dataScope(owner))
                            ||rows!=null&&!connection.equals(activeConnection(owner)))
                        throw new IllegalStateException("请先停止生成，并确认数据空间和 API 连接未切换");
                    if(rows==null)importShellArchive(owner,scope,connection,legacy);
                    else mergeApiRows(owner,scope,connection,rows);
                    boolean api=Boolean.TRUE.equals(field(owner,"api"));
                    if(api||rows==null)owner.getClass().getMethod("k4",boolean.class).invoke(owner,api);
                    dialog.dismiss();loadArchives();renderExportList();toast("聊天记录已导入");
                } catch(Exception error){confirm.setEnabled(true);toast(safeError(error));}
            };
            try{owner.getClass().getMethod("B1",android.webkit.ValueCallback.class).invoke(owner,commit);}
            catch(Exception error){confirm.setEnabled(true);toast("暂时无法检查发送状态");}
        });
    }

    private String activeConnection(Activity owner) throws Exception {
        JSONObject config=(JSONObject)field(owner,"config");
        for(String key:new String[]{"endpoint","key","model"})
            if(config.optString(key).trim().isEmpty())throw new IllegalStateException("请先配置可用的 API 连接");
        return (String)owner.getClass().getMethod("L1").invoke(owner);
    }

    private void mergeApiRows(Activity owner,String scope,String connection,JSONArray rows) throws Exception {
        String key="api-sessions-"+scope;
        JSONObject archive=readArchive(owner,key,"sessions");
        JSONObject target=archive.getJSONObject("sessions");
        long counter=Math.max(0,archive.optLong("counter",0));
        for(int i=0;i<rows.length();i++){
            JSONObject row=rows.getJSONObject(i);
            JSONArray messages=row.getJSONArray("messages");
            for(int j=0;j<messages.length();j++)counter=Math.max(counter,messages.getJSONObject(j).getLong("message_id"));
            String id="shell-import-"+java.util.UUID.randomUUID();
            target.put(id,new JSONObject(row.toString()).put("id",id).put("connection",connection));
        }
        if(counter>=9007199254740000L)throw new IllegalArgumentException("档案消息编号超出可用范围");
        archive.put("counter",counter);
        LegacyBackupMigration.writeText(field(owner,"vault"),key,archive.toString());
    }

    private void toast(String value){Toast.makeText(this,value,Toast.LENGTH_LONG).show();}

    private LinkedHashMap<String,JSONObject> groupOfficialRecords(JSONObject records) throws Exception {
        LinkedHashMap<String,JSONObject> grouped=new LinkedHashMap<>();
        if(records==null)return grouped;
        for(Iterator<String> it=records.keys();it.hasNext();) {
            String recordKey=it.next();JSONObject record=records.optJSONObject(recordKey);
            if(recordKey==null||recordKey.isEmpty()||record==null)throw new IllegalArgumentException("官网会话记录格式无效");
            String id=officialSessionId(recordKey);
            JSONObject session=grouped.get(id);if(session==null){session=new JSONObject();grouped.put(id,session);}
            session.put(recordKey,record);
        }
        return grouped;
    }

    private void importShellArchive(Activity owner,String scope,String connection,JSONObject source) throws Exception {
        if(source==null||source.optInt("schema",-1)!=1)throw new IllegalArgumentException("不支持的 Shell 档案格式");
        JSONObject conversations=source.optJSONObject("conversations"),records=source.optJSONObject("official_records");
        if(source.has("conversations")&&conversations==null||source.has("official_records")&&records==null)
            throw new IllegalArgumentException("Shell 档案结构无效");
        LinkedHashMap<String,JSONObject> official=groupOfficialRecords(records);
        int apiCount=conversations==null?0:conversations.length();
        if(apiCount+official.size()==0||apiCount+official.size()>2000)throw new IllegalArgumentException("档案会话数量无效（最多 2000 条）");

        String apiKey="api-sessions-"+scope,officialKey="official-retention-"+OfficialAccounts.archiveScope(owner,scope);
        JSONObject apiArchive=null,officialArchive=null;
        Object vault=field(owner,"vault");
        String oldApi=LegacyBackupMigration.readText(vault,apiKey),oldOfficial=LegacyBackupMigration.readText(vault,officialKey);
        if(oldApi==null)oldApi=new JSONObject().put("schema",1).put("sessions",new JSONObject()).toString();
        if(oldOfficial==null)oldOfficial=new JSONObject().put("schema",1).put("records",new JSONObject()).toString();
        if(apiCount>0) {
            apiArchive=readArchive(owner,apiKey,"sessions");JSONObject target=apiArchive.getJSONObject("sessions");
            long counter=Math.max(0,apiArchive.optLong("counter",0));
            for(Iterator<String> it=conversations.keys();it.hasNext();) {
                JSONObject row=sanitize(conversations.optJSONObject(it.next()));JSONArray messages=row.optJSONArray("messages");
                if(messages==null||messages.length()==0||messages.length()>MAX_IMPORT_MESSAGES)throw new IllegalArgumentException("API 会话消息数无效");
                if(row.optString("connection","").isEmpty())throw new IllegalArgumentException("API 会话缺少连接信息");
                java.util.HashSet<String> ids=new java.util.HashSet<>();
                for(int i=0;i<messages.length();i++) {
                    JSONObject message=messages.optJSONObject(i);
                    if(message==null||message.isNull("message_id")||message.isNull("role"))throw new IllegalArgumentException("API 会话消息格式无效");
                    String id=String.valueOf(message.opt("message_id"));if(!ids.add(id))throw new IllegalArgumentException("API 会话包含重复消息编号");
                    counter=Math.max(counter,message.optLong("message_id",0));
                }
                for(int i=0;i<messages.length();i++){JSONObject message=messages.getJSONObject(i);if(!message.isNull("parent_id")&&!ids.contains(String.valueOf(message.opt("parent_id"))))throw new IllegalArgumentException("API 会话消息关系不完整");}
                String id="shell-import-"+java.util.UUID.randomUUID();row.put("id",id);
                if(row.optString("title","").isEmpty())row.put("title","导入的聊天记录");target.put(id,row);
            }
            if(counter>=9007199254740000L)throw new IllegalArgumentException("档案消息编号超出可用范围");
            apiArchive.put("counter",counter);
        }
        if(!official.isEmpty()) {
            officialArchive=readArchive(owner,officialKey,"records");JSONObject target=officialArchive.getJSONObject("records");
            for(Map.Entry<String,JSONObject> item:official.entrySet())for(Iterator<String> it=item.getValue().keys();it.hasNext();) {
                String recordKey=it.next();if(!belongsToOfficialSession(recordKey,item.getKey()))throw new IllegalArgumentException("官网会话记录编号不一致");
                if(target.has(recordKey))throw new IllegalArgumentException("本机已存在官网会话记录，未覆盖任何数据");
                target.put(recordKey,sanitize(item.getValue().optJSONObject(recordKey)));
            }
        }
        try {
            if(apiArchive!=null)LegacyBackupMigration.writeText(vault,apiKey,apiArchive.toString());
            if(officialArchive!=null)LegacyBackupMigration.writeText(vault,officialKey,officialArchive.toString());
        } catch(Exception error) {
            try {if(apiArchive!=null)LegacyBackupMigration.writeText(vault,apiKey,oldApi);if(officialArchive!=null)LegacyBackupMigration.writeText(vault,officialKey,oldOfficial);} catch(Exception ignored) {}
            throw error;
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
        if(messages.length()>MAX_IMPORT_MESSAGES)throw new IllegalArgumentException("单条会话消息数超过 "+MAX_IMPORT_MESSAGES+" 条");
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
        long counter=Math.max(0,current.optLong("counter",0));
        for(int i=0;i<messages.length();i++)counter=Math.max(counter,messages.getJSONObject(i).optLong("message_id",0));
        if(counter>=9007199254740000L)throw new IllegalArgumentException("档案消息编号超出可用范围");
        current.put("counter",counter);
        currentSessions.put(importedId,source);
        LegacyBackupMigration.writeText(field(owner,"vault"),key,current.toString());
    }

    private void importOfficialConversation(JSONObject incoming,String conversationId) throws Exception {
        Activity owner=AboutContent.dataOwner();
        if(owner==null)throw new IllegalStateException("应用数据尚未就绪");
        String scope=dataScope(owner),key="official-retention-"+OfficialAccounts.archiveScope(owner,scope);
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
