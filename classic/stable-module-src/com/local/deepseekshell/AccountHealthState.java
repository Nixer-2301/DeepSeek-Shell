package com.local.deepseekshell;

import org.json.JSONArray;
import org.json.JSONObject;

final class AccountHealthState {
    static final long HOUR = 3600000L, DAY = 24 * HOUR, REST = 3 * DAY;

    boolean signedIn, restricted, quotaActive;
    boolean featuresLocked, promptPaused, strong;
    int losses, muted;
    long lastLoss, observedAt;
    String network = "";
    long networkAt, networkBaseAt;
    int networkPenalty;
    boolean networkSwitched;
    String training = "unknown";
    final JSONArray moderation;
    final JSONArray retention;
    final JSONArray networkChanges;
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
        featuresLocked = saved.optBoolean("featuresLocked");
        promptPaused = saved.optBoolean("promptPaused");
        strong = saved.optBoolean("strong");
        network = saved.optString("network");
        networkAt = saved.optLong("networkAt");
        networkBaseAt = saved.optLong("networkBaseAt");
        networkSwitched = saved.optBoolean("networkSwitched");
        networkPenalty = saved.optInt("networkPenalty");
        moderation = array(saved, "moderation");
        retention = array(saved, "retention");
        networkChanges = array(saved, "networkChanges");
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
            case "retention":
                if (!signedIn) return false;
                append(retention, now, DAY);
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
    double score(long now) {
        int recentRetention = count(retention, now, DAY);
        int deductions = recentRetention == 0 ? 0 : 5 * (1 + Math.min(3, recentRetention));
        if (losses > 0 && (high() || fresh(lastLoss, now, REST))) deductions += 30;
        if (quotaActive && count(quotas, now, DAY) > 0) deductions += 10;
        int networkPoints = fresh(networkBaseAt, now, DAY) ? networkPenalty : 0;
        for (int i = networkChanges.length() - 1; i >= 0 && networkPoints < 200; i--) {
            JSONObject change = networkChanges.optJSONObject(i);
            if (change != null && fresh(change.optLong("at"), now, DAY))
                networkPoints += change.optInt("cost");
        }
        return Math.max(0, 100 - deductions - networkPoints / 2.0);
    }

    boolean updateRestrictions(long now) {
        double score = score(now);
        boolean nextStrong = high() || score < 10;
        boolean nextLock = nextStrong || featuresLocked && score < 30;
        boolean changed = nextStrong != strong || nextLock != featuresLocked;
        if (nextStrong && !strong) promptPaused = true;
        strong = nextStrong;
        featuresLocked = nextLock;
        return changed;
    }

    int level(long now) {
        double score = score(now);
        return high() || score < 10 ? 3 : score < 30 ? 2 : score < 60 ? 1 : 0;
    }

    boolean observeNetwork(String key, int quality, boolean mismatch, long now) throws org.json.JSONException {
        while (networkChanges.length() > 0) {
            JSONObject first = networkChanges.optJSONObject(0);
            if (first != null && fresh(first.optLong("at"), now, DAY)) break;
            networkChanges.remove(0);
        }
        boolean known = !network.isEmpty() && fresh(networkAt, now, DAY);
        if (known && network.equals(key)) {
            // A partial provider response must not clear confirmed deductions or repeat a switch.
            if (!mismatch) return false;
            if (networkSwitched) {
                JSONObject last = networkChanges.optJSONObject(networkChanges.length() - 1);
                int cost = 4 + quality;
                if (last != null && last.optLong("at") == networkAt) {
                    if (last.optInt("cost") >= cost) return false;
                    last.put("cost", cost);
                } else {
                    addNetworkChange(networkAt, cost);
                    record("network-change", now);
                }
            } else {
                if (networkPenalty >= quality * 2) return false;
                networkPenalty = quality * 2;
            }
            return true;
        }
        network = key;
        networkAt = now;
        networkSwitched = known;
        if (!known) {
            networkBaseAt = now;
            networkPenalty = mismatch ? quality * 2 : 0;
        } else if (mismatch) {
            addNetworkChange(now, 4 + quality);
            record("network-change", now);
        }
        return true;
    }

    private void addNetworkChange(long at, int cost) throws org.json.JSONException {
        // 100 switches with the minimum 2-point cost already saturate the score.
        while (networkChanges.length() >= 100) networkChanges.remove(0);
        networkChanges.put(new JSONObject().put("at", at).put("cost", cost));
    }

    private static boolean fresh(long at, long now, long window) {
        return at > 0 && now >= at && now - at < window;
    }

    long nextExpiry(long now) {
        long next = Long.MAX_VALUE;
        if (losses == 1 && fresh(lastLoss, now, REST)) next = lastLoss + REST;
        if (high() && now < restUntil()) next = restUntil();
        if (fresh(networkBaseAt, now, DAY)) next = Math.min(next, networkBaseAt + DAY);
        for (JSONArray events : new JSONArray[]{retention, quotas, networkChanges}) {
            for (int i = 0; i < events.length(); i++) {
                JSONObject change = events.optJSONObject(i);
                long at = change == null ? events.optLong(i) : change.optLong("at");
                if (fresh(at, now, DAY)) next = Math.min(next, at + DAY);
            }
        }
        return next;
    }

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
                .put("moderation", moderation).put("quotas", quotas).put("recent", recent)
                .put("retention", retention).put("networkChanges", networkChanges)
                .put("network", network).put("networkAt", networkAt).put("networkBaseAt", networkBaseAt)
                .put("networkSwitched", networkSwitched).put("networkPenalty", networkPenalty)
                .put("featuresLocked", featuresLocked).put("promptPaused", promptPaused).put("strong", strong);
    }
}
