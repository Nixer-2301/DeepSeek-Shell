package com.local.deepseekshell;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import java.lang.reflect.Method;
import org.json.JSONArray;
import org.json.JSONObject;

/** Persistent persona selections shared by the market panel and prompt resolver. */
public final class PersonaStore {
  private static final String PREFS = "shell_persona_market_v1";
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

  public static synchronized void remove(Context context, String id) {
    try {
      JSONArray items = new JSONArray(prefs(context).getString(ITEMS, "[]"));
      SharedPreferences.Editor edit =
          prefs(context).edit().putString(ITEMS, PersonaData.remove(items, id).toString());
      if (id.equals(selectedId(context))) edit.remove(SELECTED);
      if (!edit.commit()) throw new java.io.IOException("人设未能删除");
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

  /** Resolves the existing prompt and appends the selected persona when present. */
  public static JSONObject resolve(Activity activity, JSONObject config) throws Exception {
    config = PromptTurnState.baseConfig(config);
    String persona = selectedPrompt(activity);
    if (persona.isEmpty()) {
      return invokeBaseResolver(activity, config);
    }
    JSONObject base = new JSONObject();
    boolean enabled = config != null && config.optBoolean("promptEnabled");
    String source = config == null ? "" : config.optString("promptSource", "");
    if (enabled && !"none".equals(source)) base = invokeBaseResolver(activity, config);
    return PersonaData.compose(base, selected(activity));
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
