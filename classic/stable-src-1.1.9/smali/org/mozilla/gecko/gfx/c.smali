.class public final Lorg/mozilla/gecko/gfx/c;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# virtual methods
.method public final binderDied()V
    .locals 3

    .line 1
    const-string p0, "SurfaceAllocator"

    .line 2
    .line 3
    const-string v0, "RemoteSurfaceAllocator died"

    .line 4
    .line 5
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    .line 7
    .line 8
    const-class p0, Lorg/mozilla/gecko/gfx/SurfaceAllocator;

    .line 9
    .line 10
    monitor-enter p0

    .line 11
    const/4 v0, 0x0

    .line 12
    :goto_0
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->c:Landroid/util/LongSparseArray;

    .line 13
    .line 14
    invoke-virtual {v1}, Landroid/util/LongSparseArray;->size()I

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    if-ge v0, v2, :cond_0

    .line 19
    .line 20
    invoke-virtual {v1, v0}, Landroid/util/LongSparseArray;->valueAt(I)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    check-cast v1, Lorg/mozilla/gecko/gfx/GeckoSurface;

    .line 25
    .line 26
    invoke-virtual {v1}, Lorg/mozilla/gecko/gfx/GeckoSurface;->a()V

    .line 27
    .line 28
    .line 29
    add-int/lit8 v0, v0, 0x1

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :catchall_0
    move-exception v0

    .line 33
    goto :goto_1

    .line 34
    :cond_0
    invoke-virtual {v1}, Landroid/util/LongSparseArray;->clear()V

    .line 35
    .line 36
    .line 37
    const/4 v0, 0x0

    .line 38
    sput-object v0, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->a:Lw30;

    .line 39
    .line 40
    monitor-exit p0

    .line 41
    return-void

    .line 42
    :goto_1
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 43
    throw v0
.end method
