.class public final Lorg/mozilla/gecko/util/XPCOMEventTarget;
.super Lorg/mozilla/gecko/mozglue/JNIObject;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/gecko/util/IXPCOMEventTarget;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/util/XPCOMEventTarget$JNIRunnable;
    }
.end annotation

.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# static fields
.field private static mLauncherThread:Lorg/mozilla/gecko/util/IXPCOMEventTarget;

.field private static mMainThread:Lorg/mozilla/gecko/util/IXPCOMEventTarget;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static assertNotOnLauncherThread()V
    .locals 0

    .line 1
    return-void
.end method

.method public static assertOnLauncherThread()V
    .locals 0

    .line 1
    return-void
.end method

.method private native dispatchNative(Lorg/mozilla/gecko/util/XPCOMEventTarget$JNIRunnable;)V
.end method

.method private static declared-synchronized getTarget(Ljava/lang/String;)Lorg/mozilla/gecko/util/IXPCOMEventTarget;
    .locals 3

    .line 1
    const-string v0, "Attempt to assign to unknown thread named "

    .line 2
    .line 3
    const-class v1, Lorg/mozilla/gecko/util/XPCOMEventTarget;

    .line 4
    .line 5
    monitor-enter v1

    .line 6
    :try_start_0
    const-string v2, "launcher"

    .line 7
    .line 8
    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    if-eqz v2, :cond_0

    .line 13
    .line 14
    sget-object p0, Lorg/mozilla/gecko/util/XPCOMEventTarget;->mLauncherThread:Lorg/mozilla/gecko/util/IXPCOMEventTarget;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 15
    .line 16
    monitor-exit v1

    .line 17
    return-object p0

    .line 18
    :catchall_0
    move-exception p0

    .line 19
    goto :goto_0

    .line 20
    :cond_0
    :try_start_1
    const-string v2, "main"

    .line 21
    .line 22
    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    move-result v2

    .line 26
    if-eqz v2, :cond_1

    .line 27
    .line 28
    sget-object p0, Lorg/mozilla/gecko/util/XPCOMEventTarget;->mMainThread:Lorg/mozilla/gecko/util/IXPCOMEventTarget;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 29
    .line 30
    monitor-exit v1

    .line 31
    return-object p0

    .line 32
    :cond_1
    :try_start_2
    new-instance v2, Ljava/lang/RuntimeException;

    .line 33
    .line 34
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    invoke-direct {v2, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    throw v2

    .line 42
    :goto_0
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 43
    throw p0
.end method

.method public static synthetic i(Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->lambda$setTarget$0(Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic l(Ljava/lang/String;)Lorg/mozilla/gecko/util/IXPCOMEventTarget;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->getTarget(Ljava/lang/String;)Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private static synthetic lambda$setTarget$0(Ljava/lang/String;)V
    .locals 1

    .line 1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public static declared-synchronized launcherThread()Lorg/mozilla/gecko/util/IXPCOMEventTarget;
    .locals 3

    .line 1
    const-class v0, Lorg/mozilla/gecko/util/XPCOMEventTarget;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/util/XPCOMEventTarget;->mLauncherThread:Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    .line 5
    .line 6
    if-nez v1, :cond_0

    .line 7
    .line 8
    new-instance v1, Lg61;

    .line 9
    .line 10
    const-string v2, "launcher"

    .line 11
    .line 12
    invoke-direct {v1, v2}, Lg61;-><init>(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    sput-object v1, Lorg/mozilla/gecko/util/XPCOMEventTarget;->mLauncherThread:Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :catchall_0
    move-exception v1

    .line 19
    goto :goto_1

    .line 20
    :cond_0
    :goto_0
    sget-object v1, Lorg/mozilla/gecko/util/XPCOMEventTarget;->mLauncherThread:Lorg/mozilla/gecko/util/IXPCOMEventTarget;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 21
    .line 22
    monitor-exit v0

    .line 23
    return-object v1

    .line 24
    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 25
    throw v1
.end method

.method public static declared-synchronized mainThread()Lorg/mozilla/gecko/util/IXPCOMEventTarget;
    .locals 3

    .line 1
    const-class v0, Lorg/mozilla/gecko/util/XPCOMEventTarget;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/util/XPCOMEventTarget;->mMainThread:Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    .line 5
    .line 6
    if-nez v1, :cond_0

    .line 7
    .line 8
    new-instance v1, Lg61;

    .line 9
    .line 10
    const-string v2, "main"

    .line 11
    .line 12
    invoke-direct {v1, v2}, Lg61;-><init>(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    sput-object v1, Lorg/mozilla/gecko/util/XPCOMEventTarget;->mMainThread:Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :catchall_0
    move-exception v1

    .line 19
    goto :goto_1

    .line 20
    :cond_0
    :goto_0
    sget-object v1, Lorg/mozilla/gecko/util/XPCOMEventTarget;->mMainThread:Lorg/mozilla/gecko/util/IXPCOMEventTarget;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 21
    .line 22
    monitor-exit v0

    .line 23
    return-object v1

    .line 24
    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 25
    throw v1
.end method

.method private static declared-synchronized resolveAndDispatch(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    const-class v0, Lorg/mozilla/gecko/util/XPCOMEventTarget;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    invoke-static {p0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->getTarget(Ljava/lang/String;)Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    invoke-interface {p0, p1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 9
    .line 10
    .line 11
    monitor-exit v0

    .line 12
    return-void

    .line 13
    :catchall_0
    move-exception p0

    .line 14
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 15
    throw p0
.end method

.method private static native resolveAndDispatchNative(Ljava/lang/String;Ljava/lang/Runnable;)V
.end method

.method public static runOnLauncherThread(Ljava/lang/Runnable;)V
    .locals 2

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->launcherThread()Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-interface {v0}, Lorg/mozilla/gecko/util/IXPCOMEventTarget;->isOnCurrentThread()Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 12
    .line 13
    .line 14
    return-void

    .line 15
    :cond_0
    invoke-interface {v0, p0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method private static declared-synchronized setTarget(Ljava/lang/String;Lorg/mozilla/gecko/util/XPCOMEventTarget;)V
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    const-string v0, "Attempt to assign to unknown thread named "

    .line 2
    .line 3
    const-class v1, Lorg/mozilla/gecko/util/XPCOMEventTarget;

    .line 4
    .line 5
    monitor-enter v1

    .line 6
    :try_start_0
    const-string v2, "main"

    .line 7
    .line 8
    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    if-eqz v2, :cond_0

    .line 13
    .line 14
    sput-object p1, Lorg/mozilla/gecko/util/XPCOMEventTarget;->mMainThread:Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :catchall_0
    move-exception p0

    .line 18
    goto :goto_1

    .line 19
    :cond_0
    const-string v2, "launcher"

    .line 20
    .line 21
    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v2

    .line 25
    if-eqz v2, :cond_2

    .line 26
    .line 27
    sput-object p1, Lorg/mozilla/gecko/util/XPCOMEventTarget;->mLauncherThread:Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    .line 28
    .line 29
    :goto_0
    sget-object v0, Lorg/mozilla/gecko/util/XPCOMEventTarget;->mMainThread:Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    .line 30
    .line 31
    if-eq v0, p1, :cond_1

    .line 32
    .line 33
    new-instance v0, Lnw0;

    .line 34
    .line 35
    const/4 v2, 0x3

    .line 36
    invoke-direct {v0, p0, v2}, Lnw0;-><init>(Ljava/lang/Object;I)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 40
    .line 41
    .line 42
    :cond_1
    monitor-exit v1

    .line 43
    return-void

    .line 44
    :cond_2
    :try_start_1
    new-instance p1, Ljava/lang/RuntimeException;

    .line 45
    .line 46
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    throw p1

    .line 54
    :goto_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 55
    throw p0
.end method


# virtual methods
.method public native disposeNative()V
.end method

.method public execute(Ljava/lang/Runnable;)V
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/XPCOMEventTarget$JNIRunnable;

    .line 2
    .line 3
    invoke-direct {v0, p1}, Lorg/mozilla/gecko/util/XPCOMEventTarget$JNIRunnable;-><init>(Ljava/lang/Runnable;)V

    .line 4
    .line 5
    .line 6
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->dispatchNative(Lorg/mozilla/gecko/util/XPCOMEventTarget$JNIRunnable;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public native isOnCurrentThread()Z
.end method
