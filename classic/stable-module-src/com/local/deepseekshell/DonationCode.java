package com.local.deepseekshell;

import android.Manifest;
import android.app.Activity;
import android.content.ContentValues;
import android.content.Context;
import android.content.pm.PackageManager;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.media.MediaScannerConnection;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.provider.MediaStore;
import android.view.Gravity;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;

/** Original scan pixels, small About preview and an explicit gallery save action. */
final class DonationCode {
    static final String ASSET="about/nixer-donation.png";
    private DonationCode() {}

    static void append(Activity activity,LinearLayout parent) {
        LinearLayout section=MarketUi.vertical(activity);
        section.setGravity(Gravity.CENTER_HORIZONTAL);
        LinearLayout heading=new LinearLayout(activity);heading.setGravity(Gravity.CENTER_VERTICAL);
        TextView label=MarketUi.text(activity,"赞赏 Nixer",13,MarketUi.MUTED);
        heading.addView(label,new LinearLayout.LayoutParams(-2,-2));
        ImageButton download=MarketUi.icon(activity,"download","保存赞赏码到相册");
        MarketUi.clickable(download,Color.TRANSPARENT,24);
        heading.addView(download,new LinearLayout.LayoutParams(MarketUi.dp(activity,48),MarketUi.dp(activity,48)));
        section.addView(heading);
        ImageView code=new ImageView(activity);code.setContentDescription("Nixer 微信赞赏码");
        code.setScaleType(ImageView.ScaleType.FIT_CENTER);
        try(InputStream input=activity.getAssets().open(ASSET)){code.setImageBitmap(BitmapFactory.decodeStream(input));}
        catch(Exception unavailable){code.setContentDescription("赞赏码暂不可用");download.setEnabled(false);}
        section.addView(code,new LinearLayout.LayoutParams(MarketUi.dp(activity,168),MarketUi.dp(activity,168)));
        parent.addView(section,MarketUi.spaced(activity,-2,20));
        download.setOnClickListener(v->{
            if(Build.VERSION.SDK_INT<29&&activity.checkSelfPermission(Manifest.permission.WRITE_EXTERNAL_STORAGE)!=PackageManager.PERMISSION_GRANTED){
                activity.requestPermissions(new String[]{Manifest.permission.WRITE_EXTERNAL_STORAGE},15001);
                Toast.makeText(activity,"允许保存图片后，再点下载即可保存赞赏码",Toast.LENGTH_LONG).show();return;
            }
            download.setEnabled(false);
            new Thread(()->{
                String message;
                try{save(activity.getApplicationContext());message="赞赏码已保存到相册 · Pictures/Shell";}
                catch(Exception error){message="赞赏码保存失败，请检查相册权限或存储空间";}
                final String notice=message;
                activity.runOnUiThread(()->{download.setEnabled(true);if(!activity.isFinishing()&&!activity.isDestroyed())Toast.makeText(activity,notice,Toast.LENGTH_LONG).show();});
            },"shell-donation-save").start();
        });
    }

    static void save(Context context) throws Exception {
        String name="Nixer-赞赏码-"+System.currentTimeMillis()+".png";
        if(Build.VERSION.SDK_INT>=29){
            ContentValues values=new ContentValues();values.put(MediaStore.Images.Media.DISPLAY_NAME,name);
            values.put(MediaStore.Images.Media.MIME_TYPE,"image/png");values.put(MediaStore.Images.Media.RELATIVE_PATH,Environment.DIRECTORY_PICTURES+"/Shell");
            values.put(MediaStore.Images.Media.IS_PENDING,1);
            Uri uri=context.getContentResolver().insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI,values);
            if(uri==null)throw new IllegalStateException("无法创建相册图片");
            try{
                try(InputStream input=context.getAssets().open(ASSET);OutputStream output=context.getContentResolver().openOutputStream(uri)){
                    if(output==null)throw new IllegalStateException("无法写入相册图片");copy(input,output);
                }
                ContentValues ready=new ContentValues();ready.put(MediaStore.Images.Media.IS_PENDING,0);
                if(context.getContentResolver().update(uri,ready,null,null)<=0)throw new IllegalStateException("图片尚未完成保存");
            }catch(Exception error){context.getContentResolver().delete(uri,null,null);throw error;}
        }else{
            File directory=new File(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_PICTURES),"Shell");
            if(!directory.isDirectory()&&!directory.mkdirs())throw new IllegalStateException("无法创建图片目录");
            File target=new File(directory,name);
            try(InputStream input=context.getAssets().open(ASSET);OutputStream output=new FileOutputStream(target)){copy(input,output);}
            catch(Exception error){target.delete();throw error;}
            MediaScannerConnection.scanFile(context,new String[]{target.getAbsolutePath()},new String[]{"image/png"},null);
        }
    }

    private static void copy(InputStream input,OutputStream output) throws Exception {
        byte[] bytes=new byte[8192];int size;while((size=input.read(bytes))!=-1)output.write(bytes,0,size);
    }
}
