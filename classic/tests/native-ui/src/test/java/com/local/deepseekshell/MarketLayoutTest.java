package com.local.deepseekshell;

import android.content.Context;
import android.view.Gravity;
import android.view.View;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.ImageButton;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Rect;
import android.os.Looper;
import android.widget.FrameLayout;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import org.robolectric.Robolectric;
import org.robolectric.android.controller.ActivityController;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.RuntimeEnvironment;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.GraphicsMode;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class)
@Config(manifest=Config.NONE, sdk=28, qualifiers="w360dp-h800dp-xhdpi")
@GraphicsMode(GraphicsMode.Mode.NATIVE)
public class MarketLayoutTest {
    // #region debug: geometry only; no accounts, auth payloads or network user data.
    static void trace(String hypothesis, String msg, String fields) throws Exception {
        // Optional diagnostics must not make local correctness assertions depend on a daemon.
        if (!Boolean.getBoolean("shell.debug.trace.enabled")) return;
        String body = "{\"sessionId\":\"" + System.getProperty("shell.debug.session")
                + "\",\"hypothesisId\":\"" + hypothesis + "\",\"msg\":\"" + msg
                + "\",\"data\":{" + fields + "}}";
        HttpURLConnection connection = (HttpURLConnection)new URL("http://localhost:8787/log").openConnection();
        connection.setRequestMethod("POST"); connection.setDoOutput(true);
        connection.setConnectTimeout(2000); connection.setReadTimeout(2000);
        try { connection.getOutputStream().write(body.getBytes(StandardCharsets.UTF_8)); assertEquals(200, connection.getResponseCode()); }
        finally { connection.disconnect(); }
    }
    // #endregion
    private void layout(View view, Context context) {
        view.measure(View.MeasureSpec.makeMeasureSpec(MarketUi.dp(context, 360), View.MeasureSpec.EXACTLY),
                View.MeasureSpec.makeMeasureSpec(MarketUi.dp(context, 800), View.MeasureSpec.AT_MOST));
        view.layout(0, 0, view.getMeasuredWidth(), view.getMeasuredHeight());
    }
    @Test public void quickArrowRendersItsTintInsteadOfOnlyStoringIt() {
        Context c=RuntimeEnvironment.getApplication();
        LinearLayout row=MarketUi.quickRow(c,"设置","快捷入口",14);
        android.widget.ImageView arrow=(android.widget.ImageView)((LinearLayout)row.getChildAt(0)).getChildAt(1);
        Bitmap bitmap=Bitmap.createBitmap(24,24,Bitmap.Config.ARGB_8888);
        for(int color:new int[]{MarketUi.TEXT,0xfff4f4f6}) {
            arrow.setImageTintList(android.content.res.ColorStateList.valueOf(color));bitmap.eraseColor(Color.TRANSPARENT);
            arrow.getDrawable().setBounds(0,0,24,24);arrow.getDrawable().draw(new Canvas(bitmap));
            boolean found=false;for(int y=0;y<24;y++)for(int x=0;x<24;x++)if(bitmap.getPixel(x,y)==color)found=true;
            assertTrue("Tint must affect rendered pixels",found);
        }
        bitmap.recycle();
    }
    @Test public void baselineProbe() throws Exception {
        Context c = RuntimeEnvironment.getApplication();
        LinearLayout row = new LinearLayout(c); row.setGravity(Gravity.CENTER_VERTICAL);
        TextView arrow = MarketUi.action(c, "‹", false); arrow.setTextSize(26);
        row.addView(arrow, new LinearLayout.LayoutParams(MarketUi.dp(c, 48), MarketUi.dp(c, 48)));
        TextView title = MarketUi.text(c, "人设市场", 22, MarketUi.TEXT);
        row.addView(title, new LinearLayout.LayoutParams(0, -2, 1));
        layout(row, c);
        trace("H1", "before-header-native-layout", "\"rowHeight\":" + row.getHeight()
                + ",\"arrowHeight\":" + arrow.getHeight() + ",\"arrowTextHeight\":" + arrow.getLayout().getHeight()
                + ",\"arrowContentHeight\":" + (arrow.getHeight()-arrow.getPaddingTop()-arrow.getPaddingBottom())
                + ",\"arrowBaseline\":" + arrow.getBaseline() + ",\"titleBaseline\":" + title.getBaseline());
        assertEquals(MarketUi.dp(c, 48), arrow.getHeight());
        assertTrue("Legacy back glyph clips", arrow.getLayout().getHeight() > arrow.getHeight()-arrow.getPaddingTop()-arrow.getPaddingBottom());
    }
    @Test public void clearButtonProbe() throws Exception {
        Context c = RuntimeEnvironment.getApplication();
        LinearLayout row = new LinearLayout(c); row.setGravity(Gravity.CENTER_VERTICAL);
        EditText search = new EditText(c); search.setSingleLine(true); search.setTextSize(14);
        search.setPadding(0, MarketUi.dp(c, 12), 0, MarketUi.dp(c, 12));
        row.addView(search, new LinearLayout.LayoutParams(0, -2, 1));
        TextView clear = MarketUi.action(c, "×", false); clear.setTextSize(22);
        row.addView(clear, new LinearLayout.LayoutParams(MarketUi.dp(c, 40), MarketUi.dp(c, 40)));
        layout(row, c);
        int content = clear.getHeight()-clear.getPaddingTop()-clear.getPaddingBottom();
        int text = clear.getLayout().getHeight();
        trace("H2", "before-clear-native-layout", "\"fixedHeight\":" + clear.getHeight()
                + ",\"minHeight\":" + clear.getMinHeight() + ",\"availableTextHeight\":" + content
                + ",\"actualTextHeight\":" + text + ",\"overflows\":" + (text > content));
        assertTrue("Legacy clear TextView should expose the too-small content box", text > content);
    }

    @Test public void centeredIconsIgnoreFontScale() throws Exception {
        Context c = RuntimeEnvironment.getApplication();
        for (float scale : new float[]{1f, 1.5f, 2f}) {
            RuntimeEnvironment.setFontScale(scale);
            for (String kind : new String[]{"back", "search", "clear", "refresh"}) {
                ImageButton button = MarketUi.icon(c, kind, kind);
                int side = MarketUi.dp(c, 48);
                button.measure(View.MeasureSpec.makeMeasureSpec(side, View.MeasureSpec.EXACTLY), View.MeasureSpec.makeMeasureSpec(side, View.MeasureSpec.EXACTLY));
                button.layout(0, 0, side, side);
                Bitmap bitmap = Bitmap.createBitmap(side, side, Bitmap.Config.ARGB_8888);
                button.draw(new Canvas(bitmap));
                Rect ink = new Rect(side, side, 0, 0);
                for (int y=0; y<side; y++) for (int x=0; x<side; x++) {
                    int pixel = bitmap.getPixel(x,y);
                    if (Color.red(pixel)<100 && Color.green(pixel)<150 && Color.blue(pixel)>150) {
                        ink.left=Math.min(ink.left,x); ink.top=Math.min(ink.top,y);
                        ink.right=Math.max(ink.right,x+1); ink.bottom=Math.max(ink.bottom,y+1);
                    }
                }
                assertFalse("artwork exists", ink.isEmpty());
                assertEquals("horizontal center", side/2f, ink.exactCenterX(), MarketUi.dp(c, 1));
                assertEquals("vertical center", side/2f, ink.exactCenterY(), MarketUi.dp(c, 1));
                assertTrue("artwork stays within padding", ink.left>=button.getPaddingLeft() && ink.right<=side-button.getPaddingRight()
                    && ink.top>=button.getPaddingTop() && ink.bottom<=side-button.getPaddingBottom());
                trace("H3", "post-fix-native-icon", "\"runId\":\"post-fix\",\"fontScale\":"+scale+",\"size\":"+side
                    +",\"kind\":\""+kind+"\",\"inkCenterX\":"+ink.exactCenterX()+",\"inkCenterY\":"+ink.exactCenterY());
                bitmap.recycle();
            }
        }
        RuntimeEnvironment.setFontScale(1f);
    }

    static Object call(Object object, String name, Class<?>[] types, Object... args) throws Exception {
        Method method=object.getClass().getDeclaredMethod(name,types); method.setAccessible(true); return method.invoke(object,args);
    }
    static void put(Object object,String name,Object value) throws Exception {
        Field field=object.getClass().getDeclaredField(name); field.setAccessible(true); field.set(object,value);
    }
    static Object get(Object object,String name) throws Exception {
        Field field=object.getClass().getDeclaredField(name); field.setAccessible(true); return field.get(object);
    }
    @Test public void onlyPersonaCardActionsAreCompactAndFollowFontScale() throws Exception {
        ActivityController<PersonaMarketActivity> controller=attached();
        PersonaMarketActivity activity=controller.get();
        try {
            PersonaStore.savePersona(activity,new org.json.JSONObject().put("id","ABCD25").put("title","测试人设").put("prompt","fixture"));
            org.json.JSONObject item=PersonaStore.list(activity).getJSONObject(0);
            for(float scale:new float[]{1f,1.5f,2f}) {
                RuntimeEnvironment.setFontScale(scale);
                TextView general=(TextView)call(activity,"action",new Class<?>[]{String.class,boolean.class},"登录",true);
                assertEquals(MarketUi.dp(activity,48),general.getMinHeight());
                for(int width:new int[]{280,360,560}) {
                    LinearLayout card=(LinearLayout)call(activity,"card",new Class<?>[]{org.json.JSONObject.class,boolean.class},item,true);
                    card.measure(View.MeasureSpec.makeMeasureSpec(MarketUi.dp(activity,width),View.MeasureSpec.EXACTLY),View.MeasureSpec.makeMeasureSpec(MarketUi.dp(activity,900),View.MeasureSpec.AT_MOST));
                    card.layout(0,0,card.getMeasuredWidth(),card.getMeasuredHeight());
                    LinearLayout actions=(LinearLayout)card.getChildAt(card.getChildCount()-1);
                    for(int index:new int[]{0,2}) {
                        TextView button=(TextView)actions.getChildAt(index);
                        assertEquals(MarketUi.dp(activity,40),button.getMinHeight());
                        assertEquals(13*activity.getResources().getDisplayMetrics().scaledDensity,button.getTextSize(),.5f);
                        assertTrue(button.getLayout().getHeight()<=button.getHeight()-button.getPaddingTop()-button.getPaddingBottom());
                        assertTrue(button.getLeft()>=0&&button.getRight()<=actions.getWidth());
                    }
                    assertTrue(actions.getChildAt(0).getRight()<actions.getChildAt(2).getLeft());
                }
            }
        } finally { activity.onDestroy();RuntimeEnvironment.setFontScale(1f); }
    }
    static ActivityController<PersonaMarketActivity> attached() throws Exception {
        ActivityController<PersonaMarketActivity> controller=Robolectric.buildActivity(PersonaMarketActivity.class);
        PersonaMarketActivity activity=controller.get();
        FrameLayout surface=new FrameLayout(activity);
        put(activity,"surface",surface); activity.setContentView(surface);
        controller.visible();
        return controller;
    }
    @Test public void actualHeaderAndSearchFitSmallScreen() throws Exception {
        ActivityController<PersonaMarketActivity> controller=attached();
        PersonaMarketActivity activity=controller.get();
        try {
            for (int width : new int[]{320,360,600}) {
                for (float scale : new float[]{1f,1.5f}) {
                    RuntimeEnvironment.setFontScale(scale);
                    call(activity,"buildBrowse",new Class<?>[]{});
                    call(activity,"showBrowse",new Class<?>[]{});
                    LinearLayout browse=(LinearLayout)get(activity,"browse");
                    browse.measure(View.MeasureSpec.makeMeasureSpec(MarketUi.dp(activity,width),View.MeasureSpec.EXACTLY),
                        View.MeasureSpec.makeMeasureSpec(MarketUi.dp(activity,800),View.MeasureSpec.EXACTLY));
                    browse.layout(0,0,browse.getMeasuredWidth(),browse.getMeasuredHeight());
                    LinearLayout header=(LinearLayout)browse.getChildAt(0);
                    int right=0;
                    for(int i=0;i<header.getChildCount();i++) {
                        View child=header.getChildAt(i);
                        assertTrue("header does not overlap", child.getLeft()>=right);
                        assertTrue("header inside screen", child.getRight()<=header.getWidth()-header.getPaddingRight());
                        right=child.getRight();
                    }
                    EditText search=(EditText)get(activity,"search");
                    LinearLayout searchRow=(LinearLayout)search.getParent();
                    View clear=searchRow.getChildAt(1), submit=searchRow.getChildAt(2);
                    assertTrue("clear and search are separate image buttons", clear instanceof ImageButton && submit instanceof ImageButton);
                    assertEquals("clear hidden for empty query",View.GONE,clear.getVisibility());
                    assertEquals("visible search action","搜索人设",submit.getContentDescription());
                    assertEquals(MarketUi.dp(activity,48),submit.getHeight());
                    assertEquals(searchRow.getHeight()/2f,(submit.getTop()+submit.getBottom())/2f,1);
                    trace("H3", "post-fix-actual-market-layout", "\"runId\":\"post-fix\",\"widthDp\":"+width
                        +",\"fontScale\":"+scale+",\"headerChildren\":"+header.getChildCount()+",\"searchSize\":"+submit.getHeight());
                    if (width==360 && scale==1f) {
                        java.io.File output=new java.io.File("build/snapshots/market-controls-141-revised.png");
                        output.getParentFile().mkdirs();
                        Bitmap bitmap=Bitmap.createBitmap(browse.getWidth(),browse.getHeight(),Bitmap.Config.ARGB_8888);
                        Canvas canvas=new Canvas(bitmap); canvas.drawColor(MarketUi.BACKGROUND); browse.draw(canvas);
                        try(java.io.OutputStream stream=new java.io.FileOutputStream(output)) { bitmap.compress(Bitmap.CompressFormat.PNG,100,stream); }
                        bitmap.recycle();
                    }
                    search.setText("fixture");
                    browse.measure(View.MeasureSpec.makeMeasureSpec(MarketUi.dp(activity,width),View.MeasureSpec.EXACTLY),
                        View.MeasureSpec.makeMeasureSpec(MarketUi.dp(activity,800),View.MeasureSpec.EXACTLY));
                    browse.layout(0,0,browse.getMeasuredWidth(),browse.getMeasuredHeight());
                    assertEquals(View.VISIBLE,clear.getVisibility());
                    assertEquals(MarketUi.dp(activity,48),clear.getHeight());
                    assertTrue("field and both icons do not overlap",search.getRight()<=clear.getLeft() && clear.getRight()<=submit.getLeft());
                    assertTrue("text entry remains usable",search.getWidth()>=MarketUi.dp(activity,100));
                    clear.performClick();
                    assertEquals("",search.getText().toString());
                    assertEquals(View.GONE,clear.getVisibility());
                }
            }
        } finally { activity.onDestroy(); RuntimeEnvironment.setFontScale(1f); }
    }
}
