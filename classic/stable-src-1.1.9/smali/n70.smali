.class public final Ln70;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Z

.field public b:Lv6;

.field public final c:Lup0;

.field public d:I

.field public e:Z

.field public f:Z

.field public final g:Ljava/util/ArrayList;

.field public h:Lf70;

.field public final i:Lhu0;


# direct methods
.method public constructor <init>(Lk70;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    new-instance v1, Ljava/util/concurrent/atomic/AtomicReference;

    .line 6
    .line 7
    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    const/4 v0, 0x1

    .line 11
    iput-boolean v0, p0, Ln70;->a:Z

    .line 12
    .line 13
    new-instance v0, Lv6;

    .line 14
    .line 15
    const/16 v1, 0xb

    .line 16
    .line 17
    invoke-direct {v0, v1}, Lv6;-><init>(I)V

    .line 18
    .line 19
    .line 20
    iput-object v0, p0, Ln70;->b:Lv6;

    .line 21
    .line 22
    new-instance v0, Lup0;

    .line 23
    .line 24
    invoke-direct {v0, p1}, Lup0;-><init>(Lk70;)V

    .line 25
    .line 26
    .line 27
    iput-object v0, p0, Ln70;->c:Lup0;

    .line 28
    .line 29
    new-instance p1, Ljava/util/ArrayList;

    .line 30
    .line 31
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 32
    .line 33
    .line 34
    iput-object p1, p0, Ln70;->g:Ljava/util/ArrayList;

    .line 35
    .line 36
    sget-object p1, Lf70;->j:Lf70;

    .line 37
    .line 38
    iput-object p1, p0, Ln70;->h:Lf70;

    .line 39
    .line 40
    new-instance v0, Lhu0;

    .line 41
    .line 42
    invoke-direct {v0, p1}, Lhu0;-><init>(Ljava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    iput-object v0, p0, Ln70;->i:Lhu0;

    .line 46
    .line 47
    return-void
.end method


# virtual methods
.method public final a(Lj70;)V
    .locals 42

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    const-string v2, "addObserver"

    .line 6
    .line 7
    invoke-virtual {v0, v2}, Ln70;->c(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    iget-object v2, v0, Ln70;->h:Lf70;

    .line 11
    .line 12
    sget-object v3, Lf70;->c:Lf70;

    .line 13
    .line 14
    if-ne v2, v3, :cond_0

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    sget-object v3, Lf70;->j:Lf70;

    .line 18
    .line 19
    :goto_0
    new-instance v2, Lm70;

    .line 20
    .line 21
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 22
    .line 23
    .line 24
    iput-object v3, v2, Lm70;->a:Lf70;

    .line 25
    .line 26
    sget-object v3, Lo70;->a:Ljava/util/HashMap;

    .line 27
    .line 28
    instance-of v3, v1, Li70;

    .line 29
    .line 30
    instance-of v4, v1, Les;

    .line 31
    .line 32
    const/4 v5, 0x2

    .line 33
    const/4 v6, 0x0

    .line 34
    const/4 v7, 0x0

    .line 35
    const/4 v8, 0x1

    .line 36
    if-eqz v3, :cond_1

    .line 37
    .line 38
    if-eqz v4, :cond_1

    .line 39
    .line 40
    new-instance v3, Lrn;

    .line 41
    .line 42
    move-object v4, v1

    .line 43
    check-cast v4, Les;

    .line 44
    .line 45
    move-object v9, v1

    .line 46
    check-cast v9, Li70;

    .line 47
    .line 48
    invoke-direct {v3, v4, v9}, Lrn;-><init>(Les;Li70;)V

    .line 49
    .line 50
    .line 51
    goto :goto_1

    .line 52
    :cond_1
    if-eqz v4, :cond_2

    .line 53
    .line 54
    new-instance v3, Lrn;

    .line 55
    .line 56
    move-object v4, v1

    .line 57
    check-cast v4, Les;

    .line 58
    .line 59
    invoke-direct {v3, v4, v6}, Lrn;-><init>(Les;Li70;)V

    .line 60
    .line 61
    .line 62
    goto :goto_1

    .line 63
    :cond_2
    if-eqz v3, :cond_3

    .line 64
    .line 65
    move-object v3, v1

    .line 66
    check-cast v3, Li70;

    .line 67
    .line 68
    goto :goto_1

    .line 69
    :cond_3
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 70
    .line 71
    .line 72
    move-result-object v3

    .line 73
    invoke-static {v3}, Lo70;->c(Ljava/lang/Class;)I

    .line 74
    .line 75
    .line 76
    move-result v4

    .line 77
    if-ne v4, v5, :cond_6

    .line 78
    .line 79
    sget-object v4, Lo70;->b:Ljava/util/HashMap;

    .line 80
    .line 81
    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    .line 83
    .line 84
    move-result-object v3

    .line 85
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 86
    .line 87
    .line 88
    check-cast v3, Ljava/util/List;

    .line 89
    .line 90
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 91
    .line 92
    .line 93
    move-result v4

    .line 94
    if-eq v4, v8, :cond_5

    .line 95
    .line 96
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 97
    .line 98
    .line 99
    move-result v4

    .line 100
    new-array v9, v4, [Lqz;

    .line 101
    .line 102
    if-gtz v4, :cond_4

    .line 103
    .line 104
    new-instance v3, Lxn0;

    .line 105
    .line 106
    invoke-direct {v3, v9, v8}, Lxn0;-><init>(Ljava/lang/Object;I)V

    .line 107
    .line 108
    .line 109
    goto :goto_1

    .line 110
    :cond_4
    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 111
    .line 112
    .line 113
    move-result-object v0

    .line 114
    check-cast v0, Ljava/lang/reflect/Constructor;

    .line 115
    .line 116
    invoke-static {v0, v1}, Lo70;->a(Ljava/lang/reflect/Constructor;Lj70;)V

    .line 117
    .line 118
    .line 119
    throw v6

    .line 120
    :cond_5
    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 121
    .line 122
    .line 123
    move-result-object v0

    .line 124
    check-cast v0, Ljava/lang/reflect/Constructor;

    .line 125
    .line 126
    invoke-static {v0, v1}, Lo70;->a(Ljava/lang/reflect/Constructor;Lj70;)V

    .line 127
    .line 128
    .line 129
    throw v6

    .line 130
    :cond_6
    new-instance v3, Lrn;

    .line 131
    .line 132
    invoke-direct {v3, v1}, Lrn;-><init>(Lj70;)V

    .line 133
    .line 134
    .line 135
    :goto_1
    iput-object v3, v2, Lm70;->b:Li70;

    .line 136
    .line 137
    iget-object v3, v0, Ln70;->b:Lv6;

    .line 138
    .line 139
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 140
    .line 141
    .line 142
    iget-object v4, v3, Lv6;->j:Ljava/lang/Object;

    .line 143
    .line 144
    check-cast v4, Lqg0;

    .line 145
    .line 146
    invoke-virtual {v4, v1}, Lvq0;->b(Ljava/lang/Object;)Ljava/lang/Object;

    .line 147
    .line 148
    .line 149
    move-result-object v9

    .line 150
    check-cast v9, Lgv;

    .line 151
    .line 152
    const/4 v10, 0x3

    .line 153
    if-eqz v9, :cond_7

    .line 154
    .line 155
    iget-object v3, v9, Lgv;->j:Lm70;

    .line 156
    .line 157
    move-object/from16 v17, v6

    .line 158
    .line 159
    move/from16 v20, v7

    .line 160
    .line 161
    move/from16 v18, v8

    .line 162
    .line 163
    move/from16 v25, v10

    .line 164
    .line 165
    goto/16 :goto_16

    .line 166
    .line 167
    :cond_7
    new-instance v9, Lgv;

    .line 168
    .line 169
    invoke-direct {v9, v1, v2}, Lgv;-><init>(Lj70;Lm70;)V

    .line 170
    .line 171
    .line 172
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    .line 173
    .line 174
    .line 175
    move-result v11

    .line 176
    const v12, -0x3361d2af    # -8.293031E7f

    .line 177
    .line 178
    .line 179
    mul-int/2addr v11, v12

    .line 180
    shl-int/lit8 v13, v11, 0x10

    .line 181
    .line 182
    xor-int/2addr v11, v13

    .line 183
    ushr-int/lit8 v13, v11, 0x7

    .line 184
    .line 185
    and-int/lit8 v11, v11, 0x7f

    .line 186
    .line 187
    iget v14, v4, Lvq0;->d:I

    .line 188
    .line 189
    and-int v15, v13, v14

    .line 190
    .line 191
    move-object/from16 v17, v6

    .line 192
    .line 193
    move/from16 v16, v7

    .line 194
    .line 195
    :goto_2
    iget-object v6, v4, Lvq0;->a:[J

    .line 196
    .line 197
    shr-int/lit8 v18, v15, 0x3

    .line 198
    .line 199
    and-int/lit8 v19, v15, 0x7

    .line 200
    .line 201
    move/from16 v20, v7

    .line 202
    .line 203
    shl-int/lit8 v7, v19, 0x3

    .line 204
    .line 205
    aget-wide v21, v6, v18

    .line 206
    .line 207
    ushr-long v21, v21, v7

    .line 208
    .line 209
    add-int/lit8 v18, v18, 0x1

    .line 210
    .line 211
    aget-wide v18, v6, v18

    .line 212
    .line 213
    rsub-int/lit8 v6, v7, 0x40

    .line 214
    .line 215
    shl-long v18, v18, v6

    .line 216
    .line 217
    int-to-long v6, v7

    .line 218
    neg-long v6, v6

    .line 219
    const/16 v23, 0x3f

    .line 220
    .line 221
    shr-long v6, v6, v23

    .line 222
    .line 223
    and-long v6, v18, v6

    .line 224
    .line 225
    or-long v6, v21, v6

    .line 226
    .line 227
    move/from16 v18, v8

    .line 228
    .line 229
    move-object/from16 v19, v9

    .line 230
    .line 231
    int-to-long v8, v11

    .line 232
    const-wide v21, 0x101010101010101L

    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    mul-long v23, v8, v21

    .line 238
    .line 239
    move/from16 v25, v10

    .line 240
    .line 241
    move/from16 v26, v11

    .line 242
    .line 243
    xor-long v10, v6, v23

    .line 244
    .line 245
    sub-long v21, v10, v21

    .line 246
    .line 247
    not-long v10, v10

    .line 248
    and-long v10, v21, v10

    .line 249
    .line 250
    const-wide v21, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    and-long v10, v10, v21

    .line 256
    .line 257
    :goto_3
    const-wide/16 v23, 0x0

    .line 258
    .line 259
    cmp-long v27, v10, v23

    .line 260
    .line 261
    if-eqz v27, :cond_9

    .line 262
    .line 263
    invoke-static {v10, v11}, Ljava/lang/Long;->numberOfTrailingZeros(J)I

    .line 264
    .line 265
    .line 266
    move-result v23

    .line 267
    shr-int/lit8 v23, v23, 0x3

    .line 268
    .line 269
    add-int v23, v15, v23

    .line 270
    .line 271
    and-int v23, v23, v14

    .line 272
    .line 273
    move/from16 v27, v12

    .line 274
    .line 275
    iget-object v12, v4, Lvq0;->b:[Ljava/lang/Object;

    .line 276
    .line 277
    aget-object v12, v12, v23

    .line 278
    .line 279
    invoke-static {v12, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 280
    .line 281
    .line 282
    move-result v12

    .line 283
    if-eqz v12, :cond_8

    .line 284
    .line 285
    move/from16 v5, v23

    .line 286
    .line 287
    goto/16 :goto_14

    .line 288
    .line 289
    :cond_8
    const-wide/16 v23, 0x1

    .line 290
    .line 291
    sub-long v23, v10, v23

    .line 292
    .line 293
    and-long v10, v10, v23

    .line 294
    .line 295
    move/from16 v12, v27

    .line 296
    .line 297
    goto :goto_3

    .line 298
    :cond_9
    move/from16 v27, v12

    .line 299
    .line 300
    not-long v10, v6

    .line 301
    const/4 v12, 0x6

    .line 302
    shl-long/2addr v10, v12

    .line 303
    and-long/2addr v6, v10

    .line 304
    and-long v6, v6, v21

    .line 305
    .line 306
    cmp-long v6, v6, v23

    .line 307
    .line 308
    const/16 v7, 0x8

    .line 309
    .line 310
    if-eqz v6, :cond_27

    .line 311
    .line 312
    invoke-virtual {v4, v13}, Lqg0;->c(I)I

    .line 313
    .line 314
    .line 315
    move-result v6

    .line 316
    iget v10, v4, Lqg0;->f:I

    .line 317
    .line 318
    const/4 v11, 0x7

    .line 319
    const-wide/16 v23, 0xff

    .line 320
    .line 321
    if-nez v10, :cond_a

    .line 322
    .line 323
    iget-object v10, v4, Lvq0;->a:[J

    .line 324
    .line 325
    shr-int/lit8 v16, v6, 0x3

    .line 326
    .line 327
    aget-wide v28, v10, v16

    .line 328
    .line 329
    and-int/lit8 v10, v6, 0x7

    .line 330
    .line 331
    shl-int/lit8 v10, v10, 0x3

    .line 332
    .line 333
    shr-long v28, v28, v10

    .line 334
    .line 335
    and-long v28, v28, v23

    .line 336
    .line 337
    const-wide/16 v30, 0xfe

    .line 338
    .line 339
    cmp-long v10, v28, v30

    .line 340
    .line 341
    if-nez v10, :cond_b

    .line 342
    .line 343
    :cond_a
    move-wide/from16 v28, v8

    .line 344
    .line 345
    const-wide/16 v36, 0x80

    .line 346
    .line 347
    goto/16 :goto_12

    .line 348
    .line 349
    :cond_b
    iget v6, v4, Lvq0;->d:I

    .line 350
    .line 351
    if-le v6, v7, :cond_15

    .line 352
    .line 353
    iget v6, v4, Lvq0;->e:I

    .line 354
    .line 355
    move-wide/from16 v28, v8

    .line 356
    .line 357
    move v9, v7

    .line 358
    int-to-long v7, v6

    .line 359
    invoke-static {v7, v8}, Lkotlin/ULong;->constructor-impl(J)J

    .line 360
    .line 361
    .line 362
    move-result-wide v6

    .line 363
    const-wide/16 v32, 0x20

    .line 364
    .line 365
    mul-long v6, v6, v32

    .line 366
    .line 367
    invoke-static {v6, v7}, Lkotlin/ULong;->constructor-impl(J)J

    .line 368
    .line 369
    .line 370
    move-result-wide v6

    .line 371
    iget v8, v4, Lvq0;->d:I

    .line 372
    .line 373
    move/from16 v32, v9

    .line 374
    .line 375
    int-to-long v9, v8

    .line 376
    invoke-static {v9, v10}, Lkotlin/ULong;->constructor-impl(J)J

    .line 377
    .line 378
    .line 379
    move-result-wide v8

    .line 380
    const-wide/16 v33, 0x19

    .line 381
    .line 382
    mul-long v8, v8, v33

    .line 383
    .line 384
    invoke-static {v8, v9}, Lkotlin/ULong;->constructor-impl(J)J

    .line 385
    .line 386
    .line 387
    move-result-wide v8

    .line 388
    invoke-static {v6, v7, v8, v9}, Ljava/lang/Long;->compareUnsigned(JJ)I

    .line 389
    .line 390
    .line 391
    move-result v6

    .line 392
    if-gtz v6, :cond_14

    .line 393
    .line 394
    iget-object v6, v4, Lvq0;->a:[J

    .line 395
    .line 396
    iget v7, v4, Lvq0;->d:I

    .line 397
    .line 398
    iget-object v8, v4, Lvq0;->b:[Ljava/lang/Object;

    .line 399
    .line 400
    iget-object v9, v4, Lvq0;->c:[Ljava/lang/Object;

    .line 401
    .line 402
    add-int/lit8 v10, v7, 0x7

    .line 403
    .line 404
    shr-int/lit8 v10, v10, 0x3

    .line 405
    .line 406
    move/from16 v12, v20

    .line 407
    .line 408
    :goto_4
    if-ge v12, v10, :cond_c

    .line 409
    .line 410
    aget-wide v34, v6, v12

    .line 411
    .line 412
    const-wide/16 v36, 0x80

    .line 413
    .line 414
    and-long v14, v34, v21

    .line 415
    .line 416
    move-object/from16 v16, v6

    .line 417
    .line 418
    not-long v5, v14

    .line 419
    ushr-long/2addr v14, v11

    .line 420
    add-long/2addr v5, v14

    .line 421
    const-wide v14, -0x101010101010102L

    .line 422
    .line 423
    .line 424
    .line 425
    .line 426
    and-long/2addr v5, v14

    .line 427
    aput-wide v5, v16, v12

    .line 428
    .line 429
    add-int/lit8 v12, v12, 0x1

    .line 430
    .line 431
    move-object/from16 v6, v16

    .line 432
    .line 433
    const/4 v5, 0x2

    .line 434
    goto :goto_4

    .line 435
    :cond_c
    move-object/from16 v16, v6

    .line 436
    .line 437
    const-wide/16 v36, 0x80

    .line 438
    .line 439
    invoke-static/range {v16 .. v16}, Lkotlin/collections/ArraysKt;->getLastIndex([J)I

    .line 440
    .line 441
    .line 442
    move-result v5

    .line 443
    add-int/lit8 v6, v5, -0x1

    .line 444
    .line 445
    aget-wide v14, v16, v6

    .line 446
    .line 447
    const-wide v21, 0xffffffffffffffL

    .line 448
    .line 449
    .line 450
    .line 451
    .line 452
    and-long v14, v14, v21

    .line 453
    .line 454
    const-wide/high16 v21, -0x100000000000000L

    .line 455
    .line 456
    or-long v14, v14, v21

    .line 457
    .line 458
    aput-wide v14, v16, v6

    .line 459
    .line 460
    aget-wide v14, v16, v20

    .line 461
    .line 462
    aput-wide v14, v16, v5

    .line 463
    .line 464
    move/from16 v5, v20

    .line 465
    .line 466
    :goto_5
    if-eq v5, v7, :cond_12

    .line 467
    .line 468
    shr-int/lit8 v6, v5, 0x3

    .line 469
    .line 470
    aget-wide v14, v16, v6

    .line 471
    .line 472
    and-int/lit8 v10, v5, 0x7

    .line 473
    .line 474
    shl-int/lit8 v10, v10, 0x3

    .line 475
    .line 476
    shr-long/2addr v14, v10

    .line 477
    and-long v14, v14, v23

    .line 478
    .line 479
    cmp-long v12, v14, v36

    .line 480
    .line 481
    if-nez v12, :cond_d

    .line 482
    .line 483
    :goto_6
    add-int/lit8 v5, v5, 0x1

    .line 484
    .line 485
    goto :goto_5

    .line 486
    :cond_d
    cmp-long v12, v14, v30

    .line 487
    .line 488
    if-eqz v12, :cond_e

    .line 489
    .line 490
    goto :goto_6

    .line 491
    :cond_e
    aget-object v12, v8, v5

    .line 492
    .line 493
    if-eqz v12, :cond_f

    .line 494
    .line 495
    invoke-virtual {v12}, Ljava/lang/Object;->hashCode()I

    .line 496
    .line 497
    .line 498
    move-result v12

    .line 499
    goto :goto_7

    .line 500
    :cond_f
    move/from16 v12, v20

    .line 501
    .line 502
    :goto_7
    mul-int v12, v12, v27

    .line 503
    .line 504
    shl-int/lit8 v14, v12, 0x10

    .line 505
    .line 506
    xor-int/2addr v12, v14

    .line 507
    ushr-int/lit8 v14, v12, 0x7

    .line 508
    .line 509
    invoke-virtual {v4, v14}, Lqg0;->c(I)I

    .line 510
    .line 511
    .line 512
    move-result v15

    .line 513
    and-int/2addr v14, v7

    .line 514
    sub-int v21, v15, v14

    .line 515
    .line 516
    and-int v21, v21, v7

    .line 517
    .line 518
    div-int/lit8 v11, v21, 0x8

    .line 519
    .line 520
    sub-int v14, v5, v14

    .line 521
    .line 522
    and-int/2addr v14, v7

    .line 523
    div-int/lit8 v14, v14, 0x8

    .line 524
    .line 525
    if-ne v11, v14, :cond_10

    .line 526
    .line 527
    and-int/lit8 v11, v12, 0x7f

    .line 528
    .line 529
    int-to-long v11, v11

    .line 530
    aget-wide v14, v16, v6

    .line 531
    .line 532
    move/from16 v21, v5

    .line 533
    .line 534
    move/from16 v26, v6

    .line 535
    .line 536
    shl-long v5, v23, v10

    .line 537
    .line 538
    not-long v5, v5

    .line 539
    and-long/2addr v5, v14

    .line 540
    shl-long v10, v11, v10

    .line 541
    .line 542
    or-long/2addr v5, v10

    .line 543
    aput-wide v5, v16, v26

    .line 544
    .line 545
    invoke-static/range {v16 .. v16}, Lkotlin/collections/ArraysKt;->getLastIndex([J)I

    .line 546
    .line 547
    .line 548
    move-result v5

    .line 549
    aget-wide v10, v16, v20

    .line 550
    .line 551
    aput-wide v10, v16, v5

    .line 552
    .line 553
    add-int/lit8 v5, v21, 0x1

    .line 554
    .line 555
    :goto_8
    const/4 v11, 0x7

    .line 556
    goto :goto_5

    .line 557
    :cond_10
    move/from16 v21, v5

    .line 558
    .line 559
    move/from16 v26, v6

    .line 560
    .line 561
    shr-int/lit8 v5, v15, 0x3

    .line 562
    .line 563
    aget-wide v38, v16, v5

    .line 564
    .line 565
    and-int/lit8 v6, v15, 0x7

    .line 566
    .line 567
    shl-int/lit8 v6, v6, 0x3

    .line 568
    .line 569
    shr-long v40, v38, v6

    .line 570
    .line 571
    and-long v40, v40, v23

    .line 572
    .line 573
    cmp-long v11, v40, v36

    .line 574
    .line 575
    if-nez v11, :cond_11

    .line 576
    .line 577
    and-int/lit8 v11, v12, 0x7f

    .line 578
    .line 579
    int-to-long v11, v11

    .line 580
    move v14, v5

    .line 581
    move/from16 v35, v6

    .line 582
    .line 583
    shl-long v5, v23, v35

    .line 584
    .line 585
    not-long v5, v5

    .line 586
    and-long v5, v38, v5

    .line 587
    .line 588
    shl-long v11, v11, v35

    .line 589
    .line 590
    or-long/2addr v5, v11

    .line 591
    aput-wide v5, v16, v14

    .line 592
    .line 593
    aget-wide v5, v16, v26

    .line 594
    .line 595
    shl-long v11, v23, v10

    .line 596
    .line 597
    not-long v11, v11

    .line 598
    and-long/2addr v5, v11

    .line 599
    shl-long v10, v36, v10

    .line 600
    .line 601
    or-long/2addr v5, v10

    .line 602
    aput-wide v5, v16, v26

    .line 603
    .line 604
    aget-object v5, v8, v21

    .line 605
    .line 606
    aput-object v5, v8, v15

    .line 607
    .line 608
    aput-object v17, v8, v21

    .line 609
    .line 610
    aget-object v5, v9, v21

    .line 611
    .line 612
    aput-object v5, v9, v15

    .line 613
    .line 614
    aput-object v17, v9, v21

    .line 615
    .line 616
    move/from16 v5, v21

    .line 617
    .line 618
    goto :goto_9

    .line 619
    :cond_11
    move v14, v5

    .line 620
    move/from16 v35, v6

    .line 621
    .line 622
    and-int/lit8 v5, v12, 0x7f

    .line 623
    .line 624
    int-to-long v5, v5

    .line 625
    shl-long v10, v23, v35

    .line 626
    .line 627
    not-long v10, v10

    .line 628
    and-long v10, v38, v10

    .line 629
    .line 630
    shl-long v5, v5, v35

    .line 631
    .line 632
    or-long/2addr v5, v10

    .line 633
    aput-wide v5, v16, v14

    .line 634
    .line 635
    aget-object v5, v8, v15

    .line 636
    .line 637
    aget-object v6, v8, v21

    .line 638
    .line 639
    aput-object v6, v8, v15

    .line 640
    .line 641
    aput-object v5, v8, v21

    .line 642
    .line 643
    aget-object v5, v9, v15

    .line 644
    .line 645
    aget-object v6, v9, v21

    .line 646
    .line 647
    aput-object v6, v9, v15

    .line 648
    .line 649
    aput-object v5, v9, v21

    .line 650
    .line 651
    add-int/lit8 v5, v21, -0x1

    .line 652
    .line 653
    :goto_9
    invoke-static/range {v16 .. v16}, Lkotlin/collections/ArraysKt;->getLastIndex([J)I

    .line 654
    .line 655
    .line 656
    move-result v6

    .line 657
    aget-wide v10, v16, v20

    .line 658
    .line 659
    aput-wide v10, v16, v6

    .line 660
    .line 661
    add-int/lit8 v5, v5, 0x1

    .line 662
    .line 663
    goto :goto_8

    .line 664
    :cond_12
    iget v5, v4, Lvq0;->d:I

    .line 665
    .line 666
    sget-object v6, Lwq0;->a:[J

    .line 667
    .line 668
    const/4 v6, 0x7

    .line 669
    if-ne v5, v6, :cond_13

    .line 670
    .line 671
    const/4 v12, 0x6

    .line 672
    goto :goto_a

    .line 673
    :cond_13
    div-int/lit8 v6, v5, 0x8

    .line 674
    .line 675
    sub-int v12, v5, v6

    .line 676
    .line 677
    :goto_a
    iget v5, v4, Lvq0;->e:I

    .line 678
    .line 679
    sub-int/2addr v12, v5

    .line 680
    iput v12, v4, Lqg0;->f:I

    .line 681
    .line 682
    goto/16 :goto_11

    .line 683
    .line 684
    :cond_14
    :goto_b
    const-wide/16 v36, 0x80

    .line 685
    .line 686
    goto :goto_c

    .line 687
    :cond_15
    move-wide/from16 v28, v8

    .line 688
    .line 689
    goto :goto_b

    .line 690
    :goto_c
    iget v5, v4, Lvq0;->d:I

    .line 691
    .line 692
    sget-object v6, Lwq0;->a:[J

    .line 693
    .line 694
    if-nez v5, :cond_16

    .line 695
    .line 696
    const/4 v12, 0x6

    .line 697
    goto :goto_d

    .line 698
    :cond_16
    mul-int/lit8 v6, v5, 0x2

    .line 699
    .line 700
    add-int/lit8 v12, v6, 0x1

    .line 701
    .line 702
    :goto_d
    iget-object v6, v4, Lvq0;->a:[J

    .line 703
    .line 704
    iget-object v7, v4, Lvq0;->b:[Ljava/lang/Object;

    .line 705
    .line 706
    iget-object v8, v4, Lvq0;->c:[Ljava/lang/Object;

    .line 707
    .line 708
    invoke-virtual {v4, v12}, Lqg0;->d(I)V

    .line 709
    .line 710
    .line 711
    iget-object v9, v4, Lvq0;->a:[J

    .line 712
    .line 713
    iget-object v10, v4, Lvq0;->b:[Ljava/lang/Object;

    .line 714
    .line 715
    iget-object v11, v4, Lvq0;->c:[Ljava/lang/Object;

    .line 716
    .line 717
    iget v12, v4, Lvq0;->d:I

    .line 718
    .line 719
    move/from16 v14, v20

    .line 720
    .line 721
    :goto_e
    if-ge v14, v5, :cond_19

    .line 722
    .line 723
    shr-int/lit8 v15, v14, 0x3

    .line 724
    .line 725
    aget-wide v15, v6, v15

    .line 726
    .line 727
    and-int/lit8 v21, v14, 0x7

    .line 728
    .line 729
    shl-int/lit8 v21, v21, 0x3

    .line 730
    .line 731
    shr-long v15, v15, v21

    .line 732
    .line 733
    and-long v15, v15, v23

    .line 734
    .line 735
    cmp-long v15, v15, v36

    .line 736
    .line 737
    if-gez v15, :cond_18

    .line 738
    .line 739
    aget-object v15, v7, v14

    .line 740
    .line 741
    if-eqz v15, :cond_17

    .line 742
    .line 743
    invoke-virtual {v15}, Ljava/lang/Object;->hashCode()I

    .line 744
    .line 745
    .line 746
    move-result v16

    .line 747
    goto :goto_f

    .line 748
    :cond_17
    move/from16 v16, v20

    .line 749
    .line 750
    :goto_f
    mul-int v16, v16, v27

    .line 751
    .line 752
    shl-int/lit8 v21, v16, 0x10

    .line 753
    .line 754
    xor-int v16, v16, v21

    .line 755
    .line 756
    move/from16 v21, v5

    .line 757
    .line 758
    ushr-int/lit8 v5, v16, 0x7

    .line 759
    .line 760
    invoke-virtual {v4, v5}, Lqg0;->c(I)I

    .line 761
    .line 762
    .line 763
    move-result v5

    .line 764
    move/from16 v26, v5

    .line 765
    .line 766
    and-int/lit8 v5, v16, 0x7f

    .line 767
    .line 768
    move-object/from16 v16, v6

    .line 769
    .line 770
    int-to-long v5, v5

    .line 771
    shr-int/lit8 v30, v26, 0x3

    .line 772
    .line 773
    and-int/lit8 v31, v26, 0x7

    .line 774
    .line 775
    shl-int/lit8 v31, v31, 0x3

    .line 776
    .line 777
    aget-wide v32, v9, v30

    .line 778
    .line 779
    move-wide/from16 v38, v5

    .line 780
    .line 781
    shl-long v5, v23, v31

    .line 782
    .line 783
    not-long v5, v5

    .line 784
    and-long v5, v32, v5

    .line 785
    .line 786
    shl-long v31, v38, v31

    .line 787
    .line 788
    or-long v5, v5, v31

    .line 789
    .line 790
    aput-wide v5, v9, v30

    .line 791
    .line 792
    add-int/lit8 v30, v26, -0x7

    .line 793
    .line 794
    and-int v30, v30, v12

    .line 795
    .line 796
    const/16 v22, 0x7

    .line 797
    .line 798
    and-int/lit8 v31, v12, 0x7

    .line 799
    .line 800
    add-int v30, v30, v31

    .line 801
    .line 802
    shr-int/lit8 v30, v30, 0x3

    .line 803
    .line 804
    aput-wide v5, v9, v30

    .line 805
    .line 806
    aput-object v15, v10, v26

    .line 807
    .line 808
    aget-object v5, v8, v14

    .line 809
    .line 810
    aput-object v5, v11, v26

    .line 811
    .line 812
    goto :goto_10

    .line 813
    :cond_18
    move/from16 v21, v5

    .line 814
    .line 815
    move-object/from16 v16, v6

    .line 816
    .line 817
    :goto_10
    add-int/lit8 v14, v14, 0x1

    .line 818
    .line 819
    move-object/from16 v6, v16

    .line 820
    .line 821
    move/from16 v5, v21

    .line 822
    .line 823
    goto :goto_e

    .line 824
    :cond_19
    :goto_11
    invoke-virtual {v4, v13}, Lqg0;->c(I)I

    .line 825
    .line 826
    .line 827
    move-result v6

    .line 828
    :goto_12
    iget v5, v4, Lvq0;->e:I

    .line 829
    .line 830
    add-int/lit8 v5, v5, 0x1

    .line 831
    .line 832
    iput v5, v4, Lvq0;->e:I

    .line 833
    .line 834
    iget v5, v4, Lqg0;->f:I

    .line 835
    .line 836
    iget-object v7, v4, Lvq0;->a:[J

    .line 837
    .line 838
    shr-int/lit8 v8, v6, 0x3

    .line 839
    .line 840
    aget-wide v9, v7, v8

    .line 841
    .line 842
    and-int/lit8 v11, v6, 0x7

    .line 843
    .line 844
    shl-int/lit8 v11, v11, 0x3

    .line 845
    .line 846
    shr-long v12, v9, v11

    .line 847
    .line 848
    and-long v12, v12, v23

    .line 849
    .line 850
    cmp-long v12, v12, v36

    .line 851
    .line 852
    if-nez v12, :cond_1a

    .line 853
    .line 854
    move/from16 v12, v18

    .line 855
    .line 856
    goto :goto_13

    .line 857
    :cond_1a
    move/from16 v12, v20

    .line 858
    .line 859
    :goto_13
    sub-int/2addr v5, v12

    .line 860
    iput v5, v4, Lqg0;->f:I

    .line 861
    .line 862
    iget v5, v4, Lvq0;->d:I

    .line 863
    .line 864
    shl-long v12, v23, v11

    .line 865
    .line 866
    not-long v12, v12

    .line 867
    and-long/2addr v9, v12

    .line 868
    shl-long v11, v28, v11

    .line 869
    .line 870
    or-long/2addr v9, v11

    .line 871
    aput-wide v9, v7, v8

    .line 872
    .line 873
    add-int/lit8 v8, v6, -0x7

    .line 874
    .line 875
    and-int/2addr v8, v5

    .line 876
    const/16 v22, 0x7

    .line 877
    .line 878
    and-int/lit8 v5, v5, 0x7

    .line 879
    .line 880
    add-int/2addr v8, v5

    .line 881
    shr-int/lit8 v5, v8, 0x3

    .line 882
    .line 883
    aput-wide v9, v7, v5

    .line 884
    .line 885
    not-int v5, v6

    .line 886
    :goto_14
    if-gez v5, :cond_1b

    .line 887
    .line 888
    not-int v5, v5

    .line 889
    :cond_1b
    iget-object v6, v4, Lvq0;->b:[Ljava/lang/Object;

    .line 890
    .line 891
    aput-object v1, v6, v5

    .line 892
    .line 893
    iget-object v4, v4, Lvq0;->c:[Ljava/lang/Object;

    .line 894
    .line 895
    aput-object v19, v4, v5

    .line 896
    .line 897
    iget-object v4, v3, Lv6;->l:Ljava/lang/Object;

    .line 898
    .line 899
    check-cast v4, Lgv;

    .line 900
    .line 901
    if-nez v4, :cond_1c

    .line 902
    .line 903
    move-object/from16 v5, v19

    .line 904
    .line 905
    iput-object v5, v3, Lv6;->k:Ljava/lang/Object;

    .line 906
    .line 907
    iput-object v5, v3, Lv6;->l:Ljava/lang/Object;

    .line 908
    .line 909
    goto :goto_15

    .line 910
    :cond_1c
    move-object/from16 v5, v19

    .line 911
    .line 912
    iput-object v5, v4, Lgv;->k:Lgv;

    .line 913
    .line 914
    iput-object v4, v5, Lgv;->l:Lgv;

    .line 915
    .line 916
    iput-object v5, v3, Lv6;->l:Ljava/lang/Object;

    .line 917
    .line 918
    :goto_15
    move-object/from16 v3, v17

    .line 919
    .line 920
    :goto_16
    if-eqz v3, :cond_1d

    .line 921
    .line 922
    goto :goto_17

    .line 923
    :cond_1d
    iget-object v3, v0, Ln70;->c:Lup0;

    .line 924
    .line 925
    iget-object v3, v3, Lup0;->j:Ljava/lang/Object;

    .line 926
    .line 927
    check-cast v3, Ljava/lang/ref/WeakReference;

    .line 928
    .line 929
    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 930
    .line 931
    .line 932
    move-result-object v3

    .line 933
    check-cast v3, Lk70;

    .line 934
    .line 935
    if-nez v3, :cond_1e

    .line 936
    .line 937
    :goto_17
    return-void

    .line 938
    :cond_1e
    iget v4, v0, Ln70;->d:I

    .line 939
    .line 940
    if-nez v4, :cond_20

    .line 941
    .line 942
    iget-boolean v4, v0, Ln70;->e:Z

    .line 943
    .line 944
    if-eqz v4, :cond_1f

    .line 945
    .line 946
    goto :goto_18

    .line 947
    :cond_1f
    move/from16 v7, v20

    .line 948
    .line 949
    goto :goto_19

    .line 950
    :cond_20
    :goto_18
    move/from16 v7, v18

    .line 951
    .line 952
    :goto_19
    invoke-virtual/range {p0 .. p1}, Ln70;->b(Lj70;)Lf70;

    .line 953
    .line 954
    .line 955
    move-result-object v4

    .line 956
    iget v5, v0, Ln70;->d:I

    .line 957
    .line 958
    add-int/lit8 v5, v5, 0x1

    .line 959
    .line 960
    iput v5, v0, Ln70;->d:I

    .line 961
    .line 962
    :goto_1a
    iget-object v5, v2, Lm70;->a:Lf70;

    .line 963
    .line 964
    invoke-virtual {v5, v4}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 965
    .line 966
    .line 967
    move-result v4

    .line 968
    if-gez v4, :cond_25

    .line 969
    .line 970
    iget-object v4, v0, Ln70;->b:Lv6;

    .line 971
    .line 972
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 973
    .line 974
    .line 975
    iget-object v4, v4, Lv6;->j:Ljava/lang/Object;

    .line 976
    .line 977
    check-cast v4, Lqg0;

    .line 978
    .line 979
    invoke-virtual {v4, v1}, Lvq0;->a(Ljava/lang/Object;)Z

    .line 980
    .line 981
    .line 982
    move-result v4

    .line 983
    if-eqz v4, :cond_25

    .line 984
    .line 985
    iget-object v4, v2, Lm70;->a:Lf70;

    .line 986
    .line 987
    iget-object v5, v0, Ln70;->g:Ljava/util/ArrayList;

    .line 988
    .line 989
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 990
    .line 991
    .line 992
    sget-object v4, Le70;->Companion:Lc70;

    .line 993
    .line 994
    iget-object v6, v2, Lm70;->a:Lf70;

    .line 995
    .line 996
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 997
    .line 998
    .line 999
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1000
    .line 1001
    .line 1002
    invoke-virtual {v6}, Ljava/lang/Enum;->ordinal()I

    .line 1003
    .line 1004
    .line 1005
    move-result v4

    .line 1006
    move/from16 v6, v18

    .line 1007
    .line 1008
    if-eq v4, v6, :cond_23

    .line 1009
    .line 1010
    const/4 v8, 0x2

    .line 1011
    if-eq v4, v8, :cond_22

    .line 1012
    .line 1013
    move/from16 v9, v25

    .line 1014
    .line 1015
    if-eq v4, v9, :cond_21

    .line 1016
    .line 1017
    move-object/from16 v4, v17

    .line 1018
    .line 1019
    goto :goto_1b

    .line 1020
    :cond_21
    sget-object v4, Le70;->ON_RESUME:Le70;

    .line 1021
    .line 1022
    goto :goto_1b

    .line 1023
    :cond_22
    move/from16 v9, v25

    .line 1024
    .line 1025
    sget-object v4, Le70;->ON_START:Le70;

    .line 1026
    .line 1027
    goto :goto_1b

    .line 1028
    :cond_23
    move/from16 v9, v25

    .line 1029
    .line 1030
    const/4 v8, 0x2

    .line 1031
    sget-object v4, Le70;->ON_CREATE:Le70;

    .line 1032
    .line 1033
    :goto_1b
    if-eqz v4, :cond_24

    .line 1034
    .line 1035
    invoke-virtual {v2, v3, v4}, Lm70;->a(Lk70;Le70;)V

    .line 1036
    .line 1037
    .line 1038
    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->n(Ljava/util/ArrayList;)V

    .line 1039
    .line 1040
    .line 1041
    invoke-virtual/range {p0 .. p1}, Ln70;->b(Lj70;)Lf70;

    .line 1042
    .line 1043
    .line 1044
    move-result-object v4

    .line 1045
    move/from16 v18, v6

    .line 1046
    .line 1047
    move/from16 v25, v9

    .line 1048
    .line 1049
    goto :goto_1a

    .line 1050
    :cond_24
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 1051
    .line 1052
    iget-object v1, v2, Lm70;->a:Lf70;

    .line 1053
    .line 1054
    new-instance v2, Ljava/lang/StringBuilder;

    .line 1055
    .line 1056
    const-string v3, "no event up from "

    .line 1057
    .line 1058
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1059
    .line 1060
    .line 1061
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1062
    .line 1063
    .line 1064
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1065
    .line 1066
    .line 1067
    move-result-object v1

    .line 1068
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 1069
    .line 1070
    .line 1071
    throw v0

    .line 1072
    :cond_25
    if-nez v7, :cond_26

    .line 1073
    .line 1074
    invoke-virtual {v0}, Ln70;->f()V

    .line 1075
    .line 1076
    .line 1077
    :cond_26
    iget v1, v0, Ln70;->d:I

    .line 1078
    .line 1079
    add-int/lit8 v1, v1, -0x1

    .line 1080
    .line 1081
    iput v1, v0, Ln70;->d:I

    .line 1082
    .line 1083
    return-void

    .line 1084
    :cond_27
    move v8, v5

    .line 1085
    move/from16 v32, v7

    .line 1086
    .line 1087
    move/from16 v6, v18

    .line 1088
    .line 1089
    move-object/from16 v5, v19

    .line 1090
    .line 1091
    move/from16 v9, v25

    .line 1092
    .line 1093
    add-int/lit8 v16, v16, 0x8

    .line 1094
    .line 1095
    add-int v15, v15, v16

    .line 1096
    .line 1097
    and-int/2addr v15, v14

    .line 1098
    move v10, v9

    .line 1099
    move/from16 v7, v20

    .line 1100
    .line 1101
    move/from16 v11, v26

    .line 1102
    .line 1103
    move/from16 v12, v27

    .line 1104
    .line 1105
    move-object v9, v5

    .line 1106
    move v5, v8

    .line 1107
    move v8, v6

    .line 1108
    goto/16 :goto_2
.end method

.method public final b(Lj70;)Lf70;
    .locals 3

    .line 1
    iget-object v0, p0, Ln70;->b:Lv6;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    iget-object v0, v0, Lv6;->j:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, Lqg0;

    .line 9
    .line 10
    invoke-virtual {v0, p1}, Lvq0;->b(Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    check-cast p1, Lgv;

    .line 15
    .line 16
    const/4 v0, 0x0

    .line 17
    if-eqz p1, :cond_0

    .line 18
    .line 19
    iget-object p1, p1, Lgv;->l:Lgv;

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_0
    move-object p1, v0

    .line 23
    :goto_0
    if-eqz p1, :cond_1

    .line 24
    .line 25
    iget-object p1, p1, Lgv;->j:Lm70;

    .line 26
    .line 27
    iget-object p1, p1, Lm70;->a:Lf70;

    .line 28
    .line 29
    goto :goto_1

    .line 30
    :cond_1
    move-object p1, v0

    .line 31
    :goto_1
    iget-object v1, p0, Ln70;->g:Ljava/util/ArrayList;

    .line 32
    .line 33
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 34
    .line 35
    .line 36
    move-result v2

    .line 37
    if-nez v2, :cond_2

    .line 38
    .line 39
    const/4 v0, 0x1

    .line 40
    invoke-static {v0, v1}, Lqt0;->h(ILjava/util/ArrayList;)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    check-cast v0, Lf70;

    .line 45
    .line 46
    :cond_2
    iget-object p0, p0, Ln70;->h:Lf70;

    .line 47
    .line 48
    if-eqz p1, :cond_3

    .line 49
    .line 50
    invoke-virtual {p1, p0}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 51
    .line 52
    .line 53
    move-result v1

    .line 54
    if-gez v1, :cond_3

    .line 55
    .line 56
    goto :goto_2

    .line 57
    :cond_3
    move-object p1, p0

    .line 58
    :goto_2
    if-eqz v0, :cond_4

    .line 59
    .line 60
    invoke-virtual {v0, p1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 61
    .line 62
    .line 63
    move-result p0

    .line 64
    if-gez p0, :cond_4

    .line 65
    .line 66
    return-object v0

    .line 67
    :cond_4
    return-object p1
.end method

.method public final c(Ljava/lang/String;)V
    .locals 2

    .line 1
    iget-boolean p0, p0, Ln70;->a:Z

    .line 2
    .line 3
    if-eqz p0, :cond_3

    .line 4
    .line 5
    sget-object p0, Lx6;->b:Lx6;

    .line 6
    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    sget-object p0, Lx6;->b:Lx6;

    .line 10
    .line 11
    goto :goto_1

    .line 12
    :cond_0
    const-class p0, Lx6;

    .line 13
    .line 14
    monitor-enter p0

    .line 15
    :try_start_0
    sget-object v0, Lx6;->b:Lx6;

    .line 16
    .line 17
    if-nez v0, :cond_1

    .line 18
    .line 19
    new-instance v0, Lx6;

    .line 20
    .line 21
    const/4 v1, 0x0

    .line 22
    invoke-direct {v0, v1}, Lx6;-><init>(I)V

    .line 23
    .line 24
    .line 25
    sput-object v0, Lx6;->b:Lx6;

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :catchall_0
    move-exception p1

    .line 29
    goto :goto_2

    .line 30
    :cond_1
    :goto_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 31
    sget-object p0, Lx6;->b:Lx6;

    .line 32
    .line 33
    :goto_1
    iget-object p0, p0, Lx6;->a:Ljava/lang/Object;

    .line 34
    .line 35
    check-cast p0, Lx6;

    .line 36
    .line 37
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 38
    .line 39
    .line 40
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    invoke-virtual {p0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    if-ne p0, v0, :cond_2

    .line 53
    .line 54
    return-void

    .line 55
    :cond_2
    const-string p0, "Method "

    .line 56
    .line 57
    const-string v0, " must be called on the main thread"

    .line 58
    .line 59
    invoke-static {p0, p1, v0}, Lyh;->j(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 64
    .line 65
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object p0

    .line 69
    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 70
    .line 71
    .line 72
    throw p1

    .line 73
    :goto_2
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 74
    throw p1

    .line 75
    :cond_3
    return-void
.end method

.method public final d(Le70;)V
    .locals 4

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    const-string v0, "handleLifecycleEvent"

    .line 5
    .line 6
    invoke-virtual {p0, v0}, Ln70;->c(Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    invoke-virtual {p1}, Le70;->a()Lf70;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    iget-object v0, p0, Ln70;->h:Lf70;

    .line 14
    .line 15
    if-ne v0, p1, :cond_0

    .line 16
    .line 17
    goto/16 :goto_2

    .line 18
    .line 19
    :cond_0
    iget-object v0, p0, Ln70;->c:Lup0;

    .line 20
    .line 21
    iget-object v0, v0, Lup0;->j:Ljava/lang/Object;

    .line 22
    .line 23
    check-cast v0, Ljava/lang/ref/WeakReference;

    .line 24
    .line 25
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    check-cast v0, Lk70;

    .line 30
    .line 31
    iget-object v1, p0, Ln70;->h:Lf70;

    .line 32
    .line 33
    sget-object v2, Lf70;->j:Lf70;

    .line 34
    .line 35
    if-ne v1, v2, :cond_2

    .line 36
    .line 37
    sget-object v2, Lf70;->c:Lf70;

    .line 38
    .line 39
    if-eq p1, v2, :cond_1

    .line 40
    .line 41
    goto :goto_0

    .line 42
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 43
    .line 44
    sget-object v1, Lf70;->k:Lf70;

    .line 45
    .line 46
    new-instance v2, Ljava/lang/StringBuilder;

    .line 47
    .line 48
    const-string v3, "State must be at least \'"

    .line 49
    .line 50
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 54
    .line 55
    .line 56
    const-string v1, "\' to be moved to \'"

    .line 57
    .line 58
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 62
    .line 63
    .line 64
    const-string p1, "\' in component "

    .line 65
    .line 66
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    .line 68
    .line 69
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object p1

    .line 76
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object p1

    .line 80
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 81
    .line 82
    .line 83
    throw p0

    .line 84
    :cond_2
    :goto_0
    sget-object v2, Lf70;->c:Lf70;

    .line 85
    .line 86
    if-ne v1, v2, :cond_4

    .line 87
    .line 88
    if-ne v1, p1, :cond_3

    .line 89
    .line 90
    goto :goto_1

    .line 91
    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 92
    .line 93
    new-instance v1, Ljava/lang/StringBuilder;

    .line 94
    .line 95
    const-string v3, "State is \'"

    .line 96
    .line 97
    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 98
    .line 99
    .line 100
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 101
    .line 102
    .line 103
    const-string v2, "\' and cannot be moved to `"

    .line 104
    .line 105
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 106
    .line 107
    .line 108
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 109
    .line 110
    .line 111
    const-string p1, "` in component "

    .line 112
    .line 113
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    .line 115
    .line 116
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 117
    .line 118
    .line 119
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object p1

    .line 123
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 124
    .line 125
    .line 126
    move-result-object p1

    .line 127
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 128
    .line 129
    .line 130
    throw p0

    .line 131
    :cond_4
    :goto_1
    iput-object p1, p0, Ln70;->h:Lf70;

    .line 132
    .line 133
    iget-boolean p1, p0, Ln70;->e:Z

    .line 134
    .line 135
    const/4 v0, 0x1

    .line 136
    if-nez p1, :cond_7

    .line 137
    .line 138
    iget p1, p0, Ln70;->d:I

    .line 139
    .line 140
    if-eqz p1, :cond_5

    .line 141
    .line 142
    goto :goto_3

    .line 143
    :cond_5
    iput-boolean v0, p0, Ln70;->e:Z

    .line 144
    .line 145
    invoke-virtual {p0}, Ln70;->f()V

    .line 146
    .line 147
    .line 148
    const/4 p1, 0x0

    .line 149
    iput-boolean p1, p0, Ln70;->e:Z

    .line 150
    .line 151
    iget-object p1, p0, Ln70;->h:Lf70;

    .line 152
    .line 153
    if-ne p1, v2, :cond_6

    .line 154
    .line 155
    new-instance p1, Lv6;

    .line 156
    .line 157
    const/16 v0, 0xb

    .line 158
    .line 159
    invoke-direct {p1, v0}, Lv6;-><init>(I)V

    .line 160
    .line 161
    .line 162
    iput-object p1, p0, Ln70;->b:Lv6;

    .line 163
    .line 164
    :cond_6
    :goto_2
    return-void

    .line 165
    :cond_7
    :goto_3
    iput-boolean v0, p0, Ln70;->f:Z

    .line 166
    .line 167
    return-void
.end method

.method public final e(Lj70;)V
    .locals 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    const-string v1, "removeObserver"

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Ln70;->c(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object v0, v0, Ln70;->b:Lv6;

    .line 9
    .line 10
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    iget-object v1, v0, Lv6;->j:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast v1, Lqg0;

    .line 16
    .line 17
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->hashCode()I

    .line 21
    .line 22
    .line 23
    move-result v2

    .line 24
    const v3, -0x3361d2af    # -8.293031E7f

    .line 25
    .line 26
    .line 27
    mul-int/2addr v2, v3

    .line 28
    shl-int/lit8 v3, v2, 0x10

    .line 29
    .line 30
    xor-int/2addr v2, v3

    .line 31
    and-int/lit8 v3, v2, 0x7f

    .line 32
    .line 33
    iget v4, v1, Lvq0;->d:I

    .line 34
    .line 35
    ushr-int/lit8 v2, v2, 0x7

    .line 36
    .line 37
    and-int/2addr v2, v4

    .line 38
    const/4 v5, 0x0

    .line 39
    :goto_0
    iget-object v6, v1, Lvq0;->a:[J

    .line 40
    .line 41
    shr-int/lit8 v7, v2, 0x3

    .line 42
    .line 43
    and-int/lit8 v8, v2, 0x7

    .line 44
    .line 45
    shl-int/lit8 v8, v8, 0x3

    .line 46
    .line 47
    aget-wide v9, v6, v7

    .line 48
    .line 49
    ushr-long/2addr v9, v8

    .line 50
    const/4 v11, 0x1

    .line 51
    add-int/2addr v7, v11

    .line 52
    aget-wide v12, v6, v7

    .line 53
    .line 54
    rsub-int/lit8 v6, v8, 0x40

    .line 55
    .line 56
    shl-long v6, v12, v6

    .line 57
    .line 58
    int-to-long v12, v8

    .line 59
    neg-long v12, v12

    .line 60
    const/16 v8, 0x3f

    .line 61
    .line 62
    shr-long/2addr v12, v8

    .line 63
    and-long/2addr v6, v12

    .line 64
    or-long/2addr v6, v9

    .line 65
    int-to-long v8, v3

    .line 66
    const-wide v12, 0x101010101010101L

    .line 67
    .line 68
    .line 69
    .line 70
    .line 71
    mul-long/2addr v8, v12

    .line 72
    xor-long/2addr v8, v6

    .line 73
    sub-long v12, v8, v12

    .line 74
    .line 75
    not-long v8, v8

    .line 76
    and-long/2addr v8, v12

    .line 77
    const-wide v12, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    .line 78
    .line 79
    .line 80
    .line 81
    .line 82
    and-long/2addr v8, v12

    .line 83
    :goto_1
    const-wide/16 v14, 0x0

    .line 84
    .line 85
    cmp-long v10, v8, v14

    .line 86
    .line 87
    if-eqz v10, :cond_1

    .line 88
    .line 89
    invoke-static {v8, v9}, Ljava/lang/Long;->numberOfTrailingZeros(J)I

    .line 90
    .line 91
    .line 92
    move-result v10

    .line 93
    shr-int/lit8 v10, v10, 0x3

    .line 94
    .line 95
    add-int/2addr v10, v2

    .line 96
    and-int/2addr v10, v4

    .line 97
    iget-object v14, v1, Lvq0;->b:[Ljava/lang/Object;

    .line 98
    .line 99
    aget-object v14, v14, v10

    .line 100
    .line 101
    move-object/from16 v15, p1

    .line 102
    .line 103
    invoke-static {v14, v15}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 104
    .line 105
    .line 106
    move-result v14

    .line 107
    if-eqz v14, :cond_0

    .line 108
    .line 109
    goto :goto_2

    .line 110
    :cond_0
    const-wide/16 v16, 0x1

    .line 111
    .line 112
    sub-long v16, v8, v16

    .line 113
    .line 114
    and-long v8, v8, v16

    .line 115
    .line 116
    goto :goto_1

    .line 117
    :cond_1
    not-long v8, v6

    .line 118
    const/4 v10, 0x6

    .line 119
    shl-long/2addr v8, v10

    .line 120
    and-long/2addr v6, v8

    .line 121
    and-long/2addr v6, v12

    .line 122
    cmp-long v6, v6, v14

    .line 123
    .line 124
    if-eqz v6, :cond_6

    .line 125
    .line 126
    const/4 v10, -0x1

    .line 127
    :goto_2
    const/4 v2, 0x0

    .line 128
    if-ltz v10, :cond_2

    .line 129
    .line 130
    iget v3, v1, Lvq0;->e:I

    .line 131
    .line 132
    sub-int/2addr v3, v11

    .line 133
    iput v3, v1, Lvq0;->e:I

    .line 134
    .line 135
    iget-object v3, v1, Lvq0;->a:[J

    .line 136
    .line 137
    iget v4, v1, Lvq0;->d:I

    .line 138
    .line 139
    shr-int/lit8 v5, v10, 0x3

    .line 140
    .line 141
    and-int/lit8 v6, v10, 0x7

    .line 142
    .line 143
    shl-int/lit8 v6, v6, 0x3

    .line 144
    .line 145
    aget-wide v7, v3, v5

    .line 146
    .line 147
    const-wide/16 v12, 0xff

    .line 148
    .line 149
    shl-long/2addr v12, v6

    .line 150
    not-long v12, v12

    .line 151
    and-long/2addr v7, v12

    .line 152
    const-wide/16 v12, 0xfe

    .line 153
    .line 154
    shl-long/2addr v12, v6

    .line 155
    or-long v6, v7, v12

    .line 156
    .line 157
    aput-wide v6, v3, v5

    .line 158
    .line 159
    add-int/lit8 v5, v10, -0x7

    .line 160
    .line 161
    and-int/2addr v5, v4

    .line 162
    and-int/lit8 v4, v4, 0x7

    .line 163
    .line 164
    add-int/2addr v5, v4

    .line 165
    shr-int/lit8 v4, v5, 0x3

    .line 166
    .line 167
    aput-wide v6, v3, v4

    .line 168
    .line 169
    iget-object v3, v1, Lvq0;->b:[Ljava/lang/Object;

    .line 170
    .line 171
    aput-object v2, v3, v10

    .line 172
    .line 173
    iget-object v1, v1, Lvq0;->c:[Ljava/lang/Object;

    .line 174
    .line 175
    aget-object v3, v1, v10

    .line 176
    .line 177
    aput-object v2, v1, v10

    .line 178
    .line 179
    move-object v2, v3

    .line 180
    :cond_2
    check-cast v2, Lgv;

    .line 181
    .line 182
    if-nez v2, :cond_3

    .line 183
    .line 184
    return-void

    .line 185
    :cond_3
    iget-object v1, v2, Lgv;->l:Lgv;

    .line 186
    .line 187
    iget-object v3, v2, Lgv;->k:Lgv;

    .line 188
    .line 189
    if-nez v1, :cond_4

    .line 190
    .line 191
    iput-object v3, v0, Lv6;->k:Ljava/lang/Object;

    .line 192
    .line 193
    goto :goto_3

    .line 194
    :cond_4
    iput-object v3, v1, Lgv;->k:Lgv;

    .line 195
    .line 196
    :goto_3
    iget-object v3, v2, Lgv;->k:Lgv;

    .line 197
    .line 198
    if-nez v3, :cond_5

    .line 199
    .line 200
    iput-object v1, v0, Lv6;->l:Ljava/lang/Object;

    .line 201
    .line 202
    goto :goto_4

    .line 203
    :cond_5
    iput-object v1, v3, Lgv;->l:Lgv;

    .line 204
    .line 205
    :goto_4
    iput-boolean v11, v2, Lgv;->m:Z

    .line 206
    .line 207
    return-void

    .line 208
    :cond_6
    add-int/lit8 v5, v5, 0x8

    .line 209
    .line 210
    add-int/2addr v2, v5

    .line 211
    and-int/2addr v2, v4

    .line 212
    goto/16 :goto_0
.end method

.method public final f()V
    .locals 7

    .line 1
    iget-object v0, p0, Ln70;->c:Lup0;

    .line 2
    .line 3
    iget-object v0, v0, Lup0;->j:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v0, Ljava/lang/ref/WeakReference;

    .line 6
    .line 7
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    if-eqz v0, :cond_d

    .line 12
    .line 13
    check-cast v0, Lk70;

    .line 14
    .line 15
    :cond_0
    iget-object v1, p0, Ln70;->b:Lv6;

    .line 16
    .line 17
    iget-object v2, v1, Lv6;->j:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast v2, Lqg0;

    .line 20
    .line 21
    iget v2, v2, Lvq0;->e:I

    .line 22
    .line 23
    const/4 v3, 0x1

    .line 24
    const/4 v4, 0x0

    .line 25
    if-nez v2, :cond_1

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_1
    iget-object v2, v1, Lv6;->k:Ljava/lang/Object;

    .line 29
    .line 30
    check-cast v2, Lgv;

    .line 31
    .line 32
    if-eqz v2, :cond_c

    .line 33
    .line 34
    iget-object v5, v2, Lgv;->j:Lm70;

    .line 35
    .line 36
    iget-object v5, v5, Lm70;->a:Lf70;

    .line 37
    .line 38
    iget-object v1, v1, Lv6;->l:Ljava/lang/Object;

    .line 39
    .line 40
    check-cast v1, Lgv;

    .line 41
    .line 42
    if-eqz v1, :cond_b

    .line 43
    .line 44
    iget-object v1, v1, Lgv;->j:Lm70;

    .line 45
    .line 46
    iget-object v1, v1, Lm70;->a:Lf70;

    .line 47
    .line 48
    if-ne v5, v1, :cond_6

    .line 49
    .line 50
    iget-object v6, p0, Ln70;->h:Lf70;

    .line 51
    .line 52
    if-ne v6, v1, :cond_6

    .line 53
    .line 54
    :goto_0
    iput-boolean v4, p0, Ln70;->f:Z

    .line 55
    .line 56
    iget-object v0, p0, Ln70;->i:Lhu0;

    .line 57
    .line 58
    iget-object p0, p0, Ln70;->h:Lf70;

    .line 59
    .line 60
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 61
    .line 62
    .line 63
    if-nez p0, :cond_2

    .line 64
    .line 65
    sget-object p0, Lwu1;->a:Lkw2;

    .line 66
    .line 67
    :cond_2
    monitor-enter v0

    .line 68
    :try_start_0
    sget-object v1, Lhu0;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 69
    .line 70
    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object v2

    .line 74
    invoke-static {v2, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 75
    .line 76
    .line 77
    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 78
    if-eqz v2, :cond_3

    .line 79
    .line 80
    monitor-exit v0

    .line 81
    return-void

    .line 82
    :cond_3
    :try_start_1
    invoke-virtual {v1, v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 83
    .line 84
    .line 85
    iget p0, v0, Lhu0;->a:I

    .line 86
    .line 87
    and-int/lit8 v1, p0, 0x1

    .line 88
    .line 89
    if-nez v1, :cond_5

    .line 90
    .line 91
    add-int/2addr p0, v3

    .line 92
    iput p0, v0, Lhu0;->a:I

    .line 93
    .line 94
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 95
    .line 96
    monitor-exit v0

    .line 97
    :goto_1
    monitor-enter v0

    .line 98
    :try_start_2
    iget v1, v0, Lhu0;->a:I

    .line 99
    .line 100
    if-ne v1, p0, :cond_4

    .line 101
    .line 102
    add-int/2addr p0, v3

    .line 103
    iput p0, v0, Lhu0;->a:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 104
    .line 105
    monitor-exit v0

    .line 106
    return-void

    .line 107
    :catchall_0
    move-exception p0

    .line 108
    goto :goto_2

    .line 109
    :cond_4
    :try_start_3
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 110
    .line 111
    monitor-exit v0

    .line 112
    move p0, v1

    .line 113
    goto :goto_1

    .line 114
    :goto_2
    monitor-exit v0

    .line 115
    throw p0

    .line 116
    :catchall_1
    move-exception p0

    .line 117
    goto :goto_3

    .line 118
    :cond_5
    add-int/lit8 p0, p0, 0x2

    .line 119
    .line 120
    :try_start_4
    iput p0, v0, Lhu0;->a:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 121
    .line 122
    monitor-exit v0

    .line 123
    return-void

    .line 124
    :goto_3
    monitor-exit v0

    .line 125
    throw p0

    .line 126
    :cond_6
    iput-boolean v4, p0, Ln70;->f:Z

    .line 127
    .line 128
    iget-object v1, p0, Ln70;->h:Lf70;

    .line 129
    .line 130
    if-eqz v2, :cond_a

    .line 131
    .line 132
    invoke-virtual {v1, v5}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 133
    .line 134
    .line 135
    move-result v1

    .line 136
    if-gez v1, :cond_8

    .line 137
    .line 138
    iget-object v1, p0, Ln70;->b:Lv6;

    .line 139
    .line 140
    new-instance v2, Ll70;

    .line 141
    .line 142
    invoke-direct {v2, v4, p0, v0}, Ll70;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 143
    .line 144
    .line 145
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 146
    .line 147
    .line 148
    iget-object v1, v1, Lv6;->l:Ljava/lang/Object;

    .line 149
    .line 150
    check-cast v1, Lgv;

    .line 151
    .line 152
    :goto_4
    if-eqz v1, :cond_8

    .line 153
    .line 154
    iget-boolean v4, v1, Lgv;->m:Z

    .line 155
    .line 156
    if-nez v4, :cond_7

    .line 157
    .line 158
    invoke-virtual {v2, v1}, Ll70;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 159
    .line 160
    .line 161
    :cond_7
    iget-object v1, v1, Lgv;->l:Lgv;

    .line 162
    .line 163
    goto :goto_4

    .line 164
    :cond_8
    iget-object v1, p0, Ln70;->b:Lv6;

    .line 165
    .line 166
    iget-object v1, v1, Lv6;->l:Ljava/lang/Object;

    .line 167
    .line 168
    check-cast v1, Lgv;

    .line 169
    .line 170
    iget-boolean v2, p0, Ln70;->f:Z

    .line 171
    .line 172
    if-nez v2, :cond_0

    .line 173
    .line 174
    if-eqz v1, :cond_0

    .line 175
    .line 176
    iget-object v2, p0, Ln70;->h:Lf70;

    .line 177
    .line 178
    iget-object v1, v1, Lgv;->j:Lm70;

    .line 179
    .line 180
    iget-object v1, v1, Lm70;->a:Lf70;

    .line 181
    .line 182
    invoke-virtual {v2, v1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 183
    .line 184
    .line 185
    move-result v1

    .line 186
    if-lez v1, :cond_0

    .line 187
    .line 188
    iget-object v1, p0, Ln70;->b:Lv6;

    .line 189
    .line 190
    new-instance v2, Ll70;

    .line 191
    .line 192
    invoke-direct {v2, v3, p0, v0}, Ll70;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 193
    .line 194
    .line 195
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 196
    .line 197
    .line 198
    iget-object v1, v1, Lv6;->k:Ljava/lang/Object;

    .line 199
    .line 200
    check-cast v1, Lgv;

    .line 201
    .line 202
    :goto_5
    if-eqz v1, :cond_0

    .line 203
    .line 204
    iget-boolean v3, v1, Lgv;->m:Z

    .line 205
    .line 206
    if-nez v3, :cond_9

    .line 207
    .line 208
    invoke-virtual {v2, v1}, Ll70;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 209
    .line 210
    .line 211
    :cond_9
    iget-object v1, v1, Lgv;->k:Lgv;

    .line 212
    .line 213
    goto :goto_5

    .line 214
    :cond_a
    const-string p0, "Collection is empty."

    .line 215
    .line 216
    invoke-static {p0}, Lky0;->c(Ljava/lang/String;)V

    .line 217
    .line 218
    .line 219
    return-void

    .line 220
    :cond_b
    const-string p0, "Collection is empty."

    .line 221
    .line 222
    invoke-static {p0}, Lky0;->c(Ljava/lang/String;)V

    .line 223
    .line 224
    .line 225
    return-void

    .line 226
    :cond_c
    const-string p0, "Collection is empty."

    .line 227
    .line 228
    invoke-static {p0}, Lky0;->c(Ljava/lang/String;)V

    .line 229
    .line 230
    .line 231
    return-void

    .line 232
    :cond_d
    const-string p0, "LifecycleOwner of this LifecycleRegistry is already garbage collected. It is too late to change lifecycle state."

    .line 233
    .line 234
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 235
    .line 236
    .line 237
    return-void
.end method
