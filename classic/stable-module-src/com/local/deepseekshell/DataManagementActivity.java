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
import java.util.HashSet;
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
    private static final int MAX_SHELL_SESSIONS = 2000;
    private static final int MAX_IMPORT_MESSAGES = 100_000;
    private final ArrayList<JSONObject> sessions = new ArrayList<>();
    private boolean exportAsJson = true;
    private LinearLayout list;
    // Serialize work across rotations. Only the UI thread owns the busy state and views.
    private static final java.util.concurrent.Executor IO=java.util.concurrent.Executors.newSingleThreadExecutor(
            task -> new Thread(task,"shell-chat-archive"));
    private static final java.util.regex.Pattern PRIVATE_FIELD=java.util.regex.Pattern.compile(
            "apikey|api_key|authorization|cookie|password|secret|token|credential",java.util.regex.Pattern.CASE_INSENSITIVE);
    private TextView open,progressText;
    private LinearLayout progress;
    private boolean working;
    private Activity archiveOwner;
    private String archiveScope,officialScope;
    private Object archiveVault;
    private JSONObject officialArchive = new JSONObject();
    private final LinkedHashMap<String,JSONObject> continuations=new LinkedHashMap<>();
    private boolean archivesLoaded;
    private int apiSessionCount;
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
        LinearLayout root = new LinearLayout(this); root.setOrientation(LinearLayout.VERTICAL); root.setPadding(dp(18),dp(14),dp(18),dp(18));
        root.addView(text("数据管理", 22, MarketUi.TEXT), new LinearLayout.LayoutParams(-1,dp(42)));
        open = MarketUi.action(this,"选择档案导入",true);
        open.setOnClickListener(v -> chooseImportFile());
        root.addView(open);
        root.addView(text("支持 Shell JSON、API 续聊档案和 DeepSeek JSON／v3 ZIP。只追加，不覆盖。TXT 仅供阅读。",13,MarketUi.MUTED), MarketUi.spaced(this,-2,10));
        TextView format = MarketUi.chip(this,"导出格式 · JSON",36);
        format.setOnClickListener(v -> {exportAsJson=!exportAsJson;format.setText(exportAsJson?"导出格式 · JSON":"导出格式 · TXT");});
        root.addView(format,MarketUi.spaced(this,-2,12));
        progress=MarketUi.vertical(this);progress.setOrientation(LinearLayout.HORIZONTAL);
        progress.setGravity(android.view.Gravity.CENTER_VERTICAL);
        progress.addView(new android.widget.ProgressBar(this),new LinearLayout.LayoutParams(dp(24),dp(24)));
        progressText=text("",14,MarketUi.MUTED);progressText.setPadding(dp(10),0,0,0);
        progress.addView(progressText);root.addView(progress,MarketUi.spaced(this,-2,10));
        ScrollView scroll = new ScrollView(this); list = MarketUi.vertical(this);
        scroll.addView(list); root.addView(scroll,new LinearLayout.LayoutParams(-1,0,1)); setContentView(root);
        UiMotion.enterPage(this,root);
        reloadArchives();
    }

    private boolean alive(){return !isFinishing()&&!isDestroyed();}
    boolean archiveBusy(){return working;}
    private void status(String label){
        working=label!=null;
        open.setEnabled(!working);progressText.setText(label);
        progress.setVisibility(working?android.view.View.VISIBLE:android.view.View.GONE);
    }
    private void reloadArchives(){
        list.removeAllViews();
        status("正在读取会话目录…");
        archiveOwner=AboutContent.dataOwner();
        IO.execute(() -> {
            loadArchives();
            runOnUiThread(() -> {
                if(!alive())return;
                if(archiveOwner!=AboutContent.dataOwner()){
                    archivesLoaded=false;sessions.clear();archiveError="数据空间已切换，请重新进入";
                }
                status(null);renderExportList();
            });
        });
    }

    private void renderExportList() {
        list.removeAllViews();
        list.addView(text("点会话可单独导出。官网仅含本机恢复片段，续聊仅含接管后的正文，不含附件文件。",13,MarketUi.MUTED),MarketUi.spaced(this,-2,12));
        TextView all = MarketUi.action(this,"导出全部会话",false); all.setContentDescription("导出全部聊天记录"); all.setEnabled(archivesLoaded); all.setOnClickListener(v -> prepareAndChoose(null)); list.addView(all,MarketUi.spaced(this,-2,8));
        if (!archivesLoaded) list.addView(text(archiveError,14,Color.rgb(104,110,120)),new LinearLayout.LayoutParams(-1,-2));
        else if (sessions.isEmpty()) list.addView(text("暂无可单独导出的会话；导出全部仍会保留本地记录（如有）。",14,Color.rgb(104,110,120)),new LinearLayout.LayoutParams(-1,dp(56)));
        renderBatch(0);
    }
    private void renderBatch(int start) {
        int end=Math.min(start+24,sessions.size());
        for(int i=start;i<end;i++){
            JSONObject item=sessions.get(i);
            final String id = item.optString("id");
            JSONObject branch=continuations.get(id);
            LinearLayout row = MarketUi.row(this,item.optString("title","未命名会话"),branch!=null?"导出续聊正文":id.startsWith("official:")?"官网恢复片段":"API 会话",15);
            if(branch!=null){
                TextView copy=MarketUi.chip(this,"复制到 API",36);
                copy.setOnClickListener(v -> {
                    if(working)return;
                    status("正在整理续聊分支…");
                    IO.execute(() -> {
                        try{
                            JSONArray rows=new JSONArray().put(DeepSeekHistoryImport.continuation(branch));
                            presentPreview(rows,null,true);
                        }catch(Exception error){failed(error);}
                    });
                });
                row.addView(copy,1);
            }
            row.setContentDescription("导出会话："+item.optString("title","未命名会话"));
            row.setOnClickListener(v -> prepareAndChoose(id)); list.addView(row,MarketUi.spaced(this,-2,8));
        }
        if(end<sessions.size()){
            TextView more=MarketUi.action(this,"加载更多会话（剩余 "+(sessions.size()-end)+" 条）",false);
            more.setOnClickListener(v -> {list.removeView(more);renderBatch(end);});
            list.addView(more,MarketUi.spaced(this,-2,8));
        }
    }

    private void chooseImportFile() {
        Intent intent = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        intent.addCategory(Intent.CATEGORY_OPENABLE);
        intent.setType("*/*");
        intent.putExtra(Intent.EXTRA_TITLE, "选择聊天记录 JSON 或 ZIP");
        startActivityForResult(intent, OPEN_FILE);
    }

    // The API saves an empty session before its first message. Match the chat list:
    // ignore these drafts in export and import snapshots, never delete them from the vault.
    private void omitEmptyDrafts(JSONObject rows) {
        if(rows==null)return;
        for(Iterator<String> it=rows.keys();it.hasNext();){
            JSONObject row=rows.optJSONObject(it.next());
            if(row==null||!row.has("connection")||!row.isNull("current_message_id"))continue;
            JSONArray messages=row.optJSONArray("messages");
            if(messages!=null&&messages.length()==0)it.remove();
        }
    }

    private void loadArchives() {
        Activity owner=archiveOwner;
        sessions.clear();continuations.clear();officialArchive=new JSONObject();
        archivesLoaded=false;
        archiveError="本机主数据尚未就绪，请返回后重试";
        if (owner == null) return;
        try {
            Object vault = field(owner,"vault"); Object rawScope=field(owner,"dataScope");
            if(vault==null||!(rawScope instanceof String)||((String)rawScope).isEmpty()) throw new IllegalStateException("主数据尚未就绪");
            String scope=(String)rawScope;
            archiveScope=scope;archiveVault=vault;
            officialScope=OfficialAccounts.archiveScope(owner,scope);
            JSONObject apiArchive=SessionPages.readArchive(vault,"api-sessions-"+scope,true,null);
            String official = LegacyBackupMigration.readText(vault,"official-retention-"+officialScope);
            if (official != null && !official.trim().isEmpty()) officialArchive = new JSONObject(official);
            JSONObject rows = apiArchive.optJSONObject("sessions");
            omitEmptyDrafts(rows);
            if (rows != null) for (Iterator<String> it=rows.keys();it.hasNext();) { String id=it.next(); JSONObject row=rows.optJSONObject(id); if(row!=null){ JSONObject meta=new JSONObject(); meta.put("id",id); meta.put("title",row.optString("title","未命名会话")); sessions.add(meta); } }
            apiSessionCount=sessions.size();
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
            JSONObject branches=officialArchive.optJSONObject("continuations");
            if(branches!=null)for(Iterator<String> it=branches.keys();it.hasNext();){
                JSONObject branch=branches.optJSONObject(it.next());
                JSONArray local=branch==null?null:branch.optJSONArray("rows");
                if(local==null||local.length()==0)continue;
                String id="continuation-"+continuations.size();
                continuations.put(id,branch);
                sessions.add(new JSONObject().put("id",id).put("title","API 续聊 · "+DeepSeekHistoryImport.continuationTitle(branch)));
            }
            archivesLoaded=true;
        } catch (Exception ignored) {
            sessions.clear();continuations.clear();officialArchive=new JSONObject();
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
        if(working||!archivesLoaded)return;
        if(sessionId==null&&exportAsJson&&sessions.size()>MAX_SHELL_SESSIONS){
            String[] parts=new String[(sessions.size()-1)/MAX_SHELL_SESSIONS+1];
            for(int i=0;i<parts.length;i++){
                int first=i*MAX_SHELL_SESSIONS;
                parts[i]="第 "+(i+1)+" 份（会话 "+(first+1)+"–"+Math.min(first+MAX_SHELL_SESSIONS,sessions.size())+"）";
            }
            android.app.AlertDialog dialog=new android.app.AlertDialog.Builder(this)
                    .setTitle("请逐份导出 JSON，每份最多 "+MAX_SHELL_SESSIONS+" 条")
                    .setItems(parts,(d,part)->prepareExport(null,part)).setNegativeButton("取消",null).show();
            MiuiStyle.applyDialog(dialog);
            return;
        }
        prepareExport(sessionId,-1);
    }

    private void prepareExport(String sessionId,int part) {
        if(working||!archivesLoaded)return;
        discardPending();
        final boolean json=exportAsJson;
        final HashSet<String> ids=part<0?null:new HashSet<>();
        if(ids!=null){
            int start=part*MAX_SHELL_SESSIONS,end=Math.min(start+MAX_SHELL_SESSIONS,sessions.size());
            for(int i=start;i<end;i++)ids.add(sessions.get(i).optString("id"));
        }
        status("正在准备导出…");
        IO.execute(() -> {
            File file=null;
            try {
                String payload=exportPayload(sessionId,json,ids);
                file=File.createTempFile("chat-export-",".tmp",getCacheDir());
                try(OutputStream output=new FileOutputStream(file)){output.write(payload.getBytes(StandardCharsets.UTF_8));}
                File prepared=file;
                runOnUiThread(() -> {
                    if(!alive()){prepared.delete();return;}
                    status(null);
                    try {
                        checkArchiveOwner();
                        pendingJson=json;pendingFile=prepared;
                        pendingTitle=sessionId==null?"deepseek-shell-conversations":"deepseek-shell-"+sessionId;
                        if(part>=0)pendingTitle+="-part-"+(part+1);
                        Intent intent=new Intent(Intent.ACTION_CREATE_DOCUMENT);
                        intent.addCategory(Intent.CATEGORY_OPENABLE);
                        intent.setType(json?"application/json":"text/plain");
                        intent.putExtra(Intent.EXTRA_TITLE,pendingTitle+(json?".json":".txt"));
                        startActivityForResult(intent,CREATE_FILE);
                    }catch(Exception error){prepared.delete();discardPending();toast("准备导出失败："+safeError(error));}
                });
            }catch(Exception error){if(file!=null)file.delete();failed(error);}
        });
    }

    private String exportPayload(String sessionId,boolean json,HashSet<String> ids) throws Exception {
        checkArchiveOwner();
        JSONObject rows=null;
        if(sessionId==null||!sessionId.startsWith("official:")&&!continuations.containsKey(sessionId)){
            rows=SessionPages.readArchiveBatch(archiveVault,"api-sessions-"+archiveScope,false,
                    sessionId==null?ids:java.util.Collections.singleton(sessionId)).getJSONObject("sessions");
            omitEmptyDrafts(rows);
            if(sessionId!=null&&!rows.has(sessionId))throw new IllegalStateException("会话已变更，请重新进入");
        }
        JSONObject out = new JSONObject(); out.put("schema",1); out.put("exported_at",new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ssXXX",Locale.US).format(new Date())); out.put("source","DeepSeek Shell");
        JSONObject selected = new JSONObject();
        JSONObject official = officialArchive.optJSONObject("records"), officialSelected = new JSONObject();
        if (sessionId == null) {
            if (rows != null) for (Iterator<String> it=rows.keys();it.hasNext();) {
                String id=it.next();
                if(ids==null||ids.contains(id))selected.put(id,sanitize(rows.optJSONObject(id)));
            }
            if (official != null) for (Iterator<String> it=official.keys();it.hasNext();) {
                String id=it.next();
                if(ids==null||ids.contains("official:"+officialSessionId(id)))officialSelected.put(id,sanitize(official.optJSONObject(id)));
            }
        } else if (continuations.containsKey(sessionId)) {
            selected.put(sessionId,exportContinuation(sessionId));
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
        if(sessionId==null)for(String id:continuations.keySet())
            if(ids==null||ids.contains(id))selected.put(id,exportContinuation(id));
        if(ids!=null&&selected.length()+groupOfficialRecords(officialSelected).size()!=ids.size())
            throw new IllegalStateException("会话已变更，请重新进入");
        out.put("conversations",selected); out.put("official_records",officialSelected);
        return json?out.toString(2):textExport(out);
    }

    private void checkArchiveOwner() throws Exception {
        if(archiveOwner==null||archiveOwner!=AboutContent.dataOwner()||archiveOwner.isDestroyed()
                ||!dataScope(archiveOwner).equals(archiveScope)||field(archiveOwner,"vault")!=archiveVault
                ||!OfficialAccounts.archiveScope(archiveOwner,archiveScope).equals(officialScope))
            throw new IllegalStateException("数据空间已切换，请重新进入");
    }

    private JSONObject exportContinuation(String id) throws Exception {
        return DeepSeekHistoryImport.continuation(continuations.get(id)).put("id",id).put("connection","local-continuation");
    }

    private JSONObject sanitize(JSONObject input) throws Exception {
        if (input == null) return new JSONObject(); JSONObject out = new JSONObject();
        for (Iterator<String> it=input.keys();it.hasNext();) { String key=it.next(); if(PRIVATE_FIELD.matcher(key).find()) continue; Object value=input.opt(key); if(value instanceof JSONObject)value=sanitize((JSONObject)value); else if(value instanceof JSONArray)value=sanitize((JSONArray)value); out.put(key,value); }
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
        File snapshot=pendingFile;pendingFile=null;pendingTitle=null;
        Uri destination=data.getData();
        status("正在写入导出文件…");
        IO.execute(() -> {
            try(FileInputStream input=new FileInputStream(snapshot);OutputStream out=getContentResolver().openOutputStream(destination)) {
                if(out==null)throw new IllegalStateException("无法写入目标文件");
                byte[] buffer=new byte[8192];int count;while((count=input.read(buffer))!=-1)out.write(buffer,0,count);
            }catch(Exception error){failed(error);return;}
            finally{snapshot.delete();}
            runOnUiThread(() -> {if(alive()){status(null);toast("已导出聊天记录");}});
        });
    }

    private JSONArray continuationDocument(JSONObject file) throws Exception {
        if(file==null||file.has("official_records"))return null;
        JSONObject items=file.optJSONObject("conversations");
        if(items==null||items.length()==0)return null;
        JSONArray rows=new JSONArray();
        for(Iterator<String> it=items.keys();it.hasNext();){
            String key=it.next();
            JSONObject item=items.optJSONObject(key);
            if(item==null||!key.contains("|")||!item.has("branch")||item.has("connection"))return null;
            JSONObject branch=item.getJSONObject("branch");
            JSONArray local=branch.optJSONArray("rows");
            if(local==null||local.length()==0){
                if(item.getJSONArray("messages").length()>0)throw new IllegalArgumentException("旧版续聊缺少消息分支");
                continue;
            }
            if(rows.length()>=2000)throw new IllegalArgumentException("一次最多导入 2000 条会话");
            rows.put(DeepSeekHistoryImport.continuation(branch));
        }
        if(rows.length()==0)throw new IllegalArgumentException("没有续聊消息");
        return rows;
    }

    private void previewImport(Uri uri) {
        if(working)return;
        status("正在读取聊天档案…");
        IO.execute(() -> {
            try (InputStream source=getContentResolver().openInputStream(uri)) {
                if(source==null)throw new IllegalStateException("无法读取所选文件");
                java.io.BufferedInputStream input=new java.io.BufferedInputStream(source);
                input.mark(4);
                boolean zip=input.read()=='P'&&input.read()=='K'&&input.read()==3&&input.read()==4;
                input.reset();
                Object parsed=zip?DeepSeekHistoryImport.read(input):DeepSeekHistoryImport.json(readBytes(input));
                JSONObject legacy=parsed instanceof JSONObject&&((JSONObject)parsed).optInt("schema",-1)==1?(JSONObject)parsed:null;
                if(legacy!=null)omitEmptyDrafts(legacy.optJSONObject("conversations"));
                JSONArray local=continuationDocument(legacy);
                JSONArray rows=zip?(JSONArray)parsed:legacy==null?DeepSeekHistoryImport.fromJson(parsed):local;
                presentPreview(rows,local==null?legacy:null,local!=null);
            } catch(Exception error) {
                failed(new IllegalArgumentException("导入失败：无法读取有效的聊天档案"));
            }
        });
    }

    private void failed(Exception error){
        runOnUiThread(() -> {if(alive()){status(null);toast(safeError(error));}});
    }
    private void presentPreview(JSONArray rows,JSONObject legacy,boolean continuation) throws Exception {
        int official=legacy==null?0:groupOfficialRecords(legacy.optJSONObject("official_records")).size();
        runOnUiThread(() -> {
            if(!alive())return;
            status(null);
            try{checkArchiveOwner();showImportPreview(rows,legacy,continuation,official);}
            catch(Exception error){toast(safeError(error));}
        });
    }

    private byte[] readBytes(InputStream input) throws Exception {
        java.io.ByteArrayOutputStream bytes=new java.io.ByteArrayOutputStream();
        byte[] buffer=new byte[8192];int count,total=0;
        while((count=input.read(buffer))!=-1){total+=count;if(total>MAX_IMPORT_BYTES)throw new IllegalArgumentException("文件超过 64 MiB");bytes.write(buffer,0,count);}
        return bytes.toByteArray();
    }

    private void showImportPreview(JSONArray rows,JSONObject legacy,boolean continuation,int shellOfficialCount) {
        Activity owner=AboutContent.dataOwner();
        if(owner==null||owner.isDestroyed()){toast("应用数据尚未就绪");return;}
        final String scope,connection;
        int shellApiCount=legacy==null?0:legacy.optJSONObject("conversations")==null?0:legacy.optJSONObject("conversations").length();
        if(legacy!=null&&shellApiCount+shellOfficialCount==0){toast("档案中没有可导入的会话");return;}
        try {scope=dataScope(owner);connection=rows!=null||shellApiCount>0?activeConnection(owner):"";}
        catch(Exception error){toast(safeError(error));return;}
        LinearLayout body=MarketUi.vertical(this);
        int pad=dp(18);body.setPadding(pad,pad,pad,pad);
        String summary=continuation?"复制 "+rows.length()+" 条 API 续聊。仅保留接管后的正文和分支，不复制官网历史、提示词、工具记录和附件。":
                rows!=null?"识别为 DeepSeek 导出：追加 "+rows.length()+" 条文本会话。":
                "识别为 Shell 导出：追加 "+shellApiCount+" 条 API 会话和 "+shellOfficialCount+" 条官网会话。";
        if(rows!=null||shellApiCount>0)summary+="\n目标：当前 API 连接。仅写入本机，不发起对话。附件文件不会迁移，原记录保持不变。";
        body.addView(text(summary,14,MarketUi.MUTED));
        if(rows!=null)for(int i=0;i<Math.min(rows.length(),20);i++){
            JSONObject row=rows.optJSONObject(i);
            body.addView(MarketUi.row(this,row.optString("title","未命名会话"),row.optJSONArray("messages").length()+" 条消息",14),MarketUi.spaced(this,-2,6));
        }
        if(rows!=null&&rows.length()>20) body.addView(text("以及其他 "+(rows.length()-20)+" 条会话",13,MarketUi.MUTED));
        TextView confirm=MarketUi.action(this,"确认导入",true);
        body.addView(confirm,MarketUi.spaced(this,-2,14));
        android.app.Dialog dialog=ShellPage.show(this,"预览导入",body);
        confirm.setOnClickListener(view -> {
            if(working||!confirm.isEnabled())return;
            confirm.setEnabled(false);
            confirm.setOnClickListener(null);
            dialog.dismiss();
            status("正在校验会话和分支…");
            IO.execute(() -> {
                try{
                    PendingImport batch=rows==null?prepareShell(connection,legacy):prepareRows(connection,rows);
                    runOnUiThread(() -> confirmImport(owner,scope,connection,batch));
                }catch(Exception error){failed(error);}
            });
        });
    }

    private static final class PendingImport {
        final JSONObject sessions=new JSONObject();
        long counter;
        LinkedHashMap<String,JSONObject> official=new LinkedHashMap<>();
    }

    private void confirmImport(Activity owner,String scope,String connection,PendingImport batch){
        if(!alive())return;
        status("正在检查当前对话状态…");
        android.webkit.ValueCallback<String> commit=busy -> {
            if(!alive())return;
            try {
                checkArchiveOwner();
                if(owner!=archiveOwner||!"false".equals(busy)||!scope.equals(dataScope(owner))
                        ||batch.sessions.length()>0&&!connection.equals(activeConnection(owner)))
                    throw new IllegalStateException("请先停止生成，并确认数据空间和 API 连接未切换");
                status("正在保存聊天记录，请稍候…");
                IO.execute(() -> {
                    ArrayList<JSONObject> added=new ArrayList<>();
                    try{
                        for(Iterator<String> it=batch.sessions.keys();it.hasNext();){
                            String id=it.next();
                            String title=batch.sessions.getJSONObject(id).optString("title","未命名会话");
                            added.add(new JSONObject().put("id",id).put("title",title));
                        }
                        synchronized(archiveVault){
                            checkArchiveOwner();
                            commitImport(scope,batch);
                        }
                    }catch(Exception error){failed(error);return;}
                    boolean officialChanged=!batch.official.isEmpty();
                    runOnUiThread(() -> finishImport(owner,added,officialChanged));
                });
            } catch(Exception error){failed(error);}
        };
        try{owner.getClass().getMethod("B1",android.webkit.ValueCallback.class).invoke(owner,commit);}
        catch(Exception error){failed(new IllegalStateException("暂时无法检查发送状态"));}
    }

    private void finishImport(Activity owner,ArrayList<JSONObject> added,boolean officialChanged){
        // A successful write is final even if the renderer failed or the page was rotated.
        boolean refreshed=true;
        try{
            checkArchiveOwner();
            boolean api=Boolean.TRUE.equals(field(owner,"api"));
            if(api?!added.isEmpty():officialChanged)owner.getClass().getMethod("k4",boolean.class).invoke(owner,api);
        }catch(Exception error){refreshed=false;}
        if(!alive())return;
        toast(refreshed?"聊天记录已导入":"聊天记录已写入，请刷新页面，不要重复导入");
        if(refreshed && archivesLoaded && !officialChanged){
            // The continuation source may itself be large. Only insert the committed
            // headers; neither archive needs to be decrypted again for this list.
            sessions.addAll(apiSessionCount,added);
            apiSessionCount+=added.size();
            status(null);renderExportList();
        }else reloadArchives();
    }

    private String activeConnection(Activity owner) throws Exception {
        JSONObject config=(JSONObject)field(owner,"config");
        for(String key:new String[]{"endpoint","key","model"})
            if(config.optString(key).trim().isEmpty())throw new IllegalStateException("请先配置可用的 API 连接");
        return (String)owner.getClass().getMethod("L1").invoke(owner);
    }

    private PendingImport prepareRows(String connection,JSONArray rows) throws Exception {
        PendingImport batch=new PendingImport();
        long counter=0;
        for(int i=0;i<rows.length();i++){
            JSONObject row=rows.getJSONObject(i);
            JSONArray messages=row.getJSONArray("messages");
            for(int j=0;j<messages.length();j++)counter=Math.max(counter,messages.getJSONObject(j).getLong("message_id"));
            String id="shell-import-"+java.util.UUID.randomUUID();
            batch.sessions.put(id,row.put("id",id).put("connection",connection));
        }
        if(counter>=9007199254740000L)throw new IllegalArgumentException("档案消息编号超出可用范围");
        batch.counter=counter;
        return batch;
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

    private void normalizeApiMessage(JSONObject message) throws Exception {
        String role=message.getString("role").toUpperCase(Locale.ROOT);
        if(!role.equals("USER")&&!role.equals("ASSISTANT"))throw new IllegalArgumentException("API 会话消息角色无效");
        message.put("role",role);
        JSONArray fragments=message.optJSONArray("fragments");
        if(fragments==null){
            if(!(message.opt("content") instanceof String))throw new IllegalArgumentException("API 会话缺少消息正文");
            fragments=new JSONArray().put(new JSONObject().put("type",role.equals("USER")?"REQUEST":"RESPONSE")
                    .put("content",message.getString("content")).put("references",new JSONArray()).put("stage","DONE"));
            message.put("fragments",fragments);
            message.remove("content");
        }
        for(int i=0;i<fragments.length();i++)fragments.getJSONObject(i);
        // A JSON transcript has no corresponding local attachment or tool-image store.
        message.put("ref_file_ids",new JSONArray());
        message.remove("turn_file_ids");message.remove("attachment_info");message.remove("tool_exchange");
        if("WIP".equals(message.optString("status")))message.put("status","INCOMPLETE");
        if(message.isNull("status"))message.put("status","FINISHED");
    }

    // This is a private, single-use parsed import, not the live storage snapshot.
    // Remove disallowed fields in place instead of duplicating a full message tree.
    private void cleanImport(Object value,int depth) throws Exception {
        if(depth>96)throw new IllegalArgumentException("导入档案嵌套过深");
        if(value instanceof JSONObject){
            JSONObject object=(JSONObject)value;
            for(Iterator<String> it=object.keys();it.hasNext();){
                String key=it.next();
                if(PRIVATE_FIELD.matcher(key).find()){it.remove();continue;}
                cleanImport(object.opt(key),depth+1);
            }
        }else if(value instanceof JSONArray){
            JSONArray array=(JSONArray)value;
            for(int i=0;i<array.length();i++)cleanImport(array.opt(i),depth+1);
        }
    }

    private PendingImport prepareShell(String connection,JSONObject source) throws Exception {
        if(source==null||source.optInt("schema",-1)!=1)throw new IllegalArgumentException("不支持的 Shell 档案格式");
        JSONObject conversations=source.optJSONObject("conversations"),records=source.optJSONObject("official_records");
        if(source.has("conversations")&&conversations==null||source.has("official_records")&&records==null)
            throw new IllegalArgumentException("Shell 档案结构无效");
        LinkedHashMap<String,JSONObject> official=groupOfficialRecords(records);
        int apiCount=conversations==null?0:conversations.length();
        if(apiCount+official.size()==0||apiCount+official.size()>MAX_SHELL_SESSIONS)
            throw new IllegalArgumentException("档案会话数量无效（最多 "+MAX_SHELL_SESSIONS+" 条）");

        PendingImport batch=new PendingImport();
        for(JSONObject group:official.values())for(Iterator<String> it=group.keys();it.hasNext();)
            cleanImport(group.getJSONObject(it.next()),0);
        batch.official=official;
        if(apiCount>0) {
            JSONObject target=batch.sessions;
            long counter=0;
            for(Iterator<String> it=conversations.keys();it.hasNext();) {
                JSONObject row=conversations.getJSONObject(it.next());
                cleanImport(row,0);
                JSONArray messages=row.optJSONArray("messages");
                if(messages==null||messages.length()==0||messages.length()>MAX_IMPORT_MESSAGES)throw new IllegalArgumentException("API 会话消息数无效");
                if(row.optString("connection","").isEmpty())throw new IllegalArgumentException("API 会话缺少连接信息");
                java.util.HashSet<Long> ids=new java.util.HashSet<>();
                for(int i=0;i<messages.length();i++) {
                    JSONObject message=messages.optJSONObject(i);
                    if(message==null||message.isNull("message_id")||message.isNull("role"))throw new IllegalArgumentException("API 会话消息格式无效");
                    normalizeApiMessage(message);
                    long messageId=DeepSeekHistoryImport.messageId(message.get("message_id"));
                    if(!ids.add(messageId))throw new IllegalArgumentException("API 会话包含重复消息编号");
                    counter=Math.max(counter,messageId);
                }
                for(int i=0;i<messages.length();i++){
                    JSONObject message=messages.getJSONObject(i);
                    if(!message.isNull("parent_id")){
                        long parent=DeepSeekHistoryImport.messageId(message.get("parent_id"));
                        if(!ids.contains(parent)||parent>=message.getLong("message_id"))
                            throw new IllegalArgumentException("API 会话消息关系不完整");
                    }
                }
                if(row.isNull("current_message_id"))row.put("current_message_id",messages.getJSONObject(messages.length()-1).getLong("message_id"));
                if(!ids.contains(DeepSeekHistoryImport.messageId(row.get("current_message_id"))))
                    throw new IllegalArgumentException("API 会话当前分支不存在");
                if(row.optLong("version")<=0)row.put("version",1);
                if(row.isNull("updated_at"))row.put("updated_at",System.currentTimeMillis()/1000d);
                if(row.isNull("inserted_at"))row.put("inserted_at",row.getDouble("updated_at"));
                if(row.isNull("model_type"))row.put("model_type","default");
                if(row.isNull("title_type"))row.put("title_type","USER");
                String id="shell-import-"+java.util.UUID.randomUUID();
                if(row.optString("title","").isEmpty())row.put("title","导入的聊天记录");
                target.put(id,row.put("id",id).put("connection",connection));
            }
            if(counter>=9007199254740000L)throw new IllegalArgumentException("档案消息编号超出可用范围");
            batch.counter=counter;
        }
        return batch;
    }

    private void commitImport(String scope,PendingImport batch) throws Exception {
        Object vault=archiveVault;
        String apiKey="api-sessions-"+scope,officialKey="official-retention-"+officialScope;
        LinkedHashMap<String,JSONObject> official=batch.official;
        String oldOfficial=official.isEmpty()?null:LegacyBackupMigration.readText(vault,officialKey);
        JSONObject officialArchive=null;
        if(!official.isEmpty()) {
            officialArchive=parseArchive(oldOfficial,"records");JSONObject target=officialArchive.getJSONObject("records");
            for(Map.Entry<String,JSONObject> item:official.entrySet())for(Iterator<String> it=item.getValue().keys();it.hasNext();) {
                String recordKey=it.next();if(!belongsToOfficialSession(recordKey,item.getKey()))throw new IllegalArgumentException("官网会话记录编号不一致");
                if(target.has(recordKey))throw new IllegalArgumentException("本机已存在官网会话记录，未覆盖任何数据");
                target.put(recordKey,item.getValue().getJSONObject(recordKey));
            }
        }
        try {
            // Write the reversible single-file portion first, then atomically publish the API index.
            if(officialArchive!=null)LegacyBackupMigration.writeText(vault,officialKey,officialArchive.toString());
            if(batch.sessions.length()>0)SessionPages.append(vault,apiKey,batch.sessions,batch.counter);
        } catch(Exception error) {
            if(officialArchive!=null)try{
                if(oldOfficial==null)LegacyBackupMigration.invoke(vault,"a",new Class<?>[]{String.class},officialKey);
                else LegacyBackupMigration.writeText(vault,officialKey,oldOfficial);
            }catch(Exception rollback){throw new IllegalStateException("写入中断，官网档案回滚失败，请先检查记录再重试",rollback);}
            throw error;
        }
    }

    private JSONObject parseArchive(String raw,String entries) throws Exception {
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
