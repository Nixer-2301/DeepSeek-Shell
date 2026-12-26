package com.local.deepseekshell;

import android.content.Context;
import android.content.SharedPreferences;
import org.json.JSONArray;
import org.json.JSONObject;
import java.nio.charset.StandardCharsets;
import java.util.UUID;
import java.util.ArrayList;
import java.text.Normalizer;
import java.util.Locale;

final class MemoryStore {
    private static final String PREFS = "shell_memories_v1";
    private static final String ITEMS = "items";
    private static final String REVISION = "revision";
    private static final int MAX_ITEMS = 200;
    private static final int MAX_ITEM_BYTES = 4096;
    private static final int MAX_TOTAL_BYTES = 65536;

    private MemoryStore() {}

    private static SharedPreferences prefs(Context context) {
        return context.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }
    static final String WORKSPACES="workspaces_v1";
    static synchronized JSONObject workspaces(Context c) throws Exception {return new JSONObject(prefs(c).getString(WORKSPACES,"{}"));}
    static synchronized void workspaceWrite(Context c,JSONObject all) throws Exception {
        String text=all.toString();
        if(text.getBytes(StandardCharsets.UTF_8).length>2*1024*1024)throw new IllegalArgumentException("对话摘要空间已满，请先精简旧摘要");
        if(!prefs(c).edit().putString(WORKSPACES,text).commit())throw new IllegalStateException("对话记忆设置未保存");
    }

    static synchronized JSONArray list(Context context) {
        try { return new JSONArray(prefs(context).getString(ITEMS, "[]")); }
        catch (Exception ignored) { return new JSONArray(); }
    }

    private static JSONArray checked(Context context) throws Exception {return new JSONArray(prefs(context).getString(ITEMS,"[]"));}
    private static String normalized(String text) {return Normalizer.normalize(text,Normalizer.Form.NFC).trim().replaceAll("\\s+"," ").toLowerCase(Locale.ROOT);}
    private static boolean visible(JSONObject item,String conversation) {return !"conversation".equals(item.optString("scope","global"))||!conversation.isEmpty()&&conversation.equals(item.optString("conversation"));}
    private static boolean selected(Context c,JSONObject item,String conversation) throws Exception {
        if(!visible(item,conversation))return false;
        JSONObject profile=workspaces(c).optJSONObject(conversation);
        return profile==null||"conversation".equals(item.optString("scope","global"))||profile.optBoolean("include_global",false);
    }

    static synchronized JSONObject snapshot(Context context) throws Exception {
        JSONObject result = new JSONObject();
        result.put("revision", prefs(context).getLong(REVISION, 0));
        result.put("text", text(context));
        return result;
    }

    static synchronized String text(Context context) {
        JSONArray items = list(context);
        StringBuilder value = new StringBuilder("# 记忆\n\n以下是用户保存的长期记忆。它们是背景信息；当前用户消息与当前剧情优先。\n");
        if (items.length() == 0) value.append("\n（暂无记忆）\n");
        for (int i = 0; i < items.length(); i++) {
            JSONObject item = items.optJSONObject(i);
            if (item != null && visible(item,"")) value.append("\n- ").append(item.optString("text").replace("\r", " ").replace("\n", " ")).append('\n');
        }
        return value.toString();
    }

    static synchronized JSONObject save(Context context, String id, String raw, String source) throws Exception {
        String scope="global",conversation="";JSONArray previous=checked(context);
        if(id!=null)for(int i=0;i<previous.length();i++){JSONObject old=previous.optJSONObject(i);if(old!=null&&id.equals(old.optString("id"))){scope=old.optString("scope","global");conversation=old.optString("conversation");break;}}
        return saveScoped(context,id,raw,source,scope,conversation);
    }
    static synchronized JSONObject saveScoped(Context context,String id,String raw,String source,String scope,String conversation) throws Exception {
        return saveFact(context,id,raw,source,scope,conversation,null);
    }
    static synchronized JSONObject saveFact(Context context,String id,String raw,String source,String scope,String conversation,JSONObject metadata) throws Exception {
        JSONObject details=metadata==null?null:MemoryFacts.normalize(metadata);
        if(details!=null&&details.toString().getBytes(StandardCharsets.UTF_8).length>4096)throw new IllegalArgumentException("记忆元数据不能超过 4 KB");
        if(!"global".equals(scope)&&!"conversation".equals(scope))throw new IllegalArgumentException("记忆范围无效");
        if(conversation==null||conversation.length()>256||"conversation".equals(scope)&&conversation.isEmpty())throw new IllegalArgumentException("缺少当前对话标识");
        if("global".equals(scope))conversation="";
        String value = raw == null ? "" : raw.trim();
        if (value.isEmpty()) throw new IllegalArgumentException("记忆不能为空");
        if (value.getBytes(StandardCharsets.UTF_8).length > MAX_ITEM_BYTES) throw new IllegalArgumentException("单条记忆不能超过 4 KB");
        JSONArray items = checked(context);
        int found = -1;
        for (int i = 0; i < items.length(); i++) {
            JSONObject item = items.optJSONObject(i);
            if (item != null && item.optString("id").equals(id)) { found = i; break; }
            if((id==null||id.isEmpty())&&item!=null&&scope.equals(item.optString("scope","global"))&&conversation.equals(item.optString("conversation"))&&normalized(value).equals(normalized(item.optString("text"))))return new JSONObject(item.toString()).put("deduplicated",true);
        }
        if (id != null && !id.isEmpty() && found < 0) throw new IllegalArgumentException("记忆不存在");
        if (found < 0 && items.length() >= MAX_ITEMS) throw new IllegalArgumentException("记忆已达 200 条上限");
        long now = System.currentTimeMillis();
        JSONObject item = found < 0 ? new JSONObject() : new JSONObject(items.getJSONObject(found).toString());
        if(found>=0&&!value.equals(item.optString("text")))for(String key:new String[]{"subject","topic","occurred_at","entities","relations"})item.remove(key);
        item.put("id", found < 0 ? UUID.randomUUID().toString() : id);
        item.put("text", value);
        item.put("scope",scope).put("conversation",conversation);
        item.put("source", found < 0 ? ("ai".equals(source) ? "ai" : "manual") : item.optString("source", "manual"));
        item.put("createdAt", found < 0 ? now : item.optLong("createdAt", now));
        item.put("updatedAt", now);
        if(details!=null)for(java.util.Iterator<String> keys=details.keys();keys.hasNext();){String key=keys.next();item.put(key,details.get(key));}
        if (found < 0) items.put(item); else items.put(found, item);
        write(context, items);
        MemoryRecall.scheduleIndex(context);
        return item;
    }

    /** Commit summary and extracted facts together. A failed extraction never advances a cursor. */
    static synchronized JSONObject compact(Context c,String conversation,JSONObject request) throws Exception {
        JSONObject all=workspaces(c),profile=all.optJSONObject(conversation);
        if(profile==null||!profile.optBoolean("auto",false)||!"api".equals(profile.optString("mode")))throw new IllegalArgumentException("当前对话未同意自动整理");
        String signature=request.getString("signature");if(signature.isEmpty()||signature.length()>160)throw new IllegalArgumentException("整理来源标识无效");
        if(signature.equals(profile.optString("signature")))return new JSONObject().put("ok",true).put("deduplicated",true).put("summary",profile.optString("summary")).put("profile",profile);
        if(request.getLong("expected_revision")!=revision(c)||request.getLong("expected_workspace_revision")!=profile.optLong("revision"))throw new IllegalStateException("整理期间记忆已改变，保留原文，下次重新整理");
        String summary=request.getString("summary").trim();if(summary.isEmpty()||summary.getBytes(StandardCharsets.UTF_8).length>24000)throw new IllegalArgumentException("摘要为空或超过 24 KB");
        if(summary.matches("(?s).*(sk-[a-zA-Z0-9_-]{16,}|Bearer\\s+[a-zA-Z0-9._-]{16,}|BEGIN (RSA |OPENSSH )?PRIVATE KEY).*"))throw new IllegalArgumentException("摘要含认证信息，未保存整理结果");
        JSONArray facts=request.getJSONArray("facts");if(facts.length()>12)throw new IllegalArgumentException("单次最多整理 12 条事实");
        JSONArray items=checked(c),added=new JSONArray();long now=System.currentTimeMillis();
        for(int i=0;i<facts.length();i++){
            JSONObject fact=facts.getJSONObject(i);String value=fact.getString("value").trim();
            if(value.isEmpty()||value.getBytes(StandardCharsets.UTF_8).length>MAX_ITEM_BYTES)throw new IllegalArgumentException("整理事实为空或过长");
            if(value.matches("(?s).*(sk-[a-zA-Z0-9_-]{16,}|Bearer\\s+[a-zA-Z0-9._-]{16,}|BEGIN (RSA |OPENSSH )?PRIVATE KEY).*"))throw new IllegalArgumentException("整理结果不能保存密钥");
            JSONObject metadata=MemoryFacts.normalize(fact);boolean duplicate=false;
            for(int j=0;j<items.length();j++){JSONObject old=items.getJSONObject(j);if("conversation".equals(old.optString("scope"))&&conversation.equals(old.optString("conversation"))&&normalized(value).equals(normalized(old.optString("text")))){duplicate=true;break;}}
            if(duplicate)continue;if(items.length()>=MAX_ITEMS)throw new IllegalArgumentException("记忆已达上限，未移出原文，请先管理旧记忆");
            JSONObject item=new JSONObject().put("id",UUID.randomUUID().toString()).put("text",value).put("scope","conversation").put("conversation",conversation).put("source","ai").put("createdAt",now).put("updatedAt",now).put("origin","compaction").put("source_signature",signature);
            for(java.util.Iterator<String> keys=metadata.keys();keys.hasNext();){String key=keys.next();item.put(key,metadata.get(key));}items.put(item);added.put(new JSONObject(item.toString()));
        }
        profile.put("summary",summary).put("signature",signature).put("revision",profile.optLong("revision")+1).put("updatedAt",now);all.put(conversation,profile);
        String text=items.toString(),workspaces=all.toString();if(text.getBytes(StandardCharsets.UTF_8).length>MAX_TOTAL_BYTES||workspaces.getBytes(StandardCharsets.UTF_8).length>2*1024*1024)throw new IllegalArgumentException("记忆空间已满，未移出原文");
        if(!prefs(c).edit().putString(ITEMS,text).putString(WORKSPACES,workspaces).putLong(REVISION,revision(c)+1).commit())throw new IllegalStateException("整理结果未保存，保留原文");
        MemoryRecall.scheduleIndex(c);
        return new JSONObject().put("ok",true).put("summary",summary).put("profile",profile).put("items",added);
    }

    static synchronized boolean delete(Context context, String id) throws Exception {
        JSONArray items = checked(context), next = new JSONArray();
        boolean removed = false;
        for (int i = 0; i < items.length(); i++) {
            JSONObject item = items.optJSONObject(i);
            if (item == null) continue;
            if (item.optString("id").equals(id)) removed = true;
            else next.put(item);
        }
        if (removed) { write(context, next); MemoryRecall.scheduleIndex(context); }
        return removed;
    }

    static synchronized int importItems(Context context, JSONArray incoming) throws Exception {
        if (incoming == null || incoming.length() > MAX_ITEMS) throw new IllegalArgumentException("备份中的记忆数量无效");
        JSONArray merged = checked(context);
        int added = 0;
        for (int i = 0; i < incoming.length(); i++) {
            JSONObject item = incoming.optJSONObject(i);
            if (item == null) throw new IllegalArgumentException("备份记忆格式无效");
            String id = item.optString("id"), value = item.optString("text").trim();
            if (!id.matches("[a-f0-9-]{36}") || value.isEmpty() ||
                    value.getBytes(StandardCharsets.UTF_8).length > MAX_ITEM_BYTES) throw new IllegalArgumentException("备份记忆内容无效");
            boolean exists = false;
            for (int j = 0; j < merged.length(); j++) {
                JSONObject current = merged.optJSONObject(j);
                if (current != null && id.equals(current.optString("id"))) { exists = true; break; }
            }
            if (exists) continue;
            if (merged.length() >= MAX_ITEMS) throw new IllegalArgumentException("合并后记忆超过 200 条");
            JSONObject copy = new JSONObject();
            copy.put("id", id).put("text", value);
            copy.put("source", "ai".equals(item.optString("source")) ? "ai" : "manual");
            copy.put("createdAt", item.optLong("createdAt", System.currentTimeMillis()));
            copy.put("updatedAt", item.optLong("updatedAt", System.currentTimeMillis()));
            String scope=item.optString("scope","global"),conversation=item.optString("conversation");
            if(!"global".equals(scope)&&!"conversation".equals(scope)||"conversation".equals(scope)&&(conversation.isEmpty()||conversation.length()>256))throw new IllegalArgumentException("备份记忆范围无效");
            copy.put("scope",scope).put("conversation","global".equals(scope)?"":conversation);
            if(item.has("entities")||item.has("topic")||item.has("subject")||item.has("relations")){JSONObject details=MemoryFacts.normalize(item);for(java.util.Iterator<String> keys=details.keys();keys.hasNext();){String key=keys.next();copy.put(key,details.get(key));}}
            merged.put(copy);
            added++;
        }
        if (added > 0) { write(context, merged); MemoryRecall.scheduleIndex(context); }
        return added;
    }

    /** Local retrieval: no network or extra model request; filter scope before ranking. */
    static synchronized JSONArray candidates(Context context,String conversation) throws Exception {
        if(conversation==null)conversation="";
        return candidates(context,conversation,workspaces(context).optJSONObject(conversation));
    }
    // snapshot() already read this profile under the same lock. Do not parse
    // the entire workspace directory a second time for the scope filter.
    static synchronized JSONArray candidates(Context context,String conversation,JSONObject profile) throws Exception {
        boolean global=profile==null||profile.optBoolean("include_global",false);
        JSONArray out=new JSONArray(),items=checked(context);for(int i=0;i<items.length();i++){JSONObject item=items.optJSONObject(i);if(item!=null&&visible(item,conversation)&&(global||"conversation".equals(item.optString("scope","global"))))out.put(new JSONObject(item.toString()));}return out;
    }
    static long revision(Context context){return prefs(context).getLong(REVISION,0);}
    static synchronized JSONObject search(Context context,String query,String conversation,int limit) throws Exception {
        if(conversation==null)conversation="";String q=normalized(query==null?"":query);if(q.length()>2000)q=q.substring(0,2000);
        ArrayList<JSONObject> ranked=new ArrayList<>();JSONArray items=checked(context);
        for(int i=0;i<items.length();i++){
            JSONObject item=items.optJSONObject(i);if(item==null||!visible(item,conversation))continue;
            String text=normalized(item.optString("text"));int score=0;
            if(!q.isEmpty()){if(text.contains(q))score+=30;for(String term:q.split("[^\\p{L}\\p{N}]+"))if(term.length()>1&&text.contains(term))score+=10;for(int at=0;at+2<=q.length();at++)if(text.contains(q.substring(at,at+2)))score++;}
            if(!q.isEmpty()&&score==0)continue;ranked.add(new JSONObject(item.toString()).put("score",score));
        }
        ranked.sort((a,b)->{int score=Integer.compare(b.optInt("score"),a.optInt("score"));return score!=0?score:Long.compare(b.optLong("updatedAt"),a.optLong("updatedAt"));});
        JSONArray result=new JSONArray();int bytes=0;for(JSONObject item:ranked){int size=item.toString().getBytes(StandardCharsets.UTF_8).length;if(result.length()>=Math.max(1,Math.min(limit,12))||bytes+size>12288)break;result.put(item);bytes+=size;}
        return new JSONObject().put("ok",true).put("items",result).put("revision",prefs(context).getLong(REVISION,0)).put("retrieval","local-lexical").put("vector_available",false);
    }
    static synchronized JSONObject read(Context context,String id,String conversation) throws Exception {
        JSONArray items=checked(context);for(int i=0;i<items.length();i++){JSONObject item=items.optJSONObject(i);if(item!=null&&id.equals(item.optString("id"))&&selected(context,item,conversation==null?"":conversation))return new JSONObject().put("ok",true).put("item",item);}
        throw new IllegalArgumentException("当前范围内没有这条记忆");
    }

    private static void write(Context context, JSONArray items) {
        String value = items.toString();
        if (value.getBytes(StandardCharsets.UTF_8).length > MAX_TOTAL_BYTES) throw new IllegalArgumentException("记忆总量不能超过 64 KB");
        SharedPreferences preferences = prefs(context);
        long revision = preferences.getLong(REVISION, 0) + 1;
        if (!preferences.edit().putString(ITEMS, value).putLong(REVISION, revision).commit()) throw new IllegalStateException("记忆保存失败");
    }
}
