package com.local.deepseekshell;

import static org.junit.Assert.*;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.app.Dialog;
import android.content.res.Configuration;
import android.graphics.Rect;
import android.graphics.drawable.GradientDrawable;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import org.json.JSONObject;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.android.controller.ActivityController;
import org.robolectric.shadows.ShadowLooper;
import org.robolectric.annotation.Config;
import org.robolectric.shadows.ShadowAlertDialog;
import org.robolectric.shadows.ShadowDialog;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = 28, manifest = Config.NONE)
public class AccountHealthUiTest {
    public static class FakeGecko {
        final ArrayList<String> commands = new ArrayList<>();
        final ArrayList<String> actions = new ArrayList<>();
        String nextRead = null;
        String nextDisable = null;
        Runnable onDisable = null;

        public void O(String command, JSONObject input, android.webkit.ValueCallback<String> callback) {
            commands.add(command);
            String action = input == null ? "" : input.optString("action");
            actions.add(action);
            if ("read".equals(action)) {
                callback.onReceiveValue(nextRead);
            } else if ("disable".equals(action)) {
                if (onDisable != null) onDisable.run();
                callback.onReceiveValue(nextDisable);
            } else {
                callback.onReceiveValue(null);
            }
        }
    }

    public static class Host extends Activity {
        private boolean api, foreground = true;
        private long epoch;
        private String dataScope = "health-fixture";
        private Object embedded;
    }

    private static View find(View view, String description) {
        if (description.contentEquals(view.getContentDescription() == null ? "" : view.getContentDescription())) return view;
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            for (int i = 0; i < group.getChildCount(); i++) {
                View child = find(group.getChildAt(i), description);
                if (child != null) return child;
            }
        }
        return null;
    }

    @Test public void topLevelEntryOpensCardAndCloseButtonDismisses() {
        Host owner = Robolectric.buildActivity(Host.class).setup().get();
        LinearLayout home = new LinearLayout(owner);
        FloatingSettings.install(owner, home, 16);
        View entry = null;
        for (int i = 0; i < home.getChildCount(); i++) {
            View child = home.getChildAt(i);
            if ("打开防封引擎".equals(child.getContentDescription())) entry = child;
        }
        assertNotNull("feature is a direct child of the floating menu", entry);
        entry.performClick();
        Dialog dialog = ShadowDialog.getLatestDialog();
        assertNotNull(dialog);
        assertTrue(dialog.isShowing());
        View close = find(dialog.getWindow().getDecorView(), "关闭页面");
        assertNotNull(close);
        close.performClick();
        ShadowLooper.idleMainLooper(300, java.util.concurrent.TimeUnit.MILLISECONDS);
        assertFalse(dialog.isShowing());
    }

    @Test @Config(qualifiers = "w320dp-h568dp-xhdpi")
    public void compactLargeTextKeepsTopRightCloseAndBottomReachable() {
        ActivityController<Host> controller = Robolectric.buildActivity(Host.class).setup();
        Host owner = controller.get();
        Configuration config = new Configuration(owner.getResources().getConfiguration());
        config.fontScale = 1.5f;
        controller.configurationChange(config);
        owner = controller.get();
        assertEquals(1.5f, owner.getResources().getConfiguration().fontScale, 0f);
        AccountHealthPage.show(owner);
        Dialog dialog = ShadowDialog.getLatestDialog();
        WindowManager.LayoutParams bounds = dialog.getWindow().getAttributes();
        assertEquals(Math.round(owner.getResources().getDisplayMetrics().widthPixels * .92f), bounds.width);
        assertEquals(Math.round(owner.getResources().getDisplayMetrics().heightPixels * .94f), bounds.height);
        ViewGroup decor = (ViewGroup) dialog.getWindow().getDecorView();
        layout(decor, bounds.width, bounds.height);
        assertTrue(decor.getClipToOutline());
        assertEquals(MarketUi.dp(owner, 32), ((GradientDrawable) decor.getBackground()).getCornerRadius(), .1);

        View close = find(decor, "关闭页面");
        assertNotNull(close);
        Rect closeBounds = new Rect(0, 0, close.getWidth(), close.getHeight());
        decor.offsetDescendantRectToMyCoords(close, closeBounds);
        assertTrue(closeBounds.left >= decor.getWidth() / 2 && closeBounds.top < MarketUi.dp(owner, 24));
        assertTrue(closeBounds.right <= decor.getWidth() && closeBounds.width() >= MarketUi.dp(owner, 48));
        TextView drawer = text(decor, "后台被动监测收纳箱");
        assertNotNull(drawer);
        ((View) drawer.getParent().getParent()).performClick();
        layout(decor, bounds.width, bounds.height);
        TextView last = text(decor, "最近观测（仅本机）");
        assertNotNull(last);
        assertEquals(View.VISIBLE, last.getVisibility());
        View ancestor = last;
        while (ancestor != null && !(ancestor instanceof ScrollView)) ancestor = (View) ancestor.getParent();
        assertNotNull(ancestor);
        ScrollView scroll = (ScrollView) ancestor;
        assertTrue(scroll.canScrollVertically(1));
        scroll.scrollTo(0, scroll.getChildAt(0).getHeight());
        Rect lastBounds = new Rect(0, 0, last.getWidth(), last.getHeight());
        scroll.offsetDescendantRectToMyCoords(last, lastBounds);
        assertTrue(lastBounds.top >= scroll.getScrollY() && lastBounds.bottom <= scroll.getScrollY() + scroll.getHeight());
        assertTrue(close.performClick());
        ShadowLooper.idleMainLooper(300, java.util.concurrent.TimeUnit.MILLISECONDS);
        assertFalse(dialog.isShowing());
    }

    @Test public void shieldScanInterpolatesAndRespectsReducedMotion() throws Exception {
        Host owner = Robolectric.buildActivity(Host.class).setup().get();
        AccountHealthPage.show(owner);
        Dialog dialog = ShadowDialog.getLatestDialog();
        View root = dialog.getWindow().getDecorView();
        View scan = text(root, "重新体检");
        assertNotNull(scan);
        ViewGroup heroCard = (ViewGroup) scan.getParent().getParent();
        View shield = ((ViewGroup) heroCard.getChildAt(0)).getChildAt(0);
        Field animation = shield.getClass().getDeclaredField("animator");
        Field progress = shield.getClass().getDeclaredField("progress");
        animation.setAccessible(true);
        progress.setAccessible(true);
        ValueAnimator running = (ValueAnimator) animation.get(shield);
        assertNotNull(running);
        running.setCurrentPlayTime(500);
        assertTrue(progress.getFloat(shield) > 0 && progress.getFloat(shield) < 1);

        Method scale = ValueAnimator.class.getDeclaredMethod("setDurationScale", float.class);
        scale.setAccessible(true);
        scale.invoke(null, 0f);
        try {
            assertTrue(scan.performClick());
            assertSame("reduced motion starts no new animator", running, animation.get(shield));
            assertFalse(running.isRunning());
            assertEquals(1f, progress.getFloat(shield), 0f);
            assertTrue(find(root, "关闭页面").performClick());
            assertFalse(dialog.isShowing());
        } finally {
            scale.invoke(null, 1f);
        }
    }

    @Test public void highWarningReappearsOnNextForegroundAndSkipsApi() throws Exception {
        Host owner = Robolectric.buildActivity(Host.class).setup().get();
        AccountHealth.onResume(owner);
        ShadowLooper.idleMainLooper();
        String key = "1".repeat(64);
        send(owner, "signed-in", key);
        send(owner, "expired", key);
        send(owner, "expired", key);
        assertNull(ShadowAlertDialog.getLatestAlertDialog());
        send(owner, "signed-in", key);
        send(owner, "expired", key);
        assertTrue(ShadowAlertDialog.getLatestAlertDialog().isShowing());
        TextView message = ShadowAlertDialog.getLatestAlertDialog().findViewById(android.R.id.message);
        assertTrue(message.getText().toString().contains("建议至少搁置至"));
        AccountHealth.onPause(owner);
        assertFalse(ShadowAlertDialog.getLatestAlertDialog().isShowing());
        AccountHealth.onResume(owner);
        ShadowLooper.idleMainLooper();
        assertTrue(ShadowAlertDialog.getLatestAlertDialog().isShowing());
        AccountHealth.onPause(owner);
        owner.api = true;
        AccountHealth.onResume(owner);
        ShadowLooper.idleMainLooper();
        assertFalse(ShadowAlertDialog.getLatestAlertDialog().isShowing());
        send(owner, "signed-in", key);
        send(owner, "expired", key);
        owner.api = false;
        assertEquals("API mode cannot add an official login loss", 2, AccountHealth.snapshot(owner).losses);
    }

    @Test public void cancellingItemReminderKeepsTheUnderlyingObservation() throws Exception {
        Host owner = Robolectric.buildActivity(Host.class).setup().get();
        String key = "4".repeat(64);
        send(owner, "signed-in", key);
        send(owner, "training-on", key);
        AccountHealthPage.show(owner);
        View page = ShadowDialog.getLatestDialog().getWindow().getDecorView();
        ViewGroup card = (ViewGroup) text(page, "改进模型").getParent().getParent();
        assertNotNull(text(page, "有项目需要留意"));
        text(card, "取消提醒").performClick();
        assertTrue(AccountHealth.snapshot(owner).muted(1));
        assertEquals("on", AccountHealth.snapshot(owner).training);
        assertNotNull(text(page, "最近观测概况"));
        assertNotNull(text(card, "上次官网设置 · 已开启"));
        text(card, "恢复提醒").performClick();
        assertFalse(AccountHealth.snapshot(owner).muted(1));
        assertNotNull(text(page, "有项目需要留意"));
    }

    @Test public void returningToHighRiskSlotWarnsWithoutWaitingForWebsite() throws Exception {
        Host owner = Robolectric.buildActivity(Host.class).setup().get();
        owner.embedded = new Object();
        AccountHealth.onResume(owner);
        ShadowLooper.idleMainLooper();
        String key = "1".repeat(64);
        send(owner, "signed-in", key);
        send(owner, "expired", key);
        send(owner, "signed-in", key);
        send(owner, "expired", key);
        Dialog first = ShadowAlertDialog.getLatestAlertDialog();
        assertTrue(first.isShowing());
        first.dismiss();
        AccountHealthPage.show(owner);
        Dialog page = ShadowDialog.getLatestDialog();
        TextView drawer = text(page.getWindow().getDecorView(), "后台被动监测收纳箱");
        assertNotNull(drawer);
        ((View) drawer.getParent().getParent()).performClick();
        ArrayList<View> timeline = new ArrayList<>();
        page.getWindow().getDecorView().findViewsWithText(timeline, "官网登录失效", View.FIND_VIEWS_WITH_TEXT);
        assertEquals(1, timeline.size());
        assertEquals(4, ((TextView) timeline.get(0)).getText().toString().split("\n").length);
        page.dismiss();

        android.content.SharedPreferences profiles = owner.getSharedPreferences(
                "shell_official_profiles_" + owner.dataScope, Activity.MODE_PRIVATE);
        profiles.edit().putString("active", "2".repeat(32)).commit();
        AccountHealth.onPageChanged(owner);
        ShadowLooper.idleMainLooper();
        assertFalse(first.isShowing());
        assertEquals(0, AccountHealth.snapshot(owner).losses);
        assertEquals(0, AccountHealth.snapshot(owner).recent.length());

        profiles.edit().remove("active").commit();
        AccountHealth.onPageChanged(owner);
        ShadowLooper.idleMainLooper();
        Dialog second = ShadowAlertDialog.getLatestAlertDialog();
        assertNotSame(first, second);
        assertTrue(second.isShowing());

        owner.api = true;
        AccountHealth.onPageChanged(owner);
        ShadowLooper.idleMainLooper();
        assertFalse(second.isShowing());
        owner.api = false;
        AccountHealth.onPageChanged(owner);
        ShadowLooper.idleMainLooper();
        Dialog third = ShadowAlertDialog.getLatestAlertDialog();
        assertNotSame(second, third);
        assertTrue(third.isShowing());
    }

    @Test public void recreatedActivityWarnsFromPersistedProfile() throws Exception {
        ActivityController<Host> controller = Robolectric.buildActivity(Host.class).setup();
        Host owner = controller.get();
        AccountHealth.onResume(owner);
        ShadowLooper.idleMainLooper();
        String key = "3".repeat(64);
        send(owner, "signed-in", key);
        send(owner, "expired", key);
        send(owner, "signed-in", key);
        send(owner, "expired", key);
        Dialog first = ShadowAlertDialog.getLatestAlertDialog();
        assertTrue(first.isShowing());
        AccountHealth.onPause(owner);
        controller.pause().stop().destroy();

        Host restarted = Robolectric.buildActivity(Host.class).setup().get();
        AccountHealth.onResume(restarted);
        ShadowLooper.idleMainLooper();
        Dialog warning = ShadowAlertDialog.getLatestAlertDialog();
        assertNotSame(first, warning);
        assertTrue(warning.isShowing());
        assertEquals(2, AccountHealth.snapshot(restarted).losses);
        assertEquals(4, AccountHealth.snapshot(restarted).recent.length());
    }

    @Test public void trainingCardReadsOnOpenAndDisablesOnExplicitConfirm() throws Exception {
        Host owner = Robolectric.buildActivity(Host.class).setup().get();
        FakeGecko gecko = new FakeGecko();
        owner.embedded = gecko;
        String key = "9".repeat(64);
        send(owner, "signed-in", key);
        send(owner, "training-on", key);
        gecko.nextRead = "{\"state\":\"ok\",\"training\":\"on\"}";
        gecko.nextDisable = "{\"state\":\"ok\",\"training\":\"off\"}";
        gecko.onDisable = () -> {
            try { send(owner, "training-off", key); }
            catch (Exception e) { throw new RuntimeException(e); }
        };

        AccountHealthPage.show(owner);
        ShadowLooper.idleMainLooper();
        assertEquals(1, gecko.actions.size());
        assertEquals("read", gecko.actions.get(0));

        Dialog page = ShadowDialog.getLatestDialog();
        ViewGroup card = (ViewGroup) text(page.getWindow().getDecorView(), "改进模型").getParent().getParent();
        TextView disable = text(card, "关闭改进模型");
        assertNotNull(disable);
        assertEquals(View.VISIBLE, disable.getVisibility());
        disable.performClick();
        Dialog confirm = ShadowAlertDialog.getLatestAlertDialog();
        assertNotNull(confirm);
        assertTrue(confirm.isShowing());
        ((android.app.AlertDialog) confirm).getButton(android.content.DialogInterface.BUTTON_POSITIVE).performClick();
        ShadowLooper.idleMainLooper();

        assertEquals(2, gecko.actions.size());
        assertEquals("disable", gecko.actions.get(1));
        assertEquals("off", AccountHealth.snapshot(owner).training);
        assertEquals(View.GONE, disable.getVisibility());
        assertNotNull(text(card, "上次官网设置 · 已关闭\n已通过官网页面关闭「改进模型」"));
    }

    private static void send(Host owner, String kind, String key) throws Exception {
        JSONObject event = new JSONObject().put("action", "official-health-observation")
                .put("kind", kind).put("account", key);
        assertTrue(AccountHealth.observe(owner, event));
        ShadowLooper.idleMainLooper();
    }

    private static TextView text(View root, String value) {
        ArrayList<View> views = new ArrayList<>();
        root.findViewsWithText(views, value, View.FIND_VIEWS_WITH_TEXT);
        for (View view : views) {
            if (view instanceof TextView && value.contentEquals(((TextView) view).getText())) return (TextView) view;
        }
        return null;
    }

    private static void layout(View view, int width, int height) {
        view.measure(View.MeasureSpec.makeMeasureSpec(width, View.MeasureSpec.EXACTLY),
                View.MeasureSpec.makeMeasureSpec(height, View.MeasureSpec.EXACTLY));
        view.layout(0, 0, width, height);
    }
}
