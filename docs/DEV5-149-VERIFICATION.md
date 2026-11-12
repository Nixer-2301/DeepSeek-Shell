# Dev5 / 149 本地 APK 验收记录

2026-11-06 后续修复：下文原 APK 存在预注入提示词入口闪退，应改用 [预注入提示词修复包及 MuMu 验证记录](DEV5-149-PROMPT-DIALOG-FIX.md)。版本仍为 Dev5 / 149，新包 SHA-256 为 `A5D7C3665923153E952721A082630F64245A4F8EFF96643FD6BF364F52367669`。本页原始构建信息保留供追溯。

日期：2026-11-05；2026-11-06 补充交互回归。本轮只交付本地安装包，不部署官网。用户选择稍后再做天玑 9300+ 真机采样。

## 最终产物

- 路径：`C:\Users\Administrator\特区\逆向\安卓\Shell\build\.temp\DeepSeek-Shell-Free-v1.2.0-dev-5-v149.apk`
- 包名：`com.nixer.deepseekshell.dev`
- 版本：`1.2.0-dev-5`，内部编号 `149`
- 大小：186792926 字节（178.14 MiB）
- SHA-256：`CFF73A36C1E1B860C7142FB829F0B345B457BCE4983E7195CB1C0DB2DCDB1158`
- 签名证书 SHA-256：`11816dc9168bc42e9fe38811a3b9024c7e6908db86ee9801fd4122f29a52f707`
- ABI：`arm64-v8a`、`armeabi-v7a`；本地向量推理库仅 arm64。

最终构建包含卡片按钮作用范围、本地工具可见模块计数，以及思考流式更新的扫描与布局测量优化。APK 身份由 `aapt2 dump badging` 核验，源码 Manifest 已由 variant 恢复为构建前基线。

## 已完成的验证

- `promptProbe`：83 项通过，包含人设与提示词迁移、一次性/持续状态、记忆与 API 请求等回归。
- `layoutProbe`：66 项通过，包含卡片按钮在 280/360/560dp 宽度及 1/1.5/2 倍字体下不越界、不重叠、不裁切；通用按钮保留原尺寸。新增交互回归验证 AI/用户人设选择互不覆盖、本地删除警告、取消保留及确认删除后只清空对应角色。
- `localToolProbe`：53 项通过，包含可见模块、信息设置、权限监听与头像等回归。
- variant 完整构建通过：JavaScript 与源码约束、人设市场 Java/PHP 互通、29 项 APK 更新检查、Java 编译、DEX 编译与封装。
- 官网及 API 的模拟发送验证：AI/用户人设分别发送、组合预设发送两个原始 TXT 附件、失败/取消不消耗一次性状态、用户原消息保持不变。
- 最终包：v2/v3 签名、16 KiB 对齐、624 项 ZIP CRC、2 个 DEX 校验和、资源表存储与对齐、必需资源与已移除资源检查均通过。
- 三份用户原文件在最终 APK 内再次计算 SHA-256，均与原始字节一致。

| 包内文件 | SHA-256 |
| --- | --- |
| `assets/builtin_prompt_armor.md` | `08A9A25BFC27839C379DC2A6A362703B7F7E0450E2426E8136AAA5108F7C10D6` |
| `assets/builtin_skills/writing.md` | `580C4884C99EFA9386A0FD804F0AF12C0CC1B6BEDC80B22B867C65858D6433BD` |
| `assets/builtin_skills/mored.md` | `7A4BD21EC8838F4DC5318E491EA30274BD01C9A9A10D0BE1480D91358895BCB5` |

包内 `assets/appearance.js` 与最终源码 SHA-256 一致：`693F1E67CA2FE9F10755907E49811767A1E7D55DCA99139C34CBB7DB4A8AF8DB`。variant 构建后，源码 Manifest 恢复为内部 `144` / `1.2.0-dev-3` 基线。

2026-11-06 补充验证：新增删除确认用例起初在 AlertDialog 按钮的主线程回调执行前读取存储，执行主线程队列后通过；只调整测试等待，无生产代码变化。160 MiB 测试堆导致后续用例内存不足，512 MiB 测试堆下完整 `layoutProbe` 66 项全部通过。最终 APK 未更改，重新核对版本、文件大小、SHA-256 及 v2/v3 签名均与上述信息一致。

## 滚动性能证据与限制

`appearance-performance.browser.cjs` 的 Chromium 合成页面在 320、390、1280 CSS px 视口验证通过。空闲、普通正文流式更新及新增正文段落阶段的全页 appearance 更新、历史思考扫描、输入框标记反复修改、布局读取和样式读取均为 0。追加的思考流用例会逐字符更新思考文本：修复前 60 次文本更新触发 113 次思考扫描及 113 次 `getComputedStyle`/`getBoundingClientRect`；修复后 24 次文本更新对应 24 次当前思考块局部扫描，`getComputedStyle`、`getBoundingClientRect`、同步 `scrollHeight` 读取均为 0。验证还确认预览持续滚动到最新内容，思考完成自动折叠；标题尺寸/窗口尺寸变化重新测量；主题、背景、思考展开和原编辑框检查通过。

上述结果证明已移除对应脚本开销，不能证明 Android Gecko 的实际帧率。当前没有在线 ADB 设备，本轮未安装最终包、未做真机滑动采样、未执行真实账号模型请求，也未运行本地向量模型推理。不能据此宣称达到 120 fps 或所有功能均无 Bug。

## 源码与发布状态

功能清单见 [人设与提示词任务清单](DEV5-149-PERSONAS-AND-PROMPTS.md)。构建从 `Shell/source` 执行，没有修改相邻 `Qing-offline` 项目。现有工作树包含此前未提交和已暂存的其他修改；本轮未合并这些内容进行 Git 提交或推送。最终安装包仅作为本地测试产物，不代表已上架。
