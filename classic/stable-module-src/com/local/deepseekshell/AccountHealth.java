package com.local.deepseekshell;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.View;
import android.webkit.ValueCallback;
import java.lang.ref.WeakReference;
import java.util.Arrays;
import java.util.Locale;
import java.util.Objects;
import java.util.TimeZone;
import java.util.WeakHashMap;
import org.json.JSONArray;
import org.json.JSONObject;

/** Receives categorical observations from the existing official-page bridge. */
public final class AccountHealth {
    static final String HIGH_MESSAGE = "您已进入高危状态，建议搁置账号 3 天以上。";
    private static final int LATENCY_LIMIT = 30;
    private static final int FRONT_LATENCY_MS = 150, BACK_LATENCY_MS = 450;
    private static final long LOOKUP_COOLDOWN = 60000;
    private static final Handler main = new Handler(Looper.getMainLooper());
    private static final int[] NO_LATENCY = new int[0];
    private static final WeakHashMap<Activity, Entry> entries = new WeakHashMap<>();
    private AccountHealth() {}

    private static final class Entry {
        String activeKey, warned;
        AlertDialog warning;
        Runnable changed, latencyChanged, expiry;
        final Runnable latencyTick;
        String latencySlot, latencyAccount, networkNote = "";
        long lastLookup = -LOOKUP_COOLDOWN, latencyAt, latencyEpoch;
        int[] latency = NO_LATENCY;
        boolean pendingSpike, lookingUp, paused, ticking;

        Entry(Activity owner) {
            WeakReference<Activity> host = new WeakReference<>(owner);
            latencyTick = new Runnable() {
                @Override public void run() {
                    Activity live = host.get();
                    if (live == null || live.isDestroyed() || !ticking) return;
                    if (pendingSpike) {
                        pendingSpike = false;
                        Profile scope = profile(live);
                        if (latencyFor(scope) != NO_LATENCY) maybeCheckNetwork(live, scope, Entry.this);
                    }
                    main.postDelayed(this, latencyDelay());
                    if (latencyChanged != null) latencyChanged.run();
                }
            };
        }

        int latencyDelay() { return latencyChanged != null ? FRONT_LATENCY_MS : BACK_LATENCY_MS; }

        void rescheduleLatency(Activity owner) {
            main.removeCallbacks(latencyTick);
            ticking = !paused && !owner.isDestroyed() && officialMode(owner);
            if (ticking) main.postDelayed(latencyTick, latencyDelay());
        }

        int[] latencyFor(Profile profile) {
            return profile != null && profile.epoch == latencyEpoch && profile.slot.equals(latencySlot)
                    && profile.active().equals(latencyAccount)
                    ? latency : NO_LATENCY;
        }
    }

    private static final class Profile {
        final SharedPreferences prefs;
        final String slot;
        final long epoch;

        Profile(Activity owner) throws Exception {
            if (Boolean.TRUE.equals(OfficialAccounts.field(owner, "api"))) throw new IllegalStateException();
            String base = (String) OfficialAccounts.field(owner, "dataScope");
            if (base == null || base.isEmpty()) throw new IllegalStateException();
            slot = OfficialAccounts.archiveScope(owner, base);
            epoch = (long) OfficialAccounts.field(owner, "epoch");
            prefs = owner.getSharedPreferences("shell_account_health", Context.MODE_PRIVATE);
        }

        String active() { return prefs.getString("active." + slot, ""); }
        String key() { return key(active()); }
        String key(String account) { return account.isEmpty() ? "" : slot + "." + account; }
    }

    private static Profile profile(Activity owner) {
        try { return new Profile(owner); }
        catch (Exception ignored) { return null; }
    }

    private static AccountHealthState read(Profile profile, String key) {
        if (profile != null && !key.isEmpty()) {
            try { return new AccountHealthState(new JSONObject(profile.prefs.getString(key, "{}"))); }
            catch (Exception ignored) { }
        }
        return new AccountHealthState(new JSONObject());
    }

    private static void save(Profile profile, String key, AccountHealthState state) {
        try { profile.prefs.edit().putString(key, state.json().toString()).apply(); }
        catch (Exception ignored) { }
    }

    static AccountHealthState snapshot(Activity owner) {
        Profile profile = profile(owner);
        AccountHealthState state = read(profile, profile == null ? "" : profile.key());
        state.updateRestrictions(System.currentTimeMillis());
        return state;
    }

    static boolean toolsPaused(Activity owner) { return snapshot(owner).featuresLocked; }
    static boolean promptsPaused(Activity owner) { return snapshot(owner).promptPaused; }

    static String accountKey(Activity owner) {
        Profile profile = profile(owner);
        return profile == null ? "" : profile.key();
    }

    static void resumePrompts(Activity owner, String expectedKey) {
        Profile current = profile(owner);
        if (current == null || expectedKey.isEmpty() || !expectedKey.equals(current.key())) return;
        AccountHealthState state = read(current, expectedKey);
        state.updateRestrictions(System.currentTimeMillis());
        if (!state.promptPaused) return;
        state.promptPaused = false;
        save(current, expectedKey, state);
        changed(owner);
    }

    static boolean officialMode(Activity owner) { return profile(owner) != null; }

    static boolean hasAccount(Activity owner) {
        Profile profile = profile(owner);
        return profile != null && !profile.active().isEmpty();
    }

    static void toggle(Activity owner, int item) {
        Profile profile = profile(owner);
        if (profile == null) return;
        String key = profile.key();
        if (key.isEmpty()) return;
        AccountHealthState state = read(profile, key);
        state.toggle(item);
        save(profile, key, state);
    }

    static void trainingControl(Activity owner, String action, ValueCallback<String> callback) {
        if (!officialMode(owner) || (!"read".equals(action) && !"disable".equals(action))) {
            callback.onReceiveValue(null);
            return;
        }
        try {
            Object gecko = OfficialAccounts.field(owner, "embedded");
            if (gecko != null) {
                gecko.getClass().getMethod("O", String.class, JSONObject.class, ValueCallback.class)
                        .invoke(gecko, "account-health-training", new JSONObject().put("action", action), callback);
                return;
            }
        } catch (Exception ignored) { }
        callback.onReceiveValue(null);
    }

    static boolean reset(Activity owner) {
        Profile profile = profile(owner);
        if (profile == null) return false;
        String key = profile.key();
        AccountHealthState state = read(profile, key);
        long now = System.currentTimeMillis();
        if (!state.reset(now)) return false;
        state.updateRestrictions(now);
        save(profile, key, state);
        changed(owner);
        return true;
    }

    static void listen(Activity owner, Runnable changed, Runnable latencyChanged) {
        Entry entry = entries.computeIfAbsent(owner, Entry::new);
        entry.changed = changed;
        entry.latencyChanged = latencyChanged;
        entry.rescheduleLatency(owner);
        scheduleExpiry(owner, entry);
    }

    private static void scheduleExpiry(Activity owner, Entry entry) {
        if (entry.expiry != null) main.removeCallbacks(entry.expiry);
        entry.expiry = null;
        long now = System.currentTimeMillis(), at = snapshot(owner).nextExpiry(now);
        if (at == Long.MAX_VALUE || entry.changed == null) return;
        main.postDelayed(entry.expiry = () -> changed(owner), at - now);
    }

    private static void changed(Activity owner) {
        Profile current = profile(owner);
        if (current != null) {
            String key = current.key();
            if (!key.isEmpty()) {
                AccountHealthState state = read(current, key);
                if (state.updateRestrictions(System.currentTimeMillis())) save(current, key, state);
            }
        }
        Entry entry = entries.get(owner);
        if (entry != null) {
            if (entry.changed != null) entry.changed.run();
            scheduleExpiry(owner, entry);
        }
    }

    static int[] latency(Activity owner) {
        Entry entry = entries.get(owner);
        return entry == null ? NO_LATENCY : entry.latencyFor(profile(owner));
    }

    static long latencyAt(Activity owner) {
        Entry entry = entries.get(owner);
        return entry == null ? 0 : entry.latencyAt;
    }

    static String networkNote(Activity owner) {
        Entry entry = entries.get(owner);
        return entry == null || entry.latencyFor(profile(owner)) == NO_LATENCY ? "" : entry.networkNote;
    }

    private static SharedPreferences networkPrefs(Activity owner) {
        return owner.getSharedPreferences("shell_account_health_network", Context.MODE_PRIVATE);
    }

    static String ipinfoToken(Activity owner) { return networkPrefs(owner).getString("ipinfoToken", ""); }

    static void setIpinfoToken(Activity owner, String token) {
        networkPrefs(owner).edit().putString("ipinfoToken", token).apply();
        Entry entry = entries.get(owner);
        if (entry != null) {
            entry.lastLookup = -LOOKUP_COOLDOWN;
            entry.networkNote = "";
        }
    }

    private static void observeLatency(Activity owner, Profile source, JSONArray samples) {
        if (source == null || samples == null || samples.length() == 0 || samples.length() > LATENCY_LIMIT) return;
        int[] incoming = new int[samples.length()];
        int count = 0;
        for (int i = 0; i < incoming.length; i++) {
            Object sample = samples.opt(i);
            if (!(sample instanceof Number)) continue;
            double ms = ((Number) sample).doubleValue();
            if (ms >= 1 && ms <= Integer.MAX_VALUE && ms == (int) ms) incoming[count++] = (int) ms;
        }
        if (count == 0) return;
        final int added = count;
        final String account = source.active();
        owner.runOnUiThread(() -> {
            Profile current = profile(owner);
            if (!sameProfile(source, current) || !account.equals(current.active())) return;
            if (owner.isDestroyed()) return;
            Entry entry = entries.computeIfAbsent(owner, Entry::new);
            int[] previous = entry.latencyFor(current);
            if (previous == NO_LATENCY) {
                entry.pendingSpike = false;
                entry.networkNote = "";
            }
            int keep = Math.min(previous.length, LATENCY_LIMIT - added);
            entry.latency = Arrays.copyOfRange(previous, previous.length - keep, previous.length + added);
            System.arraycopy(incoming, 0, entry.latency, keep, added);
            entry.latencySlot = current.slot;
            entry.latencyAccount = account;
            entry.latencyEpoch = current.epoch;
            entry.latencyAt = SystemClock.elapsedRealtime();
            for (int i = 0; i < added; i++) entry.pendingSpike |= incoming[i] > 400;
            if (!entry.ticking && !entry.paused) entry.rescheduleLatency(owner);
        });
    }

    private static boolean sameProfile(Profile before, Profile after) {
        return after != null && before.epoch == after.epoch && before.slot.equals(after.slot);
    }

    private static void maybeCheckNetwork(Activity owner, Profile source, Entry entry) {
        long now = SystemClock.elapsedRealtime();
        String key = source.key();
        if (key.isEmpty() || entry.lookingUp
                || now - entry.lastLookup < LOOKUP_COOLDOWN || !read(source, key).signedIn) return;
        entry.lookingUp = true;
        entry.lastLookup = now;
        Locale app = owner.getResources().getConfiguration().getLocales().get(0);
        Locale system = android.content.res.Resources.getSystem().getConfiguration().getLocales().get(0);
        String zone = TimeZone.getDefault().getID();
        String token = ipinfoToken(owner);
        new Thread(() -> {
            AccountHealthNetwork.Result result = AccountHealthNetwork.check(token, app, system, zone);
            owner.runOnUiThread(() -> {
                entry.lookingUp = false;
                Profile current = profile(owner);
                if (owner.isDestroyed() || !sameProfile(source, current)
                        || !key.equals(current.key()) || !token.equals(ipinfoToken(owner))) return;
                AccountHealthState state = read(current, key);
                if (!state.signedIn) return;
                entry.networkNote = result.note;
                try {
                    long at = System.currentTimeMillis();
                    state.updateRestrictions(at);
                    if (!result.ip.isEmpty() && state.observeNetwork(result.key(key), result.quality,
                            result.mismatch(app, system, zone), at)) {
                        commitObservation(owner, current, key, state, at);
                        return;
                    }
                } catch (Exception ignored) { }
                if (entry.changed != null) entry.changed.run();
            });
        }, "shell-health-network").start();
    }

    private static void commitObservation(Activity owner, Profile profile, String key, AccountHealthState state, long now) {
        boolean locked = state.featuresLocked;
        state.updateRestrictions(now);
        save(profile, key, state);
        if (!locked && state.featuresLocked) ToolRunService.dispose(owner);
        changed(owner);
        maybeWarn(owner);
    }

    static boolean observe(Activity owner, JSONObject request) {
        String action = request.optString("action");
        if ("official-latency-observation".equals(action)) {
            observeLatency(owner, profile(owner), request.optJSONArray("samples"));
            return true;
        }
        if (!"official-health-observation".equals(action)) return false;
        Profile source = profile(owner);
        if (source == null) return true;
        String kind = request.optString("kind");
        String account = request.optString("account");
        if (!account.isEmpty() && !account.matches("[a-f0-9]{64}")) return true;
        owner.runOnUiThread(() -> {
            Profile current = profile(owner);
            if (!sameProfile(source, current)) return;
            String previous = current.active();
            boolean verified = "signed-in".equals(kind) || "restricted".equals(kind);
            if (verified) {
                if (account.isEmpty()) return;
                if (!previous.equals(account)) {
                    current.prefs.edit().putString("active." + current.slot, account).apply();
                    Entry entry = entries.get(owner);
                    if (entry != null && entry.latencyChanged != null) entry.latencyChanged.run();
                }
            } else if (previous.isEmpty() || !account.isEmpty() && !previous.equals(account)) {
                return;
            } else if (account.isEmpty() && !"expired".equals(kind)) {
                return;
            }
            String key = current.key();
            AccountHealthState state = read(current, key);
            long now = System.currentTimeMillis();
            state.updateRestrictions(now);
            if (!state.apply(kind, now)) return;
            commitObservation(owner, current, key, state, now);
        });
        return true;
    }

    public static void onResume(Activity owner) {
        Entry entry = entries.computeIfAbsent(owner, Entry::new);
        entry.warned = null;
        entry.paused = false;
        entry.rescheduleLatency(owner);
        onPageChanged(owner);
    }

    public static void onPageChanged(Activity owner) {
        View decor = owner.getWindow().getDecorView();
        decor.post(() -> {
            changed(owner);
            Entry entry = entries.get(owner);
            if (entry != null && !entry.paused) {
                if (entry.ticking != officialMode(owner)) entry.rescheduleLatency(owner);
                if (entry.latencyChanged != null) entry.latencyChanged.run();
            }
            maybeWarn(owner);
        });
    }

    public static void onPause(Activity owner) {
        Entry entry = entries.get(owner);
        if (entry == null) return;
        entry.paused = true;
        entry.rescheduleLatency(owner);
        if (entry.warning != null) entry.warning.dismiss();
    }

    private static void maybeWarn(Activity owner) {
        if (owner.isFinishing() || owner.isDestroyed()) return;
        Profile profile = profile(owner);
        Entry entry = entries.get(owner);
        if (entry == null) return;
        String key = profile == null ? null : profile.key();
        if (!Objects.equals(entry.activeKey, key)) {
            entry.activeKey = key;
            entry.warned = null;
            if (entry.warning != null) entry.warning.dismiss();
        }
        if (profile == null || key.isEmpty() || key.equals(entry.warned)) return;
        try {
            if (!Boolean.TRUE.equals(OfficialAccounts.field(owner, "foreground"))) return;
        } catch (Exception ignored) { return; }
        AccountHealthState state = read(profile, key);
        if (!state.high()) return;
        if (entry.warning != null) entry.warning.dismiss();
        entry.warned = key;
        String rest = state.canReset(System.currentTimeMillis()) ? ""
                : "\n建议至少搁置至 " + AccountHealthPage.formatTime(state.restUntil());
        AlertDialog dialog = new AlertDialog.Builder(owner)
                .setTitle("官网账号高危提醒")
                .setMessage(HIGH_MESSAGE + "\n已观察到 " + state.losses + " 次独立登录失效。" + rest)
                .setNegativeButton("我知道了", null)
                .setPositiveButton("查看体检", (d, which) -> AccountHealthPage.show(owner))
                .create();
        entry.warning = dialog;
        dialog.setOnDismissListener(d -> { if (entry.warning == dialog) entry.warning = null; });
        dialog.show();
        MiuiStyle.applyDialog(dialog);
    }
}
