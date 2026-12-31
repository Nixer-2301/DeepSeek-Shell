package com.local.deepseekshell;

import android.app.*;
import android.content.*;
import android.content.pm.PackageManager;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.Rect;
import android.net.Uri;
import android.os.*;
import android.provider.Settings;
import android.service.notification.NotificationListenerService;
import android.view.*;
import android.view.inputmethod.InputMethodManager;
import android.widget.*;
import java.util.*;
import rikka.shizuku.Shizuku;

/** Full-screen presentation only; model permissions remain in the native authority gate. */
public final class LocalToolsActivity extends Activity {
    private LinearLayout content,root;
    private ScrollView scroll;
    private TextView counts,backendLabel,searchCount,restoreTools;
    private EditText search;
    private final Map<String,Binding> bindings=new LinkedHashMap<>();
    private final Map<String,TextView> groupCounts=new LinkedHashMap<>();
    private final Handler handler=new Handler(Looper.getMainLooper());
    private final Runnable filter=()->render();
    private String query="";
    private boolean ready,changingSwitch,leaving,pendingListener,returningFromAuthorization;
    private long listenerDeadline;
    private final Runnable listenerPoll=()->continueListener();
    private final Runnable controlPoll=new Runnable(){public void run(){if(!leaving){refresh();handler.postDelayed(this,2000);}}};
    private boolean probingRoot;
    private static final int BG=0xfff4f6fa,INK=0xff222c3e,MUTED=0xff7a8496,BLUE=0xff416fe5;
    private static final class Binding {
        final LocalToolModules.Module module;final View row;final Switch toggle;final TextView status;
        Binding(LocalToolModules.Module m,View r,Switch s,TextView t){module=m;row=r;toggle=s;status=t;}
    }
    private int dp(int n){return MarketUi.dp(this,n);}
    private TextView text(String value,float size,int color){return MarketUi.text(this,value,size,color);}
    private void padding(View v,int l,int t,int r,int b){v.setPadding(dp(l),dp(t),dp(r),dp(b));}
    private LinearLayout vertical(){LinearLayout l=new LinearLayout(this);l.setOrientation(LinearLayout.VERTICAL);return l;}
    static boolean motionAllowed(){return UiMotion.enabled();}
    @Override public void onCreate(Bundle state){
        super.onCreate(state);
        getWindow().setStatusBarColor(BG);getWindow().setNavigationBarColor(BG);
        getWindow().setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE);
        getWindow().getDecorView().setSystemUiVisibility(View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR|View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR);
        if(Build.VERSION.SDK_INT>=30)getWindow().getInsetsController().setSystemBarsAppearance(
            WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS|WindowInsetsController.APPEARANCE_LIGHT_NAVIGATION_BARS,
            WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS|WindowInsetsController.APPEARANCE_LIGHT_NAVIGATION_BARS);
        build();ready=true;
        UiMotion.enterPage(this,root);
    }
    @Override public void onResume(){super.onResume();if(ready){refresh();handler.removeCallbacks(controlPoll);handler.post(controlPoll);if(!probingRoot){probingRoot=true;new Thread(()->{LocalToolControl.probeRoot();runOnUiThread(()->{probingRoot=false;if(!leaving&&!isFinishing())refresh();});},"shell-root-status").start();}if(pendingListener)continueListener();}}
    @Override public void onPause(){handler.removeCallbacks(listenerPoll);handler.removeCallbacks(controlPoll);super.onPause();}
    @Override public void onDestroy(){handler.removeCallbacksAndMessages(null);if(root!=null)root.animate().cancel();super.onDestroy();}
    @Override public void onBackPressed(){finish();}
    @Override public void finish(){
        if(leaving)return;leaving=true;
        if(search!=null)((InputMethodManager)getSystemService(INPUT_METHOD_SERVICE)).hideSoftInputFromWindow(search.getWindowToken(),0);
        if(root!=null)UiMotion.exit(root,()->closePage());else closePage();
    }
    private void closePage(){super.finish();UiMotion.noSystemTransition(this);}
    private ImageButton icon(String kind,String description){
        ImageButton v=MarketUi.icon(this,kind,description);MarketUi.clickable(v,Color.TRANSPARENT,24);return v;
    }
    private void feedback(View v){
        v.setOnTouchListener((view,event)->{
            if(motionAllowed()){
                int a=event.getActionMasked();
                if(a==MotionEvent.ACTION_DOWN)UiMotion.press(view,true);
                else if(a==MotionEvent.ACTION_UP||a==MotionEvent.ACTION_CANCEL)UiMotion.press(view,false);
            }
            return false;
        });
    }
    private void build(){
        root=vertical();root.setBackgroundColor(BG);
        int width=(int)(getResources().getDisplayMetrics().widthPixels/getResources().getDisplayMetrics().density);
        final int gutter=Math.max(18,(width-720)/2);
        root.setOnApplyWindowInsetsListener((v,i)->{
            v.setPadding(dp(gutter)+i.getSystemWindowInsetLeft(),i.getSystemWindowInsetTop(),dp(gutter)+i.getSystemWindowInsetRight(),i.getSystemWindowInsetBottom());return i;
        });
        padding(root,gutter,0,gutter,0);
        LinearLayout header=new LinearLayout(this);header.setGravity(Gravity.CENTER_VERTICAL);padding(header,0,6,0,6);
        ImageButton back=icon("back","返回");back.setOnClickListener(v->finish());feedback(back);header.addView(back,new LinearLayout.LayoutParams(dp(48),dp(48)));
        TextView title=text("本地工具",21,INK);title.setTypeface(null,Typeface.BOLD);padding(title,8,0,0,0);
        header.addView(title,new LinearLayout.LayoutParams(0,-2,1));
        TextView notices=text("执行通知",12,BLUE);padding(notices,8,12,8,12);notices.setOnClickListener(v->{if(Build.VERSION.SDK_INT>=33&&checkSelfPermission(android.Manifest.permission.POST_NOTIFICATIONS)!=PackageManager.PERMISSION_GRANTED)requestPermissions(new String[]{android.Manifest.permission.POST_NOTIFICATIONS},14502);else startActivity(new Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS).putExtra(Settings.EXTRA_APP_PACKAGE,getPackageName()));});feedback(notices);header.addView(notices);
        ImageButton help=icon("info","本地工具使用说明");help.setOnClickListener(v->instructions());feedback(help);
        // The shared icon set does not contain an information glyph; use a locally drawn one.
        help.setImageDrawable(new InfoIcon(this));header.addView(help,new LinearLayout.LayoutParams(dp(48),dp(48)));root.addView(header);
        TextView intro=text("让模型使用手机能力，由你决定每一项权限。",12,MUTED);padding(intro,8,0,0,4);root.addView(intro);
        LinearLayout searchBar=new LinearLayout(this);searchBar.setGravity(Gravity.CENTER_VERTICAL);padding(searchBar,8,0,6,0);searchBar.setBackground(MarketUi.shape(this,Color.WHITE,18));
        ImageButton glass=icon("search","搜索工具");glass.setFocusable(false);glass.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);searchBar.addView(glass,new LinearLayout.LayoutParams(dp(36),dp(48)));
        search=new EditText(this);search.setSingleLine(true);search.setTextSize(14);search.setTextColor(INK);search.setHintTextColor(MUTED);search.setHint("搜索工具或功能");search.setContentDescription("搜索工具或功能");search.setBackgroundColor(Color.TRANSPARENT);padding(search,4,0,4,0);
        search.setImeOptions(android.view.inputmethod.EditorInfo.IME_ACTION_SEARCH);
        searchBar.addView(search,new LinearLayout.LayoutParams(0,dp(50),1));
        ImageButton clear=icon("clear","清除搜索");clear.setVisibility(View.GONE);clear.setOnClickListener(v->search.setText(""));searchBar.addView(clear,new LinearLayout.LayoutParams(dp(44),dp(48)));
        glass.setOnClickListener(v->{search.requestFocus();((InputMethodManager)getSystemService(INPUT_METHOD_SERVICE)).showSoftInput(search,InputMethodManager.SHOW_IMPLICIT);});
        root.addView(searchBar);
        searchCount=text("",11,MUTED);padding(searchCount,8,10,8,0);searchCount.setVisibility(View.GONE);root.addView(searchCount);
        search.addTextChangedListener(new android.text.TextWatcher(){
            public void beforeTextChanged(CharSequence s,int start,int count,int after){}
            public void onTextChanged(CharSequence s,int start,int before,int count){query=s.toString().trim().toLowerCase(Locale.ROOT);clear.setVisibility(s.length()==0?View.GONE:View.VISIBLE);handler.removeCallbacks(filter);handler.postDelayed(filter,120);}
            public void afterTextChanged(android.text.Editable e){}
        });
        search.setOnEditorActionListener((v,id,event)->{if(id==android.view.inputmethod.EditorInfo.IME_ACTION_SEARCH){handler.removeCallbacks(filter);render();((InputMethodManager)getSystemService(INPUT_METHOD_SERVICE)).hideSoftInputFromWindow(search.getWindowToken(),0);search.clearFocus();return true;}return false;});
        scroll=new ScrollView(this);scroll.setClipToPadding(true);scroll.setVerticalScrollBarEnabled(false);scroll.setFillViewport(true);padding(scroll,0,14,0,24);
        content=vertical();scroll.addView(content);root.addView(scroll,new LinearLayout.LayoutParams(-1,0,1));setContentView(root);
        render();root.setFocusableInTouchMode(true);root.requestFocus();
    }
    private void instructions(){
        scroll.smoothScrollTo(0,0);Toast.makeText(this,"开关仅开放模型能力；系统权限仍按需申请。执行确认支持仅一次或当前会话授权，关闭任一模块会撤销会话授权。",Toast.LENGTH_LONG).show();
    }
    private void render(){
        if(content==null||isFinishing()||leaving)return;
        content.removeAllViews();bindings.clear();groupCounts.clear();
        LinearLayout summary=vertical();padding(summary,18,16,18,16);summary.setBackground(MarketUi.shape(this,0xffeaf0ff,22));
        TextView caption=text("按需开启 · 操作由你确认",11,BLUE);summary.addView(caption);
        counts=text("",16,INK);counts.setTypeface(null,Typeface.BOLD);padding(counts,0,6,0,10);summary.addView(counts);
        restoreTools=text("查看备份中的工具开关",13,BLUE);restoreTools.setMinHeight(dp(44));
        restoreTools.setGravity(Gravity.CENTER_VERTICAL);restoreTools.setOnClickListener(v->reviewTools());summary.addView(restoreTools);
        backendLabel=text("",12,BLUE);backendLabel.setMinHeight(dp(44));backendLabel.setGravity(Gravity.CENTER_VERTICAL);
        backendLabel.setContentDescription("Root 与 Shizuku 实时授权状态");summary.addView(backendLabel);
        LinearLayout services=new LinearLayout(this);inlineAction(services,"Shizuku",()->backend());inlineAction(services,"Root",()->{getSharedPreferences(LocalToolCatalog.PREFS,0).edit().putString("backend","root").apply();ToolSessionAuthorization.revokeAll();new Thread(()->{LocalToolControl.probeRoot();runOnUiThread(()->refresh());},"shell-root-authorize").start();});inlineAction(services,"悬浮窗",()->{if(!LocalToolOverlay.allowed(this))startActivity(new Intent(Settings.ACTION_MANAGE_OVERLAY_PERMISSION,Uri.parse("package:"+getPackageName())));});summary.addView(services);
        TextView revoke=text("撤销本次会话授权",12,BLUE);padding(revoke,0,10,0,10);revoke.setOnClickListener(v->{ToolSessionAuthorization.revokeAll();Toast.makeText(this,"已撤销；后续危险操作将逐次询问",0).show();});summary.addView(revoke);content.addView(summary);
        int matched=0;
        LinkedHashSet<String> sections=new LinkedHashSet<>();for(LocalToolModules.Module m:LocalToolModules.ALL.values())sections.add(m.section);
        for(String section:sections){
            List<LocalToolModules.Module> modules=new ArrayList<>();for(LocalToolModules.Module m:LocalToolModules.ALL.values())if(!"stickers".equals(m.id)&&m.section.equals(section)&&(query.isEmpty()||m.matches(query)))modules.add(m);
            if(modules.isEmpty())continue;matched+=modules.size();
            TextView heading=text(section,13,MUTED);heading.setTypeface(null,Typeface.BOLD);padding(heading,8,24,8,10);content.addView(heading);
            LinearLayout card=vertical();card.setBackground(MarketUi.shape(this,Color.WHITE,22));card.setClipToOutline(true);content.addView(card);
            for(int i=0;i<modules.size();i++){
                if(i>0){View line=new View(this);line.setBackgroundColor(0xfff0f2f6);LinearLayout.LayoutParams lp=new LinearLayout.LayoutParams(-1,dp(1));lp.setMargins(dp(18),0,dp(18),0);card.addView(line,lp);}
                addTool(card,modules.get(i));
            }
        }
        searchCount.setVisibility(query.isEmpty()?View.GONE:View.VISIBLE);searchCount.setText("找到 "+matched+" 个能力模块");
        if(matched==0){TextView empty=text("没有找到相关工具\n换一个名称或功能试试",14,MUTED);empty.setGravity(Gravity.CENTER);padding(empty,12,44,12,44);content.addView(empty);}
        TextView off=text("关闭全部本地工具",13,MUTED);off.setGravity(Gravity.CENTER);off.setMinHeight(dp(52));MarketUi.clickable(off,BG,18);feedback(off);
        LinearLayout.LayoutParams footer=new LinearLayout.LayoutParams(-1,-2);footer.setMargins(0,dp(20),0,0);content.addView(off,footer);
        off.setOnClickListener(v->{android.content.SharedPreferences.Editor edit=getSharedPreferences(LocalToolCatalog.PREFS,0).edit();for(String key:LocalToolCatalog.ENTRIES.keySet())edit.putBoolean("enabled."+key,false);edit.apply();ToolSessionAuthorization.revokeAll();pendingListener=false;handler.removeCallbacks(listenerPoll);refresh();});
        refresh();scroll.scrollTo(0,0);
    }
    private void reviewTools(){
        Set<String> pending=LocalToolModules.pendingRestore(this);
        if(pending.isEmpty()){refresh();return;}
        LinearLayout rows=vertical();padding(rows,20,8,20,4);
        rows.addView(text("只恢复勾选的工具。模型可获取工具读取的内容。系统权限和会话授权不会从备份恢复。",13,MUTED));
        Map<CheckBox,List<String>> choices=new LinkedHashMap<>();
        for(LocalToolModules.Module module:LocalToolModules.ALL.values()){
            List<String> names=new ArrayList<>(),titles=new ArrayList<>();
            for(LocalToolCatalog.Entry tool:module.tools)if(pending.contains(tool.name)){
                names.add(tool.name);titles.add(LocalToolPresentation.title(tool.name));
            }
            if(names.isEmpty())continue;
            CheckBox box=new CheckBox(this);box.setText(module.title);box.setMinHeight(dp(44));
            if(module.listener()&&LocalToolNotifications.state(this)!=LocalToolNotifications.State.READY){
                box.setEnabled(false);box.setText(module.title+"（请在列表中单独授权开启）");
            }
            rows.addView(box);rows.addView(text(android.text.TextUtils.join("、",titles),12,MUTED));
            choices.put(box,names);
        }
        ScrollView pane=new ScrollView(this);pane.addView(rows);
        AlertDialog dialog=new AlertDialog.Builder(this).setTitle("恢复本地工具开关").setView(pane)
            .setNegativeButton("稍后再说",null).setNeutralButton("全部跳过",(d,i)->finishToolReview(Collections.emptySet()))
            .setPositiveButton("开启所选",(d,i)->{
                Set<String> chosen=new HashSet<>();
                for(Map.Entry<CheckBox,List<String>> row:choices.entrySet())
                    if(row.getKey().isChecked())chosen.addAll(row.getValue());
                finishToolReview(chosen);
            }).show();
        MiuiStyle.applyDialog(dialog);
    }
    private void finishToolReview(Set<String> chosen){
        if(!LocalToolModules.finishRestore(this,chosen))Toast.makeText(this,"工具开关未能保存，请重试",0).show();
        refresh();
    }
    private void addTool(LinearLayout card,LocalToolModules.Module m){
        LinearLayout row=vertical();padding(row,18,12,12,12);LinearLayout top=new LinearLayout(this);top.setGravity(Gravity.CENTER_VERTICAL);
        LinearLayout copy=vertical();padding(copy,0,2,10,2);TextView name=text(m.title,15,INK);name.setTypeface(null,Typeface.BOLD);copy.addView(name);
        TextView detail=text(m.description,12,MUTED);padding(detail,0,6,0,0);copy.addView(detail);top.addView(copy,new LinearLayout.LayoutParams(0,-2,1));
        Switch toggle=new Switch(this);toggle.setContentDescription("启用 "+m.title);toggle.setShowText(false);toggle.setMinHeight(dp(48));toggle.setMinWidth(dp(48));toggle.setSwitchMinWidth(dp(38));toggle.setSplitTrack(false);
        toggle.setThumbDrawable(new SwitchThumb(this));toggle.setTrackDrawable(new SwitchTrack(this));toggle.setThumbTintList(ColorStateList.valueOf(Color.WHITE));toggle.setTrackTintList(null);toggle.setChecked(m.enabled(this)>0);padding(toggle,4,0,4,0);
        top.addView(toggle,new LinearLayout.LayoutParams(dp(52),-2));row.addView(top);LinearLayout bottom=new LinearLayout(this);bottom.setGravity(Gravity.CENTER_VERTICAL);
        TextView status=text("",11,MUTED);padding(status,0,8,8,0);bottom.addView(status,new LinearLayout.LayoutParams(0,-2,1));
        TextView manage=text("配置",12,BLUE);manage.setGravity(Gravity.CENTER);manage.setMinHeight(dp(44));padding(manage,12,0,8,0);MarketUi.clickable(manage,Color.TRANSPARENT,12);manage.setContentDescription("配置 "+m.title);manage.setOnClickListener(v->manageModule(m));feedback(manage);bottom.addView(manage);
        row.addView(bottom);card.addView(row);bindings.put(m.id,new Binding(m,row,toggle,status));MarketUi.clickable(copy,Color.WHITE,10);copy.setOnClickListener(v->toggle.setChecked(!toggle.isChecked()));
        toggle.setOnCheckedChangeListener((button,checked)->{
            if(changingSwitch)return;
            if(!checked){if(m.listener()){pendingListener=false;handler.removeCallbacks(listenerPoll);}try{LocalToolModules.set(this,m,false);}catch(Exception e){Toast.makeText(this,e.getMessage(),0).show();}refresh();return;}
            changingSwitch=true;button.setChecked(m.enabled(this)>0);changingSwitch=false;confirmModule(m);
        });
    }
    private void confirmModule(LocalToolModules.Module m){
        if(leaving||isFinishing())return;if(m.listener())beginListener();else activate(m);
    }
    private void activate(LocalToolModules.Module m){if(leaving||isFinishing()||isDestroyed())return;try{LocalToolModules.set(this,m,true);}catch(Exception e){Toast.makeText(this,e.getMessage(),0).show();}refresh();}
    private void beginListener(){
        if(leaving||isFinishing()||isDestroyed())return;
        LocalToolNotifications.State state=LocalToolNotifications.state(this);
        if(state==LocalToolNotifications.State.READY){activate(LocalToolModules.ALL.get("notifications_media"));return;}
        pendingListener=true;returningFromAuthorization=true;listenerDeadline=0;
        try{if(state==LocalToolNotifications.State.WAITING_FOR_SERVICE)LocalToolNotifications.rebind(this);startActivity(LocalToolNotifications.authorizationIntent(this));}
        catch(Exception e){pendingListener=false;Toast.makeText(this,"系统未能打开授权或重连服务，请稍后重试",1).show();}refresh();
    }
    private void continueListener(){
        handler.removeCallbacks(listenerPoll);if(!pendingListener||leaving||isFinishing())return;
        LocalToolNotifications.State state=LocalToolNotifications.state(this);
        if(state==LocalToolNotifications.State.READY){pendingListener=false;returningFromAuthorization=false;activate(LocalToolModules.ALL.get("notifications_media"));return;}
        if(returningFromAuthorization){returningFromAuthorization=false;if(state==LocalToolNotifications.State.NEEDS_AUTHORIZATION){pendingListener=false;Toast.makeText(this,"未获得通知访问授权，监听功能暂不可用",0).show();refresh();return;}LocalToolNotifications.rebind(this);}
        if(listenerDeadline==0)listenerDeadline=SystemClock.uptimeMillis()+15000;
        if(SystemClock.uptimeMillis()>=listenerDeadline){pendingListener=false;Toast.makeText(this,"监听服务仍未连接，功能暂不可用；可点击配置重连",1).show();refresh();return;}
        refresh();handler.postDelayed(listenerPoll,400);
    }
    private void manageModule(LocalToolModules.Module m){
        if(m.listener()){if(pendingListener){pendingListener=false;handler.removeCallbacks(listenerPoll);refresh();Toast.makeText(this,"已取消等待，未继续开启",0).show();}else confirmModule(m);return;}
        Binding binding=bindings.get(m.id);if(binding==null)return;LinearLayout row=(LinearLayout)binding.row;View previous=row.findViewWithTag("permissions");if(previous!=null){row.removeView(previous);return;}LinearLayout pane=vertical();pane.setTag("permissions");padding(pane,0,8,0,4);TextView contents=text(m.contents(),12,MUTED);pane.addView(contents);row.addView(pane);
        LinkedHashMap<String,Runnable> actions=new LinkedHashMap<>();
        for(LocalToolCatalog.Entry e:m.tools){
            if(e.group.equals("control"))actions.put("Root / Shizuku 与确认悬浮窗",()->backend());
            else if(e.group.equals("usage"))actions.put("使用情况访问",()->manage(e));
            else if(e.group.equals("files"))actions.put("授权文件夹",()->manage(e));
            else if(e.group.equals("library")){for(int index=0;index<3;index++){final int which=index;actions.put(new String[]{"照片访问","视频访问","音频访问"}[index],()->request(new String[]{Build.VERSION.SDK_INT>=33?"android.permission.READ_MEDIA_"+(which==0?"IMAGES":which==1?"VIDEO":"AUDIO"):"android.permission.READ_EXTERNAL_STORAGE"}));}}
            else for(String p:permissions(e))actions.put(permissionTitle(p),()->request(new String[]{p}));
        }
        if(actions.isEmpty())pane.addView(text("无需额外系统授权；执行时仍检查工具开关。",12,MUTED));for(Map.Entry<String,Runnable> action:actions.entrySet())inlineAction(pane,action.getKey(),action.getValue());UiMotion.enter(pane);
    }
    private void inlineAction(LinearLayout parent,String title,Runnable action){TextView v=text(title,12,BLUE);padding(v,12,10,12,10);v.setMinHeight(dp(44));v.setContentDescription(title);MarketUi.clickable(v,Color.TRANSPARENT,14);v.setOnClickListener(w->{try{action.run();}catch(Throwable e){Toast.makeText(this,"未能打开系统授权，请稍后重试",0).show();}});parent.addView(v);}
    private String permissionTitle(String p){
        if(p.endsWith("READ_CONTACTS"))return "读取联系人";if(p.endsWith("WRITE_CONTACTS"))return "修改联系人";if(p.endsWith("READ_CALENDAR"))return "读取日历";if(p.endsWith("WRITE_CALENDAR"))return "修改日历";
        if(p.endsWith("READ_SMS"))return "读取短信";if(p.endsWith("SEND_SMS"))return "发送短信";if(p.endsWith("CALL_PHONE"))return "直接拨打电话";if(p.endsWith("ACCESS_FINE_LOCATION"))return "精确位置";if(p.endsWith("ACCESS_COARSE_LOCATION"))return "大致位置";return "运动与活动识别";
    }
    private void refresh(){
        if(counts==null)return;int enabled=0;for(String key:LocalToolCatalog.ENTRIES.keySet())if(LocalToolCatalog.enabled(this,key))enabled++;
        restoreTools.setVisibility(LocalToolModules.pendingRestore(this).isEmpty()?View.GONE:View.VISIBLE);
        counts.setText((LocalToolModules.ALL.size()-(LocalToolModules.ALL.containsKey("stickers")?1:0))+" 个模块 · "+LocalToolCatalog.ENTRIES.size()+" 项工具，已开 "+enabled+" 项");
        backendLabel.setText("Shizuku："+(LocalToolControl.shizukuGranted()?"有":"无")+"    Root："+(LocalToolControl.rootGranted?"有":"无"));changingSwitch=true;
        for(Binding b:bindings.values()){int n=b.module.enabled(this),total=b.module.tools.size();b.toggle.setChecked(n>0);String state=n==0?"未开启":n==total?"已开启全部 "+total+" 项":"保留原设置：已开 "+n+" / "+total+" 项";
            if(b.module.listener())state=pendingListener?"正在等待授权或服务连接 · 点击配置取消":state+" · "+LocalToolNotifications.status(this);else if(b.module.dangerous())state+=" · 执行时确认或会话授权";b.status.setText(state);
        }changingSwitch=false;
    }
    private static final class SwitchTrack extends android.graphics.drawable.Drawable {
        private final android.graphics.Paint paint=new android.graphics.Paint(3);private final int inset,width,height;
        SwitchTrack(Context c){paint.setColor(0xffd9dfe9);inset=MarketUi.dp(c,3);width=MarketUi.dp(c,42);height=MarketUi.dp(c,25);}
        public void draw(android.graphics.Canvas canvas){Rect b=getBounds();canvas.drawRoundRect(b.left,b.top,b.right,b.bottom,b.height()/2f,b.height()/2f,paint);}
        @Override public boolean isStateful(){return true;}
        @Override protected boolean onStateChange(int[] states){boolean checked=false;for(int state:states)if(state==android.R.attr.state_checked)checked=true;paint.setColor(checked?BLUE:0xffd9dfe9);invalidateSelf();return true;}
        @Override public boolean getPadding(Rect out){out.set(inset,0,inset,0);return true;}
        public int getIntrinsicWidth(){return width;}public int getIntrinsicHeight(){return height;}
        public void setAlpha(int a){paint.setAlpha(a);}public void setColorFilter(android.graphics.ColorFilter f){paint.setColorFilter(f);}public int getOpacity(){return android.graphics.PixelFormat.TRANSLUCENT;}
    }
    /** Switch stretches drawable bounds vertically: draw a circle, not a stretched oval. */
    private static final class SwitchThumb extends android.graphics.drawable.Drawable {
        private final android.graphics.Paint paint=new android.graphics.Paint(3);private final int inset,width,height;
        SwitchThumb(Context c){paint.setColor(Color.WHITE);inset=MarketUi.dp(c,3);width=MarketUi.dp(c,24);height=MarketUi.dp(c,25);}
        public void draw(android.graphics.Canvas canvas){Rect b=getBounds();canvas.drawCircle(b.exactCenterX(),b.exactCenterY(),Math.max(0,Math.min(b.width(),b.height())/2f-inset),paint);}
        @Override public boolean getPadding(Rect out){out.set(inset,0,inset,0);return true;}
        public int getIntrinsicWidth(){return width;}public int getIntrinsicHeight(){return height;}
        public void setAlpha(int a){paint.setAlpha(a);}public void setColorFilter(android.graphics.ColorFilter f){paint.setColorFilter(f);}public int getOpacity(){return android.graphics.PixelFormat.TRANSLUCENT;}
    }
    private static final class InfoIcon extends android.graphics.drawable.Drawable {
        private final android.graphics.Paint paint=new android.graphics.Paint(3);private final int size;
        InfoIcon(Context c){size=MarketUi.dp(c,24);paint.setColor(BLUE);paint.setStrokeWidth(1.8f);paint.setStrokeCap(android.graphics.Paint.Cap.ROUND);}
        public void draw(android.graphics.Canvas canvas){int save=canvas.save();canvas.translate(getBounds().left,getBounds().top);canvas.scale(getBounds().width()/24f,getBounds().height()/24f);paint.setStyle(android.graphics.Paint.Style.STROKE);canvas.drawCircle(12,12,8.5f,paint);canvas.drawLine(12,11,12,16,paint);paint.setStyle(android.graphics.Paint.Style.FILL);canvas.drawCircle(12,7.6f,1,paint);canvas.restoreToCount(save);}
        public int getIntrinsicWidth(){return size;}public int getIntrinsicHeight(){return size;}
        public void setAlpha(int a){paint.setAlpha(a);}public void setColorFilter(android.graphics.ColorFilter f){paint.setColorFilter(f);}public int getOpacity(){return android.graphics.PixelFormat.TRANSLUCENT;}
    }
    static String[] permissions(LocalToolCatalog.Entry e){String n=e.name;if(n.equals("query_contacts"))return new String[]{"android.permission.READ_CONTACTS"};if(n.startsWith("contact_"))return n.equals("contact_update")?new String[]{"android.permission.READ_CONTACTS","android.permission.WRITE_CONTACTS"}:new String[]{"android.permission.WRITE_CONTACTS"};if(n.equals("calendar_query")||n.equals("calendar_list"))return new String[]{"android.permission.READ_CALENDAR"};if(n.startsWith("calendar_"))return new String[]{"android.permission.WRITE_CALENDAR"};if(n.equals("get_device_location"))return new String[]{"android.permission.ACCESS_COARSE_LOCATION","android.permission.ACCESS_FINE_LOCATION"};if(n.equals("sms_query"))return new String[]{"android.permission.READ_SMS"};if(n.equals("sms_send"))return new String[]{"android.permission.SEND_SMS"};if(n.equals("phone_call"))return new String[]{"android.permission.CALL_PHONE"};if(n.equals("read_device_sensor")&&Build.VERSION.SDK_INT>=29)return new String[]{"android.permission.ACTIVITY_RECOGNITION"};return new String[0];}
    private String status(LocalToolCatalog.Entry e){try{if(e.group.equals("control")){org.json.JSONObject s=LocalToolControl.status(this);return s.getString("backend").equals("root")?"Root 授权将在执行时确认":s.getBoolean("shizuku_granted")?"Shizuku：已就绪":s.getBoolean("shizuku_running")?"Shizuku：等待授权":"Shizuku：未运行";}if(e.group.equals("notifications")||e.group.equals("media"))return LocalToolNotifications.status(this);if(e.group.equals("files"))return "已授权目录："+LocalToolFiles.roots(this).length()+" 个";if(e.group.equals("usage")){LocalToolData.usagePermission(this);return "使用情况访问：已就绪";}String[] p=permissions(e);for(String permission:p)if(checkSelfPermission(permission)!=PackageManager.PERMISSION_GRANTED)return "需要系统授权";return p.length==0?"无需额外授权":"系统权限：已就绪";}catch(Exception ignored){return "系统访问：等待授权或服务连接";}}
    private void manage(LocalToolCatalog.Entry e){try{
        if(e.group.equals("control")){backend();return;}
        if(e.group.equals("notifications")||e.group.equals("media")){confirmModule(LocalToolModules.ALL.get("notifications_media"));return;}
        if(e.group.equals("usage")){startActivity(new Intent(Settings.ACTION_USAGE_ACCESS_SETTINGS));return;}
        if(e.group.equals("files")){Intent choose=new Intent(Intent.ACTION_OPEN_DOCUMENT_TREE);choose.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION|Intent.FLAG_GRANT_WRITE_URI_PERMISSION|Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION|Intent.FLAG_GRANT_PREFIX_URI_PERMISSION);startActivityForResult(choose,931);return;}
        if(e.group.equals("library")){request(new String[]{Build.VERSION.SDK_INT>=33?"android.permission.READ_MEDIA_IMAGES":"android.permission.READ_EXTERNAL_STORAGE"});return;}
        String[] permissions=permissions(e);if(permissions.length>0)request(permissions);else Toast.makeText(this,"本工具不需要额外 Android 运行时权限；执行时仍检查开关",Toast.LENGTH_SHORT).show();
    }catch(Exception error){Toast.makeText(this,"系统无法打开该设置："+error.getClass().getSimpleName(),Toast.LENGTH_LONG).show();}}
    private void request(String[] permissions){List<String> missing=new ArrayList<>();for(String p:permissions)if(checkSelfPermission(p)!=PackageManager.PERMISSION_GRANTED)missing.add(p);if(missing.isEmpty()){Toast.makeText(this,"所需系统权限已授予",Toast.LENGTH_SHORT).show();return;}requestPermissions(missing.toArray(new String[0]),932);}
    private void backend(){try{getSharedPreferences(LocalToolCatalog.PREFS,0).edit().putString("backend","shizuku").apply();ToolSessionAuthorization.revokeAll();if(!Shizuku.pingBinder()){Intent i=getPackageManager().getLaunchIntentForPackage("moe.shizuku.privileged.api");if(i==null){Toast.makeText(this,"未安装 Shizuku",0).show();return;}startActivity(i);}else if(!LocalToolControl.shizukuGranted())Shizuku.requestPermission(933);refresh();}catch(Throwable error){Toast.makeText(this,"Shizuku 未运行或尚未授权",0).show();}}
    @Override public void onActivityResult(int request,int result,Intent data){super.onActivityResult(request,result,data);if(request==931&&result==RESULT_OK&&data!=null&&data.getData()!=null){int flags=data.getFlags()&(Intent.FLAG_GRANT_READ_URI_PERMISSION|Intent.FLAG_GRANT_WRITE_URI_PERMISSION);try{getContentResolver().takePersistableUriPermission(data.getData(),flags);Toast.makeText(this,"已保存此目录授权；不会自动导入或上传文件",Toast.LENGTH_LONG).show();}catch(Exception error){Toast.makeText(this,"目录授权未保存",Toast.LENGTH_LONG).show();}}}
}
