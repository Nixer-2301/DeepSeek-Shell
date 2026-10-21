package com.local.deepseekshell;

import android.app.Activity;
import android.os.Handler;
import android.os.Looper;
import java.io.InputStream;
import java.util.UUID;
import java.util.concurrent.FutureTask;
import java.util.concurrent.TimeUnit;
import org.json.JSONObject;

/** Quality's one-turn ticket lives with the encrypted config, not the chat archive. */
public final class PromptTurnState {
  static final String QUALITY = "7f1d4b4e-3d5a-4b9c-8f21-6c2d9a7e5b14";
  static final String TICKET = "promptTurnTicket";
  static final String[] FIELDS = {"promptEnabled", "promptSource", "promptId",
      "localPromptId", "promptTitle", "promptEveryMessage", "promptWritingEnabled", "promptWritingToken"};
  private PromptTurnState() {}
  static JSONObject copy(JSONObject value) throws Exception { return new JSONObject(value.toString()); }
  static boolean quality(JSONObject c) {
    return c.optBoolean("promptEnabled") && !"local-preset".equals(c.optString("promptSource"))
        && QUALITY.equals(c.optString("promptId"));
  }
  static JSONObject selection(JSONObject c) throws Exception {
    JSONObject result = new JSONObject();
    for (String key : FIELDS) if (c.has(key)) result.put(key, c.get(key));
    return result;
  }
  static JSONObject emptySelection() throws Exception {
    return new JSONObject().put("promptEnabled", false).put("promptSource", "none")
        .put("promptId", "").put("localPromptId", "").put("promptTitle", "空")
        .put("promptEveryMessage", false);
  }
  public static void prepareSave(JSONObject previous, JSONObject next) throws Exception {
    boolean changed = next.optBoolean("promptSelectionChanged");
    next.remove("promptSelectionChanged");
    if (!quality(next) || next.optBoolean("promptEveryMessage")) { next.remove(TICKET); return; }
    JSONObject oldTicket = previous.optJSONObject(TICKET);
    if (!changed && quality(previous) && !previous.optBoolean("promptEveryMessage") && oldTicket != null) {
      next.put(TICKET, copy(oldTicket)); return;
    }
    JSONObject restore = oldTicket != null ? oldTicket.getJSONObject("restore")
        : quality(previous) ? emptySelection() : selection(previous);
    next.put(TICKET, new JSONObject().put("token", UUID.randomUUID().toString()).put("restore", copy(restore)));
  }
  public static JSONObject baseConfig(JSONObject config) throws Exception {
    JSONObject ticket = config.optJSONObject(TICKET);
    if (!quality(config) || config.optBoolean("promptEveryMessage") || ticket == null) return config;
    JSONObject base = copy(config), restore = ticket.getJSONObject("restore");
    for (String key : FIELDS) { base.remove(key); if (restore.has(key)) base.put(key, restore.get(key)); }
    return base;
  }
  static JSONObject config(Activity activity) throws Exception {
    return (JSONObject) LegacyBackupMigration.field(activity, "config");
  }
  static String asset(Activity activity, String name) throws Exception {
    try (InputStream input = activity.getAssets().open(name)) { return SkillStore.readUtf8(input, 256000); }
  }
  public static JSONObject state(Activity activity) throws Exception {
    JSONObject c = config(activity), base = baseConfig(c), result = new JSONObject()
        .put("baseEnabled", BuiltinPromptResources.baseEnabled(activity, base))
        .put("baseEveryMessage", base.optBoolean("promptEveryMessage"))
        .put("settings", selection(c));
    JSONObject ticket = c.optJSONObject(TICKET);
    if (quality(c) && BuiltinPromptResources.baseEnabled(activity, c) && !c.optBoolean("promptEveryMessage") && ticket != null)
      result.put("quality", new JSONObject().put("token", ticket.getString("token"))
          .put("name", "Shell-持久化质量-本次.txt")
          .put("content", asset(activity, "builtin_prompt_quality.txt")));
    if(c.optBoolean("promptEnabled")&&(c.optBoolean("promptWritingEnabled")||BuiltinPromptResources.WRITING.equals(c.optString("promptId")))){
      String first=asset(activity,"builtin_prompt_writing.md"),second=asset(activity,"builtin_prompt_writing_2.md");
      result.put("writing",new JSONObject().put("token",c.optString("promptWritingToken")+PersonaData.sha256(first+second)).put("everyMessage",c.optBoolean("promptEveryMessage")).put("files",new org.json.JSONArray().put(new JSONObject().put("name","模型文笔提升.md").put("content",first)).put(new JSONObject().put("name","模型文笔提升-2.md").put("content",second))));
    }
    JSONObject userPersona=InformationStore.attachment(activity);if(userPersona!=null)result.put("userPersona",userPersona);
    return result;
  }
  /** Compare-and-restore: a late answer must never undo a newer user selection. */
  public static synchronized boolean restore(JSONObject current, String token) throws Exception {
    JSONObject ticket = current.optJSONObject(TICKET);
    if (!quality(current) || current.optBoolean("promptEveryMessage") || ticket == null
        || !ticket.optString("token").equals(token)) return false;
    JSONObject restore = ticket.getJSONObject("restore");
    for (String key : FIELDS) { current.remove(key); if (restore.has(key)) current.put(key, restore.get(key)); }
    current.remove(TICKET); return true;
  }
  public static JSONObject complete(Activity activity, String token) throws Exception {
    // Serialize compare, vault write and pointer swap with main-thread saves.
    if (Looper.myLooper() == Looper.getMainLooper()) return commit(activity, token);
    FutureTask<JSONObject> task = new FutureTask<>(() -> commit(activity, token));
    if (!new Handler(Looper.getMainLooper()).post(task)) throw new IllegalStateException("设置页面已关闭，预约已保留");
    return task.get(10, TimeUnit.SECONDS);
  }
  private static JSONObject commit(Activity activity, String token) throws Exception {
    JSONObject next = copy(config(activity));
    if (restore(next, token)) {
      Object vault = LegacyBackupMigration.field(activity, "vault");
      String scope = (String) LegacyBackupMigration.field(activity, "dataScope");
      LegacyBackupMigration.invoke(vault, "f", new Class<?>[]{String.class, String.class}, "config-" + scope, next.toString());
      java.lang.reflect.Field field = activity.getClass().getDeclaredField("config");
      field.setAccessible(true); field.set(activity, next);
    }
    return state(activity);
  }
  public static JSONObject clarity(Activity activity) throws Exception {
    return new JSONObject().put("name", "Shell-理清思维-本次.txt")
        .put("content", asset(activity, "builtin_prompt_clarity_once.txt"));
  }
}
