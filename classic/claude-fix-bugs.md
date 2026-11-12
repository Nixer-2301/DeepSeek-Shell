# claude-fix-bugs.md — 三处问题修复交接

日期：2026-11-12（本次会话）
定位依据：`C:/Users/Administrator/特区/逆向/安卓/Shell/check.md`
任务来源：用户 `/goal 修复或者改进这三处`（两个后端问题 + 一个前端问题）

本次只做了代码修改和自动化测试验证（Node + Robolectric），**没有做 ADB 实机验证**，没有执行完整构建，没有提交/推送。下面按问题列出根因、改了什么、测什么、还要验什么。

---

## 问题 1：工具调用多轮逻辑（API 模式 + 官网模式）

### 用户反馈的现象
- 官网模式：模型多轮调用工具时，客户端只认第一次回复为"最终回复"；从别的客户端能看到模型确实产生了第二次回复，但本客户端收不到、不触发工具、也不把结果发回模型。
- API 模式：到后台后工具弹窗一闪就关闭并执行失败，并"触发了后来一系列动作"。
- 期望流程（API 和官网统一）：用户发消息 → 模型思考 → 用 `<tool_call>`（原文如此）标签触发客户端工具 → 客户端执行并展示"正在调用工具" → 结果回传模型 → 模型继续思考 → (a) 直接给最终回答，或 (b) 继续调用工具；**第 4 轮**时把工具结果连同提示语"工具调用单轮最多5次，你还有一次机会，使用后请停止或下一轮继续"一起返回。

### 根因（代码层面确认的部分）
1. `official.js` 的 `capture()` 在工具轮次和隐藏续接请求进行时，**不往前端发任何 keepalive 字节**（API 模式的 `adapter.js` 有，官网模式没有）。前端的空闲看门狗很可能因此判定连接已完成，于是只接收第一轮回复，第二轮即便服务器真的返回了也不会被当前客户端看到——这正对应"别的客户端能看到第二次回复，本客户端收不到"。
2. 协议标签解析器 `ToolProtocol.parse()` 原来只认 `tool_use`/`tool_step`/`final_answer`，不认用户附件里提到的 `tool_call`，模型如果用了这个别名会被当成"无协议"，直接把整段当最终回答，后续工具链路不会启动。
3. 原来的"失败即终止"判断过于宽泛：`skill-runtime.js`/`official.js` 原逻辑是 `results.some(v=>!v.ok)` 就整体转入 `finalOnly`，一次普通的查找失败（比如技能不存在）也会直接把整条工具链路判死，模型无法换个方式继续，这与"模型继续思考并决定是否继续"的预期不符。
4. 协议和两条执行路径都**没有轮次上限**，`builtin_skill_system.txt` 原文甚至写"无固定轮数限制"，与用户想要的"最多 5 轮、第 4 轮提醒"完全相反。

### 改动
| 文件 | 改动点 |
|---|---|
| `stable-src-1.1.9/assets/protocol.js` | `ToolProtocol` 新增 `maxRounds:5`、`roundNotice`（第4轮提醒文案）；`continuation()` 增加 `round` 参数，第4轮附加提醒、第5轮强制 `final_only`；新增 `ToolProtocol.halts(results)` 区分"必须终止的失败"（用户拒绝/取消/可能已有副作用）和"可以换个方式继续的失败"（普通查找失败）；`parse()` 的标签正则加入 `tool_call` 作为 `tool_use` 的别名（开闭标签需配对一致，流式半截标签也按原逻辑挂起等待）；`instructions` 文案同步更新。 |
| `stable-src-1.1.9/assets/skill-runtime.js` | `localTurn`/`webTurn` 都加了 `rounds`/`toolRounds` 计数和 5 轮上限：超限后不再真的执行工具，直接把"已达上限"写入工具结果让模型收到并被迫用 `final_answer` 收尾；`finalOnly` 的判定改用 `T.halts(...)`；`modeNote`、`webPolicy` 文案同步更新；`updateStatus()` 的"正在调用工具…"状态文字加了"（第 N/5 轮）"。 |
| `stable-src-1.1.9/assets/official.js` | `officialToolTurn()` 同样加 5 轮上限和"超限不执行、强制收尾"逻辑；`finalOnly` 判定改用 `P.ToolProtocol.halts(...)`；**`capture()` 的 fetch 流（`TransformStream.flush`）和 `EnhancedXHR`（`readyState` 停在 3 的分支）都加了 `KEEPALIVE`/`KEEPALIVE_MS=10000` 的心跳**，在等待工具结果/隐藏续接请求期间持续往前端吐 `: shell-keepalive\n\n`，避免被判定为已完成。 |
| `stable-src-1.1.9/assets/adapter.js` | API 模式的工具阶段不再跟着原始 `signal` 一起 abort（只有 `stop_stream`/显式取消才会打断工具），避免渲染层临时掉线把正在跑的工具一起打断；`fetch` 包装里的 `controller.enqueue/close/error` 包了 `try/catch`，流关闭竞态不再抛未捕获异常。 |
| `stable-src-1.1.9/assets/protocol-guard.js` | 兜底清理器的标签识别同步加上 `tool_call` 别名。 |
| `stable-src-1.1.9/assets/builtin_skill_system.txt` | 更新说明：标签支持 `tool_call` 别名；每条用户消息最多 5 轮，第4轮提醒文案，第5轮必须收尾；失败分"可继续"和"必须停止"两类说明。 |

### 测试
- 新增 `tests/tool-rounds-flow.test.js`：覆盖
  - `<tool_call>` 别名解析（含流式半截、开闭不匹配应挂起）；
  - API 模式第4轮提醒文案、第5轮之后强制 `final_only`、超限调用不被执行且提示"上限"；
  - 非终止性失败（查找失败）允许模型继续调用其它工具，终止性失败（用户拒绝）直接结束；
  - 官网模式真实多轮往返（含 `<tool_call>` 出现在第二轮）、`skill_read` 仍走原有"等待用户点击附件"分支；
  - 官网模式超过 5 轮会被强制收尾；
  - 官网 keepalive：工具执行期间前端能收到 `: shell-keepalive`；
  - API 模式下传输层中断（XHR abort / 页面短暂不可见）不会打断正在执行的工具。
  - **已验证**：该测试在修复前的 `skill-runtime.js`/`official.js`/`protocol.js`/`adapter.js` 上全部会失败（用临时目录套用修复前快照跑过一遍），修复后全部通过。
- 同步更新了 `tests/dev4-agent-rounds.test.js`（原来断言 8 轮不限，改成 5 轮上限）、`tests/api-web-search.test.js`（联网搜索的"budget"用例原断言 8 轮，改成 5 轮 + 第4轮提醒 + 超限不执行）。
- 全量跑 `source/classic/tests/*.test.js`：41 个全过，唯一失败的 `prompt-turn-before.test.js` 是需要外部基线 APK 的无关用例（`BASELINE_APK` 环境变量），与本次改动无关，改动前后状态一致。

### 还没验证的部分
- **没有用真机/模拟器跑一次真实的多轮官网对话**，确认 keepalive 心跳在真实 SSE 流下确实能撑住官网前端的空闲判定（Node 测试里的 "watchdog" 行为是我们自己猜测并构造的场景，不是官网真实前端代码）。
- 没有验证模型在真实场景下是否真的会用 `<tool_call>` 这个标签（这是用户原话提到的格式，但 `builtin_skill_system.txt` 里主格式仍是 `<tool_use>`，`tool_call` 只是兼容别名）。

---

## 问题 2：API 模式后台工具失败

### 用户反馈的现象
- 工具在弹出弹窗后一瞬间关闭并执行失败，且"触发了后来一系列动作"。

### 根因
`LocalToolBridge.java` 原来用 `Activity.hasWindowFocus()` 作为唯一的"是否在前台"判据：
- `confirm()` 里：`if(!job.owner.hasWindowFocus()){...走悬浮窗分支...}`
- `handleMessage()` 里：`if(!activity.hasWindowFocus()&&!LocalToolOverlay.allowed(activity))throw ...`（已删除）

但 `hasWindowFocus()` 在 Activity **仍是最前台**时也会短暂变 false（WebView/GeckoView 内部渲染、系统输入法、短暂的系统浮层等都可能导致焦点抖动）。一旦抖动发生，旧代码立刻判定"已切到后台/跨应用"，走悬浮窗确认分支；如果用户没授予悬浮窗权限（`SYSTEM_ALERT_WINDOW`，默认大概率没给），`LocalToolOverlay.show()` 会同步抛异常——这正好对应"弹窗一闪就关闭并执行失败"：弹窗可能根本没显示出来，或者显示的瞬间就因为异常被判失败。

### 改动（`LocalToolBridge.java` / `ToolRunService.java`）
- 新增 `LocalToolBridge.visible(Activity a)`：优先读 Activity 的 `foreground` 字段（真正的前后台生命周期状态，`MainActivity.onPause/onResume` 维护），读不到才回退到 `hasWindowFocus()`。
  ```java
  static boolean visible(Activity a){try{Object value=LegacyBackupMigration.field(a,"foreground");if(value instanceof Boolean)return (Boolean)value||a.hasWindowFocus();}catch(Exception ignored){}return a.hasWindowFocus();}
  ```
- `confirm()` 里悬浮窗分支的判断从 `!job.owner.hasWindowFocus()` 换成 `!visible(job.owner)`；`handleMessage()` 里原来的硬性 `throw new Exception("请返回 Shell 后调用…")` 已删除。
- 新增 `awaitVisible(Job job, boolean overlay)`：如果 Activity 真的不在前台（`visible()` 为 false）且不允许用悬浮窗（或 `overlay=false`，用于 `ask_user` 这类没有悬浮窗版本的交互），**等待用户切回前台**（最多 120 秒，每 300ms 轮询一次 `job.check()`），而不是立刻报错失败。等待期间通过 `ToolRunService.awaitingReturn(activity, true/false)` 把通知文案临时改成"需要你确认操作：请返回 Shell"，结束后恢复原文案。
- `ToolRunService.java`：`run.background`、`showOverlay` 的判定都从 `hasWindowFocus()` 换成 `LocalToolBridge.visible(a)`；`tool-run-finish` 里只有**出错**时才 `bringBack(a)`（把 App 拉回前台），成功完成的后台工具不再强行打断用户正在做的其他事情。

### 测试
- 新增 Robolectric 回归测试 `tests/native-ui/.../InformationSettingsTest.java` 的 `dangerousConfirmShowsDialogWhenForegroundEvenIfWindowFocusFlickers`：
  - 构造一个 `foreground=true` 但 `hasWindowFocus()` 返回 `false`、且未授予悬浮窗权限的 Activity 场景；
  - 验证 `LocalToolBridge.confirm()` 仍然正常弹出 `AlertDialog`，而不是落入悬浮窗分支抛异常。
  - **已验证**：临时把 `LocalToolBridge.java`/`ToolRunService.java` 换回修复前的版本跑这个测试，确实失败并报错 `losing only window focus while still frontmost must still show the confirm dialog...`；换回修复后的版本，测试通过。
- 跑了三个 Robolectric 任务（`layoutProbe`/`localToolProbe`/`promptProbe`），分别 68/58/84 个用例全过（`localToolProbe` 的 58 含新增的这个回归测试）。

### 还没验证的部分
- **没有用真机验证**：
  - 真机上"短暂失焦但仍前台"的场景是否真的触发（比如弹出输入法、切换到分屏另一侧等），以及这套修复是否真的能消除用户描述的"弹窗一闪而过"问题；
  - `awaitVisible` 等待用户切回前台期间，通知文案的实际展示效果；
  - `bringBack()` 只在失败时触发之后，成功完成的后台工具的实际用户体验（比如通知是否及时、点击通知后能否正确跳回）。
- 没有排查"后来一系列动作"具体指什么（用户原话比较模糊），这次修复的假设是：失败 → `tool-run-error` → 模型被迫 `finalOnly` 收尾 → 完成通知 + `bringBack` 拉回前台，这条链路本身没改，只是让"失败"这一步不再被误判触发。

---

## 问题 3：附件发送速度（现做现发太慢）

### 用户反馈的现象
- 每次发消息都要先准备/上传附件再等模型回复，整体约 5 秒，尤其新对话、多附件场景慢；用户建议"长期不变的内容"（比如用户不能编辑的预注入提示词模板）应该提前准备好，直接作为附件填入，目标是附件准备 1–2 秒 + 模型回复最多约 3 秒。

### 根因
`protocol.js` 的 `Preinjection.prepare()`（首轮预注入）和 `official.js` 里"每条消息"的附件上传（工具说明/记忆快照/撤回原文/本次提示词文件）都是**严格串行**：一个个 `await deps.uploadExtra(...)`，每个官网文件上传还要轮询 `fetch_files` 状态（固定 500ms 间隔），叠加起来就是现做现发慢的主因。而且这些内容（模板、命令说明）在同一账号/会话下短时间内几乎不变，之前没有任何缓存或预取机制。

### 改动
| 文件 | 改动点 |
|---|---|
| `stable-src-1.1.9/assets/protocol.js` | `Preinjection.prepare()` 里模板文件和各说明文件改成 `Promise.allSettled` 并发上传，仍按 `seedFilenames` 固定顺序写回 `record.files`，失败重试语义、at-most-once 语义都保留（`checkpoint` 仍在每一步后落盘）。 |
| `stable-src-1.1.9/assets/official.js` | 1) `uploadToolFile` 轮询间隔从固定 500ms 改成指数退避（120ms 起步，×1.6 递增，上限 500ms），减少小文件场景的固定等待；2) 新增"空闲预热"机制：`warmed`（Map，按 `scope+内容SHA-256` 做键，30 分钟 TTL）+ `prewarm(files)`（后台悄悄上传，不阻塞任何用户操作）+ `warmNext(session)`（在新建会话、账号确认、每次工具回合结束后的空档触发一次预热，拉取当前的模板/命令说明/记忆快照提前传好）；3) `uploadSeed()` 改成先查 `warmed` 缓存（`takeWarm`，会做一次新鲜度校验），命中就直接复用文件引用，不再重新上传；4) 每条消息的"持久化提示词"附件和 `finishPrepare()` 里的本次提示词文件、`attachChangedCommands`/`attachChangedMemory`/`attachWithdrawn` 三步也改成并发跑（`Promise.allSettled`），而不是依次 `await`；5) 账号切换（`setScope`）时清空并中止所有预热中的上传，避免跨账号复用文件引用。 |

### 测试
- 新增 `tests/attachment-speed.test.js`：
  - 验证首轮三个种子文件（模板、命令说明、记忆）确实是并发上传（同时在途请求数 ≥ 3），且最终顺序仍严格匹配 `P.seedFilenames`；
  - 验证新建会话后空闲一段时间，三个文件会被提前（预热）上传；随后真正发送消息时，不再产生新的上传请求，而是直接复用预热好的文件引用。
  - **已验证**：该测试在修复前的 `protocol.js`/`official.js` 上确实失败（"template, commands and memory upload concurrently (max in flight 1)"），修复后通过。
- 全量 Node 测试：41 个全过（同问题1的无关失败项）。

### 还没验证的部分
- **没有做真实网络环境下的耗时测量**（Node 测试用的是模拟延迟，不代表真机/真实服务器的实际耗时），用户要的"1–2 秒附件 + 3 秒回复 ≈ 5 秒整体"目标**没有实测数据**，只是从"串行改并行 + 预热缓存"的角度做了结构性改进。
- API 模式（`adapter.js` 里 `host.importAttachment` 走的本机导入）本次**没有改动**——它走的是本机桥接导入而不是官网上传，原来就没有官网那种"轮询文件解析状态"的慢路径；如果 API 模式下附件慢的问题依然存在，需要另外排查（比如本机侧 `attachment-import`/`filesReady` 的耗时）。

---

## 问题 4：人设市场界面（前端，UI 优化）

### 用户反馈的现象
- 按钮太巨大，排版不合理（附截图）。

### 改动（`MarketUi.java` / `PersonaMarketActivity.java`）
- `MarketUi.java` 新增 `chip(Context, String, int minHeight)`：小号胶囊按钮（默认文字 13sp），用于替代原来处处使用的大号 `action()`（48dp 高、14sp 粗体）。
- `buildBrowse()`：
  - 顶部"发现人设/本地人设"从两个撑满高度的大按钮改成一个分段式小胶囊控件（`tabs` 容器，内部 3dp 内边距 + 18dp 圆角背景，两个 34dp 高的 `chip`）；
  - "新增本地人设"从占满一整行的大按钮降级为同一行右侧的小号"＋ 新增"胶囊（40dp 高）；
  - 排序筛选（最新/热门/下载最多）从撑满高度的 `action()` 改成内容自适应宽度的 32dp 胶囊，选中态用 `MUTED` 灰字替代原来未选中态的 `ACCENT` 蓝字（更接近"分段控件"的视觉层级），并在"本地人设"Tab 下整体隐藏（`sortRow.setVisibility`）；
  - "加载更多"同样换成胶囊按钮，居中显示而非撑满宽度；
  - Header 标题字号从 22sp 降到 19sp，内边距收紧；搜索框圆角/内边距收紧；网格列宽阈值从 304dp 降到 290dp（同屏可多塞一列）。
- `card()`：整体内边距、圆角、缩略图尺寸（48dp→42dp）、标题字号（17sp→15sp，改成单行）、作者/摘要/标签/底部文字的间距全部收紧；卡片操作区按钮改成等宽两个（原来"查看"占 2 份、"下载/使用"占 1 份，现在都是 1 份），并补上 `clickable()` 背景（原来 `cardAction` 只改了字号/内边距但没有重新设置背景色，看起来像"蓝字但没有胶囊底色"的半成品按钮，现已修正）。

### 保持不变（测试约束）
- `MarketUi.action()` 的 48dp minHeight、卡片操作区仍是卡片的最后一个子视图且按钮在索引 0/2、40dp 高、13sp 字号——这些是 `MarketLayoutTest`/`MarketFlowTest` 硬性断言的结构，没有改。
- Header 的返回/关闭/刷新/头像图标仍是 48dp 触控目标，搜索框的清空/搜索按钮结构（`search.getParent()` 的子视图索引 1/2）不变。

### 测试
- Robolectric `layoutProbe`（包含 `MarketLayoutTest`、`MarketFlowTest`）：68 个用例全过，包括字体缩放 1x/1.5x/2x、宽度 280/360/560 下卡片按钮不重叠、Header 在 320/360/600 宽度下不重叠且不越界等断言。
- `source-invariants.ps1` 源码约束检查通过（`MarketUi.icon(this, "back"/"clear"/"search"` 等必须字符串仍都在）。

### 还没验证的部分
- **没有在真机/模拟器上截图确认实际视觉效果**，只验证了 Robolectric 测的几个关键尺寸/不重叠断言和已有的像素快照路径（`build/snapshots/market-controls-141-revised.png`，由 `actualHeaderAndSearchFitSmallScreen` 测试生成，但我没有去比对这张图）。
- 没有重新审视官网版人设市场（`Shell/Web/newmarket/market`），check.md 明确说这次截图是 App 内原生市场，官网版不在本次范围内。

---

## 本次新增/修改的文件清单

**改动的产品代码**：
- `stable-src-1.1.9/assets/protocol.js`
- `stable-src-1.1.9/assets/skill-runtime.js`
- `stable-src-1.1.9/assets/official.js`
- `stable-src-1.1.9/assets/adapter.js`
- `stable-src-1.1.9/assets/protocol-guard.js`
- `stable-src-1.1.9/assets/builtin_skill_system.txt`
- `stable-module-src/com/local/deepseekshell/LocalToolBridge.java`
- `stable-module-src/com/local/deepseekshell/ToolRunService.java`
- `stable-module-src/com/local/deepseekshell/MarketUi.java`
- `stable-module-src/com/local/deepseekshell/PersonaMarketActivity.java`

**新增测试**：
- `tests/tool-rounds-flow.test.js`
- `tests/attachment-speed.test.js`
- `tests/native-ui/src/test/java/com/local/deepseekshell/InformationSettingsTest.java`（新增一个测试方法 + 一个测试用 Activity 子类）

**为适配新行为更新的既有测试**：
- `tests/dev4-agent-rounds.test.js`（8 轮 → 5 轮）
- `tests/api-web-search.test.js`（8 轮 budget 测试 → 5 轮 + 第4轮提醒 + 超限不执行）

## 验证汇总

| 验证方式 | 结果 |
|---|---|
| `node tests/*.test.js`（41 个文件） | 40 过，1 个无关失败（`prompt-turn-before.test.js` 需要 `BASELINE_APK` 环境变量指向外部基线 APK，与本次改动无关） |
| Robolectric `layoutProbe` | 68 个用例全过 |
| Robolectric `localToolProbe` | 58 个用例全过（含新增回归测试） |
| Robolectric `promptProbe` | 84 个用例全过 |
| `tests/source-invariants.ps1` | 通过 |
| 新增测试在"修复前代码"上的回归验证 | `tool-rounds-flow.test.js`、`attachment-speed.test.js`、`InformationSettingsTest` 新用例均已逐一确认：套用修复前的文件快照会失败，套用修复后的文件会通过 |
| **ADB 真机验证** | **未做** |
| **完整构建（`build-1.2.0-variant.ps1`）** | **未做** |
| **提交/推送** | **未做**（working tree 还是用户原有的 ~90 个未提交文件 + 本次改动，没有 `git add`/`git commit`） |

## 建议的下一步

1. 用 `build-1.2.0-variant.ps1` 跑一次完整构建，装到真机或模拟器上，重点验证：
   - 一次需要 4～5 轮工具调用的真实对话（API 和官网各试一次），确认"第4轮提醒 + 第5轮强制收尾"的措辞和时机符合预期；
   - 把 App 切到后台、再触发一次危险工具调用，确认确认弹窗/悬浮窗逻辑符合预期，不再"一闪而过"；
   - 新对话首条消息的实际耗时，对照用户提出的"1–2 秒附件 + 3 秒回复"目标；
   - 人设市场页面在真实设备上的视觉效果。
2. 如果确认没问题，再决定是否要提交（`git add` 指定文件，不要用 `git add .`，commit message 需按 `CLAUDE.md` 的要求）。
3. 这次没有处理、也不在 check.md 范围内的：官网版人设市场前端（`Shell/Web/newmarket/market`）、API 模式本机附件导入路径的耗时（如果后续发现 API 模式附件也慢，需要单独排查 `bridge.js` 的 `attachment-import`/`filesReady`）。
