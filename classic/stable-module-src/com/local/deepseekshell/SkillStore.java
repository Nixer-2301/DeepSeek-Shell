package com.local.deepseekshell;

import android.content.Context;
import android.content.SharedPreferences;
import org.json.JSONArray;
import org.json.JSONObject;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.UUID;

final class SkillStore {
    static final int MAX_BYTES = 262144;
    private static final int MAX_SKILLS = 100;
    private static final String PREFS = "shell_skills_v1";
    private static final String INDEX = "index";
    private static final String BUNDLED = "bundled-20261105";
    private static final String[] BUILTIN_IDS = {"7f1d4b4e-3d5a-4b9c-8f21-6c2d9a7e5b21", "7f1d4b4e-3d5a-4b9c-8f21-6c2d9a7e5b22"};

    private SkillStore() {}

    private static File directory(Context context) {
        File value = new File(context.getFilesDir(), "skills");
        if (!value.exists() && !value.mkdirs()) throw new IllegalStateException("无法创建 SKILL 目录");
        return value;
    }

    private static JSONArray index(Context context) {
        String raw = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE).getString(INDEX, "[]");
        try { return new JSONArray(raw); }
        catch (Exception ignored) { return new JSONArray(); }
    }

    private static void writeIndex(Context context, JSONArray value) {
        SharedPreferences.Editor editor = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().putString(INDEX, value.toString());
        if (!editor.commit()) throw new IllegalStateException("SKILL 索引保存失败");
    }

    static synchronized JSONArray list(Context context) {
        installBuiltins(context);
        JSONArray source = index(context), result = new JSONArray();
        JSONArray ordered = new JSONArray();
        for (String id : BUILTIN_IDS) for (int i = 0; i < source.length(); i++) {
            JSONObject item = source.optJSONObject(i);
            if (item != null && id.equals(item.optString("id"))) ordered.put(item);
        }
        for (int i = 0; i < source.length(); i++) {
            JSONObject item = source.optJSONObject(i);
            if (item != null && !builtin(item.optString("id"))) ordered.put(item);
        }
        source = ordered;
        for (int i = 0; i < source.length(); i++) {
            JSONObject item = source.optJSONObject(i);
            if (item == null) continue;
            String id = item.optString("id", "");
            File file = fileFor(context, id);
            if (!validId(id) || !file.isFile()) continue;
            JSONObject copy = new JSONObject();
            try {
                copy.put("id", id);
                copy.put("name", item.optString("name", "SKILL"));
                copy.put("source", item.optString("source", "local"));
                copy.put("updatedAt", item.optLong("updatedAt", file.lastModified()));
                copy.put("size", file.length());
                result.put(copy);
            } catch (Exception ignored) {}
        }
        return result;
    }

    private static boolean builtin(String id) {
        for (String value : BUILTIN_IDS) if (value.equals(id)) return true;
        return false;
    }

    static synchronized void installBuiltins(Context context) {
        SharedPreferences prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
        if (prefs.getBoolean(BUNDLED, false)) return;
        String[] names = {"写作文笔", "提升银商"}, assets = {"writing.md", "mored.md"};
        try {
            JSONArray items = index(context);
            for (int n = 0; n < BUILTIN_IDS.length; n++) {
                boolean found = false;
                for (int i = 0; i < items.length(); i++) if (BUILTIN_IDS[n].equals(items.getJSONObject(i).optString("id"))) found = true;
                if (!found) try (InputStream input = context.getAssets().open("builtin_skills/" + assets[n])) {
                    save(context, BUILTIN_IDS[n], names[n], readUtf8(input, MAX_BYTES), "builtin");
                }
            }
            if (!prefs.edit().putBoolean(BUNDLED, true).commit()) throw new IllegalStateException("内置 SKILL 状态保存失败");
        } catch (Exception error) { throw new IllegalStateException("内置 SKILL 初始化失败，原有 SKILL 已保留", error); }
    }

    static synchronized JSONObject save(Context context, String existingId, String name, String content, String source) throws Exception {
        byte[] bytes = content.getBytes(StandardCharsets.UTF_8);
        if (bytes.length > MAX_BYTES) throw new IllegalArgumentException("SKILL.md 不能超过 256 KB");
        JSONArray items = index(context);
        String id = validId(existingId) ? existingId : UUID.randomUUID().toString();
        int found = -1;
        for (int i = 0; i < items.length(); i++) if (id.equals(items.optJSONObject(i) == null ? "" : items.optJSONObject(i).optString("id"))) { found = i; break; }
        if (found < 0 && !builtin(id) && items.length() >= MAX_SKILLS) throw new IllegalArgumentException("SKILL 数量已达 100 个上限");
        if (found >= 0 && "builtin".equals(source)) source = "local";
        String safeName = cleanName(name, content);
        File target = fileFor(context, id), temp = new File(directory(context), id + ".tmp"), backup = new File(directory(context), id + ".bak");
        try (FileOutputStream output = new FileOutputStream(temp)) { output.write(bytes); output.getFD().sync(); }
        if (backup.exists() && !backup.delete()) { temp.delete(); throw new IllegalStateException("无法清理 SKILL 备份"); }
        boolean hadTarget = target.exists();
        if (hadTarget && !target.renameTo(backup)) { temp.delete(); throw new IllegalStateException("无法备份原 SKILL"); }
        if (!temp.renameTo(target)) {
            if (hadTarget) backup.renameTo(target);
            throw new IllegalStateException("SKILL.md 写入失败");
        }
        JSONObject item = new JSONObject();
        item.put("id", id).put("name", safeName).put("source", source == null ? "local" : source).put("updatedAt", System.currentTimeMillis());
        if (found >= 0) items.put(found, item); else items.put(item);
        try { writeIndex(context, items); }
        catch (RuntimeException error) {
            target.delete();
            if (hadTarget) backup.renameTo(target);
            throw error;
        }
        if (backup.exists()) backup.delete();
        return item;
    }

    static synchronized void delete(Context context, String id) throws Exception {
        if (!validId(id)) throw new IllegalArgumentException("无效 SKILL ID");
        JSONArray source = index(context), result = new JSONArray();
        for (int i = 0; i < source.length(); i++) {
            JSONObject item = source.optJSONObject(i);
            if (item != null && !id.equals(item.optString("id"))) result.put(item);
        }
        File file = fileFor(context, id);
        File backup = new File(directory(context), id + ".delete");
        if (backup.exists() && !backup.delete()) throw new IllegalStateException("无法清理 SKILL 删除备份");
        boolean hadFile = file.exists();
        if (hadFile && !file.renameTo(backup)) throw new IllegalStateException("SKILL.md 删除失败");
        try { writeIndex(context, result); }
        catch (RuntimeException error) {
            if (hadFile) backup.renameTo(file);
            throw error;
        }
        if (backup.exists() && !backup.delete()) throw new IllegalStateException("SKILL 已从列表移除，但文件清理失败");
    }

    static synchronized String read(Context context, String id, int limit) throws Exception {
        if (!validId(id)) throw new IllegalArgumentException("无效 SKILL ID");
        File file = fileFor(context, id);
        if (!file.isFile()) throw new IllegalArgumentException("SKILL 不存在");
        try (InputStream input = new FileInputStream(file)) { return readUtf8(input, limit); }
    }

    static String readUtf8(InputStream input, int limit) throws Exception {
        ByteArrayOutputStream output = new ByteArrayOutputStream();
        byte[] buffer = new byte[8192];
        int read, total = 0;
        while ((read = input.read(buffer)) != -1) {
            total += read;
            if (total > limit) throw new IllegalArgumentException("文件超过 " + (limit / 1024) + " KB 上限");
            output.write(buffer, 0, read);
        }
        return new String(output.toByteArray(), StandardCharsets.UTF_8);
    }

    static String nameOf(Context context, String id) {
        JSONArray items = list(context);
        for (int i = 0; i < items.length(); i++) {
            JSONObject item = items.optJSONObject(i);
            if (item != null && id.equals(item.optString("id"))) return item.optString("name", "SKILL");
        }
        return "SKILL";
    }

    private static File fileFor(Context context, String id) { return new File(directory(context), id + ".md"); }
    private static boolean validId(String id) { return id != null && id.matches("[a-f0-9-]{36}"); }
    private static String cleanName(String name, String content) {
        String value = name == null ? "" : name.replaceAll("[\\r\\n\\t]", " ").trim();
        if (value.isEmpty()) {
            for (String line : content.split("\\r?\\n")) if (line.trim().startsWith("# ")) { value = line.trim().substring(2).trim(); break; }
        }
        if (value.isEmpty()) value = "未命名 SKILL";
        return value.length() > 80 ? value.substring(0, 80) : value;
    }
}
