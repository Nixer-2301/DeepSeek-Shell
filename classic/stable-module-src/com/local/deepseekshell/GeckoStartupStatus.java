package com.local.deepseekshell;

import android.app.Activity;
import android.view.Gravity;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;

/** A native status surface while Gecko has not drawn its first page. */
public final class GeckoStartupStatus extends LinearLayout {
    private static final long TIMEOUT_MS = 20000;
    private final Runnable timeout;

    public GeckoStartupStatus(FrameLayout parent) {
        super(parent.getContext());
        setOrientation(VERTICAL);
        setGravity(Gravity.CENTER);
        int pad = MarketUi.dp(getContext(), 24);
        setPadding(pad, pad, pad, pad);
        TextView status = MarketUi.text(getContext(), "正在打开聊天…", 15, MarketUi.TEXT);
        status.setGravity(Gravity.CENTER);
        addView(status);
        TextView retry = MarketUi.action(getContext(), "重试打开聊天", false);
        LayoutParams row = new LayoutParams(-2, -2);
        row.topMargin = MarketUi.dp(getContext(), 12);
        addView(retry, row);
        retry.setVisibility(GONE);
        retry.setOnClickListener(view -> {
            if (getContext() instanceof Activity) ((Activity) getContext()).recreate();
        });
        timeout = () -> {
            status.setText("聊天页面还没打开。请点「重试打开聊天」。如果仍打不开，从手机最近任务划掉 DeepSeek Shell，再点图标打开。");
            retry.setVisibility(VISIBLE);
        };
        parent.addView(this, new FrameLayout.LayoutParams(-1, -1));
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        postDelayed(timeout, TIMEOUT_MS);
    }

    @Override protected void onDetachedFromWindow() {
        removeCallbacks(timeout);
        super.onDetachedFromWindow();
    }
}
