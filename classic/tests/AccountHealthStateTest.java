package com.local.deepseekshell;

import org.json.JSONObject;

public final class AccountHealthStateTest {
    private static void check(boolean value, String message) {
        if (!value) throw new AssertionError(message);
    }

    public static void main(String[] args) throws Exception {
        long now = 8 * AccountHealthState.DAY;
        AccountHealthState state = new AccountHealthState(new JSONObject());
        check(!state.apply("expired", now), "no authenticated baseline");
        check(!state.apply("training-on", now), "settings without verified account");
        state.apply("signed-in", now);
        check(state.apply("expired", now + 1), "first expiry");
        check(!state.apply("expired", now + 2), "duplicate failure");
        check(!state.high(), "first expiry is not high");
        state = new AccountHealthState(new JSONObject(state.json().toString()));
        check(!state.apply("expired", now + 3), "restart keeps deduplication");
        state.apply("signed-in", now + 4);
        check(state.apply("expired", now + 5) && state.high(), "second independent expiry");
        state.toggle(0);
        check(state.muted(0) && state.high(), "mute does not clear high warning");
        check(!state.reset(now + AccountHealthState.REST + 4), "too early to reset");
        check(state.reset(now + AccountHealthState.REST + 5), "72 hours permits reset");
        check(!state.high(), "manual reset clears warning");

        state.apply("restricted", now + 10);
        check(state.restricted && !state.high(), "restriction is a separate observation");
        state.apply("training-on", now + 11);
        state.apply("training-off", now + 12);
        check("off".equals(state.training), "training setting reflects official result");
        check(state.apply("quota", now + 13), "quota episode");
        check(!state.apply("quota", now + 14), "repeated limit is deduped");
        state.apply("quota-cleared", now + 15);
        check(state.apply("quota", now + 16), "new quota episode");
        check(AccountHealthState.count(state.quotas, now + 17, 7 * AccountHealthState.DAY) == 2, "two episodes");
        state.apply("moderation", now + 18);
        check(AccountHealthState.count(state.moderation, now + 19, AccountHealthState.HOUR) == 1, "recent moderation");
        check(AccountHealthState.count(state.moderation, now + AccountHealthState.HOUR + 18,
                AccountHealthState.HOUR) == 0, "rolling window boundary");

        AccountHealthState timeline = new AccountHealthState(new JSONObject());
        timeline.apply("signed-in", now);
        timeline.apply("signed-in", now + 1);
        timeline.apply("training-on", now + 2);
        timeline.apply("training-on", now + 3);
        timeline.apply("expired", now + 4);
        timeline.apply("expired", now + 5);
        check(timeline.recent.length() == 3, "repeated observations do not fill the timeline");
        check(timeline.recent.getJSONObject(2).getString("kind").equals("expired"), "last event is expiry");
        timeline.apply("signed-in", now + 6);
        for (int i = 1; i <= 11; i++) timeline.apply("moderation", now + 6 + i);
        timeline = new AccountHealthState(new JSONObject(timeline.json().toString()));
        check(timeline.recent.length() == 10, "timeline capped at ten across process restart");
        check(timeline.recent.getJSONObject(0).getLong("at") == now + 8, "oldest event evicted");
        JSONObject latest = timeline.recent.getJSONObject(9);
        check(latest.length() == 2 && latest.getLong("at") == now + 17
                && latest.getString("kind").equals("moderation"), "timeline contains only timestamps and known categories");
        System.out.println("Account health state: independent login losses, rest, counters, preferences and local timeline passed");
    }
}
