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
  @Test public void longerBackupExtendsOnlyAnIdenticalHistoryAndMergesAttachmentIds() throws Exception {
    Context c=RuntimeEnvironment.getApplication();Vault vault=new Vault();
    String api="api-sessions-"+CURRENT,index="attachments-"+CURRENT;
    JSONArray messages=new JSONArray();
    for(int i=1;i<=4;i++)messages.put(new JSONObject().put("message_id",i).put("content","text "+i));
    JSONObject row=new JSONObject().put("id","same").put("title","backup").put("messages",messages)
        .put("version",3).put("current_message_id",4);
    JSONObject source=new JSONObject().put("schema",1).put("counter",4).put("sessions",new JSONObject().put("same",row));
    JSONObject local=new JSONObject(source.toString());
    JSONObject reordered=new JSONObject().put("content","text 1").put("message_id",1);
    local.getJSONObject("sessions").getJSONObject("same").put("messages",new JSONArray().put(reordered).put(messages.get(1)))
        .put("title","local").put("version",2).put("current_message_id",2);
    vault.f(api,local.toString());
    vault.f(index,new JSONObject().put(MEMORY,new JSONObject().put("name","keep")).toString());
    Map<String,String> records=new LinkedHashMap<>();
    records.put("api-sessions-"+OLD,source.toString());
    records.put("attachments-"+OLD,new JSONObject().put(MEMORY,new JSONObject().put("name","old"))
        .put(SKILL,new JSONObject().put("name","new")).toString());
    records.put("attachment-content-"+SKILL,"{\"text\":\"new\"}");
    try(LegacyBackupArchive b=LegacyBackupArchive.extract(new ByteArrayInputStream(zip(records,emptyData(),null)),c.getCacheDir())){
      assertEquals(3,LegacyBackupMigration.restore(c,vault,CURRENT,new JSONObject(),b));
      JSONObject result=new JSONObject(vault.d(api)).getJSONObject("sessions").getJSONObject("same");
      assertEquals(4,result.getJSONArray("messages").length());assertEquals(4,result.getInt("current_message_id"));
      assertEquals("local",result.getString("title"));assertEquals(3,result.getInt("version"));
      JSONObject attachments=new JSONObject(vault.d(index));
      assertEquals("keep",attachments.getJSONObject(MEMORY).getString("name"));
      assertEquals("new",attachments.getJSONObject(SKILL).getString("name"));
      assertNotNull(vault.d("attachment-content-"+SKILL));
      assertEquals(0,LegacyBackupMigration.restore(c,vault,CURRENT,new JSONObject(),b));
    }
  }
  @Test public void conflictingMessageIdsKeepBothTreesWithoutDuplicatingOnRetry() throws Exception {
    JSONObject local=new JSONObject("{\"sessions\":{\"chat\":{\"id\":\"chat\",\"messages\":[{\"message_id\":1,\"content\":\"local\"}]}}}");
    JSONObject incoming=new JSONObject(local.toString().replace("local","backup"));
    JSONObject restored=LegacyBackupArchive.merge(local,new JSONObject(incoming.toString()));
    JSONObject rows=restored.getJSONObject("sessions");
    assertEquals(2,rows.length());
    for(Iterator<String> it=rows.keys();it.hasNext();){
      String id=it.next();JSONObject row=rows.getJSONObject(id);
      assertEquals(id,row.getString("id"));
      assertEquals(id.equals("chat")?"local":"backup",row.getJSONArray("messages").getJSONObject(0).getString("content"));
    }
    assertEquals(restored.toString(),LegacyBackupArchive.merge(restored,incoming).toString());
  }
  private static JSONObject branchArchive(String text,int length,boolean sessionsFirst)throws Exception{
    JSONArray messages=new JSONArray();
    for(int i=1;i<=length;i++)messages.put(sessionsFirst
        ?new JSONObject().put("message_id",i).put("content",text+i)
        :new JSONObject().put("content",text+i).put("message_id",i));
    JSONObject rows=new JSONObject().put("chat",new JSONObject().put("id","chat").put("messages",messages).put("current_message_id",length));
    JSONObject data=new JSONObject().put("schema",1).put("counter",length);
    if(sessionsFirst)data.put("sessions",rows);
    data.put("preinjections",new JSONObject().put("chat",new JSONObject().put("phase","complete")))
        .put("memoryRevisions",new JSONObject().put("chat",9))
        .put("withdrawnRevisionsSent",new JSONObject().put("chat","backup"))
        .put("contextCompactions",new JSONObject().put("chat",new JSONObject().put("summary","backup")))
        .put("memoryMaintenance",new JSONObject().put("chat",new JSONObject().put("reason","backup")));
    return data.put("sessions",rows);
  }
  private static String restoredBranch(JSONObject archive)throws Exception{
    JSONObject rows=archive.getJSONObject("sessions");
    assertEquals(2,rows.length());
    for(Iterator<String> it=rows.keys();it.hasNext();){
      String id=it.next();if(id.startsWith("shell-restore-"))return id;
    }
    throw new AssertionError("missing restored branch");
  }
  @Test public void branchSideDataFollowsRestoredIdRegardlessOfKeyOrder()throws Exception{
    JSONObject local=branchArchive("mine",1,true);
    local.put("preinjections",new JSONObject().put("chat",new JSONObject().put("userTitle","local")));
    local.put("memoryRevisions",new JSONObject().put("unrelated",5));
    local.getJSONObject("withdrawnRevisionsSent").put("chat","local");
    local.remove("contextCompactions");local.remove("memoryMaintenance");
    String before=local.toString();
    for(boolean first:new boolean[]{false,true}){
      JSONObject source=branchArchive("other",2,first);
      String original=source.toString();
      JSONObject merged=LegacyBackupArchive.merge(local,source);
      String copy=restoredBranch(merged);
      for(String field:new String[]{"preinjections","memoryRevisions","withdrawnRevisionsSent","contextCompactions","memoryMaintenance"}){
        JSONObject values=merged.getJSONObject(field);
        assertEquals(field+" leaked into original",local.has(field)?local.getJSONObject(field).optString("chat",""):"",values.optString("chat",""));
        assertEquals(field+" missing on copy",source.getJSONObject(field).get("chat").toString(),values.get(copy).toString());
      }
      assertEquals(5,merged.getJSONObject("memoryRevisions").getInt("unrelated"));
      assertEquals(before,local.toString());assertEquals(original,source.toString());
      assertEquals(merged.toString(),LegacyBackupArchive.merge(merged,branchArchive("other",2,!first)).toString());
    }
  }
  @Test public void longerBackupExtendsTheRestoredBranchWithoutAnotherCopy()throws Exception{
    JSONObject local=branchArchive("mine",1,true),backup=branchArchive("other",1,false);
    local.remove("memoryMaintenance");backup.remove("memoryMaintenance");
    JSONObject once=LegacyBackupArchive.merge(local,backup);
    String copy=restoredBranch(once);
    JSONObject longer=LegacyBackupArchive.merge(once,branchArchive("other",3,true));
    assertEquals(copy,restoredBranch(longer));
    JSONObject rows=longer.getJSONObject("sessions");
    assertEquals(3,rows.getJSONObject(copy).getJSONArray("messages").length());
    assertEquals(3,rows.getJSONObject(copy).getInt("current_message_id"));
    assertEquals(local.getJSONObject("sessions").getJSONObject("chat").toString(),rows.getJSONObject("chat").toString());
    assertFalse(longer.getJSONObject("memoryMaintenance").has("chat"));
    assertEquals("backup",longer.getJSONObject("memoryMaintenance").getJSONObject(copy).getString("reason"));
    assertEquals(longer.toString(),LegacyBackupArchive.merge(longer,backup).toString());
  }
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
  public static class RestoreHost extends android.app.Activity {final String dataScope=CURRENT; JSONObject config;}
  @Test public void failedWriteDoesNotMixSnapshotsAndRetryIsIdempotent()throws Exception{
    RestoreHost host=org.robolectric.Robolectric.buildActivity(RestoreHost.class).setup().get();
    class InterruptibleVault {
      final Vault data=new Vault();boolean fail=true;
      public String d(String key){return data.d(key);}
      public void f(String key,String text)throws IOException{
        if(fail&&key.startsWith("official-retention-"))throw new IOException("fixture write failure");
        data.f(key,text);
      }
    }
    InterruptibleVault vault=new InterruptibleVault();
    File dir=host.getCacheDir();
    File newer=new File(dir,"DeepSeek-Shell-Free-20261227.zip"),older=new File(dir,"DeepSeek-Shell-Free-20261226.zip");
    byte[] bytes=zip(records(),emptyData(),null);
    java.nio.file.Files.write(newer.toPath(),bytes);
    java.nio.file.Files.write(older.toPath(),zip(Collections.singletonMap("config-"+OLD,"{\"prompt\":\"stale\"}"),emptyData(),null));
    android.content.SharedPreferences state=host.getSharedPreferences("shell_legacy_zip_restore_v1",0);
    try{
      LegacyBackupMigration.restoreCandidates(host,vault,CURRENT,LegacyBackupMigration.candidates(dir));
      assertNotNull(vault.d("api-sessions-"+CURRENT));
      assertNull(vault.d("config-"+CURRENT));
      assertFalse(state.getBoolean("complete",false));
      vault.fail=false;
      try(LegacyBackupArchive b=LegacyBackupArchive.extract(new ByteArrayInputStream(bytes),host.getCacheDir())){
        assertEquals(2,LegacyBackupMigration.restore(host,vault,CURRENT,new JSONObject(),b));
        assertEquals(0,LegacyBackupMigration.restore(host,vault,CURRENT,new JSONObject(),b));
        assertEquals("restored prompt",new JSONObject(vault.d("config-"+CURRENT)).getString("prompt"));
      }
    }finally{newer.delete();older.delete();host.finish();}
  }
  @Test public void fullStickerLibraryDoesNotApplyRolesOrFallBackToAnOlderZip()throws Exception{
    RestoreHost host=org.robolectric.Robolectric.buildActivity(RestoreHost.class).setup().get();
    Vault vault=new Vault();
    JSONArray full=new JSONArray();
    for(int i=0;i<StickerLibraryStore.MAX_ITEMS;i++)full.put(new JSONObject().put("id",UUID.randomUUID().toString()).put("bytes",PNG.length));
    File index=new File(host.getNoBackupFilesDir(),"sticker-library-v1.json");
    java.nio.file.Files.write(index.toPath(),full.toString().getBytes(StandardCharsets.UTF_8));
    File dir=host.getCacheDir();
    File newer=new File(dir,"DeepSeek-Shell-Free-20261227.zip"),older=new File(dir,"DeepSeek-Shell-Free-20261226.zip");
    java.nio.file.Files.write(newer.toPath(),migrationZip(PNG,true,personas()));
    java.nio.file.Files.write(older.toPath(),zip(records(),emptyData(),null));
    android.content.SharedPreferences state=host.getSharedPreferences("shell_legacy_zip_restore_v1",0);
    try{
      LegacyBackupMigration.restoreCandidates(host,vault,CURRENT,LegacyBackupMigration.candidates(dir));
      assertTrue(vault.files.isEmpty());assertEquals(0,PersonaStore.list(host).length());
      assertFalse(state.getBoolean("complete",false));
      assertTrue(newer.exists()&&older.exists());
      org.robolectric.shadows.ShadowLooper.shadowMainLooper().idle();
      assertTrue(org.robolectric.shadows.ShadowToast.getTextOfLatestToast().contains("未完成"));
    }finally{newer.delete();older.delete();index.delete();host.finish();}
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
