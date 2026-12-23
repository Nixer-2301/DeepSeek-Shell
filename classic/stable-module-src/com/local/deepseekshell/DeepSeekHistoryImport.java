package com.local.deepseekshell;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Locale;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import org.json.JSONArray;
import org.json.JSONObject;
import org.json.JSONTokener;

/** Converts text conversations from the published DeepSeek export format. */
final class DeepSeekHistoryImport {
    static final int MAX_BYTES = 64 * 1024 * 1024;
    private static final int MAX_SESSIONS = 2000;
    private DeepSeekHistoryImport() {}

    static JSONArray read(InputStream stream) throws Exception {
        java.io.PushbackInputStream input = new java.io.PushbackInputStream(stream, 4);
        byte[] prefix = new byte[4];
        int length = 0, value;
        while (length < prefix.length && (value = input.read()) != -1) prefix[length++] = (byte)value;
        input.unread(prefix, 0, length);
        int[] remaining = { MAX_BYTES };
        if (length != 4 || prefix[0] != 'P' || prefix[1] != 'K' || prefix[2] != 3 || prefix[3] != 4)
            return fromJson(json(readEntry(input, remaining, true)));
        JSONArray sessions = new JSONArray();
        HashSet<String> paths = new HashSet<>(), ids = new HashSet<>();
        try (ZipInputStream zip = new ZipInputStream(input, StandardCharsets.UTF_8)) {
            ZipEntry entry;
            int count = 0;
            while ((entry = zip.getNextEntry()) != null) {
                String name = entry.getName();
                if (++count > 10000 || !paths.add(name)) throw new IllegalArgumentException("压缩包条目过多或重复");
                boolean session = name.matches("chat_sessions/[^/\\\\]+\\.json");
                if ("manifest.json".equals(name)) {
                    if (((JSONObject)json(readEntry(zip, remaining, true))).optInt("export_format_version") != 3)
                        throw new IllegalArgumentException("仅支持 DeepSeek v3 对话 ZIP");
                    continue;
                }
                byte[] bytes = readEntry(zip, remaining, session);
                if (!session) continue;
                JSONObject row = (JSONObject)json(bytes);
                String id = row.getString("id");
                if (!name.equals("chat_sessions/" + id + ".json") || !ids.add(id))
                    throw new IllegalArgumentException("会话编号与文件名不一致或重复");
                append(sessions, convert(row));
            }
        }
        if (!paths.contains("manifest.json")) throw new IllegalArgumentException("缺少 DeepSeek v3 清单");
        return requireSessions(sessions);
    }

    static Object json(byte[] bytes) throws Exception {
        String content = StandardCharsets.UTF_8.newDecoder().decode(ByteBuffer.wrap(bytes)).toString();
        JSONTokener parser = new JSONTokener(content.startsWith("\ufeff") ? content.substring(1) : content);
        Object value = parser.nextValue();
        if (parser.nextClean() != 0) throw new IllegalArgumentException("JSON 包含多余内容");
        return value;
    }

    private static byte[] readEntry(InputStream stream, int[] remaining, boolean keep) throws Exception {
        ByteArrayOutputStream out = keep ? new ByteArrayOutputStream() : null;
        byte[] buffer = new byte[8192]; int count;
        while ((count = stream.read(buffer)) != -1) {
            remaining[0] -= count;
            if (remaining[0] < 0) throw new IllegalArgumentException("档案解压后超过 64 MiB");
            if (keep) out.write(buffer, 0, count);
        }
        return keep ? out.toByteArray() : null;
    }

    static JSONArray fromJson(Object root) throws Exception {
        JSONArray result = new JSONArray();
        if (root instanceof JSONObject) {
            JSONObject object = (JSONObject)root;
            JSONArray rows = object.optJSONArray("chat_sessions");
            if (rows == null && object.optJSONArray("messages") != null)
                return requireSessions(result.put(convert(object)));
            root = rows;
        }
        if (!(root instanceof JSONArray)) throw new IllegalArgumentException("未识别的 DeepSeek 会话档案");
        JSONArray rows = (JSONArray)root;
        HashSet<String> ids = new HashSet<>();
        for (int i = 0; i < rows.length(); i++) {
            JSONObject row = rows.getJSONObject(i);
            if (!ids.add(row.getString("id"))) throw new IllegalArgumentException("档案包含重复会话");
            append(result, convert(row));
        }
        return requireSessions(result);
    }

    private static void append(JSONArray sessions, JSONObject session) {
        if (sessions.length() >= MAX_SESSIONS) throw new IllegalArgumentException("一次最多导入 2000 条会话");
        sessions.put(session);
    }

    private static JSONArray requireSessions(JSONArray sessions) {
        if (sessions.length() == 0) throw new IllegalArgumentException("档案没有可导入的会话");
        return sessions;
    }

    // The official archive stores the pre-takeover snapshot, approvals, files and tool
    // exchanges alongside the local rows. Only project visible local text, never copy a branch wholesale.
    static String continuationTitle(JSONObject branch) {
        JSONArray rows=branch.optJSONArray("rows");
        JSONObject first=rows==null?null:rows.optJSONObject(0);
        JSONArray parts=first==null?null:first.optJSONArray("fragments");
        if(parts!=null)for(int i=0;i<parts.length();i++){
            JSONObject part=parts.optJSONObject(i);
            if(part==null||!"REQUEST".equals(part.optString("type")))continue;
            String s=part.optString("content","").trim();
            if(!s.isEmpty())return s.substring(0,Math.min(40,s.length())).replace('\n',' ');
        }
        return "附件或未命名对话";
    }

    static JSONObject continuation(JSONObject branch) throws Exception {
        JSONArray rows=branch.getJSONArray("rows"), normalized=new JSONArray();
        if(rows.length()==0||rows.length()>10000)throw new IllegalArgumentException("续聊须有 1–10000 条消息");
        HashMap<Long,Integer> ids=new HashMap<>();
        for(int i=0;i<rows.length();i++){
            JSONObject row=rows.getJSONObject(i);
            if(ids.put(messageId(row.get("message_id")),i+1)!=null)throw new IllegalArgumentException("续聊消息编号重复");
        }
        for(int i=0;i<rows.length();i++){
            JSONObject row=rows.getJSONObject(i);
            if(!row.has("parent_id"))throw new IllegalArgumentException("续聊消息关系不完整");
            // A local USER may start from an official parent outside the copied portion.
            Integer parent=row.isNull("parent_id")?null:ids.get(messageId(row.get("parent_id")));
            if(parent==null&&!"USER".equals(row.optString("role")))throw new IllegalArgumentException("续聊回复缺少对应问题");
            normalized.put(new JSONObject().put("id",i+1).put("parent_id",parent==null?JSONObject.NULL:parent)
                    .put("role",row.getString("role")).put("status",row.optString("status"))
                    .put("fragments",row.getJSONArray("fragments")));
        }
        JSONObject result=convert(new JSONObject().put("id","local-continuation").put("title","API 续聊 · "+continuationTitle(branch))
                .put("messages",normalized).put("current_message_id",rows.length()));
        JSONArray messages=result.getJSONArray("messages");
        for(int i=0;i<messages.length();i++){
            JSONObject message=messages.getJSONObject(i);
            double time=rows.getJSONObject(i).optDouble("inserted_at",0);
            if(time>0&&time<1e11)message.put("inserted_at",time).put("updated_at",time);
            JSONObject part=message.getJSONArray("fragments").getJSONObject(0);
            if(part.getString("content").trim().isEmpty())
                part.put("content","USER".equals(message.getString("role"))?"[原消息无正文，附件未迁移]":"[原回复无正文]");
        }
        return result;
    }

    static JSONObject convert(JSONObject source) throws Exception {
        if (source.getString("id").trim().isEmpty()) throw new IllegalArgumentException("会话编号为空");
        JSONArray input = source.getJSONArray("messages"), messages = new JSONArray();
        if (input.length() == 0 || input.length() > 10000) throw new IllegalArgumentException("单条会话须有 1–10000 条消息");
        HashMap<Long,String> roles = new HashMap<>();
        double time = System.currentTimeMillis() / 1000d;
        long maxId = 0;
        for (int i = 0; i < input.length(); i++) {
            JSONObject row = input.getJSONObject(i);
            long id = messageId(row.get("id"));
            String role = row.getString("role").toUpperCase(Locale.ROOT);
            if (!"USER".equals(role) && !"ASSISTANT".equals(role)) throw new IllegalArgumentException("不支持的消息角色");
            if (!row.has("parent_id")) throw new IllegalArgumentException("缺少父消息");
            Object parent = row.isNull("parent_id") ? JSONObject.NULL : messageId(row.get("parent_id"));
            if (parent == JSONObject.NULL ? !"USER".equals(role) : (long)parent >= id)
                throw new IllegalArgumentException("消息树无效");
            if (roles.put(id, role) != null) throw new IllegalArgumentException("会话包含重复消息");
            maxId = Math.max(maxId, id);
            String fragType = "USER".equals(role) ? "REQUEST" : "RESPONSE";
            StringBuilder content = new StringBuilder();
            JSONArray fragments = row.getJSONArray("fragments");
            for (int j = 0; j < fragments.length(); j++) {
                JSONObject part = fragments.getJSONObject(j);
                if (fragType.equals(part.optString("type")) && part.opt("content") instanceof String)
                    content.append(part.getString("content"));
            }
            messages.put(new JSONObject().put("message_id", id).put("parent_id", parent).put("role", role)
                    .put("status", "USER".equals(role) || "FINISHED".equals(row.optString("status")) ? "FINISHED" : "INCOMPLETE")
                    .put("fragments", new JSONArray().put(new JSONObject().put("type", fragType)
                            .put("content", content.toString()).put("references", new JSONArray()).put("stage", "DONE")))
                    .put("inserted_at", time).put("updated_at", time).put("feedback", JSONObject.NULL)
                    .put("ref_file_ids", new JSONArray()).put("model_type", "default"));
        }
        for (int i = 0; i < messages.length(); i++) {
            JSONObject row = messages.getJSONObject(i);
            if (!row.isNull("parent_id")) {
                String role = roles.get(row.getLong("parent_id"));
                if (role == null || role.equals(row.getString("role"))) throw new IllegalArgumentException("消息树包含缺失或无效的父消息");
            }
        }
        long current = source.has("current_message_id") ? messageId(source.get("current_message_id")) : maxId;
        if (!roles.containsKey(current)) throw new IllegalArgumentException("当前消息分支不存在");
        String title = source.optString("title", "导入的聊天记录");
        return new JSONObject().put("title", title.substring(0, Math.min(200, title.length())))
                .put("title_type", "USER").put("pinned", false).put("version", 1).put("inserted_at", time)
                .put("updated_at", time).put("current_message_id", current).put("model_type", "default")
                .put("prompt", "").put("messages", messages);
    }

    static long messageId(Object value) {
        if (!(value instanceof Number)) throw new IllegalArgumentException("无效的消息编号");
        long id = ((Number)value).longValue();
        if (id <= 0 || id > 9007199254740991L || ((Number)value).doubleValue() != id)
            throw new IllegalArgumentException("无效的消息编号");
        return id;
    }
}
