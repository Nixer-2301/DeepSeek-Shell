package com.local.deepseekshell;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.view.View;
import android.webkit.ValueCallback;
import java.util.Objects;
import java.util.WeakHashMap;
import org.json.JSONObject;

/** Receives categorical observations from the existing official-page bridge. */
public final class AccountHealth {
    static final String HIGH_MESSAGE = "您已进入高危状态，建议搁置账号 3 天以上。";
    private static final WeakHashMap<Activity, Entry> entries = new WeakHashMap<>();
    private AccountHealth() {}

    private static final class Entry {
        String activeKey, warned;
        AlertDialog warning;
        Runnable changed;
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
        return read(profile, profile == null ? "" : profile.key());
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
        if (!state.reset(System.currentTimeMillis())) return false;
        save(profile, key, state);
        return true;
    }

    static void listen(Activity owner, Runnable changed) {
        entries.computeIfAbsent(owner, ignored -> new Entry()).changed = changed;
    }

    static boolean observe(Activity owner, JSONObject request) {
        if (!"official-health-observation".equals(request.optString("action"))) return false;
        Profile source = profile(owner);
        if (source == null) return true;
        String kind = request.optString("kind");
        String account = request.optString("account");
        if (!account.isEmpty() && !account.matches("[a-f0-9]{64}")) return true;
        owner.runOnUiThread(() -> {
            Profile current = profile(owner);
            if (current == null || source.epoch != current.epoch || !source.slot.equals(current.slot)) return;
            String previous = current.active();
            boolean verified = "signed-in".equals(kind) || "restricted".equals(kind);
            if (verified) {
                if (account.isEmpty()) return;
                if (!previous.equals(account))
                    current.prefs.edit().putString("active." + current.slot, account).apply();
            } else if (previous.isEmpty() || !account.isEmpty() && !previous.equals(account)) {
                return;
            } else if (account.isEmpty() && !"expired".equals(kind)) {
                return;
            }
            String key = current.key();
            AccountHealthState state = read(current, key);
            if (!state.apply(kind, System.currentTimeMillis())) return;
            save(current, key, state);
            Entry entry = entries.get(owner);
            if (entry != null && entry.changed != null) entry.changed.run();
            maybeWarn(owner);
        });
        return true;
    }

    public static void onResume(Activity owner) {
        entries.computeIfAbsent(owner, ignored -> new Entry()).warned = null;
        onPageChanged(owner);
    }

    public static void onPageChanged(Activity owner) {
        View decor = owner.getWindow().getDecorView();
        decor.post(() -> maybeWarn(owner));
    }

    public static void onPause(Activity owner) {
        Entry entry = entries.get(owner);
        if (entry != null && entry.warning != null) entry.warning.dismiss();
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
