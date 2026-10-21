.class public final Ldh;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lxb0;
.implements Lcl2;


# instance fields
.field public c:Z

.field public j:Z

.field public final k:Ljava/lang/Object;

.field public final l:Ljava/lang/Object;

.field public m:Ljava/lang/Object;

.field public n:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lmg;Ldy2;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldh;->k:Ljava/lang/Object;

    iput-object p2, p0, Ldh;->l:Ljava/lang/Object;

    iput-object p3, p0, Ldh;->m:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lgh;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ldh;->n:Ljava/lang/Object;

    .line 5
    .line 6
    new-instance p1, Ljava/util/LinkedList;

    .line 7
    .line 8
    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    .line 9
    .line 10
    .line 11
    iput-object p1, p0, Ldh;->k:Ljava/lang/Object;

    .line 12
    .line 13
    new-instance p1, Ljava/util/LinkedList;

    .line 14
    .line 15
    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    .line 16
    .line 17
    .line 18
    iput-object p1, p0, Ldh;->l:Ljava/lang/Object;

    .line 19
    .line 20
    new-instance p1, Ljava/util/LinkedList;

    .line 21
    .line 22
    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    .line 23
    .line 24
    .line 25
    iput-object p1, p0, Ldh;->m:Ljava/lang/Object;

    .line 26
    .line 27
    return-void
.end method

.method public constructor <init>(Lyu;Lrw0;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Ldh;->l:Ljava/lang/Object;

    .line 30
    new-instance p1, Leu0;

    invoke-direct {p1, p2}, Leu0;-><init>(Lrw0;)V

    iput-object p1, p0, Ldh;->k:Ljava/lang/Object;

    const/4 p1, 0x1

    .line 31
    iput-boolean p1, p0, Ldh;->c:Z

    return-void
.end method

.method public static b(Ldh;I)Lorg/mozilla/gecko/media/Sample;
    .locals 6

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Ldh;->n:Ljava/lang/Object;

    .line 3
    .line 4
    check-cast v0, Lgh;

    .line 5
    .line 6
    iget-object v0, v0, Lgh;->o:Lv13;

    .line 7
    .line 8
    iget-object v0, v0, Lv13;->a:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v0, Lmq0;

    .line 11
    .line 12
    invoke-static {v0, p1}, Lmq0;->b(Lmq0;I)Lorg/mozilla/gecko/media/Sample;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    iget-object v0, p1, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 17
    .line 18
    const-wide/16 v3, 0x0

    .line 19
    .line 20
    const/4 v5, 0x0

    .line 21
    const/4 v1, 0x0

    .line 22
    const/4 v2, 0x0

    .line 23
    invoke-virtual/range {v0 .. v5}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    .line 24
    .line 25
    .line 26
    iget-object v0, p0, Ldh;->n:Ljava/lang/Object;

    .line 27
    .line 28
    check-cast v0, Lgh;

    .line 29
    .line 30
    iget-wide v0, v0, Lgh;->n:J

    .line 31
    .line 32
    iput-wide v0, p1, Lorg/mozilla/gecko/media/Sample;->session:J

    .line 33
    .line 34
    iget-object v0, p0, Ldh;->l:Ljava/lang/Object;

    .line 35
    .line 36
    check-cast v0, Ljava/util/LinkedList;

    .line 37
    .line 38
    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 39
    .line 40
    .line 41
    monitor-exit p0

    .line 42
    return-object p1

    .line 43
    :catchall_0
    move-exception v0

    .line 44
    move-object p1, v0

    .line 45
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 46
    throw p1
.end method

.method public static d(Ldh;Lorg/mozilla/gecko/media/Sample;)V
    .locals 8

    .line 1
    monitor-enter p0

    .line 2
    if-nez p1, :cond_0

    .line 3
    .line 4
    :try_start_0
    iget-object p1, p0, Ldh;->n:Ljava/lang/Object;

    .line 5
    .line 6
    check-cast p1, Lgh;

    .line 7
    .line 8
    iget-object p1, p1, Lgh;->o:Lv13;

    .line 9
    .line 10
    iget-object v0, p0, Ldh;->l:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast v0, Ljava/util/LinkedList;

    .line 13
    .line 14
    invoke-virtual {v0}, Ljava/util/LinkedList;->remove()Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    check-cast v0, Lorg/mozilla/gecko/media/Sample;

    .line 19
    .line 20
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    const/4 v1, 0x0

    .line 24
    iput-object v1, v0, Lorg/mozilla/gecko/media/Sample;->j:Landroid/media/MediaCodec$CryptoInfo;

    .line 25
    .line 26
    iget-object p1, p1, Lv13;->a:Ljava/lang/Object;

    .line 27
    .line 28
    check-cast p1, Lmq0;

    .line 29
    .line 30
    invoke-static {p1, v0}, Lmq0;->c(Lmq0;Lorg/mozilla/gecko/media/Sample;)V

    .line 31
    .line 32
    .line 33
    const-string p1, "GeckoRemoteCodec"

    .line 34
    .line 35
    const-string v0, "WARN: empty input sample"

    .line 36
    .line 37
    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 38
    .line 39
    .line 40
    monitor-exit p0

    .line 41
    return-void

    .line 42
    :catchall_0
    move-exception v0

    .line 43
    move-object p1, v0

    .line 44
    goto :goto_0

    .line 45
    :cond_0
    :try_start_1
    invoke-virtual {p1}, Lorg/mozilla/gecko/media/Sample;->c()Z

    .line 46
    .line 47
    .line 48
    move-result v0

    .line 49
    if-eqz v0, :cond_1

    .line 50
    .line 51
    invoke-virtual {p0, p1}, Ldh;->j(Lorg/mozilla/gecko/media/Sample;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 52
    .line 53
    .line 54
    monitor-exit p0

    .line 55
    return-void

    .line 56
    :cond_1
    :try_start_2
    iget-wide v0, p1, Lorg/mozilla/gecko/media/Sample;->session:J

    .line 57
    .line 58
    iget-object v2, p0, Ldh;->n:Ljava/lang/Object;

    .line 59
    .line 60
    check-cast v2, Lgh;

    .line 61
    .line 62
    iget-wide v2, v2, Lgh;->n:J

    .line 63
    .line 64
    cmp-long v0, v0, v2

    .line 65
    .line 66
    if-ltz v0, :cond_2

    .line 67
    .line 68
    iget-object v0, p0, Ldh;->l:Ljava/lang/Object;

    .line 69
    .line 70
    check-cast v0, Ljava/util/LinkedList;

    .line 71
    .line 72
    invoke-virtual {v0}, Ljava/util/LinkedList;->remove()Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    move-result-object v0

    .line 76
    check-cast v0, Lorg/mozilla/gecko/media/Sample;

    .line 77
    .line 78
    iget-object v1, p1, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 79
    .line 80
    iget-object v2, v0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 81
    .line 82
    iget v4, v1, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 83
    .line 84
    iget-wide v5, v1, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 85
    .line 86
    iget v7, v1, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 87
    .line 88
    const/4 v3, 0x0

    .line 89
    invoke-virtual/range {v2 .. v7}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    .line 90
    .line 91
    .line 92
    iget-object v1, p1, Lorg/mozilla/gecko/media/Sample;->j:Landroid/media/MediaCodec$CryptoInfo;

    .line 93
    .line 94
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/media/Sample;->e(Landroid/media/MediaCodec$CryptoInfo;)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {p0, v0}, Ldh;->j(Lorg/mozilla/gecko/media/Sample;)V

    .line 98
    .line 99
    .line 100
    :cond_2
    invoke-virtual {p1}, Lorg/mozilla/gecko/media/Sample;->dispose()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 101
    .line 102
    .line 103
    monitor-exit p0

    .line 104
    return-void

    .line 105
    :goto_0
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 106
    throw p1
.end method

.method public static e(Ldh;)V
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Ldh;->j:Z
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
    iput-boolean v0, p0, Ldh;->j:Z

    .line 10
    .line 11
    invoke-virtual {p0}, Ldh;->k()V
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
.method public a()V
    .locals 3

    .line 1
    iget-object v0, p0, Ldh;->n:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lvy2;

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    :try_start_0
    invoke-virtual {v0}, Ll61;->l()Landroid/os/Parcel;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    const/4 v2, 0x2

    .line 12
    invoke-virtual {v0, v1, v2}, Ll61;->O(Landroid/os/Parcel;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 13
    .line 14
    .line 15
    goto :goto_0

    .line 16
    :catch_0
    move-exception v0

    .line 17
    iget-object v1, p0, Ldh;->l:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast v1, Lmg;

    .line 20
    .line 21
    invoke-virtual {v1}, Lmg;->b()Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    const-string v2, "Failed to release text recognizer "

    .line 26
    .line 27
    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    const-string v2, "DecoupledTextDelegate"

    .line 32
    .line 33
    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 34
    .line 35
    .line 36
    :goto_0
    const/4 v0, 0x0

    .line 37
    iput-object v0, p0, Ldh;->n:Ljava/lang/Object;

    .line 38
    .line 39
    :cond_0
    const/4 v0, 0x0

    .line 40
    iput-boolean v0, p0, Ldh;->c:Z

    .line 41
    .line 42
    return-void
.end method

.method public c(Lk50;)Lgx0;
    .locals 11

    .line 1
    iget-object v0, p0, Ldh;->n:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lvy2;

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    invoke-virtual {p0}, Ldh;->zzb()V

    .line 8
    .line 9
    .line 10
    :cond_0
    iget-object v0, p0, Ldh;->n:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast v0, Lvy2;

    .line 13
    .line 14
    invoke-static {v0}, Lxa2;->f(Ljava/lang/Object;)V

    .line 15
    .line 16
    .line 17
    iget-boolean v1, p0, Ldh;->c:Z

    .line 18
    .line 19
    const/4 v2, 0x1

    .line 20
    if-nez v1, :cond_1

    .line 21
    .line 22
    :try_start_0
    invoke-virtual {v0}, Ll61;->l()Landroid/os/Parcel;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    invoke-virtual {v0, v1, v2}, Ll61;->O(Landroid/os/Parcel;I)V

    .line 27
    .line 28
    .line 29
    iput-boolean v2, p0, Ldh;->c:Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :catch_0
    move-exception p1

    .line 33
    iget-object p0, p0, Ldh;->l:Ljava/lang/Object;

    .line 34
    .line 35
    check-cast p0, Lmg;

    .line 36
    .line 37
    invoke-virtual {p0}, Lmg;->b()Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    new-instance v0, Lpf0;

    .line 42
    .line 43
    const-string v1, "Failed to init text recognizer "

    .line 44
    .line 45
    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    invoke-direct {v0, p0, p1}, Lpf0;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 50
    .line 51
    .line 52
    throw v0

    .line 53
    :cond_1
    :goto_0
    iget v1, p1, Lk50;->d:I

    .line 54
    .line 55
    iget v3, p1, Lk50;->b:I

    .line 56
    .line 57
    iget v4, p1, Lk50;->c:I

    .line 58
    .line 59
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 60
    .line 61
    .line 62
    move-result-wide v5

    .line 63
    iget v7, p1, Lk50;->d:I

    .line 64
    .line 65
    const/4 v8, -0x1

    .line 66
    const/4 v9, 0x3

    .line 67
    const/4 v10, 0x0

    .line 68
    if-eq v7, v8, :cond_4

    .line 69
    .line 70
    const/16 v8, 0x11

    .line 71
    .line 72
    if-eq v7, v8, :cond_3

    .line 73
    .line 74
    const/16 v8, 0x23

    .line 75
    .line 76
    if-eq v7, v8, :cond_2

    .line 77
    .line 78
    const p0, 0x32315659

    .line 79
    .line 80
    .line 81
    if-eq v7, p0, :cond_3

    .line 82
    .line 83
    new-instance p0, Lpf0;

    .line 84
    .line 85
    iget p1, p1, Lk50;->d:I

    .line 86
    .line 87
    const-string v0, "Unsupported image format: "

    .line 88
    .line 89
    invoke-static {p1, v0}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object p1

    .line 93
    invoke-direct {p0, p1, v9}, Lpf0;-><init>(Ljava/lang/String;I)V

    .line 94
    .line 95
    .line 96
    throw p0

    .line 97
    :cond_2
    new-instance p1, Lzh0;

    .line 98
    .line 99
    invoke-direct {p1, v10}, Lzh0;-><init>(Ljava/lang/Object;)V

    .line 100
    .line 101
    .line 102
    goto :goto_1

    .line 103
    :cond_3
    invoke-static {v10}, Lxa2;->f(Ljava/lang/Object;)V

    .line 104
    .line 105
    .line 106
    throw v10

    .line 107
    :cond_4
    iget-object p1, p1, Lk50;->a:Landroid/graphics/Bitmap;

    .line 108
    .line 109
    invoke-static {p1}, Lxa2;->f(Ljava/lang/Object;)V

    .line 110
    .line 111
    .line 112
    new-instance v7, Lzh0;

    .line 113
    .line 114
    invoke-direct {v7, p1}, Lzh0;-><init>(Ljava/lang/Object;)V

    .line 115
    .line 116
    .line 117
    move-object p1, v7

    .line 118
    :goto_1
    :try_start_1
    invoke-virtual {v0}, Ll61;->l()Landroid/os/Parcel;

    .line 119
    .line 120
    .line 121
    move-result-object v7

    .line 122
    sget v8, Lhx1;->a:I

    .line 123
    .line 124
    invoke-virtual {v7, p1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 125
    .line 126
    .line 127
    invoke-virtual {v7, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 128
    .line 129
    .line 130
    const/16 p1, 0x4f45

    .line 131
    .line 132
    invoke-static {v7, p1}, Lnb2;->k(Landroid/os/Parcel;I)I

    .line 133
    .line 134
    .line 135
    move-result p1

    .line 136
    const/4 v8, 0x4

    .line 137
    invoke-static {v7, v2, v8}, Lnb2;->j(Landroid/os/Parcel;II)V

    .line 138
    .line 139
    .line 140
    invoke-virtual {v7, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 141
    .line 142
    .line 143
    const/4 v1, 0x2

    .line 144
    invoke-static {v7, v1, v8}, Lnb2;->j(Landroid/os/Parcel;II)V

    .line 145
    .line 146
    .line 147
    invoke-virtual {v7, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 148
    .line 149
    .line 150
    invoke-static {v7, v9, v8}, Lnb2;->j(Landroid/os/Parcel;II)V

    .line 151
    .line 152
    .line 153
    invoke-virtual {v7, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 154
    .line 155
    .line 156
    invoke-static {v7, v8, v8}, Lnb2;->j(Landroid/os/Parcel;II)V

    .line 157
    .line 158
    .line 159
    const/4 v1, 0x0

    .line 160
    invoke-virtual {v7, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 161
    .line 162
    .line 163
    const/4 v1, 0x5

    .line 164
    const/16 v2, 0x8

    .line 165
    .line 166
    invoke-static {v7, v1, v2}, Lnb2;->j(Landroid/os/Parcel;II)V

    .line 167
    .line 168
    .line 169
    invoke-virtual {v7, v5, v6}, Landroid/os/Parcel;->writeLong(J)V

    .line 170
    .line 171
    .line 172
    invoke-static {v7, p1}, Lnb2;->l(Landroid/os/Parcel;I)V

    .line 173
    .line 174
    .line 175
    invoke-virtual {v0, v7, v9}, Ll61;->M(Landroid/os/Parcel;I)Landroid/os/Parcel;

    .line 176
    .line 177
    .line 178
    move-result-object p1

    .line 179
    sget-object v0, Liz2;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 180
    .line 181
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 182
    .line 183
    .line 184
    move-result v1

    .line 185
    if-nez v1, :cond_5

    .line 186
    .line 187
    goto :goto_2

    .line 188
    :cond_5
    invoke-interface {v0, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    .line 189
    .line 190
    .line 191
    move-result-object v0

    .line 192
    move-object v10, v0

    .line 193
    check-cast v10, Landroid/os/Parcelable;

    .line 194
    .line 195
    :goto_2
    check-cast v10, Liz2;

    .line 196
    .line 197
    invoke-virtual {p1}, Landroid/os/Parcel;->recycle()V

    .line 198
    .line 199
    .line 200
    new-instance p1, Lgx0;

    .line 201
    .line 202
    invoke-direct {p1, v10}, Lgx0;-><init>(Liz2;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    .line 203
    .line 204
    .line 205
    return-object p1

    .line 206
    :catch_1
    move-exception p1

    .line 207
    iget-object p0, p0, Ldh;->l:Ljava/lang/Object;

    .line 208
    .line 209
    check-cast p0, Lmg;

    .line 210
    .line 211
    invoke-virtual {p0}, Lmg;->b()Ljava/lang/String;

    .line 212
    .line 213
    .line 214
    move-result-object p0

    .line 215
    new-instance v0, Lpf0;

    .line 216
    .line 217
    const-string v1, "Failed to run text recognizer "

    .line 218
    .line 219
    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 220
    .line 221
    .line 222
    move-result-object p0

    .line 223
    invoke-direct {v0, p0, p1}, Lpf0;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 224
    .line 225
    .line 226
    throw v0
.end method

.method public f()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Ldh;->c:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object p0, p0, Ldh;->k:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Leu0;

    .line 8
    .line 9
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    const/4 p0, 0x0

    .line 13
    return p0

    .line 14
    :cond_0
    iget-object p0, p0, Ldh;->n:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast p0, Lxb0;

    .line 17
    .line 18
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    .line 20
    .line 21
    invoke-interface {p0}, Lxb0;->f()Z

    .line 22
    .line 23
    .line 24
    move-result p0

    .line 25
    return p0
.end method

.method public g()V
    .locals 13

    .line 1
    :catch_0
    :cond_0
    :goto_0
    iget-object v0, p0, Ldh;->k:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/util/LinkedList;

    .line 4
    .line 5
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_3

    .line 10
    .line 11
    iget-object v0, p0, Ldh;->m:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v0, Ljava/util/LinkedList;

    .line 14
    .line 15
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-nez v0, :cond_3

    .line 20
    .line 21
    iget-object v0, p0, Ldh;->k:Ljava/lang/Object;

    .line 22
    .line 23
    check-cast v0, Ljava/util/LinkedList;

    .line 24
    .line 25
    invoke-virtual {v0}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    check-cast v0, Ljava/lang/Integer;

    .line 30
    .line 31
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 32
    .line 33
    .line 34
    move-result v2

    .line 35
    :try_start_0
    iget-object v0, p0, Ldh;->n:Ljava/lang/Object;

    .line 36
    .line 37
    check-cast v0, Lgh;

    .line 38
    .line 39
    iget-object v0, v0, Lgh;->k:Lj7;

    .line 40
    .line 41
    iget-object v0, v0, Lj7;->b:Landroid/media/MediaCodec;

    .line 42
    .line 43
    invoke-virtual {v0, v2}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    .line 44
    .line 45
    .line 46
    move-result-object v0
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 47
    if-eqz v0, :cond_0

    .line 48
    .line 49
    iget-object v0, p0, Ldh;->m:Ljava/lang/Object;

    .line 50
    .line 51
    check-cast v0, Ljava/util/LinkedList;

    .line 52
    .line 53
    invoke-virtual {v0}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    check-cast v0, Lch;

    .line 58
    .line 59
    iget-object v1, v0, Lch;->a:Lorg/mozilla/gecko/media/Sample;

    .line 60
    .line 61
    iget-object v0, v1, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 62
    .line 63
    iget-wide v5, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 64
    .line 65
    iget v7, v0, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 66
    .line 67
    iget-object v4, v1, Lorg/mozilla/gecko/media/Sample;->j:Landroid/media/MediaCodec$CryptoInfo;

    .line 68
    .line 69
    invoke-virtual {v1}, Lorg/mozilla/gecko/media/Sample;->c()Z

    .line 70
    .line 71
    .line 72
    move-result v0

    .line 73
    const/4 v3, 0x0

    .line 74
    if-nez v0, :cond_1

    .line 75
    .line 76
    iget v0, v1, Lorg/mozilla/gecko/media/Sample;->c:I

    .line 77
    .line 78
    const/4 v8, -0x1

    .line 79
    if-eq v0, v8, :cond_1

    .line 80
    .line 81
    iget-object v0, v1, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 82
    .line 83
    iget v0, v0, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 84
    .line 85
    iget-object v8, p0, Ldh;->n:Ljava/lang/Object;

    .line 86
    .line 87
    check-cast v8, Lgh;

    .line 88
    .line 89
    iget-object v8, v8, Lgh;->k:Lj7;

    .line 90
    .line 91
    iget-object v8, v8, Lj7;->b:Landroid/media/MediaCodec;

    .line 92
    .line 93
    invoke-virtual {v8, v2}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    .line 94
    .line 95
    .line 96
    move-result-object v8

    .line 97
    :try_start_1
    iget-object v9, p0, Ldh;->n:Ljava/lang/Object;

    .line 98
    .line 99
    check-cast v9, Lgh;

    .line 100
    .line 101
    iget-object v9, v9, Lgh;->o:Lv13;

    .line 102
    .line 103
    iget v10, v1, Lorg/mozilla/gecko/media/Sample;->c:I

    .line 104
    .line 105
    iget-object v9, v9, Lv13;->a:Ljava/lang/Object;

    .line 106
    .line 107
    check-cast v9, Lmq0;

    .line 108
    .line 109
    invoke-static {v9, v10}, Lmq0;->a(Lmq0;I)Lorg/mozilla/gecko/media/SampleBuffer;

    .line 110
    .line 111
    .line 112
    move-result-object v9

    .line 113
    iget-object v10, v1, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 114
    .line 115
    iget v10, v10, Landroid/media/MediaCodec$BufferInfo;->offset:I

    .line 116
    .line 117
    invoke-virtual {v9, v8, v10, v0}, Lorg/mozilla/gecko/media/SampleBuffer;->writeToByteBuffer(Ljava/nio/ByteBuffer;II)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 118
    .line 119
    .line 120
    move v3, v0

    .line 121
    goto :goto_1

    .line 122
    :catch_1
    move-exception v0

    .line 123
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 124
    .line 125
    .line 126
    :goto_1
    iget-object v0, p0, Ldh;->n:Ljava/lang/Object;

    .line 127
    .line 128
    check-cast v0, Lgh;

    .line 129
    .line 130
    iget-object v0, v0, Lgh;->o:Lv13;

    .line 131
    .line 132
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 133
    .line 134
    .line 135
    const/4 v8, 0x0

    .line 136
    iput-object v8, v1, Lorg/mozilla/gecko/media/Sample;->j:Landroid/media/MediaCodec$CryptoInfo;

    .line 137
    .line 138
    iget-object v0, v0, Lv13;->a:Ljava/lang/Object;

    .line 139
    .line 140
    check-cast v0, Lmq0;

    .line 141
    .line 142
    invoke-static {v0, v1}, Lmq0;->c(Lmq0;Lorg/mozilla/gecko/media/Sample;)V

    .line 143
    .line 144
    .line 145
    :cond_1
    if-eqz v4, :cond_2

    .line 146
    .line 147
    if-lez v3, :cond_2

    .line 148
    .line 149
    :try_start_2
    iget-object v0, p0, Ldh;->n:Ljava/lang/Object;

    .line 150
    .line 151
    check-cast v0, Lgh;

    .line 152
    .line 153
    iget-object v0, v0, Lgh;->k:Lj7;

    .line 154
    .line 155
    iget-object v1, v0, Lj7;->b:Landroid/media/MediaCodec;

    .line 156
    .line 157
    const/4 v3, 0x0

    .line 158
    invoke-virtual/range {v1 .. v7}, Landroid/media/MediaCodec;->queueSecureInputBuffer(IILandroid/media/MediaCodec$CryptoInfo;JI)V

    .line 159
    .line 160
    .line 161
    goto :goto_2

    .line 162
    :catch_2
    move-exception v0

    .line 163
    goto :goto_3

    .line 164
    :catch_3
    move-exception v0

    .line 165
    goto :goto_4

    .line 166
    :cond_2
    iget-object v0, p0, Ldh;->n:Ljava/lang/Object;

    .line 167
    .line 168
    check-cast v0, Lgh;

    .line 169
    .line 170
    iget-object v1, v0, Lgh;->k:Lj7;

    .line 171
    .line 172
    move v4, v2

    .line 173
    move-wide v11, v5

    .line 174
    move v5, v3

    .line 175
    move-wide v2, v11

    .line 176
    move v6, v7

    .line 177
    invoke-virtual/range {v1 .. v6}, Lj7;->e(JIII)V

    .line 178
    .line 179
    .line 180
    move-wide v5, v2

    .line 181
    :goto_2
    iget-object v0, p0, Ldh;->n:Ljava/lang/Object;

    .line 182
    .line 183
    check-cast v0, Lgh;

    .line 184
    .line 185
    iget-object v0, v0, Lgh;->c:Lb30;

    .line 186
    .line 187
    invoke-interface {v0, v5, v6}, Lb30;->w(J)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 188
    .line 189
    .line 190
    goto/16 :goto_0

    .line 191
    .line 192
    :goto_3
    iget-object p0, p0, Ldh;->n:Ljava/lang/Object;

    .line 193
    .line 194
    check-cast p0, Lgh;

    .line 195
    .line 196
    invoke-virtual {p0, v0}, Lgh;->i(Ljava/lang/Exception;)V

    .line 197
    .line 198
    .line 199
    return-void

    .line 200
    :goto_4
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 201
    .line 202
    .line 203
    goto/16 :goto_0

    .line 204
    .line 205
    :cond_3
    :try_start_3
    iget-object v0, p0, Ldh;->m:Ljava/lang/Object;

    .line 206
    .line 207
    check-cast v0, Ljava/util/LinkedList;

    .line 208
    .line 209
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 210
    .line 211
    .line 212
    move-result-object v0

    .line 213
    :cond_4
    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 214
    .line 215
    .line 216
    move-result v1

    .line 217
    if-eqz v1, :cond_5

    .line 218
    .line 219
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 220
    .line 221
    .line 222
    move-result-object v1

    .line 223
    check-cast v1, Lch;

    .line 224
    .line 225
    iget-boolean v2, v1, Lch;->b:Z

    .line 226
    .line 227
    if-nez v2, :cond_4

    .line 228
    .line 229
    const/4 v2, 0x1

    .line 230
    iput-boolean v2, v1, Lch;->b:Z

    .line 231
    .line 232
    iget-object v2, p0, Ldh;->n:Ljava/lang/Object;

    .line 233
    .line 234
    check-cast v2, Lgh;

    .line 235
    .line 236
    iget-object v2, v2, Lgh;->c:Lb30;

    .line 237
    .line 238
    iget-object v1, v1, Lch;->a:Lorg/mozilla/gecko/media/Sample;

    .line 239
    .line 240
    iget-object v1, v1, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 241
    .line 242
    iget-wide v3, v1, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 243
    .line 244
    invoke-interface {v2, v3, v4}, Lb30;->e(J)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_4

    .line 245
    .line 246
    .line 247
    goto :goto_5

    .line 248
    :catch_4
    move-exception v0

    .line 249
    move-object p0, v0

    .line 250
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 251
    .line 252
    .line 253
    :cond_5
    return-void
.end method

.method public h(Lqo0;)V
    .locals 2

    .line 1
    invoke-interface {p1}, Lqo0;->k()Lxb0;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz v0, :cond_1

    .line 6
    .line 7
    iget-object v1, p0, Ldh;->n:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v1, Lxb0;

    .line 10
    .line 11
    if-eq v0, v1, :cond_1

    .line 12
    .line 13
    if-nez v1, :cond_0

    .line 14
    .line 15
    iput-object v0, p0, Ldh;->n:Ljava/lang/Object;

    .line 16
    .line 17
    iput-object p1, p0, Ldh;->m:Ljava/lang/Object;

    .line 18
    .line 19
    iget-object p0, p0, Ldh;->k:Ljava/lang/Object;

    .line 20
    .line 21
    check-cast p0, Leu0;

    .line 22
    .line 23
    iget-object p0, p0, Leu0;->m:Lfk0;

    .line 24
    .line 25
    check-cast v0, Lac0;

    .line 26
    .line 27
    invoke-virtual {v0, p0}, Lac0;->l(Lfk0;)V

    .line 28
    .line 29
    .line 30
    return-void

    .line 31
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 32
    .line 33
    const-string p1, "Multiple renderer media clocks enabled."

    .line 34
    .line 35
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    new-instance p1, Lzt;

    .line 39
    .line 40
    const/4 v0, 0x2

    .line 41
    const/16 v1, 0x3e8

    .line 42
    .line 43
    invoke-direct {p1, v0, p0, v1}, Lzt;-><init>(ILjava/lang/Exception;I)V

    .line 44
    .line 45
    .line 46
    throw p1

    .line 47
    :cond_1
    return-void
.end method

.method public i()Lfk0;
    .locals 1

    .line 1
    iget-object v0, p0, Ldh;->n:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lxb0;

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    invoke-interface {v0}, Lxb0;->i()Lfk0;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0

    .line 12
    :cond_0
    iget-object p0, p0, Ldh;->k:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast p0, Leu0;

    .line 15
    .line 16
    iget-object p0, p0, Leu0;->m:Lfk0;

    .line 17
    .line 18
    return-object p0
.end method

.method public j(Lorg/mozilla/gecko/media/Sample;)V
    .locals 3

    .line 1
    iget-object v0, p0, Ldh;->n:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lgh;

    .line 4
    .line 5
    iget-object v1, p0, Ldh;->m:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Ljava/util/LinkedList;

    .line 8
    .line 9
    new-instance v2, Lch;

    .line 10
    .line 11
    invoke-direct {v2, p1}, Lch;-><init>(Lorg/mozilla/gecko/media/Sample;)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {v1, v2}, Ljava/util/LinkedList;->offer(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result p1

    .line 18
    if-nez p1, :cond_0

    .line 19
    .line 20
    new-instance p0, Ljava/lang/Exception;

    .line 21
    .line 22
    const-string p1, "FAIL: input sample queue is full"

    .line 23
    .line 24
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0, p0}, Lgh;->i(Ljava/lang/Exception;)V

    .line 28
    .line 29
    .line 30
    return-void

    .line 31
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ldh;->g()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 32
    .line 33
    .line 34
    return-void

    .line 35
    :catch_0
    move-exception p0

    .line 36
    invoke-virtual {v0, p0}, Lgh;->i(Ljava/lang/Exception;)V

    .line 37
    .line 38
    .line 39
    return-void
.end method

.method public declared-synchronized k()V
    .locals 4

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Ldh;->m:Ljava/lang/Object;

    .line 3
    .line 4
    check-cast v0, Ljava/util/LinkedList;

    .line 5
    .line 6
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    const/4 v2, 0x0

    .line 15
    if-eqz v1, :cond_1

    .line 16
    .line 17
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    check-cast v1, Lch;

    .line 22
    .line 23
    iget-object v3, v1, Lch;->a:Lorg/mozilla/gecko/media/Sample;

    .line 24
    .line 25
    invoke-virtual {v3}, Lorg/mozilla/gecko/media/Sample;->c()Z

    .line 26
    .line 27
    .line 28
    move-result v3

    .line 29
    if-nez v3, :cond_0

    .line 30
    .line 31
    iget-object v3, p0, Ldh;->n:Ljava/lang/Object;

    .line 32
    .line 33
    check-cast v3, Lgh;

    .line 34
    .line 35
    iget-object v3, v3, Lgh;->o:Lv13;

    .line 36
    .line 37
    iget-object v1, v1, Lch;->a:Lorg/mozilla/gecko/media/Sample;

    .line 38
    .line 39
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 40
    .line 41
    .line 42
    iput-object v2, v1, Lorg/mozilla/gecko/media/Sample;->j:Landroid/media/MediaCodec$CryptoInfo;

    .line 43
    .line 44
    iget-object v2, v3, Lv13;->a:Ljava/lang/Object;

    .line 45
    .line 46
    check-cast v2, Lmq0;

    .line 47
    .line 48
    invoke-static {v2, v1}, Lmq0;->c(Lmq0;Lorg/mozilla/gecko/media/Sample;)V

    .line 49
    .line 50
    .line 51
    goto :goto_0

    .line 52
    :catchall_0
    move-exception v0

    .line 53
    goto :goto_2

    .line 54
    :cond_1
    iget-object v0, p0, Ldh;->m:Ljava/lang/Object;

    .line 55
    .line 56
    check-cast v0, Ljava/util/LinkedList;

    .line 57
    .line 58
    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    .line 59
    .line 60
    .line 61
    iget-object v0, p0, Ldh;->l:Ljava/lang/Object;

    .line 62
    .line 63
    check-cast v0, Ljava/util/LinkedList;

    .line 64
    .line 65
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 70
    .line 71
    .line 72
    move-result v1

    .line 73
    if-eqz v1, :cond_2

    .line 74
    .line 75
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object v1

    .line 79
    check-cast v1, Lorg/mozilla/gecko/media/Sample;

    .line 80
    .line 81
    iget-object v3, p0, Ldh;->n:Ljava/lang/Object;

    .line 82
    .line 83
    check-cast v3, Lgh;

    .line 84
    .line 85
    iget-object v3, v3, Lgh;->o:Lv13;

    .line 86
    .line 87
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 88
    .line 89
    .line 90
    iput-object v2, v1, Lorg/mozilla/gecko/media/Sample;->j:Landroid/media/MediaCodec$CryptoInfo;

    .line 91
    .line 92
    iget-object v3, v3, Lv13;->a:Ljava/lang/Object;

    .line 93
    .line 94
    check-cast v3, Lmq0;

    .line 95
    .line 96
    invoke-static {v3, v1}, Lmq0;->c(Lmq0;Lorg/mozilla/gecko/media/Sample;)V

    .line 97
    .line 98
    .line 99
    goto :goto_1

    .line 100
    :cond_2
    iget-object v0, p0, Ldh;->l:Ljava/lang/Object;

    .line 101
    .line 102
    check-cast v0, Ljava/util/LinkedList;

    .line 103
    .line 104
    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    .line 105
    .line 106
    .line 107
    iget-object v0, p0, Ldh;->k:Ljava/lang/Object;

    .line 108
    .line 109
    check-cast v0, Ljava/util/LinkedList;

    .line 110
    .line 111
    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 112
    .line 113
    .line 114
    monitor-exit p0

    .line 115
    return-void

    .line 116
    :goto_2
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 117
    throw v0
.end method

.method public l(Lfk0;)V
    .locals 1

    .line 1
    iget-object v0, p0, Ldh;->n:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lxb0;

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    invoke-interface {v0, p1}, Lxb0;->l(Lfk0;)V

    .line 8
    .line 9
    .line 10
    iget-object p1, p0, Ldh;->n:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast p1, Lxb0;

    .line 13
    .line 14
    invoke-interface {p1}, Lxb0;->i()Lfk0;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    :cond_0
    iget-object p0, p0, Ldh;->k:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast p0, Leu0;

    .line 21
    .line 22
    invoke-virtual {p0, p1}, Leu0;->l(Lfk0;)V

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public m()J
    .locals 2

    .line 1
    iget-boolean v0, p0, Ldh;->c:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object p0, p0, Ldh;->k:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Leu0;

    .line 8
    .line 9
    invoke-virtual {p0}, Leu0;->m()J

    .line 10
    .line 11
    .line 12
    move-result-wide v0

    .line 13
    return-wide v0

    .line 14
    :cond_0
    iget-object p0, p0, Ldh;->n:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast p0, Lxb0;

    .line 17
    .line 18
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    .line 20
    .line 21
    invoke-interface {p0}, Lxb0;->m()J

    .line 22
    .line 23
    .line 24
    move-result-wide v0

    .line 25
    return-wide v0
.end method

.method public zzb()V
    .locals 14

    .line 1
    iget-object v0, p0, Ldh;->m:Ljava/lang/Object;

    .line 2
    .line 3
    move-object v1, v0

    .line 4
    check-cast v1, Ldy2;

    .line 5
    .line 6
    iget-object v0, p0, Ldh;->k:Ljava/lang/Object;

    .line 7
    .line 8
    move-object v2, v0

    .line 9
    check-cast v2, Landroid/content/Context;

    .line 10
    .line 11
    iget-object v0, p0, Ldh;->l:Ljava/lang/Object;

    .line 12
    .line 13
    move-object v3, v0

    .line 14
    check-cast v3, Lmg;

    .line 15
    .line 16
    iget-object v0, p0, Ldh;->n:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast v0, Lvy2;

    .line 19
    .line 20
    if-eqz v0, :cond_0

    .line 21
    .line 22
    return-void

    .line 23
    :cond_0
    const/4 v4, 0x1

    .line 24
    :try_start_0
    invoke-virtual {v3}, Lmg;->a()Z

    .line 25
    .line 26
    .line 27
    move-result v0
    :try_end_0
    .catch Ljr; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 28
    const/4 v5, 0x0

    .line 29
    const-string v6, "com.google.mlkit.vision.text.aidls.ITextRecognizerCreator"

    .line 30
    .line 31
    const-string v7, "com.google.mlkit.dynamite.text.chinese"

    .line 32
    .line 33
    const-string v8, "com.google.android.gms.mlkit_ocr_chinese"

    .line 34
    .line 35
    const-string v9, "DecoupledTextDelegate"

    .line 36
    .line 37
    if-eqz v0, :cond_4

    .line 38
    .line 39
    :try_start_1
    const-string v0, "Start loading thick OCR module."

    .line 40
    .line 41
    invoke-static {v9, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 42
    .line 43
    .line 44
    sget-object v0, Lmr;->c:Ltm2;

    .line 45
    .line 46
    invoke-virtual {v3}, Lmg;->a()Z

    .line 47
    .line 48
    .line 49
    move-result v9

    .line 50
    if-eq v4, v9, :cond_1

    .line 51
    .line 52
    move-object v7, v8

    .line 53
    :cond_1
    invoke-static {v2, v0, v7}, Lmr;->c(Landroid/content/Context;Llr;Ljava/lang/String;)Lmr;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    const-string v7, "com.google.mlkit.vision.text.bundled.common.BundledTextRecognizerCreator"

    .line 58
    .line 59
    invoke-virtual {v0, v7}, Lmr;->b(Ljava/lang/String;)Landroid/os/IBinder;

    .line 60
    .line 61
    .line 62
    move-result-object v0

    .line 63
    sget v7, Lxy2;->j:I

    .line 64
    .line 65
    if-nez v0, :cond_2

    .line 66
    .line 67
    goto :goto_0

    .line 68
    :cond_2
    invoke-interface {v0, v6}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    .line 69
    .line 70
    .line 71
    move-result-object v5

    .line 72
    instance-of v7, v5, Lyy2;

    .line 73
    .line 74
    if-eqz v7, :cond_3

    .line 75
    .line 76
    check-cast v5, Lyy2;

    .line 77
    .line 78
    goto :goto_0

    .line 79
    :cond_3
    new-instance v5, Lwy2;

    .line 80
    .line 81
    invoke-direct {v5, v0, v6, v4}, Ll61;-><init>(Landroid/os/IBinder;Ljava/lang/String;I)V

    .line 82
    .line 83
    .line 84
    :goto_0
    new-instance v0, Lzh0;

    .line 85
    .line 86
    invoke-direct {v0, v2}, Lzh0;-><init>(Ljava/lang/Object;)V

    .line 87
    .line 88
    .line 89
    new-instance v6, Llz2;

    .line 90
    .line 91
    const-string v7, "taser_tflite_gocrchinese_and_latin_mbv2_aksara_layout_gcn_mobile"

    .line 92
    .line 93
    const-string v8, "optional-module-text-chinese"

    .line 94
    .line 95
    const-string v12, "zh"

    .line 96
    .line 97
    const/4 v9, 0x0

    .line 98
    const/4 v13, 0x0

    .line 99
    const/4 v10, 0x1

    .line 100
    const/4 v11, 0x2

    .line 101
    invoke-direct/range {v6 .. v13}, Llz2;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;Z)V

    .line 102
    .line 103
    .line 104
    check-cast v5, Lwy2;

    .line 105
    .line 106
    invoke-virtual {v5, v0, v6}, Lwy2;->P(Lzh0;Llz2;)Lvy2;

    .line 107
    .line 108
    .line 109
    move-result-object v0

    .line 110
    goto :goto_2

    .line 111
    :catch_0
    move-exception v0

    .line 112
    move-object p0, v0

    .line 113
    goto :goto_3

    .line 114
    :catch_1
    move-exception v0

    .line 115
    goto/16 :goto_4

    .line 116
    .line 117
    :cond_4
    const-string v0, "Start loading thin OCR module."

    .line 118
    .line 119
    invoke-static {v9, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    .line 121
    .line 122
    sget-object v0, Lmr;->b:Luf0;

    .line 123
    .line 124
    invoke-virtual {v3}, Lmg;->a()Z

    .line 125
    .line 126
    .line 127
    move-result v9

    .line 128
    if-eq v4, v9, :cond_5

    .line 129
    .line 130
    move-object v7, v8

    .line 131
    :cond_5
    invoke-static {v2, v0, v7}, Lmr;->c(Landroid/content/Context;Llr;Ljava/lang/String;)Lmr;

    .line 132
    .line 133
    .line 134
    move-result-object v0

    .line 135
    const-string v7, "com.google.android.gms.vision.text.mlkit.TextRecognizerCreator"

    .line 136
    .line 137
    invoke-virtual {v0, v7}, Lmr;->b(Ljava/lang/String;)Landroid/os/IBinder;

    .line 138
    .line 139
    .line 140
    move-result-object v0

    .line 141
    sget v7, Lxy2;->j:I

    .line 142
    .line 143
    if-nez v0, :cond_6

    .line 144
    .line 145
    goto :goto_1

    .line 146
    :cond_6
    invoke-interface {v0, v6}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    .line 147
    .line 148
    .line 149
    move-result-object v5

    .line 150
    instance-of v7, v5, Lyy2;

    .line 151
    .line 152
    if-eqz v7, :cond_7

    .line 153
    .line 154
    check-cast v5, Lyy2;

    .line 155
    .line 156
    goto :goto_1

    .line 157
    :cond_7
    new-instance v5, Lwy2;

    .line 158
    .line 159
    invoke-direct {v5, v0, v6, v4}, Ll61;-><init>(Landroid/os/IBinder;Ljava/lang/String;I)V

    .line 160
    .line 161
    .line 162
    :goto_1
    new-instance v0, Lzh0;

    .line 163
    .line 164
    invoke-direct {v0, v2}, Lzh0;-><init>(Ljava/lang/Object;)V

    .line 165
    .line 166
    .line 167
    new-instance v6, Llz2;

    .line 168
    .line 169
    const-string v7, "taser_tflite_gocrchinese_and_latin_mbv2_aksara_layout_gcn_mobile"

    .line 170
    .line 171
    const-string v8, "optional-module-text-chinese"

    .line 172
    .line 173
    const-string v12, "zh"

    .line 174
    .line 175
    const/4 v9, 0x0

    .line 176
    const/4 v13, 0x0

    .line 177
    const/4 v10, 0x1

    .line 178
    const/4 v11, 0x2

    .line 179
    invoke-direct/range {v6 .. v13}, Llz2;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;Z)V

    .line 180
    .line 181
    .line 182
    check-cast v5, Lwy2;

    .line 183
    .line 184
    invoke-virtual {v5, v0, v6}, Lwy2;->P(Lzh0;Llz2;)Lvy2;

    .line 185
    .line 186
    .line 187
    move-result-object v0

    .line 188
    :goto_2
    iput-object v0, p0, Ldh;->n:Ljava/lang/Object;

    .line 189
    .line 190
    invoke-virtual {v3}, Lmg;->a()Z

    .line 191
    .line 192
    .line 193
    move-result v0

    .line 194
    sget-object v5, Ltp2;->j:Ltp2;

    .line 195
    .line 196
    new-instance v6, Luv;

    .line 197
    .line 198
    invoke-direct {v6, v0, v5}, Luv;-><init>(ZLtp2;)V

    .line 199
    .line 200
    .line 201
    sget-object v0, Lup2;->r:Lup2;

    .line 202
    .line 203
    invoke-virtual {v1, v6, v0}, Ldy2;->b(Lcy2;Lup2;)V
    :try_end_1
    .catch Ljr; {:try_start_1 .. :try_end_1} :catch_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    .line 204
    .line 205
    .line 206
    return-void

    .line 207
    :goto_3
    invoke-virtual {v3}, Lmg;->a()Z

    .line 208
    .line 209
    .line 210
    move-result v0

    .line 211
    new-instance v2, Luv;

    .line 212
    .line 213
    sget-object v4, Ltp2;->m:Ltp2;

    .line 214
    .line 215
    invoke-direct {v2, v0, v4}, Luv;-><init>(ZLtp2;)V

    .line 216
    .line 217
    .line 218
    sget-object v0, Lup2;->r:Lup2;

    .line 219
    .line 220
    invoke-virtual {v1, v2, v0}, Ldy2;->b(Lcy2;Lup2;)V

    .line 221
    .line 222
    .line 223
    invoke-virtual {v3}, Lmg;->b()Ljava/lang/String;

    .line 224
    .line 225
    .line 226
    move-result-object v0

    .line 227
    new-instance v1, Lpf0;

    .line 228
    .line 229
    const-string v2, "Failed to create text recognizer "

    .line 230
    .line 231
    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 232
    .line 233
    .line 234
    move-result-object v0

    .line 235
    invoke-direct {v1, v0, p0}, Lpf0;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 236
    .line 237
    .line 238
    throw v1

    .line 239
    :goto_4
    invoke-virtual {v3}, Lmg;->a()Z

    .line 240
    .line 241
    .line 242
    move-result v5

    .line 243
    new-instance v6, Luv;

    .line 244
    .line 245
    sget-object v7, Ltp2;->l:Ltp2;

    .line 246
    .line 247
    invoke-direct {v6, v5, v7}, Luv;-><init>(ZLtp2;)V

    .line 248
    .line 249
    .line 250
    sget-object v5, Lup2;->r:Lup2;

    .line 251
    .line 252
    invoke-virtual {v1, v6, v5}, Ldy2;->b(Lcy2;Lup2;)V

    .line 253
    .line 254
    .line 255
    invoke-virtual {v3}, Lmg;->a()Z

    .line 256
    .line 257
    .line 258
    move-result v1

    .line 259
    if-nez v1, :cond_a

    .line 260
    .line 261
    iget-boolean v0, p0, Ldh;->j:Z

    .line 262
    .line 263
    if-nez v0, :cond_9

    .line 264
    .line 265
    invoke-virtual {v3}, Lmg;->a()Z

    .line 266
    .line 267
    .line 268
    move-result v0

    .line 269
    if-eqz v0, :cond_8

    .line 270
    .line 271
    sget-object v0, Lsi0;->a:[Lhv;

    .line 272
    .line 273
    goto :goto_5

    .line 274
    :cond_8
    sget-object v0, Lsi0;->b:Lhv;

    .line 275
    .line 276
    filled-new-array {v0}, [Lhv;

    .line 277
    .line 278
    .line 279
    move-result-object v0

    .line 280
    :goto_5
    invoke-static {v2, v0}, Lsi0;->b(Landroid/content/Context;[Lhv;)V

    .line 281
    .line 282
    .line 283
    iput-boolean v4, p0, Ldh;->j:Z

    .line 284
    .line 285
    :cond_9
    new-instance p0, Lpf0;

    .line 286
    .line 287
    const-string v0, "Waiting for the text optional module to be downloaded. Please wait."

    .line 288
    .line 289
    const/16 v1, 0xe

    .line 290
    .line 291
    invoke-direct {p0, v0, v1}, Lpf0;-><init>(Ljava/lang/String;I)V

    .line 292
    .line 293
    .line 294
    throw p0

    .line 295
    :cond_a
    new-instance p0, Lpf0;

    .line 296
    .line 297
    invoke-virtual {v3}, Lmg;->b()Ljava/lang/String;

    .line 298
    .line 299
    .line 300
    move-result-object v1

    .line 301
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 302
    .line 303
    .line 304
    move-result-object v2

    .line 305
    new-instance v3, Ljava/lang/StringBuilder;

    .line 306
    .line 307
    const-string v4, "Failed to load text module "

    .line 308
    .line 309
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 310
    .line 311
    .line 312
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 313
    .line 314
    .line 315
    const-string v1, ". "

    .line 316
    .line 317
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 318
    .line 319
    .line 320
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 321
    .line 322
    .line 323
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 324
    .line 325
    .line 326
    move-result-object v1

    .line 327
    invoke-direct {p0, v1, v0}, Lpf0;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 328
    .line 329
    .line 330
    throw p0
.end method
