.class final Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lj70;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoRuntime;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "LifecycleListener"
.end annotation


# instance fields
.field private mPaused:Z

.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoRuntime;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoRuntime;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener;->this$0:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 p1, 0x0

    .line 7
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener;->mPaused:Z

    .line 8
    .line 9
    return-void
.end method

.method public static synthetic a()V
    .locals 0

    .line 1
    invoke-static {}, Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener;->lambda$onResume$0()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic lambda$onResume$0()V
    .locals 1

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lorg/mozilla/gecko/Clipboard;->c(Landroid/content/Context;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 1
    .annotation runtime Lki0;
        value = .enum Le70;->ON_CREATE:Le70;
    .end annotation

    .line 1
    const-string p0, "GeckoRuntime"

    .line 2
    .line 3
    const-string v0, "Lifecycle: onCreate"

    .line 4
    .line 5
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public onPause()V
    .locals 2
    .annotation runtime Lki0;
        value = .enum Le70;->ON_PAUSE:Le70;
    .end annotation

    .line 1
    const-string v0, "GeckoRuntime"

    .line 2
    .line 3
    const-string v1, "Lifecycle: onPause"

    .line 4
    .line 5
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    .line 7
    .line 8
    const/4 v0, 0x1

    .line 9
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener;->mPaused:Z

    .line 10
    .line 11
    sput-boolean v0, Lorg/mozilla/gecko/GeckoAppShell;->f:Z

    .line 12
    .line 13
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->k()Z

    .line 14
    .line 15
    .line 16
    invoke-static {}, Lorg/mozilla/gecko/GeckoNetworkManager;->b()Lorg/mozilla/gecko/GeckoNetworkManager;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    const/4 v0, 0x2

    .line 21
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->d(I)V

    .line 22
    .line 23
    .line 24
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->e()V

    .line 25
    .line 26
    .line 27
    return-void
.end method

.method public onResume()V
    .locals 3
    .annotation runtime Lki0;
        value = .enum Le70;->ON_RESUME:Le70;
    .end annotation

    .line 1
    const-string v0, "GeckoRuntime"

    .line 2
    .line 3
    const-string v1, "Lifecycle: onResume"

    .line 4
    .line 5
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    .line 7
    .line 8
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener;->mPaused:Z

    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->f()V

    .line 13
    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    const-string v1, "GeckoView:InitialForeground"

    .line 21
    .line 22
    const/4 v2, 0x0

    .line 23
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 24
    .line 25
    .line 26
    :goto_0
    const/4 v0, 0x0

    .line 27
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener;->mPaused:Z

    .line 28
    .line 29
    sput-boolean v0, Lorg/mozilla/gecko/GeckoAppShell;->f:Z

    .line 30
    .line 31
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->k()Z

    .line 32
    .line 33
    .line 34
    invoke-static {}, Lorg/mozilla/gecko/GeckoNetworkManager;->b()Lorg/mozilla/gecko/GeckoNetworkManager;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    iput-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->a:Landroid/content/Context;

    .line 43
    .line 44
    const/4 v1, 0x1

    .line 45
    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/GeckoNetworkManager;->d(I)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->c(Landroid/content/Context;)V

    .line 49
    .line 50
    .line 51
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    invoke-static {p0}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    .line 56
    .line 57
    .line 58
    move-result p0

    .line 59
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->r:Ljava/lang/Boolean;

    .line 64
    .line 65
    sget-object p0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    .line 66
    .line 67
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoThread;->c(Lorg/mozilla/gecko/GeckoThread$State;)Z

    .line 68
    .line 69
    .line 70
    move-result p0

    .line 71
    if-eqz p0, :cond_1

    .line 72
    .line 73
    sget-object p0, Lux0;->c:Landroid/os/Handler;

    .line 74
    .line 75
    new-instance v0, Lorg/mozilla/geckoview/e;

    .line 76
    .line 77
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 78
    .line 79
    .line 80
    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 81
    .line 82
    .line 83
    :cond_1
    return-void
.end method

.method public onStart()V
    .locals 1
    .annotation runtime Lki0;
        value = .enum Le70;->ON_START:Le70;
    .end annotation

    .line 1
    const-string p0, "GeckoRuntime"

    .line 2
    .line 3
    const-string v0, "Lifecycle: onStart"

    .line 4
    .line 5
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    .line 7
    .line 8
    return-void
.end method
