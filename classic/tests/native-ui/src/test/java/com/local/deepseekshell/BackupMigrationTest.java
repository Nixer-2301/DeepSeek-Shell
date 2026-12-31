package com.local.deepseekshell;
import android.content.Context;
import org.json.*;
import java.io.*;
import java.util.*;
import java.util.zip.*;
import java.nio.charset.StandardCharsets;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.RuntimeEnvironment;
import org.robolectric.annotation.Config;
import static org.junit.Assert.*;
import static com.local.deepseekshell.MarketLayoutTest.trace;

@RunWith(RobolectricTestRunner.class) @Config(manifest=Config.NONE,sdk=28)
public class BackupMigrationTest {
  @org.junit.Before public void assets() throws Exception {Context c=RuntimeEnvironment.getApplication();PersonaPresetMigrationTest.assets(c);c.getSharedPreferences("shell_memories_v1",0).edit().clear().commit();}
  static final String OLD="a".repeat(40), CURRENT="b".repeat(40), MEMORY="11111111-1111-1111-1111-111111111111",SKILL="22222222-2222-2222-2222-222222222222";
  public static final class Vault {
    final Map<String,byte[]> files=new LinkedHashMap<>();
    public String d(String key){byte[] v=files.get(key);return v==null?null:new String(v,StandardCharsets.UTF_8);}
    public byte[] e(String key){return files.get(key);}
    public void f(String key,String value){files.put(key,value.getBytes(StandardCharsets.UTF_8));}
    public void g(String key,byte[] value){files.put(key,value);}
  }
  static byte[] zip(Map<String,String> records,JSONObject data,String extra) throws Exception {
    ByteArrayOutputStream bytes=new ByteArrayOutputStream();
    try(ZipOutputStream z=new ZipOutputStream(bytes)){
      put(z,"manifest.json",new JSONObject().put("schema",1).put("records",new JSONArray(records.keySet())).toString());put(z,"data.json",data.toString());
      for(Map.Entry<String,String> e:records.entrySet())put(z,"vault/"+e.getKey()+".json",e.getValue());
      if(extra!=null)put(z,extra,"{}");
    }return bytes.toByteArray();
  }
  static void put(ZipOutputStream z,String name,String value)throws Exception{z.putNextEntry(new ZipEntry(name));z.write(value.getBytes(StandardCharsets.UTF_8));z.closeEntry();}
  static JSONObject data()throws Exception{return new JSONObject().put("schema",1).put("skills",new JSONArray().put(new JSONObject().put("id",SKILL).put("name","Fixture skill").put("content","# safe fixture")))
    .put("memories",new JSONArray().put(new JSONObject().put("id",MEMORY).put("text","Fixture memory").put("source","ai").put("createdAt",1234)))
    .put("preferences",new JSONObject().put("shell_migration_fixture",new JSONObject().put("theme",new JSONObject().put("type","string").put("value","dark"))))
    .put("continuations",new JSONObject().put("schema",1).put("conversations",new JSONObject())).put("stickers",new JSONArray());}
  static Map<String,String> records() throws Exception {
    Map<String,String> r=new LinkedHashMap<>();
    r.put("api-sessions-"+OLD,"{\"schema\":1,\"counter\":9,\"sessions\":{\"imported\":{\"id\":\"imported\",\"messages\":[]}}}");
    r.put("official-retention-"+OLD,"{\"schema\":1,\"records\":{\"old-official\":{\"text\":\"fixture\"}}}");
    r.put("config-"+OLD,"{\"mode\":\"api\",\"prompt\":\"restored prompt\",\"key\":\"do-not-import\"}");return r;
  }
  @Test public void unzipThenRestoreMergesWithoutOverwriteAndIsIdempotent()throws Exception{
    Context c=RuntimeEnvironment.getApplication();Vault vault=new Vault();
    vault.f("api-sessions-"+CURRENT,"{\"schema\":1,\"counter\":3,\"sessions\":{\"keep\":{\"messages\":[]}}}");
    vault.f("config-"+CURRENT,"{\"mode\":\"official\",\"prompt\":\"\",\"key\":\"existing-fixture\"}");
    File staged;
    try(LegacyBackupArchive b=LegacyBackupArchive.extract(new ByteArrayInputStream(zip(records(),data(),null)),c.getCacheDir())){
      staged=b.directory;assertTrue(new File(staged,"data.json").isFile());assertTrue(b.hasContent());
      int count=LegacyBackupMigration.restore(c,vault,CURRENT,new JSONObject().put("prompt",""),b);
      JSONObject api=new JSONObject(vault.d("api-sessions-"+CURRENT));assertEquals(2,api.getJSONObject("sessions").length());assertTrue(api.getJSONObject("sessions").has("keep"));assertEquals(9,api.getInt("counter"));
      JSONObject config=new JSONObject(vault.d("config-"+CURRENT));assertEquals("restored prompt",config.getString("prompt"));assertEquals("official",config.getString("mode"));assertEquals("existing-fixture",config.getString("key"));
      assertTrue(new JSONObject(vault.d("official-retention-"+CURRENT)).getJSONObject("records").has("old-official"));
      assertEquals("dark",c.getSharedPreferences("shell_migration_fixture",0).getString("theme",""));
      assertEquals(1,MemoryStore.list(c).length());assertEquals("ai",MemoryStore.list(c).getJSONObject(0).getString("source"));assertEquals(3,SkillStore.list(c).length());
      assertEquals(0,LegacyBackupMigration.restore(c,vault,CURRENT,new JSONObject().put("prompt",""),b));
      trace("H4","post-fix-zip-restore","\"runId\":\"post-fix\",\"extractedBeforeImport\":true,\"importedRecords\":"+count+",\"existingPreserved\":true,\"repeatImportAddsNothing\":true,\"memoryAndSkillsRestored\":true");
    }assertFalse(staged.exists());
  }
  @Test public void corruptAndTraversingArchivesCannotWriteVault()throws Exception{
    Context c=RuntimeEnvironment.getApplication();
    for(String path:new String[]{"../escape.json","/absolute.json","vault/../../escape.json","vault/secret-token.json"}){
      try{LegacyBackupArchive.extract(new ByteArrayInputStream(zip(records(),data(),path)),c.getCacheDir());fail("unsafe path accepted");}catch(IOException expected){}
    }
    try{LegacyBackupArchive.extract(new ByteArrayInputStream(new byte[]{1,2,3}),c.getCacheDir());fail("corrupt ZIP accepted");}catch(Exception expected){}
    Vault vault=new Vault();vault.f("api-sessions-"+CURRENT,"{damaged-original");
    try(LegacyBackupArchive b=LegacyBackupArchive.extract(new ByteArrayInputStream(zip(records(),data(),null)),c.getCacheDir())){
      try{LegacyBackupMigration.restore(c,vault,CURRENT,new JSONObject(),b);fail("damaged local store overwritten");}catch(JSONException expected){}
      assertEquals("{damaged-original",vault.d("api-sessions-"+CURRENT));
    }
    trace("H4","post-fix-invalid-archives","\"runId\":\"post-fix\",\"pathTraversalRejected\":true,\"corruptionPreserved\":true");
  }
  @Test public void emptySessionIsNotSavedUserData()throws Exception{
    Context c=RuntimeEnvironment.getApplication();Vault v=new Vault();
    v.f("api-sessions-"+CURRENT,"{\"schema\":1,\"counter\":17}");
    assertFalse(LegacyBackupMigration.hasLocalData(c,v,CURRENT));
    v.f("api-sessions-"+CURRENT,"{\"schema\":1,\"counter\":1,\"sessions\":{\"empty\":{\"title\":\"新对话\",\"messages\":[]}}}");
    assertFalse(LegacyBackupMigration.hasLocalData(c,v,CURRENT));
    v.f("api-sessions-"+CURRENT,"{\"schema\":1,\"sessions\":{\"real\":{\"messages\":[{\"role\":\"USER\",\"content\":\"fixture\"}]}}}");
    assertTrue(LegacyBackupMigration.hasLocalData(c,v,CURRENT));
  }
}
