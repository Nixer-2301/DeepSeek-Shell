.class public final Lcd0;
.super Landroid/os/Binder;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lp30;


# static fields
.field public static final synthetic j:I


# instance fields
.field public final synthetic c:Lorg/mozilla/gecko/media/MediaManager;


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/media/MediaManager;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcd0;->c:Lorg/mozilla/gecko/media/MediaManager;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string p1, "org.mozilla.gecko.media.IMediaManager"

    .line 7
    .line 8
    invoke-virtual {p0, p0, p1}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final A(Ljava/lang/String;Ljava/lang/String;)Ll30;
    .locals 1

    .line 1
    iget-object p0, p0, Lcd0;->c:Lorg/mozilla/gecko/media/MediaManager;

    .line 2
    .line 3
    iget v0, p0, Lorg/mozilla/gecko/media/MediaManager;->c:I

    .line 4
    .line 5
    add-int/lit8 v0, v0, 0x1

    .line 6
    .line 7
    iput v0, p0, Lorg/mozilla/gecko/media/MediaManager;->c:I

    .line 8
    .line 9
    new-instance p0, Lno0;

    .line 10
    .line 11
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 12
    .line 13
    .line 14
    const-string v0, "org.mozilla.gecko.media.IMediaDrmBridge"

    .line 15
    .line 16
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    const/4 v0, 0x0

    .line 20
    iput-object v0, p0, Lno0;->j:Ln30;

    .line 21
    .line 22
    iput-object v0, p0, Lno0;->k:Lly;

    .line 23
    .line 24
    const-string v0, ""

    .line 25
    .line 26
    iput-object v0, p0, Lno0;->l:Ljava/lang/String;

    .line 27
    .line 28
    :try_start_0
    new-instance v0, Lly;

    .line 29
    .line 30
    invoke-direct {v0, p1}, Lly;-><init>(Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    iput-object v0, p0, Lno0;->k:Lly;

    .line 34
    .line 35
    iput-object p2, p0, Lno0;->l:Ljava/lang/String;

    .line 36
    .line 37
    sget-object p1, Lno0;->m:Ljava/util/ArrayList;

    .line 38
    .line 39
    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 40
    .line 41
    .line 42
    return-object p0

    .line 43
    :catch_0
    new-instance p0, Landroid/os/RemoteException;

    .line 44
    .line 45
    const-string p1, "RemoteMediaDrmBridgeStub cannot create bridge implementation."

    .line 46
    .line 47
    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    throw p0
.end method

.method public final asBinder()Landroid/os/IBinder;
    .locals 0

    .line 1
    return-object p0
.end method

.method public final n()Ly20;
    .locals 1

    .line 1
    iget-object p0, p0, Lcd0;->c:Lorg/mozilla/gecko/media/MediaManager;

    .line 2
    .line 3
    iget v0, p0, Lorg/mozilla/gecko/media/MediaManager;->c:I

    .line 4
    .line 5
    add-int/lit8 v0, v0, 0x1

    .line 6
    .line 7
    iput v0, p0, Lorg/mozilla/gecko/media/MediaManager;->c:I

    .line 8
    .line 9
    new-instance p0, Lgh;

    .line 10
    .line 11
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 12
    .line 13
    .line 14
    const-string v0, "org.mozilla.gecko.media.ICodec"

    .line 15
    .line 16
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    const/4 v0, 0x0

    .line 20
    iput-boolean v0, p0, Lgh;->p:Z

    .line 21
    .line 22
    iput-boolean v0, p0, Lgh;->q:Z

    .line 23
    .line 24
    iput-boolean v0, p0, Lgh;->r:Z

    .line 25
    .line 26
    return-object p0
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
    const-string v1, "org.mozilla.gecko.media.IMediaManager"

    .line 10
    .line 11
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    :cond_0
    if-eq p1, v0, :cond_3

    .line 15
    .line 16
    const/4 v1, 0x2

    .line 17
    if-eq p1, v1, :cond_2

    .line 18
    .line 19
    const/4 v1, 0x3

    .line 20
    if-eq p1, v1, :cond_1

    .line 21
    .line 22
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 23
    .line 24
    .line 25
    move-result p0

    .line 26
    return p0

    .line 27
    :cond_1
    invoke-virtual {p0}, Lcd0;->s()V

    .line 28
    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_2
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object p1

    .line 35
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object p2

    .line 39
    invoke-virtual {p0, p1, p2}, Lcd0;->A(Ljava/lang/String;Ljava/lang/String;)Ll30;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 44
    .line 45
    .line 46
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 47
    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_3
    invoke-virtual {p0}, Lcd0;->n()Ly20;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 55
    .line 56
    .line 57
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 58
    .line 59
    .line 60
    :goto_0
    return v0
.end method

.method public final s()V
    .locals 2

    .line 1
    iget-object p0, p0, Lcd0;->c:Lorg/mozilla/gecko/media/MediaManager;

    .line 2
    .line 3
    iget v0, p0, Lorg/mozilla/gecko/media/MediaManager;->c:I

    .line 4
    .line 5
    if-lez v0, :cond_0

    .line 6
    .line 7
    add-int/lit8 v0, v0, -0x1

    .line 8
    .line 9
    iput v0, p0, Lorg/mozilla/gecko/media/MediaManager;->c:I

    .line 10
    .line 11
    return-void

    .line 12
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    .line 13
    .line 14
    const-string v0, "unmatched codec/DRM bridge creation and ending calls!"

    .line 15
    .line 16
    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    const-string v0, "GeckoMediaManager"

    .line 20
    .line 21
    const-string v1, "Error:"

    .line 22
    .line 23
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 24
    .line 25
    .line 26
    return-void
.end method
