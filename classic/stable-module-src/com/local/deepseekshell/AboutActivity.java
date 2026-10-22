package com.local.deepseekshell;

import android.app.Activity;
import android.graphics.Color;
import android.os.Bundle;
import android.widget.ScrollView;

/** About page opened from the floating settings directory. */
public final class AboutActivity extends Activity {
    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        setTitle("关于");
        if (android.os.Build.VERSION.SDK_INT >= 21) {
            getWindow().setStatusBarColor(Color.rgb(245, 246, 248));
            getWindow().setNavigationBarColor(Color.rgb(245, 246, 248));
        }
        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(true);
        scroll.addView(AboutContent.view(this));
        setContentView(scroll);
    }
}
