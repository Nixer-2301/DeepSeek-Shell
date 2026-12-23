package com.local.deepseekshell;
import android.app.Activity;
import android.content.*;
import android.os.Looper;
import android.provider.Settings;
import org.json.JSONObject;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.RuntimeEnvironment;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.Implements;
import org.robolectric.annotation.Implementation;
import org.robolectric.shadow.api.Shadow;
import org.robolectric.shadows.ShadowActivity;
import org.robolectric.shadows.ShadowEnvironment;
import org.robolectric.shadows.ShadowLooper;
import java.time.Duration;
import static org.junit.Assert.*;
import static com.local.deepseekshell.MarketLayoutTest.trace;

@RunWith(RobolectricTestRunner.class) @Config(manifest=Config.NONE,sdk=30,shadows=MigrationPermissionTest.StorageAccess.class)
public class MigrationPermissionTest {
 @org.junit.Before public void assets() throws Exception {android.content.Context c=RuntimeEnvironment.getApplication();PersonaPresetMigrationTest.assets(c);c.getSharedPreferences("shell_legacy_zip_restore_v1",0).edit().clear().commit();c.getSharedPreferences("shell_memories_v1",0).edit().clear().commit();StorageAccess.manager=true;}
 @Implements(value=android.os.Environment.class,minSdk=30)
 public static class StorageAccess extends ShadowEnvironment {
   static boolean manager;
   @Implementation protected static boolean isExternalStorageManager(){return manager;}
 }
 static ShadowActivity shadowOf(Activity activity){return Shadow.extract(activity);}
 public static class FixtureActivity extends Activity {
   final BackupMigrationTest.Vault vault=new BackupMigrationTest.Vault();
   final String dataScope=BackupMigrationTest.CURRENT;
   // LegacyBackupMigration reads MainActivity.api when reloading after a grant.
   final boolean api=true;
   JSONObject config=new JSONObject();int reloads;boolean reloadedApi;
   public void k4(boolean force){reloads++;reloadedApi=force;}
 }
 @Test public void permissionIsRequestedOnceAndGrantRebuildsTheDocument() throws Exception {
   FixtureActivity a=Robolectric.buildActivity(FixtureActivity.class).create().start().resume().get();
   StorageAccess.manager=false;
   LegacyBackupMigration.onResume(a);ShadowLooper.shadowMainLooper().idleFor(Duration.ofMillis(501));
   Intent request=shadowOf(a).getNextStartedActivity();assertNotNull(request);
   assertEquals(Settings.ACTION_MANAGE_APP_ALL_FILES_ACCESS_PERMISSION,request.getAction());
   assertEquals("package:"+a.getPackageName(),request.getData().toString());
   LegacyBackupMigration.onResume(a);ShadowLooper.shadowMainLooper().idleFor(Duration.ofMillis(501));
   assertNull("denial must not reopen settings repeatedly",shadowOf(a).getNextStartedActivity());
   StorageAccess.manager=true;
   LegacyBackupMigration.onResume(a);ShadowLooper.shadowMainLooper().idleFor(Duration.ofMillis(501));
   assertEquals(1,a.reloads);assertTrue(a.reloadedApi);
   LegacyBackupMigration.onResume(a);ShadowLooper.shadowMainLooper().idleFor(Duration.ofMillis(501));
   assertEquals(1,a.reloads);
   trace("H4","post-fix-all-files-permission","\"runId\":\"post-fix\",\"systemSettingsPage\":true,\"askedOnce\":true,\"grantRebuildsOnce\":true");
 }
 @Test public void existingMeaningfulDataDoesNotForcePermission() throws Exception {
   FixtureActivity a=Robolectric.buildActivity(FixtureActivity.class).create().start().resume().get();
   a.vault.f("api-sessions-"+a.dataScope,"{\"schema\":1,\"sessions\":{\"keep\":{\"messages\":[{}]}}}");
   StorageAccess.manager=false;
   LegacyBackupMigration.onResume(a);ShadowLooper.shadowMainLooper().idleFor(Duration.ofMillis(501));
   assertNull(shadowOf(a).getNextStartedActivity());
 }
}
