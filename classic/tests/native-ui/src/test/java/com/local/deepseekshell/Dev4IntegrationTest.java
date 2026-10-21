package com.local.deepseekshell;

import android.app.*;
import android.widget.*;
import android.os.Looper;
import android.util.Base64;
import org.json.*;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.*;
import org.robolectric.annotation.Config;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class) @Config(manifest=Config.NONE,sdk=28)
public class Dev4IntegrationTest {
 public static class BeautyOwner extends Activity {boolean opened;public void Q4(){opened=true;}}
 @Test public void beautyEntryIsReachableAndClosesOuterDraftWithoutSaving() throws Exception {
  BeautyOwner a=Robolectric.buildActivity(BeautyOwner.class).setup().get();LinearLayout body=new LinearLayout(a);Button palette=new Button(a);palette.setText("气泡配色");body.addView(palette);AlertDialog dialog=new AlertDialog.Builder(a).setView(body).create();dialog.show();BeautyAssets.attach(a,dialog);assertEquals("No fourth-level beauty entry",1,body.getChildCount());BeautyAssets.open(a);assertTrue(a.opened);dialog.dismiss();a.finish();
 }
 @Test public void beautyAssemblyUsesLatestBundledCssAndFailsSoftWhenMissing() throws Exception {
  final java.io.File assets=new java.io.File("../../stable-src-1.1.9/assets");
  String script=BeautyAssets.assemble(
   new String(java.nio.file.Files.readAllBytes(new java.io.File(assets,"beauty-bootstrap.js").toPath()),java.nio.charset.StandardCharsets.UTF_8),
   new String(java.nio.file.Files.readAllBytes(new java.io.File(assets,"beauty.css").toPath()),java.nio.charset.StandardCharsets.UTF_8),
   new String(java.nio.file.Files.readAllBytes(new java.io.File(assets,"beauty-shell.js").toPath()),java.nio.charset.StandardCharsets.UTF_8));
  assertTrue(script.contains("__dscCompanionInstall"));assertTrue(script.contains("Dev 4: supplied message references"));
  assertFalse(script.contains("/*SHELL_BEAUTY_CSS*/null"));assertFalse(script.contains("Qing "));
  assertTrue(script.contains("shell-messages-3"));assertFalse(script.contains("linkedLocalMessages"));assertFalse(script.contains("keyboardAppliedShift"));assertTrue(script.length()<1048576);
  assertEquals("",BeautyAssets.script(new android.content.ContextWrapper(null)));
 }
 @Test public void screenshotIsOpaqueUntilTransportAndUsesEachProviderImageType() throws Exception {
  Activity a=Robolectric.buildActivity(Activity.class).setup().get();
  JSONObject stored=LocalToolImages.store(a,new JSONObject().put("jpeg",Base64.encodeToString(new byte[]{(byte)255,(byte)216,1,2,(byte)255,(byte)217},Base64.NO_WRAP)).put("width",1).put("height",1));
  assertFalse(stored.has("jpeg"));assertFalse(stored.has("base64"));
  JSONArray source=new JSONArray().put(new JSONObject().put("role","user").put("content","actual tool observation").put("shell_tool_images",new JSONArray().put(stored.getString("image_id"))));
  for(String mode:new String[]{"chat_completions","responses","anthropic_messages"}) {
   JSONArray ready=LocalToolImages.materialize(a,source,mode);JSONObject m=ready.getJSONObject(0);assertFalse(m.has("shell_tool_images"));JSONArray blocks=m.getJSONArray("content");assertEquals(2,blocks.length());assertEquals(mode.equals("responses")?"input_image":mode.equals("anthropic_messages")?"image":"image_url",blocks.getJSONObject(1).getString("type"));assertTrue(ready.toString().contains("base64"));assertTrue(source.getJSONObject(0).has("shell_tool_images"));
  }
  JSONArray history=new JSONArray(source.toString()).put(new JSONObject(source.getJSONObject(0).toString()));JSONArray ready=LocalToolImages.materialize(a,history,"chat_completions");assertTrue(ready.getJSONObject(0).get("content") instanceof String);assertTrue(ready.getJSONObject(1).get("content") instanceof JSONArray);
  JSONArray expired=new JSONArray().put(new JSONObject().put("role","user").put("content","observation").put("shell_tool_images",new JSONArray().put("00000000-0000-0000-0000-000000000000")));assertTrue(LocalToolImages.materialize(a,expired,"responses").toString().contains("已过期"));a.finish();
 }
 @Test public void signedThinkingAndResponsesReasoningRoundTripWithoutInventingContext() throws Exception {
  JSONObject reasoning=new JSONObject().put("type","reasoning").put("id","reasoning-fixture").put("encrypted_content","opaque-fixture").put("summary",new JSONArray());
  JSONObject thinking=new JSONObject().put("type","thinking").put("thinking","provider supplied context").put("signature","provider-signature");
  JSONObject m=new JSONObject().put("role","assistant").put("content","plan").put("shell_provider_reasoning",new JSONArray().put(reasoning).put(thinking));JSONArray source=new JSONArray().put(m);
  JSONArray responses=AgentApiRequest.responses(source);assertEquals("opaque-fixture",responses.getJSONObject(0).getString("encrypted_content"));
  JSONArray blocks=AgentApiRequest.anthropic(source).getJSONObject(0).getJSONArray("content");assertEquals("provider-signature",blocks.getJSONObject(0).getString("signature"));assertEquals("text",blocks.getJSONObject(1).getString("type"));
 }
 @Test public void pickerCancelDoesNotMutateAndWritingOptionHasSeparateMultiSelectBadge() throws Exception {
  Activity a=Robolectric.buildActivity(Activity.class).setup().get();Spinner spinner=new Spinner(a);spinner.setAdapter(new ArrayAdapter<String>(a,android.R.layout.simple_spinner_item,new String[]{"空","新一代破甲提示词","模型文笔提升"}));Switch enabled=new Switch(a);RadioButton local=new RadioButton(a);JSONObject draft=new JSONObject().put("promptWritingEnabled",false);PromptMultiPicker.bind(spinner,enabled,local,draft);assertTrue(PromptMultiPicker.show(spinner));AlertDialog dialog=org.robolectric.shadows.ShadowAlertDialog.getLatestAlertDialog();assertNotNull(dialog);dialog.getButton(AlertDialog.BUTTON_NEGATIVE).performClick();assertEquals(1,draft.length());assertFalse(draft.getBoolean("promptWritingEnabled"));assertFalse(enabled.isChecked());a.finish();
 }
 @Test public void qualityRestoreRetainsOriginalWritingSelection() throws Exception {
  JSONObject original=new JSONObject().put("promptEnabled",true).put("promptSource","server").put("promptId",BuiltinPromptResources.ID).put("promptWritingEnabled",true).put("promptWritingToken","original-writing");JSONObject next=new JSONObject(original.toString()).put("promptId",PromptTurnState.QUALITY).put("promptWritingEnabled",false);PromptTurnState.prepareSave(original,next);assertTrue(PromptTurnState.restore(next,next.getJSONObject(PromptTurnState.TICKET).getString("token")));assertTrue(next.getBoolean("promptWritingEnabled"));assertEquals("original-writing",next.getString("promptWritingToken"));
 }
 @Test public void screenMutationsRequestObservationButReadOnlyToolsDoNot() {
  for(String name:new String[]{"device_tap","device_swipe","device_input_text","open_app","device_keyevent"})assertTrue(LocalToolBridge.needsScreenshot(name));assertFalse(LocalToolBridge.needsScreenshot("device_info"));assertFalse(LocalToolBridge.needsScreenshot("file_read"));
 }
 @Test public void ownerDisposalEndsRunAndNeverKeepsActivityAlive() throws Exception {
  Activity a=Robolectric.buildActivity(Activity.class).setup().get();LocalToolsTest.Reply reply=new LocalToolsTest.Reply();ToolRunService.handleMessage(a,new JSONObject().put("action","tool-run-start").put("id","dispose-fixture"),reply);org.robolectric.shadows.ShadowLooper loop=org.robolectric.shadow.api.Shadow.extract(Looper.getMainLooper());loop.idle();assertTrue(ToolRunService.active(a));ToolRunService.dispose(a);loop.idle();assertFalse(ToolRunService.active(a));a.finish();
 }
}
