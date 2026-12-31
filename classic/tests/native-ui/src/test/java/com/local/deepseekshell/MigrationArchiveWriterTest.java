package com.local.deepseekshell;

import android.content.Context;
import java.io.ByteArrayInputStream;
import java.io.File;
import java.nio.charset.StandardCharsets;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import com.local.deepseekshell.MigrationArchiveWriter.Step;
import org.json.JSONArray;
import org.json.JSONObject;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.RuntimeEnvironment;
import org.robolectric.annotation.Config;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class) @Config(manifest=Config.NONE,sdk=28)
public class MigrationArchiveWriterTest {
    private static final String SCOPE="a".repeat(40);
    private static final String SKILL="22222222-2222-2222-2222-222222222222";
    private static final String MEMORY="11111111-1111-1111-1111-111111111111";

    @Test public void emptyVaultStillReportsAllStepsAndSavesOnlyAfterVerification() throws Exception {
        Context context=RuntimeEnvironment.getApplication();
        List<Step> steps = new ArrayList<>();
        List<String> details = new ArrayList<>();
        File archive=MigrationArchiveWriter.exportToDocuments(context, (step,detail,done,total) -> {
            if (steps.isEmpty() || steps.get(steps.size()-1) != step) steps.add(step);
            details.add(detail);
            assertTrue(done >= 0 && done <= total);
        });
        try {
            assertTrue(archive.isFile());
            assertEquals(Arrays.asList(Step.FILES,Step.CHATS,Step.EXTRAS,Step.ZIP,Step.VERIFY),steps);
            assertEquals("正在保存至 Documents",details.get(details.size()-1));
        } finally { archive.delete(); }
    }

    @Test public void singleLargeEntryReportsIntermediateByteCountsInBothPasses() throws Exception {
        File archive=File.createTempFile("progress-test-",".zip",RuntimeEnvironment.getApplication().getCacheDir());
        Map<String,byte[]> records=Collections.singletonMap("attachment-source-"+MEMORY,new byte[1024*1024]);
        List<Long> written=new ArrayList<>(), verified=new ArrayList<>();
        MigrationArchiveWriter.Progress progress=(step,detail,done,total) -> {
            if(total == 0) return;
            assertTrue(done >= 0 && done <= total);
            List<Long> counts=step == Step.ZIP ? written : verified;
            if(!counts.isEmpty()) assertTrue(done >= counts.get(counts.size()-1));
            counts.add(done);
        };
        try {
            long size=MigrationArchiveWriter.writeArchive(archive,records,new JSONArray(),new JSONArray(),
                    new JSONObject(),new JSONObject().put("schema",1).put("conversations",new JSONObject()),
                    new MigrationArchiveWriter.StickerArchive(),progress);
            MigrationArchiveWriter.verifyArchive(archive,1,Collections.emptySet(),size,progress);
            for(List<Long> counts : Arrays.asList(written,verified)) {
                assertEquals(0L,counts.get(0).longValue());
                assertTrue(counts.size()>10);
                assertTrue(counts.stream().anyMatch(n -> n>262144 && n<786432));
                assertEquals(size,counts.get(counts.size()-1).longValue());
            }
            assertThrows(java.io.IOException.class, () ->
                    MigrationArchiveWriter.verifyArchive(archive,1,Collections.emptySet(),size+1,(step,label,n,total) -> {}));
        } finally { archive.delete(); }
    }

    @Test public void longConversationReportsPagesBeforeConversationCompletes() throws Exception {
        JSONArray rows = new JSONArray();
        for(int i=0;i<128;i++) rows.put(new JSONObject().put("id",i));
        Map<String,byte[]> pages = new LinkedHashMap<>();
        pages.put("chat-page-"+SKILL,rows.toString().getBytes(StandardCharsets.UTF_8));
        pages.put("chat-page-"+MEMORY,"[{\"id\":128}]".getBytes(StandardCharsets.UTF_8));
        JSONObject data=new JSONObject().put("sessions",new JSONObject().put("one",new JSONObject()));
        JSONObject root=new JSONObject().put("schema",2).put("data",data).put("entries",new JSONObject()
                .put("one",new JSONObject().put("count",129).put("keys",new JSONArray(pages.keySet()))));
        List<String> reports = new ArrayList<>();
        MigrationArchiveWriter.materializeApiSessions(root.toString().getBytes(StandardCharsets.UTF_8),pages,
                (step,detail,done,total) -> reports.add(done+"/"+total+":"+detail),1);
        assertTrue(reports.stream().anyMatch(s -> s.startsWith("0/1:") && s.contains("1 / 2 页")));
        assertTrue(reports.stream().anyMatch(s -> s.startsWith("1/1:")));
    }

    @Test public void outputIsReadableByTheExistingStableImporterAndPreservesRecords() throws Exception {
        Context context=RuntimeEnvironment.getApplication();
        byte[] binary={0,1,2,-1,42};
        Map<String,byte[]> records=new LinkedHashMap<>();
        records.put("api-sessions-"+SCOPE,"{\"schema\":1,\"counter\":4,\"sessions\":{}}".getBytes(StandardCharsets.UTF_8));
        records.put("official-retention-"+SCOPE,"{\"schema\":1,\"records\":{}}".getBytes(StandardCharsets.UTF_8));
        records.put("config-"+SCOPE,MigrationArchiveWriter.sanitizeConfig(("{\"mode\":\"api\",\"key\":\"secret\",\"api_key\":\"secret2\",\"baseUrl\":\"private\",\"theme\":\"dark\",\"nested\":{\"headers\":{\"Authorization\":\"user-setting\"},\"enabled\":true}}").getBytes(StandardCharsets.UTF_8)));
        records.put("attachment-source-"+MEMORY,binary);
        JSONArray skills=new JSONArray().put(new JSONObject().put("id",SKILL).put("name","Fixture").put("source","local").put("content","# Full skill"));
        JSONArray memories=new JSONArray().put(new JSONObject().put("id",MEMORY).put("text","Fixture memory").put("scope","global"));
        JSONObject preferences=new JSONObject().put("shell_example",new JSONObject().put("theme",
                new JSONObject().put("type","string").put("value","dark")));
        JSONObject continuations=new JSONObject().put("schema",1).put("conversations",new JSONObject());
        MigrationArchiveWriter.StickerArchive stickers=new MigrationArchiveWriter.StickerArchive();
        File archive=File.createTempFile("migration-test-",".zip",context.getCacheDir());
        try {
            MigrationArchiveWriter.writeArchive(archive,records,skills,memories,preferences,continuations,stickers);
            try(LegacyBackupArchive restored=LegacyBackupArchive.extract(new ByteArrayInputStream(java.nio.file.Files.readAllBytes(archive.toPath())),context.getCacheDir())) {
                assertTrue(restored.hasContent());
                assertArrayEquals(binary,LegacyBackupArchive.bytes(restored.records.get("attachment-source-"+MEMORY)));
                JSONObject config=LegacyBackupArchive.json(restored.records.get("config-"+SCOPE));
                assertEquals("dark",config.getString("theme"));
                assertTrue(config.getJSONObject("nested").getBoolean("enabled"));
                assertEquals("api",config.getString("mode"));assertFalse(config.has("key"));assertFalse(config.has("api_key"));assertEquals("private",config.getString("baseUrl"));
                assertEquals("user-setting",config.getJSONObject("nested").getJSONObject("headers").getString("Authorization"));
                assertEquals("dark",restored.data.getJSONObject("preferences").getJSONObject("shell_example").getJSONObject("theme").getString("value"));
                assertEquals(0,restored.data.getJSONObject("continuations").getJSONObject("conversations").length());
                assertEquals(0,restored.data.getJSONArray("stickers").length());
                assertEquals(SKILL,restored.data.getJSONArray("skills").getJSONObject(0).getString("id"));
                assertEquals("Fixture memory",restored.data.getJSONArray("memories").getJSONObject(0).getString("text"));
            }
        } finally { archive.delete(); }
    }

    @Test public void rejectsUnknownVaultRecordsInsteadOfSilentlyDroppingThem() throws Exception {
        File archive=File.createTempFile("migration-invalid-",".zip",RuntimeEnvironment.getApplication().getCacheDir());
        try {
            Map<String,byte[]> records=new LinkedHashMap<>();records.put("api-secret-"+SCOPE,new byte[]{1});
            try { MigrationArchiveWriter.writeArchive(archive,records,new JSONArray(),new JSONArray(),new JSONObject(),new JSONObject().put("schema",1).put("conversations",new JSONObject()),new MigrationArchiveWriter.StickerArchive()); fail("unknown record accepted"); }
            catch(java.io.IOException expected) { assertTrue(expected.getMessage().contains("备份记录无效")); }
        } finally { archive.delete(); }
    }
    @Test public void pagedApiHistoryIsMaterializedAndNestedKeysAreRemoved() throws Exception {
        String page="chat-page-11111111-1111-1111-1111-111111111111";
        JSONObject session=new JSONObject().put("id","chat-1").put("title","Conversation");
        JSONObject data=new JSONObject().put("schema",1).put("counter",1).put("sessions",new JSONObject().put("chat-1",session));
        JSONObject root=new JSONObject().put("schema",2).put("data",data).put("entries",new JSONObject().put("chat-1",
                new JSONObject().put("count",2).put("keys",new JSONArray().put(page))));
        Map<String,byte[]> pages=new LinkedHashMap<>();
        pages.put(page,"[{\"id\":1,\"text\":\"first\"},{\"id\":2,\"text\":\"second\"}]".getBytes(StandardCharsets.UTF_8));
        JSONObject archive=new JSONObject(new String(MigrationArchiveWriter.materializeApiSessions(root.toString().getBytes(StandardCharsets.UTF_8),pages),StandardCharsets.UTF_8));
        assertEquals(1,archive.getInt("schema"));assertEquals(2,archive.getJSONObject("sessions").getJSONObject("chat-1").getJSONArray("messages").length());
        JSONObject nested=new JSONObject().put("apiKey","hidden").put("endpoint","https://example.invalid").put("settings",new JSONArray().put(new JSONObject().put("api_key","hidden").put("color","blue")));
        JSONObject clean=new JSONObject(new String(MigrationArchiveWriter.sanitizeConfig(nested.toString().getBytes(StandardCharsets.UTF_8)),StandardCharsets.UTF_8));
        assertFalse(clean.has("apiKey"));assertEquals("https://example.invalid",clean.getString("endpoint"));
        assertFalse(clean.getJSONArray("settings").getJSONObject(0).has("api_key"));
        assertEquals("blue",clean.getJSONArray("settings").getJSONObject(0).getString("color"));
    }
}
