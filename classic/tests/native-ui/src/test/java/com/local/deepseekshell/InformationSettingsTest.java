package com.local.deepseekshell;
import android.app.*;
import android.content.*;
import android.widget.*;
import org.json.*;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.*;
import org.robolectric.annotation.Config;
import static org.junit.Assert.*;
@RunWith(RobolectricTestRunner.class) @Config(manifest=Config.NONE,sdk=28)
public class InformationSettingsTest {
 private static android.view.View personaRow(android.view.View root,String description){return LocalToolsTest.views(root,android.view.View.class).stream().filter(v->description.contentEquals(v.getContentDescription()==null?"":v.getContentDescription())).findFirst().orElseThrow(()->new AssertionError("Missing persona row: "+description));}
 private static boolean hasText(android.view.View root,String value){return LocalToolsTest.views(root,TextView.class).stream().anyMatch(v->value.contentEquals(v.getText()));}
 @Test public void promptPersonaEntryOffersBothRolesAndSelectionsRemainIndependent()throws Exception{
  Activity a=Robolectric.buildActivity(Activity.class).setup().get();LinearLayout parent=MarketUi.vertical(a);a.setContentView(parent);
  String ai="ABCD27";PersonaStore.savePersona(a,new JSONObject().put("id",ai).put("title","助手角色").put("prompt","assistant fixture"),false);PersonaStore.savePersona(a,new JSONObject().put("id","ABCD28").put("title","用户角色").put("prompt","user fixture"),false);PersonaStore.select(a,ai);InformationStore.prefs(a).edit().putString("user_persona_text","custom fixture").commit();
  PersonaSettings.add(a,parent,new JSONObject());boolean unified=hasText(parent,"人设设定");MarketLayoutTest.trace("H1,H2","prompt-persona-entry","\"unified\":"+unified+",\"savedPersonas\":"+PersonaStore.list(a).length());assertTrue("Prompt settings must expose a shared persona entry",unified);
  parent.getChildAt(0).performClick();AlertDialog panel=org.robolectric.shadows.ShadowAlertDialog.getLatestAlertDialog();assertTrue(hasText(panel.getWindow().getDecorView(),"AI 人设"));assertTrue(hasText(panel.getWindow().getDecorView(),"用户人设"));
  personaRow(panel.getWindow().getDecorView(),"选择用户人设").performClick();AlertDialog users=org.robolectric.shadows.ShadowAlertDialog.getLatestAlertDialog();assertEquals(3,users.getListView().getCount());users.getListView().performItemClick(null,2,2);assertEquals("ABCD28",InformationStore.userPersonaId(a));assertEquals(ai,PersonaStore.selectedId(a));assertTrue(hasText(panel.getWindow().getDecorView(),"用户角色"));
  personaRow(panel.getWindow().getDecorView(),"选择 AI 人设").performClick();AlertDialog assistants=org.robolectric.shadows.ShadowAlertDialog.getLatestAlertDialog();assertEquals(1,assistants.getListView().getCheckedItemPosition());assistants.getListView().performItemClick(null,0,0);assertEquals("",PersonaStore.selectedId(a));assertEquals("ABCD28",InformationStore.userPersonaId(a));
  MarketLayoutTest.trace("H3","independent-persona-selection","\"assistantCleared\":true,\"userPreserved\":true");panel.dismiss();parent.getChildAt(0).performClick();panel=org.robolectric.shadows.ShadowAlertDialog.getLatestAlertDialog();assertTrue(hasText(panel.getWindow().getDecorView(),"用户角色"));
  personaRow(panel.getWindow().getDecorView(),"选择用户人设").performClick();users=org.robolectric.shadows.ShadowAlertDialog.getLatestAlertDialog();assertEquals(2,users.getListView().getCheckedItemPosition());users.getListView().performItemClick(null,0,0);assertEquals("",InformationStore.userPersonaId(a));assertTrue(InformationStore.attachment(a).toString().contains("custom fixture"));assertTrue(hasText(panel.getWindow().getDecorView(),"自定义用户人设"));
  InformationStore.select(a,"ABCD28");java.lang.reflect.Method focus=android.view.ViewTreeObserver.class.getDeclaredMethod("dispatchOnWindowFocusChange",boolean.class);focus.setAccessible(true);focus.invoke(panel.getWindow().getDecorView().getViewTreeObserver(),true);assertTrue(hasText(panel.getWindow().getDecorView(),"用户角色"));assertTrue(LocalToolsTest.views(parent,TextView.class).stream().anyMatch(v->v.getText().toString().contains("用户：用户角色")));panel.dismiss();a.finish();
 }
 @Test public void emptyPersonaListsKeepRoleSpecificManagementAndCustomEditor()throws Exception{
  Activity a=Robolectric.buildActivity(Activity.class).setup().get();LinearLayout parent=MarketUi.vertical(a);a.setContentView(parent);PersonaSettings.add(a,parent,new JSONObject());parent.getChildAt(0).performClick();AlertDialog panel=org.robolectric.shadows.ShadowAlertDialog.getLatestAlertDialog();
  personaRow(panel.getWindow().getDecorView(),"选择 AI 人设").performClick();AlertDialog picker=org.robolectric.shadows.ShadowAlertDialog.getLatestAlertDialog();assertEquals(1,picker.getListView().getCount());picker.getButton(AlertDialog.BUTTON_NEUTRAL).performClick();org.robolectric.shadows.ShadowLooper.idleMainLooper();Intent ai=LocalToolsTest.shadowActivity(a).getNextStartedActivity();assertEquals(PersonaMarketActivity.class.getName(),ai.getComponent().getClassName());assertFalse(ai.getBooleanExtra("user_persona",false));
  personaRow(panel.getWindow().getDecorView(),"选择用户人设").performClick();picker=org.robolectric.shadows.ShadowAlertDialog.getLatestAlertDialog();assertEquals(1,picker.getListView().getCount());picker.getButton(AlertDialog.BUTTON_NEUTRAL).performClick();org.robolectric.shadows.ShadowLooper.idleMainLooper();Intent user=LocalToolsTest.shadowActivity(a).getNextStartedActivity();assertTrue(user.getBooleanExtra("user_persona",false));
  personaRow(panel.getWindow().getDecorView(),"编辑自定义用户人设").performClick();assertEquals(InformationSettingsActivity.class.getName(),LocalToolsTest.shadowActivity(a).getNextStartedActivity().getComponent().getClassName());assertEquals("",PersonaStore.selectedId(a));assertEquals("",InformationStore.userPersonaId(a));panel.dismiss();a.finish();
 }
 public static class FocusedToolActivity extends Activity {public long epoch=1;public boolean accountReady=true;@Override public boolean hasWindowFocus(){return true;}}
 /** Mirrors MainActivity's real "foreground" field; hasWindowFocus() can flicker false
  * while the activity is still frontmost (IME, a system dialog, or the WebView itself). */
 public static class ForegroundNoFocusActivity extends Activity {public long epoch=1;public boolean accountReady=true;public boolean foreground=true;@Override public boolean hasWindowFocus(){return false;}}
 @Test public void dangerousConfirmShowsDialogWhenForegroundEvenIfWindowFocusFlickers()throws Exception{
  ForegroundNoFocusActivity a=Robolectric.buildActivity(ForegroundNoFocusActivity.class).setup().get();
  a.getSharedPreferences(LocalToolCatalog.PREFS,0).edit().putBoolean("enabled.sms_send",true).commit();
  org.robolectric.shadows.ShadowSettings.setCanDrawOverlays(false);
  LocalToolBridge.Job job=new LocalToolBridge.Job(a,"sms_send");
  java.util.concurrent.CompletableFuture<Void> pending=java.util.concurrent.CompletableFuture.runAsync(()->{try{LocalToolBridge.confirm(job,new JSONObject(),"fixture request");}catch(Exception e){throw new RuntimeException(e);}});
  long until=System.currentTimeMillis()+4000;while(org.robolectric.shadows.ShadowAlertDialog.getLatestAlertDialog()==null&&!pending.isDone()&&System.currentTimeMillis()<until){org.robolectric.shadows.ShadowLooper.idleMainLooper();Thread.sleep(10);}
  AlertDialog dialog=org.robolectric.shadows.ShadowAlertDialog.getLatestAlertDialog();
  assertNotNull("losing only window focus while still frontmost must still show the confirm dialog, not fall back to the overlay permission path",dialog);
  dialog.getButton(AlertDialog.BUTTON_POSITIVE).performClick();org.robolectric.shadows.ShadowLooper.idleMainLooper();pending.get(3,java.util.concurrent.TimeUnit.SECONDS);
  a.finish();
 }
 @Test public void userCanChooseSessionGrantAndNextConfirmationNeedsNoDialog()throws Exception{
  FocusedToolActivity a=Robolectric.buildActivity(FocusedToolActivity.class).setup().get();a.getSharedPreferences(LocalToolCatalog.PREFS,0).edit().putBoolean("enabled.clipboard_write",true).putBoolean("enabled.sms_send",true).commit();ToolSessionAuthorization.context(a,"account|confirmation");
  LocalToolBridge.Job first=new LocalToolBridge.Job(a,"clipboard_write");java.util.concurrent.CompletableFuture<Void> pending=java.util.concurrent.CompletableFuture.runAsync(()->{try{LocalToolBridge.confirm(first,new JSONObject(),"fixture user request");}catch(Exception e){throw new RuntimeException(e);}});
  long until=System.currentTimeMillis()+4000;while(org.robolectric.shadows.ShadowAlertDialog.getLatestAlertDialog()==null&&System.currentTimeMillis()<until){org.robolectric.shadows.ShadowLooper.idleMainLooper();Thread.sleep(10);}
  AlertDialog dialog=org.robolectric.shadows.ShadowAlertDialog.getLatestAlertDialog();assertNotNull(dialog);assertEquals("本次会话内授权",dialog.getButton(AlertDialog.BUTTON_NEUTRAL).getText().toString());dialog.getButton(AlertDialog.BUTTON_NEUTRAL).performClick();org.robolectric.shadows.ShadowLooper.idleMainLooper();pending.get(3,java.util.concurrent.TimeUnit.SECONDS);
  LocalToolBridge.Job second=new LocalToolBridge.Job(a,"sms_send");assertTrue(ToolSessionAuthorization.allowed(second));LocalToolBridge.confirm(second,new JSONObject(),"fixture next request");assertSame(dialog,org.robolectric.shadows.ShadowAlertDialog.getLatestAlertDialog());
  LocalToolBridge.handleMessage(a,new JSONObject().put("action","local-tool-revoke").put("id","fixture-revoke"),new LocalToolsTest.Reply());assertFalse(ToolSessionAuthorization.allowed(second));a.finish();
 }
 @Test public void marketUserPersonaNeverChangesAssistantAndUpdatesAttachmentRevision()throws Exception{
  Activity a=Robolectric.buildActivity(Activity.class).setup().get();
  PersonaStore.savePersona(a,new JSONObject().put("id","ABCD23").put("name","助手").put("prompt","assistant fixture"));
  PersonaStore.savePersona(a,new JSONObject().put("id","ABCD24").put("name","用户").put("prompt","user fixture"),false);
  InformationStore.select(a,"ABCD24");assertEquals("ABCD23",PersonaStore.selectedId(a));assertEquals("用户",InformationStore.personaTitle(a));
  JSONObject first=InformationStore.attachment(a);assertEquals("shell-用户人设.md",first.getJSONObject("file").getString("name"));assertTrue(first.toString().contains("user fixture"));assertFalse(first.toString().contains("assistant fixture"));
  InformationStore.select(a,"");InformationStore.prefs(a).edit().putString("user_persona_text","custom fixture").commit();JSONObject custom=InformationStore.attachment(a);assertNotEquals(first.getString("token"),custom.getString("token"));
  InformationStore.prefs(a).edit().remove("user_persona_text").commit();assertTrue(InformationStore.attachment(a).getBoolean("empty"));assertTrue(InformationStore.attachment(a).toString().contains("已清空"));assertEquals("ABCD23",PersonaStore.selectedId(a));a.finish();
 }
 @Test public void sessionGrantCoversEnabledToolsOnlyAndIsRevokedByConversationStopEpochAndModule()throws Exception{
  LocalToolsTest.ToolActivity a=Robolectric.buildActivity(LocalToolsTest.ToolActivity.class).setup().get();a.getSharedPreferences(LocalToolCatalog.PREFS,0).edit().putBoolean("enabled.clipboard_write",true).putBoolean("enabled.sms_send",true).commit();
  ToolSessionAuthorization.context(a,"account|A");LocalToolBridge.Job first=new LocalToolBridge.Job(a,"clipboard_write"),parallel=new LocalToolBridge.Job(a,"sms_send");assertFalse(ToolSessionAuthorization.allowed(first));ToolSessionAuthorization.grant(first);assertTrue(ToolSessionAuthorization.allowed(parallel));
  LocalToolBridge.Job disabled=new LocalToolBridge.Job(a,"file_delete");try{disabled.check();fail();}catch(Exception expected){assertTrue(expected.getMessage().contains("关闭"));}
  ToolSessionAuthorization.context(a,"account|B");assertFalse(ToolSessionAuthorization.allowed(first));try{parallel.check();fail();}catch(Exception expected){assertTrue(expected.getMessage().contains("会话"));}
  LocalToolBridge.Job next=new LocalToolBridge.Job(a,"sms_send");ToolSessionAuthorization.grant(next);LocalToolBridge.cancelAll(a);assertFalse(ToolSessionAuthorization.allowed(next));ToolSessionAuthorization.grant(next);a.epoch++;assertFalse(ToolSessionAuthorization.allowed(next));
  ToolSessionAuthorization.context(a,"account|B");next=new LocalToolBridge.Job(a,"sms_send");ToolSessionAuthorization.grant(next);LocalToolModules.set(a,LocalToolModules.ALL.get("communications"),false);assertFalse(ToolSessionAuthorization.allowed(next));assertNull(LocalToolsTest.shadowActivity(a).getLastRequestedPermission());a.finish();
 }
 @Test public void informationEditorOpensWithoutChangingStoredIdentity()throws Exception{
  InformationSettingsActivity a=Robolectric.buildActivity(InformationSettingsActivity.class).setup().get();assertEquals(3,LocalToolsTest.views(a.getWindow().getDecorView(),EditText.class).size());assertEquals("",InformationStore.value(a,"user_name",""));assertEquals("",InformationStore.userPersonaId(a));a.finish();
 }
 @Test public void settingsNavigationDoesNotPersistDestination()throws Exception{
  LocalToolsTest.ToolActivity owner=Robolectric.buildActivity(LocalToolsTest.ToolActivity.class).setup().get();
  SettingsRetention.launch(owner,LocalToolsActivity.class);
  assertNull(SettingsRetention.destination(owner));
  Intent intent=LocalToolsTest.shadowActivity(owner).getNextStartedActivity();
  assertNull(intent.getStringExtra(SettingsRetention.EXTRA));
  Activity child=Robolectric.buildActivity(Activity.class,intent).setup().get();
  SettingsRetention.returned(child);
  assertNull(SettingsRetention.destination(owner));
  child.finish();owner.finish();
 }
 @Test public void latestAvatarChoiceWinsAndResetCancelsPendingWrites()throws Exception{
  Context c=RuntimeEnvironment.getApplication();InformationStore.resetAvatars(c);
  long first=InformationStore.beginAvatarUpdate("user"),second=InformationStore.beginAvatarUpdate("user"),assistant=InformationStore.beginAvatarUpdate("assistant");
  assertFalse(InformationStore.saveAvatar(c,"user",first,"stale"));assertTrue(InformationStore.saveAvatar(c,"assistant",assistant,"assistant fixture"));assertTrue(InformationStore.saveAvatar(c,"user",second,"latest fixture"));
  assertEquals("latest fixture",InformationStore.value(c,"user_avatar",""));assertEquals("assistant fixture",InformationStore.value(c,"assistant_avatar",""));
  long pending=InformationStore.beginAvatarUpdate("user");InformationStore.resetAvatars(c);assertFalse(InformationStore.saveAvatar(c,"user",pending,"must not resurrect"));assertEquals("",InformationStore.value(c,"user_avatar",""));assertEquals("",InformationStore.value(c,"assistant_avatar",""));
  try{InformationStore.beginAvatarUpdate("unexpected");fail();}catch(IllegalArgumentException expected){}
 }
 @Test public void personaDraftShowsCountAndActiveSourceWithoutSaving()throws Exception{
  InformationSettingsActivity a=Robolectric.buildActivity(InformationSettingsActivity.class).setup().get();java.util.List<EditText> edits=LocalToolsTest.views(a.getWindow().getDecorView(),EditText.class);assertEquals(android.view.Gravity.TOP,edits.get(2).getGravity()&android.view.Gravity.VERTICAL_GRAVITY_MASK);edits.get(2).setText("draft fixture");
  assertTrue(LocalToolsTest.views(a.getWindow().getDecorView(),TextView.class).stream().anyMatch(v->v.getText().toString().equals("13 / 200000 字")));assertTrue(LocalToolsTest.views(a.getWindow().getDecorView(),TextView.class).stream().anyMatch(v->v.getText().toString().equals("自定义用户人设")));assertEquals("",InformationStore.value(a,"user_persona_text",""));
   PersonaStore.savePersona(a,new JSONObject().put("id","ABCD25").put("name","市场角色").put("prompt","fixture"),false);InformationStore.select(a,"ABCD25");a.onResume();assertTrue(LocalToolsTest.views(a.getWindow().getDecorView(),TextView.class).stream().anyMatch(v->v.getText().toString().startsWith("正在使用已保存的人设")));assertEquals("draft fixture",edits.get(2).getText().toString());a.finish();
 }
 @Test public void editorRecreationRetainsUnsavedDraftsAndAvatarRole()throws Exception{
  org.robolectric.android.controller.ActivityController<InformationSettingsActivity> controller=Robolectric.buildActivity(InformationSettingsActivity.class).setup();InformationSettingsActivity a=controller.get();java.util.List<EditText> edits=LocalToolsTest.views(a.getWindow().getDecorView(),EditText.class);edits.get(0).setText("draft user");edits.get(1).setText("draft assistant");edits.get(2).setText("draft persona");java.lang.reflect.Field role=InformationSettingsActivity.class.getDeclaredField("avatarRole");role.setAccessible(true);role.set(a,"assistant");
  controller.recreate();InformationSettingsActivity next=controller.get();java.util.List<EditText> restored=LocalToolsTest.views(next.getWindow().getDecorView(),EditText.class);assertEquals("draft user",restored.get(0).getText().toString());assertEquals("draft assistant",restored.get(1).getText().toString());assertEquals("draft persona",restored.get(2).getText().toString());assertEquals("assistant",role.get(next));assertEquals("",InformationStore.value(next,"user_name",""));next.finish();
 }
 @Test @org.robolectric.annotation.GraphicsMode(org.robolectric.annotation.GraphicsMode.Mode.NATIVE)
 public void transparentAvatarUsesWhiteBackgroundAndPreviewHandlesInvalidInput()throws Exception{
  Context c=RuntimeEnvironment.getApplication();java.io.File file=java.io.File.createTempFile("shell-avatar-test-",".png");android.graphics.Bitmap source=android.graphics.Bitmap.createBitmap(32,32,android.graphics.Bitmap.Config.ARGB_8888);
  try{try(java.io.OutputStream out=new java.io.FileOutputStream(file)){assertTrue(source.compress(android.graphics.Bitmap.CompressFormat.PNG,100,out));}String encoded=InformationSettingsActivity.encodeAvatar(c,android.net.Uri.fromFile(file));byte[] bytes=android.util.Base64.decode(encoded.substring(encoded.indexOf(',')+1),android.util.Base64.DEFAULT);android.graphics.Bitmap decoded=android.graphics.BitmapFactory.decodeByteArray(bytes,0,bytes.length);assertTrue(android.graphics.Color.red(decoded.getPixel(16,16))>245);assertTrue(android.graphics.Color.green(decoded.getPixel(16,16))>245);decoded.recycle();
   InformationSettingsActivity.AvatarPreview preview=new InformationSettingsActivity.AvatarPreview(c,"user");preview.layout(0,0,88,88);preview.update(encoded);android.graphics.Bitmap output=android.graphics.Bitmap.createBitmap(88,88,android.graphics.Bitmap.Config.ARGB_8888);preview.draw(new android.graphics.Canvas(output));preview.update("data:image/jpeg;base64,invalid");preview.draw(new android.graphics.Canvas(output));preview.update("");preview.draw(new android.graphics.Canvas(output));preview.release();output.recycle();
  }finally{source.recycle();file.delete();}
 }
 @Test @org.robolectric.annotation.GraphicsMode(org.robolectric.annotation.GraphicsMode.Mode.NATIVE)
 public void largeAvatarIsDownsampledAndInvalidImageFailsWithoutStorageMutation()throws Exception{
  Context c=RuntimeEnvironment.getApplication();java.io.File file=java.io.File.createTempFile("shell-avatar-large-",".png");android.graphics.Bitmap source=android.graphics.Bitmap.createBitmap(2048,1024,android.graphics.Bitmap.Config.ARGB_8888);
  try{try(java.io.OutputStream out=new java.io.FileOutputStream(file)){source.compress(android.graphics.Bitmap.CompressFormat.PNG,100,out);}String encoded=InformationSettingsActivity.encodeAvatar(c,android.net.Uri.fromFile(file));byte[] bytes=android.util.Base64.decode(encoded.substring(encoded.indexOf(',')+1),android.util.Base64.DEFAULT);android.graphics.BitmapFactory.Options o=new android.graphics.BitmapFactory.Options();o.inJustDecodeBounds=true;android.graphics.BitmapFactory.decodeByteArray(bytes,0,bytes.length,o);assertTrue(o.outWidth<=512);assertTrue(o.outHeight<=512);assertEquals(2,o.outWidth/o.outHeight);
   String prior=InformationStore.value(c,"user_avatar","");try(java.io.OutputStream out=new java.io.FileOutputStream(file)){out.write(new byte[]{1,2,3});}try{InformationSettingsActivity.encodeAvatar(c,android.net.Uri.fromFile(file));fail();}catch(java.io.IOException expected){assertEquals("不能读取这张图片",expected.getMessage());}assertEquals(prior,InformationStore.value(c,"user_avatar",""));
  }finally{source.recycle();file.delete();}
 }
 @Test public void clearingMarketChoiceImmediatelyRevealsUnsavedCustomSource()throws Exception{
  Context c=RuntimeEnvironment.getApplication();PersonaStore.savePersona(c,new JSONObject().put("id","ABCD26").put("name","市场角色").put("prompt","market fixture"),false);InformationStore.select(c,"ABCD26");InformationSettingsActivity a=Robolectric.buildActivity(InformationSettingsActivity.class).setup().get();LocalToolsTest.views(a.getWindow().getDecorView(),EditText.class).get(2).setText("draft stays local");
  android.view.View row=LocalToolsTest.views(a.getWindow().getDecorView(),android.view.View.class).stream().filter(v->"选择用户人设，与提示词增强共用人设库".contentEquals(v.getContentDescription()==null?"":v.getContentDescription())).findFirst().get();row.performClick();AlertDialog dialog=org.robolectric.shadows.ShadowAlertDialog.getLatestAlertDialog();assertNotNull(dialog);dialog.getListView().performItemClick(dialog.getListView().getChildAt(0),0,0);assertEquals("",InformationStore.userPersonaId(c));assertTrue(LocalToolsTest.views(a.getWindow().getDecorView(),TextView.class).stream().anyMatch(v->v.getText().toString().startsWith("使用下方自定义内容")));assertEquals("",InformationStore.value(c,"user_persona_text",""));a.finish();
 }
}
