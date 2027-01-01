package com.local.deepseekshell;

import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.os.Parcel;
import android.widget.TextView;
import android.app.Dialog;
import android.os.Looper;
import java.io.ByteArrayOutputStream;
import java.io.ByteArrayInputStream;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.nio.charset.StandardCharsets;
import java.util.LinkedHashMap;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;
import org.junit.After;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.android.controller.ActivityController;
import org.robolectric.annotation.Config;
import org.robolectric.shadow.api.Shadow;
import org.robolectric.shadows.ShadowActivity;
import org.robolectric.shadows.ShadowContentResolver;

import static org.junit.Assert.*;

/** Exercises the export Activity and document results in the JVM Android sandbox. */
@RunWith(RobolectricTestRunner.class) @Config(manifest=Config.NONE,sdk=28)
public class DataExportTest {
    public static final class Vault {
        final Map<String,String> records = new LinkedHashMap<>();
        int pageReads,pageWrites,mainWrites,officialReads;
        boolean rejectApiIndex;
        public void a(String key){records.remove(key);}
        public String d(String key) {
            if(key.startsWith("official-retention-"))officialReads++;
            if(key.startsWith("chat-page-"))pageReads++;
            return records.get(key);
        }
        public void f(String key,String value) {
            if(rejectApiIndex&&key.startsWith("api-sessions-"))throw new IllegalStateException("write rejected");
            if(key.startsWith("chat-page-"))pageWrites++;
            if(Looper.myLooper()==Looper.getMainLooper())mainWrites++;
            records.put(key,value);
        }
    }
    public static class Owner extends Activity {
        final Vault vault = new Vault();
        final String dataScope = "fixture-scope";
        boolean api,busy,failRefresh;
        int refreshes;
        final JSONObject config = new JSONObject();
        Owner() { try { config.put("endpoint","https://api.example.test").put("key","fixture-key").put("model","fixture-model"); } catch(Exception error) { throw new AssertionError(error); } }
        public void B1(android.webkit.ValueCallback<String> callback) { callback.onReceiveValue(busy?"true":"false"); }
        public void k4(boolean api) {
            refreshes++;
            if(failRefresh)throw new IllegalStateException("renderer failed");
        }
        public String L1() { return "fixture-connection"; }
    }
    public static class MissingVaultOwner extends Activity { }
    private final java.util.List<Activity> activities = new java.util.ArrayList<>();

    @After public void cleanup() throws Exception {
        for (Activity a : activities) if (!a.isDestroyed()) a.finish();
        clearOwner();
    }
    private void clearOwner() throws Exception {
        Field f=AboutContent.class.getDeclaredField("dataOwner"); f.setAccessible(true); f.set(null,new WeakReference<Activity>(null));
    }
    private Owner owner() throws Exception {
        Owner owner=Robolectric.buildActivity(Owner.class).setup().get(); activities.add(owner);
        JSONObject nested=new JSONObject().put("keep","nested value").put("password","private password");
        JSONObject user=new JSONObject().put("role","user").put("content","User asks about token meanings").put("api_key","private key").put("nested",nested);
        JSONObject assistant=new JSONObject().put("role","assistant").put("content","Assistant answer").put("extras",new JSONArray().put(new JSONObject().put("Authorization","private authorization").put("keep","array value")));
        JSONObject sessions=new JSONObject().put("api-a",new JSONObject().put("title","Alpha").put("messages",new JSONArray().put(user).put(assistant)))
                .put("api-b",new JSONObject().put("title","Beta").put("messages",new JSONArray().put(new JSONObject().put("role","user").put("content","Other conversation"))));
        owner.vault.records.put("api-sessions-"+owner.dataScope,new JSONObject().put("schema",1).put("sessions",sessions).toString());
        JSONObject official=new JSONObject().put("account|chat-42|message-1",new JSONObject().put("current",new JSONObject().put("text","Official first")))
                .put("account|chat-42|message-2",new JSONObject().put("current",new JSONObject().put("text","Official second")))
                .put("account|other|message-1",new JSONObject().put("current",new JSONObject().put("text","Other official")));
        owner.vault.records.put("official-retention-"+owner.dataScope,new JSONObject().put("schema",1).put("records",official).toString());
        AboutContent.setDataOwner(owner); return owner;
    }
    private void awaitIdle(DataManagementActivity activity) {
        for(int attempt=0;attempt<500;attempt++){
            org.robolectric.shadows.ShadowLooper.shadowMainLooper().idle();
            if(!activity.archiveBusy())return;
            try{Thread.sleep(10);}catch(InterruptedException error){throw new AssertionError(error);}
        }
        fail("archive worker did not finish");
    }
    private ActivityController<DataManagementActivity> activity() {
        ActivityController<DataManagementActivity> controller=Robolectric.buildActivity(DataManagementActivity.class).setup();
        activities.add(controller.get()); awaitIdle(controller.get()); return controller;
    }
    private ShadowActivity shadow(DataManagementActivity a) { return Shadow.extract(a); }
    private TextView text(android.view.View root,String label) {
        return LocalToolsTest.views(root,TextView.class).stream().filter(v->label.contentEquals(v.getText())).findFirst().get();
    }
    private Intent choose(DataManagementActivity a,String buttonText,boolean json) {
        android.view.View root=a.getWindow().getDecorView();
        String opposingFormat=json?"导出格式 · TXT":"导出格式 · JSON";
        LocalToolsTest.views(root,TextView.class).stream().filter(v->opposingFormat.contentEquals(v.getText())).findFirst().ifPresent(TextView::performClick);
        android.view.View button=text(root,buttonText);
        while(!button.isClickable()&&button.getParent() instanceof android.view.View)button=(android.view.View)button.getParent();
        if(button.isEnabled())button.performClick();
        awaitIdle(a);return shadow(a).getNextStartedActivity();
    }
    private String deliver(DataManagementActivity a) {
        Uri uri=Uri.parse("content://export-fixture/"+System.nanoTime());
        ByteArrayOutputStream output=new ByteArrayOutputStream();
        ShadowContentResolver resolver=Shadow.extract(a.getContentResolver()); resolver.registerOutputStream(uri,output);
        a.onActivityResult(9217,Activity.RESULT_OK,new Intent().setData(uri));
        awaitIdle(a);return new String(output.toByteArray(),StandardCharsets.UTF_8);
    }

    private DataManagementActivity importActivity(Owner owner) throws Exception {
        AboutContent.setDataOwner(owner);
        Intent launch=new Intent().putExtra(DataManagementActivity.EXTRA_IMPORT_SINGLE,true);
        ActivityController<DataManagementActivity> controller=Robolectric.buildActivity(DataManagementActivity.class,launch).setup();
        activities.add(controller.get());awaitIdle(controller.get());
        text(controller.get().getWindow().getDecorView(),"选择档案导入").performClick();
        Intent picker=shadow(controller.get()).getNextStartedActivity();
        assertEquals(Intent.ACTION_OPEN_DOCUMENT,picker.getAction());assertEquals("*/*",picker.getType());
        return controller.get();
    }

    private void deliverImport(DataManagementActivity activity,String payload) throws Exception {
        Uri uri=Uri.parse("content://import-fixture/"+System.nanoTime());
        ShadowContentResolver resolver=Shadow.extract(activity.getContentResolver());
        resolver.registerInputStream(uri,new ByteArrayInputStream(payload.getBytes(StandardCharsets.UTF_8)));
        activity.onActivityResult(9218,Activity.RESULT_OK,new Intent().setData(uri));
        Dialog preview=null;
        for(int attempt=0;attempt<100;attempt++){
            org.robolectric.shadows.ShadowLooper.shadowMainLooper().idle();
            preview=org.robolectric.shadows.ShadowDialog.getLatestDialog();
            if(preview!=null&&preview.isShowing())break;
            Thread.sleep(10);
        }
        assertNotNull("preview did not open",preview);
        assertTrue("preview is not attached",preview.isShowing());
        text(preview.getWindow().getDecorView(),"确认导入").performClick();
        awaitIdle(activity);
    }

    private JSONObject continuation() throws Exception {
        JSONArray rows=new JSONArray();
        for(int i=1;i<=3;i++){
            boolean user=i==1;
            rows.put(new JSONObject().put("message_id",1000000000+i).put("parent_id",user?17:1000000001)
                .put("role",user?"USER":"ASSISTANT").put("status","FINISHED").put("inserted_at",1700000000+i)
                .put("fragments",new JSONArray().put(new JSONObject().put("type",user?"REQUEST":"RESPONSE")
                    .put("content",user?"继续讨论":"回答 "+i)).put(new JSONObject().put("type","THINK").put("content","PRIVATE")))
                .put("shellTakeoverOriginalFiles",new JSONArray().put("PRIVATE")).put("tool_exchange",new JSONArray().put("PRIVATE")));
        }
        return new JSONObject().put("rows",rows).put("systemPreset","PRIVATE").put("approval","PRIVATE")
            .put("history",new JSONObject().put("chat_messages",new JSONArray().put("PRIVATE")));
    }

    private void verifyCopy(Owner owner) throws Exception {
        JSONObject archive=new JSONObject(SessionPages.exportText(owner.vault,"api-sessions-"+owner.dataScope));
        JSONObject sessions=archive.getJSONObject("sessions");
        assertEquals(3,sessions.length());
        for(java.util.Iterator<String> it=sessions.keys();it.hasNext();){
            String key=it.next();if(!key.startsWith("shell-import-"))continue;
            JSONObject copy=sessions.getJSONObject(key);
            assertEquals("fixture-connection",copy.getString("connection"));assertFalse(copy.toString().contains("PRIVATE"));
            assertEquals(3,copy.getInt("current_message_id"));
            JSONArray messages=copy.getJSONArray("messages");
            assertEquals(3,messages.length());assertTrue(messages.getJSONObject(0).isNull("parent_id"));
            assertEquals(1,messages.getJSONObject(1).getInt("parent_id"));assertEquals(1,messages.getJSONObject(2).getInt("parent_id"));
            assertEquals(1700000001,messages.getJSONObject(0).getLong("inserted_at"));
            assertTrue(copy.toString().contains("回答 3"));
            return;
        }
        fail("missing separate copy");
    }

    @Test public void copiesAndExportsOnlyLocalContinuationText() throws Exception {
        Owner owner=owner();String key="official-retention-"+owner.dataScope;
        String original=new JSONObject(owner.vault.records.get(key)).put("continuations",
            new JSONObject().put("account|chat-42",continuation())).toString();
        owner.vault.records.put(key,original);
        DataManagementActivity a=activity().get();
        assertNotNull(choose(a,"API 续聊 · 继续讨论",true));
        String json=deliver(a);assertTrue(json.contains("回答 2"));assertFalse(json.contains("PRIVATE"));
        assertFalse(json.contains("account|chat-42"));
        assertEquals(1,new JSONObject(json).getJSONObject("conversations").length());
        text(a.getWindow().getDecorView(),"复制到 API").performClick();
        awaitIdle(a);Dialog preview=org.robolectric.shadows.ShadowDialog.getLatestDialog();
        assertTrue(preview.isShowing());
        text(preview.getWindow().getDecorView(),"确认导入").performClick();
        awaitIdle(a);verifyCopy(owner);
        assertEquals(original,owner.vault.records.get(key));
    }

    @Test public void exportedContinuationCanBeImportedByShell() throws Exception {
        Owner owner=owner();String key="official-retention-"+owner.dataScope;
        owner.vault.records.put(key,new JSONObject().put("schema",1).put("continuations",
            new JSONObject().put("account|chat-42",continuation())).toString());
        DataManagementActivity a=activity().get();
        assertNotNull(choose(a,"API 续聊 · 继续讨论",true));
        deliverImport(a,deliver(a));
        verifyCopy(owner);
    }

    @Test public void appendFromPreviewDoesNotTouchOldPagesOrWriteOnUiThread() throws Exception {
        Owner owner=owner();Vault vault=owner.vault;
        String key="api-sessions-"+owner.dataScope;
        JSONObject data=new JSONObject(vault.d(key)).put("counter",260);
        JSONArray history=new JSONArray();
        for(int i=0;i<260;i++)history.put(new JSONObject().put("message_id",i).put("role","USER").put("content","row "+i));
        data.getJSONObject("sessions").getJSONObject("api-b").put("messages",history);
        vault.f(key,data.toString());
        SessionPages.load(null,vault,key,new JSONObject(),new JSONObject());
        String old=new JSONObject(vault.d(key)).getJSONObject("entries").getJSONObject("api-b").toString();
        vault.pageReads=vault.pageWrites=vault.mainWrites=0;
        JSONObject document=new JSONObject().put("schema",1).put("conversations",new JSONObject()
            .put("account|chat-42",new JSONObject().put("branch",continuation()).put("messages",new JSONArray())));
        DataManagementActivity page=importActivity(owner);
        deliverImport(page,document.toString());
        String counts="page reads="+vault.pageReads+", writes="+vault.pageWrites+", main writes="+vault.mainWrites;
        System.out.println(counts);
        assertEquals(counts,1,vault.pageWrites);
        assertEquals(counts,1,vault.pageReads); // Only read-back verification of the new page.
        assertEquals(counts,0,vault.mainWrites);
        assertEquals("reopened unchanged official archive",1,vault.officialReads);
        assertEquals(old,new JSONObject(vault.d(key)).getJSONObject("entries").getJSONObject("api-b").toString());
        assertNotNull(choose(page,"Beta",true));
        assertEquals(260,new JSONObject(deliver(page)).getJSONObject("conversations").getJSONObject("api-b").getJSONArray("messages").length());
        assertEquals(4,vault.pageReads);
    }

    @Test public void importsContinuationDocumentAsTextOnly() throws Exception {
        Owner owner=owner();
        JSONObject document=new JSONObject().put("schema",1).put("conversations",new JSONObject()
            .put("account|chat-42",new JSONObject().put("branch",continuation()).put("messages",new JSONArray().put("PRIVATE"))));
        deliverImport(importActivity(owner),document.toString());
        verifyCopy(owner);
    }

    @Test public void importsSingleApiConversationWithFreshIdAndPreservesExistingSessions() throws Exception {
        Owner owner=owner();JSONObject conversation=new JSONObject().put("id","source-id").put("title","Imported").put("connection","api")
                .put("messages",new JSONArray().put(new JSONObject().put("message_id",11).put("parent_id",JSONObject.NULL).put("role","USER").put("status","FINISHED").put("content","hello"))
                        .put(new JSONObject().put("message_id",12).put("parent_id",11).put("role","ASSISTANT").put("status","FINISHED").put("content","answer")))
                .put("current_message_id",12);
        JSONObject file=new JSONObject().put("schema",1).put("conversations",new JSONObject().put("source-id",conversation)).put("official_records",new JSONObject());
        deliverImport(importActivity(owner),file.toString());
        JSONObject stored=new JSONObject(SessionPages.exportText(owner.vault,"api-sessions-"+owner.dataScope)).getJSONObject("sessions");
        assertEquals(3,stored.length());assertTrue(stored.has("api-a"));assertTrue(stored.has("api-b"));
        JSONObject imported=stored.getJSONObject(stored.keys().next());
        for(java.util.Iterator<String> it=stored.keys();it.hasNext();){JSONObject candidate=stored.getJSONObject(it.next());if("Imported".equals(candidate.optString("title")))imported=candidate;}
        assertNotEquals("source-id",imported.getString("id"));assertEquals("Imported",imported.getString("title"));
        assertEquals(2,imported.getJSONArray("messages").length());assertEquals(12,imported.getInt("current_message_id"));assertEquals("fixture-connection",imported.getString("connection"));
        assertEquals("hello",imported.getJSONArray("messages").getJSONObject(0).getJSONArray("fragments").getJSONObject(0).getString("content"));
        assertEquals("RESPONSE",imported.getJSONArray("messages").getJSONObject(1).getJSONArray("fragments").getJSONObject(0).getString("type"));
        assertTrue(imported.getInt("version")>0);
    }

    @Test public void emptyDraftDoesNotBlockArchiveOrGetExported() throws Exception {
        Owner owner=owner();String key="api-sessions-"+owner.dataScope;
        JSONObject initial=new JSONObject(owner.vault.records.get(key));
        JSONObject draft=new JSONObject().put("connection","old").put("messages",new JSONArray()).put("current_message_id",JSONObject.NULL);
        initial.getJSONObject("sessions").put("draft",draft);
        owner.vault.records.put(key,initial.toString());
        DataManagementActivity page=activity().get();
        JSONObject row=new JSONObject().put("connection","old").put("messages",new JSONArray().put(
                new JSONObject().put("message_id",1).put("role","USER").put("content","question")));
        JSONObject file=new JSONObject().put("schema",1).put("conversations",new JSONObject().put("draft",draft).put("valid",row));
        deliverImport(page,file.toString());
        assertEquals(4,new JSONObject(SessionPages.exportText(owner.vault,key)).getJSONObject("sessions").length());
        choose(page,"导出全部会话",true);
        JSONObject exported=new JSONObject(deliver(page)).getJSONObject("conversations");
        assertFalse(exported.has("draft"));assertEquals(3,exported.length());
    }

    @Test public void invalidMultiConversationImportLeavesArchivesUntouched() throws Exception {
        Owner owner=owner();String before=owner.vault.records.get("api-sessions-"+owner.dataScope);
        JSONObject file=new JSONObject().put("schema",1).put("conversations",new JSONObject().put("one",new JSONObject()).put("two",new JSONObject())).put("official_records",new JSONObject());
        deliverImport(importActivity(owner),file.toString());
        assertEquals(before,owner.vault.records.get("api-sessions-"+owner.dataScope));
    }

    @Test public void busyOwnerRejectsImportAndFailedRefreshDoesNotRepeatCommit() throws Exception {
        Owner owner=owner();owner.api=true;owner.busy=true;
        Map<String,String> before=new LinkedHashMap<>(owner.vault.records);
        JSONObject sessions=new JSONObject();
        for(int i=0;i<60;i++){
            JSONObject msg=new JSONObject().put("message_id",i+1).put("role","USER").put("content","Question "+i);
            sessions.put("source-"+i,new JSONObject().put("connection","old").put("title","Bulk "+i)
                .put("messages",new JSONArray().put(msg)));
        }
        String payload=new JSONObject().put("schema",1).put("conversations",sessions).toString();
        DataManagementActivity page=importActivity(owner);
        deliverImport(page,payload);
        assertEquals(before,owner.vault.records);assertEquals(0,owner.refreshes);
        owner.busy=false;owner.failRefresh=true;
        deliverImport(page,payload);
        assertEquals(1,owner.refreshes);
        assertEquals(62,new JSONObject(owner.vault.d("api-sessions-"+owner.dataScope)).getJSONObject("entries").length());
        android.view.View root=page.getWindow().getDecorView();
        assertEquals(22,LocalToolsTest.views(root,TextView.class).stream().filter(v->v.getText().toString().startsWith("Bulk ")).count());
        text(root,"加载更多会话（剩余 40 条）").performClick();
        assertNotNull(choose(page,"Bulk 25",true));
        assertTrue(deliver(page).contains("Question 25"));
    }

    @Test public void largeJsonExportSplitsAtConversationBoundariesAndBothPartsReimport() throws Exception {
        Owner source=owner();
        JSONObject sessions=new JSONObject();
        for(int i=0;i<1999;i++){
            JSONObject msg=new JSONObject().put("message_id",i+1).put("role","USER").put("content","Message "+i);
            sessions.put("s"+i,new JSONObject().put("connection","old").put("title","Chat "+i)
                    .put("messages",new JSONArray().put(msg)));
        }
        source.vault.records.put("api-sessions-"+source.dataScope,new JSONObject().put("schema",1).put("counter",1999).put("sessions",sessions).toString());
        SessionPages.load(null,source.vault,"api-sessions-"+source.dataScope,new JSONObject(),new JSONObject());
        DataManagementActivity page=activity().get();
        String[] parts=new String[2];
        for(int i=0;i<2;i++){
            source.vault.pageReads=0;
            assertNull(choose(page,"导出全部会话",true));
            android.app.AlertDialog picker=(android.app.AlertDialog)org.robolectric.shadows.ShadowDialog.getLatestDialog();
            assertEquals(2,picker.getListView().getCount());
            picker.getListView().performItemClick(null,i,i);
            awaitIdle(page);
            Intent intent=shadow(page).getNextStartedActivity();
            assertEquals("deepseek-shell-conversations-part-"+(i+1)+".json",intent.getStringExtra(Intent.EXTRA_TITLE));
            parts[i]=deliver(page);
            JSONObject payload=new JSONObject(parts[i]);
            assertEquals(i==0?1999:0,payload.getJSONObject("conversations").length());
            assertEquals("a batch must only load its own API pages",i==0?1999:0,source.vault.pageReads);
            assertEquals(i==0?2:1,payload.getJSONObject("official_records").length());
        }
        Owner dest=owner();dest.vault.records.clear();
        DataManagementActivity importPage=importActivity(dest);
        for(String part:parts)deliverImport(importPage,part);
        JSONObject restored=SessionPages.readArchive(dest.vault,"api-sessions-"+dest.dataScope,true,null).getJSONObject("sessions");
        assertEquals(1999,restored.length());
        assertEquals(3,new JSONObject(dest.vault.d("official-retention-"+dest.dataScope)).getJSONObject("records").length());
    }

    @Test public void mixedWriteFailureRestoresOfficialArchive() throws Exception {
        Owner owner=owner();Map<String,String> before=new LinkedHashMap<>(owner.vault.records);
        JSONObject row=new JSONObject().put("connection","old").put("messages",new JSONArray().put(
            new JSONObject().put("message_id",1).put("role","USER").put("content","new")));
        JSONObject official=new JSONObject().put("account|new|1",new JSONObject().put("text","new"));
        owner.vault.rejectApiIndex=true;
        deliverImport(importActivity(owner),new JSONObject().put("schema",1)
            .put("conversations",new JSONObject().put("row",row)).put("official_records",official).toString());
        assertTrue(owner.vault.pageWrites>0);
        assertEquals(before,owner.vault.records);
    }

    @Test public void importsAllShellApiAndOfficialConversationsTogether() throws Exception {
        Owner owner=owner();
        JSONObject one=new JSONObject().put("title","Imported A").put("connection","old-connection").put("messages",new JSONArray().put(new JSONObject().put("message_id",21).put("parent_id",JSONObject.NULL).put("role","USER").put("status","FINISHED").put("content","first")));
        JSONObject two=new JSONObject().put("title","Imported B").put("connection","old-connection").put("messages",new JSONArray().put(new JSONObject().put("message_id",31).put("parent_id",JSONObject.NULL).put("role","USER").put("status","FINISHED").put("content","second")));
        JSONObject official=new JSONObject().put("account|new-chat|message-1",new JSONObject().put("current",new JSONObject().put("text","Official imported")));
        JSONObject file=new JSONObject().put("schema",1).put("conversations",new JSONObject().put("source-a",one).put("source-b",two)).put("official_records",official);
        deliverImport(importActivity(owner),file.toString());
        JSONObject stored=new JSONObject(SessionPages.exportText(owner.vault,"api-sessions-"+owner.dataScope)).getJSONObject("sessions");
        assertEquals(4,stored.length());assertTrue(stored.has("api-a"));assertTrue(stored.has("api-b"));
        int imported=0;for(java.util.Iterator<String> it=stored.keys();it.hasNext();){JSONObject row=stored.getJSONObject(it.next());if(row.optString("title").startsWith("Imported ")){imported++;assertEquals("fixture-connection",row.getString("connection"));}}
        assertEquals(2,imported);
        JSONObject records=new JSONObject(owner.vault.records.get("official-retention-"+owner.dataScope)).getJSONObject("records");
        assertTrue(records.has("account|new-chat|message-1"));assertEquals("Official imported",records.getJSONObject("account|new-chat|message-1").getJSONObject("current").getString("text"));
    }

    @Test public void conflictingOfficialRecordRejectsMixedImportBeforeWritingApiRows() throws Exception {
        Owner owner=owner();String beforeApi=owner.vault.records.get("api-sessions-"+owner.dataScope);
        JSONObject row=new JSONObject().put("title","Should not import").put("connection","old-connection").put("messages",new JSONArray().put(new JSONObject().put("message_id",51).put("parent_id",JSONObject.NULL).put("role","USER").put("status","FINISHED").put("content","no")));
        JSONObject duplicate=new JSONObject().put("account|chat-42|message-1",new JSONObject().put("current",new JSONObject().put("text","replacement")));
        JSONObject file=new JSONObject().put("schema",1).put("conversations",new JSONObject().put("source",row)).put("official_records",duplicate);
        deliverImport(importActivity(owner),file.toString());
        assertEquals(beforeApi,owner.vault.records.get("api-sessions-"+owner.dataScope));
    }

    @Test public void importsDeepSeekJsonSessionsIntoCurrentApiConnection() throws Exception {
        Owner owner=owner();
        JSONObject user=new JSONObject().put("id",1).put("parent_id",JSONObject.NULL).put("role","USER").put("status","FINISHED").put("fragments",new JSONArray().put(new JSONObject().put("type","REQUEST").put("content","DeepSeek question")));
        JSONObject assistant=new JSONObject().put("id",2).put("parent_id",1).put("role","ASSISTANT").put("status","FINISHED").put("fragments",new JSONArray().put(new JSONObject().put("type","RESPONSE").put("content","DeepSeek answer")));
        JSONObject deepSeek=new JSONObject().put("id","deepseek-source").put("title","DeepSeek export").put("current_message_id",2).put("messages",new JSONArray().put(user).put(assistant));
        deliverImport(importActivity(owner),new JSONObject().put("chat_sessions",new JSONArray().put(deepSeek)).toString());
        JSONObject stored=new JSONObject(SessionPages.exportText(owner.vault,"api-sessions-"+owner.dataScope)).getJSONObject("sessions");
        assertEquals(3,stored.length());JSONObject imported=null;for(java.util.Iterator<String> it=stored.keys();it.hasNext();){JSONObject row=stored.getJSONObject(it.next());if("DeepSeek export".equals(row.optString("title")))imported=row;}
        assertNotNull(imported);assertEquals("fixture-connection",imported.getString("connection"));assertEquals(2,imported.getJSONArray("messages").length());
    }

    @Test public void duplicateOfficialRecordsRejectWholeImportWithoutOverwrite() throws Exception {
        Owner owner=owner();String before=owner.vault.records.get("official-retention-"+owner.dataScope);
        JSONObject file=new JSONObject().put("schema",1).put("conversations",new JSONObject()).put("official_records",new JSONObject()
                .put("account|chat-42|message-1",new JSONObject().put("current",new JSONObject().put("text","replacement")))
                .put("account|chat-42|new-message",new JSONObject().put("current",new JSONObject().put("text","new"))));
        deliverImport(importActivity(owner),file.toString());
        assertEquals(before,owner.vault.records.get("official-retention-"+owner.dataScope));
    }

    @Test public void officialKeyUsesConversationSegment() {
        assertEquals("chat-42", DataManagementActivity.officialSessionId("account|chat-42|message-1"));
        assertEquals("chat-42", DataManagementActivity.officialSessionId("account|chat-42|message-2"));
    }

    @Test public void malformedLegacyKeyRemainsSelectable() {
        assertEquals("legacy-message", DataManagementActivity.officialSessionId("legacy-message"));
        assertTrue(DataManagementActivity.belongsToOfficialSession("legacy-message", "legacy-message"));
        assertFalse(DataManagementActivity.belongsToOfficialSession("account|other|message", "chat-42"));
    }

    @Test public void officialRecordsCanBeGroupedWithoutDroppingMessages() {
        String[] keys = {
                "account|chat-42|message-1",
                "account|other|message-1",
                "account|chat-42|message-2"
        };
        int chatCount = 0;
        int otherCount = 0;
        for (String key : keys) {
            if (DataManagementActivity.belongsToOfficialSession(key, "chat-42")) chatCount++;
            if (DataManagementActivity.belongsToOfficialSession(key, "other")) otherCount++;
        }
        assertEquals(2, chatCount);
        assertEquals(1, otherCount);
    }

    @Test public void singleApiJsonUsesDocumentChooserAndRecursivelyFiltersCredentials() throws Exception {
        owner(); DataManagementActivity a=activity().get(); Intent chooser=choose(a,"Alpha",true);
        assertEquals(Intent.ACTION_CREATE_DOCUMENT,chooser.getAction()); assertTrue(chooser.hasCategory(Intent.CATEGORY_OPENABLE)); assertEquals("application/json",chooser.getType());
        JSONObject exported=new JSONObject(deliver(a)); JSONObject conversations=exported.getJSONObject("conversations");
        assertEquals(1,conversations.length()); assertTrue(conversations.has("api-a")); assertEquals(0,exported.getJSONObject("official_records").length());
        String text=exported.toString(); assertFalse(text.contains("private key")); assertFalse(text.contains("private password")); assertFalse(text.contains("private authorization"));
        assertTrue(text.contains("nested value")); assertTrue(text.contains("array value")); assertTrue(text.contains("User asks about token meanings"));
    }

    @Test public void allJsonIncludesEveryLocalSessionAndOfficialRecord() throws Exception {
        owner(); DataManagementActivity a=activity().get(); assertNotNull(choose(a,"导出全部会话",true)); JSONObject exported=new JSONObject(deliver(a));
        assertEquals(2,exported.getJSONObject("conversations").length()); assertEquals(3,exported.getJSONObject("official_records").length());
    }

    @Test public void singleOfficialJsonExportsEveryRecordInThatConversationOnly() throws Exception {
        owner(); DataManagementActivity a=activity().get(); assertNotNull(choose(a,"官网会话 · chat-42",true)); JSONObject exported=new JSONObject(deliver(a));
        assertEquals(0,exported.getJSONObject("conversations").length()); JSONObject records=exported.getJSONObject("official_records"); assertEquals(2,records.length());
        assertTrue(records.has("account|chat-42|message-1")); assertTrue(records.has("account|chat-42|message-2")); assertFalse(records.has("account|other|message-1"));
    }

    @Test public void singleAndAllTxtKeepConversationBoundaries() throws Exception {
        owner(); DataManagementActivity a=activity().get(); Intent chooser=choose(a,"Alpha",false); assertEquals("text/plain",chooser.getType());
        String single=deliver(a); assertTrue(single.contains("# Alpha\n")); assertTrue(single.contains("我\nUser asks")); assertTrue(single.contains("助手\nAssistant answer")); assertFalse(single.contains("# Beta")); assertFalse(single.contains("官网会话"));
        choose(a,"导出全部会话",false); String all=deliver(a); assertTrue(all.contains("# Alpha")); assertTrue(all.contains("# Beta")); assertTrue(all.contains("# 官网会话 · chat-42")); assertTrue(all.contains("Official first")); assertTrue(all.contains("Official second")); assertTrue(all.contains("# 官网会话 · other"));
        choose(a,"官网会话 · chat-42",false); String official=deliver(a); assertTrue(official.contains("Official first")); assertTrue(official.contains("Official second")); assertFalse(official.contains("Other official")); assertFalse(official.contains("# Alpha"));
    }

    @Test public void cancelAndDuplicateResultCannotWriteOldSnapshot() throws Exception {
        owner(); DataManagementActivity a=activity().get(); choose(a,"Alpha",true); a.onActivityResult(9217,Activity.RESULT_CANCELED,null);
        assertEquals("canceled export must discard its snapshot","",deliver(a));
        choose(a,"Alpha",true); assertFalse(deliver(a).isEmpty()); assertEquals("a consumed result must not export again","",deliver(a));
    }

    @Test public void recreationKeepsPendingSnapshotWithoutPuttingChatPayloadInBundle() throws Exception {
        Owner owner=owner(); String large="large export fixture ".repeat(10000); JSONObject source=new JSONObject(SessionPages.exportText(owner.vault,"api-sessions-"+owner.dataScope));
        source.getJSONObject("sessions").getJSONObject("api-a").getJSONArray("messages").getJSONObject(1).put("content",large); owner.vault.records.put("api-sessions-"+owner.dataScope,source.toString());
        ActivityController<DataManagementActivity> controller=activity(); DataManagementActivity before=controller.get(); choose(before,"Alpha",true);
        Bundle state=new Bundle(); controller.saveInstanceState(state); for(String key:state.keySet()) { Object value=state.get(key); if(value instanceof String) assertFalse("chat payload must stay out of saved instance state",((String)value).contains("Assistant answer")); }
        Parcel parcel=Parcel.obtain(); try{parcel.writeBundle(state);assertTrue("saved state must contain metadata rather than the large export",parcel.dataSize()<32768);}finally{parcel.recycle();}
        controller.pause().stop().destroy(); clearOwner();
        DataManagementActivity after=Robolectric.buildActivity(DataManagementActivity.class).create(state).start().resume().visible().get(); activities.add(after);
        JSONObject exported=new JSONObject(deliver(after)); assertEquals(1,exported.getJSONObject("conversations").length()); assertTrue(exported.getJSONObject("conversations").has("api-a")); assertEquals(large,exported.getJSONObject("conversations").getJSONObject("api-a").getJSONArray("messages").getJSONObject(1).getString("content"));
    }

    @Test public void missingOwnerOrVaultNeverOffersEmptyExport() throws Exception {
        clearOwner(); DataManagementActivity absent=activity().get(); assertNull("missing data owner must block export",choose(absent,"导出全部会话",true));
        MissingVaultOwner owner=Robolectric.buildActivity(MissingVaultOwner.class).setup().get(); activities.add(owner); AboutContent.setDataOwner(owner);
        DataManagementActivity broken=activity().get(); assertNull("failed vault read must block export",choose(broken,"导出全部会话",true));
    }

    @Test public void malformedArchiveDoesNotProducePartialOrEmptyExport() throws Exception {
        Owner owner=owner(); owner.vault.records.put("official-retention-"+owner.dataScope,"{damaged archive");
        DataManagementActivity broken=activity().get(); assertNull("partial archive read must not be mistaken for complete data",choose(broken,"导出全部会话",true));
    }

    @Test public void actualApiFragmentMessagesKeepTextAndReasoningInTxt() throws Exception {
        Owner owner=owner(); JSONObject archive=new JSONObject(SessionPages.exportText(owner.vault,"api-sessions-"+owner.dataScope));
        JSONArray messages=new JSONArray().put(new JSONObject().put("role","USER").put("fragments",new JSONArray().put(new JSONObject().put("type","REQUEST").put("content","Real stored question"))))
                .put(new JSONObject().put("role","ASSISTANT").put("fragments",new JSONArray().put(new JSONObject().put("type","THINK").put("content","Saved reasoning")).put(new JSONObject().put("type","RESPONSE").put("content","Real stored answer"))));
        archive.getJSONObject("sessions").getJSONObject("api-a").put("messages",messages); owner.vault.records.put("api-sessions-"+owner.dataScope,archive.toString());
        DataManagementActivity a=activity().get(); choose(a,"Alpha",false); String text=deliver(a);
        assertTrue("real stored questions must not become blank",text.contains("Real stored question")); assertTrue(text.contains("Saved reasoning")); assertTrue(text.contains("Real stored answer"));
    }
}
