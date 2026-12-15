package com.local.deepseekshell;

import android.app.Activity;
import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.os.Handler;
import android.os.Looper;
import org.json.JSONArray;
import org.json.JSONObject;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;

/** Local, content-free diagnostics enabled only in the explicit debug APK. */
public final class ToolDiagnostics {
    private static final String PACKAGE_NAME = "com.test.dss";
    private static final String VERSION_NAME = "1";
    private static final String FILE_NAME = "model-flow-diagnostics.jsonl";
    private static final int MAX_BYTES = 1024 * 1024;
    private static final int MAX_LINES = 4000;
    private static final ExecutorService IO = Executors.newSingleThreadExecutor(r -> {
        Thread thread = new Thread(r, "shell-tool-diagnostics");
        thread.setDaemon(true);
        return thread;
    });
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static volatile java.lang.ref.WeakReference<Object> diagnosticPort = new java.lang.ref.WeakReference<>(null);
    private static final Set<String> FIELDS = new HashSet<>(Arrays.asList(
            "traceId", "phase", "round", "rounds", "transport", "method", "httpStatus", "responseBytes",
            "messageId", "requestMessageId", "responseMessageId", "parentMessageId", "currentMessageId",
            "messageStatus", "hasProtocol", "hasTool", "hasFinal", "pending", "parseError", "tagNames",
            "callCount", "toolNames", "stepCount", "hiddenCount", "historyCount", "completed",
            "finalLength", "durationMs", "errorType", "responseContentType", "parserEvents", "closeEvents",
            "ready", "scopeChanged", "inputKind", "attachmentCount", "contextCount", "promptFileCount",
            "chunkCount", "requestPath", "flowId", "elapsedMs", "preparationStage", "sourceMode"
    ));
    private static final Set<String> TAGS = new HashSet<>(Arrays.asList("tool_step", "tool_use", "tool_call", "final_answer", "final answer", "final-answer"));

    private ToolDiagnostics() {}

    static boolean isEnabled(Context context) {
        try {
            PackageInfo info = context.getPackageManager().getPackageInfo(context.getPackageName(), 0);
            if (isEnabledIdentity(context.getPackageName(), info.versionName)) return true;
            if (!"com.nixer.deepseekshell.dev".equals(context.getPackageName())) return false;
            android.os.Bundle metadata = context.getPackageManager()
                    .getApplicationInfo(context.getPackageName(), PackageManager.GET_META_DATA).metaData;
            return metadata != null && metadata.getBoolean("com.nixer.deepseekshell.DSS_DEBUG", false);
        } catch (Exception ignored) {
            return false;
        }
    }

    static boolean isEnabledVersion(String versionName) {
        return VERSION_NAME.equals(versionName);
    }

    static boolean isEnabledIdentity(String packageName, String versionName) {
        return PACKAGE_NAME.equals(packageName) && VERSION_NAME.equals(versionName);
    }

    static boolean handleMessage(Activity activity, JSONObject request, Object callback) {
        String action = request.optString("action", "");
        if (!"tool-diagnostics-enabled".equals(action) && !"tool-diagnostic".equals(action)) return false;
        JSONObject reply = new JSONObject();
        try {
            reply.put("id", request.optString("id"));
            reply.put("type", "end");
            if ("tool-diagnostics-enabled".equals(action)) {
                if (isEnabled(activity)) diagnosticPort = new java.lang.ref.WeakReference<>(callback);
                reply.put("result", new JSONObject().put("enabled", isEnabled(activity)).toString());
            } else if (!isEnabled(activity)) {
                reply.put("result", new JSONObject().put("ok", false).toString());
            } else {
                String event = request.optString("event", "");
                JSONObject data = request.optJSONObject("data");
                if (!event.matches("[a-z][a-z0-9_-]{1,47}") || data == null) throw new IllegalArgumentException("诊断事件格式无效");
                append(activity, event, data);
                reply.put("result", new JSONObject().put("ok", true).toString());
            }
        } catch (Exception error) {
            try { reply.put("type", "error").put("message", "诊断日志写入失败"); } catch (Exception ignored) {}
        }
        try {
            java.lang.reflect.Method post = callback.getClass().getMethod("postMessage", String.class);
            post.setAccessible(true);
            post.invoke(callback, reply.toString());
        } catch (Exception ignored) {}
        return true;
    }

    public static void nativeResponse(Activity activity, int status) {
        nativePhase(activity, "native_http_response", status);
    }

    public static void nativeRequestStarted(Activity activity) {
        nativePhase(activity, "native_request_started", 0);
    }

    static void nativePhase(Activity activity, String event, int status) {
        if (diagnosticPort.get() == null || !isEnabled(activity)) return;
        MAIN.post(() -> {
            Object port = diagnosticPort.get(); if (port == null) return;
            try {
                JSONObject data = new JSONObject().put("sourceMode", "api");
                if (status > 0) data.put("httpStatus", status);
                JSONObject value = new JSONObject().put("id", "dss-native-diagnostic").put("type", "diagnostic").put("event", event).put("data", data);
                java.lang.reflect.Method post = port.getClass().getMethod("postMessage", String.class);
                post.setAccessible(true); post.invoke(port, value.toString());
            } catch (Exception ignored) {}
        });
    }

    private static void append(Context context, String event, JSONObject source) throws Exception {
        JSONObject line = new JSONObject().put("time_ms", System.currentTimeMillis()).put("event", event);
        line.put("data", sanitizeData(source));
        byte[] encoded = (line.toString() + "\n").getBytes(StandardCharsets.UTF_8);
        if (encoded.length > 4096) throw new IllegalArgumentException("诊断记录超出长度限制");
        File file = new File(context.getFilesDir(), FILE_NAME);
        if (file.length() + encoded.length > MAX_BYTES) rotate(file);
        try (FileOutputStream output = new FileOutputStream(file, true)) { output.write(encoded); }
    }

    static JSONObject sanitizeData(JSONObject source) throws Exception {
        JSONObject data = new JSONObject();
        for (String key : FIELDS) {
            if (!source.has(key)) continue;
            Object value = source.opt(key);
            if (value == null || value == JSONObject.NULL) continue;
            if ("tagNames".equals(key) || "toolNames".equals(key)) {
                JSONArray safe = safeNames(value, "tagNames".equals(key));
                data.put(key, safe);
            } else if (value instanceof Boolean || value instanceof Number) {
                if (value instanceof Number && !Double.isFinite(((Number) value).doubleValue())) continue;
                data.put(key, value);
            } else if (value instanceof String) {
                String text = ((String) value).trim();
                if ("traceId".equals(key) && text.matches("[a-fA-F0-9-]{8,64}")) data.put(key, text);
                else if ("phase".equals(key) && text.matches("[a-z][a-z0-9_-]{0,31}")) data.put(key, text);
                else if ("flowId".equals(key) && text.matches("[a-fA-F0-9-]{8,64}")) data.put(key, text);
                else if ("inputKind".equals(key) && Arrays.asList("textarea", "contenteditable", "input", "unknown").contains(text)) data.put(key, text);
                else if ("requestPath".equals(key) && Arrays.asList("completion", "regenerate", "continue", "edit_message", "resume_stream").contains(text)) data.put(key, text);
                else if ("sourceMode".equals(key) && Arrays.asList("api", "official").contains(text)) data.put(key, text);
                else if ("preparationStage".equals(key) && text.matches("[a-z][a-z0-9_-]{0,31}")) data.put(key, text);
                else if ("transport".equals(key) && Arrays.asList("fetch", "xhr", "unknown").contains(text)) data.put(key, text);
                else if ("method".equals(key) && Arrays.asList("GET", "POST", "XHR", "fetch").contains(text)) data.put(key, text);
                else if ("messageStatus".equals(key) && Arrays.asList("WIP", "FINISHED", "INCOMPLETE", "UNKNOWN").contains(text)) data.put(key, text);
                else if ("errorType".equals(key) && text.matches("[A-Za-z_$][A-Za-z0-9_$]{0,63}")) data.put(key, text);
                else if ("responseContentType".equals(key) && Arrays.asList("event-stream", "json", "other", "missing").contains(text)) data.put(key, text);
            }
        }
        return data;
    }

    private static JSONArray safeNames(Object source, boolean tags) throws Exception {
        JSONArray result = new JSONArray();
        if (!(source instanceof JSONArray)) return result;
        JSONArray values = (JSONArray) source;
        for (int i = 0; i < Math.min(values.length(), 8); i++) {
            String value = values.optString(i, "").toLowerCase(java.util.Locale.ROOT);
            if (tags ? TAGS.contains(value) : value.matches("[a-z][a-z0-9_]{0,47}")) result.put(value);
        }
        return result;
    }

    private static void rotate(File file) throws Exception {
        ArrayList<String> lines = new ArrayList<>();
        try (java.io.BufferedReader reader = new java.io.BufferedReader(new java.io.InputStreamReader(new FileInputStream(file), StandardCharsets.UTF_8))) {
            String line;
            while ((line = reader.readLine()) != null) lines.add(line);
        }
        int start = Math.max(0, lines.size() - MAX_LINES / 2);
        try (FileOutputStream output = new FileOutputStream(file, false)) {
            for (int i = start; i < lines.size(); i++) {
                output.write(lines.get(i).getBytes(StandardCharsets.UTF_8));
                output.write('\n');
            }
        }
    }

    static Future<?> clear(Context context) {
        return IO.submit(() -> { File file = new File(context.getFilesDir(), FILE_NAME); if (file.exists() && !file.delete()) throw new IllegalStateException("无法清空诊断日志"); });
    }

    static Future<?> writeExport(Context context, android.net.Uri uri) {
        return IO.submit(() -> {
            try {
                File file = new File(context.getFilesDir(), FILE_NAME);
                try (OutputStream out = context.getContentResolver().openOutputStream(uri, "wt")) {
                    if (out == null) throw new IllegalStateException("无法写入所选文件");
                    if (file.isFile()) try (FileInputStream in = new FileInputStream(file)) {
                        byte[] buffer = new byte[8192]; int count;
                        while ((count = in.read(buffer)) != -1) out.write(buffer, 0, count);
                    }
                }
            } catch (Exception error) { throw new RuntimeException(error); }
        });
    }

    static void onMain(Runnable action) { MAIN.post(action); }
}
