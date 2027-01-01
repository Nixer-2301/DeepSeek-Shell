package com.local.deepseekshell;

import android.content.Context;
import android.net.Uri;
import android.provider.OpenableColumns;
import android.util.AtomicFile;
import android.util.Base64;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.UUID;
import java.util.Map;
import java.nio.file.Files;
import java.util.HashSet;
import java.util.Set;
import org.json.JSONArray;
import org.json.JSONObject;

/** User-imported local stickers, exposed to the model only by opaque IDs. */
final class StickerLibraryStore {
    static final int MAX_ITEMS = 150;
    static final int MAX_ITEM_BYTES = 2 * 1024 * 1024;
    static final long MAX_TOTAL_BYTES = 32L * 1024 * 1024;
    private static final String[] MIME_TYPES = {"image/png", "image/jpeg", "image/webp", "image/gif"};

    private StickerLibraryStore() {}

    private static File directory(Context context) {
        return new File(context.getNoBackupFilesDir(), "stickers");
    }

    private static AtomicFile index(Context context) {
        return new AtomicFile(new File(context.getNoBackupFilesDir(), "sticker-library-v1.json"));
    }

    static boolean validId(String id) {
        return id != null && id.matches("[a-f0-9-]{36}");
    }

    static JSONArray list(Context context) throws Exception {
        JSONArray saved = readIndex(context);
        JSONArray result = new JSONArray();
        for (int i = 0; i < saved.length(); i++) {
            JSONObject item = saved.optJSONObject(i);
            if (item == null || !validId(item.optString("id"))) continue;
            File file = new File(directory(context), item.optString("id") + ".img");
            if (!file.isFile() || file.length() != item.optLong("bytes")) continue;
            result.put(new JSONObject(item.toString()));
        }
        return result;
    }

    static void validateArchiveImage(byte[] data, String mime) throws Exception {
        if (!mime.equals(detectMime(data))) throw new java.io.IOException("备份表情包内容无效");
        validateDimensions(data, mime);
    }

    private static JSONArray additions(JSONArray current, JSONArray incoming, Map<String, File> files) throws Exception {
        Set<String> ids = new HashSet<>();
        long total = 0;
        for (int i = 0; i < current.length(); i++) {
            JSONObject item = current.getJSONObject(i);
            String id = item.optString("id");
            if (validId(id)) ids.add(id);
            total += item.optLong("bytes");
        }
        if (current.length() > MAX_ITEMS) throw new java.io.IOException("本地表情包清单已超过数量上限");
        JSONArray accepted = new JSONArray();
        for (int i = 0; i < incoming.length(); i++) {
            JSONObject item = incoming.getJSONObject(i);
            String id = item.getString("id");
            if (!validId(id)) throw new java.io.IOException("备份表情包编号无效");
            if (ids.contains(id)) continue;
            File source = files.get(id);
            if (source == null || !source.isFile()) throw new java.io.IOException("备份表情包文件缺失");
            long bytes = source.length();
            String mime = item.optString("mime");
            if (bytes == 0 || bytes > MAX_ITEM_BYTES || bytes != item.optLong("bytes")) throw new java.io.IOException("备份表情包内容无效");
            total += bytes;
            if (total > MAX_TOTAL_BYTES) throw new java.io.IOException("导入后本地表情包总容量超过上限");
            String name = item.optString("name", "表情包").replaceAll("[\\r\\n\\\\/:*?\"<>|]", "_").trim();
            if (name.isEmpty()) name = "表情包";
            if (name.length() > 80) name = name.substring(0, 80);
            if (current.length() + accepted.length() >= MAX_ITEMS) throw new java.io.IOException("导入后本地表情包数量超过上限");
            accepted.put(new JSONObject().put("id", id).put("name", name).put("mime", mime).put("bytes", bytes));
            ids.add(id);
        }
        return accepted;
    }

    static void checkImport(Context context, JSONArray incoming, Map<String, File> files) throws Exception {
        if (incoming != null && incoming.length() > 0) additions(readIndex(context), incoming, files);
    }

    // Recheck the current index at write time. Stream the already validated images one at a time.
    static int importArchive(Context context, JSONArray incoming, Map<String, File> files) throws Exception {
        if (incoming == null || incoming.length() == 0) return 0;
        JSONArray next = readIndex(context);
        JSONArray accepted = additions(next, incoming, files);
        if (accepted.length() == 0) return 0;
        File directory = directory(context);
        if (!directory.isDirectory() && !directory.mkdirs()) throw new java.io.IOException("无法创建本地表情包目录");
        ArrayList<File> written = new ArrayList<>();
        try {
            for (int i = 0; i < accepted.length(); i++) {
                String id = accepted.getJSONObject(i).getString("id");
                File temporary = File.createTempFile("restore-", ".part", directory);
                File destination = new File(directory, id + ".img");
                try {
                    try (FileOutputStream output = new FileOutputStream(temporary)) {
                        Files.copy(files.get(id).toPath(), output);
                        output.getFD().sync();
                    }
                    Files.move(temporary.toPath(), destination.toPath());
                } finally {
                    temporary.delete();
                }
                written.add(destination);
                next.put(accepted.getJSONObject(i));
            }
            writeIndex(context, next);
            return accepted.length();
        } catch (Exception error) {
            for (File file : written) file.delete();
            throw error;
        }
    }

    static JSONObject item(Context context, String id) throws Exception {
        if (!validId(id)) throw new IllegalArgumentException("表情包编号无效");
        JSONArray items = list(context);
        for (int i = 0; i < items.length(); i++) {
            JSONObject item = items.getJSONObject(i);
            if (id.equals(item.optString("id"))) return item;
        }
        throw new IllegalArgumentException("找不到这张表情包，请检查本地表情包库");
    }

    static JSONObject add(Context context, Uri uri) throws Exception {
        JSONArray items = list(context);
        if (items.length() >= MAX_ITEMS) throw new IllegalStateException("表情包库最多保存 " + MAX_ITEMS + " 张图片");
        long total = 0;
        for (int i = 0; i < items.length(); i++) total += items.getJSONObject(i).optLong("bytes");

        byte[] bytes;
        try (InputStream input = context.getContentResolver().openInputStream(uri);
             ByteArrayOutputStream output = new ByteArrayOutputStream()) {
            if (input == null) throw new java.io.IOException("无法读取所选图片");
            byte[] buffer = new byte[16384];
            int count;
            while ((count = input.read(buffer)) != -1) {
                if (output.size() + count > MAX_ITEM_BYTES) throw new java.io.IOException("单张表情包不能超过 2 MiB");
                output.write(buffer, 0, count);
            }
            bytes = output.toByteArray();
        }
        String mime = detectMime(bytes);
        if (mime == null) throw new IllegalArgumentException("仅支持 PNG、JPEG、WebP 或 GIF 图片");
        validateDimensions(bytes,mime);
        if (total + bytes.length > MAX_TOTAL_BYTES) throw new IllegalStateException("表情包库总容量不能超过 32 MiB");

        if (!directory(context).isDirectory() && !directory(context).mkdirs()) throw new java.io.IOException("无法创建本地表情包目录");
        String id = UUID.randomUUID().toString();
        File destination = new File(directory(context), id + ".img");
        File temporary = new File(directory(context), id + ".part");
        try {
            try (FileOutputStream output = new FileOutputStream(temporary)) {
                output.write(bytes);
                output.getFD().sync();
            }
            if (!temporary.renameTo(destination)) throw new java.io.IOException("无法保存表情包文件");
            JSONObject record = new JSONObject().put("id", id).put("name", displayName(context, uri)).put("mime", mime).put("bytes", bytes.length);
            items.put(record);
            writeIndex(context, items);
            return record;
        } catch (Exception error) {
            temporary.delete();
            destination.delete();
            throw error;
        }
    }

    static JSONObject image(Context context, String id) throws Exception {
        JSONObject item = item(context, id);
        File file = new File(directory(context), id + ".img");
        byte[] bytes = new byte[(int) file.length()];
        try (FileInputStream input = new FileInputStream(file)) {
            int offset = 0;
            while (offset < bytes.length) {
                int count = input.read(bytes, offset, bytes.length - offset);
                if (count < 0) throw new java.io.IOException("表情包文件读取不完整");
                offset += count;
            }
        }
        return new JSONObject().put("ok", true).put("id", id).put("name", item.optString("name"))
                .put("mime", item.optString("mime")).put("base64", Base64.encodeToString(bytes, Base64.NO_WRAP));
    }

    static void delete(Context context, String id) throws Exception {
        item(context, id);
        JSONArray items = readIndex(context);
        JSONArray kept = new JSONArray();
        for (int i = 0; i < items.length(); i++) {
            JSONObject value = items.getJSONObject(i);
            if (!id.equals(value.optString("id"))) kept.put(value);
        }
        writeIndex(context, kept);
        File file = new File(directory(context), id + ".img");
        if (file.exists() && !file.delete()) throw new java.io.IOException("表情包记录已移除，但本地文件未能删除");
    }

    static String prompt(Context context) {
        try {
            JSONArray items = list(context);
            if (items.length() == 0) return "\n表情包库为空；不得假装发送表情包。\n";
            StringBuilder out = new StringBuilder("\n本机表情包库（仅可调用 send_sticker，按 ID 选择；不能上传、复制或猜测不存在的编号）：\n");
            for (int i = 0; i < items.length(); i++) {
                JSONObject item = items.getJSONObject(i);
                out.append("- id=").append(item.optString("id")).append("；名称=")
                        .append(item.optString("name")).append('\n');
            }
            return out.toString();
        } catch (Exception ignored) {
            return "\n表情包库暂不可用；不得假装发送表情包。\n";
        }
    }

    private static JSONArray readIndex(Context context) throws Exception {
        try (InputStream input = index(context).openRead(); ByteArrayOutputStream output = new ByteArrayOutputStream()) {
            byte[] buffer = new byte[4096];
            int count;
            while ((count = input.read(buffer)) != -1) {
                if (output.size() + count > 256 * 1024) throw new java.io.IOException("表情包清单过大");
                output.write(buffer, 0, count);
            }
            return new JSONArray(new String(output.toByteArray(), StandardCharsets.UTF_8));
        } catch (java.io.FileNotFoundException missing) {
            return new JSONArray();
        }
    }

    private static void writeIndex(Context context, JSONArray items) throws Exception {
        AtomicFile file = index(context);
        FileOutputStream output = null;
        try {
            output = file.startWrite();
            output.write(items.toString().getBytes(StandardCharsets.UTF_8));
            file.finishWrite(output);
        } catch (Exception error) {
            if (output != null) file.failWrite(output);
            throw error;
        }
    }

    private static String displayName(Context context, Uri uri) {
        String name = "表情包";
        try (android.database.Cursor cursor = context.getContentResolver().query(uri, new String[]{OpenableColumns.DISPLAY_NAME}, null, null, null)) {
            if (cursor != null && cursor.moveToFirst()) {
                int column = cursor.getColumnIndex(OpenableColumns.DISPLAY_NAME);
                if (column >= 0) name = cursor.getString(column);
            }
        } catch (RuntimeException ignored) {}
        if (name == null) name = "表情包";
        name = name.replaceAll("[\\r\\n\\\\/:*?\"<>|]", "_").trim();
        return name.isEmpty() ? "表情包" : name.substring(0, Math.min(80, name.length()));
    }

    static String detectMime(byte[] bytes) {
        if (bytes == null) return null;
        if (bytes.length >= 8 && (bytes[0] & 255) == 0x89 && bytes[1] == 'P' && bytes[2] == 'N' && bytes[3] == 'G') return MIME_TYPES[0];
        if (bytes.length >= 3 && (bytes[0] & 255) == 0xff && (bytes[1] & 255) == 0xd8 && (bytes[2] & 255) == 0xff) return MIME_TYPES[1];
        if (bytes.length >= 12 && bytes[0] == 'R' && bytes[1] == 'I' && bytes[2] == 'F' && bytes[3] == 'F' && bytes[8] == 'W' && bytes[9] == 'E' && bytes[10] == 'B' && bytes[11] == 'P') return MIME_TYPES[2];
        if (bytes.length >= 6 && bytes[0] == 'G' && bytes[1] == 'I' && bytes[2] == 'F' && bytes[3] == '8' && (bytes[4] == '7' || bytes[4] == '9') && bytes[5] == 'a') return MIME_TYPES[3];
        return null;
    }

    private static void validateDimensions(byte[] bytes,String mime) throws Exception {
        int width,height;
        if("image/gif".equals(mime)){
            android.graphics.Movie movie=android.graphics.Movie.decodeByteArray(bytes,0,bytes.length);
            if(movie==null)throw new IllegalArgumentException("GIF 文件无法解析");
            width=movie.width();height=movie.height();
        }else{
            android.graphics.BitmapFactory.Options options=new android.graphics.BitmapFactory.Options();options.inJustDecodeBounds=true;
            android.graphics.BitmapFactory.decodeByteArray(bytes,0,bytes.length,options);width=options.outWidth;height=options.outHeight;
        }
        if(width<=0||height<=0||width>4096||height>4096||(long)width*height>16_000_000L)throw new IllegalArgumentException("图片尺寸无效或超过 16 MP");
    }
}
