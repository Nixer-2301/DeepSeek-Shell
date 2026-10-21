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
}
