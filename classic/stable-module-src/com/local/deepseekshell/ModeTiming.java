package com.local.deepseekshell;

import android.content.Context;
import android.os.SystemClock;
import android.util.Log;
import android.view.View;
import java.lang.ref.WeakReference;
import java.util.WeakHashMap;

/** Main-thread only. Log durations, never a URL, account, configuration or message. */
public final class ModeTiming {
    private static final WeakHashMap<Context, ModeTiming> active = new WeakHashMap<>();
    private static final String TAG = "ShellTiming";
    private final long start = SystemClock.uptimeMillis();
    private long rebuild = -1, released, loading;
    private WeakReference<View> target;

    public static void saving(Context owner) {
        active.put(owner, new ModeTiming());
    }

    public static void rebuilding(Context owner) {
        ModeTiming t = active.get(owner);
        if (t == null || t.rebuild >= 0) {
            t = new ModeTiming(); // Initial open, refresh, or a superseded load.
            active.put(owner, t);
        }
        t.rebuild = SystemClock.uptimeMillis();
    }

    public static void released(Context owner) {
        ModeTiming t = active.get(owner);
        if (t != null) t.released = SystemClock.uptimeMillis();
    }

    public static void loading(View view) {
        ModeTiming t = active.get(view.getContext());
        if (t == null || t.rebuild < 0) return;
        t.target = new WeakReference<>(view);
        t.loading = SystemClock.uptimeMillis();
        Log.d(TAG, "saveEnqueueMs=" + (t.rebuild-t.start) + " teardownMs=" + (t.released-t.rebuild)
                + " setupMs=" + (t.loading-t.released));
    }

    public static void visible(View view) {
        ModeTiming t = active.get(view.getContext());
        if (t == null || t.target == null || t.target.get() != view) return;
        active.remove(view.getContext());
        long now = SystemClock.uptimeMillis();
        String event = view instanceof android.webkit.WebView ? "webCommitMs=" : "geckoFirstPaintMs=";
        Log.d(TAG, event + (now-t.loading) + " totalMs=" + (now-t.start));
    }
}
