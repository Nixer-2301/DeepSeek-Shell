package com.local.deepseekshell;

import android.app.Activity;
import android.app.AlertDialog;
import android.widget.EditText;
import android.widget.TextView;
import com.sun.net.httpserver.HttpServer;
import java.net.InetSocketAddress;
import java.nio.charset.StandardCharsets;
import java.util.UUID;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;
import org.json.JSONObject;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.LooperMode;
import org.robolectric.shadows.ShadowAlertDialog;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class)
@Config(manifest=Config.NONE,sdk=28)
@LooperMode(LooperMode.Mode.PAUSED)
public class FeedbackTest {
    static final class Fixture implements AutoCloseable {
        final HttpServer server=HttpServer.create(new InetSocketAddress("127.0.0.1",0),0);
        final AtomicInteger requests=new AtomicInteger(),redirects=new AtomicInteger();
        volatile int status=202;
        volatile String response="{\"ok\":true,\"data\":{\"accepted\":true,\"id\":\"qa-123\"}}";
        volatile JSONObject body;
        volatile String key,authorization,cookie;
        Fixture() throws Exception {
            server.createContext("/feedback",exchange->{
                try {
                    requests.incrementAndGet();
                    body=new JSONObject(new String(exchange.getRequestBody().readAllBytes(),StandardCharsets.UTF_8));
                    key=exchange.getRequestHeaders().getFirst("Idempotency-Key");
                    authorization=exchange.getRequestHeaders().getFirst("Authorization");
                    cookie=exchange.getRequestHeaders().getFirst("Cookie");
                    if(status==429)exchange.getResponseHeaders().add("Retry-After","15");
                    if(status==302)exchange.getResponseHeaders().add("Location","/redirect");
                    byte[] bytes=response.getBytes(StandardCharsets.UTF_8);
                    exchange.sendResponseHeaders(status,bytes.length); exchange.getResponseBody().write(bytes);
                } catch(org.json.JSONException invalid) {
                    throw new java.io.IOException("invalid fixture JSON",invalid);
                } finally {exchange.close();}
            });
            server.createContext("/redirect",exchange->{redirects.incrementAndGet();exchange.sendResponseHeaders(200,-1);exchange.close();});
            server.start();
        }
        FeedbackApi api() throws Exception {return new FeedbackApi("http://127.0.0.1:"+server.getAddress().getPort()+"/feedback");}
        @Override public void close(){server.stop(0);}
    }
    interface Throwing { void run() throws Exception; }
    static FeedbackApi.Failure failure(Throwing action) throws Exception {
        try {action.run();fail("request must fail");return null;}
        catch(FeedbackApi.Failure expected){return expected;}
    }
    static EditText input(AlertDialog dialog){return (EditText)UiMotionTest.described(dialog.getWindow().getDecorView(),"反馈内容");}
    static TextView status(AlertDialog dialog){return (TextView)UiMotionTest.described(dialog.getWindow().getDecorView(),"反馈提交状态");}

    @Test public void sendsOnlyExplicitTextAndIdempotencyHeaderOverRealLoopbackHttp() throws Exception {
        try(Fixture fixture=new Fixture()) {
            String key=UUID.randomUUID().toString();
            assertEquals("qa-123",fixture.api().submit("  一句话反馈🙂  ",key));
            assertEquals(1,fixture.requests.get()); assertEquals(1,fixture.body.length());
            assertEquals("一句话反馈🙂",fixture.body.getString("message")); assertEquals(key,fixture.key);
            assertNull(fixture.authorization);assertNull(fixture.cookie);
        }
    }
    @Test public void validatesBeforeNetworkAndCountsUnicodeCodePoints() throws Exception {
        try(Fixture fixture=new Fixture()) {
            FeedbackApi api=fixture.api();String key=UUID.randomUUID().toString();
            for(String text:new String[]{" \n\t ","a".repeat(1001)}) {
                try {api.submit(text,key);fail("invalid text");}catch(IllegalArgumentException expected){}
            }
            assertEquals(0,fixture.requests.get());
            assertEquals("qa-123",api.submit("🙂".repeat(1000),key));
            assertEquals(1000,fixture.body.getString("message").codePointCount(0,2000));
        }
    }
    @Test public void rateLimitBlocksRepeatedNetworkAndKeepsRetryAfter() throws Exception {
        try(Fixture fixture=new Fixture()) {
            fixture.status=429;FeedbackApi api=fixture.api();String key=UUID.randomUUID().toString();
            assertEquals(15,failure(()->api.submit("fixture",key)).retryAfter);
            assertEquals(429,failure(()->api.submit("fixture",key)).status);
            assertEquals(1,fixture.requests.get());
        }
    }
    @Test public void redirectsAreRejectedWithoutSendingTextElsewhere() throws Exception {
        try(Fixture fixture=new Fixture()) {
            fixture.status=302;
            assertEquals(302,failure(()->fixture.api().submit("fixture",UUID.randomUUID().toString())).status);
            assertEquals(0,fixture.redirects.get()); assertEquals(1,fixture.requests.get());
        }
    }
    @Test public void serverFailuresAndUnconfirmedSuccessAreNotReportedAsAccepted() throws Exception {
        try(Fixture fixture=new Fixture()) {
            String key=UUID.randomUUID().toString();
            fixture.status=503; assertTrue(failure(()->fixture.api().submit("fixture",key)).getMessage().contains("暂时不可用"));
            fixture.status=422; assertTrue(failure(()->fixture.api().submit("fixture",key)).getMessage().contains("1000"));
            fixture.status=200; fixture.response="<html>no</html>";
            assertTrue(failure(()->fixture.api().submit("fixture",key)).getMessage().contains("未能确认"));
            fixture.response="{\"ok\":true,\"data\":{\"accepted\":false,\"id\":\"qa-123\"}}";
            failure(()->fixture.api().submit("fixture",key));
            fixture.response="{\"ok\":true,\"data\":{\"accepted\":true}}";
            failure(()->fixture.api().submit("fixture",key)); assertEquals(5,fixture.requests.get());
        }
    }
    @Test public void oversizedResponseIsBoundedAndNeverAutomaticallyRetried() throws Exception {
        try(Fixture fixture=new Fixture()) {
            fixture.response="x".repeat(9000);
            failure(()->fixture.api().submit("fixture",UUID.randomUUID().toString()));
            assertEquals(1,fixture.requests.get());
        }
    }
    @Test public void aboutOpensFormWithoutSendingAndEmptyOrCancelledFormDoesNothing() throws Exception {
        Activity activity=Robolectric.buildActivity(Activity.class).setup().get();
        try {
            android.view.View root=AboutContent.view(activity);
            UiMotionTest.described(root,"提交问题反馈").performClick();
            AlertDialog real=ShadowAlertDialog.getLatestAlertDialog();assertTrue(real.isShowing());real.dismiss();
            AtomicInteger calls=new AtomicInteger();AlertDialog dialog=AppFeedback.show(activity,(message,key)->{calls.incrementAndGet();return "qa";});
            dialog.getButton(AlertDialog.BUTTON_POSITIVE).performClick();
            assertEquals("请先写一句反馈",status(dialog).getText());assertEquals(0,calls.get());
            input(dialog).setText("a".repeat(1001));dialog.getButton(AlertDialog.BUTTON_POSITIVE).performClick();
            assertTrue(status(dialog).getText().toString().contains("最多"));assertEquals(0,calls.get());
            dialog.getButton(AlertDialog.BUTTON_NEGATIVE).performClick();assertEquals(0,calls.get());
        } finally {activity.finish();}
    }
    @Test public void duplicateClicksDoNotDuplicateSubmissionAndSuccessClosesForm() throws Exception {
        Activity activity=Robolectric.buildActivity(Activity.class).setup().get();CountDownLatch hold=new CountDownLatch(1);
        try {
            AtomicInteger calls=new AtomicInteger();AlertDialog dialog=AppFeedback.show(activity,(message,key)->{calls.incrementAndGet();assertTrue(hold.await(5,TimeUnit.SECONDS));return "qa";});
            input(dialog).setText("fixture UI feedback");dialog.getButton(AlertDialog.BUTTON_POSITIVE).performClick();
            dialog.getButton(AlertDialog.BUTTON_POSITIVE).performClick();MarketFlowTest.waitFor(()->calls.get()==1);
            assertFalse(input(dialog).isEnabled());hold.countDown();MarketFlowTest.waitFor(()->!dialog.isShowing());assertEquals(1,calls.get());
        } finally {hold.countDown();activity.finish();}
    }
    @Test public void failedRequestPreservesTextAndReusesKeyForExplicitRetryOnly() throws Exception {
        Activity activity=Robolectric.buildActivity(Activity.class).setup().get();
        try {
            AtomicInteger calls=new AtomicInteger();String[] keys=new String[2];
            AlertDialog dialog=AppFeedback.show(activity,(message,key)->{int number=calls.getAndIncrement();keys[number]=key;throw new java.io.IOException("fixture disconnected");});
            input(dialog).setText("keep fixture text");dialog.getButton(AlertDialog.BUTTON_POSITIVE).performClick();
            MarketFlowTest.waitFor(()->input(dialog).isEnabled());
            assertEquals("keep fixture text",input(dialog).getText().toString());assertEquals(1,calls.get());assertTrue(dialog.isShowing());
            dialog.getButton(AlertDialog.BUTTON_POSITIVE).performClick();MarketFlowTest.waitFor(()->calls.get()==2&&input(dialog).isEnabled());
            assertEquals(keys[0],keys[1]);assertTrue(status(dialog).getText().toString().contains("文字已保留"));dialog.dismiss();
        } finally {activity.finish();}
    }
    @Test public void rateLimitedFormShowsWaitAndDoesNotSendAgainOnClick() throws Exception {
        Activity activity=Robolectric.buildActivity(Activity.class).setup().get();
        try {
            AtomicInteger calls=new AtomicInteger();AlertDialog dialog=AppFeedback.show(activity,(message,key)->{calls.incrementAndGet();throw new FeedbackApi.Failure(429,"较频繁",15);});
            input(dialog).setText("fixture");dialog.getButton(AlertDialog.BUTTON_POSITIVE).performClick();MarketFlowTest.waitFor(()->input(dialog).isEnabled());
            dialog.getButton(AlertDialog.BUTTON_POSITIVE).performClick();assertEquals(1,calls.get());assertTrue(status(dialog).getText().toString().contains("秒后重试"));dialog.dismiss();
        } finally {activity.finish();}
    }
    @Test public void closingAndRecreatingWhilePendingPreservesDraftAndRetryIdentity() throws Exception {
        var original=Robolectric.buildActivity(Activity.class).setup();
        Activity replacement=Robolectric.buildActivity(Activity.class).setup().get();
        CountDownLatch release=new CountDownLatch(1);
        AppFeedback.Submission shared=new AppFeedback.Submission();
        AtomicInteger calls=new AtomicInteger();String[] keys=new String[2];
        AppFeedback.Sender sender=(message,key)->{
            int number=calls.getAndIncrement();keys[number]=key;
            if(number==0) {assertTrue(release.await(5,TimeUnit.SECONDS));throw new java.io.IOException("lost receipt");}
            return "qa";
        };
        try {
            AlertDialog first=AppFeedback.show(original.get(),sender,shared);
            input(first).setText("preserve pending feedback");first.getButton(AlertDialog.BUTTON_POSITIVE).performClick();
            MarketFlowTest.waitFor(()->calls.get()==1);first.getButton(AlertDialog.BUTTON_NEGATIVE).performClick();
            assertNull(AppFeedback.show(replacement,sender,shared));assertEquals(1,calls.get());
            original.pause().stop().destroy();release.countDown();MarketFlowTest.waitFor(()->!shared.busy);
            AlertDialog retry=AppFeedback.show(replacement,sender,shared);
            assertEquals("preserve pending feedback",input(retry).getText().toString());
            retry.getButton(AlertDialog.BUTTON_POSITIVE).performClick();MarketFlowTest.waitFor(()->!retry.isShowing());
            assertEquals(2,calls.get());assertEquals(keys[0],keys[1]);
        } finally {release.countDown();replacement.finish();}
    }
    @Test public void closingAndReopeningDoesNotBypassRateLimit() throws Exception {
        Activity activity=Robolectric.buildActivity(Activity.class).setup().get();
        AppFeedback.Submission shared=new AppFeedback.Submission();AtomicInteger calls=new AtomicInteger();
        AppFeedback.Sender sender=(message,key)->{calls.incrementAndGet();throw new FeedbackApi.Failure(429,"较频繁",15);};
        try {
            AlertDialog first=AppFeedback.show(activity,sender,shared);input(first).setText("fixture");
            first.getButton(AlertDialog.BUTTON_POSITIVE).performClick();MarketFlowTest.waitFor(()->!shared.busy);first.dismiss();
            AlertDialog reopened=AppFeedback.show(activity,sender,shared);assertEquals("fixture",input(reopened).getText().toString());
            reopened.getButton(AlertDialog.BUTTON_POSITIVE).performClick();assertEquals(1,calls.get());
            assertTrue(status(reopened).getText().toString().contains("秒后重试"));reopened.dismiss();
        } finally {activity.finish();}
    }
}
