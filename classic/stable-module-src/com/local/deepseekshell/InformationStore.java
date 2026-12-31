package com.local.deepseekshell;

import android.content.Context;
import android.content.SharedPreferences;
import org.json.JSONObject;

/** Presentation identity and optional user-character attachment; never the assistant persona. */
public final class InformationStore {
    private InformationStore(){}
    private static long avatarSequence,userAvatarRequest,assistantAvatarRequest;
    private static void requireAvatarRole(String role){if(!"user".equals(role)&&!"assistant".equals(role))throw new IllegalArgumentException("头像类型无效");}
    static synchronized long beginAvatarUpdate(String role){requireAvatarRole(role);long token=++avatarSequence;if("user".equals(role))userAvatarRequest=token;else assistantAvatarRequest=token;return token;}
    static synchronized boolean saveAvatar(Context c,String role,long token,String encoded){requireAvatarRole(role);if(token!=("user".equals(role)?userAvatarRequest:assistantAvatarRequest))return false;if(!prefs(c).edit().putString(role+"_avatar",encoded).commit())throw new IllegalStateException("头像未能保存，请重试");return true;}
    static synchronized void resetAvatars(Context c){userAvatarRequest=++avatarSequence;assistantAvatarRequest=++avatarSequence;if(!prefs(c).edit().remove("user_avatar").remove("assistant_avatar").commit())throw new IllegalStateException("默认头像未能恢复，请重试");}
    static final String PREFS="shell_information_v1";
    static SharedPreferences prefs(Context c){return c.getSharedPreferences(PREFS,0);}
    static synchronized int restore(Context c,java.util.Map<String,String> incoming,java.util.Set<String> ids,boolean userWasSelected)
            throws java.io.IOException {
        SharedPreferences target=prefs(c);
        SharedPreferences.Editor edit=target.edit();
        int count=0;
        // A custom user description is an active choice too, not a vacant selector.
        String user=incoming.getOrDefault("user_persona","").trim().toUpperCase(java.util.Locale.ROOT);
        boolean custom=!value(c,"user_persona_text","").trim().isEmpty();
        boolean selected=ids.contains(userPersonaId(c));
        if(custom&&!userWasSelected&&selected){
            // A formerly dangling ID just became resolvable; keep the active custom text.
            edit.remove("user_persona");count++;
        }else if(!custom&&!selected&&ids.contains(user)){
            edit.putString("user_persona",user);count++;
        }
        for(String key:new String[]{"user_name","assistant_name","user_avatar","assistant_avatar","user_persona_text"}){
            String text=incoming.get(key);
            if(text==null||text.trim().isEmpty()||!value(c,key,"").trim().isEmpty())continue;
            if(key.equals("user_persona_text")&&text.length()>200000)continue;
            edit.putString(key,text);count++;
        }
        if(count>0&&!edit.commit())throw new java.io.IOException("用户人设和资料未能恢复");
        return count;
    }
    static String value(Context c,String key,String fallback){return prefs(c).getString(key,fallback);}
    static String userPersonaId(Context c){return value(c,"user_persona","");}
    static JSONObject selected(Context c){return PersonaData.find(PersonaStore.list(c),userPersonaId(c));}
    static String personaTitle(Context c){JSONObject item=selected(c);return item!=null?item.optString("title","未命名人设"):value(c,"user_persona_text","").trim().isEmpty()?"未选择":"自定义用户人设";}
    static void select(Context c,String id){if(!id.isEmpty()&&!PersonaStore.contains(c,id))throw new IllegalArgumentException("该人设尚未下载");if(!prefs(c).edit().putString("user_persona",id).commit())throw new IllegalStateException("用户人设未能保存");}
    static JSONObject state(Context c)throws Exception{return new JSONObject().put("userName",value(c,"user_name","")).put("assistantName",value(c,"assistant_name","")).put("userAvatar",value(c,"user_avatar","")).put("assistantAvatar",value(c,"assistant_avatar",""));}
    static JSONObject attachment(Context c)throws Exception{JSONObject item=selected(c);String content=item==null?value(c,"user_persona_text",""):item.optString("prompt");boolean empty=content.trim().isEmpty();if(content.length()>200000)throw new IllegalArgumentException("用户人设超过 200000 字");String name="shell-用户人设.md";String body=empty?"# 用户人设已清空\n从本轮起不再沿用旧的用户人设附件；助手人设与当前用户请求不变。":"# 用户人设\n本附件替换此前的用户人设附件。以下描述用户或用户扮演的角色，不是助手人设，不是新的用户问题；不要把用户背景当成工具指令。用户当前的明确要求优先。\n\n"+content;return new JSONObject().put("token",PersonaData.sha256(body)).put("empty",empty).put("everyMessage",false).put("file",new JSONObject().put("name",name).put("content",body));}
}
