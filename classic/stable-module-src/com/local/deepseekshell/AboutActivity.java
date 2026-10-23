package com.local.deepseekshell;

import android.app.Activity;
import android.graphics.Color;
import android.os.Bundle;
import android.widget.ScrollView;
import android.widget.LinearLayout;
import android.view.Gravity;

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
        LinearLayout page=MarketUi.vertical(this);
        LinearLayout header=new LinearLayout(this);header.setGravity(Gravity.CENTER_VERTICAL);
        header.setPadding(MarketUi.dp(this,20),MarketUi.dp(this,8),MarketUi.dp(this,8),0);
        header.addView(MarketUi.text(this,"关于",21,MarketUi.TEXT),new LinearLayout.LayoutParams(0,-2,1));
        header.addView(ShellPage.close(this,this::finish),new LinearLayout.LayoutParams(MarketUi.dp(this,48),MarketUi.dp(this,48)));
        page.addView(header);page.addView(scroll,new LinearLayout.LayoutParams(-1,0,1));
        setContentView(page);UiMotion.enterPage(this,page);
    }
}
