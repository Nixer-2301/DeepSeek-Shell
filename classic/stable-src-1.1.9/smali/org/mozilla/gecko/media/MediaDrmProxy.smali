.class public final Lorg/mozilla/gecko/media/MediaDrmProxy;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;,
        Lorg/mozilla/gecko/media/MediaDrmProxy$NativeMediaDrmProxyCallbacks;
    }
.end annotation


# static fields
.field private static final AAC:Ljava/lang/String; = "audio/mp4a-latm"
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static final AV1:Ljava/lang/String; = "video/av01"
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static final AVC:Ljava/lang/String; = "video/avc"
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static final FLAC:Ljava/lang/String; = "audio/flac"
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static final OPUS:Ljava/lang/String; = "audio/opus"
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static final VORBIS:Ljava/lang/String; = "audio/vorbis"
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static final VP8:Ljava/lang/String; = "video/x-vnd.on2.vp8"
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static final VP9:Ljava/lang/String; = "video/x-vnd.on2.vp9"
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final d:Ljava/util/UUID;

.field public static final e:Ljava/util/ArrayList;


# instance fields
.field public a:Z

.field public b:Lmo0;

.field public c:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 1
    new-instance v0, Ljava/util/UUID;

    .line 2
    .line 3
    const-wide v1, -0x121074568629b532L    # -3.563403477674908E221

    .line 4
    .line 5
    .line 6
    .line 7
    .line 8
    const-wide v3, -0x5c37d8232ae2de13L

    .line 9
    .line 10
    .line 11
    .line 12
    .line 13
    invoke-direct {v0, v1, v2, v3, v4}, Ljava/util/UUID;-><init>(JJ)V

    .line 14
    .line 15
    .line 16
    sput-object v0, Lorg/mozilla/gecko/media/MediaDrmProxy;->d:Ljava/util/UUID;

    .line 17
    .line 18
    new-instance v0, Ljava/util/ArrayList;

    .line 19
    .line 20
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 21
    .line 22
    .line 23
    sput-object v0, Lorg/mozilla/gecko/media/MediaDrmProxy;->e:Ljava/util/ArrayList;

    .line 24
    .line 25
    return-void
.end method

.method public static IsCryptoSchemeSupported(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    const-string v0, "com.widevine.alpha"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    sget-object p0, Lorg/mozilla/gecko/media/MediaDrmProxy;->d:Ljava/util/UUID;

    .line 10
    .line 11
    invoke-static {p0, p1}, Landroid/media/MediaDrm;->isCryptoSchemeSupported(Ljava/util/UUID;Ljava/lang/String;)Z

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    return p0

    .line 16
    :cond_0
    const/4 p0, 0x0

    .line 17
    return p0
.end method

.method private closeSession(ILjava/lang/String;)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy;->b:Lmo0;

    .line 2
    .line 3
    monitor-enter p0

    .line 4
    :try_start_0
    iget-object v0, p0, Lmo0;->b:Ll30;

    .line 5
    .line 6
    invoke-interface {v0, p1, p2}, Ll30;->L(ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 7
    .line 8
    .line 9
    goto :goto_0

    .line 10
    :catchall_0
    move-exception p1

    .line 11
    goto :goto_1

    .line 12
    :catch_0
    move-exception p2

    .line 13
    :try_start_1
    const-string v0, "RemoteMediaDrmBridge"

    .line 14
    .line 15
    const-string v1, "Got exception while closing remote session."

    .line 16
    .line 17
    invoke-static {v0, v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 18
    .line 19
    .line 20
    iget-object p2, p0, Lmo0;->a:Llo0;

    .line 21
    .line 22
    const-string v0, "Failed to close session."

    .line 23
    .line 24
    invoke-virtual {p2, p1, v0}, Llo0;->onRejectPromise(ILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 25
    .line 26
    .line 27
    :goto_0
    monitor-exit p0

    .line 28
    return-void

    .line 29
    :goto_1
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 30
    throw p1
.end method

.method public static create(Ljava/lang/String;Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;)Lorg/mozilla/gecko/media/MediaDrmProxy;
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    new-instance v0, Lorg/mozilla/gecko/media/MediaDrmProxy;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    :try_start_0
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    iput-object v1, v0, Lorg/mozilla/gecko/media/MediaDrmProxy;->c:Ljava/lang/String;

    .line 15
    .line 16
    invoke-static {}, Lorg/mozilla/gecko/media/c;->a()Lorg/mozilla/gecko/media/c;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    monitor-enter v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 21
    :try_start_1
    iget-object v3, v2, Lorg/mozilla/gecko/media/c;->k:Lp30;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 22
    .line 23
    const/4 v4, 0x0

    .line 24
    if-nez v3, :cond_0

    .line 25
    .line 26
    :try_start_2
    monitor-exit v2
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 27
    goto :goto_0

    .line 28
    :cond_0
    :try_start_3
    iget-object v3, v2, Lorg/mozilla/gecko/media/c;->k:Lp30;

    .line 29
    .line 30
    invoke-interface {v3, p0, v1}, Lp30;->A(Ljava/lang/String;Ljava/lang/String;)Ll30;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    iget-object v1, v2, Lorg/mozilla/gecko/media/c;->j:Ljava/util/LinkedList;

    .line 35
    .line 36
    invoke-virtual {v1, p0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 37
    .line 38
    .line 39
    :try_start_4
    monitor-exit v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    .line 40
    move-object v4, p0

    .line 41
    goto :goto_0

    .line 42
    :catchall_0
    move-exception p0

    .line 43
    goto :goto_3

    .line 44
    :catch_0
    move-exception p0

    .line 45
    :try_start_5
    const-string v1, "GeckoRemoteManager"

    .line 46
    .line 47
    const-string v3, "Got exception during createRemoteMediaDrmBridge()."

    .line 48
    .line 49
    invoke-static {v1, v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 50
    .line 51
    .line 52
    :try_start_6
    monitor-exit v2

    .line 53
    :goto_0
    new-instance p0, Lmo0;

    .line 54
    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    .line 57
    .line 58
    iput-object v4, p0, Lmo0;->b:Ll30;

    .line 59
    .line 60
    iput-object p0, v0, Lorg/mozilla/gecko/media/MediaDrmProxy;->b:Lmo0;

    .line 61
    .line 62
    new-instance v1, Lorg/mozilla/gecko/media/b;

    .line 63
    .line 64
    invoke-direct {v1, v0, p1}, Lorg/mozilla/gecko/media/b;-><init>(Lorg/mozilla/gecko/media/MediaDrmProxy;Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;)V

    .line 65
    .line 66
    .line 67
    monitor-enter p0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    .line 68
    :try_start_7
    new-instance p1, Llo0;

    .line 69
    .line 70
    invoke-direct {p1, v1}, Llo0;-><init>(Lgy;)V

    .line 71
    .line 72
    .line 73
    iput-object p1, p0, Lmo0;->a:Llo0;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 74
    .line 75
    :try_start_8
    iget-object v1, p0, Lmo0;->b:Ll30;

    .line 76
    .line 77
    invoke-interface {v1, p1}, Ll30;->t(Ln30;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 78
    .line 79
    .line 80
    goto :goto_1

    .line 81
    :catchall_1
    move-exception p1

    .line 82
    goto :goto_2

    .line 83
    :catch_1
    move-exception p1

    .line 84
    :try_start_9
    const-string v1, "RemoteMediaDrmBridge"

    .line 85
    .line 86
    const-string v2, "Got exception during setCallbacks"

    .line 87
    .line 88
    invoke-static {v1, v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 89
    .line 90
    .line 91
    :goto_1
    :try_start_a
    monitor-exit p0

    .line 92
    sget-object p0, Lorg/mozilla/gecko/media/MediaDrmProxy;->e:Ljava/util/ArrayList;

    .line 93
    .line 94
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_2

    .line 95
    .line 96
    .line 97
    return-object v0

    .line 98
    :catch_2
    move-exception p0

    .line 99
    goto :goto_4

    .line 100
    :goto_2
    :try_start_b
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .line 101
    :try_start_c
    throw p1
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_2

    .line 102
    :goto_3
    :try_start_d
    monitor-exit v2
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    .line 103
    :try_start_e
    throw p0
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_2

    .line 104
    :goto_4
    const-string p1, "GeckoMediaDrmProxy"

    .line 105
    .line 106
    const-string v1, "Constructing MediaDrmProxy ... error"

    .line 107
    .line 108
    invoke-static {p1, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 109
    .line 110
    .line 111
    return-object v0
.end method

.method private createSession(IILjava/lang/String;[B)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy;->b:Lmo0;

    .line 2
    .line 3
    monitor-enter p0

    .line 4
    :try_start_0
    iget-object v0, p0, Lmo0;->b:Ll30;

    .line 5
    .line 6
    invoke-interface {v0, p1, p2, p3, p4}, Ll30;->c(IILjava/lang/String;[B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 7
    .line 8
    .line 9
    goto :goto_0

    .line 10
    :catchall_0
    move-exception p1

    .line 11
    goto :goto_1

    .line 12
    :catch_0
    move-exception p1

    .line 13
    :try_start_1
    const-string p3, "RemoteMediaDrmBridge"

    .line 14
    .line 15
    const-string p4, "Got exception while creating remote session."

    .line 16
    .line 17
    invoke-static {p3, p4, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 18
    .line 19
    .line 20
    iget-object p1, p0, Lmo0;->a:Llo0;

    .line 21
    .line 22
    const-string p3, "Failed to create session."

    .line 23
    .line 24
    invoke-virtual {p1, p2, p3}, Llo0;->onRejectPromise(ILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 25
    .line 26
    .line 27
    :goto_0
    monitor-exit p0

    .line 28
    return-void

    .line 29
    :goto_1
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 30
    throw p1
.end method

.method private destroy()V
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy;->a:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    const/4 v0, 0x1

    .line 7
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy;->a:Z

    .line 8
    .line 9
    sget-object v0, Lorg/mozilla/gecko/media/MediaDrmProxy;->e:Ljava/util/ArrayList;

    .line 10
    .line 11
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    iget-object p0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy;->b:Lmo0;

    .line 15
    .line 16
    monitor-enter p0

    .line 17
    :try_start_0
    iget-object v0, p0, Lmo0;->b:Ll30;

    .line 18
    .line 19
    invoke-interface {v0}, Ll30;->a()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 20
    .line 21
    .line 22
    goto :goto_0

    .line 23
    :catchall_0
    move-exception v0

    .line 24
    goto :goto_1

    .line 25
    :catch_0
    move-exception v0

    .line 26
    :try_start_1
    const-string v1, "RemoteMediaDrmBridge"

    .line 27
    .line 28
    const-string v2, "Got exception while releasing RemoteDrmBridge."

    .line 29
    .line 30
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 31
    .line 32
    .line 33
    :goto_0
    invoke-static {}, Lorg/mozilla/gecko/media/c;->a()Lorg/mozilla/gecko/media/c;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    iget-object v1, p0, Lmo0;->b:Ll30;

    .line 38
    .line 39
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/media/c;->b(Ll30;)V

    .line 40
    .line 41
    .line 42
    const/4 v0, 0x0

    .line 43
    iput-object v0, p0, Lmo0;->b:Ll30;

    .line 44
    .line 45
    iput-object v0, p0, Lmo0;->a:Llo0;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 46
    .line 47
    monitor-exit p0

    .line 48
    return-void

    .line 49
    :goto_1
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 50
    throw v0
.end method

.method public static getMediaCrypto(Ljava/lang/String;)Landroid/media/MediaCrypto;
    .locals 6
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    sget-object v0, Lorg/mozilla/gecko/media/MediaDrmProxy;->e:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const/4 v2, 0x0

    .line 8
    :cond_0
    const/4 v3, 0x0

    .line 9
    if-ge v2, v1, :cond_1

    .line 10
    .line 11
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v4

    .line 15
    add-int/lit8 v2, v2, 0x1

    .line 16
    .line 17
    check-cast v4, Lorg/mozilla/gecko/media/MediaDrmProxy;

    .line 18
    .line 19
    invoke-direct {v4}, Lorg/mozilla/gecko/media/MediaDrmProxy;->getStubId()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v5

    .line 23
    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    move-result v5

    .line 27
    if-eqz v5, :cond_0

    .line 28
    .line 29
    iget-object p0, v4, Lorg/mozilla/gecko/media/MediaDrmProxy;->b:Lmo0;

    .line 30
    .line 31
    if-eqz p0, :cond_1

    .line 32
    .line 33
    monitor-enter p0

    .line 34
    monitor-exit p0

    .line 35
    :cond_1
    return-object v3
.end method

.method private getStubId()Ljava/lang/String;
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy;->c:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public static isSchemeSupported(Ljava/lang/String;)Z
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    const-string v0, "com.widevine.alpha"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    const/4 v0, 0x0

    .line 8
    if-eqz p0, :cond_0

    .line 9
    .line 10
    sget-object p0, Lorg/mozilla/gecko/media/MediaDrmProxy;->d:Ljava/util/UUID;

    .line 11
    .line 12
    invoke-static {p0}, Landroid/media/MediaDrm;->isCryptoSchemeSupported(Ljava/util/UUID;)Z

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    if-eqz v1, :cond_0

    .line 17
    .line 18
    invoke-static {p0}, Landroid/media/MediaCrypto;->isCryptoSchemeSupported(Ljava/util/UUID;)Z

    .line 19
    .line 20
    .line 21
    move-result p0

    .line 22
    if-eqz p0, :cond_0

    .line 23
    .line 24
    const/4 p0, 0x1

    .line 25
    return p0

    .line 26
    :cond_0
    return v0
.end method

.method private updateSession(ILjava/lang/String;[B)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy;->b:Lmo0;

    .line 2
    .line 3
    monitor-enter p0

    .line 4
    :try_start_0
    iget-object v0, p0, Lmo0;->b:Ll30;

    .line 5
    .line 6
    invoke-interface {v0, p1, p2, p3}, Ll30;->K(ILjava/lang/String;[B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 7
    .line 8
    .line 9
    goto :goto_0

    .line 10
    :catchall_0
    move-exception p1

    .line 11
    goto :goto_1

    .line 12
    :catch_0
    move-exception p2

    .line 13
    :try_start_1
    const-string p3, "RemoteMediaDrmBridge"

    .line 14
    .line 15
    const-string v0, "Got exception while updating remote session."

    .line 16
    .line 17
    invoke-static {p3, v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 18
    .line 19
    .line 20
    iget-object p2, p0, Lmo0;->a:Llo0;

    .line 21
    .line 22
    const-string p3, "Failed to update session."

    .line 23
    .line 24
    invoke-virtual {p2, p1, p3}, Llo0;->onRejectPromise(ILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 25
    .line 26
    .line 27
    :goto_0
    monitor-exit p0

    .line 28
    return-void

    .line 29
    :goto_1
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 30
    throw p1
.end method


# virtual methods
.method public setOriginID(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    :try_start_0
    iget-object p0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy;->b:Lmo0;

    .line 2
    .line 3
    monitor-enter p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    .line 4
    :try_start_1
    iget-object v0, p0, Lmo0;->b:Ll30;

    .line 5
    .line 6
    invoke-interface {v0, p1}, Ll30;->z(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 7
    .line 8
    .line 9
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_1

    .line 10
    return-void

    .line 11
    :catchall_0
    move-exception p1

    .line 12
    goto :goto_0

    .line 13
    :catch_0
    move-exception p1

    .line 14
    :try_start_3
    const-string v0, "RemoteMediaDrmBridge"

    .line 15
    .line 16
    const-string v1, "Got exception while setting origin ID."

    .line 17
    .line 18
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 19
    .line 20
    .line 21
    new-instance v0, Ljava/lang/RuntimeException;

    .line 22
    .line 23
    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 24
    .line 25
    .line 26
    throw v0

    .line 27
    :goto_0
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 28
    :try_start_4
    throw p1
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_1

    .line 29
    :catch_1
    move-exception p0

    .line 30
    const-string p1, "GeckoMediaDrmProxy"

    .line 31
    .line 32
    const-string v0, "setOriginID failed"

    .line 33
    .line 34
    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 35
    .line 36
    .line 37
    return-void
.end method

.method public setServerCertificate([B)Z
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    :try_start_0
    iget-object p0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy;->b:Lmo0;

    .line 2
    .line 3
    monitor-enter p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    .line 4
    :try_start_1
    iget-object v0, p0, Lmo0;->b:Ll30;

    .line 5
    .line 6
    invoke-interface {v0, p1}, Ll30;->H([B)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 7
    .line 8
    .line 9
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_1

    .line 10
    const/4 p0, 0x1

    .line 11
    return p0

    .line 12
    :catchall_0
    move-exception p1

    .line 13
    goto :goto_0

    .line 14
    :catch_0
    move-exception p1

    .line 15
    :try_start_3
    const-string v0, "RemoteMediaDrmBridge"

    .line 16
    .line 17
    const-string v1, "Got exception while setting server certificate."

    .line 18
    .line 19
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 20
    .line 21
    .line 22
    new-instance v0, Ljava/lang/RuntimeException;

    .line 23
    .line 24
    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 25
    .line 26
    .line 27
    throw v0

    .line 28
    :goto_0
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 29
    :try_start_4
    throw p1
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_1

    .line 30
    :catch_1
    const/4 p0, 0x0

    .line 31
    return p0
.end method
