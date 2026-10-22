package com.local.deepseekshell;

import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.os.Parcel;
import android.widget.Button;
import android.widget.RadioGroup;
import java.io.ByteArrayOutputStream;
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
        public String d(String key) { return records.get(key); }
    }
    public static class Owner extends Activity {
        final Vault vault = new Vault();
        final String dataScope = "fixture-scope";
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
    private ActivityController<DataManagementActivity> activity() {
        ActivityController<DataManagementActivity> controller=Robolectric.buildActivity(DataManagementActivity.class).setup();
        activities.add(controller.get()); return controller;
    }
    private ShadowActivity shadow(DataManagementActivity a) { return Shadow.extract(a); }
    private Intent choose(DataManagementActivity a,String buttonText,boolean json) {
        if(!json) LocalToolsTest.views(a.getWindow().getDecorView(),RadioGroup.class).get(0).check(2);
        Button button=LocalToolsTest.views(a.getWindow().getDecorView(),Button.class).stream().filter(v->buttonText.equals(v.getText().toString())).findFirst().get();
        button.performClick(); return shadow(a).getNextStartedActivity();
    }
    private String deliver(DataManagementActivity a) {
        Uri uri=Uri.parse("content://export-fixture/"+System.nanoTime());
        ByteArrayOutputStream output=new ByteArrayOutputStream();
        ShadowContentResolver resolver=Shadow.extract(a.getContentResolver()); resolver.registerOutputStream(uri,output);
        a.onActivityResult(9217,Activity.RESULT_OK,new Intent().setData(uri));
        return new String(output.toByteArray(),StandardCharsets.UTF_8);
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
        Owner owner=owner(); String large="large export fixture ".repeat(10000); JSONObject source=new JSONObject(owner.vault.records.get("api-sessions-"+owner.dataScope));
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
        Owner owner=owner(); JSONObject archive=new JSONObject(owner.vault.records.get("api-sessions-"+owner.dataScope));
        JSONArray messages=new JSONArray().put(new JSONObject().put("role","USER").put("fragments",new JSONArray().put(new JSONObject().put("type","REQUEST").put("content","Real stored question"))))
                .put(new JSONObject().put("role","ASSISTANT").put("fragments",new JSONArray().put(new JSONObject().put("type","THINK").put("content","Saved reasoning")).put(new JSONObject().put("type","RESPONSE").put("content","Real stored answer"))));
        archive.getJSONObject("sessions").getJSONObject("api-a").put("messages",messages); owner.vault.records.put("api-sessions-"+owner.dataScope,archive.toString());
        DataManagementActivity a=activity().get(); choose(a,"Alpha",false); String text=deliver(a);
        assertTrue("real stored questions must not become blank",text.contains("Real stored question")); assertTrue(text.contains("Saved reasoning")); assertTrue(text.contains("Real stored answer"));
    }
}
