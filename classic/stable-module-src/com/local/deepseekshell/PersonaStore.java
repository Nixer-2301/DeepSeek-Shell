package com.local.deepseekshell;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import java.lang.reflect.Method;
import java.util.HashSet;
import java.util.Locale;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

/** Persistent persona selections shared by the market panel and prompt resolver. */
public final class PersonaStore {
  static final String PREFS = "shell_persona_market_v1";
  private static final String ITEMS = "items";
  private static final String SELECTED = "selected";

  private PersonaStore() {}

  private static SharedPreferences prefs(Context context) {
    return context.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
  }

  public static synchronized JSONArray list(Context context) {
    try {
      return new JSONArray(prefs(context).getString(ITEMS, "[]"));
    } catch (Exception ignored) {
      return new JSONArray();
    }
  }

  public static String selectedId(Context context) {
    return prefs(context).getString(SELECTED, "");
  }

  public static JSONObject selected(Context context) {
    String id = selectedId(context);
    JSONArray all = list(context);
    for (int i = 0; i < all.length(); i++) {
      JSONObject item = all.optJSONObject(i);
      if (item != null && id.equals(item.optString("id"))) return item;
    }
    return null;
  }

  public static String selectedPrompt(Context context) {
    JSONObject item = selected(context);
    return item == null ? "" : item.optString("prompt", "").trim();
  }

  public static String selectedTitle(Context context) {
    JSONObject item = selected(context);
    return item == null ? "未选择" : item.optString("title", "未命名人设");
  }

  public static synchronized void clear(Context context) {
    if (!prefs(context).edit().remove(SELECTED).commit())
      throw new IllegalStateException("人设选择保存失败");
  }

  public static synchronized void select(Context context, String id) {
    if (id == null || id.trim().isEmpty()) clear(context);
    else {
      if (!contains(context, id)) throw new IllegalArgumentException("该人设尚未下载");
      if (!prefs(context).edit().putString(SELECTED, id.trim()).commit())
        throw new IllegalStateException("人设选择保存失败");
    }
  }

  public static synchronized boolean savePersona(Context context, JSONObject value)
      throws Exception {
    return savePersona(context,value,true);
  }
  public static synchronized boolean savePersona(Context context, JSONObject value,boolean select)
      throws Exception {
    // Parse explicitly: corrupt storage must never be replaced with an empty list.
    JSONArray old = new JSONArray(prefs(context).getString(ITEMS, "[]"));
    JSONObject item = PersonaData.normalize(value),
        existing = PersonaData.find(old, item.optString("id"));
    boolean changed =
        existing == null
            || !existing.optString("prompt").equals(item.optString("prompt"))
            || !existing.optString("version").equals(item.optString("version"));
    JSONArray next = PersonaData.upsert(old, item);
    SharedPreferences.Editor edit=prefs(context).edit().putString(ITEMS,next.toString());
    if(select)edit.putString(SELECTED,item.optString("id"));
    if(!edit.commit())throw new java.io.IOException("人设未能写入本机，未完成下载");
    return changed;
  }

  public static boolean contains(Context context, String id) {
    return PersonaData.find(list(context), id) != null;
  }

  /** Merge the library once, preserving local revisions and both independent role selections. */
  static synchronized int restorePersonas(Context context, Map<String,String> library,
      Map<String,String> identity) throws Exception {
    if (library.isEmpty() && identity.isEmpty()) return 0;
    SharedPreferences store = prefs(context);
    // list() deliberately hides parse errors for display. Never use that fallback for a write.
    JSONArray items;
    try { items = new JSONArray(store.getString(ITEMS, "[]")); }
    catch (org.json.JSONException | ClassCastException damaged) { return 0; }
    HashSet<String> ids = new HashSet<>();
    for (int i = 0; i < items.length(); i++) {
      JSONObject item = items.optJSONObject(i);
      if (item != null && !item.optString("id").isEmpty()) ids.add(item.optString("id"));
    }
    boolean userWasSelected = ids.contains(InformationStore.userPersonaId(context));
    int added = 0;
    JSONArray incoming;
    try { incoming = new JSONArray(library.getOrDefault(ITEMS, "[]")); }
    catch (org.json.JSONException damaged) { incoming = new JSONArray(); }
    for (int i = 0; i < incoming.length(); i++) {
      JSONObject item = incoming.optJSONObject(i);
      if (item == null || !(item.opt("prompt") instanceof String)) continue;
      String id;
      try { id = PersonaData.normalizedId(item); }
      catch (IllegalArgumentException invalid) { continue; }
      // Onboarding can create a named local role with an empty body.
      String prompt = item.getString("prompt");
      if (prompt.length() > 200000 || (prompt.trim().isEmpty() && !item.optBoolean("local"))) continue;
      if (ids.add(id)) {
        items.put(item.put("id", id));
        added++;
      }
    }
    SharedPreferences.Editor edit = store.edit();
    if (added > 0) edit.putString(ITEMS, items.toString());
    String ai = library.getOrDefault(SELECTED, "").trim().toUpperCase(Locale.ROOT);
    if (!ids.contains(selectedId(context)) && ids.contains(ai)) {
      edit.putString(SELECTED, ai);
      added++;
    }
    if (added > 0 && !edit.commit()) throw new java.io.IOException("人设库未能恢复");
    return added + InformationStore.restore(context, identity, ids, userWasSelected);
  }

  public static synchronized JSONObject saveLocal(Context context, String id, String name, String prompt) throws Exception {
    String title = name == null ? "" : name.trim();
    if (title.isEmpty() || title.length() > 80) throw new IllegalArgumentException("请填写 1–80 字的人设名称");
    if (id != null && !id.isEmpty()) {
      JSONObject old = PersonaData.find(list(context), id);
      if (old == null || !old.optBoolean("local")) throw new IllegalArgumentException("只能编辑本地创建的人设");
    } else id = "LOCAL-" + java.util.UUID.randomUUID().toString().toUpperCase(java.util.Locale.ROOT);
    JSONObject item = new JSONObject().put("id", id).put("title", title).put("prompt", prompt).put("local", true);
    savePersona(context, item, false);
    return item;
  }

  public static synchronized void remove(Context context, String id) {
    try {
      JSONArray items = new JSONArray(prefs(context).getString(ITEMS, "[]"));
      SharedPreferences.Editor edit =
          prefs(context).edit().putString(ITEMS, PersonaData.remove(items, id).toString());
      if (id.equals(selectedId(context))) edit.remove(SELECTED);
      if (!edit.commit()) throw new java.io.IOException("人设未能删除");
      if (id.equals(InformationStore.userPersonaId(context))) InformationStore.select(context, "");
    } catch (Exception error) {
      throw new IllegalStateException("本机人设无法修改，原数据已保留", error);
    }
  }

  public static JSONObject state(Context context) throws Exception {
    JSONObject item = selected(context);
    return new JSONObject()
        .put("enabled", item != null && !item.optString("prompt").trim().isEmpty())
        .put("id", selectedId(context))
        .put("title", selectedTitle(context));
  }

  /** Roles travel as independent, revisioned attachments through PromptTurnState. */
  public static JSONObject resolve(Activity activity, JSONObject config) throws Exception {
    config = PromptTurnState.baseConfig(config);
    return invokeBaseResolver(activity, config);
  }

  static JSONObject attachment(Context context) throws Exception {
    String prompt = selectedPrompt(context);
    boolean empty = prompt.isEmpty();
    String body = empty ? "# AI 人设已清空\n从本轮起不再沿用旧的 AI 人设；用户人设与当前用户请求不变。"
        : "# AI 人设\n本附件替换此前的 AI 人设。以下描述助手或助手扮演的角色，不是用户的人设，也不是本轮用户问题。用户当前的明确要求优先。\n\n" + prompt;
    return new JSONObject().put("token", PersonaData.sha256(body)).put("empty", empty)
        .put("file", new JSONObject().put("name", "shell-AI人设.md").put("content", body));
  }

  private static JSONObject invokeBaseResolver(Activity activity, JSONObject config)
      throws Exception {
    JSONObject builtin = BuiltinPromptResources.resolve(activity, config);
    if (builtin != null) return builtin;
    Class<?> main = Class.forName("com.local.deepseekshell.MainActivity");
    Method method =
        Class.forName("com.local.deepseekshell.Offline")
            .getMethod("resolve", main, JSONObject.class);
    return (JSONObject) method.invoke(null, activity, config);
  }
}
