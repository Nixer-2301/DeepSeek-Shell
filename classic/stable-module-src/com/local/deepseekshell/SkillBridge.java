package com.local.deepseekshell;

import android.app.Activity;
import android.content.SharedPreferences;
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
                case "memory-workspace": result = memory.workspace(request.optString("json")); break;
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
