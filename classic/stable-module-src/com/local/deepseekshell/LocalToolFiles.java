package com.local.deepseekshell;

import android.content.*;
import android.database.Cursor;
import android.net.Uri;
import android.provider.DocumentsContract;
import java.io.*;
import java.nio.charset.*;
import org.json.*;

/** SAF-only access: a model cannot turn an arbitrary path into a file grant. */
final class LocalToolFiles {
    static JSONArray roots(Context c) throws Exception {JSONArray out=new JSONArray();for(UriPermission p:c.getContentResolver().getPersistedUriPermissions())if(p.isReadPermission())out.put(new JSONObject().put("root",p.getUri().toString()).put("write",p.isWritePermission()));return out;}
    static void grant(Context c,String root,boolean write) throws Exception {for(UriPermission p:c.getContentResolver().getPersistedUriPermissions())if(p.getUri().toString().equals(root)&&p.isReadPermission()&&(!write||p.isWritePermission()))return;throw new Exception("该目录未获得所需的系统授权，请在本地工具中选择目录");}
    static String[] parts(String path) throws Exception {if(path==null||path.isEmpty())return new String[0];if(path.startsWith("/")||path.contains("\\")||path.indexOf('\0')>=0)throw new Exception("必须使用授权目录内的相对路径");String[] out=path.split("/",-1);for(String p:out)if(p.isEmpty()||p.equals(".")||p.equals(".."))throw new Exception("路径不能含空段、. 或 ..");return out;}
    static Uri document(Uri tree,String id){return DocumentsContract.buildDocumentUriUsingTree(tree,id);}
    static Uri resolve(Context c,Uri tree,String path) throws Exception {String id=DocumentsContract.getTreeDocumentId(tree);for(String segment:parts(path)){String next=null;Uri children=DocumentsContract.buildChildDocumentsUriUsingTree(tree,id);try(Cursor cursor=c.getContentResolver().query(children,new String[]{"document_id","_display_name"},null,null,null)){if(cursor!=null)while(cursor.moveToNext())if(segment.equals(cursor.getString(1))){if(next!=null)throw new Exception("同名文件不唯一");next=cursor.getString(0);}}if(next==null)throw new FileNotFoundException("授权目录中不存在该路径");id=next;}return document(tree,id);}
    static JSONObject info(Context c,Uri uri) throws Exception {try(Cursor cursor=c.getContentResolver().query(uri,new String[]{"document_id","_display_name","mime_type","_size","last_modified"},null,null,null)){if(cursor==null||!cursor.moveToFirst())throw new Exception("文件不可用");return new JSONObject().put("id",cursor.getString(0)).put("name",cursor.getString(1)).put("mime",cursor.getString(2)).put("size",cursor.isNull(3)?JSONObject.NULL:cursor.getLong(3)).put("modified_ms",cursor.getLong(4));}}
    static JSONObject execute(Context c,String name,JSONObject a) throws Exception {
        if(name.equals("file_roots"))return new JSONObject().put("roots",roots(c));
        String root=a.getString("root"),path=a.optString("path");boolean write=!(name.equals("file_list")||name.equals("file_read")||name.equals("file_info"));grant(c,root,write);Uri tree=Uri.parse(root);parts(path);
        if(name.equals("file_write")||name.equals("file_mkdir")){
            String[] segments=parts(path);if(segments.length==0)throw new Exception("不能覆盖根目录");int slash=path.lastIndexOf('/');Uri parent=resolve(c,tree,slash<0?"":path.substring(0,slash));if(!DocumentsContract.Document.MIME_TYPE_DIR.equals(info(c,parent).getString("mime")))throw new Exception("父级不是目录");
            Uri existing=null;try{existing=resolve(c,tree,path);}catch(FileNotFoundException ignored){}
            if(name.equals("file_mkdir")){if(existing!=null)throw new Exception("目标已存在");Uri result=DocumentsContract.createDocument(c.getContentResolver(),parent,DocumentsContract.Document.MIME_TYPE_DIR,segments[segments.length-1]);if(result==null)throw new Exception("创建目录失败");return info(c,result);}
            if(existing!=null&&DocumentsContract.Document.MIME_TYPE_DIR.equals(info(c,existing).getString("mime")))throw new Exception("不能覆盖目录");
            Uri target=existing==null?DocumentsContract.createDocument(c.getContentResolver(),parent,"text/plain",segments[segments.length-1]):existing;if(target==null)throw new Exception("创建文件失败");
            byte[] bytes=a.getString("text").getBytes(StandardCharsets.UTF_8);try(OutputStream stream=c.getContentResolver().openOutputStream(target,"wt")){if(stream==null)throw new Exception("文件不可写");stream.write(bytes);}return info(c,target).put("written_bytes",bytes.length);
        }
        Uri uri=resolve(c,tree,path);JSONObject metadata=info(c,uri);
        if(name.equals("file_info"))return metadata;
        if(name.equals("file_list")){if(!metadata.getString("mime").equals(DocumentsContract.Document.MIME_TYPE_DIR))throw new Exception("路径不是目录");JSONArray out=new JSONArray();Uri children=DocumentsContract.buildChildDocumentsUriUsingTree(tree,metadata.getString("id"));boolean truncated=false;try(Cursor cursor=c.getContentResolver().query(children,new String[]{"document_id","_display_name","mime_type","_size"},null,null,null)){if(cursor!=null)while(cursor.moveToNext()){if(out.length()>=100){truncated=true;break;}out.put(new JSONObject().put("name",cursor.getString(1)).put("mime",cursor.getString(2)).put("size",cursor.isNull(3)?JSONObject.NULL:cursor.getLong(3)));}}return new JSONObject().put("items",out).put("truncated",truncated);}
        if(name.equals("file_read")){if(metadata.getString("mime").equals(DocumentsContract.Document.MIME_TYPE_DIR))throw new Exception("不能读取目录正文");byte[] bytes;try(InputStream stream=c.getContentResolver().openInputStream(uri)){if(stream==null)throw new Exception("文件不可读");ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] buffer=new byte[2048];int n;while((n=stream.read(buffer))!=-1){if(out.size()+n>16384)throw new Exception("文件超过16KB，请选择更小的文本文件");out.write(buffer,0,n);}bytes=out.toByteArray();}String text=StandardCharsets.UTF_8.newDecoder().onMalformedInput(CodingErrorAction.REPORT).decode(java.nio.ByteBuffer.wrap(bytes)).toString();if(text.indexOf('\0')>=0)throw new Exception("此文件不是可读文本");return metadata.put("text",text);}
        if(path.isEmpty())throw new Exception("不能删除或重命名授权根目录");
        if(name.equals("file_rename")){String n=a.getString("name");if(parts(n).length!=1)throw new Exception("新名称只能是一个文件名");Uri result=DocumentsContract.renameDocument(c.getContentResolver(),uri,n);if(result==null)throw new Exception("重命名失败");return info(c,result);}
        if(name.equals("file_delete")){if(metadata.getString("mime").equals(DocumentsContract.Document.MIME_TYPE_DIR)){Uri children=DocumentsContract.buildChildDocumentsUriUsingTree(tree,metadata.getString("id"));try(Cursor cursor=c.getContentResolver().query(children,new String[]{"document_id"},null,null,null)){if(cursor==null||cursor.moveToFirst())throw new Exception("只允许删除已确认的空目录");}}if(!DocumentsContract.deleteDocument(c.getContentResolver(),uri))throw new Exception("系统未确认删除成功");return new JSONObject().put("deleted",true);}
        throw new Exception("不支持的文件操作");
    }
}
