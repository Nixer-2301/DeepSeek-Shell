package com.local.deepseekshell;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import org.json.JSONArray;
import org.json.JSONObject;

/** Bridges the onboarding library to Shell without compile-time Kotlin dependencies. */
final class OnboardingHostBackend implements InvocationHandler {
  private static final ExecutorService IO = Executors.newSingleThreadExecutor(r -> {
    Thread thread = new Thread(r, "shell-onboarding");
    thread.setDaemon(true);
    return thread;
  });
  private static final String PERSONA_MAP = "shell_onboarding_persona_map";
  private static final String SESSION = "deepseek_web_session";
  private static final String MARKET_REQUEST = "onboarding_market_login";

  private final Activity activity;
  private volatile Object pendingMarketContinuation;

  OnboardingHostBackend(Activity activity) { this.activity = activity; }

  @Override public Object invoke(Object proxy, Method method, Object[] args) throws Throwable {
    String name = method.getName();
    if (name.equals("toString")) return "ShellOnboardingBackend";
    if (name.equals("hashCode")) return System.identityHashCode(proxy);
    if (name.equals("equals")) return proxy == args[0];
    if (name.equals("openLogin")) {
      if (!activity.isFinishing() && !activity.isDestroyed()) {
        if (usesGecko()) {
          OnboardingOverlay.openGeckoLogin(activity);
          return null;
        }
        activity.getSharedPreferences(SESSION, Context.MODE_PRIVATE).edit()
            .remove("official_confirmed").remove("validated_at").remove("username").commit();
        activity.startActivity(new Intent(activity, OnboardingLoginActivity.class));
      }
      return null;
    }
    if (name.equals("currentWebLogin")) {
      android.content.SharedPreferences prefs = activity.getSharedPreferences(SESSION, Context.MODE_PRIVATE);
      if (!hasValidatedLogin(prefs)) return null;
      return construct("temp.shell.nixer.WebLogin", new Class<?>[] {String.class},
          prefs.getString("username", "DeepSeek 用户"));
    }
    if (name.equals("fetchModels")) {
      Object continuation = last(args);
      String baseUrl = (String) args[0];
      String apiKey = (String) args[1];
      return async(continuation, () -> {
        List<String> ids = ApiModelSelector.fetch(baseUrl, apiKey,
            config().optString("apiRequestMode", "chat_completions"));
        List<Object> models = new ArrayList<>(ids.size());
        for (String id : ids)
          models.add(construct("temp.shell.nixer.ModelInfo",
              new Class<?>[] {String.class, String.class}, id, null));
        return models;
      });
    }
    if (name.equals("saveApiConfig")) {
      saveApiConfig((String) args[0], (String) args[1], (String) args[2]);
      return kotlinUnit();
    }
    if (name.equals("savePersona")) {
      savePersona(args[0]);
      return kotlinUnit();
    }
    if (name.equals("removePersona")) {
      removePersona(args[0]);
      return kotlinUnit();
    }
    if (name.equals("loginMarket")) {
      if (activity.isFinishing() || activity.isDestroyed())
        throw new IllegalStateException("当前页面已关闭");
      pendingMarketContinuation = last(args);
      Intent intent = new Intent(activity, PersonaMarketActivity.class);
      intent.putExtra(MARKET_REQUEST, true);
      activity.startActivity(intent);
      return suspended();
    }
    throw new UnsupportedOperationException("未知初始化接口：" + name);
  }

  void completeMarketLogin() {
    Object continuation = pendingMarketContinuation;
    if (continuation == null || activity.isFinishing() || activity.isDestroyed()) return;
    pendingMarketContinuation = null;
    IO.execute(() -> {
      try {
        JSONObject account = new MarketApi(new MarketSession(activity), null)
            .get(MarketApi.ROOT + "/auth/me");
        String username = account.optString("display_name",
            account.optString("email", "")).trim();
        resume(continuation, username.isEmpty() ? "市场账号已登录" : username);
      } catch (Throwable error) {
        fail(continuation, new IllegalStateException("人设市场尚未登录，请完成登录后重试"));
      }
    });
  }

  boolean isWebLoggedIn() {
    android.content.SharedPreferences prefs = activity.getSharedPreferences(SESSION, Context.MODE_PRIVATE);
    if (hasValidatedLogin(prefs)) return true;
    try {
      java.lang.reflect.Field field = activity.getClass().getDeclaredField("vault");
      field.setAccessible(true);
      Object vault = field.get(activity);
      if (vault == null) return false;
      String raw = (String) vault.getClass().getMethod("d", String.class).invoke(vault, "account-session");
      if (raw == null || raw.trim().isEmpty()) return false;
      JSONObject session = new JSONObject(raw).optJSONObject("session");
      return session != null && (!session.optString("access_token").trim().isEmpty()
          || !session.optString("refresh_token").trim().isEmpty());
    } catch (Exception ignored) {
      return false;
    }
  }

  private boolean usesGecko() {
    try { return Boolean.TRUE.equals(activity.getClass().getMethod("i4").invoke(activity)); }
    catch (ReflectiveOperationException e) { throw new IllegalStateException(e); }
  }

  private boolean hasValidatedLogin(android.content.SharedPreferences prefs) {
    return prefs.getBoolean("official_confirmed", false) && prefs.getLong("validated_at", 0L) > 0
        && prefs.getBoolean("validated_in_gecko", false) == usesGecko();
  }

  boolean recordGeckoLogin(String username) {
    return activity.getSharedPreferences(SESSION, Context.MODE_PRIVATE).edit()
        .putBoolean("official_confirmed", true).putBoolean("validated_in_gecko", true)
        .putLong("validated_at", System.currentTimeMillis()).putString("username", username).commit();
  }

  private void saveApiConfig(String baseUrl, String apiKey, String modelId) throws Exception {
    JSONObject next = new JSONObject(config().toString());
    next.put("endpoint", baseUrl.trim()).put("key", apiKey).put("model", modelId);
    if (next.optString("apiRequestMode").isEmpty())
      next.put("apiRequestMode", "chat_completions");
    activity.getClass().getMethod("v4", JSONObject.class).invoke(activity, next);
  }

  private void savePersona(Object persona) throws Exception {
    long id = (Long) call(persona, "getId");
    String name = (String) call(persona, "getName");
    String prompt = (String) call(persona, "getPrompt");
    JSONObject saved = prompt.trim().isEmpty()
        ? saveEmptyPersona(id, name)
        : PersonaStore.saveLocal(activity, null, name, prompt);
    activity.getSharedPreferences(PERSONA_MAP, Context.MODE_PRIVATE).edit()
        .putString(Long.toString(id), saved.optString("id")).commit();
  }

  private void removePersona(Object persona) throws Exception {
    long id = (Long) call(persona, "getId");
    String key = Long.toString(id);
    String personaId = activity.getSharedPreferences(PERSONA_MAP, Context.MODE_PRIVATE)
        .getString(key, "");
    if (personaId.isEmpty()) return;
    PersonaStore.remove(activity, personaId);
    activity.getSharedPreferences(PERSONA_MAP, Context.MODE_PRIVATE).edit().remove(key).commit();
  }

  private JSONObject saveEmptyPersona(long id, String name) throws Exception {
    String sourceId = "shell-onboarding-persona:" + id;
    String uuid = UUID.nameUUIDFromBytes(sourceId.getBytes(java.nio.charset.StandardCharsets.UTF_8))
        .toString().toUpperCase(java.util.Locale.ROOT);
    String personaId = "LOCAL-" + uuid;
    JSONObject item = new JSONObject().put("id", personaId).put("title", name)
        .put("prompt", "").put("local", true).put("tags", new JSONArray())
        .put("savedAt", System.currentTimeMillis());
    android.content.SharedPreferences prefs =
        activity.getSharedPreferences("shell_persona_market_v1", Context.MODE_PRIVATE);
    JSONArray old = new JSONArray(prefs.getString("items", "[]"));
    JSONArray next = new JSONArray();
    boolean replaced = false;
    for (int i = 0; i < old.length(); i++) {
      JSONObject current = old.optJSONObject(i);
      if (current != null && personaId.equals(current.optString("id"))) {
        if (!replaced) next.put(item);
        replaced = true;
      } else next.put(old.opt(i));
    }
    if (!replaced) next.put(item);
    if (!prefs.edit().putString("items", next.toString()).commit())
      throw new IllegalStateException("本地人设未能保存");
    return item;
  }

  private JSONObject config() {
    try {
      java.lang.reflect.Field field = activity.getClass().getDeclaredField("config");
      field.setAccessible(true);
      Object value = field.get(activity);
      return value instanceof JSONObject ? (JSONObject) value : new JSONObject();
    } catch (Exception ignored) {
      return new JSONObject();
    }
  }

  private static <T> Object async(Object continuation, Callable<T> task) {
    IO.execute(() -> {
      try { resume(continuation, task.call()); }
      catch (Throwable error) { fail(continuation, error); }
    });
    return suspended();
  }

  private static Object last(Object[] values) { return values[values.length - 1]; }

  private static Object call(Object target, String name) throws Exception {
    return target.getClass().getMethod(name).invoke(target);
  }

  private static Object construct(String name, Class<?>[] signature, Object... args) throws Exception {
    return Class.forName(name).getConstructor(signature).newInstance(args);
  }

  private static Object kotlinUnit() throws Exception {
    return Class.forName("kotlin.Unit").getField("INSTANCE").get(null);
  }

  private static Object suspended() {
    try {
      return Class.forName("kotlin.coroutines.intrinsics.IntrinsicsKt")
          .getMethod("getCOROUTINE_SUSPENDED").invoke(null);
    } catch (Exception error) {
      throw new IllegalStateException("初始化协程运行时未加载", error);
    }
  }

  private static void resume(Object continuation, Object value) {
    try {
      for (Method method : continuation.getClass().getMethods()) {
        if (method.getName().equals("resumeWith") && method.getParameterCount() == 1) {
          method.invoke(continuation, value);
          return;
        }
      }
      throw new NoSuchMethodException("Continuation.resumeWith");
    } catch (Exception error) {
      throw new IllegalStateException("初始化流程恢复失败", error);
    }
  }

  private static void fail(Object continuation, Throwable error) {
    try {
      Object failure = Class.forName("kotlin.ResultKt")
          .getMethod("createFailure", Throwable.class).invoke(null, error);
      resume(continuation, failure);
    } catch (Exception wrapped) {
      throw new IllegalStateException("初始化请求失败", error);
    }
  }
}
