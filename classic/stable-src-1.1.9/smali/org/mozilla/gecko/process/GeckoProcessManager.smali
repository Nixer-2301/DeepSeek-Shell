.class public final Lorg/mozilla/gecko/process/GeckoProcessManager;
.super Ls30;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;
    }
.end annotation


# static fields
.field public static final n:Lorg/mozilla/gecko/process/GeckoProcessManager;


# instance fields
.field public final c:Ljava/lang/String;

.field public j:Z

.field public k:Z

.field public final l:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

.field public final m:Ljava/util/ArrayDeque;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->n:Lorg/mozilla/gecko/process/GeckoProcessManager;

    .line 7
    .line 8
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "org.mozilla.gecko.process.IProcessManager"

    .line 5
    .line 6
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    iput-boolean v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->j:Z

    .line 11
    .line 12
    iput-boolean v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->k:Z

    .line 13
    .line 14
    new-instance v0, Ljava/util/ArrayDeque;

    .line 15
    .line 16
    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    .line 17
    .line 18
    .line 19
    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->m:Ljava/util/ArrayDeque;

    .line 20
    .line 21
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    .line 22
    .line 23
    invoke-direct {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;-><init>()V

    .line 24
    .line 25
    .line 26
    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->l:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    .line 27
    .line 28
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->c:Ljava/lang/String;

    .line 37
    .line 38
    return-void
.end method

.method public static getCompositorSurfaceManager()Lorg/mozilla/gecko/gfx/CompositorSurfaceManager;
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;

    .line 2
    .line 3
    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessType;->GPU:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v0, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;-><init>(Lorg/mozilla/gecko/process/GeckoProcessType;Ljava/lang/Object;)V

    .line 7
    .line 8
    .line 9
    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessManager;->n:Lorg/mozilla/gecko/process/GeckoProcessManager;

    .line 10
    .line 11
    iget-object v1, v1, Lorg/mozilla/gecko/process/GeckoProcessManager;->l:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    .line 12
    .line 13
    invoke-virtual {v1, v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getExistingConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lorg/mozilla/gecko/process/c;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    check-cast v0, Lsy;

    .line 18
    .line 19
    if-nez v0, :cond_0

    .line 20
    .line 21
    return-object v2

    .line 22
    :cond_0
    iget-object v1, v0, Lsy;->n:Lorg/mozilla/gecko/gfx/CompositorSurfaceManager;

    .line 23
    .line 24
    if-nez v1, :cond_1

    .line 25
    .line 26
    iget-object v1, v0, Lorg/mozilla/gecko/process/c;->k:Lw20;

    .line 27
    .line 28
    if-eqz v1, :cond_1

    .line 29
    .line 30
    :try_start_0
    new-instance v2, Lorg/mozilla/gecko/gfx/CompositorSurfaceManager;

    .line 31
    .line 32
    invoke-interface {v1}, Lw20;->j()Ld30;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 37
    .line 38
    .line 39
    iput-object v1, v2, Lorg/mozilla/gecko/gfx/CompositorSurfaceManager;->a:Ld30;

    .line 40
    .line 41
    iput-object v2, v0, Lsy;->n:Lorg/mozilla/gecko/gfx/CompositorSurfaceManager;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 42
    .line 43
    :catch_0
    :cond_1
    iget-object v0, v0, Lsy;->n:Lorg/mozilla/gecko/gfx/CompositorSurfaceManager;

    .line 44
    .line 45
    return-object v0
.end method

.method public static h(Lorg/mozilla/gecko/process/GeckoProcessManager;)V
    .locals 3

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->m:Ljava/util/ArrayDeque;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    check-cast v0, Lorg/mozilla/gecko/process/c;

    .line 17
    .line 18
    if-eqz v0, :cond_0

    .line 19
    .line 20
    invoke-virtual {v0}, Lorg/mozilla/gecko/process/c;->g()Lorg/mozilla/geckoview/GeckoResult;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    new-instance v1, Lx2;

    .line 25
    .line 26
    const/16 v2, 0x11

    .line 27
    .line 28
    invoke-direct {v1, p0, v2}, Lx2;-><init>(Ljava/lang/Object;I)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->finally_(Ljava/lang/Runnable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 32
    .line 33
    .line 34
    :cond_0
    return-void
.end method

.method public static i(Lorg/mozilla/gecko/process/GeckoProcessType;)Z
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 2
    .line 3
    if-eq p0, v0, :cond_1

    .line 4
    .line 5
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT_ISOLATED:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 6
    .line 7
    if-eq p0, v0, :cond_1

    .line 8
    .line 9
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT_ISOLATED_WITH_ZYGOTE:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 10
    .line 11
    if-ne p0, v0, :cond_0

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    const/4 p0, 0x0

    .line 15
    return p0

    .line 16
    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 17
    return p0
.end method

.method private static native nativeGetEditableParent(Lorg/mozilla/gecko/IGeckoEditableChild;JJ)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method private static setEditableChildParent(Lorg/mozilla/gecko/IGeckoEditableChild;Lorg/mozilla/gecko/IGeckoEditableParent;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    :try_start_0
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/IGeckoEditableChild;->transferParent(Lorg/mozilla/gecko/IGeckoEditableParent;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2
    .line 3
    .line 4
    return-void

    .line 5
    :catch_0
    move-exception p0

    .line 6
    const-string p1, "GeckoProcessManager"

    .line 7
    .line 8
    const-string v0, "Cannot set parent"

    .line 9
    .line 10
    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method private static setProcessPriority(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    new-instance v0, Lorg/mozilla/gecko/process/b;

    .line 2
    .line 3
    invoke-direct {v0, p0, p1, p2}, Lorg/mozilla/gecko/process/b;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)V

    .line 4
    .line 5
    .line 6
    invoke-static {v0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->runOnLauncherThread(Ljava/lang/Runnable;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method private static shutdownProcess(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->n:Lorg/mozilla/gecko/process/GeckoProcessManager;

    .line 5
    .line 6
    iget-object v0, v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->l:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    .line 7
    .line 8
    invoke-virtual {v0, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getExistingConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lorg/mozilla/gecko/process/c;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    if-nez p0, :cond_0

    .line 13
    .line 14
    return-void

    .line 15
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/c;->h()Lorg/mozilla/geckoview/GeckoResult;

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method private static start(Lorg/mozilla/gecko/process/GeckoProcessType;[Ljava/lang/String;[I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/process/GeckoProcessType;",
            "[",
            "Ljava/lang/String;",
            "[I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Integer;",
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
    new-instance v1, Lk9;

    .line 7
    .line 8
    new-instance v2, Lnz;

    .line 9
    .line 10
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object p1, v2, Lnz;->a:[Ljava/lang/String;

    .line 14
    .line 15
    const-string p1, "MOZ_ANDROID_USER_SERIAL_NUMBER"

    .line 16
    .line 17
    invoke-static {p1}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    iput-object p1, v2, Lnz;->e:Ljava/lang/String;

    .line 22
    .line 23
    sget-object p1, Lorg/mozilla/gecko/GeckoThread;->n:Lorg/mozilla/gecko/GeckoThread;

    .line 24
    .line 25
    monitor-enter p1

    .line 26
    :try_start_0
    iget-boolean v3, p1, Lorg/mozilla/gecko/GeckoThread;->c:Z

    .line 27
    .line 28
    if-nez v3, :cond_0

    .line 29
    .line 30
    monitor-exit p1

    .line 31
    const/4 v3, 0x0

    .line 32
    goto :goto_0

    .line 33
    :catchall_0
    move-exception p0

    .line 34
    goto :goto_4

    .line 35
    :cond_0
    new-instance v3, Landroid/os/Bundle;

    .line 36
    .line 37
    iget-object v4, p1, Lorg/mozilla/gecko/GeckoThread;->j:Loz;

    .line 38
    .line 39
    iget-object v4, v4, Loz;->b:Landroid/os/Bundle;

    .line 40
    .line 41
    invoke-direct {v3, v4}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    .line 42
    .line 43
    .line 44
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 45
    :goto_0
    iput-object v3, v2, Lnz;->b:Landroid/os/Bundle;

    .line 46
    .line 47
    monitor-enter p1

    .line 48
    :try_start_1
    iget-boolean v3, p1, Lorg/mozilla/gecko/GeckoThread;->c:Z

    .line 49
    .line 50
    const/4 v4, 0x0

    .line 51
    if-nez v3, :cond_1

    .line 52
    .line 53
    monitor-exit p1

    .line 54
    move v3, v4

    .line 55
    goto :goto_1

    .line 56
    :catchall_1
    move-exception p0

    .line 57
    goto :goto_3

    .line 58
    :cond_1
    iget-object v3, p1, Lorg/mozilla/gecko/GeckoThread;->j:Loz;

    .line 59
    .line 60
    iget v3, v3, Loz;->c:I

    .line 61
    .line 62
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 63
    :goto_1
    sget-object p1, Lorg/mozilla/gecko/process/GeckoProcessType;->PARENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 64
    .line 65
    if-eq p0, p1, :cond_2

    .line 66
    .line 67
    const/4 p1, 0x1

    .line 68
    goto :goto_2

    .line 69
    :cond_2
    move p1, v4

    .line 70
    :goto_2
    and-int/lit8 v3, v3, 0x4

    .line 71
    .line 72
    if-eqz p1, :cond_3

    .line 73
    .line 74
    const/16 v4, 0x10

    .line 75
    .line 76
    :cond_3
    or-int p1, v3, v4

    .line 77
    .line 78
    iput p1, v2, Lnz;->c:I

    .line 79
    .line 80
    iput-object p2, v2, Lnz;->g:[I

    .line 81
    .line 82
    new-instance p1, Loz;

    .line 83
    .line 84
    invoke-direct {p1, v2}, Loz;-><init>(Lnz;)V

    .line 85
    .line 86
    .line 87
    invoke-direct {v1, p0, p1}, Lk9;-><init>(Lorg/mozilla/gecko/process/GeckoProcessType;Loz;)V

    .line 88
    .line 89
    .line 90
    new-instance p1, Ls9;

    .line 91
    .line 92
    const/4 p2, 0x3

    .line 93
    invoke-direct {p1, v1, v0, p0, p2}, Ls9;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 94
    .line 95
    .line 96
    invoke-static {p1}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->runOnLauncherThread(Ljava/lang/Runnable;)V

    .line 97
    .line 98
    .line 99
    return-object v0

    .line 100
    :goto_3
    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 101
    throw p0

    .line 102
    :goto_4
    :try_start_3
    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 103
    throw p0
.end method


# virtual methods
.method public final E(Lorg/mozilla/gecko/IGeckoEditableChild;JJ)V
    .locals 0

    .line 1
    invoke-static {p1, p2, p3, p4, p5}, Lorg/mozilla/gecko/process/GeckoProcessManager;->nativeGetEditableParent(Lorg/mozilla/gecko/IGeckoEditableChild;JJ)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public final l(Lk9;Ljava/util/ArrayList;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 5

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p1, Lk9;->j:Ljava/lang/Object;

    .line 5
    .line 6
    check-cast v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 7
    .line 8
    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->l:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    .line 9
    .line 10
    invoke-virtual {v1, v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getConnectionForStart(Lorg/mozilla/gecko/process/GeckoProcessType;)Lorg/mozilla/gecko/process/c;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    invoke-virtual {v0}, Lorg/mozilla/gecko/process/c;->g()Lorg/mozilla/geckoview/GeckoResult;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    new-instance v2, Ljo;

    .line 19
    .line 20
    invoke-direct {v2, p0, p1, v0}, Ljo;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    new-instance v2, Loy;

    .line 28
    .line 29
    const/4 v3, 0x4

    .line 30
    invoke-direct {v2, v3}, Loy;-><init>(I)V

    .line 31
    .line 32
    .line 33
    new-instance v4, Lpy;

    .line 34
    .line 35
    invoke-direct {v4, p0, v0}, Lpy;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager;Lorg/mozilla/gecko/process/c;)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v1, v2, v4}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    new-instance v1, Loy;

    .line 43
    .line 44
    invoke-direct {v1, v3}, Loy;-><init>(I)V

    .line 45
    .line 46
    .line 47
    new-instance v2, Ljo;

    .line 48
    .line 49
    invoke-direct {v2, p0, p1, p2}, Ljo;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    return-object p0
.end method

.method public final r(Landroid/os/IBinder;)Lw30;
    .locals 3

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->isGpuProcessEnabled()Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    const/4 v0, 0x0

    .line 6
    :try_start_0
    new-instance v1, Lorg/mozilla/geckoview/GeckoResult;

    .line 7
    .line 8
    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 9
    .line 10
    .line 11
    const/4 v2, 0x0

    .line 12
    if-eqz p0, :cond_0

    .line 13
    .line 14
    new-instance p0, Lorg/mozilla/gecko/process/a;

    .line 15
    .line 16
    invoke-direct {p0, v2, v1, p1}, Lorg/mozilla/gecko/process/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 17
    .line 18
    .line 19
    invoke-static {p0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->runOnLauncherThread(Ljava/lang/Runnable;)V

    .line 20
    .line 21
    .line 22
    goto :goto_1

    .line 23
    :catchall_0
    move-exception p0

    .line 24
    goto :goto_2

    .line 25
    :cond_0
    sget-object p0, Lorg/mozilla/gecko/gfx/b;->m:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 26
    .line 27
    sget-object p0, Lorg/mozilla/gecko/GeckoThread$State;->JNI_READY:Lorg/mozilla/gecko/GeckoThread$State;

    .line 28
    .line 29
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoThread;->c(Lorg/mozilla/gecko/GeckoThread$State;)Z

    .line 30
    .line 31
    .line 32
    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 33
    if-eqz p0, :cond_1

    .line 34
    .line 35
    :try_start_1
    new-instance p0, Lorg/mozilla/gecko/gfx/b;

    .line 36
    .line 37
    invoke-direct {p0, v2, p1}, Lorg/mozilla/gecko/gfx/b;-><init>(ILandroid/os/IBinder;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 38
    .line 39
    .line 40
    goto :goto_0

    .line 41
    :catch_0
    :cond_1
    move-object p0, v0

    .line 42
    :goto_0
    :try_start_2
    invoke-virtual {v1, p0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    :goto_1
    const-wide/16 p0, 0x64

    .line 46
    .line 47
    invoke-virtual {v1, p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->poll(J)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    check-cast p0, Lw30;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 52
    .line 53
    return-object p0

    .line 54
    :goto_2
    const-string p1, "GeckoProcessManager"

    .line 55
    .line 56
    const-string v1, "Error in getSurfaceAllocator"

    .line 57
    .line 58
    invoke-static {p1, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 59
    .line 60
    .line 61
    return-object v0
.end method
