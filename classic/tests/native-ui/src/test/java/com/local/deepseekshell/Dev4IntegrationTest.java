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
 public static class BackgroundOwner extends Activity {public boolean foreground=false;@Override public boolean hasWindowFocus(){return false;}}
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
  JSONArray deepSeekResponses=AgentApiRequest.responses(source,true);assertEquals("assistant",deepSeekResponses.getJSONObject(0).getString("role"));assertFalse(deepSeekResponses.toString().contains("opaque-fixture"));
  JSONArray blocks=AgentApiRequest.anthropic(source).getJSONObject(0).getJSONArray("content");assertEquals("provider-signature",blocks.getJSONObject(0).getString("signature"));assertEquals("text",blocks.getJSONObject(1).getString("type"));
 }
 @Test public void beautyModeIsSharedAcrossRendererOriginsThroughNativeSettings() throws Exception {
  Activity writer=Robolectric.buildActivity(Activity.class).setup().get(),reader=Robolectric.buildActivity(Activity.class).setup().get();
  writer.getSharedPreferences("shell_beauty_settings",0).edit().clear().commit();
  try {
   LocalToolsTest.Reply saved=new LocalToolsTest.Reply();
   assertTrue(SkillBridge.handleMessage(writer,new JSONObject().put("id","beauty-set").put("action","beauty-mode-set").put("mode","claude").put("bubbleColors",new JSONObject().put("user","#AABBCD")),saved));
   assertEquals("claude",saved.result.getString("mode"));
   LocalToolsTest.Reply loaded=new LocalToolsTest.Reply();
   assertTrue(SkillBridge.handleMessage(reader,new JSONObject().put("id","beauty-get").put("action","beauty-mode"),loaded));
   assertEquals("claude",loaded.result.getString("mode"));
   assertTrue(loaded.result.getBoolean("configured"));assertEquals("#aabbcd",loaded.result.getJSONObject("bubbleColors").getString("user"));
   LocalToolsTest.Reply cleared=new LocalToolsTest.Reply();
   assertTrue(SkillBridge.handleMessage(writer,new JSONObject().put("id","beauty-clear").put("action","beauty-mode-set").put("mode","").put("bubbleColors",new JSONObject()),cleared));
   assertTrue(cleared.result.getBoolean("configured"));assertEquals("",cleared.result.getString("mode"));assertEquals(0,cleared.result.getJSONObject("bubbleColors").length());
  } finally { writer.getSharedPreferences("shell_beauty_settings",0).edit().clear().commit();writer.finish();reader.finish(); }
 }
 @Test public void screenMutationsRequestObservationButReadOnlyToolsDoNot() {
  for(String name:new String[]{"device_tap","device_swipe","device_input_text","open_app","device_keyevent"})assertTrue(LocalToolBridge.needsScreenshot(name));assertFalse(LocalToolBridge.needsScreenshot("device_info"));assertFalse(LocalToolBridge.needsScreenshot("file_read"));
 }
 @Test public void ownerDisposalEndsRunAndNeverKeepsActivityAlive() throws Exception {
  Activity a=Robolectric.buildActivity(Activity.class).setup().get();LocalToolsTest.Reply reply=new LocalToolsTest.Reply();ToolRunService.handleMessage(a,new JSONObject().put("action","tool-run-start").put("id","dispose-fixture"),reply);org.robolectric.shadows.ShadowLooper loop=org.robolectric.shadow.api.Shadow.extract(Looper.getMainLooper());loop.idle();assertTrue(ToolRunService.active(a));ToolRunService.dispose(a);loop.idle();assertFalse(ToolRunService.active(a));a.finish();
 }
 @SuppressWarnings("unchecked") private static java.util.Map<String,ToolRunService.Run> toolRuns() throws Exception {java.lang.reflect.Field f=ToolRunService.class.getDeclaredField("RUNS");f.setAccessible(true);return (java.util.Map<String,ToolRunService.Run>)f.get(null);}
 private static void runMessage(Activity a,String action,String run,String message,String phase) throws Exception {JSONObject input=new JSONObject().put("id",action+"-fixture").put("action",action);if(run!=null)input.put("run",run);if(message!=null)input.put("message",message);if(phase!=null)input.put("phase",phase);ToolRunService.handleMessage(a,input,new LocalToolsTest.Reply());((org.robolectric.shadows.ShadowLooper)org.robolectric.shadow.api.Shadow.extract(Looper.getMainLooper())).idle();}
 private static void launcher(Activity a){android.content.pm.ResolveInfo ri=new android.content.pm.ResolveInfo();ri.activityInfo=new android.content.pm.ActivityInfo();ri.activityInfo.packageName=a.getPackageName();ri.activityInfo.name=Activity.class.getName();ri.activityInfo.applicationInfo=a.getApplicationInfo();org.robolectric.shadows.ShadowPackageManager pm=org.robolectric.shadow.api.Shadow.extract(a.getPackageManager());pm.addResolveInfoForIntent(new android.content.Intent(android.content.Intent.ACTION_MAIN).addCategory(android.content.Intent.CATEGORY_LAUNCHER).setPackage(a.getPackageName()),ri);assertNotNull(a.getPackageManager().getLaunchIntentForPackage(a.getPackageName()));}
 @Test public void toolRunErrorSurvivesThinkingAndAppearsInCompletionNotification() throws Exception {
  Activity a=Robolectric.buildActivity(Activity.class).setup().get();launcher(a);org.robolectric.android.controller.ServiceController<ToolRunService> service=Robolectric.buildService(ToolRunService.class).create();String id="tool-run-start-fixture";
  try {
   runMessage(a,"tool-run-start",null,null,null);runMessage(a,"tool-run-update",id,null,"executing");runMessage(a,"tool-run-error",id,"fixture HTTP 503",null);
   ToolRunService.Run r=toolRuns().get(id);assertEquals("工具调用失败：fixture HTTP 503",r.text);runMessage(a,"tool-run-update",id,null,"thinking");assertEquals("工具调用失败：fixture HTTP 503",r.text);
   org.robolectric.shadows.ShadowService shadow=org.robolectric.shadow.api.Shadow.extract(service.get());assertEquals(r.text,shadow.getLastForegroundNotification().extras.getCharSequence(Notification.EXTRA_TEXT).toString());
   r.background=true;runMessage(a,"tool-run-finish",id,null,null);assertFalse(ToolRunService.active(a));org.robolectric.shadows.ShadowNotificationManager nm=org.robolectric.shadow.api.Shadow.extract(a.getSystemService(NotificationManager.class));Notification completed=nm.getNotification(ToolRunService.NOTICE+1);assertNotNull(completed);assertEquals("工具调用失败：fixture HTTP 503",completed.extras.getCharSequence(Notification.EXTRA_TEXT).toString());
  } finally {ToolRunService.dispose(a);((org.robolectric.shadows.ShadowLooper)org.robolectric.shadow.api.Shadow.extract(Looper.getMainLooper())).idle();service.destroy();a.finish();}
 }
 @Test public void successfulBackgroundToolShowsNotificationWithoutStealingForeground() throws Exception {
  BackgroundOwner a=Robolectric.buildActivity(BackgroundOwner.class).setup().get();launcher(a);org.robolectric.android.controller.ServiceController<ToolRunService> service=Robolectric.buildService(ToolRunService.class).create();String id="tool-run-start-fixture";
  try {
   runMessage(a,"tool-run-start",null,null,null);ToolRunService.Run run=toolRuns().get(id);assertNotNull(run);assertTrue(run.background);
   runMessage(a,"tool-run-finish",id,null,null);assertFalse(ToolRunService.active(a));
   assertNull(((org.robolectric.shadows.ShadowActivity)org.robolectric.shadow.api.Shadow.extract(a)).getNextStartedActivity());
   org.robolectric.shadows.ShadowNotificationManager nm=org.robolectric.shadow.api.Shadow.extract(a.getSystemService(NotificationManager.class));
   Notification completed=nm.getNotification(ToolRunService.NOTICE+1);assertNotNull(completed);assertEquals("点击返回查看回答与执行记录",completed.extras.getCharSequence(Notification.EXTRA_TEXT).toString());
  } finally {ToolRunService.dispose(a);((org.robolectric.shadows.ShadowLooper)org.robolectric.shadow.api.Shadow.extract(Looper.getMainLooper())).idle();service.destroy();a.finish();}
 }
 @Test public void toolRunErrorCannotCrossOwnersOrRecreateFinishedRun() throws Exception {
  Activity a=Robolectric.buildActivity(Activity.class).setup().get(),b=Robolectric.buildActivity(Activity.class).setup().get();String id="tool-run-start-fixture";
  try {
   runMessage(a,"tool-run-error","missing","orphan",null);assertFalse(ToolRunService.active(a));runMessage(a,"tool-run-start",null,null,null);ToolRunService.Run r=toolRuns().get(id);String before=r.text;runMessage(b,"tool-run-error",id,"wrong owner",null);assertEquals(before,r.text);assertFalse(ToolRunService.active(b));
   runMessage(a,"tool-run-error",id,"  bounded\n failure  "+new String(new char[400]).replace('\0','x'),null);assertTrue(r.text.startsWith("工具调用失败：bounded failure "));assertEquals("工具调用失败：".length()+300,r.text.length());assertFalse(r.text.contains("\n"));String error=r.text;runMessage(a,"tool-run-error",id," \n ",null);assertEquals(error,r.text);
   runMessage(a,"tool-run-finish",id,null,null);runMessage(a,"tool-run-error",id,"late error",null);assertFalse(ToolRunService.active(a));assertFalse(toolRuns().containsKey(id));
  } finally {ToolRunService.dispose(a);ToolRunService.dispose(b);((org.robolectric.shadows.ShadowLooper)org.robolectric.shadow.api.Shadow.extract(Looper.getMainLooper())).idle();a.finish();b.finish();}
 }
}
