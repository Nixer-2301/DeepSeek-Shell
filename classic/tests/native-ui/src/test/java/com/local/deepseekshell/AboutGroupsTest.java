package com.local.deepseekshell;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.content.ActivityNotFoundException;
import android.content.ClipboardManager;
import android.content.Context;
import android.widget.LinearLayout;
import android.widget.TextView;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import org.robolectric.shadows.ShadowAlertDialog;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class)
@Config(manifest=Config.NONE,sdk=28)
public class AboutGroupsTest {
    public static class GalleryProvider extends android.content.ContentProvider {
        java.io.File target;android.content.ContentValues inserted,finished;boolean fail,deleted;
        @Override public boolean onCreate(){return true;}
        @Override public android.net.Uri insert(android.net.Uri uri,android.content.ContentValues values){inserted=new android.content.ContentValues(values);return android.net.Uri.parse("content://media/external/images/media/150");}
        @Override public android.os.ParcelFileDescriptor openFile(android.net.Uri uri,String mode) throws java.io.FileNotFoundException {if(fail)throw new java.io.FileNotFoundException("fixture disk full");return android.os.ParcelFileDescriptor.open(target,android.os.ParcelFileDescriptor.MODE_READ_WRITE|android.os.ParcelFileDescriptor.MODE_CREATE|android.os.ParcelFileDescriptor.MODE_TRUNCATE);}
        @Override public int update(android.net.Uri uri,android.content.ContentValues values,String selection,String[] args){finished=new android.content.ContentValues(values);return 1;}
        @Override public int delete(android.net.Uri uri,String selection,String[] args){deleted=true;return 1;}
        @Override public android.database.Cursor query(android.net.Uri uri,String[] columns,String selection,String[] args,String sort){return null;}
        @Override public String getType(android.net.Uri uri){return "image/png";}
    }
    private void donationAsset(Activity owner) throws Exception {
        java.nio.file.Path packaged=java.nio.file.Files.createTempFile("shell-donation-", ".apk");packaged.toFile().deleteOnExit();
        try(java.util.zip.ZipOutputStream zip=new java.util.zip.ZipOutputStream(java.nio.file.Files.newOutputStream(packaged))){
            zip.putNextEntry(new java.util.zip.ZipEntry("assets/"+DonationCode.ASSET));
            zip.write(java.nio.file.Files.readAllBytes(java.nio.file.Paths.get("../../stable-src-1.1.9/assets/"+DonationCode.ASSET)));zip.closeEntry();
        }
        java.lang.reflect.Method addAsset=android.content.res.AssetManager.class.getDeclaredMethod("addAssetPath",String.class);
        assertTrue((Integer)addAsset.invoke(owner.getAssets(),packaged.toString())>0);
    }
    public static class RecordingActivity extends Activity {
        Intent last; boolean missing;
        @Override public void startActivity(Intent intent) {
            if(missing) throw new ActivityNotFoundException("QQ unavailable in fixture");
            last=intent;
        }
    }
    @Test public void donationIsSmallAtBottomAndRequestsLegacyPermissionOnlyAfterDownload() throws Exception {
        RecordingActivity owner=Robolectric.buildActivity(RecordingActivity.class).setup().get();donationAsset(owner);
        LinearLayout content=AboutContent.view(owner);android.view.View section=content.getChildAt(content.getChildCount()-1);
        android.widget.ImageView image=LocalToolsTest.views(section,android.widget.ImageView.class).stream().filter(v->"Nixer 微信赞赏码".contentEquals(v.getContentDescription()==null?"":v.getContentDescription())).findFirst().get();
        assertNotNull(image.getDrawable());assertEquals(MarketUi.dp(owner,168),image.getLayoutParams().width);assertEquals(image.getLayoutParams().width,image.getLayoutParams().height);
        org.robolectric.shadows.ShadowActivity shadow=org.robolectric.shadow.api.Shadow.extract(owner);assertNull(shadow.getLastRequestedPermission());
        android.view.View download=UiMotionTest.described(section,"保存赞赏码到相册");assertNotNull(download);assertEquals(MarketUi.dp(owner,48),download.getLayoutParams().width);
        download.performClick();assertArrayEquals(new String[]{android.Manifest.permission.WRITE_EXTERNAL_STORAGE},shadow.getLastRequestedPermission().requestedPermissions);
        owner.finish();
    }
    @Test @Config(manifest=Config.NONE,sdk=29) public void gallerySavePublishesOriginalPngAndDeletesFailedPendingImage() throws Exception {
        RecordingActivity owner=Robolectric.buildActivity(RecordingActivity.class).setup().get();donationAsset(owner);
        GalleryProvider provider=new GalleryProvider();provider.target=java.io.File.createTempFile("shell-gallery-", ".png");provider.target.deleteOnExit();
        android.content.pm.ProviderInfo info=new android.content.pm.ProviderInfo();info.authority="media";provider.attachInfo(owner,info);
        org.robolectric.shadows.ShadowContentResolver.registerProviderInternal("media",provider);
        DonationCode.save(owner);assertEquals("image/png",provider.inserted.getAsString("mime_type"));assertEquals("Pictures/Shell",provider.inserted.getAsString("relative_path"));assertEquals(Integer.valueOf(1),provider.inserted.getAsInteger("is_pending"));assertEquals(Integer.valueOf(0),provider.finished.getAsInteger("is_pending"));assertFalse(provider.deleted);
        assertArrayEquals(java.nio.file.Files.readAllBytes(java.nio.file.Paths.get("../../stable-src-1.1.9/assets/"+DonationCode.ASSET)),java.nio.file.Files.readAllBytes(provider.target.toPath()));
        provider.fail=true;provider.finished=null;
        try{DonationCode.save(owner);fail("failed gallery writes must be reported");}catch(java.io.FileNotFoundException expected){}
        assertTrue(provider.deleted);assertNull(provider.finished);owner.finish();
    }
    @Test public void groupButtonsOpenOnlyWhenClickedAndKeepBackNavigation() {
        RecordingActivity activity=Robolectric.buildActivity(RecordingActivity.class).setup().get();
        LinearLayout content=AboutContent.view(activity);
        assertNull(activity.last);
        for(int i=0;i<2;i++) {
            TextView button=(TextView)content.getChildAt(i+2);
            assertTrue(button.getText().toString().contains(i==0?"1121692703":"1126866896"));
            button.performClick();
            assertEquals(Intent.ACTION_VIEW,activity.last.getAction());
            assertEquals(AboutContent.groupUri(i),activity.last.getData());
            assertEquals(0,activity.last.getFlags() & Intent.FLAG_ACTIVITY_NEW_TASK);
        }
        assertTrue(AboutContent.groupUri(0).toString().endsWith("DLYTLq3A-i5qtFWZFYuLNli4GXQJNP7A"));
        assertTrue(AboutContent.groupUri(1).toString().endsWith("0w9qZsevFBbALA7kkGvac6j3yOVgZpVG"));
        activity.finish();
    }
    @Test public void missingQqOffersExplicitCopyRatherThanCrashingOrChangingClipboard() {
        RecordingActivity activity=Robolectric.buildActivity(RecordingActivity.class).setup().get();
        activity.missing=true;
        ClipboardManager clipboard=(ClipboardManager)activity.getSystemService(Context.CLIPBOARD_SERVICE);
        clipboard.setPrimaryClip(android.content.ClipData.newPlainText("existing","keep"));
        AboutContent.joinGroup(activity,1);
        AlertDialog dialog=ShadowAlertDialog.getLatestAlertDialog();
        assertTrue(dialog.isShowing());
        assertEquals("keep",clipboard.getPrimaryClip().getItemAt(0).getText());
        dialog.getButton(AlertDialog.BUTTON_POSITIVE).performClick();
        org.robolectric.shadows.ShadowLooper.idleMainLooper();
        assertEquals("1126866896",clipboard.getPrimaryClip().getItemAt(0).getText());
        activity.finish();
    }
    @Test public void aboutExistsOnlyInSettingsAndKeepsMainDataOwner() {
        RecordingActivity owner=Robolectric.buildActivity(RecordingActivity.class).setup().get();
        LinearLayout root=MarketUi.vertical(owner);
        TextView legacy=MarketUi.text(owner,"关于",14,MarketUi.TEXT);
        legacy.setContentDescription("关于\n版本记录、帮助与声明");root.addView(legacy);
        FloatingSettings.install(owner,root,15);
        assertEquals("the moved About entry must leave the original quick menu",-1,root.indexOfChild(legacy));
        assertEquals(2,root.getChildCount()); assertNull(owner.last);
        root.getChildAt(0).performClick();
        android.view.View about=LocalToolsTest.views(root,android.view.View.class).stream().filter(v->"设置：关于".contentEquals(v.getContentDescription()==null?"":v.getContentDescription())).findFirst().get();
        about.performClick();assertNull("About must open a dialog without replacing the Activity",owner.last);assertSame(owner,AboutContent.dataOwner());
        android.app.Dialog dialog=org.robolectric.shadows.ShadowDialog.getLatestDialog();assertTrue(dialog.isShowing());
        assertEquals(Math.round(owner.getResources().getDisplayMetrics().widthPixels*.92f),dialog.getWindow().getAttributes().width);
        android.view.View decor=dialog.getWindow().getDecorView();
        assertNotNull(UiMotionTest.described(decor,"关闭页面"));
        assertNotNull(UiMotionTest.described(decor,"提交问题反馈"));
        TextView export=LocalToolsTest.views(decor,TextView.class).stream().filter(v->"数据管理：导出聊天记录".contentEquals(v.getContentDescription()==null?"":v.getContentDescription())).findFirst().get();
        export.performClick();assertEquals(DataManagementActivity.class.getName(),owner.last.getComponent().getClassName());
        dialog.dismiss();assertEquals("设置目录，八个入口",root.getContentDescription());assertEquals(9,root.getChildCount());
        assertNotNull(UiMotionTest.described(root,"设置：官网账号"));
        assertTrue(LocalToolsTest.views(root,android.view.View.class).stream().anyMatch(v->"设置：捐赠名单".contentEquals(v.getContentDescription()==null?"":v.getContentDescription())));
        ((LinearLayout)root.getChildAt(0)).getChildAt(0).performClick();assertEquals(2,root.getChildCount());assertEquals(-1,root.indexOfChild(legacy));
        owner.finish();
    }

    @Test public void donorsAreListedAlongsideAbout() throws Exception {
        RecordingActivity owner=Robolectric.buildActivity(RecordingActivity.class).setup().get();
        java.nio.file.Path packaged=java.nio.file.Files.createTempFile("shell-donors-", ".apk");
        packaged.toFile().deleteOnExit();
        try(java.util.zip.ZipOutputStream zip=new java.util.zip.ZipOutputStream(java.nio.file.Files.newOutputStream(packaged))) {
            zip.putNextEntry(new java.util.zip.ZipEntry("assets/"+ContributorContent.ASSET));
            zip.write(java.nio.file.Files.readAllBytes(java.nio.file.Paths.get("../../stable-src-1.1.9/assets/"+ContributorContent.ASSET)));
        }
        java.lang.reflect.Method addAsset=android.content.res.AssetManager.class.getDeclaredMethod("addAssetPath",String.class);
        assertTrue((Integer)addAsset.invoke(owner.getAssets(),packaged.toString())>0);
        LinearLayout quick=MarketUi.vertical(owner);
        TextView legacy=MarketUi.text(owner,"关于",14,MarketUi.TEXT);legacy.setContentDescription("关于");quick.addView(legacy);
        FloatingSettings.install(owner,quick,15);quick.getChildAt(0).performClick();
        java.util.List<android.view.View> rows=LocalToolsTest.views(quick,android.view.View.class);
        int about=-1,donors=-1;
        for(int i=0;i<rows.size();i++){String description=String.valueOf(rows.get(i).getContentDescription());if(description.equals("设置：关于"))about=i;if(description.equals("设置：捐赠名单"))donors=i;}
        assertTrue(about>=0);assertTrue(donors>about);
        LinearLayout content=ContributorContent.view(owner);
        String labels=LocalToolsTest.views(content,TextView.class).stream().map(v->v.getText().toString()).collect(java.util.stream.Collectors.joining("\n"));
        for(String donor:new String[]{"江\n10 元 · 2026.9.24","夏夏\n6.66 元 · 2026.9.25","東野圭吾\n1 元 · 2026.10.6","又见江\n6.66 元 · 2026.10.6","九七\n2.24 元 · 2026.10.6","李子饼\n1 元 · 2026.10.6","曹越玮（Nya_Hotaru）\n5 元 · 2026.10.7","梨花菠\n5 元 · 2026.10.15"})assertTrue(labels.contains(donor));
        owner.finish();
    }

    @Test public void donorRefreshReplacesOnlyWithValidServerData() throws Exception {
        Activity owner=Robolectric.buildActivity(Activity.class).setup().get();
        java.util.concurrent.atomic.AtomicReference<String> body=new java.util.concurrent.atomic.AtomicReference<>();
        java.util.concurrent.atomic.AtomicInteger status=new java.util.concurrent.atomic.AtomicInteger(200);
        java.util.concurrent.atomic.AtomicInteger requests=new java.util.concurrent.atomic.AtomicInteger();
        com.sun.net.httpserver.HttpServer server=com.sun.net.httpserver.HttpServer.create(new java.net.InetSocketAddress("127.0.0.1",0),0);
        server.createContext("/donors.json",exchange->{
            try {
                if("GET".equals(exchange.getRequestMethod())&&"no-cache".equals(exchange.getRequestHeaders().getFirst("Cache-Control")))
                    requests.incrementAndGet();
                byte[] bytes=body.get().getBytes(java.nio.charset.StandardCharsets.UTF_8);
                exchange.sendResponseHeaders(status.get(),bytes.length);
                exchange.getResponseBody().write(bytes);
            } finally { exchange.close(); }
        });
        server.start();
        try {
            java.net.URL endpoint=new java.net.URL("http://127.0.0.1:"+server.getAddress().getPort()+"/donors.json");
            for(String name:new String[]{"第一版","第二版"}) {
                body.set("[{\"name\":\""+name+"\",\"contribution\":\"1 元\"}]");
                assertEquals(name,ContributorContent.refreshList(owner,endpoint).getJSONObject(0).getString("name"));
            }
            for(String invalid:new String[]{"<html>maintenance</html>","[{\"name\":\"无详情\"}]","[] trailing"," ".repeat(65537)}) {
                body.set(invalid);
                try { ContributorContent.refreshList(owner,endpoint);fail("invalid server list"); }
                catch(java.io.IOException|org.json.JSONException expected) {}
            }
            body.set("[]");status.set(404);
            try { ContributorContent.refreshList(owner,endpoint);fail("missing server file"); }
            catch(java.io.IOException expected) {}
            assertEquals("第二版",ContributorContent.saved(owner).getJSONObject(0).getString("name"));
            assertEquals(7,requests.get());
            LinearLayout content=ContributorContent.view(owner);
            assertEquals("第二版",((TextView)content.getChildAt(1)).getText().toString());
        } finally { server.stop(0);owner.finish(); }
    }

    @Test public void policyDocumentsOpenOnlyFromTheirButtons() throws Exception {
        RecordingActivity owner=Robolectric.buildActivity(RecordingActivity.class).setup().get();
        java.nio.file.Path packaged=java.nio.file.Files.createTempFile("shell-about-documents-", ".apk");
        packaged.toFile().deleteOnExit();
        try(java.util.zip.ZipOutputStream zip=new java.util.zip.ZipOutputStream(java.nio.file.Files.newOutputStream(packaged))) {
            for(String name:new String[]{"user-agreement.md","data-policy.md"}) {
                zip.putNextEntry(new java.util.zip.ZipEntry("assets/about/"+name));
                zip.write(java.nio.file.Files.readAllBytes(java.nio.file.Paths.get("../../stable-src-1.1.9/assets/about/"+name)));
                zip.closeEntry();
            }
        }
        java.lang.reflect.Method addAsset=android.content.res.AssetManager.class.getDeclaredMethod("addAssetPath",String.class);
        assertTrue((Integer)addAsset.invoke(owner.getAssets(),packaged.toString())>0);
        LinearLayout content=AboutContent.view(owner);
        java.util.List<TextView> labels=LocalToolsTest.views(content,TextView.class);
        assertFalse(labels.stream().anyMatch(v->v.getText().toString().contains("1.1 本协议")));
        assertFalse(labels.stream().anyMatch(v->v.getText().toString().contains("我们自身不会主动收集")));
        for(String title:new String[]{"用户协议","数据条规"}) {
            if(title.equals("数据条规")) {ShellTheme.set(owner,true);org.robolectric.shadows.ShadowLooper.idleMainLooper(300,java.util.concurrent.TimeUnit.MILLISECONDS);}
            TextView button=labels.stream().filter(v->("阅读"+title).contentEquals(v.getContentDescription()==null?"":v.getContentDescription())).findFirst().orElse(null);
            assertNotNull("About needs a separate button for "+title,button);
            button.performClick();
            android.app.Dialog document=org.robolectric.shadows.ShadowDialog.getLatestDialog();
            assertNotNull(document);assertTrue(document.isShowing());assertNull(owner.last);
            TextView body=LocalToolsTest.views(document.getWindow().getDecorView(),TextView.class).stream().filter(v->v.getText() instanceof android.text.Spanned).findFirst().orElse(null);
            assertNotNull("Markdown must be rendered into styled text",body);
            android.text.Spanned text=(android.text.Spanned)body.getText();
            assertTrue(text.getSpans(0,text.length(),android.text.style.RelativeSizeSpan.class).length>0);
            assertTrue(text.getSpans(0,text.length(),android.text.style.StyleSpan.class).length>0);
            assertFalse(text.toString().contains("## "));assertFalse(text.toString().contains("**"));
            assertTrue(text.toString().contains(title.equals("用户协议")?"11.3 本协议标题仅为方便阅读，不影响条款解释。":"了解其数据处理规则。"));
            if(title.equals("数据条规"))assertTrue(android.graphics.Color.luminance(body.getCurrentTextColor())>.5);
            assertNotNull(UiMotionTest.described(document.getWindow().getDecorView(),"关闭页面"));
            assertEquals(Math.round(owner.getResources().getDisplayMetrics().widthPixels*.92f),document.getWindow().getAttributes().width);
            document.dismiss();assertFalse(owner.isFinishing());
        }
        owner.finish();
    }
}
