package com.local.deepseekshell;

import android.app.Activity;
import android.os.Looper;
import org.json.JSONObject;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.Shadows;
import org.robolectric.annotation.Config;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class) @Config(manifest=Config.NONE, sdk=28)
public class WorkspaceQueueTest {
    public static class Owner extends Activity {
        volatile long epoch=1, accountEpoch=1;
        volatile boolean accountReady=true;
    }
    public static class Callback {
        String response;
        public void postMessage(String message) {
            assertSame(Looper.getMainLooper(), Looper.myLooper());
            response=message;
        }
    }
    private Callback request(Owner owner, String operation, String conversation) throws Exception {
        Callback callback=new Callback();
        JSONObject payload=new JSONObject().put("operation",operation).put("conversation",conversation);
        assertTrue(SkillBridge.handleMessage(owner,new JSONObject().put("action","memory-workspace")
                .put("id",conversation).put("json",payload.toString()),callback));
        return callback;
    }

    @Test public void queuedMemoryRespectsPageAccountAndOrdering() throws Exception {
        Owner owner=Robolectric.buildActivity(Owner.class).setup().get();
        ChatFeatures.prefs(owner).edit().putBoolean(ChatFeatures.MEMORY,true).commit();
        Callback oldPage, oldAccount, register, snapshot;
        synchronized (MemoryStore.class) {
            oldPage=request(owner,"register","old-page");
            owner.epoch++;
            oldAccount=request(owner,"register","old-account");
            owner.accountEpoch++;
            register=request(owner,"register","live");
            snapshot=request(owner,"snapshot","live");
            assertNull(register.response);
            assertNull(snapshot.response);
        }
        long until=System.nanoTime()+3_000_000_000L;
        while(snapshot.response==null && System.nanoTime()<until){
            Thread.sleep(10);
            Shadows.shadowOf(Looper.getMainLooper()).idle();
        }
        assertNull(oldPage.response);
        assertNull(oldAccount.response);
        assertFalse(MemoryStore.workspaces(owner).has("old-page"));
        assertFalse(MemoryStore.workspaces(owner).has("old-account"));
        assertNotNull(register.response);
        assertNotNull(snapshot.response);
        JSONObject result=new JSONObject(new JSONObject(snapshot.response).getString("result"));
        assertTrue(result.getBoolean("ok"));
        assertEquals("live",result.getString("conversation"));
        owner.finish();
    }
}
