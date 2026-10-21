.class public final Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
.super Lorg/mozilla/geckoview/RuntimeSettings$Builder;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoRuntimeSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/geckoview/RuntimeSettings$Builder<",
        "Lorg/mozilla/geckoview/GeckoRuntimeSettings;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public aboutConfigEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAboutConfig:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 8
    .line 9
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    return-object p0
.end method

.method public allowInsecureConnections(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setAllowInsecureConnections(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public appZygoteProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 2

    .line 1
    if-eqz p1, :cond_0

    .line 2
    .line 3
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 4
    .line 5
    const/16 v1, 0x1d

    .line 6
    .line 7
    if-ge v0, v1, :cond_0

    .line 8
    .line 9
    const-string p1, "GeckoRuntimeSettings"

    .line 10
    .line 11
    const-string v0, "Cannot set app Zygote preloading to true below SDK 29 (Android 10)!"

    .line 12
    .line 13
    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    check-cast p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 21
    .line 22
    const/4 v0, 0x0

    .line 23
    iput-boolean v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAppZygoteProcess:Z

    .line 24
    .line 25
    return-object p0

    .line 26
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 31
    .line 32
    iput-boolean p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAppZygoteProcess:Z

    .line 33
    .line 34
    return-object p0
.end method

.method public arguments([Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    if-eqz p1, :cond_0

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 8
    .line 9
    iput-object p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mArgs:[Ljava/lang/String;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_0
    const-string p0, "Arguments must not  be null"

    .line 13
    .line 14
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    const/4 p0, 0x0

    .line 18
    return-object p0
.end method

.method public automaticFontSizeAdjustment(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setAutomaticFontSizeAdjustment(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public configFilePath(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    iput-object p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConfigFilePath:Ljava/lang/String;

    .line 8
    .line 9
    return-object p0
.end method

.method public consoleOutput(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConsoleOutput:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 8
    .line 9
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    return-object p0
.end method

.method public contentBlocking(Lorg/mozilla/geckoview/ContentBlocking$Settings;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    iput-object p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mContentBlocking:Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 8
    .line 9
    return-object p0
.end method

.method public crashHandler(Ljava/lang/Class;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;)",
            "Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;"
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    iput-object p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCrashHandler:Ljava/lang/Class;

    .line 8
    .line 9
    return-object p0
.end method

.method public crashPullNeverShowAgain(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRemoteSettingCrashPullNeverShowAgain:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 8
    .line 9
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    return-object p0
.end method

.method public debugLogging(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 2

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDevToolsConsoleToLogcat:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 8
    .line 9
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 21
    .line 22
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConsoleServiceToLogcat:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 23
    .line 24
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 36
    .line 37
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGeckoViewLogLevel:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 38
    .line 39
    if-eqz p1, :cond_0

    .line 40
    .line 41
    const-string p1, "Debug"

    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_0
    const-string p1, "Fatal"

    .line 45
    .line 46
    :goto_0
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 47
    .line 48
    .line 49
    return-object p0
.end method

.method public defaultRecursiveResolverUri(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setDefaultRecursiveResolverUri(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public displayDensityOverride(F)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    iput p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDensityOverride:F

    .line 8
    .line 9
    return-object p0
.end method

.method public displayDpiOverride(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    iput p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDpiOverride:I

    .line 8
    .line 9
    return-object p0
.end method

.method public doubleTapZoomingEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDoubleTapZooming:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 8
    .line 9
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    return-object p0
.end method

.method public enterpriseRootsEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setEnterpriseRootsEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public experimentDelegate(Lorg/mozilla/geckoview/ExperimentDelegate;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    iput-object p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExperimentDelegate:Lorg/mozilla/geckoview/ExperimentDelegate;

    .line 8
    .line 9
    return-object p0
.end method

.method public extensionsProcessCrashThreshold(Ljava/lang/Integer;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcessCrashThreshold:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 8
    .line 9
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    return-object p0
.end method

.method public extensionsProcessCrashTimeframe(Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcessCrashTimeframe:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 8
    .line 9
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    return-object p0
.end method

.method public extensionsProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcess:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 8
    .line 9
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    return-object p0
.end method

.method public extensionsWebAPIEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsWebAPIEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 8
    .line 9
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    return-object p0
.end method

.method public extras(Landroid/os/Bundle;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    if-eqz p1, :cond_0

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 8
    .line 9
    iput-object p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtras:Landroid/os/Bundle;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_0
    const-string p0, "Extras must not  be null"

    .line 13
    .line 14
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    const/4 p0, 0x0

    .line 18
    return-object p0
.end method

.method public fissionEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFissionEnabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 8
    .line 9
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    return-object p0
.end method

.method public fontInflation(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setFontInflationEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public fontSizeFactor(F)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setFontSizeFactor(F)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public forceUserScalableEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mForceUserScalable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 8
    .line 9
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    return-object p0
.end method

.method public glMsaaLevel(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlMsaaLevel:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 8
    .line 9
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    return-object p0
.end method

.method public globalPrivacyControlEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setGlobalPrivacyControl(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public inputAutoZoomEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mInputAutoZoom:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 8
    .line 9
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    return-object p0
.end method

.method public isolatedProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    iput-boolean p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mIsolatedProcess:Z

    .line 8
    .line 9
    return-object p0
.end method

.method public javaScriptEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mJavaScript:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 8
    .line 9
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    return-object p0
.end method

.method public largeKeepaliveFactor(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setLargeKeepaliveFactor(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public locales([Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    iput-object p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRequestedLocales:[Ljava/lang/String;

    .line 8
    .line 9
    return-object p0
.end method

.method public loginAutofillEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setLoginAutofillEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public lowMemoryDetection(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    iput-boolean p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLowMemoryDetection:Z

    .line 8
    .line 9
    return-object p0
.end method

.method public newSettings(Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 0

    .line 8
    new-instance p0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;-><init>(Lorg/mozilla/geckoview/GeckoRuntimeSettings;)V

    return-object p0
.end method

.method public bridge synthetic newSettings(Lorg/mozilla/geckoview/RuntimeSettings;)Lorg/mozilla/geckoview/RuntimeSettings;
    .locals 0

    .line 1
    check-cast p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->newSettings(Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public pauseForDebugger(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    iput-boolean p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDebugPause:Z

    .line 8
    .line 9
    return-object p0
.end method

.method public preferredColorScheme(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setPreferredColorScheme(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public remoteDebuggingEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRemoteDebugging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 8
    .line 9
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    return-object p0
.end method

.method public screenSizeOverride(II)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    iput p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenWidthOverride:I

    .line 8
    .line 9
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    check-cast p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 14
    .line 15
    iput p2, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenHeightOverride:I

    .line 16
    .line 17
    return-object p0
.end method

.method public setLnaBlockTrackers(Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 8
    .line 9
    .line 10
    move-result p1

    .line 11
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setLnaBlockTrackers(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 12
    .line 13
    .line 14
    return-object p0
.end method

.method public setLnaBlocking(Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 8
    .line 9
    .line 10
    move-result p1

    .line 11
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setLnaBlocking(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 12
    .line 13
    .line 14
    return-object p0
.end method

.method public setLnaEnabled(Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 8
    .line 9
    .line 10
    move-result p1

    .line 11
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setLnaEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 12
    .line 13
    .line 14
    return-object p0
.end method

.method public setSameDocumentNavigationOverridesLoadType(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setSameDocumentNavigationOverridesLoadType(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public setSameDocumentNavigationOverridesLoadTypeForceDisable(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setSameDocumentNavigationOverridesLoadTypeForceDisable(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public translationsOfferPopup(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setTranslationsOfferPopup(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public trustedRecursiveResolverMode(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setTrustedRecursiveResolverMode(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public trustedRecursiveResolverUri(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setTrustedRecursiveResolverUri(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public useMaxScreenDepth(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    iput-boolean p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mUseMaxScreenDepth:Z

    .line 8
    .line 9
    return-object p0
.end method

.method public webFontsEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebFonts:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 8
    .line 9
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    return-object p0
.end method

.method public webManifest(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 6
    .line 7
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebManifest:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 8
    .line 9
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    return-object p0
.end method
