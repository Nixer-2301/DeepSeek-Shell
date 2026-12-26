param(
    [string]$SourceDir,
    [string]$ModuleSource,
    [int]$VersionCode = 131,
    [string]$VersionName = "1.1.9-dev-5",
    [string]$AppLabel = "DeepSeek Shell Free Dev"
)
$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$source = if ($SourceDir) { $SourceDir } else { Join-Path $root "offline-src-1.1.0" }
$module = if ($ModuleSource) { $ModuleSource } else { Join-Path $root "skill-module-src" }

function Assert-True([bool]$Condition, [string]$Message) {
    if (-not $Condition) { throw $Message }
}

$manifest = Get-Content -Raw (Join-Path $source "AndroidManifest.xml")
Assert-True ($manifest.Contains('android:versionCode="' + $VersionCode + '"')) "Expected versionCode $VersionCode"
Assert-True ($manifest.Contains('android:versionName="' + $VersionName + '"')) "Expected versionName $VersionName"
Assert-True ($manifest.Contains('android:label="' + $AppLabel + '"')) "Expected application label $AppLabel"
Assert-True ($manifest.Contains('android.permission.REQUEST_INSTALL_PACKAGES')) "APK installer permission is missing"
Assert-True ($manifest -match '<provider[^>]*android:exported="false"[^>]*android:grantUriPermissions="true"[^>]*ApkUpdateProvider') "APK provider must be private with explicit URI grants"
$updateCheck = Get-Content -Raw (Join-Path $module "com\local\deepseekshell\UpdateCheckListener.java")
Assert-True ($updateCheck.Contains('ApkUpdateManager.download') -and $updateCheck.Contains('ApkUpdatePolicy.read')) "Full APK download entry or validation is missing"
$apkUpdate = Get-Content -Raw (Join-Path $module "com\local\deepseekshell\ApkUpdateManager.java")
Assert-True ($apkUpdate.Contains('getPackageArchiveInfo') -and $apkUpdate.Contains('signers(own).equals(signers(target))') -and $apkUpdate.Contains('setInstanceFollowRedirects(false)')) "APK identity, certificate or redirect rejection is missing"

$main = Get-Content -Raw (Join-Path $source "smali\com\local\deepseekshell\MainActivity.smali")
$onboarding = Get-Content -Raw (Join-Path $module "com\local\deepseekshell\OnboardingOverlay.java")
$onboardingBackend = Get-Content -Raw (Join-Path $module "com\local\deepseekshell\OnboardingHostBackend.java")
$onboardingLogin = Get-Content -Raw (Join-Path $module "com\local\deepseekshell\OnboardingLoginActivity.java")
$backupMigration = Get-Content -Raw (Join-Path $module "com\local\deepseekshell\LegacyBackupMigration.java")
Assert-True ($onboarding.Contains('config.optString("key"') -and $onboarding.Contains('OnboardingStartPolicy.shouldShow') -and $onboarding.Contains('putString("step", "SPLASH")')) "Blank install must enter onboarding welcome while configured installs are gated"
Assert-True ($onboarding.Contains('!config.optString("key", "").trim().isEmpty()') -and $onboarding.Contains('.remove("model")')) "An unbound default API model must not be migrated as selected"
Assert-True ($onboardingBackend.Contains('"account-session"') -and $onboardingBackend.Contains('"access_token"') -and $onboardingBackend.Contains('"refresh_token"')) "Official account detection must use stored session credentials"
Assert-True ($onboardingLogin.Contains("/api/v0/users/current") -and $onboardingLogin.Contains("method:'GET'") -and $onboardingLogin.Contains("credentials:'same-origin'") -and $onboardingLogin.Contains('chat.is_muted') -and $onboardingLogin.Contains('mute_until')) "Official onboarding login must verify the read-only account and mute state"
Assert-True (-not $onboardingLogin.Contains('我已登录，返回初始化') -and -not $onboardingLogin.Contains("method:'POST'")) "Login completion must be automatic and must never send a chat message"
Assert-True ($backupMigration.Contains('hasLegacyBackup(Context context)') -and $backupMigration.Contains('!candidates(')) "Onboarding must skip when a legacy archive is discoverable"
Assert-True ($backupMigration.Contains('invoke(a,"k4",new Class<?>[]{boolean.class},Boolean.TRUE.equals(field(a,"api")))')) "Granting storage permission must not switch the active renderer to API mode"
if ((Get-Content -Raw (Join-Path $source 'assets\skill-runtime.js')).Contains('ShellToolsAgent')) {
    foreach ($handler in @('MainActivity$d.smali','i1.smali')) {
        $route = Get-Content -Raw (Join-Path $source ('smali\com\local\deepseekshell\' + $handler))
        foreach ($script in @('skill-runtime.js','oneshot-prompt.js')) {
            Assert-True ($route.Contains('"' + $script + '"')) "Local renderer route is missing $script in $handler"
        }
    }
}
$mainVisibleText = $main.Replace('\u79bb\u7ebf\u6a21\u5f0f', '').Replace('\u79bb\u7ebf\u7248', '')
Assert-True (-not $mainVisibleText.Contains('\u79bb\u7ebf')) "Main menu still exposes offline-mode copy"
$resume = [regex]::Match($main, '(?s)\.method public onResume\(\)V.*?\.end method')
Assert-True ($resume.Success -and -not $main.Contains('Lcom/local/deepseekshell/AutoBackup;')) "Automatic export is still wired to entry"
Assert-True ($resume.Value.Contains('UpdateCheckListener;->checkOnEntry')) "Entry update check was removed with automatic export"
Assert-True (-not (Test-Path -LiteralPath (Join-Path $module "com\local\deepseekshell\AutoBackup.java"))) "Automatic export implementation is still present"
Assert-True (-not (Test-Path -LiteralPath (Join-Path $module "com\local\deepseekshell\BackupProgressDialog.java"))) "Automatic export dialog is still present"
Assert-True ($main.Contains('legacy-owner') -and $main.Contains('api-sessions') -and $main.Contains('official-retention')) "Existing local migration is missing"
$migration = [regex]::Match($main, '(?s)\.method private prepareAccount\(Lorg/json/JSONObject;\)V.*?\.end method')
Assert-True ($migration.Success -and $migration.Value.Contains('if-nez v3, :cond_1') -and $migration.Value.Contains('if-eqz v3, :cond_1')) "Migration must skip existing targets and missing sources"
$memoryManager = Get-Content -Raw (Join-Path $module "com\local\deepseekshell\MemoryManagerActivity.java")
Assert-True ($memoryManager.Contains('importBackup') -and $memoryManager.Contains('restoreBackup')) "Manual backup import is missing"
$aboutContent = Get-Content -Raw (Join-Path $module "com\local\deepseekshell\AboutContent.java")
Assert-True (($aboutContent -match [regex]::Escape([string]$VersionCode)) -or ($aboutContent.Contains('getLongVersionCode()') -and $aboutContent.Contains('getPackageName()'))) "About page version is stale"
Assert-True (-not ($aboutContent -match 'offline')) "About page still advertises an offline edition"
$miui = Get-Content -Raw (Join-Path $module "com\local\deepseekshell\MiuiStyle.java")
Assert-True ([regex]::IsMatch($miui, 'setCornerRadius')) "MIUI rounded dialog style is missing"
$saveMethod = [regex]::Match($main, '(?s)\.method private synthetic Y1\(.*?\.end method')
Assert-True $saveMethod.Success "API settings save method was not found"
$saveText = $saveMethod.Value
$persist = $saveText.IndexOf('->v4(Lorg/json/JSONObject;)V')
$reload = $saveText.IndexOf('->k4(Z)V')
Assert-True ($persist -ge 0) "API settings are not persisted"
Assert-True ($reload -gt $persist) "API/official WebView is not rebuilt after persistence"

$toggle = [regex]::Match($main, '(?s)\.method public E4\(\)V.*?\.end method')
Assert-True $toggle.Success "Mode toggle method was not found"
$toggleText = $toggle.Value
Assert-True ($toggleText.Contains('const-string v2, "official"') -and $toggleText.Contains('const-string v2, "api"')) "Mode toggle does not switch both modes"
$enqueue = $toggleText.IndexOf('ModeSave;->enqueue(')
Assert-True ($enqueue -ge 0 -and $toggleText.IndexOf('->k4(Z)V') -gt $enqueue -and $toggleText.Contains('->disk:') -and $toggleText.Contains('->dataScope:')) "Mode toggle must enqueue the scoped save before rebuilding"
Assert-True (-not $toggleText.Contains('->v4(')) "Quick mode toggle must not wait for the archive lock"
$vaultSource = Get-Content -Raw (Join-Path $source "smali\com\local\deepseekshell\n1.smali")
Assert-True ($vaultSource.Contains('.implements Lcom/local/deepseekshell/ModeSave$Store;') -and $vaultSource.Contains('->writeIfCurrent(Ljava/lang/String;[BLjava/lang/Object;)V')) "Vault must route ordinary settings writes through mode save arbitration"
foreach ($mutation in @('writeIfCurrent','a')) {
    $body = [regex]::Match($vaultSource, "(?s)\.method public declared-synchronized $mutation\(.*?\.end method").Value
    $claim = $body.IndexOf('ModeSave;->claim(')
    Assert-True ($body.Contains('monitor-enter v0') -and $claim -gt $body.IndexOf('monitor-enter v0') -and $claim -lt $body.IndexOf('monitor-exit v0')) "Vault $mutation must invalidate stale mode writes under the file lock"
}

$threshold = Get-Content -Raw (Join-Path $source "smali\com\local\deepseekshell\OfflineContextThresholdWatcher.smali")
Assert-True (-not $threshold.Contains('->v4(Lorg/json/JSONObject;)V')) "Context threshold bypasses the confirmation action"
$promptUi = Get-Content -Raw (Join-Path $source "smali\com\local\deepseekshell\OfflinePromptSettings.smali")
Assert-True (-not $promptUi.Contains('Landroid/text/InputFilter$LengthFilter;')) "Legacy 5000-character editor filter still truncates long prompts"
Assert-True ($main.Contains('FloatingMenuFontSettings;->add') -and $main.Contains('FloatingMenuFontSettings;->save') -and $main.Contains('FloatingMenuFontSettings;->get')) "Floating menu font-size setting is incomplete"

$cards = Get-Content -Raw (Join-Path $module "com\local\deepseekshell\ApiModeCards.java")
Assert-True ($cards.Contains('config.put("apiRequestMode"')) "API request card selection is not stored in the dialog model"
Assert-True (-not $cards.Contains('getMethod("v4"')) "API request cards persist before confirmation"
$apiRequest = Get-Content -Raw (Join-Path $source "smali\com\local\deepseekshell\OfflineApiRequest.smali")
Assert-True ($apiRequest.Contains('ApiModelEndpoint;->request(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;')) "API requests are not using the provider-aware URL normalizer"

$skillBridge = Get-Content -Raw (Join-Path $module "com\local\deepseekshell\SkillBridge.java")
Assert-True ($skillBridge.Contains('likes == 2 ? SkillStore.MAX_BYTES : 4096')) "likes=2 does not return the complete allowed SKILL"
Assert-True ($skillBridge.Contains('HotPatchManager.install')) "Hot-patch runtime is not installed with the WebView bridge"
$patch = Get-Content -Raw (Join-Path $module "com\local\deepseekshell\HotPatchManager.java")
Assert-True (-not $skillBridge.Contains('webView.addJavascriptInterface') -and -not $patch.Contains('webView.addJavascriptInterface')) "Sensitive native interfaces must not be exposed to every WebView frame"
Assert-True ($main.Contains('addWebMessageListener') -and $main.Contains('https://chat.deepseek.com') -and $main.Contains('https://appassets.androidplatform.net')) "WebView native bridge must use the exact trusted-origin message listener"
Assert-True ($patch.Contains('MAX_PATCH_BYTES') -and $patch.Contains('payloadSha256') -and $patch.Contains('staging')) "Hot-patch validation and atomic activation are missing"
Assert-True ($patch.Contains('PATCH_SCHEMA = 2') -and $patch.Contains('signingProfile') -and $patch.Contains('patchVersion')) "Formal patch versioning is missing"
Assert-True ($patch.Contains('manifest.optLong("versionCode", -1L) != installedCode')) "Patches are not bound to the installed base APK"

$adapter = Get-Content -Raw (Join-Path $source "assets\adapter.js")
$official = Get-Content -Raw (Join-Path $source "assets\official.js")
$runtime = Get-Content -Raw (Join-Path $source "assets\skill-runtime.js")
$protocolGuard = Get-Content -Raw (Join-Path $source "assets\protocol-guard.js")
$localServerRoute = Get-Content -Raw (Join-Path $source "smali\com\local\deepseekshell\i1.smali")
$localAssetRoute = Get-Content -Raw (Join-Path $source "smali\com\local\deepseekshell\MainActivity`$d.smali")
Assert-True ($protocolGuard.Contains('window.ShellToolsAgent') -and $protocolGuard.Contains('replaceChildren')) "Protocol guard must hide unhandled tags without executing tools"
# The legacy renderer inlines both scripts in MainActivity. With document
# caching, verify both entry points and the shared asset loader instead.
$guardInjected = ([regex]::Matches($main, '"protocol-guard\.js"').Count -ge 2)
if ($main.Contains('BeautyAssets;->scriptWeb(') -or $main.Contains('BeautyAssets;->scriptGecko(')) {
    $documents = Get-Content -Raw (Join-Path $module 'com\local\deepseekshell\BeautyAssets.java')
    $guardInjected = $main.Contains('BeautyAssets;->scriptWeb(') -and $main.Contains('BeautyAssets;->scriptGecko(') -and
        $documents.Contains('return document(context,false,false,') -and $documents.Contains('return document(context,true,api,') -and
        $documents.Contains('"protocol-guard.js"') -and $documents.Contains('code.append(bundledScript(context,name))')
}
Assert-True ($guardInjected -and $localServerRoute.Contains('protocol-guard.js') -and $localAssetRoute.Contains('protocol-guard.js')) "Protocol guard is not injected in both WebView paths and allowed by both local asset routes"
Assert-True ((Get-Content -Raw (Join-Path $source "assets\api.html")).Contains('<script src="/protocol-guard.js"></script>')) "API page is missing the protocol fallback script"
Assert-True ((Get-Content -Raw (Join-Path $PSScriptRoot "..\build-stable.ps1")).Contains('assets/protocol-guard.js')) "APK verification does not require the protocol fallback asset"
Assert-True ($adapter.Contains('__shellSkillHandle')) "API responses are not connected to SKILL dispatch"
Assert-True ($official.Contains('__shellSkillHandle')) "Official responses are not connected to SKILL dispatch"
Assert-True ($runtime.Contains('window.ShellToolsAgent=') -and $adapter.Contains('ShellToolsAgent.apiTurn') -and $official.Contains('officialToolTurn')) "Transport-owned tool dispatch is missing"
Assert-True ($runtime.Contains('window.__shellSkillParse=text=>T.parse(text).calls')) "Tool parser test entry point is missing"
Assert-True ($runtime.Contains('window.__shellSeedFiles=')) "First-turn command and memory files are missing"
Assert-True ($runtime.Contains('window.__shellSkillHandle=()=>false') -and $runtime.Contains('T.parse(request.decoder.text)') -and $runtime.Contains('if(message.shell_tools){register(message.shell_tools);return true;}') -and $runtime.Contains('next.end();finish()')) "History/DOM commands could replay or execute reasoning"
Assert-True ($main.Contains('Lcom/local/deepseekshell/ImeInsets;->apply')) "Main window does not use keyboard-aware insets"
Assert-True ($adapter.Contains("typeof host.seedFiles==='function'")) "API mode does not prefer the bridge-level seed source"
Assert-True ($official.Contains("typeof window.__shellSeedFiles!=='function'")) "Official mode silently permits one-file initialization"
Assert-True ($runtime.Contains("name==='memory_add'") -and $runtime.Contains('memory.addScoped') -and $runtime.Contains('memory.search')) "Scoped memory tool dispatch is missing"
Assert-True ($adapter.Contains('window.__shellMemorySnapshot?.(memoryConversation)') -and $adapter.Contains("messages.unshift({role:'system'")) "API system memory refresh is missing"
Assert-True (-not $adapter.Contains('async function seedApi')) "API built-in prompts must not start a separate attachment confirmation request"
Assert-True ($official.Contains('attachChangedMemory')) "Official memory refresh is missing"

$marketUi = Get-Content -Raw (Join-Path $module "com\local\deepseekshell\PersonaMarketActivity.java")
$marketApi = Get-Content -Raw (Join-Path $module "com\local\deepseekshell\MarketApi.java")
$personaSettings = Get-Content -Raw (Join-Path $module "com\local\deepseekshell\PersonaSettings.java")
$personaStore = Get-Content -Raw (Join-Path $module "com\local\deepseekshell\PersonaStore.java")
Assert-True (-not $marketUi.Contains('/market/login.html') -and -not $marketUi.Contains('setLayout(')) "Market still uses the broken login page or half-width window"
Assert-True ($marketUi.Contains('generation') -and $marketUi.Contains('hasNext') -and $marketUi.Contains('MarketUi')) "Market pagination, stale-response protection or shared styles missing"
Assert-True ($marketUi.Contains('MarketUi.icon(this, "back"') -and $marketUi.Contains('MarketUi.icon(this, "clear"') -and -not $marketUi.Contains('action("×"') -and -not $marketUi.Contains('action("‹"')) "Market back/clear must use font-independent centered icons"
Assert-True ($marketUi.Contains('MarketUi.icon(this, "search"') -and $marketUi.Contains('submitSearch()')) "Market needs an explicit search action"
Assert-True ($marketUi.Contains('"邮箱或用户名"') -and $marketUi.Contains('register && !android.util.Patterns.EMAIL_ADDRESS')) "Username login is blocked by email-only validation"
Assert-True ($main.Contains('SessionPages;->load') -and $main.Contains('SessionPages;->save') -and (Get-Content -Raw (Join-Path $module 'com\local\deepseekshell\SessionPages.java')).Contains('LegacyBackupMigration.prepare(activity,vault)') -and $main.Contains('LegacyBackupMigration;->onResume')) "Legacy ZIP recovery is not connected to startup and native load"
Assert-True ($manifest.Contains('android.permission.MANAGE_EXTERNAL_STORAGE')) "Legacy cross-package Documents access is missing"
Assert-True ($official.Contains('P.emptyLocalData(config.data)')) "Official empty placeholders still enter read-only protection"
Assert-True (-not $marketApi.Contains('r18=hide') -and $marketUi.Contains('R18 · 成人内容')) "Market list must match the web catalog and label adult content explicitly"
Assert-True ($marketUi.Contains('MarketRefreshGate') -and $marketUi.Contains('force ? null : cache.get') -and $marketUi.Contains('refreshGate.rateLimited')) "Explicit refresh cache bypass or cooldown is missing"
Assert-True ($marketUi.Contains('VerificationForm') -and $marketUi.Contains('proof.take') -and $marketUi.Contains('.put("altcha", token)') -and -not $marketUi.Contains('action("完成验证"')) "Automatic single-use auth verification is missing"
Assert-True (-not $personaSettings.Contains('config.put')) "Persona picker still rewrites base prompt settings"
Assert-True ($personaStore.Contains('commit()') -and -not $personaStore.Contains('next.length() > 50')) "Persona imports are not durable or silently evict old data"
Assert-True ($marketApi.Contains('X-CSRF-Token') -and $marketApi.Contains('Set-Cookie') -and $marketApi.Contains('setInstanceFollowRedirects(false)')) "Market session contract is incomplete"
Assert-True ($adapter.Contains('__shellOneShotPrompt?.state(config)') -and $official.Contains('__shellOneShotPrompt?.state(c)') -and (Get-Content -Raw (Join-Path $source 'assets\bridge.js')).Contains('window.ShellHost.promptTurnState')) "Persona selection is not refreshed on both chat paths"
Assert-True (-not $adapter.Contains("data.prompt=prefix+data.prompt")) "Per-message prompt still contaminates API user text"

$profile = Join-Path $source "assets\dexopt\baseline.prof"
$profileMetadata = Join-Path $source "assets\dexopt\baseline.profm"
Assert-True (-not (Test-Path -LiteralPath $profile)) "Stale baseline.prof is present"
Assert-True (-not (Test-Path -LiteralPath $profileMetadata)) "Stale baseline.profm is present"

Write-Output "source invariants: API switching, SKILL wiring, no automatic export/dialog, retained migration/import, version, label, and profile removal passed"
