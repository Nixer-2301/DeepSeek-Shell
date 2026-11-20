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
        TextView status = MarketUi.text(getContext(), "正在启动 Gecko 内核…", 15, MarketUi.TEXT);
        status.setGravity(Gravity.CENTER);
        addView(status);
        TextView retry = MarketUi.action(getContext(), "重新打开", false);
        LayoutParams row = new LayoutParams(-2, -2);
        row.topMargin = MarketUi.dp(getContext(), 12);
        addView(retry, row);
        retry.setVisibility(GONE);
        retry.setOnClickListener(view -> {
            if (getContext() instanceof Activity) ((Activity) getContext()).recreate();
        });
        timeout = () -> {
            status.setText("Gecko 暂未显示页面。可重试，或在「API 与内核」切换浏览内核。");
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
