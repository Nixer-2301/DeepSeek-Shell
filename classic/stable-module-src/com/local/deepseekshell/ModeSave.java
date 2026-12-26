package com.local.deepseekshell;

import android.app.Activity;
import android.os.SystemClock;
import android.util.Log;
import android.widget.Toast;
import java.lang.ref.WeakReference;
import java.nio.charset.StandardCharsets;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.Executor;
import java.util.concurrent.RejectedExecutionException;
import org.json.JSONObject;

/** Only quick mode toggles are deferred. Explicit settings still save synchronously. */
public final class ModeSave {
    private ModeSave() {}

    public interface Store {
        void writeIfCurrent(String key, byte[] value, Object ticket) throws Exception;
    }

    // Tickets contain no configuration. The immutable snapshot belongs to the activity's
    // existing disk queue; the UI never waits for the vault or holds it across a rebuild.
    private static final ConcurrentHashMap<String,Object> pending = new ConcurrentHashMap<>();

    public static void enqueue(Activity owner, Executor disk, Store vault, String scope, JSONObject config) {
        WeakReference<Activity> ref = new WeakReference<>(owner);
        Runnable failed = () -> {
            Activity a = ref.get();
            if (a != null) a.runOnUiThread(() -> {
                if (!a.isFinishing() && !a.isDestroyed())
                    Toast.makeText(a, "已切换，但模式未保存，下次启动可能恢复原模式", Toast.LENGTH_SHORT).show();
            });
        };
        String snapshot = config.toString();
        if (snapshot == null || scope == null || scope.isEmpty()) { failed.run(); return; }
        long start = SystemClock.uptimeMillis();
        submit(disk, vault, "config-" + scope, snapshot, failed,
                () -> Log.d("ShellTiming", "modePersistMs=" + (SystemClock.uptimeMillis() - start)));
    }

    static void submit(Executor disk, Store vault, String key, String snapshot, Runnable failed, Runnable done) {
        Object ticket = new Object();
        pending.put(key, ticket);
        try {
            disk.execute(() -> {
                if (pending.get(key) != ticket) return;
                try {
                    vault.writeIfCurrent(key, snapshot.getBytes(StandardCharsets.UTF_8), ticket);
                    done.run();
                } catch (Exception error) {
                    failed.run();
                } finally {
                    pending.remove(key, ticket);
                }
            });
        } catch (RejectedExecutionException closed) {
            if (pending.remove(key, ticket)) failed.run();
        }
    }

    // Called inside the SAME vault critical section as the file mutation.
    // A new settings save, restore or delete must win even if an old job has
    // already started and is blocked behind an archive read.
    public static boolean claim(String key, Object ticket) {
        if (ticket != null) return pending.remove(key, ticket);
        if (key.startsWith("config-")) pending.remove(key);
        return true;
    }
}
