package com.local.deepseekshell;

import org.json.JSONArray;
import org.json.JSONObject;

/** Explicitly read-only live contract probe. Never registers, downloads, posts usage or logs secrets. */
public final class MarketReadOnlyProbe {
  public static void main(String[] args)throws Exception {
    MarketApi api=new MarketApi(new MarketCookies(),(method,path,status,code)->System.out.println(method+" "+path+" HTTP="+status+" code="+code));
    JSONObject page=api.personas("","latest",1);
    JSONArray items=page.optJSONArray("items");
    if(items==null||!page.has("hasNext")||!page.has("total"))throw new AssertionError("Live list contract differs from documented pagination");
    System.out.println("list: items="+items.length()+" total="+page.optInt("total")+" hasNext="+page.optBoolean("hasNext"));
    if(items.length()>0){JSONObject detail=api.get(MarketApi.personaPath(items.getJSONObject(0).getString("id")));if(!detail.has("detail")||!detail.has("public_prompt"))throw new AssertionError("Live detail contract differs");System.out.println("detail: schema verified; prompt/body not logged");}
  }
}
