.class public Lorg/mozilla/gecko/GeckoThread;
.super Ljava/lang/Thread;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/GeckoThread$State;
    }
.end annotation


# static fields
.field private static final clsLoader:Ljava/lang/ClassLoader;
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final l:Lorg/mozilla/gecko/NativeQueue;

.field public static final m:Lj3;

.field private static msgQueue:Landroid/os/MessageQueue;
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final n:Lorg/mozilla/gecko/GeckoThread;

.field public static o:Ljava/util/LinkedList;

.field private static uiThreadId:I
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field


# instance fields
.field public c:Z

.field public j:Loz;

.field public k:Lde0;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 1
    new-instance v0, Lorg/mozilla/gecko/NativeQueue;

    .line 2
    .line 3
    sget-object v1, Lorg/mozilla/gecko/GeckoThread$State;->INITIAL:Lorg/mozilla/gecko/GeckoThread$State;

    .line 4
    .line 5
    sget-object v2, Lorg/mozilla/gecko/GeckoThread$State;->RUNNING:Lorg/mozilla/gecko/GeckoThread$State;

    .line 6
    .line 7
    invoke-direct {v0, v1, v2}, Lorg/mozilla/gecko/NativeQueue;-><init>(Lch0;Lch0;)V

    .line 8
    .line 9
    .line 10
    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->l:Lorg/mozilla/gecko/NativeQueue;

    .line 11
    .line 12
    new-instance v0, Lj3;

    .line 13
    .line 14
    const/4 v1, 0x6

    .line 15
    invoke-direct {v0, v1}, Lj3;-><init>(I)V

    .line 16
    .line 17
    .line 18
    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->m:Lj3;

    .line 19
    .line 20
    new-instance v2, Lorg/mozilla/gecko/GeckoThread;

    .line 21
    .line 22
    const-string v5, "Gecko"

    .line 23
    .line 24
    const-wide/32 v6, 0x800000

    .line 25
    .line 26
    .line 27
    const/4 v3, 0x0

    .line 28
    const/4 v4, 0x0

    .line 29
    invoke-direct/range {v2 .. v7}, Ljava/lang/Thread;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;Ljava/lang/String;J)V

    .line 30
    .line 31
    .line 32
    sput-object v2, Lorg/mozilla/gecko/GeckoThread;->n:Lorg/mozilla/gecko/GeckoThread;

    .line 33
    .line 34
    const-class v0, Lorg/mozilla/gecko/GeckoThread;

    .line 35
    .line 36
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->clsLoader:Ljava/lang/ClassLoader;

    .line 41
    .line 42
    new-instance v0, Ljava/util/LinkedList;

    .line 43
    .line 44
    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 45
    .line 46
    .line 47
    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->o:Ljava/util/LinkedList;

    .line 48
    .line 49
    return-void
.end method

.method public static a(Loz;)Z
    .locals 2

    .line 1
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->n:Lorg/mozilla/gecko/GeckoThread;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    invoke-static {}, Lux0;->c()V

    .line 5
    .line 6
    .line 7
    invoke-static {}, Landroid/os/Process;->myTid()I

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    sput v1, Lorg/mozilla/gecko/GeckoThread;->uiThreadId:I

    .line 12
    .line 13
    iget-boolean v1, v0, Lorg/mozilla/gecko/GeckoThread;->c:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 14
    .line 15
    if-eqz v1, :cond_0

    .line 16
    .line 17
    monitor-exit v0

    .line 18
    const/4 p0, 0x0

    .line 19
    return p0

    .line 20
    :cond_0
    :try_start_1
    iput-object p0, v0, Lorg/mozilla/gecko/GeckoThread;->j:Loz;

    .line 21
    .line 22
    const/4 p0, 0x1

    .line 23
    iput-boolean p0, v0, Lorg/mozilla/gecko/GeckoThread;->c:Z

    .line 24
    .line 25
    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 26
    .line 27
    .line 28
    monitor-exit v0

    .line 29
    return p0

    .line 30
    :catchall_0
    move-exception p0

    .line 31
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 32
    throw p0
.end method

.method public static b(Lorg/mozilla/gecko/GeckoThread$State;)Z
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->l:Lorg/mozilla/gecko/NativeQueue;

    .line 2
    .line 3
    iget-object v0, v0, Lorg/mozilla/gecko/NativeQueue;->a:Lch0;

    .line 4
    .line 5
    invoke-interface {v0, p0}, Lch0;->is(Lch0;)Z

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method

.method public static c(Lorg/mozilla/gecko/GeckoThread$State;)Z
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->l:Lorg/mozilla/gecko/NativeQueue;

    .line 2
    .line 3
    iget-object v0, v0, Lorg/mozilla/gecko/NativeQueue;->a:Lch0;

    .line 4
    .line 5
    invoke-interface {v0, p0}, Lch0;->isAtLeast(Lch0;)Z

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method

.method private static checkAndSetState(Lorg/mozilla/gecko/GeckoThread$State;Lorg/mozilla/gecko/GeckoThread$State;)Z
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->l:Lorg/mozilla/gecko/NativeQueue;

    .line 2
    .line 3
    invoke-virtual {v0, p0, p1}, Lorg/mozilla/gecko/NativeQueue;->a(Lch0;Lch0;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    if-eqz p0, :cond_2

    .line 8
    .line 9
    const-string v0, "GeckoThread"

    .line 10
    .line 11
    new-instance v1, Ljava/lang/StringBuilder;

    .line 12
    .line 13
    const-string v2, "State changed to "

    .line 14
    .line 15
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 26
    .line 27
    .line 28
    sget-object p1, Lorg/mozilla/gecko/GeckoThread;->o:Ljava/util/LinkedList;

    .line 29
    .line 30
    monitor-enter p1

    .line 31
    :try_start_0
    new-instance v0, Ljava/util/LinkedList;

    .line 32
    .line 33
    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 34
    .line 35
    .line 36
    sget-object v1, Lorg/mozilla/gecko/GeckoThread;->o:Ljava/util/LinkedList;

    .line 37
    .line 38
    invoke-virtual {v1}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 43
    .line 44
    .line 45
    move-result v2

    .line 46
    if-eqz v2, :cond_1

    .line 47
    .line 48
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object v2

    .line 52
    check-cast v2, Lorg/mozilla/gecko/i;

    .line 53
    .line 54
    iget-object v3, v2, Lorg/mozilla/gecko/i;->c:Lorg/mozilla/gecko/GeckoThread$State;

    .line 55
    .line 56
    invoke-static {v3}, Lorg/mozilla/gecko/GeckoThread;->c(Lorg/mozilla/gecko/GeckoThread$State;)Z

    .line 57
    .line 58
    .line 59
    move-result v3

    .line 60
    if-nez v3, :cond_0

    .line 61
    .line 62
    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 63
    .line 64
    .line 65
    goto :goto_0

    .line 66
    :catchall_0
    move-exception p0

    .line 67
    goto :goto_1

    .line 68
    :cond_0
    const/4 v3, 0x0

    .line 69
    invoke-virtual {v2, v3}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 70
    .line 71
    .line 72
    goto :goto_0

    .line 73
    :cond_1
    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->o:Ljava/util/LinkedList;

    .line 74
    .line 75
    monitor-exit p1

    .line 76
    return p0

    .line 77
    :goto_1
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 78
    throw p0

    .line 79
    :cond_2
    return p0
.end method

.method public static native crash()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public static d()Z
    .locals 2

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->INITIAL:Lorg/mozilla/gecko/GeckoThread$State;

    .line 5
    .line 6
    sget-object v1, Lorg/mozilla/gecko/GeckoThread$State;->LAUNCHED:Lorg/mozilla/gecko/GeckoThread$State;

    .line 7
    .line 8
    invoke-static {v0, v1}, Lorg/mozilla/gecko/GeckoThread;->checkAndSetState(Lorg/mozilla/gecko/GeckoThread$State;Lorg/mozilla/gecko/GeckoThread$State;)Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->n:Lorg/mozilla/gecko/GeckoThread;

    .line 15
    .line 16
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 17
    .line 18
    .line 19
    const/4 v0, 0x1

    .line 20
    return v0

    .line 21
    :cond_0
    const/4 v0, 0x0

    .line 22
    return v0
.end method

.method public static e()V
    .locals 4

    .line 1
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    .line 2
    .line 3
    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->c(Lorg/mozilla/gecko/GeckoThread$State;)Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->nativeOnPause()V

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    const/4 v1, 0x0

    .line 14
    new-array v1, v1, [Ljava/lang/Object;

    .line 15
    .line 16
    const-class v2, Lorg/mozilla/gecko/GeckoThread;

    .line 17
    .line 18
    const-string v3, "nativeOnPause"

    .line 19
    .line 20
    invoke-static {v0, v2, v3, v1}, Lorg/mozilla/gecko/GeckoThread;->h(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    return-void
.end method

.method public static f()V
    .locals 4

    .line 1
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    .line 2
    .line 3
    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->c(Lorg/mozilla/gecko/GeckoThread$State;)Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->nativeOnResume()V

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    const/4 v1, 0x0

    .line 14
    new-array v1, v1, [Ljava/lang/Object;

    .line 15
    .line 16
    const-class v2, Lorg/mozilla/gecko/GeckoThread;

    .line 17
    .line 18
    const-string v3, "nativeOnResume"

    .line 19
    .line 20
    invoke-static {v0, v2, v3, v1}, Lorg/mozilla/gecko/GeckoThread;->h(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    return-void
.end method

.method public static native forceQuit()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public static varargs g(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 7

    .line 1
    const-class v2, Lorg/mozilla/gecko/GeckoNetworkManager;

    .line 2
    .line 3
    sget-object v1, Lorg/mozilla/gecko/GeckoThread;->l:Lorg/mozilla/gecko/NativeQueue;

    .line 4
    .line 5
    monitor-enter v1

    .line 6
    :try_start_0
    iget-object v6, v1, Lorg/mozilla/gecko/NativeQueue;->b:Lch0;

    .line 7
    .line 8
    const/4 v4, 0x0

    .line 9
    move-object v3, p0

    .line 10
    move-object v5, p1

    .line 11
    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/gecko/NativeQueue;->d(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Lch0;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 12
    .line 13
    .line 14
    monitor-exit v1

    .line 15
    return-void

    .line 16
    :catchall_0
    move-exception v0

    .line 17
    move-object p0, v0

    .line 18
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 19
    throw p0
.end method

.method public static varargs h(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 7

    .line 1
    sget-object v1, Lorg/mozilla/gecko/GeckoThread;->l:Lorg/mozilla/gecko/NativeQueue;

    .line 2
    .line 3
    monitor-enter v1

    .line 4
    const/4 v4, 0x0

    .line 5
    move-object v6, p0

    .line 6
    move-object v2, p1

    .line 7
    move-object v3, p2

    .line 8
    move-object v5, p3

    .line 9
    :try_start_0
    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/gecko/NativeQueue;->d(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Lch0;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 10
    .line 11
    .line 12
    monitor-exit v1

    .line 13
    return-void

    .line 14
    :catchall_0
    move-exception v0

    .line 15
    move-object p0, v0

    .line 16
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 17
    throw p0
.end method

.method public static varargs i(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 7

    .line 1
    sget-object v1, Lorg/mozilla/gecko/GeckoThread;->l:Lorg/mozilla/gecko/NativeQueue;

    .line 2
    .line 3
    monitor-enter v1

    .line 4
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    move-result-object v2

    .line 8
    move-object v6, p0

    .line 9
    move-object v4, p1

    .line 10
    move-object v3, p2

    .line 11
    move-object v5, p3

    .line 12
    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/gecko/NativeQueue;->d(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Lch0;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 13
    .line 14
    .line 15
    monitor-exit v1

    .line 16
    return-void

    .line 17
    :catchall_0
    move-exception v0

    .line 18
    move-object p0, v0

    .line 19
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 20
    throw p0
.end method

.method private static isChildProcess()Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->n:Lorg/mozilla/gecko/GeckoThread;

    .line 2
    .line 3
    iget-object v0, v0, Lorg/mozilla/gecko/GeckoThread;->j:Loz;

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    iget v0, v0, Loz;->c:I

    .line 8
    .line 9
    and-int/lit8 v0, v0, 0x10

    .line 10
    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    const/4 v0, 0x1

    .line 14
    return v0

    .line 15
    :cond_0
    const/4 v0, 0x0

    .line 16
    return v0
.end method

.method public static j(Lorg/mozilla/gecko/GeckoThread$State;)Lorg/mozilla/gecko/i;
    .locals 2

    .line 1
    new-instance v0, Lorg/mozilla/gecko/i;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lorg/mozilla/gecko/i;-><init>(Lorg/mozilla/gecko/GeckoThread$State;)V

    .line 4
    .line 5
    .line 6
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoThread;->c(Lorg/mozilla/gecko/GeckoThread$State;)Z

    .line 7
    .line 8
    .line 9
    move-result p0

    .line 10
    if-eqz p0, :cond_0

    .line 11
    .line 12
    const/4 p0, 0x0

    .line 13
    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    return-object v0

    .line 17
    :cond_0
    sget-object p0, Lorg/mozilla/gecko/GeckoThread;->o:Ljava/util/LinkedList;

    .line 18
    .line 19
    monitor-enter p0

    .line 20
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoThread;->o:Ljava/util/LinkedList;

    .line 21
    .line 22
    invoke-virtual {v1, v0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    monitor-exit p0

    .line 26
    return-object v0

    .line 27
    :catchall_0
    move-exception v0

    .line 28
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 29
    throw v0
.end method

.method private static native nativeCreateServices(Ljava/lang/String;Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method private static native nativeOnPause()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method private static native nativeOnResume()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method private static pumpMessageLoop(Landroid/os/Message;)Z
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    sget-object v0, Lux0;->c:Landroid/os/Handler;

    .line 2
    .line 3
    iget-object v1, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 4
    .line 5
    if-ne v1, v0, :cond_0

    .line 6
    .line 7
    invoke-virtual {p0}, Landroid/os/Message;->getTarget()Landroid/os/Handler;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    if-ne v1, v0, :cond_0

    .line 12
    .line 13
    const/4 p0, 0x0

    .line 14
    return p0

    .line 15
    :cond_0
    invoke-virtual {p0}, Landroid/os/Message;->getTarget()Landroid/os/Handler;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    if-nez v0, :cond_1

    .line 20
    .line 21
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    invoke-virtual {p0}, Landroid/os/Looper;->quit()V

    .line 26
    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_1
    invoke-virtual {p0}, Landroid/os/Message;->getTarget()Landroid/os/Handler;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    invoke-virtual {v0, p0}, Landroid/os/Handler;->dispatchMessage(Landroid/os/Message;)V

    .line 34
    .line 35
    .line 36
    :goto_0
    const/4 p0, 0x1

    .line 37
    return p0
.end method

.method private static requestUiThreadCallback(J)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    sget-object v0, Lux0;->b:Landroid/os/Handler;

    .line 2
    .line 3
    sget-object v1, Lorg/mozilla/gecko/GeckoThread;->m:Lj3;

    .line 4
    .line 5
    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public static native runUiThreadCallback()J
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method private static setState(Lorg/mozilla/gecko/GeckoThread$State;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-static {v0, p0}, Lorg/mozilla/gecko/GeckoThread;->checkAndSetState(Lorg/mozilla/gecko/GeckoThread$State;Lorg/mozilla/gecko/GeckoThread$State;)Z

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method private static native speculativeConnectNative(Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method


# virtual methods
.method public final run()V
    .locals 15

    .line 1
    const-string v0, "GeckoThread"

    .line 2
    .line 3
    const-string v1, "preparing to run Gecko"

    .line 4
    .line 5
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 9
    .line 10
    .line 11
    invoke-static {}, Landroid/os/Looper;->myQueue()Landroid/os/MessageQueue;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->msgQueue:Landroid/os/MessageQueue;

    .line 16
    .line 17
    sput-object p0, Lux0;->d:Lorg/mozilla/gecko/GeckoThread;

    .line 18
    .line 19
    new-instance v0, Landroid/os/Handler;

    .line 20
    .line 21
    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 22
    .line 23
    .line 24
    sput-object v0, Lux0;->c:Landroid/os/Handler;

    .line 25
    .line 26
    new-instance v0, Lmz;

    .line 27
    .line 28
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 29
    .line 30
    .line 31
    invoke-static {}, Landroid/os/Looper;->myQueue()Landroid/os/MessageQueue;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    invoke-virtual {v1, v0}, Landroid/os/MessageQueue;->addIdleHandler(Landroid/os/MessageQueue$IdleHandler;)V

    .line 36
    .line 37
    .line 38
    monitor-enter p0

    .line 39
    :catch_0
    :goto_0
    :try_start_0
    iget-boolean v1, p0, Lorg/mozilla/gecko/GeckoThread;->c:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 40
    .line 41
    if-nez v1, :cond_0

    .line 42
    .line 43
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 44
    .line 45
    .line 46
    goto :goto_0

    .line 47
    :catchall_0
    move-exception v0

    .line 48
    goto/16 :goto_d

    .line 49
    .line 50
    :cond_0
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 51
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 52
    .line 53
    .line 54
    move-result-object v1

    .line 55
    iget-object v2, p0, Lorg/mozilla/gecko/GeckoThread;->j:Loz;

    .line 56
    .line 57
    iget-object v2, v2, Loz;->b:Landroid/os/Bundle;

    .line 58
    .line 59
    const/4 v7, 0x1

    .line 60
    if-nez v2, :cond_1

    .line 61
    .line 62
    new-instance v2, Ljava/util/ArrayList;

    .line 63
    .line 64
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 65
    .line 66
    .line 67
    move-object v4, v2

    .line 68
    goto :goto_2

    .line 69
    :cond_1
    new-instance v3, Ljava/util/ArrayList;

    .line 70
    .line 71
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 72
    .line 73
    .line 74
    const-string v4, "env0"

    .line 75
    .line 76
    invoke-virtual {v2, v4}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object v4

    .line 80
    move v5, v7

    .line 81
    :goto_1
    if-eqz v4, :cond_2

    .line 82
    .line 83
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 84
    .line 85
    .line 86
    new-instance v4, Ljava/lang/StringBuilder;

    .line 87
    .line 88
    const-string v6, "env"

    .line 89
    .line 90
    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 91
    .line 92
    .line 93
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 94
    .line 95
    .line 96
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object v4

    .line 100
    invoke-virtual {v2, v4}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 101
    .line 102
    .line 103
    move-result-object v4

    .line 104
    add-int/2addr v5, v7

    .line 105
    goto :goto_1

    .line 106
    :cond_2
    move-object v4, v3

    .line 107
    :goto_2
    const-string v2, "MOZ_CRASHREPORTER=1"

    .line 108
    .line 109
    invoke-interface {v4, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 110
    .line 111
    .line 112
    move-result v2

    .line 113
    const/4 v8, 0x0

    .line 114
    if-nez v2, :cond_4

    .line 115
    .line 116
    const-string v2, "MOZ_CRASHREPORTER_DISABLE=1"

    .line 117
    .line 118
    invoke-interface {v4, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 119
    .line 120
    .line 121
    move-result v2

    .line 122
    if-eqz v2, :cond_3

    .line 123
    .line 124
    goto :goto_3

    .line 125
    :cond_3
    iget-object v2, p0, Lorg/mozilla/gecko/GeckoThread;->j:Loz;

    .line 126
    .line 127
    iget v2, v2, Loz;->c:I

    .line 128
    .line 129
    and-int/lit8 v2, v2, 0x4

    .line 130
    .line 131
    if-nez v2, :cond_4

    .line 132
    .line 133
    const-string v2, "MOZ_CRASHREPORTER_DISABLE=1"

    .line 134
    .line 135
    invoke-interface {v4, v8, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 136
    .line 137
    .line 138
    :cond_4
    :goto_3
    iget-object v2, p0, Lorg/mozilla/gecko/GeckoThread;->j:Loz;

    .line 139
    .line 140
    iget-object v2, v2, Loz;->e:Ljava/lang/String;

    .line 141
    .line 142
    if-eqz v2, :cond_5

    .line 143
    .line 144
    new-instance v2, Ljava/lang/StringBuilder;

    .line 145
    .line 146
    const-string v3, "MOZ_ANDROID_USER_SERIAL_NUMBER="

    .line 147
    .line 148
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 149
    .line 150
    .line 151
    iget-object v3, p0, Lorg/mozilla/gecko/GeckoThread;->j:Loz;

    .line 152
    .line 153
    iget-object v3, v3, Loz;->e:Ljava/lang/String;

    .line 154
    .line 155
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 156
    .line 157
    .line 158
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 159
    .line 160
    .line 161
    move-result-object v2

    .line 162
    invoke-interface {v4, v8, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 163
    .line 164
    .line 165
    :cond_5
    iget-object v2, p0, Lorg/mozilla/gecko/GeckoThread;->j:Loz;

    .line 166
    .line 167
    iget v2, v2, Loz;->c:I

    .line 168
    .line 169
    and-int/lit8 v2, v2, 0x8

    .line 170
    .line 171
    if-eqz v2, :cond_6

    .line 172
    .line 173
    goto :goto_5

    .line 174
    :cond_6
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 175
    .line 176
    .line 177
    move-result v2

    .line 178
    move v3, v8

    .line 179
    :cond_7
    :goto_4
    if-ge v3, v2, :cond_9

    .line 180
    .line 181
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 182
    .line 183
    .line 184
    move-result-object v5

    .line 185
    add-int/lit8 v3, v3, 0x1

    .line 186
    .line 187
    check-cast v5, Ljava/lang/String;

    .line 188
    .line 189
    if-nez v5, :cond_8

    .line 190
    .line 191
    goto :goto_4

    .line 192
    :cond_8
    const-string v6, "MOZ_IN_AUTOMATION="

    .line 193
    .line 194
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 195
    .line 196
    .line 197
    move-result v6

    .line 198
    if-eqz v6, :cond_7

    .line 199
    .line 200
    const/16 v6, 0x12

    .line 201
    .line 202
    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 203
    .line 204
    .line 205
    move-result-object v5

    .line 206
    const-string v6, "1"

    .line 207
    .line 208
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 209
    .line 210
    .line 211
    move-result v5

    .line 212
    if-eqz v5, :cond_7

    .line 213
    .line 214
    goto :goto_5

    .line 215
    :cond_9
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 216
    .line 217
    .line 218
    move-result-object v2

    .line 219
    new-instance v3, Lde0;

    .line 220
    .line 221
    invoke-direct {v3}, Lde0;-><init>()V

    .line 222
    .line 223
    .line 224
    iput-object v3, p0, Lorg/mozilla/gecko/GeckoThread;->k:Lde0;

    .line 225
    .line 226
    sget-object v3, Lorg/mozilla/gecko/GeckoThread$State;->RUNNING:Lorg/mozilla/gecko/GeckoThread$State;

    .line 227
    .line 228
    invoke-static {v3}, Lorg/mozilla/gecko/GeckoThread;->j(Lorg/mozilla/gecko/GeckoThread$State;)Lorg/mozilla/gecko/i;

    .line 229
    .line 230
    .line 231
    move-result-object v3

    .line 232
    new-instance v5, Llz;

    .line 233
    .line 234
    invoke-direct {v5, p0, v2, v8}, Llz;-><init>(Lorg/mozilla/gecko/GeckoThread;Landroid/content/Context;I)V

    .line 235
    .line 236
    .line 237
    new-instance v6, Loy;

    .line 238
    .line 239
    const/16 v9, 0x9

    .line 240
    .line 241
    invoke-direct {v6, v9}, Loy;-><init>(I)V

    .line 242
    .line 243
    .line 244
    invoke-virtual {v3, v5, v6}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 245
    .line 246
    .line 247
    sget-object v3, Lorg/mozilla/gecko/GeckoThread$State;->EXITING:Lorg/mozilla/gecko/GeckoThread$State;

    .line 248
    .line 249
    invoke-static {v3}, Lorg/mozilla/gecko/GeckoThread;->j(Lorg/mozilla/gecko/GeckoThread$State;)Lorg/mozilla/gecko/i;

    .line 250
    .line 251
    .line 252
    move-result-object v3

    .line 253
    new-instance v5, Llz;

    .line 254
    .line 255
    invoke-direct {v5, p0, v2, v7}, Llz;-><init>(Lorg/mozilla/gecko/GeckoThread;Landroid/content/Context;I)V

    .line 256
    .line 257
    .line 258
    new-instance v2, Loy;

    .line 259
    .line 260
    const/16 v6, 0xa

    .line 261
    .line 262
    invoke-direct {v2, v6}, Loy;-><init>(I)V

    .line 263
    .line 264
    .line 265
    invoke-virtual {v3, v5, v2}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 266
    .line 267
    .line 268
    :goto_5
    new-array v2, v8, [Ljava/lang/String;

    .line 269
    .line 270
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 271
    .line 272
    .line 273
    move-result v3

    .line 274
    const/high16 v5, 0x1000000

    .line 275
    .line 276
    move v10, v5

    .line 277
    move v6, v7

    .line 278
    move v9, v8

    .line 279
    move v11, v9

    .line 280
    :catch_1
    :cond_a
    :goto_6
    if-ge v11, v3, :cond_10

    .line 281
    .line 282
    invoke-virtual {v4, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 283
    .line 284
    .line 285
    move-result-object v12

    .line 286
    add-int/lit8 v11, v11, 0x1

    .line 287
    .line 288
    check-cast v12, Ljava/lang/String;

    .line 289
    .line 290
    if-nez v12, :cond_b

    .line 291
    .line 292
    goto :goto_6

    .line 293
    :cond_b
    const-string v13, "MOZ_PROFILER_STARTUP="

    .line 294
    .line 295
    invoke-virtual {v12, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 296
    .line 297
    .line 298
    move-result v13

    .line 299
    if-eqz v13, :cond_d

    .line 300
    .line 301
    const/16 v13, 0x15

    .line 302
    .line 303
    invoke-virtual {v12, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 304
    .line 305
    .line 306
    move-result-object v12

    .line 307
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    .line 308
    .line 309
    .line 310
    move-result v13

    .line 311
    if-nez v13, :cond_10

    .line 312
    .line 313
    const-string v13, "0"

    .line 314
    .line 315
    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 316
    .line 317
    .line 318
    move-result v13

    .line 319
    if-nez v13, :cond_10

    .line 320
    .line 321
    const-string v13, "n"

    .line 322
    .line 323
    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 324
    .line 325
    .line 326
    move-result v13

    .line 327
    if-nez v13, :cond_10

    .line 328
    .line 329
    const-string v13, "N"

    .line 330
    .line 331
    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 332
    .line 333
    .line 334
    move-result v12

    .line 335
    if-eqz v12, :cond_c

    .line 336
    .line 337
    goto :goto_7

    .line 338
    :cond_c
    move v9, v7

    .line 339
    goto :goto_6

    .line 340
    :cond_d
    const-string v13, "MOZ_PROFILER_STARTUP_INTERVAL="

    .line 341
    .line 342
    invoke-virtual {v12, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 343
    .line 344
    .line 345
    move-result v13

    .line 346
    if-eqz v13, :cond_e

    .line 347
    .line 348
    const/16 v13, 0x1e

    .line 349
    .line 350
    invoke-virtual {v12, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 351
    .line 352
    .line 353
    move-result-object v12

    .line 354
    :try_start_3
    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 355
    .line 356
    .line 357
    move-result v12

    .line 358
    invoke-static {v12, v6}, Ljava/lang/Math;->max(II)I

    .line 359
    .line 360
    .line 361
    move-result v6
    :try_end_3
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_3} :catch_1

    .line 362
    goto :goto_6

    .line 363
    :cond_e
    const-string v13, "MOZ_PROFILER_STARTUP_ENTRIES="

    .line 364
    .line 365
    invoke-virtual {v12, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 366
    .line 367
    .line 368
    move-result v13

    .line 369
    const/16 v14, 0x1d

    .line 370
    .line 371
    if-eqz v13, :cond_f

    .line 372
    .line 373
    invoke-virtual {v12, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 374
    .line 375
    .line 376
    move-result-object v12

    .line 377
    :try_start_4
    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 378
    .line 379
    .line 380
    move-result v12

    .line 381
    invoke-static {v12, v5}, Ljava/lang/Math;->max(II)I

    .line 382
    .line 383
    .line 384
    move-result v10
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_4} :catch_1

    .line 385
    goto :goto_6

    .line 386
    :cond_f
    const-string v13, "MOZ_PROFILER_STARTUP_FILTERS="

    .line 387
    .line 388
    invoke-virtual {v12, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 389
    .line 390
    .line 391
    move-result v13

    .line 392
    if-eqz v13, :cond_a

    .line 393
    .line 394
    invoke-virtual {v12, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 395
    .line 396
    .line 397
    move-result-object v2

    .line 398
    const-string v12, ","

    .line 399
    .line 400
    invoke-virtual {v2, v12}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 401
    .line 402
    .line 403
    move-result-object v2

    .line 404
    goto :goto_6

    .line 405
    :cond_10
    :goto_7
    if-eqz v9, :cond_11

    .line 406
    .line 407
    invoke-static {v2, v6, v10}, Lorg/mozilla/gecko/GeckoJavaSampler;->start([Ljava/lang/Object;II)V

    .line 408
    .line 409
    .line 410
    :cond_11
    invoke-static {}, Lorg/mozilla/gecko/mozglue/GeckoLoader;->e()V

    .line 411
    .line 412
    .line 413
    sget-object v2, Lorg/mozilla/gecko/GeckoThread$State;->MOZGLUE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    .line 414
    .line 415
    invoke-static {v2}, Lorg/mozilla/gecko/GeckoThread;->setState(Lorg/mozilla/gecko/GeckoThread$State;)V

    .line 416
    .line 417
    .line 418
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isChildProcess()Z

    .line 419
    .line 420
    .line 421
    move-result v2

    .line 422
    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 423
    .line 424
    .line 425
    move-result-object v3

    .line 426
    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    .line 427
    .line 428
    .line 429
    move-result-object v3

    .line 430
    iget-object v5, p0, Lorg/mozilla/gecko/GeckoThread;->j:Loz;

    .line 431
    .line 432
    move-object v6, v5

    .line 433
    iget-object v5, v6, Loz;->d:Ljava/util/Map;

    .line 434
    .line 435
    iget-boolean v6, v6, Loz;->f:Z

    .line 436
    .line 437
    invoke-static/range {v1 .. v6}, Lorg/mozilla/gecko/mozglue/GeckoLoader;->i(Landroid/content/Context;ZLjava/lang/String;Ljava/util/ArrayList;Ljava/util/Map;Z)V

    .line 438
    .line 439
    .line 440
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 441
    .line 442
    .line 443
    move-result-object v1

    .line 444
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    .line 445
    .line 446
    .line 447
    move-result-object v3

    .line 448
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 449
    .line 450
    .line 451
    move-result-object v4

    .line 452
    invoke-virtual {v3}, Ljava/util/Locale;->toString()Ljava/lang/String;

    .line 453
    .line 454
    .line 455
    move-result-object v3

    .line 456
    const-string v5, "zh_hk"

    .line 457
    .line 458
    invoke-virtual {v3, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 459
    .line 460
    .line 461
    move-result v3

    .line 462
    const/4 v5, 0x0

    .line 463
    if-eqz v3, :cond_12

    .line 464
    .line 465
    sget-object v3, Ljava/util/Locale;->TRADITIONAL_CHINESE:Ljava/util/Locale;

    .line 466
    .line 467
    invoke-static {v3}, Ljava/util/Locale;->setDefault(Ljava/util/Locale;)V

    .line 468
    .line 469
    .line 470
    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 471
    .line 472
    .line 473
    move-result-object v6

    .line 474
    iput-object v3, v6, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    .line 475
    .line 476
    invoke-virtual {v4, v6, v5}, Landroid/content/res/Resources;->updateConfiguration(Landroid/content/res/Configuration;Landroid/util/DisplayMetrics;)V

    .line 477
    .line 478
    .line 479
    :cond_12
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isChildProcess()Z

    .line 480
    .line 481
    .line 482
    move-result v3

    .line 483
    if-nez v3, :cond_13

    .line 484
    .line 485
    sget-object v3, Lorg/mozilla/gecko/GeckoSystemStateListener;->i:Lorg/mozilla/gecko/GeckoSystemStateListener;

    .line 486
    .line 487
    invoke-virtual {v3, v1}, Lorg/mozilla/gecko/GeckoSystemStateListener;->a(Landroid/content/Context;)V

    .line 488
    .line 489
    .line 490
    :cond_13
    invoke-static {v1}, Lorg/mozilla/gecko/mozglue/GeckoLoader;->g(Landroid/content/Context;)V

    .line 491
    .line 492
    .line 493
    invoke-static {v1}, Lorg/mozilla/gecko/mozglue/GeckoLoader;->f(Landroid/content/Context;)V

    .line 494
    .line 495
    .line 496
    invoke-static {v1}, Lorg/mozilla/gecko/mozglue/GeckoLoader;->c(Landroid/content/Context;)V

    .line 497
    .line 498
    .line 499
    sget-object v1, Lorg/mozilla/gecko/GeckoThread$State;->LIBS_READY:Lorg/mozilla/gecko/GeckoThread$State;

    .line 500
    .line 501
    invoke-static {v1}, Lorg/mozilla/gecko/GeckoThread;->setState(Lorg/mozilla/gecko/GeckoThread$State;)V

    .line 502
    .line 503
    .line 504
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoThread;->j:Loz;

    .line 505
    .line 506
    iget v1, v1, Loz;->c:I

    .line 507
    .line 508
    and-int/2addr v1, v7

    .line 509
    if-eqz v1, :cond_14

    .line 510
    .line 511
    const-wide/16 v3, 0x1388

    .line 512
    .line 513
    :try_start_5
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_2

    .line 514
    .line 515
    .line 516
    :catch_2
    :cond_14
    const-string v1, "GeckoThread"

    .line 517
    .line 518
    new-instance v3, Ljava/lang/StringBuilder;

    .line 519
    .line 520
    const-string v4, "zerdatime "

    .line 521
    .line 522
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 523
    .line 524
    .line 525
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 526
    .line 527
    .line 528
    move-result-wide v9

    .line 529
    invoke-virtual {v3, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 530
    .line 531
    .line 532
    const-string v4, " - runGecko"

    .line 533
    .line 534
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 535
    .line 536
    .line 537
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 538
    .line 539
    .line 540
    move-result-object v3

    .line 541
    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 542
    .line 543
    .line 544
    if-eqz v2, :cond_15

    .line 545
    .line 546
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoThread;->j:Loz;

    .line 547
    .line 548
    iget-object v1, v1, Loz;->a:[Ljava/lang/String;

    .line 549
    .line 550
    goto/16 :goto_a

    .line 551
    .line 552
    :cond_15
    const-string v1, "arg"

    .line 553
    .line 554
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 555
    .line 556
    .line 557
    move-result-object v3

    .line 558
    new-instance v4, Ljava/util/ArrayList;

    .line 559
    .line 560
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 561
    .line 562
    .line 563
    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 564
    .line 565
    .line 566
    move-result-object v6

    .line 567
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 568
    .line 569
    .line 570
    iget-object v6, p0, Lorg/mozilla/gecko/GeckoThread;->j:Loz;

    .line 571
    .line 572
    iget-boolean v6, v6, Loz;->f:Z

    .line 573
    .line 574
    if-nez v6, :cond_16

    .line 575
    .line 576
    const-string v6, "-greomni"

    .line 577
    .line 578
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 579
    .line 580
    .line 581
    invoke-virtual {v3}, Landroid/content/Context;->getPackageResourcePath()Ljava/lang/String;

    .line 582
    .line 583
    .line 584
    move-result-object v3

    .line 585
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 586
    .line 587
    .line 588
    :cond_16
    iget-object v3, p0, Lorg/mozilla/gecko/GeckoThread;->j:Loz;

    .line 589
    .line 590
    iget-object v3, v3, Loz;->a:[Ljava/lang/String;

    .line 591
    .line 592
    if-eqz v3, :cond_17

    .line 593
    .line 594
    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 595
    .line 596
    .line 597
    move-result-object v3

    .line 598
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 599
    .line 600
    .line 601
    :cond_17
    iget-object v3, p0, Lorg/mozilla/gecko/GeckoThread;->j:Loz;

    .line 602
    .line 603
    iget-object v3, v3, Loz;->b:Landroid/os/Bundle;

    .line 604
    .line 605
    const-string v6, "args"

    .line 606
    .line 607
    invoke-virtual {v3, v6, v5}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 608
    .line 609
    .line 610
    move-result-object v3

    .line 611
    if-eqz v3, :cond_18

    .line 612
    .line 613
    new-instance v6, Ljava/util/StringTokenizer;

    .line 614
    .line 615
    invoke-direct {v6, v3}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;)V

    .line 616
    .line 617
    .line 618
    :goto_8
    invoke-virtual {v6}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    .line 619
    .line 620
    .line 621
    move-result v3

    .line 622
    if-eqz v3, :cond_18

    .line 623
    .line 624
    invoke-virtual {v6}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    .line 625
    .line 626
    .line 627
    move-result-object v3

    .line 628
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 629
    .line 630
    .line 631
    goto :goto_8

    .line 632
    :cond_18
    move v3, v8

    .line 633
    :goto_9
    iget-object v6, p0, Lorg/mozilla/gecko/GeckoThread;->j:Loz;

    .line 634
    .line 635
    iget-object v6, v6, Loz;->b:Landroid/os/Bundle;

    .line 636
    .line 637
    new-instance v9, Ljava/lang/StringBuilder;

    .line 638
    .line 639
    invoke-direct {v9, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 640
    .line 641
    .line 642
    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 643
    .line 644
    .line 645
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 646
    .line 647
    .line 648
    move-result-object v9

    .line 649
    invoke-virtual {v6, v9}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    .line 650
    .line 651
    .line 652
    move-result v6

    .line 653
    if-eqz v6, :cond_19

    .line 654
    .line 655
    iget-object v6, p0, Lorg/mozilla/gecko/GeckoThread;->j:Loz;

    .line 656
    .line 657
    iget-object v6, v6, Loz;->b:Landroid/os/Bundle;

    .line 658
    .line 659
    new-instance v9, Ljava/lang/StringBuilder;

    .line 660
    .line 661
    invoke-direct {v9, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 662
    .line 663
    .line 664
    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 665
    .line 666
    .line 667
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 668
    .line 669
    .line 670
    move-result-object v9

    .line 671
    invoke-virtual {v6, v9}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 672
    .line 673
    .line 674
    move-result-object v6

    .line 675
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 676
    .line 677
    .line 678
    add-int/lit8 v3, v3, 0x1

    .line 679
    .line 680
    goto :goto_9

    .line 681
    :cond_19
    new-array v1, v8, [Ljava/lang/String;

    .line 682
    .line 683
    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 684
    .line 685
    .line 686
    move-result-object v1

    .line 687
    check-cast v1, [Ljava/lang/String;

    .line 688
    .line 689
    :goto_a
    iget-object v3, p0, Lorg/mozilla/gecko/GeckoThread;->j:Loz;

    .line 690
    .line 691
    iget v3, v3, Loz;->c:I

    .line 692
    .line 693
    and-int/2addr v3, v7

    .line 694
    if-eqz v3, :cond_1a

    .line 695
    .line 696
    const-string v3, "GeckoThread"

    .line 697
    .line 698
    new-instance v4, Ljava/lang/StringBuilder;

    .line 699
    .line 700
    const-string v6, "RunGecko - args = "

    .line 701
    .line 702
    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 703
    .line 704
    .line 705
    const-string v6, " "

    .line 706
    .line 707
    invoke-static {v6, v1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    .line 708
    .line 709
    .line 710
    move-result-object v6

    .line 711
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 712
    .line 713
    .line 714
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 715
    .line 716
    .line 717
    move-result-object v4

    .line 718
    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 719
    .line 720
    .line 721
    :cond_1a
    iget-object p0, p0, Lorg/mozilla/gecko/GeckoThread;->j:Loz;

    .line 722
    .line 723
    iget-object v3, p0, Loz;->h:[I

    .line 724
    .line 725
    iget-boolean v4, p0, Loz;->f:Z

    .line 726
    .line 727
    if-eqz v4, :cond_1b

    .line 728
    .line 729
    const/4 v4, 0x2

    .line 730
    goto :goto_b

    .line 731
    :cond_1b
    iget v4, p0, Loz;->c:I

    .line 732
    .line 733
    and-int/lit8 v4, v4, 0x10

    .line 734
    .line 735
    if-eqz v4, :cond_1c

    .line 736
    .line 737
    move v4, v7

    .line 738
    goto :goto_b

    .line 739
    :cond_1c
    move v4, v8

    .line 740
    :goto_b
    if-eqz v2, :cond_1d

    .line 741
    .line 742
    goto :goto_c

    .line 743
    :cond_1d
    iget-object v5, p0, Loz;->g:Ljava/lang/String;

    .line 744
    .line 745
    :goto_c
    invoke-static {v1, v3, v4, v5}, Lorg/mozilla/gecko/mozglue/GeckoLoader;->nativeRun([Ljava/lang/String;[IILjava/lang/String;)V

    .line 746
    .line 747
    .line 748
    sget-object p0, Lorg/mozilla/gecko/GeckoThread$State;->RESTARTING:Lorg/mozilla/gecko/GeckoThread$State;

    .line 749
    .line 750
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoThread;->b(Lorg/mozilla/gecko/GeckoThread$State;)Z

    .line 751
    .line 752
    .line 753
    move-result p0

    .line 754
    sget-object v1, Lorg/mozilla/gecko/GeckoThread$State;->EXITED:Lorg/mozilla/gecko/GeckoThread$State;

    .line 755
    .line 756
    invoke-static {v1}, Lorg/mozilla/gecko/GeckoThread;->setState(Lorg/mozilla/gecko/GeckoThread$State;)V

    .line 757
    .line 758
    .line 759
    new-instance v1, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 760
    .line 761
    invoke-direct {v1, v7}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 762
    .line 763
    .line 764
    const-string v3, "restart"

    .line 765
    .line 766
    invoke-virtual {v1, v3, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 767
    .line 768
    .line 769
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 770
    .line 771
    .line 772
    move-result-object p0

    .line 773
    const-string v3, "Gecko:Exited"

    .line 774
    .line 775
    invoke-virtual {p0, v3, v1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 776
    .line 777
    .line 778
    invoke-static {}, Landroid/os/Looper;->myQueue()Landroid/os/MessageQueue;

    .line 779
    .line 780
    .line 781
    move-result-object p0

    .line 782
    invoke-virtual {p0, v0}, Landroid/os/MessageQueue;->removeIdleHandler(Landroid/os/MessageQueue$IdleHandler;)V

    .line 783
    .line 784
    .line 785
    if-eqz v2, :cond_1e

    .line 786
    .line 787
    invoke-static {v8}, Ljava/lang/System;->exit(I)V

    .line 788
    .line 789
    .line 790
    :cond_1e
    return-void

    .line 791
    :goto_d
    :try_start_6
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 792
    throw v0
.end method
