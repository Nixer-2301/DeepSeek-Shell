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
import org.json.JSONArray;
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

    @Test public void settingsEntryOpensCardAndCloseButtonDismisses() {
        Host owner = Robolectric.buildActivity(Host.class).setup().get();
        LinearLayout home = new LinearLayout(owner);
        FloatingSettings.install(owner, home, 16);
        assertNull(text(home, "防封引擎"));
        assertTrue(find(home, "打开设置目录").performClick());
        View entry = find(home, "设置：防封引擎");
        assertNotNull(entry);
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
    public void latencyUsesRecentOfficialSamplesAndClearsOnSessionChange() throws Exception {
        Host owner = Robolectric.buildActivity(Host.class).setup().get();
        AccountHealthPage.show(owner);
        Dialog dialog = ShadowDialog.getLatestDialog();
        View root = dialog.getWindow().getDecorView();
        assertNotNull(text(root, "等待官网请求产生样本"));
        for (int start : new int[]{1, 21}) {
            JSONArray samples = new JSONArray();
            for (int i = start; i < start + 20; i++) samples.put(i);
            assertTrue(AccountHealth.observe(owner, new JSONObject()
                    .put("action", "official-latency-observation").put("samples", samples)));
        }
        ShadowLooper.idleMainLooper(150, java.util.concurrent.TimeUnit.MILLISECONDS);
        assertNotNull(text(root, "40 ms"));
        TextView summary = text(root, "最近 30 次 · 平均 26 ms · 11–40 ms");
        assertNotNull(summary);
        ViewGroup panel = (ViewGroup) summary.getParent();
        View chart = panel.getChildAt(panel.indexOfChild(summary) - 1);
        Field tick = chart.getClass().getDeclaredField("tick");
        tick.setAccessible(true);
        long before = tick.getLong(chart), sampledAt = AccountHealth.latencyAt(owner);
        ShadowLooper.idleMainLooper(1500, java.util.concurrent.TimeUnit.MILLISECONDS);
        assertTrue(tick.getLong(chart) > before);
        assertEquals(sampledAt, AccountHealth.latencyAt(owner));
        assertEquals(30, AccountHealth.latency(owner).length);
        WindowManager.LayoutParams bounds = dialog.getWindow().getAttributes();
        layout(root, bounds.width, bounds.height);
        assertEquals(MarketUi.dp(owner, 66), chart.getHeight());
        owner.epoch++;
        AccountHealth.onPageChanged(owner);
        ShadowLooper.idleMainLooper();
        assertNotNull(text(root, "等待官网请求产生样本"));
        assertNull(text(root, "40 ms"));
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
        assertNull(text(page, "检测出口"));
        assertNull(text(page, "网络连接"));
        assertNotNull(text(page, "当前分数 100 / 100"));
        assertNull(text(page, "改进模型"));
        expandDrawer(page);
        ViewGroup card = (ViewGroup) text(page, "改进模型").getParent().getParent();
        assertTrue(card.isShown());
        assertTrue(text(page, "登录 正常 · 审核 0次 · 额度 正常 · 改进模型开启").isShown());
        text(card, "取消提醒").performClick();
        assertTrue(AccountHealth.snapshot(owner).muted(1));
        assertEquals("on", AccountHealth.snapshot(owner).training);
        assertNotNull(text(page, "登录 正常 · 审核 0次 · 额度 正常"));
        assertNotNull(text(page, "当前分数 100 / 100"));
        assertNotNull(text(card, "上次官网设置 · 已开启"));
        text(card, "恢复提醒").performClick();
        assertFalse(AccountHealth.snapshot(owner).muted(1));
        assertNotNull(text(page, "登录 正常 · 审核 0次 · 额度 正常 · 改进模型开启"));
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

    @Test public void trainingDrawerReadsAndDisablesOnlyOnUserAction() throws Exception {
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
        assertEquals(0, gecko.actions.size());
        Dialog page = ShadowDialog.getLatestDialog();
        View root = page.getWindow().getDecorView();
        expandDrawer(root);
        ViewGroup card = (ViewGroup) text(root, "改进模型").getParent().getParent();
        text(card, "检查当前状态").performClick();
        ShadowLooper.idleMainLooper();
        assertEquals(1, gecko.actions.size());
        assertEquals("read", gecko.actions.get(0));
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

    @Test public void latencyRefreshesWhileVisibleWithoutInventingNewSamples() throws Exception {
        Host owner = Robolectric.buildActivity(Host.class).setup().get();
        int[] renders = {0};
        JSONObject sample = new JSONObject().put("action", "official-latency-observation")
                .put("samples", new JSONArray().put(40));
        AccountHealth.listen(owner, null, () -> renders[0]++);
        AccountHealth.observe(owner, sample);
        AccountHealth.observe(owner, sample);
        ShadowLooper.idleMainLooper(100, java.util.concurrent.TimeUnit.MILLISECONDS);
        assertEquals(0, renders[0]);
        ShadowLooper.idleMainLooper(50, java.util.concurrent.TimeUnit.MILLISECONDS);
        assertEquals(1, renders[0]);
        ShadowLooper.idleMainLooper(600, java.util.concurrent.TimeUnit.MILLISECONDS);
        assertEquals(5, renders[0]);
        assertEquals(2, AccountHealth.latency(owner).length);
        AccountHealth.listen(owner, null, null);
        JSONObject spike = new JSONObject().put("action", "official-latency-observation")
                .put("samples", new JSONArray().put(600));
        AccountHealth.observe(owner, spike); // No signed-in account: no live IP lookup.
        Field entries = AccountHealth.class.getDeclaredField("entries");
        entries.setAccessible(true);
        Object entry = ((java.util.Map<?, ?>) entries.get(null)).get(owner);
        Field pending = entry.getClass().getDeclaredField("pendingSpike");
        pending.setAccessible(true);
        ShadowLooper.idleMainLooper(449, java.util.concurrent.TimeUnit.MILLISECONDS);
        assertTrue(pending.getBoolean(entry));
        ShadowLooper.idleMainLooper(1, java.util.concurrent.TimeUnit.MILLISECONDS);
        assertFalse(pending.getBoolean(entry));
        ShadowLooper.idleMainLooper(250, java.util.concurrent.TimeUnit.MILLISECONDS);
        AccountHealth.observe(owner, spike);
        ShadowLooper.idleMainLooper(199, java.util.concurrent.TimeUnit.MILLISECONDS);
        assertTrue(pending.getBoolean(entry));
        ShadowLooper.idleMainLooper(1, java.util.concurrent.TimeUnit.MILLISECONDS);
        assertFalse(pending.getBoolean(entry));
        assertEquals(5, renders[0]);
        assertEquals(4, AccountHealth.latency(owner).length);
        AccountHealth.onPause(owner);
        AccountHealth.observe(owner, spike);
        ShadowLooper.idleMainLooper(900, java.util.concurrent.TimeUnit.MILLISECONDS);
        assertTrue(pending.getBoolean(entry));
        AccountHealth.onResume(owner);
        ShadowLooper.idleMainLooper(450, java.util.concurrent.TimeUnit.MILLISECONDS);
        assertFalse(pending.getBoolean(entry));
    }

    @Test public void strongWarningLocksEffectiveFeaturesAndOnlyPromptCanBeConfirmed() throws Exception {
        Host owner = Robolectric.buildActivity(Host.class).setup().get();
        ChatFeatures.prefs(owner).edit().putBoolean(ChatFeatures.MEMORY, true).apply();
        String key = "a".repeat(64);
        send(owner, "signed-in", key);
        send(owner, "expired", key);
        assertTrue(ChatFeatures.enabled(owner, ChatFeatures.MEMORY));
        send(owner, "signed-in", key);
        send(owner, "expired", key);
        assertTrue(AccountHealth.promptsPaused(owner));
        assertFalse(ChatFeatures.state(owner).getBoolean("memoryEnabled"));
        assertTrue(ChatFeatures.state(owner).getBoolean("healthToolsPaused"));
        assertTrue(ChatFeatures.prefs(owner).getBoolean(ChatFeatures.MEMORY, false));
        AccountHealthPage.show(owner);
        View root = ShadowDialog.getLatestDialog().getWindow().getDecorView();
        assertNotNull(text(root, "● 红色强预警"));
        expandDrawer(root);
        text(root, "恢复预注入提示词").performClick();
        android.app.AlertDialog confirm = (android.app.AlertDialog) ShadowAlertDialog.getLatestAlertDialog();
        assertTrue(AccountHealth.promptsPaused(owner));
        confirm.getButton(android.content.DialogInterface.BUTTON_POSITIVE).performClick();
        ShadowLooper.idleMainLooper();
        assertFalse(AccountHealth.promptsPaused(owner));
        assertTrue(AccountHealth.toolsPaused(owner));
        owner.api = true;
        assertTrue(ChatFeatures.enabled(owner, ChatFeatures.MEMORY));
        assertFalse(AccountHealth.toolsPaused(owner));
    }

    @Test public void providerEnrichmentRequiresSameIpAndKnownFields() throws Exception {
        JSONObject observed = new JSONObject().put("ip", "8.8.8.8").put("country", "TW");
        JSONObject geo = new JSONObject().put("country_code", "TW").put("timezone", "Asia/Taipei");
        JSONObject as = new JSONObject().put("type", "hosting");
        JSONObject lookup = new JSONObject().put("ip", "8.8.8.8").put("geo", geo)
                .put("as", as).put("is_anycast", true);
        JSONObject pure = new JSONObject().put("ip", "8.8.8.8").put("isBroadcast", true).put("fraudScore", 60);
        java.util.Locale local = java.util.Locale.CHINA;
        int[] pureCalls = {0};
        java.util.function.BiFunction<String, String, JSONObject> fetch = (url, token) -> {
            switch (url) {
                case "https://ipinfo.io/json":
                    assertEquals("", token);
                    return observed;
                case "https://api.ipinfo.io/lookup/8.8.8.8":
                    assertEquals("test-token", token);
                    return lookup.isNull("ip") ? null : lookup;
                case "https://my.ippure.com/v1/info":
                    assertEquals("", token);
                    pureCalls[0]++;
                    return pure.isNull("ip") ? null : pure;
                default:
                    throw new AssertionError(url);
            }
        };
        AccountHealthNetwork.Result result = AccountHealthNetwork.check("test-token", local, local, "Asia/Shanghai", fetch);
        assertEquals(20, result.quality);
        AccountHealthState state = new AccountHealthState(new JSONObject());
        assertTrue(state.observeNetwork("ip-key", result.quality, result.mismatch(local, local, "Asia/Shanghai"), 1000));
        assertEquals(80d, state.score(1000), 0d);
        assertTrue(result.note.contains("Anycast"));
        assertEquals(1, pureCalls[0]);
        assertFalse(result.mismatch(java.util.Locale.TAIWAN, local, "Asia/Shanghai"));
        assertEquals(0, AccountHealthNetwork.check("test-token", local, local, "Asia/Taipei", fetch).quality);
        geo.put("country_code", "CN");
        assertEquals(0, AccountHealthNetwork.check("test-token", java.util.Locale.US, java.util.Locale.US,
                "America/New_York", fetch).quality);
        assertEquals(1, pureCalls[0]);

        geo.put("country_code", "TW");
        pure.put("ip", "1.1.1.1");
        assertEquals(5, AccountHealthNetwork.check("test-token", local, local, "Asia/Shanghai", fetch).quality);
        pure.remove("ip"); // A provider error (including HTTP 403/429) is not a risk score.
        assertEquals(5, AccountHealthNetwork.check("test-token", local, local, "Asia/Shanghai", fetch).quality);
        as.put("type", "isp");
        assertEquals(0, AccountHealthNetwork.check("test-token", local, local, "Asia/Shanghai", fetch).quality);
        lookup.put("private", true);
        assertEquals("", AccountHealthNetwork.check("test-token", local, local, "Asia/Shanghai", fetch).ip);
        lookup.remove("private");
        lookup.remove("ip");
        assertTrue(AccountHealthNetwork.check("test-token", local, local, "Asia/Shanghai", fetch).note.contains("类型未知"));
        observed.put("ip", "192.168.1.2");
        assertEquals("", AccountHealthNetwork.check("", local, local, "Asia/Shanghai", fetch).ip);
        observed.put("ip", "8.8.8.8").put("anycast", true);
        assertEquals(0, AccountHealthNetwork.check("", local, local, "Asia/Shanghai", fetch).quality);
        assertEquals(3, pureCalls[0]);
    }

    private static void expandDrawer(View root) {
        TextView drawer = text(root, "后台被动监测收纳箱");
        assertNotNull(drawer);
        assertTrue(((View) drawer.getParent().getParent()).performClick());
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
