package com.local.deepseekshell;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Environment;
import android.util.AtomicFile;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.security.KeyStore;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Date;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import java.util.zip.CRC32;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;
import javax.crypto.Cipher;
import javax.crypto.SecretKey;
import javax.crypto.spec.GCMParameterSpec;
import org.json.JSONArray;
import org.json.JSONObject;

/** Creates the ZIP format already consumed by LegacyBackupMigration. */
public final class MigrationArchiveWriter {
    private static final String KEY_ALIAS = "deepseek-shell-v1";
    private static final long MAX_ENTRY = 64L * 1024 * 1024;
    private static final long MAX_TOTAL = 128L * 1024 * 1024;
    private MigrationArchiveWriter() {}

    enum Step {
        FILES("读取本机文件", "个文件"), CHATS("整理 API 对话", "个对话"),
        EXTRAS("收集设置与本地资料", "项"), ZIP("打包 ZIP", ""), VERIFY("校验并保存", "");

        final String title, unit;
        Step(String title, String unit) { this.title = title; this.unit = unit; }
    }

    // Counts belong to the current step only. A zero total means there is no
    // measurable denominator yet (e.g. scanning, serializing or syncing).
    interface Progress {
        void update(Step step, String detail, long done, long total);
    }
    private static final Progress SILENT = (step, detail, done, total) -> {};

    static final class StickerArchive {
        final JSONArray items = new JSONArray();
        final LinkedHashMap<String, byte[]> images = new LinkedHashMap<>();
    }

    public static File exportToDocuments(Context context) throws Exception {
        return exportToDocuments(context, SILENT);
    }

    static File exportToDocuments(Context context, Progress progress) throws Exception {
        Map<String, byte[]> records = readVault(context, progress);
        progress.update(Step.EXTRAS, "正在读取技能", 0, 5);
        JSONArray skills = readSkills(context);
        progress.update(Step.EXTRAS, "正在读取记忆", 1, 5);
        JSONArray memories = readMemories(context);
        progress.update(Step.EXTRAS, "正在读取应用设置", 2, 5);
        JSONObject preferences = readPreferences(context);
        progress.update(Step.EXTRAS, "正在读取 API 续聊", 3, 5);
        JSONObject continuations = readContinuations(context);
        progress.update(Step.EXTRAS, "正在读取本地表情包", 4, 5);
        StickerArchive stickers = readStickers(context, progress);
        progress.update(Step.EXTRAS, "正在准备备份目录", 5, 5);
        File documents = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOCUMENTS);
        if ((!documents.isDirectory() && !documents.mkdirs()) || !documents.isDirectory())
            throw new IOException("无法创建 Documents 目录");
        String stamp = new SimpleDateFormat("yyyyMMdd-HHmmss", Locale.US).format(new Date());
        String base = "DeepSeek-Shell-Free-Migration-" + stamp;
        File target = new File(documents, base + ".zip");
        for (int suffix = 1; target.exists(); suffix++) target = new File(documents, base + "-" + suffix + ".zip");
        File temporary = File.createTempFile("shell-migration-", ".tmp", documents);
        boolean moved = false;
        try {
            long bytes = writeArchive(temporary, records, skills, memories, preferences, continuations, stickers, progress);
            verifyArchive(temporary, records.size(), stickers.images.keySet(), bytes, progress);
            progress.update(Step.VERIFY, "正在保存至 Documents", 0, 0);
            if (!temporary.renameTo(target)) throw new IOException("无法将 ZIP 保存到 Documents");
            moved = true;
            return target;
        } finally {
            if (!moved) temporary.delete();
        }
    }

    private static Map<String, byte[]> readVault(Context context, Progress progress) throws Exception {
        progress.update(Step.FILES, "正在扫描本机文件", 0, 0);
        File directory = new File(context.getNoBackupFilesDir(), "vault");
        File[] files = directory.listFiles(file -> file.isFile() && (recordKey(file.getName()) || pageKey(file.getName())));
        LinkedHashMap<String, byte[]> decrypted = new LinkedHashMap<>(), records = new LinkedHashMap<>();
        if (files == null) {
            if (directory.exists()) throw new IOException("无法读取本机数据目录");
            files = new File[0];
        }
        Arrays.sort(files, (a, b) -> a.getName().compareTo(b.getName()));
        progress.update(Step.FILES, "正在读取本机记录", 0, files.length);
        // The alias is constant for this export. Each record still uses its own cipher and IV.
        SecretKey secret = files.length == 0 ? null : loadVaultKey();
        for (int i = 0; i < files.length; i++) {
            File file = files[i];
            String key = file.getName();
            String detail = key.startsWith("chat-page-") ? "正在读取聊天分页"
                    : key.startsWith("attachment") ? "正在读取附件" : "正在读取本机记录";
            progress.update(Step.FILES, detail, i, files.length);
            decrypted.put(key, decrypt(secret, key, file));
        }
        progress.update(Step.FILES, "本机文件已读取", files.length, files.length);
        progress.update(Step.CHATS, "正在整理对话索引", 0, 0);
        int group = 0;
        for (Map.Entry<String, byte[]> entry : decrypted.entrySet()) {
            String key = entry.getKey();
            if (pageKey(key)) continue;
            byte[] value = entry.getValue();
            if (key.startsWith("config-")) value = sanitizeConfig(value);
            else if (key.startsWith("api-sessions-")) value = materializeApiSessions(value, decrypted, progress, ++group);
            records.put(key, value);
        }
        return records;
    }

    static byte[] materializeApiSessions(byte[] value, Map<String, byte[]> pages) throws Exception {
        return materializeApiSessions(value, pages, SILENT, 1);
    }

    static byte[] materializeApiSessions(byte[] value, Map<String, byte[]> pages, Progress progress, int group) throws Exception {
        String label = group == 1 ? "正在整理 API 对话" : "正在整理第 " + group + " 组对话";
        progress.update(Step.CHATS, label, 0, 0);
        JSONObject root = new JSONObject(new String(value, StandardCharsets.UTF_8));
        if (root.optInt("schema") != 2) return value;
        JSONObject data = root.getJSONObject("data"), sessions = data.getJSONObject("sessions");
        JSONObject entries = root.getJSONObject("entries");
        if (sessions.length() != entries.length()) throw new IOException("API 会话分页索引不完整");
        int completed = 0;
        progress.update(Step.CHATS, label, 0, sessions.length());
        for (Iterator<String> ids = sessions.keys(); ids.hasNext();) {
            String id = ids.next();
            JSONObject session = sessions.getJSONObject(id), entry = entries.getJSONObject(id);
            int count = entry.getInt("count");
            JSONArray names = entry.getJSONArray("keys"), messages = new JSONArray();
            if (count < 0 || count > 1000000 || names.length() != (count == 0 ? 0 : 1 + (count - 1) / 128))
                throw new IOException("API 会话分页数量无效");
            for (int i = 0; i < names.length(); i++) {
                String page = names.getString(i);
                byte[] content = pages.get(page);
                if (!pageKey(page) || content == null) throw new IOException("API 会话分页缺失");
                JSONArray rows = new JSONArray(new String(content, StandardCharsets.UTF_8));
                if (rows.length() > 128) throw new IOException("API 会话分页超过上限");
                for (int row = 0; row < rows.length(); row++) messages.put(rows.get(row));
                if (names.length() > 1)
                    progress.update(Step.CHATS, "第 " + (completed + 1) + " 个对话 · 已合并 " + (i + 1)
                            + " / " + names.length() + " 页", completed, sessions.length());
            }
            if (messages.length() != count) throw new IOException("API 会话消息数量不匹配");
            session.put("messages", messages);
            progress.update(Step.CHATS, label, ++completed, sessions.length());
        }
        progress.update(Step.CHATS, "正在生成对话归档", 0, 0);
        return data.toString().getBytes(StandardCharsets.UTF_8);
    }

    private static JSONObject readPreferences(Context context) throws Exception {
        JSONObject result = new JSONObject();
        File directory = new File(context.getApplicationInfo().dataDir, "shared_prefs");
        File[] files = directory.listFiles((dir, name) -> name.endsWith(".xml"));
        if (files == null) return result;
        Arrays.sort(files, (a, b) -> a.getName().compareTo(b.getName()));
        for (File file : files) {
            String name = file.getName().substring(0, file.getName().length() - 4);
            if (name.equals("shell_legacy_zip_restore_v1") || name.equals("deepseek_web_session")) continue;
            Map<String, ?> values = context.getSharedPreferences(name, Context.MODE_PRIVATE).getAll();
            JSONObject saved = new JSONObject();
            for (Map.Entry<String, ?> entry : values.entrySet()) {
                if (apiKeyField(entry.getKey())) continue;
                Object value = entry.getValue();
                JSONObject item = new JSONObject();
                if (value instanceof String) item.put("type", "string").put("value", value);
                else if (value instanceof Boolean) item.put("type", "boolean").put("value", value);
                else if (value instanceof Integer) item.put("type", "int").put("value", value);
                else if (value instanceof Long) item.put("type", "long").put("value", value);
                else if (value instanceof Float) item.put("type", "float").put("value", value);
                else if (value instanceof Set<?>) {
                    TreeSet<String> sorted = new TreeSet<>();
                    for (Object member : (Set<?>) value) if (member instanceof String) sorted.add((String) member);
                    item.put("type", "string-set").put("value", new JSONArray(sorted));
                } else continue;
                saved.put(entry.getKey(), item);
            }
            if (saved.length() > 0) result.put(name, saved);
        }
        return result;
    }

    private static JSONObject readContinuations(Context context) throws Exception {
        File documents = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOCUMENTS);
        File source = new File(documents, "DeepSeek-Shell-API-continuations.json");
        if (!source.isFile()) return new JSONObject().put("schema", 1).put("conversations", new JSONObject());
        byte[] content = readBounded(source, (int) MAX_ENTRY);
        JSONObject archive = new JSONObject(new String(content, StandardCharsets.UTF_8));
        if (archive.optInt("schema") != 1 || archive.optJSONObject("conversations") == null)
            throw new IOException("API 续聊归档格式无效");
        return archive;
    }

    private static StickerArchive readStickers(Context context, Progress progress) throws Exception {
        StickerArchive result = new StickerArchive();
        AtomicFile index = new AtomicFile(new File(context.getNoBackupFilesDir(), "sticker-library-v1.json"));
        JSONArray stored;
        try (java.io.InputStream input = index.openRead(); ByteArrayOutputStream output = new ByteArrayOutputStream()) {
            byte[] buffer = new byte[8192]; int count;
            while ((count = input.read(buffer)) != -1) {
                if (output.size() + count > 262144) throw new IOException("本地表情包清单超过大小限制");
                output.write(buffer, 0, count);
            }
            stored = new JSONArray(new String(output.toByteArray(), StandardCharsets.UTF_8));
        } catch (java.io.FileNotFoundException missing) {
            return result;
        }
        if (stored.length() > 150) throw new IOException("本地表情包数量超过限制");
        File directory = new File(context.getNoBackupFilesDir(), "stickers");
        long total = 0;
        for (int i = 0; i < stored.length(); i++) {
            JSONObject item = stored.getJSONObject(i); String id = item.optString("id");
            if (!id.matches("[a-f0-9-]{36}")) throw new IOException("本地表情包编号无效");
            File image = new File(directory, id + ".img");
            byte[] bytes = readBounded(image, 2 * 1024 * 1024);
            String mime = item.optString("mime");
            if (bytes.length != item.optLong("bytes") || !supportedStickerMime(mime))
                throw new IOException("本地表情包文件和清单不一致");
            total += bytes.length;
            if (total > 32L * 1024 * 1024) throw new IOException("本地表情包总量超过限制");
            result.items.put(new JSONObject(item.toString()));
            result.images.put(id, bytes);
            progress.update(Step.EXTRAS, "已读取 " + (i + 1) + " / " + stored.length() + " 张表情", 4, 5);
        }
        return result;
    }

    private static boolean supportedStickerMime(String mime) {
        return "image/png".equals(mime) || "image/jpeg".equals(mime)
                || "image/webp".equals(mime) || "image/gif".equals(mime);
    }

    private static SecretKey loadVaultKey() throws Exception {
        KeyStore store = KeyStore.getInstance("AndroidKeyStore");
        store.load(null);
        SecretKey secret = (SecretKey) store.getKey(KEY_ALIAS, null);
        if (secret == null) throw new IOException("找不到本机数据密钥；请确认迁移包覆盖安装在原开发版上");
        return secret;
    }

    private static byte[] decrypt(SecretKey secret, String key, File file) throws Exception {
        if (file.length() < 29 || file.length() > MAX_ENTRY + 64) throw new IOException("备份记录大小无效：" + key);
        ByteArrayOutputStream output = new ByteArrayOutputStream((int) file.length());
        try (FileInputStream input = new FileInputStream(file)) {
            byte[] block = new byte[32768];
            int count;
            while ((count = input.read(block)) != -1) output.write(block, 0, count);
        }
        byte[] encrypted = output.toByteArray();
        byte[] iv = Arrays.copyOfRange(encrypted, 0, 12);
        Cipher cipher = Cipher.getInstance("AES/GCM/NoPadding");
        cipher.init(Cipher.DECRYPT_MODE, secret, new GCMParameterSpec(128, iv));
        cipher.updateAAD(key.getBytes(StandardCharsets.UTF_8));
        byte[] plain = cipher.doFinal(encrypted, 12, encrypted.length - 12);
        if (plain.length > MAX_ENTRY) throw new IOException("备份记录超过大小限制：" + key);
        return plain;
    }

    private static JSONArray readSkills(Context context) throws Exception {
        SharedPreferences preferences = context.getSharedPreferences("shell_skills_v1", Context.MODE_PRIVATE);
        JSONArray index = new JSONArray(preferences.getString("index", "[]")), skills = new JSONArray();
        if (index.length() > 100) throw new IOException("SKILL 数量超过备份上限");
        File directory = new File(context.getFilesDir(), "skills");
        for (int i = 0; i < index.length(); i++) {
            JSONObject item = index.optJSONObject(i);
            if (item == null) continue;
            String id = item.optString("id");
            if (!id.matches("[a-f0-9-]{36}")) continue;
            File contentFile = new File(directory, id + ".md");
            if (!contentFile.isFile()) continue;
            byte[] content = readBounded(contentFile, 262144);
            JSONObject exported = (JSONObject) clean(item);
            exported.put("id", id).put("name", item.optString("name", "SKILL"))
                    .put("source", item.optString("source", "local"))
                    .put("content", new String(content, StandardCharsets.UTF_8));
            skills.put(exported);
        }
        return skills;
    }

    private static JSONArray readMemories(Context context) throws Exception {
        SharedPreferences preferences = context.getSharedPreferences("shell_memories_v1", Context.MODE_PRIVATE);
        JSONArray stored = new JSONArray(preferences.getString("items", "[]")), memories = new JSONArray();
        if (stored.length() > 200) throw new IOException("记忆数量超过备份上限");
        int total = 0;
        for (int i = 0; i < stored.length(); i++) {
            JSONObject item = stored.optJSONObject(i);
            if (item == null) continue;
            JSONObject copy = (JSONObject) clean(item);
            String text = copy.optString("text");
            int bytes = text.getBytes(StandardCharsets.UTF_8).length;
            total += bytes;
            if (!copy.optString("id").matches("[a-f0-9-]{36}") || text.trim().isEmpty() || bytes > 4096 || total > 65536)
                throw new IOException("记忆内容超过备份格式限制");
            memories.put(copy);
        }
        return memories;
    }

    private static byte[] readBounded(File file, int limit) throws Exception {
        if (file.length() > limit) throw new IOException("本机文件超过迁移大小上限");
        ByteArrayOutputStream output = new ByteArrayOutputStream((int) file.length());
        try (FileInputStream input = new FileInputStream(file)) {
            byte[] block = new byte[8192]; int count, total = 0;
            while ((count = input.read(block)) != -1) {
                total += count;
                if (total > limit) throw new IOException("本机文件超过迁移大小上限");
                output.write(block, 0, count);
            }
        }
        return output.toByteArray();
    }

    static void writeArchive(File target, Map<String, byte[]> source, JSONArray skills, JSONArray memories,
                             JSONObject preferences, JSONObject continuations, StickerArchive stickers) throws Exception {
        writeArchive(target, source, skills, memories, preferences, continuations, stickers, SILENT);
    }

    static long writeArchive(File target, Map<String, byte[]> source, JSONArray skills, JSONArray memories,
                             JSONObject preferences, JSONObject continuations, StickerArchive stickers,
                             Progress progress) throws Exception {
        progress.update(Step.ZIP, "正在生成备份清单", 0, 0);
        ArrayList<String> keys = new ArrayList<>(source.keySet());
        Collections.sort(keys);
        long total = 0;
        for (String key : keys) {
            byte[] value = source.get(key);
            if (!recordKey(key) || value == null || value.length > MAX_ENTRY) throw new IOException("备份记录无效：" + key);
            total += value.length;
        }
        for (Map.Entry<String, byte[]> entry : stickers.images.entrySet()) {
            if (!entry.getKey().matches("[a-f0-9-]{36}") || entry.getValue() == null || entry.getValue().length > 2 * 1024 * 1024)
                throw new IOException("本地表情包记录无效");
            total += entry.getValue().length;
        }
        JSONObject data = new JSONObject().put("schema", 1).put("skills", skills).put("memories", memories)
                .put("preferences", preferences).put("continuations", continuations).put("stickers", stickers.items);
        byte[] dataBytes = data.toString().getBytes(StandardCharsets.UTF_8);
        if (dataBytes.length > MAX_ENTRY) throw new IOException("备份清单超过大小限制");
        JSONArray stickerIds = new JSONArray();
        ArrayList<String> stickerKeys = new ArrayList<>(stickers.images.keySet());
        Collections.sort(stickerKeys);
        for (String id : stickerKeys) stickerIds.put(id);
        JSONObject manifest = new JSONObject().put("schema", 1).put("records", new JSONArray(keys)).put("stickers", stickerIds);
        byte[] manifestBytes = manifest.toString().getBytes(StandardCharsets.UTF_8);
        total += dataBytes.length + manifestBytes.length;
        if (total > MAX_TOTAL) throw new IOException("备份总量超过 128 MB");
        Transfer transfer = new Transfer(Step.ZIP, total, progress);
        try (FileOutputStream file = new FileOutputStream(target); ZipOutputStream zip = new ZipOutputStream(file)) {
            put(zip, "manifest.json", manifestBytes, transfer);
            put(zip, "data.json", dataBytes, transfer);
            for (String key : keys) {
                boolean binary = key.startsWith("background-") || key.startsWith("ball-image-") || key.startsWith("attachment-source-");
                put(zip, "vault/" + key + (binary ? ".bin" : ".json"), source.get(key), transfer);
            }
            for (String id : stickerKeys) put(zip, "stickers/" + id + ".img", stickers.images.get(id), transfer);
            progress.update(Step.ZIP, "正在将 ZIP 写入磁盘", 0, 0);
            zip.finish();
            file.getFD().sync();
        }
        return total;
    }

    // Both passes count the same uncompressed bytes, not the ZIP file size.
    private static final class Transfer {
        final Step step;
        final Progress progress;
        final long total;
        long done;
        final byte[] buffer;

        Transfer(Step step, long total, Progress progress) {
            this.step = step;
            this.total = total;
            this.progress = progress;
            buffer = step == Step.VERIFY ? new byte[65536] : null;
            add(0);
        }

        void add(int bytes) {
            done += bytes;
            progress.update(step, step == Step.ZIP ? "正在压缩本机数据" : "正在回读并校验 ZIP", done, total);
        }
    }

    static void verifyArchive(File target, int recordCount, Set<String> stickerIds, long bytes, Progress progress) throws Exception {
        Transfer transfer = new Transfer(Step.VERIFY, bytes, progress);
        try (java.util.zip.ZipFile archive = new java.util.zip.ZipFile(target)) {
            java.util.zip.ZipEntry manifestEntry = archive.getEntry("manifest.json");
            java.util.zip.ZipEntry dataEntry = archive.getEntry("data.json");
            if (manifestEntry == null || dataEntry == null) throw new IOException("ZIP 缺少索引或数据清单");
            JSONObject manifest = new JSONObject(new String(readZipEntry(archive, manifestEntry, transfer, true), StandardCharsets.UTF_8));
            JSONObject data = new JSONObject(new String(readZipEntry(archive, dataEntry, transfer, true), StandardCharsets.UTF_8));
            if (manifest.optInt("schema") != 1 || manifest.optJSONArray("records") == null
                    || manifest.getJSONArray("records").length() != recordCount || data.optInt("schema") != 1
                    || data.optJSONArray("skills") == null || data.optJSONArray("memories") == null
                    || data.optJSONObject("preferences") == null || data.optJSONObject("continuations") == null
                    || data.optJSONArray("stickers") == null || manifest.optJSONArray("stickers") == null
                    || manifest.getJSONArray("stickers").length() != stickerIds.size())
                throw new IOException("ZIP 内容校验失败");
            for (int i = 0; i < recordCount; i++) {
                String key = manifest.getJSONArray("records").getString(i);
                boolean binary = key.startsWith("background-") || key.startsWith("ball-image-") || key.startsWith("attachment-source-");
                java.util.zip.ZipEntry entry = archive.getEntry("vault/" + key + (binary ? ".bin" : ".json"));
                if (entry == null) throw new IOException("ZIP 记录缺失：" + key);
                readZipEntry(archive, entry, transfer, false);
            }
            for (int i = 0; i < manifest.getJSONArray("stickers").length(); i++) {
                String id = manifest.getJSONArray("stickers").getString(i);
                if (!stickerIds.contains(id)) throw new IOException("ZIP 表情包清单不匹配");
                java.util.zip.ZipEntry entry = archive.getEntry("stickers/" + id + ".img");
                if (entry == null) throw new IOException("ZIP 表情包记录缺失");
                readZipEntry(archive, entry, transfer, false);
            }
            if (transfer.done != bytes) throw new IOException("ZIP 数据大小不匹配");
        }
    }

    private static byte[] readZipEntry(java.util.zip.ZipFile archive, ZipEntry entry, Transfer transfer, boolean keep) throws Exception {
        // Only the two metadata entries need to be materialized for JSON parsing.
        ByteArrayOutputStream output = keep ? new ByteArrayOutputStream() : null;
        CRC32 crc = new CRC32();
        long size = 0;
        try (java.io.InputStream input = archive.getInputStream(entry)) {
            int count;
            while ((count = input.read(transfer.buffer)) != -1) {
                size += count;
                if (size > MAX_ENTRY || transfer.done + count > transfer.total) throw new IOException("ZIP 项目超出大小限制");
                if (keep) output.write(transfer.buffer, 0, count);
                crc.update(transfer.buffer, 0, count);
                transfer.add(count);
            }
        }
        if (size != entry.getSize() || crc.getValue() != entry.getCrc()) throw new IOException("ZIP 文件校验失败");
        return keep ? output.toByteArray() : null;
    }

    private static void put(ZipOutputStream zip, String name, byte[] value, Transfer transfer) throws IOException {
        ZipEntry entry = new ZipEntry(name);
        zip.putNextEntry(entry);
        for (int offset = 0; offset < value.length;) {
            int count = Math.min(65536, value.length - offset);
            zip.write(value, offset, count);
            offset += count;
            transfer.add(count);
        }
        zip.closeEntry();
    }

    static byte[] sanitizeConfig(byte[] value) throws Exception {
        JSONObject config = new JSONObject(new String(value, StandardCharsets.UTF_8));
        return clean(config).toString().getBytes(StandardCharsets.UTF_8);
    }

    private static Object clean(Object value) throws Exception {
        if (value instanceof JSONObject) {
            JSONObject source = (JSONObject) value, result = new JSONObject();
            for (Iterator<String> keys = source.keys(); keys.hasNext();) {
                String key = keys.next();
                if (apiKeyField(key)) continue;
                result.put(key, clean(source.get(key)));
            }
            return result;
        }
        if (value instanceof JSONArray) {
            JSONArray source = (JSONArray) value, result = new JSONArray();
            for (int i = 0; i < source.length(); i++) result.put(clean(source.get(i)));
            return result;
        }
        return value;
    }

    private static boolean apiKeyField(String key) {
        String normalized = key.toLowerCase(Locale.ROOT).replaceAll("[^a-z0-9]", "");
        return normalized.equals("key") || normalized.contains("apikey");
    }

    private static boolean recordKey(String key) {
        return key.matches("(config|api-sessions|official-retention)(-[a-f0-9]{40}|-[a-f0-9]{64})?")
                || key.matches("(attachments|background|ball-image)-([a-f0-9]{40}|[a-f0-9]{64})")
                || key.matches("attachment-(content|source)-[a-f0-9-]{36}");
    }

    private static boolean pageKey(String key) { return key.matches("chat-page-[0-9a-f-]{36}"); }
}
