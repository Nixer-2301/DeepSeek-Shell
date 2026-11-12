package com.local.deepseekshell;

import android.content.Context;
import android.os.StatFs;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;
import java.security.MessageDigest;
import java.util.Locale;
import java.util.concurrent.atomic.AtomicBoolean;

/** Explicitly downloaded, checksum-pinned local embedding model. */
final class LocalEmbeddingModel {
    static final String ID="Qwen3-Embedding-0.6B-Q4_K_M";
    static final String REVISION="4e668f777b6ac56e0a0eaeae971b29c562dd762a";
    static final String SHA256="17c3e3f2eaabc6e321702b4a13680d042e72afc5d602f359f27a670c3e54718c";
    static final long SIZE=396474560L;
    static final int DIMENSIONS=1024;
    static final String QUERY_PREFIX="Instruct: Retrieve memories relevant to the current user query.\nQuery:";
    static final String DOCUMENT_PREFIX="";
    private static final String MODEL_FILE="qwen3-embedding-0.6b-q4_k_m.gguf";
    static final String SOURCE_OFFICIAL="official";
    static final String SOURCE_MIRROR="mirror";
    static final String SOURCE="https://huggingface.co/smarttasks/Qwen3-Embedding-0.6B-GGUF/resolve/"+REVISION+"/Qwen3-Embedding-0.6B-Q4_K_M.gguf";
    static final String MIRROR_SOURCE="https://hf-mirror.com/smarttasks/Qwen3-Embedding-0.6B-GGUF/resolve/"+REVISION+"/Qwen3-Embedding-0.6B-Q4_K_M.gguf";
    private static final String SOURCE_PREFS="shell_local_embedding_download";
    private static final String SOURCE_KEY="source";
    private static final long SPACE_RESERVE=64L*1024*1024;

    interface Progress { void update(long received,long total); }

    static final class DownloadJob {
        private final AtomicBoolean cancelled=new AtomicBoolean();
        private volatile HttpURLConnection connection;
        void cancel(){cancelled.set(true);HttpURLConnection current=connection;if(current!=null)current.disconnect();}
        void check(){if(cancelled.get()||Thread.currentThread().isInterrupted())throw new IllegalStateException("本地模型下载已取消");}
        private void setConnection(HttpURLConnection value){connection=value;if(cancelled.get()&&value!=null)value.disconnect();}
    }

    private LocalEmbeddingModel() {}

    static File file(Context context){return new File(new File(context.getNoBackupFilesDir(),"memory-embedding"),MODEL_FILE);}
    static String source(Context context){String value=context.getSharedPreferences(SOURCE_PREFS,0).getString(SOURCE_KEY,SOURCE_OFFICIAL);return SOURCE_MIRROR.equals(value)?SOURCE_MIRROR:SOURCE_OFFICIAL;}
    static void setSource(Context context,String source){if(!SOURCE_OFFICIAL.equals(source)&&!SOURCE_MIRROR.equals(source))throw new IllegalArgumentException("模型下载来源无效");if(!context.getSharedPreferences(SOURCE_PREFS,0).edit().putString(SOURCE_KEY,source).commit())throw new IllegalStateException("模型下载来源未保存");}
    static String sourceLabel(String source){return SOURCE_MIRROR.equals(source)?"hf-mirror.com 镜像":"Hugging Face 官方源";}
    static String sourceUrl(String source){if(SOURCE_OFFICIAL.equals(source))return SOURCE;if(SOURCE_MIRROR.equals(source))return MIRROR_SOURCE;throw new IllegalArgumentException("模型下载来源无效");}
    static File requireInstalled(Context context){File model=file(context);if(!installed(context))throw new IllegalStateException("本地向量模型尚未完成下载或校验");return model;}
    static boolean installed(Context context){File model=file(context),marker=new File(model.getParentFile(),MODEL_FILE+".sha256");if(!model.isFile()||model.length()!=SIZE||!marker.isFile())return false;try{return SHA256.equals(readMarker(marker));}catch(Exception ignored){return false;}}

    static File download(Context context,DownloadJob job,Progress progress) throws Exception {
        job.check();File target=file(context),directory=target.getParentFile();
        if(!directory.isDirectory()&&!directory.mkdirs())throw new java.io.IOException("无法创建本地模型目录");
        if(installed(context))return target;
        StatFs storage=new StatFs(directory.getAbsolutePath());
        if(storage.getAvailableBytes()<SIZE+SPACE_RESERVE)throw new java.io.IOException("可用空间不足；下载需要约 379 MiB，并预留额外空间");

        File partial=new File(directory,MODEL_FILE+".part"),markerTemp=new File(directory,MODEL_FILE+".sha256.part");
        HttpURLConnection connection=null;boolean complete=false;
        try{
            URL url=new URL(sourceUrl(source(context)));
            for(int redirects=0;;redirects++){
                job.check();checkHost(url);
                connection=(HttpURLConnection)url.openConnection();job.setConnection(connection);
                connection.setInstanceFollowRedirects(false);connection.setConnectTimeout(15000);connection.setReadTimeout(45000);
                connection.setUseCaches(false);connection.setRequestMethod("GET");connection.setRequestProperty("Accept","application/octet-stream");
                int status=connection.getResponseCode();
                if(status>=300&&status<400){
                    if(redirects>=5)throw new java.io.IOException("模型下载重定向次数过多");
                    String location=connection.getHeaderField("Location");if(location==null||location.trim().isEmpty())throw new java.io.IOException("模型下载重定向地址无效");
                    URL next=new URL(url,location);connection.disconnect();connection=null;job.setConnection(null);url=next;continue;
                }
                if(status!=200)throw new java.io.IOException("模型下载返回 HTTP "+status);
                long declared=connection.getContentLengthLong();if(declared>=0&&declared!=SIZE)throw new java.io.IOException("模型文件大小与清单不一致");
                break;
            }
            MessageDigest digest=MessageDigest.getInstance("SHA-256");long received=0,lastReport=0;
            try(InputStream input=connection.getInputStream();FileOutputStream output=new FileOutputStream(partial,false)){
                byte[] buffer=new byte[65536];int count;
                while((count=input.read(buffer))!=-1){
                    job.check();received+=count;if(received>SIZE)throw new java.io.IOException("模型文件超过声明大小");
                    digest.update(buffer,0,count);output.write(buffer,0,count);
                    if(progress!=null&&(received-lastReport>=1024*1024||received==SIZE)){progress.update(received,SIZE);lastReport=received;}
                }
                output.getFD().sync();
            }
            job.check();if(received!=SIZE)throw new java.io.IOException("模型下载不完整："+received+" / "+SIZE);
            if(!SHA256.equals(hex(digest.digest())))throw new java.io.IOException("模型 SHA-256 校验失败，未安装");
            try(FileOutputStream output=new FileOutputStream(markerTemp,false)){output.write(SHA256.getBytes(java.nio.charset.StandardCharsets.US_ASCII));output.getFD().sync();}
            Files.move(partial.toPath(),target.toPath(),StandardCopyOption.REPLACE_EXISTING,StandardCopyOption.ATOMIC_MOVE);
            Files.move(markerTemp.toPath(),new File(directory,MODEL_FILE+".sha256").toPath(),StandardCopyOption.REPLACE_EXISTING,StandardCopyOption.ATOMIC_MOVE);
            complete=true;return target;
        }finally{
            if(connection!=null)connection.disconnect();job.setConnection(null);
            if(!complete){Files.deleteIfExists(partial.toPath());Files.deleteIfExists(markerTemp.toPath());}
        }
    }

    static boolean validHost(String host){String value=host==null?"":host.toLowerCase(Locale.ROOT);return value.equals("hf-mirror.com")||value.equals("huggingface.co")||value.endsWith(".huggingface.co")||value.equals("hf.co")||value.endsWith(".hf.co");}
    private static void checkHost(URL url) throws java.io.IOException {if(!"https".equalsIgnoreCase(url.getProtocol())||url.getUserInfo()!=null||!validHost(url.getHost()))throw new java.io.IOException("模型下载只允许 Hugging Face 官方或 hf-mirror.com 的 HTTPS 文件服务器");}
    private static String readMarker(File marker) throws Exception {try(FileInputStream input=new FileInputStream(marker)){byte[] bytes=new byte[128];int count=input.read(bytes);return new String(bytes,0,Math.max(0,count),java.nio.charset.StandardCharsets.US_ASCII).trim();}}
    static String hex(byte[] bytes){StringBuilder out=new StringBuilder(bytes.length*2);for(byte value:bytes)out.append(String.format(Locale.ROOT,"%02x",value&255));return out.toString();}
    static String sha256(File file) throws Exception {MessageDigest digest=MessageDigest.getInstance("SHA-256");try(InputStream input=new FileInputStream(file)){byte[] buffer=new byte[65536];int count;while((count=input.read(buffer))!=-1)digest.update(buffer,0,count);}return hex(digest.digest());}
}
