package com.local.deepseekshell;

final class ChooserFallback {
    static final String OPEN_DOCUMENT = "android.intent.action.OPEN_DOCUMENT";
    static final String GET_CONTENT = "android.intent.action.GET_CONTENT";

    interface Starter { void start(String action); }

    private ChooserFallback() {}

    static void launch(Starter starter) {
        try { starter.start(OPEN_DOCUMENT); }
        catch (RuntimeException unavailable) { starter.start(GET_CONTENT); }
    }
}
