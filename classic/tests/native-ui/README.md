# Shell 原生布局与流程回归

这是 Robolectric JVM Android 沙盒，不是 ADB、模拟器或实体手机实测。
测试真实 `MarketUi` 和 `PersonaMarketActivity` 的控件/点击处理，HTTP 仅发到 localhost fixture。
不调用 Activity.onCreate 的线上初始请求，不使用真实账号，不写服务端，不清应用数据。

- `MarketLayoutTest` 保留旧控件测量，证明字符基线/内边距裁切；测试新图标居中、小屏、字体放大。
  使用 **NATIVE** 图形模式；LEGACY 的假字体测量不能作为裁切证据。
- `MarketFlowTest` 验证强制刷新绕缓存、连续点击、错误保留列表、429、自动验证、一次性 proof、
  登录失败保留输入、表单切换、过期刷新及认证限流。
- `build/snapshots/market-controls-142.png` 是 JVM 生成的控件预览。未载入 APK 的头像资源、状态栏，
  不能称为手机截图。日志只包含数值/布尔状态，不含密码、proof、Cookie 或用户内容。

先启动 debug 技能日志服务并创建 session。当前 `build.gradle` 的 `shell.debug.session` 对应
`shell-market-align-auth-b2356b`，日志写入 Shell/.debug。复用时更新 session ID。

Windows 中文路径下 Gradle shaded Test Worker 引导失败，提供 `layoutProbe` JavaExec 启动 JUnit。
依赖缓存位于本目录 `.gradle-home`，未进入 APK。此机器执行命令（从 Shell 根目录）：

```powershell
& 'D:\Gradle\wrapper\dists\gradle-9.5.0-bin\bvnork1r7n8i6kp5cnkibsc9q\gradle-9.5.0\bin\gradle.bat' `
  -p classic/tests/native-ui -g "$PWD\classic\tests\native-ui\.gradle-home" `
  '-Dorg.gradle.java.home=D:/Bellsoft/JDK21' '-Dorg.gradle.java.installations.paths=D:/Bellsoft/JDK21' `
  '-Dorg.gradle.jvmargs=-Xmx512m' --no-daemon --max-workers=1 --console=plain layoutProbe
```

SDK compile stubs 使用 J:/Android/sdk/platforms/android-37.0/android.jar；运行沙盒 SDK28，JUnit4.13.2、
Robolectric4.15.1。它是原生布局/交互回归，不验证特定厂商系统字体、输入法、安装器或线上登录。
