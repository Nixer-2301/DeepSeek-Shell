package com.local.deepseekshell;

import android.app.AlertDialog;
import android.content.DialogInterface;
import android.os.Looper;
import android.os.SystemClock;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.sun.net.httpserver.HttpServer;
import java.net.InetSocketAddress;
import java.nio.charset.StandardCharsets;
import java.time.Duration;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.Executors;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.function.BooleanSupplier;
import org.json.JSONObject;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.android.controller.ActivityController;
import org.robolectric.annotation.Config;
import org.robolectric.shadows.ShadowSystemClock;
import static org.junit.Assert.*;
import org.robolectric.shadows.ShadowLooper;
import org.robolectric.shadows.ShadowAlertDialog;
import static com.local.deepseekshell.MarketLayoutTest.*;

/** Executes the real Activity handlers against localhost only, without onCreate's production request. */
@RunWith(RobolectricTestRunner.class)
@Config(manifest=Config.NONE,sdk=28,qualifiers="w360dp-h800dp-xhdpi")
public class MarketFlowTest {
    static void waitFor(BooleanSupplier condition) throws Exception {
        long end=System.nanoTime()+5000000000L;
        while(System.nanoTime()<end) {
            ShadowLooper.shadowMainLooper().idle();
            if(condition.getAsBoolean()) return;
            Thread.sleep(10);
        }
        fail("UI fixture did not settle within 5 seconds");
    }
    static boolean busy(PersonaMarketActivity activity) {
        try { return (Boolean)get(activity,"busy"); } catch(Exception e) { throw new RuntimeException(e); }
    }
    static TextView text(View root,String label) {
        if(root instanceof TextView && label.contentEquals(((TextView)root).getText())) return (TextView)root;
        if(root instanceof ViewGroup) {
            ViewGroup group=(ViewGroup)root;
            for(int i=0;i<group.getChildCount();i++) { TextView match=text(group.getChildAt(i),label); if(match!=null) return match; }
        }
        return null;
    }
    static EditText field(View root,String hint) {
        if(root instanceof EditText && hint.contentEquals(((EditText)root).getHint())) return (EditText)root;
        if(root instanceof ViewGroup) {
            ViewGroup group=(ViewGroup)root;
            for(int i=0;i<group.getChildCount();i++) { EditText match=field(group.getChildAt(i),hint); if(match!=null) return match; }
        }
        return null;
    }
    private static View localCard(PersonaMarketActivity activity,JSONObject persona) throws Exception {
        return (View)call(activity,"card",new Class<?>[]{JSONObject.class,boolean.class},persona,true);
    }
    private static TextView cardChoice(View card) {
        LinearLayout actions=(LinearLayout)((ViewGroup)card).getChildAt(((ViewGroup)card).getChildCount()-1);
        return (TextView)actions.getChildAt(2);
    }
    @Test public void localPersonaCardsKeepRolesIndependentAndWarnBeforeIrreversibleDelete() throws Exception {
        ActivityController<PersonaMarketActivity> controller=attached();
        PersonaMarketActivity activity=controller.get();
        try {
            JSONObject assistant=PersonaStore.saveLocal(activity,null,"AI fixture","assistant prompt");
            JSONObject user=PersonaStore.saveLocal(activity,null,"User fixture","user prompt");
            JSONObject third=PersonaStore.saveLocal(activity,null,"Third fixture","third prompt");
            String assistantId=assistant.getString("id"),userId=user.getString("id"),thirdId=third.getString("id");
            PersonaStore.select(activity,assistantId);InformationStore.select(activity,userId);
            call(activity,"buildBrowse",new Class<?>[]{});call(activity,"showBrowse",new Class<?>[]{});
            call(activity,"switchTab",new Class<?>[]{boolean.class},true);

            activity.setIntent(new android.content.Intent().putExtra("user_persona",true));
            View thirdCard=localCard(activity,third);cardChoice(thirdCard).performClick();
            assertEquals("user card changes only the user role",assistantId,PersonaStore.selectedId(activity));
            assertEquals(thirdId,InformationStore.userPersonaId(activity));

            activity.setIntent(new android.content.Intent().putExtra("user_persona",false));
            View userCard=localCard(activity,user);cardChoice(userCard).performClick();
            assertEquals(userId,PersonaStore.selectedId(activity));
            assertEquals("AI card leaves the user role unchanged",thirdId,InformationStore.userPersonaId(activity));

            assertTrue("local card advertises private storage",text(thirdCard,"本地私有 · 不会上传")!=null);
            assertTrue(thirdCard.performLongClick());
            AlertDialog warning=ShadowAlertDialog.getLatestAlertDialog();
            assertNotNull(warning);
            View dialog=warning.getWindow().getDecorView();
            assertNotNull(text(dialog,"删除本地私有人设？"));
            assertNotNull(text(dialog,"此人设仅保存在本机，删除后无法找回。正在使用它的角色选择也会取消；已有聊天记录不受影响。"));
            warning.getButton(DialogInterface.BUTTON_NEGATIVE).performClick();
            ShadowLooper.shadowMainLooper().idle();
            assertTrue("cancel preserves local data",PersonaStore.contains(activity,thirdId));
            assertEquals(thirdId,InformationStore.userPersonaId(activity));

            assertTrue(thirdCard.performLongClick());
            ShadowAlertDialog.getLatestAlertDialog().getButton(DialogInterface.BUTTON_POSITIVE).performClick();
            ShadowLooper.shadowMainLooper().idle();
            assertFalse("confirmed deletion removes local data",PersonaStore.contains(activity,thirdId));
            assertEquals("deleting the selected user persona clears only that role","",InformationStore.userPersonaId(activity));
            assertEquals("unrelated AI selection remains",userId,PersonaStore.selectedId(activity));
        } finally { activity.onDestroy(); }
    }
    static final class Fixture implements AutoCloseable {
        final HttpServer server=HttpServer.create(new InetSocketAddress("127.0.0.1",0),0);
        final ExecutorService executor=Executors.newFixedThreadPool(2);
        final AtomicInteger lists=new AtomicInteger(), challenges=new AtomicInteger(), logins=new AtomicInteger(), registers=new AtomicInteger();
        volatile int listError, authError;
        volatile CountDownLatch holdList, holdChallenge;
        volatile boolean rejectLogin, completeCatalog;
        volatile String listQuery;
        volatile JSONObject loginBody, registerBody;
        volatile String fixtureError;
        Fixture() throws Exception {
            server.setExecutor(executor);
            server.createContext("/market/", exchange -> {
                try {
                    String path=exchange.getRequestURI().getPath(), response;
                    int status=200;
                    if(path.endsWith("/market/personas")) {
                        int number=lists.incrementAndGet();
                        listQuery=exchange.getRequestURI().getRawQuery();
                        if(holdList!=null) holdList.await();
                        status=listError;
                        if(status==0) { status=200; response="{\"ok\":true,\"data\":{\"items\":[{\"id\":\"TVVKYX\",\"name\":\"Fixture "+number+"\",\"public_prompt\":true}],\"page\":1,\"total\":1,\"hasNext\":false}}"; }
                        else { response="{\"ok\":false,\"error\":{\"code\":\"rate_limited\",\"message\":\"fixture failure\"}}"; if(status==429) exchange.getResponseHeaders().add("Retry-After","15"); }
                        if(status==200 && completeCatalog && !listQuery.contains("r18=hide"))
                            response="{\"ok\":true,\"data\":{\"items\":[{\"id\":\"TVVKYX\",\"name\":\"Fixture 1\",\"is_r18\":false},{\"id\":\"HBYPKS\",\"name\":\"Fixture 2\",\"is_r18\":true},{\"id\":\"4NBZVN\",\"name\":\"Fixture 3\",\"is_r18\":true}],\"page\":1,\"total\":3,\"hasNext\":false}}";
                    } else if(path.endsWith("/captcha/altcha")) {
                        challenges.incrementAndGet();
                        if(holdChallenge!=null) holdChallenge.await();
                        JSONObject p=new JSONObject().put("algorithm","SHA-256").put("cost",1).put("nonce","0011223344556677")
                            .put("salt","aabbccddeeff0011").put("keyPrefix","00").put("keyLength",32).put("expiresAt",System.currentTimeMillis()/1000+300);
                        response=new JSONObject().put("ok",true).put("data",new JSONObject().put("parameters",p).put("signature","fixture-"+challenges.get())).toString();
                    } else if(path.endsWith("/auth/csrf")) {
                        response="{\"ok\":true,\"data\":{\"csrf\":\"fixture-token\"}}";
                    } else if(path.endsWith("/auth/login") || path.endsWith("/auth/register")) {
                        JSONObject body=new JSONObject(MarketApi.read(exchange.getRequestBody(),32768));
                        boolean register=path.endsWith("/register");
                        if(register) { registerBody=body; registers.incrementAndGet(); } else { loginBody=body; logins.incrementAndGet(); }
                        if(body.optString("altcha").isEmpty()) fixtureError="missing proof";
                        if(exchange.getRequestHeaders().getFirst("X-CSRF-Token")==null) fixtureError="missing CSRF";
                        if(authError!=0) { status=authError; exchange.getResponseHeaders().add("Retry-After","15"); response="{\"ok\":false,\"error\":{\"code\":\"rate_limited\",\"message\":\"fixture cooldown\"}}"; }
                        else if(!register && rejectLogin) { status=401; response="{\"ok\":false,\"error\":{\"code\":\"unauthorized\",\"message\":\"fixture wrong password\"}}"; }
                        else response="{\"ok\":true,\"data\":{\"display_name\":\"Fixture User\",\"email\":\"fixture@example.invalid\"}}";
                    } else {
                        status=401; response="{\"ok\":false,\"error\":{\"code\":\"unauthorized\",\"message\":\"fixture\"}}";
                    }
                    byte[] bytes=response.getBytes(StandardCharsets.UTF_8);
                    exchange.sendResponseHeaders(status,bytes.length); exchange.getResponseBody().write(bytes);
                } catch(Exception e) { fixtureError=e.getClass().getSimpleName(); }
                finally { exchange.close(); }
            });
            server.start();
        }
        MarketApi api() { return new MarketApi("http://127.0.0.1:"+server.getAddress().getPort(),new MarketCookies(),null); }
        public void close() {
            if(holdList!=null) holdList.countDown(); if(holdChallenge!=null) holdChallenge.countDown();
            server.stop(0); executor.shutdownNow();
        }
    }
    @Test public void completeCatalogIsRenderedAndSearchHasSeparateAction() throws Exception {
        try(Fixture fixture=new Fixture()) {
            fixture.completeCatalog=true;
            PersonaMarketActivity activity=attached().get();
            try {
                put(activity,"api",fixture.api());
                call(activity,"buildBrowse",new Class<?>[]{}); call(activity,"showBrowse",new Class<?>[]{});
                call(activity,"load",new Class<?>[]{boolean.class},true); waitFor(()->!busy(activity));
                View browse=(View)get(activity,"browse");
                assertEquals(3,get(activity,"total"));
                assertNotNull(text(browse,"Fixture 1")); assertNotNull(text(browse,"Fixture 2")); assertNotNull(text(browse,"Fixture 3"));
                assertNotNull(text(browse,"R18 · 成人内容"));
                assertNotNull(text(browse,"已显示 3 / 3 项"));
                assertFalse(fixture.listQuery.contains("r18="));
                EditText search=(EditText)get(activity,"search");
                search.setText("Fixture 2");
                View submit=((ViewGroup)search.getParent()).getChildAt(2);
                fixture.holdList=new CountDownLatch(1);
                submit.performClick(); submit.performClick();
                waitFor(()->fixture.lists.get()==2);
                assertTrue("search button submits encoded query",fixture.listQuery.contains("q=Fixture+2"));
                fixture.holdList.countDown(); waitFor(()->!busy(activity));
                ShadowLooper.shadowMainLooper().idleFor(Duration.ofMillis(400));
                assertEquals("search cancels debounce and deduplicates rapid taps",2,fixture.lists.get());
                assertNull(fixture.fixtureError);
                trace("H1,H2,H3", "post-fix-catalog-and-search", "\"runId\":\"post-fix\",\"visibleItems\":3,\"total\":3,\"hasNext\":false,\"implicitFilter\":false,\"r18Labeled\":true,\"duplicateSearch\":false");
            } finally { activity.onDestroy(); }
        }
    }
    @Test public void refreshBypassesCacheDeduplicatesAndPreservesList() throws Exception {
        try(Fixture fixture=new Fixture()) {
            PersonaMarketActivity activity=attached().get();
            try {
                put(activity,"api",fixture.api());
                call(activity,"buildBrowse",new Class<?>[]{}); call(activity,"showBrowse",new Class<?>[]{});
                call(activity,"load",new Class<?>[]{boolean.class},true);
                waitFor(()->!busy(activity)); assertEquals(1,fixture.lists.get());
                call(activity,"load",new Class<?>[]{boolean.class},true);
                waitFor(()->!busy(activity)); assertEquals("normal load uses cache",1,fixture.lists.get());
                fixture.holdList=new CountDownLatch(1);
                for(int i=0;i<20;i++) call(activity,"refreshMarket",new Class<?>[]{});
                waitFor(()->fixture.lists.get()==2);
                assertTrue(busy(activity)); assertFalse(((View)get(activity,"refresh")).isEnabled());
                fixture.holdList.countDown(); waitFor(()->!busy(activity));
                assertEquals("force refresh bypasses cache exactly once",2,fixture.lists.get());
                assertNotNull(text((View)get(activity,"browse"),"Fixture 2"));
                ShadowSystemClock.advanceBy(Duration.ofSeconds(5));
                fixture.listError=503;
                call(activity,"refreshMarket",new Class<?>[]{}); waitFor(()->!busy(activity));
                assertEquals(3,fixture.lists.get()); assertNotNull("failure keeps old list",text((View)get(activity,"browse"),"Fixture 2"));
                assertEquals("人设市场暂时不可用。请稍后点「重新加载」。仍显示上一次加载的结果。",((TextView)get(activity,"status")).getText().toString());
                ShadowSystemClock.advanceBy(Duration.ofSeconds(5));
                fixture.listError=429;
                call(activity,"refreshMarket",new Class<?>[]{}); waitFor(()->!busy(activity));
                MarketRefreshGate gate=(MarketRefreshGate)get(activity,"refreshGate");
                assertTrue(gate.remaining(SystemClock.elapsedRealtime())>=14000);
                assertEquals("人设请求太频繁。请等待 15 秒后点「重新加载」。仍显示上一次加载的结果。",((TextView)get(activity,"status")).getText().toString());
                for(int i=0;i<20;i++) call(activity,"refreshMarket",new Class<?>[]{});
                assertEquals("Retry-After prevents request flood",4,fixture.lists.get());
                call(activity,"switchTab",new Class<?>[]{boolean.class},true);
                assertFalse("local tab has no network refresh",((View)get(activity,"refresh")).isEnabled());
                assertNull(fixture.fixtureError);
                trace("H3", "post-fix-refresh-flow", "\"runId\":\"post-fix\",\"cachedLoadRequests\":1,\"forceRequests\":1,\"totalRequests\":4,\"failurePreservedList\":true,\"retryAfterRespected\":true");
            } finally { activity.onDestroy(); }
        }
    }
    @Test public void automaticLoginProofIsSingleUseAndPasswordSurvivesFailure() throws Exception {
        try(Fixture fixture=new Fixture()) {
            PersonaMarketActivity activity=attached().get();
            try {
                put(activity,"api",fixture.api()); put(activity,"screen","account");
                LinearLayout content=MarketUi.vertical(activity);
                ((ViewGroup)get(activity,"surface")).addView(content);
                fixture.holdChallenge=new CountDownLatch(1);
                call(activity,"authForm",new Class<?>[]{LinearLayout.class,boolean.class},content,false);
                TextView submit=text(content,"登录");
                assertNotNull(submit); assertFalse("wait for automatic proof",submit.isEnabled());
                waitFor(()->fixture.challenges.get()==1);
                fixture.holdChallenge.countDown(); waitFor(()->submit.isEnabled());
                field(content,"邮箱或用户名").setText("fixture@example.invalid");
                field(content,"密码").setText("fixture-password");
                fixture.rejectLogin=true;
                submit.performClick(); submit.performClick();
                waitFor(()->fixture.logins.get()==1 && fixture.challenges.get()==2 && submit.isEnabled());
                assertEquals("password retained after error","fixture-password",field(content,"密码").getText().toString());
                String first=new JSONObject(fixture.loginBody.getString("altcha")).getJSONObject("challenge").getString("signature");
                fixture.rejectLogin=false; submit.performClick();
                waitFor(()->text(content,"Fixture User")!=null);
                String second=new JSONObject(fixture.loginBody.getString("altcha")).getJSONObject("challenge").getString("signature");
                assertNotEquals("failed login uses fresh proof",first,second);
                assertEquals(2,fixture.logins.get()); assertNull(fixture.fixtureError);
                trace("H4", "post-fix-login-flow", "\"runId\":\"post-fix\",\"loginHasProof\":true,\"automaticChallenges\":"+fixture.challenges.get()+",\"deduplicatedLogin\":true,\"proofRenewed\":true,\"passwordRetainedOnFailure\":true");
                // Never print request bodies/credentials/proofs into the debug session.
            } finally { activity.onDestroy(); }
        }
    }
    @Test public void usernameLoginUsesCompatibleIdentifierField() throws Exception {
        try(Fixture fixture=new Fixture()) {
            PersonaMarketActivity activity=attached().get();
            try {
                put(activity,"api",fixture.api());put(activity,"screen","account");
                LinearLayout content=MarketUi.vertical(activity);((ViewGroup)get(activity,"surface")).addView(content);
                call(activity,"authForm",new Class<?>[]{LinearLayout.class,boolean.class},content,false);
                TextView submit=text(content,"登录");waitFor(()->submit.isEnabled());
                field(content,"邮箱或用户名").setText("FixtureUser");field(content,"密码").setText("fixture-password");
                submit.performClick();waitFor(()->fixture.logins.get()==1);
                assertEquals("FixtureUser",fixture.loginBody.getString("email"));
                assertTrue(fixture.loginBody.has("altcha"));
                trace("H2","post-fix-username-login","\"runId\":\"post-fix\",\"usernameAccepted\":true,\"compatibleEmailField\":true,\"proofRetained\":true");
            } finally{activity.onDestroy();}
        }
    }
    @Test public void switchingToRegistrationDropsOldChallenge() throws Exception {
        try(Fixture fixture=new Fixture()) {
            PersonaMarketActivity activity=attached().get();
            try {
                put(activity,"api",fixture.api()); put(activity,"screen","account");
                LinearLayout content=MarketUi.vertical(activity); ((ViewGroup)get(activity,"surface")).addView(content);
                fixture.holdChallenge=new CountDownLatch(1);
                call(activity,"authForm",new Class<?>[]{LinearLayout.class,boolean.class},content,false);
                waitFor(()->fixture.challenges.get()==1);
                text(content,"没有账号？注册").performClick();
                TextView submit=text(content,"注册并登录"); assertFalse(submit.isEnabled());
                fixture.holdChallenge.countDown(); waitFor(()->fixture.challenges.get()==2 && submit.isEnabled());
                field(content,"邮箱").setText("fixture@example.invalid"); field(content,"密码").setText("fixture-password"); field(content,"昵称").setText("Fixture");
                submit.performClick(); waitFor(()->fixture.registers.get()==1 && text(content,"Fixture User")!=null);
                assertEquals("fixture-2",new JSONObject(fixture.registerBody.getString("altcha")).getJSONObject("challenge").getString("signature"));
                assertEquals(0,fixture.logins.get()); assertNull(fixture.fixtureError);
                trace("H4", "post-fix-register-flow", "\"runId\":\"post-fix\",\"registerHasProof\":true,\"staleChallengeRejected\":true");
            } finally { activity.onDestroy(); }
        }
    }
    @Test public void expiredProofRefreshesAutomaticallyAnd429DoesNotResend() throws Exception {
        try(Fixture fixture=new Fixture()) {
            PersonaMarketActivity activity=attached().get();
            try {
                put(activity,"api",fixture.api()); put(activity,"screen","account");
                LinearLayout content=MarketUi.vertical(activity); ((ViewGroup)get(activity,"surface")).addView(content);
                call(activity,"authForm",new Class<?>[]{LinearLayout.class,boolean.class},content,false);
                TextView submit=text(content,"登录"); waitFor(()->submit.isEnabled());
                Object form=get(activity,"authVerification");
                MarketVerification proof=(MarketVerification)get(form,"proof");
                int ticket=proof.begin(); proof.complete(ticket,"expired-fixture",System.currentTimeMillis()+5000);
                call(form,"update",new Class<?>[]{});
                assertFalse("expired proof cannot submit",submit.isEnabled());
                waitFor(()->fixture.challenges.get()==2 && submit.isEnabled());
                field(content,"邮箱或用户名").setText("fixture@example.invalid"); field(content,"密码").setText("fixture-password");
                fixture.authError=429; submit.performClick();
                waitFor(()->fixture.logins.get()==1 && text(content,"正在登录…")==null);
                assertFalse(submit.isEnabled());
                for(int i=0;i<20;i++) call(form,"start",new Class<?>[]{});
                assertEquals("no challenge requests during cooldown",2,fixture.challenges.get());
                assertEquals("no automatic auth replay",1,fixture.logins.get());
                assertEquals("input survives cooldown","fixture-password",field(content,"密码").getText().toString());
                assertNull(fixture.fixtureError);
                trace("H4", "post-fix-expiry-and-auth-cooldown", "\"runId\":\"post-fix\",\"expiredProofRenewed\":true,\"automaticResend\":false,\"rateLimitedChallengeRequests\":0");
            } finally { activity.onDestroy(); }
        }
    }
}
