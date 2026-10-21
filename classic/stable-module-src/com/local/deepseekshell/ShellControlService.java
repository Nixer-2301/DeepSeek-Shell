package com.local.deepseekshell;

import android.os.*;
import android.content.Context;
import org.json.*;
import java.io.*;
import java.util.concurrent.TimeUnit;

/** Shizuku app_process user-service. Not an exported application service. */
public final class ShellControlService extends Binder {
    static final String DESCRIPTOR="com.local.deepseekshell.ShellControlService";
    public ShellControlService(){attachInterface(null,DESCRIPTOR);}
    public ShellControlService(Context context){this();}
    @Override protected boolean onTransact(int code,Parcel data,Parcel reply,int flags) throws RemoteException {
        if(code==INTERFACE_TRANSACTION){reply.writeString(DESCRIPTOR);return true;}
        if(code==16777114){System.exit(0);return true;}
        if(code!=1&&code!=2)return super.onTransact(code,data,reply,flags);
        data.enforceInterface(DESCRIPTOR);
        try{String command=data.readString();if(command==null||command.length()>8192)throw new Exception("命令长度无效");JSONObject result=code==2?capture(new String[]{"/system/bin/screencap","-p"}):run(new String[]{"/system/bin/sh","-c",command});reply.writeNoException();reply.writeString(result.toString());}
        catch(Exception e){reply.writeNoException();try{reply.writeString(new JSONObject().put("ok",false).put("error",e.getMessage()).toString());}catch(Exception ignored){reply.writeString("{\"ok\":false}");}}
        return true;
    }
    static JSONObject run(String[] command) throws Exception {
        java.lang.Process process=new ProcessBuilder(command).redirectErrorStream(true).start();ByteArrayOutputStream output=new ByteArrayOutputStream();final boolean[] truncated={false};
        Thread reader=new Thread(()->{try(InputStream in=process.getInputStream()){byte[] b=new byte[2048];int n;while((n=in.read(b))!=-1){synchronized(output){int room=16384-output.size();if(room>0)output.write(b,0,Math.min(room,n));if(n>room)truncated[0]=true;}}}catch(Exception ignored){}});reader.setDaemon(true);reader.start();
        boolean finished=process.waitFor(15,TimeUnit.SECONDS);if(!finished)process.destroyForcibly();reader.join(1000);
        String text;synchronized(output){text=output.toString("UTF-8");}
        return new JSONObject().put("ok",finished&&process.exitValue()==0).put("exit_code",finished?process.exitValue():-1).put("output",text).put("truncated",truncated[0]).put("timed_out",!finished);
    }
    static JSONObject capture(String[] command) throws Exception {
        java.lang.Process process=new ProcessBuilder(command).start();ByteArrayOutputStream output=new ByteArrayOutputStream();Thread reader=new Thread(()->{try(InputStream in=process.getInputStream()){byte[] b=new byte[8192];int n;while((n=in.read(b))!=-1){synchronized(output){if(output.size()+n>8*1024*1024){process.destroyForcibly();break;}output.write(b,0,n);}}}catch(Exception ignored){}});reader.setDaemon(true);reader.start();
        boolean done=process.waitFor(10,TimeUnit.SECONDS);if(!done)process.destroyForcibly();reader.join(1000);if(!done||process.exitValue()!=0)throw new Exception("系统截图失败或超时");byte[] bytes;synchronized(output){bytes=output.toByteArray();}
        android.graphics.Bitmap bitmap=android.graphics.BitmapFactory.decodeByteArray(bytes,0,bytes.length);if(bitmap==null)throw new Exception("无法解码系统截图");int width=bitmap.getWidth(),height=bitmap.getHeight();if(Math.max(width,height)>1280){float scale=1280f/Math.max(width,height);android.graphics.Bitmap resized=android.graphics.Bitmap.createScaledBitmap(bitmap,Math.max(1,Math.round(width*scale)),Math.max(1,Math.round(height*scale)),true);if(resized!=bitmap)bitmap.recycle();bitmap=resized;}
        ByteArrayOutputStream jpeg=new ByteArrayOutputStream();bitmap.compress(android.graphics.Bitmap.CompressFormat.JPEG,70,jpeg);bitmap.recycle();if(jpeg.size()>400000)throw new Exception("截图编码超过传输上限");return new JSONObject().put("ok",true).put("width",width).put("height",height).put("jpeg",android.util.Base64.encodeToString(jpeg.toByteArray(),android.util.Base64.NO_WRAP));
    }
}
