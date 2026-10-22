package com.local.deepseekshell;

import android.app.Activity;
import android.app.AlertDialog;
import android.os.SystemClock;
import android.text.Editable;
import android.text.InputFilter;
import android.text.TextWatcher;
import android.view.Gravity;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import java.util.UUID;

/** One explicit text submission; never collects conversation, logs, cookies or API configuration. */
final class AppFeedback {
    private AppFeedback() {}
    interface Sender { String submit(String message,String key) throws Exception; }
    static final class Submission {
        boolean busy,accepted;
        long retryAt;
        String lastText,key;
    }
    private static final FeedbackApi API=new FeedbackApi();
    private static final Submission SESSION=new Submission();

    static void show(Activity activity) {
        show(activity,API::submit,SESSION);
    }

    static AlertDialog show(Activity activity,Sender sender) {
        return show(activity,sender,new Submission());
    }

    static AlertDialog show(Activity activity,Sender sender,Submission submission) {
        if(activity.isFinishing() || activity.isDestroyed()) return null;
        if(submission.busy) {
            Toast.makeText(activity,"上一条反馈仍在提交，请稍候再打开",Toast.LENGTH_LONG).show();
            return null;
        }
        LinearLayout content=MarketUi.vertical(activity);
        int pad=MarketUi.dp(activity,20); content.setPadding(pad,MarketUi.dp(activity,8),pad,0);
        TextView note=MarketUi.text(activity,"用一句话描述遇到的问题或建议。仅发送你填写的文字，不附带聊天记录、日志或 API Key。",13,MarketUi.MUTED);
        content.addView(note,new LinearLayout.LayoutParams(-1,-2));
        EditText input=new EditText(activity); input.setHint("例如：切换模型后，发送消息提示 422");
        input.setContentDescription("反馈内容"); input.setTextSize(14); input.setTextColor(MarketUi.TEXT);
        input.setGravity(Gravity.TOP|Gravity.START); input.setMinLines(3); input.setMaxLines(6);
        input.setInputType(android.text.InputType.TYPE_CLASS_TEXT|android.text.InputType.TYPE_TEXT_FLAG_MULTI_LINE|android.text.InputType.TYPE_TEXT_FLAG_CAP_SENTENCES);
        input.setFilters(new InputFilter[]{new InputFilter.LengthFilter(FeedbackApi.MAX_LENGTH*2)});
        int inset=MarketUi.dp(activity,12); input.setPadding(inset,inset,inset,inset);
        input.setBackground(MarketUi.shape(activity,MarketUi.SURFACE,16));
        content.addView(input,MarketUi.spaced(activity,-2,14));
        TextView status=MarketUi.text(activity,"0 / 1000",12,MarketUi.MUTED);
        status.setContentDescription("反馈提交状态"); content.addView(status,MarketUi.spaced(activity,-2,10));
        AlertDialog dialog=new AlertDialog.Builder(activity).setTitle("问题反馈").setView(content)
                .setNegativeButton("取消",null).setPositiveButton("发送反馈",null).create();
        input.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence s,int start,int count,int after) {}
            @Override public void onTextChanged(CharSequence s,int start,int before,int count) {
                if(!submission.busy)status.setText(s.toString().codePointCount(0,s.length())+" / 1000");
            }
            @Override public void afterTextChanged(Editable e) {}
        });
        if(!submission.accepted && submission.lastText!=null)input.setText(submission.lastText);
        dialog.show(); MiuiStyle.applyDialog(dialog);
        dialog.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(v->{
            if(submission.busy)return;
            long wait=submission.retryAt-SystemClock.elapsedRealtime();
            if(wait>0) { status.setText("请 "+((wait+999)/1000)+" 秒后重试"); return; }
            final String message;
            try { message=FeedbackApi.validate(input.getText().toString()); }
            catch(IllegalArgumentException invalid) { status.setText(invalid.getMessage()); input.requestFocus(); return; }
            if(!message.equals(submission.lastText)) { submission.lastText=message; submission.key=UUID.randomUUID().toString(); }
            final String requestKey=submission.key;
            submission.busy=true; submission.accepted=false;
            input.setEnabled(false); status.setText("正在提交…");
            dialog.getButton(AlertDialog.BUTTON_NEGATIVE).setText("关闭");
            dialog.getButton(AlertDialog.BUTTON_POSITIVE).setEnabled(false);
            new Thread(()->{
                try {
                    sender.submit(message,requestKey);
                    activity.runOnUiThread(()->{
                        submission.busy=false; submission.accepted=true;
                        if(activity.isFinishing() || activity.isDestroyed())return;
                        if(dialog.isShowing())dialog.dismiss();
                        Toast.makeText(activity,"反馈已收到，感谢你的建议",Toast.LENGTH_LONG).show();
                    });
                } catch(Exception error) {
                    activity.runOnUiThread(()->{
                        submission.busy=false;
                        if(error instanceof FeedbackApi.Failure)
                            submission.retryAt=SystemClock.elapsedRealtime()+((FeedbackApi.Failure)error).retryAfter*1000L;
                        if(activity.isFinishing() || activity.isDestroyed() || !dialog.isShowing())return;
                        input.setEnabled(true); dialog.getButton(AlertDialog.BUTTON_POSITIVE).setEnabled(true);
                        dialog.getButton(AlertDialog.BUTTON_NEGATIVE).setText("取消");
                        if(error instanceof FeedbackApi.Failure) {
                            FeedbackApi.Failure failure=(FeedbackApi.Failure)error;
                            status.setText(failure.getMessage()+(failure.retryAfter>0?"（"+failure.retryAfter+" 秒后重试）":""));
                        } else status.setText("网络连接未完成，暂时无法确认提交结果。文字已保留，可稍后重试。");
                    });
                }
            },"shell-feedback").start();
        });
        return dialog;
    }
}
