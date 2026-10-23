package com.local.deepseekshell;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.database.Cursor;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Bundle;
import android.provider.OpenableColumns;
import android.text.InputFilter;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.widget.Button;
import android.widget.ImageButton;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.Space;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import org.json.JSONArray;
import org.json.JSONObject;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;

public final class SkillManagerActivity extends Activity {
    private static final int IMPORT_REQUEST = 8103;
    private LinearLayout list;
    private FrameLayout pageRoot;
    private LinearLayout actionMenu;
    private View menuScrim;
    private Button fab;
    private boolean menuOpen;
    private boolean leavingPage;
    private int accent = Color.rgb(49, 95, 239);

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        setTitle("SKILL 技能");
        if (android.os.Build.VERSION.SDK_INT >= 21) {
            getWindow().setStatusBarColor(Color.rgb(245, 246, 248));
            getWindow().setNavigationBarColor(Color.rgb(245, 246, 248));
        }
        buildPage();
        UiMotion.enterPage(this,pageRoot);
    }

    private int dp(int value) { return Math.round(value * getResources().getDisplayMetrics().density); }

    private GradientDrawable background(int color, int stroke) {
        GradientDrawable value = new GradientDrawable();
        value.setColor(color);
        value.setCornerRadius(dp(16));
        if (stroke != 0) value.setStroke(dp(1), stroke);
        return value;
    }

    private Button button(String label, int color) {
        Button value = new Button(this);
        value.setText(label);
        value.setAllCaps(false);
        value.setTextSize(14);
        value.setTextColor(color == accent ? Color.WHITE : Color.rgb(42, 45, 52));
        value.setBackground(background(color == accent ? accent : Color.WHITE, color == accent ? 0 : Color.rgb(222, 225, 231)));
        value.setMinHeight(dp(44));
        return value;
    }

    private GradientDrawable rounded(int color, int stroke, int radius) {
        GradientDrawable value = new GradientDrawable();
        value.setColor(color);
        value.setCornerRadius(dp(radius));
        if (stroke != 0) value.setStroke(dp(1), stroke);
        return value;
    }

    private EditText editor(String hint, boolean multiline) {
        EditText value = new EditText(this);
        value.setHint(hint);
        value.setTextSize(15);
        value.setTextColor(Color.rgb(35, 38, 44));
        value.setHintTextColor(Color.rgb(145, 149, 157));
        value.setSingleLine(!multiline);
        value.setGravity(multiline ? Gravity.TOP | Gravity.START : Gravity.CENTER_VERTICAL);
        value.setPadding(dp(16), dp(10), dp(16), dp(10));
        value.setBackground(rounded(Color.WHITE, Color.rgb(222, 225, 231), 16));
        if (multiline) value.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_MULTI_LINE | InputType.TYPE_TEXT_FLAG_NO_SUGGESTIONS);
        return value;
    }

    private void buildPage() {
        pageRoot = new FrameLayout(this);
        pageRoot.setBackgroundColor(Color.rgb(245, 246, 248));
        if (android.os.Build.VERSION.SDK_INT >= 20) {
            pageRoot.setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() {
                @Override public WindowInsets onApplyWindowInsets(View view, WindowInsets insets) {
                    view.setPadding(0, insets.getSystemWindowInsetTop(), 0, insets.getSystemWindowInsetBottom());
                    return insets;
                }
            });
        }

        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(Color.TRANSPARENT);

        LinearLayout header = new LinearLayout(this);
        header.setGravity(Gravity.CENTER_VERTICAL);
        header.setPadding(dp(12), dp(10), dp(16), dp(8));
        ImageButton back = MarketUi.icon(this,"back","返回设置");
        MarketUi.clickable(back,Color.WHITE,16);
        back.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View view) { finish(); } });
        header.addView(back, new LinearLayout.LayoutParams(dp(46), dp(46)));
        TextView title = new TextView(this);
        title.setText("SKILL 技能");
        title.setTextColor(Color.rgb(25, 28, 34));
        title.setTextSize(20);
        title.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        title.setPadding(dp(12), 0, 0, 0);
        header.addView(title, new LinearLayout.LayoutParams(0, -2, 1));
        root.addView(header, new LinearLayout.LayoutParams(-1, dp(66)));

        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(true);
        list = new LinearLayout(this);
        list.setOrientation(LinearLayout.VERTICAL);
        list.setPadding(dp(16), dp(4), dp(16), dp(24));
        scroll.addView(list, new ScrollView.LayoutParams(-1, -2));
        root.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1));
        pageRoot.addView(root, new FrameLayout.LayoutParams(-1, -1));
        buildFloatingActions();
        setContentView(pageRoot);
        pageRoot.requestApplyInsets();
        refresh();
    }

    private void buildFloatingActions() {
        menuScrim = new View(this);
        menuScrim.setBackgroundColor(0x22000000);
        menuScrim.setAlpha(0f);
        menuScrim.setVisibility(View.GONE);
        menuScrim.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View view) { closeMenu(); } });
        pageRoot.addView(menuScrim, new FrameLayout.LayoutParams(-1, -1));

        actionMenu = new LinearLayout(this);
        actionMenu.setOrientation(LinearLayout.VERTICAL);
        actionMenu.setPadding(dp(8), dp(8), dp(8), dp(8));
        actionMenu.setBackground(rounded(Color.WHITE, Color.rgb(228, 230, 235), 22));
        actionMenu.setElevation(dp(14));
        actionMenu.setAlpha(0f);
        actionMenu.setScaleX(1);
        actionMenu.setScaleY(1);
        actionMenu.setTranslationY(dp(6));
        actionMenu.setVisibility(View.GONE);
        String[] labels = {"新建空 SKILL", "从 GitHub 获取", "导入 .md 文件"};
        for (int i = 0; i < labels.length; i++) {
            final int which = i;
            Button item = button(labels[i], Color.WHITE);
            item.setGravity(Gravity.CENTER_VERTICAL | Gravity.START);
            item.setTextSize(15);
            item.setPadding(dp(14), 0, dp(14), 0);
            item.setBackground(rounded(Color.WHITE, 0, 16));
            item.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View view) {
                closeMenu();
                if (which == 0) edit(null, "", "", "local");
                else if (which == 1) githubDialog();
                else importFile();
            }});
            LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(dp(214), dp(50));
            if (i > 0) params.topMargin = dp(4);
            actionMenu.addView(item, params);
        }
        FrameLayout.LayoutParams menuParams = new FrameLayout.LayoutParams(-2, -2, Gravity.END | Gravity.BOTTOM);
        menuParams.rightMargin = dp(16);
        menuParams.bottomMargin = dp(88);
        pageRoot.addView(actionMenu, menuParams);

        fab = button("+", accent);
        fab.setTextSize(30);
        fab.setGravity(Gravity.CENTER);
        fab.setPadding(0, 0, 0, dp(2));
        fab.setContentDescription("新建或导入 SKILL");
        fab.setBackground(rounded(accent, 0, 32));
        fab.setElevation(dp(10));
        fab.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View view) { toggleMenu(); } });
        FrameLayout.LayoutParams fabParams = new FrameLayout.LayoutParams(dp(60), dp(60), Gravity.END | Gravity.BOTTOM);
        fabParams.rightMargin = dp(18);
        fabParams.bottomMargin = dp(18);
        pageRoot.addView(fab, fabParams);
    }

    private void toggleMenu() { if (menuOpen) closeMenu(); else openMenu(); }
    @Override public void finish(){if(leavingPage)return;leavingPage=true;if(pageRoot==null){super.finish();UiMotion.noSystemTransition(this);}else UiMotion.exit(pageRoot,()->{super.finish();UiMotion.noSystemTransition(this);});}
    @Override protected void onDestroy(){if(pageRoot!=null)pageRoot.animate().cancel();if(actionMenu!=null)actionMenu.animate().cancel();if(menuScrim!=null)menuScrim.animate().cancel();if(fab!=null)fab.animate().cancel();super.onDestroy();}

    @Override public void onBackPressed() {
        if (menuOpen) closeMenu();
        else super.onBackPressed();
    }

    private void openMenu() {
        menuOpen = true;
        menuScrim.animate().cancel();
        actionMenu.animate().cancel();
        fab.animate().cancel();
        menuScrim.setVisibility(View.VISIBLE);
        actionMenu.setVisibility(View.VISIBLE);
        if(UiMotion.enabled()){menuScrim.animate().withEndAction(null).setStartDelay(0).alpha(1f).setDuration(UiMotion.ENTER_MS).start();fab.animate().rotation(45f).setDuration(UiMotion.ENTER_MS).start();}else{menuScrim.setAlpha(1);fab.setRotation(45);}
        UiMotion.enter(actionMenu);
    }

    private void closeMenu() {
        if (!menuOpen) return;
        menuOpen = false;
        menuScrim.animate().cancel();
        actionMenu.animate().cancel();
        fab.animate().cancel();
        if(UiMotion.enabled()){menuScrim.animate().alpha(0f).setDuration(UiMotion.EXIT_MS).withEndAction(()->{if(!menuOpen)menuScrim.setVisibility(View.GONE);}).start();fab.animate().rotation(0f).setDuration(UiMotion.EXIT_MS).start();}else{menuScrim.setAlpha(0);menuScrim.setVisibility(View.GONE);fab.setRotation(0);}
        UiMotion.exit(actionMenu,()->{if(!menuOpen)actionMenu.setVisibility(View.GONE);});
    }

    private void refresh() {
        list.removeAllViews();
        JSONArray items = SkillStore.list(this);
        if (items.length() == 0) {
            TextView empty = new TextView(this);
            empty.setText("尚未添加 SKILL");
            empty.setTextColor(Color.rgb(112, 117, 126));
            empty.setTextSize(15);
            empty.setGravity(Gravity.CENTER);
            list.addView(empty, new LinearLayout.LayoutParams(-1, dp(160)));
            return;
        }
        for (int i = 0; i < items.length(); i++) addRow(items.optJSONObject(i));
    }

    private void addRow(final JSONObject item) {
        if (item == null) return;
        final String id = item.optString("id"), name = item.optString("name", "SKILL");
        LinearLayout card = new LinearLayout(this);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(dp(14), dp(12), dp(10), dp(10));
        card.setBackground(background(Color.WHITE, Color.rgb(226, 228, 233)));
        TextView nameView = new TextView(this);
        nameView.setText(name);
        nameView.setTextColor(Color.rgb(28, 31, 37));
        nameView.setTextSize(16);
        nameView.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        card.addView(nameView, new LinearLayout.LayoutParams(-1, -2));
        TextView detail = new TextView(this);
        detail.setText(id + "  ·  " + item.optLong("size") + " bytes");
        detail.setTextColor(Color.rgb(116, 121, 130));
        detail.setTextSize(12);
        detail.setPadding(0, dp(4), 0, dp(8));
        card.addView(detail, new LinearLayout.LayoutParams(-1, -2));
        LinearLayout commands = new LinearLayout(this);
        commands.setGravity(Gravity.END);
        Button edit = button("编辑", Color.WHITE), delete = button("删除", Color.WHITE);
        edit.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View view) {
            try { edit(id, name, SkillStore.read(SkillManagerActivity.this, id, SkillStore.MAX_BYTES), item.optString("source", "local")); }
            catch (Exception error) { toast(error.getMessage()); }
        }});
        delete.setTextColor(Color.rgb(190, 48, 48));
        delete.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View view) { confirmDelete(id, name); }});
        commands.addView(edit, new LinearLayout.LayoutParams(dp(82), dp(42)));
        LinearLayout.LayoutParams deleteParams = new LinearLayout.LayoutParams(dp(82), dp(42)); deleteParams.leftMargin = dp(8);
        commands.addView(delete, deleteParams);
        card.addView(commands, new LinearLayout.LayoutParams(-1, -2));
        LinearLayout.LayoutParams cardParams = new LinearLayout.LayoutParams(-1, -2); cardParams.bottomMargin = dp(10);
        list.addView(card, cardParams);
    }

    private void edit(final String id, String initialName, String initialContent, final String source) {
        LinearLayout form = new LinearLayout(this);
        form.setOrientation(LinearLayout.VERTICAL);
        form.setPadding(dp(20), dp(4), dp(20), dp(10));
        final EditText name = editor("SKILL 名称", false);
        name.setText(initialName); name.setFilters(new InputFilter[]{new InputFilter.LengthFilter(80)});
        form.addView(name, new LinearLayout.LayoutParams(-1, dp(52)));
        final EditText content = editor("SKILL.md 内容", true);
        content.setText(initialContent); content.setMinLines(10); content.setMaxLines(16);
        content.setFilters(new InputFilter[]{new InputFilter.LengthFilter(SkillStore.MAX_BYTES)});
        form.addView(content, new LinearLayout.LayoutParams(-1, dp(270)));
        final AlertDialog dialog = new AlertDialog.Builder(this).setTitle(id == null ? "新建 SKILL" : "编辑 SKILL").setView(form)
                .setNegativeButton("取消", null).setPositiveButton("保存", null).create();
        dialog.setOnShowListener(new DialogInterface.OnShowListener() { @Override public void onShow(DialogInterface ignored) {
            dialog.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(new View.OnClickListener() { @Override public void onClick(View view) {
                try { SkillStore.save(SkillManagerActivity.this, id, name.getText().toString(), content.getText().toString(), source); dialog.dismiss(); refresh(); }
                catch (Exception error) { toast(error.getMessage()); }
            }});
        }});
        dialog.show();
        if (dialog.getWindow() != null) dialog.getWindow().setBackgroundDrawable(rounded(Color.WHITE, 0, 24));
        ShellTheme.dialog(dialog);
    }

    private void confirmDelete(final String id, String name) {
        MiuiStyle.applyDialog(new AlertDialog.Builder(this).setTitle("删除 SKILL").setMessage("确定删除“" + name + "”？")
                .setNegativeButton("取消", null).setPositiveButton("删除", new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface dialog, int which) {
                    try { SkillStore.delete(SkillManagerActivity.this, id); refresh(); }
                    catch (Exception error) { toast(error.getMessage()); }
                }}).show());
    }

    private void importFile() {
        Intent intent = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        intent.addCategory(Intent.CATEGORY_OPENABLE);
        intent.setType("text/*");
        intent.putExtra(Intent.EXTRA_MIME_TYPES, new String[]{"text/markdown", "text/plain", "application/octet-stream"});
        startActivityForResult(intent, IMPORT_REQUEST);
    }

    @Override protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode != IMPORT_REQUEST || resultCode != RESULT_OK || data == null || data.getData() == null) return;
        Uri uri = data.getData();
        String fileName = displayName(uri);
        if (!fileName.toLowerCase().endsWith(".md")) { toast("请选择 .md 文件"); return; }
        try (InputStream input = getContentResolver().openInputStream(uri)) {
            if (input == null) throw new IllegalArgumentException("无法读取文件");
            String content = SkillStore.readUtf8(input, SkillStore.MAX_BYTES);
            SkillStore.save(this, null, fileName.substring(0, fileName.length() - 3), content, "import");
            refresh(); toast("已导入 " + fileName);
        } catch (Exception error) { toast(error.getMessage()); }
    }

    private String displayName(Uri uri) {
        Cursor cursor = null;
        try {
            cursor = getContentResolver().query(uri, new String[]{OpenableColumns.DISPLAY_NAME}, null, null, null);
            if (cursor != null && cursor.moveToFirst()) return cursor.getString(0);
        } catch (Exception ignored) { } finally { if (cursor != null) cursor.close(); }
        String segment = uri.getLastPathSegment(); return segment == null ? "SKILL.md" : segment;
    }

    private void githubDialog() {
        LinearLayout form = new LinearLayout(this);
        form.setOrientation(LinearLayout.VERTICAL);
        form.setPadding(dp(20), dp(4), dp(20), dp(10));
        final EditText input = editor("https://github.com/.../blob/.../SKILL.md", false);
        input.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_URI);
        form.addView(input, new LinearLayout.LayoutParams(-1, dp(54)));
        final AlertDialog dialog = new AlertDialog.Builder(this).setTitle("从 GitHub 获取").setView(form).setNegativeButton("取消", null).setPositiveButton("获取", null).create();
        dialog.setOnShowListener(new DialogInterface.OnShowListener() { @Override public void onShow(DialogInterface ignored) {
            dialog.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(new View.OnClickListener() { @Override public void onClick(View view) {
                String url = input.getText().toString().trim();
                if (url.isEmpty()) { input.setError("请输入 GitHub 文件地址"); return; }
                dialog.dismiss(); fetchGithub(url);
            }});
        }});
        dialog.show();
        if (dialog.getWindow() != null) dialog.getWindow().setBackgroundDrawable(rounded(Color.WHITE, 0, 24));
        ShellTheme.dialog(dialog);
    }

    private void fetchGithub(final String rawUrl) {
        if (rawUrl.isEmpty()) { toast("请输入 GitHub 文件地址"); return; }
        toast("正在获取 SKILL.md…");
        new Thread(new Runnable() { @Override public void run() {
            try {
                URL url = normalizeGithub(rawUrl);
                HttpURLConnection connection = open(url, 0);
                try {
                    if (connection.getResponseCode() != 200) throw new IllegalArgumentException("GitHub 返回 HTTP " + connection.getResponseCode());
                    if (connection.getContentLengthLong() > SkillStore.MAX_BYTES) throw new IllegalArgumentException("SKILL.md 不能超过 256 KB");
                    String content;
                    try (InputStream stream = connection.getInputStream()) { content = SkillStore.readUtf8(stream, SkillStore.MAX_BYTES); }
                    String path = connection.getURL().getPath();
                    String name = path.substring(path.lastIndexOf('/') + 1).replaceFirst("(?i)\\.md$", "");
                    final String savedName = SkillStore.save(SkillManagerActivity.this, null, name, content, "github").optString("name", name);
                    runOnUiThread(new Runnable() { @Override public void run() { refresh(); toast("已添加 " + savedName); }});
                } finally { connection.disconnect(); }
            } catch (final Exception error) { runOnUiThread(new Runnable() { @Override public void run() { toast(error.getMessage()); }}); }
        }}, "shell-skill-github").start();
    }

    private URL normalizeGithub(String value) throws Exception {
        URL url = new URL(value);
        if (!"https".equalsIgnoreCase(url.getProtocol())) throw new IllegalArgumentException("仅支持 HTTPS GitHub 地址");
        String host = url.getHost().toLowerCase(), path = url.getPath();
        if ("github.com".equals(host)) {
            String[] parts = path.split("/", 6);
            if (parts.length < 6 || !"blob".equals(parts[3])) throw new IllegalArgumentException("请使用 GitHub 文件的 blob 地址");
            url = new URL("https://raw.githubusercontent.com/" + parts[1] + "/" + parts[2] + "/" + parts[4] + "/" + parts[5]);
        } else if (!"raw.githubusercontent.com".equals(host)) throw new IllegalArgumentException("仅支持 github.com 或 raw.githubusercontent.com");
        if (!url.getPath().toLowerCase().endsWith(".md")) throw new IllegalArgumentException("链接必须指向 .md 文件");
        return url;
    }

    private HttpURLConnection open(URL url, int redirects) throws Exception {
        if (redirects > 4) throw new IllegalArgumentException("GitHub 重定向过多");
        String host = url.getHost().toLowerCase();
        if (!"https".equalsIgnoreCase(url.getProtocol()) || !("github.com".equals(host) || "raw.githubusercontent.com".equals(host))) throw new IllegalArgumentException("重定向目标不安全");
        HttpURLConnection value = (HttpURLConnection) url.openConnection();
        value.setInstanceFollowRedirects(false); value.setConnectTimeout(12000); value.setReadTimeout(15000);
        value.setRequestProperty("Accept", "text/plain, text/markdown;q=0.9"); value.setRequestProperty("User-Agent", "DeepSeek-Shell/1.1.8");
        int status = value.getResponseCode();
        if (status >= 300 && status < 400) {
            String location = value.getHeaderField("Location"); value.disconnect();
            if (location == null) throw new IllegalArgumentException("GitHub 重定向无效");
            return open(new URL(url, location), redirects + 1);
        }
        return value;
    }

    private void toast(String message) { Toast.makeText(this, message == null ? "操作失败" : message, Toast.LENGTH_SHORT).show(); }
}
