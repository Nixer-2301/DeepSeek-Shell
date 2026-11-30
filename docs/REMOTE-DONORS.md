# 捐赠名单文件

App 打开「设置 → 捐赠名单」时会发起一次 HTTPS GET：
`https://shell.nixer.top/donors.json`。不在后台轮询，不发送登录凭据或会话数据。

将 `classic/stable-src-1.1.9/assets/about/donors.json` 复制到网站公开根目录，
并确保这个 URL 返回 HTTP 200、UTF-8 JSON，建议设置 `Content-Type: application/json`
和 `Cache-Control: no-cache`，不重定向。若网站使用独立的静态文件目录，把文件
加进当前发布目录即可，不需要新建 API 服务。

文件是数组，每项字段均为单行字符串：

```json
[
  {"name": "公开昵称", "contribution": "10 元 · 2026.11.30"}
]
```

更新时先验证 JSON，再原子替换同名文件。只写已同意公开的内容。
保留数组顺序；有意清空时写 `[]`。HTTP 失败、无效 JSON 或超过 64 KiB 时
客户端保留上一次有效名单；没有缓存时使用随包名单。
