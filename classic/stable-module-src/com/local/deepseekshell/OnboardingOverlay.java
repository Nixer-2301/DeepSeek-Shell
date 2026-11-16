package com.local.deepseekshell;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.view.View;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.Map;
import java.util.WeakHashMap;
import org.json.JSONObject;

/** Host bridge for the reusable first-run flow. */
final class OnboardingOverlay {
  private static final Map<Activity, State> INSTANCES = new WeakHashMap<>();

  private OnboardingOverlay() {}

  static void maybeShow(Activity activity) {
    if (activity == null || activity.isFinishing() || activity.isDestroyed()) return;
    synchronized (INSTANCES) {
      if (INSTANCES.containsKey(activity)) return;
    }
    migrateState(activity);
    OnboardingHostBackend backend = new OnboardingHostBackend(activity);
    JSONObject config = config(activity);
    boolean hasApiKey = !config.optString("key", "").trim().isEmpty();
    boolean hasOfficialSession = backend.isWebLoggedIn();
    boolean hasLegacyBackup = LegacyBackupMigration.hasLegacyBackup(activity);
    boolean showOnboarding = OnboardingStartPolicy.shouldShow(hasOfficialSession, hasApiKey, hasLegacyBackup);
    prepareOnboardingState(activity, showOnboarding);
    try {
      OnboardingResourceIds.initialize(activity);
      ClassLoader loader = activity.getClassLoader();
      Class<?> backendType = Class.forName("temp.shell.nixer.OnboardingBackend", true, loader);
      Class<?> overlayType = Class.forName("temp.shell.nixer.OnboardingOverlay", true, loader);
      Class<?> listenerType = Class.forName("temp.shell.nixer.OnboardingOverlay$Listener", true, loader);
      Object backendProxy = Proxy.newProxyInstance(loader, new Class<?>[] {backendType}, backend);
      Object listener = Proxy.newProxyInstance(loader, new Class<?>[] {listenerType},
          (proxy, method, args) -> {
            if (method.getName().equals("onSkipped") || method.getName().equals("onFinished"))
              preferConfiguredMode(activity, backend);
            return null;
          });
      Object overlay = overlayType.getConstructor(Activity.class, backendType, listenerType)
          .newInstance(activity, backendProxy, listener);
      State state = new State(overlay, backend);
      synchronized (INSTANCES) { INSTANCES.put(activity, state); }
      boolean pending = (Boolean) invoke(overlay, "isPending");
      if (pending) activity.getWindow().getDecorView().post(() -> {
        if (!activity.isFinishing() && !activity.isDestroyed()) {
          run(overlay, "show");
        }
      });
    } catch (Throwable error) {
      android.util.Log.e("ShellOnboarding", "初始化界面加载失败", error);
    }
  }

  static boolean handleBack(Activity activity) {
    State state = instance(activity);
    return state != null && Boolean.TRUE.equals(invoke(state.overlay, "handleBack"));
  }

  static void onResume(Activity activity) {
    State state = instance(activity);
    if (state == null) return;
    if (Boolean.TRUE.equals(invoke(state.overlay, "isPending")) && !isAttached(state.overlay)) {
      run(state.overlay, "hide");
      activity.getWindow().getDecorView().post(() -> {
        if (!activity.isFinishing() && !activity.isDestroyed()) run(state.overlay, "show");
      });
    }
    state.backend.completeMarketLogin();
    run(state.overlay, "refreshLoginState");
  }

  private static boolean isAttached(Object overlay) {
    try {
      Field field = overlay.getClass().getDeclaredField("root");
      field.setAccessible(true);
      Object root = field.get(overlay);
      return root instanceof View && ((View) root).getParent() != null;
    } catch (Exception ignored) {
      return false;
    }
  }

  static void onDestroy(Activity activity) {
    State state;
    synchronized (INSTANCES) { state = INSTANCES.remove(activity); }
    if (state != null) run(state.overlay, "destroy");
  }

  private static State instance(Activity activity) {
    synchronized (INSTANCES) { return INSTANCES.get(activity); }
  }

  private static Object invoke(Object target, String name) {
    try { return target.getClass().getMethod(name).invoke(target); }
    catch (Exception error) { throw new IllegalStateException(error); }
  }

  private static void run(Object target, String name) {
    try { target.getClass().getMethod(name).invoke(target); }
    catch (Exception error) { android.util.Log.e("ShellOnboarding", "初始化流程调用失败", error); }
  }

  private static void migrateState(Activity activity) {
    SharedPreferences legacy = activity.getSharedPreferences("shell_onboarding", Context.MODE_PRIVATE);
    SharedPreferences library = activity.getSharedPreferences("temp_shell_onboarding", Context.MODE_PRIVATE);
    if (library.contains("done")) return;

    JSONObject config = config(activity);
    SharedPreferences.Editor edit = library.edit().putInt("schema", 4);
    String endpoint = config.optString("endpoint", "").trim();
    String model = config.optString("model", "").trim();
    if (!endpoint.isEmpty()) edit.putString("base_url", endpoint);
    if (!endpoint.isEmpty() && !model.isEmpty() && !config.optString("key", "").trim().isEmpty())
      edit.putString("model", model);
    else edit.remove("model");
    if (legacy.getBoolean("completed", false)) edit.putBoolean("done", true);
    edit.apply();
  }

  private static void prepareOnboardingState(Activity activity, boolean show) {
    SharedPreferences library = activity.getSharedPreferences("temp_shell_onboarding", Context.MODE_PRIVATE);
    SharedPreferences.Editor edit = library.edit().putInt("schema", 4);
    if (show) {
      edit.putBoolean("done", false).putString("step", "SPLASH").putBoolean("web", false)
          .remove("web_username").remove("model");
    } else {
      edit.putBoolean("done", true);
    }
    edit.commit();
  }

  private static JSONObject config(Activity activity) {
    try {
      Field field = activity.getClass().getDeclaredField("config");
      field.setAccessible(true);
      Object value = field.get(activity);
      if (value instanceof JSONObject) return (JSONObject) value;
    } catch (Exception ignored) { }
    return new JSONObject();
  }

  private static void preferConfiguredMode(Activity activity, OnboardingHostBackend backend) {
    if (activity.isFinishing() || activity.isDestroyed() || backend.isWebLoggedIn()) return;
    JSONObject config = config(activity);
    if (config.optString("endpoint").trim().isEmpty()
        || config.optString("key").trim().isEmpty()
        || config.optString("model").trim().isEmpty()) return;
    activity.runOnUiThread(() -> {
      try {
        Method switchMode = activity.getClass().getMethod("k4", boolean.class);
        switchMode.invoke(activity, true);
      } catch (Exception ignored) { }
    });
  }

  private static final class State {
    final Object overlay;
    final OnboardingHostBackend backend;
    State(Object overlay, OnboardingHostBackend backend) {
      this.overlay = overlay;
      this.backend = backend;
    }
  }
}
