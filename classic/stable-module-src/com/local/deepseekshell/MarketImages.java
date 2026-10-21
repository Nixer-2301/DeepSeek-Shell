package com.local.deepseekshell;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Handler;
import android.util.LruCache;
import android.widget.ImageView;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/** Small, bounded cover thumbnails. No cookies or auth headers are sent to media requests. */
final class MarketImages {
  private final ExecutorService worker = Executors.newFixedThreadPool(2);
  private final Handler main = new Handler();
  private volatile boolean closed;
  private final LruCache<String, Bitmap> cache =
      new LruCache<String, Bitmap>(4 * 1024 * 1024) {
        @Override
        protected int sizeOf(String key, Bitmap value) {
          return value.getByteCount();
        }
      };

  void load(ImageView target, String url) {
    try {
      URL uri = new URL(url);
      if (!"https".equals(uri.getProtocol())
          || !"shell.nixer.top".equalsIgnoreCase(uri.getHost())
          || uri.getUserInfo() != null) return;
    } catch (Exception ignored) {
      return;
    }
    Bitmap saved = cache.get(url);
    if (saved != null) {
      target.setImageBitmap(saved);
      return;
    }
    worker.execute(
        () -> {
          HttpURLConnection connection = null;
          try {
            connection = (HttpURLConnection) new URL(url).openConnection();
            connection.setInstanceFollowRedirects(false);
            connection.setConnectTimeout(10000);
            connection.setReadTimeout(12000);
            if (connection.getResponseCode() != 200) return;
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            try (InputStream in = connection.getInputStream()) {
              byte[] buffer = new byte[8192];
              int n;
              while ((n = in.read(buffer)) != -1) {
                if (closed || out.size() + n > 2 * 1024 * 1024) return;
                out.write(buffer, 0, n);
              }
            }
            byte[] bytes = out.toByteArray();
            BitmapFactory.Options bounds = new BitmapFactory.Options();
            bounds.inJustDecodeBounds = true;
            BitmapFactory.decodeByteArray(bytes, 0, bytes.length, bounds);
            if (bounds.outWidth <= 0 || bounds.outHeight <= 0) return;
            BitmapFactory.Options options = new BitmapFactory.Options();
            options.inSampleSize = 1;
            while (Math.max(bounds.outWidth, bounds.outHeight) / options.inSampleSize > 256)
              options.inSampleSize *= 2;
            Bitmap bitmap = BitmapFactory.decodeByteArray(bytes, 0, bytes.length, options);
            if (bitmap == null || closed) return;
            cache.put(url, bitmap);
            main.post(
                () -> {
                  if (!closed && target.isAttachedToWindow()) target.setImageBitmap(bitmap);
                });
          } catch (Exception ignored) {
            /* Keep the initial-avatar fallback. */
          } finally {
            if (connection != null) connection.disconnect();
          }
        });
  }

  void close() {
    closed = true;
    worker.shutdownNow();
    main.removeCallbacksAndMessages(null);
    cache.evictAll();
  }
}
