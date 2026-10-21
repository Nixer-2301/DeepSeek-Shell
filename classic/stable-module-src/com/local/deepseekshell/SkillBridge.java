package com.local.deepseekshell;

import android.app.Activity;
import android.webkit.JavascriptInterface;
import android.webkit.WebView;
import org.json.JSONArray;
import org.json.JSONObject;
import java.io.InputStream;
import java.lang.reflect.Method;

public final class SkillBridge {
    private final Activity activity;
    private String prompt;

    private SkillBridge(Activity activity) { this.activity = activity; }

    public static void install(Activity activity, WebView webView) {
        webView.addJavascriptInterface(new SkillBridge(activity), "ShellSkills");
        webView.addJavascriptInterface(new MemoryBridge(activity), "ShellMemory");
        HotPatchManager.install(activity, webView);
    }

    /** Gecko uses the existing ShellNative request/reply channel instead of addJavascriptInterface. */
    public static boolean handleMessage(Activity activity, JSONObject request, Object callback) {
        if (ToolRunService.handleMessage(activity, request, callback)) return true;
        if (LocalToolBridge.handleMessage(activity, request, callback)) return true;
        if (DeepSeekWebSearch.handleMessage(activity, request, callback)) return true;
        if (MemoryRecallBridge.handleMessage(activity, request, callback)) return true;
        String action = request.optString("action", "");
        if (!action.equals("skill-prompt") && !action.equals("skill-list") &&
                !action.equals("skill-read") && !action.equals("memory-snapshot") &&
                !action.equals("memory-add") && !action.equals("memory-tool-add") && !action.equals("memory-workspace") && !action.equals("memory-search") && !action.equals("memory-read") && !action.equals("persona-state") &&
                !action.equals("prompt-turn-state") && !action.equals("prompt-turn-complete") &&
                !action.equals("information-state") && !action.equals("prompt-clarity")) return false;
        JSONObject reply = new JSONObject();
        try {
            reply.put("id", request.optString("id"));
            reply.put("type", "end");
            String result;
            SkillBridge skills = new SkillBridge(activity);
            MemoryBridge memory = new MemoryBridge(activity);
            switch (action) {
                case "skill-prompt": result = skills.prompt(); break;
                case "skill-list": result = skills.list(); break;
                case "skill-read": result = skills.read(request.optString("skillId"), request.optInt("likes", 1)); break;
                case "memory-snapshot": result = memory.snapshot(); break;
                case "memory-add": result = memory.add(request.optString("value")); break;
                case "memory-tool-add": result = memory.addScoped(request.optString("json")); break;
                case "memory-workspace": result = memory.workspace(request.optString("json")); break;
                case "memory-search": result = memory.search(request.optString("json")); break;
                case "memory-read": result = memory.read(request.optString("json")); break;
                case "persona-state": result = PersonaStore.state(activity).toString(); break;
                case "information-state": result = InformationStore.state(activity).toString(); break;
                case "prompt-turn-state": result = PromptTurnState.state(activity).toString(); break;
                case "prompt-turn-complete": result = PromptTurnState.complete(activity, request.optString("token")).toString(); break;
                case "prompt-clarity": result = PromptTurnState.clarity(activity).toString(); break;
                default: throw new IllegalArgumentException("unsupported action");
            }
            reply.put("result", result);
        } catch (Exception error) {
            try {
                reply.put("type", "error");
                reply.put("message", error.getMessage() == null ? "本机数据读取失败" : error.getMessage());
            } catch (Exception ignored) {}
        }
        try {
            Method post = callback.getClass().getMethod("postMessage", String.class);
            post.setAccessible(true);
            post.invoke(callback, reply.toString());
        } catch (Exception ignored) {}
        return true;
    }

    @JavascriptInterface public String prompt() {
        String builtin;
        try (InputStream input = activity.getAssets().open("builtin_skill_system.txt")) {
            builtin = SkillStore.readUtf8(input, 16384);
        } catch (Exception error) { builtin = ""; }
        try { return builtin + LocalToolCatalog.prompt(activity); }
        catch (Exception error) { return builtin; }
    }

    @JavascriptInterface public String list() {
        try { return SkillStore.list(activity).toString(); }
        catch (Exception error) { return new JSONArray().toString(); }
    }

    @JavascriptInterface public String read(String id, int likes) {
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
