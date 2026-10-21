package com.local.deepseekshell;

import android.graphics.Rect;
import android.os.Build;
import android.util.Log;
import android.view.View;
import android.view.ViewTreeObserver;
import android.view.WindowInsets;
import java.util.WeakHashMap;

/** Keeps the Gecko surface above keyboards that overlay an edge-to-edge window. */
public final class ImeInsets {
    private static final WeakHashMap<View, State> STATES = new WeakHashMap<>();

    private ImeInsets() {}

    public static WindowInsets apply(View view, WindowInsets insets) {
        State state = STATES.get(view);
        if (state == null) {
            state = new State(view);
            STATES.put(view, state);
            view.getViewTreeObserver().addOnGlobalLayoutListener(state);
        }
        state.left = insets.getSystemWindowInsetLeft();
        state.top = insets.getSystemWindowInsetTop();
        state.right = insets.getSystemWindowInsetRight();
        int navigation = insets.getSystemWindowInsetBottom();
        if (Build.VERSION.SDK_INT >= 30) {
            navigation = insets.getInsets(WindowInsets.Type.navigationBars()).bottom;
        } else {
            navigation = Math.min(navigation, dp(view, 48));
        }
        state.navigation = Math.max(0, navigation);
        state.update();
        return insets;
    }

    private static int dp(View view, int value) {
        return Math.round(value * view.getResources().getDisplayMetrics().density);
    }

    private static final class State implements ViewTreeObserver.OnGlobalLayoutListener {
        final View view;
        final Rect visible = new Rect();
        final int[] location = new int[2];
        int left;
        int top;
        int right;
        int navigation;
        int lastBottom = -1;

        State(View view) { this.view = view; }

        @Override public void onGlobalLayout() { update(); }

        void update() {
            if (!view.isAttachedToWindow() || view.getHeight() <= 0) return;
            view.getWindowVisibleDisplayFrame(visible);
            if (visible.bottom <= 0) return;
            view.getLocationOnScreen(location);
            int overlap = Math.max(0, location[1] + view.getHeight() - visible.bottom);
            int keyboard = overlap >= dp(view, 80) ? overlap : 0;
            int bottom = Math.max(navigation, keyboard);
            if (view.getPaddingLeft() == left && view.getPaddingTop() == top
                    && view.getPaddingRight() == right && view.getPaddingBottom() == bottom) return;
            view.setPadding(left, top, right, bottom);
            // #region debug: retain until the device keyboard flow is verified.
            if (lastBottom != bottom) {
                Log.d("ShellIme", "visibleBottom=" + visible.bottom + " rootBottom="
                        + (location[1] + view.getHeight()) + " overlap=" + overlap
                        + " navigation=" + navigation + " appliedBottom=" + bottom);
                lastBottom = bottom;
            }
            // #endregion
        }
    }
}
