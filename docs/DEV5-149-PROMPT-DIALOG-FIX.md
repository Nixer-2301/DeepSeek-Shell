# Dev5 / 149 预注入提示词闪退修复

日期：2026-11-06。仅交付本地 APK，未部署官网。

## 原因与修改

移除高级设置按钮时，原用于布局和保存按钮的共用 `v8 = -1` 赋值被一起移除。`MainActivity.y4()` 随后将附件按钮的布局高度传给 `getButton()`，取到 null，绑定点击事件时发生 NullPointerException。

生产修改仅一行：在传递保存按钮编号的位置显式设置 `BUTTON_POSITIVE = -1`。没有恢复高级设置入口，也没有修改网页、键盘、渲染内核或其他入口。

新增 `classic/tests/prompt-dialog-button.test.js`，解析实际 smali 保存按钮查找所使用的寄存器及整数来源，防止布局计算结果被用作按钮编号；已接入完整构建门禁。该检查在原错误指令夹具上失败、修复源码上通过。

## 复现与验证

- MuMu Android 15，设备 `127.0.0.1:16416`，保留原数据覆盖安装。
- 原包 SHA-256：`CFF73A36C1E1B860C7142FB829F0B345B457BCE4983E7195CB1C0DB2DCDB1158`。
- 原包点击悬浮球 → 提示词与增强立即闪退，logcat 指向 `MainActivity.y4():860` 的 `View.setOnClickListener()` 空对象。
- 修复包连续打开 5 次；修改后取消不保存、保存后重新进入保留设置、恢复原设置、X 关闭后重新进入均通过。进程 PID 全程为 3234，无新增应用崩溃。
- 没有发送消息，没有清数据；测试开关已恢复原值。本轮不代表真实模型请求或物理手机帧率验收。
- 完整 variant 构建门禁、Java 编译、DEX、624 项 ZIP CRC、资源表、16 KiB 对齐和 v2/v3 原证书签名检查通过。
- 新旧 APK 的 624 个条目逐项计算 SHA-256，仅 `classes.dex` 内容变化，其他条目相同。

原始证据目录：`C:\Users\Administrator\特区\逆向\安卓\Shell\build\history\dev149-prompt-crash-20261106`，包含 `before-crash.log`、`after-crash.log`、`device-result.json`、`after-dialog.png`、各步骤 UI XML、`apk-content-diff.json` 和完整构建日志。

## 修复安装包

- 路径：`C:\Users\Administrator\特区\逆向\安卓\Shell\build\.temp\DeepSeek-Shell-Free-v1.2.0-dev-5-v149-prompt-fix-20261106.apk`
- 包名：`com.nixer.deepseekshell.dev`
- 版本：`1.2.0-dev-5` / `149`
- 大小：186792926 字节（178.14 MiB）
- SHA-256：`A5D7C3665923153E952721A082630F64245A4F8EFF96643FD6BF364F52367669`
- 签名证书 SHA-256：`11816dc9168bc42e9fe38811a3b9024c7e6908db86ee9801fd4122f29a52f707`

旧的无后缀 APK 是原复现包；请交付上述带 `prompt-fix-20261106` 后缀的修复包。
