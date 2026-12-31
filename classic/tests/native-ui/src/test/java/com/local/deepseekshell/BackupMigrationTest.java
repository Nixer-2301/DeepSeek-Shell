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
    .put("memories",new JSONArray().put(new JSONObject().put("id",MEMORY).put("text","Fixture memory").put("source","ai").put("createdAt",1234)));}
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
      assertFalse(b.data.has("preferences"));assertFalse(b.data.has("continuations"));assertFalse(b.data.has("stickers"));
      assertTrue(b.stickerFiles.isEmpty());
      int count=LegacyBackupMigration.restore(c,vault,CURRENT,new JSONObject().put("prompt",""),b);
      JSONObject api=new JSONObject(vault.d("api-sessions-"+CURRENT));assertEquals(2,api.getJSONObject("sessions").length());assertTrue(api.getJSONObject("sessions").has("keep"));assertEquals(9,api.getInt("counter"));
      JSONObject config=new JSONObject(vault.d("config-"+CURRENT));assertEquals("restored prompt",config.getString("prompt"));assertEquals("official",config.getString("mode"));assertEquals("existing-fixture",config.getString("key"));
      assertTrue(new JSONObject(vault.d("official-retention-"+CURRENT)).getJSONObject("records").has("old-official"));
      assertEquals(1,MemoryStore.list(c).length());assertEquals("ai",MemoryStore.list(c).getJSONObject(0).getString("source"));assertEquals(3,SkillStore.list(c).length());
      assertEquals(0,LegacyBackupMigration.restore(c,vault,CURRENT,new JSONObject().put("prompt",""),b));
      trace("H4","post-fix-zip-restore","\"runId\":\"post-fix\",\"extractedBeforeImport\":true,\"importedRecords\":"+count+",\"existingPreserved\":true,\"repeatImportAddsNothing\":true,\"memoryAndSkillsRestored\":true");
    }assertFalse(staged.exists());
  }
  private static final String STICKER="33333333-3333-4333-8333-333333333333";
  private static final byte[] PNG=Base64.getDecoder().decode("iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII=");
  private static JSONObject setting(Object value)throws Exception{
    return new JSONObject().put("type",value instanceof Boolean?"boolean":"string").put("value",value);
  }
  private static JSONObject emptyData()throws Exception{
    return new JSONObject().put("schema",1).put("skills",new JSONArray()).put("memories",new JSONArray());
  }
  private static void restoreSettings(Context c,JSONObject settings)throws Exception{
    Vault vault=new Vault();
    byte[] bytes=zip(Collections.emptyMap(),emptyData().put("preferences",settings),null);
    try(LegacyBackupArchive b=LegacyBackupArchive.extract(new ByteArrayInputStream(bytes),c.getCacheDir())){
      assertTrue(b.hasContent());
      LegacyBackupMigration.restore(c,vault,CURRENT,new JSONObject(),b);
      assertEquals(0,LegacyBackupMigration.restore(c,vault,CURRENT,new JSONObject(),b));
    }
  }
  @Test public void appearanceOnlyIsNotEmptyAndLocalImageWins()throws Exception{
    Context c=RuntimeEnvironment.getApplication();
    for(String kind:new String[]{"background-","ball-image-"}){
      ByteArrayOutputStream bytes=new ByteArrayOutputStream();
      try(ZipOutputStream out=new ZipOutputStream(bytes)){
        put(out,"manifest.json",new JSONObject().put("schema",1).put("records",new JSONArray().put(kind+OLD)).toString());
        put(out,"data.json",emptyData().toString());
        out.putNextEntry(new ZipEntry("vault/"+kind+OLD+".bin"));out.write(PNG);out.closeEntry();
      }
      try(LegacyBackupArchive b=LegacyBackupArchive.extract(new ByteArrayInputStream(bytes.toByteArray()),c.getCacheDir())){
        Vault v=new Vault();assertTrue(b.hasContent());
        assertEquals(1,LegacyBackupMigration.restore(c,v,CURRENT,new JSONObject(),b));
        assertArrayEquals(PNG,v.e(kind+CURRENT));
        byte[] local={1,2,3};v.g(kind+CURRENT,local);
        assertEquals(0,LegacyBackupMigration.restore(c,v,CURRENT,new JSONObject(),b));
        assertArrayEquals(local,v.e(kind+CURRENT));
      }
    }
  }
  private static final String LOCAL="LOCAL-11111111-1111-4111-8111-111111111111";
  private static JSONObject personas()throws Exception{
    JSONObject local=new JSONObject().put("id",LOCAL).put("local",true).put("title","Role")
        .put("prompt","  AI original\nsecond line  ").put("savedAt",1234);
    JSONObject market=new JSONObject().put("id","ABC232").put("prompt","User role").put("version","2");
    JSONArray items=new JSONArray().put(local).put(market).put(market);
    return new JSONObject().put(InformationStore.PREFS,new JSONObject().put("user_persona",setting("ABC232"))
        .put("user_persona_text",setting("Custom fallback")).put("user_name",setting("User"))
        .put("assistant_name",setting("AI")).put("user_avatar",setting("avatar A")).put("assistant_avatar",setting("avatar B")))
        .put(PersonaStore.PREFS,new JSONObject().put("selected",setting(LOCAL)).put("items",setting(items.toString())));
  }
  @Test public void rolesMergeIntoExistingLibraryBeforeIndependentSelections()throws Exception{
    Context c=RuntimeEnvironment.getApplication();
    String id=PersonaStore.saveLocal(c,null,"Keep","Local only").getString("id");
    InformationStore.prefs(c).edit().putString("user_name","").putString("user_persona","").commit();
    restoreSettings(c,personas());
    assertEquals(3,PersonaStore.list(c).length());assertTrue(PersonaStore.contains(c,id));
    assertEquals(LOCAL,PersonaStore.selectedId(c));assertEquals(1234,PersonaStore.selected(c).getLong("savedAt"));
    assertEquals("  AI original\nsecond line  ",PersonaStore.selected(c).getString("prompt"));
    assertTrue(PersonaStore.attachment(c).getJSONObject("file").getString("content").endsWith("AI original\nsecond line"));
    assertEquals("2",InformationStore.selected(c).getString("version"));
    assertTrue(InformationStore.attachment(c).getJSONObject("file").getString("content").endsWith("User role"));
    assertEquals("User",InformationStore.state(c).getString("userName"));
    assertEquals("avatar B",InformationStore.state(c).getString("assistantAvatar"));
    InformationStore.select(c,"");
    assertTrue(InformationStore.attachment(c).getJSONObject("file").getString("content").endsWith("Custom fallback"));
  }
  @Test public void currentRolesAndCustomTextTakePrecedenceOverImportedSelections()throws Exception{
    Context c=RuntimeEnvironment.getApplication();
    PersonaStore.savePersona(c,new JSONObject().put("id","ABC232").put("prompt","Locally edited"),true);
    InformationStore.prefs(c).edit().putString("user_persona_text","Current user").putString("user_name","Local").commit();
    restoreSettings(c,personas());
    assertTrue(PersonaStore.contains(c,LOCAL));assertEquals("Locally edited",PersonaStore.selectedPrompt(c));
    assertEquals("Local",InformationStore.state(c).getString("userName"));
    assertTrue(InformationStore.attachment(c).getJSONObject("file").getString("content").endsWith("Current user"));
    InformationStore.select(c,LOCAL);restoreSettings(c,personas());assertEquals(LOCAL,InformationStore.userPersonaId(c));
  }
  @Test public void missingRoleIdsCannotBecomeSelectionsAndDamagedLocalLibraryIsNotReset()throws Exception{
    Context c=RuntimeEnvironment.getApplication();JSONObject backup=personas();
    backup.getJSONObject(PersonaStore.PREFS).put("items",setting("[{\"id\":\"ABC232\",\"prompt\":false}]"));
    restoreSettings(c,backup);
    assertEquals("",PersonaStore.selectedId(c));assertEquals("",InformationStore.userPersonaId(c));
    assertTrue(InformationStore.attachment(c).getJSONObject("file").getString("content").endsWith("Custom fallback"));
    android.content.SharedPreferences prefs=c.getSharedPreferences(PersonaStore.PREFS,0);
    prefs.edit().putString("items","[broken").commit();
    restoreSettings(c,personas());assertEquals("[broken",prefs.getString("items",""));
  }
  @Test public void previouslyDanglingUserRoleCannotDisplaceAnActiveCustomDescription()throws Exception{
    Context c=RuntimeEnvironment.getApplication();
    InformationStore.prefs(c).edit().putString("user_persona","ABC232").putString("user_persona_text","Local text").commit();
    assertTrue(InformationStore.attachment(c).getJSONObject("file").getString("content").endsWith("Local text"));
    restoreSettings(c,personas());assertTrue(PersonaStore.contains(c,"ABC232"));
    assertTrue(InformationStore.attachment(c).getJSONObject("file").getString("content").endsWith("Local text"));
  }
  @Test public void emptyOnboardingRolesAndExistingEmptyLibraryAreSupported()throws Exception{
    Context c=RuntimeEnvironment.getApplication();
    c.getSharedPreferences(PersonaStore.PREFS,0).edit().putString("items","[]").putString("selected","").commit();
    JSONObject empty=new JSONObject().put("id",LOCAL).put("local",true).put("title","Blank role").put("prompt","");
    JSONObject library=new JSONObject().put("items",setting(new JSONArray().put(empty).toString())).put("selected",setting(LOCAL));
    restoreSettings(c,new JSONObject().put(PersonaStore.PREFS,library));
    assertEquals("Blank role",PersonaStore.selectedTitle(c));assertTrue(PersonaStore.attachment(c).getBoolean("empty"));
  }
  @Test public void onlyKnownSwitchesAreStagedAndLocalChoicesCannotBeOverwritten()throws Exception{
    Context c=RuntimeEnvironment.getApplication();
    android.content.SharedPreferences prefs=c.getSharedPreferences(LocalToolCatalog.PREFS,0);
    prefs.edit().putBoolean("enabled.query_contacts",false).putBoolean("enabled.get_time_info",true).commit();
    JSONObject flags=new JSONObject().put("enabled.calculate",setting(true)).put("enabled.query_contacts",setting(true))
        .put("enabled.get_time_info",setting(false)).put("enabled.hash_text",setting(false))
        .put("enabled.sms_send",setting(true)).put("enabled.get_device_info",setting("true"))
        .put("enabled.unknown",setting(true)).put("backend",setting("root"));
    JSONObject backup=new JSONObject().put(LocalToolCatalog.PREFS,flags);restoreSettings(c,backup);
    assertFalse(prefs.contains("backend"));assertFalse(prefs.contains("enabled.unknown"));assertFalse(prefs.contains("enabled.get_device_info"));
    assertFalse(LocalToolCatalog.enabled(c,"calculate"));assertFalse(prefs.getBoolean("enabled.hash_text",true));
    assertEquals(Set.of("calculate","sms_send"),LocalToolModules.pendingRestore(c));
    assertTrue(LocalToolModules.finishRestore(c,Set.of("calculate","query_contacts","unknown")));
    restoreSettings(c,backup);assertTrue(LocalToolModules.pendingRestore(c).isEmpty());
    assertTrue(LocalToolCatalog.enabled(c,"calculate"));assertTrue(LocalToolCatalog.enabled(c,"get_time_info"));
    assertFalse(LocalToolCatalog.enabled(c,"query_contacts"));assertFalse(LocalToolCatalog.enabled(c,"sms_send"));
  }
  private static byte[] migrationZip(byte[] image,boolean declare,JSONObject settings) throws Exception {
    JSONObject manifest=new JSONObject().put("schema",1).put("records",new JSONArray());
    if(declare)manifest.put("stickers",new JSONArray().put(STICKER));
    JSONObject item=new JSONObject().put("id",STICKER).put("name","Sticker").put("mime","image/png").put("bytes",PNG.length);
    JSONObject data=new JSONObject().put("schema",1).put("skills",new JSONArray()).put("memories",new JSONArray())
        .put("stickers",new JSONArray().put(item)).put("preferences",settings);
    ByteArrayOutputStream bytes=new ByteArrayOutputStream();
    try(ZipOutputStream z=new ZipOutputStream(bytes)){
      put(z,"manifest.json",manifest.toString());put(z,"data.json",data.toString());
      z.putNextEntry(new ZipEntry("stickers/"));z.closeEntry();
      if(image!=null){z.putNextEntry(new ZipEntry("stickers/"+STICKER+".img"));z.write(image);z.closeEntry();}
    }
    return bytes.toByteArray();
  }
  @Test public void schemaOneMigrationImportsImagesAndMissingSettingsOnly()throws Exception{
    Context c=RuntimeEnvironment.getApplication();Vault vault=new Vault();
    String group="shell_migration_fixture";
    android.content.SharedPreferences prefs=c.getSharedPreferences(group,0);
    prefs.edit().clear().putString("theme","local").commit();
    JSONObject flag=new JSONObject().put("type","boolean").put("value",true);
    JSONObject settings=new JSONObject().put(group,new JSONObject().put("visible",flag)
        .put("theme",new JSONObject().put("type","string").put("value","incoming")))
        .put("official_api_takeovers",new JSONObject().put("example",flag));
    try(LegacyBackupArchive b=LegacyBackupArchive.extract(new ByteArrayInputStream(migrationZip(PNG,true,settings)),c.getCacheDir())){
      assertTrue(b.hasContent());assertTrue(b.records.isEmpty());assertEquals(1,b.stickerFiles.size());
      assertEquals(2,LegacyBackupMigration.restore(c,vault,CURRENT,new JSONObject(),b));
      assertTrue(prefs.getBoolean("visible",false));assertEquals("local",prefs.getString("theme",""));
      assertFalse(c.getSharedPreferences("official_api_takeovers",0).contains("example"));
      assertEquals(0,LegacyBackupMigration.restore(c,vault,CURRENT,new JSONObject(),b));
    }
    assertEquals(1,StickerLibraryStore.list(c).length());
    assertArrayEquals(PNG,Base64.getDecoder().decode(StickerLibraryStore.image(c,STICKER).getString("base64")));
  }
  @Test public void incompleteOrCorruptImagesRejectTheArchiveBeforeRestore()throws Exception{
    Context c=RuntimeEnvironment.getApplication();
    for(byte[] archive:new byte[][]{migrationZip(null,true,null),migrationZip(PNG,false,null),migrationZip(new byte[PNG.length],true,null)}){
      try(LegacyBackupArchive ignored=LegacyBackupArchive.extract(new ByteArrayInputStream(archive),c.getCacheDir())){
        fail("invalid sticker archive accepted");
      }catch(IOException expected){}
    }
    assertEquals(0,StickerLibraryStore.list(c).length());
  }
  @Test public void credentialsAreNotRestoredFromNestedConfiguration()throws Exception{
    JSONObject input=new JSONObject("{\"nested\":[{\"api_key\":\"fixture\",\"token\":\"fixture\",\"theme\":\"dark\"}]}");
    JSONObject item=LegacyBackupArchive.mergeConfig(new JSONObject(),input,new JSONObject()).getJSONArray("nested").getJSONObject(0);
    assertEquals(1,item.length());assertEquals("dark",item.getString("theme"));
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
