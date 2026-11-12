package com.local.deepseekshell;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.ProgressDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.text.InputFilter;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.view.WindowInsets;
import android.widget.Button;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import android.widget.CheckBox;
import android.widget.ImageButton;
import org.json.JSONArray;
import org.json.JSONObject;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

public final class MemoryManagerActivity extends Activity {
    private static final int BACKUP_REQUEST = 8104;
    private static final int IMPORT_REQUEST = 8105;
    private final int accent = Color.rgb(49, 95, 239);
    private LinearLayout list;
    private TextView workspacePicker;
    private String selectedConversation="";
    private View pageView;private boolean leavingPage;
    @Override public void finish(){if(leavingPage)return;leavingPage=true;if(pageView==null){super.finish();UiMotion.noSystemTransition(this);}else UiMotion.exit(pageView,()->{super.finish();UiMotion.noSystemTransition(this);});}
    @Override protected void onDestroy(){if(pageView!=null)pageView.animate().cancel();super.onDestroy();}

    private int dp(int value) { return Math.round(value * getResources().getDisplayMetrics().density); }
    private GradientDrawable shape(int color, int stroke, int radius) {
        GradientDrawable result = new GradientDrawable();
        result.setColor(color);
        result.setCornerRadius(dp(radius));
        if (stroke != 0) result.setStroke(dp(1), stroke);
        return result;
    }
    private Button button(String label, boolean primary) {
        Button result = new Button(this);
        result.setText(label);
        result.setAllCaps(false);
        result.setTextSize(14);
        result.setTextColor(primary ? Color.WHITE : Color.rgb(42, 45, 52));
        result.setBackground(shape(primary ? accent : Color.WHITE, primary ? 0 : Color.rgb(222, 225, 231), 16));
        result.setMinHeight(dp(44));
        return result;
    }
    private TextView text(String value, int size, int color) {
        TextView result = new TextView(this);
        result.setText(value);
        result.setTextSize(size);
        result.setTextColor(color);
        return result;
    }
    private void toast(String value) { Toast.makeText(this, value == null ? "操作失败" : value, Toast.LENGTH_SHORT).show(); }

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        selectedConversation=getSharedPreferences("shell_memory_view_v1",0).getString("active","");
        setTitle("记忆");
        if (android.os.Build.VERSION.SDK_INT >= 21) {
            getWindow().setStatusBarColor(Color.rgb(245, 246, 248));
            getWindow().setNavigationBarColor(Color.rgb(245, 246, 248));
        }
        FrameLayout page = new FrameLayout(this);
        page.setBackgroundColor(Color.rgb(245, 246, 248));
        if (android.os.Build.VERSION.SDK_INT >= 20) page.setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() {
            @Override public WindowInsets onApplyWindowInsets(View view, WindowInsets insets) {
                view.setPadding(0, insets.getSystemWindowInsetTop(), 0, insets.getSystemWindowInsetBottom());
                return insets;
            }
        });
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        LinearLayout header = new LinearLayout(this);
        header.setGravity(Gravity.CENTER_VERTICAL);
        header.setPadding(dp(12), dp(10), dp(16), dp(8));
        ImageButton back = MarketUi.icon(this,"back","返回设置");
        MarketUi.clickable(back,Color.WHITE,16);
        back.setOnClickListener(view -> finish());
        header.addView(back, new LinearLayout.LayoutParams(dp(46), dp(46)));
        TextView title = text("记忆", 19, Color.rgb(25, 28, 34));
        title.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        title.setPadding(dp(12), 0, 0, 0);
        header.addView(title, new LinearLayout.LayoutParams(0, -2, 1));
        ImageButton vector=MarketUi.icon(this,"vector","向量 API");vector.setOnClickListener(v->configureRetrieval());header.addView(vector,new LinearLayout.LayoutParams(dp(44),dp(44)));
        ImageButton settings=MarketUi.icon(this,"settings","对话摘要与设置");settings.setOnClickListener(v->{if(selectedConversation.isEmpty())toast("先打开并选择一个对话");else configureWorkspace();});header.addView(settings,new LinearLayout.LayoutParams(dp(44),dp(44)));
        ImageButton more=MarketUi.icon(this,"more","记忆更多操作");more.setOnClickListener(v->{AlertDialog d=new AlertDialog.Builder(this).setTitle("记忆").setItems(new String[]{"导入记忆和 SKILL","导出记忆和 SKILL","记忆空间"},(x,w)->{if(w==0)importBackup();else if(w==1)exportBackup();else openSpace();}).show();MiuiStyle.applyDialog(d);});header.addView(more,new LinearLayout.LayoutParams(dp(44),dp(44)));
        root.addView(header, new LinearLayout.LayoutParams(-1, dp(66)));
        workspacePicker=text("",14,accent);workspacePicker.setPadding(dp(18),dp(12),dp(18),dp(12));workspacePicker.setMinHeight(dp(48));MarketUi.clickable(workspacePicker,Color.WHITE,16);workspacePicker.setOnClickListener(v->chooseWorkspace());root.addView(workspacePicker,new LinearLayout.LayoutParams(-1,-2));
        TextView space=MarketUi.action(this,"探索记忆空间",false);space.setContentDescription("打开记忆星图与文字空间");space.setOnClickListener(v->openSpace());root.addView(space,new LinearLayout.LayoutParams(-1,dp(44)));
        ScrollView scroll = new ScrollView(this);
        list = new LinearLayout(this);
        list.setOrientation(LinearLayout.VERTICAL);
        list.setPadding(dp(16), dp(4), dp(16), dp(88));
        scroll.addView(list, new ScrollView.LayoutParams(-1, -2));
        root.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1));
        page.addView(root, new FrameLayout.LayoutParams(-1, -1));
        Button add = button("+", true);
        add.setTextSize(30);
        add.setGravity(Gravity.CENTER);
        add.setBackground(shape(accent, 0, 32));
        add.setContentDescription("手动添加记忆");
        add.setElevation(dp(10));
        add.setOnClickListener(view -> edit(null, ""));
        FrameLayout.LayoutParams action = new FrameLayout.LayoutParams(dp(60), dp(60), Gravity.END | Gravity.BOTTOM);
        action.rightMargin = dp(18);
        action.bottomMargin = dp(18);
        page.addView(add, action);
        setContentView(page);
        pageView=page;UiMotion.enterPage(this,page);
        page.requestApplyInsets();
        refresh();
    }

    @Override protected void onResume() { super.onResume(); if (list != null) refresh(); }
    private void openSpace(){MemorySpaceDialog.show(this,selectedConversation);}

    private void refresh() {
        JSONObject profile=null;try{profile=MemoryStore.workspaces(this).optJSONObject(selectedConversation);}catch(Exception ignored){}
        if(profile==null)selectedConversation="";
        if(workspacePicker!=null)workspacePicker.setText("所属范围："+(profile==null?"全局记忆（跨对话）":profile.optString("title"))+"  ▾");
        list.removeAllViews();
        JSONArray items = new JSONArray(),allItems=MemoryStore.list(this);for(int at=0;at<allItems.length();at++){JSONObject item=allItems.optJSONObject(at);if(item!=null&&(selectedConversation.isEmpty()?!"conversation".equals(item.optString("scope")):selectedConversation.equals(item.optString("conversation"))))items.put(item);}
        if(profile!=null&&!profile.optString("summary").isEmpty()){TextView summary=text("对话摘要\n\n"+profile.optString("summary"),14,Color.rgb(65,70,80));summary.setPadding(dp(16),dp(16),dp(16),dp(16));summary.setBackground(shape(Color.WHITE,0,20));list.addView(summary,new LinearLayout.LayoutParams(-1,-2));}
        if (items.length() == 0) {
            TextView empty = text("尚无记忆，点击右下角添加", 15, Color.rgb(112, 117, 126));
            empty.setGravity(Gravity.CENTER);
            list.addView(empty, new LinearLayout.LayoutParams(-1, dp(160)));
            return;
        }
        for (int i = 0; i < items.length(); i++) {
            JSONObject item = items.optJSONObject(i);
            if (item != null) row(item);
        }
    }

    private void row(JSONObject item) {
        String id = item.optString("id");
        LinearLayout card = new LinearLayout(this);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(dp(14), dp(12), dp(12), dp(10));
        card.setBackground(shape(Color.WHITE, Color.rgb(226, 228, 233), 16));
        TextView content = text(item.optString("text"), 16, Color.rgb(28, 31, 37));
        card.addView(content, new LinearLayout.LayoutParams(-1, -2));
        String details=item.optString("subject")+(item.optString("topic").isEmpty()?"":" · "+item.optString("topic"));
        if(!details.isEmpty()){TextView tags=text(details,12,accent);tags.setPadding(0,dp(8),0,0);card.addView(tags);}
        JSONArray entities=item.optJSONArray("entities"),relations=item.optJSONArray("relations");StringBuilder structure=new StringBuilder();
        if(entities!=null)for(int i=0;i<entities.length();i++){JSONObject entity=entities.optJSONObject(i);if(entity!=null){if(structure.length()>0)structure.append("、");structure.append(entity.optString("name"));JSONArray aliases=entity.optJSONArray("aliases");if(aliases!=null&&aliases.length()>0){structure.append("（");for(int j=0;j<aliases.length();j++){if(j>0)structure.append(" / ");structure.append(aliases.optString(j));}structure.append("）");}}}
        if(structure.length()>0){TextView names=text("人物与事物："+structure,12,Color.GRAY);names.setPadding(0,dp(8),0,0);card.addView(names);}
        if(relations!=null)for(int i=0;i<relations.length();i++){JSONObject relation=relations.optJSONObject(i);if(relation!=null){TextView edge=text(relation.optString("from")+" → "+relation.optString("predicate")+" → "+relation.optString("to"),12,Color.GRAY);edge.setPadding(0,dp(4),0,0);card.addView(edge);}}
        LinearLayout footer = new LinearLayout(this);
        footer.setGravity(Gravity.CENTER_VERTICAL);
        footer.setPadding(0, dp(10), 0, 0);
        String at = ("conversation".equals(item.optString("scope"))?"对话记忆 · ":"全局记忆 · ")+new SimpleDateFormat("yyyy-MM-dd HH:mm", Locale.getDefault()).format(new Date(item.optLong("createdAt")));
        TextView date = text(at, 12, Color.rgb(116, 121, 130));
        footer.addView(date, new LinearLayout.LayoutParams(0, -2, 1));
        Button edit = button("编辑", false);
        edit.setOnClickListener(view -> edit(id, item.optString("text")));
        footer.addView(edit, new LinearLayout.LayoutParams(dp(70), dp(40)));
        TextView source = text("ai".equals(item.optString("source")) ? "AI 创建" : "手动添加", 12, Color.rgb(116, 121, 130));
        source.setGravity(Gravity.CENTER_VERTICAL | Gravity.END);
        footer.addView(source, new LinearLayout.LayoutParams(dp(74), dp(40)));
        card.addView(footer);
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(-1, -2);
        params.bottomMargin = dp(10);
        list.addView(card, params);
    }

    private void edit(String id, String initial) {
        EditText input = new EditText(this);
        input.setText(initial);
        input.setTextSize(15);
        input.setMinLines(4);
        input.setMaxLines(10);
        input.setGravity(Gravity.TOP | Gravity.START);
        input.setPadding(dp(16), dp(12), dp(16), dp(12));
        input.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_MULTI_LINE);
        input.setFilters(new InputFilter[]{new InputFilter.LengthFilter(4096)});
        input.setBackground(shape(Color.WHITE, Color.rgb(222, 225, 231), 16));
        LinearLayout form = new LinearLayout(this);
        form.setPadding(dp(20), dp(4), dp(20), dp(8));
        form.setOrientation(LinearLayout.VERTICAL);
        String[] target={selectedConversation};
        if(id!=null){JSONArray existing=MemoryStore.list(this);for(int i=0;i<existing.length();i++){JSONObject old=existing.optJSONObject(i);if(old!=null&&id.equals(old.optString("id")))target[0]=old.optString("conversation");}}
        Button destination=button("更改所属对话",false);destination.setOnClickListener(v->pickWorkspace(chosen->{target[0]=chosen;try{destination.setText(chosen.isEmpty()?"全局记忆（跨对话）":MemoryStore.workspaces(this).getJSONObject(chosen).optString("title"));}catch(Exception ignored){}}));form.addView(destination,new LinearLayout.LayoutParams(-1,dp(44)));
        form.addView(input, new LinearLayout.LayoutParams(-1, dp(180)));
        AlertDialog.Builder builder = new AlertDialog.Builder(this).setTitle(id == null ? "添加记忆" : "编辑记忆")
                .setView(form).setNegativeButton("取消", null).setPositiveButton("保存", null);
        if (id != null) builder.setNeutralButton("删除", (dialog, which) -> confirmDelete(id));
        AlertDialog dialog = builder.create();
        dialog.setOnShowListener(ignored -> dialog.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(view -> {
            try { MemoryStore.saveScoped(this, id, input.getText().toString(), "manual",target[0].isEmpty()?"global":"conversation",target[0]); dialog.dismiss(); refresh(); }
            catch (Exception error) { toast(error.getMessage()); }
        }));
        dialog.show();
        if (dialog.getWindow() != null) dialog.getWindow().setBackgroundDrawable(shape(Color.WHITE, 0, 24));
        ShellTheme.dialog(dialog);
    }

    private void confirmDelete(String id) {
        MiuiStyle.applyDialog(new AlertDialog.Builder(this).setTitle("删除记忆").setMessage("将删除此事实及其实体关系，并在下次发送新的快照。摘要是独立文本，若也包含这项信息，请同步编辑摘要。原聊天和已经发送的附件不会被撤回。")
                .setNegativeButton("取消", null).setPositiveButton("删除", (dialog, which) -> {
                    try { MemoryStore.delete(this, id); refresh(); }
                    catch (Exception error) { toast(error.getMessage()); }
                }).show());
    }

    private void configureRetrieval(){
        LinearLayout options=new LinearLayout(this);options.setOrientation(LinearLayout.VERTICAL);options.setPadding(dp(20),dp(8),dp(20),dp(16));
        AlertDialog dialog=new AlertDialog.Builder(this).setTitle("选择向量来源").setView(options).setNegativeButton("返回",null).create();
        Button local=button("本地模型 · Qwen3 Embedding 0.6B",false);local.setOnClickListener(v->{dialog.dismiss();configureLocalModel();});options.addView(local,new LinearLayout.LayoutParams(-1,dp(48)));
        Button custom=button("自配云端 API · OpenAI 兼容",false);custom.setOnClickListener(v->{dialog.dismiss();customProvider();});options.addView(custom,new LinearLayout.LayoutParams(-1,dp(48)));
        if(MemoryRecall.enabled(this)){Button off=button("关闭语义向量检索，仅本地关键词与实体",false);off.setOnClickListener(v->{MemoryRecall.setEnabled(this,false);dialog.dismiss();refresh();});options.addView(off,new LinearLayout.LayoutParams(-1,dp(48)));}
        dialog.show();MiuiStyle.applyDialog(dialog);
    }

    private void configureLocalModel(){
        boolean installed=LocalEmbeddingModel.installed(this);String message="模型："+LocalEmbeddingModel.ID+"\n约 379 MiB；Q4 量化的检索效果可能低于高精度版本。模型来自 Hugging Face 社区仓库，下载固定版本并校验 SHA-256。仅在 arm64 设备本机运行，记忆文本不会发送到模型服务；需要至少 900 MiB 可用内存。\n当前下载源："+LocalEmbeddingModel.sourceLabel(LocalEmbeddingModel.source(this));
        AlertDialog dialog=new AlertDialog.Builder(this).setTitle("本地向量模型").setMessage(message)
            .setNegativeButton("取消",null).setNeutralButton("选择下载源",null).setPositiveButton(installed?"启用":"下载并校验",null).create();
        dialog.setOnShowListener(ignored->{
            dialog.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(v->{dialog.dismiss();if(installed)confirmLocalProvider();else downloadLocalModel();});
            dialog.getButton(AlertDialog.BUTTON_NEUTRAL).setOnClickListener(v->{dialog.dismiss();chooseLocalModelSource();});
        });dialog.show();MiuiStyle.applyDialog(dialog);
    }

    private void chooseLocalModelSource(){
        String current=LocalEmbeddingModel.source(this);String[] sources={"Hugging Face 官方源","hf-mirror.com 镜像（中国大陆）"};
        AlertDialog dialog=new AlertDialog.Builder(this).setTitle("选择模型下载源")
            .setSingleChoiceItems(sources,LocalEmbeddingModel.SOURCE_MIRROR.equals(current)?1:0,(d,which)->{
                try{LocalEmbeddingModel.setSource(this,which==1?LocalEmbeddingModel.SOURCE_MIRROR:LocalEmbeddingModel.SOURCE_OFFICIAL);d.dismiss();configureLocalModel();}
                catch(Exception error){toast(error.getMessage());}
            }).setNegativeButton("取消",null).show();MiuiStyle.applyDialog(dialog);
    }

    private void downloadLocalModel(){
        LocalEmbeddingModel.DownloadJob job=new LocalEmbeddingModel.DownloadJob();ProgressDialog progress=new ProgressDialog(this);
        String sourceLabel=LocalEmbeddingModel.sourceLabel(LocalEmbeddingModel.source(this));progress.setTitle("下载本地向量模型");progress.setMessage("正在连接"+sourceLabel+"…");progress.setProgressStyle(ProgressDialog.STYLE_HORIZONTAL);progress.setMax(1000);progress.setProgress(0);progress.setCancelable(true);
        progress.setButton(DialogInterface.BUTTON_NEGATIVE,"取消",(dialog,which)->job.cancel());progress.setOnCancelListener(dialog->job.cancel());progress.show();progress.getButton(DialogInterface.BUTTON_NEGATIVE).setOnClickListener(v->{job.cancel();progress.setMessage("正在取消下载…");progress.getButton(DialogInterface.BUTTON_NEGATIVE).setEnabled(false);});
        Thread worker=new Thread(()->{
            try{
                LocalEmbeddingModel.download(getApplicationContext(),job,(received,total)->runOnUiThread(()->{
                    if(!progress.isShowing())return;progress.setProgress((int)Math.min(1000,received*1000/total));progress.setMessage("已下载 "+(received/1024/1024)+" / "+(total/1024/1024)+" MiB");
                }));
                runOnUiThread(()->{if(progress.isShowing())progress.dismiss();toast("本地模型已下载并通过 SHA-256 校验");configureLocalModel();});
            }catch(Exception error){
                String detail=error.getMessage();if(detail==null||detail.trim().isEmpty())detail=error.getClass().getSimpleName();
                detail=detail.replaceAll("(https?://[^\\s?]+)\\?[^\\s]+","$1");
                final String failure=detail;
                runOnUiThread(()->{
                    if(progress.isShowing())progress.dismiss();if(isFinishing()||isDestroyed())return;
                    new AlertDialog.Builder(MemoryManagerActivity.this).setTitle("模型下载失败")
                        .setMessage(failure).setPositiveButton("关闭",null).show();
                });
            }
        },"shell-local-embedding-download");worker.setDaemon(true);worker.start();
    }

    private void confirmLocalProvider(){
        AlertDialog dialog=new AlertDialog.Builder(this).setTitle("启用本地语义检索")
            .setMessage("本地模型仅在需要向量计算时载入，并在本次任务结束后释放。设备内存不足或不支持 arm64 时，检索会退回本地关键词与实体；模型不会自动下载或联网推理。")
            .setNegativeButton("取消",null).setPositiveButton("本机运行并开启",(d,w)->{
                try{MemoryVectorSettings.saveLocal(this);MemoryRecall.setEnabled(this,true);MemoryRecall.scheduleIndex(this);refresh();}
                catch(Exception error){toast(error.getMessage());}
            }).show();MiuiStyle.applyDialog(dialog);
    }

    private void confirmProvider(boolean custom){
        String destination="你填写的向量服务";try{if(custom)destination=MemoryVectorSettings.current(this).endpoint;}catch(Exception ignored){}
        AlertDialog dialog=new AlertDialog.Builder(this).setTitle("启用云端语义检索")
            .setMessage("记忆更新时会主动把已保存的记忆片段发送到 "+destination+" 建立索引；检索时复用索引并与本地关键词、实体关系混合排序。仅使用你填写的密钥，不读取聊天密钥或账号 Cookie。\n\n最多等待 250 秒，可停止取消；失败时回退本地检索。")
            .setNegativeButton("取消",null).setPositiveButton("同意并开启",(d,w)->{try{MemoryRecall.setEnabled(this,true);MemoryRecall.scheduleIndex(this);refresh();}catch(Exception e){toast(e.getMessage());}}).show();MiuiStyle.applyDialog(dialog);
    }
    private EditText field(LinearLayout form,String title,String value,boolean secret){TextView label=text(title,12,Color.GRAY);form.addView(label);EditText input=new EditText(this);input.setText(value);input.setTextSize(14);input.setSingleLine(true);input.setInputType(secret?InputType.TYPE_CLASS_TEXT|InputType.TYPE_TEXT_VARIATION_PASSWORD:InputType.TYPE_CLASS_TEXT|InputType.TYPE_TEXT_FLAG_NO_SUGGESTIONS);form.addView(input,new LinearLayout.LayoutParams(-1,dp(48)));return input;}
    private void customProvider(){
        android.content.SharedPreferences p=getSharedPreferences(MemoryVectorSettings.PREFS,0);LinearLayout form=new LinearLayout(this);form.setOrientation(LinearLayout.VERTICAL);form.setPadding(dp(20),dp(8),dp(20),dp(12));
        EditText endpoint=field(form,"完整 HTTPS 接口（包含 /embeddings）",p.getString("endpoint",""),false),model=field(form,"向量模型名",p.getString("model",""),false),key=field(form,"API Key（可选，仅保存在本机）",p.getString("key",""),true),dimensions=field(form,"输出维度（16～4096）",String.valueOf(p.getInt("dimensions",768)),false),query=field(form,"查询前缀（按模型要求，可留空）",p.getString("query_prefix",""),false),document=field(form,"文档前缀（可留空，支持 {topic}）",p.getString("document_prefix",""),false);
        ScrollView scroll=new ScrollView(this);scroll.addView(form);AlertDialog dialog=new AlertDialog.Builder(this).setTitle("自配云端向量 API").setView(scroll).setNegativeButton("取消",null).setPositiveButton("保存并继续",null).create();dialog.setOnShowListener(d->dialog.getButton(-1).setOnClickListener(v->{try{MemoryVectorSettings.Provider provider=MemoryVectorSettings.custom(endpoint.getText().toString(),model.getText().toString(),key.getText().toString(),Integer.parseInt(dimensions.getText().toString()),query.getText().toString(),document.getText().toString());MemoryVectorSettings.save(this,provider);dialog.dismiss();refresh();confirmProvider(true);}catch(Exception e){toast(e.getMessage());}}));dialog.show();MiuiStyle.applyDialog(dialog);
    }
    private void chooseWorkspace(){pickWorkspace(id->{selectedConversation=id;refresh();});}
    private void pickWorkspace(java.util.function.Consumer<String> selected){try{JSONObject all=MemoryStore.workspaces(this);java.util.ArrayList<String> ids=new java.util.ArrayList<>(),labels=new java.util.ArrayList<>();ids.add("");labels.add("全局记忆（跨对话）");for(java.util.Iterator<String> it=all.keys();it.hasNext();){String id=it.next();JSONObject p=all.getJSONObject(id);ids.add(id);labels.add(("api".equals(p.optString("mode"))?"API · ":"官网 · ")+p.optString("title"));}AlertDialog dialog=new AlertDialog.Builder(this).setTitle("选择所属对话").setItems(labels.toArray(new String[0]),(d,w)->selected.accept(ids.get(w))).setNegativeButton("取消",null).show();MiuiStyle.applyDialog(dialog);}catch(Exception e){toast(e.getMessage());}}
    private void configureWorkspace(){
        if(selectedConversation.isEmpty())return;
        try{String id=selectedConversation;JSONObject p=MemoryStore.workspaces(this).getJSONObject(id);LinearLayout form=new LinearLayout(this);form.setOrientation(LinearLayout.VERTICAL);form.setPadding(dp(20),dp(8),dp(20),dp(12));
            TextView notice=text("记忆首次作为附件发送，之后只在事实或摘要变化时重发。\n\n自动整理会使用当前 API 模型生成摘要、提取事实及实体关系，增加请求与费用；只处理这个对话，原始消息保留。默认约 24K 粗估 token 后整理，保留近期原文。官网模式不自动调用 API 整理。",13,Color.DKGRAY);form.addView(notice);
            CheckBox auto=new CheckBox(this);auto.setText("同意此对话自动整理旧消息");auto.setChecked(p.optBoolean("auto"));auto.setEnabled("api".equals(p.optString("mode")));form.addView(auto);
            CheckBox global=new CheckBox(this);global.setText("额外带入全局记忆（默认不带入）");global.setChecked(p.optBoolean("include_global"));form.addView(global);
            Button summary=button("查看 / 编辑摘要",false);summary.setOnClickListener(v->editSummary(id));form.addView(summary,new LinearLayout.LayoutParams(-1,dp(48)));
            AlertDialog dialog=new AlertDialog.Builder(this).setTitle(p.optString("title")+" · 记忆设置").setView(form).setNegativeButton("取消",null).setPositiveButton("保存",(d,w)->{try{MemoryWorkspace.configure(this,id,new JSONObject().put("auto",auto.isChecked()).put("include_global",global.isChecked()));refresh();}catch(Exception e){toast(e.getMessage());}}).show();MiuiStyle.applyDialog(dialog);
        }catch(Exception e){toast(e.getMessage());}
    }
    private void editSummary(String id){try{EditText input=new EditText(this);input.setText(MemoryStore.workspaces(this).getJSONObject(id).optString("summary"));input.setMinLines(6);input.setMaxLines(12);input.setGravity(Gravity.TOP);input.setTextSize(14);input.setInputType(InputType.TYPE_CLASS_TEXT|InputType.TYPE_TEXT_FLAG_MULTI_LINE);AlertDialog dialog=new AlertDialog.Builder(this).setTitle("对话摘要").setView(input).setNegativeButton("取消",null).setPositiveButton("保存",null).create();dialog.setOnShowListener(d->dialog.getButton(-1).setOnClickListener(v->{try{MemoryWorkspace.configure(this,id,new JSONObject().put("summary",input.getText().toString()));dialog.dismiss();refresh();}catch(Exception e){toast(e.getMessage());}}));dialog.show();MiuiStyle.applyDialog(dialog);}catch(Exception e){toast(e.getMessage());}}

    private void exportBackup() {
        Intent intent = new Intent(Intent.ACTION_CREATE_DOCUMENT);
        intent.addCategory(Intent.CATEGORY_OPENABLE);
        intent.setType("application/json");
        intent.putExtra(Intent.EXTRA_TITLE, "DeepSeek-Shell-Backup-" + new SimpleDateFormat("yyyyMMdd-HHmm", Locale.US).format(new Date()) + ".json");
        startActivityForResult(intent, BACKUP_REQUEST);
    }

    private void importBackup() {
        Intent intent = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        intent.addCategory(Intent.CATEGORY_OPENABLE);
        intent.setType("application/json");
        startActivityForResult(intent, IMPORT_REQUEST);
    }

    @Override protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (resultCode != RESULT_OK || data == null || data.getData() == null) return;
        if (requestCode == IMPORT_REQUEST) {
            try {
                byte[] bytes;
                try (InputStream input = getContentResolver().openInputStream(data.getData());
                     ByteArrayOutputStream output = new ByteArrayOutputStream()) {
                    if (input == null) throw new IllegalStateException("无法读取备份");
                    byte[] buffer = new byte[8192];
                    int count;
                    while ((count = input.read(buffer)) != -1) {
                        if (output.size() + count > 30 * 1024 * 1024) throw new IllegalArgumentException("备份文件超过 30 MB");
                        output.write(buffer, 0, count);
                    }
                    bytes = output.toByteArray();
                }
                JSONObject backup = new JSONObject(new String(bytes, StandardCharsets.UTF_8));
                if (backup.optInt("schema") != 1 || backup.optJSONArray("memories") == null ||
                        backup.optJSONArray("skills") == null) throw new IllegalArgumentException("不是支持的 Shell 备份");
                MiuiStyle.applyDialog(new AlertDialog.Builder(this).setTitle("导入备份")
                        .setMessage("将合并记忆和 SKILL；现有条目不会删除或覆盖。")
                        .setNegativeButton("取消", null)
                        .setPositiveButton("导入", (dialog, which) -> restoreBackup(backup)).show());
            } catch (Exception error) { toast("读取失败：" + error.getMessage()); }
            return;
        }
        if (requestCode != BACKUP_REQUEST) return;
        try {
            JSONObject backup = new JSONObject();
            backup.put("schema", 1).put("exportedAt", System.currentTimeMillis()).put("memories", MemoryStore.list(this)).put("memory_workspaces",MemoryStore.workspaces(this));
            JSONArray skills = SkillStore.list(this), exported = new JSONArray();
            for (int i = 0; i < skills.length(); i++) {
                JSONObject item = skills.optJSONObject(i);
                if (item == null) continue;
                JSONObject copy = new JSONObject(item.toString());
                copy.put("content", SkillStore.read(this, item.optString("id"), SkillStore.MAX_BYTES));
                exported.put(copy);
            }
            backup.put("skills", exported);
            try (OutputStream output = getContentResolver().openOutputStream(data.getData(), "wt")) {
                if (output == null) throw new IllegalStateException("无法写入备份文件");
                output.write(backup.toString(2).getBytes(StandardCharsets.UTF_8));
                output.flush();
            }
            toast("备份已保存");
        } catch (Exception error) { toast("导出失败：" + error.getMessage()); }
    }

    private void restoreBackup(JSONObject backup) {
        try {
            int memories = MemoryStore.importItems(this, backup.getJSONArray("memories"));
            if(backup.optJSONObject("memory_workspaces")!=null)MemoryWorkspace.importProfiles(this,backup.getJSONObject("memory_workspaces"));
            JSONArray skills = backup.getJSONArray("skills");
            if (skills.length() > 100) throw new IllegalArgumentException("备份中的 SKILL 数量无效");
            JSONArray existing = SkillStore.list(this);
            int imported = 0;
            for (int i = 0; i < skills.length(); i++) {
                JSONObject item = skills.optJSONObject(i);
                if (item == null) throw new IllegalArgumentException("备份 SKILL 格式无效");
                String id = item.optString("id");
                boolean exists = false;
                for (int j = 0; j < existing.length(); j++) {
                    JSONObject current = existing.optJSONObject(j);
                    if (current != null && id.equals(current.optString("id"))) { exists = true; break; }
                }
                if (exists) continue;
                if (!id.matches("[a-f0-9-]{36}")) throw new IllegalArgumentException("备份 SKILL ID 无效");
                SkillStore.save(this, id, item.optString("name"), item.getString("content"), item.optString("source", "import"));
                imported++;
            }
            refresh();
            toast("已导入 " + memories + " 条记忆、" + imported + " 个 SKILL");
        } catch (Exception error) { refresh(); toast("导入中止：" + error.getMessage()); }
    }
}
