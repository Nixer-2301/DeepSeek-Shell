package com.local.deepseekshell;

import org.json.JSONArray;
import org.json.JSONObject;

/** Test double for the base APK's smali-only protocol body builder. */
public final class OfflineApiRequest {
    public static JSONObject body(JSONObject config, JSONArray messages, String call) throws Exception {
        JSONObject body = new JSONObject().put("model", config.getString("model")).put("stream", true);
        String mode = config.optString("apiRequestMode", "chat_completions");
        if ("responses".equals(mode)) {
            return body.put("input", messages).put("reasoning", new JSONObject().put("effort", "none")).put("store", false);
        }
        if ("anthropic_messages".equals(mode)) {
            return body.put("messages", messages).put("max_tokens", 8192);
        }
        return body.put("messages", messages).put("reasoning_effort", "none")
                .put("stream_options", new JSONObject().put("include_usage", true));
    }
}
