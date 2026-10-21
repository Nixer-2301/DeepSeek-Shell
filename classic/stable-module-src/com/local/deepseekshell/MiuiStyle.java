package com.local.deepseekshell;

import android.app.AlertDialog;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;

/** Shared large-radius surface treatment for the native information pages. */
public final class MiuiStyle {
    private MiuiStyle() {}

    public static void applyDialog(AlertDialog dialog) {
        if (dialog == null) return;
        Window window = dialog.getWindow();
        if (window == null) return;
        window.setBackgroundDrawableResource(android.R.color.transparent);
        WindowManager.LayoutParams attrs = window.getAttributes();
        attrs.dimAmount = 0.42f;
        window.setAttributes(attrs);
        View decor = window.getDecorView();
        GradientDrawable surface = new GradientDrawable();
        surface.setColor(Color.rgb(248, 249, 252));
        surface.setCornerRadius(dp(dialog, 28));
        decor.setBackground(surface);
        if (decor instanceof ViewGroup) ((ViewGroup) decor).setClipToOutline(true);
        UiMotion.dialog(dialog);
        decor.post(() -> {
            WindowManager.LayoutParams current = window.getAttributes();
            current.width = Math.max(dp(dialog, 280), dialog.getContext().getResources().getDisplayMetrics().widthPixels - dp(dialog, 32));
            current.height = WindowManager.LayoutParams.WRAP_CONTENT;
            window.setAttributes(current);
        });
    }

    public static void applySurface(View view, int color) {
        if (view == null) return;
        GradientDrawable surface = new GradientDrawable();
        surface.setColor(color);
        surface.setCornerRadius(dp(view, 24));
        view.setBackground(surface);
        if (view instanceof ViewGroup) ((ViewGroup) view).setClipToOutline(true);
    }

    private static int dp(Object value, int pixels) {
        android.content.Context context = value instanceof AlertDialog
                ? ((AlertDialog) value).getContext()
                : ((View) value).getContext();
        return Math.round(pixels * context.getResources().getDisplayMetrics().density);
    }
}
