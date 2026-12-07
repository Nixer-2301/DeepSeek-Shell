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
        AccountHealthState scored = new AccountHealthState(new JSONObject());
        scored.apply("signed-in", now);
        check(scored.score(now) == 100 && scored.level(now) == 0, "starts at 100");
        for (int i = 1; i <= 4; i++) {
            scored.apply("retention", now + i);
            check(scored.score(now + i) == 100 - new int[]{10, 15, 20, 20}[i - 1], "retention cap");
        }
        scored.observeNetwork("mainland", 20, false, now + 4);
        check(scored.score(now + 4) == 80, "mainland is exempt regardless of quality");
        scored.observeNetwork("foreign-a", 20, true, now + 5);
        check(scored.score(now + 5) == 68, "first switch costs two plus half quality");
        check(!scored.observeNetwork("foreign-a", 10, true, now + 6), "repeat or partial lookup does not deduct again");
        scored.observeNetwork("foreign-b", 5, true, now + 7);
        check(scored.score(now + 7) == 63.5, "second switch also uses half quality");
        scored.apply("quota", now + 8);
        check(scored.score(now + 8) == 53.5 && scored.level(now + 8) == 1, "yellow below 60");
        scored.apply("expired", now + 9);
        check(scored.score(now + 9) == 23.5 && scored.level(now + 9) == 2, "red below 30");
        scored.updateRestrictions(now + 9);
        check(!scored.featuresLocked, "regular red does not force restrictions");
        scored.apply("signed-in", now + 10);
        scored.observeNetwork("foreign-c", 20, true, now + 11);
        scored.observeNetwork("foreign-d", 0, true, now + 12);
        scored.updateRestrictions(now + 12);
        check(scored.score(now + 12) == 9.5 && scored.level(now + 12) == 3
                && scored.featuresLocked && scored.promptPaused, "strong red locks all three");
        scored = new AccountHealthState(scored.json());
        scored.apply("quota-cleared", now + 13);
        scored.updateRestrictions(now + 13);
        check(scored.score(now + 13) == 19.5 && scored.featuresLocked, "stays locked until 30");
        scored.updateRestrictions(now + AccountHealthState.DAY + 12);
        check(scored.score(now + AccountHealthState.DAY + 12) == 70
                && !scored.featuresLocked && scored.promptPaused, "recovery unlocks memory and tools only");
        scored.apply("expired", now + AccountHealthState.DAY + 13);
        scored.updateRestrictions(now + AccountHealthState.DAY + 13);
        check(scored.high() && scored.level(now + AccountHealthState.DAY + 13) == 3
                && scored.featuresLocked, "two losses lock even when score is 70");

        AccountHealthState baseline = new AccountHealthState(new JSONObject());
        baseline.observeNetwork("first", 5, true, now);
        check(baseline.score(now) == 95, "first foreign node costs full quality");
        baseline.observeNetwork("first", 20, true, now + 1);
        baseline.observeNetwork("first", 0, true, now + 2);
        check(baseline.score(now + 2) == 80, "same node enrichment replaces deduction without stacking");
        baseline.observeNetwork("second", 0, true, now + 3);
        baseline.observeNetwork("second", 20, true, now + 4);
        check(baseline.score(now + 4) == 68, "late switch enrichment does not repeat the two-point cost");
        baseline.observeNetwork("mainland", 20, false, now + 5);
        check(baseline.score(now + 5) == 68, "mainland transition does not add a deduction");
        check(baseline.score(now + AccountHealthState.DAY) == 88, "original and switches expire independently");
        check(baseline.score(now + AccountHealthState.DAY + 3) == 100, "switch expiry restores score");
        System.out.println("Account health state: independent login losses, rest, counters, preferences and local timeline passed");
    }
}
