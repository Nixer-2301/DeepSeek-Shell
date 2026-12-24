package com.local.deepseekshell;

import java.io.IOException;
import java.util.HashMap;
import java.util.Map;
import org.json.*;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class) @Config(manifest=Config.NONE,sdk=28)
public class SessionPagesTest {
    static final String KEY="api-sessions-fixture";
    static class Vault {
        final Map<String,String> files=new HashMap<>();
        boolean rejectIndex,rejectPage;
        int pageWrites;
        public String d(String key){return files.get(key);}
        public void f(String key,String text) throws IOException {
            if(key.startsWith("chat-page-")){pageWrites++;if(rejectPage)throw new IOException();}
            if(rejectIndex && key.equals(KEY))throw new IOException();
            files.put(key,text);
        }
        public void a(String key){files.remove(key);}
    }
    private JSONObject load(Vault vault) throws Exception {
        JSONObject reply=new JSONObject();
        assertFalse(SessionPages.load(null,vault,KEY,new JSONObject(),reply));
        return reply;
    }
    private Vault fixture() throws Exception {
        Vault vault=new Vault();JSONArray rows=new JSONArray();
        for(int i=0;i<260;i++)rows.put(new JSONObject().put("message_id",i).put("body","row "+i));
        JSONObject s=new JSONObject().put("id","abc").put("messages",rows);
        vault.f(KEY,new JSONObject().put("schema",1).put("counter",260).put("sessions",new JSONObject().put("abc",s)).toString());
        return vault;
    }
    private JSONObject patch(JSONObject reply,boolean remove) throws Exception {
        JSONArray tail=new JSONArray();
        for(int i=256;i<=260;i++)tail.put(new JSONObject().put("message_id",i).put("body","row "+i));
        JSONObject update=new JSONObject().put("index",2).put("rows",tail);
        JSONObject change=new JSONObject().put("meta",new JSONObject().put("id","abc")).put("count",261).put("pages",new JSONArray().put(update));
        JSONObject patch=new JSONObject().put("fields",new JSONObject().put("schema",1).put("counter",261))
            .put("base",reply.getJSONObject("historyIndex").getString("revision"))
            .put("changes",remove?new JSONArray():new JSONArray().put(change))
            .put("removed",remove?new JSONArray().put("abc"):new JSONArray());
        return new JSONObject().put("historyPatch",patch);
    }
    private JSONObject receipt(Vault vault,String key,String id) throws Exception {
        JSONObject reply=new JSONObject();
        assertTrue(SessionPages.load(null,vault,key,new JSONObject().put("saveReceipt",id),reply));
        assertFalse(reply.has("data"));assertFalse(reply.has("historyIndex"));
        return reply;
    }
    @Test public void lostApiReplyCanBeRecoveredOnlyFromCurrentCommit() throws Exception {
        Vault v=fixture();String id="bridge-0123456789abcdef0123456789abcdef-1";
        String legacy=v.d(KEY);
        assertFalse(receipt(v,KEY,id).has("saveReceipt"));
        assertEquals(legacy,v.d(KEY));assertEquals(0,v.pageWrites); // No migration on a probe.
        JSONObject header=load(v),saved=new JSONObject();
        SessionPages.save(v,KEY,patch(header,false).put("id",id),saved);
        Map<String,String> files=new HashMap<>(v.files);
        JSONObject proof=receipt(v,KEY,id);
        assertEquals(id,proof.getString("saveReceipt"));
        assertEquals(saved.getString("revision"),proof.getString("revision"));
        assertEquals(saved.getJSONObject("stamps").toString(),proof.getJSONObject("stamps").toString());
        assertEquals(files,v.files);assertEquals(4,v.pageWrites);
        assertFalse(receipt(v,KEY,id+"1").has("saveReceipt"));
        assertFalse(SessionPages.exportText(v,KEY).contains(id));
        String newer=id+"2";
        SessionPages.save(v,KEY,patch(load(v),true).put("id",newer),new JSONObject());
        assertFalse(receipt(v,KEY,id).has("saveReceipt"));
        assertEquals(0,receipt(v,KEY,newer).getJSONObject("stamps").length());
        v.f(KEY,files.get(KEY)); // A reverted manifest cannot prove the deletion.
        assertFalse(receipt(v,KEY,newer).has("saveReceipt"));
    }
    @Test public void failedOrStaleWriteCannotBeConfirmed() throws Exception {
        Vault v=fixture();JSONObject header=load(v);String id="bridge-0123456789abcdef0123456789abcdef-2";
        v.rejectIndex=true;
        try{SessionPages.save(v,KEY,patch(header,false).put("id",id),new JSONObject());fail();}catch(IOException expected){}
        assertFalse(receipt(v,KEY,id).has("saveReceipt"));
        v.rejectIndex=false;
        SessionPages.save(v,KEY,patch(header,false).put("id",id+"1"),new JSONObject());
        try{SessionPages.save(v,KEY,patch(header,false).put("id",id),new JSONObject());fail();}catch(IOException expected){}
        assertFalse(receipt(v,KEY,id).has("saveReceipt"));
    }
    @Test public void officialProofIsScopedAndInvalidatedOnImportOrDiskChange() throws Exception {
        Vault v=new Vault();String key="official-retention-a",other="official-retention-b";
        String id="bridge-0123456789abcdef0123456789abcdef-3";
        JSONObject data=new JSONObject().put("records",new JSONObject().put("body","fixture"));
        JSONObject request=new JSONObject().put("data",data).put("id",id);
        SessionPages.save(v,key,request,new JSONObject());
        assertEquals(data.toString(),SessionPages.exportText(v,key));
        assertEquals(id,receipt(v,key,id).getString("saveReceipt"));
        Vault copy=new Vault();copy.f(key,v.d(key));v.f(other,v.d(key));
        assertFalse(receipt(copy,key,id).has("saveReceipt"));
        assertFalse(receipt(v,other,id).has("saveReceipt"));
        SessionPages.importText(v,key,data.toString());
        assertFalse(receipt(v,key,id).has("saveReceipt"));
        SessionPages.save(v,key,request.put("id",id+"1"),new JSONObject());
        v.f(key,data.toString().replace("fixture","changed"));
        assertFalse(receipt(v,key,id+"1").has("saveReceipt"));
    }
    @Test public void legacyRoundtripLazyReadAppendAndDelete() throws Exception {
        Vault v=fixture();String old=v.d(KEY);JSONObject header=load(v);
        assertEquals(3,v.pageWrites);assertEquals(old,LegacyBackupMigration.readText(v,KEY));
        assertFalse(header.toString().contains("row 0"));assertFalse(header.toString().contains("chat-page-"));
        String stamp=header.getJSONObject("historyIndex").getJSONObject("entries").getJSONObject("abc").getString("stamp");
        JSONObject req=new JSONObject().put("history",new JSONObject().put("stamp",stamp).put("session","abc").put("start",1));
        JSONObject pages=new JSONObject();assertTrue(SessionPages.load(null,v,KEY,req,pages));
        assertEquals(2,pages.getJSONArray("pages").length());
        JSONObject append=patch(header,false);SessionPages.save(v,KEY,append,new JSONObject());
        assertEquals(4,v.pageWrites);assertEquals(4,v.files.size());
        try{SessionPages.save(v,KEY,append,new JSONObject());fail();}catch(IOException expected){}
        try{SessionPages.load(null,v,KEY,req,new JSONObject());fail();}catch(IOException expected){}
        assertTrue(LegacyBackupMigration.readText(v,KEY).contains("row 260"));
        LegacyBackupMigration.writeText(v,KEY,old);assertEquals(old,LegacyBackupMigration.readText(v,KEY));
        SessionPages.save(v,KEY,patch(load(v),true),new JSONObject());assertEquals(1,v.files.size());
        assertEquals(0,load(v).getJSONObject("data").getJSONObject("sessions").length());
    }
    @Test public void failedPageOrIndexWriteDoesNotReplaceOriginal() throws Exception {
        Vault v=fixture();String old=v.d(KEY);v.rejectPage=true;
        try{load(v);fail();}catch(IOException expected){}
        assertEquals(old,v.d(KEY));v.rejectPage=false;
        JSONObject header=load(v);v.rejectIndex=true;
        try{SessionPages.save(v,KEY,patch(header,false),new JSONObject());fail();}catch(IOException expected){}
        assertEquals(old,LegacyBackupMigration.readText(v,KEY));
        assertEquals(header.toString(),load(v).toString());
    }
    @Test public void rejectedAppendPreservesIndexAndDoesNotLeakPages() throws Exception {
        for(boolean paged:new boolean[]{false,true}){
            Vault v=fixture();if(paged)load(v);
            Map<String,String> before=new HashMap<>(v.files);
            JSONObject extra=new JSONObject().put("added",new JSONObject().put("id","added")
                .put("messages",new JSONArray().put(new JSONObject().put("body","added"))));
            v.rejectIndex=true;
            try{SessionPages.append(v,KEY,extra,1);fail();}catch(IOException expected){}
            assertEquals(before,v.files);v.rejectIndex=false;
            SessionPages.append(v,KEY,extra,1);
            assertEquals(260,load(v).getJSONObject("data").getLong("counter"));
            assertEquals(2,new JSONObject(SessionPages.exportText(v,KEY)).getJSONObject("sessions").length());
            try{SessionPages.append(v,KEY,extra,2);fail();}catch(IOException expected){}
        }
    }
    @Test public void oversizedSingleReplySkipsWarmupButStillOpens() throws Exception {
        Vault v=new Vault();
        JSONObject extra=new JSONObject().put("a",new JSONObject().put("id","a")
            .put("messages",new JSONArray().put(new JSONObject().put("body","x".repeat(65536)))));
        SessionPages.append(v,KEY,extra,1);
        JSONObject entry=load(v).getJSONObject("historyIndex").getJSONObject("entries").getJSONObject("a");
        JSONObject read=new JSONObject().put("session","a").put("stamp",entry.getString("stamp")).put("start",0).put("preview",true);
        JSONObject req=new JSONObject().put("history",read),reply=new JSONObject();
        assertTrue(SessionPages.load(null,v,KEY,req,reply));
        assertEquals(0,reply.getJSONArray("pages").length());
        read.remove("preview");
        assertTrue(SessionPages.load(null,v,KEY,req,reply));
        JSONObject wire=new JSONObject(SessionPages.encodeResult(reply,"check"));
        assertEquals("check",wire.getString("id"));assertEquals("result",wire.getString("type"));
        assertEquals(65536,new JSONArray(wire.getJSONArray("pages").getString(0)).getJSONObject(0).getString("body").length());
    }

    @Test public void unknownArchiveAndOfficialScopeStaySeparate() throws Exception {
        Vault v=fixture();v.f(KEY,"{\"schema\":99}");
        try{load(v);fail();}catch(Exception expected){}
        assertEquals("{\"schema\":99}",v.d(KEY));
        String other="official-retention-other";JSONObject data=new JSONObject().put("records",new JSONObject());
        SessionPages.save(v,other,new JSONObject().put("data",data),new JSONObject());
        JSONObject result=new JSONObject();SessionPages.load(null,v,other,new JSONObject(),result);
        assertEquals(data.toString(),result.getJSONObject("data").toString());assertFalse(result.has("historyIndex"));
    }
}
