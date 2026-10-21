.class public final Lz9;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final q:Ljava/lang/Object;

.field public static r:Ljava/util/concurrent/ScheduledExecutorService;

.field public static s:I


# instance fields
.field public final a:Landroid/media/AudioTrack;

.field public final b:Ly8;

.field public final c:F

.field public final d:Ly31;

.field public e:Lk9;

.field public final f:Lea;

.field public final g:Z

.field public final h:I

.field public final i:Ly9;

.field public final j:Lf80;

.field public k:Z

.field public l:J

.field public m:J

.field public n:J

.field public o:I

.field public p:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/Object;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lz9;->q:Ljava/lang/Object;

    .line 7
    .line 8
    return-void
.end method

.method public constructor <init>(Landroid/media/AudioTrack;Ly8;Ly31;FLrw0;)V
    .locals 7

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lz9;->a:Landroid/media/AudioTrack;

    .line 5
    .line 6
    iput-object p2, p0, Lz9;->b:Ly8;

    .line 7
    .line 8
    iput p4, p0, Lz9;->c:F

    .line 9
    .line 10
    iput-object p3, p0, Lz9;->d:Ly31;

    .line 11
    .line 12
    new-instance p4, Lf80;

    .line 13
    .line 14
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-direct {p4, v0}, Lf80;-><init>(Ljava/lang/Thread;)V

    .line 19
    .line 20
    .line 21
    iput-object p4, p0, Lz9;->j:Lf80;

    .line 22
    .line 23
    iget p4, p2, Ly8;->a:I

    .line 24
    .line 25
    invoke-static {p4}, Lb11;->E(I)Z

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    iput-boolean v0, p0, Lz9;->g:Z

    .line 30
    .line 31
    if-eqz v0, :cond_0

    .line 32
    .line 33
    iget v0, p2, Ly8;->c:I

    .line 34
    .line 35
    invoke-static {v0}, Ljava/lang/Integer;->bitCount(I)I

    .line 36
    .line 37
    .line 38
    move-result v0

    .line 39
    invoke-static {p4}, Lb11;->q(I)I

    .line 40
    .line 41
    .line 42
    move-result p4

    .line 43
    mul-int/2addr p4, v0

    .line 44
    iput p4, p0, Lz9;->h:I

    .line 45
    .line 46
    goto :goto_0

    .line 47
    :cond_0
    const/4 p4, -0x1

    .line 48
    iput p4, p0, Lz9;->h:I

    .line 49
    .line 50
    :goto_0
    new-instance v0, Lea;

    .line 51
    .line 52
    new-instance v1, Ly71;

    .line 53
    .line 54
    const/4 p4, 0x4

    .line 55
    invoke-direct {v1, p0, p4}, Ly71;-><init>(Ljava/lang/Object;I)V

    .line 56
    .line 57
    .line 58
    iget v4, p2, Ly8;->a:I

    .line 59
    .line 60
    iget v5, p0, Lz9;->h:I

    .line 61
    .line 62
    iget v6, p2, Ly8;->f:I

    .line 63
    .line 64
    move-object v3, p1

    .line 65
    move-object v2, p5

    .line 66
    invoke-direct/range {v0 .. v6}, Lea;-><init>(Ly71;Lrw0;Landroid/media/AudioTrack;III)V

    .line 67
    .line 68
    .line 69
    iput-object v0, p0, Lz9;->f:Lea;

    .line 70
    .line 71
    if-eqz p3, :cond_1

    .line 72
    .line 73
    new-instance p1, Lk9;

    .line 74
    .line 75
    invoke-direct {p1, v3, p3}, Lk9;-><init>(Landroid/media/AudioTrack;Ly31;)V

    .line 76
    .line 77
    .line 78
    iput-object p1, p0, Lz9;->e:Lk9;

    .line 79
    .line 80
    :cond_1
    invoke-virtual {p0}, Lz9;->c()Z

    .line 81
    .line 82
    .line 83
    move-result p1

    .line 84
    if-eqz p1, :cond_2

    .line 85
    .line 86
    new-instance p1, Ly9;

    .line 87
    .line 88
    invoke-direct {p1, p0}, Ly9;-><init>(Lz9;)V

    .line 89
    .line 90
    .line 91
    goto :goto_1

    .line 92
    :cond_2
    const/4 p1, 0x0

    .line 93
    :goto_1
    iput-object p1, p0, Lz9;->i:Ly9;

    .line 94
    .line 95
    return-void
.end method


# virtual methods
.method public final a()J
    .locals 40

    .line 1
    invoke-virtual/range {p0 .. p0}, Lz9;->b()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    move-object/from16 v2, p0

    .line 6
    .line 7
    iget-object v2, v2, Lz9;->f:Lea;

    .line 8
    .line 9
    iget-object v3, v2, Lea;->b:Lrw0;

    .line 10
    .line 11
    iget v4, v2, Lea;->e:I

    .line 12
    .line 13
    iget-object v5, v2, Lea;->h:Lr9;

    .line 14
    .line 15
    iget-object v6, v2, Lea;->d:Landroid/media/AudioTrack;

    .line 16
    .line 17
    invoke-virtual {v6}, Landroid/media/AudioTrack;->getPlayState()I

    .line 18
    .line 19
    .line 20
    move-result v7

    .line 21
    const-wide/16 v11, 0x0

    .line 22
    .line 23
    const/4 v15, 0x3

    .line 24
    if-ne v7, v15, :cond_19

    .line 25
    .line 26
    iget-object v7, v2, Lea;->c:[J

    .line 27
    .line 28
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 29
    .line 30
    .line 31
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 32
    .line 33
    .line 34
    move-result-wide v16

    .line 35
    const-wide/16 v18, 0x3e8

    .line 36
    .line 37
    div-long v9, v16, v18

    .line 38
    .line 39
    const/16 p0, 0x1

    .line 40
    .line 41
    iget-wide v14, v2, Lea;->l:J

    .line 42
    .line 43
    sub-long v14, v9, v14

    .line 44
    .line 45
    const-wide/16 v20, 0x7530

    .line 46
    .line 47
    cmp-long v14, v14, v20

    .line 48
    .line 49
    if-ltz v14, :cond_2

    .line 50
    .line 51
    invoke-virtual {v2}, Lea;->a()J

    .line 52
    .line 53
    .line 54
    move-result-wide v14

    .line 55
    invoke-static {v4, v14, v15}, Lb11;->N(IJ)J

    .line 56
    .line 57
    .line 58
    move-result-wide v14

    .line 59
    cmp-long v17, v14, v11

    .line 60
    .line 61
    if-nez v17, :cond_0

    .line 62
    .line 63
    move-wide/from16 v27, v0

    .line 64
    .line 65
    move-object/from16 v30, v2

    .line 66
    .line 67
    move-object/from16 v25, v3

    .line 68
    .line 69
    move/from16 v37, v4

    .line 70
    .line 71
    move-object/from16 v26, v6

    .line 72
    .line 73
    goto/16 :goto_b

    .line 74
    .line 75
    :cond_0
    iget v8, v2, Lea;->s:I

    .line 76
    .line 77
    iget v13, v2, Lea;->i:F

    .line 78
    .line 79
    invoke-static {v14, v15, v13}, Lb11;->A(JF)J

    .line 80
    .line 81
    .line 82
    move-result-wide v13

    .line 83
    sub-long/2addr v13, v9

    .line 84
    aput-wide v13, v7, v8

    .line 85
    .line 86
    iget v8, v2, Lea;->s:I

    .line 87
    .line 88
    add-int/lit8 v8, v8, 0x1

    .line 89
    .line 90
    const/16 v13, 0xa

    .line 91
    .line 92
    rem-int/2addr v8, v13

    .line 93
    iput v8, v2, Lea;->s:I

    .line 94
    .line 95
    iget v8, v2, Lea;->t:I

    .line 96
    .line 97
    if-ge v8, v13, :cond_1

    .line 98
    .line 99
    add-int/lit8 v8, v8, 0x1

    .line 100
    .line 101
    iput v8, v2, Lea;->t:I

    .line 102
    .line 103
    :cond_1
    iput-wide v9, v2, Lea;->l:J

    .line 104
    .line 105
    iput-wide v11, v2, Lea;->k:J

    .line 106
    .line 107
    const/4 v8, 0x0

    .line 108
    :goto_0
    iget v13, v2, Lea;->t:I

    .line 109
    .line 110
    if-ge v8, v13, :cond_2

    .line 111
    .line 112
    iget-wide v14, v2, Lea;->k:J

    .line 113
    .line 114
    aget-wide v21, v7, v8

    .line 115
    .line 116
    int-to-long v11, v13

    .line 117
    div-long v21, v21, v11

    .line 118
    .line 119
    add-long v11, v21, v14

    .line 120
    .line 121
    iput-wide v11, v2, Lea;->k:J

    .line 122
    .line 123
    add-int/lit8 v8, v8, 0x1

    .line 124
    .line 125
    const-wide/16 v11, 0x0

    .line 126
    .line 127
    goto :goto_0

    .line 128
    :cond_2
    iget-wide v7, v2, Lea;->n:J

    .line 129
    .line 130
    iget-boolean v11, v2, Lea;->g:Z

    .line 131
    .line 132
    const-string v12, "AudioTrackAudioOutput"

    .line 133
    .line 134
    if-eqz v11, :cond_5

    .line 135
    .line 136
    iget-object v11, v2, Lea;->m:Ljava/lang/reflect/Method;

    .line 137
    .line 138
    if-eqz v11, :cond_5

    .line 139
    .line 140
    const-wide/32 v21, 0x7a120

    .line 141
    .line 142
    .line 143
    iget-wide v13, v2, Lea;->o:J

    .line 144
    .line 145
    sub-long v13, v9, v13

    .line 146
    .line 147
    cmp-long v13, v13, v21

    .line 148
    .line 149
    if-ltz v13, :cond_4

    .line 150
    .line 151
    const/4 v13, 0x0

    .line 152
    :try_start_0
    invoke-virtual {v11, v6, v13}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    .line 154
    .line 155
    move-result-object v11

    .line 156
    check-cast v11, Ljava/lang/Integer;

    .line 157
    .line 158
    sget-object v14, Lb11;->a:Ljava/lang/String;

    .line 159
    .line 160
    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    .line 161
    .line 162
    .line 163
    move-result v11

    .line 164
    int-to-long v14, v11

    .line 165
    mul-long v14, v14, v18

    .line 166
    .line 167
    move-wide/from16 v25, v14

    .line 168
    .line 169
    iget-wide v13, v2, Lea;->f:J

    .line 170
    .line 171
    sub-long v14, v25, v13

    .line 172
    .line 173
    iput-wide v14, v2, Lea;->n:J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 174
    .line 175
    move-object v13, v12

    .line 176
    const-wide/16 v11, 0x0

    .line 177
    .line 178
    :try_start_1
    invoke-static {v14, v15, v11, v12}, Ljava/lang/Math;->max(JJ)J

    .line 179
    .line 180
    .line 181
    move-result-wide v14

    .line 182
    iput-wide v14, v2, Lea;->n:J

    .line 183
    .line 184
    const-wide/32 v11, 0x989680

    .line 185
    .line 186
    .line 187
    cmp-long v11, v14, v11

    .line 188
    .line 189
    if-lez v11, :cond_3

    .line 190
    .line 191
    new-instance v11, Ljava/lang/StringBuilder;

    .line 192
    .line 193
    const-string v12, "Ignoring impossibly large audio latency: "

    .line 194
    .line 195
    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 196
    .line 197
    .line 198
    invoke-virtual {v11, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 199
    .line 200
    .line 201
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 202
    .line 203
    .line 204
    move-result-object v11

    .line 205
    invoke-static {v13, v11}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    .line 207
    .line 208
    const-wide/16 v11, 0x0

    .line 209
    .line 210
    iput-wide v11, v2, Lea;->n:J
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 211
    .line 212
    goto :goto_3

    .line 213
    :catch_0
    :goto_1
    const/4 v11, 0x0

    .line 214
    goto :goto_2

    .line 215
    :catch_1
    move-object v13, v12

    .line 216
    goto :goto_1

    .line 217
    :goto_2
    iput-object v11, v2, Lea;->m:Ljava/lang/reflect/Method;

    .line 218
    .line 219
    :cond_3
    :goto_3
    iput-wide v9, v2, Lea;->o:J

    .line 220
    .line 221
    goto :goto_4

    .line 222
    :cond_4
    move-object v13, v12

    .line 223
    goto :goto_4

    .line 224
    :cond_5
    move-object v13, v12

    .line 225
    const-wide/32 v21, 0x7a120

    .line 226
    .line 227
    .line 228
    :goto_4
    iget-wide v11, v2, Lea;->n:J

    .line 229
    .line 230
    cmp-long v7, v7, v11

    .line 231
    .line 232
    if-eqz v7, :cond_6

    .line 233
    .line 234
    move/from16 v7, p0

    .line 235
    .line 236
    goto :goto_5

    .line 237
    :cond_6
    const/4 v7, 0x0

    .line 238
    :goto_5
    iget v8, v2, Lea;->i:F

    .line 239
    .line 240
    invoke-virtual {v2, v9, v10}, Lea;->b(J)J

    .line 241
    .line 242
    .line 243
    move-result-wide v11

    .line 244
    iget-object v14, v5, Lr9;->a:Lq9;

    .line 245
    .line 246
    iget-object v15, v5, Lr9;->a:Lq9;

    .line 247
    .line 248
    move-object/from16 v25, v3

    .line 249
    .line 250
    iget v3, v5, Lr9;->b:I

    .line 251
    .line 252
    move-object/from16 v26, v6

    .line 253
    .line 254
    if-nez v7, :cond_7

    .line 255
    .line 256
    iget-wide v6, v5, Lr9;->g:J

    .line 257
    .line 258
    sub-long v6, v9, v6

    .line 259
    .line 260
    move-wide/from16 v27, v6

    .line 261
    .line 262
    iget-wide v6, v5, Lr9;->f:J

    .line 263
    .line 264
    cmp-long v6, v27, v6

    .line 265
    .line 266
    if-gez v6, :cond_7

    .line 267
    .line 268
    move-wide/from16 v27, v0

    .line 269
    .line 270
    move-object/from16 v30, v2

    .line 271
    .line 272
    move/from16 v37, v4

    .line 273
    .line 274
    goto/16 :goto_b

    .line 275
    .line 276
    :cond_7
    iput-wide v9, v5, Lr9;->g:J

    .line 277
    .line 278
    iget-object v6, v14, Lq9;->a:Landroid/media/AudioTrack;

    .line 279
    .line 280
    iget-object v7, v14, Lq9;->b:Landroid/media/AudioTimestamp;

    .line 281
    .line 282
    invoke-virtual {v6, v7}, Landroid/media/AudioTrack;->getTimestamp(Landroid/media/AudioTimestamp;)Z

    .line 283
    .line 284
    .line 285
    move-result v6

    .line 286
    if-eqz v6, :cond_a

    .line 287
    .line 288
    move-wide/from16 v27, v0

    .line 289
    .line 290
    iget-wide v0, v7, Landroid/media/AudioTimestamp;->framePosition:J

    .line 291
    .line 292
    move-wide/from16 v29, v11

    .line 293
    .line 294
    iget-wide v11, v14, Lq9;->d:J

    .line 295
    .line 296
    cmp-long v31, v11, v0

    .line 297
    .line 298
    if-lez v31, :cond_9

    .line 299
    .line 300
    move/from16 v31, v6

    .line 301
    .line 302
    iget-boolean v6, v14, Lq9;->f:Z

    .line 303
    .line 304
    if-eqz v6, :cond_8

    .line 305
    .line 306
    move-wide/from16 v32, v11

    .line 307
    .line 308
    iget-wide v11, v14, Lq9;->g:J

    .line 309
    .line 310
    add-long v11, v11, v32

    .line 311
    .line 312
    iput-wide v11, v14, Lq9;->g:J

    .line 313
    .line 314
    const/4 v6, 0x0

    .line 315
    iput-boolean v6, v14, Lq9;->f:Z

    .line 316
    .line 317
    goto :goto_6

    .line 318
    :cond_8
    iget-wide v11, v14, Lq9;->c:J

    .line 319
    .line 320
    const-wide/16 v32, 0x1

    .line 321
    .line 322
    add-long v11, v11, v32

    .line 323
    .line 324
    iput-wide v11, v14, Lq9;->c:J

    .line 325
    .line 326
    goto :goto_6

    .line 327
    :cond_9
    move/from16 v31, v6

    .line 328
    .line 329
    :goto_6
    iput-wide v0, v14, Lq9;->d:J

    .line 330
    .line 331
    iget-wide v11, v14, Lq9;->g:J

    .line 332
    .line 333
    add-long/2addr v0, v11

    .line 334
    iget-wide v11, v14, Lq9;->c:J

    .line 335
    .line 336
    const/16 v6, 0x20

    .line 337
    .line 338
    shl-long/2addr v11, v6

    .line 339
    add-long/2addr v0, v11

    .line 340
    iput-wide v0, v14, Lq9;->e:J

    .line 341
    .line 342
    goto :goto_7

    .line 343
    :cond_a
    move-wide/from16 v27, v0

    .line 344
    .line 345
    move/from16 v31, v6

    .line 346
    .line 347
    move-wide/from16 v29, v11

    .line 348
    .line 349
    :goto_7
    if-eqz v31, :cond_d

    .line 350
    .line 351
    iget-object v1, v5, Lr9;->c:Ly71;

    .line 352
    .line 353
    iget-wide v11, v7, Landroid/media/AudioTimestamp;->nanoTime:J

    .line 354
    .line 355
    div-long v11, v11, v18

    .line 356
    .line 357
    move-object/from16 v32, v1

    .line 358
    .line 359
    iget-wide v0, v15, Lq9;->e:J

    .line 360
    .line 361
    iget-object v6, v15, Lq9;->b:Landroid/media/AudioTimestamp;

    .line 362
    .line 363
    move-object/from16 v34, v7

    .line 364
    .line 365
    iget-wide v6, v6, Landroid/media/AudioTimestamp;->nanoTime:J

    .line 366
    .line 367
    div-long v6, v6, v18

    .line 368
    .line 369
    invoke-static {v3, v0, v1}, Lb11;->N(IJ)J

    .line 370
    .line 371
    .line 372
    move-result-wide v0

    .line 373
    sub-long v6, v9, v6

    .line 374
    .line 375
    invoke-static {v6, v7, v8}, Lb11;->y(JF)J

    .line 376
    .line 377
    .line 378
    move-result-wide v6

    .line 379
    add-long/2addr v0, v6

    .line 380
    sub-long v6, v11, v9

    .line 381
    .line 382
    invoke-static {v6, v7}, Ljava/lang/Math;->abs(J)J

    .line 383
    .line 384
    .line 385
    move-result-wide v6

    .line 386
    const-wide/32 v35, 0x4c4b40

    .line 387
    .line 388
    .line 389
    cmp-long v6, v6, v35

    .line 390
    .line 391
    const-string v7, ", "

    .line 392
    .line 393
    if-lez v6, :cond_b

    .line 394
    .line 395
    iget-wide v0, v14, Lq9;->e:J

    .line 396
    .line 397
    invoke-virtual/range {v32 .. v32}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 398
    .line 399
    .line 400
    new-instance v6, Ljava/lang/StringBuilder;

    .line 401
    .line 402
    move/from16 v37, v4

    .line 403
    .line 404
    const-string v4, "Spurious audio timestamp (system clock mismatch): "

    .line 405
    .line 406
    invoke-direct {v6, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 407
    .line 408
    .line 409
    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 410
    .line 411
    .line 412
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 413
    .line 414
    .line 415
    invoke-virtual {v6, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 416
    .line 417
    .line 418
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 419
    .line 420
    .line 421
    invoke-virtual {v6, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 422
    .line 423
    .line 424
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 425
    .line 426
    .line 427
    move-wide/from16 v0, v29

    .line 428
    .line 429
    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 430
    .line 431
    .line 432
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 433
    .line 434
    .line 435
    move-object/from16 v4, v32

    .line 436
    .line 437
    iget-object v0, v4, Ly71;->j:Ljava/lang/Object;

    .line 438
    .line 439
    check-cast v0, Lz9;

    .line 440
    .line 441
    invoke-virtual {v0}, Lz9;->b()J

    .line 442
    .line 443
    .line 444
    move-result-wide v0

    .line 445
    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 446
    .line 447
    .line 448
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 449
    .line 450
    .line 451
    move-result-object v0

    .line 452
    sget-object v1, Lad0;->a:Ljava/util/HashSet;

    .line 453
    .line 454
    invoke-static {v13, v0}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 455
    .line 456
    .line 457
    const/4 v6, 0x4

    .line 458
    invoke-virtual {v5, v6}, Lr9;->a(I)V

    .line 459
    .line 460
    .line 461
    move-object/from16 v30, v2

    .line 462
    .line 463
    goto/16 :goto_8

    .line 464
    .line 465
    :cond_b
    move-wide/from16 v38, v29

    .line 466
    .line 467
    move-object/from16 v29, v7

    .line 468
    .line 469
    move-wide/from16 v6, v38

    .line 470
    .line 471
    move/from16 v37, v4

    .line 472
    .line 473
    move-object/from16 v4, v32

    .line 474
    .line 475
    sub-long/2addr v0, v6

    .line 476
    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    .line 477
    .line 478
    .line 479
    move-result-wide v0

    .line 480
    cmp-long v0, v0, v35

    .line 481
    .line 482
    if-lez v0, :cond_c

    .line 483
    .line 484
    iget-wide v0, v14, Lq9;->e:J

    .line 485
    .line 486
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 487
    .line 488
    .line 489
    move-object/from16 v30, v2

    .line 490
    .line 491
    new-instance v2, Ljava/lang/StringBuilder;

    .line 492
    .line 493
    move-object/from16 v32, v15

    .line 494
    .line 495
    const-string v15, "Spurious audio timestamp (frame position mismatch): "

    .line 496
    .line 497
    invoke-direct {v2, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 498
    .line 499
    .line 500
    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 501
    .line 502
    .line 503
    move-object/from16 v0, v29

    .line 504
    .line 505
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 506
    .line 507
    .line 508
    invoke-virtual {v2, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 509
    .line 510
    .line 511
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 512
    .line 513
    .line 514
    invoke-virtual {v2, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 515
    .line 516
    .line 517
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 518
    .line 519
    .line 520
    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 521
    .line 522
    .line 523
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 524
    .line 525
    .line 526
    iget-object v0, v4, Ly71;->j:Ljava/lang/Object;

    .line 527
    .line 528
    check-cast v0, Lz9;

    .line 529
    .line 530
    invoke-virtual {v0}, Lz9;->b()J

    .line 531
    .line 532
    .line 533
    move-result-wide v0

    .line 534
    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 535
    .line 536
    .line 537
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 538
    .line 539
    .line 540
    move-result-object v0

    .line 541
    sget-object v1, Lad0;->a:Ljava/util/HashSet;

    .line 542
    .line 543
    invoke-static {v13, v0}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 544
    .line 545
    .line 546
    const/4 v6, 0x4

    .line 547
    invoke-virtual {v5, v6}, Lr9;->a(I)V

    .line 548
    .line 549
    .line 550
    goto :goto_9

    .line 551
    :cond_c
    move-object/from16 v30, v2

    .line 552
    .line 553
    move-object/from16 v32, v15

    .line 554
    .line 555
    const/4 v6, 0x4

    .line 556
    iget v0, v5, Lr9;->d:I

    .line 557
    .line 558
    if-ne v0, v6, :cond_e

    .line 559
    .line 560
    const/4 v0, 0x0

    .line 561
    invoke-virtual {v5, v0}, Lr9;->a(I)V

    .line 562
    .line 563
    .line 564
    goto :goto_9

    .line 565
    :cond_d
    move-object/from16 v30, v2

    .line 566
    .line 567
    move/from16 v37, v4

    .line 568
    .line 569
    move-object/from16 v34, v7

    .line 570
    .line 571
    :goto_8
    move-object/from16 v32, v15

    .line 572
    .line 573
    const/4 v6, 0x4

    .line 574
    :cond_e
    :goto_9
    iget v0, v5, Lr9;->d:I

    .line 575
    .line 576
    if-eqz v0, :cond_17

    .line 577
    .line 578
    move/from16 v1, p0

    .line 579
    .line 580
    if-eq v0, v1, :cond_12

    .line 581
    .line 582
    const/4 v1, 0x2

    .line 583
    if-eq v0, v1, :cond_11

    .line 584
    .line 585
    const/4 v1, 0x3

    .line 586
    if-eq v0, v1, :cond_10

    .line 587
    .line 588
    if-ne v0, v6, :cond_f

    .line 589
    .line 590
    goto/16 :goto_b

    .line 591
    .line 592
    :cond_f
    invoke-static {}, Lyf0;->n()V

    .line 593
    .line 594
    .line 595
    const-wide/16 v23, 0x0

    .line 596
    .line 597
    return-wide v23

    .line 598
    :cond_10
    if-eqz v31, :cond_1a

    .line 599
    .line 600
    const/4 v0, 0x0

    .line 601
    invoke-virtual {v5, v0}, Lr9;->a(I)V

    .line 602
    .line 603
    .line 604
    goto/16 :goto_b

    .line 605
    .line 606
    :cond_11
    const/4 v0, 0x0

    .line 607
    if-nez v31, :cond_1a

    .line 608
    .line 609
    invoke-virtual {v5, v0}, Lr9;->a(I)V

    .line 610
    .line 611
    .line 612
    goto/16 :goto_b

    .line 613
    .line 614
    :cond_12
    if-eqz v31, :cond_16

    .line 615
    .line 616
    iget-wide v0, v14, Lq9;->e:J

    .line 617
    .line 618
    iget-wide v6, v5, Lr9;->h:J

    .line 619
    .line 620
    cmp-long v0, v0, v6

    .line 621
    .line 622
    if-gtz v0, :cond_13

    .line 623
    .line 624
    goto :goto_a

    .line 625
    :cond_13
    iget-wide v0, v5, Lr9;->i:J

    .line 626
    .line 627
    invoke-static {v3, v6, v7}, Lb11;->N(IJ)J

    .line 628
    .line 629
    .line 630
    move-result-wide v6

    .line 631
    sub-long v0, v9, v0

    .line 632
    .line 633
    invoke-static {v0, v1, v8}, Lb11;->y(JF)J

    .line 634
    .line 635
    .line 636
    move-result-wide v0

    .line 637
    add-long/2addr v0, v6

    .line 638
    move-object/from16 v2, v32

    .line 639
    .line 640
    iget-wide v6, v2, Lq9;->e:J

    .line 641
    .line 642
    iget-object v2, v2, Lq9;->b:Landroid/media/AudioTimestamp;

    .line 643
    .line 644
    iget-wide v11, v2, Landroid/media/AudioTimestamp;->nanoTime:J

    .line 645
    .line 646
    div-long v11, v11, v18

    .line 647
    .line 648
    invoke-static {v3, v6, v7}, Lb11;->N(IJ)J

    .line 649
    .line 650
    .line 651
    move-result-wide v2

    .line 652
    sub-long v6, v9, v11

    .line 653
    .line 654
    invoke-static {v6, v7, v8}, Lb11;->y(JF)J

    .line 655
    .line 656
    .line 657
    move-result-wide v6

    .line 658
    add-long/2addr v6, v2

    .line 659
    sub-long/2addr v6, v0

    .line 660
    invoke-static {v6, v7}, Ljava/lang/Math;->abs(J)J

    .line 661
    .line 662
    .line 663
    move-result-wide v0

    .line 664
    cmp-long v0, v0, v18

    .line 665
    .line 666
    if-gez v0, :cond_14

    .line 667
    .line 668
    const/4 v1, 0x2

    .line 669
    invoke-virtual {v5, v1}, Lr9;->a(I)V

    .line 670
    .line 671
    .line 672
    goto :goto_b

    .line 673
    :cond_14
    :goto_a
    iget-wide v0, v5, Lr9;->e:J

    .line 674
    .line 675
    sub-long/2addr v9, v0

    .line 676
    const-wide/32 v0, 0x1e8480

    .line 677
    .line 678
    .line 679
    cmp-long v0, v9, v0

    .line 680
    .line 681
    if-lez v0, :cond_15

    .line 682
    .line 683
    const/4 v1, 0x3

    .line 684
    invoke-virtual {v5, v1}, Lr9;->a(I)V

    .line 685
    .line 686
    .line 687
    goto :goto_b

    .line 688
    :cond_15
    iget-wide v0, v14, Lq9;->e:J

    .line 689
    .line 690
    iput-wide v0, v5, Lr9;->h:J

    .line 691
    .line 692
    move-object/from16 v0, v34

    .line 693
    .line 694
    iget-wide v0, v0, Landroid/media/AudioTimestamp;->nanoTime:J

    .line 695
    .line 696
    div-long v0, v0, v18

    .line 697
    .line 698
    iput-wide v0, v5, Lr9;->i:J

    .line 699
    .line 700
    goto :goto_b

    .line 701
    :cond_16
    const/4 v0, 0x0

    .line 702
    invoke-virtual {v5, v0}, Lr9;->a(I)V

    .line 703
    .line 704
    .line 705
    goto :goto_b

    .line 706
    :cond_17
    move-object/from16 v0, v34

    .line 707
    .line 708
    if-eqz v31, :cond_18

    .line 709
    .line 710
    iget-wide v0, v0, Landroid/media/AudioTimestamp;->nanoTime:J

    .line 711
    .line 712
    div-long v2, v0, v18

    .line 713
    .line 714
    iget-wide v6, v5, Lr9;->e:J

    .line 715
    .line 716
    cmp-long v2, v2, v6

    .line 717
    .line 718
    if-ltz v2, :cond_1a

    .line 719
    .line 720
    iget-wide v2, v14, Lq9;->e:J

    .line 721
    .line 722
    iput-wide v2, v5, Lr9;->h:J

    .line 723
    .line 724
    div-long v0, v0, v18

    .line 725
    .line 726
    iput-wide v0, v5, Lr9;->i:J

    .line 727
    .line 728
    const/4 v1, 0x1

    .line 729
    invoke-virtual {v5, v1}, Lr9;->a(I)V

    .line 730
    .line 731
    .line 732
    goto :goto_b

    .line 733
    :cond_18
    iget-wide v0, v5, Lr9;->e:J

    .line 734
    .line 735
    sub-long/2addr v9, v0

    .line 736
    cmp-long v0, v9, v21

    .line 737
    .line 738
    if-lez v0, :cond_1a

    .line 739
    .line 740
    const/4 v1, 0x3

    .line 741
    invoke-virtual {v5, v1}, Lr9;->a(I)V

    .line 742
    .line 743
    .line 744
    goto :goto_b

    .line 745
    :cond_19
    move-wide/from16 v27, v0

    .line 746
    .line 747
    move-object/from16 v30, v2

    .line 748
    .line 749
    move-object/from16 v25, v3

    .line 750
    .line 751
    move/from16 v37, v4

    .line 752
    .line 753
    move-object/from16 v26, v6

    .line 754
    .line 755
    const-wide/16 v18, 0x3e8

    .line 756
    .line 757
    :cond_1a
    :goto_b
    invoke-virtual/range {v25 .. v25}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 758
    .line 759
    .line 760
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 761
    .line 762
    .line 763
    move-result-wide v0

    .line 764
    div-long v0, v0, v18

    .line 765
    .line 766
    iget v2, v5, Lr9;->d:I

    .line 767
    .line 768
    const/4 v3, 0x2

    .line 769
    if-ne v2, v3, :cond_1b

    .line 770
    .line 771
    const/4 v6, 0x1

    .line 772
    goto :goto_c

    .line 773
    :cond_1b
    const/4 v6, 0x0

    .line 774
    :goto_c
    if-eqz v6, :cond_1c

    .line 775
    .line 776
    move-object/from16 v2, v30

    .line 777
    .line 778
    iget v3, v2, Lea;->i:F

    .line 779
    .line 780
    iget-object v4, v5, Lr9;->a:Lq9;

    .line 781
    .line 782
    iget-wide v7, v4, Lq9;->e:J

    .line 783
    .line 784
    iget-object v4, v4, Lq9;->b:Landroid/media/AudioTimestamp;

    .line 785
    .line 786
    iget-wide v9, v4, Landroid/media/AudioTimestamp;->nanoTime:J

    .line 787
    .line 788
    div-long v9, v9, v18

    .line 789
    .line 790
    iget v4, v5, Lr9;->b:I

    .line 791
    .line 792
    invoke-static {v4, v7, v8}, Lb11;->N(IJ)J

    .line 793
    .line 794
    .line 795
    move-result-wide v7

    .line 796
    sub-long v9, v0, v9

    .line 797
    .line 798
    invoke-static {v9, v10, v3}, Lb11;->y(JF)J

    .line 799
    .line 800
    .line 801
    move-result-wide v3

    .line 802
    add-long/2addr v3, v7

    .line 803
    :goto_d
    move-wide/from16 v7, v27

    .line 804
    .line 805
    move/from16 v9, v37

    .line 806
    .line 807
    goto :goto_e

    .line 808
    :cond_1c
    move-object/from16 v2, v30

    .line 809
    .line 810
    invoke-virtual {v2, v0, v1}, Lea;->b(J)J

    .line 811
    .line 812
    .line 813
    move-result-wide v3

    .line 814
    goto :goto_d

    .line 815
    :goto_e
    invoke-static {v9, v7, v8}, Lb11;->N(IJ)J

    .line 816
    .line 817
    .line 818
    move-result-wide v7

    .line 819
    cmp-long v9, v3, v7

    .line 820
    .line 821
    if-ltz v9, :cond_1d

    .line 822
    .line 823
    invoke-virtual {v2}, Lea;->e()V

    .line 824
    .line 825
    .line 826
    const/4 v0, 0x0

    .line 827
    invoke-virtual {v5, v0}, Lr9;->a(I)V

    .line 828
    .line 829
    .line 830
    goto :goto_11

    .line 831
    :cond_1d
    invoke-virtual/range {v26 .. v26}, Landroid/media/AudioTrack;->getPlayState()I

    .line 832
    .line 833
    .line 834
    move-result v7

    .line 835
    const/4 v8, 0x3

    .line 836
    if-ne v7, v8, :cond_21

    .line 837
    .line 838
    if-nez v6, :cond_1e

    .line 839
    .line 840
    iget v5, v5, Lr9;->d:I

    .line 841
    .line 842
    if-eqz v5, :cond_1f

    .line 843
    .line 844
    const/4 v6, 0x1

    .line 845
    if-ne v5, v6, :cond_1e

    .line 846
    .line 847
    goto :goto_f

    .line 848
    :cond_1e
    invoke-virtual {v2, v3, v4}, Lea;->d(J)V

    .line 849
    .line 850
    .line 851
    :cond_1f
    :goto_f
    iget-wide v5, v2, Lea;->z:J

    .line 852
    .line 853
    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    .line 854
    .line 855
    .line 856
    .line 857
    .line 858
    cmp-long v7, v5, v7

    .line 859
    .line 860
    if-eqz v7, :cond_20

    .line 861
    .line 862
    sub-long v5, v0, v5

    .line 863
    .line 864
    iget-wide v7, v2, Lea;->y:J

    .line 865
    .line 866
    sub-long v7, v3, v7

    .line 867
    .line 868
    iget v9, v2, Lea;->i:F

    .line 869
    .line 870
    invoke-static {v5, v6, v9}, Lb11;->y(JF)J

    .line 871
    .line 872
    .line 873
    move-result-wide v5

    .line 874
    iget-wide v9, v2, Lea;->y:J

    .line 875
    .line 876
    add-long/2addr v9, v5

    .line 877
    sub-long v11, v9, v3

    .line 878
    .line 879
    invoke-static {v11, v12}, Ljava/lang/Math;->abs(J)J

    .line 880
    .line 881
    .line 882
    move-result-wide v11

    .line 883
    const-wide/16 v23, 0x0

    .line 884
    .line 885
    cmp-long v7, v7, v23

    .line 886
    .line 887
    if-eqz v7, :cond_20

    .line 888
    .line 889
    const-wide/32 v7, 0xf4240

    .line 890
    .line 891
    .line 892
    cmp-long v7, v11, v7

    .line 893
    .line 894
    if-gez v7, :cond_20

    .line 895
    .line 896
    const-wide/16 v7, 0xa

    .line 897
    .line 898
    mul-long/2addr v5, v7

    .line 899
    const-wide/16 v7, 0x64

    .line 900
    .line 901
    div-long/2addr v5, v7

    .line 902
    sub-long v7, v9, v5

    .line 903
    .line 904
    add-long/2addr v9, v5

    .line 905
    invoke-static {v3, v4, v9, v10}, Ljava/lang/Math;->min(JJ)J

    .line 906
    .line 907
    .line 908
    move-result-wide v3

    .line 909
    invoke-static {v7, v8, v3, v4}, Ljava/lang/Math;->max(JJ)J

    .line 910
    .line 911
    .line 912
    move-result-wide v3

    .line 913
    :cond_20
    iput-wide v0, v2, Lea;->z:J

    .line 914
    .line 915
    iput-wide v3, v2, Lea;->y:J

    .line 916
    .line 917
    goto :goto_10

    .line 918
    :cond_21
    const/4 v1, 0x1

    .line 919
    if-ne v7, v1, :cond_22

    .line 920
    .line 921
    invoke-virtual {v2, v3, v4}, Lea;->d(J)V

    .line 922
    .line 923
    .line 924
    :cond_22
    :goto_10
    move-wide v7, v3

    .line 925
    :goto_11
    return-wide v7
.end method

.method public final b()J
    .locals 6

    .line 1
    iget-boolean v0, p0, Lz9;->g:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-wide v0, p0, Lz9;->l:J

    .line 6
    .line 7
    iget p0, p0, Lz9;->h:I

    .line 8
    .line 9
    int-to-long v2, p0

    .line 10
    sget-object p0, Lb11;->a:Ljava/lang/String;

    .line 11
    .line 12
    add-long/2addr v0, v2

    .line 13
    const-wide/16 v4, 0x1

    .line 14
    .line 15
    sub-long/2addr v0, v4

    .line 16
    div-long/2addr v0, v2

    .line 17
    return-wide v0

    .line 18
    :cond_0
    iget-wide v0, p0, Lz9;->m:J

    .line 19
    .line 20
    return-wide v0
.end method

.method public final c()Z
    .locals 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x1d

    .line 4
    .line 5
    if-lt v0, v1, :cond_0

    .line 6
    .line 7
    iget-object p0, p0, Lz9;->a:Landroid/media/AudioTrack;

    .line 8
    .line 9
    invoke-virtual {p0}, Landroid/media/AudioTrack;->isOffloadedPlayback()Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    if-eqz p0, :cond_0

    .line 14
    .line 15
    const/4 p0, 0x1

    .line 16
    return p0

    .line 17
    :cond_0
    const/4 p0, 0x0

    .line 18
    return p0
.end method

.method public final d(II)V
    .locals 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x1d

    .line 4
    .line 5
    if-ge v0, v1, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    iget-object p0, p0, Lz9;->a:Landroid/media/AudioTrack;

    .line 9
    .line 10
    invoke-virtual {p0, p1, p2}, Landroid/media/AudioTrack;->setOffloadDelayPadding(II)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public final e()V
    .locals 3

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x1d

    .line 4
    .line 5
    if-ge v0, v1, :cond_0

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    iget-object v0, p0, Lz9;->a:Landroid/media/AudioTrack;

    .line 9
    .line 10
    invoke-virtual {v0}, Landroid/media/AudioTrack;->getPlayState()I

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    const/4 v2, 0x3

    .line 15
    if-eq v1, v2, :cond_1

    .line 16
    .line 17
    :goto_0
    return-void

    .line 18
    :cond_1
    invoke-virtual {v0}, Landroid/media/AudioTrack;->setOffloadEndOfStream()V

    .line 19
    .line 20
    .line 21
    iget-object p0, p0, Lz9;->f:Lea;

    .line 22
    .line 23
    const/4 v0, 0x1

    .line 24
    iput-boolean v0, p0, Lea;->A:Z

    .line 25
    .line 26
    iget-object p0, p0, Lea;->h:Lr9;

    .line 27
    .line 28
    iget-object p0, p0, Lr9;->a:Lq9;

    .line 29
    .line 30
    iput-boolean v0, p0, Lq9;->f:Z

    .line 31
    .line 32
    return-void
.end method

.method public final f(Lsk0;)V
    .locals 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x1f

    .line 4
    .line 5
    if-ge v0, v1, :cond_0

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    invoke-virtual {p1}, Lsk0;->a()Landroid/media/metrics/LogSessionId;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    invoke-static {}, Lyf0;->b()Landroid/media/metrics/LogSessionId;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    invoke-virtual {p1, v0}, Landroid/media/metrics/LogSessionId;->equals(Ljava/lang/Object;)Z

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    if-nez v0, :cond_1

    .line 21
    .line 22
    iget-object p0, p0, Lz9;->a:Landroid/media/AudioTrack;

    .line 23
    .line 24
    invoke-virtual {p0, p1}, Landroid/media/AudioTrack;->setLogSessionId(Landroid/media/metrics/LogSessionId;)V

    .line 25
    .line 26
    .line 27
    :cond_1
    :goto_0
    return-void
.end method

.method public final g(IJLjava/nio/ByteBuffer;)Z
    .locals 10

    .line 1
    iget-object v0, p0, Lz9;->b:Ly8;

    .line 2
    .line 3
    iget-boolean v6, p0, Lz9;->g:Z

    .line 4
    .line 5
    if-nez v6, :cond_0

    .line 6
    .line 7
    iget v2, p0, Lz9;->o:I

    .line 8
    .line 9
    if-nez v2, :cond_0

    .line 10
    .line 11
    iget v2, v0, Ly8;->a:I

    .line 12
    .line 13
    invoke-static {p4, v2}, Lcn;->i(Ljava/nio/ByteBuffer;I)I

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    iput v2, p0, Lz9;->o:I

    .line 18
    .line 19
    :cond_0
    iget-object v2, p0, Lz9;->j:Lf80;

    .line 20
    .line 21
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 22
    .line 23
    .line 24
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 25
    .line 26
    .line 27
    move-result-object v3

    .line 28
    iget-object v4, v2, Lf80;->a:Ljava/lang/Thread;

    .line 29
    .line 30
    iget-object v5, p0, Lz9;->a:Landroid/media/AudioTrack;

    .line 31
    .line 32
    const/4 v7, 0x0

    .line 33
    const/4 v8, 0x1

    .line 34
    if-ne v3, v4, :cond_2

    .line 35
    .line 36
    invoke-virtual {p0}, Lz9;->b()J

    .line 37
    .line 38
    .line 39
    invoke-virtual {v5}, Landroid/media/AudioTrack;->getUnderrunCount()I

    .line 40
    .line 41
    .line 42
    move-result v3

    .line 43
    iget v4, p0, Lz9;->p:I

    .line 44
    .line 45
    if-le v3, v4, :cond_1

    .line 46
    .line 47
    move v4, v8

    .line 48
    goto :goto_0

    .line 49
    :cond_1
    move v4, v7

    .line 50
    :goto_0
    iput v3, p0, Lz9;->p:I

    .line 51
    .line 52
    if-eqz v4, :cond_2

    .line 53
    .line 54
    new-instance v3, Llq;

    .line 55
    .line 56
    const/16 v4, 0x1c

    .line 57
    .line 58
    invoke-direct {v3, v4}, Llq;-><init>(I)V

    .line 59
    .line 60
    .line 61
    const/4 v4, -0x1

    .line 62
    invoke-virtual {v2, v4, v3}, Lf80;->e(ILc80;)V

    .line 63
    .line 64
    .line 65
    :cond_2
    invoke-virtual {p4}, Ljava/nio/Buffer;->remaining()I

    .line 66
    .line 67
    .line 68
    move-result v9

    .line 69
    iget-boolean v0, v0, Ly8;->d:Z

    .line 70
    .line 71
    if-eqz v0, :cond_4

    .line 72
    .line 73
    const-wide/high16 v2, -0x8000000000000000L

    .line 74
    .line 75
    cmp-long v0, p2, v2

    .line 76
    .line 77
    if-nez v0, :cond_3

    .line 78
    .line 79
    iget-wide p2, p0, Lz9;->n:J

    .line 80
    .line 81
    goto :goto_1

    .line 82
    :cond_3
    iput-wide p2, p0, Lz9;->n:J

    .line 83
    .line 84
    :goto_1
    invoke-virtual {p4}, Ljava/nio/Buffer;->remaining()I

    .line 85
    .line 86
    .line 87
    move-result v2

    .line 88
    const-wide/16 v3, 0x3e8

    .line 89
    .line 90
    mul-long/2addr p2, v3

    .line 91
    const/4 v3, 0x1

    .line 92
    move-object v1, p4

    .line 93
    move-object v0, v5

    .line 94
    move-wide v4, p2

    .line 95
    invoke-virtual/range {v0 .. v5}, Landroid/media/AudioTrack;->write(Ljava/nio/ByteBuffer;IIJ)I

    .line 96
    .line 97
    .line 98
    move-result p2

    .line 99
    goto :goto_2

    .line 100
    :cond_4
    move-object v0, v5

    .line 101
    invoke-virtual {p4}, Ljava/nio/Buffer;->remaining()I

    .line 102
    .line 103
    .line 104
    move-result p2

    .line 105
    invoke-virtual {v0, p4, p2, v8}, Landroid/media/AudioTrack;->write(Ljava/nio/ByteBuffer;II)I

    .line 106
    .line 107
    .line 108
    move-result p2

    .line 109
    :goto_2
    if-gez p2, :cond_8

    .line 110
    .line 111
    const/4 p1, -0x6

    .line 112
    if-eq p2, p1, :cond_5

    .line 113
    .line 114
    const/16 p1, -0x20

    .line 115
    .line 116
    if-ne p2, p1, :cond_6

    .line 117
    .line 118
    :cond_5
    move v7, v8

    .line 119
    :cond_6
    if-eqz v7, :cond_7

    .line 120
    .line 121
    iget-object p0, p0, Lz9;->d:Ly31;

    .line 122
    .line 123
    if-eqz p0, :cond_7

    .line 124
    .line 125
    iget-object p0, p0, Ly31;->j:Ljava/lang/Object;

    .line 126
    .line 127
    check-cast p0, Lda;

    .line 128
    .line 129
    iget-object p1, p0, Lda;->i:Lg8;

    .line 130
    .line 131
    if-eqz p1, :cond_7

    .line 132
    .line 133
    sget-object p3, Ld8;->f:Ld8;

    .line 134
    .line 135
    iput-object p3, p0, Lda;->h:Ld8;

    .line 136
    .line 137
    invoke-virtual {p1, p3}, Lg8;->b(Ld8;)V

    .line 138
    .line 139
    .line 140
    :cond_7
    new-instance p0, Lr8;

    .line 141
    .line 142
    invoke-direct {p0, p2, v7}, Lr8;-><init>(IZ)V

    .line 143
    .line 144
    .line 145
    throw p0

    .line 146
    :cond_8
    if-ne p2, v9, :cond_9

    .line 147
    .line 148
    move v7, v8

    .line 149
    :cond_9
    if-eqz v6, :cond_a

    .line 150
    .line 151
    iget-wide v0, p0, Lz9;->l:J

    .line 152
    .line 153
    int-to-long p1, p2

    .line 154
    add-long/2addr v0, p1

    .line 155
    iput-wide v0, p0, Lz9;->l:J

    .line 156
    .line 157
    return v7

    .line 158
    :cond_a
    if-eqz v7, :cond_b

    .line 159
    .line 160
    iget-wide p2, p0, Lz9;->m:J

    .line 161
    .line 162
    iget v0, p0, Lz9;->o:I

    .line 163
    .line 164
    int-to-long v0, v0

    .line 165
    int-to-long v2, p1

    .line 166
    mul-long/2addr v0, v2

    .line 167
    add-long/2addr v0, p2

    .line 168
    iput-wide v0, p0, Lz9;->m:J

    .line 169
    .line 170
    :cond_b
    return v7
.end method
