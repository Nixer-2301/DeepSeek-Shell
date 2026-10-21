.class public final Lfh;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Z

.field public b:I

.field public final c:Ljava/util/LinkedList;

.field public d:Z

.field public final synthetic e:Lgh;


# direct methods
.method public constructor <init>(Lgh;Z)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lfh;->e:Lgh;

    .line 5
    .line 6
    new-instance p1, Ljava/util/LinkedList;

    .line 7
    .line 8
    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    .line 9
    .line 10
    .line 11
    iput-object p1, p0, Lfh;->c:Ljava/util/LinkedList;

    .line 12
    .line 13
    iput-boolean p2, p0, Lfh;->a:Z

    .line 14
    .line 15
    return-void
.end method

.method public static a(Lfh;Lorg/mozilla/gecko/media/Sample;Z)V
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lfh;->c:Ljava/util/LinkedList;

    .line 3
    .line 4
    invoke-virtual {v0}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    check-cast v0, Leh;

    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    iget-object v1, p0, Lfh;->e:Lgh;

    .line 13
    .line 14
    iget-object v1, v1, Lgh;->k:Lj7;

    .line 15
    .line 16
    iget v2, v0, Leh;->b:I

    .line 17
    .line 18
    iget-object v1, v1, Lj7;->b:Landroid/media/MediaCodec;

    .line 19
    .line 20
    invoke-virtual {v1, v2, p2}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 21
    .line 22
    .line 23
    iget-object p2, p0, Lfh;->e:Lgh;

    .line 24
    .line 25
    iget-object p2, p2, Lgh;->o:Lv13;

    .line 26
    .line 27
    iget-object v0, v0, Leh;->a:Lorg/mozilla/gecko/media/Sample;

    .line 28
    .line 29
    iget-object p2, p2, Lv13;->b:Ljava/lang/Object;

    .line 30
    .line 31
    check-cast p2, Lmq0;

    .line 32
    .line 33
    invoke-static {p2, v0}, Lmq0;->c(Lmq0;Lorg/mozilla/gecko/media/Sample;)V

    .line 34
    .line 35
    .line 36
    goto :goto_0

    .line 37
    :catchall_0
    move-exception p1

    .line 38
    goto :goto_1

    .line 39
    :cond_0
    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/gecko/media/Sample;->dispose()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 40
    .line 41
    .line 42
    monitor-exit p0

    .line 43
    return-void

    .line 44
    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 45
    throw p1
.end method

.method public static b(Lfh;)V
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lfh;->d:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3
    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    monitor-exit p0

    .line 7
    return-void

    .line 8
    :cond_0
    const/4 v0, 0x1

    .line 9
    :try_start_1
    iput-boolean v0, p0, Lfh;->d:Z

    .line 10
    .line 11
    invoke-virtual {p0}, Lfh;->d()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 12
    .line 13
    .line 14
    monitor-exit p0

    .line 15
    return-void

    .line 16
    :catchall_0
    move-exception v0

    .line 17
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 18
    throw v0
.end method


# virtual methods
.method public final c(ILandroid/media/MediaCodec$BufferInfo;)Lorg/mozilla/gecko/media/Sample;
    .locals 8

    .line 1
    iget-object v0, p0, Lfh;->e:Lgh;

    .line 2
    .line 3
    iget-boolean v1, p0, Lfh;->a:Z

    .line 4
    .line 5
    if-nez v1, :cond_0

    .line 6
    .line 7
    iget v2, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 8
    .line 9
    iget v3, p0, Lfh;->b:I

    .line 10
    .line 11
    if-le v2, v3, :cond_0

    .line 12
    .line 13
    iput v2, p0, Lfh;->b:I

    .line 14
    .line 15
    iget-object p0, v0, Lgh;->o:Lv13;

    .line 16
    .line 17
    iget-object p0, p0, Lv13;->b:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast p0, Lmq0;

    .line 20
    .line 21
    invoke-static {p0, v2}, Lmq0;->d(Lmq0;I)V

    .line 22
    .line 23
    .line 24
    :cond_0
    iget-object p0, v0, Lgh;->o:Lv13;

    .line 25
    .line 26
    iget-object p0, p0, Lv13;->b:Ljava/lang/Object;

    .line 27
    .line 28
    check-cast p0, Lmq0;

    .line 29
    .line 30
    iget v2, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 31
    .line 32
    invoke-static {p0, v2}, Lmq0;->b(Lmq0;I)Lorg/mozilla/gecko/media/Sample;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    iget-object v2, p0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 37
    .line 38
    iget v4, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 39
    .line 40
    iget-wide v5, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 41
    .line 42
    iget v7, p2, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 43
    .line 44
    const/4 v3, 0x0

    .line 45
    invoke-virtual/range {v2 .. v7}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    .line 46
    .line 47
    .line 48
    if-eqz v1, :cond_1

    .line 49
    .line 50
    goto :goto_0

    .line 51
    :cond_1
    iget-object v1, v0, Lgh;->k:Lj7;

    .line 52
    .line 53
    iget-object v1, v1, Lj7;->b:Landroid/media/MediaCodec;

    .line 54
    .line 55
    invoke-virtual {v1, p1}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    .line 56
    .line 57
    .line 58
    move-result-object p1

    .line 59
    iget v1, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 60
    .line 61
    if-lez v1, :cond_2

    .line 62
    .line 63
    :try_start_0
    iget-object v0, v0, Lgh;->o:Lv13;

    .line 64
    .line 65
    iget v1, p0, Lorg/mozilla/gecko/media/Sample;->c:I

    .line 66
    .line 67
    iget-object v0, v0, Lv13;->b:Ljava/lang/Object;

    .line 68
    .line 69
    check-cast v0, Lmq0;

    .line 70
    .line 71
    invoke-static {v0, v1}, Lmq0;->a(Lmq0;I)Lorg/mozilla/gecko/media/SampleBuffer;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    iget v1, p2, Landroid/media/MediaCodec$BufferInfo;->offset:I

    .line 76
    .line 77
    iget p2, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 78
    .line 79
    invoke-virtual {v0, p1, v1, p2}, Lorg/mozilla/gecko/media/SampleBuffer;->c(Ljava/nio/ByteBuffer;II)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 80
    .line 81
    .line 82
    return-object p0

    .line 83
    :catch_0
    move-exception v0

    .line 84
    move-object p1, v0

    .line 85
    new-instance p2, Ljava/lang/StringBuilder;

    .line 86
    .line 87
    const-string v0, "Fail to read output buffer:"

    .line 88
    .line 89
    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 90
    .line 91
    .line 92
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object p1

    .line 96
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    .line 98
    .line 99
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object p1

    .line 103
    const-string p2, "GeckoRemoteCodec"

    .line 104
    .line 105
    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    .line 107
    .line 108
    :cond_2
    :goto_0
    return-object p0
.end method

.method public final declared-synchronized d()V
    .locals 5

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lfh;->c:Ljava/util/LinkedList;

    .line 3
    .line 4
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    if-eqz v1, :cond_0

    .line 13
    .line 14
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    check-cast v1, Leh;

    .line 19
    .line 20
    iget-object v2, p0, Lfh;->e:Lgh;

    .line 21
    .line 22
    iget-object v2, v2, Lgh;->k:Lj7;

    .line 23
    .line 24
    iget v3, v1, Leh;->b:I

    .line 25
    .line 26
    iget-object v2, v2, Lj7;->b:Landroid/media/MediaCodec;

    .line 27
    .line 28
    const/4 v4, 0x0

    .line 29
    invoke-virtual {v2, v3, v4}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 30
    .line 31
    .line 32
    iget-object v2, p0, Lfh;->e:Lgh;

    .line 33
    .line 34
    iget-object v2, v2, Lgh;->o:Lv13;

    .line 35
    .line 36
    iget-object v1, v1, Leh;->a:Lorg/mozilla/gecko/media/Sample;

    .line 37
    .line 38
    iget-object v2, v2, Lv13;->b:Ljava/lang/Object;

    .line 39
    .line 40
    check-cast v2, Lmq0;

    .line 41
    .line 42
    invoke-static {v2, v1}, Lmq0;->c(Lmq0;Lorg/mozilla/gecko/media/Sample;)V

    .line 43
    .line 44
    .line 45
    goto :goto_0

    .line 46
    :catchall_0
    move-exception v0

    .line 47
    goto :goto_1

    .line 48
    :cond_0
    iget-object v0, p0, Lfh;->c:Ljava/util/LinkedList;

    .line 49
    .line 50
    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 51
    .line 52
    .line 53
    monitor-exit p0

    .line 54
    return-void

    .line 55
    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 56
    throw v0
.end method
