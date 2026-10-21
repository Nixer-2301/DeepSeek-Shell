package com.local.deepseekshell;

import android.app.*;
import android.view.*;
import android.widget.*;
import java.util.*;
import org.json.*;

/** One base preset plus optional two-file writing style. No draft mutation on cancel. */
public final class PromptMultiPicker {
  private static final Map<Spinner,Binding> BINDINGS=new WeakHashMap<>();
  static final class Binding {final Switch enabled;final RadioButton local;final JSONObject draft;Binding(Switch e,RadioButton l,JSONObject d){enabled=e;local=l;draft=d;}}
  public static void bind(Spinner spinner,Switch enabled,RadioButton local,JSONObject draft){
    BINDINGS.put(spinner,new Binding(enabled,local,draft));
    spinner.setContentDescription("预注入提示词（可多选）");
  }
  private static LinearLayout badge(Activity a){LinearLayout hint=new LinearLayout(a);hint.setGravity(Gravity.CENTER_VERTICAL);
      ImageView logo=new ImageView(a);logo.setContentDescription("DeepSeek");
      // Android requires explicit separators between SVG arc flags; use the normalized compiled resource.
      try{int resource=a.getResources().getIdentifier("shell_prompt_deepseek","drawable",a.getPackageName());if(resource!=0)logo.setImageDrawable(a.getResources().getDrawable(resource,a.getTheme()));}catch(android.content.res.Resources.NotFoundException unavailable){/* A decoration must never prevent opening prompt settings. */}
      hint.addView(logo,new LinearLayout.LayoutParams(MarketUi.dp(a,22),MarketUi.dp(a,22)));hint.addView(MarketUi.text(a,"（可多选）",12,MarketUi.MUTED));return hint;
  }
  public static boolean show(Spinner spinner){
    Binding b=BINDINGS.get(spinner);if(b==null||!spinner.isEnabled())return false;Activity a=(Activity)spinner.getContext();
    int writing=-1;for(int i=0;i<spinner.getCount();i++)if("模型文笔提升".equals(String.valueOf(spinner.getItemAtPosition(i))))writing=i;
    final int writingIndex=writing;final int[] base={spinner.getSelectedItemPosition()==writing?0:spinner.getSelectedItemPosition()};
    LinearLayout body=new LinearLayout(a);body.setOrientation(LinearLayout.VERTICAL);body.setPadding(18,12,18,12);RadioGroup group=new RadioGroup(a);
    for(int i=0;i<spinner.getCount();i++){if(i==writing)continue;RadioButton row=new RadioButton(a);row.setId(1000+i);row.setText(String.valueOf(spinner.getItemAtPosition(i)));row.setTextSize(14);row.setMinHeight(MarketUi.dp(a,46));group.addView(row);if(i==base[0])row.setChecked(true);}
    group.setOnCheckedChangeListener((g,id)->base[0]=id-1000);body.addView(group);
    LinearLayout writingRow=new LinearLayout(a);writingRow.setGravity(Gravity.CENTER_VERTICAL);CheckBox extra=new CheckBox(a);extra.setText("模型文笔提升");extra.setTextSize(14);extra.setMinHeight(MarketUi.dp(a,48));extra.setChecked(b.draft.optBoolean("promptWritingEnabled")||spinner.getSelectedItemPosition()==writing);writingRow.addView(extra,new LinearLayout.LayoutParams(0,-2,1));writingRow.addView(badge(a));body.addView(writingRow);
    TextView note=MarketUi.text(a,"基础预设可搭配文笔提升；文笔提升以两个独立附件随本次问题发送。",12,MarketUi.MUTED);body.addView(note);
    ScrollView scroll=new ScrollView(a);scroll.addView(body);AlertDialog dialog=new AlertDialog.Builder(a).setTitle("预注入提示词 · 可多选").setView(scroll).setNegativeButton("取消",null).setPositiveButton("确定",(d,w)->{try{int chosen=base[0]==0&&extra.isChecked()&&writingIndex>=0?writingIndex:base[0];spinner.setSelection(chosen);b.local.setChecked(false);b.enabled.setChecked(chosen>0||extra.isChecked());b.draft.put("promptWritingEnabled",extra.isChecked()).put("promptWritingToken",UUID.randomUUID().toString()).put("promptSelectionChanged",true);}catch(Exception error){Toast.makeText(a,"提示词选择未保存",Toast.LENGTH_SHORT).show();}}).show();MiuiStyle.applyDialog(dialog);return true;
  }
}
