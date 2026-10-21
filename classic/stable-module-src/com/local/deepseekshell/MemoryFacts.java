package com.local.deepseekshell;

import org.json.*;
import java.util.*;

/** Small, source-linked facts and entity aliases, inspired by Cakumi's data model (independent implementation). */
final class MemoryFacts {
    static String shortText(JSONObject data,String key,int max) throws Exception {Object value=data.opt(key);if(value==null||value==JSONObject.NULL)return "";if(!(value instanceof String)||((String)value).length()>max)throw new IllegalArgumentException("记忆元数据过长或格式无效");return ((String)value).trim();}
    static JSONObject normalize(JSONObject raw) throws Exception {
        JSONObject out=new JSONObject();for(String key:new String[]{"subject","topic","occurred_at"}){String v=shortText(raw,key,key.equals("occurred_at")?40:80);if(!v.isEmpty())out.put(key,v);}
        JSONArray entities=raw.optJSONArray("entities"),relations=raw.optJSONArray("relations");if(raw.has("entities")&&entities==null||raw.has("relations")&&relations==null)throw new IllegalArgumentException("记忆实体或关系格式无效");
        Set<String> names=new LinkedHashSet<>();JSONArray normalized=new JSONArray();
        if(entities!=null){if(entities.length()>12)throw new IllegalArgumentException("单条记忆实体过多");for(int i=0;i<entities.length();i++){JSONObject e=entities.getJSONObject(i);String name=shortText(e,"name",80);if(name.isEmpty()||!names.add(name))throw new IllegalArgumentException("实体名称为空或重复");JSONArray aliases=e.optJSONArray("aliases"),copy=new JSONArray();if(e.has("aliases")&&aliases==null||aliases!=null&&aliases.length()>8)throw new IllegalArgumentException("实体别名无效");if(aliases!=null)for(int j=0;j<aliases.length();j++){Object alias=aliases.get(j);if(!(alias instanceof String)||((String)alias).length()>80)throw new IllegalArgumentException("实体别名过长");copy.put(((String)alias).trim());}normalized.put(new JSONObject().put("name",name).put("aliases",copy));}}
        out.put("entities",normalized);JSONArray links=new JSONArray();if(relations!=null){if(relations.length()>12)throw new IllegalArgumentException("单条记忆关系过多");for(int i=0;i<relations.length();i++){JSONObject r=relations.getJSONObject(i);String from=shortText(r,"from",80),to=shortText(r,"to",80),predicate=shortText(r,"predicate",40);if(!names.contains(from)||!names.contains(to)||predicate.isEmpty())throw new IllegalArgumentException("关系必须引用这条记忆中已有的实体");links.put(new JSONObject().put("from",from).put("predicate",predicate).put("to",to));}}out.put("relations",links);
        String at=out.optString("occurred_at");if(!at.isEmpty()){try{if(at.length()==10)java.time.LocalDate.parse(at);else java.time.OffsetDateTime.parse(at);}catch(Exception invalid){throw new IllegalArgumentException("事实时间需要明确的 ISO 日期或带时区的时间");}}
        if(out.toString().getBytes(java.nio.charset.StandardCharsets.UTF_8).length>4096)throw new IllegalArgumentException("记忆元数据过大");return out;
    }
    static String searchable(JSONObject item){return item.optString("text")+" "+item.optString("subject")+" "+item.optString("topic")+" "+item.optJSONArray("entities");}
    static int entityScore(JSONObject item,String query){int score=0;JSONArray entities=item.optJSONArray("entities");if(entities==null)return 0;String q=query.toLowerCase(Locale.ROOT);for(int i=0;i<entities.length();i++){JSONObject e=entities.optJSONObject(i);if(e==null)continue;String name=e.optString("name").toLowerCase(Locale.ROOT);if(!name.isEmpty()&&q.contains(name))score+=3;JSONArray aliases=e.optJSONArray("aliases");if(aliases!=null)for(int j=0;j<aliases.length();j++){String alias=aliases.optString(j).toLowerCase(Locale.ROOT);if(!alias.isEmpty()&&q.contains(alias))score+=2;}}return score;}
}
