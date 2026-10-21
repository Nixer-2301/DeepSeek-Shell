.class final Lorg/mozilla/gecko/gfx/SurfaceAllocator;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static a:Lw30;

.field public static final b:Landroid/os/Binder;

.field public static final c:Landroid/util/LongSparseArray;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Landroid/os/Binder;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->b:Landroid/os/Binder;

    .line 7
    .line 8
    new-instance v0, Landroid/util/LongSparseArray;

    .line 9
    .line 10
    invoke-direct {v0}, Landroid/util/LongSparseArray;-><init>()V

    .line 11
    .line 12
    .line 13
    sput-object v0, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->c:Landroid/util/LongSparseArray;

    .line 14
    .line 15
    return-void
.end method

.method public static declared-synchronized a()V
    .locals 4

    .line 1
    const-class v0, Lorg/mozilla/gecko/gfx/SurfaceAllocator;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->a:Lw30;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 5
    .line 6
    if-eqz v1, :cond_0

    .line 7
    .line 8
    monitor-exit v0

    .line 9
    return-void

    .line 10
    :cond_0
    :try_start_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->isParentProcess()Z

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    if-eqz v1, :cond_1

    .line 15
    .line 16
    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessManager;->n:Lorg/mozilla/gecko/process/GeckoProcessManager;

    .line 17
    .line 18
    sget-object v2, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->b:Landroid/os/Binder;

    .line 19
    .line 20
    invoke-virtual {v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessManager;->r(Landroid/os/IBinder;)Lw30;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    sput-object v1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->a:Lw30;

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :catchall_0
    move-exception v1

    .line 28
    goto :goto_3

    .line 29
    :catch_0
    move-exception v1

    .line 30
    goto :goto_1

    .line 31
    :cond_1
    sget-object v1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->b:Landroid/os/Binder;

    .line 32
    .line 33
    sget-object v2, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->j:Lt30;

    .line 34
    .line 35
    invoke-interface {v2, v1}, Lt30;->r(Landroid/os/IBinder;)Lw30;

    .line 36
    .line 37
    .line 38
    move-result-object v1

    .line 39
    sput-object v1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->a:Lw30;

    .line 40
    .line 41
    :goto_0
    sget-object v1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->a:Lw30;

    .line 42
    .line 43
    if-nez v1, :cond_2

    .line 44
    .line 45
    const-string v1, "SurfaceAllocator"

    .line 46
    .line 47
    const-string v2, "Failed to connect to RemoteSurfaceAllocator"

    .line 48
    .line 49
    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 50
    .line 51
    .line 52
    monitor-exit v0

    .line 53
    return-void

    .line 54
    :cond_2
    :try_start_2
    invoke-interface {v1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    .line 55
    .line 56
    .line 57
    move-result-object v1

    .line 58
    new-instance v2, Lorg/mozilla/gecko/gfx/c;

    .line 59
    .line 60
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 61
    .line 62
    .line 63
    const/4 v3, 0x0

    .line 64
    invoke-interface {v1, v2, v3}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 65
    .line 66
    .line 67
    goto :goto_2

    .line 68
    :goto_1
    :try_start_3
    const-string v2, "SurfaceAllocator"

    .line 69
    .line 70
    const-string v3, "Failed to connect to RemoteSurfaceAllocator"

    .line 71
    .line 72
    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 73
    .line 74
    .line 75
    const/4 v1, 0x0

    .line 76
    sput-object v1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->a:Lw30;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 77
    .line 78
    :goto_2
    monitor-exit v0

    .line 79
    return-void

    .line 80
    :goto_3
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 81
    throw v1
.end method

.method public static declared-synchronized acquireSurface(IIZ)Lorg/mozilla/gecko/gfx/GeckoSurface;
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    const-class v0, Lorg/mozilla/gecko/gfx/SurfaceAllocator;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    const/4 v1, 0x0

    .line 5
    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->a()V

    .line 6
    .line 7
    .line 8
    sget-object v2, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->a:Lw30;

    .line 9
    .line 10
    if-nez v2, :cond_0

    .line 11
    .line 12
    const-string p0, "SurfaceAllocator"

    .line 13
    .line 14
    const-string p1, "Failed to acquire GeckoSurface: not connected"

    .line 15
    .line 16
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 17
    .line 18
    .line 19
    monitor-exit v0

    .line 20
    return-object v1

    .line 21
    :catchall_0
    move-exception p0

    .line 22
    goto :goto_1

    .line 23
    :catch_0
    move-exception p0

    .line 24
    goto :goto_0

    .line 25
    :cond_0
    :try_start_1
    invoke-interface {v2, p0, p1, p2}, Lw30;->u(IIZ)Lorg/mozilla/gecko/gfx/GeckoSurface;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    if-nez p0, :cond_1

    .line 30
    .line 31
    const-string p0, "SurfaceAllocator"

    .line 32
    .line 33
    const-string p1, "Failed to acquire GeckoSurface: RemoteSurfaceAllocator returned null"

    .line 34
    .line 35
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 36
    .line 37
    .line 38
    monitor-exit v0

    .line 39
    return-object v1

    .line 40
    :cond_1
    :try_start_2
    sget-object p1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->c:Landroid/util/LongSparseArray;

    .line 41
    .line 42
    invoke-virtual {p0}, Lorg/mozilla/gecko/gfx/GeckoSurface;->getHandle()J

    .line 43
    .line 44
    .line 45
    move-result-wide v2

    .line 46
    invoke-virtual {p1, v2, v3, p0}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 47
    .line 48
    .line 49
    monitor-exit v0

    .line 50
    return-object p0

    .line 51
    :goto_0
    :try_start_3
    const-string p1, "SurfaceAllocator"

    .line 52
    .line 53
    const-string p2, "Failed to acquire GeckoSurface"

    .line 54
    .line 55
    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 56
    .line 57
    .line 58
    monitor-exit v0

    .line 59
    return-object v1

    .line 60
    :goto_1
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 61
    throw p0
.end method

.method public static declared-synchronized disposeSurface(Lorg/mozilla/gecko/gfx/GeckoSurface;)V
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    const-class v0, Lorg/mozilla/gecko/gfx/SurfaceAllocator;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    invoke-virtual {p0}, Lorg/mozilla/gecko/gfx/GeckoSurface;->isReleased()Z

    .line 5
    .line 6
    .line 7
    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 8
    if-eqz v1, :cond_0

    .line 9
    .line 10
    monitor-exit v0

    .line 11
    return-void

    .line 12
    :cond_0
    :try_start_1
    sget-object v1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->c:Landroid/util/LongSparseArray;

    .line 13
    .line 14
    invoke-virtual {p0}, Lorg/mozilla/gecko/gfx/GeckoSurface;->getHandle()J

    .line 15
    .line 16
    .line 17
    move-result-wide v2

    .line 18
    invoke-virtual {v1, v2, v3}, Landroid/util/LongSparseArray;->remove(J)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {p0}, Lorg/mozilla/gecko/gfx/GeckoSurface;->a()V

    .line 22
    .line 23
    .line 24
    sget-object v1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->a:Lw30;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 25
    .line 26
    if-nez v1, :cond_1

    .line 27
    .line 28
    monitor-exit v0

    .line 29
    return-void

    .line 30
    :cond_1
    :try_start_2
    invoke-virtual {p0}, Lorg/mozilla/gecko/gfx/GeckoSurface;->getHandle()J

    .line 31
    .line 32
    .line 33
    move-result-wide v2

    .line 34
    invoke-interface {v1, v2, v3}, Lw30;->G(J)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 35
    .line 36
    .line 37
    goto :goto_0

    .line 38
    :catchall_0
    move-exception p0

    .line 39
    goto :goto_1

    .line 40
    :catch_0
    move-exception p0

    .line 41
    :try_start_3
    const-string v1, "SurfaceAllocator"

    .line 42
    .line 43
    const-string v2, "Failed to release surface texture"

    .line 44
    .line 45
    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 46
    .line 47
    .line 48
    :goto_0
    monitor-exit v0

    .line 49
    return-void

    .line 50
    :goto_1
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 51
    throw p0
.end method
