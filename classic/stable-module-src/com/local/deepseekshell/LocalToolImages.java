package com.local.deepseekshell;

import android.app.Activity;
import android.content.Context;
import android.util.Base64;
import java.io.*;
import java.util.*;
import org.json.*;

/** Opaque, expiring screenshot references; never accept paths from a model. */
final class LocalToolImages {
    private static final Map<String,Shot> SHOTS=new LinkedHashMap<>();
    private static final class Shot {final String owner;final File file;final long created=System.currentTimeMillis();Shot(Context c,File f){owner=c.getPackageName();file=f;}}
    static synchronized JSONObject store(Context c,JSONObject capture) throws Exception {
        prune();String id=UUID.randomUUID().toString();byte[] bytes=Base64.decode(capture.getString("jpeg"),Base64.DEFAULT);
        if(bytes.length==0||bytes.length>400000)throw new Exception("截图大小无效");
        File file=new File(c.getCacheDir(),"tool-shot-"+id+".jpg");try(FileOutputStream out=new FileOutputStream(file)){out.write(bytes);}
        SHOTS.put(id,new Shot(c,file));return new JSONObject().put("image_id",id).put("mime","image/jpeg").put("width",capture.optInt("width")).put("height",capture.optInt("height")).put("captured_at",System.currentTimeMillis()).put("bytes",bytes.length);
    }
    private static void prune(){Iterator<Shot> it=SHOTS.values().iterator();while(it.hasNext()){Shot s=it.next();if(System.currentTimeMillis()-s.created>600000||SHOTS.size()>24){s.file.delete();it.remove();}}}
    static synchronized JSONObject read(Context c,String id) throws Exception {
        prune();if(!id.matches("[a-f0-9-]{36}"))throw new Exception("截图编号无效");Shot shot=SHOTS.get(id);if(shot==null||!shot.owner.equals(c.getPackageName()))throw new Exception("截图已过期，请重新观察界面");
        byte[] data=new byte[(int)shot.file.length()];try(DataInputStream input=new DataInputStream(new FileInputStream(shot.file))){input.readFully(data);}
        return new JSONObject().put("name","Shell-操作截图.jpg").put("mime","image/jpeg").put("base64",Base64.encodeToString(data,Base64.NO_WRAP));
    }
    static JSONArray materialize(Activity a,JSONArray messages,String mode) throws Exception {
        // Normal chat has no screenshots. Do not serialize and parse all history
        // merely to remove a private field that occurs on a few tool rows.
        int latest=-1;
        for(int i=messages.length()-1;i>=0;i--){
            if(messages.getJSONObject(i).has("shell_tool_images")){latest=i;break;}
        }
        if(latest<0)return messages;
        JSONArray out=new JSONArray();
        for(int i=0;i<messages.length();i++){
            JSONObject source=messages.getJSONObject(i);
            if(!source.has("shell_tool_images")){out.put(source);continue;}
            JSONObject m=new JSONObject();
            for(java.util.Iterator<String> keys=source.keys();keys.hasNext();){
                String key=keys.next();
                if(!"shell_tool_images".equals(key))m.put(key,source.get(key));
            }
            out.put(m);
            JSONArray ids=source.optJSONArray("shell_tool_images");
            if(ids==null||i!=latest)continue;
            if(ids.length()>5)throw new Exception("单轮截图超过五张");
            JSONArray content=new JSONArray();String text=m.optString("content");if(!text.isEmpty())content.put(new JSONObject().put("type","responses".equals(mode)?"input_text":"text").put("text",text));
            for(int j=0;j<ids.length();j++){JSONObject image;try{image=read(a,ids.getString(j));}catch(Exception expired){content.put(new JSONObject().put("type","responses".equals(mode)?"input_text":"text").put("text","此前截图已过期，请按需重新观察界面；不要重复已执行的操作。"));continue;}String data=image.getString("base64");
                if("anthropic_messages".equals(mode))content.put(new JSONObject().put("type","image").put("source",new JSONObject().put("type","base64").put("media_type","image/jpeg").put("data",data)));
                else if("responses".equals(mode))content.put(new JSONObject().put("type","input_image").put("image_url","data:image/jpeg;base64,"+data));
                else content.put(new JSONObject().put("type","image_url").put("image_url",new JSONObject().put("url","data:image/jpeg;base64,"+data)));
            }m.put("content",content);
        }return out;
    }
}
