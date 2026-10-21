.class public final Lm3;
.super Landroid/os/Handler;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final synthetic c:I


# instance fields
.field public final synthetic a:I

.field public b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>()V
    .locals 1

    .line 10
    const/4 v0, 0x0

    iput v0, p0, Lm3;->a:I

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method public constructor <init>(Li7;Landroid/os/Looper;Lor1;)V
    .locals 0

    .line 1
    const/4 p1, 0x1

    .line 2
    iput p1, p0, Lm3;->a:I

    .line 3
    .line 4
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 5
    .line 6
    .line 7
    iput-object p3, p0, Lm3;->b:Ljava/lang/Object;

    .line 8
    .line 9
    return-void
.end method

.method public constructor <init>(Lq7;Landroid/os/Looper;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Lm3;->a:I

    .line 11
    iput-object p1, p0, Lm3;->b:Ljava/lang/Object;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method

.method private final a(Landroid/os/Message;)V
    .locals 6

    .line 1
    iget v0, p1, Landroid/os/Message;->what:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x1

    .line 5
    if-eq v0, v2, :cond_6

    .line 6
    .line 7
    const/4 v2, 0x2

    .line 8
    if-eq v0, v2, :cond_3

    .line 9
    .line 10
    const/4 v1, 0x3

    .line 11
    if-eq v0, v1, :cond_1

    .line 12
    .line 13
    const/4 v1, 0x4

    .line 14
    if-eq v0, v1, :cond_0

    .line 15
    .line 16
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    :cond_0
    iget-object p0, p0, Lm3;->b:Ljava/lang/Object;

    .line 21
    .line 22
    check-cast p0, Lor1;

    .line 23
    .line 24
    iget p1, p1, Landroid/os/Message;->arg1:I

    .line 25
    .line 26
    iget-object p0, p0, Lor1;->j:Ljava/lang/Object;

    .line 27
    .line 28
    check-cast p0, Lgh;

    .line 29
    .line 30
    new-instance v0, Ljava/lang/Exception;

    .line 31
    .line 32
    const-string v1, "codec error:"

    .line 33
    .line 34
    invoke-static {p1, v1}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    invoke-direct {v0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    invoke-virtual {p0, v0}, Lgh;->i(Ljava/lang/Exception;)V

    .line 42
    .line 43
    .line 44
    return-void

    .line 45
    :cond_1
    iget-object p0, p0, Lm3;->b:Ljava/lang/Object;

    .line 46
    .line 47
    check-cast p0, Lor1;

    .line 48
    .line 49
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 50
    .line 51
    check-cast p1, Landroid/media/MediaFormat;

    .line 52
    .line 53
    iget-object p0, p0, Lor1;->j:Ljava/lang/Object;

    .line 54
    .line 55
    check-cast p0, Lgh;

    .line 56
    .line 57
    iget-object v0, p0, Lgh;->m:Lfh;

    .line 58
    .line 59
    monitor-enter v0

    .line 60
    :try_start_0
    iget-boolean p0, v0, Lfh;->d:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 61
    .line 62
    if-eqz p0, :cond_2

    .line 63
    .line 64
    monitor-exit v0

    .line 65
    goto :goto_3

    .line 66
    :cond_2
    :try_start_1
    iget-object p0, v0, Lfh;->e:Lgh;

    .line 67
    .line 68
    iget-object p0, p0, Lgh;->c:Lb30;

    .line 69
    .line 70
    new-instance v1, Lmw;

    .line 71
    .line 72
    invoke-direct {v1, p1}, Lmw;-><init>(Landroid/media/MediaFormat;)V

    .line 73
    .line 74
    .line 75
    invoke-interface {p0, v1}, Lb30;->y(Lmw;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 76
    .line 77
    .line 78
    goto :goto_0

    .line 79
    :catchall_0
    move-exception p0

    .line 80
    goto :goto_1

    .line 81
    :catch_0
    move-exception p0

    .line 82
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 83
    .line 84
    .line 85
    :goto_0
    monitor-exit v0

    .line 86
    goto :goto_3

    .line 87
    :goto_1
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 88
    throw p0

    .line 89
    :cond_3
    iget-object p0, p0, Lm3;->b:Ljava/lang/Object;

    .line 90
    .line 91
    check-cast p0, Lor1;

    .line 92
    .line 93
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 94
    .line 95
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 96
    .line 97
    check-cast p1, Landroid/media/MediaCodec$BufferInfo;

    .line 98
    .line 99
    iget-object p0, p0, Lor1;->j:Ljava/lang/Object;

    .line 100
    .line 101
    check-cast p0, Lgh;

    .line 102
    .line 103
    iget-object v3, p0, Lgh;->m:Lfh;

    .line 104
    .line 105
    monitor-enter v3

    .line 106
    :try_start_4
    iget-boolean p0, v3, Lfh;->d:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 107
    .line 108
    if-nez p0, :cond_5

    .line 109
    .line 110
    :try_start_5
    iget-object p0, v3, Lfh;->e:Lgh;

    .line 111
    .line 112
    iget-object p0, p0, Lgh;->k:Lj7;

    .line 113
    .line 114
    iget-object p0, p0, Lj7;->b:Landroid/media/MediaCodec;

    .line 115
    .line 116
    invoke-virtual {p0, v0}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    .line 117
    .line 118
    .line 119
    move-result-object p0

    .line 120
    if-nez p0, :cond_4

    .line 121
    .line 122
    iget-boolean p0, v3, Lfh;->a:Z
    :try_end_5
    .catch Ljava/lang/IllegalStateException; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 123
    .line 124
    if-eqz p0, :cond_5

    .line 125
    .line 126
    :cond_4
    :try_start_6
    invoke-virtual {v3, v0, p1}, Lfh;->c(ILandroid/media/MediaCodec$BufferInfo;)Lorg/mozilla/gecko/media/Sample;

    .line 127
    .line 128
    .line 129
    move-result-object p0

    .line 130
    iget-object v2, v3, Lfh;->c:Ljava/util/LinkedList;

    .line 131
    .line 132
    new-instance v4, Leh;

    .line 133
    .line 134
    invoke-direct {v4, p0, v0}, Leh;-><init>(Lorg/mozilla/gecko/media/Sample;I)V

    .line 135
    .line 136
    .line 137
    invoke-virtual {v2, v4}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 138
    .line 139
    .line 140
    iget-object v2, v3, Lfh;->e:Lgh;

    .line 141
    .line 142
    iget-wide v4, v2, Lgh;->n:J

    .line 143
    .line 144
    iput-wide v4, p0, Lorg/mozilla/gecko/media/Sample;->session:J

    .line 145
    .line 146
    iget-object v2, v2, Lgh;->c:Lb30;

    .line 147
    .line 148
    invoke-interface {v2, p0}, Lb30;->B(Lorg/mozilla/gecko/media/Sample;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 149
    .line 150
    .line 151
    goto :goto_2

    .line 152
    :catchall_1
    move-exception p0

    .line 153
    goto :goto_4

    .line 154
    :catch_1
    move-exception p0

    .line 155
    :try_start_7
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 156
    .line 157
    .line 158
    iget-object p0, v3, Lfh;->e:Lgh;

    .line 159
    .line 160
    iget-object p0, p0, Lgh;->k:Lj7;

    .line 161
    .line 162
    iget-object p0, p0, Lj7;->b:Landroid/media/MediaCodec;

    .line 163
    .line 164
    invoke-virtual {p0, v0, v1}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 165
    .line 166
    .line 167
    :goto_2
    iget p0, p1, Landroid/media/MediaCodec$BufferInfo;->flags:I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 168
    .line 169
    monitor-exit v3

    .line 170
    goto :goto_3

    .line 171
    :catch_2
    :cond_5
    monitor-exit v3

    .line 172
    :goto_3
    return-void

    .line 173
    :goto_4
    :try_start_8
    monitor-exit v3
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 174
    throw p0

    .line 175
    :cond_6
    iget-object p0, p0, Lm3;->b:Ljava/lang/Object;

    .line 176
    .line 177
    check-cast p0, Lor1;

    .line 178
    .line 179
    iget p1, p1, Landroid/os/Message;->arg1:I

    .line 180
    .line 181
    iget-object p0, p0, Lor1;->j:Ljava/lang/Object;

    .line 182
    .line 183
    check-cast p0, Lgh;

    .line 184
    .line 185
    iget-object p0, p0, Lgh;->l:Ldh;

    .line 186
    .line 187
    monitor-enter p0

    .line 188
    :try_start_9
    iget-boolean v0, p0, Ldh;->j:Z
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 189
    .line 190
    if-nez v0, :cond_b

    .line 191
    .line 192
    :try_start_a
    iget-object v0, p0, Ldh;->n:Ljava/lang/Object;

    .line 193
    .line 194
    check-cast v0, Lgh;

    .line 195
    .line 196
    iget-object v0, v0, Lgh;->k:Lj7;

    .line 197
    .line 198
    iget-object v0, v0, Lj7;->b:Landroid/media/MediaCodec;

    .line 199
    .line 200
    invoke-virtual {v0, p1}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    .line 201
    .line 202
    .line 203
    move-result-object v0
    :try_end_a
    .catch Ljava/lang/IllegalStateException; {:try_start_a .. :try_end_a} :catch_3
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 204
    if-eqz v0, :cond_7

    .line 205
    .line 206
    move v1, v2

    .line 207
    :catch_3
    :cond_7
    if-nez v1, :cond_8

    .line 208
    .line 209
    goto :goto_7

    .line 210
    :cond_8
    :try_start_b
    iget-boolean v0, p0, Ldh;->c:Z

    .line 211
    .line 212
    if-nez v0, :cond_9

    .line 213
    .line 214
    iget-object v0, p0, Ldh;->n:Ljava/lang/Object;

    .line 215
    .line 216
    check-cast v0, Lgh;

    .line 217
    .line 218
    iget-object v0, v0, Lgh;->k:Lj7;

    .line 219
    .line 220
    iget-object v0, v0, Lj7;->b:Landroid/media/MediaCodec;

    .line 221
    .line 222
    invoke-virtual {v0, p1}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    .line 223
    .line 224
    .line 225
    move-result-object v0

    .line 226
    invoke-virtual {v0}, Ljava/nio/Buffer;->capacity()I

    .line 227
    .line 228
    .line 229
    move-result v0

    .line 230
    if-lez v0, :cond_9

    .line 231
    .line 232
    iget-object v1, p0, Ldh;->n:Ljava/lang/Object;

    .line 233
    .line 234
    check-cast v1, Lgh;

    .line 235
    .line 236
    iget-object v1, v1, Lgh;->o:Lv13;

    .line 237
    .line 238
    iget-object v1, v1, Lv13;->a:Ljava/lang/Object;

    .line 239
    .line 240
    check-cast v1, Lmq0;

    .line 241
    .line 242
    invoke-static {v1, v0}, Lmq0;->d(Lmq0;I)V

    .line 243
    .line 244
    .line 245
    iput-boolean v2, p0, Ldh;->c:Z

    .line 246
    .line 247
    goto :goto_5

    .line 248
    :catchall_2
    move-exception p1

    .line 249
    goto :goto_8

    .line 250
    :cond_9
    :goto_5
    iget-object v0, p0, Ldh;->k:Ljava/lang/Object;

    .line 251
    .line 252
    check-cast v0, Ljava/util/LinkedList;

    .line 253
    .line 254
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 255
    .line 256
    .line 257
    move-result-object p1

    .line 258
    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->offer(Ljava/lang/Object;)Z

    .line 259
    .line 260
    .line 261
    move-result p1

    .line 262
    if-eqz p1, :cond_a

    .line 263
    .line 264
    invoke-virtual {p0}, Ldh;->g()V

    .line 265
    .line 266
    .line 267
    goto :goto_6

    .line 268
    :cond_a
    iget-object p1, p0, Ldh;->n:Ljava/lang/Object;

    .line 269
    .line 270
    check-cast p1, Lgh;

    .line 271
    .line 272
    new-instance v0, Ljava/lang/Exception;

    .line 273
    .line 274
    const-string v1, "FAIL: input buffer queue is full"

    .line 275
    .line 276
    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 277
    .line 278
    .line 279
    invoke-virtual {p1, v0}, Lgh;->i(Ljava/lang/Exception;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    .line 280
    .line 281
    .line 282
    :goto_6
    monitor-exit p0

    .line 283
    return-void

    .line 284
    :cond_b
    :goto_7
    monitor-exit p0

    .line 285
    return-void

    .line 286
    :goto_8
    :try_start_c
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    .line 287
    throw p1
.end method


# virtual methods
.method public b(Landroid/os/Message;)V
    .locals 2

    .line 1
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {p0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    if-ne v0, v1, :cond_0

    .line 10
    .line 11
    invoke-virtual {p0, p1}, Lm3;->handleMessage(Landroid/os/Message;)V

    .line 12
    .line 13
    .line 14
    return-void

    .line 15
    :cond_0
    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public final handleMessage(Landroid/os/Message;)V
    .locals 10

    .line 1
    iget v0, p0, Lm3;->a:I

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    packed-switch v0, :pswitch_data_0

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lm3;->b:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lq7;

    .line 10
    .line 11
    iget v0, p1, Landroid/os/Message;->what:I

    .line 12
    .line 13
    const/4 v2, 0x0

    .line 14
    if-eq v0, v1, :cond_a

    .line 15
    .line 16
    const/4 v1, 0x2

    .line 17
    if-eq v0, v1, :cond_6

    .line 18
    .line 19
    const/4 v1, 0x3

    .line 20
    if-eq v0, v1, :cond_5

    .line 21
    .line 22
    const/4 v1, 0x4

    .line 23
    if-eq v0, v1, :cond_2

    .line 24
    .line 25
    iget-object v1, p0, Lq7;->d:Ljava/util/concurrent/atomic/AtomicReference;

    .line 26
    .line 27
    new-instance v3, Ljava/lang/IllegalStateException;

    .line 28
    .line 29
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    invoke-direct {v3, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    :cond_0
    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    move-result p0

    .line 40
    if-eqz p0, :cond_1

    .line 41
    .line 42
    goto/16 :goto_3

    .line 43
    .line 44
    :cond_1
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    if-eqz p0, :cond_0

    .line 49
    .line 50
    goto/16 :goto_3

    .line 51
    .line 52
    :cond_2
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 53
    .line 54
    check-cast p1, Landroid/os/Bundle;

    .line 55
    .line 56
    :try_start_0
    iget-object v0, p0, Lq7;->a:Landroid/media/MediaCodec;

    .line 57
    .line 58
    invoke-virtual {v0, p1}, Landroid/media/MediaCodec;->setParameters(Landroid/os/Bundle;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 59
    .line 60
    .line 61
    goto/16 :goto_3

    .line 62
    .line 63
    :catch_0
    move-exception v0

    .line 64
    move-object p1, v0

    .line 65
    iget-object v0, p0, Lq7;->d:Ljava/util/concurrent/atomic/AtomicReference;

    .line 66
    .line 67
    :cond_3
    invoke-virtual {v0, v2, p1}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 68
    .line 69
    .line 70
    move-result p0

    .line 71
    if-eqz p0, :cond_4

    .line 72
    .line 73
    goto/16 :goto_3

    .line 74
    .line 75
    :cond_4
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object p0

    .line 79
    if-eqz p0, :cond_3

    .line 80
    .line 81
    goto/16 :goto_3

    .line 82
    .line 83
    :cond_5
    iget-object p0, p0, Lq7;->e:Lxi;

    .line 84
    .line 85
    invoke-virtual {p0}, Lxi;->c()V

    .line 86
    .line 87
    .line 88
    goto :goto_3

    .line 89
    :cond_6
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 90
    .line 91
    move-object v1, p1

    .line 92
    check-cast v1, Lp7;

    .line 93
    .line 94
    iget v4, v1, Lp7;->a:I

    .line 95
    .line 96
    iget-object v6, v1, Lp7;->c:Landroid/media/MediaCodec$CryptoInfo;

    .line 97
    .line 98
    iget-wide v7, v1, Lp7;->d:J

    .line 99
    .line 100
    iget v9, v1, Lp7;->e:I

    .line 101
    .line 102
    :try_start_1
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 103
    .line 104
    const/16 v0, 0x1f

    .line 105
    .line 106
    const/4 v5, 0x0

    .line 107
    if-lt p1, v0, :cond_7

    .line 108
    .line 109
    iget-object v3, p0, Lq7;->a:Landroid/media/MediaCodec;

    .line 110
    .line 111
    invoke-virtual/range {v3 .. v9}, Landroid/media/MediaCodec;->queueSecureInputBuffer(IILandroid/media/MediaCodec$CryptoInfo;JI)V

    .line 112
    .line 113
    .line 114
    goto :goto_1

    .line 115
    :catch_1
    move-exception v0

    .line 116
    move-object p1, v0

    .line 117
    goto :goto_0

    .line 118
    :cond_7
    sget-object p1, Lq7;->h:Ljava/lang/Object;

    .line 119
    .line 120
    monitor-enter p1
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    .line 121
    :try_start_2
    iget-object v3, p0, Lq7;->a:Landroid/media/MediaCodec;

    .line 122
    .line 123
    invoke-virtual/range {v3 .. v9}, Landroid/media/MediaCodec;->queueSecureInputBuffer(IILandroid/media/MediaCodec$CryptoInfo;JI)V

    .line 124
    .line 125
    .line 126
    monitor-exit p1

    .line 127
    goto :goto_1

    .line 128
    :catchall_0
    move-exception v0

    .line 129
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 130
    :try_start_3
    throw v0
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_1

    .line 131
    :goto_0
    iget-object v3, p0, Lq7;->d:Ljava/util/concurrent/atomic/AtomicReference;

    .line 132
    .line 133
    :cond_8
    invoke-virtual {v3, v2, v0}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 134
    .line 135
    .line 136
    move-result p0

    .line 137
    if-eqz p0, :cond_9

    .line 138
    .line 139
    goto :goto_1

    .line 140
    :cond_9
    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 141
    .line 142
    .line 143
    move-result-object p0

    .line 144
    if-eqz p0, :cond_8

    .line 145
    .line 146
    :goto_1
    move-object v2, v1

    .line 147
    goto :goto_3

    .line 148
    :cond_a
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 149
    .line 150
    move-object v1, p1

    .line 151
    check-cast v1, Lp7;

    .line 152
    .line 153
    iget v4, v1, Lp7;->a:I

    .line 154
    .line 155
    iget v6, v1, Lp7;->b:I

    .line 156
    .line 157
    iget-wide v7, v1, Lp7;->d:J

    .line 158
    .line 159
    iget v9, v1, Lp7;->e:I

    .line 160
    .line 161
    :try_start_4
    iget-object v3, p0, Lq7;->a:Landroid/media/MediaCodec;

    .line 162
    .line 163
    const/4 v5, 0x0

    .line 164
    invoke-virtual/range {v3 .. v9}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_2

    .line 165
    .line 166
    .line 167
    goto :goto_2

    .line 168
    :catch_2
    move-exception v0

    .line 169
    move-object p1, v0

    .line 170
    iget-object v3, p0, Lq7;->d:Ljava/util/concurrent/atomic/AtomicReference;

    .line 171
    .line 172
    :cond_b
    invoke-virtual {v3, v2, v0}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 173
    .line 174
    .line 175
    move-result p0

    .line 176
    if-eqz p0, :cond_c

    .line 177
    .line 178
    goto :goto_2

    .line 179
    :cond_c
    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 180
    .line 181
    .line 182
    move-result-object p0

    .line 183
    if-eqz p0, :cond_b

    .line 184
    .line 185
    :goto_2
    goto :goto_1

    .line 186
    :goto_3
    if-eqz v2, :cond_d

    .line 187
    .line 188
    sget-object p0, Lq7;->g:Ljava/util/ArrayDeque;

    .line 189
    .line 190
    monitor-enter p0

    .line 191
    :try_start_5
    invoke-virtual {p0, v2}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 192
    .line 193
    .line 194
    monitor-exit p0

    .line 195
    goto :goto_4

    .line 196
    :catchall_1
    move-exception v0

    .line 197
    move-object p1, v0

    .line 198
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 199
    throw p1

    .line 200
    :cond_d
    :goto_4
    return-void

    .line 201
    :pswitch_0
    invoke-direct {p0, p1}, Lm3;->a(Landroid/os/Message;)V

    .line 202
    .line 203
    .line 204
    return-void

    .line 205
    :pswitch_1
    iget v0, p1, Landroid/os/Message;->what:I

    .line 206
    .line 207
    const/4 v2, -0x3

    .line 208
    if-eq v0, v2, :cond_f

    .line 209
    .line 210
    const/4 v2, -0x2

    .line 211
    if-eq v0, v2, :cond_f

    .line 212
    .line 213
    const/4 v2, -0x1

    .line 214
    if-eq v0, v2, :cond_f

    .line 215
    .line 216
    if-eq v0, v1, :cond_e

    .line 217
    .line 218
    goto :goto_5

    .line 219
    :cond_e
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 220
    .line 221
    check-cast p0, Landroid/content/DialogInterface;

    .line 222
    .line 223
    invoke-interface {p0}, Landroid/content/DialogInterface;->dismiss()V

    .line 224
    .line 225
    .line 226
    goto :goto_5

    .line 227
    :cond_f
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 228
    .line 229
    check-cast v0, Landroid/content/DialogInterface$OnClickListener;

    .line 230
    .line 231
    iget-object p0, p0, Lm3;->b:Ljava/lang/Object;

    .line 232
    .line 233
    check-cast p0, Ljava/lang/ref/WeakReference;

    .line 234
    .line 235
    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 236
    .line 237
    .line 238
    move-result-object p0

    .line 239
    check-cast p0, Landroid/content/DialogInterface;

    .line 240
    .line 241
    iget p1, p1, Landroid/os/Message;->what:I

    .line 242
    .line 243
    invoke-interface {v0, p0, p1}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    .line 244
    .line 245
    .line 246
    :goto_5
    return-void

    .line 247
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
