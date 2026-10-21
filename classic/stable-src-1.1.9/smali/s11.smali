.class public final Ls11;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Lrc0;

.field public final b:Lx11;

.field public final c:J

.field public d:Z

.field public e:I

.field public f:J

.field public g:J

.field public h:J

.field public i:Z

.field public j:F

.field public k:Lrw0;

.field public l:Z

.field public m:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lrc0;J)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, Ls11;->a:Lrc0;

    .line 5
    .line 6
    iput-wide p3, p0, Ls11;->c:J

    .line 7
    .line 8
    new-instance p2, Lx11;

    .line 9
    .line 10
    invoke-direct {p2, p1}, Lx11;-><init>(Landroid/content/Context;)V

    .line 11
    .line 12
    .line 13
    iput-object p2, p0, Ls11;->b:Lx11;

    .line 14
    .line 15
    const/4 p1, 0x0

    .line 16
    iput p1, p0, Ls11;->e:I

    .line 17
    .line 18
    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    iput-wide p1, p0, Ls11;->f:J

    .line 24
    .line 25
    iput-wide p1, p0, Ls11;->h:J

    .line 26
    .line 27
    const/high16 p1, 0x3f800000    # 1.0f

    .line 28
    .line 29
    iput p1, p0, Ls11;->j:F

    .line 30
    .line 31
    sget-object p1, Lrw0;->a:Lrw0;

    .line 32
    .line 33
    iput-object p1, p0, Ls11;->k:Lrw0;

    .line 34
    .line 35
    return-void
.end method


# virtual methods
.method public final a(JJJJZZJJLnd;)I
    .locals 29

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-wide/from16 v1, p1

    .line 4
    .line 5
    move-wide/from16 v3, p3

    .line 6
    .line 7
    move-wide/from16 v5, p13

    .line 8
    .line 9
    move-object/from16 v8, p15

    .line 10
    .line 11
    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    iput-wide v9, v8, Lnd;->a:J

    .line 17
    .line 18
    iput-wide v9, v8, Lnd;->b:J

    .line 19
    .line 20
    iget-boolean v7, v0, Ls11;->d:Z

    .line 21
    .line 22
    if-eqz v7, :cond_0

    .line 23
    .line 24
    iget-wide v11, v0, Ls11;->f:J

    .line 25
    .line 26
    cmp-long v11, v11, v9

    .line 27
    .line 28
    if-nez v11, :cond_0

    .line 29
    .line 30
    iput-wide v3, v0, Ls11;->f:J

    .line 31
    .line 32
    :cond_0
    sub-long v11, v1, v3

    .line 33
    .line 34
    long-to-double v11, v11

    .line 35
    iget v13, v0, Ls11;->j:F

    .line 36
    .line 37
    float-to-double v13, v13

    .line 38
    div-double/2addr v11, v13

    .line 39
    double-to-long v11, v11

    .line 40
    if-eqz v7, :cond_1

    .line 41
    .line 42
    iget-object v7, v0, Ls11;->k:Lrw0;

    .line 43
    .line 44
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 45
    .line 46
    .line 47
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 48
    .line 49
    .line 50
    move-result-wide v13

    .line 51
    invoke-static {v13, v14}, Lb11;->I(J)J

    .line 52
    .line 53
    .line 54
    move-result-wide v13

    .line 55
    sub-long v13, v13, p5

    .line 56
    .line 57
    sub-long/2addr v11, v13

    .line 58
    :cond_1
    iput-wide v11, v8, Lnd;->a:J

    .line 59
    .line 60
    const/4 v13, 0x3

    .line 61
    if-eqz p9, :cond_2

    .line 62
    .line 63
    if-nez p10, :cond_2

    .line 64
    .line 65
    :goto_0
    move/from16 p5, v13

    .line 66
    .line 67
    goto/16 :goto_d

    .line 68
    .line 69
    :cond_2
    iget-boolean v7, v0, Ls11;->l:Z

    .line 70
    .line 71
    const/4 v14, 0x5

    .line 72
    const/4 v15, 0x1

    .line 73
    if-nez v7, :cond_5

    .line 74
    .line 75
    iget-object v1, v0, Ls11;->a:Lrc0;

    .line 76
    .line 77
    const/4 v7, 0x1

    .line 78
    move/from16 v6, p10

    .line 79
    .line 80
    move-wide v4, v3

    .line 81
    move-wide v2, v11

    .line 82
    invoke-virtual/range {v1 .. v7}, Lrc0;->Q0(JJZZ)Z

    .line 83
    .line 84
    .line 85
    move-result v1

    .line 86
    if-eqz v1, :cond_3

    .line 87
    .line 88
    goto/16 :goto_c

    .line 89
    .line 90
    :cond_3
    iget-boolean v1, v0, Ls11;->d:Z

    .line 91
    .line 92
    if-eqz v1, :cond_4

    .line 93
    .line 94
    iget-wide v1, v8, Lnd;->a:J

    .line 95
    .line 96
    const-wide/16 v3, 0x7530

    .line 97
    .line 98
    cmp-long v1, v1, v3

    .line 99
    .line 100
    if-gez v1, :cond_4

    .line 101
    .line 102
    goto :goto_0

    .line 103
    :cond_4
    iput-boolean v15, v0, Ls11;->m:Z

    .line 104
    .line 105
    return v14

    .line 106
    :cond_5
    iget-wide v3, v0, Ls11;->h:J

    .line 107
    .line 108
    cmp-long v3, v3, v9

    .line 109
    .line 110
    const-wide/16 v16, -0x7530

    .line 111
    .line 112
    const/4 v7, 0x2

    .line 113
    const/16 v18, 0x0

    .line 114
    .line 115
    if-eqz v3, :cond_7

    .line 116
    .line 117
    iget-boolean v3, v0, Ls11;->i:Z

    .line 118
    .line 119
    if-nez v3, :cond_7

    .line 120
    .line 121
    move-wide/from16 v19, v9

    .line 122
    .line 123
    :cond_6
    move/from16 v3, v18

    .line 124
    .line 125
    goto :goto_2

    .line 126
    :cond_7
    iget v3, v0, Ls11;->e:I

    .line 127
    .line 128
    if-eqz v3, :cond_b

    .line 129
    .line 130
    if-eq v3, v15, :cond_a

    .line 131
    .line 132
    if-eq v3, v7, :cond_9

    .line 133
    .line 134
    if-ne v3, v13, :cond_8

    .line 135
    .line 136
    iget-object v3, v0, Ls11;->k:Lrw0;

    .line 137
    .line 138
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 139
    .line 140
    .line 141
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 142
    .line 143
    .line 144
    move-result-wide v3

    .line 145
    invoke-static {v3, v4}, Lb11;->I(J)J

    .line 146
    .line 147
    .line 148
    move-result-wide v3

    .line 149
    move-wide/from16 v19, v9

    .line 150
    .line 151
    iget-wide v9, v0, Ls11;->g:J

    .line 152
    .line 153
    sub-long/2addr v3, v9

    .line 154
    iget-boolean v9, v0, Ls11;->d:Z

    .line 155
    .line 156
    if-eqz v9, :cond_6

    .line 157
    .line 158
    iget-wide v9, v0, Ls11;->f:J

    .line 159
    .line 160
    cmp-long v21, v9, v19

    .line 161
    .line 162
    if-eqz v21, :cond_6

    .line 163
    .line 164
    cmp-long v9, v9, p3

    .line 165
    .line 166
    if-eqz v9, :cond_6

    .line 167
    .line 168
    cmp-long v9, v11, v16

    .line 169
    .line 170
    if-gez v9, :cond_6

    .line 171
    .line 172
    const-wide/32 v9, 0x186a0

    .line 173
    .line 174
    .line 175
    cmp-long v3, v3, v9

    .line 176
    .line 177
    if-lez v3, :cond_6

    .line 178
    .line 179
    :goto_1
    move v3, v15

    .line 180
    goto :goto_2

    .line 181
    :cond_8
    invoke-static {}, Lyf0;->n()V

    .line 182
    .line 183
    .line 184
    return v18

    .line 185
    :cond_9
    move-wide/from16 v19, v9

    .line 186
    .line 187
    cmp-long v3, p3, p7

    .line 188
    .line 189
    if-ltz v3, :cond_6

    .line 190
    .line 191
    goto :goto_1

    .line 192
    :cond_a
    move-wide/from16 v19, v9

    .line 193
    .line 194
    goto :goto_1

    .line 195
    :cond_b
    move-wide/from16 v19, v9

    .line 196
    .line 197
    iget-boolean v3, v0, Ls11;->d:Z

    .line 198
    .line 199
    :goto_2
    if-eqz v3, :cond_c

    .line 200
    .line 201
    return v18

    .line 202
    :cond_c
    iget-boolean v3, v0, Ls11;->d:Z

    .line 203
    .line 204
    if-eqz v3, :cond_d

    .line 205
    .line 206
    iget-wide v3, v0, Ls11;->f:J

    .line 207
    .line 208
    cmp-long v3, p3, v3

    .line 209
    .line 210
    if-nez v3, :cond_e

    .line 211
    .line 212
    :cond_d
    move/from16 p6, v14

    .line 213
    .line 214
    goto/16 :goto_e

    .line 215
    .line 216
    :cond_e
    iget-object v3, v0, Ls11;->k:Lrw0;

    .line 217
    .line 218
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 219
    .line 220
    .line 221
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 222
    .line 223
    .line 224
    move-result-wide v3

    .line 225
    iget-object v9, v0, Ls11;->b:Lx11;

    .line 226
    .line 227
    iget-wide v10, v8, Lnd;->a:J

    .line 228
    .line 229
    const-wide/16 v21, 0x3e8

    .line 230
    .line 231
    mul-long v10, v10, v21

    .line 232
    .line 233
    add-long/2addr v10, v3

    .line 234
    move/from16 p5, v13

    .line 235
    .line 236
    move/from16 p6, v14

    .line 237
    .line 238
    iget-wide v13, v9, Lx11;->n:J

    .line 239
    .line 240
    cmp-long v12, v1, v13

    .line 241
    .line 242
    move/from16 p9, v7

    .line 243
    .line 244
    if-eqz v12, :cond_f

    .line 245
    .line 246
    iget-wide v7, v9, Lx11;->l:J

    .line 247
    .line 248
    iput-wide v7, v9, Lx11;->o:J

    .line 249
    .line 250
    iget-wide v7, v9, Lx11;->m:J

    .line 251
    .line 252
    iput-wide v7, v9, Lx11;->p:J

    .line 253
    .line 254
    iput-wide v13, v9, Lx11;->q:J

    .line 255
    .line 256
    iget-wide v7, v9, Lx11;->k:J

    .line 257
    .line 258
    iput-wide v7, v9, Lx11;->j:J

    .line 259
    .line 260
    :cond_f
    iget-wide v7, v9, Lx11;->o:J

    .line 261
    .line 262
    const-wide/16 v12, -0x1

    .line 263
    .line 264
    cmp-long v12, v7, v12

    .line 265
    .line 266
    if-eqz v12, :cond_12

    .line 267
    .line 268
    cmp-long v12, p11, v19

    .line 269
    .line 270
    if-eqz v12, :cond_10

    .line 271
    .line 272
    sub-long v7, v5, v7

    .line 273
    .line 274
    mul-long v7, v7, p11

    .line 275
    .line 276
    long-to-float v7, v7

    .line 277
    iget v8, v9, Lx11;->h:F

    .line 278
    .line 279
    :goto_3
    div-float/2addr v7, v8

    .line 280
    float-to-long v7, v7

    .line 281
    goto :goto_4

    .line 282
    :cond_10
    iget-wide v7, v9, Lx11;->q:J

    .line 283
    .line 284
    sub-long v7, v1, v7

    .line 285
    .line 286
    mul-long v7, v7, v21

    .line 287
    .line 288
    long-to-float v7, v7

    .line 289
    iget v8, v9, Lx11;->h:F

    .line 290
    .line 291
    goto :goto_3

    .line 292
    :goto_4
    iget-wide v12, v9, Lx11;->p:J

    .line 293
    .line 294
    add-long/2addr v12, v7

    .line 295
    sub-long v7, v10, v12

    .line 296
    .line 297
    invoke-static {v7, v8}, Ljava/lang/Math;->abs(J)J

    .line 298
    .line 299
    .line 300
    move-result-wide v7

    .line 301
    const-wide/32 v23, 0x1312d00

    .line 302
    .line 303
    .line 304
    cmp-long v7, v7, v23

    .line 305
    .line 306
    if-gtz v7, :cond_11

    .line 307
    .line 308
    move-wide v10, v12

    .line 309
    goto :goto_5

    .line 310
    :cond_11
    invoke-virtual {v9}, Lx11;->b()V

    .line 311
    .line 312
    .line 313
    :cond_12
    :goto_5
    iput-wide v5, v9, Lx11;->l:J

    .line 314
    .line 315
    iput-wide v10, v9, Lx11;->m:J

    .line 316
    .line 317
    iput-wide v1, v9, Lx11;->n:J

    .line 318
    .line 319
    iget-object v1, v9, Lx11;->c:Lu11;

    .line 320
    .line 321
    if-nez v1, :cond_14

    .line 322
    .line 323
    :cond_13
    :goto_6
    move-wide/from16 p7, v3

    .line 324
    .line 325
    goto/16 :goto_a

    .line 326
    .line 327
    :cond_14
    iget-wide v1, v1, Lu11;->k:J

    .line 328
    .line 329
    iget-object v5, v9, Lx11;->c:Lu11;

    .line 330
    .line 331
    iget-wide v5, v5, Lu11;->l:J

    .line 332
    .line 333
    cmp-long v7, v1, v19

    .line 334
    .line 335
    if-eqz v7, :cond_13

    .line 336
    .line 337
    cmp-long v7, v5, v19

    .line 338
    .line 339
    if-nez v7, :cond_15

    .line 340
    .line 341
    goto :goto_6

    .line 342
    :cond_15
    sub-long v7, v10, v1

    .line 343
    .line 344
    div-long/2addr v7, v5

    .line 345
    mul-long/2addr v7, v5

    .line 346
    add-long/2addr v7, v1

    .line 347
    cmp-long v1, v10, v7

    .line 348
    .line 349
    if-gtz v1, :cond_16

    .line 350
    .line 351
    sub-long v1, v7, v5

    .line 352
    .line 353
    goto :goto_7

    .line 354
    :cond_16
    add-long v1, v7, v5

    .line 355
    .line 356
    move-wide/from16 v27, v7

    .line 357
    .line 358
    move-wide v7, v1

    .line 359
    move-wide/from16 v1, v27

    .line 360
    .line 361
    :goto_7
    sub-long v12, v7, v10

    .line 362
    .line 363
    sub-long/2addr v10, v1

    .line 364
    sub-long v23, v12, v10

    .line 365
    .line 366
    invoke-static/range {v23 .. v24}, Ljava/lang/Math;->abs(J)J

    .line 367
    .line 368
    .line 369
    move-result-wide v23

    .line 370
    const-wide/16 v25, 0x2

    .line 371
    .line 372
    div-long v25, v5, v25

    .line 373
    .line 374
    cmp-long v14, v23, v25

    .line 375
    .line 376
    if-gez v14, :cond_1a

    .line 377
    .line 378
    const-wide/16 v25, 0x4

    .line 379
    .line 380
    move-wide/from16 p1, v1

    .line 381
    .line 382
    div-long v1, v5, v25

    .line 383
    .line 384
    cmp-long v14, v23, v1

    .line 385
    .line 386
    move-wide/from16 p7, v3

    .line 387
    .line 388
    if-gez v14, :cond_19

    .line 389
    .line 390
    const-wide/16 p11, 0x0

    .line 391
    .line 392
    iget-wide v3, v9, Lx11;->j:J

    .line 393
    .line 394
    cmp-long v14, v3, p11

    .line 395
    .line 396
    if-eqz v14, :cond_17

    .line 397
    .line 398
    iput-wide v3, v9, Lx11;->k:J

    .line 399
    .line 400
    goto :goto_8

    .line 401
    :cond_17
    cmp-long v3, v12, v10

    .line 402
    .line 403
    if-gez v3, :cond_18

    .line 404
    .line 405
    neg-long v1, v1

    .line 406
    :cond_18
    iput-wide v1, v9, Lx11;->k:J

    .line 407
    .line 408
    goto :goto_8

    .line 409
    :cond_19
    const-wide/16 v1, 0x0

    .line 410
    .line 411
    iput-wide v1, v9, Lx11;->k:J

    .line 412
    .line 413
    goto :goto_8

    .line 414
    :cond_1a
    move-wide/from16 p1, v1

    .line 415
    .line 416
    move-wide/from16 p7, v3

    .line 417
    .line 418
    iget-wide v1, v9, Lx11;->j:J

    .line 419
    .line 420
    iput-wide v1, v9, Lx11;->k:J

    .line 421
    .line 422
    :goto_8
    iget-wide v1, v9, Lx11;->k:J

    .line 423
    .line 424
    add-long/2addr v12, v1

    .line 425
    cmp-long v1, v12, v10

    .line 426
    .line 427
    if-gez v1, :cond_1b

    .line 428
    .line 429
    goto :goto_9

    .line 430
    :cond_1b
    move-wide/from16 v7, p1

    .line 431
    .line 432
    :goto_9
    const-wide/16 v1, 0x50

    .line 433
    .line 434
    mul-long/2addr v5, v1

    .line 435
    const-wide/16 v1, 0x64

    .line 436
    .line 437
    div-long/2addr v5, v1

    .line 438
    sub-long v10, v7, v5

    .line 439
    .line 440
    :goto_a
    move-object/from16 v8, p15

    .line 441
    .line 442
    iput-wide v10, v8, Lnd;->b:J

    .line 443
    .line 444
    sub-long v10, v10, p7

    .line 445
    .line 446
    div-long v1, v10, v21

    .line 447
    .line 448
    iput-wide v1, v8, Lnd;->a:J

    .line 449
    .line 450
    iget-wide v3, v0, Ls11;->h:J

    .line 451
    .line 452
    cmp-long v3, v3, v19

    .line 453
    .line 454
    if-eqz v3, :cond_1c

    .line 455
    .line 456
    iget-boolean v3, v0, Ls11;->i:Z

    .line 457
    .line 458
    if-nez v3, :cond_1c

    .line 459
    .line 460
    move v6, v15

    .line 461
    goto :goto_b

    .line 462
    :cond_1c
    move/from16 v6, v18

    .line 463
    .line 464
    :goto_b
    iget-object v0, v0, Ls11;->a:Lrc0;

    .line 465
    .line 466
    move-wide/from16 v3, p3

    .line 467
    .line 468
    move/from16 v5, p10

    .line 469
    .line 470
    invoke-virtual/range {v0 .. v6}, Lrc0;->Q0(JJZZ)Z

    .line 471
    .line 472
    .line 473
    move-result v0

    .line 474
    if-eqz v0, :cond_1d

    .line 475
    .line 476
    :goto_c
    const/4 v0, 0x4

    .line 477
    return v0

    .line 478
    :cond_1d
    iget-wide v0, v8, Lnd;->a:J

    .line 479
    .line 480
    cmp-long v2, v0, v16

    .line 481
    .line 482
    if-gez v2, :cond_1e

    .line 483
    .line 484
    if-nez p10, :cond_1e

    .line 485
    .line 486
    move/from16 v18, v15

    .line 487
    .line 488
    :cond_1e
    if-eqz v18, :cond_20

    .line 489
    .line 490
    if-eqz v6, :cond_1f

    .line 491
    .line 492
    :goto_d
    return p5

    .line 493
    :cond_1f
    return p9

    .line 494
    :cond_20
    const-wide/32 v2, 0xc350

    .line 495
    .line 496
    .line 497
    cmp-long v0, v0, v2

    .line 498
    .line 499
    if-lez v0, :cond_21

    .line 500
    .line 501
    goto :goto_e

    .line 502
    :cond_21
    return v15

    .line 503
    :goto_e
    return p6
.end method

.method public final b(Z)Z
    .locals 8

    .line 1
    const/4 v0, 0x1

    .line 2
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    .line 3
    .line 4
    .line 5
    .line 6
    .line 7
    if-eqz p1, :cond_1

    .line 8
    .line 9
    iget p1, p0, Ls11;->e:I

    .line 10
    .line 11
    const/4 v3, 0x3

    .line 12
    if-eq p1, v3, :cond_0

    .line 13
    .line 14
    iget-boolean p1, p0, Ls11;->m:Z

    .line 15
    .line 16
    if-eqz p1, :cond_1

    .line 17
    .line 18
    iget-boolean p1, p0, Ls11;->l:Z

    .line 19
    .line 20
    if-eqz p1, :cond_0

    .line 21
    .line 22
    goto :goto_0

    .line 23
    :cond_0
    iput-wide v1, p0, Ls11;->h:J

    .line 24
    .line 25
    return v0

    .line 26
    :cond_1
    :goto_0
    iget-wide v3, p0, Ls11;->h:J

    .line 27
    .line 28
    cmp-long p1, v3, v1

    .line 29
    .line 30
    const/4 v3, 0x0

    .line 31
    if-nez p1, :cond_2

    .line 32
    .line 33
    return v3

    .line 34
    :cond_2
    iget-object p1, p0, Ls11;->k:Lrw0;

    .line 35
    .line 36
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 37
    .line 38
    .line 39
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 40
    .line 41
    .line 42
    move-result-wide v4

    .line 43
    iget-wide v6, p0, Ls11;->h:J

    .line 44
    .line 45
    cmp-long p1, v4, v6

    .line 46
    .line 47
    if-gez p1, :cond_3

    .line 48
    .line 49
    return v0

    .line 50
    :cond_3
    iput-wide v1, p0, Ls11;->h:J

    .line 51
    .line 52
    return v3
.end method

.method public final c(Z)V
    .locals 4

    .line 1
    iput-boolean p1, p0, Ls11;->i:Z

    .line 2
    .line 3
    const-wide/16 v0, 0x0

    .line 4
    .line 5
    iget-wide v2, p0, Ls11;->c:J

    .line 6
    .line 7
    cmp-long p1, v2, v0

    .line 8
    .line 9
    if-lez p1, :cond_0

    .line 10
    .line 11
    iget-object p1, p0, Ls11;->k:Lrw0;

    .line 12
    .line 13
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 17
    .line 18
    .line 19
    move-result-wide v0

    .line 20
    add-long/2addr v0, v2

    .line 21
    goto :goto_0

    .line 22
    :cond_0
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    :goto_0
    iput-wide v0, p0, Ls11;->h:J

    .line 28
    .line 29
    return-void
.end method

.method public final d()V
    .locals 5

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Ls11;->d:Z

    .line 3
    .line 4
    iget-object v1, p0, Ls11;->k:Lrw0;

    .line 5
    .line 6
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    .line 8
    .line 9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 10
    .line 11
    .line 12
    move-result-wide v1

    .line 13
    invoke-static {v1, v2}, Lb11;->I(J)J

    .line 14
    .line 15
    .line 16
    move-result-wide v1

    .line 17
    iput-wide v1, p0, Ls11;->g:J

    .line 18
    .line 19
    iget-object p0, p0, Ls11;->b:Lx11;

    .line 20
    .line 21
    iput-boolean v0, p0, Lx11;->d:Z

    .line 22
    .line 23
    invoke-virtual {p0}, Lx11;->b()V

    .line 24
    .line 25
    .line 26
    iget-boolean v1, p0, Lx11;->b:Z

    .line 27
    .line 28
    if-nez v1, :cond_2

    .line 29
    .line 30
    iget-object v1, p0, Lx11;->a:Landroid/content/Context;

    .line 31
    .line 32
    const-string v2, "display"

    .line 33
    .line 34
    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v1

    .line 38
    check-cast v1, Landroid/hardware/display/DisplayManager;

    .line 39
    .line 40
    const/4 v2, 0x0

    .line 41
    if-nez v1, :cond_0

    .line 42
    .line 43
    goto :goto_1

    .line 44
    :cond_0
    :try_start_0
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    .line 45
    .line 46
    .line 47
    move-result-object v2
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 48
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 49
    .line 50
    const/16 v4, 0x21

    .line 51
    .line 52
    if-lt v3, v4, :cond_1

    .line 53
    .line 54
    new-instance v3, Lw11;

    .line 55
    .line 56
    invoke-direct {v3, v2, v1}, Lw11;-><init>(Landroid/view/Choreographer;Landroid/hardware/display/DisplayManager;)V

    .line 57
    .line 58
    .line 59
    :goto_0
    move-object v2, v3

    .line 60
    goto :goto_1

    .line 61
    :cond_1
    new-instance v3, Lv11;

    .line 62
    .line 63
    invoke-direct {v3, v2, v1}, Lu11;-><init>(Landroid/view/Choreographer;Landroid/hardware/display/DisplayManager;)V

    .line 64
    .line 65
    .line 66
    goto :goto_0

    .line 67
    :catch_0
    move-exception v1

    .line 68
    const-string v3, "VideoFrameReleaseHelper"

    .line 69
    .line 70
    const-string v4, "Vsync sampling disabled due to platform error"

    .line 71
    .line 72
    invoke-static {v3, v4, v1}, Lou1;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 73
    .line 74
    .line 75
    :goto_1
    iput-object v2, p0, Lx11;->c:Lu11;

    .line 76
    .line 77
    iput-boolean v0, p0, Lx11;->b:Z

    .line 78
    .line 79
    :cond_2
    iget-object v0, p0, Lx11;->c:Lu11;

    .line 80
    .line 81
    if-eqz v0, :cond_3

    .line 82
    .line 83
    invoke-virtual {v0}, Lu11;->a()V

    .line 84
    .line 85
    .line 86
    :cond_3
    const/4 v0, 0x0

    .line 87
    invoke-virtual {p0, v0}, Lx11;->c(Z)V

    .line 88
    .line 89
    .line 90
    return-void
.end method

.method public final e(I)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    if-eqz p1, :cond_2

    .line 3
    .line 4
    if-eq p1, v0, :cond_1

    .line 5
    .line 6
    const/4 v0, 0x2

    .line 7
    if-ne p1, v0, :cond_0

    .line 8
    .line 9
    iget p1, p0, Ls11;->e:I

    .line 10
    .line 11
    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    .line 12
    .line 13
    .line 14
    move-result p1

    .line 15
    iput p1, p0, Ls11;->e:I

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_0
    invoke-static {}, Lyf0;->n()V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    :cond_1
    const/4 p1, 0x0

    .line 23
    iput p1, p0, Ls11;->e:I

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_2
    iput v0, p0, Ls11;->e:I

    .line 27
    .line 28
    :goto_0
    iget-object p0, p0, Ls11;->b:Lx11;

    .line 29
    .line 30
    invoke-virtual {p0}, Lx11;->b()V

    .line 31
    .line 32
    .line 33
    return-void
.end method

.method public final f(Landroid/view/Surface;)V
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x1

    .line 3
    if-eqz p1, :cond_0

    .line 4
    .line 5
    move v2, v1

    .line 6
    goto :goto_0

    .line 7
    :cond_0
    move v2, v0

    .line 8
    :goto_0
    iput-boolean v2, p0, Ls11;->l:Z

    .line 9
    .line 10
    iput-boolean v0, p0, Ls11;->m:Z

    .line 11
    .line 12
    iget-object v0, p0, Ls11;->b:Lx11;

    .line 13
    .line 14
    iget-object v2, v0, Lx11;->e:Landroid/view/Surface;

    .line 15
    .line 16
    if-ne v2, p1, :cond_1

    .line 17
    .line 18
    goto :goto_1

    .line 19
    :cond_1
    invoke-virtual {v0}, Lx11;->a()V

    .line 20
    .line 21
    .line 22
    iput-object p1, v0, Lx11;->e:Landroid/view/Surface;

    .line 23
    .line 24
    invoke-virtual {v0, v1}, Lx11;->c(Z)V

    .line 25
    .line 26
    .line 27
    :goto_1
    iget p1, p0, Ls11;->e:I

    .line 28
    .line 29
    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    .line 30
    .line 31
    .line 32
    move-result p1

    .line 33
    iput p1, p0, Ls11;->e:I

    .line 34
    .line 35
    return-void
.end method

.method public final g(F)V
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    cmpl-float v0, p1, v0

    .line 3
    .line 4
    const/4 v1, 0x0

    .line 5
    if-lez v0, :cond_0

    .line 6
    .line 7
    const/4 v0, 0x1

    .line 8
    goto :goto_0

    .line 9
    :cond_0
    move v0, v1

    .line 10
    :goto_0
    invoke-static {v0}, Lza2;->f(Z)V

    .line 11
    .line 12
    .line 13
    iget v0, p0, Ls11;->j:F

    .line 14
    .line 15
    cmpl-float v0, p1, v0

    .line 16
    .line 17
    if-nez v0, :cond_1

    .line 18
    .line 19
    return-void

    .line 20
    :cond_1
    iput p1, p0, Ls11;->j:F

    .line 21
    .line 22
    iget-object p0, p0, Ls11;->b:Lx11;

    .line 23
    .line 24
    iput p1, p0, Lx11;->h:F

    .line 25
    .line 26
    invoke-virtual {p0, v1}, Lx11;->c(Z)V

    .line 27
    .line 28
    .line 29
    return-void
.end method
