package com.local.deepseekshell;

import android.app.*;
import android.view.*;
import java.util.*;
import org.json.JSONObject;
import org.junit.*;
import org.junit.runner.RunWith;
import org.robolectric.*;
import org.robolectric.annotation.*;
import org.robolectric.shadows.ShadowDialog;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class) @Config(manifest=Config.NONE,sdk=28) @LooperMode(LooperMode.Mode.PAUSED)
public class UiMotionTest {
    @Before public void assets() throws Exception {PersonaPresetMigrationTest.assets(RuntimeEnvironment.getApplication());}
    static Object field(Object owner,String name) throws Exception {java.lang.reflect.Field f=owner.getClass().getDeclaredField(name);f.setAccessible(true);return f.get(owner);}
    static View described(View view,String description){if(description.contentEquals(view.getContentDescription()==null?"":view.getContentDescription()))return view;if(view instanceof ViewGroup)for(int i=0;i<((ViewGroup)view).getChildCount();i++){View found=described(((ViewGroup)view).getChildAt(i),description);if(found!=null)return found;}return null;}
    // #region debug: optional synthetic UI-state evidence, never part of the APK.
    static void trace(String hypothesis,JSONObject data) throws Exception {String session=System.getenv("SHELL_MOTION_DEBUG_SESSION");if(session==null||session.isEmpty())return;java.net.HttpURLConnection connection=(java.net.HttpURLConnection)new java.net.URL("http://localhost:8787/log").openConnection();connection.setRequestMethod("POST");connection.setDoOutput(true);connection.setConnectTimeout(1000);connection.setReadTimeout(1000);JSONObject payload=new JSONObject().put("sessionId",session).put("hypothesisId",hypothesis).put("runId","1".equals(System.getenv("SHELL_MOTION_BASELINE"))?"before":"after").put("msg","native motion geometry").put("data",data);try{connection.getOutputStream().write(payload.toString().getBytes(java.nio.charset.StandardCharsets.UTF_8));assertEquals(200,connection.getResponseCode());}finally{connection.disconnect();}}
    // #endregion
    @Test public void observeResizeRowStaggerAndMenuScale() throws Exception {
        Activity a=Robolectric.buildActivity(Activity.class).setup().get();MemorySpaceDialog.show(a,"");Dialog space=ShadowDialog.getLatestDialog();int before=space.getWindow().getAttributes().height;View expand=described(space.getWindow().getDecorView(),"放大或还原记忆空间");assertNotNull(expand);expand.performClick();trace("H1",new JSONObject().put("height_before",before).put("height_immediately_after",space.getWindow().getAttributes().height));space.dismiss();a.finish();
        LocalToolsActivity tools=Robolectric.buildActivity(LocalToolsActivity.class).setup().get();View root=(View)field(tools,"root");root.measure(View.MeasureSpec.makeMeasureSpec(720,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(1280,View.MeasureSpec.EXACTLY));root.layout(0,0,720,1280);root.getViewTreeObserver().dispatchOnPreDraw();Map<?,?> bindings=(Map<?,?>)field(tools,"bindings");int staggered=0;for(Object binding:bindings.values()){View row=(View)field(binding,"row");if(row.animate().getStartDelay()>0)staggered++;assertEquals(1,row.getAlpha(),0);assertEquals(0,row.getTranslationY(),0);assertEquals(1,row.getScaleX(),0);}trace("H2",new JSONObject().put("staggered_rows",staggered).put("module_count",bindings.size()));assertEquals(0,staggered);tools.finish();
        SkillManagerActivity skills=Robolectric.buildActivity(SkillManagerActivity.class).setup().get();View menu=(View)field(skills,"actionMenu");trace("H3",new JSONObject().put("menu_scale_x",menu.getScaleX()).put("menu_scale_y",menu.getScaleY()).put("menu_translation_y",menu.getTranslationY()));assertEquals(1,menu.getScaleX(),0);assertEquals(1,menu.getScaleY(),0);skills.finish();
    }
    @Test public void resizeHasIntermediateBoundsAndCanReverseOrClose() throws Exception {
        Activity owner=Robolectric.buildActivity(Activity.class).setup().get();Dialog dialog=new Dialog(owner);dialog.show();UiMotion.DialogBounds bounds=new UiMotion.DialogBounds(dialog,owner);bounds.resize(300,400,false);bounds.resize(800,900,true);android.animation.ValueAnimator opening=bounds.animator;assertNotNull(opening);opening.setCurrentPlayTime(100);int midW=dialog.getWindow().getAttributes().width,midH=dialog.getWindow().getAttributes().height;assertTrue(midW>300&&midW<800);assertTrue(midH>400&&midH<900);trace("H1",new JSONObject().put("intermediate_width",midW).put("intermediate_height",midH).put("duration_ms",opening.getDuration()));bounds.resize(320,420,true);assertEquals(midH,dialog.getWindow().getAttributes().height);opening.setCurrentPlayTime(240);assertEquals(midH,dialog.getWindow().getAttributes().height);bounds.animator.end();assertEquals(320,dialog.getWindow().getAttributes().width);assertEquals(420,dialog.getWindow().getAttributes().height);bounds.resize(800,900,true);bounds.close();assertNull(bounds.animator);assertTrue(bounds.closed);dialog.dismiss();owner.finish();
    }
    @Test public void disabledAnimationsApplyFinalBoundsAndAllowImmediateExit() throws Exception {
        java.lang.reflect.Method duration=android.animation.ValueAnimator.class.getDeclaredMethod("setDurationScale",float.class);duration.setAccessible(true);duration.invoke(null,0f);try{Activity owner=Robolectric.buildActivity(Activity.class).setup().get();Dialog dialog=new Dialog(owner);dialog.show();UiMotion.DialogBounds bounds=new UiMotion.DialogBounds(dialog,owner);bounds.resize(300,400,false);bounds.resize(600,800,true);assertNull(bounds.animator);assertEquals(800,dialog.getWindow().getAttributes().height);View v=new View(owner);v.setScaleX(.9f);UiMotion.enter(v);assertEquals(1,v.getScaleX(),0);assertEquals(1,v.getAlpha(),0);final boolean[] ended={false};UiMotion.exit(v,()->ended[0]=true);assertTrue(ended[0]);bounds.close();dialog.dismiss();owner.finish();}finally{duration.invoke(null,1f);}
    }
    @Test public void openingAndClosingSkillMenuNeverScaleOrLeaveStaleHideCallbacks() throws Exception {
        SkillManagerActivity a=Robolectric.buildActivity(SkillManagerActivity.class).setup().get();java.lang.reflect.Method open=a.getClass().getDeclaredMethod("openMenu"),close=a.getClass().getDeclaredMethod("closeMenu");open.setAccessible(true);close.setAccessible(true);View menu=(View)field(a,"actionMenu");open.invoke(a);close.invoke(a);open.invoke(a);org.robolectric.shadows.ShadowLooper.idleMainLooper(500,java.util.concurrent.TimeUnit.MILLISECONDS);assertEquals(View.VISIBLE,menu.getVisibility());assertEquals(1,menu.getScaleX(),0);assertEquals(1,menu.getScaleY(),0);assertEquals(1,menu.getAlpha(),.001);a.finish();
    }
}
