package com.local.deepseekshell;

import android.content.Context;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import android.util.Base64;
import org.json.JSONObject;

/** Bundled, origin-scoped presentation only. No network or prompt capture. */
public final class BeautyAssets {
    private BeautyAssets() {}
    public static void attach(android.app.Activity activity, android.app.AlertDialog dialog) {
        // Kept for binary compatibility. Beauty now lives beside Settings in the quick menu.
    }
    public static void open(android.app.Activity activity){try{activity.getClass().getMethod("Q4").invoke(activity);}catch(Exception unavailable){android.widget.Toast.makeText(activity,"聊天页面尚未就绪，请刷新后重试",android.widget.Toast.LENGTH_SHORT).show();}}
    private static android.view.View find(android.view.View view) {
        if(view instanceof android.widget.TextView&&"气泡配色".contentEquals(((android.widget.TextView)view).getText()))return view;
        if(view instanceof android.view.ViewGroup){android.view.ViewGroup group=(android.view.ViewGroup)view;for(int i=0;i<group.getChildCount();i++){android.view.View found=find(group.getChildAt(i));if(found!=null)return found;}}
        return null;
    }
    // Only immutable APK text, never a WebView, a context or an account setting.
    private static final android.util.LruCache<String,String> scripts=new android.util.LruCache<String,String>(600000){
        @Override protected int sizeOf(String name,String text){return Math.max(1,text.length());}
    };
    private static volatile String presentation, typefaces;

    // Immutable APK code only. Never cache a browser, a bridge reply, or a
    // user's configuration. Scope and consent are part of the cache key.
    private static final android.util.LruCache<String,String> documents=new android.util.LruCache<String,String>(920000){
        @Override protected int sizeOf(String name,String text){return Math.max(1,text.length());}
    };
    // Never wait on the worker. A fast tap or low-memory eviction simply
    // falls through to the normal synchronous asset path.
    public static void warmCommon(Context context) {
        if(presentation!=null)return;
        Context app=context.getApplicationContext();
        android.os.AsyncTask.SERIAL_EXECUTOR.execute(()->{
            script(app);
            try{bundledScript(app,"bridge.js");}catch(IOException ignored){}
        });
    }
    public static void warmSwitch(Context context,boolean gecko,boolean currentApi,int consent) {
        // The local WebView already has all its presentation in warmCommon.
        if(consent!=1||(!gecko&&!currentApi))return;
        Context app=context.getApplicationContext();
        android.os.AsyncTask.SERIAL_EXECUTOR.execute(()->{
            try{document(app,gecko,!currentApi,true);}catch(IOException ignored){}
        });
    }

    public static String scriptWeb(Context context,int consent) throws IOException {
        return document(context,false,false,consent==1);
    }
    public static String scriptGecko(Context context,boolean api,int consent) throws IOException {
        return document(context,true,api,consent==1);
    }
    private static String document(Context context,boolean gecko,boolean api,boolean enhanced) throws IOException {
        String key=(gecko?"gecko":"web")+(api?"-api":"-official")+(enhanced?"-full":"-basic");
        String cached=documents.get(key);
        if(cached!=null)return cached;
        StringBuilder code=new StringBuilder(enhanced?400000:150000);
        if(gecko)code.append(bundledScript(context,"gecko-extension/page.js")).append('\n')
            .append(bundledScript(context,"bridge.js")).append('\n');
        if(enhanced)code.append(bundledScript(context,"protocol.js")).append('\n')
            .append(bundledScript(context,"skill-runtime.js")).append('\n')
            .append(bundledScript(context,api?"adapter.js":"official.js")).append('\n');
        for(String name:new String[]{"protocol-guard.js","oneshot-prompt.js","readaloud.js"})
            code.append(bundledScript(context,name)).append('\n');
        code.append(afterRoot(bundledScript(context,"appearance.js")));
        String decoration=script(context);
        String result=code.append(decoration).toString();
        if(!decoration.isEmpty())documents.put(key,result);
        return result;
    }

    // document_start can run before <html>. Keep request routing synchronous,
    // but let DOM-only code capture a real root instead of a permanent null.
    private static String afterRoot(String code) {
        return "\n;((install)=>{if(document.documentElement){install();return;}" +
                "const observer=new MutationObserver(()=>{if(!document.documentElement)return;" +
                "observer.disconnect();install();});observer.observe(document,{childList:true});" +
                "})(()=>{\n" + code + "\n});\n";
    }

    // Only the loopback renderer goes through this path. Gecko has installed
    // these exact local scripts before navigation; WebView keeps its HTML tags.
    public static String geckoApiHtml(String html) {
        for (String name : new String[]{"protocol.js","bridge.js","skill-runtime.js",
                "oneshot-prompt.js","adapter.js","protocol-guard.js","appearance.js"}) {
            html = html.replace("<script src=\"/" + name + "\"></script>", "");
        }
        return html;
    }

    public static String bundledScript(Context context,String name) throws IOException {
        String value=scripts.get(name);
        if(value==null){
            value=read(context,name,2_000_000);
            scripts.put(name,value);
        }
        return value;
    }
    public static String script(Context context) {
        String cached=presentation;
        if(cached!=null)return cached;
        try {
            String bootstrap = read(context, "beauty-bootstrap.js", 600000);
            String css = read(context, "beauty.css", 160000);
            css=css.replace("/*SHELL_BUILTIN_FONT*/","");
            StringBuilder thinkingGifs=new StringBuilder();
            for(String[] gif:new String[][]{
                {"idle","claude-thinking-idle.gif"},{"open","claude-thinking-open.gif"},
                {"loop-b","claude-thinking-loop-b.gif"},{"close","claude-thinking-close.gif"}
            })try {
                byte[] bytes=readBytes(context,gif[1],65536);
                if(bytes.length<6||bytes[0]!='G'||bytes[1]!='I'||bytes[2]!='F')continue;
                thinkingGifs.append("--shell-claude-thinking-").append(gif[0]).append(":url(data:image/gif;base64,")
                    .append(Base64.encodeToString(bytes,Base64.NO_WRAP)).append(");");
            } catch(Exception ignored) {}
            if(thinkingGifs.length()>0)thinkingGifs.append("--shell-claude-thinking-image:var(--shell-claude-thinking-idle);");
            css=css.replace("/*SHELL_CLAUDE_THINKING_GIFS*/",thinkingGifs.toString());
            String entry = read(context, "beauty-shell.js", 16000);
            entry += "\n;"+read(context,"beauty-information.js",24000);
            String result=afterRoot(assemble(bootstrap,css,entry));
            if(result.length()<=1_000_000)presentation=result;
            return result;
        } catch (Exception ignored) {
            // A decorative resource must never prevent normal chat from loading.
            return "";
        }
    }
    static String assemble(String bootstrap, String css, String entry) {
        bootstrap = bootstrap.replace("Qing Free", "DeepSeek Shell Free").replace("Qing ", "Shell ");
        return "\n;" + bootstrap + "\n;" + entry.replace(
            "/*SHELL_BEAUTY_CSS*/null", JSONObject.quote(css)) + "\n;";
    }
    // Only Claude uses the embedded Latin typefaces. Do not push hundreds
    // of kilobytes through document_start for every page and every theme.
    static synchronized String fonts(Context context) {
        if(typefaces!=null)return typefaces;
        StringBuilder css=new StringBuilder();
        for(String[] font:new String[][]{
            {"ShellChatSC.woff2","ShellChatSC","100 900","woff2"},
            {"ClaudeSans-Regular.otf","ShellClaudeSans","400","opentype"},
            {"ClaudeSans-Semibold.otf","ShellClaudeSans","600","opentype"},
            {"ClaudeSerif-Regular.otf","ShellClaudeSerif","400","opentype"},
            {"ClaudeSerif-Semibold.otf","ShellClaudeSerif","600","opentype"}
        })try{
            String rule=fontRule(context,font);
            if(css.length()+rule.length()<=524288)css.append(rule);
        }catch(Exception ignored){}
        return typefaces=css.toString();
    }
    private static String fontRule(Context context,String[] font) throws Exception {
        // Large optional fonts fall back to system fonts within the injection budget.
        try(InputStream input=context.getAssets().open("fonts/"+font[0]);ByteArrayOutputStream output=new ByteArrayOutputStream()){
            if(input.available()>524288)throw new IllegalArgumentException("Beauty font too large");
            byte[] buffer=new byte[8192];int count;
            while((count=input.read(buffer))!=-1){if(output.size()+count>524288)throw new IllegalArgumentException("Beauty font too large");output.write(buffer,0,count);}
            return "@font-face{font-family:'"+font[1]+"';src:url(data:font/"+(font[3].equals("woff2")?"woff2":"otf")+";base64,"+Base64.encodeToString(output.toByteArray(),Base64.NO_WRAP)+") format('"+font[3]+"');font-style:normal;font-weight:"+font[2]+";font-display:swap;}";
        }
    }
    private static String read(Context context, String name, int limit) throws IOException {
        return new String(readBytes(context,name,limit),StandardCharsets.UTF_8);
    }
    private static byte[] readBytes(Context context, String name, int limit) throws IOException {
        try (InputStream input = context.getAssets().open(name);
             ByteArrayOutputStream output = new ByteArrayOutputStream()) {
            byte[] buffer = new byte[8192];
            int count;
            while ((count = input.read(buffer)) != -1) {
                if (output.size() + count > limit) throw new IllegalArgumentException("Beauty asset too large");
                output.write(buffer, 0, count);
            }
            return output.toByteArray();
        }
    }
}
