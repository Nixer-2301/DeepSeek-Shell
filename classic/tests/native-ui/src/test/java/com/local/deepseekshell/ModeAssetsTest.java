package com.local.deepseekshell;

import android.content.Context;
import java.nio.file.*;
import java.util.zip.*;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.RuntimeEnvironment;
import org.robolectric.annotation.Config;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class) @Config(manifest=Config.NONE,sdk=28)
public class ModeAssetsTest {
    @Test public void onlyCurrentViewReportsOneFirstPaint() {
        Context owner=RuntimeEnvironment.getApplication();
        android.view.View first=new android.view.View(owner),second=new android.view.View(owner);
        for(android.view.View view:new android.view.View[]{first,second}){
            ModeTiming.saving(owner);
            ModeTiming.rebuilding(owner);
            ModeTiming.released(owner);
            ModeTiming.loading(view);
        }
        int before=org.robolectric.shadows.ShadowLog.getLogsForTag("ShellTiming").size();
        assertTrue(before>=2);
        ModeTiming.visible(first);
        assertEquals(before,org.robolectric.shadows.ShadowLog.getLogsForTag("ShellTiming").size());
        ModeTiming.visible(second);
        ModeTiming.visible(second);
        assertEquals(before+1,org.robolectric.shadows.ShadowLog.getLogsForTag("ShellTiming").size());
    }

    @Test public void repeatSwitchReusesOnlyBundledAssets() throws Exception {
        Context context=RuntimeEnvironment.getApplication();
        Path assets=Paths.get("../../stable-src-1.1.9/assets");
        Path apk=Files.createTempFile(context.getCacheDir().toPath(),"mode-assets-",".apk");
        try(ZipOutputStream zip=new ZipOutputStream(Files.newOutputStream(apk))){
            for(String name:new String[]{"beauty-bootstrap.js","beauty.css","beauty-shell.js","beauty-information.js",
                    "gecko-extension/page.js","protocol.js","skill-runtime.js","adapter.js","official.js",
                    "protocol-guard.js","oneshot-prompt.js","readaloud.js","appearance.js",
                    "claude-thinking-idle.gif","claude-thinking-open.gif","claude-thinking-loop-b.gif","claude-thinking-close.gif",
                    "fonts/ShellChatSC.woff2","fonts/ClaudeSans-Regular.otf","fonts/ClaudeSans-Semibold.otf",
                    "fonts/ClaudeSerif-Regular.otf","fonts/ClaudeSerif-Semibold.otf","bridge.js"}){
                zip.putNextEntry(new ZipEntry("assets/"+name));Files.copy(assets.resolve(name),zip);zip.closeEntry();
            }
        }
        java.lang.reflect.Method add=android.content.res.AssetManager.class.getDeclaredMethod("addAssetPath",String.class);
        assertTrue((Integer)add.invoke(context.getAssets(),apk.toString())>0);
        String script=BeautyAssets.script(context);
        assertTrue(script.contains("__shellMessageBeautyApi"));
        assertTrue(script.contains("gif;base64,"));
        assertFalse(script.contains("data:font"));
        String fonts=BeautyAssets.fonts(context);
        assertTrue(fonts.contains("ShellClaudeSans") && fonts.contains("ShellClaudeSerif"));
        assertEquals(4,fonts.split("@font-face").length-1);
        assertSame(fonts,BeautyAssets.fonts(context));
        long start=System.nanoTime();
        String again=BeautyAssets.script(context);
        System.out.println("repeat mode asset assembly: "+(System.nanoTime()-start)/1000+" us; reused="+(script==again));
        assertSame(script,again);
        String bridge=BeautyAssets.bundledScript(context,"bridge.js");
        assertEquals(Files.readString(assets.resolve("bridge.js")),bridge);
        assertSame(bridge,BeautyAssets.bundledScript(context,"bridge.js"));
        String official=BeautyAssets.scriptWeb(context,1);
        String adapter=Files.readString(assets.resolve("adapter.js"));
        String website=Files.readString(assets.resolve("official.js"));
        String basic=BeautyAssets.scriptWeb(context,0);
        assertSame(official,BeautyAssets.scriptWeb(context,1));
        assertSame(basic,BeautyAssets.scriptWeb(context,-1));
        assertTrue(official.contains(website) && !official.contains(adapter));
        assertFalse(basic.contains(website) || basic.contains(adapter));
        assertTrue(official.endsWith(script) && basic.endsWith(script));
        assertFalse(official.contains(bridge));
        String gecko=BeautyAssets.scriptGecko(context,true,1);
        assertSame(gecko,BeautyAssets.scriptGecko(context,true,1));
        assertTrue(gecko.contains(bridge) && gecko.contains(adapter) && !gecko.contains(website));
        // Test the normal round trip before switching to the partial-consent bundle.
        assertTrue(BeautyAssets.scriptGecko(context,false,1).endsWith(official));
        assertTrue(gecko.length()<1048576);
        String html=Files.readString(assets.resolve("api.html"));
        String local=BeautyAssets.geckoApiHtml(html);
        assertFalse(local.contains("<script src=\"/"));
        assertTrue(local.contains("<script defer src=\"https://fe-static.deepseek.com/"));
        assertTrue(local.contains("data-shell-opening inert"));
        for(String name:new String[]{"protocol.js","bridge.js","skill-runtime.js","oneshot-prompt.js",
                "adapter.js","protocol-guard.js","appearance.js"}) {
            assertTrue(name,gecko.contains(Files.readString(assets.resolve(name))));
        }
        assertTrue("switching back should hit the Gecko API cache",gecko==BeautyAssets.scriptGecko(context,true,1));
        assertFalse(BeautyAssets.scriptGecko(context,true,0).contains(adapter));
        int before=bridge.length()+official.length()+script.length()+2*fonts.length();
        int api=bridge.length()+script.length(), web=bridge.length()+official.length();
        System.out.println("document-start chars: dual+fonts~"+before+", api="+api+", official="+web);
        assertTrue(api<before/3 && web<before/2);
    }
}
