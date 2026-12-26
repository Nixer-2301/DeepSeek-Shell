package com.local.deepseekshell;

import java.util.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicInteger;
import org.junit.Test;
import static org.junit.Assert.*;

public class ModeSaveTest {
    private final AtomicInteger failures = new AtomicInteger();
    private final Map<String,String> writes = new ConcurrentHashMap<>();
    private final Queue<Runnable> queue = new ArrayDeque<>();
    private final CountDownLatch entered = new CountDownLatch(1);
    private final Object monitor = new Object();
    private final ModeSave.Store vault = (key, bytes, ticket) -> {
        entered.countDown();
        synchronized (monitor) {
            if (ModeSave.claim(key, ticket)) writes.put(key, new String(bytes, "UTF-8"));
        }
    };

    private void submit(String key, String snapshot) {
        ModeSave.submit(queue::add, vault, key, snapshot, failures::incrementAndGet, () -> {});
    }

    @Test public void quickTogglesCoalesceByAccountButNeverReplaceOtherSettings() {
        submit("config-a", "api");
        submit("config-b", "official");
        submit("config-a", "official");
        queue.remove().run();
        assertTrue(writes.isEmpty());
        queue.remove().run();
        queue.remove().run();
        assertEquals("official", writes.get("config-a"));
        assertEquals("official", writes.get("config-b"));
        submit("config-a", "api");
        assertTrue(ModeSave.claim("config-a", null)); // deletion
        writes.remove("config-a");
        queue.remove().run();
        assertFalse(writes.containsKey("config-a"));
        assertEquals(0, failures.get());
    }

    @Test public void archiveLockCannotBlockToggleOrLetAnOldSnapshotWin() throws Exception {
        ExecutorService worker = Executors.newSingleThreadExecutor();
        try {
            synchronized (monitor) {
                long start = System.nanoTime();
                ModeSave.submit(worker, vault, "config-delayed", "api", failures::incrementAndGet, () -> {});
                long elapsed = (System.nanoTime() - start) / 1000;
                assertTrue(entered.await(2, TimeUnit.SECONDS));
                assertTrue(writes.isEmpty());
                System.out.println("Mode save queued in " + elapsed + " us while archive monitor held");
                assertTrue(ModeSave.claim("config-delayed", null));
                writes.put("config-delayed", "new settings");
            }
            worker.submit(() -> {}).get(2, TimeUnit.SECONDS);
            assertEquals("new settings", writes.get("config-delayed"));
            assertEquals(0, failures.get());
        } finally { worker.shutdownNow(); }
    }

    @Test public void failuresAreReportedAndDoNotPoisonNextToggle() {
        ModeSave.submit(command -> { throw new RejectedExecutionException(); }, vault,
                "config-off", "api", failures::incrementAndGet, () -> {});
        ModeSave.submit(Runnable::run, (k,v,t) -> { throw new java.io.IOException(); },
                "config-off", "api", failures::incrementAndGet, () -> {});
        assertEquals(2, failures.get());
        submit("config-off", "official");
        queue.remove().run();
        assertEquals("official", writes.get("config-off"));
    }
}
