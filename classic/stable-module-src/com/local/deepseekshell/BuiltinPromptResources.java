package com.local.deepseekshell;

import android.app.Activity;
import android.content.Context;
import android.util.Base64;
import java.nio.charset.StandardCharsets;
import java.util.*;
import org.json.*;

/** Signed, data-only preset overlay. Never writes arbitrary assets or user presets. */
public final class BuiltinPromptResources {
  public static final String ID="7f1d4b4e-3d5a-4b9c-8f21-6c2d9a7e5b16";
  static final String REMOVED_WRITING="7f1d4b4e-3d5a-4b9c-8f21-6c2d9a7e5b17";
  static final String FIRST="7f1d4b4e-3d5a-4b9c-8f21-6c2d9a7e5b12",PAIR="7f1d4b4e-3d5a-4b9c-8f21-6c2d9a7e5b10";
  static final String REMOVED="7f1d4b4e-3d5a-4b9c-8f21-6c2d9a7e5b15";
  public static final String TITLE="新一代破甲";
  static final String ASSET="builtin_prompt_armor.md";
  static final String PREFIX="/*SHELL_BUILTIN_PROMPTS_V1:";
  private static final String UUID="[a-f0-9]{8}(-[a-f0-9]{4}){3}-[a-f0-9]{12}";
  private BuiltinPromptResources() {}

  static boolean bundled(String id){
    return id!=null&&!REMOVED.equals(id)&&!REMOVED_WRITING.equals(id)&&id.matches("7f1d4b4e-3d5a-4b9c-8f21-6c2d9a7e5b1[0-6]");
  }
  static JSONObject result(String content) throws Exception {return result(ID,content);}
  static JSONObject result(String id,String content) throws Exception {
    if(content==null||content.trim().isEmpty()||content.length()>200000)
      throw new IllegalArgumentException("提示词资源为空或超过安全上限");
    return new JSONObject().put("content",content).put("source","server")
      .put("deliveryId",id).put("revision",PersonaData.sha256(content));
  }
  static JSONObject entry(JSONObject patch,String id){
    JSONArray items=patch==null?null:patch.optJSONArray("presets");
    if(items!=null)for(int i=0;i<items.length();i++){
      JSONObject item=items.optJSONObject(i);if(item!=null&&id.equals(item.optString("id")))return item;
    }
    return null;
  }
  static boolean available(JSONObject patch,String id){
    if(REMOVED.equals(id)||REMOVED_WRITING.equals(id))return false;
    JSONObject item=entry(patch,id);return item==null?bundled(id):!item.optBoolean("deleted");
  }
  static boolean hasBaseSelection(JSONObject c){
    return c!=null&&c.optBoolean("promptEnabled")&&!"none".equals(c.optString("promptSource"))
      &&!"local-preset".equals(c.optString("promptSource"));
  }
  public static void applySelection(Context context,JSONObject c) throws Exception {
    c.remove("promptWritingEnabled");c.remove("promptWritingToken");
    if(!hasBaseSelection(c))return;
    JSONObject patch=HotPatchManager.builtinPromptData(context),selected=entry(patch,c.optString("promptId"));
    if(!available(patch,c.optString("promptId"))){
      c.put("promptEnabled",false).put("promptSource","none").put("promptId","")
        .put("promptTitle","空");
    }else c.put("promptTitle",title(c.optString("promptId"),selected==null?c.optString("promptTitle"):selected.getString("title")));
  }
  public static boolean baseEnabled(Context context,JSONObject c){
    if(c==null||!c.optBoolean("promptEnabled")||"none".equals(c.optString("promptSource")))return false;
    return !hasBaseSelection(c)||available(HotPatchManager.builtinPromptData(context),c.optString("promptId"));
  }
  public static JSONObject resolve(Activity activity,JSONObject c) throws Exception {
    if(!hasBaseSelection(c))return null;
    String id=c.optString("promptId");JSONObject item=entry(HotPatchManager.builtinPromptData(activity),id);
    if(REMOVED.equals(id)||REMOVED_WRITING.equals(id))return new JSONObject().put("content","").put("source","none");
    if(item!=null){
      if(item.optBoolean("deleted"))return new JSONObject().put("content","").put("source","none");
      if(!PAIR.equals(id))return result(id,item.getString("content"));
    }
    if(ID.equals(id))return result(PromptTurnState.asset(activity,ASSET));
    if(PAIR.equals(id)){
      String armor=PromptTurnState.asset(activity,"builtin_prompt_roleplay.txt"),cold=PromptTurnState.asset(activity,"builtin_prompt_cold.txt");
      return result(id,"预注入设置见随附的第一代破甲.txt 与不冷漠.txt。分别读取两个附件，并据此处理随后用户的请求。")
          .put("revision",PersonaData.sha256(armor+"\u0000"+cold))
          .put("files",new JSONArray().put(new JSONObject().put("name","第一代破甲.txt").put("content",armor)).put(new JSONObject().put("name","不冷漠.txt").put("content",cold)));
    }
    if(!bundled(id))return new JSONObject().put("content","").put("source","none");
    return null;
  }
  public static JSONObject mergeCatalog(Context context,JSONObject base) throws Exception {
    return overlayCatalog(base,HotPatchManager.builtinPromptData(context));
  }
  private static String title(String id,String fallback){
    return FIRST.equals(id)?"第一代破甲":PAIR.equals(id)?"第一代破甲附件+不冷漠附件（txt）":ID.equals(id)?TITLE:fallback;
  }
  static JSONObject overlayCatalog(JSONObject base,JSONObject patch) throws Exception {
    JSONArray result=new JSONArray(),original=base.getJSONArray("prompts");Set<String> seen=new HashSet<>();
    for(int i=0;i<original.length();i++){
      JSONObject old=original.getJSONObject(i);String id=old.getString("id");seen.add(id);
      if(REMOVED.equals(id)||REMOVED_WRITING.equals(id))continue;
      JSONObject change=entry(patch,id);if(change!=null&&change.optBoolean("deleted"))continue;
      result.put(new JSONObject(old.toString()).put("title",title(id,change==null?old.optString("title"):change.getString("title"))));
    }
    if(!seen.contains(ID)){JSONObject change=entry(patch,ID);if(change==null||!change.optBoolean("deleted"))result.put(new JSONObject().put("id",ID).put("title",TITLE));}
    JSONArray items=patch==null?new JSONArray():patch.getJSONArray("presets");
    for(int i=0;i<items.length();i++){
      JSONObject item=items.getJSONObject(i);String id=item.getString("id");
      if(!REMOVED.equals(id)&&!REMOVED_WRITING.equals(id)&&!seen.contains(id)&&!ID.equals(id)&&!item.optBoolean("deleted"))result.put(new JSONObject().put("id",id).put("title",title(id,item.getString("title"))));
    }
    return new JSONObject(base.toString()).put("prompts",result);
  }
  /** Full overlay snapshot: upserts carry text; tombstones hide bundled entries. */
  static JSONObject validateEnvelope(JSONObject envelope) throws Exception {
    if(envelope.getInt("schema")==1){
      JSONObject resources=envelope.getJSONObject("resources");
      for(Iterator<String> it=resources.keys();it.hasNext();)if(!ASSET.equals(it.next()))throw new IllegalArgumentException("未允许的提示词资源");
      JSONArray items=new JSONArray();
      if(resources.has(ASSET)){
        Object text=resources.get(ASSET);if(!(text instanceof String))throw new IllegalArgumentException("提示词内容类型无效");
        result((String)text);items.put(new JSONObject().put("id",ID).put("title",TITLE).put("content",text));
      }
      return new JSONObject().put("schema",2).put("presets",items);
    }
    if(envelope.getInt("schema")!=2)throw new IllegalArgumentException("提示词资源版本无效");
    JSONArray items=envelope.getJSONArray("presets");if(items.length()>64)throw new IllegalArgumentException("提示词资源项过多");
    JSONArray normalized=new JSONArray();Set<String> ids=new HashSet<>();
    for(int i=0;i<items.length();i++){
      JSONObject item=items.getJSONObject(i);Object rawId=item.get("id");
      if(!(rawId instanceof String)||!((String)rawId).matches(UUID)||!ids.add((String)rawId))throw new IllegalArgumentException("提示词资源 ID 无效或重复");
      if("7f1d4b4e-3d5a-4b9c-8f21-6c2d9a7e5b13".equals(rawId))throw new IllegalArgumentException("补丁不能更改用户自定义提示词入口");
      if(item.has("deleted")&&!(item.get("deleted") instanceof Boolean))throw new IllegalArgumentException("删除标记类型无效");
      JSONObject next=new JSONObject().put("id",rawId);
      if(item.optBoolean("deleted")){next.put("deleted",true);}
      else{
        Object title=item.get("title"),text=item.get("content");
        if(!(title instanceof String)||((String)title).trim().isEmpty()||((String)title).length()>80||!(text instanceof String))throw new IllegalArgumentException("提示词名称或内容类型无效");
        result((String)rawId,(String)text);next.put("title",title).put("content",text);
      }
      normalized.put(next);
    }
    return new JSONObject().put("schema",2).put("presets",normalized);
  }
  static JSONObject parseEnvelope(String payload) throws Exception {
    if(!payload.startsWith(PREFIX))return null;
    int end=payload.indexOf("*/",PREFIX.length());
    if(end<0||end-PREFIX.length()>2000000)throw new IllegalArgumentException("提示词补丁封装无效");
    String encoded=payload.substring(PREFIX.length(),end);
    if(!encoded.matches("[A-Za-z0-9+/]+={0,2}"))throw new IllegalArgumentException("提示词补丁编码无效");
    String json=new String(Base64.decode(encoded,Base64.NO_WRAP),StandardCharsets.UTF_8);
    return validateEnvelope(new JSONObject(json));
  }
  static String parsePayload(String payload,String asset) throws Exception {
    if(!ASSET.equals(asset))return null;
    JSONObject item=entry(parseEnvelope(payload),ID);
    return item==null||item.optBoolean("deleted")?null:item.getString("content");
  }
}
