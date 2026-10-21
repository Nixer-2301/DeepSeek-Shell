package com.local.deepseekshell;
import android.app.*;import android.content.*;import android.graphics.*;import android.os.Bundle;import android.view.*;
import org.junit.Test;import org.junit.runner.RunWith;import org.robolectric.*;import org.robolectric.annotation.*;
import static org.junit.Assert.*;
@RunWith(RobolectricTestRunner.class) @Config(manifest=Config.NONE,sdk=28)
@GraphicsMode(GraphicsMode.Mode.NATIVE)
public class AvatarCropTest {
 @Test public void squareExportPreservesSolidPixelsAndNeverLeaksGridAlpha(){
  Activity a=Robolectric.buildActivity(Activity.class).setup().get();AvatarCropActivity.CropView view=new AvatarCropActivity.CropView(a);view.layout(0,0,360,600);Bitmap b=Bitmap.createBitmap(1024,512,Bitmap.Config.ARGB_8888);b.eraseColor(Color.RED);view.setImage(b);
  Bitmap screen=Bitmap.createBitmap(360,600,Bitmap.Config.ARGB_8888);view.draw(new Canvas(screen));Bitmap out=view.export();assertEquals(512,out.getWidth());assertEquals(512,out.getHeight());assertEquals(Color.RED,out.getPixel(256,256));assertEquals(Color.RED,out.getPixel(0,0));screen.recycle();out.recycle();view.release();a.finish();
 }
 @Test public void dragZoomClampRotationAndRecreationKeepValidCrop(){
  Activity a=Robolectric.buildActivity(Activity.class).setup().get();AvatarCropActivity.CropView view=new AvatarCropActivity.CropView(a);view.layout(0,0,360,600);Bitmap b=Bitmap.createBitmap(1000,200,Bitmap.Config.ARGB_8888);new Canvas(b).drawColor(Color.BLUE);view.setImage(b);
  view.zoomBy(100);view.onTouchEvent(MotionEvent.obtain(0,0,MotionEvent.ACTION_DOWN,100,200,0));view.onTouchEvent(MotionEvent.obtain(0,1,MotionEvent.ACTION_MOVE,9000,-8000,0));view.onTouchEvent(MotionEvent.obtain(0,2,MotionEvent.ACTION_UP,9000,-8000,0));Bitmap out=view.export();assertEquals(Color.BLUE,out.getPixel(0,0));assertEquals(Color.BLUE,out.getPixel(511,511));out.recycle();view.rotate();assertEquals(200,view.image.getWidth());assertEquals(1000,view.image.getHeight());view.zoomBy(1.5f);Bundle saved=new Bundle();view.remember(saved);
  AvatarCropActivity.CropView next=new AvatarCropActivity.CropView(a);next.layout(0,0,600,360);Bitmap original=Bitmap.createBitmap(1000,200,Bitmap.Config.ARGB_8888);original.eraseColor(Color.BLUE);next.setImage(original);next.restore(saved);assertEquals(200,next.image.getWidth());Bundle restored=new Bundle();next.remember(restored);assertEquals(saved.getFloat("crop_zoom"),restored.getFloat("crop_zoom"),.001f);out=next.export();assertEquals(Color.BLUE,out.getPixel(511,511));out.recycle();view.release();next.release();a.finish();
 }
 @Test public void transparentPixelsFlattenToWhiteAndCancelDoesNotMutateAvatar()throws Exception{
  Activity a=Robolectric.buildActivity(Activity.class).setup().get();AvatarCropActivity.CropView view=new AvatarCropActivity.CropView(a);view.layout(0,0,360,600);view.setImage(Bitmap.createBitmap(32,64,Bitmap.Config.ARGB_8888));Bitmap out=view.export();assertEquals(Color.WHITE,out.getPixel(256,256));out.recycle();view.release();
  InformationStore.prefs(a).edit().putString("user_avatar","keep fixture").commit();InformationSettingsActivity info=Robolectric.buildActivity(InformationSettingsActivity.class).setup().get();java.lang.reflect.Field role=InformationSettingsActivity.class.getDeclaredField("avatarRole");role.setAccessible(true);role.set(info,"user");info.onActivityResult(742,Activity.RESULT_CANCELED,null);assertEquals("keep fixture",InformationStore.value(a,"user_avatar",""));assertNull(role.get(info));info.finish();a.finish();
 }
 @Test public void fileSelectionCopiesBeforeCropWithoutRegrantingDocumentUri()throws Exception{
  InformationSettingsActivity info=Robolectric.buildActivity(InformationSettingsActivity.class).setup().get();java.lang.reflect.Field role=InformationSettingsActivity.class.getDeclaredField("avatarRole");role.setAccessible(true);role.set(info,"assistant");String before=InformationStore.value(info,"assistant_avatar","");
  android.net.Uri uri=android.net.Uri.parse("content://fixture/image");byte[] bytes={1,2,3,4};((org.robolectric.shadows.ShadowContentResolver)org.robolectric.shadow.api.Shadow.extract(info.getContentResolver())).registerInputStream(uri,new java.io.ByteArrayInputStream(bytes));
  info.onActivityResult(741,Activity.RESULT_OK,new Intent().setData(uri));org.robolectric.shadows.ShadowActivity shadow=org.robolectric.shadow.api.Shadow.extract(info);Intent next=null;for(int i=0;i<100&&next==null;i++){Thread.sleep(10);org.robolectric.shadows.ShadowLooper.idleMainLooper();next=shadow.getNextStartedActivity();}
  assertNotNull(next);assertEquals(AvatarCropActivity.class.getName(),next.getComponent().getClassName());assertNull(next.getData());assertEquals(0,next.getFlags()&Intent.FLAG_GRANT_READ_URI_PERMISSION);java.io.File copy=AvatarCropActivity.sourceFile(info,next.getStringExtra("source_file"));assertArrayEquals(bytes,java.nio.file.Files.readAllBytes(copy.toPath()));assertEquals(before,InformationStore.value(info,"assistant_avatar",""));copy.delete();info.finish();
 }
 @Test public void sourceCopyRejectsOversizedOrForeignFilesAndNeverChangesOriginal()throws Exception{
  Activity a=Robolectric.buildActivity(Activity.class).setup().get();java.io.File original=java.io.File.createTempFile("original-image-",".png",a.getCacheDir());byte[] bytes={4,3,2,1};java.nio.file.Files.write(original.toPath(),bytes);java.io.File copy=AvatarCropActivity.copySource(a,android.net.Uri.fromFile(original));assertArrayEquals(bytes,java.nio.file.Files.readAllBytes(copy.toPath()));assertArrayEquals(bytes,java.nio.file.Files.readAllBytes(original.toPath()));
  try{AvatarCropActivity.sourceFile(a,original.getAbsolutePath());fail("foreign filename accepted");}catch(java.io.IOException expected){}
  int before=a.getCacheDir().listFiles((d,n)->n.startsWith("shell-avatar-source-")).length;android.net.Uri uri=android.net.Uri.parse("content://fixture/oversized");((org.robolectric.shadows.ShadowContentResolver)org.robolectric.shadow.api.Shadow.extract(a.getContentResolver())).registerInputStream(uri,new java.io.ByteArrayInputStream(new byte[10*1024*1024+1]));try{AvatarCropActivity.copySource(a,uri);fail("oversized image accepted");}catch(java.io.IOException expected){}
  assertEquals(before,a.getCacheDir().listFiles((d,n)->n.startsWith("shell-avatar-source-")).length);copy.delete();original.delete();a.finish();
 }
}
