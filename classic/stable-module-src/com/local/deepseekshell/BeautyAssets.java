package com.local.deepseekshell;

import android.content.Context;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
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
    public static String script(Context context) {
        try {
            String bootstrap = read(context, "beauty-bootstrap.js", 600000);
            String css = read(context, "beauty.css", 160000);
            String fontCss="";try{fontCss=fontRule(context);}catch(Exception ignored){}
            css=css.replace("/*SHELL_BUILTIN_FONT*/",fontCss);
            String entry = read(context, "beauty-shell.js", 16000);
            entry += "\n;"+read(context,"beauty-information.js",24000);
            return assemble(bootstrap, css, entry);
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
    private static String fontRule(Context context) throws Exception {
        // Large optional fonts fall back to system fonts within the injection budget.
        try(InputStream input=context.getAssets().open("fonts/ShellChatSC.woff2");ByteArrayOutputStream output=new ByteArrayOutputStream()){
            byte[] buffer=new byte[8192];int count;
            while((count=input.read(buffer))!=-1){if(output.size()+count>524288)throw new IllegalArgumentException("Beauty font too large");output.write(buffer,0,count);}
            return "@font-face{font-family:'ShellChatSC';src:url(data:font/woff2;base64,"+Base64.encodeToString(output.toByteArray(),Base64.NO_WRAP)+") format('woff2');font-style:normal;font-weight:100 900;font-display:swap;}";
        }
    }
    private static String read(Context context, String name, int limit) throws Exception {
        try (InputStream input = context.getAssets().open(name);
             ByteArrayOutputStream output = new ByteArrayOutputStream()) {
            byte[] buffer = new byte[8192];
            int count;
            while ((count = input.read(buffer)) != -1) {
                if (output.size() + count > limit) throw new IllegalArgumentException("Beauty asset too large");
                output.write(buffer, 0, count);
            }
            return new String(output.toByteArray(), StandardCharsets.UTF_8);
        }
    }
}
