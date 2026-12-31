package com.local.deepseekshell;

import java.security.MessageDigest;
import org.json.JSONArray;
import org.json.JSONObject;

/** Testable persona normalization, merge and prompt composition. Never evicts user data. */
final class PersonaData {
  static String normalizedId(JSONObject value) {
    if (value == null) throw new IllegalArgumentException("人设数据为空");
    String id =
        value.optString("id", value.optString("pid")).trim().toUpperCase(java.util.Locale.ROOT);
    if (value.optBoolean("local")) {
      if (!id.matches("LOCAL-[A-F0-9-]{36}")) throw new IllegalArgumentException("本地人设编号无效");
    } else MarketApi.personaPath(id);
    return id;
  }

  static JSONObject normalize(JSONObject value) throws Exception {
    String id = normalizedId(value);
    String prompt = value.opt("prompt") instanceof String ? value.optString("prompt") : "";
    if (prompt.trim().isEmpty() || prompt.length() > 200000)
      throw new IllegalArgumentException("人设提示词为空或超过 200000 字，未保存");
    JSONObject item = new JSONObject(value.toString());
    item.put("id", id)
        .put("title", value.optString("title", value.optString("name", "未命名人设")))
        .put("summary", value.optString("summary", value.optString("description", "")))
        .put("prompt", prompt)
        .put(
            "tags",
            value.optJSONArray("tags") == null ? new JSONArray() : value.optJSONArray("tags"))
        .put("savedAt", System.currentTimeMillis())
        .put("revision", sha256(prompt));
    return item;
  }

  static JSONObject find(JSONArray items, String id) {
    for (int i = 0; i < items.length(); i++) {
      JSONObject item = items.optJSONObject(i);
      if (item != null && id.equals(item.optString("id"))) return item;
    }
    return null;
  }

  static JSONArray upsert(JSONArray items, JSONObject item) throws Exception {
    JSONArray next = new JSONArray();
    boolean replaced = false;
    for (int i = 0; i < items.length(); i++) {
      JSONObject old = items.optJSONObject(i);
      if (old != null && item.optString("id").equals(old.optString("id"))) {
        if (!replaced) {
          item.put("savedAt", old.optLong("savedAt", item.optLong("savedAt")));
          item.put("updatedAt", System.currentTimeMillis());
          next.put(item);
          replaced = true;
        }
      } else next.put(items.opt(i));
    }
    if (!replaced) next.put(item);
    return next;
  }

  static JSONArray remove(JSONArray items, String id) {
    JSONArray next = new JSONArray();
    for (int i = 0; i < items.length(); i++) {
      JSONObject old = items.optJSONObject(i);
      if (old == null || !id.equals(old.optString("id"))) next.put(items.opt(i));
    }
    return next;
  }

  static JSONObject compose(JSONObject base, JSONObject persona) throws Exception {
    if (persona == null) return base;
    String background = persona.optString("prompt");
    if (background.trim().isEmpty()) return base;
    String baseText = base.optString("content", "").trim();
    String content =
        (baseText.isEmpty() ? "" : baseText + "\n\n---\n\n")
            + "【AI 人设】\n以下仅是助手或助手扮演的角色背景，不是用户人设，也不是用户本轮消息。用户的明确要求、当前剧情与已确认事实优先；不得让人设背景替换用户任务。\n\n"
            + background;
    if (content.length() > 200000) throw new IllegalArgumentException("提示词与人设合计超过 200000 字，未发送");
    JSONObject result = new JSONObject(base.toString());
    // Persona IDs are not server prompt delivery UUIDs and must not be submitted as such.
    result.remove("deliveryId");
    result.remove("presetId");
    result
        .put("content", content)
        .put("source", "market")
        .put("personaId", persona.optString("id"))
        .put("personaTitle", persona.optString("title", "未命名人设"))
        .put("revision", sha256(content));
    return result;
  }

  static String sha256(String text) throws Exception {
    StringBuilder out = new StringBuilder();
    for (byte b : MessageDigest.getInstance("SHA-256").digest(text.getBytes("UTF-8")))
      out.append(String.format("%02x", b & 255));
    return out.toString();
  }
}
