.class public final Lgz;
.super Lfz;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final I(ILandroid/os/IBinder;)Lw30;
    .locals 0

    .line 1
    sget-object p0, Lorg/mozilla/gecko/gfx/b;->m:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 2
    .line 3
    sget-object p0, Lorg/mozilla/gecko/GeckoThread$State;->JNI_READY:Lorg/mozilla/gecko/GeckoThread$State;

    .line 4
    .line 5
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoThread;->c(Lorg/mozilla/gecko/GeckoThread$State;)Z

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    if-eqz p0, :cond_0

    .line 10
    .line 11
    :try_start_0
    new-instance p0, Lorg/mozilla/gecko/gfx/b;

    .line 12
    .line 13
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/gfx/b;-><init>(ILandroid/os/IBinder;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 14
    .line 15
    .line 16
    return-object p0

    .line 17
    :catch_0
    :cond_0
    const/4 p0, 0x0

    .line 18
    return-object p0
.end method

.method public final j()Ld30;
    .locals 0

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;->h()Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
