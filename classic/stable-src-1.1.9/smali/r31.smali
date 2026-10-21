.class public final Lr31;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public a:Z

.field public b:Z

.field public final c:Ljava/lang/Object;

.field public final d:Ljava/lang/Object;

.field public e:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;Lrw0;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lqz0;

    .line 5
    .line 6
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    const/4 v1, 0x4

    .line 11
    invoke-direct {v0, p1, v1}, Lqz0;-><init>(Landroid/content/Context;I)V

    .line 12
    .line 13
    .line 14
    iput-object v0, p0, Lr31;->c:Ljava/lang/Object;

    .line 15
    .line 16
    const/4 p1, 0x0

    .line 17
    invoke-virtual {p3, p2, p1}, Lrw0;->a(Landroid/os/Looper;Landroid/os/Handler$Callback;)Ltw0;

    .line 18
    .line 19
    .line 20
    move-result-object p2

    .line 21
    iput-object p2, p0, Lr31;->d:Ljava/lang/Object;

    .line 22
    .line 23
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 24
    .line 25
    .line 26
    move-result-object p2

    .line 27
    invoke-virtual {p3, p2, p1}, Lrw0;->a(Landroid/os/Looper;Landroid/os/Handler$Callback;)Ltw0;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    iput-object p1, p0, Lr31;->e:Ljava/lang/Object;

    .line 32
    .line 33
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lxf1;)V
    .locals 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lr31;->b:Z

    iput-object p1, p0, Lr31;->c:Ljava/lang/Object;

    iput-object p2, p0, Lr31;->d:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(ZZ)V
    .locals 7

    .line 1
    iget-object v0, p0, Lr31;->d:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ltw0;

    .line 4
    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    if-eqz p2, :cond_0

    .line 8
    .line 9
    new-instance v1, Lp31;

    .line 10
    .line 11
    invoke-direct {v1, p0, p1, p2}, Lp31;-><init>(Lr31;ZZ)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {v0, v1}, Ltw0;->d(Ljava/lang/Runnable;)V

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    :cond_0
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 19
    .line 20
    const/4 v2, 0x1

    .line 21
    invoke-direct {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 22
    .line 23
    .line 24
    iget-object v3, p0, Lr31;->e:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast v3, Ltw0;

    .line 27
    .line 28
    new-instance v4, La21;

    .line 29
    .line 30
    invoke-direct {v4, v2, p0, v1}, La21;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 31
    .line 32
    .line 33
    const-wide/16 v5, 0x3e8

    .line 34
    .line 35
    iget-object v2, v3, Ltw0;->a:Landroid/os/Handler;

    .line 36
    .line 37
    invoke-virtual {v2, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 38
    .line 39
    .line 40
    new-instance v2, Lq31;

    .line 41
    .line 42
    invoke-direct {v2, p0, v1, p1, p2}, Lq31;-><init>(Lr31;Ljava/util/concurrent/atomic/AtomicBoolean;ZZ)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0, v2}, Ltw0;->d(Ljava/lang/Runnable;)V

    .line 46
    .line 47
    .line 48
    return-void
.end method

.method public b(Z)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lr31;->b:Z

    .line 2
    .line 3
    if-ne v0, p1, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    iput-boolean p1, p0, Lr31;->b:Z

    .line 7
    .line 8
    iget-boolean v0, p0, Lr31;->a:Z

    .line 9
    .line 10
    if-eqz v0, :cond_1

    .line 11
    .line 12
    const/4 v0, 0x1

    .line 13
    invoke-virtual {p0, v0, p1}, Lr31;->a(ZZ)V

    .line 14
    .line 15
    .line 16
    :cond_1
    :goto_0
    return-void
.end method

.method public c()Lpd1;
    .locals 13

    .line 1
    iget-object v0, p0, Lr31;->d:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lxf1;

    .line 4
    .line 5
    iget-boolean v1, p0, Lr31;->a:Z

    .line 6
    .line 7
    sget-object v2, Lpi1;->c:Lpi1;

    .line 8
    .line 9
    const/4 v3, 0x0

    .line 10
    if-eqz v1, :cond_0

    .line 11
    .line 12
    new-instance p0, Lpd1;

    .line 13
    .line 14
    invoke-direct {p0, v3, v2}, Lpd1;-><init>(ILri1;)V

    .line 15
    .line 16
    .line 17
    return-object p0

    .line 18
    :cond_0
    iget-object v1, p0, Lr31;->e:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast v1, Llh1;

    .line 21
    .line 22
    const/4 v4, 0x1

    .line 23
    if-nez v1, :cond_9

    .line 24
    .line 25
    iget-object v1, p0, Lr31;->c:Ljava/lang/Object;

    .line 26
    .line 27
    check-cast v1, Landroid/content/Context;

    .line 28
    .line 29
    invoke-static {v1}, Lcom/google/android/libraries/vision/visionkit/pipeline/AndroidAssetUtil;->a(Landroid/content/Context;)Z

    .line 30
    .line 31
    .line 32
    move-result v1

    .line 33
    if-nez v1, :cond_1

    .line 34
    .line 35
    const-string v1, "PipelineManager"

    .line 36
    .line 37
    const-string v5, "Failed to initiate native asset manager."

    .line 38
    .line 39
    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    .line 41
    .line 42
    :cond_1
    new-instance v1, Llh1;

    .line 43
    .line 44
    iget-object v5, v0, Lxf1;->a:Ljava/lang/String;

    .line 45
    .line 46
    iget-object v6, v0, Lxf1;->b:Ljava/lang/String;

    .line 47
    .line 48
    iget-object v7, v0, Lxf1;->c:Ljava/lang/String;

    .line 49
    .line 50
    iget-boolean v0, v0, Lxf1;->d:Z

    .line 51
    .line 52
    invoke-static {}, Lke1;->p()Lhe1;

    .line 53
    .line 54
    .line 55
    move-result-object v8

    .line 56
    const/4 v9, 0x4

    .line 57
    if-eqz v0, :cond_2

    .line 58
    .line 59
    move v0, v9

    .line 60
    goto :goto_0

    .line 61
    :cond_2
    move v0, v3

    .line 62
    :goto_0
    invoke-static {}, Lpf1;->o()Lnf1;

    .line 63
    .line 64
    .line 65
    move-result-object v10

    .line 66
    invoke-static {}, Lvd1;->o()Lrd1;

    .line 67
    .line 68
    .line 69
    move-result-object v11

    .line 70
    invoke-virtual {v11}, Ldn1;->e()V

    .line 71
    .line 72
    .line 73
    iget-object v12, v11, Ldn1;->j:Ljn1;

    .line 74
    .line 75
    check-cast v12, Lvd1;

    .line 76
    .line 77
    invoke-static {v12, v6}, Lvd1;->p(Lvd1;Ljava/lang/String;)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {v11}, Ldn1;->e()V

    .line 81
    .line 82
    .line 83
    iget-object v6, v11, Ldn1;->j:Ljn1;

    .line 84
    .line 85
    check-cast v6, Lvd1;

    .line 86
    .line 87
    invoke-static {v6, v5}, Lvd1;->q(Lvd1;Ljava/lang/String;)V

    .line 88
    .line 89
    .line 90
    invoke-virtual {v11}, Ldn1;->e()V

    .line 91
    .line 92
    .line 93
    iget-object v5, v11, Ldn1;->j:Ljn1;

    .line 94
    .line 95
    check-cast v5, Lvd1;

    .line 96
    .line 97
    invoke-static {v5}, Lvd1;->r(Lvd1;)V

    .line 98
    .line 99
    .line 100
    invoke-virtual {v11}, Ldn1;->e()V

    .line 101
    .line 102
    .line 103
    iget-object v5, v11, Ldn1;->j:Ljn1;

    .line 104
    .line 105
    check-cast v5, Lvd1;

    .line 106
    .line 107
    invoke-static {v5}, Lvd1;->t(Lvd1;)V

    .line 108
    .line 109
    .line 110
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    .line 111
    .line 112
    .line 113
    move-result v5

    .line 114
    if-nez v5, :cond_3

    .line 115
    .line 116
    invoke-static {}, Lxk1;->o()Lwk1;

    .line 117
    .line 118
    .line 119
    move-result-object v5

    .line 120
    invoke-static {}, Lal1;->o()Lyk1;

    .line 121
    .line 122
    .line 123
    move-result-object v6

    .line 124
    invoke-virtual {v6}, Ldn1;->e()V

    .line 125
    .line 126
    .line 127
    iget-object v12, v6, Ldn1;->j:Ljn1;

    .line 128
    .line 129
    check-cast v12, Lal1;

    .line 130
    .line 131
    invoke-static {v12, v7}, Lal1;->p(Lal1;Ljava/lang/String;)V

    .line 132
    .line 133
    .line 134
    invoke-virtual {v5}, Ldn1;->e()V

    .line 135
    .line 136
    .line 137
    iget-object v7, v5, Ldn1;->j:Ljn1;

    .line 138
    .line 139
    check-cast v7, Lxk1;

    .line 140
    .line 141
    invoke-virtual {v6}, Ldn1;->a()Ljn1;

    .line 142
    .line 143
    .line 144
    move-result-object v6

    .line 145
    check-cast v6, Lal1;

    .line 146
    .line 147
    invoke-static {v7, v6}, Lxk1;->p(Lxk1;Lal1;)V

    .line 148
    .line 149
    .line 150
    invoke-virtual {v11}, Ldn1;->e()V

    .line 151
    .line 152
    .line 153
    iget-object v6, v11, Ldn1;->j:Ljn1;

    .line 154
    .line 155
    check-cast v6, Lvd1;

    .line 156
    .line 157
    invoke-virtual {v5}, Ldn1;->a()Ljn1;

    .line 158
    .line 159
    .line 160
    move-result-object v5

    .line 161
    check-cast v5, Lxk1;

    .line 162
    .line 163
    invoke-static {v6, v5}, Lvd1;->s(Lvd1;Lxk1;)V

    .line 164
    .line 165
    .line 166
    :cond_3
    invoke-virtual {v10}, Ldn1;->e()V

    .line 167
    .line 168
    .line 169
    iget-object v5, v10, Ldn1;->j:Ljn1;

    .line 170
    .line 171
    check-cast v5, Lpf1;

    .line 172
    .line 173
    invoke-virtual {v11}, Ldn1;->a()Ljn1;

    .line 174
    .line 175
    .line 176
    move-result-object v6

    .line 177
    check-cast v6, Lvd1;

    .line 178
    .line 179
    invoke-static {v5, v6}, Lpf1;->p(Lpf1;Lvd1;)V

    .line 180
    .line 181
    .line 182
    if-eqz v0, :cond_7

    .line 183
    .line 184
    const/4 v5, 0x2

    .line 185
    if-eq v0, v4, :cond_6

    .line 186
    .line 187
    const/4 v6, 0x3

    .line 188
    if-eq v0, v5, :cond_5

    .line 189
    .line 190
    if-eq v0, v6, :cond_8

    .line 191
    .line 192
    if-eq v0, v9, :cond_4

    .line 193
    .line 194
    move v9, v3

    .line 195
    goto :goto_1

    .line 196
    :cond_4
    const/4 v9, 0x5

    .line 197
    goto :goto_1

    .line 198
    :cond_5
    move v9, v6

    .line 199
    goto :goto_1

    .line 200
    :cond_6
    move v9, v5

    .line 201
    goto :goto_1

    .line 202
    :cond_7
    move v9, v4

    .line 203
    :cond_8
    :goto_1
    invoke-static {}, Lze1;->o()Lxe1;

    .line 204
    .line 205
    .line 206
    move-result-object v0

    .line 207
    invoke-virtual {v0}, Ldn1;->e()V

    .line 208
    .line 209
    .line 210
    iget-object v5, v0, Ldn1;->j:Ljn1;

    .line 211
    .line 212
    check-cast v5, Lze1;

    .line 213
    .line 214
    invoke-static {v5, v9}, Lze1;->p(Lze1;I)V

    .line 215
    .line 216
    .line 217
    invoke-virtual {v10}, Ldn1;->e()V

    .line 218
    .line 219
    .line 220
    iget-object v5, v10, Ldn1;->j:Ljn1;

    .line 221
    .line 222
    check-cast v5, Lpf1;

    .line 223
    .line 224
    invoke-virtual {v0}, Ldn1;->a()Ljn1;

    .line 225
    .line 226
    .line 227
    move-result-object v0

    .line 228
    check-cast v0, Lze1;

    .line 229
    .line 230
    invoke-static {v5, v0}, Lpf1;->r(Lpf1;Lze1;)V

    .line 231
    .line 232
    .line 233
    invoke-static {}, Lfi1;->o()Ldi1;

    .line 234
    .line 235
    .line 236
    move-result-object v0

    .line 237
    invoke-virtual {v0}, Ldn1;->e()V

    .line 238
    .line 239
    .line 240
    iget-object v5, v0, Ldn1;->j:Ljn1;

    .line 241
    .line 242
    check-cast v5, Lfi1;

    .line 243
    .line 244
    invoke-static {v5}, Lfi1;->p(Lfi1;)V

    .line 245
    .line 246
    .line 247
    invoke-virtual {v10}, Ldn1;->e()V

    .line 248
    .line 249
    .line 250
    iget-object v5, v10, Ldn1;->j:Ljn1;

    .line 251
    .line 252
    check-cast v5, Lpf1;

    .line 253
    .line 254
    invoke-virtual {v0}, Ldn1;->a()Ljn1;

    .line 255
    .line 256
    .line 257
    move-result-object v0

    .line 258
    check-cast v0, Lfi1;

    .line 259
    .line 260
    invoke-static {v5, v0}, Lpf1;->q(Lpf1;Lfi1;)V

    .line 261
    .line 262
    .line 263
    invoke-virtual {v8}, Ldn1;->e()V

    .line 264
    .line 265
    .line 266
    iget-object v0, v8, Ldn1;->j:Ljn1;

    .line 267
    .line 268
    check-cast v0, Lke1;

    .line 269
    .line 270
    invoke-virtual {v10}, Ldn1;->a()Ljn1;

    .line 271
    .line 272
    .line 273
    move-result-object v5

    .line 274
    check-cast v5, Lpf1;

    .line 275
    .line 276
    invoke-static {v0, v5}, Lke1;->r(Lke1;Lpf1;)V

    .line 277
    .line 278
    .line 279
    invoke-static {}, Lsg1;->o()Lrg1;

    .line 280
    .line 281
    .line 282
    move-result-object v0

    .line 283
    invoke-virtual {v0}, Ldn1;->e()V

    .line 284
    .line 285
    .line 286
    iget-object v5, v0, Ldn1;->j:Ljn1;

    .line 287
    .line 288
    check-cast v5, Lsg1;

    .line 289
    .line 290
    invoke-static {v5}, Lsg1;->p(Lsg1;)V

    .line 291
    .line 292
    .line 293
    invoke-virtual {v8}, Ldn1;->e()V

    .line 294
    .line 295
    .line 296
    iget-object v5, v8, Ldn1;->j:Ljn1;

    .line 297
    .line 298
    check-cast v5, Lke1;

    .line 299
    .line 300
    invoke-virtual {v0}, Ldn1;->a()Ljn1;

    .line 301
    .line 302
    .line 303
    move-result-object v0

    .line 304
    check-cast v0, Lsg1;

    .line 305
    .line 306
    invoke-static {v5, v0}, Lke1;->q(Lke1;Lsg1;)V

    .line 307
    .line 308
    .line 309
    invoke-virtual {v8}, Ldn1;->a()Ljn1;

    .line 310
    .line 311
    .line 312
    move-result-object v0

    .line 313
    check-cast v0, Lke1;

    .line 314
    .line 315
    invoke-direct {v1, v0}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;-><init>(Lke1;)V

    .line 316
    .line 317
    .line 318
    iput-object v1, p0, Lr31;->e:Ljava/lang/Object;

    .line 319
    .line 320
    :cond_9
    :try_start_0
    iget-object v0, p0, Lr31;->e:Ljava/lang/Object;

    .line 321
    .line 322
    check-cast v0, Llh1;

    .line 323
    .line 324
    invoke-static {v0}, Lxa2;->f(Ljava/lang/Object;)V

    .line 325
    .line 326
    .line 327
    iget-object v1, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->b:La81;

    .line 328
    .line 329
    iget-wide v5, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->c:J
    :try_end_0
    .catch Lcom/google/android/libraries/vision/visionkit/pipeline/alt/PipelineException; {:try_start_0 .. :try_end_0} :catch_1

    .line 330
    .line 331
    const-wide/16 v7, 0x0

    .line 332
    .line 333
    cmp-long v7, v5, v7

    .line 334
    .line 335
    if-eqz v7, :cond_a

    .line 336
    .line 337
    :try_start_1
    invoke-interface {v1, v5, v6}, La81;->start(J)V

    .line 338
    .line 339
    .line 340
    iget-wide v5, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->c:J

    .line 341
    .line 342
    invoke-interface {v1, v5, v6}, La81;->waitUntilIdle(J)V
    :try_end_1
    .catch Lcom/google/android/libraries/vision/visionkit/pipeline/alt/PipelineException; {:try_start_1 .. :try_end_1} :catch_0

    .line 343
    .line 344
    .line 345
    iput-boolean v4, p0, Lr31;->a:Z

    .line 346
    .line 347
    new-instance p0, Lpd1;

    .line 348
    .line 349
    invoke-direct {p0, v3, v2}, Lpd1;-><init>(ILri1;)V

    .line 350
    .line 351
    .line 352
    return-object p0

    .line 353
    :catch_0
    move-exception p0

    .line 354
    :try_start_2
    iget-wide v2, v0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->c:J

    .line 355
    .line 356
    invoke-interface {v1, v2, v3}, La81;->stop(J)Z

    .line 357
    .line 358
    .line 359
    throw p0

    .line 360
    :cond_a
    new-instance p0, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/PipelineException;

    .line 361
    .line 362
    const-string v0, "Pipeline has been closed or was not initialized"

    .line 363
    .line 364
    const/16 v1, 0x9

    .line 365
    .line 366
    invoke-direct {p0, v1, v0}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/PipelineException;-><init>(ILjava/lang/String;)V

    .line 367
    .line 368
    .line 369
    throw p0
    :try_end_2
    .catch Lcom/google/android/libraries/vision/visionkit/pipeline/alt/PipelineException; {:try_start_2 .. :try_end_2} :catch_1

    .line 370
    :catch_1
    move-exception p0

    .line 371
    new-instance v0, Landroid/os/RemoteException;

    .line 372
    .line 373
    invoke-virtual {p0}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/PipelineException;->getRootCauseMessage()Lri1;

    .line 374
    .line 375
    .line 376
    move-result-object p0

    .line 377
    invoke-virtual {p0}, Lri1;->b()Ljava/lang/Object;

    .line 378
    .line 379
    .line 380
    move-result-object p0

    .line 381
    check-cast p0, Ljava/lang/String;

    .line 382
    .line 383
    const-string v1, "Failed to initialize detector. "

    .line 384
    .line 385
    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 386
    .line 387
    .line 388
    move-result-object p0

    .line 389
    invoke-direct {v0, p0}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .line 390
    .line 391
    .line 392
    new-instance p0, Lpd1;

    .line 393
    .line 394
    new-instance v1, Lsi1;

    .line 395
    .line 396
    invoke-direct {v1, v0}, Lsi1;-><init>(Ljava/lang/Object;)V

    .line 397
    .line 398
    .line 399
    invoke-direct {p0, v4, v1}, Lpd1;-><init>(ILri1;)V

    .line 400
    .line 401
    .line 402
    return-object p0
.end method
