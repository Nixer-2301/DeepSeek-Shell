package com.local.deepseekshell;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.nio.charset.StandardCharsets;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;
import org.json.JSONArray;
import org.json.JSONObject;

public final class DeepSeekHistoryImportTest {
    static void check(boolean condition) { if(!condition)throw new AssertionError(); }
    static JSONObject session(String id) throws Exception {
        return new JSONObject().put("id",id).put("title","测试 😀").put("current_message_id",3)
                .put("messages",new JSONArray().put(message(1,null,"USER","REQUEST","原问题"))
                       .put(message(2,1,"ASSISTANT","RESPONSE","另一个分支"))
                       .put(message(3,1,"ASSISTANT","RESPONSE","正文")));
    }
    static JSONObject message(int id,Integer parent,String role,String type,String text) throws Exception {
        JSONArray fragments=new JSONArray().put(new JSONObject().put("type",type).put("content",text));
        if("ASSISTANT".equals(role))fragments.put(new JSONObject().put("type","THINK").put("content","PRIVATE"));
        return new JSONObject().put("id",id).put("parent_id",parent==null?JSONObject.NULL:parent)
                .put("role",role).put("status","FINISHED").put("fragments",fragments);
    }
    static void zipEntry(ZipOutputStream zip,String path,String data) throws Exception {
        zip.putNextEntry(new ZipEntry(path));zip.write(data.getBytes(StandardCharsets.UTF_8));zip.closeEntry();
    }
    static JSONArray read(byte[] bytes) throws Exception {
        return DeepSeekHistoryImport.read(new ByteArrayInputStream(bytes));
    }
    static void invalid(byte[] bytes) throws Exception {
        try {read(bytes);} catch(Exception expected) {return;}
        throw new AssertionError("Invalid archive was accepted");
    }
    static byte[] reorderedZip(String manifest) throws Exception {
        ByteArrayOutputStream out=new ByteArrayOutputStream();
        try(ZipOutputStream zip=new ZipOutputStream(out)) {
            zipEntry(zip,"chat_sessions/","");
            zipEntry(zip,"chat_sessions/c.json",session("c").toString());
            if(manifest!=null)zipEntry(zip,"manifest.json",manifest);
        }
        return out.toByteArray();
    }
    public static void main(String[] args) throws Exception {
        byte[] json=new JSONArray().put(session("a")).put(session("b")).toString().getBytes(StandardCharsets.UTF_8);
        JSONArray rows=read(json);
        check(rows.length()==2&&rows.getJSONObject(0).getInt("current_message_id")==3);
        check(rows.getJSONObject(0).getJSONArray("messages").length()==3&&!rows.toString().contains("PRIVATE"));
        try(ByteArrayOutputStream out=new ByteArrayOutputStream()){
            try(ZipOutputStream zip=new ZipOutputStream(out)){
                zipEntry(zip,"manifest.json","{\"export_format_version\":3}");
                zipEntry(zip,"user.json","{\"key\":\"PRIVATE\"}");
                zipEntry(zip,"chat_sessions/a.json",session("a").toString());
                zipEntry(zip,"chat_sessions/b.json",session("b").toString());
            }
            check(read(out.toByteArray()).length()==2&&!read(out.toByteArray()).toString().contains("PRIVATE"));
        }
        check(read(reorderedZip("{\"export_format_version\":3}")).length()==1);
        invalid(reorderedZip(null));
        invalid(reorderedZip("{\"export_format_version\":2}"));
        invalid(new JSONArray().put(session("a")).put(session("a")).toString().getBytes(StandardCharsets.UTF_8));
        JSONObject bad=session("a");
        bad.getJSONArray("messages").getJSONObject(2).put("parent_id",2);
        invalid(bad.toString().getBytes(StandardCharsets.UTF_8));
        invalid((session("a")+" {}").getBytes(StandardCharsets.UTF_8));
        System.out.println("DeepSeek history import: JSON, ZIP, branches, redaction and invalid input passed");
    }
}
