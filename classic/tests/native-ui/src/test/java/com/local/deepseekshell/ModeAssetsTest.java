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
    @Test public void repeatSwitchReusesOnlyBundledAssets() throws Exception {
        Context context=RuntimeEnvironment.getApplication();
        Path assets=Paths.get("../../stable-src-1.1.9/assets");
        Path apk=Files.createTempFile(context.getCacheDir().toPath(),"mode-assets-",".apk");
        try(ZipOutputStream zip=new ZipOutputStream(Files.newOutputStream(apk))){
            for(String name:new String[]{"beauty-bootstrap.js","beauty.css","beauty-shell.js","beauty-information.js",
                    "fonts/ShellChatSC.woff2","fonts/ClaudeSans-Regular.otf","fonts/ClaudeSans-Semibold.otf",
                    "fonts/ClaudeSerif-Regular.otf","fonts/ClaudeSerif-Semibold.otf","bridge.js"}){
                zip.putNextEntry(new ZipEntry("assets/"+name));Files.copy(assets.resolve(name),zip);zip.closeEntry();
            }
        }
        java.lang.reflect.Method add=android.content.res.AssetManager.class.getDeclaredMethod("addAssetPath",String.class);
        assertTrue((Integer)add.invoke(context.getAssets(),apk.toString())>0);
        String script=BeautyAssets.script(context);
        assertTrue(script.length()>300000);
        long start=System.nanoTime();
        String again=BeautyAssets.script(context);
        System.out.println("repeat mode asset assembly: "+(System.nanoTime()-start)/1000+" us; reused="+(script==again));
        assertTrue("re-encoded fonts on mode switch",script==again);
        String bridge=BeautyAssets.bundledScript(context,"bridge.js");
        assertEquals(Files.readString(assets.resolve("bridge.js")),bridge);
        assertSame(bridge,BeautyAssets.bundledScript(context,"bridge.js"));
    }
}
