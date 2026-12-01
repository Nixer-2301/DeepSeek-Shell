package com.local.deepseekshell;

import org.json.JSONArray;
import org.json.JSONObject;

final class AccountHealthState {
    static final long HOUR = 3600000L, DAY = 24 * HOUR, REST = 3 * DAY;

    boolean signedIn, restricted, quotaActive;
    int losses, muted;
    long lastLoss, observedAt;
    String training = "unknown";
    final JSONArray moderation;
    final JSONArray quotas;
    final JSONArray recent;

    AccountHealthState(JSONObject saved) {
        signedIn = saved.optBoolean("signedIn");
        restricted = saved.optBoolean("restricted");
        quotaActive = saved.optBoolean("quotaActive");
        losses = saved.optInt("losses");
        muted = saved.optInt("muted");
        lastLoss = saved.optLong("lastLoss");
        observedAt = saved.optLong("observedAt");
        training = saved.optString("training", "unknown");
        moderation = array(saved, "moderation");
        quotas = array(saved, "quotas");
        recent = array(saved, "recent");
    }

    private static JSONArray array(JSONObject source, String key) {
        JSONArray value = source.optJSONArray(key);
        return value == null ? new JSONArray() : value;
    }

    boolean apply(String kind, long now) {
        switch (kind) {
            case "signed-in":
            case "restricted":
                boolean nextRestricted = "restricted".equals(kind);
                if (!signedIn || restricted != nextRestricted) record(kind, now);
                signedIn = true;
                restricted = nextRestricted;
                observedAt = now;
                return true;
            case "expired":
                if (!signedIn) return false;
                signedIn = false;
                losses = Math.min(999, losses + 1);
                lastLoss = now;
                break;
            case "training-on":
            case "training-off":
                if (!signedIn) return false;
                String nextTraining = "training-on".equals(kind) ? "on" : "off";
                if (nextTraining.equals(training)) return false;
                training = nextTraining;
                break;
            case "moderation":
                if (!signedIn) return false;
                append(moderation, now, DAY);
                break;
            case "quota":
                if (!signedIn) return false;
                // A banner and several failed sends can all describe the same limit.
                if (quotaActive && count(quotas, now, DAY) > 0) return false;
                quotaActive = true;
                append(quotas, now, 7 * DAY);
                break;
            case "quota-cleared":
                if (!quotaActive) return false;
                quotaActive = false;
                break;
            default:
                return false;
        }
        record(kind, now);
        return true;
    }

    boolean high() { return losses >= 2; }
    long restUntil() { return lastLoss + REST; }
    boolean canReset(long now) { return high() && now >= restUntil(); }

    boolean reset(long now) {
        if (!canReset(now)) return false;
        losses = 0;
        lastLoss = 0;
        record("warning-cleared", now);
        return true;
    }

    private void record(String kind, long now) {
        try {
            JSONObject event = new JSONObject().put("kind", kind).put("at", now);
            while (recent.length() >= 10) recent.remove(0);
            recent.put(event);
        } catch (org.json.JSONException ignored) { }
    }

    boolean muted(int item) { return (muted & (1 << item)) != 0; }
    void toggle(int item) { muted ^= 1 << item; }

    static int count(JSONArray events, long now, long window) {
        int n = 0;
        for (int i = 0; i < events.length(); i++) {
            long age = now - events.optLong(i);
            if (age >= 0 && age < window) n++;
        }
        return n;
    }

    private static void append(JSONArray events, long now, long window) {
        while (events.length() > 0 && (events.length() >= 64 || now - events.optLong(0) >= window))
            events.remove(0);
        events.put(now);
    }

    JSONObject json() throws org.json.JSONException {
        return new JSONObject().put("signedIn", signedIn).put("restricted", restricted)
                .put("quotaActive", quotaActive).put("losses", losses).put("muted", muted)
                .put("lastLoss", lastLoss).put("observedAt", observedAt).put("training", training)
                .put("moderation", moderation).put("quotas", quotas).put("recent", recent);
    }
}
