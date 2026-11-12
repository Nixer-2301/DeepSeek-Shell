package com.local.deepseekshell;

import android.app.ActivityManager;
import android.content.Context;
import android.os.Build;
import java.io.File;

/** Small JNI boundary for the optional on-device llama.cpp embedding runtime. */
final class LocalEmbeddingEngine {
    private static volatile boolean loaded;
    private static volatile boolean loadFailed;
    private LocalEmbeddingEngine() {}

    static boolean supported() {
        if (Build.VERSION.SDK_INT < 26 || loadFailed) return false;
        for (String abi : Build.SUPPORTED_ABIS) if ("arm64-v8a".equals(abi)) return true;
        return false;
    }

    static Session open(Context context,File modelFile, MemoryEmbeddingClient.Job job) throws Exception {
        if (!supported()) throw new IllegalStateException("本地向量模型当前仅支持 arm64 设备");
        if (modelFile == null || !modelFile.isFile() || !modelFile.canRead()) throw new IllegalStateException("本地向量模型尚未下载");
        ActivityManager manager=(ActivityManager)context.getSystemService(Context.ACTIVITY_SERVICE);
        ActivityManager.MemoryInfo memory=new ActivityManager.MemoryInfo();if(manager!=null)manager.getMemoryInfo(memory);
        if(manager==null||memory.lowMemory||memory.availMem<900L*1024*1024)throw new IllegalStateException("当前可用内存不足 900 MiB，已跳过本地向量计算以避免应用被系统关闭");
        loadLibrary();
        long handle = nativeOpen(modelFile.getAbsolutePath(), Math.max(1, Math.min(2, Runtime.getRuntime().availableProcessors() / 2)));
        if (handle == 0) throw new IllegalStateException("本地向量模型初始化失败");
        Session session = new Session(handle);
        if (job != null) job.setLocalCancel(session::cancel);
        return session;
    }

    private static synchronized void loadLibrary() {
        if (loaded) return;
        if (loadFailed) throw new IllegalStateException("本地向量运行库不可用，请重新安装完整 APK");
        try { System.loadLibrary("shell_embedding"); loaded = true; }
        catch (UnsatisfiedLinkError error) { loadFailed = true; throw new IllegalStateException("本地向量运行库不可用，请重新安装完整 APK"); }
    }

    static final class Session implements AutoCloseable {
        private volatile long handle;
        Session(long value) { handle = value; }
        synchronized float[] embed(String text) {
            if (handle == 0) throw new IllegalStateException("本地向量运行环境已关闭");
            return nativeEmbed(handle, text);
        }
        void cancel() { long current=handle;if(current!=0)nativeCancel(current); }
        @Override public synchronized void close() { if (handle != 0) { nativeClose(handle); handle = 0; } }
    }

    private static native long nativeOpen(String path, int threads);
    private static native float[] nativeEmbed(long handle, String text);
    private static native void nativeCancel(long handle);
    private static native void nativeClose(long handle);
}
