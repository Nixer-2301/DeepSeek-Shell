.class public final Lorg/mozilla/geckoview/GeckoRuntime;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoRuntime$ServiceWorkerDelegate;,
        Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener;,
        Lorg/mozilla/geckoview/GeckoRuntime$Delegate;,
        Lorg/mozilla/geckoview/GeckoRuntime$ActivityDelegate;,
        Lorg/mozilla/geckoview/GeckoRuntime$CrashedProcessVisibility;
    }
.end annotation


# static fields
.field public static final ACTION_CRASHED:Ljava/lang/String; = "org.mozilla.gecko.ACTION_CRASHED"

.field private static final CONFIG_FILE_PATH_TEMPLATE:Ljava/lang/String; = "/data/local/tmp/%s-geckoview-config.yaml"

.field public static final CRASHED_PROCESS_VISIBILITY_BACKGROUND_CHILD:Ljava/lang/String; = "BACKGROUND_CHILD"

.field public static final CRASHED_PROCESS_VISIBILITY_FOREGROUND_CHILD:Ljava/lang/String; = "FOREGROUND_CHILD"

.field public static final CRASHED_PROCESS_VISIBILITY_MAIN:Ljava/lang/String; = "MAIN"

.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/geckoview/GeckoRuntime;",
            ">;"
        }
    .end annotation
.end field

.field private static final DEBUG:Z = false

.field public static final EXTRA_CRASH_PROCESS_TYPE:Ljava/lang/String; = "processType"

.field public static final EXTRA_CRASH_PROCESS_VISIBILITY:Ljava/lang/String; = "processVisibility"

.field public static final EXTRA_CRASH_REMOTE_TYPE:Ljava/lang/String; = "remoteType"

.field public static final EXTRA_EXTRAS_PATH:Ljava/lang/String; = "extrasPath"

.field public static final EXTRA_MINIDUMP_PATH:Ljava/lang/String; = "minidumpPath"

.field private static final LOGTAG:Ljava/lang/String; = "GeckoRuntime"

.field private static sDefaultRuntime:Lorg/mozilla/geckoview/GeckoRuntime; = null

.field private static sHasWarmedUpChildProcesses:Z = false

.field private static sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;


# instance fields
.field private mActivityDelegate:Lorg/mozilla/geckoview/GeckoRuntime$ActivityDelegate;

.field private final mAutocompleteStorageProxy:Lorg/mozilla/geckoview/Autocomplete$StorageProxy;

.field private final mContentBlockingController:Lorg/mozilla/geckoview/ContentBlockingController;

.field private final mCrashPullProxy:Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;

.field private mDelegate:Lorg/mozilla/geckoview/GeckoRuntime$Delegate;

.field private final mEventListener:Lzd;

.field private mIPProtectionController:Lorg/mozilla/geckoview/IPProtectionController;

.field private final mMemoryController:Lde0;

.field private mNotificationDelegate:Lorg/mozilla/geckoview/WebNotificationDelegate;

.field private mOrientationController:Lorg/mozilla/geckoview/OrientationController;

.field private mPreferencesObserverDelegate:Lorg/mozilla/geckoview/GeckoPreferenceController$Observer$Delegate;

.field private mPushController:Lorg/mozilla/geckoview/WebPushController;

.field private final mScreenChangeListener:Lcz;

.field private mServiceWorkerDelegate:Lorg/mozilla/geckoview/GeckoRuntime$ServiceWorkerDelegate;

.field private mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;

.field private mStorageController:Lorg/mozilla/geckoview/StorageController;

.field private final mWebExtensionController:Lorg/mozilla/geckoview/WebExtensionController;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntime$2;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoRuntime$2;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lorg/mozilla/geckoview/GeckoRuntime;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 7
    .line 8
    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lde0;

    .line 5
    .line 6
    invoke-direct {v0}, Lde0;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mMemoryController:Lde0;

    .line 10
    .line 11
    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntime$1;

    .line 12
    .line 13
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoRuntime$1;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mEventListener:Lzd;

    .line 17
    .line 18
    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController;

    .line 19
    .line 20
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtensionController;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 21
    .line 22
    .line 23
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mWebExtensionController:Lorg/mozilla/geckoview/WebExtensionController;

    .line 24
    .line 25
    new-instance v0, Lorg/mozilla/geckoview/ContentBlockingController;

    .line 26
    .line 27
    invoke-direct {v0}, Lorg/mozilla/geckoview/ContentBlockingController;-><init>()V

    .line 28
    .line 29
    .line 30
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mContentBlockingController:Lorg/mozilla/geckoview/ContentBlockingController;

    .line 31
    .line 32
    new-instance v0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;

    .line 33
    .line 34
    invoke-direct {v0}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;-><init>()V

    .line 35
    .line 36
    .line 37
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mAutocompleteStorageProxy:Lorg/mozilla/geckoview/Autocomplete$StorageProxy;

    .line 38
    .line 39
    new-instance v0, Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;

    .line 40
    .line 41
    invoke-direct {v0}, Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;-><init>()V

    .line 42
    .line 43
    .line 44
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mCrashPullProxy:Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;

    .line 45
    .line 46
    new-instance v0, Lcz;

    .line 47
    .line 48
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 49
    .line 50
    .line 51
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mScreenChangeListener:Lcz;

    .line 52
    .line 53
    sget-object v0, Lorg/mozilla/geckoview/GeckoRuntime;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 54
    .line 55
    if-nez v0, :cond_0

    .line 56
    .line 57
    sput-object p0, Lorg/mozilla/geckoview/GeckoRuntime;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 58
    .line 59
    return-void

    .line 60
    :cond_0
    const-string p0, "Only one GeckoRuntime instance is allowed"

    .line 61
    .line 62
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    const/4 p0, 0x0

    .line 66
    throw p0
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    .line 67
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoRuntime;-><init>()V

    return-void
.end method

.method public static synthetic a(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/GeckoResult;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoRuntime;->lambda$lockScreenOrientation$6(Lorg/mozilla/geckoview/GeckoResult;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic b(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->lambda$startActivityForResult$3(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic c(Lorg/mozilla/geckoview/GeckoRuntime;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoRuntime;->lambda$unlockScreenOrientation$7()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static create(Landroid/content/Context;)Lorg/mozilla/geckoview/GeckoRuntime;
    .locals 1

    .line 31
    invoke-static {}, Lux0;->c()V

    .line 32
    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;-><init>()V

    invoke-static {p0, v0}, Lorg/mozilla/geckoview/GeckoRuntime;->create(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object p0

    return-object p0
.end method

.method public static create(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Lorg/mozilla/geckoview/GeckoRuntime;
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntime;

    .line 5
    .line 6
    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoRuntime;-><init>()V

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/GeckoRuntime;->attachTo(Landroid/content/Context;)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0, p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->init(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Z

    .line 13
    .line 14
    .line 15
    move-result p1

    .line 16
    if-eqz p1, :cond_0

    .line 17
    .line 18
    iget-object p1, v0, Lorg/mozilla/geckoview/GeckoRuntime;->mMemoryController:Lde0;

    .line 19
    .line 20
    invoke-virtual {p0, p1}, Landroid/content/Context;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    .line 21
    .line 22
    .line 23
    return-object v0

    .line 24
    :cond_0
    const-string p0, "Failed to initialize GeckoRuntime"

    .line 25
    .line 26
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    const/4 p0, 0x0

    .line 30
    return-object p0
.end method

.method public static synthetic d(Lorg/mozilla/geckoview/GeckoResult;Landroid/content/Intent;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->lambda$startActivityForResult$2(Lorg/mozilla/geckoview/GeckoResult;Landroid/content/Intent;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic e(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/WebNotification;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->lambda$notifyOnShow$0(Lorg/mozilla/geckoview/WebNotification;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic f(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/WebNotification;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->lambda$notifyOnClose$1(Lorg/mozilla/geckoview/WebNotification;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic g(Lorg/mozilla/geckoview/GeckoRuntime;Landroid/app/PendingIntent;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoRuntime;->lambda$startActivityForResult$4(Landroid/app/PendingIntent;Lorg/mozilla/geckoview/GeckoResult;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static declared-synchronized getDefault(Landroid/content/Context;)Lorg/mozilla/geckoview/GeckoRuntime;
    .locals 3

    .line 1
    const-class v0, Lorg/mozilla/geckoview/GeckoRuntime;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    invoke-static {}, Lux0;->c()V

    .line 5
    .line 6
    .line 7
    sget-object v1, Lorg/mozilla/geckoview/GeckoRuntime;->sDefaultRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 8
    .line 9
    if-nez v1, :cond_0

    .line 10
    .line 11
    new-instance v1, Lorg/mozilla/geckoview/GeckoRuntime;

    .line 12
    .line 13
    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoRuntime;-><init>()V

    .line 14
    .line 15
    .line 16
    sput-object v1, Lorg/mozilla/geckoview/GeckoRuntime;->sDefaultRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 17
    .line 18
    invoke-virtual {v1, p0}, Lorg/mozilla/geckoview/GeckoRuntime;->attachTo(Landroid/content/Context;)V

    .line 19
    .line 20
    .line 21
    sget-object v1, Lorg/mozilla/geckoview/GeckoRuntime;->sDefaultRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 22
    .line 23
    new-instance v2, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 24
    .line 25
    invoke-direct {v2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;-><init>()V

    .line 26
    .line 27
    .line 28
    invoke-virtual {v1, p0, v2}, Lorg/mozilla/geckoview/GeckoRuntime;->init(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Z

    .line 29
    .line 30
    .line 31
    goto :goto_0

    .line 32
    :catchall_0
    move-exception p0

    .line 33
    goto :goto_1

    .line 34
    :cond_0
    :goto_0
    sget-object p0, Lorg/mozilla/geckoview/GeckoRuntime;->sDefaultRuntime:Lorg/mozilla/geckoview/GeckoRuntime;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 35
    .line 36
    monitor-exit v0

    .line 37
    return-object p0

    .line 38
    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 39
    throw p0
.end method

.method public static getInstance()Lorg/mozilla/geckoview/GeckoRuntime;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoRuntime;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 2
    .line 3
    return-object v0
.end method

.method private static getProcessName(Landroid/content/Context;)Ljava/lang/String;
    .locals 4

    .line 1
    const-string v0, "activity"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Landroid/app/ActivityManager;

    .line 8
    .line 9
    invoke-virtual {p0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    const/4 v0, 0x0

    .line 14
    if-nez p0, :cond_0

    .line 15
    .line 16
    return-object v0

    .line 17
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 22
    .line 23
    .line 24
    move-result v1

    .line 25
    if-eqz v1, :cond_2

    .line 26
    .line 27
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    check-cast v1, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 32
    .line 33
    iget v2, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    .line 34
    .line 35
    invoke-static {}, Landroid/os/Process;->myPid()I

    .line 36
    .line 37
    .line 38
    move-result v3

    .line 39
    if-ne v2, v3, :cond_1

    .line 40
    .line 41
    iget-object p0, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    .line 42
    .line 43
    return-object p0

    .line 44
    :cond_2
    return-object v0
.end method

.method public static synthetic h(Lorg/mozilla/geckoview/AllowOrDeny;)Ljava/lang/Boolean;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoRuntime;->lambda$lockScreenOrientation$5(Lorg/mozilla/geckoview/AllowOrDeny;)Ljava/lang/Boolean;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static bridge synthetic i(Lorg/mozilla/geckoview/GeckoRuntime;)Lorg/mozilla/geckoview/GeckoRuntime$Delegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mDelegate:Lorg/mozilla/geckoview/GeckoRuntime$Delegate;

    .line 2
    .line 3
    return-object p0
.end method

.method private isApplicationCurrentDebugApp(Landroid/content/Context;)Z
    .locals 1

    .line 1
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    const-string v0, "debug_app"

    .line 10
    .line 11
    invoke-static {p1, v0}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 16
    .line 17
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    move-result p0

    .line 21
    return p0
.end method

.method private isApplicationDebuggable(Landroid/content/Context;)Z
    .locals 0

    .line 1
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    iget p0, p0, Landroid/content/pm/ApplicationInfo;->flags:I

    .line 6
    .line 7
    and-int/lit8 p0, p0, 0x2

    .line 8
    .line 9
    if-eqz p0, :cond_0

    .line 10
    .line 11
    const/4 p0, 0x1

    .line 12
    return p0

    .line 13
    :cond_0
    const/4 p0, 0x0

    .line 14
    return p0
.end method

.method public static bridge synthetic j(Lorg/mozilla/geckoview/GeckoRuntime;)Lzd;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mEventListener:Lzd;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic k(Lorg/mozilla/geckoview/GeckoRuntime;)Lorg/mozilla/geckoview/GeckoPreferenceController$Observer$Delegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mPreferencesObserverDelegate:Lorg/mozilla/geckoview/GeckoPreferenceController$Observer$Delegate;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic l()Lorg/mozilla/geckoview/GeckoRuntime;
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoRuntime;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 2
    .line 3
    return-object v0
.end method

.method private static synthetic lambda$lockScreenOrientation$5(Lorg/mozilla/geckoview/AllowOrDeny;)Ljava/lang/Boolean;
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    .line 2
    .line 3
    if-ne p0, v0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x1

    .line 6
    goto :goto_0

    .line 7
    :cond_0
    const/4 p0, 0x0

    .line 8
    :goto_0
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    return-object p0
.end method

.method private synthetic lambda$lockScreenOrientation$6(Lorg/mozilla/geckoview/GeckoResult;I)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntime;->getOrientationController()Lorg/mozilla/geckoview/OrientationController;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, Lorg/mozilla/geckoview/OrientationController;->getDelegate()Lorg/mozilla/geckoview/OrientationController$OrientationDelegate;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    const-string v1, "Not supported"

    .line 10
    .line 11
    if-nez v0, :cond_0

    .line 12
    .line 13
    new-instance p0, Ljava/lang/Exception;

    .line 14
    .line 15
    invoke-direct {p0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    :cond_0
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/GeckoRuntime;->toAndroidOrientation(I)I

    .line 23
    .line 24
    .line 25
    move-result p0

    .line 26
    invoke-interface {v0, p0}, Lorg/mozilla/geckoview/OrientationController$OrientationDelegate;->onOrientationLock(I)Lorg/mozilla/geckoview/GeckoResult;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    if-nez p0, :cond_1

    .line 31
    .line 32
    new-instance p0, Ljava/lang/Exception;

    .line 33
    .line 34
    invoke-direct {p0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 38
    .line 39
    .line 40
    return-void

    .line 41
    :cond_1
    new-instance p2, Loy;

    .line 42
    .line 43
    const/4 v0, 0x5

    .line 44
    invoke-direct {p2, v0}, Loy;-><init>(I)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {p0, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/GeckoResult;->completeFrom(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 52
    .line 53
    .line 54
    return-void
.end method

.method private synthetic lambda$notifyOnClose$1(Lorg/mozilla/geckoview/WebNotification;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mNotificationDelegate:Lorg/mozilla/geckoview/WebNotificationDelegate;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    invoke-interface {p0, p1}, Lorg/mozilla/geckoview/WebNotificationDelegate;->onCloseNotification(Lorg/mozilla/geckoview/WebNotification;)V

    .line 6
    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/geckoview/WebNotification;->dismiss()V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method private synthetic lambda$notifyOnShow$0(Lorg/mozilla/geckoview/WebNotification;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mNotificationDelegate:Lorg/mozilla/geckoview/WebNotificationDelegate;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    invoke-interface {p0, p1}, Lorg/mozilla/geckoview/WebNotificationDelegate;->onShowNotification(Lorg/mozilla/geckoview/WebNotification;)V

    .line 6
    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/geckoview/WebNotification;->dismiss()V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method private static synthetic lambda$startActivityForResult$2(Lorg/mozilla/geckoview/GeckoResult;Landroid/content/Intent;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic lambda$startActivityForResult$3(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic lambda$startActivityForResult$4(Landroid/app/PendingIntent;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 2

    .line 1
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->startActivityForResult(Landroid/app/PendingIntent;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    if-eqz p0, :cond_0

    .line 6
    .line 7
    new-instance p1, Lqy;

    .line 8
    .line 9
    const/4 v0, 0x2

    .line 10
    invoke-direct {p1, p2, v0}, Lqy;-><init>(Lorg/mozilla/geckoview/GeckoResult;I)V

    .line 11
    .line 12
    .line 13
    new-instance v0, Lqy;

    .line 14
    .line 15
    const/4 v1, 0x3

    .line 16
    invoke-direct {v0, p2, v1}, Lqy;-><init>(Lorg/mozilla/geckoview/GeckoResult;I)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 20
    .line 21
    .line 22
    return-void

    .line 23
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 24
    .line 25
    const-string p1, "No result"

    .line 26
    .line 27
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {p2, p0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 31
    .line 32
    .line 33
    return-void
.end method

.method private synthetic lambda$unlockScreenOrientation$7()V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntime;->getOrientationController()Lorg/mozilla/geckoview/OrientationController;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Lorg/mozilla/geckoview/OrientationController;->getDelegate()Lorg/mozilla/geckoview/OrientationController$OrientationDelegate;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    if-eqz p0, :cond_0

    .line 10
    .line 11
    invoke-interface {p0}, Lorg/mozilla/geckoview/OrientationController$OrientationDelegate;->onOrientationUnlock()V

    .line 12
    .line 13
    .line 14
    :cond_0
    return-void
.end method

.method private lockScreenOrientation(I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Lgp;

    .line 7
    .line 8
    invoke-direct {v1, p0, v0, p1}, Lgp;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/GeckoResult;I)V

    .line 9
    .line 10
    .line 11
    invoke-static {v1}, Lux0;->f(Ljava/lang/Runnable;)V

    .line 12
    .line 13
    .line 14
    return-object v0
.end method

.method public static bridge synthetic m(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoRuntime;->serviceWorkerOpenWindow(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private notifyOnClose(Lorg/mozilla/geckoview/WebNotification;)V
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ThreadConstraint"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    new-instance v0, Laz;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, p0, p1, v1}, Laz;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/WebNotification;I)V

    .line 5
    .line 6
    .line 7
    invoke-static {v0}, Lux0;->f(Ljava/lang/Runnable;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method private notifyOnShow(Lorg/mozilla/geckoview/WebNotification;)V
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ThreadConstraint"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    new-instance v0, Laz;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, p0, p1, v1}, Laz;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/WebNotification;I)V

    .line 5
    .line 6
    .line 7
    invoke-static {v0}, Lux0;->f(Ljava/lang/Runnable;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method private static serviceWorkerOpenWindow(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "WrongThread"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession;",
            ">;"
        }
    .end annotation

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoRuntime;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntime;->mServiceWorkerDelegate:Lorg/mozilla/geckoview/GeckoRuntime$ServiceWorkerDelegate;

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    invoke-static {}, Lux0;->c()V

    .line 10
    .line 11
    .line 12
    sget-object v0, Lorg/mozilla/geckoview/GeckoRuntime;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 13
    .line 14
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntime;->mServiceWorkerDelegate:Lorg/mozilla/geckoview/GeckoRuntime$ServiceWorkerDelegate;

    .line 15
    .line 16
    invoke-interface {v0, p0}, Lorg/mozilla/geckoview/GeckoRuntime$ServiceWorkerDelegate;->onOpenWindow(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    return-object p0

    .line 21
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    .line 22
    .line 23
    const-string v0, "No available Service Worker delegate."

    .line 24
    .line 25
    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    return-object p0
.end method

.method private startCrashHelper()[I
    .locals 8

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    sget-boolean v0, Lorg/mozilla/gecko/crashhelper/CrashHelper;->j:Z

    .line 6
    .line 7
    const/4 v0, 0x1

    .line 8
    :try_start_0
    new-instance v1, Ljava/io/FileDescriptor;

    .line 9
    .line 10
    invoke-direct {v1}, Ljava/io/FileDescriptor;-><init>()V

    .line 11
    .line 12
    .line 13
    new-instance v2, Ljava/io/FileDescriptor;

    .line 14
    .line 15
    invoke-direct {v2}, Ljava/io/FileDescriptor;-><init>()V

    .line 16
    .line 17
    .line 18
    sget v3, Landroid/system/OsConstants;->AF_UNIX:I

    .line 19
    .line 20
    sget v4, Landroid/system/OsConstants;->SOCK_SEQPACKET:I

    .line 21
    .line 22
    const/4 v5, 0x0

    .line 23
    invoke-static {v3, v4, v5, v1, v2}, Landroid/system/Os;->socketpair(IIILjava/io/FileDescriptor;Ljava/io/FileDescriptor;)V

    .line 24
    .line 25
    .line 26
    sget v6, Landroid/system/OsConstants;->SOL_SOCKET:I

    .line 27
    .line 28
    sget v7, Landroid/system/OsConstants;->SO_PASSCRED:I

    .line 29
    .line 30
    invoke-static {v2, v6, v7, v0}, Landroid/system/Os;->setsockoptInt(Ljava/io/FileDescriptor;III)V

    .line 31
    .line 32
    .line 33
    new-instance v6, Ljava/io/FileDescriptor;

    .line 34
    .line 35
    invoke-direct {v6}, Ljava/io/FileDescriptor;-><init>()V

    .line 36
    .line 37
    .line 38
    new-instance v7, Ljava/io/FileDescriptor;

    .line 39
    .line 40
    invoke-direct {v7}, Ljava/io/FileDescriptor;-><init>()V

    .line 41
    .line 42
    .line 43
    invoke-static {v3, v4, v5, v6, v7}, Landroid/system/Os;->socketpair(IIILjava/io/FileDescriptor;Ljava/io/FileDescriptor;)V

    .line 44
    .line 45
    .line 46
    new-instance v3, Lk9;

    .line 47
    .line 48
    invoke-direct {v3, v1, v2, v6, v7}, Lk9;-><init>(Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;)V

    .line 49
    .line 50
    .line 51
    invoke-static {v1}, Landroid/system/Os;->close(Ljava/io/FileDescriptor;)V

    .line 52
    .line 53
    .line 54
    invoke-static {v2}, Landroid/system/Os;->close(Ljava/io/FileDescriptor;)V

    .line 55
    .line 56
    .line 57
    invoke-static {v6}, Landroid/system/Os;->close(Ljava/io/FileDescriptor;)V

    .line 58
    .line 59
    .line 60
    invoke-static {v7}, Landroid/system/Os;->close(Ljava/io/FileDescriptor;)V
    :try_end_0
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 61
    .line 62
    .line 63
    goto :goto_1

    .line 64
    :catch_0
    move-exception v1

    .line 65
    goto :goto_0

    .line 66
    :catch_1
    move-exception v1

    .line 67
    goto :goto_0

    .line 68
    :catch_2
    move-exception v1

    .line 69
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    .line 70
    .line 71
    const-string v3, "Could not create the crash helper pipes: "

    .line 72
    .line 73
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 74
    .line 75
    .line 76
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object v1

    .line 80
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    .line 82
    .line 83
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v1

    .line 87
    const-string v2, "GeckoCrashHelper"

    .line 88
    .line 89
    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    .line 91
    .line 92
    const/4 v3, 0x0

    .line 93
    :goto_1
    const-string v1, "GeckoRuntime"

    .line 94
    .line 95
    if-nez v3, :cond_0

    .line 96
    .line 97
    const-string p0, "Could not create the crash reporter IPC pipes"

    .line 98
    .line 99
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    .line 101
    .line 102
    const/4 p0, -0x1

    .line 103
    filled-new-array {p0, p0}, [I

    .line 104
    .line 105
    .line 106
    move-result-object p0

    .line 107
    return-object p0

    .line 108
    :cond_0
    :try_start_1
    const-class v2, Lorg/mozilla/gecko/crashhelper/CrashHelper;

    .line 109
    .line 110
    sget-boolean v4, Lorg/mozilla/gecko/crashhelper/CrashHelper;->j:Z

    .line 111
    .line 112
    new-instance v4, Landroid/content/Intent;

    .line 113
    .line 114
    invoke-direct {v4, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 115
    .line 116
    .line 117
    new-instance v2, Ljava/io/File;

    .line 118
    .line 119
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 120
    .line 121
    .line 122
    move-result-object v5

    .line 123
    const-string v6, "minidumps"

    .line 124
    .line 125
    invoke-direct {v2, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 126
    .line 127
    .line 128
    iget-object v5, v3, Lk9;->k:Ljava/lang/Object;

    .line 129
    .line 130
    check-cast v5, Landroid/os/ParcelFileDescriptor;

    .line 131
    .line 132
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    .line 133
    .line 134
    .line 135
    move-result-object v2

    .line 136
    iget-object v6, v3, Lk9;->m:Ljava/lang/Object;

    .line 137
    .line 138
    check-cast v6, Landroid/os/ParcelFileDescriptor;

    .line 139
    .line 140
    new-instance v7, Lak;

    .line 141
    .line 142
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 143
    .line 144
    .line 145
    iput-object v5, v7, Lak;->a:Landroid/os/ParcelFileDescriptor;

    .line 146
    .line 147
    iput-object v2, v7, Lak;->b:Ljava/lang/String;

    .line 148
    .line 149
    iput-object v6, v7, Lak;->c:Landroid/os/ParcelFileDescriptor;

    .line 150
    .line 151
    invoke-virtual {p0, v4, v7, v0}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z
    :try_end_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_3

    .line 152
    .line 153
    .line 154
    goto :goto_2

    .line 155
    :catch_3
    const-string p0, "Couldn\'t find the crash helper class"

    .line 156
    .line 157
    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    .line 159
    .line 160
    :goto_2
    iget-object p0, v3, Lk9;->j:Ljava/lang/Object;

    .line 161
    .line 162
    check-cast p0, Landroid/os/ParcelFileDescriptor;

    .line 163
    .line 164
    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->detachFd()I

    .line 165
    .line 166
    .line 167
    move-result p0

    .line 168
    iget-object v0, v3, Lk9;->l:Ljava/lang/Object;

    .line 169
    .line 170
    check-cast v0, Landroid/os/ParcelFileDescriptor;

    .line 171
    .line 172
    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->detachFd()I

    .line 173
    .line 174
    .line 175
    move-result v0

    .line 176
    filled-new-array {p0, v0}, [I

    .line 177
    .line 178
    .line 179
    move-result-object p0

    .line 180
    return-object p0
.end method

.method private toAndroidOrientation(I)I
    .locals 1

    .line 1
    sget-object p0, Ldz;->k:Ldz;

    .line 2
    .line 3
    iget-short p0, p0, Ldz;->c:S

    .line 4
    .line 5
    const/4 v0, 0x1

    .line 6
    if-ne p1, p0, :cond_0

    .line 7
    .line 8
    return v0

    .line 9
    :cond_0
    sget-object p0, Ldz;->l:Ldz;

    .line 10
    .line 11
    iget-short p0, p0, Ldz;->c:S

    .line 12
    .line 13
    if-ne p1, p0, :cond_1

    .line 14
    .line 15
    const/16 p0, 0x9

    .line 16
    .line 17
    return p0

    .line 18
    :cond_1
    sget-object p0, Ldz;->n:Ldz;

    .line 19
    .line 20
    iget-short p0, p0, Ldz;->c:S

    .line 21
    .line 22
    if-ne p1, p0, :cond_2

    .line 23
    .line 24
    const/4 p0, 0x0

    .line 25
    return p0

    .line 26
    :cond_2
    sget-object p0, Ldz;->o:Ldz;

    .line 27
    .line 28
    iget-short p0, p0, Ldz;->c:S

    .line 29
    .line 30
    if-ne p1, p0, :cond_3

    .line 31
    .line 32
    const/16 p0, 0x8

    .line 33
    .line 34
    return p0

    .line 35
    :cond_3
    sget-object p0, Ldz;->r:Ldz;

    .line 36
    .line 37
    iget-short p0, p0, Ldz;->c:S

    .line 38
    .line 39
    if-ne p1, p0, :cond_4

    .line 40
    .line 41
    const/4 p0, -0x1

    .line 42
    return p0

    .line 43
    :cond_4
    sget-object p0, Ldz;->m:Ldz;

    .line 44
    .line 45
    iget-short p0, p0, Ldz;->c:S

    .line 46
    .line 47
    if-ne p1, p0, :cond_5

    .line 48
    .line 49
    const/4 p0, 0x7

    .line 50
    return p0

    .line 51
    :cond_5
    sget-object p0, Ldz;->p:Ldz;

    .line 52
    .line 53
    iget-short p0, p0, Ldz;->c:S

    .line 54
    .line 55
    if-ne p1, p0, :cond_6

    .line 56
    .line 57
    const/4 p0, 0x6

    .line 58
    return p0

    .line 59
    :cond_6
    sget-object p0, Ldz;->q:Ldz;

    .line 60
    .line 61
    iget-short p0, p0, Ldz;->c:S

    .line 62
    .line 63
    if-ne p1, p0, :cond_7

    .line 64
    .line 65
    const/16 p0, 0xa

    .line 66
    .line 67
    return p0

    .line 68
    :cond_7
    return v0
.end method

.method private unlockScreenOrientation()V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    new-instance v0, Lx2;

    .line 2
    .line 3
    const/16 v1, 0x14

    .line 4
    .line 5
    invoke-direct {v0, p0, v1}, Lx2;-><init>(Ljava/lang/Object;I)V

    .line 6
    .line 7
    .line 8
    invoke-static {v0}, Lux0;->f(Ljava/lang/Runnable;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public appendAppNotesToCrashReport(Ljava/lang/String;)V
    .locals 4

    .line 1
    new-instance p0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7
    .line 8
    .line 9
    const-string v0, "\n"

    .line 10
    .line 11
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    .line 19
    .line 20
    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->c(Lorg/mozilla/gecko/GeckoThread$State;)Z

    .line 21
    .line 22
    .line 23
    move-result v1

    .line 24
    if-eqz v1, :cond_0

    .line 25
    .line 26
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoAppShell;->nativeAppendAppNotesToCrashReport(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_0
    const-class v1, Lorg/mozilla/gecko/GeckoAppShell;

    .line 31
    .line 32
    const-string v2, "nativeAppendAppNotesToCrashReport"

    .line 33
    .line 34
    const-class v3, Ljava/lang/String;

    .line 35
    .line 36
    filled-new-array {v3, p0}, [Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    invoke-static {v0, v1, v2, p0}, Lorg/mozilla/gecko/GeckoThread;->h(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 41
    .line 42
    .line 43
    :goto_0
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->a:Ljava/lang/String;

    .line 44
    .line 45
    const-class p0, Lorg/mozilla/gecko/GeckoAppShell;

    .line 46
    .line 47
    monitor-enter p0

    .line 48
    :try_start_0
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->a:Ljava/lang/String;

    .line 49
    .line 50
    if-nez v0, :cond_1

    .line 51
    .line 52
    sput-object p1, Lorg/mozilla/gecko/GeckoAppShell;->a:Ljava/lang/String;

    .line 53
    .line 54
    goto :goto_1

    .line 55
    :catchall_0
    move-exception p1

    .line 56
    goto :goto_2

    .line 57
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 58
    .line 59
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 60
    .line 61
    .line 62
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->a:Ljava/lang/String;

    .line 63
    .line 64
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    .line 66
    .line 67
    const/16 v1, 0xa

    .line 68
    .line 69
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object p1

    .line 79
    sput-object p1, Lorg/mozilla/gecko/GeckoAppShell;->a:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 80
    .line 81
    :goto_1
    monitor-exit p0

    .line 82
    return-void

    .line 83
    :goto_2
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 84
    throw p1
.end method

.method public attachTo(Landroid/content/Context;)V
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 13
    .line 14
    .line 15
    move-result p1

    .line 16
    if-nez p1, :cond_0

    .line 17
    .line 18
    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->q:Landroid/content/Context;

    .line 19
    .line 20
    :cond_0
    return-void
.end method

.method public configurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget p0, p1, Landroid/content/res/Configuration;->uiMode:I

    .line 5
    .line 6
    and-int/lit8 p0, p0, 0x30

    .line 7
    .line 8
    const/16 p1, 0x20

    .line 9
    .line 10
    if-ne p0, p1, :cond_0

    .line 11
    .line 12
    const/4 p0, 0x1

    .line 13
    goto :goto_0

    .line 14
    :cond_0
    const/4 p0, 0x0

    .line 15
    :goto_0
    sget-object p1, Lorg/mozilla/gecko/GeckoSystemStateListener;->i:Lorg/mozilla/gecko/GeckoSystemStateListener;

    .line 16
    .line 17
    iget-boolean v0, p1, Lorg/mozilla/gecko/GeckoSystemStateListener;->d:Z

    .line 18
    .line 19
    if-ne p0, v0, :cond_1

    .line 20
    .line 21
    return-void

    .line 22
    :cond_1
    iput-boolean p0, p1, Lorg/mozilla/gecko/GeckoSystemStateListener;->d:Z

    .line 23
    .line 24
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->b()V

    .line 25
    .line 26
    .line 27
    return-void
.end method

.method public describeContents()I
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public getActivityDelegate()Lorg/mozilla/geckoview/GeckoRuntime$ActivityDelegate;
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mActivityDelegate:Lorg/mozilla/geckoview/GeckoRuntime$ActivityDelegate;

    .line 5
    .line 6
    return-object p0
.end method

.method public getAutocompleteStorageDelegate()Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mAutocompleteStorageProxy:Lorg/mozilla/geckoview/Autocomplete$StorageProxy;

    .line 5
    .line 6
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->getDelegate()Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    return-object p0
.end method

.method public getContentBlockingController()Lorg/mozilla/geckoview/ContentBlockingController;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mContentBlockingController:Lorg/mozilla/geckoview/ContentBlockingController;

    .line 2
    .line 3
    return-object p0
.end method

.method public getCrashPullDelegate()Lorg/mozilla/geckoview/CrashPullController$Delegate;
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mCrashPullProxy:Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;

    .line 5
    .line 6
    invoke-virtual {p0}, Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;->getDelegate()Lorg/mozilla/geckoview/CrashPullController$Delegate;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    return-object p0
.end method

.method public getDelegate()Lorg/mozilla/geckoview/GeckoRuntime$Delegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mDelegate:Lorg/mozilla/geckoview/GeckoRuntime$Delegate;

    .line 2
    .line 3
    return-object p0
.end method

.method public getIPProtectionController()Lorg/mozilla/geckoview/IPProtectionController;
    .locals 1
    .annotation build Lorg/mozilla/geckoview/ExperimentalGeckoViewApi;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mIPProtectionController:Lorg/mozilla/geckoview/IPProtectionController;

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    new-instance v0, Lorg/mozilla/geckoview/IPProtectionController;

    .line 9
    .line 10
    invoke-direct {v0}, Lorg/mozilla/geckoview/IPProtectionController;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mIPProtectionController:Lorg/mozilla/geckoview/IPProtectionController;

    .line 14
    .line 15
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mIPProtectionController:Lorg/mozilla/geckoview/IPProtectionController;

    .line 16
    .line 17
    return-object p0
.end method

.method public getOrientationController()Lorg/mozilla/geckoview/OrientationController;
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mOrientationController:Lorg/mozilla/geckoview/OrientationController;

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    new-instance v0, Lorg/mozilla/geckoview/OrientationController;

    .line 9
    .line 10
    invoke-direct {v0}, Lorg/mozilla/geckoview/OrientationController;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mOrientationController:Lorg/mozilla/geckoview/OrientationController;

    .line 14
    .line 15
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mOrientationController:Lorg/mozilla/geckoview/OrientationController;

    .line 16
    .line 17
    return-object p0
.end method

.method public getPreferencesObserverDelegate()Lorg/mozilla/geckoview/GeckoPreferenceController$Observer$Delegate;
    .locals 0
    .annotation build Lorg/mozilla/geckoview/ExperimentalGeckoViewApi;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mPreferencesObserverDelegate:Lorg/mozilla/geckoview/GeckoPreferenceController$Observer$Delegate;

    .line 2
    .line 3
    return-object p0
.end method

.method public getServiceWorkerDelegate()Lorg/mozilla/geckoview/GeckoRuntime$ServiceWorkerDelegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mServiceWorkerDelegate:Lorg/mozilla/geckoview/GeckoRuntime$ServiceWorkerDelegate;

    .line 2
    .line 3
    return-object p0
.end method

.method public getSettings()Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 2
    .line 3
    return-object p0
.end method

.method public getStorageController()Lorg/mozilla/geckoview/StorageController;
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mStorageController:Lorg/mozilla/geckoview/StorageController;

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    new-instance v0, Lorg/mozilla/geckoview/StorageController;

    .line 9
    .line 10
    invoke-direct {v0}, Lorg/mozilla/geckoview/StorageController;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mStorageController:Lorg/mozilla/geckoview/StorageController;

    .line 14
    .line 15
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mStorageController:Lorg/mozilla/geckoview/StorageController;

    .line 16
    .line 17
    return-object p0
.end method

.method public getWebExtensionController()Lorg/mozilla/geckoview/WebExtensionController;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mWebExtensionController:Lorg/mozilla/geckoview/WebExtensionController;

    .line 2
    .line 3
    return-object p0
.end method

.method public getWebNotificationDelegate()Lorg/mozilla/geckoview/WebNotificationDelegate;
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mNotificationDelegate:Lorg/mozilla/geckoview/WebNotificationDelegate;

    .line 2
    .line 3
    return-object p0
.end method

.method public getWebPushController()Lorg/mozilla/geckoview/WebPushController;
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mPushController:Lorg/mozilla/geckoview/WebPushController;

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    new-instance v0, Lorg/mozilla/geckoview/WebPushController;

    .line 9
    .line 10
    invoke-direct {v0}, Lorg/mozilla/geckoview/WebPushController;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mPushController:Lorg/mozilla/geckoview/WebPushController;

    .line 14
    .line 15
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mPushController:Lorg/mozilla/geckoview/WebPushController;

    .line 16
    .line 17
    return-object p0
.end method

.method public init(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Z
    .locals 9

    .line 1
    const-string v0, "Adding debug configuration from: "

    .line 2
    .line 3
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getPauseForDebuggerEnabled()Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getLowMemoryDetection()Z

    .line 8
    .line 9
    .line 10
    move-result v2

    .line 11
    if-nez v2, :cond_0

    .line 12
    .line 13
    or-int/lit8 v1, v1, 0x8

    .line 14
    .line 15
    :cond_0
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getCrashHandler()Ljava/lang/Class;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    const/4 v3, 0x0

    .line 20
    if-eqz v2, :cond_2

    .line 21
    .line 22
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 23
    .line 24
    .line 25
    move-result-object v4

    .line 26
    new-instance v5, Landroid/content/ComponentName;

    .line 27
    .line 28
    invoke-direct {v5, p1, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {v4, v5, v3}, Landroid/content/pm/PackageManager;->getServiceInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ServiceInfo;

    .line 32
    .line 33
    .line 34
    move-result-object v2

    .line 35
    iget-object v2, v2, Landroid/content/pm/ServiceInfo;->processName:Ljava/lang/String;

    .line 36
    .line 37
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoRuntime;->getProcessName(Landroid/content/Context;)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v4

    .line 41
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 42
    .line 43
    .line 44
    move-result v2

    .line 45
    if-nez v2, :cond_1

    .line 46
    .line 47
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 48
    .line 49
    .line 50
    move-result-object v2

    .line 51
    iget-object v4, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mEventListener:Lzd;

    .line 52
    .line 53
    const-string v5, "GeckoView:ChildCrashReport"

    .line 54
    .line 55
    filled-new-array {v5}, [Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v5

    .line 59
    invoke-virtual {v2, v4, v5}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lzd;[Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    or-int/lit8 v1, v1, 0x4

    .line 63
    .line 64
    goto :goto_0

    .line 65
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 66
    .line 67
    const-string p1, "Crash handler service must run in a separate process"

    .line 68
    .line 69
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 70
    .line 71
    .line 72
    throw p0
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 73
    :catch_0
    const-string p0, "Crash handler must be registered as a service"

    .line 74
    .line 75
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 76
    .line 77
    .line 78
    return v3

    .line 79
    :cond_2
    :goto_0
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getUseMaxScreenDepth()Z

    .line 80
    .line 81
    .line 82
    move-result v2

    .line 83
    sget-object v4, Lorg/mozilla/gecko/GeckoAppShell;->a:Ljava/lang/String;

    .line 84
    .line 85
    const-class v4, Lorg/mozilla/gecko/GeckoAppShell;

    .line 86
    .line 87
    monitor-enter v4

    .line 88
    :try_start_1
    sput-boolean v2, Lorg/mozilla/gecko/GeckoAppShell;->h:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 89
    .line 90
    monitor-exit v4

    .line 91
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getDisplayDensityOverride()Ljava/lang/Float;

    .line 92
    .line 93
    .line 94
    move-result-object v2

    .line 95
    const-class v5, Lorg/mozilla/gecko/GeckoAppShell;

    .line 96
    .line 97
    monitor-enter v5

    .line 98
    if-nez v2, :cond_3

    .line 99
    .line 100
    monitor-exit v5

    .line 101
    goto :goto_1

    .line 102
    :cond_3
    :try_start_2
    sget-object v4, Lorg/mozilla/gecko/GeckoAppShell;->l:Ljava/lang/Float;

    .line 103
    .line 104
    if-eqz v4, :cond_4

    .line 105
    .line 106
    const-string v2, "GeckoAppShell"

    .line 107
    .line 108
    const-string v4, "Tried to override screen density after it\'s already been set"

    .line 109
    .line 110
    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 111
    .line 112
    .line 113
    monitor-exit v5

    .line 114
    goto :goto_1

    .line 115
    :catchall_0
    move-exception p0

    .line 116
    goto/16 :goto_9

    .line 117
    .line 118
    :cond_4
    :try_start_3
    sput-object v2, Lorg/mozilla/gecko/GeckoAppShell;->l:Ljava/lang/Float;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 119
    .line 120
    monitor-exit v5

    .line 121
    :goto_1
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getDisplayDpiOverride()Ljava/lang/Integer;

    .line 122
    .line 123
    .line 124
    move-result-object v2

    .line 125
    const-class v4, Lorg/mozilla/gecko/GeckoAppShell;

    .line 126
    .line 127
    monitor-enter v4

    .line 128
    if-nez v2, :cond_5

    .line 129
    .line 130
    monitor-exit v4

    .line 131
    goto :goto_2

    .line 132
    :cond_5
    :try_start_4
    sget v5, Lorg/mozilla/gecko/GeckoAppShell;->k:I

    .line 133
    .line 134
    if-eqz v5, :cond_6

    .line 135
    .line 136
    const-string v2, "GeckoAppShell"

    .line 137
    .line 138
    const-string v5, "Tried to override screen DPI after it\'s already been set"

    .line 139
    .line 140
    invoke-static {v2, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 141
    .line 142
    .line 143
    monitor-exit v4

    .line 144
    goto :goto_2

    .line 145
    :catchall_1
    move-exception p0

    .line 146
    goto/16 :goto_8

    .line 147
    .line 148
    :cond_6
    :try_start_5
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 149
    .line 150
    .line 151
    move-result v2

    .line 152
    sput v2, Lorg/mozilla/gecko/GeckoAppShell;->k:I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 153
    .line 154
    monitor-exit v4

    .line 155
    :goto_2
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getScreenSizeOverride()Landroid/graphics/Rect;

    .line 156
    .line 157
    .line 158
    move-result-object v2

    .line 159
    const-class v5, Lorg/mozilla/gecko/GeckoAppShell;

    .line 160
    .line 161
    monitor-enter v5

    .line 162
    :try_start_6
    sput-object v2, Lorg/mozilla/gecko/GeckoAppShell;->j:Landroid/graphics/Rect;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 163
    .line 164
    monitor-exit v5

    .line 165
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getCrashHandler()Ljava/lang/Class;

    .line 166
    .line 167
    .line 168
    move-result-object v2

    .line 169
    const-class v4, Lorg/mozilla/gecko/GeckoAppShell;

    .line 170
    .line 171
    monitor-enter v4

    .line 172
    :try_start_7
    sput-object v2, Lorg/mozilla/gecko/GeckoAppShell;->c:Ljava/lang/Class;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 173
    .line 174
    monitor-exit v4

    .line 175
    invoke-static {}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->getInstance()Lorg/mozilla/geckoview/GeckoFontScaleListener;

    .line 176
    .line 177
    .line 178
    move-result-object v2

    .line 179
    invoke-virtual {v2, p1, p2}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->attachToContext(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)V

    .line 180
    .line 181
    .line 182
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getExtras()Landroid/os/Bundle;

    .line 183
    .line 184
    .line 185
    move-result-object v2

    .line 186
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getArguments()[Ljava/lang/String;

    .line 187
    .line 188
    .line 189
    move-result-object v4

    .line 190
    invoke-virtual {p2}, Lorg/mozilla/geckoview/RuntimeSettings;->getPrefsMap()Ljava/util/Map;

    .line 191
    .line 192
    .line 193
    move-result-object v5

    .line 194
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getConfigFilePath()Ljava/lang/String;

    .line 195
    .line 196
    .line 197
    move-result-object v6

    .line 198
    if-nez v6, :cond_8

    .line 199
    .line 200
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->isApplicationDebuggable(Landroid/content/Context;)Z

    .line 201
    .line 202
    .line 203
    move-result v7

    .line 204
    if-nez v7, :cond_7

    .line 205
    .line 206
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->isApplicationCurrentDebugApp(Landroid/content/Context;)Z

    .line 207
    .line 208
    .line 209
    move-result v7

    .line 210
    if-eqz v7, :cond_8

    .line 211
    .line 212
    :cond_7
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    .line 213
    .line 214
    .line 215
    move-result-object v6

    .line 216
    iget-object v6, v6, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 217
    .line 218
    const-string v7, "/data/local/tmp/"

    .line 219
    .line 220
    const-string v8, "-geckoview-config.yaml"

    .line 221
    .line 222
    invoke-static {v7, v6, v8}, Lyh;->j(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 223
    .line 224
    .line 225
    move-result-object v6

    .line 226
    :cond_8
    if-eqz v6, :cond_9

    .line 227
    .line 228
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    .line 229
    .line 230
    .line 231
    move-result v7

    .line 232
    if-nez v7, :cond_9

    .line 233
    .line 234
    :try_start_8
    new-instance v7, Ljava/io/File;

    .line 235
    .line 236
    invoke-direct {v7, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 237
    .line 238
    .line 239
    invoke-static {v7}, Lorg/mozilla/gecko/util/DebugConfig;->fromFile(Ljava/io/File;)Lorg/mozilla/gecko/util/DebugConfig;

    .line 240
    .line 241
    .line 242
    move-result-object v7

    .line 243
    const-string v8, "GeckoRuntime"

    .line 244
    .line 245
    invoke-virtual {v0, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 246
    .line 247
    .line 248
    move-result-object v0

    .line 249
    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    .line 251
    .line 252
    invoke-virtual {v7, v5}, Lorg/mozilla/gecko/util/DebugConfig;->mergeIntoPrefs(Ljava/util/Map;)Ljava/util/Map;

    .line 253
    .line 254
    .line 255
    move-result-object v5

    .line 256
    invoke-virtual {v7, v4}, Lorg/mozilla/gecko/util/DebugConfig;->mergeIntoArgs([Ljava/lang/String;)[Ljava/lang/String;

    .line 257
    .line 258
    .line 259
    move-result-object v4

    .line 260
    invoke-virtual {v7, v2}, Lorg/mozilla/gecko/util/DebugConfig;->mergeIntoExtras(Landroid/os/Bundle;)Landroid/os/Bundle;

    .line 261
    .line 262
    .line 263
    move-result-object v2
    :try_end_8
    .catch Lbm; {:try_start_8 .. :try_end_8} :catch_1
    .catch Ljava/io/FileNotFoundException; {:try_start_8 .. :try_end_8} :catch_2

    .line 264
    goto :goto_3

    .line 265
    :catch_1
    move-exception v0

    .line 266
    const-string v7, "GeckoRuntime"

    .line 267
    .line 268
    const-string v8, "Failed to add debug configuration from: "

    .line 269
    .line 270
    invoke-virtual {v8, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 271
    .line 272
    .line 273
    move-result-object v6

    .line 274
    invoke-static {v7, v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 275
    .line 276
    .line 277
    :catch_2
    :cond_9
    :goto_3
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->n:Lorg/mozilla/gecko/process/GeckoProcessManager;

    .line 278
    .line 279
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getIsolatedProcessEnabled()Z

    .line 280
    .line 281
    .line 282
    move-result v6

    .line 283
    iput-boolean v6, v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->j:Z

    .line 284
    .line 285
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getAppZygoteProcessEnabled()Z

    .line 286
    .line 287
    .line 288
    move-result v6

    .line 289
    iput-boolean v6, v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->k:Z

    .line 290
    .line 291
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoRuntime;->startCrashHelper()[I

    .line 292
    .line 293
    .line 294
    move-result-object v0

    .line 295
    new-instance v6, Lnz;

    .line 296
    .line 297
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 298
    .line 299
    .line 300
    iput-object v4, v6, Lnz;->a:[Ljava/lang/String;

    .line 301
    .line 302
    iput-object v2, v6, Lnz;->b:Landroid/os/Bundle;

    .line 303
    .line 304
    iput v1, v6, Lnz;->c:I

    .line 305
    .line 306
    iput-object v5, v6, Lnz;->d:Ljava/util/Map;

    .line 307
    .line 308
    const/4 v1, 0x0

    .line 309
    if-eqz v2, :cond_a

    .line 310
    .line 311
    const-string v4, "out_file"

    .line 312
    .line 313
    invoke-virtual {v2, v4}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 314
    .line 315
    .line 316
    move-result-object v2

    .line 317
    goto :goto_4

    .line 318
    :cond_a
    move-object v2, v1

    .line 319
    :goto_4
    iput-object v2, v6, Lnz;->f:Ljava/lang/String;

    .line 320
    .line 321
    iput-object v0, v6, Lnz;->g:[I

    .line 322
    .line 323
    new-instance v0, Loz;

    .line 324
    .line 325
    invoke-direct {v0, v6}, Loz;-><init>(Lnz;)V

    .line 326
    .line 327
    .line 328
    iget-boolean v2, v0, Loz;->f:Z

    .line 329
    .line 330
    if-eqz v2, :cond_c

    .line 331
    .line 332
    const-string v2, "org.mozilla.geckoview.test_runner"

    .line 333
    .line 334
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 335
    .line 336
    .line 337
    move-result-object p1

    .line 338
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 339
    .line 340
    .line 341
    move-result-object p1

    .line 342
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 343
    .line 344
    .line 345
    move-result p1

    .line 346
    if-eqz p1, :cond_b

    .line 347
    .line 348
    goto :goto_5

    .line 349
    :cond_b
    const-string p0, "Only the test app can run -xpcshell."

    .line 350
    .line 351
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 352
    .line 353
    .line 354
    return v3

    .line 355
    :cond_c
    :goto_5
    iget-boolean p1, v0, Loz;->f:Z

    .line 356
    .line 357
    if-eqz p1, :cond_d

    .line 358
    .line 359
    const/16 p1, 0x28

    .line 360
    .line 361
    invoke-virtual {p2, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setProcessCount(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 362
    .line 363
    .line 364
    :cond_d
    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->a(Loz;)Z

    .line 365
    .line 366
    .line 367
    move-result p1

    .line 368
    if-nez p1, :cond_e

    .line 369
    .line 370
    const-string p0, "GeckoRuntime"

    .line 371
    .line 372
    const-string p1, "init failed (could not initiate GeckoThread)"

    .line 373
    .line 374
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 375
    .line 376
    .line 377
    return v3

    .line 378
    :cond_e
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->d()Z

    .line 379
    .line 380
    .line 381
    move-result p1

    .line 382
    if-nez p1, :cond_f

    .line 383
    .line 384
    const-string p0, "GeckoRuntime"

    .line 385
    .line 386
    const-string p1, "init failed (GeckoThread already launched)"

    .line 387
    .line 388
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 389
    .line 390
    .line 391
    return v3

    .line 392
    :cond_f
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 393
    .line 394
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 395
    .line 396
    .line 397
    move-result-object p1

    .line 398
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mEventListener:Lzd;

    .line 399
    .line 400
    const-string v0, "Gecko:Exited"

    .line 401
    .line 402
    const-string v2, "GeckoView:Test:NewTab"

    .line 403
    .line 404
    const-string v3, "GeckoView:ServiceWorkerOpenWindow"

    .line 405
    .line 406
    const-string v4, "GeckoView:GeckoPreferences:Change"

    .line 407
    .line 408
    filled-new-array {v0, v2, v3, v4}, [Ljava/lang/String;

    .line 409
    .line 410
    .line 411
    move-result-object v0

    .line 412
    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lzd;[Ljava/lang/String;)V

    .line 413
    .line 414
    .line 415
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 416
    .line 417
    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->attachTo(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 418
    .line 419
    .line 420
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 421
    .line 422
    .line 423
    move-result-object p1

    .line 424
    const-string p2, "clipboard"

    .line 425
    .line 426
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 427
    .line 428
    .line 429
    sget-object p1, Lkl0;->q:Lkl0;

    .line 430
    .line 431
    iget-object p1, p1, Lkl0;->n:Ln70;

    .line 432
    .line 433
    new-instance p2, Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener;

    .line 434
    .line 435
    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 436
    .line 437
    .line 438
    invoke-virtual {p1, p2}, Ln70;->a(Lj70;)V

    .line 439
    .line 440
    .line 441
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mScreenChangeListener:Lcz;

    .line 442
    .line 443
    if-eqz p0, :cond_11

    .line 444
    .line 445
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 446
    .line 447
    .line 448
    move-result-object p1

    .line 449
    const-string p2, "display"

    .line 450
    .line 451
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 452
    .line 453
    .line 454
    move-result-object p1

    .line 455
    check-cast p1, Landroid/hardware/display/DisplayManager;

    .line 456
    .line 457
    if-nez p1, :cond_10

    .line 458
    .line 459
    goto :goto_6

    .line 460
    :cond_10
    invoke-virtual {p1, p0, v1}, Landroid/hardware/display/DisplayManager;->registerDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;Landroid/os/Handler;)V

    .line 461
    .line 462
    .line 463
    :cond_11
    :goto_6
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 464
    .line 465
    const/16 p1, 0x1f

    .line 466
    .line 467
    if-ge p0, p1, :cond_12

    .line 468
    .line 469
    goto :goto_7

    .line 470
    :cond_12
    new-instance p0, Lj3;

    .line 471
    .line 472
    const/4 p1, 0x5

    .line 473
    invoke-direct {p0, p1}, Lj3;-><init>(I)V

    .line 474
    .line 475
    .line 476
    invoke-static {p0}, Lux0;->e(Ljava/lang/Runnable;)V

    .line 477
    .line 478
    .line 479
    :goto_7
    const-string p0, "GeckoView Initialization START"

    .line 480
    .line 481
    invoke-static {}, Lorg/mozilla/geckoview/ProfilerController;->getProfilerTime()Ljava/lang/Double;

    .line 482
    .line 483
    .line 484
    move-result-object p1

    .line 485
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/ProfilerController;->addMarker(Ljava/lang/String;Ljava/lang/Double;)V

    .line 486
    .line 487
    .line 488
    const/4 p0, 0x1

    .line 489
    return p0

    .line 490
    :catchall_2
    move-exception p0

    .line 491
    :try_start_9
    monitor-exit v4
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 492
    throw p0

    .line 493
    :catchall_3
    move-exception p0

    .line 494
    :try_start_a
    monitor-exit v5
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 495
    throw p0

    .line 496
    :goto_8
    :try_start_b
    monitor-exit v4
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .line 497
    throw p0

    .line 498
    :goto_9
    :try_start_c
    monitor-exit v5
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    .line 499
    throw p0

    .line 500
    :catchall_4
    move-exception p0

    .line 501
    :try_start_d
    monitor-exit v4
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    .line 502
    throw p0
.end method

.method public isInteractiveWidgetDefaultResizesVisual()Z
    .locals 0

    .line 1
    sget-object p0, Lorg/mozilla/gecko/GeckoThread$State;->JNI_READY:Lorg/mozilla/gecko/GeckoThread$State;

    .line 2
    .line 3
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoThread;->c(Lorg/mozilla/gecko/GeckoThread$State;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    if-nez p0, :cond_0

    .line 8
    .line 9
    const/4 p0, 0x0

    .line 10
    return p0

    .line 11
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->isInteractiveWidgetDefaultResizesVisual()Z

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    return p0
.end method

.method public notifyTelemetryPrefChanged(Z)V
    .locals 0

    .line 1
    if-eqz p1, :cond_0

    .line 2
    .line 3
    const-string p0, "enabled"

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    const-string p0, "disabled"

    .line 7
    .line 8
    :goto_0
    const-string p1, "mobile-telemetry-pref-changed"

    .line 9
    .line 10
    invoke-static {p1, p0}, Lorg/mozilla/gecko/GeckoAppShell;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public orientationChanged()V
    .locals 0

    .line 27
    invoke-static {}, Lux0;->c()V

    .line 28
    invoke-static {}, Lorg/mozilla/gecko/f;->a()Lorg/mozilla/gecko/f;

    move-result-object p0

    invoke-virtual {p0}, Lorg/mozilla/gecko/f;->c()Z

    return-void
.end method

.method public orientationChanged(I)V
    .locals 2

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Lorg/mozilla/gecko/f;->a()Lorg/mozilla/gecko/f;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    .line 10
    .line 11
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->s:Lkx;

    .line 12
    .line 13
    sget v1, Lorg/mozilla/gecko/GeckoAppShell;->t:I

    .line 14
    .line 15
    invoke-interface {v0, v1}, Lkx;->b(I)I

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    invoke-static {p1, v0}, Lorg/mozilla/gecko/f;->b(II)Ldz;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/f;->d(Ldz;)Z

    .line 24
    .line 25
    .line 26
    return-void
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .locals 1

    .line 1
    const-class v0, Lorg/mozilla/geckoview/GeckoRuntime;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    check-cast p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 12
    .line 13
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 14
    .line 15
    return-void
.end method

.method public setActivityDelegate(Lorg/mozilla/geckoview/GeckoRuntime$ActivityDelegate;)V
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mActivityDelegate:Lorg/mozilla/geckoview/GeckoRuntime$ActivityDelegate;

    .line 5
    .line 6
    return-void
.end method

.method public setAutocompleteStorageDelegate(Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;)V
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mAutocompleteStorageProxy:Lorg/mozilla/geckoview/Autocomplete$StorageProxy;

    .line 5
    .line 6
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->setDelegate(Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public setCrashPullDelegate(Lorg/mozilla/geckoview/CrashPullController$Delegate;)V
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mCrashPullProxy:Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;

    .line 5
    .line 6
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;->setDelegate(Lorg/mozilla/geckoview/CrashPullController$Delegate;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public setDefaultPrefs(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    const-string v0, "GeckoView:SetDefaultPrefs"

    .line 6
    .line 7
    invoke-virtual {p0, v0, p1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public setDelegate(Lorg/mozilla/geckoview/GeckoRuntime$Delegate;)V
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mDelegate:Lorg/mozilla/geckoview/GeckoRuntime$Delegate;

    .line 5
    .line 6
    return-void
.end method

.method public setPreferencesObserverDelegate(Lorg/mozilla/geckoview/GeckoPreferenceController$Observer$Delegate;)V
    .locals 0
    .annotation build Lorg/mozilla/geckoview/ExperimentalGeckoViewApi;
    .end annotation

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mPreferencesObserverDelegate:Lorg/mozilla/geckoview/GeckoPreferenceController$Observer$Delegate;

    .line 2
    .line 3
    return-void
.end method

.method public setServiceWorkerDelegate(Lorg/mozilla/geckoview/GeckoRuntime$ServiceWorkerDelegate;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mServiceWorkerDelegate:Lorg/mozilla/geckoview/GeckoRuntime$ServiceWorkerDelegate;

    .line 2
    .line 3
    return-void
.end method

.method public setWebNotificationDelegate(Lorg/mozilla/geckoview/WebNotificationDelegate;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mNotificationDelegate:Lorg/mozilla/geckoview/WebNotificationDelegate;

    .line 2
    .line 3
    return-void
.end method

.method public shutdown()V
    .locals 2

    .line 1
    sget-object v0, Lorg/mozilla/gecko/GeckoSystemStateListener;->i:Lorg/mozilla/gecko/GeckoSystemStateListener;

    .line 2
    .line 3
    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoSystemStateListener;->c()V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mScreenChangeListener:Lcz;

    .line 7
    .line 8
    if-eqz p0, :cond_1

    .line 9
    .line 10
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    const-string v1, "display"

    .line 15
    .line 16
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    check-cast v0, Landroid/hardware/display/DisplayManager;

    .line 21
    .line 22
    if-nez v0, :cond_0

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_0
    invoke-virtual {v0, p0}, Landroid/hardware/display/DisplayManager;->unregisterDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;)V

    .line 26
    .line 27
    .line 28
    :cond_1
    :goto_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->forceQuit()V

    .line 29
    .line 30
    .line 31
    return-void
.end method

.method public startActivityForResult(Landroid/app/PendingIntent;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/PendingIntent;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Landroid/content/Intent;",
            ">;"
        }
    .end annotation

    .line 1
    sget-object v0, Lux0;->a:Ljava/lang/Thread;

    .line 2
    .line 3
    invoke-static {v0}, Lux0;->d(Ljava/lang/Thread;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    .line 10
    .line 11
    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 12
    .line 13
    .line 14
    new-instance v1, Ls9;

    .line 15
    .line 16
    const/4 v2, 0x4

    .line 17
    invoke-direct {v1, p0, p1, v0, v2}, Ls9;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 18
    .line 19
    .line 20
    invoke-static {v1}, Lux0;->f(Ljava/lang/Runnable;)V

    .line 21
    .line 22
    .line 23
    return-object v0

    .line 24
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mActivityDelegate:Lorg/mozilla/geckoview/GeckoRuntime$ActivityDelegate;

    .line 25
    .line 26
    if-nez p0, :cond_1

    .line 27
    .line 28
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 29
    .line 30
    const-string p1, "No delegate attached"

    .line 31
    .line 32
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    return-object p0

    .line 40
    :cond_1
    invoke-interface {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime$ActivityDelegate;->onStartActivityForResult(Landroid/app/PendingIntent;)Lorg/mozilla/geckoview/GeckoResult;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    if-nez p0, :cond_2

    .line 45
    .line 46
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 47
    .line 48
    const-string p1, "No result"

    .line 49
    .line 50
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    :cond_2
    return-object p0
.end method

.method public textScaleFactor()F
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntime;->getSettings()Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getFontSizeFactor()F

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method

.method public usesDarkTheme()Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntime;->getSettings()Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getPreferredColorScheme()I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    const/4 v0, -0x1

    .line 10
    if-eq p0, v0, :cond_1

    .line 11
    .line 12
    const/4 v0, 0x1

    .line 13
    if-eq p0, v0, :cond_0

    .line 14
    .line 15
    const/4 p0, 0x0

    .line 16
    return p0

    .line 17
    :cond_0
    return v0

    .line 18
    :cond_1
    sget-object p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->i:Lorg/mozilla/gecko/GeckoSystemStateListener;

    .line 19
    .line 20
    iget-boolean p0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->d:Z

    .line 21
    .line 22
    return p0
.end method

.method public warmUp()V
    .locals 4

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    sget-boolean p0, Lorg/mozilla/geckoview/GeckoRuntime;->sHasWarmedUpChildProcesses:Z

    .line 5
    .line 6
    if-eqz p0, :cond_0

    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    sget-object p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->n:Lorg/mozilla/gecko/process/GeckoProcessManager;

    .line 10
    .line 11
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 12
    .line 13
    filled-new-array {v0}, [Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->launcherThread()Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    new-instance v2, Lorg/mozilla/gecko/process/a;

    .line 25
    .line 26
    const/4 v3, 0x1

    .line 27
    invoke-direct {v2, v3, p0, v0}, Lorg/mozilla/gecko/process/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 28
    .line 29
    .line 30
    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 31
    .line 32
    .line 33
    sput-boolean v3, Lorg/mozilla/geckoview/GeckoRuntime;->sHasWarmedUpChildProcesses:Z

    .line 34
    .line 35
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 2
    .line 3
    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
