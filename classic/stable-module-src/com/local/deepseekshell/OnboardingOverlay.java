package com.local.deepseekshell;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.ValueCallback;
import android.widget.FrameLayout;
import android.widget.TextView;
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
    if (state != null && state.login != null) {
      state.login.close(true);
      return true;
    }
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
    View root = overlayRoot(overlay);
    return root != null && root.getParent() != null;
  }

  private static View overlayRoot(Object overlay) {
    try {
      Field field = overlay.getClass().getDeclaredField("root");
      field.setAccessible(true);
      return (View) field.get(overlay);
    } catch (Exception ignored) {
      return null;
    }
  }

  static void onDestroy(Activity activity) {
    State state;
    synchronized (INSTANCES) { state = INSTANCES.remove(activity); }
    if (state != null) {
      if (state.login != null) state.login.close(false);
      run(state.overlay, "destroy");
    }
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
    GeckoLogin login;
    State(Object overlay, OnboardingHostBackend backend) {
      this.overlay = overlay;
      this.backend = backend;
    }
  }

  static void openGeckoLogin(Activity activity) {
    State state = instance(activity);
    if (state == null || state.login != null) return;
    View root = overlayRoot(state.overlay);
    if (root == null || root.getParent() == null) return;
    try {
      activity.getClass().getMethod("enterOnboardingOfficialMode").invoke(activity);
      state.login = new GeckoLogin(activity, state, root);
      state.login.start();
    } catch (Exception error) {
      if (state.login != null) state.login.close(true);
      android.widget.Toast.makeText(activity, "无法打开 DeepSeek 登录页，请重试。", android.widget.Toast.LENGTH_SHORT).show();
      android.util.Log.e("ShellOnboarding", "无法打开 Gecko 登录页", error);
    }
  }

  private static final class GeckoLogin {
    private final Handler handler = new Handler(Looper.getMainLooper());
    private final Activity activity;
    private final State state;
    private final View root;
    private final TextView status;
    private final Method probe;
    private final Runnable check = this::check;

    GeckoLogin(Activity activity, State state, View root) throws NoSuchMethodException {
      this.activity = activity;
      this.state = state;
      this.root = root;
      this.probe = activity.getClass().getMethod("probeOnboardingGeckoLogin", ValueCallback.class);
      status = new TextView(activity);
      status.setText("登录后自动验证账号 · 点击返回设置");
      status.setTextColor(0xffffffff);
      status.setBackgroundColor(0xe8252933);
      status.setTextSize(13f);
      status.setGravity(Gravity.CENTER);
      status.setOnClickListener(view -> close(true));
    }

    void start() {
      FrameLayout content = activity.findViewById(android.R.id.content);
      int height = Math.round(activity.getResources().getDisplayMetrics().density * 40f);
      content.addView(status, new FrameLayout.LayoutParams(-1, height, Gravity.BOTTOM));
      status.setElevation(root.getElevation());
      root.setVisibility(View.GONE);
      handler.post(check);
    }

    private void check() {
      if (state.login != this || activity.isFinishing() || activity.isDestroyed()) return;
      if (!activity.hasWindowFocus()) {
        handler.postDelayed(check, 1500L);
        return;
      }
      try {
        probe.invoke(activity, (ValueCallback<String>) result -> handler.post(() -> onResult(result)));
      } catch (ReflectiveOperationException error) {
        close(true);
        android.util.Log.e("ShellOnboarding", "Gecko 登录验证不可用", error);
      }
    }

    private void onResult(String raw) {
      if (state.login != this || activity.isFinishing() || activity.isDestroyed()) return;
      if (raw != null && raw.startsWith("{") && activity.hasWindowFocus()) {
        try {
          JSONObject result = new JSONObject(raw);
          boolean authenticated = result.optBoolean("authenticated");
          OnboardingLoginEligibility.State eligibility = OnboardingLoginEligibility.evaluate(
              authenticated, authenticated, authenticated, authenticated,
              result.optBoolean("muted"), result.optString("notice"));
          if (eligibility == OnboardingLoginEligibility.State.MUTED) {
            status.setText("当前账号无法发言 · 请切换账号");
          } else if (eligibility == OnboardingLoginEligibility.State.READY) {
            if (state.backend.recordGeckoLogin(result.optString("username", "DeepSeek 用户"))) {
              close(true);
              return;
            }
            status.setText("暂时无法保存登录状态 · 正在重试");
          } else if ("unavailable".equals(result.optString("state"))) {
            status.setText("暂时无法验证账号 · 正在重试");
          } else {
            status.setText("登录后自动验证账号 · 点击返回设置");
          }
        } catch (org.json.JSONException ignored) { }
      }
      handler.postDelayed(check, 1500L);
    }

    void close(boolean restore) {
      if (state.login != this) return;
      state.login = null;
      handler.removeCallbacks(check);
      if (status.getParent() instanceof ViewGroup) ((ViewGroup) status.getParent()).removeView(status);
      if (restore) {
        root.setVisibility(View.VISIBLE);
        run(state.overlay, "refreshLoginState");
      }
    }
  }
}
