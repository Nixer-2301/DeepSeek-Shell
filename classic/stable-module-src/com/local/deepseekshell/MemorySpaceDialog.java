package com.local.deepseekshell;

import android.app.*;
import android.graphics.Color;
import android.graphics.Typeface;
import android.os.Handler;
import android.os.Looper;
import android.view.*;
import android.widget.*;
import org.json.*;
import java.util.*;
import java.util.concurrent.*;

/** Local read-only explorer, scoped exactly like the visible memory list. */
final class MemorySpaceDialog {
    static void show(Activity owner,String conversation){new Explorer(owner,conversation).show();}
    private static final class Explorer {
        final Activity owner;final String conversation;final Dialog dialog;final ExecutorService worker=Executors.newSingleThreadExecutor();final Handler main=new Handler(Looper.getMainLooper());
        final FrameLayout stage;final TextView caption;final TextView stars,words;final UiMotion.DialogBounds bounds;MemorySpaceModel model;MemorySpaceView view;Future<?> task;boolean closed,full,text=true;long revision=-1;int generation;
        Explorer(Activity a,String c){owner=a;conversation=c;dialog=new Dialog(a);bounds=new UiMotion.DialogBounds(dialog,a);dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);LinearLayout root=MarketUi.vertical(a);root.setBackground(MarketUi.shape(a,0xff101723,24));root.setClipToOutline(true);
            LinearLayout header=new LinearLayout(a);header.setGravity(Gravity.CENTER_VERTICAL);header.setPadding(dp(8),dp(8),dp(8),dp(4));ImageButton back=icon("back","返回记忆");back.setOnClickListener(v->dialog.dismiss());header.addView(back,new LinearLayout.LayoutParams(dp(44),dp(44)));TextView title=label("记忆空间",19,0xffedf2fc);title.setTypeface(null,Typeface.BOLD);header.addView(title,new LinearLayout.LayoutParams(0,-2,1));ImageButton expand=icon("space","放大或还原记忆空间");expand.setOnClickListener(v->{full=!full;size();});header.addView(expand,new LinearLayout.LayoutParams(dp(44),dp(44)));root.addView(header);
            LinearLayout modes=new LinearLayout(a);modes.setPadding(dp(16),dp(6),dp(16),dp(6));modes.setGravity(Gravity.CENTER_VERTICAL);stars=chip("星图");words=chip("文字");TextView list=chip("可读列表");modes.addView(stars,new LinearLayout.LayoutParams(0,dp(40),1));modes.addView(words,new LinearLayout.LayoutParams(0,dp(40),1));modes.addView(list,new LinearLayout.LayoutParams(0,dp(40),1));stars.setOnClickListener(v->{text=false;if(view!=null)view.mode(false);modeColors();});words.setOnClickListener(v->{text=true;if(view!=null)view.mode(true);modeColors();});list.setOnClickListener(v->list());root.addView(modes);
            caption=label("正在整理本机视图…",11,0xff9ba9bf);caption.setPadding(dp(18),dp(5),dp(18),dp(8));root.addView(caption);stage=new FrameLayout(a);root.addView(stage,new LinearLayout.LayoutParams(-1,0,1));TextView reset=label("重置视角",12,0xffb8c9e8);reset.setGravity(Gravity.CENTER);reset.setMinHeight(dp(40));reset.setContentDescription("重置记忆空间视角");reset.setOnClickListener(v->{if(view!=null)view.reset();});root.addView(reset);dialog.setContentView(root);
            dialog.setOnDismissListener(d->{closed=true;bounds.close();generation++;main.removeCallbacksAndMessages(null);if(task!=null)task.cancel(true);worker.shutdownNow();});
        }
        int dp(int n){return MarketUi.dp(owner,n);}TextView label(String s,int size,int color){return MarketUi.text(owner,s,size,color);}
        ImageButton icon(String kind,String label){ImageButton b=MarketUi.icon(owner,kind,label);b.setColorFilter(0xffd3e0f7);MarketUi.clickable(b,0xff101723,16);return b;}
        TextView chip(String s){TextView v=label(s,13,0xffa5b9da);v.setGravity(Gravity.CENTER);MarketUi.clickable(v,0xff192336,14);return v;}
        void show(){dialog.show();Window w=dialog.getWindow();if(w!=null){w.setBackgroundDrawableResource(android.R.color.transparent);w.addFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);WindowManager.LayoutParams attrs=w.getAttributes();attrs.dimAmount=.35f;w.setAttributes(attrs);}bounds.size(false,false);UiMotion.dialog(dialog);load();main.postDelayed(poll,1600);}
        void size(){bounds.size(full,true);}
        final Runnable poll=new Runnable(){public void run(){if(closed)return;if(MemoryStore.revision(owner)!=revision)load();main.postDelayed(this,1600);}};
        void load(){if(task!=null&&!task.isDone())return;final int ticket=++generation;task=worker.submit(()->{try{long current=MemoryStore.revision(owner);JSONArray items=MemorySpaceModel.scoped(MemoryStore.list(owner),conversation);MemorySpaceModel data=MemorySpaceModel.build(items,MemoryRecall.cachedVectors(owner,items));if(current!=MemoryStore.revision(owner))return;main.post(()->{if(closed||ticket!=generation||owner.isFinishing())return;revision=current;model=data;MemorySpaceView next=new MemorySpaceView(owner,data);next.words=text;next.onSelect=index->detail(index);view=next;stage.removeAllViews();stage.addView(next,new FrameLayout.LayoutParams(-1,-1));stars.setEnabled(data.indexed>=2);stars.setAlpha(data.indexed>=2?1:.4f);stars.setContentDescription(data.indexed>=2?"切换记忆星图":"星图需至少两条真实向量索引；文字和列表始终可用");if(data.indexed<2){text=true;next.words=true;}caption.setText(data.nodes.size()+" 条记忆 · "+data.indexed+" 条已索引"+(data.indexed<2?"\n先通过记忆检索建立向量，再开启星图":" · "+data.clusters.size()+" 个近似主题\n语义降维仅作示意，连线来自明确关系；大小按关联数量"));modeColors();});}catch(Exception error){main.post(()->{if(!closed){caption.setText("当前空间暂不可用，记忆原文未改变");stars.setEnabled(false);}});}});}
        void modeColors(){stars.setTextColor(!text?0xffedf3ff:0xff91a4c2);words.setTextColor(text?0xffedf3ff:0xff91a4c2);}
        void list(){if(model==null)return;ScrollView scroll=new ScrollView(owner);LinearLayout content=MarketUi.vertical(owner);content.setPadding(dp(16),dp(8),dp(16),dp(16));scroll.addView(content);for(int i=0;i<model.nodes.size();i++){final int index=i;MemorySpaceModel.Node node=model.nodes.get(i);TextView row=MarketUi.text(owner,node.memory.optString("text"),14,MarketUi.TEXT);row.setPadding(dp(12),dp(12),dp(12),dp(12));MarketUi.clickable(row,Color.WHITE,14);row.setOnClickListener(v->detail(index));content.addView(row,new LinearLayout.LayoutParams(-1,-2));}AlertDialog d=new AlertDialog.Builder(owner).setTitle("记忆列表 · "+model.nodes.size()).setView(scroll).setNegativeButton("返回",null).show();MiuiStyle.applyDialog(d);}
        void detail(int index){if(model==null||index<0||index>=model.nodes.size())return;MemorySpaceModel.Node node=model.nodes.get(index);StringBuilder text=new StringBuilder(node.memory.optString("text"));JSONArray relations=node.memory.optJSONArray("relations");if(relations!=null&&relations.length()>0){text.append("\n\n明确关系（依据这条记忆）");for(int i=0;i<relations.length();i++){JSONObject r=relations.optJSONObject(i);if(r!=null)text.append("\n").append(r.optString("from")).append(" → ").append(r.optString("predicate")).append(" → ").append(r.optString("to"));}}text.append("\n\n").append(node.ai?"AI 保存":"手动保存").append(node.indexed?" · 已有本机向量索引":" · 尚未索引");TextView value=MarketUi.text(owner,text.toString(),14,MarketUi.TEXT);value.setTextIsSelectable(true);value.setPadding(dp(20),dp(10),dp(20),dp(20));ScrollView scroll=new ScrollView(owner);scroll.addView(value);AlertDialog d=new AlertDialog.Builder(owner).setTitle(node.label).setView(scroll).setPositiveButton("返回空间",null).show();MiuiStyle.applyDialog(d);}
    }
}
