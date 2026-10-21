.class public final Lorg/mozilla/gecko/media/CodecProxy;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/media/CodecProxy$Callbacks;,
        Lorg/mozilla/gecko/media/CodecProxy$NativeCallbacks;
    }
.end annotation


# static fields
.field private static final INVALID_SESSION:J = -0x1L
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field


# instance fields
.field public a:Ly20;

.field public b:J

.field public c:Z

.field public d:Lmw;

.field public e:Lorg/mozilla/gecko/gfx/GeckoSurface;

.field public f:Lorg/mozilla/gecko/media/a;

.field public g:Ljava/lang/String;

.field public h:Ljava/util/concurrent/ConcurrentLinkedQueue;

.field public i:Z

.field public j:Landroid/util/SparseArray;

.field public k:Landroid/util/SparseArray;


# direct methods
.method public static a(Lorg/mozilla/gecko/media/CodecProxy;I)Lorg/mozilla/gecko/media/SampleBuffer;
    .locals 5

    .line 1
    const-string v0, "cannot get buffer#"

    .line 2
    .line 3
    const-string v1, "cannot get buffer#"

    .line 4
    .line 5
    monitor-enter p0

    .line 6
    :try_start_0
    iget-object v2, p0, Lorg/mozilla/gecko/media/CodecProxy;->a:Ly20;

    .line 7
    .line 8
    const/4 v3, 0x0

    .line 9
    if-nez v2, :cond_0

    .line 10
    .line 11
    const-string v0, "GeckoRemoteCodecProxy"

    .line 12
    .line 13
    new-instance v2, Ljava/lang/StringBuilder;

    .line 14
    .line 15
    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    const-string p1, " from an ended codec"

    .line 22
    .line 23
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    .line 25
    .line 26
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 31
    .line 32
    .line 33
    monitor-exit p0

    .line 34
    return-object v3

    .line 35
    :catchall_0
    move-exception p1

    .line 36
    goto :goto_1

    .line 37
    :cond_0
    :try_start_1
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->e:Lorg/mozilla/gecko/gfx/GeckoSurface;

    .line 38
    .line 39
    if-nez v1, :cond_4

    .line 40
    .line 41
    const/4 v1, -0x1

    .line 42
    if-ne p1, v1, :cond_1

    .line 43
    .line 44
    goto :goto_0

    .line 45
    :cond_1
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->k:Landroid/util/SparseArray;

    .line 46
    .line 47
    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object v1

    .line 51
    check-cast v1, Lorg/mozilla/gecko/media/SampleBuffer;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 52
    .line 53
    if-eqz v1, :cond_2

    .line 54
    .line 55
    monitor-exit p0

    .line 56
    return-object v1

    .line 57
    :cond_2
    :try_start_2
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->a:Ly20;

    .line 58
    .line 59
    invoke-interface {v1, p1}, Ly20;->d(I)Lorg/mozilla/gecko/media/SampleBuffer;

    .line 60
    .line 61
    .line 62
    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 63
    if-eqz v0, :cond_3

    .line 64
    .line 65
    :try_start_3
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->k:Landroid/util/SparseArray;

    .line 66
    .line 67
    invoke-virtual {v1, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 68
    .line 69
    .line 70
    :cond_3
    monitor-exit p0

    .line 71
    return-object v0

    .line 72
    :catch_0
    move-exception v1

    .line 73
    :try_start_4
    const-string v2, "GeckoRemoteCodecProxy"

    .line 74
    .line 75
    new-instance v4, Ljava/lang/StringBuilder;

    .line 76
    .line 77
    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 81
    .line 82
    .line 83
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object p1

    .line 87
    invoke-static {v2, p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 88
    .line 89
    .line 90
    monitor-exit p0

    .line 91
    return-object v3

    .line 92
    :cond_4
    :goto_0
    monitor-exit p0

    .line 93
    return-object v3

    .line 94
    :goto_1
    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 95
    throw p1
.end method

.method public static b(ZLandroid/media/MediaFormat;Lorg/mozilla/gecko/gfx/GeckoSurface;Lorg/mozilla/gecko/media/CodecProxy$Callbacks;Ljava/lang/String;)Lorg/mozilla/gecko/media/CodecProxy;
    .locals 2

    .line 1
    new-instance v0, Lorg/mozilla/gecko/media/CodecProxy;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 7
    .line 8
    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    .line 9
    .line 10
    .line 11
    iput-object v1, v0, Lorg/mozilla/gecko/media/CodecProxy;->h:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 12
    .line 13
    const/4 v1, 0x1

    .line 14
    iput-boolean v1, v0, Lorg/mozilla/gecko/media/CodecProxy;->i:Z

    .line 15
    .line 16
    new-instance v1, Landroid/util/SparseArray;

    .line 17
    .line 18
    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    .line 19
    .line 20
    .line 21
    iput-object v1, v0, Lorg/mozilla/gecko/media/CodecProxy;->j:Landroid/util/SparseArray;

    .line 22
    .line 23
    new-instance v1, Landroid/util/SparseArray;

    .line 24
    .line 25
    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    .line 26
    .line 27
    .line 28
    iput-object v1, v0, Lorg/mozilla/gecko/media/CodecProxy;->k:Landroid/util/SparseArray;

    .line 29
    .line 30
    iput-boolean p0, v0, Lorg/mozilla/gecko/media/CodecProxy;->c:Z

    .line 31
    .line 32
    new-instance p0, Lmw;

    .line 33
    .line 34
    invoke-direct {p0, p1}, Lmw;-><init>(Landroid/media/MediaFormat;)V

    .line 35
    .line 36
    .line 37
    iput-object p0, v0, Lorg/mozilla/gecko/media/CodecProxy;->d:Lmw;

    .line 38
    .line 39
    iput-object p2, v0, Lorg/mozilla/gecko/media/CodecProxy;->e:Lorg/mozilla/gecko/gfx/GeckoSurface;

    .line 40
    .line 41
    iput-object p4, v0, Lorg/mozilla/gecko/media/CodecProxy;->g:Ljava/lang/String;

    .line 42
    .line 43
    new-instance p0, Lorg/mozilla/gecko/media/a;

    .line 44
    .line 45
    invoke-direct {p0, v0, p3}, Lorg/mozilla/gecko/media/a;-><init>(Lorg/mozilla/gecko/media/CodecProxy;Lorg/mozilla/gecko/media/CodecProxy$Callbacks;)V

    .line 46
    .line 47
    .line 48
    iput-object p0, v0, Lorg/mozilla/gecko/media/CodecProxy;->f:Lorg/mozilla/gecko/media/a;

    .line 49
    .line 50
    return-object v0
.end method

.method public static create(ZLandroid/media/MediaFormat;Lorg/mozilla/gecko/gfx/GeckoSurface;Lorg/mozilla/gecko/media/CodecProxy$Callbacks;Ljava/lang/String;)Lorg/mozilla/gecko/media/CodecProxy;
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/media/c;->a()Lorg/mozilla/gecko/media/c;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    monitor-enter v0

    .line 6
    :try_start_0
    iget-object v1, v0, Lorg/mozilla/gecko/media/c;->k:Lp30;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 7
    .line 8
    const/4 v2, 0x0

    .line 9
    if-nez v1, :cond_0

    .line 10
    .line 11
    monitor-exit v0

    .line 12
    return-object v2

    .line 13
    :cond_0
    :try_start_1
    iget-object v1, v0, Lorg/mozilla/gecko/media/c;->k:Lp30;

    .line 14
    .line 15
    invoke-interface {v1}, Lp30;->n()Ly20;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    invoke-static {p0, p1, p2, p3, p4}, Lorg/mozilla/gecko/media/CodecProxy;->b(ZLandroid/media/MediaFormat;Lorg/mozilla/gecko/gfx/GeckoSurface;Lorg/mozilla/gecko/media/CodecProxy$Callbacks;Ljava/lang/String;)Lorg/mozilla/gecko/media/CodecProxy;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/media/CodecProxy;->d(Ly20;)Z

    .line 24
    .line 25
    .line 26
    move-result p1

    .line 27
    if-eqz p1, :cond_1

    .line 28
    .line 29
    iget-object p1, v0, Lorg/mozilla/gecko/media/c;->c:Ljava/util/LinkedList;

    .line 30
    .line 31
    invoke-virtual {p1, p0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 32
    .line 33
    .line 34
    monitor-exit v0

    .line 35
    return-object p0

    .line 36
    :catchall_0
    move-exception p0

    .line 37
    goto :goto_1

    .line 38
    :catch_0
    move-exception p0

    .line 39
    goto :goto_0

    .line 40
    :cond_1
    monitor-exit v0

    .line 41
    return-object v2

    .line 42
    :goto_0
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 43
    .line 44
    .line 45
    monitor-exit v0

    .line 46
    return-object v2

    .line 47
    :goto_1
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 48
    throw p0
.end method

.method public static setCryptoPatternIfNeeded(Landroid/media/MediaCodec$CryptoInfo;II)Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    if-gtz p1, :cond_1

    .line 2
    .line 3
    if-lez p2, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    const/4 p0, 0x0

    .line 7
    return p0

    .line 8
    :cond_1
    :goto_0
    new-instance v0, Landroid/media/MediaCodec$CryptoInfo$Pattern;

    .line 9
    .line 10
    invoke-direct {v0, p1, p2}, Landroid/media/MediaCodec$CryptoInfo$Pattern;-><init>(II)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {p0, v0}, Landroid/media/MediaCodec$CryptoInfo;->setPattern(Landroid/media/MediaCodec$CryptoInfo$Pattern;)V

    .line 14
    .line 15
    .line 16
    const/4 p0, 0x1

    .line 17
    return p0
.end method


# virtual methods
.method public GetInputFormatStride()I
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/CodecProxy;->d:Lmw;

    .line 2
    .line 3
    iget-object v0, p0, Lmw;->c:Landroid/media/MediaFormat;

    .line 4
    .line 5
    const-string v1, "stride"

    .line 6
    .line 7
    invoke-virtual {v0, v1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    iget-object p0, p0, Lmw;->c:Landroid/media/MediaFormat;

    .line 14
    .line 15
    invoke-virtual {p0, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    return p0

    .line 20
    :cond_0
    const/4 p0, 0x0

    .line 21
    return p0
.end method

.method public GetInputFormatYPlaneHeight()I
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/CodecProxy;->d:Lmw;

    .line 2
    .line 3
    iget-object v0, p0, Lmw;->c:Landroid/media/MediaFormat;

    .line 4
    .line 5
    const-string v1, "slice-height"

    .line 6
    .line 7
    invoke-virtual {v0, v1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    iget-object p0, p0, Lmw;->c:Landroid/media/MediaFormat;

    .line 14
    .line 15
    invoke-virtual {p0, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    return p0

    .line 20
    :cond_0
    const/4 p0, 0x0

    .line 21
    return p0
.end method

.method public final c(IIILjava/nio/ByteBuffer;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->j:Landroid/util/SparseArray;

    .line 2
    .line 3
    const-string v1, "GeckoRemoteCodecProxy"

    .line 4
    .line 5
    if-eqz p4, :cond_3

    .line 6
    .line 7
    if-nez p3, :cond_0

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v2

    .line 14
    check-cast v2, Lorg/mozilla/gecko/media/SampleBuffer;

    .line 15
    .line 16
    if-nez v2, :cond_1

    .line 17
    .line 18
    iget-object p0, p0, Lorg/mozilla/gecko/media/CodecProxy;->a:Ly20;

    .line 19
    .line 20
    invoke-interface {p0, p1}, Ly20;->b(I)Lorg/mozilla/gecko/media/SampleBuffer;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    if-eqz v2, :cond_1

    .line 25
    .line 26
    invoke-virtual {v0, p1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 27
    .line 28
    .line 29
    :cond_1
    invoke-virtual {v2}, Lorg/mozilla/gecko/media/SampleBuffer;->a()I

    .line 30
    .line 31
    .line 32
    move-result p0

    .line 33
    if-lt p0, p3, :cond_2

    .line 34
    .line 35
    invoke-virtual {v2, p4, p2, p3}, Lorg/mozilla/gecko/media/SampleBuffer;->c(Ljava/nio/ByteBuffer;II)V

    .line 36
    .line 37
    .line 38
    return-void

    .line 39
    :cond_2
    new-instance p0, Ljava/io/IOException;

    .line 40
    .line 41
    const-string p1, "data larger than capacity: "

    .line 42
    .line 43
    const-string p2, " > "

    .line 44
    .line 45
    invoke-static {p3, p1, p2}, Lyh;->n(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    move-result-object p1

    .line 49
    invoke-virtual {v2}, Lorg/mozilla/gecko/media/SampleBuffer;->a()I

    .line 50
    .line 51
    .line 52
    move-result p2

    .line 53
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 54
    .line 55
    .line 56
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object p1

    .line 60
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 61
    .line 62
    .line 63
    const-string p1, "cannot fill input."

    .line 64
    .line 65
    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 66
    .line 67
    .line 68
    throw p0

    .line 69
    :cond_3
    :goto_0
    const-string p0, "empty input"

    .line 70
    .line 71
    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    .line 73
    .line 74
    return-void
.end method

.method public final d(Ly20;)Z
    .locals 5

    .line 1
    const/4 v0, 0x0

    .line 2
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->f:Lorg/mozilla/gecko/media/a;

    .line 3
    .line 4
    invoke-interface {p1, v1}, Ly20;->p(Lb30;)V

    .line 5
    .line 6
    .line 7
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->d:Lmw;

    .line 8
    .line 9
    iget-object v2, p0, Lorg/mozilla/gecko/media/CodecProxy;->e:Lorg/mozilla/gecko/gfx/GeckoSurface;

    .line 10
    .line 11
    iget-boolean v3, p0, Lorg/mozilla/gecko/media/CodecProxy;->c:Z

    .line 12
    .line 13
    iget-object v4, p0, Lorg/mozilla/gecko/media/CodecProxy;->g:Ljava/lang/String;

    .line 14
    .line 15
    invoke-interface {p1, v1, v2, v3, v4}, Ly20;->J(Lmw;Lorg/mozilla/gecko/gfx/GeckoSurface;ILjava/lang/String;)Z

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    if-nez v1, :cond_0

    .line 20
    .line 21
    return v0

    .line 22
    :cond_0
    invoke-interface {p1}, Ly20;->start()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 23
    .line 24
    .line 25
    iput-object p1, p0, Lorg/mozilla/gecko/media/CodecProxy;->a:Ly20;

    .line 26
    .line 27
    const/4 p0, 0x1

    .line 28
    return p0

    .line 29
    :catch_0
    move-exception p0

    .line 30
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 31
    .line 32
    .line 33
    return v0
.end method

.method public final e()V
    .locals 7

    .line 1
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->k:Landroid/util/SparseArray;

    .line 2
    .line 3
    iget-object p0, p0, Lorg/mozilla/gecko/media/CodecProxy;->j:Landroid/util/SparseArray;

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    move v2, v1

    .line 7
    :goto_0
    invoke-virtual {p0}, Landroid/util/SparseArray;->size()I

    .line 8
    .line 9
    .line 10
    move-result v3

    .line 11
    const/4 v4, 0x0

    .line 12
    if-ge v2, v3, :cond_3

    .line 13
    .line 14
    invoke-virtual {p0, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object v3

    .line 18
    check-cast v3, Lorg/mozilla/gecko/media/SampleBuffer;

    .line 19
    .line 20
    iget-object v5, v3, Lorg/mozilla/gecko/media/SampleBuffer;->c:Lorg/mozilla/gecko/mozglue/SharedMemory;

    .line 21
    .line 22
    if-eqz v5, :cond_2

    .line 23
    .line 24
    iget-object v6, v5, Lorg/mozilla/gecko/mozglue/SharedMemory;->c:Landroid/os/ParcelFileDescriptor;

    .line 25
    .line 26
    if-eqz v6, :cond_1

    .line 27
    .line 28
    invoke-virtual {v5}, Lorg/mozilla/gecko/mozglue/SharedMemory;->a()V

    .line 29
    .line 30
    .line 31
    iget-object v6, v5, Lorg/mozilla/gecko/mozglue/SharedMemory;->c:Landroid/os/ParcelFileDescriptor;

    .line 32
    .line 33
    if-eqz v6, :cond_0

    .line 34
    .line 35
    :try_start_0
    invoke-virtual {v6}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 36
    .line 37
    .line 38
    goto :goto_1

    .line 39
    :catch_0
    move-exception v6

    .line 40
    invoke-virtual {v6}, Ljava/lang/Throwable;->printStackTrace()V

    .line 41
    .line 42
    .line 43
    :goto_1
    iput-object v4, v5, Lorg/mozilla/gecko/mozglue/SharedMemory;->c:Landroid/os/ParcelFileDescriptor;

    .line 44
    .line 45
    :cond_0
    iget-object v6, v5, Lorg/mozilla/gecko/mozglue/SharedMemory;->n:Landroid/os/MemoryFile;

    .line 46
    .line 47
    if-eqz v6, :cond_1

    .line 48
    .line 49
    invoke-virtual {v6}, Landroid/os/MemoryFile;->close()V

    .line 50
    .line 51
    .line 52
    iput-object v4, v5, Lorg/mozilla/gecko/mozglue/SharedMemory;->n:Landroid/os/MemoryFile;

    .line 53
    .line 54
    :cond_1
    iput-object v4, v3, Lorg/mozilla/gecko/media/SampleBuffer;->c:Lorg/mozilla/gecko/mozglue/SharedMemory;

    .line 55
    .line 56
    :cond_2
    add-int/lit8 v2, v2, 0x1

    .line 57
    .line 58
    goto :goto_0

    .line 59
    :cond_3
    invoke-virtual {p0}, Landroid/util/SparseArray;->clear()V

    .line 60
    .line 61
    .line 62
    :goto_2
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    .line 63
    .line 64
    .line 65
    move-result p0

    .line 66
    if-ge v1, p0, :cond_7

    .line 67
    .line 68
    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object p0

    .line 72
    check-cast p0, Lorg/mozilla/gecko/media/SampleBuffer;

    .line 73
    .line 74
    iget-object v2, p0, Lorg/mozilla/gecko/media/SampleBuffer;->c:Lorg/mozilla/gecko/mozglue/SharedMemory;

    .line 75
    .line 76
    if-eqz v2, :cond_6

    .line 77
    .line 78
    iget-object v3, v2, Lorg/mozilla/gecko/mozglue/SharedMemory;->c:Landroid/os/ParcelFileDescriptor;

    .line 79
    .line 80
    if-eqz v3, :cond_5

    .line 81
    .line 82
    invoke-virtual {v2}, Lorg/mozilla/gecko/mozglue/SharedMemory;->a()V

    .line 83
    .line 84
    .line 85
    iget-object v3, v2, Lorg/mozilla/gecko/mozglue/SharedMemory;->c:Landroid/os/ParcelFileDescriptor;

    .line 86
    .line 87
    if-eqz v3, :cond_4

    .line 88
    .line 89
    :try_start_1
    invoke-virtual {v3}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 90
    .line 91
    .line 92
    goto :goto_3

    .line 93
    :catch_1
    move-exception v3

    .line 94
    invoke-virtual {v3}, Ljava/lang/Throwable;->printStackTrace()V

    .line 95
    .line 96
    .line 97
    :goto_3
    iput-object v4, v2, Lorg/mozilla/gecko/mozglue/SharedMemory;->c:Landroid/os/ParcelFileDescriptor;

    .line 98
    .line 99
    :cond_4
    iget-object v3, v2, Lorg/mozilla/gecko/mozglue/SharedMemory;->n:Landroid/os/MemoryFile;

    .line 100
    .line 101
    if-eqz v3, :cond_5

    .line 102
    .line 103
    invoke-virtual {v3}, Landroid/os/MemoryFile;->close()V

    .line 104
    .line 105
    .line 106
    iput-object v4, v2, Lorg/mozilla/gecko/mozglue/SharedMemory;->n:Landroid/os/MemoryFile;

    .line 107
    .line 108
    :cond_5
    iput-object v4, p0, Lorg/mozilla/gecko/media/SampleBuffer;->c:Lorg/mozilla/gecko/mozglue/SharedMemory;

    .line 109
    .line 110
    :cond_6
    add-int/lit8 v1, v1, 0x1

    .line 111
    .line 112
    goto :goto_2

    .line 113
    :cond_7
    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 114
    .line 115
    .line 116
    return-void
.end method

.method public final f(Lorg/mozilla/gecko/media/Sample;)J
    .locals 2

    .line 1
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->a:Ly20;

    .line 2
    .line 3
    invoke-interface {v0, p1}, Ly20;->C(Lorg/mozilla/gecko/media/Sample;)V

    .line 4
    .line 5
    .line 6
    if-eqz p1, :cond_0

    .line 7
    .line 8
    invoke-virtual {p1}, Lorg/mozilla/gecko/media/Sample;->dispose()V

    .line 9
    .line 10
    .line 11
    const/4 v0, 0x0

    .line 12
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->i:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :catch_0
    move-exception p0

    .line 16
    goto :goto_1

    .line 17
    :cond_0
    :goto_0
    iget-wide p0, p0, Lorg/mozilla/gecko/media/CodecProxy;->b:J

    .line 18
    .line 19
    return-wide p0

    .line 20
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 21
    .line 22
    const-string v1, "fail to queue input:"

    .line 23
    .line 24
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    const-string v0, "GeckoRemoteCodecProxy"

    .line 35
    .line 36
    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 37
    .line 38
    .line 39
    const-wide/16 p0, -0x1

    .line 40
    .line 41
    return-wide p0
.end method

.method public declared-synchronized flush()Z
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->i:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3
    .line 4
    const/4 v1, 0x1

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    monitor-exit p0

    .line 8
    return v1

    .line 9
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->a:Ly20;

    .line 10
    .line 11
    const/4 v2, 0x0

    .line 12
    if-nez v0, :cond_1

    .line 13
    .line 14
    const-string v0, "GeckoRemoteCodecProxy"

    .line 15
    .line 16
    const-string v1, "cannot flush an ended codec"

    .line 17
    .line 18
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 19
    .line 20
    .line 21
    monitor-exit p0

    .line 22
    return v2

    .line 23
    :catchall_0
    move-exception v0

    .line 24
    goto :goto_0

    .line 25
    :cond_1
    :try_start_2
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/CodecProxy;->e()V

    .line 26
    .line 27
    .line 28
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->a:Ly20;

    .line 29
    .line 30
    invoke-interface {v0}, Ly20;->flush()V

    .line 31
    .line 32
    .line 33
    iput-boolean v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->i:Z
    :try_end_2
    .catch Landroid/os/DeadObjectException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 34
    .line 35
    monitor-exit p0

    .line 36
    return v1

    .line 37
    :catch_0
    move-exception v0

    .line 38
    :try_start_3
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 39
    .line 40
    .line 41
    monitor-exit p0

    .line 42
    return v2

    .line 43
    :catch_1
    monitor-exit p0

    .line 44
    return v2

    .line 45
    :goto_0
    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 46
    throw v0
.end method

.method public declared-synchronized input(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;Landroid/media/MediaCodec$CryptoInfo;)J
    .locals 11
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->a:Ly20;

    .line 3
    .line 4
    const-wide/16 v1, -0x1

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    const-string p1, "GeckoRemoteCodecProxy"

    .line 9
    .line 10
    const-string p2, "cannot send input to an ended codec"

    .line 11
    .line 12
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 13
    .line 14
    .line 15
    monitor-exit p0

    .line 16
    return-wide v1

    .line 17
    :catchall_0
    move-exception v0

    .line 18
    move-object p1, v0

    .line 19
    goto :goto_4

    .line 20
    :cond_0
    :try_start_1
    iget v3, p2, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 21
    .line 22
    const/4 v4, 0x4

    .line 23
    if-ne v3, v4, :cond_1

    .line 24
    .line 25
    sget-object p1, Lorg/mozilla/gecko/media/Sample;->l:Lorg/mozilla/gecko/media/Sample;

    .line 26
    .line 27
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/CodecProxy;->f(Lorg/mozilla/gecko/media/Sample;)J

    .line 28
    .line 29
    .line 30
    move-result-wide p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 31
    monitor-exit p0

    .line 32
    return-wide p1

    .line 33
    :cond_1
    :try_start_2
    iget v3, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 34
    .line 35
    invoke-interface {v0, v3}, Ly20;->F(I)Lorg/mozilla/gecko/media/Sample;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    iget v3, v0, Lorg/mozilla/gecko/media/Sample;->c:I

    .line 40
    .line 41
    iget v4, p2, Landroid/media/MediaCodec$BufferInfo;->offset:I

    .line 42
    .line 43
    iget v5, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 44
    .line 45
    invoke-virtual {p0, v3, v4, v5, p1}, Lorg/mozilla/gecko/media/CodecProxy;->c(IIILjava/nio/ByteBuffer;)V

    .line 46
    .line 47
    .line 48
    iget-wide v3, v0, Lorg/mozilla/gecko/media/Sample;->session:J

    .line 49
    .line 50
    iput-wide v3, p0, Lorg/mozilla/gecko/media/CodecProxy;->b:J

    .line 51
    .line 52
    iget-object v5, v0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 53
    .line 54
    iget v7, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 55
    .line 56
    iget-wide v8, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 57
    .line 58
    iget v10, p2, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 59
    .line 60
    const/4 v6, 0x0

    .line 61
    invoke-virtual/range {v5 .. v10}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    .line 62
    .line 63
    .line 64
    invoke-virtual {v0, p3}, Lorg/mozilla/gecko/media/Sample;->e(Landroid/media/MediaCodec$CryptoInfo;)V

    .line 65
    .line 66
    .line 67
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/media/CodecProxy;->f(Lorg/mozilla/gecko/media/Sample;)J

    .line 68
    .line 69
    .line 70
    move-result-wide p1
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 71
    monitor-exit p0

    .line 72
    return-wide p1

    .line 73
    :catch_0
    move-exception v0

    .line 74
    move-object p1, v0

    .line 75
    goto :goto_1

    .line 76
    :catch_1
    move-exception v0

    .line 77
    :goto_0
    move-object p1, v0

    .line 78
    goto :goto_2

    .line 79
    :catch_2
    move-exception v0

    .line 80
    goto :goto_0

    .line 81
    :goto_1
    :try_start_3
    const-string p2, "GeckoRemoteCodecProxy"

    .line 82
    .line 83
    const-string p3, "fail to copy input data."

    .line 84
    .line 85
    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 86
    .line 87
    .line 88
    const/4 p1, 0x0

    .line 89
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/CodecProxy;->f(Lorg/mozilla/gecko/media/Sample;)J

    .line 90
    .line 91
    .line 92
    goto :goto_3

    .line 93
    :goto_2
    const-string p2, "GeckoRemoteCodecProxy"

    .line 94
    .line 95
    const-string p3, "fail to dequeue input buffer"

    .line 96
    .line 97
    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 98
    .line 99
    .line 100
    :goto_3
    monitor-exit p0

    .line 101
    return-wide v1

    .line 102
    :goto_4
    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 103
    throw p1
.end method

.method public declared-synchronized isAdaptivePlaybackSupported()Z
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->a:Ly20;

    .line 3
    .line 4
    const/4 v1, 0x0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    const-string v0, "GeckoRemoteCodecProxy"

    .line 8
    .line 9
    const-string v2, "cannot check isAdaptivePlaybackSupported with an ended codec"

    .line 10
    .line 11
    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 12
    .line 13
    .line 14
    monitor-exit p0

    .line 15
    return v1

    .line 16
    :catchall_0
    move-exception v0

    .line 17
    goto :goto_0

    .line 18
    :cond_0
    :try_start_1
    invoke-interface {v0}, Ly20;->o()Z

    .line 19
    .line 20
    .line 21
    move-result v0
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 22
    monitor-exit p0

    .line 23
    return v0

    .line 24
    :catch_0
    move-exception v0

    .line 25
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 26
    .line 27
    .line 28
    monitor-exit p0

    .line 29
    return v1

    .line 30
    :goto_0
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 31
    throw v0
.end method

.method public declared-synchronized isHardwareAccelerated()Z
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->a:Ly20;

    .line 3
    .line 4
    const/4 v1, 0x0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    const-string v0, "GeckoRemoteCodecProxy"

    .line 8
    .line 9
    const-string v2, "cannot check isHardwareAccelerated with an ended codec"

    .line 10
    .line 11
    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 12
    .line 13
    .line 14
    monitor-exit p0

    .line 15
    return v1

    .line 16
    :catchall_0
    move-exception v0

    .line 17
    goto :goto_0

    .line 18
    :cond_0
    :try_start_1
    invoke-interface {v0}, Ly20;->q()Z

    .line 19
    .line 20
    .line 21
    move-result v0
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 22
    monitor-exit p0

    .line 23
    return v0

    .line 24
    :catch_0
    move-exception v0

    .line 25
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 26
    .line 27
    .line 28
    monitor-exit p0

    .line 29
    return v1

    .line 30
    :goto_0
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 31
    throw v0
.end method

.method public declared-synchronized isTunneledPlaybackSupported()Z
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->a:Ly20;

    .line 3
    .line 4
    const/4 v1, 0x0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    const-string v0, "GeckoRemoteCodecProxy"

    .line 8
    .line 9
    const-string v2, "cannot check isTunneledPlaybackSupported with an ended codec"

    .line 10
    .line 11
    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 12
    .line 13
    .line 14
    monitor-exit p0

    .line 15
    return v1

    .line 16
    :catchall_0
    move-exception v0

    .line 17
    goto :goto_0

    .line 18
    :cond_0
    :try_start_1
    invoke-interface {v0}, Ly20;->g()Z

    .line 19
    .line 20
    .line 21
    move-result v0
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 22
    monitor-exit p0

    .line 23
    return v0

    .line 24
    :catch_0
    move-exception v0

    .line 25
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 26
    .line 27
    .line 28
    monitor-exit p0

    .line 29
    return v1

    .line 30
    :goto_0
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 31
    throw v0
.end method

.method public release()Z
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    const-string v0, "release codec when "

    .line 2
    .line 3
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->f:Lorg/mozilla/gecko/media/a;

    .line 4
    .line 5
    sget v2, Lorg/mozilla/gecko/media/a;->l:I

    .line 6
    .line 7
    monitor-enter v1

    .line 8
    const/4 v2, 0x1

    .line 9
    :try_start_0
    iput-boolean v2, v1, Lorg/mozilla/gecko/media/a;->j:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 10
    .line 11
    monitor-exit v1

    .line 12
    monitor-enter p0

    .line 13
    :try_start_1
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->a:Ly20;

    .line 14
    .line 15
    if-nez v1, :cond_0

    .line 16
    .line 17
    const-string v0, "GeckoRemoteCodecProxy"

    .line 18
    .line 19
    const-string v1, "codec already ended"

    .line 20
    .line 21
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    .line 23
    .line 24
    monitor-exit p0

    .line 25
    return v2

    .line 26
    :catchall_0
    move-exception v0

    .line 27
    goto :goto_2

    .line 28
    :cond_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->h:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 29
    .line 30
    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->isEmpty()Z

    .line 31
    .line 32
    .line 33
    move-result v1

    .line 34
    if-nez v1, :cond_2

    .line 35
    .line 36
    const-string v1, "GeckoRemoteCodecProxy"

    .line 37
    .line 38
    new-instance v3, Ljava/lang/StringBuilder;

    .line 39
    .line 40
    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->h:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 44
    .line 45
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->size()I

    .line 46
    .line 47
    .line 48
    move-result v0

    .line 49
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    const-string v0, " output buffers unhandled"

    .line 53
    .line 54
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    .line 56
    .line 57
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 62
    .line 63
    .line 64
    :try_start_2
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->h:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 65
    .line 66
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->iterator()Ljava/util/Iterator;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 71
    .line 72
    .line 73
    move-result v1

    .line 74
    if-eqz v1, :cond_1

    .line 75
    .line 76
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object v1

    .line 80
    check-cast v1, Lorg/mozilla/gecko/media/Sample;

    .line 81
    .line 82
    iget-object v3, p0, Lorg/mozilla/gecko/media/CodecProxy;->a:Ly20;

    .line 83
    .line 84
    invoke-interface {v3, v1, v2}, Ly20;->k(Lorg/mozilla/gecko/media/Sample;Z)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 85
    .line 86
    .line 87
    goto :goto_0

    .line 88
    :catch_0
    move-exception v0

    .line 89
    :try_start_3
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 90
    .line 91
    .line 92
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->h:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 93
    .line 94
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    .line 95
    .line 96
    .line 97
    :cond_2
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/CodecProxy;->e()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 98
    .line 99
    .line 100
    :try_start_4
    invoke-static {}, Lorg/mozilla/gecko/media/c;->a()Lorg/mozilla/gecko/media/c;

    .line 101
    .line 102
    .line 103
    move-result-object v0

    .line 104
    invoke-virtual {v0, p0}, Lorg/mozilla/gecko/media/c;->c(Lorg/mozilla/gecko/media/CodecProxy;)V
    :try_end_4
    .catch Landroid/os/DeadObjectException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 105
    .line 106
    .line 107
    :try_start_5
    monitor-exit p0

    .line 108
    return v2

    .line 109
    :catch_1
    move-exception v0

    .line 110
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 111
    .line 112
    .line 113
    monitor-exit p0

    .line 114
    goto :goto_1

    .line 115
    :catch_2
    monitor-exit p0

    .line 116
    :goto_1
    const/4 p0, 0x0

    .line 117
    return p0

    .line 118
    :goto_2
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 119
    throw v0

    .line 120
    :catchall_1
    move-exception p0

    .line 121
    :try_start_6
    monitor-exit v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 122
    throw p0
.end method

.method public declared-synchronized releaseOutput(Lorg/mozilla/gecko/media/Sample;Z)Z
    .locals 7
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    const-string v0, "remote fail to release output:"

    .line 2
    .line 3
    const-string v1, "ignore NPE when "

    .line 4
    .line 5
    const-string v2, "already released: "

    .line 6
    .line 7
    monitor-enter p0

    .line 8
    :try_start_0
    iget-object v3, p0, Lorg/mozilla/gecko/media/CodecProxy;->e:Lorg/mozilla/gecko/gfx/GeckoSurface;

    .line 9
    .line 10
    const/4 v4, 0x1

    .line 11
    if-eqz v3, :cond_1

    .line 12
    .line 13
    iget-object v3, p0, Lorg/mozilla/gecko/media/CodecProxy;->h:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 14
    .line 15
    invoke-virtual {v3, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->remove(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    move-result v3

    .line 19
    if-nez v3, :cond_1

    .line 20
    .line 21
    iget-object p2, p0, Lorg/mozilla/gecko/media/CodecProxy;->a:Ly20;

    .line 22
    .line 23
    if-eqz p2, :cond_0

    .line 24
    .line 25
    const-string p2, "GeckoRemoteCodecProxy"

    .line 26
    .line 27
    new-instance v0, Ljava/lang/StringBuilder;

    .line 28
    .line 29
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object p1

    .line 39
    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 40
    .line 41
    .line 42
    goto :goto_0

    .line 43
    :catchall_0
    move-exception p1

    .line 44
    goto :goto_3

    .line 45
    :cond_0
    :goto_0
    monitor-exit p0

    .line 46
    return v4

    .line 47
    :cond_1
    :try_start_1
    iget-object v2, p0, Lorg/mozilla/gecko/media/CodecProxy;->a:Ly20;

    .line 48
    .line 49
    if-nez v2, :cond_2

    .line 50
    .line 51
    const-string p2, "GeckoRemoteCodecProxy"

    .line 52
    .line 53
    const-string v0, "codec already ended"

    .line 54
    .line 55
    invoke-static {p2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    .line 57
    .line 58
    invoke-virtual {p1}, Lorg/mozilla/gecko/media/Sample;->dispose()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 59
    .line 60
    .line 61
    monitor-exit p0

    .line 62
    return v4

    .line 63
    :cond_2
    :try_start_2
    invoke-interface {v2, p1, p2}, Ly20;->k(Lorg/mozilla/gecko/media/Sample;Z)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 64
    .line 65
    .line 66
    goto :goto_2

    .line 67
    :catch_0
    move-exception v0

    .line 68
    :try_start_3
    const-string v2, "GeckoRemoteCodecProxy"

    .line 69
    .line 70
    new-instance v3, Ljava/lang/StringBuilder;

    .line 71
    .line 72
    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    if-eqz p2, :cond_3

    .line 76
    .line 77
    const-string p2, "render"

    .line 78
    .line 79
    goto :goto_1

    .line 80
    :cond_3
    const-string p2, "release"

    .line 81
    .line 82
    :goto_1
    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    .line 84
    .line 85
    const-string p2, " output: "

    .line 86
    .line 87
    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 88
    .line 89
    .line 90
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 91
    .line 92
    .line 93
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object p2

    .line 97
    invoke-static {v2, p2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 98
    .line 99
    .line 100
    goto :goto_2

    .line 101
    :catch_1
    move-exception p2

    .line 102
    const-string v1, "GeckoRemoteCodecProxy"

    .line 103
    .line 104
    new-instance v2, Ljava/lang/StringBuilder;

    .line 105
    .line 106
    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 107
    .line 108
    .line 109
    iget-object v0, p1, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 110
    .line 111
    iget-wide v5, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 112
    .line 113
    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 114
    .line 115
    .line 116
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 117
    .line 118
    .line 119
    move-result-object v0

    .line 120
    invoke-static {v1, v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 121
    .line 122
    .line 123
    :goto_2
    invoke-virtual {p1}, Lorg/mozilla/gecko/media/Sample;->dispose()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 124
    .line 125
    .line 126
    monitor-exit p0

    .line 127
    return v4

    .line 128
    :goto_3
    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 129
    throw p1
.end method

.method public declared-synchronized setBitrate(I)Z
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    const-string v0, "remote fail to set rates:"

    .line 2
    .line 3
    monitor-enter p0

    .line 4
    :try_start_0
    iget-boolean v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->c:Z

    .line 5
    .line 6
    if-nez v1, :cond_0

    .line 7
    .line 8
    const-string p1, "GeckoRemoteCodecProxy"

    .line 9
    .line 10
    const-string v0, "this api is encoder-only"

    .line 11
    .line 12
    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 13
    .line 14
    .line 15
    monitor-exit p0

    .line 16
    const/4 p0, 0x0

    .line 17
    return p0

    .line 18
    :catchall_0
    move-exception p1

    .line 19
    goto :goto_1

    .line 20
    :cond_0
    :try_start_1
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->a:Ly20;

    .line 21
    .line 22
    const/4 v2, 0x1

    .line 23
    if-nez v1, :cond_1

    .line 24
    .line 25
    const-string p1, "GeckoRemoteCodecProxy"

    .line 26
    .line 27
    const-string v0, "codec already ended"

    .line 28
    .line 29
    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 30
    .line 31
    .line 32
    monitor-exit p0

    .line 33
    return v2

    .line 34
    :cond_1
    :try_start_2
    invoke-interface {v1, p1}, Ly20;->x(I)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 35
    .line 36
    .line 37
    goto :goto_0

    .line 38
    :catch_0
    move-exception v1

    .line 39
    :try_start_3
    const-string v3, "GeckoRemoteCodecProxy"

    .line 40
    .line 41
    new-instance v4, Ljava/lang/StringBuilder;

    .line 42
    .line 43
    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object p1

    .line 53
    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    .line 55
    .line 56
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 57
    .line 58
    .line 59
    :goto_0
    monitor-exit p0

    .line 60
    return v2

    .line 61
    :goto_1
    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 62
    throw p1
.end method
