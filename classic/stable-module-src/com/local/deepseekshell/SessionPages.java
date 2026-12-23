package com.local.deepseekshell;

import android.app.Activity;
import org.json.JSONArray;
import org.json.JSONObject;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import java.util.WeakHashMap;

/** API history lives in immutable encrypted pages. The vault's AtomicFile for
 * the index is the only commit point. Page keys never come from the renderer. */
public final class SessionPages {
    private static final int SIZE = 128;
    private static final int READ_CHARS = 1_000_000;
    private SessionPages() {}

    // A lost renderer reply can be recovered only while the exact commit is
    // still current. Never keep chat text or put bridge IDs into a backup.
    private static final class Receipt {
        final String id,revision;
        final JSONObject stamps;
        final byte[] hash;
        Receipt(String id,String text,JSONObject reply) throws NoSuchAlgorithmException {
            this.id=id;
            revision=reply.optString("revision",null);
            stamps=reply.optJSONObject("stamps");
            hash=digest(text);
        }
        private static byte[] digest(String text) throws NoSuchAlgorithmException {
            MessageDigest sha=MessageDigest.getInstance("SHA-256");
            // Do not allocate a second archive-sized buffer for long official chats.
            for(int start=0;start<text.length();){
                int end=Math.min(text.length(),start+32768);
                if(end<text.length() && Character.isHighSurrogate(text.charAt(end-1)))end--;
                sha.update(text.substring(start,end).getBytes(StandardCharsets.UTF_8));
                start=end;
            }
            return sha.digest();
        }
    }
    // Access each partition map only under the same vault lock as disk writes.
    private static final Map<Object,Map<String,Receipt>> receipts=new WeakHashMap<>();
    private static synchronized Map<String,Receipt> receiptsFor(Object vault) {
        Map<String,Receipt> current=receipts.get(vault);
        if(current==null){current=new LinkedHashMap<>();receipts.put(vault,current);}
        return current;
    }
    private static void remember(Object vault,String key,JSONObject request,String text,JSONObject reply) {
        String id=request.optString("id","");
        if(id.isEmpty()||id.length()>100)return;
        try {
            Receipt saved=new Receipt(id,text,reply);
            Map<String,Receipt> current=receiptsFor(vault);
            if(current.size()>=8)current.remove(current.keySet().iterator().next());
            current.put(key,saved);
        } catch(NoSuchAlgorithmException unavailable) {
            // Receipt recovery is optional. The normal write already succeeded.
        }
    }
    private static void check(boolean valid) throws IOException {
        if (!valid) throw new IOException("Invalid or stale session archive");
    }
    private static String revision() { return UUID.randomUUID().toString(); }
    private static boolean api(String key) { return key.startsWith("api-sessions-"); }
    private static int pages(int count) { return count == 0 ? 0 : 1 + (count - 1) / SIZE; }
    private static String pageKey(String name) throws IOException {
        check(name.matches("chat-page-[0-9a-f-]{36}"));
        return name;
    }
    private static String readPage(Object vault, String name) throws Exception {
        String text = LegacyBackupMigration.rawRead(vault, pageKey(name));
        check(text != null && !text.isEmpty());
        return text;
    }
    private static void discard(Object vault, List<String> names) {
        for (String name : names) try {
            LegacyBackupMigration.invoke(vault, "a", new Class<?>[]{String.class}, pageKey(name));
        } catch (Exception ignored) { /* The committed index always wins. */ }
    }
    private static void retire(JSONObject entry, List<String> old) throws Exception {
        JSONArray keys = entry.getJSONArray("keys");
        for (int i=0; i<keys.length(); i++) old.add(keys.getString(i));
    }
    private static void writePage(Object vault, JSONArray rows, int index, JSONArray keys,
                                  List<String> created, List<String> old) throws Exception {
        String name = "chat-page-" + revision();
        String text = rows.toString();
        check(text != null);
        created.add(name);
        LegacyBackupMigration.rawWrite(vault, name, text);
        check(text.equals(readPage(vault,name)));
        if (index < keys.length()) old.add(keys.getString(index));
        keys.put(index, name);
    }
    private static JSONObject index(JSONObject data, JSONObject entries) throws Exception {
        return new JSONObject().put("schema",2).put("revision",revision()).put("entries",entries)
                .put("data",data).put("preinjections",data.optJSONObject("preinjections"));
    }
    private static JSONObject empty() throws Exception {
        return new JSONObject().put("schema",1).put("counter",0).put("sessions",new JSONObject());
    }
    private static void validate(JSONObject data) throws Exception {
        check(data.getInt("schema")==1 && data.getLong("counter")>=0 && data.has("sessions"));
        data.getJSONObject("sessions");
    }
    private static JSONObject checkedIndex(JSONObject root) throws Exception {
        check(root.getInt("schema")==2 && !root.getString("revision").isEmpty());
        JSONObject data = root.getJSONObject("data"), entries = root.getJSONObject("entries");
        validate(data);
        JSONObject sessions = data.getJSONObject("sessions");
        check(sessions.length()==entries.length());
        for (Iterator<String> it=sessions.keys();it.hasNext();) {
            String id=it.next(); JSONObject entry=entries.getJSONObject(id);
            int count=entry.getInt("count");
            check(count>=0 && entry.getJSONArray("keys").length()==pages(count)
                    && id.equals(sessions.getJSONObject(id).getString("id")));
        }
        return root;
    }
    private static String commit(Object vault, String key, JSONObject root, List<String> old) throws Exception {
        String text=checkedIndex(root).toString();
        check(text!=null);
        LegacyBackupMigration.rawWrite(vault,key,text);
        // Do not reclaim the previous generation until the new manifest is readable.
        check(text.equals(LegacyBackupMigration.rawRead(vault,key)));
        discard(vault,old);
        return text;
    }
    /** Used for initial conversion and explicit backup imports only. */
    private static JSONObject replace(Object vault,String key,JSONObject data,JSONObject prior) throws Exception {
        validate(data);
        JSONObject sessions=data.getJSONObject("sessions"), entries=new JSONObject();
        List<String> created=new ArrayList<>(), old=new ArrayList<>();
        if (prior!=null) {
            JSONObject previous=checkedIndex(prior).getJSONObject("entries");
            for (Iterator<String> it=previous.keys();it.hasNext();) retire(previous.getJSONObject(it.next()),old);
        }
        JSONObject root=index(data,entries);
        try {
            for (Iterator<String> it=sessions.keys();it.hasNext();) {
                String id=it.next(); JSONObject session=sessions.getJSONObject(id);
                if(!session.has("id"))session.put("id",id);
                check(id.equals(session.getString("id")));
                JSONArray rows=session.getJSONArray("messages"), keys=new JSONArray();
                for(int start=0;start<rows.length();start+=SIZE){
                    JSONArray batch=new JSONArray();
                    for(int j=start;j<Math.min(start+SIZE,rows.length());j++)batch.put(rows.getJSONObject(j));
                    writePage(vault,batch,start/SIZE,keys,created,old);
                }
                session.remove("messages");
                entries.put(id,new JSONObject().put("count",rows.length()).put("keys",keys).put("stamp",revision()));
            }
        } catch(Exception failure){discard(vault,created);throw failure;}
        commit(vault,key,root,old);
        return root;
    }
    public static boolean load(Activity activity,Object vault,String key,JSONObject request,JSONObject reply) throws Exception {
        if(request.has("saveReceipt")){
            synchronized(vault){
                Receipt saved=receiptsFor(vault).get(key);
                if(saved==null || !saved.id.equals(request.getString("saveReceipt")))return true;
                String text=LegacyBackupMigration.rawRead(vault,key);
                if(text!=null && MessageDigest.isEqual(saved.hash,Receipt.digest(text))){
                    reply.put("saveReceipt",saved.id);
                    if(api(key))reply.put("revision",saved.revision).put("stamps",saved.stamps);
                }
                return true; // No migration, config or chat data on a confirmation read.
            }
        }
        if(activity!=null && !request.has("history"))LegacyBackupMigration.prepare(activity,vault);
        synchronized(vault){
            String text=LegacyBackupMigration.rawRead(vault,key);
            if(!api(key)){
                check(!request.has("history"));
                reply.put("data",text==null||text.trim().isEmpty()?JSONObject.NULL:new JSONObject(text));
                return false;
            }
            JSONObject root=text==null||text.trim().isEmpty()?empty():new JSONObject(text);
            if(request.has("history")){
                JSONObject read=request.getJSONObject("history");
                JSONObject entry=checkedIndex(root).getJSONObject("entries").getJSONObject(read.getString("session"));
                check(entry.getString("stamp").equals(read.getString("stamp")));
                JSONArray keys=entry.getJSONArray("keys"), batch=new JSONArray();
                int start=read.getInt("start");check(start>=0 && start<keys.length());
                int chars=0;
                for(int i=start;i<keys.length()&&chars<READ_CHARS;i++){
                    String page=readPage(vault,keys.getString(i));
                    batch.put(page);chars+=page.length();
                }
                reply.put("pages",batch);
                return true;
            }
            if(LegacyBackupArchive.emptyPlaceholder(root)){
                if(!root.has("schema"))root.put("schema",1);
                if(!root.has("counter"))root.put("counter",0);
                if(!root.has("sessions"))root.put("sessions",new JSONObject());
            }
            root=root.optInt("schema")==2?checkedIndex(root):replace(vault,key,root,null);
            JSONObject entries=root.getJSONObject("entries");
            for(Iterator<String> it=entries.keys();it.hasNext();)entries.getJSONObject(it.next()).remove("keys");
            reply.put("data",root.getJSONObject("data")).put("historyIndex",new JSONObject()
                    .put("revision",root.getString("revision")).put("size",SIZE).put("entries",entries));
            return false;
        }
    }
    public static void save(Object vault,String key,JSONObject request,JSONObject reply) throws Exception {
        synchronized(vault){
            receiptsFor(vault).remove(key);
            if(!api(key)){
                check(!request.has("historyPatch"));
                String text=request.getJSONObject("data").toString();
                check(text!=null);
                LegacyBackupMigration.rawWrite(vault,key,text);
                remember(vault,key,request,text,reply);
                return;
            }
            JSONObject patch=request.getJSONObject("historyPatch");
            JSONObject root=checkedIndex(new JSONObject(LegacyBackupMigration.rawRead(vault,key)));
            check(root.getString("revision").equals(patch.getString("base")));
            JSONObject entries=root.getJSONObject("entries"),sessions=root.getJSONObject("data").getJSONObject("sessions");
            JSONObject data=patch.getJSONObject("fields");
            check(!data.has("sessions") && data.getLong("counter")>=root.getJSONObject("data").getLong("counter"));
            data.put("sessions",sessions);
            validate(data);
            JSONArray removed=patch.getJSONArray("removed"),changes=patch.getJSONArray("changes");
            List<String> created=new ArrayList<>(),old=new ArrayList<>();
            JSONObject stamps=new JSONObject();
            try {
                for(int i=0;i<removed.length();i++){
                    String id=removed.getString(i);
                    retire(entries.getJSONObject(id),old);entries.remove(id);sessions.remove(id);
                }
                for(int i=0;i<changes.length();i++){
                    JSONObject change=changes.getJSONObject(i),meta=change.getJSONObject("meta");
                    String id=meta.getString("id");check(!meta.has("messages")&&!stamps.has(id));
                    JSONObject entry=entries.optJSONObject(id);
                    if(entry==null)entry=new JSONObject().put("count",0).put("keys",new JSONArray()).put("stamp",revision());
                    JSONArray keys=entry.getJSONArray("keys"),updates=change.getJSONArray("pages");
                    int count=change.getInt("count"),before=entry.getInt("count");
                    check(count>=before);
                    int last=-1;
                    for(int j=0;j<updates.length();j++){
                        JSONObject update=updates.getJSONObject(j);
                        int position=update.getInt("index");JSONArray rows=update.getJSONArray("rows");
                        check(position>last && position<=keys.length() && position<pages(count));
                        check(rows.length()==Math.min(SIZE,count-position*SIZE));
                        for(int k=0;k<rows.length();k++)rows.getJSONObject(k);
                        if(count>before && last<before/SIZE && position>before/SIZE)throw new IOException("Missing tail");
                        writePage(vault,rows,position,keys,created,old);last=position;
                    }
                    check(keys.length()==pages(count) && (count==before||last==pages(count)-1));
                    if(updates.length()>0)entry.put("stamp",revision());
                    entries.put(id,entry.put("count",count));sessions.put(id,meta);stamps.put(id,entry.getString("stamp"));
                }
            }catch(Exception failure){discard(vault,created);throw failure;}
            JSONObject next=index(data,entries);
            String text=commit(vault,key,next,old);
            reply.put("revision",next.getString("revision")).put("stamps",stamps);
            remember(vault,key,request,text,reply);
        }
    }
    // Backup and data management continue to see the complete schema-1 archive.
    static String exportText(Object vault,String key) throws Exception {
        synchronized(vault){
            String text=LegacyBackupMigration.rawRead(vault,key);
            if(!api(key)||text==null||text.trim().isEmpty())return text;
            JSONObject root=new JSONObject(text);
            if(root.optInt("schema")!=2)return text;
            JSONObject data=checkedIndex(root).getJSONObject("data"),entries=root.getJSONObject("entries");
            JSONObject sessions=data.getJSONObject("sessions");
            for(Iterator<String> it=entries.keys();it.hasNext();){
                String id=it.next();JSONObject entry=entries.getJSONObject(id);
                JSONArray keys=entry.getJSONArray("keys"),rows=new JSONArray();
                for(int i=0;i<keys.length();i++){
                    JSONArray page=new JSONArray(readPage(vault,keys.getString(i)));
                    for(int j=0;j<page.length();j++)rows.put(page.getJSONObject(j));
                }
                check(rows.length()==entry.getInt("count"));
                sessions.getJSONObject(id).put("messages",rows);
            }
            return data.toString();
        }
    }
    static void importText(Object vault,String key,String text) throws Exception {
        synchronized(vault){
            receiptsFor(vault).remove(key);
            if(!api(key)){LegacyBackupMigration.rawWrite(vault,key,text);return;}
            String current=LegacyBackupMigration.rawRead(vault,key);
            JSONObject prior=current==null||current.trim().isEmpty()?null:new JSONObject(current);
            // Keep legacy restore in its original format until the first API load.
            if((prior==null||prior.optInt("schema")==1) && text!=null && text.length()<4_000_000){
                check(new JSONObject(text).optInt("schema",1)==1);
                LegacyBackupMigration.rawWrite(vault,key,text);
                return;
            }
            if(prior!=null && prior.optInt("schema")==1)prior=null;
            replace(vault,key,text==null?empty():new JSONObject(text),prior);
        }
    }
}
