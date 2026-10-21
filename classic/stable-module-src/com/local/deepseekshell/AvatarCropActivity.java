package com.local.deepseekshell;

import android.app.Activity;
import android.content.*;
import android.graphics.*;
import android.media.ExifInterface;
import android.os.Bundle;
import android.view.*;
import android.widget.*;
import java.io.*;

/** Private crop editor. Original document is never overwritten. */
public final class AvatarCropActivity extends Activity {
    private CropView crop;private TextView status,save;private boolean disposed,saving;private Bundle restored;private File sourceFile;
    @Override public void onCreate(Bundle state){
        super.onCreate(state);restored=state;getWindow().setStatusBarColor(MarketUi.BACKGROUND);getWindow().setNavigationBarColor(MarketUi.BACKGROUND);
        LinearLayout root=MarketUi.vertical(this);root.setBackgroundColor(MarketUi.BACKGROUND);root.setPadding(dp(18),dp(8),dp(18),dp(16));
        root.setOnApplyWindowInsetsListener((v,i)->{v.setPadding(dp(18)+i.getSystemWindowInsetLeft(),dp(8)+i.getSystemWindowInsetTop(),dp(18)+i.getSystemWindowInsetRight(),dp(16)+i.getSystemWindowInsetBottom());return i;});
        LinearLayout header=new LinearLayout(this);header.setGravity(Gravity.CENTER_VERTICAL);ImageButton back=MarketUi.icon(this,"back","取消裁剪");back.setOnClickListener(v->finish());header.addView(back,new LinearLayout.LayoutParams(dp(48),dp(48)));
        header.addView(MarketUi.text(this,"裁剪头像",20,MarketUi.TEXT),new LinearLayout.LayoutParams(0,-2,1));save=MarketUi.action(this,"使用",true);save.setEnabled(false);save.setOnClickListener(v->save());header.addView(save);root.addView(header);
        status=MarketUi.text(this,"正在读取图片…",13,MarketUi.MUTED);status.setGravity(Gravity.CENTER);status.setPadding(0,dp(16),0,dp(12));root.addView(status);
        crop=new CropView(this);root.addView(crop,new LinearLayout.LayoutParams(-1,0,1));
        LinearLayout controls=new LinearLayout(this);controls.setGravity(Gravity.CENTER);addControl(controls,"缩小",()->crop.zoomBy(1/1.2f));addControl(controls,"旋转",()->crop.rotate());addControl(controls,"放大",()->crop.zoomBy(1.2f));addControl(controls,"重置",()->crop.reset());root.addView(controls,new LinearLayout.LayoutParams(-1,dp(64)));setContentView(root);UiMotion.enterPage(this,root);
        try{sourceFile=sourceFile(this,getIntent().getStringExtra("source_file"));}catch(IOException e){status.setText("没有可用的图片副本，请返回重新选择");return;}final android.net.Uri uri=android.net.Uri.fromFile(sourceFile);
        new Thread(()->{Bitmap image=null;try{image=decode(this,uri);final Bitmap loaded=image;runOnUiThread(()->{if(disposed){loaded.recycle();return;}crop.setImage(loaded);if(restored!=null)crop.restore(restored);save.setEnabled(true);status.setText("拖动调整位置，双指缩放；只保存裁剪副本");});}catch(Exception|OutOfMemoryError e){if(image!=null)image.recycle();runOnUiThread(()->{if(!disposed)status.setText("图片无法读取，请返回重新选择");});}},"shell-avatar-decode").start();
    }
    static File copySource(Context context,android.net.Uri uri)throws IOException{
        File copy=File.createTempFile("shell-avatar-source-",".img",context.getCacheDir());boolean complete=false;
        try(InputStream input=context.getContentResolver().openInputStream(uri);OutputStream output=new FileOutputStream(copy)){
            if(input==null)throw new IOException("图片无法读取");byte[] block=new byte[8192];int size=0,n;
            while((n=input.read(block))!=-1){size+=n;if(size>10*1024*1024)throw new IOException("图片超过 10 MB");output.write(block,0,n);}if(size==0)throw new IOException("图片为空");complete=true;return copy;
        }finally{if(!complete)copy.delete();}
    }
    static File sourceFile(Context context,String path)throws IOException{
        if(path==null)throw new IOException();File file=new File(path).getCanonicalFile();
        if(file.getParentFile()==null||!file.getParentFile().equals(context.getCacheDir().getCanonicalFile())||!file.getName().startsWith("shell-avatar-source-")||!file.isFile()||file.length()>10*1024*1024)throw new IOException();return file;
    }
    private int dp(int n){return MarketUi.dp(this,n);}
    private void addControl(LinearLayout parent,String name,Runnable action){TextView b=MarketUi.action(this,name,false);b.setOnClickListener(v->{if(!saving)action.run();});LinearLayout.LayoutParams p=new LinearLayout.LayoutParams(0,dp(44),1);p.setMargins(dp(3),0,dp(3),0);parent.addView(b,p);}
    private void save(){
        if(saving||crop.image==null)return;final Bitmap bitmap;try{bitmap=crop.export();}catch(Exception|OutOfMemoryError e){status.setText("裁剪失败，请缩小图片后重试");return;}
        saving=true;save.setEnabled(false);status.setText("正在保存裁剪副本…");
        new Thread(()->{File file=null;try{file=File.createTempFile("shell-avatar-crop-",".jpg",getCacheDir());try(OutputStream out=new FileOutputStream(file)){if(!bitmap.compress(Bitmap.CompressFormat.JPEG,88,out))throw new IOException();}final File result=file;runOnUiThread(()->{if(disposed){result.delete();return;}setResult(RESULT_OK,new Intent().putExtra("crop_file",result.getAbsolutePath()));finish();});}catch(Exception e){if(file!=null)file.delete();runOnUiThread(()->{if(!disposed){saving=false;save.setEnabled(true);status.setText("未能保存，请重试");}});}finally{bitmap.recycle();}},"shell-avatar-save").start();
    }
    static Bitmap decode(Context context,android.net.Uri uri)throws IOException{
        byte[] bytes;try(InputStream input=context.getContentResolver().openInputStream(uri);ByteArrayOutputStream out=new ByteArrayOutputStream()){if(input==null)throw new IOException();byte[] block=new byte[8192];int n;while((n=input.read(block))!=-1){if(out.size()+n>10*1024*1024)throw new IOException("图片超过 10 MB");out.write(block,0,n);}bytes=out.toByteArray();}
        BitmapFactory.Options opts=new BitmapFactory.Options();opts.inJustDecodeBounds=true;BitmapFactory.decodeByteArray(bytes,0,bytes.length,opts);if(opts.outWidth<1||opts.outHeight<1)throw new IOException();opts.inSampleSize=1;while(Math.max(opts.outWidth,opts.outHeight)/opts.inSampleSize>2048)opts.inSampleSize*=2;opts.inJustDecodeBounds=false;Bitmap source=BitmapFactory.decodeByteArray(bytes,0,bytes.length,opts);if(source==null)throw new IOException();
        int orientation=1;try{orientation=new ExifInterface(new ByteArrayInputStream(bytes)).getAttributeInt(ExifInterface.TAG_ORIENTATION,1);}catch(Exception ignored){}
        Matrix transform=new Matrix();switch(orientation){case 2:transform.setScale(-1,1);break;case 3:transform.setRotate(180);break;case 4:transform.setScale(1,-1);break;case 5:transform.setRotate(90);transform.postScale(-1,1);break;case 6:transform.setRotate(90);break;case 7:transform.setRotate(-90);transform.postScale(-1,1);break;case 8:transform.setRotate(-90);break;default:return source;}
        try{Bitmap rotated=Bitmap.createBitmap(source,0,0,source.getWidth(),source.getHeight(),transform,true);if(rotated!=source)source.recycle();return rotated;}catch(RuntimeException|OutOfMemoryError e){source.recycle();throw e;}
    }
    @Override protected void onSaveInstanceState(Bundle state){if(crop!=null)crop.remember(state);super.onSaveInstanceState(state);}
    @Override protected void onDestroy(){disposed=true;if(crop!=null)crop.release();if(isFinishing()&&sourceFile!=null)sourceFile.delete();super.onDestroy();}

    static final class CropView extends View {
        Bitmap image;final RectF box=new RectF();private final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG|Paint.FILTER_BITMAP_FLAG);private final ScaleGestureDetector scaling;
        private float zoom=1,centerX=.5f,centerY=.5f,lastX,lastY;private int turns;private boolean multi;
        CropView(Context context){super(context);setContentDescription("头像裁剪区域，支持拖动和双指缩放");scaling=new ScaleGestureDetector(context,new ScaleGestureDetector.SimpleOnScaleGestureListener(){@Override public boolean onScale(ScaleGestureDetector detector){float fx=image==null?.5f:(detector.getFocusX()-left())/scale()/image.getWidth(),fy=image==null?.5f:(detector.getFocusY()-top())/scale()/image.getHeight();zoom=Math.max(1,Math.min(6,zoom*detector.getScaleFactor()));if(image!=null){centerX=fx+(box.centerX()-detector.getFocusX())/scale()/image.getWidth();centerY=fy+(box.centerY()-detector.getFocusY())/scale()/image.getHeight();}clamp();invalidate();return true;}});}
        void setImage(Bitmap bitmap){release();image=bitmap;reset();}
        float scale(){return image==null||box.isEmpty()?1:Math.max(box.width()/image.getWidth(),box.height()/image.getHeight())*zoom;}
        private float left(){return box.centerX()-centerX*(image==null?1:image.getWidth())*scale();}private float top(){return box.centerY()-centerY*(image==null?1:image.getHeight())*scale();}
        private void clamp(){if(image==null||box.isEmpty())return;float halfX=box.width()/(2*scale()*image.getWidth()),halfY=box.height()/(2*scale()*image.getHeight());centerX=Math.max(halfX,Math.min(1-halfX,centerX));centerY=Math.max(halfY,Math.min(1-halfY,centerY));}
        void zoomBy(float value){zoom=Math.max(1,Math.min(6,zoom*value));clamp();invalidate();}
        void reset(){zoom=1;centerX=centerY=.5f;clamp();invalidate();}
        void rotate(){if(image==null)return;try{Matrix m=new Matrix();m.setRotate(90);Bitmap rotated=Bitmap.createBitmap(image,0,0,image.getWidth(),image.getHeight(),m,true);if(rotated!=image)image.recycle();image=rotated;turns=(turns+1)%4;reset();}catch(OutOfMemoryError ignored){}}
        void remember(Bundle state){state.putFloat("crop_zoom",zoom);state.putFloat("crop_x",centerX);state.putFloat("crop_y",centerY);state.putInt("crop_turns",turns);}
        void restore(Bundle state){int rotate=state.getInt("crop_turns",0);for(int i=0;i<rotate;i++)rotate();zoom=state.getFloat("crop_zoom",1);centerX=state.getFloat("crop_x",.5f);centerY=state.getFloat("crop_y",.5f);clamp();invalidate();}
        @Override protected void onSizeChanged(int w,int h,int ow,int oh){float size=Math.min(w,h)*.82f;box.set((w-size)/2,(h-size)/2,(w+size)/2,(h+size)/2);clamp();}
        @Override protected void onDraw(Canvas canvas){super.onDraw(canvas);canvas.drawColor(0xffe6e9ee);if(image==null)return;paint.setColor(Color.WHITE);canvas.drawRect(box,paint);canvas.drawBitmap(image,null,new RectF(left(),top(),left()+image.getWidth()*scale(),top()+image.getHeight()*scale()),paint);paint.setColor(0x990d1522);canvas.drawRect(0,0,getWidth(),box.top,paint);canvas.drawRect(0,box.bottom,getWidth(),getHeight(),paint);canvas.drawRect(0,box.top,box.left,box.bottom,paint);canvas.drawRect(box.right,box.top,getWidth(),box.bottom,paint);paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(2*getResources().getDisplayMetrics().density);paint.setColor(Color.WHITE);canvas.drawRect(box,paint);paint.setStrokeWidth(getResources().getDisplayMetrics().density);paint.setColor(0x70ffffff);for(int i=1;i<3;i++){float at=i/3f;canvas.drawLine(box.left+box.width()*at,box.top,box.left+box.width()*at,box.bottom,paint);canvas.drawLine(box.left,box.top+box.height()*at,box.right,box.top+box.height()*at,paint);}paint.setStyle(Paint.Style.FILL);}
        @Override public boolean onTouchEvent(android.view.MotionEvent event){
            if(image==null)return false;scaling.onTouchEvent(event);int action=event.getActionMasked();
            if(action==MotionEvent.ACTION_DOWN){lastX=event.getX();lastY=event.getY();multi=false;if(getParent()!=null)getParent().requestDisallowInterceptTouchEvent(true);return true;}
            if(event.getPointerCount()>1||action==MotionEvent.ACTION_POINTER_UP){multi=true;return true;}
            if(action==MotionEvent.ACTION_MOVE){if(!multi&&!scaling.isInProgress()){centerX-=(event.getX()-lastX)/scale()/image.getWidth();centerY-=(event.getY()-lastY)/scale()/image.getHeight();clamp();invalidate();}lastX=event.getX();lastY=event.getY();multi=false;return true;}
            if(action==MotionEvent.ACTION_UP||action==MotionEvent.ACTION_CANCEL){if(getParent()!=null)getParent().requestDisallowInterceptTouchEvent(false);performClick();return true;}return true;
        }
        @Override public boolean performClick(){super.performClick();return true;}
        Bitmap export(){if(image==null||box.isEmpty())throw new IllegalStateException();clamp();Bitmap out=Bitmap.createBitmap(512,512,Bitmap.Config.ARGB_8888);Canvas c=new Canvas(out);c.drawColor(Color.WHITE);float ratio=512/box.width();c.scale(ratio,ratio);c.translate(-box.left,-box.top);Paint copy=new Paint(Paint.ANTI_ALIAS_FLAG|Paint.FILTER_BITMAP_FLAG);c.drawBitmap(image,null,new RectF(left(),top(),left()+image.getWidth()*scale(),top()+image.getHeight()*scale()),copy);return out;}
        void release(){if(image!=null){image.recycle();image=null;}}
    }
}
