package com.local.deepseekshell;

import android.app.Activity;
import android.app.AlertDialog;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.webkit.ValueCallback;
import android.webkit.WebView;
import android.widget.Button;
import android.widget.TextView;
import java.lang.ref.WeakReference;
import org.json.JSONException;
import org.json.JSONObject;

/** Bound to one API settings dialog. Only the attached view owns the controller. */
public abstract class ContextCompressionButton implements View.OnClickListener, View.OnAttachStateChangeListener {
    private static final int THRESHOLD = 200_000;
    private static final long MAX_SAFE_INTEGER = 9_007_199_254_740_991L;
    private static final String SHORT = "当前上下文不足20万，不能进行压缩";
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private final boolean apiMode;
    private Button button;
    private TextView status;
    private Reply pending;
    private AlertDialog warning;
    private String state;
    private long tokens = -1;

    protected ContextCompressionButton(boolean apiMode) { this.apiMode = apiMode; }

    protected abstract void request(boolean arm, ValueCallback<String> reply);

    // As in gecko-extension/page.js, check and arm in the same JS task. Only constants reach JS.
    public static void queryWeb(WebView web, boolean arm, ValueCallback<String> reply) {
        String script = "(()=>{if(location.origin!=='https://appassets.androidplatform.net')return null;"
            + "try{const {state,tokens,threshold}=window.__shellCompactStatus();"
            + "const armed=" + (arm ? "true" : "false")
            + "&&state==='ready'&&threshold===200000&&Number.isSafeInteger(tokens)&&tokens>=threshold"
            + "&&window.__shellArmContextCompact?.()===true;"
            + "return {state,tokens,threshold,armed};}catch(_){return null;}})()";
        web.evaluateJavascript(script, reply);
    }

    public final void bind(Button button, TextView status) {
        this.button = button;
        this.status = status;
        status.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_POLITE);
        render(apiMode ? "reading" : "official");
        if (!apiMode) return;
        button.setOnClickListener(this);
        button.addOnAttachStateChangeListener(this);
        if (button.isAttachedToWindow()) query(false);
    }

    @Override public void onViewAttachedToWindow(View v) { query(false); }

    @Override public void onViewDetachedFromWindow(View v) {
        if (pending != null) MAIN.removeCallbacks(pending);
        pending = null;
        tokens = -1;
        if (warning != null) warning.dismiss();
        warning = null;
    }

    @Override public void onClick(View v) {
        if (!apiMode || pending != null || !button.isAttachedToWindow()) return;
        if (v == status && status.isClickable()) query(false);
        else if (v == button && "short".equals(state)) warn();
        else if (v == button && "ready".equals(state)) query(true);
    }

    private void warn() {
        if (warning != null && warning.isShowing()) return;
        if (button.getContext() instanceof Activity) {
            Activity owner = (Activity) button.getContext();
            if (owner.isFinishing() || owner.isDestroyed()) return;
        }
        warning = new AlertDialog.Builder(button.getContext()).setTitle("警告").setMessage(SHORT)
            .setPositiveButton(android.R.string.ok, null).create();
        ShellTheme.show(warning);
    }

    private void query(boolean arm) {
        if (pending != null) return;
        Reply reply = new Reply(this, arm);
        pending = reply;
        render(arm ? "arming" : "reading");
        MAIN.postDelayed(reply, 6000);
        try { request(arm, reply); }
        catch (RuntimeException unavailable) { reply.onReceiveValue(null); }
    }

    // Both engines can retain a callback after the settings dialog has closed.
    private static final class Reply extends WeakReference<ContextCompressionButton>
            implements ValueCallback<String>, Runnable {
        final boolean arm;
        Reply(ContextCompressionButton owner, boolean arm) { super(owner); this.arm = arm; }
        @Override public void run() { onReceiveValue(null); }
        @Override public void onReceiveValue(String value) {
            if (Looper.myLooper() != MAIN.getLooper()) {
                MAIN.post(() -> onReceiveValue(value));
                return;
            }
            ContextCompressionButton owner = get();
            if (owner == null || owner.pending != this) return;
            MAIN.removeCallbacks(this);
            owner.pending = null;
            if (owner.button.isAttachedToWindow()) owner.accept(value, arm);
        }
    }

    private void accept(String value, boolean arm) {
        // Gecko returns the bare string "true" on timeout/disconnect, even for a failed command.
        if (value != null && value.length() <= 512) {
            try {
                JSONObject result = new JSONObject(value);
                Object count = result.opt("tokens");
                long estimate = count instanceof Integer || count instanceof Long ? ((Number) count).longValue() : -1;
                if (estimate >= 0 && estimate <= MAX_SAFE_INTEGER
                        && Integer.valueOf(THRESHOLD).equals(result.opt("threshold"))) {
                    tokens = estimate;
                    String next = result.optString("state");
                    switch (next) {
                        case "ready":
                            if (tokens < THRESHOLD) next = "short";
                            else if (arm) next = Boolean.TRUE.equals(result.opt("armed")) ? "queued" : "failed";
                            break;
                        case "short": case "empty": case "nothing": case "busy": case "loading": case "queued":
                            break;
                        default: next = "unavailable";
                    }
                    render(next);
                    if (arm && "short".equals(next)) warn();
                    return;
                }
            } catch (JSONException ignored) { }
        }
        tokens = -1;
        render(arm ? "unknown" : "unavailable");
    }

    private void render(String next) {
        state = next;
        boolean ready = "ready".equals(next);
        button.setEnabled(ready || "short".equals(next));
        button.setAlpha(ready ? 1f : .45f);
        String message;
        boolean refresh = false;
        switch (next) {
            case "official": message = "仅在自接 API 模式下可用"; break;
            case "reading": message = "正在读取当前上下文…"; break;
            case "arming": message = "正在预约压缩…"; break;
            case "ready": message = "点击预约，下次发送前压缩并保存摘要，保留原文"; break;
            case "short": message = SHORT; break;
            case "empty": message = "请先打开 API 对话"; break;
            case "nothing": message = "没有可压缩的中间消息"; break;
            case "queued": message = "已预约，下次发送前压缩，保留原文"; break;
            case "busy": message = "正在发送或压缩，请稍候"; refresh = true; break;
            case "loading": message = "对话正在加载"; refresh = true; break;
            case "failed": message = "预约未成功"; refresh = true; break;
            case "unknown": message = "未收到预约确认，请先核实状态"; refresh = true; break;
            default: message = "暂时无法读取上下文"; refresh = true;
        }
        // While loading or sending, a zero may mean that the page has no cached estimate yet.
        boolean measured = tokens > 0 || (tokens == 0 && !"loading".equals(next) && !"busy".equals(next));
        String estimate = measured ? "当前上下文估算 " + tokens + " tokens（压缩门槛 20 万）\n" : "";
        status.setText(estimate + message + (refresh ? " · 点此刷新" : ""));
        status.setOnClickListener(refresh ? this : null);
        status.setClickable(refresh);
    }
}
