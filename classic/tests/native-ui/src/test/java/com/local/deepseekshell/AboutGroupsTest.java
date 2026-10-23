package com.local.deepseekshell;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.content.ActivityNotFoundException;
import android.content.ClipboardManager;
import android.content.Context;
import android.widget.LinearLayout;
import android.widget.TextView;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import org.robolectric.shadows.ShadowAlertDialog;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class)
@Config(manifest=Config.NONE,sdk=28)
public class AboutGroupsTest {
    public static class RecordingActivity extends Activity {
        Intent last; boolean missing;
        @Override public void startActivity(Intent intent) {
            if(missing) throw new ActivityNotFoundException("QQ unavailable in fixture");
            last=intent;
        }
    }
    @Test public void groupButtonsOpenOnlyWhenClickedAndKeepBackNavigation() {
        RecordingActivity activity=Robolectric.buildActivity(RecordingActivity.class).setup().get();
        LinearLayout content=AboutContent.view(activity);
        assertNull(activity.last);
        for(int i=0;i<2;i++) {
            TextView button=(TextView)content.getChildAt(i+2);
            assertTrue(button.getText().toString().contains(i==0?"1121692703":"1126866896"));
            button.performClick();
            assertEquals(Intent.ACTION_VIEW,activity.last.getAction());
            assertEquals(AboutContent.groupUri(i),activity.last.getData());
            assertEquals(0,activity.last.getFlags() & Intent.FLAG_ACTIVITY_NEW_TASK);
        }
        assertTrue(AboutContent.groupUri(0).toString().endsWith("DLYTLq3A-i5qtFWZFYuLNli4GXQJNP7A"));
        assertTrue(AboutContent.groupUri(1).toString().endsWith("0w9qZsevFBbALA7kkGvac6j3yOVgZpVG"));
        activity.finish();
    }
    @Test public void missingQqOffersExplicitCopyRatherThanCrashingOrChangingClipboard() {
        RecordingActivity activity=Robolectric.buildActivity(RecordingActivity.class).setup().get();
        activity.missing=true;
        ClipboardManager clipboard=(ClipboardManager)activity.getSystemService(Context.CLIPBOARD_SERVICE);
        clipboard.setPrimaryClip(android.content.ClipData.newPlainText("existing","keep"));
        AboutContent.joinGroup(activity,1);
        AlertDialog dialog=ShadowAlertDialog.getLatestAlertDialog();
        assertTrue(dialog.isShowing());
        assertEquals("keep",clipboard.getPrimaryClip().getItemAt(0).getText());
        dialog.getButton(AlertDialog.BUTTON_POSITIVE).performClick();
        org.robolectric.shadows.ShadowLooper.idleMainLooper();
        assertEquals("1126866896",clipboard.getPrimaryClip().getItemAt(0).getText());
        activity.finish();
    }
    @Test public void aboutExistsOnlyInSettingsAndKeepsMainDataOwner() {
        RecordingActivity owner=Robolectric.buildActivity(RecordingActivity.class).setup().get();
        LinearLayout root=MarketUi.vertical(owner);
        TextView legacy=MarketUi.text(owner,"关于",14,MarketUi.TEXT);
        legacy.setContentDescription("关于\n版本记录、帮助与声明");root.addView(legacy);
        FloatingSettings.install(owner,root,15);
        assertEquals("the moved About entry must leave the original quick menu",-1,root.indexOfChild(legacy));
        assertEquals(2,root.getChildCount()); assertNull(owner.last);
        root.getChildAt(0).performClick();
        android.view.View about=LocalToolsTest.views(root,android.view.View.class).stream().filter(v->"设置：关于".contentEquals(v.getContentDescription()==null?"":v.getContentDescription())).findFirst().get();
        about.performClick();assertNull("About must open a dialog without replacing the Activity",owner.last);assertSame(owner,AboutContent.dataOwner());
        android.app.Dialog dialog=org.robolectric.shadows.ShadowDialog.getLatestDialog();assertTrue(dialog.isShowing());
        assertEquals(Math.round(owner.getResources().getDisplayMetrics().widthPixels*.92f),dialog.getWindow().getAttributes().width);
        android.view.View decor=dialog.getWindow().getDecorView();
        assertNotNull(UiMotionTest.described(decor,"关闭页面"));
        assertNotNull(UiMotionTest.described(decor,"提交问题反馈"));
        TextView export=LocalToolsTest.views(decor,TextView.class).stream().filter(v->"数据管理：导出聊天记录".contentEquals(v.getContentDescription()==null?"":v.getContentDescription())).findFirst().get();
        export.performClick();assertEquals(DataManagementActivity.class.getName(),owner.last.getComponent().getClassName());
        dialog.dismiss();assertEquals("设置目录，六个入口",root.getContentDescription());assertEquals(7,root.getChildCount());
        ((LinearLayout)root.getChildAt(0)).getChildAt(0).performClick();assertEquals(2,root.getChildCount());assertEquals(-1,root.indexOfChild(legacy));
        owner.finish();
    }
}
