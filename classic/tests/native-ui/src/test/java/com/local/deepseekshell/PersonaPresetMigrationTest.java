package com.local.deepseekshell;

import android.app.Activity;
import android.content.*;
import android.net.Uri;
import java.nio.file.*;
import java.util.zip.*;
import org.json.*;
import org.junit.*;
import org.junit.runner.RunWith;
import org.robolectric.*;
import org.robolectric.annotation.Config;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class) @Config(manifest=Config.NONE,sdk=28)
public class PersonaPresetMigrationTest {
  static void assets(Context context) throws Exception {
    context.getSharedPreferences("shell_skills_v1",0).edit().clear().commit();
    java.io.File skills=new java.io.File(context.getFilesDir(),"skills");
    java.io.File[] stored=skills.listFiles();if(stored!=null)for(java.io.File file:stored)java.nio.file.Files.deleteIfExists(file.toPath());
    Path packaged=Files.createTempFile("shell-persona-presets-", ".apk");packaged.toFile().deleteOnExit();
    try(ZipOutputStream zip=new ZipOutputStream(Files.newOutputStream(packaged))){
      for(String name:new String[]{"builtin_skills/writing.md","builtin_skills/mored.md","builtin_prompt_roleplay.txt","builtin_prompt_cold.txt","builtin_prompt_armor.md"}){
        zip.putNextEntry(new ZipEntry("assets/"+name));zip.write(Files.readAllBytes(Paths.get("../../stable-src-1.1.9/assets/"+name)));zip.closeEntry();
      }
    }
    java.lang.reflect.Method add=android.content.res.AssetManager.class.getDeclaredMethod("addAssetPath",String.class);
    assertTrue((Integer)add.invoke(context.getAssets(),packaged.toString())>0);
  }
  @Test public void localRolesRotateIndependentlyAndDeletionClearsBoth() throws Exception {
    Context c=RuntimeEnvironment.getApplication();
    JSONObject ai=PersonaStore.saveLocal(c,null,"助手角色","assistant original\n正文"),user=PersonaStore.saveLocal(c,null,"用户角色","user original");
    String aiId=ai.getString("id"),userId=user.getString("id");
    assertEquals("",PersonaStore.selectedId(c));assertEquals("",InformationStore.userPersonaId(c));
    PersonaStore.select(c,aiId);InformationStore.select(c,userId);
    JSONObject before=PersonaStore.attachment(c);
    assertTrue(before.getJSONObject("file").getString("content").endsWith("assistant original\n正文"));
    assertTrue(InformationStore.attachment(c).getJSONObject("file").getString("content").endsWith("user original"));
    PersonaStore.saveLocal(c,aiId,"修改助手","assistant changed");
    assertEquals(userId,InformationStore.userPersonaId(c));assertNotEquals(before.getString("token"),PersonaStore.attachment(c).getString("token"));
    PersonaStore.remove(c,aiId);assertTrue(PersonaStore.attachment(c).getBoolean("empty"));assertEquals(userId,InformationStore.userPersonaId(c));
    PersonaStore.select(c,userId);PersonaStore.remove(c,userId);
    assertEquals("",PersonaStore.selectedId(c));assertEquals("",InformationStore.userPersonaId(c));assertEquals(0,PersonaStore.list(c).length());
  }
  @Test public void invalidLocalEditsCannotOverwriteMarketOrStoredPersonas() throws Exception {
    Context c=RuntimeEnvironment.getApplication();
    PersonaStore.savePersona(c,new JSONObject().put("id","ABC232").put("prompt","market original"),false);
    for(String[] input:new String[][]{{"ABC232","market overwrite","bad"},{""," ","bad"},{"","valid"," "}}){
      try{PersonaStore.saveLocal(c,input[0],input[1],input[2]);fail("invalid local edit accepted");}catch(IllegalArgumentException expected){}
    }
    assertEquals("market original",PersonaData.find(PersonaStore.list(c),"ABC232").getString("prompt"));assertEquals(1,PersonaStore.list(c).length());
  }
  @Test public void builtinSkillsSeedOnceAndKeepEditsDeletionsAndExistingEntries() throws Exception {
    Context c=RuntimeEnvironment.getApplication();assets(c);
    SkillStore.installBuiltins(c);assertFalse(LegacyBackupMigration.hasLocalData(c,new BackupMigrationTest.Vault(),"fixture"));
    JSONObject original=SkillStore.save(c,null,"existing","# Existing\noriginal","local");
    JSONArray first=SkillStore.list(c);assertEquals(3,first.length());
    assertEquals("写作文笔",first.getJSONObject(0).getString("name"));assertEquals("提升银商",first.getJSONObject(1).getString("name"));
    assertEquals(original.getString("id"),first.getJSONObject(2).getString("id"));
    String writing=first.getJSONObject(0).getString("id"),mored=first.getJSONObject(1).getString("id");
    assertEquals(Files.readString(Paths.get("../../stable-src-1.1.9/assets/builtin_skills/writing.md")),SkillStore.read(c,writing,SkillStore.MAX_BYTES));
    SkillStore.save(c,writing,"my edit","# Edited\nretained","builtin");SkillStore.delete(c,mored);
    SkillStore.installBuiltins(c);JSONArray after=SkillStore.list(c);assertEquals(2,after.length());assertEquals("my edit",after.getJSONObject(0).getString("name"));
    assertEquals("# Edited\nretained",SkillStore.read(c,writing,SkillStore.MAX_BYTES));assertEquals("# Existing\noriginal",SkillStore.read(c,original.getString("id"),SkillStore.MAX_BYTES));
    assertTrue(LegacyBackupMigration.hasLocalData(c,new BackupMigrationTest.Vault(),"fixture"));
  }
  @Test public void originalPairAndRemovedCatalogAreResolvedWithoutWritingPreset() throws Exception {
    Activity a=Robolectric.buildActivity(Activity.class).setup().get();assets(a);
    JSONObject c=new JSONObject().put("promptEnabled",true).put("promptSource","server").put("promptId",BuiltinPromptResources.PAIR);
    JSONArray files=BuiltinPromptResources.resolve(a,c).getJSONArray("files");assertEquals(2,files.length());
    assertEquals("第一代破甲.txt",files.getJSONObject(0).getString("name"));assertEquals("不冷漠.txt",files.getJSONObject(1).getString("name"));
    assertEquals(PromptTurnState.asset(a,"builtin_prompt_roleplay.txt"),files.getJSONObject(0).getString("content"));assertEquals(PromptTurnState.asset(a,"builtin_prompt_cold.txt"),files.getJSONObject(1).getString("content"));
    c.put("promptId",BuiltinPromptResources.REMOVED_WRITING).put("promptWritingEnabled",true).put("promptWritingToken","legacy");
    BuiltinPromptResources.applySelection(a,c);assertFalse(c.getBoolean("promptEnabled"));assertFalse(c.has("promptWritingEnabled"));assertFalse(c.has("promptWritingToken"));
    JSONObject patch=new JSONObject().put("presets",new JSONArray().put(new JSONObject().put("id",BuiltinPromptResources.REMOVED_WRITING).put("title","legacy").put("content","legacy")));
    JSONObject catalog=BuiltinPromptResources.overlayCatalog(new JSONObject().put("prompts",new JSONArray()),patch);
    assertEquals(1,catalog.getJSONArray("prompts").length());assertEquals(BuiltinPromptResources.ID,catalog.getJSONArray("prompts").getJSONObject(0).getString("id"));a.finish();
  }
  @Test public void attachmentPickerKeepsAllSelectedUrisAboveOldLimit() {
    Activity a=Robolectric.buildActivity(Activity.class).setup().get();
    ClipData clips=ClipData.newUri(a.getContentResolver(),"files",Uri.parse("content://fixture/0"));
    for(int i=1;i<1601;i++)clips.addItem(new ClipData.Item(Uri.parse("content://fixture/"+i)));
    Intent data=new Intent();data.setClipData(clips);
    Uri[] result=AttachmentPicker.parseResult(a,Activity.RESULT_OK,data);assertEquals(1601,result.length);assertEquals(Uri.parse("content://fixture/1600"),result[1600]);
    assertNull(AttachmentPicker.parseResult(a,Activity.RESULT_CANCELED,data));a.finish();
  }
}
