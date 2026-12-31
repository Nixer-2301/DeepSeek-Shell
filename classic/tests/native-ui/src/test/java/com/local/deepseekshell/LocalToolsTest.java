package com.local.deepseekshell;

import android.app.*;
import android.content.*;
import android.widget.*;
import android.view.*;
import java.util.*;
import org.json.*;
import org.junit.*;
import org.junit.runner.RunWith;
import org.robolectric.*;
import org.robolectric.annotation.Config;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class) @Config(manifest=Config.NONE,sdk=28)
public class LocalToolsTest {
    public static class ToolActivity extends Activity {public long epoch=1;public boolean accountReady=true;}
    public static class Reply {JSONObject result;public void postMessage(String text)throws Exception{result=new JSONObject(new JSONObject(text).getString("result"));}}
    @Test public void seventyNineIndependentToolsDefaultOffAndApiDefinitionsUnique() throws Exception {Context c=RuntimeEnvironment.getApplication();assertEquals(79,LocalToolCatalog.ENTRIES.size());Set<String> names=new HashSet<>();JSONArray schemas=AgentApiRequest.definitions(false);assertEquals(85,schemas.length());for(int i=0;i<schemas.length();i++){JSONObject schema=schemas.getJSONObject(i);assertTrue(names.add(schema.getString("name")));assertFalse(schema.getJSONObject("parameters").getBoolean("additionalProperties"));}for(String name:LocalToolCatalog.ENTRIES.keySet())assertFalse(LocalToolCatalog.enabled(c,name));assertTrue(LocalToolCatalog.prompt(c).contains("未开启"));assertTrue(names.contains("send_sticker"));}
    @Test public void everyMutationIsIndividuallyConfirmedAndCannotEscalateThroughArguments() throws Exception {for(String name:new String[]{"sms_send","phone_call","contact_create","contact_update","contact_delete","calendar_create","calendar_update","calendar_delete","file_write","file_delete","file_rename","device_shell","device_tap","device_setting_write","eval_javascript"})assertTrue(name,LocalToolCatalog.entry(name).dangerous);LocalToolCatalog.Entry e=LocalToolCatalog.entry("sms_send");for(JSONObject invalid:new JSONObject[]{new JSONObject().put("number","1"),new JSONObject().put("number",1).put("text","x"),new JSONObject().put("number","1").put("text","x").put("approved",true)})try{LocalToolCatalog.validate(e,invalid);fail();}catch(Exception expected){}}
    @Test public void disabledNativeToolNeverExecutesOrAsksForPermission() throws Exception {ToolActivity a=Robolectric.buildActivity(ToolActivity.class).setup().get();Reply reply=new Reply();assertTrue(LocalToolBridge.handleMessage(a,new JSONObject().put("action","local-tool-run").put("id","fixture-disabled").put("name","sms_send").put("arguments",new JSONObject().put("number","123").put("text","fixture")),reply));assertFalse(reply.result.getBoolean("ok"));assertTrue(reply.result.getString("error").contains("未开启"));assertNull(((org.robolectric.shadows.ShadowActivity)org.robolectric.shadow.api.Shadow.extract(a)).getLastRequestedPermission());}
    @Test public void arithmeticIsFiniteBoundedAndDoesNotEvalCode() throws Exception {assertEquals(14,new LocalToolData.Arithmetic("2*(3+4)").result(),0);assertEquals(512,new LocalToolData.Arithmetic("2^3^2").result(),0);assertEquals(-4,new LocalToolData.Arithmetic("-2^2").result(),0);for(String invalid:new String[]{"1/0","NaN","Math.random()","1;alert(1)","((2)","2abc"})try{new LocalToolData.Arithmetic(invalid).result();fail(invalid);}catch(Exception expected){}}
    @Test public void stickerLibraryAcceptsOnlySupportedImageSignaturesAndOpaqueIds(){assertTrue(StickerLibraryStore.validId("01234567-89ab-cdef-0123-456789abcdef"));assertFalse(StickerLibraryStore.validId("../../private"));assertEquals("image/png",StickerLibraryStore.detectMime(new byte[]{(byte)0x89,'P','N','G',13,10,26,10}));assertEquals("image/jpeg",StickerLibraryStore.detectMime(new byte[]{(byte)0xff,(byte)0xd8,(byte)0xff}));assertEquals("image/gif",StickerLibraryStore.detectMime(new byte[]{'G','I','F','8','9','a'}));assertEquals("image/webp",StickerLibraryStore.detectMime(new byte[]{'R','I','F','F',0,0,0,0,'W','E','B','P'}));assertNull(StickerLibraryStore.detectMime(new byte[]{'<','s','v','g'}));}
    @Test public void safPathsNeverEscapeExplicitGrant() throws Exception {for(String invalid:new String[]{"/etc/passwd","../a","a/../b","a//b","a\\b",".","a/","a\0b"})try{LocalToolFiles.parts(invalid);fail(invalid);}catch(Exception expected){}assertArrayEquals(new String[]{"folder","note.txt"},LocalToolFiles.parts("folder/note.txt"));try{LocalToolFiles.grant(RuntimeEnvironment.getApplication(),"content://ungranted/root",false);fail();}catch(Exception expected){}}
    @Test public void shellArgumentsAreQuotedAndStructuredActionsCannotInject() throws Exception {Context c=RuntimeEnvironment.getApplication();assertEquals("'a'\\''; echo bad'",LocalToolControl.quote("a'; echo bad"));try{LocalToolControl.command(c,"device_input_text",new JSONObject().put("text","a; echo nope"));fail("text must use InputConnection, not shell interpolation");}catch(Exception expected){}for(String invalid:new String[]{"com.x;rm -rf /","x\nreboot","/data"})try{LocalToolControl.pkg(invalid);fail();}catch(Exception expected){}try{LocalToolControl.command(c,"device_tap",new JSONObject().put("x",-1).put("y",0));fail();}catch(Exception expected){}}
    @Test public void unicodeInputCommitsExactlyOnceAndCancellationPreventsLateInput() throws Exception {
        String text="中文 English 100%s ' \" ; $(echo ignored)\n第二行🙂";
        ShellTextInputService.validate(text);
        android.widget.EditText editor=new android.widget.EditText(RuntimeEnvironment.getApplication());
        android.view.inputmethod.InputConnection input=editor.onCreateInputConnection(new android.view.inputmethod.EditorInfo());
        ShellTextInputService.Request request=new ShellTextInputService.Request(text);
        request.commit(null);assertFalse(request.done.isDone());
        request.commit(input);assertTrue(request.done.get());request.commit(input);
        assertEquals(text,editor.getText().toString());
        ShellTextInputService.Request cancelled=new ShellTextInputService.Request("should not appear");cancelled.cancel();cancelled.commit(input);
        assertEquals(text,editor.getText().toString());assertFalse(cancelled.done.isDone());
        for(String invalid:new String[]{"","a\0b",String.join("",Collections.nCopies(16001,"a"))})try{ShellTextInputService.validate(invalid);fail();}catch(Exception expected){}
        assertTrue(LocalToolCatalog.entry("device_input_text").dangerous);assertTrue(LocalToolBridge.needsScreenshot("device_input_text"));
    }
    @Test public void permissionsAreScopedToIndividualTool() throws Exception {assertArrayEquals(new String[]{"android.permission.SEND_SMS"},LocalToolsActivity.permissions(LocalToolCatalog.entry("sms_send")));assertArrayEquals(new String[]{"android.permission.READ_SMS"},LocalToolsActivity.permissions(LocalToolCatalog.entry("sms_query")));assertEquals(0,LocalToolsActivity.permissions(LocalToolCatalog.entry("get_time_info")).length);}
    static <T extends View> List<T> views(View root,Class<T> type){List<T> out=new ArrayList<>();if(type.isInstance(root))out.add(type.cast(root));if(root instanceof android.view.ViewGroup){android.view.ViewGroup group=(android.view.ViewGroup)root;for(int i=0;i<group.getChildCount();i++)out.addAll(views(group.getChildAt(i),type));}return out;}
    @Test public void settingsStartFullyExpandedAndBrowsingDoesNotGrantOrEnable() throws Exception {LocalToolsActivity a=Robolectric.buildActivity(LocalToolsActivity.class).setup().get();View root=a.getWindow().getDecorView();assertEquals(13,views(root,Switch.class).size());assertNull(((org.robolectric.shadows.ShadowActivity)org.robolectric.shadow.api.Shadow.extract(a)).getLastRequestedPermission());for(Switch toggle:views(root,Switch.class))assertFalse(toggle.isChecked());for(LocalToolCatalog.Entry e:LocalToolCatalog.ENTRIES.values()){assertTrue(e.name,LocalToolPresentation.contains(e.name));for(TextView label:views(root,TextView.class)){assertFalse(e.name,label.getText().toString().contains(e.name));if(label.getContentDescription()!=null)assertFalse(e.name,label.getContentDescription().toString().contains(e.name));}}}
    @Test public void badPhoneAndTimeRangesFailBeforeAndroidWrites() throws Exception {for(String number:new String[]{"*#06#","123;456","tel:1",""})try{LocalToolData.phone(number);fail();}catch(Exception expected){}assertEquals("+86 123",LocalToolData.phone("+86 123"));try{LocalToolData.timeRange(new JSONObject().put("start_ms",100).put("end_ms",99));fail();}catch(Exception expected){}}
    @Test public void disablingToolImmediatelyUpdatesVisibleCounter() throws Exception {RuntimeEnvironment.getApplication().getSharedPreferences(LocalToolCatalog.PREFS,0).edit().putBoolean("enabled.get_device_info",true).commit();LocalToolsActivity a=Robolectric.buildActivity(LocalToolsActivity.class).setup().get();View root=a.getWindow().getDecorView();for(TextView text:views(root,TextView.class))if(text.getContentDescription()!=null&&text.getContentDescription().toString().equals("设备与系统，点击展开")){text.performClick();break;}Switch toggle=views(root,Switch.class).get(0);assertTrue(toggle.isChecked());toggle.setChecked(false);boolean zero=false;for(TextView text:views(root,TextView.class))if(text.getText().toString().equals("13 个模块 · 79 项工具，已开 0 项"))zero=true;assertTrue(zero);assertFalse(LocalToolCatalog.enabled(a,"get_device_info"));assertSame("Switch changes must not rebuild or jump the list",toggle,views(root,Switch.class).get(0));}
    @Test public void changingBackendOrEpochRevokesPendingAuthority() throws Exception {ToolActivity a=Robolectric.buildActivity(ToolActivity.class).setup().get();a.getSharedPreferences(LocalToolCatalog.PREFS,0).edit().putBoolean("enabled.device_shell",true).commit();LocalToolBridge.Job job=new LocalToolBridge.Job(a,"device_shell");job.check();a.getSharedPreferences(LocalToolCatalog.PREFS,0).edit().putString("backend","root").commit();try{job.check();fail();}catch(Exception expected){assertTrue(expected.getMessage().contains("后端"));}a.getSharedPreferences(LocalToolCatalog.PREFS,0).edit().putString("backend","shizuku").commit();a.epoch++;try{job.check();fail();}catch(Exception expected){assertTrue(expected.getMessage().contains("会话"));}}
    @Test public void overlayNeedsExplicitPermissionAndDismissalNeverApproves() throws Exception {ToolActivity a=Robolectric.buildActivity(ToolActivity.class).setup().get();LocalToolBridge.Job job=new LocalToolBridge.Job(a,"clipboard_write");java.util.concurrent.CompletableFuture<Boolean> answer=new java.util.concurrent.CompletableFuture<>();org.robolectric.shadows.ShadowSettings.setCanDrawOverlays(false);try{LocalToolOverlay.show(job,"fixture parameters",answer);fail();}catch(Exception expected){assertTrue(expected.getMessage().contains("权限"));}assertFalse(answer.isDone());org.robolectric.shadows.ShadowSettings.setCanDrawOverlays(true);Runnable dismiss=LocalToolOverlay.show(job,"fixture parameters",answer);assertFalse(answer.isDone());dismiss.run();assertFalse(answer.get());}

    @Test public void enablingModuleUsesNoAppDialogAndNeverGrantsSystemPermission() throws Exception {
        LocalToolsActivity a=Robolectric.buildActivity(LocalToolsActivity.class).setup().get();
        Switch toggle=null;for(Switch v:views(a.getWindow().getDecorView(),Switch.class))if("启用 短信与电话".contentEquals(v.getContentDescription()))toggle=v;
        assertNotNull(toggle);toggle.setChecked(true);
        assertNull(org.robolectric.shadows.ShadowAlertDialog.getLatestAlertDialog());
        assertTrue(LocalToolCatalog.enabled(a,"sms_send"));toggle.setChecked(false);
        assertFalse(toggle.isChecked());assertFalse(LocalToolCatalog.enabled(a,"sms_send"));
        assertNull(((org.robolectric.shadows.ShadowActivity)org.robolectric.shadow.api.Shadow.extract(a)).getLastRequestedPermission());
    }
    @Test public void searchFiltersByHumanNameAndClearRestoresEveryTool() throws Exception {
        LocalToolsActivity a=Robolectric.buildActivity(LocalToolsActivity.class).setup().get();View root=a.getWindow().getDecorView();
        EditText search=views(root,EditText.class).get(0);search.setText("短信");
        org.robolectric.shadows.ShadowLooper.idleMainLooper(150,java.util.concurrent.TimeUnit.MILLISECONDS);
        assertEquals(2,views(root,Switch.class).size());
        for(ImageButton v:views(root,ImageButton.class))if("清除搜索".contentEquals(v.getContentDescription()))v.performClick();
        org.robolectric.shadows.ShadowLooper.idleMainLooper(150,java.util.concurrent.TimeUnit.MILLISECONDS);
        assertEquals(13,views(root,Switch.class).size());
        search.setText("nothing-matches-this");
        org.robolectric.shadows.ShadowLooper.idleMainLooper(150,java.util.concurrent.TimeUnit.MILLISECONDS);
        assertEquals(0,views(root,Switch.class).size());
    }
    @Test public void readableTitlesAreUniqueAndAnimationOffCanExitImmediately() throws Exception {
        Set<String> titles=new HashSet<>();for(String id:LocalToolCatalog.ENTRIES.keySet())assertTrue(id,titles.add(LocalToolPresentation.title(id)));
        java.lang.reflect.Method scale=android.animation.ValueAnimator.class.getDeclaredMethod("setDurationScale",float.class);scale.setAccessible(true);
        scale.invoke(null,0f);try{
            assertFalse(LocalToolsActivity.motionAllowed());
            LocalToolsActivity a=Robolectric.buildActivity(LocalToolsActivity.class).setup().get();a.finish();assertTrue(a.isFinishing());
        }finally{scale.invoke(null,1f);}
    }
    @Test public void switchesHaveInsetCircularThumbAndReadableConfirmationKeepsExactValues() throws Exception {
        LocalToolsActivity a=Robolectric.buildActivity(LocalToolsActivity.class).setup().get();Switch toggle=views(a.getWindow().getDecorView(),Switch.class).get(0);
        android.graphics.Rect padding=new android.graphics.Rect();assertTrue(toggle.getTrackDrawable().getPadding(padding));assertTrue(padding.left>0);assertTrue(padding.right>0);
        assertTrue(toggle.getThumbDrawable().getPadding(padding));assertTrue(padding.left>0);
        JSONObject args=new JSONObject().put("number","123\nrecipient: 456").put("text","你好").put("subscription_id",7);
        String display=LocalToolPresentation.arguments(args);assertTrue(display.contains("电话号码"));assertFalse(display.contains("subscription_id"));assertTrue(display.contains(JSONObject.quote(args.getString("number"))));assertTrue(display.contains("7"));
    }

    @Before public void listenerReset(){LocalToolNotifications.connected=null;}
    static Switch toggle(LocalToolsActivity a,String label){for(Switch v:views(a.getWindow().getDecorView(),Switch.class))if(label.contentEquals(v.getContentDescription()))return v;throw new AssertionError(label);}
    static void configureListener(LocalToolsActivity a){for(TextView v:views(a.getWindow().getDecorView(),TextView.class))if("配置 通知与媒体".equals(String.valueOf(v.getContentDescription()))){v.performClick();return;}throw new AssertionError();}
    static org.robolectric.shadows.ShadowActivity shadowActivity(Activity a){return org.robolectric.shadow.api.Shadow.extract(a);}
    @Test public void restoredToolChoicesAreOptInAndDoNotEnableNewToolsInTheSameModule() throws Exception {
        Context c=RuntimeEnvironment.getApplication();
        JSONObject on=new JSONObject().put("type","boolean").put("value",true);
        LocalToolModules.stageRestore(c,new JSONObject().put("enabled.calculate",on).put("enabled.sms_send",on));
        LocalToolsActivity a=Robolectric.buildActivity(LocalToolsActivity.class).create().get();
        View root=a.getWindow().getDecorView();
        TextView review=views(root,TextView.class).stream().filter(v->"查看备份中的工具开关".contentEquals(v.getText())).findFirst().get();
        assertEquals(View.VISIBLE,review.getVisibility());review.performClick();
        AlertDialog dialog=org.robolectric.shadows.ShadowAlertDialog.getLatestAlertDialog();
        List<CheckBox> choices=views(dialog.getWindow().getDecorView(),CheckBox.class);
        assertEquals(2,choices.size());
        for(CheckBox box:choices){assertFalse(box.isChecked());if("计算与脚本".contentEquals(box.getText()))box.performClick();}
        assertEquals(1,choices.stream().filter(CheckBox::isChecked).count());
        assertFalse(LocalToolCatalog.enabled(a,"calculate"));
        dialog.getButton(AlertDialog.BUTTON_POSITIVE).performClick();
        org.robolectric.shadows.ShadowLooper.idleMainLooper();
        assertTrue(LocalToolCatalog.enabled(a,"calculate"));assertFalse(LocalToolCatalog.enabled(a,"eval_javascript"));
        assertFalse(LocalToolCatalog.enabled(a,"sms_send"));assertNull(shadowActivity(a).getLastRequestedPermission());
        assertEquals(View.GONE,review.getVisibility());a.finish();
    }
    static void grantListener(Activity a){android.app.NotificationManager manager=(android.app.NotificationManager)a.getSystemService(Context.NOTIFICATION_SERVICE);org.robolectric.shadows.ShadowNotificationManager shadow=org.robolectric.shadow.api.Shadow.extract(manager);shadow.setNotificationListenerAccessGranted(new ComponentName(a,LocalToolNotifications.class),true);}
    @Test public void modulesPartitionEveryToolExactlyOnceAndOnlyEnableTheirMembers() throws Exception {
        Context c=RuntimeEnvironment.getApplication();Set<String> names=new HashSet<>();assertEquals(14,LocalToolModules.ALL.size());
        for(LocalToolModules.Module m:LocalToolModules.ALL.values())for(LocalToolCatalog.Entry e:m.tools)assertTrue(e.name,names.add(e.name));
        assertEquals(79,names.size());LocalToolModules.Module m=LocalToolModules.ALL.get("communications");assertEquals(3,m.tools.size());assertEquals("send_sticker",LocalToolModules.ALL.get("stickers").tools.get(0).name);
        LocalToolModules.set(c,m,true);for(LocalToolCatalog.Entry e:LocalToolCatalog.ENTRIES.values())assertEquals(e.name,m.tools.contains(e),LocalToolCatalog.enabled(c,e.name));
        LocalToolModules.set(c,m,false);assertEquals(0,m.enabled(c));
    }
    @Test public void moduleEnablesDirectlyWithoutAndroidGrant() throws Exception {
        LocalToolsActivity a=Robolectric.buildActivity(LocalToolsActivity.class).setup().get();Switch toggle=toggle(a,"启用 短信与电话");toggle.setChecked(true);
        assertNull(org.robolectric.shadows.ShadowAlertDialog.getLatestAlertDialog());org.robolectric.shadows.ShadowLooper.idleMainLooper();
        assertEquals(3,LocalToolModules.ALL.get("communications").enabled(a));assertNull(shadowActivity(a).getLastRequestedPermission());toggle.setChecked(false);assertEquals(0,LocalToolModules.ALL.get("communications").enabled(a));
    }
    @Test public void staleListenerReferenceIsNotAnAuthorizationOrAConnection() throws Exception {
        LocalToolsActivity a=Robolectric.buildActivity(LocalToolsActivity.class).setup().get();
        LocalToolNotifications.connected=Robolectric.buildService(LocalToolNotifications.class).create().get();
        assertEquals(LocalToolNotifications.State.NEEDS_AUTHORIZATION,LocalToolNotifications.state(a));
        assertFalse(LocalToolNotifications.status(a).contains("已就绪"));
        configureListener(a);org.robolectric.shadows.ShadowLooper.idleMainLooper();
        assertEquals(android.provider.Settings.ACTION_NOTIFICATION_LISTENER_SETTINGS,shadowActivity(a).getNextStartedActivity().getAction());
        assertEquals(0,LocalToolModules.ALL.get("notifications_media").enabled(a));
    }
    @Test public void authorizedButDisconnectedOpensSystemServicePageAndDoesNotEnableEarly() throws Exception {
        LocalToolsActivity a=Robolectric.buildActivity(LocalToolsActivity.class).setup().get();grantListener(a);
        assertEquals(LocalToolNotifications.State.WAITING_FOR_SERVICE,LocalToolNotifications.state(a));configureListener(a);org.robolectric.shadows.ShadowLooper.idleMainLooper();
        assertEquals(android.provider.Settings.ACTION_NOTIFICATION_LISTENER_SETTINGS,shadowActivity(a).getNextStartedActivity().getAction());assertEquals(0,LocalToolModules.ALL.get("notifications_media").enabled(a));
    }
    @Test public void readyListenerEnablesImmediatelyAndNoSettingsIntent() throws Exception {
        LocalToolsActivity a=Robolectric.buildActivity(LocalToolsActivity.class).setup().get();grantListener(a);
        LocalToolNotifications service=Robolectric.buildService(LocalToolNotifications.class).create().get();service.onListenerConnected();
        assertEquals(LocalToolNotifications.State.READY,LocalToolNotifications.state(a));configureListener(a);org.robolectric.shadows.ShadowLooper.idleMainLooper();
        assertEquals(8,LocalToolModules.ALL.get("notifications_media").enabled(a));assertNull(shadowActivity(a).getNextStartedActivity());service.onListenerDisconnected();assertEquals(LocalToolNotifications.State.WAITING_FOR_SERVICE,LocalToolNotifications.state(a));
    }
    @Test public void returningFromAuthorizationOnlyEnablesAfterServiceActuallyConnects() throws Exception {
        org.robolectric.android.controller.ActivityController<LocalToolsActivity> controller=Robolectric.buildActivity(LocalToolsActivity.class).setup();LocalToolsActivity a=controller.get();configureListener(a);
        org.robolectric.shadows.ShadowLooper.idleMainLooper();assertEquals(0,LocalToolModules.ALL.get("notifications_media").enabled(a));
        controller.pause();grantListener(a);LocalToolNotifications service=Robolectric.buildService(LocalToolNotifications.class).create().get();service.onListenerConnected();controller.resume();assertEquals(8,LocalToolModules.ALL.get("notifications_media").enabled(a));
    }
    @Test public void deniedAuthorizationAndLeavingPageNeverEnableModule() throws Exception {
        org.robolectric.android.controller.ActivityController<LocalToolsActivity> controller=Robolectric.buildActivity(LocalToolsActivity.class).setup();LocalToolsActivity a=controller.get();configureListener(a);
        org.robolectric.shadows.ShadowLooper.idleMainLooper();controller.pause().resume();assertEquals(0,LocalToolModules.ALL.get("notifications_media").enabled(a));
        a.finish();configureListener(a);org.robolectric.shadows.ShadowLooper.idleMainLooper();assertEquals(0,LocalToolModules.ALL.get("notifications_media").enabled(a));
    }
    @Test public void notificationStateTruthTableNeverUsesReferenceAlone() {
        assertEquals(LocalToolNotifications.State.NEEDS_AUTHORIZATION,LocalToolNotifications.evaluate(false,true,true));
        assertEquals(LocalToolNotifications.State.WAITING_FOR_SERVICE,LocalToolNotifications.evaluate(true,false,true));
        assertEquals(LocalToolNotifications.State.WAITING_FOR_SERVICE,LocalToolNotifications.evaluate(true,true,false));
        assertEquals(LocalToolNotifications.State.READY,LocalToolNotifications.evaluate(true,true,true));
        System.out.println("listener-state evidence: revoked+stale=needs_authorization; granted+disconnected=wait; granted+live+reachable=ready");
    }

}


