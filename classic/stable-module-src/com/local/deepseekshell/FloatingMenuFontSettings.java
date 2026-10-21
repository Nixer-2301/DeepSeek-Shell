package com.local.deepseekshell;

import android.app.Activity;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.TextView;
import java.util.WeakHashMap;
import org.json.JSONObject;

/** Appearance setting for the floating ball's quick menu. Values are SP. */
public final class FloatingMenuFontSettings {
    private static final int MIN_SP = 12;
    private static final int MAX_SP = 20;
    private static final int DEFAULT_SP = 15;
    private static final String KEY = "floatingMenuFontSize";
    private static final WeakHashMap<Activity, SeekBar> pending = new WeakHashMap<>();

    private FloatingMenuFontSettings() {}

    public static int get(JSONObject config) {
        int value = config == null ? DEFAULT_SP : config.optInt(KEY, DEFAULT_SP);
        return Math.max(MIN_SP, Math.min(MAX_SP, value));
    }

    public static int titleSize(JSONObject config) {
        return get(config) - 2;
    }

    public static void add(LinearLayout parent, Activity activity, TextView label, JSONObject config) {
        int initial = get(config);
        label.setText("悬浮窗菜单字体大小 · " + initial + " sp");
        SeekBar slider = new SeekBar(activity);
        slider.setContentDescription("悬浮窗菜单字体大小");
        slider.setMax(MAX_SP - MIN_SP);
        slider.setProgress(initial - MIN_SP);
        int height = (int) (48 * activity.getResources().getDisplayMetrics().density + 0.5f);
        parent.addView(slider, new LinearLayout.LayoutParams(-1, height));
        slider.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override public void onProgressChanged(SeekBar bar, int progress, boolean fromUser) {
                label.setText("悬浮窗菜单字体大小 · " + (progress + MIN_SP) + " sp");
            }
            @Override public void onStartTrackingTouch(SeekBar bar) {}
            @Override public void onStopTrackingTouch(SeekBar bar) {}
        });
        pending.put(activity, slider);
    }

    public static JSONObject save(JSONObject config, Activity activity) throws Exception {
        SeekBar slider = pending.remove(activity);
        if (slider != null) config.put(KEY, slider.getProgress() + MIN_SP);
        return config;
    }
}
