package com.local.deepseekshell;
import android.app.Activity;
import android.graphics.*;
import android.view.*;
import android.widget.*;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.annotation.*;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.shadows.ShadowLooper;
import java.util.concurrent.TimeUnit;
import static org.junit.Assert.*;
import static com.local.deepseekshell.MarketLayoutTest.*;

@RunWith(RobolectricTestRunner.class)
@Config(manifest=Config.NONE,sdk=28,qualifiers="w360dp-h800dp-xhdpi")
@GraphicsMode(GraphicsMode.Mode.NATIVE)
public class EntryLoginTest {
 public static class ChatHost extends Activity {
  boolean recreated;
  @Override public void recreate() { recreated=true; }
 }

 @Test public void stalledGeckoStartupOffersRetryAndExplainsHowToReopen() {
  try(var controller=Robolectric.buildActivity(ChatHost.class).setup()) {
   ChatHost host=controller.get();
   FrameLayout root=new FrameLayout(host);
   host.setContentView(root);
   GeckoStartupStatus view=new GeckoStartupStatus(root);
   TextView message=(TextView)view.getChildAt(0), retry=(TextView)view.getChildAt(1);
   assertEquals(View.GONE,retry.getVisibility());
   ShadowLooper.idleMainLooper(20,TimeUnit.SECONDS);
   assertEquals(View.VISIBLE,retry.getVisibility());
   assertEquals("重试打开聊天",retry.getText().toString());
   assertTrue(message.getText().toString().contains("从手机最近任务划掉 DeepSeek Shell，再点图标打开"));
   retry.performClick();
   assertTrue(host.recreated);
  }
 }

 @Test public void launcherMatchesWhiteQuickMenuAndArrowFollowsTitle() throws Exception {
  PersonaMarketActivity a=attached().get();
  try {
   LinearLayout parent=MarketUi.vertical(a); parent.addView(new Button(a));
   PersonaMarketLauncher.add(a,parent);
   View entry=parent.getChildAt(1);int w=MarketUi.dp(a,300),h=MarketUi.dp(a,72);
   entry.measure(View.MeasureSpec.makeMeasureSpec(w,View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(h,View.MeasureSpec.EXACTLY));entry.layout(0,0,w,h);
   Bitmap bitmap=Bitmap.createBitmap(w,h,Bitmap.Config.ARGB_8888);entry.draw(new Canvas(bitmap));
   int color=bitmap.getPixel(w/2,MarketUi.dp(a,2));
   java.io.File output=new java.io.File("build/snapshots/quick-entry-141-repair2.png");output.getParentFile().mkdirs();
   try(java.io.OutputStream stream=new java.io.FileOutputStream(output)){bitmap.compress(Bitmap.CompressFormat.PNG,100,stream);}
   bitmap.recycle();
   trace("H1","quick-entry-surface","\"runId\":\""+(Boolean.getBoolean("shell.before")?"before":"post-fix")+"\",\"background\":"+color);
   if(Boolean.getBoolean("shell.before")){assertNotEquals(Color.WHITE,color);return;}
   assertEquals(Color.WHITE,color);
   LinearLayout titleRow=(LinearLayout)((LinearLayout)entry).getChildAt(0);
   assertTrue(titleRow.getChildAt(1) instanceof ImageView);
   View title=titleRow.getChildAt(0),arrow=titleRow.getChildAt(1);
   assertTrue(arrow.getLeft()>=title.getRight());
   assertTrue(arrow.getLeft()-title.getRight()<=MarketUi.dp(a,10));
   assertEquals((title.getTop()+title.getBottom())/2f,(arrow.getTop()+arrow.getBottom())/2f,1);
  } finally {a.onDestroy();}
 }
}
