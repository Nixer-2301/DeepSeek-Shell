package com.local.deepseekshell;

import android.Manifest;
import android.app.Activity;
import android.content.*;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.*;
import android.provider.Settings;
import android.util.AtomicFile;
import android.widget.Toast;
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.lang.reflect.*;
import java.util.*;
import org.json.*;

/** Local-only recovery from legacy Documents ZIPs, before the renderer's first load. */
public final class LegacyBackupMigration {
  private static final String PREFS="shell_legacy_zip_restore_v1";
  private static final Handler MAIN=new Handler(Looper.getMainLooper());
  private static boolean attempted;
  private LegacyBackupMigration(){}
  static Object field(Object owner,String name) throws Exception {Field f=owner.getClass().getDeclaredField(name);f.setAccessible(true);return f.get(owner);}
  static Object invoke(Object owner,String name,Class<?>[] types,Object...args) throws Exception {
    Method m=owner.getClass().getDeclaredMethod(name,types);m.setAccessible(true);
    try{return m.invoke(owner,args);}catch(InvocationTargetException e){if(e.getCause() instanceof Exception)throw (Exception)e.getCause();throw e;}
  }
  static boolean access(Context c){return Build.VERSION.SDK_INT>=30?Environment.isExternalStorageManager():c.checkSelfPermission(Manifest.permission.READ_EXTERNAL_STORAGE)==PackageManager.PERMISSION_GRANTED;}
  private static SharedPreferences prefs(Context c){return c.getSharedPreferences(PREFS,Context.MODE_PRIVATE);}
  public static void onResume(Activity activity){MAIN.postDelayed(()->checkAccess(activity),500);}
  static boolean hasLegacyBackup(Context context){
    if(!access(context))return false;
    return !candidates(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOCUMENTS)).isEmpty();
  }
  private static void checkAccess(Activity a){
    if(a.isFinishing()||a.isDestroyed()||prefs(a).getBoolean("complete",false))return;
    try {
      Object vault=field(a,"vault");String scope=(String)field(a,"dataScope");
      if(vault==null||scope==null||scope.isEmpty())return;
      if(access(a)){
        if(prefs(a).getBoolean("awaiting_access",false)){
          prefs(a).edit().putBoolean("awaiting_access",false).commit();
          synchronized(LegacyBackupMigration.class){attempted=false;}
          // A new document discards any pre-permission empty snapshot, not user data.
          invoke(a,"k4",new Class<?>[]{boolean.class},Boolean.TRUE.equals(field(a,"api")));
        }
        return;
      }
      if(prefs(a).getBoolean("access_requested",false)||hasLocalData(a,vault,scope))return;
      prefs(a).edit().putBoolean("access_requested",true).putBoolean("awaiting_access",true).commit();
      if(Build.VERSION.SDK_INT>=30){
        Intent intent=new Intent(Settings.ACTION_MANAGE_APP_ALL_FILES_ACCESS_PERMISSION,Uri.parse("package:"+a.getPackageName()));
        try{a.startActivity(intent);}catch(ActivityNotFoundException unavailable){a.startActivity(new Intent(Settings.ACTION_MANAGE_ALL_FILES_ACCESS_PERMISSION));}
      }else a.requestPermissions(new String[]{Manifest.permission.READ_EXTERNAL_STORAGE},9141);
    }catch(Exception ignored){/* No store reset or repeated permission prompting on failure. */}
  }
  static boolean hasLocalData(Context context,Object vault,String scope) throws Exception {
    if(MemoryStore.list(context).length()>0)return true;
    JSONArray skills=SkillStore.list(context);
    for(int i=0;i<skills.length();i++)if(!"builtin".equals(skills.getJSONObject(i).optString("source")))return true;
    for(String kind:new String[]{"api-sessions","official-retention"}){
      String raw=rawRead(vault,kind+"-"+scope);
      if(raw==null||raw.trim().isEmpty())continue;
      try{JSONObject obj=new JSONObject(raw);
        if(kind.equals("api-sessions")&&obj.optInt("schema")==2){
          JSONObject entries=obj.getJSONObject("entries");
          for(Iterator<String> keys=entries.keys();keys.hasNext();)if(entries.getJSONObject(keys.next()).getInt("count")>0)return true;
          obj=obj.getJSONObject("data");
        }
        if(LegacyBackupArchive.emptyPlaceholder(obj))continue;JSONObject rows=obj.optJSONObject(kind.equals("api-sessions")?"sessions":"records");
        if(rows!=null&&rows.length()>0){
          if(kind.equals("official-retention"))return true;
          for(Iterator<String> it=rows.keys();it.hasNext();){JSONObject session=rows.optJSONObject(it.next());
            if(session==null)return true;
            JSONArray messages=session.optJSONArray("messages");
            if(messages==null||messages.length()>0||!session.optString("prompt").trim().isEmpty())return true;
            String title=session.optString("title");if(!title.isEmpty()&&!title.equals("新对话"))return true;
          }
        }
        if(obj.length()>0&&rows==null&&!(obj.length()==1&&obj.optInt("schema")==1))return true;}
      catch(Exception malformed){return true;}
    }
    return false;
  }
  static void prepare(Activity activity,Object vault){
    try{restoreOnce(activity,vault);}catch(Exception deferred){/* External access failure must not lock an empty private store. */}
    if(!access(activity)&&!prefs(activity).getBoolean("access_requested",false))MAIN.post(()->checkAccess(activity));
  }
  public static String read(Activity activity,Object vault,String key) throws Exception {
    prepare(activity,vault);
    String raw=readText(vault,key);
    return raw!=null&&raw.trim().isEmpty()?null:raw;
  }
  static String readText(Object vault,String key) throws Exception{return SessionPages.exportText(vault,key);}
  static void writeText(Object vault,String key,String text) throws Exception{SessionPages.importText(vault,key,text);}
  static String rawRead(Object vault,String key) throws Exception{return (String)invoke(vault,"d",new Class<?>[]{String.class},key);}
  static void rawWrite(Object vault,String key,String text) throws Exception {invoke(vault,"f",new Class<?>[]{String.class,String.class},key,text);}
  static List<File> candidates(File documents){
    ArrayList<File> files=new ArrayList<>();
    for(File dir:new File[]{documents,new File(documents,"DeepSeek Shell Free"),new File(documents,"DeepSeek Shell"),new File(documents,"DeepSeek Shell/Memory")}){
      File[] found=dir.listFiles();if(found==null)continue;
      for(File f:found)if(f.isFile()&&f.canRead()&&f.getName().matches("DeepSeek[- ]Shell[- ]Free.*\\.zip")&&f.length()>0&&f.length()<=LegacyBackupArchive.MAX_TOTAL){
        try{if(f.getCanonicalPath().startsWith(documents.getCanonicalPath()+File.separator))files.add(f);}catch(IOException ignored){}
      }
    }
    files.sort((a,b)->{int order=b.getName().compareTo(a.getName());return order!=0?order:Long.compare(b.lastModified(),a.lastModified());});
    return files;
  }
  private static synchronized void restoreOnce(Activity activity,Object vault){
    if(attempted||prefs(activity).getBoolean("complete",false))return;
    List<File> archives=candidates(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOCUMENTS));
    if(archives.isEmpty()&&!access(activity))return; // No permission is not evidence that no backup exists.
    attempted=true;
    if(archives.isEmpty()){prefs(activity).edit().putBoolean("complete",true).commit();return;}
    String scope;try{scope=(String)field(activity,"dataScope");if(scope==null||!scope.matches("[a-f0-9]{40}"))return;}catch(Exception error){return;}
    restoreCandidates(activity,vault,scope,archives);
  }
  static void restoreCandidates(Activity activity,Object vault,String scope,List<File> archives){
    for(File file:archives){
      boolean selected=false;
      try(InputStream input=new FileInputStream(file);LegacyBackupArchive backup=LegacyBackupArchive.extract(input,activity.getCacheDir())){
        if(!backup.hasContent())continue;
        selected=true;
        JSONObject defaults=new JSONObject();
        try{defaults=(JSONObject)invoke(activity,"M1",new Class<?>[]{});}catch(Exception ignored){}
        int count=restore(activity,vault,scope,defaults,backup);
        // Refresh in-memory settings, without changing the currently active browser mode.
        try{String config=readText(vault,"config-"+scope);if(config!=null){Field f=activity.getClass().getDeclaredField("config");f.setAccessible(true);f.set(activity,new JSONObject(config));}}catch(Exception ignored){}
        if(!prefs(activity).edit().putBoolean("complete",true).commit())throw new IOException("无法记录恢复状态");
        final int restored=count;
        if(restored>0)MAIN.post(()->Toast.makeText(activity,"旧版备份已恢复，原 ZIP 已保留",Toast.LENGTH_SHORT).show());
        return;
      }catch(Exception failure){
        // A selected ZIP may already have committed several stores. Never mix in an older snapshot.
        if(selected){
          MAIN.post(()->Toast.makeText(activity,"备份恢复未完成，部分数据可能已写入。请保留原 ZIP，重启后重试",Toast.LENGTH_LONG).show());
          return;
        }
      }
    }
    MAIN.post(()->Toast.makeText(activity,"未找到可完整读取的 Shell 备份，原 ZIP 和本机数据已保留",Toast.LENGTH_LONG).show());
  }
  static int restore(Context context,Object vault,String scope,JSONObject defaults,LegacyBackupArchive backup) throws Exception {
    StickerLibraryStore.checkImport(context,backup.data.optJSONArray("stickers"),backup.stickerFiles);
    int count=0;
    synchronized(vault){
      for(Map.Entry<String,File> entry:backup.records.entrySet()){
        String original=entry.getKey(),key=original;
        if(original.matches("(config|api-sessions|official-retention|attachments|background|ball-image)(-[a-f0-9]{40}|-[a-f0-9]{64})?"))key=original.replaceFirst("(-[a-f0-9]{40}|-[a-f0-9]{64})$","")+"-"+scope;
        boolean binary=entry.getValue().getName().endsWith(".bin");
        if(binary){byte[] old=(byte[])invoke(vault,"e",new Class<?>[]{String.class},key);if(old==null){invoke(vault,"g",new Class<?>[]{String.class,byte[].class},key,LegacyBackupArchive.bytes(entry.getValue()));count++;}continue;}
        String incoming=LegacyBackupArchive.text(entry.getValue()),old=readText(vault,key);
        if(original.startsWith("config")){
          JSONObject merged=LegacyBackupArchive.mergeConfig(old==null?new JSONObject():new JSONObject(old),new JSONObject(incoming),defaults);
          if(old==null||!new JSONObject(old).toString().equals(merged.toString())){writeText(vault,key,merged.toString());count++;}
        }else if(original.startsWith("api-sessions")||original.startsWith("official-retention")){
          JSONObject source=new JSONObject(incoming),current=old==null||old.trim().isEmpty()?new JSONObject():new JSONObject(old);
          if(current.has("schema")&&current.optInt("schema")!=1)continue;
          JSONObject merged=LegacyBackupArchive.merge(current,source);
          if(old==null||!current.toString().equals(merged.toString())){writeText(vault,key,merged.toString());count++;}
        }else if(original.startsWith("attachments-")&&old!=null){
          JSONObject index=old.trim().isEmpty()?new JSONObject():new JSONObject(old);
          JSONObject source=new JSONObject(incoming);
          int before=index.length();
          for(Iterator<String> ids=source.keys();ids.hasNext();){
            String id=ids.next();
            if(!index.has(id))index.put(id,source.get(id));
          }
          if(index.length()>before){writeText(vault,key,index.toString());count++;}
        }else if(old==null){writeText(vault,key,incoming);count++;}
      }
      count+=MemoryStore.importItems(context,backup.data.getJSONArray("memories"));
      JSONArray skills=backup.data.getJSONArray("skills"),existing=SkillStore.list(context);HashSet<String> ids=new HashSet<>();
      for(int i=0;i<existing.length();i++)ids.add(existing.getJSONObject(i).optString("id"));
      for(int i=0;i<skills.length();i++){JSONObject item=skills.getJSONObject(i);if(ids.contains(item.getString("id")))continue;SkillStore.save(context,item.getString("id"),item.optString("name","SKILL"),item.getString("content"),item.optString("source","import"));ids.add(item.getString("id"));count++;}
    }
    count+=restorePreferences(context,backup.data.optJSONObject("preferences"));
    count+=restoreContinuations(context,backup.data.optJSONObject("continuations"));
    count+=StickerLibraryStore.importArchive(context,backup.data.optJSONArray("stickers"),backup.stickerFiles);
    return count;
  }
  private static int restorePreferences(Context context,JSONObject archive) throws Exception {
    if(archive==null)return 0;
    // The two selectors reference the same library. Never depend on JSON file/key order.
    int count=PersonaStore.restorePersonas(context,strings(archive.optJSONObject(PersonaStore.PREFS)),
        strings(archive.optJSONObject(InformationStore.PREFS)));
    count+=LocalToolModules.stageRestore(context,archive.optJSONObject(LocalToolCatalog.PREFS));
    for(Iterator<String> files=archive.keys();files.hasNext();){
      String name=files.next();
      if(PersonaStore.PREFS.equals(name)||InformationStore.PREFS.equals(name))continue;
      if(!LegacyBackupArchive.restorablePreferences(name))continue;
      JSONObject values=archive.getJSONObject(name);
      SharedPreferences target=context.getSharedPreferences(name,Context.MODE_PRIVATE);
      Map<String,?> current=target.getAll();SharedPreferences.Editor edit=target.edit();int added=0;
      for(Iterator<String> keys=values.keys();keys.hasNext();){
        String key=keys.next();if(current.containsKey(key)||LegacyBackupArchive.sensitiveField(key))continue;
        JSONObject item=values.getJSONObject(key);String type=item.getString("type");Object value=item.get("value");
        if("string".equals(type))edit.putString(key,(String)value);
        else if("boolean".equals(type))edit.putBoolean(key,(Boolean)value);
        else if("int".equals(type))edit.putInt(key,((Number)value).intValue());
        else if("long".equals(type))edit.putLong(key,((Number)value).longValue());
        else if("float".equals(type))edit.putFloat(key,((Number)value).floatValue());
        else if("string-set".equals(type)){
          JSONArray array=(JSONArray)value;HashSet<String> set=new HashSet<>();
          for(int i=0;i<array.length();i++)set.add(array.getString(i));
          edit.putStringSet(key,set);
        }else throw new IOException("备份设置类型无效");
        added++;
      }
      if(added>0){if(!edit.commit())throw new IOException("应用设置未能恢复："+name);count+=added;}
    }
    return count;
  }
  private static Map<String,String> strings(JSONObject values) {
    Map<String,String> result=new HashMap<>();
    if(values!=null)for(Iterator<String> keys=values.keys();keys.hasNext();){
      String key=keys.next();JSONObject item=values.optJSONObject(key);
      if(item!=null&&"string".equals(item.optString("type"))&&item.opt("value") instanceof String)
        result.put(key,item.optString("value"));
    }
    return result;
  }
  private static int restoreContinuations(Context context,JSONObject incoming) throws Exception {
    if(incoming==null||incoming.optJSONObject("conversations")==null)return 0;
    JSONObject source=incoming.getJSONObject("conversations");
    if(source.length()==0)return 0;
    if(!access(context))throw new IOException("导入 API 续聊需要 Documents 访问权限");
    File documents=Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOCUMENTS);
    if(!documents.isDirectory()&&!documents.mkdirs())throw new IOException("无法创建 Documents 目录");
    File path=new File(documents,"DeepSeek-Shell-API-continuations.json");AtomicFile file=new AtomicFile(path);
    JSONObject data;
    try{data=new JSONObject(new String(file.readFully(),StandardCharsets.UTF_8));}
    catch(FileNotFoundException missing){
      if(path.exists()||new File(path.getPath()+".bak").exists())throw missing;
      data=new JSONObject().put("schema",1).put("conversations",new JSONObject());
    }
    if(data.optInt("schema")!=1||data.optJSONObject("conversations")==null)throw new IOException("本机 API 续聊归档格式无效");
    JSONObject current=data.getJSONObject("conversations");int added=0;
    for(Iterator<String> keys=source.keys();keys.hasNext();){
      String key=keys.next();if(!current.has(key)){current.put(key,source.get(key));added++;}
    }
    if(added==0)return 0;
    byte[] encoded=data.toString().getBytes(StandardCharsets.UTF_8);
    if(encoded.length>LegacyBackupArchive.MAX_ENTRY)throw new IOException("API 续聊归档超过大小上限");
    java.io.FileOutputStream output=null;
    try{output=file.startWrite();output.write(encoded);file.finishWrite(output);output=null;}
    finally{if(output!=null)file.failWrite(output);}
    return added;
  }
}
