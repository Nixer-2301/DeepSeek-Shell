package com.local.deepseekshell;

import android.animation.ValueAnimator;
import android.app.*;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.view.*;
import android.widget.*;
import java.lang.reflect.Field;
import org.junit.*;
import org.junit.runner.RunWith;
import org.robolectric.*;
import org.robolectric.annotation.*;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class) @Config(manifest=Config.NONE,sdk=28,qualifiers="w360dp-h800dp-xhdpi") @LooperMode(LooperMode.Mode.PAUSED)
public class ShellThemeTest {
    private static void endTheme() throws Exception {
        Field f=ShellTheme.class.getDeclaredField("transition");f.setAccessible(true);
        ValueAnimator animator=(ValueAnimator)f.get(null);if(animator!=null)animator.end();
    }
    @Test public void liveThemeRestoresColorsAndPreservesInputAcrossNestedAndNewContent() throws Exception {
        Activity owner=Robolectric.buildActivity(Activity.class).setup().get();
        LinearLayout root=MarketUi.vertical(owner);root.setBackground(MarketUi.shape(owner,Color.WHITE,24));
        EditText input=new EditText(owner);input.setText("保留未保存的内容");input.setTextColor(MarketUi.TEXT);root.addView(input);
        TextView warning=MarketUi.text(owner,"危险操作",14,Color.RED);root.addView(warning);
        LinearLayout row=MarketUi.quickRow(owner,"设置","快捷入口",14);root.addView(row);
        ImageView arrow=(ImageView)((LinearLayout)row.getChildAt(0)).getChildAt(1);
        owner.setContentView(root);ShellTheme.watch(root);
        ShellTheme.set(owner,true);
        Field f=ShellTheme.class.getDeclaredField("transition");f.setAccessible(true);
        ValueAnimator animator=(ValueAnimator)f.get(null);assertNotNull(animator);animator.setCurrentPlayTime(100);
        int middle=((GradientDrawable)root.getBackground()).getColor().getDefaultColor();assertNotEquals(Color.WHITE,middle);assertNotEquals(Color.BLACK,middle);
        endTheme();assertEquals(Color.BLACK,((GradientDrawable)root.getBackground()).getColor().getDefaultColor());
        assertTrue(Color.luminance(input.getCurrentTextColor())>.8);assertEquals(Color.RED,warning.getCurrentTextColor());
        assertTrue(Color.luminance(arrow.getImageTintList().getDefaultColor())>.8);
        ShellTheme.watch(owner.getWindow().getDecorView()); // Reparented popup/page must not get two competing palettes.
        ShellTheme.watch(root);
        TextView extra=MarketUi.text(owner,"异步加载内容",14,MarketUi.MUTED);root.addView(extra);
        owner.getWindow().getDecorView().getViewTreeObserver().dispatchOnGlobalLayout();
        assertTrue(Color.luminance(extra.getCurrentTextColor())>.45);
        android.graphics.drawable.Drawable stable=root.getBackground();
        owner.getWindow().getDecorView().getViewTreeObserver().dispatchOnGlobalLayout();assertSame(stable,root.getBackground());
        ShellTheme.set(owner,false);endTheme();assertEquals(Color.WHITE,((GradientDrawable)root.getBackground()).getColor().getDefaultColor());
        assertEquals(MarketUi.TEXT,input.getCurrentTextColor());assertEquals(MarketUi.MUTED,extra.getCurrentTextColor());
        assertEquals(MarketUi.TEXT,arrow.getImageTintList().getDefaultColor());
        assertEquals("保留未保存的内容",input.getText().toString());owner.finish();
    }
    @Test public void newDialogsInheritDarkThemeHaveInsetsRoundCornersAndWorkingClose() throws Exception {
        Activity owner=Robolectric.buildActivity(Activity.class).setup().get();ShellTheme.set(owner,true);endTheme();
        Dialog dialog=ShellPage.show(owner,"关于",AboutContent.view(owner));
        WindowManager.LayoutParams params=dialog.getWindow().getAttributes();
        assertTrue((params.flags&WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN)!=0);
        assertEquals(Math.round(owner.getResources().getDisplayMetrics().widthPixels*.92f),params.width);
        assertEquals(Math.round(owner.getResources().getDisplayMetrics().heightPixels*.94f),params.height);
        View decor=dialog.getWindow().getDecorView();assertTrue(decor.getClipToOutline());
        GradientDrawable background=(GradientDrawable)decor.getBackground();assertEquals(Color.BLACK,background.getColor().getDefaultColor());
        assertEquals(MarketUi.dp(owner,32),background.getCornerRadius(),.01);
        View close=UiMotionTest.described(decor,"关闭页面");assertNotNull(close);close.performClick();
        org.robolectric.shadows.ShadowLooper.idleMainLooper(500,java.util.concurrent.TimeUnit.MILLISECONDS);assertFalse(dialog.isShowing());
        ShellTheme.set(owner,false);endTheme();owner.finish();
    }
    @Test public void detailPageAppliesInsetsAndCloseAfterItsContentExists() throws Exception {
        Activity owner=Robolectric.buildActivity(Activity.class).setup().get();ShellTheme.set(owner,true);endTheme();
        InformationSettingsActivity detail=Robolectric.buildActivity(InformationSettingsActivity.class).setup().get();
        View decor=detail.getWindow().getDecorView();View close=UiMotionTest.described(decor,"关闭页面");assertNotNull(close);
        assertEquals(Math.round(detail.getResources().getDisplayMetrics().widthPixels*.92f),detail.getWindow().getAttributes().width);
        assertEquals(Color.BLACK,((GradientDrawable)decor.getBackground()).getColor().getDefaultColor());
        close.performClick();org.robolectric.shadows.ShadowLooper.idleMainLooper(500,java.util.concurrent.TimeUnit.MILLISECONDS);assertTrue(detail.isFinishing());
        ShellTheme.set(owner,false);endTheme();owner.finish();
    }
}
