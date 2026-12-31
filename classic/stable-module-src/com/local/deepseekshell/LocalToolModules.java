package com.local.deepseekshell;

import android.content.Context;
import android.content.SharedPreferences;
import org.json.JSONObject;
import java.util.*;

/** UI master switches. Every execution name retains its own per-operation confirmation gate. */
final class LocalToolModules {
    static final class Module {
        final String id,title,description,section;final List<LocalToolCatalog.Entry> tools=new ArrayList<>();
        Module(String i,String t,String d,String s,String... groups){id=i;title=t;description=d;section=s;for(LocalToolCatalog.Entry e:LocalToolCatalog.ENTRIES.values())if(Arrays.asList(groups).contains(e.group))tools.add(e);}
        int enabled(Context c){int n=0;for(LocalToolCatalog.Entry e:tools)if(LocalToolCatalog.enabled(c,e.name))n++;return n;}
        boolean dangerous(){for(LocalToolCatalog.Entry e:tools)if(e.dangerous)return true;return false;}
        boolean listener(){return id.equals("notifications_media");}
        String contents(){StringBuilder s=new StringBuilder();for(LocalToolCatalog.Entry e:tools)s.append("• ").append(LocalToolPresentation.title(e.name)).append('\n');return s.toString();}
        boolean matches(String query){StringBuilder s=new StringBuilder(title+description);for(LocalToolCatalog.Entry e:tools)s.append(e.name).append(LocalToolPresentation.title(e.name));return s.toString().toLowerCase(Locale.ROOT).contains(query);}
    }
    static final LinkedHashMap<String,Module> ALL=new LinkedHashMap<>();
    static void add(String id,String title,String description,String section,String... groups){ALL.put(id,new Module(id,title,description,section,groups));}
    static {
        add("device","设备与应用","设备、电池、网络、音量与已安装应用查询","手机能力","device","apps");
        add("usage","使用情况","近期应用活动与使用时长，共用一处授权","手机能力","usage");
        add("notifications_media","通知与媒体","查看、移除通知，以及播放、暂停、切歌等媒体控制","手机能力","notifications","media");
        add("contacts","联系人","查找、新建、修改与删除联系人","通讯与日程","contacts");
        add("communications","短信与电话","读取短信、直接发送短信与直接拨打电话","通讯与日程","sms","phone");
        add("calendar","日程管理","查看日历及日程，新建、修改与删除日程","通讯与日程","calendar");
        add("files","文件与媒体库","浏览授权目录、读写文本、管理文件及查看媒体信息","内容与计算","files","library");
        add("clipboard","剪贴板","读取或复制文字","内容与计算","clipboard");
        add("compute","计算与脚本","时间、数学、文字编解码、摘要校验与隔离脚本","内容与计算","basic","javascript");
        add("interaction","朗读与提问","朗读或停止朗读，以及向你提问","内容与计算","tts","ask");
        add("stickers","表情包","发送已导入的本地表情包","内容与计算","stickers");
        add("environment","位置与传感器","最近位置、传感器列表与短时采样","自动化与环境","location","sensors");
        add("launchers","应用与系统入口","网页、应用、分享、撰写消息、相机、闹钟与设置","自动化与环境","intents");
        add("control","设备控制","Root / Shizuku 下的点击、滑动、键入文字、屏幕与应用操作","自动化与环境","control");
    }
    // The Documents ZIP is not a permission grant. Import only known boolean switches,
    // never the control backend, Android grants, or session decisions.
    private static final String PENDING="migration.pending";
    static Map<String,Boolean> backupSwitches(JSONObject values){
        Map<String,Boolean> flags=new LinkedHashMap<>();
        if(values!=null)for(String name:LocalToolCatalog.ENTRIES.keySet()){
            JSONObject item=values.optJSONObject("enabled."+name);
            if(item!=null&&"boolean".equals(item.optString("type"))&&item.opt("value") instanceof Boolean)
                flags.put(name,item.optBoolean("value"));
        }
        return flags;
    }
    static synchronized int stageRestore(Context c,JSONObject values) throws java.io.IOException {
        if(values==null)return 0;
        SharedPreferences prefs=c.getSharedPreferences(LocalToolCatalog.PREFS,0);
        SharedPreferences.Editor edit=prefs.edit();
        Set<String> pending=new HashSet<>(prefs.getStringSet(PENDING,Collections.emptySet()));
        int count=0;
        for(Map.Entry<String,Boolean> flag:backupSwitches(values).entrySet()){
            String name=flag.getKey();
            if(prefs.contains("enabled."+name)||pending.contains(name))continue;
            if(flag.getValue())pending.add(name);
            else edit.putBoolean("enabled."+name,false);
            count++;
        }
        if(count>0&&!edit.putStringSet(PENDING,pending).commit())throw new java.io.IOException("工具开关未能保存");
        return count;
    }
    static Set<String> pendingRestore(Context c){
        SharedPreferences prefs=c.getSharedPreferences(LocalToolCatalog.PREFS,0);
        Set<String> result=new HashSet<>();
        for(String name:prefs.getStringSet(PENDING,Collections.emptySet()))
            if(LocalToolCatalog.ENTRIES.containsKey(name)&&!prefs.contains("enabled."+name))result.add(name);
        return result;
    }
    static synchronized boolean finishRestore(Context c,Set<String> chosen){
        SharedPreferences.Editor edit=c.getSharedPreferences(LocalToolCatalog.PREFS,0).edit();
        for(String name:pendingRestore(c)){
            boolean enable=chosen.contains(name);
            if(enable&&ALL.get("notifications_media").tools.contains(LocalToolCatalog.ENTRIES.get(name))
                    &&LocalToolNotifications.state(c)!=LocalToolNotifications.State.READY)enable=false;
            edit.putBoolean("enabled."+name,enable);
        }
        return edit.remove(PENDING).commit();
    }
    static synchronized void set(Context c,Module module,boolean enabled){
        if(!enabled)ToolSessionAuthorization.revokeAll();
        android.content.SharedPreferences.Editor edit=c.getSharedPreferences(LocalToolCatalog.PREFS,0).edit();
        for(LocalToolCatalog.Entry e:module.tools)edit.putBoolean("enabled."+e.name,enabled);
        if(!edit.commit())throw new IllegalStateException("工具开关未能保存，请重试");
    }
}
