.class public final Lgg;
.super Lo;


# instance fields
.field public c:Ly;

.field public j:Luw0;


# direct methods
.method public static i(Ljava/lang/Object;)Lgg;
    .locals 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    instance-of v1, v0, Lgg;

    .line 4
    .line 5
    if-eqz v1, :cond_0

    .line 6
    .line 7
    check-cast v0, Lgg;

    .line 8
    .line 9
    return-object v0

    .line 10
    :cond_0
    const/4 v1, 0x0

    .line 11
    if-eqz v0, :cond_20

    .line 12
    .line 13
    new-instance v2, Lgg;

    .line 14
    .line 15
    invoke-static {v0}, Ly;->v(Ljava/lang/Object;)Ly;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 20
    .line 21
    .line 22
    iput-object v0, v2, Lgg;->c:Ly;

    .line 23
    .line 24
    invoke-virtual {v0}, Ly;->size()I

    .line 25
    .line 26
    .line 27
    move-result v3

    .line 28
    const/4 v4, 0x3

    .line 29
    if-ne v3, v4, :cond_1f

    .line 30
    .line 31
    const/4 v3, 0x0

    .line 32
    invoke-virtual {v0, v3}, Ly;->w(I)Lh;

    .line 33
    .line 34
    .line 35
    move-result-object v5

    .line 36
    instance-of v6, v5, Luw0;

    .line 37
    .line 38
    const/4 v7, 0x1

    .line 39
    const/4 v8, 0x2

    .line 40
    if-eqz v6, :cond_1

    .line 41
    .line 42
    move-object v1, v5

    .line 43
    check-cast v1, Luw0;

    .line 44
    .line 45
    goto/16 :goto_10

    .line 46
    .line 47
    :cond_1
    if-eqz v5, :cond_1e

    .line 48
    .line 49
    new-instance v6, Luw0;

    .line 50
    .line 51
    invoke-static {v5}, Ly;->v(Ljava/lang/Object;)Ly;

    .line 52
    .line 53
    .line 54
    move-result-object v5

    .line 55
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 56
    .line 57
    .line 58
    iput-object v5, v6, Luw0;->c:Ly;

    .line 59
    .line 60
    invoke-virtual {v5, v3}, Ly;->w(I)Lh;

    .line 61
    .line 62
    .line 63
    move-result-object v9

    .line 64
    instance-of v9, v9, Lc0;

    .line 65
    .line 66
    if-eqz v9, :cond_2

    .line 67
    .line 68
    invoke-virtual {v5, v3}, Ly;->w(I)Lh;

    .line 69
    .line 70
    .line 71
    move-result-object v9

    .line 72
    check-cast v9, Lc0;

    .line 73
    .line 74
    sget-object v10, Ln;->k:Lc;

    .line 75
    .line 76
    invoke-virtual {v10, v9, v7}, Le0;->g(Lc0;Z)Lv;

    .line 77
    .line 78
    .line 79
    move-result-object v9

    .line 80
    check-cast v9, Ln;

    .line 81
    .line 82
    iput-object v9, v6, Luw0;->j:Ln;

    .line 83
    .line 84
    move v9, v3

    .line 85
    goto :goto_0

    .line 86
    :cond_2
    new-instance v9, Ln;

    .line 87
    .line 88
    invoke-direct {v9}, Ln;-><init>()V

    .line 89
    .line 90
    .line 91
    iput-object v9, v6, Luw0;->j:Ln;

    .line 92
    .line 93
    const/4 v9, -0x1

    .line 94
    :goto_0
    iget-object v10, v6, Luw0;->j:Ln;

    .line 95
    .line 96
    invoke-virtual {v10, v3}, Ln;->r(I)Z

    .line 97
    .line 98
    .line 99
    move-result v10

    .line 100
    if-eqz v10, :cond_3

    .line 101
    .line 102
    move v11, v3

    .line 103
    move v10, v7

    .line 104
    goto :goto_1

    .line 105
    :cond_3
    iget-object v10, v6, Luw0;->j:Ln;

    .line 106
    .line 107
    invoke-virtual {v10, v7}, Ln;->r(I)Z

    .line 108
    .line 109
    .line 110
    move-result v10

    .line 111
    if-eqz v10, :cond_4

    .line 112
    .line 113
    move v10, v3

    .line 114
    move v11, v7

    .line 115
    goto :goto_1

    .line 116
    :cond_4
    iget-object v10, v6, Luw0;->j:Ln;

    .line 117
    .line 118
    invoke-virtual {v10, v8}, Ln;->r(I)Z

    .line 119
    .line 120
    .line 121
    move-result v10

    .line 122
    if-eqz v10, :cond_1d

    .line 123
    .line 124
    move v10, v3

    .line 125
    move v11, v10

    .line 126
    :goto_1
    add-int/lit8 v12, v9, 0x1

    .line 127
    .line 128
    invoke-virtual {v5, v12}, Ly;->w(I)Lh;

    .line 129
    .line 130
    .line 131
    move-result-object v12

    .line 132
    const-string v13, "illegal object in getInstance: "

    .line 133
    .line 134
    const-string v14, "unexpected object: "

    .line 135
    .line 136
    if-eqz v12, :cond_8

    .line 137
    .line 138
    instance-of v15, v12, Ln;

    .line 139
    .line 140
    if-eqz v15, :cond_5

    .line 141
    .line 142
    goto :goto_2

    .line 143
    :cond_5
    instance-of v15, v12, [B

    .line 144
    .line 145
    if-eqz v15, :cond_7

    .line 146
    .line 147
    :try_start_0
    check-cast v12, [B

    .line 148
    .line 149
    invoke-static {v12}, Lv;->n([B)Lv;

    .line 150
    .line 151
    .line 152
    move-result-object v12

    .line 153
    const-class v15, Ln;

    .line 154
    .line 155
    invoke-virtual {v15, v12}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    .line 156
    .line 157
    .line 158
    move-result v15

    .line 159
    if-eqz v15, :cond_6

    .line 160
    .line 161
    check-cast v12, Ln;

    .line 162
    .line 163
    goto :goto_3

    .line 164
    :cond_6
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 165
    .line 166
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 167
    .line 168
    .line 169
    move-result-object v1

    .line 170
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 171
    .line 172
    .line 173
    move-result-object v1

    .line 174
    invoke-virtual {v14, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 175
    .line 176
    .line 177
    move-result-object v1

    .line 178
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 179
    .line 180
    .line 181
    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 182
    :catch_0
    move-exception v0

    .line 183
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 184
    .line 185
    new-instance v2, Ljava/lang/StringBuilder;

    .line 186
    .line 187
    const-string v3, "encoding error in getInstance: "

    .line 188
    .line 189
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 190
    .line 191
    .line 192
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 193
    .line 194
    .line 195
    move-result-object v0

    .line 196
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 197
    .line 198
    .line 199
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 200
    .line 201
    .line 202
    move-result-object v0

    .line 203
    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 204
    .line 205
    .line 206
    throw v1

    .line 207
    :cond_7
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 208
    .line 209
    .line 210
    move-result-object v0

    .line 211
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 212
    .line 213
    .line 214
    move-result-object v0

    .line 215
    invoke-virtual {v13, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 216
    .line 217
    .line 218
    move-result-object v0

    .line 219
    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    .line 220
    .line 221
    .line 222
    return-object v1

    .line 223
    :cond_8
    :goto_2
    check-cast v12, Ln;

    .line 224
    .line 225
    :goto_3
    iput-object v12, v6, Luw0;->k:Ln;

    .line 226
    .line 227
    add-int/lit8 v12, v9, 0x2

    .line 228
    .line 229
    invoke-virtual {v5, v12}, Ly;->w(I)Lh;

    .line 230
    .line 231
    .line 232
    move-result-object v12

    .line 233
    invoke-static {v12}, Ls3;->i(Ljava/lang/Object;)Ls3;

    .line 234
    .line 235
    .line 236
    move-result-object v12

    .line 237
    iput-object v12, v6, Luw0;->l:Ls3;

    .line 238
    .line 239
    add-int/lit8 v12, v9, 0x3

    .line 240
    .line 241
    invoke-virtual {v5, v12}, Ly;->w(I)Lh;

    .line 242
    .line 243
    .line 244
    move-result-object v12

    .line 245
    invoke-static {v12}, Lb61;->i(Ljava/lang/Object;)Lb61;

    .line 246
    .line 247
    .line 248
    move-result-object v12

    .line 249
    iput-object v12, v6, Luw0;->m:Lb61;

    .line 250
    .line 251
    add-int/lit8 v12, v9, 0x4

    .line 252
    .line 253
    invoke-virtual {v5, v12}, Ly;->w(I)Lh;

    .line 254
    .line 255
    .line 256
    move-result-object v12

    .line 257
    check-cast v12, Ly;

    .line 258
    .line 259
    invoke-virtual {v12, v3}, Ly;->w(I)Lh;

    .line 260
    .line 261
    .line 262
    move-result-object v15

    .line 263
    invoke-static {v15}, Lvx0;->i(Lh;)Lvx0;

    .line 264
    .line 265
    .line 266
    move-result-object v15

    .line 267
    iput-object v15, v6, Luw0;->n:Lvx0;

    .line 268
    .line 269
    invoke-virtual {v12, v7}, Ly;->w(I)Lh;

    .line 270
    .line 271
    .line 272
    move-result-object v12

    .line 273
    invoke-static {v12}, Lvx0;->i(Lh;)Lvx0;

    .line 274
    .line 275
    .line 276
    move-result-object v12

    .line 277
    iput-object v12, v6, Luw0;->o:Lvx0;

    .line 278
    .line 279
    add-int/lit8 v12, v9, 0x5

    .line 280
    .line 281
    invoke-virtual {v5, v12}, Ly;->w(I)Lh;

    .line 282
    .line 283
    .line 284
    move-result-object v12

    .line 285
    invoke-static {v12}, Lb61;->i(Ljava/lang/Object;)Lb61;

    .line 286
    .line 287
    .line 288
    move-result-object v12

    .line 289
    iput-object v12, v6, Luw0;->p:Lb61;

    .line 290
    .line 291
    add-int/lit8 v9, v9, 0x6

    .line 292
    .line 293
    invoke-virtual {v5, v9}, Ly;->w(I)Lh;

    .line 294
    .line 295
    .line 296
    move-result-object v12

    .line 297
    invoke-static {v12}, Lev0;->i(Lh;)Lev0;

    .line 298
    .line 299
    .line 300
    move-result-object v12

    .line 301
    iput-object v12, v6, Luw0;->q:Lev0;

    .line 302
    .line 303
    invoke-virtual {v5}, Ly;->size()I

    .line 304
    .line 305
    .line 306
    move-result v12

    .line 307
    sub-int/2addr v12, v9

    .line 308
    sub-int/2addr v12, v7

    .line 309
    if-eqz v12, :cond_a

    .line 310
    .line 311
    if-nez v10, :cond_9

    .line 312
    .line 313
    goto :goto_4

    .line 314
    :cond_9
    const-string v0, "version 1 certificate contains extra data"

    .line 315
    .line 316
    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    .line 317
    .line 318
    .line 319
    return-object v1

    .line 320
    :cond_a
    :goto_4
    if-lez v12, :cond_1c

    .line 321
    .line 322
    add-int v10, v9, v12

    .line 323
    .line 324
    invoke-virtual {v5, v10}, Ly;->w(I)Lh;

    .line 325
    .line 326
    .line 327
    move-result-object v10

    .line 328
    check-cast v10, Lc0;

    .line 329
    .line 330
    iget v15, v10, Lc0;->k:I

    .line 331
    .line 332
    if-eq v15, v7, :cond_1a

    .line 333
    .line 334
    if-eq v15, v8, :cond_18

    .line 335
    .line 336
    if-ne v15, v4, :cond_17

    .line 337
    .line 338
    if-nez v11, :cond_16

    .line 339
    .line 340
    sget-object v15, Ly;->j:Lc;

    .line 341
    .line 342
    invoke-virtual {v15, v10, v7}, Le0;->g(Lc0;Z)Lv;

    .line 343
    .line 344
    .line 345
    move-result-object v10

    .line 346
    check-cast v10, Ly;

    .line 347
    .line 348
    if-eqz v10, :cond_15

    .line 349
    .line 350
    new-instance v15, Lbv;

    .line 351
    .line 352
    invoke-static {v10}, Ly;->v(Ljava/lang/Object;)Ly;

    .line 353
    .line 354
    .line 355
    move-result-object v10

    .line 356
    invoke-direct {v15}, Ljava/lang/Object;-><init>()V

    .line 357
    .line 358
    .line 359
    move-object/from16 v16, v1

    .line 360
    .line 361
    new-instance v1, Ljava/util/Hashtable;

    .line 362
    .line 363
    invoke-direct {v1}, Ljava/util/Hashtable;-><init>()V

    .line 364
    .line 365
    .line 366
    iput-object v1, v15, Lbv;->c:Ljava/util/Hashtable;

    .line 367
    .line 368
    new-instance v1, Ljava/util/Vector;

    .line 369
    .line 370
    invoke-direct {v1}, Ljava/util/Vector;-><init>()V

    .line 371
    .line 372
    .line 373
    iput-object v1, v15, Lbv;->j:Ljava/util/Vector;

    .line 374
    .line 375
    invoke-virtual {v10}, Ly;->x()Ljava/util/Enumeration;

    .line 376
    .line 377
    .line 378
    move-result-object v1

    .line 379
    :goto_5
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    .line 380
    .line 381
    .line 382
    move-result v10

    .line 383
    if-eqz v10, :cond_14

    .line 384
    .line 385
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    .line 386
    .line 387
    .line 388
    move-result-object v10

    .line 389
    sget-object v17, Lav;->l:Lr;

    .line 390
    .line 391
    instance-of v4, v10, Lav;

    .line 392
    .line 393
    if-eqz v4, :cond_b

    .line 394
    .line 395
    check-cast v10, Lav;

    .line 396
    .line 397
    :goto_6
    const/4 v7, 0x3

    .line 398
    goto/16 :goto_a

    .line 399
    .line 400
    :cond_b
    if-eqz v10, :cond_12

    .line 401
    .line 402
    new-instance v4, Lav;

    .line 403
    .line 404
    invoke-static {v10}, Ly;->v(Ljava/lang/Object;)Ly;

    .line 405
    .line 406
    .line 407
    move-result-object v10

    .line 408
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 409
    .line 410
    .line 411
    invoke-virtual {v10}, Ly;->size()I

    .line 412
    .line 413
    .line 414
    move-result v7

    .line 415
    if-ne v7, v8, :cond_c

    .line 416
    .line 417
    invoke-virtual {v10, v3}, Ly;->w(I)Lh;

    .line 418
    .line 419
    .line 420
    move-result-object v7

    .line 421
    invoke-static {v7}, Lr;->u(Lh;)Lr;

    .line 422
    .line 423
    .line 424
    move-result-object v7

    .line 425
    iput-object v7, v4, Lav;->c:Lr;

    .line 426
    .line 427
    iput-boolean v3, v4, Lav;->j:Z

    .line 428
    .line 429
    const/4 v7, 0x1

    .line 430
    invoke-virtual {v10, v7}, Ly;->w(I)Lh;

    .line 431
    .line 432
    .line 433
    move-result-object v10

    .line 434
    invoke-static {v10}, Ls;->r(Ljava/lang/Object;)Ls;

    .line 435
    .line 436
    .line 437
    move-result-object v10

    .line 438
    iput-object v10, v4, Lav;->k:Ls;

    .line 439
    .line 440
    move-object v10, v4

    .line 441
    goto :goto_6

    .line 442
    :cond_c
    const/4 v7, 0x1

    .line 443
    invoke-virtual {v10}, Ly;->size()I

    .line 444
    .line 445
    .line 446
    move-result v8

    .line 447
    const/4 v7, 0x3

    .line 448
    if-ne v8, v7, :cond_11

    .line 449
    .line 450
    invoke-virtual {v10, v3}, Ly;->w(I)Lh;

    .line 451
    .line 452
    .line 453
    move-result-object v8

    .line 454
    invoke-static {v8}, Lr;->u(Lh;)Lr;

    .line 455
    .line 456
    .line 457
    move-result-object v8

    .line 458
    iput-object v8, v4, Lav;->c:Lr;

    .line 459
    .line 460
    const/4 v8, 0x1

    .line 461
    invoke-virtual {v10, v8}, Ly;->w(I)Lh;

    .line 462
    .line 463
    .line 464
    move-result-object v3

    .line 465
    if-eqz v3, :cond_10

    .line 466
    .line 467
    instance-of v8, v3, Lf;

    .line 468
    .line 469
    if-eqz v8, :cond_d

    .line 470
    .line 471
    goto :goto_8

    .line 472
    :cond_d
    instance-of v8, v3, [B

    .line 473
    .line 474
    if-eqz v8, :cond_f

    .line 475
    .line 476
    check-cast v3, [B

    .line 477
    .line 478
    :try_start_1
    invoke-static {v3}, Lv;->n([B)Lv;

    .line 479
    .line 480
    .line 481
    move-result-object v3

    .line 482
    const-class v8, Lf;

    .line 483
    .line 484
    invoke-virtual {v8, v3}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    .line 485
    .line 486
    .line 487
    move-result v8

    .line 488
    if-eqz v8, :cond_e

    .line 489
    .line 490
    check-cast v3, Lf;

    .line 491
    .line 492
    goto :goto_9

    .line 493
    :catch_1
    move-exception v0

    .line 494
    goto :goto_7

    .line 495
    :cond_e
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 496
    .line 497
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 498
    .line 499
    .line 500
    move-result-object v1

    .line 501
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 502
    .line 503
    .line 504
    move-result-object v1

    .line 505
    invoke-virtual {v14, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 506
    .line 507
    .line 508
    move-result-object v1

    .line 509
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 510
    .line 511
    .line 512
    throw v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 513
    :goto_7
    const-string v1, "failed to construct boolean from byte[]: "

    .line 514
    .line 515
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 516
    .line 517
    .line 518
    move-result-object v0

    .line 519
    invoke-static {v0, v1}, Loy;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 520
    .line 521
    .line 522
    return-object v16

    .line 523
    :cond_f
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 524
    .line 525
    .line 526
    move-result-object v0

    .line 527
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 528
    .line 529
    .line 530
    move-result-object v0

    .line 531
    invoke-virtual {v13, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 532
    .line 533
    .line 534
    move-result-object v0

    .line 535
    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    .line 536
    .line 537
    .line 538
    return-object v16

    .line 539
    :cond_10
    :goto_8
    check-cast v3, Lf;

    .line 540
    .line 541
    :goto_9
    invoke-virtual {v3}, Lf;->s()Z

    .line 542
    .line 543
    .line 544
    move-result v3

    .line 545
    iput-boolean v3, v4, Lav;->j:Z

    .line 546
    .line 547
    const/4 v3, 0x2

    .line 548
    invoke-virtual {v10, v3}, Ly;->w(I)Lh;

    .line 549
    .line 550
    .line 551
    move-result-object v8

    .line 552
    invoke-static {v8}, Ls;->r(Ljava/lang/Object;)Ls;

    .line 553
    .line 554
    .line 555
    move-result-object v3

    .line 556
    iput-object v3, v4, Lav;->k:Ls;

    .line 557
    .line 558
    move-object v10, v4

    .line 559
    goto :goto_a

    .line 560
    :cond_11
    const-string v0, "Bad sequence size: "

    .line 561
    .line 562
    invoke-virtual {v10}, Ly;->size()I

    .line 563
    .line 564
    .line 565
    move-result v1

    .line 566
    invoke-static {v1, v0}, Lw9;->b(ILjava/lang/String;)V

    .line 567
    .line 568
    .line 569
    return-object v16

    .line 570
    :cond_12
    const/4 v7, 0x3

    .line 571
    move-object/from16 v10, v16

    .line 572
    .line 573
    :goto_a
    iget-object v3, v15, Lbv;->c:Ljava/util/Hashtable;

    .line 574
    .line 575
    iget-object v4, v10, Lav;->c:Lr;

    .line 576
    .line 577
    invoke-virtual {v3, v4}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    .line 578
    .line 579
    .line 580
    move-result v3

    .line 581
    if-nez v3, :cond_13

    .line 582
    .line 583
    iget-object v3, v15, Lbv;->c:Ljava/util/Hashtable;

    .line 584
    .line 585
    invoke-virtual {v3, v4, v10}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 586
    .line 587
    .line 588
    iget-object v3, v15, Lbv;->j:Ljava/util/Vector;

    .line 589
    .line 590
    invoke-virtual {v3, v4}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 591
    .line 592
    .line 593
    move v4, v7

    .line 594
    const/4 v3, 0x0

    .line 595
    const/4 v7, 0x1

    .line 596
    const/4 v8, 0x2

    .line 597
    goto/16 :goto_5

    .line 598
    .line 599
    :cond_13
    const-string v0, "repeated extension found: "

    .line 600
    .line 601
    invoke-static {v4, v0}, Lyf0;->o(Ljava/lang/Object;Ljava/lang/String;)V

    .line 602
    .line 603
    .line 604
    return-object v16

    .line 605
    :cond_14
    :goto_b
    move v7, v4

    .line 606
    goto :goto_c

    .line 607
    :cond_15
    move-object/from16 v16, v1

    .line 608
    .line 609
    move-object/from16 v15, v16

    .line 610
    .line 611
    goto :goto_b

    .line 612
    :goto_c
    iput-object v15, v6, Luw0;->t:Lbv;

    .line 613
    .line 614
    goto :goto_f

    .line 615
    :cond_16
    move-object/from16 v16, v1

    .line 616
    .line 617
    const-string v0, "version 2 certificate cannot contain extensions"

    .line 618
    .line 619
    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    .line 620
    .line 621
    .line 622
    return-object v16

    .line 623
    :cond_17
    move-object/from16 v16, v1

    .line 624
    .line 625
    const-string v0, "Unknown tag encountered in structure: "

    .line 626
    .line 627
    iget v1, v10, Lc0;->k:I

    .line 628
    .line 629
    invoke-static {v1, v0}, Lw9;->b(ILjava/lang/String;)V

    .line 630
    .line 631
    .line 632
    return-object v16

    .line 633
    :cond_18
    move-object/from16 v16, v1

    .line 634
    .line 635
    move v7, v4

    .line 636
    invoke-virtual {v10}, Lc0;->u()Lv;

    .line 637
    .line 638
    .line 639
    move-result-object v1

    .line 640
    instance-of v3, v1, Luk;

    .line 641
    .line 642
    if-eqz v3, :cond_19

    .line 643
    .line 644
    invoke-static {v1}, Luk;->u(Ljava/lang/Object;)Luk;

    .line 645
    .line 646
    .line 647
    move-result-object v1

    .line 648
    goto :goto_d

    .line 649
    :cond_19
    invoke-static {v1}, Ls;->r(Ljava/lang/Object;)Ls;

    .line 650
    .line 651
    .line 652
    move-result-object v1

    .line 653
    new-instance v3, Luk;

    .line 654
    .line 655
    iget-object v1, v1, Ls;->c:[B

    .line 656
    .line 657
    const/4 v8, 0x1

    .line 658
    invoke-direct {v3, v1, v8}, Ld;-><init>([BZ)V

    .line 659
    .line 660
    .line 661
    move-object v1, v3

    .line 662
    :goto_d
    iput-object v1, v6, Luw0;->s:Luk;

    .line 663
    .line 664
    goto :goto_f

    .line 665
    :cond_1a
    move-object/from16 v16, v1

    .line 666
    .line 667
    move v7, v4

    .line 668
    invoke-virtual {v10}, Lc0;->u()Lv;

    .line 669
    .line 670
    .line 671
    move-result-object v1

    .line 672
    instance-of v3, v1, Luk;

    .line 673
    .line 674
    if-eqz v3, :cond_1b

    .line 675
    .line 676
    invoke-static {v1}, Luk;->u(Ljava/lang/Object;)Luk;

    .line 677
    .line 678
    .line 679
    move-result-object v1

    .line 680
    goto :goto_e

    .line 681
    :cond_1b
    invoke-static {v1}, Ls;->r(Ljava/lang/Object;)Ls;

    .line 682
    .line 683
    .line 684
    move-result-object v1

    .line 685
    new-instance v3, Luk;

    .line 686
    .line 687
    iget-object v1, v1, Ls;->c:[B

    .line 688
    .line 689
    const/4 v8, 0x1

    .line 690
    invoke-direct {v3, v1, v8}, Ld;-><init>([BZ)V

    .line 691
    .line 692
    .line 693
    move-object v1, v3

    .line 694
    :goto_e
    iput-object v1, v6, Luw0;->r:Luk;

    .line 695
    .line 696
    :goto_f
    add-int/lit8 v12, v12, -0x1

    .line 697
    .line 698
    move v4, v7

    .line 699
    move-object/from16 v1, v16

    .line 700
    .line 701
    const/4 v3, 0x0

    .line 702
    const/4 v7, 0x1

    .line 703
    const/4 v8, 0x2

    .line 704
    goto/16 :goto_4

    .line 705
    .line 706
    :cond_1c
    move-object v1, v6

    .line 707
    goto :goto_10

    .line 708
    :cond_1d
    move-object/from16 v16, v1

    .line 709
    .line 710
    const-string v0, "version number not recognised"

    .line 711
    .line 712
    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    .line 713
    .line 714
    .line 715
    return-object v16

    .line 716
    :cond_1e
    move-object/from16 v16, v1

    .line 717
    .line 718
    :goto_10
    iput-object v1, v2, Lgg;->j:Luw0;

    .line 719
    .line 720
    const/4 v8, 0x1

    .line 721
    invoke-virtual {v0, v8}, Ly;->w(I)Lh;

    .line 722
    .line 723
    .line 724
    move-result-object v1

    .line 725
    invoke-static {v1}, Ls3;->i(Ljava/lang/Object;)Ls3;

    .line 726
    .line 727
    .line 728
    const/4 v3, 0x2

    .line 729
    invoke-virtual {v0, v3}, Ly;->w(I)Lh;

    .line 730
    .line 731
    .line 732
    move-result-object v0

    .line 733
    invoke-static {v0}, Ld;->s(Lh;)Ld;

    .line 734
    .line 735
    .line 736
    return-object v2

    .line 737
    :cond_1f
    move-object/from16 v16, v1

    .line 738
    .line 739
    const-string v0, "sequence wrong size for a certificate"

    .line 740
    .line 741
    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    .line 742
    .line 743
    .line 744
    return-object v16

    .line 745
    :cond_20
    move-object/from16 v16, v1

    .line 746
    .line 747
    return-object v16
.end method


# virtual methods
.method public final b()Lv;
    .locals 0

    .line 1
    iget-object p0, p0, Lgg;->c:Ly;

    .line 2
    .line 3
    return-object p0
.end method
