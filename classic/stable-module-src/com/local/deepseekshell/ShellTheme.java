package com.local.deepseekshell;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.drawable.*;
import android.view.*;
import android.widget.TextView;
import android.widget.ImageView;
import java.lang.ref.WeakReference;
import java.util.*;

/** The webpage owns the theme; native surfaces follow without rebuilding their forms. */
public final class ShellTheme {
    private static final WeakHashMap<View, Surface> surfaces = new WeakHashMap<>();
    private static boolean installed, dark;
    private static float fraction;
    private static ValueAnimator transition;
    private ShellTheme() {}

    static void install(Context context) {
        if (installed) return;
        Context app = context.getApplicationContext();
        installed = true;
        dark = app.getSharedPreferences("shell-appearance", 0).getBoolean("dark", false);
        fraction = dark ? 1 : 0;
    }

    public static void set(Activity owner, boolean value) {
        install(owner);
        owner.runOnUiThread(() -> {
            if (dark == value) return;
            dark = value;
            owner.getApplicationContext().getSharedPreferences("shell-appearance", 0).edit().putBoolean("dark", value).apply();
            if (transition != null) transition.cancel();
            float target = value ? 1 : 0;
            if (!UiMotion.enabled()) { fraction = target; paint(); return; }
            transition = ValueAnimator.ofFloat(fraction, target);
            transition.setDuration(220);
            transition.addUpdateListener(a -> { fraction = (float) a.getAnimatedValue(); paint(); });
            transition.start();
        });
    }

    static boolean dark() { return dark; }
    public static void show(Dialog dialog) { dialog.show(); dialog(dialog); }
    public static void dialog(Dialog dialog) {
        if (dialog.getWindow() != null) watch(dialog.getWindow().getDecorView());
    }
    static void watch(View root) {
        install(root.getContext());
        Surface surface = surfaces.get(root);
        if (surface == null) {
            surface = new Surface(root);
            for (View other : new ArrayList<>(surfaces.keySet())) {
                if (inside(root, other)) return;
                if (inside(other, root)) {
                    Surface child = surfaces.remove(other);
                    surface.styles.putAll(child.styles);
                    other.getViewTreeObserver().removeOnGlobalLayoutListener(child);
                }
            }
            surfaces.put(root, surface);
            root.getViewTreeObserver().addOnGlobalLayoutListener(surface);
            final Surface tracked = surface;
            root.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
                @Override public void onViewAttachedToWindow(View v) {}
                @Override public void onViewDetachedFromWindow(View v) {
                    v.removeOnAttachStateChangeListener(this);
                    if (v.getViewTreeObserver().isAlive()) v.getViewTreeObserver().removeOnGlobalLayoutListener(tracked);
                    surfaces.remove(v);
                }
            });
        }
        surface.apply();
    }
    private static boolean inside(View child, View parent) {
        for (ViewParent p=child.getParent(); p instanceof View; p=p.getParent()) if(p==parent)return true;
        return false;
    }
    private static void paint() { for (Surface s : new ArrayList<>(surfaces.values())) s.apply(); }

    private static final class Surface implements ViewTreeObserver.OnGlobalLayoutListener {
        final WeakReference<View> root;
        final WeakHashMap<View, Style> styles = new WeakHashMap<>();
        float appliedFraction = -1f;
        Surface(View v) { root = new WeakReference<>(v); }
        public void onGlobalLayout() {
            View view = root.get();
            if (view == null || !view.isAttachedToWindow()) return;
            if (fraction == 0f && appliedFraction == 0f) return;
            apply();
        }
        void apply() {
            View view = root.get();
            if (view == null) return;
            appliedFraction = fraction;
            visit(view);
        }
        void visit(View v) {
            Style style = styles.get(v);
            if (style == null) { style = new Style(); styles.put(v, style); }
            style.apply(v);
            if (v instanceof ViewGroup) {
                ViewGroup group = (ViewGroup) v;
                for (int i = 0; i < group.getChildCount(); i++) visit(group.getChildAt(i));
            }
        }
    }

    private static final class Style {
        Drawable original, painted;
        ColorStateList text, textPainted, hint, hintPainted, tint, tintPainted;
        float last = -1;
        void apply(View v) {
            Drawable now = v.getBackground();
            boolean changed = now != painted;
            if (changed) { original = now; painted = null; }
            if (original != null && (changed || fraction != last)) {
                Drawable next = original;
                if (fraction > 0 && original.getConstantState() != null) {
                    next = original.getConstantState().newDrawable().mutate();
                    background(next);
                }
                // Keep original padding: replacing widget drawables must not move its content.
                int l=v.getPaddingLeft(),t=v.getPaddingTop(),r=v.getPaddingRight(),b=v.getPaddingBottom();
                v.setBackground(next); v.setPadding(l,t,r,b); painted = next;
            }
            if (v instanceof TextView) {
                TextView label = (TextView) v;
                if (label.getTextColors() != textPainted || fraction != last) {
                    if (label.getTextColors() != textPainted) text = label.getTextColors();
                    textPainted = colors(text); if (textPainted != null) label.setTextColor(textPainted);
                }
                if (label.getHintTextColors() != hintPainted || fraction != last) {
                    if (label.getHintTextColors() != hintPainted) hint = label.getHintTextColors();
                    hintPainted = colors(hint); if (hintPainted != null) label.setHintTextColor(hintPainted);
                }
            }
            if (v instanceof ImageView) {
                ImageView image = (ImageView) v;
                if (image.getImageTintList() != tintPainted || fraction != last) {
                    if (image.getImageTintList() != tintPainted) tint = image.getImageTintList();
                    tintPainted = colors(tint); if (tintPainted != null) image.setImageTintList(tintPainted);
                }
            }
            last = fraction;
        }
    }
    private static ColorStateList colors(ColorStateList source) {
        if (source == null || fraction == 0) return source;
        int[][] states = {{-android.R.attr.state_enabled},{android.R.attr.state_pressed},{android.R.attr.state_focused},{android.R.attr.state_checked},{}};
        int[] values = new int[states.length];
        for (int i=0;i<states.length;i++) {
            int color = source.getColorForState(states[i], source.getDefaultColor());
            values[i] = neutral(color) ? blend(color, Color.luminance(color) < .12 ? 0xfff4f4f6 : 0xffbfc0c8) : color;
        }
        return new ColorStateList(states, values);
    }
    private static boolean neutral(int color) {
        float[] hsv = new float[3]; Color.colorToHSV(color,hsv);
        return Color.alpha(color)>0 && (hsv[1]<.4f || hsv[2]<.3f);
    }
    private static int blend(int from, int to) {
        return Color.argb(Color.alpha(from), Math.round(Color.red(from)+(Color.red(to)-Color.red(from))*fraction),
            Math.round(Color.green(from)+(Color.green(to)-Color.green(from))*fraction),
            Math.round(Color.blue(from)+(Color.blue(to)-Color.blue(from))*fraction));
    }
    private static int fill(int color) { return neutral(color) ? blend(color, Color.BLACK) : color; }
    private static void background(Drawable drawable) {
        if (drawable instanceof ColorDrawable) { ColorDrawable d=(ColorDrawable)drawable; d.setColor(fill(d.getColor())); }
        else if (drawable instanceof GradientDrawable) {
            GradientDrawable d=(GradientDrawable)drawable;
            if (d.getColor()!=null) d.setColor(fill(d.getColor().getDefaultColor()));
        } else if (drawable instanceof LayerDrawable) {
            LayerDrawable d=(LayerDrawable)drawable;
            for(int i=0;i<d.getNumberOfLayers();i++) if(d.getId(i)!=android.R.id.mask) background(d.getDrawable(i));
        } else if (drawable instanceof InsetDrawable) background(((InsetDrawable)drawable).getDrawable());
    }
}
