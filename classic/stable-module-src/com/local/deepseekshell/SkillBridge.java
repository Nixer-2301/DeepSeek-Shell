package com.local.deepseekshell;

import android.app.Activity;
import android.content.SharedPreferences;
import android.webkit.WebView;
import org.json.JSONArray;
import org.json.JSONObject;
import java.io.InputStream;
import java.lang.reflect.Method;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

public final class SkillBridge {
    // Registration, compaction and snapshots must stay ordered, but must not
    // run on the WebView message thread or wait behind network recall.
    private static final ThreadPoolExecutor workspaces = new ThreadPoolExecutor(
            0, 1, 30, TimeUnit.SECONDS, new ArrayBlockingQueue<>(8));
    private final Activity activity;
    private String prompt;

    private SkillBridge(Activity activity) { this.activity = activity; }

    public static void install(Activity activity, WebView webView) {
        HotPatchManager.install(activity, webView);
    }

    /** Gecko uses the existing ShellNative request/reply channel instead of addJavascriptInterface. */
    public static boolean handleMessage(Activity activity, JSONObject request, Object callback) {
        if (AccountHealth.observe(activity, request)) return true;
        if (OfficialAccounts.observe(activity, request)) return true;
        if (ContinuationConsent.handle(activity, request, callback)) return true;
        if (SpeechApiBridge.handleMessage(activity, request, callback)) return true;
        if (ToolRunService.handleMessage(activity, request, callback)) return true;
        if (ToolDiagnostics.handleMessage(activity, request, callback)) return true;
        if (LocalToolBridge.handleMessage(activity, request, callback)) return true;
        if (DeepSeekWebSearch.handleMessage(activity, request, callback)) return true;
        if (MemoryRecallBridge.handleMessage(activity, request, callback)) return true;
        String action = request.optString("action", "");
        if (action.equals("beauty-fonts")) {
            // A fixed, bundled stylesheet only. Read and encode it off the UI
            // thread; deliver to the requesting document, never the current tab.
            final String id = request.optString("id");
            final android.content.Context context = activity.getApplicationContext();
            android.os.AsyncTask.SERIAL_EXECUTOR.execute(() -> {
                try {
                    String response = new JSONObject().put("id", id).put("type", "end")
                            .put("result", BeautyAssets.fonts(context)).toString();
                    activity.runOnUiThread(() -> {
                        if (!activity.isFinishing() && !activity.isDestroyed()) postReply(callback, response);
                    });
                } catch (Exception ignored) { /* The theme can use system fonts. */ }
            });
            return true;
        }
        if (!action.equals("skill-prompt") && !action.equals("skill-list") &&
                !action.equals("chat-features") &&
                !action.equals("skill-read") && !action.equals("memory-snapshot") &&
                !action.equals("memory-add") && !action.equals("memory-tool-add") && !action.equals("memory-workspace") && !action.equals("memory-search") && !action.equals("memory-read") && !action.equals("persona-state") &&
                !action.equals("prompt-turn-state") && !action.equals("prompt-turn-complete") &&
                !action.equals("information-state") && !action.equals("beauty-mode") && !action.equals("beauty-mode-set")) return false;
        JSONObject reply = new JSONObject();
        try {
            reply.put("id", request.optString("id"));
            reply.put("type", "end");
            if(action.startsWith("memory-")&&!ChatFeatures.enabled(activity,ChatFeatures.MEMORY))
                throw new IllegalStateException("对话记忆已关闭");
            if ((action.equals("skill-read") || action.equals("skill-prompt")) && AccountHealth.toolsPaused(activity))
                throw new IllegalStateException("防封引擎已暂停工具调用");
            String result;
            SkillBridge skills = new SkillBridge(activity);
            MemoryBridge memory = new MemoryBridge(activity);
            switch (action) {
                case "skill-prompt": result = skills.prompt(); break;
                case "chat-features": result = ChatFeatures.state(activity).toString(); break;
                case "skill-list": result = skills.list(); break;
                case "skill-read": result = skills.read(request.optString("skillId"), request.optInt("likes", 1)); break;
                case "memory-snapshot": result = memory.snapshot(); break;
                case "memory-add": result = memory.add(request.optString("value")); break;
                case "memory-tool-add": result = memory.addScoped(request.optString("json")); break;
                case "memory-workspace": {
                    String json = request.optString("json");
                    if (json.length() > 250000) throw new IllegalArgumentException("对话记忆请求过大");
                    long page = (long) LegacyBackupMigration.field(activity, "epoch");
                    long account = (long) LegacyBackupMigration.field(activity, "accountEpoch");
                    String id = request.optString("id");
                    try {
                        workspaces.execute(() -> workspaceReply(activity, callback, id, json, page, account));
                    } catch (java.util.concurrent.RejectedExecutionException busy) {
                        throw new IllegalStateException("对话记忆正忙，请稍后重试");
                    }
                    return true;
                }
                case "memory-search": result = memory.search(request.optString("json")); break;
                case "memory-read": result = memory.read(request.optString("json")); break;
                case "persona-state": result = PersonaStore.state(activity).toString(); break;
                case "information-state": result = InformationStore.state(activity).toString(); break;
                case "beauty-mode": result = beautyState(activity).toString(); break;
                case "beauty-mode-set": result = setBeautyState(activity, request).toString(); break;
                case "prompt-turn-state": result = PromptTurnState.state(activity).toString(); break;
                case "prompt-turn-complete": result = PromptTurnState.complete(activity, request.optString("token")).toString(); break;
                default: throw new IllegalArgumentException("unsupported action");
            }
            reply.put("result", result);
        } catch (Exception error) {
            try {
                reply.put("type", "error");
                reply.put("message", error.getMessage() == null ? "本机数据读取失败" : error.getMessage());
            } catch (Exception ignored) {}
        }
        postReply(callback, reply.toString());
        return true;
    }

    private static boolean current(Activity owner, long page, long account) {
        try {
            return (long) LegacyBackupMigration.field(owner, "epoch") == page &&
                    (long) LegacyBackupMigration.field(owner, "accountEpoch") == account &&
                    (boolean) LegacyBackupMigration.field(owner, "accountReady");
        } catch (Exception closed) { return false; }
    }

    private static void workspaceReply(Activity owner, Object callback, String id, String json,
                                       long page, long account) {
        String encoded;
        try {
            JSONObject reply = new JSONObject().put("id", id);
            synchronized (MemoryStore.class) {
                // Recheck after waiting for earlier operations, not just at enqueue.
                if (!current(owner, page, account)) return;
                if (!ChatFeatures.enabled(owner, ChatFeatures.MEMORY))
                    reply.put("type", "error").put("message", "对话记忆已关闭");
                else reply.put("type", "end").put("result", new MemoryBridge(owner).workspace(json));
            }
            encoded = reply.toString();
        } catch (Exception error) {
            encoded = "{\"id\":" + JSONObject.quote(id)
                    + ",\"type\":\"error\",\"message\":\"对话记忆处理失败，请重试\"}";
        }
        final String message = encoded;
        owner.runOnUiThread(() -> {
            if (!owner.isFinishing() && !owner.isDestroyed() && current(owner, page, account))
                postReply(callback, message);
        });
    }

    private static void postReply(Object callback, String message) {
        try {
            Method post = callback.getClass().getMethod("postMessage", String.class);
            post.setAccessible(true);
            post.invoke(callback, message);
        } catch (Exception ignored) {}
    }

    private static JSONObject beautyState(Activity activity) throws Exception {
        SharedPreferences preferences=activity.getSharedPreferences("shell_beauty_settings",0);
        JSONObject saved=preferences.contains("state")?new JSONObject(preferences.getString("state","{}")):new JSONObject();
        return new JSONObject().put("configured",preferences.contains("state"))
                .put("mode",saved.optString("mode",""))
                .put("bubbleColors",saved.optJSONObject("bubbleColors")==null?new JSONObject():saved.optJSONObject("bubbleColors"));
    }

    private static JSONObject setBeautyState(Activity activity,JSONObject request) throws Exception {
        String mode=request.optString("mode","");
        if(!mode.isEmpty()&&!mode.matches("douyin|wechat|qq|post|ios_sms|claude|chatgpt"))throw new IllegalArgumentException("聊天样式无效");
        SharedPreferences preferences=activity.getSharedPreferences("shell_beauty_settings",0);
        JSONObject old=preferences.contains("state")?new JSONObject(preferences.getString("state","{}")):new JSONObject();
        JSONObject input=request.optJSONObject("bubbleColors");if(input==null)input=old.optJSONObject("bubbleColors");if(input==null)input=new JSONObject();
        JSONObject colors=new JSONObject();
        for(String role:new String[]{"user","assistant"}){
            String color=input.optString(role,"");
            if(!color.isEmpty()&&!color.matches("#[0-9a-fA-F]{6}"))throw new IllegalArgumentException("气泡颜色无效");
            if(!color.isEmpty())colors.put(role,color.toLowerCase(java.util.Locale.ROOT));
        }
        JSONObject state=new JSONObject().put("mode",mode).put("bubbleColors",colors);
        if(!preferences.edit().putString("state",state.toString()).commit())throw new IllegalStateException("聊天样式未保存");
        return beautyState(activity);
    }

    public String prompt() {
        String builtin;
        try (InputStream input = activity.getAssets().open("builtin_skill_system.txt")) {
            builtin = SkillStore.readUtf8(input, 16384);
        } catch (Exception error) { builtin = ""; }
        if(!ChatFeatures.enabled(activity,ChatFeatures.MEMORY)) {
            int start=builtin.indexOf("记忆规则：");
            if(start>=0)builtin=builtin.substring(0,start);
            builtin=builtin.replace("、memory_add、memory_search、memory_read、memory_summary","")
                .replace("，并保存用户明确要求保留的事实","")
                .replace("\n---\n[memory:add:{\"value\":\"用户明确提供且需要保留的事实\",\"scope\":\"conversation\"}]","");
            builtin=builtin.replaceAll("(?m)^\\[(?:memory:add|memory:search|memory:read):.*\\R?|^\\{\"tool\":\"memory_summary\".*\\R?","");
            builtin+="\n当前对话记忆功能已关闭，不要输出或调用记忆指令。\n";
        }
        try { return builtin + LocalToolCatalog.prompt(activity) + StickerLibraryStore.prompt(activity); }
        catch (Exception error) { return builtin; }
    }

    public String list() {
        try { return SkillStore.list(activity).toString(); }
        catch (Exception error) { return new JSONArray().toString(); }
    }

    public String read(String id, int likes) {
        JSONObject result = new JSONObject();
        try {
            int limit = likes == 2 ? SkillStore.MAX_BYTES : 4096;
            String full = SkillStore.read(activity, id, SkillStore.MAX_BYTES);
            boolean truncated = full.length() > limit;
            String content = truncated ? full.substring(0, limit) : full;
            result.put("ok", true).put("id", id).put("name", SkillStore.nameOf(activity, id)).put("content", content).put("truncated", truncated);
        } catch (Exception error) {
            try { result.put("ok", false).put("error", error.getMessage() == null ? "读取失败" : error.getMessage()); } catch (Exception ignored) {}
        }
        return result.toString();
    }
}
