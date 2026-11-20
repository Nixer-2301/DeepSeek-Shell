package com.local.deepseekshell;

import android.app.Activity;
import android.graphics.Color;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.CookieManager;
import android.webkit.WebChromeClient;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import org.json.JSONObject;
import org.json.JSONTokener;

/** DeepSeek login page that completes only after a read-only account eligibility check. */
public final class OnboardingLoginActivity extends Activity {
  private static final long CHECK_INTERVAL_MS = 1500L;
  private static final String PREFS = "deepseek_web_session";
  private static final String LOGIN_STATE_SCRIPT =
      "(function(){const s=window.__shellLoginProbe||(window.__shellLoginProbe={busy:false,startedAt:0,last:{state:'waiting'}});"
      + "if(!s.busy&&Date.now()-s.startedAt>2000){s.busy=true;s.startedAt=Date.now();s.last={state:'checking'};"
      + "(async()=>{try{let raw=localStorage.getItem('userToken'),v=raw;try{v=raw?JSON.parse(raw):null}catch(_){};"
      + "let token=typeof v==='string'?v:(v&&(v.value||v.token||v.access_token))||'';"
      + "if(!token){s.last={state:'waiting',hasCredential:false};return;}"
      + "let auth=String(token).startsWith('Bearer ')?String(token):'Bearer '+String(token);"
      + "let r=await fetch('/api/v0/users/current',{method:'GET',credentials:'same-origin',cache:'no-store',headers:{authorization:auth}});"
      + "let rawBody=await r.text(),p=null;try{p=JSON.parse(rawBody)}catch(_){};let d=p&&p.data&&p.data.biz_data;"
      + "let u=d&&(d.user||d.account||(d.id||d.user_id?d:null));let id=u&&(u.id||u.user_id);"
      + "let chat=u&&u.chat||{},until=Number(chat.mute_until||u&&u.mute_until||0);if(until&&until<1000000000000)until*=1000;"
      + "function restricted(x){if(!x||typeof x!=='object')return false;for(const [k,v] of Object.entries(x)){"
      + "if(['is_muted','is_banned','is_suspended','is_disabled'].includes(k)&&v===true)return true;"
      + "if(['can_send_message','can_send','can_chat','can_speak'].includes(k)&&v===false)return true;"
      + "if(k==='status'&&typeof v==='string'&&/(muted|banned|suspend|禁言|封禁|限制发言)/i.test(v))return true;"
      + "if(v&&typeof v==='object'&&restricted(v))return true;}return false;}"
      + "let muted=restricted(u)||chat.is_muted===true||until>Date.now();"
      + "let alerts=Array.from(document.querySelectorAll('[role=alert],[role=status],[aria-live=assertive],[role=dialog],[class*=toast],[class*=notice],[class*=ban],[class*=mute]'))"
      + ".filter(e=>e.getClientRects().length).map(e=>e.innerText||e.textContent||'').join(' ');"
      + "let username='';function name(x){if(!x||typeof x!=='object')return '';for(const k of ['display_name','nickname','username','email','name'])if(typeof x[k]==='string'&&x[k].trim())return x[k].trim();for(const y of Object.values(x)){let z=name(y);if(z)return z;}return '';}"
      + "let info=null;try{info=JSON.parse(localStorage.getItem('__appKit_userInfo')||'null')}catch(_){};"
      + "username=name(u)||name(info)||'DeepSeek 用户';"
      + "let notice=[p&&p.msg,p&&p.data&&p.data.biz_msg,alerts].filter(Boolean).join(' ').slice(0,4000);"
      + "s.last={state:'checked',hasCredential:true,requestSucceeded:!!r.ok&&!!p&&p.code===0&&p.data&&p.data.biz_code===0,"
      + "accountIdentified:!!id,muted:muted,username:username,notice:notice};"
      + "}catch(e){s.last={state:'network_error',hasCredential:!!localStorage.getItem('userToken')};}finally{s.busy=false;}})();}"
      + "return JSON.stringify(s.last);})()";

  private final Handler handler = new Handler(Looper.getMainLooper());
  private WebView web;
  private ProgressBar progress;
  private TextView status;
  private boolean finishingFromValidation;
  private final Runnable loginCheck = () -> {
    if (web == null || isFinishing() || isDestroyed() || finishingFromValidation) return;
    web.evaluateJavascript(LOGIN_STATE_SCRIPT, this::handleProbeResult);
  };

  @Override public void onCreate(Bundle state) {
    super.onCreate(state);
    getWindow().setStatusBarColor(Color.WHITE);
    getWindow().setNavigationBarColor(Color.WHITE);
    getWindow().getDecorView().setSystemUiVisibility(
        View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR | View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR);

    LinearLayout column = new LinearLayout(this);
    column.setOrientation(LinearLayout.VERTICAL);
    column.setBackgroundColor(Color.WHITE);

    FrameLayout header = new FrameLayout(this);
    TextView back = new TextView(this);
    back.setText("‹");
    back.setTextSize(32f);
    back.setTextColor(Color.rgb(25, 28, 36));
    back.setGravity(Gravity.CENTER);
    back.setContentDescription("返回");
    back.setOnClickListener(v -> finish());
    header.addView(back, new FrameLayout.LayoutParams(dp(56), dp(56), Gravity.START | Gravity.CENTER_VERTICAL));
    TextView title = new TextView(this);
    title.setText("DeepSeek 账号登录");
    title.setTextSize(17f);
    title.setTextColor(Color.rgb(25, 28, 36));
    title.setGravity(Gravity.CENTER);
    header.addView(title, new FrameLayout.LayoutParams(-1, dp(56)));
    column.addView(header, new LinearLayout.LayoutParams(-1, dp(56)));

    FrameLayout content = new FrameLayout(this);
    web = new WebView(this);
    web.getSettings().setJavaScriptEnabled(true);
    web.getSettings().setDomStorageEnabled(true);
    web.setWebViewClient(new WebViewClient() {
      @Override public void onPageFinished(WebView view, String url) {
        handler.removeCallbacks(loginCheck);
        handler.postDelayed(loginCheck, 800L);
      }
    });
    web.setWebChromeClient(new WebChromeClient() {
      @Override public void onProgressChanged(WebView view, int value) {
        progress.setVisibility(value >= 100 ? View.GONE : View.VISIBLE);
      }
    });
    CookieManager.getInstance().setAcceptCookie(true);
    content.addView(web, new FrameLayout.LayoutParams(-1, -1));
    progress = new ProgressBar(this);
    progress.setIndeterminate(true);
    content.addView(progress, new FrameLayout.LayoutParams(dp(40), dp(40), Gravity.CENTER));
    column.addView(content, new LinearLayout.LayoutParams(-1, 0, 1f));

    status = new TextView(this);
    status.setText("登录后将自动验证会话与发言状态；不会发送测试消息。");
    status.setTextSize(14f);
    status.setTextColor(Color.rgb(98, 105, 119));
    status.setGravity(Gravity.CENTER);
    status.setPadding(dp(20), dp(12), dp(20), dp(16));
    column.addView(status, new LinearLayout.LayoutParams(-1, dp(64)));

    setContentView(column);
    column.setOnApplyWindowInsetsListener((view, insets) -> {
      view.setPadding(0, insets.getSystemWindowInsetTop(), 0, insets.getSystemWindowInsetBottom());
      return insets;
    });
    column.requestApplyInsets();
    web.loadUrl("https://chat.deepseek.com");
  }

  private void handleProbeResult(String encoded) {
    if (isFinishing() || isDestroyed() || finishingFromValidation || encoded == null) return;
    try {
      Object decoded = new JSONTokener(encoded).nextValue();
      if (!(decoded instanceof String)) return;
      JSONObject result = new JSONObject((String) decoded);
      boolean hasCredential = result.optBoolean("hasCredential", false);
      String cookies = CookieManager.getInstance().getCookie("https://chat.deepseek.com");
      boolean hasUsableCookie = cookies != null && !cookies.trim().isEmpty();
      String notice = result.optString("notice", "");
      OnboardingLoginEligibility.State decision = OnboardingLoginEligibility.evaluate(
          hasCredential, hasUsableCookie, result.optBoolean("requestSucceeded", false),
          result.optBoolean("accountIdentified", false), result.optBoolean("muted", false), notice);
      if (decision == OnboardingLoginEligibility.State.READY) {
        finishingFromValidation = true;
        getSharedPreferences(PREFS, MODE_PRIVATE).edit()
            .putBoolean("official_confirmed", true)
            .putBoolean("validated_in_gecko", false)
            .putString("username", result.optString("username", "DeepSeek 用户"))
            .putLong("validated_at", System.currentTimeMillis())
            .commit();
        CookieManager.getInstance().flush();
        setResult(RESULT_OK);
        finish();
        return;
      }
      if (decision == OnboardingLoginEligibility.State.MUTED) {
        status.setText("当前 DeepSeek 账号无法发言，请切换可用账号；不会发送测试消息。");
        status.setTextColor(Color.rgb(190, 56, 56));
      } else if ("checking".equals(result.optString("state"))) {
        status.setText("正在确认会话和账号发言状态…");
        status.setTextColor(Color.rgb(98, 105, 119));
      } else if ("network_error".equals(result.optString("state"))) {
        status.setText("暂时无法验证账号状态；联网后会自动重试，不会发送消息。");
        status.setTextColor(Color.rgb(150, 102, 35));
      } else if (hasCredential) {
        status.setText(hasUsableCookie
            ? "正在确认会话和账号发言状态…"
            : "尚未检测到可用登录 Cookie，请完成登录后等待自动验证。");
        status.setTextColor(Color.rgb(98, 105, 119));
      } else {
        status.setText("请在页面内登录 DeepSeek；验证通过后会自动返回。");
        status.setTextColor(Color.rgb(98, 105, 119));
      }
    } catch (Exception ignored) { }
    if (!isFinishing() && !isDestroyed()) handler.postDelayed(loginCheck, CHECK_INTERVAL_MS);
  }

  @Override public void onBackPressed() {
    if (web != null && web.canGoBack()) web.goBack();
    else finish();
  }

  @Override protected void onDestroy() {
    handler.removeCallbacksAndMessages(null);
    if (web != null) {
      ViewGroup parent = (ViewGroup) web.getParent();
      if (parent != null) parent.removeView(web);
      web.destroy();
      web = null;
    }
    super.onDestroy();
  }

  private int dp(int value) {
    return Math.round(value * getResources().getDisplayMetrics().density);
  }
}
