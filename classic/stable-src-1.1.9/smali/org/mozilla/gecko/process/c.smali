.class public abstract Lorg/mozilla/gecko/process/c;
.super Lks0;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public k:Lw20;

.field public l:Lorg/mozilla/geckoview/GeckoResult;

.field public m:I


# direct methods
.method public constructor <init>(Lls0;Lorg/mozilla/gecko/process/GeckoProcessType;Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lks0;-><init>(Lls0;Lorg/mozilla/gecko/process/GeckoProcessType;Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)V

    .line 2
    .line 3
    .line 4
    const/4 p1, 0x0

    .line 5
    iput p1, p0, Lorg/mozilla/gecko/process/c;->m:I

    .line 6
    .line 7
    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/gecko/process/c;->k:Lw20;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    iget p0, p0, Lorg/mozilla/gecko/process/c;->m:I

    .line 9
    .line 10
    return p0

    .line 11
    :cond_0
    new-instance p0, Lty;

    .line 12
    .line 13
    const-string v0, "Calling ChildConnection.getPid() on an incomplete connection"

    .line 14
    .line 15
    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    throw p0
.end method

.method public b(Landroid/os/IBinder;)V
    .locals 3

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 2
    .line 3
    .line 4
    sget v0, Lfz;->c:I

    .line 5
    .line 6
    const/4 v0, 0x0

    .line 7
    if-nez p1, :cond_0

    .line 8
    .line 9
    move-object v1, v0

    .line 10
    goto :goto_0

    .line 11
    :cond_0
    const-string v1, "org.mozilla.gecko.process.IChildProcess"

    .line 12
    .line 13
    invoke-interface {p1, v1}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    if-eqz v1, :cond_1

    .line 18
    .line 19
    instance-of v2, v1, Lw20;

    .line 20
    .line 21
    if-eqz v2, :cond_1

    .line 22
    .line 23
    check-cast v1, Lw20;

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_1
    new-instance v1, Lv20;

    .line 27
    .line 28
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 29
    .line 30
    .line 31
    iput-object p1, v1, Lv20;->c:Landroid/os/IBinder;

    .line 32
    .line 33
    :goto_0
    :try_start_0
    invoke-interface {v1}, Lw20;->D()I

    .line 34
    .line 35
    .line 36
    move-result p1

    .line 37
    iput p1, p0, Lorg/mozilla/gecko/process/c;->m:I
    :try_end_0
    .catch Landroid/os/DeadObjectException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_1

    .line 38
    .line 39
    iput-object v1, p0, Lorg/mozilla/gecko/process/c;->k:Lw20;

    .line 40
    .line 41
    sget-object p1, Lorg/mozilla/gecko/process/GeckoProcessManager;->n:Lorg/mozilla/gecko/process/GeckoProcessManager;

    .line 42
    .line 43
    iget-object p1, p1, Lorg/mozilla/gecko/process/GeckoProcessManager;->l:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    .line 44
    .line 45
    invoke-virtual {p1, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->onBindComplete(Lorg/mozilla/gecko/process/c;)V

    .line 46
    .line 47
    .line 48
    iget-object p1, p0, Lorg/mozilla/gecko/process/c;->l:Lorg/mozilla/geckoview/GeckoResult;

    .line 49
    .line 50
    if-eqz p1, :cond_2

    .line 51
    .line 52
    iget-object v1, p0, Lorg/mozilla/gecko/process/c;->k:Lw20;

    .line 53
    .line 54
    invoke-virtual {p1, v1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 55
    .line 56
    .line 57
    iput-object v0, p0, Lorg/mozilla/gecko/process/c;->l:Lorg/mozilla/geckoview/GeckoResult;

    .line 58
    .line 59
    return-void

    .line 60
    :catch_0
    move-exception p1

    .line 61
    goto :goto_1

    .line 62
    :catch_1
    move-exception p0

    .line 63
    invoke-static {p0}, Lky0;->f(Ljava/lang/Throwable;)V

    .line 64
    .line 65
    .line 66
    return-void

    .line 67
    :goto_1
    invoke-virtual {p0}, Lks0;->e()V

    .line 68
    .line 69
    .line 70
    iget-object v1, p0, Lorg/mozilla/gecko/process/c;->l:Lorg/mozilla/geckoview/GeckoResult;

    .line 71
    .line 72
    if-eqz v1, :cond_2

    .line 73
    .line 74
    invoke-virtual {v1, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 75
    .line 76
    .line 77
    iput-object v0, p0, Lorg/mozilla/gecko/process/c;->l:Lorg/mozilla/geckoview/GeckoResult;

    .line 78
    .line 79
    :cond_2
    return-void
.end method

.method public c()V
    .locals 1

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
    invoke-virtual {v0, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->removeConnection(Lorg/mozilla/gecko/process/c;)V

    .line 9
    .line 10
    .line 11
    const/4 v0, 0x0

    .line 12
    iput-object v0, p0, Lorg/mozilla/gecko/process/c;->k:Lw20;

    .line 13
    .line 14
    const/4 v0, 0x0

    .line 15
    iput v0, p0, Lorg/mozilla/gecko/process/c;->m:I

    .line 16
    .line 17
    return-void
.end method

.method public final g()Lorg/mozilla/geckoview/GeckoResult;
    .locals 4

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/gecko/process/c;->k:Lw20;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    return-object p0

    .line 13
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/process/c;->l:Lorg/mozilla/geckoview/GeckoResult;

    .line 14
    .line 15
    if-eqz v0, :cond_1

    .line 16
    .line 17
    return-object v0

    .line 18
    :cond_1
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    .line 19
    .line 20
    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 21
    .line 22
    .line 23
    iput-object v0, p0, Lorg/mozilla/gecko/process/c;->l:Lorg/mozilla/geckoview/GeckoResult;

    .line 24
    .line 25
    :try_start_0
    iget-boolean v0, p0, Lks0;->h:Z

    .line 26
    .line 27
    if-nez v0, :cond_3

    .line 28
    .line 29
    invoke-virtual {p0}, Lks0;->f()Z

    .line 30
    .line 31
    .line 32
    move-result v0
    :try_end_0
    .catch Lgs0; {:try_start_0 .. :try_end_0} :catch_0

    .line 33
    if-eqz v0, :cond_2

    .line 34
    .line 35
    iget-object p0, p0, Lorg/mozilla/gecko/process/c;->l:Lorg/mozilla/geckoview/GeckoResult;

    .line 36
    .line 37
    return-object p0

    .line 38
    :cond_2
    :try_start_1
    new-instance v0, Lgs0;

    .line 39
    .line 40
    const-string v1, "Cannot connect to process"

    .line 41
    .line 42
    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    throw v0

    .line 46
    :catch_0
    move-exception v0

    .line 47
    goto :goto_0

    .line 48
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    .line 49
    .line 50
    const-string v1, "Attempt to bind a defunct InstanceInfo for "

    .line 51
    .line 52
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    iget-object v1, p0, Lks0;->b:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 56
    .line 57
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 58
    .line 59
    .line 60
    const-string v1, " child process"

    .line 61
    .line 62
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    .line 64
    .line 65
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    new-instance v1, Lgs0;

    .line 70
    .line 71
    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 72
    .line 73
    .line 74
    throw v1
    :try_end_1
    .catch Lgs0; {:try_start_1 .. :try_end_1} :catch_0

    .line 75
    :goto_0
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 76
    .line 77
    .line 78
    const-string v1, "GeckoProcessManager"

    .line 79
    .line 80
    const-string v2, "Failed bind"

    .line 81
    .line 82
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 83
    .line 84
    .line 85
    iget-object v1, p0, Lorg/mozilla/gecko/process/c;->l:Lorg/mozilla/geckoview/GeckoResult;

    .line 86
    .line 87
    const/4 v2, 0x0

    .line 88
    if-eqz v1, :cond_4

    .line 89
    .line 90
    iput-object v2, p0, Lorg/mozilla/gecko/process/c;->l:Lorg/mozilla/geckoview/GeckoResult;

    .line 91
    .line 92
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/c;->h()Lorg/mozilla/geckoview/GeckoResult;

    .line 93
    .line 94
    .line 95
    move-result-object p0

    .line 96
    new-instance v2, Lqm;

    .line 97
    .line 98
    const/4 v3, 0x4

    .line 99
    invoke-direct {v2, v3, v1, v0}, Lqm;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 100
    .line 101
    .line 102
    invoke-virtual {p0, v2}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 103
    .line 104
    .line 105
    return-object v1

    .line 106
    :cond_4
    const-string p0, "Bind failed with null mPendingBind"

    .line 107
    .line 108
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 109
    .line 110
    .line 111
    return-object v2
.end method

.method public final h()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/gecko/process/c;->l:Lorg/mozilla/geckoview/GeckoResult;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    new-instance v1, Lpy;

    .line 9
    .line 10
    invoke-direct {v1, p0}, Lpy;-><init>(Lorg/mozilla/gecko/process/c;)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0

    .line 18
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/process/c;->k:Lw20;

    .line 19
    .line 20
    const/4 v1, 0x0

    .line 21
    if-nez v0, :cond_1

    .line 22
    .line 23
    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    return-object p0

    .line 28
    :cond_1
    invoke-virtual {p0}, Lks0;->e()V

    .line 29
    .line 30
    .line 31
    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    return-object p0
.end method
