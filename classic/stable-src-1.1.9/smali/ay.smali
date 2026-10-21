.class public abstract Lay;
.super Lxc;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final B:Lm5;

.field public C:Ljava/lang/String;

.field public final D:Lvx;

.field public final E:Ljava/util/concurrent/ConcurrentLinkedQueue;

.field public F:Ljava/nio/ByteBuffer;

.field public final G:Ljava/util/ArrayList;

.field public H:Z

.field public I:Z

.field public J:Z

.field public K:J

.field public final L:Lgm;

.field public final M:Lgm;


# direct methods
.method public constructor <init>(ILvx;)V
    .locals 3

    .line 1
    invoke-direct {p0, p1}, Lxc;-><init>(I)V

    .line 2
    .line 3
    .line 4
    new-instance p1, Lm5;

    .line 5
    .line 6
    const/16 v0, 0x13

    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    invoke-direct {p1, v0, v1}, Lm5;-><init>(IZ)V

    .line 10
    .line 11
    .line 12
    iput-object p1, p0, Lay;->B:Lm5;

    .line 13
    .line 14
    new-instance p1, Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 15
    .line 16
    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    .line 17
    .line 18
    .line 19
    iput-object p1, p0, Lay;->E:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 20
    .line 21
    const/4 p1, 0x0

    .line 22
    iput-object p1, p0, Lay;->F:Ljava/nio/ByteBuffer;

    .line 23
    .line 24
    new-instance p1, Ljava/util/ArrayList;

    .line 25
    .line 26
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 27
    .line 28
    .line 29
    iput-object p1, p0, Lay;->G:Ljava/util/ArrayList;

    .line 30
    .line 31
    const/4 p1, 0x0

    .line 32
    iput-boolean p1, p0, Lay;->H:Z

    .line 33
    .line 34
    const/4 v0, 0x1

    .line 35
    iput-boolean v0, p0, Lay;->I:Z

    .line 36
    .line 37
    iput-boolean p1, p0, Lay;->J:Z

    .line 38
    .line 39
    const-wide/high16 v1, -0x8000000000000000L

    .line 40
    .line 41
    iput-wide v1, p0, Lay;->K:J

    .line 42
    .line 43
    new-instance v1, Lgm;

    .line 44
    .line 45
    invoke-direct {v1, v0}, Lgm;-><init>(I)V

    .line 46
    .line 47
    .line 48
    iput-object v1, p0, Lay;->L:Lgm;

    .line 49
    .line 50
    new-instance v0, Lgm;

    .line 51
    .line 52
    invoke-direct {v0, p1}, Lgm;-><init>(I)V

    .line 53
    .line 54
    .line 55
    iput-object v0, p0, Lay;->M:Lgm;

    .line 56
    .line 57
    iput-object p2, p0, Lay;->D:Lvx;

    .line 58
    .line 59
    return-void
.end method


# virtual methods
.method public G(Llw;Llw;)Z
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public abstract H()V
.end method

.method public abstract I()V
.end method

.method public final J(I)Llw;
    .locals 1

    .line 1
    iget-object p0, p0, Lay;->G:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-ge p1, v0, :cond_0

    .line 8
    .line 9
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    check-cast p0, Llw;

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    const/4 p0, 0x0

    .line 17
    :goto_0
    return-object p0
.end method

.method public final declared-synchronized K(I)Ljava/util/concurrent/ConcurrentLinkedQueue;
    .locals 5

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 3
    .line 4
    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    .line 5
    .line 6
    .line 7
    iget-object v1, p0, Lay;->E:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 8
    .line 9
    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->size()I

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    const/4 v2, 0x0

    .line 14
    :goto_0
    if-ge v2, v1, :cond_1

    .line 15
    .line 16
    if-lt v2, p1, :cond_0

    .line 17
    .line 18
    goto :goto_1

    .line 19
    :cond_0
    iget-object v3, p0, Lay;->E:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 20
    .line 21
    invoke-virtual {v3}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v3

    .line 25
    check-cast v3, Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 26
    .line 27
    invoke-virtual {v0, v3}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    add-int/lit8 v2, v2, 0x1

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :catchall_0
    move-exception p1

    .line 34
    goto :goto_4

    .line 35
    :cond_1
    :goto_1
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->isEmpty()Z

    .line 36
    .line 37
    .line 38
    move-result p1

    .line 39
    if-eqz p1, :cond_2

    .line 40
    .line 41
    const/4 p1, 0x0

    .line 42
    goto :goto_2

    .line 43
    :cond_2
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->peek()Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object p1

    .line 47
    check-cast p1, Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 48
    .line 49
    :goto_2
    if-nez p1, :cond_3

    .line 50
    .line 51
    const/4 p1, 0x1

    .line 52
    iput-boolean p1, p0, Lay;->I:Z

    .line 53
    .line 54
    goto :goto_3

    .line 55
    :cond_3
    iget-wide v1, p0, Lay;->K:J

    .line 56
    .line 57
    const-wide/high16 v3, -0x8000000000000000L

    .line 58
    .line 59
    cmp-long v1, v1, v3

    .line 60
    .line 61
    if-nez v1, :cond_4

    .line 62
    .line 63
    iget-object p1, p1, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 64
    .line 65
    iget-wide v1, p1, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 66
    .line 67
    iput-wide v1, p0, Lay;->K:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 68
    .line 69
    :cond_4
    :goto_3
    monitor-exit p0

    .line 70
    return-object v0

    .line 71
    :goto_4
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 72
    throw p1
.end method

.method public abstract L(Lgm;)V
.end method

.method public abstract M(Lgm;)V
.end method

.method public abstract N(Lgm;)V
.end method

.method public abstract O(Lgm;)V
.end method

.method public final P()Z
    .locals 6

    .line 1
    iget-object p0, p0, Lay;->E:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x0

    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    return v1

    .line 11
    :cond_0
    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->iterator()Ljava/util/Iterator;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-eqz v0, :cond_1

    .line 20
    .line 21
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    check-cast v0, Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 26
    .line 27
    iget-object v0, v0, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 28
    .line 29
    iget-wide v2, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_1
    const-wide/16 v2, 0x0

    .line 33
    .line 34
    :goto_0
    move-wide v4, v2

    .line 35
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 36
    .line 37
    .line 38
    move-result v0

    .line 39
    if-eqz v0, :cond_2

    .line 40
    .line 41
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    check-cast v0, Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 46
    .line 47
    iget-object v0, v0, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 48
    .line 49
    iget-wide v4, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 50
    .line 51
    goto :goto_1

    .line 52
    :cond_2
    sub-long/2addr v4, v2

    .line 53
    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    .line 54
    .line 55
    .line 56
    move-result-wide v2

    .line 57
    const-wide/32 v4, 0xf4240

    .line 58
    .line 59
    .line 60
    cmp-long p0, v2, v4

    .line 61
    .line 62
    if-lez p0, :cond_3

    .line 63
    .line 64
    const/4 p0, 0x1

    .line 65
    return p0

    .line 66
    :cond_3
    return v1
.end method

.method public final Q()V
    .locals 13

    .line 1
    iget-boolean v0, p0, Lay;->H:Z

    .line 2
    .line 3
    if-nez v0, :cond_2

    .line 4
    .line 5
    iget-object v1, p0, Lay;->G:Ljava/util/ArrayList;

    .line 6
    .line 7
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-nez v0, :cond_0

    .line 12
    .line 13
    goto :goto_2

    .line 14
    :cond_0
    const/4 v2, 0x1

    .line 15
    :try_start_0
    invoke-virtual {p0}, Lay;->I()V

    .line 16
    .line 17
    .line 18
    iput-boolean v2, p0, Lay;->H:Z
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    .line 19
    .line 20
    return-void

    .line 21
    :catch_0
    move-exception v0

    .line 22
    move-object v5, v0

    .line 23
    invoke-interface {p0}, Lqo0;->getName()Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v7

    .line 27
    iget v8, p0, Lxc;->m:I

    .line 28
    .line 29
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    if-eqz v0, :cond_1

    .line 34
    .line 35
    const/4 p0, 0x0

    .line 36
    :goto_0
    move-object v9, p0

    .line 37
    goto :goto_1

    .line 38
    :cond_1
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 39
    .line 40
    .line 41
    move-result v0

    .line 42
    sub-int/2addr v0, v2

    .line 43
    invoke-virtual {p0, v0}, Lay;->J(I)Llw;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    goto :goto_0

    .line 48
    :goto_1
    new-instance v3, Lzt;

    .line 49
    .line 50
    const/4 v4, 0x1

    .line 51
    const/4 v10, 0x4

    .line 52
    const/16 v6, 0xfa1

    .line 53
    .line 54
    const/4 v11, 0x0

    .line 55
    const/4 v12, 0x0

    .line 56
    invoke-direct/range {v3 .. v12}, Lzt;-><init>(ILjava/lang/Throwable;ILjava/lang/String;ILlw;ILmd0;Z)V

    .line 57
    .line 58
    .line 59
    throw v3

    .line 60
    :cond_2
    :goto_2
    return-void
.end method

.method public abstract R(Llw;)V
.end method

.method public final S(Llw;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lay;->G:Ljava/util/ArrayList;

    .line 2
    .line 3
    :try_start_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    add-int/lit8 v1, v1, -0x1

    .line 8
    .line 9
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    check-cast v1, Llw;
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :catch_0
    const/4 v1, 0x0

    .line 17
    :goto_0
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    iget-object v0, p1, Llw;->s:Lgq;

    .line 21
    .line 22
    iget-boolean v0, p0, Lay;->H:Z

    .line 23
    .line 24
    if-eqz v0, :cond_0

    .line 25
    .line 26
    invoke-virtual {p0, v1, p1}, Lay;->G(Llw;Llw;)Z

    .line 27
    .line 28
    .line 29
    move-result v0

    .line 30
    if-eqz v0, :cond_0

    .line 31
    .line 32
    invoke-virtual {p0}, Lay;->T()V

    .line 33
    .line 34
    .line 35
    goto :goto_1

    .line 36
    :cond_0
    invoke-virtual {p0}, Lay;->U()V

    .line 37
    .line 38
    .line 39
    invoke-virtual {p0}, Lay;->Q()V

    .line 40
    .line 41
    .line 42
    :goto_1
    invoke-virtual {p0, p1}, Lay;->V(Llw;)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {p0, p1}, Lay;->R(Llw;)V

    .line 46
    .line 47
    .line 48
    return-void
.end method

.method public T()V
    .locals 0

    .line 1
    return-void
.end method

.method public abstract U()V
.end method

.method public V(Llw;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final b()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lay;->J:Z

    .line 2
    .line 3
    return p0
.end method

.method public final c(JJ)V
    .locals 3

    .line 1
    iget-boolean p1, p0, Lay;->J:Z

    .line 2
    .line 3
    if-eqz p1, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iget-object p1, p0, Lay;->G:Ljava/util/ArrayList;

    .line 7
    .line 8
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 9
    .line 10
    .line 11
    move-result p1

    .line 12
    const/4 p2, 0x2

    .line 13
    const/4 p3, -0x5

    .line 14
    if-nez p1, :cond_1

    .line 15
    .line 16
    iget-object p1, p0, Lay;->M:Lgm;

    .line 17
    .line 18
    invoke-virtual {p1}, Lgm;->d()V

    .line 19
    .line 20
    .line 21
    iget-object p4, p0, Lay;->B:Lm5;

    .line 22
    .line 23
    invoke-virtual {p0, p4, p1, p2}, Lxc;->A(Lm5;Lgm;I)I

    .line 24
    .line 25
    .line 26
    move-result p1

    .line 27
    if-ne p1, p3, :cond_1

    .line 28
    .line 29
    iget-object p1, p4, Lm5;->k:Ljava/lang/Object;

    .line 30
    .line 31
    check-cast p1, Llw;

    .line 32
    .line 33
    invoke-virtual {p0, p1}, Lay;->S(Llw;)V

    .line 34
    .line 35
    .line 36
    :cond_1
    invoke-virtual {p0}, Lay;->Q()V

    .line 37
    .line 38
    .line 39
    :goto_0
    monitor-enter p0

    .line 40
    :try_start_0
    iget-boolean p1, p0, Lay;->H:Z

    .line 41
    .line 42
    if-eqz p1, :cond_a

    .line 43
    .line 44
    iget-boolean p1, p0, Lay;->J:Z

    .line 45
    .line 46
    if-nez p1, :cond_a

    .line 47
    .line 48
    invoke-virtual {p0}, Lay;->P()Z

    .line 49
    .line 50
    .line 51
    move-result p1

    .line 52
    if-eqz p1, :cond_2

    .line 53
    .line 54
    goto/16 :goto_3

    .line 55
    .line 56
    :cond_2
    iget-object p1, p0, Lay;->L:Lgm;

    .line 57
    .line 58
    iget-object p4, p0, Lay;->F:Ljava/nio/ByteBuffer;

    .line 59
    .line 60
    iput-object p4, p1, Lgm;->m:Ljava/nio/ByteBuffer;

    .line 61
    .line 62
    if-eqz p4, :cond_3

    .line 63
    .line 64
    invoke-virtual {p1}, Lgm;->d()V

    .line 65
    .line 66
    .line 67
    goto :goto_1

    .line 68
    :catchall_0
    move-exception p1

    .line 69
    goto :goto_4

    .line 70
    :cond_3
    :goto_1
    iget-object p1, p0, Lay;->L:Lgm;

    .line 71
    .line 72
    invoke-virtual {p0, p1}, Lay;->N(Lgm;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 73
    .line 74
    .line 75
    :try_start_1
    iget-object p1, p0, Lay;->B:Lm5;

    .line 76
    .line 77
    iget-object p4, p0, Lay;->L:Lgm;

    .line 78
    .line 79
    const/4 v0, 0x0

    .line 80
    invoke-virtual {p0, p1, p4, v0}, Lxc;->A(Lm5;Lgm;I)I

    .line 81
    .line 82
    .line 83
    move-result p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 84
    const/4 p4, -0x3

    .line 85
    if-ne p1, p4, :cond_4

    .line 86
    .line 87
    monitor-exit p0

    .line 88
    return-void

    .line 89
    :cond_4
    iget-object p4, p0, Lay;->L:Lgm;

    .line 90
    .line 91
    if-ne p1, p3, :cond_5

    .line 92
    .line 93
    :try_start_2
    invoke-virtual {p0, p4}, Lay;->M(Lgm;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 94
    .line 95
    .line 96
    monitor-exit p0

    .line 97
    goto :goto_0

    .line 98
    :cond_5
    const/4 p1, 0x4

    .line 99
    :try_start_3
    invoke-virtual {p4, p1}, Lwd;->c(I)Z

    .line 100
    .line 101
    .line 102
    move-result p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 103
    iget-object p4, p0, Lay;->L:Lgm;

    .line 104
    .line 105
    if-eqz p1, :cond_6

    .line 106
    .line 107
    :try_start_4
    invoke-virtual {p0, p4}, Lay;->L(Lgm;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 108
    .line 109
    .line 110
    monitor-exit p0

    .line 111
    return-void

    .line 112
    :cond_6
    :try_start_5
    invoke-virtual {p4}, Lgm;->i()V

    .line 113
    .line 114
    .line 115
    iget-object p1, p0, Lay;->L:Lgm;

    .line 116
    .line 117
    invoke-virtual {p0, p1}, Lay;->O(Lgm;)V

    .line 118
    .line 119
    .line 120
    iget-boolean p1, p0, Lay;->I:Z

    .line 121
    .line 122
    if-eqz p1, :cond_9

    .line 123
    .line 124
    invoke-virtual {p0}, Lay;->P()Z

    .line 125
    .line 126
    .line 127
    move-result p1

    .line 128
    if-eqz p1, :cond_9

    .line 129
    .line 130
    iget-object p1, p0, Lay;->D:Lvx;

    .line 131
    .line 132
    iget p4, p0, Lxc;->j:I

    .line 133
    .line 134
    iget-object v1, p1, Lvx;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 135
    .line 136
    invoke-static {v1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->l(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lwx;

    .line 137
    .line 138
    .line 139
    move-result-object v2

    .line 140
    if-eqz v2, :cond_7

    .line 141
    .line 142
    const/4 v2, 0x1

    .line 143
    goto :goto_2

    .line 144
    :cond_7
    move v2, v0

    .line 145
    :goto_2
    invoke-static {v2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->s(Z)V

    .line 146
    .line 147
    .line 148
    invoke-static {v1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->l(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)Lwx;

    .line 149
    .line 150
    .line 151
    move-result-object v2

    .line 152
    if-eqz v2, :cond_8

    .line 153
    .line 154
    new-instance v2, Li9;

    .line 155
    .line 156
    invoke-direct {v2, p4, p2, p1}, Li9;-><init>(IILjava/lang/Object;)V

    .line 157
    .line 158
    .line 159
    invoke-static {v1, v2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->r(Lorg/mozilla/gecko/media/GeckoHlsPlayer;Ljava/lang/Runnable;)V

    .line 160
    .line 161
    .line 162
    :cond_8
    iput-boolean v0, p0, Lay;->I:Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 163
    .line 164
    :cond_9
    monitor-exit p0

    .line 165
    goto :goto_0

    .line 166
    :catch_0
    move-exception p1

    .line 167
    :try_start_6
    iget-object p2, p0, Lay;->C:Ljava/lang/String;

    .line 168
    .line 169
    const-string p3, "[feedInput] Exception when readSource :"

    .line 170
    .line 171
    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 172
    .line 173
    .line 174
    monitor-exit p0

    .line 175
    return-void

    .line 176
    :cond_a
    :goto_3
    monitor-exit p0

    .line 177
    return-void

    .line 178
    :goto_4
    :try_start_7
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 179
    throw p1
.end method

.method public final d()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lay;->G:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    const/4 p0, 0x1

    .line 10
    return p0

    .line 11
    :cond_0
    const/4 p0, 0x0

    .line 12
    return p0
.end method

.method public final r()V
    .locals 1

    .line 1
    iget-object v0, p0, Lay;->G:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Lay;->U()V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public declared-synchronized t(JZZ)V
    .locals 0

    .line 1
    monitor-enter p0

    .line 2
    const/4 p1, 0x0

    .line 3
    :try_start_0
    iput-boolean p1, p0, Lay;->J:Z

    .line 4
    .line 5
    iget-boolean p1, p0, Lay;->H:Z

    .line 6
    .line 7
    if-eqz p1, :cond_0

    .line 8
    .line 9
    invoke-virtual {p0}, Lay;->H()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 10
    .line 11
    .line 12
    goto :goto_0

    .line 13
    :catchall_0
    move-exception p1

    .line 14
    goto :goto_1

    .line 15
    :cond_0
    :goto_0
    monitor-exit p0

    .line 16
    return-void

    .line 17
    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 18
    throw p1
.end method
