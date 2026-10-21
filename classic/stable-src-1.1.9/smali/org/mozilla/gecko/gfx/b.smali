.class public final Lorg/mozilla/gecko/gfx/b;
.super Lv30;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# static fields
.field public static final m:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field public final j:I

.field public final k:Landroid/util/LongSparseArray;

.field public l:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Lorg/mozilla/gecko/gfx/b;->m:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 8
    .line 9
    return-void
.end method

.method public constructor <init>(ILandroid/os/IBinder;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "org.mozilla.gecko.gfx.ISurfaceAllocator"

    .line 5
    .line 6
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    new-instance v0, Landroid/util/LongSparseArray;

    .line 10
    .line 11
    invoke-direct {v0}, Landroid/util/LongSparseArray;-><init>()V

    .line 12
    .line 13
    .line 14
    iput-object v0, p0, Lorg/mozilla/gecko/gfx/b;->k:Landroid/util/LongSparseArray;

    .line 15
    .line 16
    const/4 v0, 0x1

    .line 17
    iput-boolean v0, p0, Lorg/mozilla/gecko/gfx/b;->l:Z

    .line 18
    .line 19
    iput p1, p0, Lorg/mozilla/gecko/gfx/b;->j:I

    .line 20
    .line 21
    const/4 p1, 0x0

    .line 22
    invoke-interface {p2, p0, p1}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 23
    .line 24
    .line 25
    return-void
.end method


# virtual methods
.method public final declared-synchronized G(J)V
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/b;->k:Landroid/util/LongSparseArray;

    .line 3
    .line 4
    invoke-virtual {v0, p1, p2}, Landroid/util/LongSparseArray;->indexOfKey(J)I

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-ltz v0, :cond_1

    .line 9
    .line 10
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/b;->k:Landroid/util/LongSparseArray;

    .line 11
    .line 12
    invoke-virtual {v0, p1, p2}, Landroid/util/LongSparseArray;->remove(J)V

    .line 13
    .line 14
    .line 15
    invoke-static {p1, p2}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->lookup(J)Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    if-eqz p1, :cond_0

    .line 20
    .line 21
    invoke-virtual {p1}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->decrementUse()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 22
    .line 23
    .line 24
    goto :goto_0

    .line 25
    :catchall_0
    move-exception p1

    .line 26
    goto :goto_1

    .line 27
    :cond_0
    :goto_0
    monitor-exit p0

    .line 28
    return-void

    .line 29
    :cond_1
    :try_start_1
    new-instance p1, Ljava/lang/SecurityException;

    .line 30
    .line 31
    const-string p2, "Surface handle is not owned by this allocator session"

    .line 32
    .line 33
    invoke-direct {p1, p2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    throw p1

    .line 37
    :goto_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 38
    throw p1
.end method

.method public final declared-synchronized binderDied()V
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    const/4 v0, 0x0

    .line 3
    :try_start_0
    iput-boolean v0, p0, Lorg/mozilla/gecko/gfx/b;->l:Z

    .line 4
    .line 5
    :goto_0
    iget-object v1, p0, Lorg/mozilla/gecko/gfx/b;->k:Landroid/util/LongSparseArray;

    .line 6
    .line 7
    invoke-virtual {v1}, Landroid/util/LongSparseArray;->size()I

    .line 8
    .line 9
    .line 10
    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 11
    iget-object v2, p0, Lorg/mozilla/gecko/gfx/b;->k:Landroid/util/LongSparseArray;

    .line 12
    .line 13
    if-ge v0, v1, :cond_1

    .line 14
    .line 15
    :try_start_1
    invoke-virtual {v2, v0}, Landroid/util/LongSparseArray;->keyAt(I)J

    .line 16
    .line 17
    .line 18
    move-result-wide v1

    .line 19
    invoke-static {v1, v2}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->lookup(J)Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    if-eqz v1, :cond_0

    .line 24
    .line 25
    invoke-virtual {v1}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->decrementUse()V

    .line 26
    .line 27
    .line 28
    goto :goto_1

    .line 29
    :catchall_0
    move-exception v0

    .line 30
    goto :goto_2

    .line 31
    :cond_0
    :goto_1
    add-int/lit8 v0, v0, 0x1

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_1
    invoke-virtual {v2}, Landroid/util/LongSparseArray;->clear()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 35
    .line 36
    .line 37
    monitor-exit p0

    .line 38
    return-void

    .line 39
    :goto_2
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 40
    throw v0
.end method

.method public final declared-synchronized u(IIZ)Lorg/mozilla/gecko/gfx/GeckoSurface;
    .locals 6

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/gfx/b;->l:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3
    .line 4
    const/4 v1, 0x0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    monitor-exit p0

    .line 8
    return-object v1

    .line 9
    :cond_0
    :try_start_1
    iget v0, p0, Lorg/mozilla/gecko/gfx/b;->j:I

    .line 10
    .line 11
    int-to-long v2, v0

    .line 12
    const/16 v0, 0x20

    .line 13
    .line 14
    shl-long/2addr v2, v0

    .line 15
    sget-object v0, Lorg/mozilla/gecko/gfx/b;->m:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 16
    .line 17
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    int-to-long v4, v0

    .line 22
    or-long/2addr v2, v4

    .line 23
    invoke-static {v2, v3, p3}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->a(JZ)Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;

    .line 24
    .line 25
    .line 26
    move-result-object p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 27
    if-nez p3, :cond_1

    .line 28
    .line 29
    monitor-exit p0

    .line 30
    return-object v1

    .line 31
    :cond_1
    if-lez p1, :cond_2

    .line 32
    .line 33
    if-lez p2, :cond_2

    .line 34
    .line 35
    :try_start_2
    invoke-virtual {p3, p1, p2}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 36
    .line 37
    .line 38
    goto :goto_0

    .line 39
    :catchall_0
    move-exception p1

    .line 40
    goto :goto_1

    .line 41
    :cond_2
    :goto_0
    iget-object p1, p0, Lorg/mozilla/gecko/gfx/b;->k:Landroid/util/LongSparseArray;

    .line 42
    .line 43
    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 44
    .line 45
    invoke-virtual {p1, v2, v3, p2}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 46
    .line 47
    .line 48
    new-instance p1, Lorg/mozilla/gecko/gfx/GeckoSurface;

    .line 49
    .line 50
    invoke-direct {p1, p3}, Lorg/mozilla/gecko/gfx/GeckoSurface;-><init>(Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 51
    .line 52
    .line 53
    monitor-exit p0

    .line 54
    return-object p1

    .line 55
    :goto_1
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 56
    throw p1
.end method
