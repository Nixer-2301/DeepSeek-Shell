# DeepSeek Shell · Agent 工作说明

核对日期：2026-10-23。本文记录当前机器和 Dev-4 / 146 的真实情况；开始新任务时仍需核对源码、构建参数及线上版本，不把历史记录当作实时状态。

## 项目与工作边界

- 项目：DeepSeek Shell，Android 应用，当前开发包名为 `com.nixer.deepseekshell.dev`，应用名为 `DeepSeek Shell Free Dev`。
- 当前已发布版本：`1.2.0-dev-4`，内部 `versionCode=146`。外部版本名与内部编号分别管理，更新只比较内部编号。
- 工作根目录：`C:\Users\Administrator\特区\逆向\安卓\Shell`。
- **当前有效的 Android Git 源码目录：`Shell/source`。** 后续 Android 修改、测试和提交从这里进行。
- `Shell/archive/classic` 是保留的旧工作副本；根目录 `classic` 只是指向它的兼容链接，不是当前源码。不要在两份目录各改一遍。
- `Qing-offline` 是相邻独立项目，即使终端默认在那里，也应先切换到本项目再工作。
- `Shell` 外层不是独立的本项目 Git 仓库；直接在那里执行 Git 可能落入上级目录的其他仓库。提交前必须用 `git rev-parse --show-toplevel` 确认仓库根目录。
- 私有源码仓库：`https://github.com/Nixer-2301/DeepSeek-Shell.git`。用户已要求后续源码更新提交并推送；只暂存本次相关文件，不使用 `git add .` 混入未跟踪目录、凭据或产物。
- 新任务沿用用户最新明确的版本和发布范围；“修改源码”“打包”“部署”是不同动作，不能从打包要求推断上线要求。

## 技术栈

- 软件平台：Android，现有 APK 保留 ARM64 与 ARMv7。
- 架构：已有 APK 的资源/smali 底座，加 Java 扩展模块、GeckoView 浏览内核、网页 JavaScript 注入与原生桥接。部分辅助功能仍使用 Android WebView。
- 官网模式：访问 DeepSeek 网页，由注入脚本适配提示词、附件、工具结果和界面。
- API 模式：复用固定版本的网页渲染器；JavaScript 适配会话/流式协议，由原生层请求用户配置的模型接口。
- 包管理：APK 构建没有统一的 npm/pnpm 安装流程；Node.js 运行现有测试，Gradle 仅用于原生 JVM/Robolectric 测试依赖。不要把它当作完整 Android Gradle 应用工程。
- 样式：网页使用现有 CSS/JavaScript 注入；原生界面由 `MarketUi`、`MiuiStyle`、`UiMotion` 等类构造。没有统一的 React/Compose/Material 组件库源码可直接重建整个应用。
- Java 包和 smali 路径仍有 `com.local.deepseekshell`，这是现有实现命名；不能把它与最终 APK applicationId 混为一谈或全局替换。

## 根目录结构

这是整理后的真实目录。只展开协作和构建需要关注的层级，不把缓存、库文件和全部历史版本挤进树状图。

```text
Shell/
├── Agent.md                         # 当前项目工作说明
├── CLAUDE.md                        # 指向本说明；旧版说明已归档
├── update.txt                       # 用户提供的更新日志原文
├── source/                          # 当前 Android Git 仓库，唯一开发入口
│   ├── .git/                        # 私有仓库历史与 LFS
│   ├── Agent.md                     # 本说明的仓库副本
│   ├── SOURCE-146.md                # 当前发布源码说明
│   ├── classic/
│   │   ├── stable-src-1.1.9/        # 当前 APK 底座，目录名是历史遗留
│   │   │   ├── AndroidManifest.xml
│   │   │   ├── smali/               # 原有 Activity、网络与桥接入口
│   │   │   ├── smali_classes2/
│   │   │   ├── assets/              # 网页脚本、提示词与 Gecko 扩展
│   │   │   ├── lib/                 # native 库
│   │   │   └── res/
│   │   ├── stable-module-src/       # Java 扩展源码
│   │   │   └── com/local/deepseekshell/
│   │   ├── stable-module-build/     # 编译生成物，不作源码编辑
│   │   ├── vendor/shizuku/          # 依赖与许可
│   │   ├── tests/                   # Node、Java、浏览器和原生回归
│   │   │   └── native-ui/           # Gradle/Robolectric 测试工程
│   │   ├── build-1.2.0-variant.ps1   # 渠道/版本构建入口
│   │   └── build-stable.ps1          # 底层测试、编译、封装和签名
│   ├── build/          -> ../build
│   ├── Web/            -> ../Web
│   └── files-form-user/ -> ../files-form-user
├── Web/                             # 官网、更新、人设市场、反馈及部署 QA
├── build/
│   ├── release/                     # 用户明确要求上架的已发布产物
│   │   └── 1.2.0-dev-4-v146/         # 原官网 APK 与本次发布验证资料
│   ├── .temp/                       # 本地构建、测试包；不表示已发布
│   ├── history/                     # 历史校验、日志、截图与补丁样本
│   └── .signing/                    # 原签名私有材料；不移动、不入库
├── files-form-user/                 # 用户给出的图片、样式和提示词参考
├── prompt/                          # 原始提示词资料；运行时使用 assets 副本
├── reference/
│   └── open-web-cakumi/              # 记忆设计参考，不是本应用构建入口
├── archive/
│   ├── classic/                     # 旧 classic 工作副本及其原始结构
│   ├── offline-src-1.0/             # 旧 1.0 离线源码
│   ├── analysis-output/             # 原始反编译和分析结果
│   ├── original-apks/               # 原始 APK 样本
│   ├── scripts/                     # 旧安装、清理脚本
│   ├── generated/                   # 根目录旧 DEX 等零散生成物
│   └── logs/                        # 根目录原 JVM 崩溃和重放日志
├── docs/
│   ├── history/CLAUDE-original.md    # 原旧版说明，保留原文
│   └── PROJECT-LAYOUT.md            # 本次移动清单与校验说明
├── temp/                            # 临时实验、诊断材料，按任务命名
│   └── github-dev4-source/ -> ../source
├── classic/ -> archive/classic      # 仅供历史脚本使用的兼容链接
├── .tools/ -> ../.tools             # 共享工具路径，目标在安卓工具目录
└── .debug/                          # 运行期诊断记录
```

- 上图中的箭头均为目录 Junction，不是第二份源码。旧的 `temp/github-dev4-source` 路径继续可读，但新命令和编辑器统一使用 `source`。
- `source/classic/offline-src-1.1.0`、`source/classic/server-handoff` 仍链接到归档副本；它们不是当前 APK 的构建输入。
- `build` 中原有 keystore、`.signing` 及私有状态目录保留原位置；树状图不列出密钥文件名或内容。历史记录只归类、不删改内容。
- `build/release/1.2.0-dev-4-v146/DSShell-v1.2.0-dev-4-v146.apk` 是从已发布官网取回、按原发布 SHA-256 验证的 APK，未重新发布或覆盖线上文件。
- 用户的原始资源保留在 `files-form-user`、`prompt`；不要仅因名称或年代删除。
- 各历史验收报告中的绝对路径反映当时位置；归档后的实际位置见 `docs/PROJECT-LAYOUT.md`。新报告写当前路径。
- 不递归清空 Junction、`source` 或整个 `temp`，也不要运行归档清理脚本来“整理”现有项目。

## 功能修改入口

| 功能 | 主要位置 |
| --- | --- |
| API 会话、发送、删除、恢复与持久化 | `assets/adapter.js`、`protocol.js` |
| 官网注入、附件与单轮工具处理 | `assets/official.js` |
| 工具协议、调度与前端桥接 | `assets/skill-runtime.js`、`protocol-guard.js`、`bridge.js` |
| 原生 API 请求与 HTTP 错误 | `AgentApiRequest.java`、`ApiHttpErrors.java` 及既有 smali 请求构造器 |
| 本地工具、权限、Root/Shizuku | `LocalTool*.java`、`ShellControlService.java`、`ToolSessionAuthorization.java` |
| 工具进度通知与悬浮提示 | `ToolRunService.java`、`LocalToolOverlay.java`、`LocalToolPresentation.java` |
| 悬浮设置、关于、导出与主题 | `FloatingSettings.java`、`AboutContent.java`、`DataManagementActivity.java`、`ShellPage.java`、`ShellTheme.java` |
| 记忆、摘要、关系、向量与星图 | `Memory*.java`、`assets/skill-runtime.js`、`adapter.js` |
| 人设市场与用户人设 | `Market*.java`、`Persona*.java`、`Information*.java` |
| 预注入提示词与附件 | `BuiltinPromptResources.java`、`Prompt*.java`、`assets/builtin_prompt_*` |
| 思考展示与聊天美化 | `assets/appearance.js`、`beauty*.js`、`beauty.css`、Gecko 扩展 |
| 官方 API 搜索/抓取 | `DeepSeekWebSearch.java` 与前端工具流程 |
| 更新与反馈 | `UpdateCheckListener.java`、`ApkUpdate*.java`、`FeedbackApi.java`、`AppFeedback.java` |

表中 `assets/` 均指 `classic/stable-src-1.1.9/assets/`，Java 类均位于 `classic/stable-module-src/com/local/deepseekshell/`。修改前检查实际调用链，不能只改未使用的同名旧文件。

## 现有产品约定

- 设置目录保留原悬浮面板。关于使用近全屏圆角弹窗；人设市场、记忆、SKILL、本地工具、信息设置及数据管理使用同样的圆角窗口，宽 92%、高 94%（左右各 4%、上下各 3% 留白）、32dp 圆角、X 关闭。内页返回与关闭分开，不重载底层聊天。
- 原生悬浮设置和详情跟随网页检测到的深浅主题；深色为黑底、白/银文字，切换 220ms，保留输入和页面状态。新建窗口读取最近主题，系统关闭动画时直接应用终态。聊天美化头像不能被应用背景的透明化规则清除。
- 设置页面滞留功能已移除；`SettingsRetention.java` 是兼容既有二进制调用的空实现，不要看到类名就恢复功能。
- 美化以用户提供的聊天样式为依据，只修改消息展示，不重做发送框。头像、名称和思考展开布局需一起检查。
- 思考展示有预览、完全展开、完成收起三态；展示状态与模型 API 是否启用思考是不同层次，不能仅隐藏思考文本来实现关闭思考。
- API 工具支持可停止的多轮调用，每轮最多 5 个，整批返回后再请求模型；官网模式只支持一轮工具调用及最终回答。中间过程与最终回答分开投影，失败在悬浮提示中说明，不重复执行有副作用的工具。
- 本地工具按现有能力模块开关和权限状态工作，不在首次启动索取全部权限。保留逐次确认及用户明确选择的本次会话授权，不能把一次同意变成永久授权。
- 记忆默认按对话隔离，首次附带快照，内容改变后再附带；不要默认混入其他对话或全局记忆。
- 自动摘要复用当前 API 模型，每个对话先确认；官网无 API 时不自动摘要。向量支持内置云端服务和自配云端 API，本地附属包仍为灰色预留，未实现 Rerank。
- 保留会话、记忆、提示词、SKILL 和迁移数据。不得用卸载、清数据或删除存档掩盖持久化问题。
- 提示词使用用户原文件和指定名称、顺序、附件方式；保留署名，不擅自重写内容。

## 编码与协作方式

- 动手前说明假设和成功标准。多步骤任务先给简短计划及每一步的验证方式；影响实现的歧义先询问，不默默猜测。
- 发现代码矛盾或逻辑不一致，及时暂停并向用户澄清；若有明显更简单的方案，先说明。
- Bug 先建立能复现问题的用例，再修到通过；校验改动覆盖异常输入；重构需保留原有测试行为。
- 最小相关修改，沿用目标文件现有缩进、换行和命名。不顺手格式化大型 JS/smali，不重构正常模块，不为未来需求增加抽象。
- 只删除本次改动导致的无效导入/变量；原有死代码先记录，不擅自清理。
- 工作树的原有修改和未跟踪目录属于用户。提交前逐项审查 diff，不覆盖其他对话正在修改的文件。
- 不提交 APK、缓存、签名材料、账号、聊天内容或 API Key。不要读取/输出签名密码；已有本地签名流程可以使用，不能更换发布证书。
- native 库 `*.so` 和 Gecko `*.ja` 使用 Git LFS；新机器需正确拉取 LFS 内容，不能将指针文本打包为库文件。

## 构建

以下命令从 **Git 源码根目录** 执行。当前机器依赖：

- Windows PowerShell；Node.js；Git/Git LFS；Python 用于部分 QA。
- PATH 中 Java 为 `D:\Bellsoft\JDK25\bin\java.exe`；Robolectric 测试使用 `D:\Bellsoft\JDK21`。
- Android SDK：`J:\Android\sdk`；编译 stub：`platforms/android-37.0/android.jar`；Build Tools：`36.0.0`。
- apktool：`C:\Users\Administrator\特区\逆向\安卓\.tools\apktool_3.0.3.jar`，构建脚本通过 `Shell/.tools` 目录链接解析。
- Gradle：`D:\Gradle\wrapper\dists\gradle-9.5.0-bin\bvnork1r7n8i6kp5cnkibsc9q\gradle-9.5.0\bin\gradle.bat`。
- 签名使用已有本地私有材料，不在 Git 中；换机器必须另行配置。

```powershell
Set-Location 'C:\Users\Administrator\特区\逆向\安卓\Shell\source'
powershell -NoProfile -ExecutionPolicy Bypass -File .\classic\build-1.2.0-variant.ps1 `
  -Channel dev -VersionCode 146 -VersionName '1.2.0-dev-4'
```

默认本地输出：`Shell/build/.temp/DeepSeek-Shell-Free-v1.2.0-dev-4-v146.apk`，默认路径会创建父目录。自定义输出使用 `-OutputApk`，确认目标父目录存在。仅在用户明确要求发布且包已验收时，将准确产物归档到 `build/release/<版本>/` 并交接官网；测试包不能冒充发布包。

必须通过 variant 入口传递版本和渠道。底层 `build-stable.ps1` 的默认参数仍是历史 Dev-3 / 144；源码 Manifest 也保留历史基线。variant 会暂改 Manifest、构建后恢复原字节；最终身份以 `aapt2 dump badging` 为准，不能只改关于页版本文字。

本机构建曾发生 Windows 提交内存不足；采用串行构建。必要时在当前构建进程设置：

```powershell
$env:JAVA_TOOL_OPTIONS = '-Xms16m -Xmx256m -XX:+UseSerialGC -XX:ActiveProcessorCount=2 -XX:ReservedCodeCacheSize=48m -XX:CompressedClassSpaceSize=48m'
```

不要为缓解构建内存擅自关闭用户应用。并发构建会共享中间目录和 Manifest，禁止同时运行两次。

## 测试与验收

- variant 构建会执行源码约束、Node 回归、人设市场 HTTP/验证、更新策略及 Java 检查；失败先解决，不跳过门禁交付。
- 单独运行 Node 回归时先进入 `classic`，部分测试依赖这里作为工作目录，例如 `node tests/api-session-delete.test.js`、`node tests/dev4-beauty.test.js`。
- 原生测试工程为 `classic/tests/native-ui`；中文路径下普通 Gradle Test Worker 曾启动失败，使用现有 JavaExec 任务：`layoutProbe`、`localToolProbe`、`promptProbe`。
- 低内存原生布局测试命令如下；测试其他范围时更换最后的任务名，按实际修改选择，不为纯文档改动重打 APK。

```powershell
& 'D:\Gradle\wrapper\dists\gradle-9.5.0-bin\bvnork1r7n8i6kp5cnkibsc9q\gradle-9.5.0\bin\gradle.bat' `
  -p classic/tests/native-ui -g "$PWD\classic\tests\native-ui\.gradle-home" `
  '-Dorg.gradle.java.home=D:/Bellsoft/JDK21' `
  '-Dorg.gradle.java.installations.paths=D:/Bellsoft/JDK21' `
  '-Dorg.gradle.jvmargs=-Xms16m -Xmx160m -XX:+UseSerialGC -XX:ActiveProcessorCount=2 -XX:CompressedClassSpaceSize=32m -XX:ReservedCodeCacheSize=32m' `
  -PprobeHeap=160m --no-daemon --max-workers=1 --console=plain layoutProbe
```

- 浏览器夹具和模拟 HTTP 只证明对应环境的行为；Robolectric 不是手机测试。只有实际 ADB 安装、启动、交互和日志证据才能称为设备验收。
- 使用 MuMu/手机前先查 `adb devices -l`。覆盖安装保留数据；未连接设备就明确报告，不编造安装或真实模型请求结果。账号未登录时按用户约定停止账号内测试。
- 包验收包括：包名/版本/标签、原证书 v2/v3 签名、16 KiB 对齐、ZIP CRC、DEX 校验、必需资源、无旧 profile/测试残留。构建已调用 `ApkPackagingCheck.java` 与 `ApkDevReleaseCheck.java`。
- 146 已有完整构建门禁、58 项原生布局测试及公网完整下载校验通过的记录，但该轮没有设备安装或真实认证模型推理；不能将其描述成“所有功能无 Bug”。
- 当前证据：`Shell/build/release/1.2.0-dev-4-v146/DeepSeek-Shell-Free-v1.2.0-dev-4-v146-{release.json,verification.md,public-verification.json}`；网站记录：`Shell/Web/qa/dev146-sessionfix-20261023/REVIEW.md`。
- 2026-10-23 目录整理后，已从 `source` 完整构建 Dev-4 / 146，现有门禁、ZIP/DEX 和签名检查通过；记录见 `Shell/docs/PROJECT-LAYOUT.md`。本次没有另做手机实测，也没有重新部署。

## 服务接口与部署

| 用途 | 当前入口 |
| --- | --- |
| 官网 | `https://shell.nixer.top/` |
| Dev 更新 | `GET https://shell.nixer.top/dev/api/v1/updates/check` |
| Stable 更新 | `GET https://shell.nixer.top/api/v1/updates/check` |
| Dev 元数据 | `GET https://shell.nixer.top/dev/release.json` |
| 人设市场 | `https://shell.nixer.top/market/api/v1` |
| 内置向量服务 | `POST https://shell.nixer.top/embedding/v1/embeddings` |
| 用户反馈 | `POST https://shell.nixer.top/dev/api/v1/feedback` |

- 更新路径是复数 `updates/check`。现有客户端使用 `channel`、`packageName`、`versionCode`、`versionName`，可带 `hotPatch`；不要照搬早期方案里的参数名。
- 内置向量服务模型 `embeddinggemma-2`，无需 Bearer；客户端 250 秒预算，失败回退本地检索。自配向量 API 使用用户专用配置，不能把聊天 Key 自动发给内置服务。
- 人设市场使用独立 Cookie 会话及写操作 CSRF，不是 Bearer/OAuth 登录；以当前服务契约为准。
- 反馈仅发送用户填写的 `message`，不附加 Key、日志或聊天；HTTP202 只表示已入队，不表示邮箱已收到。
- Android 新稳定包计划是 `com.nixer.deepseekshell`，当前线上遗留稳定版仍为 `com.local.deepseekshell.offline` / `1.1.9-fix-8` / 139。不要把计划中的身份误写为已经发布。
- 默认交付 Dev，未被要求不得更改 Stable。上线时联系负责“官网”的现有对话，交接本次完整 APK 的绝对路径、字节数、SHA-256、包名、版本、证书摘要、源码提交、原文更新日志和验收边界。不要发送密钥。
- 发布先保存 Stable/Dev/相关服务基线，再临时上传、远端核对完整大小及哈希、发布不可变文件，最后原子切换 Dev 元数据。并发指针或配置变化时先停止写入并核对，不覆盖他人部署。
- 发布后检查：旧版本获取目标版本、当前/更高版本无更新、错误渠道/包名拒绝、HEAD、Range、完整 HTTPS 下载 SHA-256、Stable 基线。不能以“已交接”代替“已上线”。
- 当前发布为完整 APK，资源补丁列表为空。虽然存在热补丁代码与历史设计，不代表已部署完整的签名补丁/回滚体系，不能未经核实宣称支持。
- 交付说明区分静态检查、模拟响应、浏览器、原生测试、设备测试与公网验证，并给出产物和记录的真实路径。
