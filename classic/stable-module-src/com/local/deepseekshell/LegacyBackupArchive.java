package com.local.deepseekshell;

import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.*;
import java.util.zip.*;
import org.json.*;

/** Schema 1: 1.1.9 ZIPs and the optional settings, continuations and images from 1.2.0. */
final class LegacyBackupArchive implements AutoCloseable {
  static final long MAX_ENTRY=64L*1024*1024, MAX_TOTAL=128L*1024*1024;
  final File directory;
  final LinkedHashMap<String,File> records=new LinkedHashMap<>();
  final LinkedHashMap<String,File> stickerFiles=new LinkedHashMap<>();
  JSONObject data;
  private LegacyBackupArchive(File directory){this.directory=directory;}

  static boolean emptyPlaceholder(JSONObject value){
    Set<String> maps=new HashSet<>(Arrays.asList("sessions","records","prompts","preinjections","memoryRevisions","withdrawnRevisionsSent","contextCompactions"));
    for(Iterator<String> it=value.keys();it.hasNext();){String key=it.next();Object item=value.opt(key);
      if(key.equals("schema")){if(!(item instanceof Number)||((Number)item).doubleValue()!=1)return false;}
      else if(key.equals("counter")){if(!(item instanceof Number)||((Number)item).doubleValue()<0||((Number)item).doubleValue()!=Math.floor(((Number)item).doubleValue()))return false;}
      else if(!maps.contains(key)||!(item instanceof JSONObject)||((JSONObject)item).length()!=0)return false;
    }return true;
  }

  static boolean recordKey(String key){
    return key.matches("(config|api-sessions|official-retention)(-[a-f0-9]{40}|-[a-f0-9]{64})?")
        ||key.matches("(attachments|background|ball-image)-([a-f0-9]{40}|[a-f0-9]{64})")
        ||key.matches("attachment-(content|source)-[a-f0-9-]{36}");
  }
  static boolean apiKeyField(String key){
    String normalized=key.toLowerCase(Locale.ROOT).replaceAll("[^a-z0-9]","");
    return normalized.equals("key")||normalized.contains("apikey");
  }
  static boolean sensitiveField(String key){
    String normalized=key.toLowerCase(Locale.ROOT).replaceAll("[^a-z0-9]","");
    return apiKeyField(key)||normalized.equals("headers")||normalized.matches(".*(token|password|secret|credential|cookie|auth|private).*");
  }
  static boolean restorablePreferences(String name){
    // A public ZIP must not grant permissions or restore sessions or internal indexes.
    if(!name.startsWith("shell_")&&!name.equals("shell-appearance")&&!name.equals("temp_shell_onboarding"))return false;
    if(name.startsWith("shell_official_profiles_"))return false;
    switch(name){
      case "shell_legacy_zip_restore_v1":case "shell_market_auth_v1":case "shell_skills_v1":case "shell_memories_v1":
      case "shell_local_tools_v1":case "shell_local_tool_ledger":case "shell_deepseek_search_agent_v2":return false;
      default:return true;
    }
  }
  static LegacyBackupArchive extract(InputStream stream,File cache) throws Exception {
    LegacyBackupArchive result=new LegacyBackupArchive(Files.createTempDirectory(cache.toPath(),"shell-restore-").toFile());
    try {
      HashSet<String> names=new HashSet<>();long total=0;int count=0;
      try(ZipInputStream zip=new ZipInputStream(stream)){
        ZipEntry entry;byte[] buffer=new byte[32768];
        while((entry=zip.getNextEntry())!=null){
          String name=entry.getName();
          if(++count>2048||name.contains("\\")||name.startsWith("/")||name.contains(":")||name.contains("..")||!names.add(name))
            throw new IOException("备份路径或项目数量无效");
          if(entry.isDirectory()){if(!name.equals("vault/")&&!name.equals("stickers/"))throw new IOException("备份目录无效");continue;}
          boolean meta=name.equals("data.json")||name.equals("manifest.json");
          boolean sticker=name.matches("stickers/[a-f0-9-]{36}\\.img");
          String key="";
          if(!meta){
            if(sticker)key=name.substring("stickers/".length(),name.length()-".img".length());
            else{
              if(!name.startsWith("vault/")||!(name.endsWith(".json")||name.endsWith(".bin")))throw new IOException("不是支持的 Shell ZIP");
              key=name.substring(6,name.lastIndexOf('.'));
              if(!recordKey(key))throw new IOException("备份包含不支持的记录");
              boolean binary=key.startsWith("background-")||key.startsWith("ball-image-")||key.startsWith("attachment-source-");
              if(binary!=name.endsWith(".bin"))throw new IOException("备份记录类型不匹配");
            }
          }
          File target=new File(result.directory,name);
          if(!target.getCanonicalPath().startsWith(result.directory.getCanonicalPath()+File.separator))throw new IOException("备份路径越界");
          if(!target.getParentFile().isDirectory()&&!target.getParentFile().mkdirs())throw new IOException("无法创建恢复暂存目录");
          long bytes=0,limit=sticker?StickerLibraryStore.MAX_ITEM_BYTES:MAX_ENTRY;
          try(FileOutputStream out=new FileOutputStream(target)){int n;while((n=zip.read(buffer))!=-1){bytes+=n;total+=n;if(bytes>limit||total>MAX_TOTAL)throw new IOException("备份解压大小超过安全限制");out.write(buffer,0,n);}}
          zip.closeEntry();
          if(sticker)result.stickerFiles.put(key,target);
          else if(!meta)result.records.put(key,target);
        }
      }
      JSONObject manifest=json(new File(result.directory,"manifest.json"));
      result.data=json(new File(result.directory,"data.json"));
      if(manifest.optInt("schema")!=1||manifest.optJSONArray("records")==null||result.data.optInt("schema")!=1
          ||result.data.optJSONArray("skills")==null||result.data.optJSONArray("memories")==null)throw new IOException("备份格式版本无效");
      if(result.data.has("preferences")&&!(result.data.opt("preferences") instanceof JSONObject))throw new IOException("备份设置格式无效");
      if(result.data.has("continuations")&&!(result.data.opt("continuations") instanceof JSONObject))throw new IOException("备份续聊格式无效");
      if(result.data.has("stickers")&&!(result.data.opt("stickers") instanceof JSONArray))throw new IOException("备份表情包格式无效");
      JSONArray declared=manifest.getJSONArray("records");
      if(declared.length()!=result.records.size())throw new IOException("备份清单不完整");
      HashSet<String> declaredKeys=new HashSet<>();
      for(int i=0;i<declared.length();i++){String key=declared.getString(i);if(!declaredKeys.add(key)||!result.records.containsKey(key))throw new IOException("备份缺少记录");}
      JSONArray declaredStickers=manifest.optJSONArray("stickers"),stickerItems=result.data.optJSONArray("stickers");
      if(manifest.has("stickers")&&declaredStickers==null)throw new IOException("备份表情包清单格式无效");
      if(declaredStickers==null)declaredStickers=new JSONArray();
      if(stickerItems==null)stickerItems=new JSONArray();
      if(declaredStickers.length()!=result.stickerFiles.size())throw new IOException("备份表情包清单不完整");
      HashSet<String> stickerIds=new HashSet<>();
      for(int i=0;i<declaredStickers.length();i++){
        String id=declaredStickers.getString(i);
        if(!id.matches("[a-f0-9-]{36}")||!stickerIds.add(id)||!result.stickerFiles.containsKey(id))throw new IOException("备份表情包文件缺失");
      }
      for(Map.Entry<String,File> entry:result.records.entrySet()){
        if(entry.getValue().getName().endsWith(".json")){
          Object value=new JSONTokener(text(entry.getValue())).nextValue();
          if(!(value instanceof JSONObject)&&!(value instanceof JSONArray))throw new IOException("备份 JSON 记录无效");
          if(entry.getKey().startsWith("api-sessions")||entry.getKey().startsWith("official-retention")){
            if(!(value instanceof JSONObject)||((JSONObject)value).optInt("schema")!=1)throw new IOException("备份会话版本无效");
            String collection=entry.getKey().startsWith("api-sessions")?"sessions":"records";
            if(((JSONObject)value).optJSONObject(collection)==null&&!emptyPlaceholder((JSONObject)value))throw new IOException("备份会话格式无效");
            if(collection.equals("sessions")&&((JSONObject)value).optJSONObject(collection)!=null){
              JSONObject sessions=((JSONObject)value).getJSONObject(collection);
              for(Iterator<String> it=sessions.keys();it.hasNext();){JSONObject session=sessions.optJSONObject(it.next());if(session==null||session.optJSONArray("messages")==null)throw new IOException("备份消息格式无效");}
            }
          }
        }
      }
      validateItems(result.data);
      validatePreferences(result.data.optJSONObject("preferences"));
      validateContinuations(result.data.optJSONObject("continuations"));
      validateStickers(stickerItems,result.stickerFiles);
      return result;
    } catch(Exception error){result.close();throw error;}
  }
  private static void validateItems(JSONObject data) throws Exception {
    JSONArray skills=data.getJSONArray("skills"),memories=data.getJSONArray("memories");
    if(skills.length()>100||memories.length()>200)throw new IOException("备份项目数量超限");
    for(int kind=0;kind<2;kind++){
      JSONArray rows=kind==0?skills:memories;HashSet<String> ids=new HashSet<>();int total=0;
      for(int i=0;i<rows.length();i++){
        JSONObject item=rows.getJSONObject(i);String id=item.getString("id"),value=item.getString(kind==0?"content":"text");
        int bytes=value.getBytes(StandardCharsets.UTF_8).length;total+=bytes;
        if(!id.matches("[a-f0-9-]{36}")||!ids.add(id)||bytes>(kind==0?262144:4096)||(kind==1&&value.trim().isEmpty()))throw new IOException("备份内容无效");
      }
      if(kind==1&&total>65536)throw new IOException("备份记忆总量超限");
    }
  }
  private static void validatePreferences(JSONObject preferences) throws Exception {
    if(preferences==null)return;
    if(preferences.length()>512)throw new IOException("备份设置项过多");
    for(Iterator<String> files=preferences.keys();files.hasNext();){
      String name=files.next();
      if(!restorablePreferences(name))continue;
      if(!name.matches("[A-Za-z0-9_-]{1,120}"))throw new IOException("备份设置名称无效");
      JSONObject values=preferences.getJSONObject(name);
      if(values.length()>4096)throw new IOException("单组设置项过多");
      for(Iterator<String> keys=values.keys();keys.hasNext();){
        String key=keys.next();JSONObject item=values.getJSONObject(key);String type=item.optString("type");
        if(key.isEmpty()||key.length()>512||apiKeyField(key))throw new IOException("备份包含 API Key 或无效设置");
        Object value=item.opt("value");
        boolean valid=(type.equals("string")&&value instanceof String)
            ||(type.equals("boolean")&&value instanceof Boolean)
            ||(type.equals("int")&&value instanceof Number&&((Number)value).doubleValue()==((Number)value).intValue())
            ||(type.equals("long")&&value instanceof Number&&((Number)value).doubleValue()==((Number)value).longValue())
            ||(type.equals("float")&&value instanceof Number&&!Double.isNaN(((Number)value).doubleValue())&&!Double.isInfinite(((Number)value).doubleValue()))
            ||(type.equals("string-set")&&value instanceof JSONArray&&((JSONArray)value).length()<=1024);
        if(!valid)throw new IOException("备份设置值无效");
        if(type.equals("string-set")){JSONArray set=(JSONArray)value;for(int i=0;i<set.length();i++)if(!(set.get(i) instanceof String))throw new IOException("备份设置集合无效");}
      }
    }
  }
  private static void validateContinuations(JSONObject archive) throws Exception {
    if(archive==null)return;
    if(archive.optInt("schema")!=1||archive.optJSONObject("conversations")==null)throw new IOException("续聊归档版本无效");
    JSONObject conversations=archive.getJSONObject("conversations");
    if(conversations.length()>10000)throw new IOException("续聊数量超过限制");
    for(Iterator<String> keys=conversations.keys();keys.hasNext();){
      String key=keys.next();int separator=key.indexOf('|');
      if(separator<1||separator>160||key.length()-separator-1>160||key.indexOf('|',separator+1)>=0
          ||!key.substring(0,separator).matches("[^|]{1,160}"))throw new IOException("续聊编号无效");
      JSONObject record=conversations.getJSONObject(key),branch=record.optJSONObject("branch");
      if(record.optJSONArray("messages")==null||branch==null||branch.has("approval")||branch.has("approvalKey"))throw new IOException("续聊记录格式无效");
    }
  }
  private static void validateStickers(JSONArray items,Map<String,File> files) throws Exception {
    if(items.length()!=files.size()||items.length()>StickerLibraryStore.MAX_ITEMS)throw new IOException("备份表情包清单无效");
    HashSet<String> ids=new HashSet<>();long total=0;
    for(int i=0;i<items.length();i++){
      JSONObject item=items.getJSONObject(i);String id=item.getString("id"),mime=item.optString("mime");
      File file=files.get(id);long bytes=item.optLong("bytes");
      if(!StickerLibraryStore.validId(id)||!ids.add(id)||file==null||bytes<1||bytes>StickerLibraryStore.MAX_ITEM_BYTES||file.length()!=bytes)
        throw new IOException("备份表情包内容无效");
      total+=bytes;if(total>StickerLibraryStore.MAX_TOTAL_BYTES)throw new IOException("备份表情包总量超限");
      if(item.optString("name").length()>80)throw new IOException("备份表情包名称过长");
      StickerLibraryStore.validateArchiveImage(bytes(file),mime);
    }
  }
  boolean hasContent() throws Exception {
    if(data.getJSONArray("skills").length()>0||data.getJSONArray("memories").length()>0)return true;
    if(data.optJSONArray("stickers")!=null&&data.getJSONArray("stickers").length()>0)return true;
    JSONObject preferences=data.optJSONObject("preferences");
    if(preferences!=null&&!LocalToolModules.backupSwitches(preferences.optJSONObject(LocalToolCatalog.PREFS)).isEmpty())return true;
    if(preferences!=null)for(Iterator<String> it=preferences.keys();it.hasNext();){
      String name=it.next();if(restorablePreferences(name)&&preferences.getJSONObject(name).length()>0)return true;
    }
    JSONObject continuations=data.optJSONObject("continuations");
    if(continuations!=null&&continuations.optJSONObject("conversations")!=null
        &&continuations.getJSONObject("conversations").length()>0)return true;
    for(Map.Entry<String,File> entry:records.entrySet()){
      String key=entry.getKey();
      if((key.startsWith("background-")||key.startsWith("ball-image-"))&&entry.getValue().length()>0)return true;
      if(key.startsWith("api-sessions")){JSONObject rows=json(entry.getValue()).optJSONObject("sessions");if(rows!=null&&rows.length()>0)return true;}
      if(key.startsWith("official-retention")){JSONObject rows=json(entry.getValue()).optJSONObject("records");if(rows!=null&&rows.length()>0)return true;}
      if(key.startsWith("config")&&json(entry.getValue()).length()>0)return true;
    }
    return false;
  }
  private static final Set<String> SESSION_FIELDS=new HashSet<>(Arrays.asList(
      "preinjections","memoryRevisions","withdrawnRevisionsSent","contextCompactions","memoryMaintenance"));

  static JSONObject merge(JSONObject current,JSONObject incoming) throws Exception {
    JSONObject out=new JSONObject(current.toString());
    // Resolve branches before reading their sibling maps, regardless of JSON key order.
    JSONObject sessions=out.optJSONObject("sessions"),source=incoming.optJSONObject("sessions");
    Map<String,String> branches=new HashMap<>();
    if(sessions!=null&&source!=null)mergeSessions(sessions,source,branches);
    for(Iterator<String> it=incoming.keys();it.hasNext();){
      String key=it.next();Object next=incoming.get(key),old=out.opt(key);
      if(key.equals("sessions")&&sessions!=null&&source!=null)continue;
      if(!branches.isEmpty()&&SESSION_FIELDS.contains(key)&&next instanceof JSONObject){
        JSONObject values=(JSONObject)next,mapped=new JSONObject();
        for(Iterator<String> ids=values.keys();ids.hasNext();){
          String id=ids.next();
          mapped.put(branches.getOrDefault(id,id),values.get(id));
        }
        next=mapped;
      }
      if(!out.has(key)||old==JSONObject.NULL)out.put(key,next);
      else if(old instanceof JSONObject&&next instanceof JSONObject)out.put(key,merge((JSONObject)old,(JSONObject)next));
      else if(old instanceof JSONArray&&next instanceof JSONArray&&((JSONArray)old).length()==0)out.put(key,next);
      else if(key.equals("counter")&&old instanceof Number&&next instanceof Number)out.put(key,Math.max(((Number)old).longValue(),((Number)next).longValue()));
    }
    return out;
  }
  private static boolean sameBranch(JSONArray local,JSONArray source) throws Exception {
    return local.length()<=source.length()?isPrefix(local,source):isPrefix(source,local);
  }
  private static void mergeSessions(JSONObject sessions,JSONObject incoming,Map<String,String> branches) throws Exception {
    for(Iterator<String> keys=incoming.keys();keys.hasNext();){
      String id=keys.next();
      JSONObject source=incoming.getJSONObject(id);
      if(!sessions.has(id)){sessions.put(id,source);continue;}
      JSONObject local=sessions.getJSONObject(id);
      JSONArray before=local.getJSONArray("messages"),after=source.getJSONArray("messages");
      if(!sameBranch(before,after)){
        // Both retries and later backups of this branch must use the same destination.
        String base="shell-restore-"+UUID.nameUUIDFromBytes(id.getBytes(StandardCharsets.UTF_8)),copy=base;
        int suffix=0;
        while(incoming.has(copy)||(sessions.has(copy)&&!sameBranch(sessions.getJSONObject(copy).getJSONArray("messages"),after)))
          copy=base+"-"+(++suffix);
        branches.put(id,copy);
        if(!sessions.has(copy)){
          JSONObject restored=new JSONObject().put("id",copy);
          for(Iterator<String> fields=source.keys();fields.hasNext();){
            String field=fields.next();if(!field.equals("id"))restored.put(field,source.get(field));
          }
          sessions.put(copy,restored);
          continue;
        }
        local=sessions.getJSONObject(copy);
        before=local.getJSONArray("messages");
      }
      for(Iterator<String> fields=source.keys();fields.hasNext();){
        String field=fields.next();
        if(!local.has(field))local.put(field,source.get(field));
      }
      if(after.length()<=before.length())continue;
      local.put("messages",after);
      if(!source.isNull("current_message_id"))local.put("current_message_id",source.get("current_message_id"));
      for(String field:new String[]{"version","updated_at"})
        if(source.optDouble(field,0)>local.optDouble(field,0))local.put(field,source.get(field));
    }
  }
  private static boolean isPrefix(JSONArray prefix,JSONArray rows) throws Exception {
    if(prefix.length()>rows.length())return false;
    for(int i=0;i<prefix.length();i++)
      if(!sameValue(prefix.get(i),rows.get(i)))return false;
    return true;
  }
  // Object field order can change between ZIP serialization and the local page store.
  private static boolean sameValue(Object left,Object right) throws Exception {
    if(left instanceof JSONObject&&right instanceof JSONObject){
      JSONObject a=(JSONObject)left,b=(JSONObject)right;
      if(a.length()!=b.length())return false;
      for(Iterator<String> keys=a.keys();keys.hasNext();){
        String key=keys.next();
        if(!b.has(key)||!sameValue(a.get(key),b.get(key)))return false;
      }
      return true;
    }
    if(left instanceof JSONArray&&right instanceof JSONArray){
      JSONArray a=(JSONArray)left,b=(JSONArray)right;
      return a.length()==b.length()&&isPrefix(a,b);
    }
    return Objects.equals(left,right);
  }
  static JSONObject mergeConfig(JSONObject current,JSONObject incoming,JSONObject defaults) throws Exception {
    JSONObject out=new JSONObject(current.toString());
    for(Iterator<String> it=incoming.keys();it.hasNext();){String key=it.next();
      if(sensitiveField(key)||key.equalsIgnoreCase("mode")||key.equalsIgnoreCase("endpoint")&&!current.optString("key").isEmpty())continue;
      if(!current.has(key)||String.valueOf(current.opt(key)).equals(String.valueOf(defaults.opt(key))))out.put(key,stripSensitive(incoming.get(key)));
    }
    return out;
  }
  private static Object stripSensitive(Object value) throws Exception {
    if(value instanceof JSONObject){
      JSONObject source=(JSONObject)value,result=new JSONObject();
      for(Iterator<String> keys=source.keys();keys.hasNext();){String key=keys.next();if(!sensitiveField(key))result.put(key,stripSensitive(source.get(key)));}
      return result;
    }
    if(value instanceof JSONArray){
      JSONArray source=(JSONArray)value,result=new JSONArray();
      for(int i=0;i<source.length();i++)result.put(stripSensitive(source.get(i)));
      return result;
    }
    return value;
  }
  static String text(File file) throws Exception {return new String(bytes(file),StandardCharsets.UTF_8);}
  static byte[] bytes(File file) throws Exception {if(file.length()>MAX_ENTRY)throw new IOException("备份项目过大");return Files.readAllBytes(file.toPath());}
  static JSONObject json(File file) throws Exception {return new JSONObject(text(file));}
  @Override public void close(){remove(directory,directory);}
  private static void remove(File root,File file){try{if(!file.getCanonicalPath().equals(root.getCanonicalPath())&&!file.getCanonicalPath().startsWith(root.getCanonicalPath()+File.separator))return;File[] children=file.listFiles();if(children!=null)for(File child:children)remove(root,child);file.delete();}catch(IOException ignored){}}
}
