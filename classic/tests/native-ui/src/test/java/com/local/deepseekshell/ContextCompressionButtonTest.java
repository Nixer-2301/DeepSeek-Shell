package com.local.deepseekshell;

import android.app.Activity;
import android.app.AlertDialog;
import android.webkit.ValueCallback;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.TimeUnit;
import org.junit.After;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.android.controller.ActivityController;
import org.robolectric.annotation.Config;
import org.robolectric.shadows.ShadowAlertDialog;
import static org.junit.Assert.*;
import org.robolectric.shadows.ShadowLooper;

@RunWith(RobolectricTestRunner.class)
@Config(manifest = Config.NONE, sdk = 28)
public class ContextCompressionButtonTest {
    private final ActivityController<Activity> owner = Robolectric.buildActivity(Activity.class).setup();
    private final Activity activity = owner.get();
    private final LinearLayout root = new LinearLayout(activity);
    private final Button button = new Button(activity);
    private final TextView status = new TextView(activity);
    private final List<Boolean> actions = new ArrayList<>();
    private final List<ValueCallback<String>> replies = new ArrayList<>();

    private void open(boolean api) {
        new ContextCompressionButton(api) {
            @Override protected void request(boolean arm, ValueCallback<String> reply) {
                actions.add(arm);
                replies.add(reply);
            }
        }.bind(button, status);
        root.addView(button);
        root.addView(status);
        activity.setContentView(root);
        ShadowLooper.idleMainLooper();
    }

    @After public void close() { owner.pause().stop().destroy(); }

    private void reply(String state, int tokens, boolean armed) {
        replies.get(replies.size() - 1).onReceiveValue("{\"state\":\"" + state + "\",\"tokens\":" + tokens
            + ",\"threshold\":200000,\"armed\":" + armed + "}");
    }

    @Test public void shortIsDimButWarnsNativelyWithoutArming() {
        open(true);
        assertEquals(List.of(false), actions);
        assertFalse(button.isEnabled());
        reply("short", 199999, false);
        assertTrue(button.isEnabled());
        assertTrue(button.getAlpha() < 1);
        assertTrue(status.getText().toString().contains("199999"));
        button.performClick();
        AlertDialog warning = ShadowAlertDialog.getLatestAlertDialog();
        TextView message = warning.findViewById(android.R.id.message);
        assertEquals("当前上下文不足20万，不能进行压缩", message.getText().toString());
        button.performClick();
        assertSame(warning, ShadowAlertDialog.getLatestAlertDialog());
        assertEquals(List.of(false), actions);
        root.removeView(button);
        assertFalse(warning.isShowing());
    }

    @Test public void inclusiveThresholdAndOneRequestUntilConfirmed() {
        open(true);
        reply("ready", 200000, false);
        assertTrue(button.isEnabled());
        assertEquals(1f, button.getAlpha(), 0f);
        button.performClick();
        button.performClick();
        assertFalse(button.isEnabled());
        assertEquals(List.of(false, true), actions);
        reply("ready", 200000, true);
        assertTrue(status.getText().toString().contains("已预约"));
        button.performClick();
        assertEquals(List.of(false, true), actions);
        assertFalse(button.isEnabled());
    }

    @Test public void explicitNonReadyStatesNeverArmAndNoPolling() {
        open(true);
        for (String state : List.of("busy", "loading", "empty", "nothing", "queued")) {
            reply(state, 210000, false);
            assertFalse(state, button.isEnabled());
            button.performClick();
            int reads = actions.size();
            ShadowLooper.idleMainLooper(15, TimeUnit.SECONDS);
            assertEquals(reads, actions.size());
            assertFalse(actions.contains(true));
            root.removeView(button);
            root.addView(button);
        }
        reply("ready", 199999, false);
        assertTrue(button.getAlpha() < 1);
        assertTrue(status.getText().toString().contains("不足20万"));
    }

    @Test public void timeoutDisconnectAndOldRepliesCannotConfirmOrReenable() {
        open(true);
        reply("ready", 200001, false);
        button.performClick();
        replies.get(1).onReceiveValue("true");
        assertFalse(button.isEnabled());
        assertTrue(status.getText().toString().contains("未收到预约确认"));
        status.performClick();
        assertEquals(List.of(false, true, false), actions);
        ShadowLooper.idleMainLooper(7, TimeUnit.SECONDS);
        assertTrue(status.isClickable());
        status.performClick();
        replies.get(2).onReceiveValue("{\"state\":\"ready\",\"tokens\":200000,\"threshold\":200000}");
        assertFalse(button.isEnabled());
        root.removeView(button);
        reply("ready", 200001, false);
        assertFalse(button.isEnabled());
        root.addView(button);
        reply("busy", 200001, false);
        status.performClick();
        reply("ready", 200001, false);
        assertTrue(button.isEnabled());
    }

    @Test public void stateChangedBeforeArmingOrRejectedMustNotShowSuccess() {
        open(true);
        reply("ready", 200001, false);
        button.performClick();
        reply("ready", 200001, false);
        assertTrue(status.getText().toString().contains("预约未成功"));
        assertFalse(button.isEnabled());
        status.performClick();
        reply("ready", 200001, false);
        button.performClick();
        reply("short", 199999, false);
        assertTrue(ShadowAlertDialog.getLatestAlertDialog().isShowing());
        assertTrue(status.getText().toString().contains("不足20万"));
        assertEquals(List.of(false, true, false, true), actions);
    }

    @Test public void officialNeverContactsPage() {
        open(false);
        assertFalse(button.isEnabled());
        button.performClick();
        status.performClick();
        assertTrue(actions.isEmpty());
    }
}
