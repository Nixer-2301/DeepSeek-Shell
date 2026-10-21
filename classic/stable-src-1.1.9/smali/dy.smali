.class public final Ldy;
.super Lay;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public N:Z

.field public O:I

.field public P:Li1;

.field public Q:Ljava/util/concurrent/ConcurrentLinkedQueue;

.field public R:[B


# direct methods
.method public static X([Lorg/mozilla/gecko/media/GeckoHLSSample;I)V
    .locals 9

    .line 1
    const/4 v0, 0x0

    .line 2
    :goto_0
    if-ge v0, p1, :cond_2

    .line 3
    .line 4
    const/4 v1, -0x2

    .line 5
    :goto_1
    const/16 v2, 0xe

    .line 6
    .line 7
    if-ge v1, v2, :cond_1

    .line 8
    .line 9
    add-int v2, v0, v1

    .line 10
    .line 11
    if-ltz v2, :cond_0

    .line 12
    .line 13
    if-ge v2, p1, :cond_0

    .line 14
    .line 15
    aget-object v2, p0, v2

    .line 16
    .line 17
    iget-object v2, v2, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 18
    .line 19
    iget-wide v2, v2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 20
    .line 21
    aget-object v4, p0, v0

    .line 22
    .line 23
    iget-object v5, v4, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 24
    .line 25
    iget-wide v5, v5, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 26
    .line 27
    cmp-long v7, v2, v5

    .line 28
    .line 29
    if-lez v7, :cond_0

    .line 30
    .line 31
    iget-wide v7, v4, Lorg/mozilla/gecko/media/GeckoHLSSample;->duration:J

    .line 32
    .line 33
    sub-long/2addr v2, v5

    .line 34
    invoke-static {v7, v8, v2, v3}, Ljava/lang/Math;->min(JJ)J

    .line 35
    .line 36
    .line 37
    move-result-wide v2

    .line 38
    iput-wide v2, v4, Lorg/mozilla/gecko/media/GeckoHLSSample;->duration:J

    .line 39
    .line 40
    :cond_0
    add-int/lit8 v1, v1, 0x1

    .line 41
    .line 42
    goto :goto_1

    .line 43
    :cond_1
    add-int/lit8 v0, v0, 0x1

    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_2
    return-void
.end method


# virtual methods
.method public final D(Llw;)I
    .locals 3

    .line 1
    iget-object v0, p1, Llw;->o:Ljava/lang/String;

    .line 2
    .line 3
    invoke-static {v0}, Lnf0;->l(Ljava/lang/String;)Z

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
    if-eqz p0, :cond_4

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
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    new-instance v1, Lcy;

    .line 49
    .line 50
    invoke-direct {v1, v0, p1}, Lcy;-><init>(Landroid/content/Context;Llw;)V

    .line 51
    .line 52
    .line 53
    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    invoke-interface {p0}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    invoke-virtual {p0}, Ljava/util/Optional;->isPresent()Z

    .line 62
    .line 63
    .line 64
    move-result p1

    .line 65
    if-eqz p1, :cond_2

    .line 66
    .line 67
    const/4 p1, 0x4

    .line 68
    goto :goto_1

    .line 69
    :cond_2
    const/4 p1, 0x3

    .line 70
    :goto_1
    invoke-virtual {p0}, Ljava/util/Optional;->isPresent()Z

    .line 71
    .line 72
    .line 73
    move-result v0

    .line 74
    if-eqz v0, :cond_3

    .line 75
    .line 76
    invoke-virtual {p0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object p0

    .line 80
    check-cast p0, Ldc0;

    .line 81
    .line 82
    iget-boolean p0, p0, Ldc0;->e:Z

    .line 83
    .line 84
    if-eqz p0, :cond_3

    .line 85
    .line 86
    const/16 p0, 0x10

    .line 87
    .line 88
    goto :goto_2

    .line 89
    :cond_3
    const/16 p0, 0x8

    .line 90
    .line 91
    :goto_2
    or-int/2addr p0, p1

    .line 92
    or-int/lit16 p0, p0, 0x80

    .line 93
    .line 94
    return p0

    .line 95
    :cond_4
    :goto_3
    const/4 p0, 0x1

    .line 96
    invoke-static {p0, v2, v2, v2}, Lxc;->a(IIII)I

    .line 97
    .line 98
    .line 99
    move-result p0

    .line 100
    return p0
.end method

.method public final E()I
    .locals 0

    .line 1
    const/16 p0, 0x8

    .line 2
    .line 3
    return p0
.end method

.method public final G(Llw;Llw;)Z
    .locals 3

    .line 1
    iget-object v0, p1, Llw;->o:Ljava/lang/String;

    .line 2
    .line 3
    iget-object v1, p2, Llw;->o:Ljava/lang/String;

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    const/4 v1, 0x0

    .line 10
    if-eqz v0, :cond_2

    .line 11
    .line 12
    iget p1, p1, Llw;->B:I

    .line 13
    .line 14
    const/4 v0, -0x1

    .line 15
    if-ne p1, v0, :cond_0

    .line 16
    .line 17
    move p1, v1

    .line 18
    :cond_0
    iget v2, p2, Llw;->B:I

    .line 19
    .line 20
    if-ne v2, v0, :cond_1

    .line 21
    .line 22
    move v2, v1

    .line 23
    :cond_1
    if-ne p1, v2, :cond_2

    .line 24
    .line 25
    iget p1, p2, Llw;->v:I

    .line 26
    .line 27
    iget-object p0, p0, Ldy;->P:Li1;

    .line 28
    .line 29
    iget v0, p0, Li1;->a:I

    .line 30
    .line 31
    if-gt p1, v0, :cond_2

    .line 32
    .line 33
    iget p1, p2, Llw;->w:I

    .line 34
    .line 35
    iget v0, p0, Li1;->b:I

    .line 36
    .line 37
    if-gt p1, v0, :cond_2

    .line 38
    .line 39
    iget p1, p2, Llw;->p:I

    .line 40
    .line 41
    iget p0, p0, Li1;->c:I

    .line 42
    .line 43
    if-gt p1, p0, :cond_2

    .line 44
    .line 45
    const/4 p0, 0x1

    .line 46
    return p0

    .line 47
    :cond_2
    return v1
.end method

.method public final H()V
    .locals 1

    .line 1
    iget-object v0, p0, Lay;->E:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Ldy;->Q:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 7
    .line 8
    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final I()V
    .locals 14

    .line 1
    iget-object v1, p0, Lay;->G:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    add-int/lit8 v0, v0, -0x1

    .line 11
    .line 12
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    check-cast v0, Llw;

    .line 17
    .line 18
    iget v2, v0, Llw;->v:I

    .line 19
    .line 20
    iget v3, v0, Llw;->w:I

    .line 21
    .line 22
    iget v4, v0, Llw;->p:I

    .line 23
    .line 24
    const/4 v5, -0x1

    .line 25
    if-eq v4, v5, :cond_0

    .line 26
    .line 27
    goto :goto_2

    .line 28
    :cond_0
    if-eq v2, v5, :cond_4

    .line 29
    .line 30
    if-ne v3, v5, :cond_1

    .line 31
    .line 32
    goto :goto_1

    .line 33
    :cond_1
    iget-object v0, v0, Llw;->o:Ljava/lang/String;

    .line 34
    .line 35
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 36
    .line 37
    .line 38
    const-string v4, "video/hevc"

    .line 39
    .line 40
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 41
    .line 42
    .line 43
    move-result v4

    .line 44
    const/4 v6, 0x2

    .line 45
    if-nez v4, :cond_3

    .line 46
    .line 47
    const-string v4, "video/avc"

    .line 48
    .line 49
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 50
    .line 51
    .line 52
    move-result v0

    .line 53
    if-nez v0, :cond_2

    .line 54
    .line 55
    goto :goto_1

    .line 56
    :cond_2
    add-int/lit8 v0, v2, 0xf

    .line 57
    .line 58
    div-int/lit8 v0, v0, 0x10

    .line 59
    .line 60
    add-int/lit8 v4, v3, 0xf

    .line 61
    .line 62
    div-int/lit8 v4, v4, 0x10

    .line 63
    .line 64
    mul-int/2addr v4, v0

    .line 65
    mul-int/lit16 v4, v4, 0x100

    .line 66
    .line 67
    move v0, v6

    .line 68
    goto :goto_0

    .line 69
    :cond_3
    mul-int v4, v2, v3

    .line 70
    .line 71
    const/4 v0, 0x4

    .line 72
    :goto_0
    mul-int/lit8 v4, v4, 0x3

    .line 73
    .line 74
    mul-int/2addr v0, v6

    .line 75
    div-int/2addr v4, v0

    .line 76
    goto :goto_2

    .line 77
    :cond_4
    :goto_1
    move v4, v5

    .line 78
    :goto_2
    new-instance v0, Li1;

    .line 79
    .line 80
    invoke-direct {v0, v2, v3, v4}, Li1;-><init>(III)V

    .line 81
    .line 82
    .line 83
    iput-object v0, p0, Ldy;->P:Li1;

    .line 84
    .line 85
    :try_start_0
    new-array v0, v4, [B

    .line 86
    .line 87
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 88
    .line 89
    .line 90
    move-result-object v0

    .line 91
    iput-object v0, p0, Lay;->F:Ljava/nio/ByteBuffer;
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    .line 92
    .line 93
    return-void

    .line 94
    :catch_0
    move-exception v0

    .line 95
    iget-object v2, p0, Lay;->C:Ljava/lang/String;

    .line 96
    .line 97
    new-instance v3, Ljava/lang/StringBuilder;

    .line 98
    .line 99
    const-string v4, "cannot allocate input buffer of size "

    .line 100
    .line 101
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 102
    .line 103
    .line 104
    iget-object v4, p0, Ldy;->P:Li1;

    .line 105
    .line 106
    iget v4, v4, Li1;->c:I

    .line 107
    .line 108
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 109
    .line 110
    .line 111
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 112
    .line 113
    .line 114
    move-result-object v3

    .line 115
    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 116
    .line 117
    .line 118
    new-instance v6, Ljava/lang/Exception;

    .line 119
    .line 120
    invoke-direct {v6, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 121
    .line 122
    .line 123
    iget v9, p0, Lxc;->m:I

    .line 124
    .line 125
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 126
    .line 127
    .line 128
    move-result v0

    .line 129
    if-eqz v0, :cond_5

    .line 130
    .line 131
    const/4 p0, 0x0

    .line 132
    :goto_3
    move-object v10, p0

    .line 133
    goto :goto_4

    .line 134
    :cond_5
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 135
    .line 136
    .line 137
    move-result v0

    .line 138
    add-int/lit8 v0, v0, -0x1

    .line 139
    .line 140
    invoke-virtual {p0, v0}, Lay;->J(I)Llw;

    .line 141
    .line 142
    .line 143
    move-result-object p0

    .line 144
    goto :goto_3

    .line 145
    :goto_4
    new-instance v4, Lzt;

    .line 146
    .line 147
    const/4 v5, 0x1

    .line 148
    const/4 v11, 0x4

    .line 149
    const/16 v7, 0xfa1

    .line 150
    .line 151
    const-string v8, "GeckoHlsVideoRenderer"

    .line 152
    .line 153
    const/4 v12, 0x0

    .line 154
    const/4 v13, 0x0

    .line 155
    invoke-direct/range {v4 .. v13}, Lzt;-><init>(ILjava/lang/Throwable;ILjava/lang/String;ILlw;ILmd0;Z)V

    .line 156
    .line 157
    .line 158
    throw v4
.end method

.method public final L(Lgm;)V
    .locals 2

    .line 1
    iget v0, p0, Ldy;->O:I

    .line 2
    .line 3
    const/4 v1, 0x3

    .line 4
    if-ne v0, v1, :cond_0

    .line 5
    .line 6
    invoke-virtual {p1}, Lgm;->d()V

    .line 7
    .line 8
    .line 9
    const/4 p1, 0x2

    .line 10
    iput p1, p0, Ldy;->O:I

    .line 11
    .line 12
    :cond_0
    const/4 p1, 0x1

    .line 13
    iput-boolean p1, p0, Lay;->J:Z

    .line 14
    .line 15
    sget-object p1, Lorg/mozilla/gecko/media/GeckoHLSSample;->b:Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 16
    .line 17
    invoke-virtual {p0, p1}, Ldy;->W(Lorg/mozilla/gecko/media/GeckoHLSSample;)V

    .line 18
    .line 19
    .line 20
    return-void
.end method

.method public final M(Lgm;)V
    .locals 2

    .line 1
    iget v0, p0, Ldy;->O:I

    .line 2
    .line 3
    const/4 v1, 0x3

    .line 4
    if-ne v0, v1, :cond_0

    .line 5
    .line 6
    invoke-virtual {p1}, Lgm;->d()V

    .line 7
    .line 8
    .line 9
    const/4 p1, 0x2

    .line 10
    iput p1, p0, Ldy;->O:I

    .line 11
    .line 12
    :cond_0
    iget-object p1, p0, Lay;->B:Lm5;

    .line 13
    .line 14
    iget-object p1, p1, Lm5;->k:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast p1, Llw;

    .line 17
    .line 18
    invoke-virtual {p0, p1}, Lay;->S(Llw;)V

    .line 19
    .line 20
    .line 21
    return-void
.end method

.method public final N(Lgm;)V
    .locals 4

    .line 1
    iget-object v0, p0, Lay;->G:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    iget v1, p0, Ldy;->O:I

    .line 7
    .line 8
    const/4 v2, 0x2

    .line 9
    if-ne v1, v2, :cond_2

    .line 10
    .line 11
    iget-object v1, p1, Lgm;->m:Ljava/nio/ByteBuffer;

    .line 12
    .line 13
    if-nez v1, :cond_0

    .line 14
    .line 15
    goto :goto_1

    .line 16
    :cond_0
    const/4 v1, 0x1

    .line 17
    invoke-static {v1, v0}, Lqt0;->h(ILjava/util/ArrayList;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    check-cast v0, Llw;

    .line 22
    .line 23
    const/4 v1, 0x0

    .line 24
    :goto_0
    iget-object v2, v0, Llw;->r:Ljava/util/List;

    .line 25
    .line 26
    invoke-interface {v2}, Ljava/util/List;->size()I

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    if-ge v1, v2, :cond_1

    .line 31
    .line 32
    iget-object v2, v0, Llw;->r:Ljava/util/List;

    .line 33
    .line 34
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v2

    .line 38
    check-cast v2, [B

    .line 39
    .line 40
    iget-object v3, p1, Lgm;->m:Ljava/nio/ByteBuffer;

    .line 41
    .line 42
    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 43
    .line 44
    .line 45
    add-int/lit8 v1, v1, 0x1

    .line 46
    .line 47
    goto :goto_0

    .line 48
    :cond_1
    const/4 p1, 0x3

    .line 49
    iput p1, p0, Ldy;->O:I

    .line 50
    .line 51
    :cond_2
    :goto_1
    return-void
.end method

.method public final O(Lgm;)V
    .locals 11

    .line 1
    iget-object v0, p0, Ldy;->R:[B

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    array-length v0, v0

    .line 7
    goto :goto_0

    .line 8
    :cond_0
    move v0, v1

    .line 9
    :goto_0
    iget-object v2, p1, Lgm;->m:Ljava/nio/ByteBuffer;

    .line 10
    .line 11
    invoke-virtual {v2}, Ljava/nio/Buffer;->limit()I

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    const/4 v3, 0x1

    .line 16
    invoke-virtual {p1, v3}, Lwd;->c(I)Z

    .line 17
    .line 18
    .line 19
    move-result v4

    .line 20
    if-eqz v4, :cond_1

    .line 21
    .line 22
    add-int v4, v0, v2

    .line 23
    .line 24
    move v7, v4

    .line 25
    goto :goto_1

    .line 26
    :cond_1
    move v7, v2

    .line 27
    :goto_1
    new-array v4, v7, [B

    .line 28
    .line 29
    invoke-virtual {p1, v3}, Lwd;->c(I)Z

    .line 30
    .line 31
    .line 32
    move-result v5

    .line 33
    if-eqz v5, :cond_2

    .line 34
    .line 35
    iget-object v5, p0, Ldy;->R:[B

    .line 36
    .line 37
    invoke-static {v5, v1, v4, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 38
    .line 39
    .line 40
    iget-object v5, p1, Lgm;->m:Ljava/nio/ByteBuffer;

    .line 41
    .line 42
    invoke-virtual {v5, v4, v0, v2}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 43
    .line 44
    .line 45
    goto :goto_2

    .line 46
    :cond_2
    iget-object v0, p1, Lgm;->m:Ljava/nio/ByteBuffer;

    .line 47
    .line 48
    invoke-virtual {v0, v4, v1, v2}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 49
    .line 50
    .line 51
    :goto_2
    invoke-static {v4}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    iget-object v2, p1, Lgm;->m:Ljava/nio/ByteBuffer;

    .line 56
    .line 57
    iput-object v2, p0, Lay;->F:Ljava/nio/ByteBuffer;

    .line 58
    .line 59
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 60
    .line 61
    .line 62
    const/high16 v2, 0x40000000    # 2.0f

    .line 63
    .line 64
    invoke-virtual {p1, v2}, Lwd;->c(I)Z

    .line 65
    .line 66
    .line 67
    move-result v2

    .line 68
    if-eqz v2, :cond_3

    .line 69
    .line 70
    iget-object v2, p1, Lgm;->l:Ldk;

    .line 71
    .line 72
    iget-object v2, v2, Ldk;->i:Landroid/media/MediaCodec$CryptoInfo;

    .line 73
    .line 74
    goto :goto_3

    .line 75
    :cond_3
    const/4 v2, 0x0

    .line 76
    :goto_3
    new-instance v5, Landroid/media/MediaCodec$BufferInfo;

    .line 77
    .line 78
    invoke-direct {v5}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 79
    .line 80
    .line 81
    invoke-virtual {p1, v3}, Lwd;->c(I)Z

    .line 82
    .line 83
    .line 84
    move-result v4

    .line 85
    const/4 v6, 0x4

    .line 86
    invoke-virtual {p1, v6}, Lwd;->c(I)Z

    .line 87
    .line 88
    .line 89
    move-result v8

    .line 90
    if-eqz v8, :cond_4

    .line 91
    .line 92
    move v1, v6

    .line 93
    :cond_4
    or-int v10, v4, v1

    .line 94
    .line 95
    const/4 v6, 0x0

    .line 96
    iget-wide v8, p1, Lgm;->n:J

    .line 97
    .line 98
    invoke-virtual/range {v5 .. v10}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    .line 99
    .line 100
    .line 101
    iget-object p1, p0, Lay;->G:Ljava/util/ArrayList;

    .line 102
    .line 103
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 104
    .line 105
    .line 106
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 107
    .line 108
    .line 109
    move-result p1

    .line 110
    sub-int/2addr p1, v3

    .line 111
    new-instance v1, Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 112
    .line 113
    invoke-direct {v1, v0, v5, v2, p1}, Lorg/mozilla/gecko/media/GeckoHLSSample;-><init>(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;Landroid/media/MediaCodec$CryptoInfo;I)V

    .line 114
    .line 115
    .line 116
    invoke-virtual {p0, v1}, Ldy;->W(Lorg/mozilla/gecko/media/GeckoHLSSample;)V

    .line 117
    .line 118
    .line 119
    iput v3, p0, Ldy;->O:I

    .line 120
    .line 121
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
    const/4 v2, 0x1

    .line 10
    if-eqz v1, :cond_0

    .line 11
    .line 12
    move v1, v2

    .line 13
    goto :goto_0

    .line 14
    :cond_0
    const/4 v1, 0x0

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

.method public final T()V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Ldy;->N:Z

    .line 3
    .line 4
    const/4 v0, 0x2

    .line 5
    iput v0, p0, Ldy;->O:I

    .line 6
    .line 7
    return-void
.end method

.method public final U()V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lay;->H:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    iput-boolean v0, p0, Ldy;->N:Z

    .line 7
    .line 8
    const/4 v1, 0x1

    .line 9
    iput v1, p0, Ldy;->O:I

    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    iput-object v1, p0, Lay;->F:Ljava/nio/ByteBuffer;

    .line 13
    .line 14
    iput-object v1, p0, Ldy;->R:[B

    .line 15
    .line 16
    iput-boolean v0, p0, Lay;->H:Z

    .line 17
    .line 18
    :cond_0
    return-void
.end method

.method public final V(Llw;)V
    .locals 6

    .line 1
    const/4 v0, 0x0

    .line 2
    move v1, v0

    .line 3
    move v2, v1

    .line 4
    :goto_0
    iget-object v3, p1, Llw;->r:Ljava/util/List;

    .line 5
    .line 6
    iget-object v4, p1, Llw;->r:Ljava/util/List;

    .line 7
    .line 8
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 9
    .line 10
    .line 11
    move-result v3

    .line 12
    if-ge v1, v3, :cond_0

    .line 13
    .line 14
    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object v3

    .line 18
    check-cast v3, [B

    .line 19
    .line 20
    array-length v3, v3

    .line 21
    add-int/2addr v2, v3

    .line 22
    add-int/lit8 v1, v1, 0x1

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_0
    new-array p1, v2, [B

    .line 26
    .line 27
    iput-object p1, p0, Ldy;->R:[B

    .line 28
    .line 29
    move p1, v0

    .line 30
    move v1, p1

    .line 31
    :goto_1
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 32
    .line 33
    .line 34
    move-result v2

    .line 35
    if-ge p1, v2, :cond_1

    .line 36
    .line 37
    invoke-interface {v4, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    check-cast v2, [B

    .line 42
    .line 43
    iget-object v3, p0, Ldy;->R:[B

    .line 44
    .line 45
    array-length v5, v2

    .line 46
    invoke-static {v2, v0, v3, v1, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 47
    .line 48
    .line 49
    array-length v2, v2

    .line 50
    add-int/2addr v1, v2

    .line 51
    add-int/lit8 p1, p1, 0x1

    .line 52
    .line 53
    goto :goto_1

    .line 54
    :cond_1
    return-void
.end method

.method public final W(Lorg/mozilla/gecko/media/GeckoHLSSample;)V
    .locals 9

    .line 1
    iget-object v0, p0, Ldy;->Q:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 2
    .line 3
    if-eqz p1, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    :cond_0
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->size()I

    .line 9
    .line 10
    .line 11
    move-result p1

    .line 12
    const/16 v1, 0x11

    .line 13
    .line 14
    if-lt p1, v1, :cond_1

    .line 15
    .line 16
    move v2, v1

    .line 17
    goto :goto_0

    .line 18
    :cond_1
    move v2, p1

    .line 19
    :goto_0
    new-array v3, p1, [Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 20
    .line 21
    invoke-virtual {v0, v3}, Ljava/util/concurrent/ConcurrentLinkedQueue;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v3

    .line 25
    check-cast v3, [Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 26
    .line 27
    iget-object v4, p0, Lay;->E:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 28
    .line 29
    if-lt v2, v1, :cond_2

    .line 30
    .line 31
    iget-boolean v1, p0, Lay;->J:Z

    .line 32
    .line 33
    if-nez v1, :cond_2

    .line 34
    .line 35
    invoke-static {v3, v2}, Ldy;->X([Lorg/mozilla/gecko/media/GeckoHLSSample;I)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    check-cast p0, Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 43
    .line 44
    invoke-virtual {v4, p0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    .line 45
    .line 46
    .line 47
    return-void

    .line 48
    :cond_2
    iget-boolean p0, p0, Lay;->J:Z

    .line 49
    .line 50
    if-eqz p0, :cond_4

    .line 51
    .line 52
    invoke-static {v3, p1}, Ldy;->X([Lorg/mozilla/gecko/media/GeckoHLSSample;I)V

    .line 53
    .line 54
    .line 55
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    check-cast p0, Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 60
    .line 61
    const-wide/32 v1, 0x8235

    .line 62
    .line 63
    .line 64
    :goto_1
    if-eqz p0, :cond_4

    .line 65
    .line 66
    iget-wide v5, p0, Lorg/mozilla/gecko/media/GeckoHLSSample;->duration:J

    .line 67
    .line 68
    const-wide v7, 0x7fffffffffffffffL

    .line 69
    .line 70
    .line 71
    .line 72
    .line 73
    cmp-long p1, v5, v7

    .line 74
    .line 75
    if-nez p1, :cond_3

    .line 76
    .line 77
    iput-wide v1, p0, Lorg/mozilla/gecko/media/GeckoHLSSample;->duration:J

    .line 78
    .line 79
    :cond_3
    iget-wide v1, p0, Lorg/mozilla/gecko/media/GeckoHLSSample;->duration:J

    .line 80
    .line 81
    invoke-virtual {v4, p0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    .line 82
    .line 83
    .line 84
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    move-result-object p0

    .line 88
    check-cast p0, Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 89
    .line 90
    goto :goto_1

    .line 91
    :cond_4
    return-void
.end method

.method public final getName()Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "GeckoHlsVideoRenderer"

    .line 2
    .line 3
    return-object p0
.end method

.method public final t(JZZ)V
    .locals 0

    .line 1
    invoke-super {p0, p1, p2, p3, p4}, Lay;->t(JZZ)V

    .line 2
    .line 3
    .line 4
    iget-boolean p1, p0, Lay;->H:Z

    .line 5
    .line 6
    if-eqz p1, :cond_0

    .line 7
    .line 8
    iget-boolean p1, p0, Ldy;->N:Z

    .line 9
    .line 10
    if-eqz p1, :cond_0

    .line 11
    .line 12
    iget-object p1, p0, Lay;->G:Ljava/util/ArrayList;

    .line 13
    .line 14
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 15
    .line 16
    .line 17
    move-result p1

    .line 18
    if-eqz p1, :cond_0

    .line 19
    .line 20
    const/4 p1, 0x2

    .line 21
    iput p1, p0, Ldy;->O:I

    .line 22
    .line 23
    :cond_0
    return-void
.end method
