package com.local.deepseekshell;

import android.app.*;
import android.content.*;
import android.os.Build;
import android.telephony.SmsManager;
import java.util.*;
import java.util.concurrent.*;
import org.json.*;

final class LocalToolSms {
    static JSONObject send(Activity c,JSONObject a) throws Exception {
        if(!c.getPackageManager().hasSystemFeature("android.hardware.telephony"))throw new Exception("此设备不支持电话短信");
        String number=LocalToolData.phone(a.getString("number")),text=a.getString("text");if(text.isEmpty())throw new Exception("短信内容为空");
        int subscription=a.has("subscription_id")?a.getInt("subscription_id"):SmsManager.getDefaultSmsSubscriptionId();if(subscription<0)throw new Exception("请先在系统设置选择默认短信 SIM，或明确提供有效 subscription_id");
        SmsManager sms=SmsManager.getSmsManagerForSubscriptionId(subscription);ArrayList<String> parts=sms.divideMessage(text);if(parts.size()>10)throw new Exception("短信超过10段，请缩短内容");
        String action=c.getPackageName()+".SMS_SENT."+UUID.randomUUID();CountDownLatch latch=new CountDownLatch(parts.size());List<Integer> results=Collections.synchronizedList(new ArrayList<>());
        BroadcastReceiver receiver=new BroadcastReceiver(){public void onReceive(Context context,Intent intent){results.add(getResultCode());latch.countDown();}};
        if(Build.VERSION.SDK_INT>=33)c.registerReceiver(receiver,new IntentFilter(action),Context.RECEIVER_NOT_EXPORTED);else c.registerReceiver(receiver,new IntentFilter(action));
        ArrayList<PendingIntent> sent=new ArrayList<>();try{for(int i=0;i<parts.size();i++)sent.add(PendingIntent.getBroadcast(c,i,new Intent(action).setPackage(c.getPackageName()),PendingIntent.FLAG_ONE_SHOT|PendingIntent.FLAG_IMMUTABLE));sms.sendMultipartTextMessage(number,null,parts,sent,null);boolean finished=latch.await(20000,TimeUnit.MILLISECONDS);boolean success=finished;for(int result:results)if(result!=Activity.RESULT_OK)success=false;return new JSONObject().put("ok",success).put("submitted",true).put("sent_callback_complete",finished).put("parts",parts.size()).put("subscription_id",subscription).put("result_codes",new JSONArray(results)).put("error",success?"":"系统未确认全部短信发送成功，可能部分已发送，不会自动重试").put("note",success?"系统已确认发送，不代表对方已收到":"请检查系统短信记录，避免重复发送");}finally{c.unregisterReceiver(receiver);for(PendingIntent p:sent)p.cancel();}
    }
}
