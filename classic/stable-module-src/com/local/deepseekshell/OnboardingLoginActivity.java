package com.local.deepseekshell;

import android.app.Activity;
import android.graphics.Color;
import android.os.Bundle;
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

/** In-app DeepSeek login surface. Login state is confirmed explicitly, without reading credentials. */
public final class OnboardingLoginActivity extends Activity {
  private WebView web;
  private ProgressBar progress;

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
    web.setWebViewClient(new WebViewClient());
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

    TextView confirm = new TextView(this);
    confirm.setText("我已登录，返回初始化");
    confirm.setTextSize(15f);
    confirm.setTextColor(Color.WHITE);
    confirm.setGravity(Gravity.CENTER);
    confirm.setBackground(MarketUi.shape(this, 0xff416fe5, 16));
    confirm.setOnClickListener(v -> {
      getSharedPreferences("deepseek_web_session", MODE_PRIVATE).edit()
          .putBoolean("official_confirmed", true)
          .apply();
      CookieManager.getInstance().flush();
      setResult(RESULT_OK);
      finish();
    });
    LinearLayout.LayoutParams confirmParams = new LinearLayout.LayoutParams(-1, dp(52));
    confirmParams.setMargins(dp(20), dp(12), dp(20), dp(16));
    column.addView(confirm, confirmParams);

    setContentView(column);
    column.setOnApplyWindowInsetsListener((view, insets) -> {
      view.setPadding(0, insets.getSystemWindowInsetTop(), 0, insets.getSystemWindowInsetBottom());
      return insets;
    });
    column.requestApplyInsets();
    web.loadUrl("https://chat.deepseek.com");
  }

  @Override public void onBackPressed() {
    if (web != null && web.canGoBack()) web.goBack();
    else finish();
  }

  @Override protected void onDestroy() {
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
