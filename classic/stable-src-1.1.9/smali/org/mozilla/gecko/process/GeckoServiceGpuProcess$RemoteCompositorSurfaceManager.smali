.class public final Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;
.super Landroid/os/Binder;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ld30;


# static fields
.field public static j:Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;


# instance fields
.field public final c:Landroid/util/SparseArray;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "org.mozilla.gecko.gfx.ICompositorSurfaceManager"

    .line 5
    .line 6
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    new-instance v0, Landroid/util/SparseArray;

    .line 10
    .line 11
    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 12
    .line 13
    .line 14
    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;->c:Landroid/util/SparseArray;

    .line 15
    .line 16
    return-void
.end method

.method private static declared-synchronized getInstance()Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    const-class v0, Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;->j:Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;

    .line 5
    .line 6
    if-nez v1, :cond_0

    .line 7
    .line 8
    new-instance v1, Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;

    .line 9
    .line 10
    invoke-direct {v1}, Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;-><init>()V

    .line 11
    .line 12
    .line 13
    sput-object v1, Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;->j:Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :catchall_0
    move-exception v1

    .line 17
    goto :goto_1

    .line 18
    :cond_0
    :goto_0
    sget-object v1, Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;->j:Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 19
    .line 20
    monitor-exit v0

    .line 21
    return-object v1

    .line 22
    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 23
    throw v1
.end method

.method public static bridge synthetic h()Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;
    .locals 1

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;->getInstance()Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    return-object v0
.end method


# virtual methods
.method public final asBinder()Landroid/os/IBinder;
    .locals 0

    .line 1
    return-object p0
.end method

.method public final declared-synchronized f(ILandroid/view/Surface;)V
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;->c:Landroid/util/SparseArray;

    .line 3
    .line 4
    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    check-cast v0, Landroid/view/Surface;

    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 13
    .line 14
    .line 15
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;->c:Landroid/util/SparseArray;

    .line 16
    .line 17
    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->delete(I)V

    .line 18
    .line 19
    .line 20
    goto :goto_0

    .line 21
    :catchall_0
    move-exception p1

    .line 22
    goto :goto_1

    .line 23
    :cond_0
    :goto_0
    if-eqz p2, :cond_1

    .line 24
    .line 25
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;->c:Landroid/util/SparseArray;

    .line 26
    .line 27
    invoke-virtual {v0, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 28
    .line 29
    .line 30
    :cond_1
    monitor-exit p0

    .line 31
    return-void

    .line 32
    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 33
    throw p1
.end method

.method public declared-synchronized getCompositorSurface(I)Landroid/view/Surface;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;->c:Landroid/util/SparseArray;

    .line 3
    .line 4
    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-result-object p1

    .line 8
    check-cast p1, Landroid/view/Surface;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 9
    .line 10
    monitor-exit p0

    .line 11
    return-object p1

    .line 12
    :catchall_0
    move-exception p1

    .line 13
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 14
    throw p1
.end method

.method public final onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 2

    .line 1
    const/4 v0, 0x1

    .line 2
    if-lt p1, v0, :cond_0

    .line 3
    .line 4
    const v1, 0xffffff

    .line 5
    .line 6
    .line 7
    if-gt p1, v1, :cond_0

    .line 8
    .line 9
    const-string v1, "org.mozilla.gecko.gfx.ICompositorSurfaceManager"

    .line 10
    .line 11
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    :cond_0
    if-eq p1, v0, :cond_1

    .line 15
    .line 16
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 17
    .line 18
    .line 19
    move-result p0

    .line 20
    return p0

    .line 21
    :cond_1
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 22
    .line 23
    .line 24
    move-result p1

    .line 25
    sget-object p4, Landroid/view/Surface;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 26
    .line 27
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 28
    .line 29
    .line 30
    move-result v1

    .line 31
    if-eqz v1, :cond_2

    .line 32
    .line 33
    invoke-interface {p4, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object p2

    .line 37
    goto :goto_0

    .line 38
    :cond_2
    const/4 p2, 0x0

    .line 39
    :goto_0
    check-cast p2, Landroid/view/Surface;

    .line 40
    .line 41
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;->f(ILandroid/view/Surface;)V

    .line 42
    .line 43
    .line 44
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 45
    .line 46
    .line 47
    return v0
.end method
