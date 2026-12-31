package com.local.deepseekshell;

import android.util.Base64;
import java.nio.charset.StandardCharsets;
import org.json.JSONObject;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.RuntimeEnvironment;
import org.robolectric.annotation.Config;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class) @Config(manifest=Config.NONE,sdk=28)
public class BuiltinPromptTest {
  static String payload(JSONObject resources) throws Exception {
    String json=new JSONObject().put("schema",1).put("resources",resources).toString();
    return BuiltinPromptResources.PREFIX+Base64.encodeToString(json.getBytes(StandardCharsets.UTF_8),Base64.NO_WRAP)+"*/\n;";
  }
  @Test public void metadataAndPersonaCombinationRemainCompatible() throws Exception {
    JSONObject result=BuiltinPromptResources.result("fixture instructions");
    assertEquals(BuiltinPromptResources.ID,result.getString("deliveryId"));
    assertTrue(result.getString("revision").matches("[a-f0-9]{64}"));
    JSONObject merged=PersonaData.compose(result,new JSONObject().put("id","ABC232").put("prompt","fixture persona"));
    assertTrue(merged.getString("content").contains("fixture instructions"));
    assertTrue(merged.getString("content").contains("fixture persona"));
    assertFalse(result.getString("revision").equals(BuiltinPromptResources.result("changed").getString("revision")));
  }
  @Test public void payloadIsDataNotJavaScriptAndPreservesMarkdown() throws Exception {
    String text="# Fixture\nA */ B `code` {{Char}}\n中文";
    String payload=payload(new JSONObject().put(BuiltinPromptResources.ASSET,text));
    assertEquals(text,BuiltinPromptResources.parsePayload(payload,BuiltinPromptResources.ASSET));
    assertNull(BuiltinPromptResources.parsePayload("window.bad();",BuiltinPromptResources.ASSET));
    assertNull(BuiltinPromptResources.parsePayload(payload,"../config"));
  }
  @Test public void malformedOrUnauthorizedResourceIsRejected() throws Exception {
    for(String bad:new String[]{BuiltinPromptResources.PREFIX+"not-base64*/",payload(new JSONObject().put("../config","bad")),payload(new JSONObject().put(BuiltinPromptResources.ASSET,123)),payload(new JSONObject().put(BuiltinPromptResources.ASSET," "))}) {
      try {BuiltinPromptResources.parsePayload(bad,BuiltinPromptResources.ASSET);fail("bad payload accepted");}
      catch(Exception expected){}
    }
  }
  @Test public void disabledOrOtherSelectionsAreNotResolved() throws Exception {
    assertNull(BuiltinPromptResources.resolve(null,new JSONObject().put("promptEnabled",false).put("promptId",BuiltinPromptResources.ID)));
    assertNull(BuiltinPromptResources.resolve(null,new JSONObject().put("promptEnabled",true).put("promptSource","local-preset").put("promptId",BuiltinPromptResources.ID)));
    assertEquals("none",BuiltinPromptResources.resolve(null,new JSONObject().put("promptEnabled",true).put("promptId","other")).getString("source"));
  }
  @Test public void registryAddsReplacesAndDeletesWithoutTouchingBase() throws Exception {
    String added="11111111-1111-4111-8111-111111111111",removed="7f1d4b4e-3d5a-4b9c-8f21-6c2d9a7e5b14";
    org.json.JSONArray changes=new org.json.JSONArray()
      .put(new JSONObject().put("id",BuiltinPromptResources.ID).put("title","changed title").put("content","changed text"))
      .put(new JSONObject().put("id",added).put("title","new preset").put("content","new text"))
      .put(new JSONObject().put("id",removed).put("deleted",true));
    JSONObject patch=BuiltinPromptResources.validateEnvelope(new JSONObject().put("schema",2).put("presets",changes));
    JSONObject base=new JSONObject().put("prompts",new org.json.JSONArray()
      .put(new JSONObject().put("id",BuiltinPromptResources.ID).put("title",BuiltinPromptResources.TITLE))
      .put(new JSONObject().put("id",removed).put("title","quality")));
    JSONObject merged=BuiltinPromptResources.overlayCatalog(base,patch);
    assertEquals(2,merged.getJSONArray("prompts").length());
    assertEquals(BuiltinPromptResources.TITLE,merged.getJSONArray("prompts").getJSONObject(0).getString("title"));
    assertEquals(added,merged.getJSONArray("prompts").getJSONObject(1).getString("id"));
    assertEquals(BuiltinPromptResources.TITLE,base.getJSONArray("prompts").getJSONObject(0).getString("title"));
    assertFalse(BuiltinPromptResources.available(patch,removed));assertTrue(BuiltinPromptResources.available(patch,added));
    assertFalse(BuiltinPromptResources.available(null,added));
  }
  @Test public void duplicateAndMalformedRegistryAreRejected() throws Exception {
    JSONObject item=new JSONObject().put("id",BuiltinPromptResources.ID).put("title","fixture").put("content","text");
    for(org.json.JSONArray items:new org.json.JSONArray[]{new org.json.JSONArray().put(item).put(item),new org.json.JSONArray().put(new JSONObject().put("id","../asset").put("deleted",true)),new org.json.JSONArray().put(new JSONObject().put("id",BuiltinPromptResources.ID).put("deleted","yes"))}){
      try{BuiltinPromptResources.validateEnvelope(new JSONObject().put("schema",2).put("presets",items));fail("invalid registry accepted");}catch(Exception expected){}
    }
    try{BuiltinPromptResources.validateEnvelope(new JSONObject().put("schema",2).put("presets",new org.json.JSONArray().put(new JSONObject().put("id","7f1d4b4e-3d5a-4b9c-8f21-6c2d9a7e5b13").put("deleted",true))));fail("custom entry deleted");}catch(Exception expected){}
  }
  @Test public void removedSelectionBecomesEmptyButLocalUserPresetsArePreserved() throws Exception {
    JSONObject c=new JSONObject().put("promptEnabled",true).put("promptSource","server").put("promptId","11111111-1111-4111-8111-111111111111").put("customPrompt","keep");
    BuiltinPromptResources.applySelection(null,c);assertFalse(c.getBoolean("promptEnabled"));assertEquals("",c.getString("promptId"));assertEquals("keep",c.getString("customPrompt"));
    c.put("promptEnabled",true).put("promptSource","local-preset");BuiltinPromptResources.applySelection(null,c);assertTrue(c.getBoolean("promptEnabled"));
  }
  @Test public void aboutContainsOnlyRequestedReleaseNotesAndSource() throws Exception {
    android.content.Context app=RuntimeEnvironment.getApplication();
    android.content.pm.PackageInfo info=app.getPackageManager().getPackageInfo(app.getPackageName(),0);
    String about=AboutContent.text(app);
    assertFalse(about.contains("标准大模型宪法"));
    if(info.versionName!=null)assertTrue(about.contains(info.versionName+" · 内部版本 "));
    assertTrue(about.contains("内部版本 "+info.getLongVersionCode()+"\n"));
    String requested=new String(java.nio.file.Files.readAllBytes(java.nio.file.Paths.get("../../../update.txt")),java.nio.charset.StandardCharsets.UTF_8).replace("\r\n","\n").replace("\uFEFF", "").trim();
    assertTrue("About must preserve the owner-provided release notes",about.contains(requested));
    assertFalse(about.contains("更新记录"));assertFalse(about.contains("1.1.9-fix-6"));
  }
  @Test public void absentOrUnsignedPatchNeverOverridesBundledResource() throws Exception {
    assertNull(HotPatchManager.builtinPromptOverride(RuntimeEnvironment.getApplication(),BuiltinPromptResources.ASSET));
    java.lang.reflect.Method formal=HotPatchManager.class.getDeclaredMethod("verifyManifest",JSONObject.class);formal.setAccessible(true);
    assertEquals(Boolean.FALSE,formal.invoke(null,new JSONObject().put("signature","unsigned")));
  }
}
