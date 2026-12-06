package com.local.deepseekshell;

import android.app.Activity;
import android.app.AlertDialog;
import android.graphics.Color;
import android.graphics.Typeface;
import android.os.Bundle;
import android.os.Handler;
import android.os.SystemClock;
import android.text.InputType;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.View;
import android.view.WindowInsets;
import android.view.inputmethod.EditorInfo;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.ImageButton;
import android.widget.ProgressBar;
import android.widget.Toast;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import org.json.JSONArray;
import org.json.JSONObject;

/** Native inset market window. The underlying conversation is never resized or reloaded. */
public final class PersonaMarketActivity extends Activity {
  private final Handler main = new Handler();
  private final ExecutorService worker = Executors.newFixedThreadPool(2);
  private final LinkedHashMap<String, JSONObject> items = new LinkedHashMap<>(),
      cache = new LinkedHashMap<>();
  private final Set<String> downloading = new HashSet<>();
  private FrameLayout surface;
  private LinearLayout browse, grid;
  private TextView status, more, marketTab, localTab;
  private ImageButton refresh;
  private final MarketRefreshGate refreshGate = new MarketRefreshGate();
  private final Runnable refreshTick = () -> updateRefresh();
  private EditText search;
  private ScrollView scroll;
  private MarketApi api;
  private MarketSession session;
  private final MarketImages images = new MarketImages();
  private String sort = "latest", query = "", screen = "browse";
  private boolean local, busy, hasNext, destroyed;
  private int generation, page, total, columns = 1;
  private LinearLayout sortRow;
  private Runnable debounce;
  private JSONObject user, pendingImport;
  private boolean userPersona(){return getIntent().getBooleanExtra("user_persona",false);}
  private String selectedId(){return userPersona()?InformationStore.userPersonaId(this):PersonaStore.selectedId(this);}
  private String selectedTitle(){return userPersona()?InformationStore.personaTitle(this):PersonaStore.selectedTitle(this);}
  private void choose(String id){if(userPersona())InformationStore.select(this,id);else PersonaStore.select(this,id);}
  private VerificationForm authVerification;

  @Override
  public void onCreate(Bundle state) {
    super.onCreate(state);
    setTitle("人设市场");
    getWindow().setStatusBarColor(MarketUi.BACKGROUND);
    getWindow().setNavigationBarColor(MarketUi.BACKGROUND);
    session = new MarketSession(this);
    // #region debug: route/status only, no auth, prompt or user input.
    api =
        new MarketApi(
            session,
            (method, path, http, code) ->
                android.util.Log.d(
                    "ShellMarket", method + " " + path + " status=" + http + " code=" + code));
    // #endregion
    surface = new FrameLayout(this);
    surface.setBackgroundColor(MarketUi.BACKGROUND);
    surface.setOnApplyWindowInsetsListener(
        (view, insets) -> {
          if (android.os.Build.VERSION.SDK_INT >= 30) {
            android.graphics.Insets safe =
                insets.getInsets(WindowInsets.Type.systemBars() | WindowInsets.Type.ime());
            view.setPadding(safe.left, safe.top, safe.right, safe.bottom);
          } else
            view.setPadding(
                insets.getSystemWindowInsetLeft(),
                insets.getSystemWindowInsetTop(),
                insets.getSystemWindowInsetRight(),
                insets.getSystemWindowInsetBottom());
          return insets;
        });
    setContentView(surface);
    surface.requestApplyInsets();
    boolean onboardingLogin = onboardingMarketLogin();
    buildBrowse();
    if (onboardingLogin) account();
    else showBrowse();
    UiMotion.enterPage(this, surface);
    if (!onboardingLogin) load(true);
  }

  @Override
  protected void onDestroy() {
    destroyed = true;
    if (authVerification != null) authVerification.cancel();
    generation++;
    main.removeCallbacksAndMessages(null);
    worker.shutdownNow();
    images.close();
    super.onDestroy();
  }

  @Override
  public void onBackPressed() {
    if (!"browse".equals(screen)) {
      pendingImport = null;
      showBrowse();
    } else super.onBackPressed();
  }

  private int dp(int n) {
    return MarketUi.dp(this, n);
  }

  private TextView text(String s, int size, int color) {
    return MarketUi.text(this, s, size, color);
  }

  private LinearLayout vertical() {
    return MarketUi.vertical(this);
  }

  private TextView action(String s, boolean primary) {
    return MarketUi.action(this,s,primary);
  }

  private TextView cardAction(String s, boolean primary) {
    TextView button=MarketUi.action(this,s,primary);
    button.setTextSize(13);
    button.setMinHeight(dp(40));
    button.setPadding(dp(10),dp(7),dp(10),dp(7));
    MarketUi.clickable(button,primary?MarketUi.ACCENT:MarketUi.SOFT,12);
    return button;
  }

  private void ui(Runnable runnable) {
    main.post(
        () -> {
          if (!destroyed && !isFinishing()) runnable.run();
        });
  }

  private void show(View view, String name) {
    boolean replacing = surface.getChildCount() > 0;
    screen = name;
    if (!"account".equals(name) && authVerification != null) authVerification.cancel();
    surface.removeAllViews();
    surface.addView(view, new FrameLayout.LayoutParams(-1, -1));
    ShellTheme.watch(surface);
    if (replacing) UiMotion.enter(view);
    updateRefresh();
  }

  private void showBrowse() {
    show(browse, "browse");
    render();
  }

  private LinearLayout header(String title, Runnable back, boolean account) {
    LinearLayout row = new LinearLayout(this);
    row.setGravity(Gravity.CENTER_VERTICAL);
    row.setPadding(dp(12), dp(6), dp(12), dp(6));
    ImageButton arrow = account ? MarketUi.icon(this, "clear", "关闭人设市场")
        : MarketUi.icon(this, "back", "返回");
    row.addView(arrow, new LinearLayout.LayoutParams(dp(48), dp(48)));
    arrow.setOnClickListener(v -> back.run());
    TextView label = text(title, 19, MarketUi.TEXT);
    label.setTypeface(null, Typeface.BOLD);
    label.setSingleLine(true);
    label.setEllipsize(TextUtils.TruncateAt.END);
    label.setPadding(dp(10), 0, dp(8), 0);
    row.addView(label, new LinearLayout.LayoutParams(0, -2, 1));
    if (account) {
      refresh = MarketUi.icon(this, "refresh", "刷新人设");
      row.addView(refresh, new LinearLayout.LayoutParams(dp(48), dp(48)));
      refresh.setOnClickListener(v -> refreshMarket());
      space(row, 8);
      android.widget.ImageButton avatar = new android.widget.ImageButton(this);
      int icon = getResources().getIdentifier("ic_market_avatar", "drawable", getPackageName());
      avatar.setImageResource(icon == 0 ? android.R.drawable.ic_menu_myplaces : icon);
      avatar.setPadding(dp(10), dp(10), dp(10), dp(10));
      MarketUi.clickable(avatar, MarketUi.SOFT, 24);
      avatar.setContentDescription("人设市场账号");
      row.addView(avatar, new LinearLayout.LayoutParams(dp(48), dp(48)));
      avatar.setOnClickListener(v -> account());
    } else {
      row.addView(ShellPage.close(this, this::finish), new LinearLayout.LayoutParams(dp(48), dp(48)));
    }
    return row;
  }

  private void buildBrowse() {
    browse = vertical();
    browse.addView(header("人设市场", () -> finish(), true));
    LinearLayout tools = vertical();
    tools.setPadding(dp(16), 0, dp(16), dp(8));
    LinearLayout tabRow = new LinearLayout(this);
    tabRow.setGravity(Gravity.CENTER_VERTICAL);
    LinearLayout tabs = new LinearLayout(this);
    tabs.setPadding(dp(3), dp(3), dp(3), dp(3));
    tabs.setBackground(MarketUi.shape(this, MarketUi.SOFT, 18));
    marketTab = MarketUi.chip(this, "发现人设", 34);
    localTab = MarketUi.chip(this, "本地人设", 34);
    tabs.addView(marketTab, new LinearLayout.LayoutParams(0, -2, 1));
    tabs.addView(localTab, new LinearLayout.LayoutParams(0, -2, 1));
    tabRow.addView(tabs, new LinearLayout.LayoutParams(0, -2, 1));
    TextView create = MarketUi.chip(this, "＋ 新增", 40);
    create.setTypeface(null, Typeface.BOLD);
    create.setContentDescription("新增私有人设，只保存在本机");
    create.setOnClickListener(v -> editLocal(null));
    LinearLayout.LayoutParams createSpace = new LinearLayout.LayoutParams(-2, -2);
    createSpace.leftMargin = dp(8);
    tabRow.addView(create, createSpace);
    tools.addView(tabRow);
    marketTab.setOnClickListener(v -> switchTab(false));
    localTab.setOnClickListener(v -> switchTab(true));
    LinearLayout searchRow = new LinearLayout(this);
    searchRow.setGravity(Gravity.CENTER_VERTICAL);
    searchRow.setPadding(dp(14), 0, dp(4), 0);
    searchRow.setBackground(MarketUi.shape(this, Color.WHITE, 16));
    search = new EditText(this);
    search.setSingleLine(true);
    search.setTextSize(14);
    search.setTextColor(MarketUi.TEXT);
    search.setHintTextColor(MarketUi.MUTED);
    search.setHint("搜索名称、介绍或标签");
    search.setBackgroundColor(Color.TRANSPARENT);
    search.setPadding(0, dp(12), 0, dp(12));
    search.setImeOptions(EditorInfo.IME_ACTION_SEARCH);
    searchRow.addView(search, new LinearLayout.LayoutParams(0, -2, 1));
    ImageButton clear = MarketUi.icon(this, "clear", "清空搜索");
    MarketUi.clickable(clear, Color.TRANSPARENT, 24);
    clear.setVisibility(View.GONE);
    searchRow.addView(clear, new LinearLayout.LayoutParams(dp(48), dp(48)));
    clear.setOnClickListener(v -> search.setText(""));
    ImageButton submit = MarketUi.icon(this, "search", "搜索人设");
    searchRow.addView(submit, new LinearLayout.LayoutParams(dp(48), dp(48)));
    submit.setOnClickListener(v -> submitSearch());
    tools.addView(searchRow, MarketUi.spaced(this, -2, 10));
    search.addTextChangedListener(
        new android.text.TextWatcher() {
          public void beforeTextChanged(CharSequence s, int a, int c, int d) {}

          public void afterTextChanged(android.text.Editable e) {}

          public void onTextChanged(CharSequence s, int a, int b, int c) {
            query = s.toString().trim();
            clear.setVisibility(s.length() == 0 ? View.GONE : View.VISIBLE);
            generation++;
            busy = false;
            updateRefresh();
            if (debounce != null) main.removeCallbacks(debounce);
            debounce =
                () -> {
                  if (local) render();
                  else load(true);
                };
            main.postDelayed(debounce, 350);
          }
        });
    search.setOnEditorActionListener(
        (v, id, event) -> {
          if (id != EditorInfo.IME_ACTION_SEARCH) return false;
          submitSearch();
          return true;
        });
    LinearLayout sorting = new LinearLayout(this);
    sorting.setGravity(Gravity.CENTER_VERTICAL);
    sortRow = sorting;
    String[] labels = {"最新", "热门", "下载最多"}, values = {"latest", "popular", "imports"};
    for (int i = 0; i < labels.length; i++) {
      final String key = values[i];
      TextView chip = MarketUi.chip(this, labels[i], 32);
      chip.setTextSize(12);
      chip.setTag(key);
      sorting.addView(chip, new LinearLayout.LayoutParams(-2, -2));
      if (i < 2) space(sorting, 6);
      chip.setOnClickListener(
          v -> {
            if (local || sort.equals(key)) return;
            sort = key;
            highlightSort(sorting);
            load(true);
          });
    }
    tools.addView(sorting, MarketUi.spaced(this, -2, 10));
    highlightSort(sorting);
    status = text("发现适合当前对话的人设", 12, MarketUi.MUTED);
    status.setPadding(dp(2), dp(10), 0, 0);
    tools.addView(status);
    browse.addView(tools);
    scroll = new ScrollView(this);
    scroll.setClipToPadding(false);
    scroll.setPadding(dp(16), 0, dp(16), dp(16));
    scroll.setFillViewport(true);
    LinearLayout content = vertical();
    grid = vertical();
    content.addView(grid);
    more = MarketUi.chip(this, "加载更多", 40);
    LinearLayout.LayoutParams moreSpace = new LinearLayout.LayoutParams(-2, -2);
    moreSpace.topMargin = dp(12);
    moreSpace.gravity = Gravity.CENTER_HORIZONTAL;
    content.addView(more, moreSpace);
    more.setOnClickListener(v -> load(false));
    scroll.addView(content);
    browse.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1));
    scroll.addOnLayoutChangeListener(
        (v, l, t, r, b, ol, ot, or, ob) -> {
          int next = Math.max(1, Math.min(3, (r - l - dp(32) + dp(10)) / dp(290)));
          if (next != columns) {
            columns = next;
            render();
          }
        });
    updateTabs();
  }

  private void submitSearch() {
    if (debounce != null) main.removeCallbacks(debounce);
    if (local) render();
    else if (!busy) load(true);
    ((android.view.inputmethod.InputMethodManager) getSystemService(INPUT_METHOD_SERVICE))
        .hideSoftInputFromWindow(search.getWindowToken(), 0);
  }

  private void highlightSort(LinearLayout row) {
    for (int i = 0; i < row.getChildCount(); i++) {
      View v = row.getChildAt(i);
      if (v instanceof TextView) {
        TextView chip = (TextView) v;
        boolean chosen = sort.equals(chip.getTag());
        MarketUi.clickable(chip, chosen ? MarketUi.ACCENT : MarketUi.SOFT, 16);
        chip.setTextColor(chosen ? Color.WHITE : MarketUi.MUTED);
      }
    }
  }

  private void switchTab(boolean next) {
    if (local == next) return;
    local = next;
    generation++;
    busy = false;
    updateTabs();
    if (local) render();
    else load(true);
    scroll.scrollTo(0, 0);
  }

  private void updateTabs() {
    MarketUi.clickable(marketTab, !local ? MarketUi.ACCENT : MarketUi.SOFT, 15);
    marketTab.setTextColor(!local ? Color.WHITE : MarketUi.MUTED);
    marketTab.setTypeface(null, !local ? Typeface.BOLD : Typeface.NORMAL);
    MarketUi.clickable(localTab, local ? MarketUi.ACCENT : MarketUi.SOFT, 15);
    localTab.setTextColor(local ? Color.WHITE : MarketUi.MUTED);
    localTab.setTypeface(null, local ? Typeface.BOLD : Typeface.NORMAL);
    if (sortRow != null) sortRow.setVisibility(local ? View.GONE : View.VISIBLE);
    updateRefresh();
  }

  private void refreshMarket() {
    if (local || destroyed || !"browse".equals(screen)) return;
    if (!refreshGate.begin(SystemClock.elapsedRealtime(), busy)) {
      updateRefresh();
      return;
    }
    load(true, true);
  }

  private void updateRefresh() {
    main.removeCallbacks(refreshTick);
    if (refresh == null || destroyed) return;
    long remaining = refreshGate.remaining(SystemClock.elapsedRealtime());
    boolean enabled = !local && !busy && remaining == 0;
    refresh.setEnabled(enabled);
    refresh.setAlpha(enabled ? 1f : 0.4f);
    refresh.setContentDescription(local ? "已下载列表无需网络刷新" : busy ? "人设加载中"
        : remaining > 0 ? "刷新冷却，还需 " + (remaining + 999) / 1000 + " 秒" : "刷新人设");
    // This timer only updates accessibility/disabled state. It never submits a request.
    if (remaining > 0 && "browse".equals(screen))
      main.postDelayed(refreshTick, Math.min(1000, remaining));
  }

  private void load(boolean reset) {
    load(reset, false);
  }

  private void load(boolean reset, boolean force) {
    if (destroyed || local || (busy && !reset) || (!reset && !hasNext)) return;
    if (debounce != null) main.removeCallbacks(debounce);
    final int ticket = reset ? ++generation : generation, target = reset ? 1 : page + 1;
    final String q = query, order = sort, cacheKey = q + "|" + order + "|" + target;
    busy = true;
    updateRefresh();
    more.setEnabled(false);
    status.setText(reset ? "正在加载人设…" : "正在加载下一页…");
    // Keep the visible list until a replacement is successful, especially on explicit refresh.
    execute(
        () -> {
          JSONObject data;
          synchronized (cache) {
            data = force ? null : cache.get(cacheKey);
            if (data != null && System.currentTimeMillis() - data.optLong("_cached") > 300000)
              data = null;
          }
          if (data == null) {
            data = api.personas(q, order, target);
            data.put("_cached", System.currentTimeMillis());
            synchronized (cache) {
              cache.put(cacheKey, data);
              while (cache.size() > 12) cache.remove(cache.keySet().iterator().next());
            }
          }
          final JSONObject result = data;
          ui(
              () -> {
                if (ticket != generation || local) return;
                busy = false;
                updateRefresh();
                if (reset) items.clear();
                page = result.optInt("page", target);
                total = result.optInt("total", 0);
                hasNext = result.optBoolean("hasNext");
                JSONArray array = result.optJSONArray("items");
                if (array != null)
                  for (int i = 0; i < array.length(); i++) {
                    JSONObject item = array.optJSONObject(i);
                    if (item != null && !item.optString("id").isEmpty())
                      items.put(item.optString("id"), item);
                  }
                render();
              });
        },
        error -> {
          if (ticket != generation || local) return;
          busy = false;
          MarketApi.Failure failure = error instanceof MarketApi.Failure ? (MarketApi.Failure) error : null;
          String retry = reset ? "重新加载" : "重试下一页";
          String action = "点「" + retry + "」。";
          if (failure != null && failure.status == 429) {
            long now = SystemClock.elapsedRealtime();
            refreshGate.rateLimited(now, failure.retryAfter);
            long seconds = (refreshGate.remaining(now) + 999) / 1000;
            status.setText("人设请求太频繁。请等待 " + seconds + " 秒后" + action);
          } else if (error instanceof java.net.SocketTimeoutException) {
            status.setText("人设加载超时。请检查网络后" + action);
          } else if (error instanceof java.io.IOException) {
            status.setText("连接人设市场失败。请检查网络后" + action);
          } else if (failure != null && failure.status >= 500) {
            status.setText("人设市场暂时不可用。请稍后" + action);
          } else {
            status.setText(message(error));
          }
          if (!items.isEmpty()) status.append("仍显示上一次加载的结果。");
          updateRefresh();
          more.setVisibility(View.VISIBLE);
          more.setEnabled(true);
          more.setText(retry);
          more.setOnClickListener(v -> { if (reset) refreshMarket(); else load(false); });
          if (items.isEmpty()) empty("暂时无法加载人设", "已下载的人设仍然可用。");
        });
  }

  private void render() {
    if (grid == null) return;
    grid.removeAllViews();
    JSONArray data = local ? PersonaStore.list(this) : new JSONArray(items.values());
    java.util.ArrayList<JSONObject> shown = new java.util.ArrayList<>();
    for (int i = 0; i < data.length(); i++) {
      JSONObject item = data.optJSONObject(i);
      if (item == null) continue;
      if (local && !matches(item, query)) continue;
      shown.add(item);
    }
    status.setText(
        local
            ? "本地保存 " + shown.size() + " 项 · 当前" + (userPersona()?"用户":"AI") + "人设：" + selectedTitle()
            : busy ? "正在加载人设…" : "已显示 " + shown.size() + " / " + total + " 项");
    if (shown.isEmpty() && !busy)
      empty(
          local ? "还没有保存人设" : query.isEmpty() ? "暂无人设" : "没有匹配的人设",
          local ? "新增私有人设，或从发现页下载后，在这里轮换。" : "试试其他关键词，或稍后再来看看。");
    for (int i = 0; i < shown.size(); i += columns) {
      LinearLayout row = new LinearLayout(this);
      row.setBaselineAligned(false);
      for (int c = 0; c < columns; c++) {
        if (c > 0) space(row, 10);
        View card = i + c < shown.size() ? card(shown.get(i + c), local) : new View(this);
        row.addView(card, new LinearLayout.LayoutParams(0, -1, 1));
      }
      grid.addView(row, MarketUi.spaced(this, -2, 10));
    }
    more.setVisibility(!local && (hasNext || busy) ? View.VISIBLE : View.GONE);
    more.setEnabled(!busy);
    more.setText(busy ? "加载中…" : "加载更多");
    more.setOnClickListener(v -> load(false));
  }

  private boolean matches(JSONObject item, String q) {
    return q.isEmpty()
        || (name(item) + item.optString("summary") + item.optString("tags"))
            .toLowerCase(java.util.Locale.ROOT)
            .contains(q.toLowerCase(java.util.Locale.ROOT));
  }

  private void empty(String title, String subtitle) {
    grid.removeAllViews();
    LinearLayout box = vertical();
    box.setGravity(Gravity.CENTER);
    box.setPadding(dp(24), dp(40), dp(24), dp(40));
    box.setBackground(MarketUi.shape(this, Color.WHITE, 24));
    TextView label = text(title, 18, MarketUi.TEXT);
    label.setTypeface(null, Typeface.BOLD);
    box.addView(label);
    TextView hint = text(subtitle, 13, MarketUi.MUTED);
    hint.setGravity(Gravity.CENTER);
    hint.setPadding(0, dp(12), 0, 0);
    box.addView(hint);
    grid.addView(box, MarketUi.spaced(this, -2, 12));
  }

  private View card(JSONObject item, boolean saved) {
    String id = item.optString("id");
    boolean chosen = id.equals(selectedId());
    LinearLayout box = vertical();
    box.setPadding(dp(14), dp(14), dp(14), dp(12));
    box.setBackground(MarketUi.shape(this, Color.WHITE, 18));
    LinearLayout titleRow = new LinearLayout(this);
    titleRow.setGravity(Gravity.CENTER_VERTICAL);
    TextView symbol =
        text(name(item).isEmpty() ? "人" : name(item).substring(0, 1), 18, MarketUi.ACCENT);
    symbol.setTypeface(null, Typeface.BOLD);
    symbol.setGravity(Gravity.CENTER);
    symbol.setBackground(MarketUi.shape(this, MarketUi.SOFT, 16));
    FrameLayout thumbnail = new FrameLayout(this);
    thumbnail.setBackground(MarketUi.shape(this, MarketUi.SOFT, 16));
    thumbnail.setClipToOutline(true);
    thumbnail.addView(symbol, new FrameLayout.LayoutParams(-1, -1));
    android.widget.ImageView cover = new android.widget.ImageView(this);
    cover.setScaleType(android.widget.ImageView.ScaleType.CENTER_CROP);
    cover.setContentDescription(name(item) + "封面");
    thumbnail.addView(cover, new FrameLayout.LayoutParams(-1, -1));
    titleRow.addView(thumbnail, new LinearLayout.LayoutParams(dp(42), dp(42)));
    images.load(cover, item.optString("cover", ""));
    LinearLayout labels = vertical();
    labels.setPadding(dp(10), 0, 0, 0);
    TextView title = text(name(item), 15, MarketUi.TEXT);
    title.setTypeface(null, Typeface.BOLD);
    title.setMaxLines(1);
    title.setEllipsize(TextUtils.TruncateAt.END);
    labels.addView(title);
    TextView author = text(item.optBoolean("local")?"本地私有 · 不会上传":item.optString("author", saved ? "本机已保存" : "人设市场"), 11, MarketUi.MUTED);
    author.setMaxLines(1);
    author.setEllipsize(TextUtils.TruncateAt.END);
    author.setPadding(0, dp(4), 0, 0);
    labels.addView(author);
    titleRow.addView(labels, new LinearLayout.LayoutParams(0, -2, 1));
    box.addView(titleRow);
    if (item.optBoolean("is_r18")) {
      TextView rating = text("R18 · 成人内容", 11, Color.rgb(154, 72, 27));
      rating.setPadding(dp(8), dp(3), dp(8), dp(3));
      rating.setBackground(MarketUi.shape(this, Color.rgb(255, 240, 228), 8));
      LinearLayout.LayoutParams badge = new LinearLayout.LayoutParams(-2, -2);
      badge.topMargin = dp(8);
      box.addView(rating, badge);
    }
    TextView summary = text(item.optString("summary", "暂无介绍"), 13, MarketUi.MUTED);
    summary.setMinLines(2);
    summary.setMaxLines(2);
    summary.setEllipsize(TextUtils.TruncateAt.END);
    if(!item.optBoolean("local"))box.addView(summary, MarketUi.spaced(this, -2, 10));
    TextView tags = text(tags(item.optJSONArray("tags")), 11, MarketUi.ACCENT);
    tags.setMaxLines(1);
    tags.setEllipsize(TextUtils.TruncateAt.END);
    if(!item.optBoolean("local"))box.addView(tags, MarketUi.spaced(this, -2, 8));
    TextView foot =
        text(
            saved ? (chosen ? "使用中" : "已保存 · 可离线选择") : item.optLong("imports") + " 次下载",
            11,
            MarketUi.MUTED);
    box.addView(foot, MarketUi.spaced(this, -2, 8));
    LinearLayout actions = new LinearLayout(this);
    TextView view = cardAction("查看人设", false),
        download =
            cardAction(
                saved ? (chosen ? "取消选择" : "使用") : (PersonaStore.contains(this, id) ? "已下载" : "下载"),
                true);
    actions.addView(view, new LinearLayout.LayoutParams(0, -2, 1));
    space(actions, 8);
    actions.addView(download, new LinearLayout.LayoutParams(0, -2, 1));
    box.addView(actions, MarketUi.spaced(this, -2, 12));
    if (!saved) {
      int icon = getResources().getIdentifier("ic_market_download", "drawable", getPackageName());
      if (icon != 0) {
        download.setCompoundDrawablesWithIntrinsicBounds(icon, 0, 0, 0);
        download.setCompoundDrawablePadding(dp(4));
      }
    }
    view.setOnClickListener(v -> detail(item, saved));
    if(saved&&item.optBoolean("local")){
      view.setText("编辑人设");view.setOnClickListener(v -> editLocal(item));
    }
    download.setEnabled(!downloading.contains(id));
    download.setAlpha(downloading.contains(id) ? .5f : 1);
    download.setOnClickListener(
        v -> {
          if (saved) {
            try {
              choose(chosen?"":id);
              render();
              toast(chosen ? "已取消人设，下一条消息更新角色附件" : userPersona()?"已选择用户人设，下一条消息随附件发送":"已选择 AI 人设，下一条消息随附件发送");
            } catch (Exception error) {
              toast(message(error));
            }
          } else importPersona(item);
        });
    if (saved)
      box.setOnLongClickListener(
          v -> {
            AlertDialog d =
                new AlertDialog.Builder(this)
                    .setTitle(item.optBoolean("local")?"删除本地私有人设？":"移除下载的人设？")
                    .setMessage(item.optBoolean("local")?"此人设仅保存在本机，删除后无法找回。正在使用它的角色选择也会取消；已有聊天记录不受影响。":"只移除本机副本；服务器仍保留时可以重新下载。已有聊天记录不受影响。")
                    .setNegativeButton("取消", null)
                    .setPositiveButton(
                        "移除",
                        (a, w) -> {
                          try {
                            PersonaStore.remove(this, id);
                            render();
                          } catch (Exception error) {
                            toast(message(error));
                          }
                        })
                    .create();
            d.setOnShowListener(a -> MiuiStyle.applyDialog(d));
            d.show();
            return true;
          });
    return box;
  }

  private void editLocal(JSONObject existing) {
    LinearLayout form=vertical();form.setPadding(dp(20),dp(8),dp(20),dp(12));
    EditText name=new EditText(this);name.setSingleLine(true);name.setTextSize(14);name.setHint("人设名称");
    name.setFilters(new android.text.InputFilter[]{new android.text.InputFilter.LengthFilter(80)});
    EditText prompt=new EditText(this);prompt.setTextSize(14);prompt.setHint("系统提示词：描述角色、背景和表达方式");prompt.setGravity(Gravity.TOP);
    prompt.setInputType(InputType.TYPE_CLASS_TEXT|InputType.TYPE_TEXT_FLAG_MULTI_LINE);prompt.setMinLines(5);prompt.setMaxLines(12);
    prompt.setFilters(new android.text.InputFilter[]{new android.text.InputFilter.LengthFilter(200000)});
    if(existing!=null){name.setText(existing.optString("title"));prompt.setText(existing.optString("prompt"));}
    form.addView(name);form.addView(prompt);
    TextView note=text("仅保存在本机，可分别选作 AI 或用户人设。长按本地列表中的卡片可删除。",12,MarketUi.MUTED);form.addView(note);
    ScrollView body=new ScrollView(this);body.addView(form);
    AlertDialog dialog=new AlertDialog.Builder(this).setTitle(existing==null?"新增本地人设":"编辑本地人设").setView(body).setNegativeButton("取消",null).setPositiveButton("保存",null).create();
    dialog.setOnShowListener(d->{MiuiStyle.applyDialog(dialog);dialog.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(v->{
      try{
        PersonaStore.saveLocal(this,existing==null?null:existing.optString("id"),name.getText().toString(),prompt.getText().toString());
        dialog.dismiss();showBrowse();switchTab(true);render();toast("已保存到本地人设列表");
      }catch(Exception error){toast(error.getMessage());}
    });});dialog.show();ShellTheme.watch(form);
  }

  private void detail(JSONObject item, boolean saved) {
    LinearLayout root = vertical();
    root.addView(header("人设详情", () -> showBrowse(), false));
    ScrollView body = new ScrollView(this);
    LinearLayout content = vertical();
    content.setPadding(dp(20), dp(8), dp(20), dp(20));
    body.addView(content);
    root.addView(body, new LinearLayout.LayoutParams(-1, 0, 1));
    TextView button = action(saved ? "使用此人设" : "下载并使用", true);
    LinearLayout footer = vertical();
    footer.setPadding(dp(20), dp(12), dp(20), dp(16));
    footer.addView(button);
    root.addView(footer);
    show(root, "detail");
    button.setOnClickListener(
        v -> {
          if (saved) {
            try {
              choose(item.optString("id"));
              showBrowse();
              toast(userPersona()?"已选择用户人设，下一条消息随附件发送":"已选择 AI 人设，下一条消息随附件发送");
            } catch (Exception error) {
              toast(message(error));
            }
          } else importPersona(item);
        });
    if (saved) {
      renderDetail(content, item);
      return;
    }
    content.addView(text("正在加载完整介绍…", 14, MarketUi.MUTED));
    button.setEnabled(false);
    execute(
        () -> {
          JSONObject data = api.get(MarketApi.personaPath(item.optString("id")));
          ui(
              () -> {
                if (root.getParent() == null) return;
                renderDetail(content, data);
                button.setEnabled(true);
                button.setOnClickListener(v -> importPersona(data));
              });
        },
        error -> {
          if (root.getParent() == null) return;
          content.removeAllViews();
          content.addView(text(message(error), 14, MarketUi.MUTED));
          TextView retry = action("重新加载", false);
          content.addView(retry, MarketUi.spaced(this, -2, 16));
          retry.setOnClickListener(v -> detail(item, false));
        });
  }

  private void renderDetail(LinearLayout content, JSONObject item) {
    content.removeAllViews();
    LinearLayout intro = panel(content);
    TextView title = text(name(item), 24, MarketUi.TEXT);
    title.setTypeface(null, Typeface.BOLD);
    intro.addView(title);
    intro.addView(
        text(item.optString("author", "人设市场"), 12, MarketUi.MUTED), MarketUi.spaced(this, -2, 12));
    intro.addView(
        text(tags(item.optJSONArray("tags")), 12, MarketUi.ACCENT), MarketUi.spaced(this, -2, 12));
    if (item.optBoolean("is_r18"))
      section(content, "成人内容 · R18", item.optString("r18_note", "仅适合成年人，请确认后再下载使用。"));
    section(
        content,
        "人设介绍",
        item.optString("detail", item.optString("description", item.optString("summary"))));
    section(content, "世界观", item.optString("worldview"));
    section(
        content,
        "提示词",
        item.optString(
            "prompt", item.optBoolean("public_prompt") ? "暂未提供提示词" : "下载后保存在本机，并作为后台人设附带发送。"));
    section(content, "使用说明", "人设和普通提示词独立选择。默认在下一次新对话中生效；官网模式仍使用原有设置附件，不替换用户正文。长按已下载卡片可移除。");
  }

  private LinearLayout panel(LinearLayout parent) {
    LinearLayout box = vertical();
    box.setPadding(dp(20), dp(20), dp(20), dp(20));
    box.setBackground(MarketUi.shape(this, Color.WHITE, 24));
    parent.addView(box, MarketUi.spaced(this, -2, 12));
    return box;
  }

  private void section(LinearLayout parent, String title, String value) {
    if (value == null || value.trim().isEmpty()) return;
    LinearLayout box = panel(parent);
    TextView head = text(title, 15, MarketUi.TEXT);
    head.setTypeface(null, Typeface.BOLD);
    box.addView(head);
    TextView body = text(value, 14, MarketUi.MUTED);
    body.setTextIsSelectable(true);
    box.addView(body, MarketUi.spaced(this, -2, 12));
  }

  private void importPersona(JSONObject item) {
    String id = item.optString("id");
    if (downloading.contains(id)) return;
    downloading.add(id);
    render();
    toast("正在下载人设…");
    execute(
        () -> {
          if (!item.optBoolean("public_prompt")) api.get(MarketApi.ROOT + "/auth/me");
          JSONObject data = api.get(MarketApi.personaPath(id) + "/config");
          data.put("id", id);
          if (data.optString("name").isEmpty()) data.put("name", name(item));
          boolean changed = PersonaStore.savePersona(this, data,!userPersona());
          if(userPersona())InformationStore.select(this,id);
          ui(
              () -> {
                downloading.remove(id);
                render();
                toast("已下载并选中：" + selectedTitle() + (userPersona()?"，用户人设将在下一条消息随附件发送":"，下一次新对话生效"));
              });
          if (changed)
            try {
              api.post(MarketApi.personaPath(id) + "/usage", new JSONObject());
            } catch (Exception ignored) {
              /* Analytics cannot undo a durable import. */
            }
        },
        error -> {
          downloading.remove(id);
          render();
          if (error instanceof MarketApi.Failure && ((MarketApi.Failure) error).status == 401) {
            pendingImport = item;
            account();
          } else toast(message(error));
        });
  }

  private void account() {
    LinearLayout root = vertical();
    root.addView(
        header(
            "市场账号",
            () -> {
              pendingImport = null;
              if (onboardingMarketLogin()) finish();
              else showBrowse();
            },
            false));
    ScrollView sc = new ScrollView(this);
    LinearLayout content = vertical();
    content.setPadding(dp(20), dp(8), dp(20), dp(20));
    sc.addView(content);
    root.addView(sc, new LinearLayout.LayoutParams(-1, 0, 1));
    show(root, "account");
    content.addView(text("正在确认登录状态…", 14, MarketUi.MUTED));
    execute(
        () -> {
          JSONObject me = api.get(MarketApi.ROOT + "/auth/me");
          ui(
              () -> {
                if (root.getParent() == null) return;
                user = me;
                renderAccount(content);
              });
        },
        error -> {
          if (root.getParent() == null) return;
          if (error instanceof MarketApi.Failure && ((MarketApi.Failure) error).status == 401) {
            session.forget();
            user = null;
            authForm(content, false);
          } else {
            content.removeAllViews();
            content.addView(text(message(error), 14, MarketUi.MUTED));
            TextView retry = action("重新检查", false);
            content.addView(retry, MarketUi.spaced(this, -2, 16));
            retry.setOnClickListener(v -> account());
          }
        });
  }

  private boolean onboardingMarketLogin() {
    return getIntent().getBooleanExtra("onboarding_market_login", false);
  }

  private void renderAccount(LinearLayout content) {
    if (authVerification != null) authVerification.cancel();
    content.removeAllViews();
    section(content, user.optString("display_name", "已登录"), user.optString("email"));
    section(content, "本机人设", "已下载 " + PersonaStore.list(this).length() + " 项；退出账号不会删除本机人设、提示词或会话。");
    if (pendingImport != null) {
      TextView resume = action("继续下载 " + name(pendingImport), true);
      content.addView(resume, MarketUi.spaced(this, -2, 16));
      resume.setOnClickListener(
          v -> {
            JSONObject item = pendingImport;
            pendingImport = null;
            showBrowse();
            importPersona(item);
          });
    }
    TextView logout = action("退出市场账号", false);
    content.addView(logout, MarketUi.spaced(this, -2, 16));
    logout.setOnClickListener(
        v -> {
          logout.setEnabled(false);
          execute(
              () -> {
                api.post(MarketApi.ROOT + "/auth/logout", new JSONObject());
                session.forget();
                ui(
                    () -> {
                      user = null;
                      authForm(content, false);
                    });
              },
              error -> {
                logout.setEnabled(true);
                toast(message(error));
              });
        });
  }

  private void authForm(LinearLayout content, boolean register) {
    if (authVerification != null) authVerification.cancel();
    content.removeAllViews();
    LinearLayout box = panel(content);
    TextView title = text(register ? "创建市场账号" : "登录人设市场", 21, MarketUi.TEXT);
    title.setTypeface(null, Typeface.BOLD);
    box.addView(title);
    box.addView(
        text("账号只用于人设市场，不会改变 DeepSeek 官网登录状态。", 13, MarketUi.MUTED), MarketUi.spaced(this, -2, 12));
    EditText
        email =
            field(
                box, register ? "邮箱" : "邮箱或用户名", InputType.TYPE_CLASS_TEXT | (register ? InputType.TYPE_TEXT_VARIATION_EMAIL_ADDRESS : InputType.TYPE_TEXT_VARIATION_NORMAL)),
        password =
            field(box, "密码", InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_PASSWORD),
        nickname = register ? field(box, "昵称", InputType.TYPE_CLASS_TEXT) : null;
    LinearLayout verificationRow = new LinearLayout(this);
    verificationRow.setGravity(Gravity.CENTER_VERTICAL);
    verificationRow.setPadding(dp(12), dp(10), dp(12), dp(10));
    MarketUi.clickable(verificationRow, MarketUi.BACKGROUND, 16);
    ProgressBar progress = new ProgressBar(this);
    progress.setIndeterminateTintList(android.content.res.ColorStateList.valueOf(MarketUi.ACCENT));
    verificationRow.addView(progress, new LinearLayout.LayoutParams(dp(18), dp(18)));
    TextView verify = text("正在进行安全验证…", 12, MarketUi.MUTED);
    verify.setPadding(dp(10), 0, 0, 0);
    verificationRow.addView(verify, new LinearLayout.LayoutParams(0, -2, 1));
    box.addView(verificationRow, MarketUi.spaced(this, -2, 12));
    TextView error = text("", 13, Color.rgb(183, 71, 50));
    box.addView(error, MarketUi.spaced(this, -2, 12));
    TextView submit = action(register ? "注册并登录" : "登录", true);
    box.addView(submit, MarketUi.spaced(this, -2, 8));
    TextView swap = action(register ? "已有账号？登录" : "没有账号？注册", false);
    content.addView(swap, MarketUi.spaced(this, -2, 16));
    swap.setOnClickListener(v -> authForm(content, !register));
    VerificationForm verification = new VerificationForm(box, verificationRow, verify, progress, submit);
    authVerification = verification;
    verificationRow.setOnClickListener(v -> verification.start());
    submit.setOnClickListener(
        v -> {
          if (!verification.active() || verification.submitting) return;
          String address = email.getText().toString().trim(),
              secret = password.getText().toString(),
              display = register ? nickname.getText().toString().trim() : "";
          if (address.isEmpty() || (register && !android.util.Patterns.EMAIL_ADDRESS.matcher(address).matches())) {
            error.setText(register ? "请填写有效邮箱" : "请填写邮箱或用户名");
            return;
          }
          if (secret.isEmpty() || (register && secret.length() < 8)) {
            error.setText(register ? "密码至少需要 8 个字符" : "请填写密码");
            return;
          }
          if (register && display.isEmpty()) {
            error.setText("请填写昵称");
            return;
          }
          final String token = verification.proof.take(System.currentTimeMillis());
          if (token.isEmpty()) {
            error.setText("安全验证正在刷新，请稍候再试");
            verification.start();
            return;
          }
          verification.submitting = true;
          verification.update();
          swap.setEnabled(false);
          error.setText(register ? "正在注册…" : "正在登录…");
          execute(
              () -> {
                JSONObject body = new JSONObject().put("email", address).put("password", secret).put("altcha", token);
                if (register) body.put("display_name", display);
                JSONObject data =
                    api.post(MarketApi.ROOT + "/auth/" + (register ? "register" : "login"), body);
                ui(
                    () -> {
                      if (!verification.active()) return;
                      password.setText("");
                      user = data;
                      renderAccount(content);
                      toast(register ? "注册成功" : "登录成功");
                    });
              },
              failure -> {
                if (!verification.active()) return;
                verification.submitting = false;
                swap.setEnabled(true);
                error.setText(message(failure));
                if (failure instanceof MarketApi.Failure && ((MarketApi.Failure) failure).status == 429)
                  verification.waitUntil = SystemClock.elapsedRealtime()
                      + Math.max(1, ((MarketApi.Failure) failure).retryAfter) * 1000L;
                // A server may have consumed the proof even when login fails. Never reuse it.
                verification.start();
              });
        });
    verification.start();
  }

  /** One background challenge per live form; never stores or logs account credentials. */
  private final class VerificationForm {
    final MarketVerification proof = new MarketVerification();
    final LinearLayout box, row;
    final TextView label, submit;
    final ProgressBar progress;
    final Runnable tick = () -> update();
    Future<?> task;
    boolean stopped, submitting;
    long waitUntil;
    VerificationForm(LinearLayout box, LinearLayout row, TextView label, ProgressBar progress, TextView submit) {
      this.box = box; this.row = row; this.label = label; this.progress = progress; this.submit = submit;
    }
    boolean active() {
      return !stopped && !destroyed && authVerification == this
          && "account".equals(screen) && box.isAttachedToWindow();
    }
    void cancel() {
      stopped = true;
      proof.begin(); // Invalidate any late result.
      main.removeCallbacks(tick);
      if (task != null) task.cancel(true);
    }
    void update() {
      main.removeCallbacks(tick);
      if (!active()) return;
      long remaining = Math.max(0, waitUntil - SystemClock.elapsedRealtime());
      if (!submitting && remaining == 0 && proof.expired(System.currentTimeMillis())) {
        start();
        return;
      }
      boolean ready = proof.ready(System.currentTimeMillis());
      submit.setEnabled(ready && !submitting && remaining == 0);
      submit.setAlpha(submit.isEnabled() ? 1f : 0.5f);
      progress.setVisibility(proof.solving() || submitting ? View.VISIBLE : View.GONE);
      row.setEnabled(!proof.solving() && !submitting && remaining == 0);
      label.setText(submitting ? "正在提交…" : remaining > 0
          ? "请求过于频繁，" + (remaining + 999) / 1000 + " 秒后点此重试"
          : proof.solving() ? "正在进行安全验证…" : ready ? "安全验证已就绪"
          : "验证待刷新 · 点此重试");
      if (remaining > 0 || ready) main.postDelayed(tick, 1000);
    }
    void start() {
      if (!active() || submitting || proof.solving()) return;
      if (SystemClock.elapsedRealtime() < waitUntil) { update(); return; }
      final int ticket = proof.begin();
      update();
      task = worker.submit(() -> {
        try {
          JSONObject challenge = api.get("/market/captcha/altcha");
          String result = MarketChallenge.solve(challenge);
          long expiry = challenge.getJSONObject("parameters").optLong("expiresAt") * 1000L;
          ui(() -> {
            if (!active() || !proof.complete(ticket, result, expiry)) return;
            update();
          });
        } catch (Exception error) {
          ui(() -> {
            if (!active() || !proof.fail(ticket)) return;
            if (error instanceof MarketApi.Failure && ((MarketApi.Failure) error).status == 429)
              waitUntil = SystemClock.elapsedRealtime() + Math.max(1, ((MarketApi.Failure) error).retryAfter) * 1000L;
            update();
            if (waitUntil <= SystemClock.elapsedRealtime()) label.setText("验证未完成 · 点此重试");
          });
        }
      });
    }
  }

  private EditText field(LinearLayout parent, String hint, int type) {
    EditText input = new EditText(this);
    input.setHint(hint);
    input.setSingleLine(true);
    input.setInputType(type);
    input.setTextSize(14);
    input.setTextColor(MarketUi.TEXT);
    input.setHintTextColor(MarketUi.MUTED);
    input.setPadding(dp(14), dp(14), dp(14), dp(14));
    input.setBackground(MarketUi.shape(this, MarketUi.BACKGROUND, 16));
    parent.addView(input, MarketUi.spaced(this, -2, 12));
    return input;
  }

  private interface Task {
    void run() throws Exception;
  }

  private interface Error {
    void accept(Exception error);
  }

  private void execute(Task work, Error failure) {
    if (destroyed) return;
    worker.execute(
        () -> {
          try {
            work.run();
          } catch (Exception error) {
            ui(() -> failure.accept(error));
          }
        });
  }

  private String message(Exception error) {
    if (error instanceof MarketApi.Failure) {
      MarketApi.Failure f = (MarketApi.Failure) error;
      return f.getMessage() + (f.retryAfter > 0 ? "（" + f.retryAfter + " 秒后可重试）" : "");
    }
    if (error instanceof java.net.SocketTimeoutException) return "连接超时，请稍后重试";
    if (error instanceof java.io.IOException) return "网络不可用，请检查连接；本机数据未改变";
    return error instanceof IllegalArgumentException ? error.getMessage() : "操作失败，请稍后重试；本机数据未改变";
  }

  private void toast(String value) {
    Toast.makeText(this, value, Toast.LENGTH_SHORT).show();
  }

  private String name(JSONObject item) {
    return item.optString("title", item.optString("name", "未命名人设"));
  }

  private String tags(JSONArray values) {
    StringBuilder s = new StringBuilder();
    if (values != null)
      for (int i = 0; i < Math.min(values.length(), 5); i++) {
        if (i > 0) s.append("  ");
        s.append('#').append(values.optString(i));
      }
    return s.toString();
  }

  private void space(LinearLayout row, int size) {
    row.addView(new View(this), new LinearLayout.LayoutParams(dp(size), 1));
  }
}
