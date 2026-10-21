.class public final Lox;
.super Lay;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final D(Llw;)I
    .locals 3

    .line 1
    iget-object v0, p1, Llw;->o:Ljava/lang/String;

    .line 2
    .line 3
    invoke-static {v0}, Lnf0;->h(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const/4 v2, 0x0

    .line 8
    if-nez v1, :cond_0

    .line 9
    .line 10
    invoke-static {v2, v2, v2, v2}, Lxc;->a(IIII)I

    .line 11
    .line 12
    .line 13
    move-result p0

    .line 14
    return p0

    .line 15
    :cond_0
    :try_start_0
    invoke-static {v0, v2, v2}, Llc0;->e(Ljava/lang/String;ZZ)Ljava/util/List;

    .line 16
    .line 17
    .line 18
    move-result-object p0
    :try_end_0
    .catch Ljc0; {:try_start_0 .. :try_end_0} :catch_0

    .line 19
    goto :goto_0

    .line 20
    :catch_0
    move-exception v0

    .line 21
    iget-object p0, p0, Lay;->C:Ljava/lang/String;

    .line 22
    .line 23
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 28
    .line 29
    .line 30
    const/4 p0, 0x0

    .line 31
    :goto_0
    if-eqz p0, :cond_5

    .line 32
    .line 33
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    .line 34
    .line 35
    .line 36
    move-result v0

    .line 37
    if-eqz v0, :cond_1

    .line 38
    .line 39
    goto :goto_3

    .line 40
    :cond_1
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    check-cast p0, Ldc0;

    .line 45
    .line 46
    iget v0, p1, Llw;->K:I

    .line 47
    .line 48
    const/4 v1, -0x1

    .line 49
    if-eq v0, v1, :cond_2

    .line 50
    .line 51
    invoke-virtual {p0, v0}, Ldc0;->d(I)Z

    .line 52
    .line 53
    .line 54
    move-result v0

    .line 55
    if-eqz v0, :cond_3

    .line 56
    .line 57
    :cond_2
    iget p1, p1, Llw;->I:I

    .line 58
    .line 59
    if-eq p1, v1, :cond_4

    .line 60
    .line 61
    invoke-virtual {p0, p1}, Ldc0;->c(I)Z

    .line 62
    .line 63
    .line 64
    move-result p0

    .line 65
    if-eqz p0, :cond_3

    .line 66
    .line 67
    goto :goto_1

    .line 68
    :cond_3
    const/4 p0, 0x3

    .line 69
    goto :goto_2

    .line 70
    :cond_4
    :goto_1
    const/4 p0, 0x4

    .line 71
    :goto_2
    or-int/lit16 p0, p0, 0x88

    .line 72
    .line 73
    return p0

    .line 74
    :cond_5
    :goto_3
    const/4 p0, 0x1

    .line 75
    invoke-static {p0, v2, v2, v2}, Lxc;->a(IIII)I

    .line 76
    .line 77
    .line 78
    move-result p0

    .line 79
    return p0
.end method

.method public final H()V
    .locals 0

    .line 1
    iget-object p0, p0, Lay;->E:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final I()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Lay;->F:Ljava/nio/ByteBuffer;

    .line 3
    .line 4
    return-void
.end method

.method public final L(Lgm;)V
    .locals 0

    .line 1
    const/4 p1, 0x1

    .line 2
    iput-boolean p1, p0, Lay;->J:Z

    .line 3
    .line 4
    iget-object p0, p0, Lay;->E:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 5
    .line 6
    sget-object p1, Lorg/mozilla/gecko/media/GeckoHLSSample;->b:Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 7
    .line 8
    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final M(Lgm;)V
    .locals 0

    .line 1
    iget-object p1, p0, Lay;->B:Lm5;

    .line 2
    .line 3
    iget-object p1, p1, Lm5;->k:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast p1, Llw;

    .line 6
    .line 7
    invoke-virtual {p0, p1}, Lay;->S(Llw;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public final N(Lgm;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final O(Lgm;)V
    .locals 9

    .line 1
    iget-object v0, p1, Lgm;->m:Ljava/nio/ByteBuffer;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/nio/Buffer;->limit()I

    .line 4
    .line 5
    .line 6
    move-result v3

    .line 7
    new-array v0, v3, [B

    .line 8
    .line 9
    iget-object v1, p1, Lgm;->m:Ljava/nio/ByteBuffer;

    .line 10
    .line 11
    const/4 v2, 0x0

    .line 12
    invoke-virtual {v1, v0, v2, v3}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 13
    .line 14
    .line 15
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    iget-object v1, p1, Lgm;->m:Ljava/nio/ByteBuffer;

    .line 20
    .line 21
    iput-object v1, p0, Lay;->F:Ljava/nio/ByteBuffer;

    .line 22
    .line 23
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 24
    .line 25
    .line 26
    const/high16 v1, 0x40000000    # 2.0f

    .line 27
    .line 28
    invoke-virtual {p1, v1}, Lwd;->c(I)Z

    .line 29
    .line 30
    .line 31
    move-result v1

    .line 32
    if-eqz v1, :cond_0

    .line 33
    .line 34
    iget-object v1, p1, Lgm;->l:Ldk;

    .line 35
    .line 36
    iget-object v1, v1, Ldk;->i:Landroid/media/MediaCodec$CryptoInfo;

    .line 37
    .line 38
    :goto_0
    move-object v7, v1

    .line 39
    goto :goto_1

    .line 40
    :cond_0
    const/4 v1, 0x0

    .line 41
    goto :goto_0

    .line 42
    :goto_1
    new-instance v1, Landroid/media/MediaCodec$BufferInfo;

    .line 43
    .line 44
    invoke-direct {v1}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 45
    .line 46
    .line 47
    const/4 v8, 0x1

    .line 48
    invoke-virtual {p1, v8}, Lwd;->c(I)Z

    .line 49
    .line 50
    .line 51
    move-result v4

    .line 52
    const/4 v5, 0x4

    .line 53
    invoke-virtual {p1, v5}, Lwd;->c(I)Z

    .line 54
    .line 55
    .line 56
    move-result v6

    .line 57
    if-eqz v6, :cond_1

    .line 58
    .line 59
    move v2, v5

    .line 60
    :cond_1
    or-int v6, v4, v2

    .line 61
    .line 62
    const/4 v2, 0x0

    .line 63
    iget-wide v4, p1, Lgm;->n:J

    .line 64
    .line 65
    invoke-virtual/range {v1 .. v6}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    .line 66
    .line 67
    .line 68
    iget-object p1, p0, Lay;->G:Ljava/util/ArrayList;

    .line 69
    .line 70
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 71
    .line 72
    .line 73
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 74
    .line 75
    .line 76
    move-result p1

    .line 77
    sub-int/2addr p1, v8

    .line 78
    new-instance v2, Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 79
    .line 80
    invoke-direct {v2, v0, v1, v7, p1}, Lorg/mozilla/gecko/media/GeckoHLSSample;-><init>(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;Landroid/media/MediaCodec$CryptoInfo;I)V

    .line 81
    .line 82
    .line 83
    iget-object p0, p0, Lay;->E:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 84
    .line 85
    invoke-virtual {p0, v2}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    .line 86
    .line 87
    .line 88
    return-void
.end method

.method public final R(Llw;)V
    .locals 3

    .line 1
    iget-object p0, p0, Lay;->D:Lvx;

    .line 2
    .line 3
    iget-object v0, p0, Lvx;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 4
    .line 5
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->l(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lwx;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    const/4 v2, 0x0

    .line 10
    if-eqz v1, :cond_0

    .line 11
    .line 12
    const/4 v1, 0x1

    .line 13
    goto :goto_0

    .line 14
    :cond_0
    move v1, v2

    .line 15
    :goto_0
    invoke-static {v1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->s(Z)V

    .line 16
    .line 17
    .line 18
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->l(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lwx;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    if-eqz v1, :cond_1

    .line 23
    .line 24
    new-instance v1, Lux;

    .line 25
    .line 26
    invoke-direct {v1, p0, p1, v2}, Lux;-><init>(Lvx;Llw;I)V

    .line 27
    .line 28
    .line 29
    invoke-static {v0, v1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->r(Lorg/mozilla/gecko/media/GeckoHlsPlayer;Ljava/lang/Runnable;)V

    .line 30
    .line 31
    .line 32
    :cond_1
    return-void
.end method

.method public final U()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Lay;->F:Ljava/nio/ByteBuffer;

    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, Lay;->H:Z

    .line 6
    .line 7
    return-void
.end method

.method public final getName()Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "GeckoHlsAudioRenderer"

    .line 2
    .line 3
    return-object p0
.end method
