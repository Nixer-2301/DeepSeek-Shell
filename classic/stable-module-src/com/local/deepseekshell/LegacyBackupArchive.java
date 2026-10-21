package com.local.deepseekshell;

import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.*;
import java.util.zip.*;
import org.json.*;

/** Decodes the actual 1.1.9 ZIP format. No network, credentials or arbitrary paths. */
final class LegacyBackupArchive implements AutoCloseable {
  static final long MAX_ENTRY=64L*1024*1024, MAX_TOTAL=128L*1024*1024;
  final File directory;
  final LinkedHashMap<String,File> records=new LinkedHashMap<>();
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
          if(entry.isDirectory()){if(!name.equals("vault/"))throw new IOException("备份目录无效");continue;}
          boolean meta=name.equals("data.json")||name.equals("manifest.json");
          String key="";
          if(!meta){
            if(!name.startsWith("vault/")||!(name.endsWith(".json")||name.endsWith(".bin")))throw new IOException("不是支持的 Shell ZIP");
            key=name.substring(6,name.lastIndexOf('.'));
            if(!recordKey(key))throw new IOException("备份包含不支持的记录");
            boolean binary=key.startsWith("background-")||key.startsWith("ball-image-")||key.startsWith("attachment-source-");
            if(binary!=name.endsWith(".bin"))throw new IOException("备份记录类型不匹配");
          }
          File target=new File(result.directory,name);
          if(!target.getCanonicalPath().startsWith(result.directory.getCanonicalPath()+File.separator))throw new IOException("备份路径越界");
          if(!target.getParentFile().isDirectory()&&!target.getParentFile().mkdirs())throw new IOException("无法创建恢复暂存目录");
          long bytes=0;
          try(FileOutputStream out=new FileOutputStream(target)){int n;while((n=zip.read(buffer))!=-1){bytes+=n;total+=n;if(bytes>MAX_ENTRY||total>MAX_TOTAL)throw new IOException("备份解压大小超过安全限制");out.write(buffer,0,n);}}
          zip.closeEntry();
          if(!meta)result.records.put(key,target);
        }
      }
      JSONObject manifest=json(new File(result.directory,"manifest.json"));
      result.data=json(new File(result.directory,"data.json"));
      if(manifest.optInt("schema")!=1||manifest.optJSONArray("records")==null||result.data.optInt("schema")!=1
          ||result.data.optJSONArray("skills")==null||result.data.optJSONArray("memories")==null)throw new IOException("备份格式版本无效");
      JSONArray declared=manifest.getJSONArray("records");
      if(declared.length()!=result.records.size())throw new IOException("备份清单不完整");
      HashSet<String> declaredKeys=new HashSet<>();
      for(int i=0;i<declared.length();i++){String key=declared.getString(i);if(!declaredKeys.add(key)||!result.records.containsKey(key))throw new IOException("备份缺少记录");}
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
  boolean hasContent() throws Exception {
    if(data.getJSONArray("skills").length()>0||data.getJSONArray("memories").length()>0)return true;
    for(Map.Entry<String,File> entry:records.entrySet()){
      String key=entry.getKey();
      if(key.startsWith("api-sessions")){JSONObject rows=json(entry.getValue()).optJSONObject("sessions");if(rows!=null&&rows.length()>0)return true;}
      if(key.startsWith("official-retention")){JSONObject rows=json(entry.getValue()).optJSONObject("records");if(rows!=null&&rows.length()>0)return true;}
      if(key.startsWith("config")&&json(entry.getValue()).length()>0)return true;
    }
    return false;
  }
  static JSONObject merge(JSONObject current,JSONObject incoming) throws Exception {
    JSONObject out=new JSONObject(current.toString());
    for(Iterator<String> it=incoming.keys();it.hasNext();){
      String key=it.next();Object next=incoming.get(key),old=out.opt(key);
      if(!out.has(key)||old==JSONObject.NULL)out.put(key,next);
      else if(old instanceof JSONObject&&next instanceof JSONObject)out.put(key,merge((JSONObject)old,(JSONObject)next));
      else if(old instanceof JSONArray&&next instanceof JSONArray&&((JSONArray)old).length()==0)out.put(key,next);
      else if(key.equals("counter")&&old instanceof Number&&next instanceof Number)out.put(key,Math.max(((Number)old).longValue(),((Number)next).longValue()));
    }
    return out;
  }
  static JSONObject mergeConfig(JSONObject current,JSONObject incoming,JSONObject defaults) throws Exception {
    JSONObject out=new JSONObject(current.toString());
    for(Iterator<String> it=incoming.keys();it.hasNext();){String key=it.next(),normalized=key.toLowerCase(Locale.ROOT).replace("_","").replace("-","");
      if(normalized.equals("mode")||normalized.equals("key")||normalized.equals("endpoint")||normalized.equals("headers")||normalized.matches(".*(token|password|secret|credential|cookie|auth|private|apikey).*"))continue;
      if(!current.has(key)||String.valueOf(current.opt(key)).equals(String.valueOf(defaults.opt(key))))out.put(key,incoming.get(key));
    }
    return out;
  }
  static String text(File file) throws Exception {return new String(bytes(file),StandardCharsets.UTF_8);}
  static byte[] bytes(File file) throws Exception {if(file.length()>MAX_ENTRY)throw new IOException("备份项目过大");return Files.readAllBytes(file.toPath());}
  static JSONObject json(File file) throws Exception {return new JSONObject(text(file));}
  @Override public void close(){remove(directory,directory);}
  private static void remove(File root,File file){try{if(!file.getCanonicalPath().equals(root.getCanonicalPath())&&!file.getCanonicalPath().startsWith(root.getCanonicalPath()+File.separator))return;File[] children=file.listFiles();if(children!=null)for(File child:children)remove(root,child);file.delete();}catch(IOException ignored){}}
}
