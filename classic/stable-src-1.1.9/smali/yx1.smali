.class public abstract Lyx1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static volatile a:Lip2;


# direct methods
.method public static a(Lz;Ls3;Ly71;)Lvn0;
    .locals 22

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    new-instance v2, Ljava/util/ArrayList;

    .line 6
    .line 7
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 8
    .line 9
    .line 10
    const/4 v6, 0x0

    .line 11
    move v10, v6

    .line 12
    :goto_0
    move-object/from16 v9, p0

    .line 13
    .line 14
    iget-object v3, v9, Lz;->c:[Lh;

    .line 15
    .line 16
    array-length v4, v3

    .line 17
    if-eq v10, v4, :cond_2d

    .line 18
    .line 19
    aget-object v3, v3, v10

    .line 20
    .line 21
    const/4 v11, 0x0

    .line 22
    if-eqz v3, :cond_3

    .line 23
    .line 24
    instance-of v4, v3, Ltn0;

    .line 25
    .line 26
    if-eqz v4, :cond_0

    .line 27
    .line 28
    goto :goto_1

    .line 29
    :cond_0
    instance-of v4, v3, Ly;

    .line 30
    .line 31
    if-eqz v4, :cond_1

    .line 32
    .line 33
    new-instance v4, Ltn0;

    .line 34
    .line 35
    check-cast v3, Ly;

    .line 36
    .line 37
    invoke-direct {v4, v3}, Ltn0;-><init>(Lv;)V

    .line 38
    .line 39
    .line 40
    goto :goto_2

    .line 41
    :cond_1
    instance-of v4, v3, Lc0;

    .line 42
    .line 43
    if-eqz v4, :cond_2

    .line 44
    .line 45
    new-instance v4, Ltn0;

    .line 46
    .line 47
    check-cast v3, Lc0;

    .line 48
    .line 49
    invoke-direct {v4, v3}, Ltn0;-><init>(Lv;)V

    .line 50
    .line 51
    .line 52
    goto :goto_2

    .line 53
    :cond_2
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    const-string v1, "unknown object in factory: "

    .line 62
    .line 63
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v0

    .line 67
    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    .line 68
    .line 69
    .line 70
    return-object v11

    .line 71
    :cond_3
    :goto_1
    move-object v4, v3

    .line 72
    check-cast v4, Ltn0;

    .line 73
    .line 74
    :goto_2
    iget-object v3, v4, Ltn0;->c:Lv;

    .line 75
    .line 76
    instance-of v4, v3, Lc0;

    .line 77
    .line 78
    sget-object v12, Ls;->j:Lc;

    .line 79
    .line 80
    sget-object v13, Ly;->j:Lc;

    .line 81
    .line 82
    move v7, v4

    .line 83
    const/4 v4, 0x2

    .line 84
    const/4 v15, 0x1

    .line 85
    const/4 v14, 0x3

    .line 86
    if-eqz v7, :cond_14

    .line 87
    .line 88
    check-cast v3, Lc0;

    .line 89
    .line 90
    iget v7, v3, Lc0;->k:I

    .line 91
    .line 92
    if-eq v7, v15, :cond_a

    .line 93
    .line 94
    if-eq v7, v4, :cond_8

    .line 95
    .line 96
    if-eq v7, v14, :cond_6

    .line 97
    .line 98
    const/4 v5, 0x4

    .line 99
    if-ne v7, v5, :cond_5

    .line 100
    .line 101
    invoke-virtual {v13, v3, v6}, Le0;->g(Lc0;Z)Lv;

    .line 102
    .line 103
    .line 104
    move-result-object v3

    .line 105
    check-cast v3, Ly;

    .line 106
    .line 107
    if-eqz v3, :cond_4

    .line 108
    .line 109
    new-instance v5, Lbj0;

    .line 110
    .line 111
    invoke-static {v3}, Ly;->v(Ljava/lang/Object;)Ly;

    .line 112
    .line 113
    .line 114
    move-result-object v3

    .line 115
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 116
    .line 117
    .line 118
    invoke-virtual {v3, v6}, Ly;->w(I)Lh;

    .line 119
    .line 120
    .line 121
    move-result-object v7

    .line 122
    invoke-static {v7}, Lr;->u(Lh;)Lr;

    .line 123
    .line 124
    .line 125
    move-result-object v7

    .line 126
    iput-object v7, v5, Lbj0;->c:Lr;

    .line 127
    .line 128
    invoke-virtual {v3, v15}, Ly;->w(I)Lh;

    .line 129
    .line 130
    .line 131
    move-result-object v3

    .line 132
    iput-object v3, v5, Lbj0;->j:Lh;

    .line 133
    .line 134
    :goto_3
    move-object/from16 v19, v11

    .line 135
    .line 136
    :goto_4
    move-object v15, v13

    .line 137
    move v9, v14

    .line 138
    :goto_5
    move-object v14, v12

    .line 139
    goto/16 :goto_e

    .line 140
    .line 141
    :cond_4
    move-object v5, v11

    .line 142
    move-object/from16 v19, v5

    .line 143
    .line 144
    goto :goto_4

    .line 145
    :cond_5
    const-string v0, "unknown tag"

    .line 146
    .line 147
    invoke-static {v0}, Loy;->i(Ljava/lang/String;)V

    .line 148
    .line 149
    .line 150
    return-object v11

    .line 151
    :cond_6
    invoke-virtual {v13, v3, v6}, Le0;->g(Lc0;Z)Lv;

    .line 152
    .line 153
    .line 154
    move-result-object v3

    .line 155
    check-cast v3, Ly;

    .line 156
    .line 157
    if-eqz v3, :cond_4

    .line 158
    .line 159
    new-instance v5, Luj0;

    .line 160
    .line 161
    invoke-static {v3}, Ly;->v(Ljava/lang/Object;)Ly;

    .line 162
    .line 163
    .line 164
    move-result-object v3

    .line 165
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 166
    .line 167
    .line 168
    invoke-virtual {v3, v6}, Ly;->w(I)Lh;

    .line 169
    .line 170
    .line 171
    move-result-object v7

    .line 172
    check-cast v7, Ln;

    .line 173
    .line 174
    iput-object v7, v5, Luj0;->c:Ln;

    .line 175
    .line 176
    invoke-virtual {v3, v15}, Ly;->w(I)Lh;

    .line 177
    .line 178
    .line 179
    move-result-object v7

    .line 180
    instance-of v7, v7, Lc0;

    .line 181
    .line 182
    if-eqz v7, :cond_7

    .line 183
    .line 184
    invoke-virtual {v3, v15}, Ly;->w(I)Lh;

    .line 185
    .line 186
    .line 187
    move-result-object v7

    .line 188
    check-cast v7, Lc0;

    .line 189
    .line 190
    invoke-static {v7, v6}, Ly;->u(Lc0;Z)Ly;

    .line 191
    .line 192
    .line 193
    move-result-object v7

    .line 194
    invoke-static {v7}, Ls3;->i(Ljava/lang/Object;)Ls3;

    .line 195
    .line 196
    .line 197
    move-result-object v7

    .line 198
    iput-object v7, v5, Luj0;->j:Ls3;

    .line 199
    .line 200
    invoke-virtual {v3, v4}, Ly;->w(I)Lh;

    .line 201
    .line 202
    .line 203
    move-result-object v7

    .line 204
    invoke-static {v7}, Ls3;->i(Ljava/lang/Object;)Ls3;

    .line 205
    .line 206
    .line 207
    move-result-object v7

    .line 208
    iput-object v7, v5, Luj0;->k:Ls3;

    .line 209
    .line 210
    invoke-virtual {v3, v14}, Ly;->w(I)Lh;

    .line 211
    .line 212
    .line 213
    move-result-object v3

    .line 214
    :goto_6
    check-cast v3, Ls;

    .line 215
    .line 216
    iput-object v3, v5, Luj0;->l:Ls;

    .line 217
    .line 218
    goto :goto_3

    .line 219
    :cond_7
    invoke-virtual {v3, v15}, Ly;->w(I)Lh;

    .line 220
    .line 221
    .line 222
    move-result-object v7

    .line 223
    invoke-static {v7}, Ls3;->i(Ljava/lang/Object;)Ls3;

    .line 224
    .line 225
    .line 226
    move-result-object v7

    .line 227
    iput-object v7, v5, Luj0;->k:Ls3;

    .line 228
    .line 229
    invoke-virtual {v3, v4}, Ly;->w(I)Lh;

    .line 230
    .line 231
    .line 232
    move-result-object v3

    .line 233
    goto :goto_6

    .line 234
    :cond_8
    invoke-virtual {v3}, Lc0;->v()Z

    .line 235
    .line 236
    .line 237
    move-result v5

    .line 238
    if-eqz v5, :cond_9

    .line 239
    .line 240
    invoke-static {v3, v15}, Ll60;->i(Lc0;Z)Ll60;

    .line 241
    .line 242
    .line 243
    move-result-object v5

    .line 244
    goto :goto_3

    .line 245
    :cond_9
    invoke-static {v3, v6}, Ll60;->i(Lc0;Z)Ll60;

    .line 246
    .line 247
    .line 248
    move-result-object v5

    .line 249
    goto :goto_3

    .line 250
    :cond_a
    invoke-virtual {v13, v3, v6}, Le0;->g(Lc0;Z)Lv;

    .line 251
    .line 252
    .line 253
    move-result-object v3

    .line 254
    check-cast v3, Ly;

    .line 255
    .line 256
    if-eqz v3, :cond_13

    .line 257
    .line 258
    new-instance v7, Lq60;

    .line 259
    .line 260
    invoke-static {v3}, Ly;->v(Ljava/lang/Object;)Ly;

    .line 261
    .line 262
    .line 263
    move-result-object v3

    .line 264
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 265
    .line 266
    .line 267
    invoke-virtual {v3, v6}, Ly;->w(I)Lh;

    .line 268
    .line 269
    .line 270
    move-result-object v8

    .line 271
    check-cast v8, Ln;

    .line 272
    .line 273
    iput-object v8, v7, Lq60;->c:Ln;

    .line 274
    .line 275
    invoke-virtual {v3, v15}, Ly;->w(I)Lh;

    .line 276
    .line 277
    .line 278
    move-result-object v8

    .line 279
    check-cast v8, Lc0;

    .line 280
    .line 281
    invoke-virtual {v8}, Lc0;->u()Lv;

    .line 282
    .line 283
    .line 284
    move-result-object v8

    .line 285
    if-eqz v8, :cond_11

    .line 286
    .line 287
    instance-of v4, v8, Ly;

    .line 288
    .line 289
    if-eqz v4, :cond_b

    .line 290
    .line 291
    new-instance v4, Lxi0;

    .line 292
    .line 293
    invoke-static {v8}, Lv50;->i(Lo;)Lv50;

    .line 294
    .line 295
    .line 296
    move-result-object v5

    .line 297
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 298
    .line 299
    .line 300
    iput-object v5, v4, Lxi0;->c:Lo;

    .line 301
    .line 302
    move-object/from16 v20, v3

    .line 303
    .line 304
    move-object v3, v4

    .line 305
    move-object/from16 v19, v11

    .line 306
    .line 307
    move-object v4, v12

    .line 308
    move-object v5, v13

    .line 309
    const/4 v13, 0x2

    .line 310
    move-object v11, v7

    .line 311
    move v7, v6

    .line 312
    move v6, v14

    .line 313
    goto/16 :goto_a

    .line 314
    .line 315
    :cond_b
    instance-of v4, v8, Lc0;

    .line 316
    .line 317
    if-eqz v4, :cond_f

    .line 318
    .line 319
    move-object v4, v8

    .line 320
    check-cast v4, Lc0;

    .line 321
    .line 322
    iget v5, v4, Lc0;->k:I

    .line 323
    .line 324
    if-nez v5, :cond_d

    .line 325
    .line 326
    new-instance v5, Lxi0;

    .line 327
    .line 328
    invoke-virtual {v12, v4, v6}, Le0;->g(Lc0;Z)Lv;

    .line 329
    .line 330
    .line 331
    move-result-object v4

    .line 332
    check-cast v4, Ls;

    .line 333
    .line 334
    if-eqz v4, :cond_c

    .line 335
    .line 336
    new-instance v8, Ldv0;

    .line 337
    .line 338
    invoke-static {v4}, Ls;->r(Ljava/lang/Object;)Ls;

    .line 339
    .line 340
    .line 341
    move-result-object v4

    .line 342
    iget-object v4, v4, Ls;->c:[B

    .line 343
    .line 344
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 345
    .line 346
    .line 347
    invoke-static {v4}, Low1;->a([B)[B

    .line 348
    .line 349
    .line 350
    move-result-object v4

    .line 351
    iput-object v4, v8, Ldv0;->c:[B

    .line 352
    .line 353
    goto :goto_7

    .line 354
    :cond_c
    move-object v8, v11

    .line 355
    :goto_7
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 356
    .line 357
    .line 358
    move-object v4, v3

    .line 359
    new-instance v3, Lyb;

    .line 360
    .line 361
    move-object/from16 v18, v7

    .line 362
    .line 363
    move-object v7, v8

    .line 364
    const/4 v8, 0x1

    .line 365
    move-object/from16 v20, v4

    .line 366
    .line 367
    move-object v14, v5

    .line 368
    move-object/from16 v19, v11

    .line 369
    .line 370
    move-object/from16 v11, v18

    .line 371
    .line 372
    const/4 v4, 0x2

    .line 373
    const/16 v5, 0x80

    .line 374
    .line 375
    invoke-direct/range {v3 .. v8}, Lyb;-><init>(IIILh;I)V

    .line 376
    .line 377
    .line 378
    move v7, v6

    .line 379
    move v6, v4

    .line 380
    iput-object v3, v14, Lxi0;->c:Lo;

    .line 381
    .line 382
    move-object v4, v12

    .line 383
    move-object v5, v13

    .line 384
    move-object v3, v14

    .line 385
    move v13, v6

    .line 386
    const/4 v6, 0x3

    .line 387
    goto/16 :goto_a

    .line 388
    .line 389
    :cond_d
    move-object/from16 v20, v3

    .line 390
    .line 391
    move-object/from16 v19, v11

    .line 392
    .line 393
    const/16 v14, 0x80

    .line 394
    .line 395
    move-object v11, v7

    .line 396
    move v7, v6

    .line 397
    const/4 v6, 0x2

    .line 398
    if-ne v5, v15, :cond_10

    .line 399
    .line 400
    new-instance v3, Lxi0;

    .line 401
    .line 402
    invoke-virtual {v13, v4, v7}, Le0;->g(Lc0;Z)Lv;

    .line 403
    .line 404
    .line 405
    move-result-object v4

    .line 406
    check-cast v4, Ly;

    .line 407
    .line 408
    if-eqz v4, :cond_e

    .line 409
    .line 410
    new-instance v5, Lzi0;

    .line 411
    .line 412
    invoke-static {v4}, Ly;->v(Ljava/lang/Object;)Ly;

    .line 413
    .line 414
    .line 415
    move-result-object v4

    .line 416
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 417
    .line 418
    .line 419
    invoke-virtual {v4, v7}, Ly;->w(I)Lh;

    .line 420
    .line 421
    .line 422
    move-result-object v8

    .line 423
    invoke-static {v8}, Ls3;->i(Ljava/lang/Object;)Ls3;

    .line 424
    .line 425
    .line 426
    move-result-object v8

    .line 427
    iput-object v8, v5, Lzi0;->c:Ls3;

    .line 428
    .line 429
    invoke-virtual {v4, v15}, Ly;->w(I)Lh;

    .line 430
    .line 431
    .line 432
    move-result-object v4

    .line 433
    check-cast v4, Luk;

    .line 434
    .line 435
    iput-object v4, v5, Lzi0;->j:Luk;

    .line 436
    .line 437
    move-object/from16 v16, v5

    .line 438
    .line 439
    :goto_8
    const/4 v4, 0x3

    .line 440
    goto :goto_9

    .line 441
    :cond_e
    move-object/from16 v16, v19

    .line 442
    .line 443
    goto :goto_8

    .line 444
    :goto_9
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 445
    .line 446
    .line 447
    move-object v5, v12

    .line 448
    new-instance v12, Lyb;

    .line 449
    .line 450
    const/16 v17, 0x1

    .line 451
    .line 452
    move/from16 v21, v6

    .line 453
    .line 454
    move v6, v4

    .line 455
    move-object v4, v5

    .line 456
    move-object v5, v13

    .line 457
    move/from16 v13, v21

    .line 458
    .line 459
    invoke-direct/range {v12 .. v17}, Lyb;-><init>(IIILh;I)V

    .line 460
    .line 461
    .line 462
    iput-object v12, v3, Lxi0;->c:Lo;

    .line 463
    .line 464
    goto :goto_a

    .line 465
    :cond_f
    move-object/from16 v19, v11

    .line 466
    .line 467
    :cond_10
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 468
    .line 469
    .line 470
    move-result-object v0

    .line 471
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 472
    .line 473
    .line 474
    move-result-object v0

    .line 475
    const-string v1, "Invalid OriginatorIdentifierOrKey: "

    .line 476
    .line 477
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 478
    .line 479
    .line 480
    move-result-object v0

    .line 481
    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    .line 482
    .line 483
    .line 484
    return-object v19

    .line 485
    :cond_11
    move-object/from16 v20, v3

    .line 486
    .line 487
    move-object/from16 v19, v11

    .line 488
    .line 489
    move-object v5, v13

    .line 490
    move v13, v4

    .line 491
    move-object v11, v7

    .line 492
    move-object v4, v12

    .line 493
    move v7, v6

    .line 494
    move v6, v14

    .line 495
    move-object v3, v8

    .line 496
    check-cast v3, Lxi0;

    .line 497
    .line 498
    :goto_a
    iput-object v3, v11, Lq60;->j:Lxi0;

    .line 499
    .line 500
    move-object/from16 v3, v20

    .line 501
    .line 502
    invoke-virtual {v3, v13}, Ly;->w(I)Lh;

    .line 503
    .line 504
    .line 505
    move-result-object v8

    .line 506
    instance-of v8, v8, Lc0;

    .line 507
    .line 508
    if-eqz v8, :cond_12

    .line 509
    .line 510
    invoke-virtual {v3, v13}, Ly;->w(I)Lh;

    .line 511
    .line 512
    .line 513
    move-result-object v8

    .line 514
    check-cast v8, Lc0;

    .line 515
    .line 516
    invoke-virtual {v4, v8, v15}, Le0;->g(Lc0;Z)Lv;

    .line 517
    .line 518
    .line 519
    move-result-object v8

    .line 520
    check-cast v8, Ls;

    .line 521
    .line 522
    iput-object v8, v11, Lq60;->k:Ls;

    .line 523
    .line 524
    move v8, v6

    .line 525
    goto :goto_b

    .line 526
    :cond_12
    move v8, v13

    .line 527
    :goto_b
    add-int/lit8 v12, v8, 0x1

    .line 528
    .line 529
    invoke-virtual {v3, v8}, Ly;->w(I)Lh;

    .line 530
    .line 531
    .line 532
    move-result-object v8

    .line 533
    invoke-static {v8}, Ls3;->i(Ljava/lang/Object;)Ls3;

    .line 534
    .line 535
    .line 536
    move-result-object v8

    .line 537
    iput-object v8, v11, Lq60;->l:Ls3;

    .line 538
    .line 539
    invoke-virtual {v3, v12}, Ly;->w(I)Lh;

    .line 540
    .line 541
    .line 542
    move-result-object v3

    .line 543
    check-cast v3, Ly;

    .line 544
    .line 545
    iput-object v3, v11, Lq60;->m:Ly;

    .line 546
    .line 547
    move-object v14, v4

    .line 548
    move-object v15, v5

    .line 549
    move v9, v6

    .line 550
    move v6, v7

    .line 551
    move-object v5, v11

    .line 552
    move v4, v13

    .line 553
    goto/16 :goto_e

    .line 554
    .line 555
    :cond_13
    move-object/from16 v19, v11

    .line 556
    .line 557
    move-object v5, v13

    .line 558
    move v13, v4

    .line 559
    move-object v15, v5

    .line 560
    move v9, v14

    .line 561
    move-object/from16 v5, v19

    .line 562
    .line 563
    goto/16 :goto_5

    .line 564
    .line 565
    :cond_14
    move v7, v6

    .line 566
    move-object/from16 v19, v11

    .line 567
    .line 568
    move-object v5, v13

    .line 569
    move v6, v14

    .line 570
    const/16 v14, 0x80

    .line 571
    .line 572
    move v13, v4

    .line 573
    move-object v4, v12

    .line 574
    new-instance v11, Lt60;

    .line 575
    .line 576
    invoke-static {v3}, Ly;->v(Ljava/lang/Object;)Ly;

    .line 577
    .line 578
    .line 579
    move-result-object v12

    .line 580
    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    .line 581
    .line 582
    .line 583
    invoke-virtual {v12, v7}, Ly;->w(I)Lh;

    .line 584
    .line 585
    .line 586
    move-result-object v3

    .line 587
    check-cast v3, Ln;

    .line 588
    .line 589
    iput-object v3, v11, Lt60;->c:Ln;

    .line 590
    .line 591
    invoke-virtual {v12, v15}, Ly;->w(I)Lh;

    .line 592
    .line 593
    .line 594
    move-result-object v3

    .line 595
    if-eqz v3, :cond_15

    .line 596
    .line 597
    instance-of v8, v3, Lsn0;

    .line 598
    .line 599
    if-eqz v8, :cond_16

    .line 600
    .line 601
    :cond_15
    move-object v14, v4

    .line 602
    move-object v15, v5

    .line 603
    move v9, v6

    .line 604
    move v6, v7

    .line 605
    move v4, v13

    .line 606
    goto/16 :goto_c

    .line 607
    .line 608
    :cond_16
    instance-of v8, v3, Lv50;

    .line 609
    .line 610
    if-eqz v8, :cond_17

    .line 611
    .line 612
    new-instance v8, Lsn0;

    .line 613
    .line 614
    check-cast v3, Lv50;

    .line 615
    .line 616
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 617
    .line 618
    .line 619
    iput-object v3, v8, Lsn0;->c:Lo;

    .line 620
    .line 621
    move-object v14, v4

    .line 622
    move-object v15, v5

    .line 623
    move v9, v6

    .line 624
    move v6, v7

    .line 625
    move v4, v13

    .line 626
    goto :goto_d

    .line 627
    :cond_17
    instance-of v8, v3, Ls;

    .line 628
    .line 629
    if-eqz v8, :cond_18

    .line 630
    .line 631
    new-instance v8, Lsn0;

    .line 632
    .line 633
    check-cast v3, Ls;

    .line 634
    .line 635
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 636
    .line 637
    .line 638
    move/from16 v16, v6

    .line 639
    .line 640
    move v6, v7

    .line 641
    move-object v7, v3

    .line 642
    new-instance v3, Lyb;

    .line 643
    .line 644
    move-object/from16 v17, v8

    .line 645
    .line 646
    const/4 v8, 0x1

    .line 647
    move-object v15, v5

    .line 648
    move v5, v14

    .line 649
    move/from16 v9, v16

    .line 650
    .line 651
    move-object v14, v4

    .line 652
    move v4, v13

    .line 653
    move-object/from16 v13, v17

    .line 654
    .line 655
    invoke-direct/range {v3 .. v8}, Lyb;-><init>(IIILh;I)V

    .line 656
    .line 657
    .line 658
    iput-object v3, v13, Lsn0;->c:Lo;

    .line 659
    .line 660
    move-object v8, v13

    .line 661
    goto :goto_d

    .line 662
    :cond_18
    move-object v14, v4

    .line 663
    move-object v15, v5

    .line 664
    move v9, v6

    .line 665
    move v6, v7

    .line 666
    move v4, v13

    .line 667
    instance-of v5, v3, Lv;

    .line 668
    .line 669
    if-eqz v5, :cond_19

    .line 670
    .line 671
    new-instance v8, Lsn0;

    .line 672
    .line 673
    check-cast v3, Lv;

    .line 674
    .line 675
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 676
    .line 677
    .line 678
    iput-object v3, v8, Lsn0;->c:Lo;

    .line 679
    .line 680
    goto :goto_d

    .line 681
    :cond_19
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 682
    .line 683
    .line 684
    move-result-object v0

    .line 685
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 686
    .line 687
    .line 688
    move-result-object v0

    .line 689
    const-string v1, "Illegal object in RecipientIdentifier: "

    .line 690
    .line 691
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 692
    .line 693
    .line 694
    move-result-object v0

    .line 695
    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    .line 696
    .line 697
    .line 698
    return-object v19

    .line 699
    :goto_c
    move-object v8, v3

    .line 700
    check-cast v8, Lsn0;

    .line 701
    .line 702
    :goto_d
    iput-object v8, v11, Lt60;->j:Lsn0;

    .line 703
    .line 704
    invoke-virtual {v12, v4}, Ly;->w(I)Lh;

    .line 705
    .line 706
    .line 707
    move-result-object v3

    .line 708
    invoke-static {v3}, Ls3;->i(Ljava/lang/Object;)Ls3;

    .line 709
    .line 710
    .line 711
    move-result-object v3

    .line 712
    iput-object v3, v11, Lt60;->k:Ls3;

    .line 713
    .line 714
    invoke-virtual {v12, v9}, Ly;->w(I)Lh;

    .line 715
    .line 716
    .line 717
    move-result-object v3

    .line 718
    check-cast v3, Ls;

    .line 719
    .line 720
    iput-object v3, v11, Lt60;->l:Ls;

    .line 721
    .line 722
    move-object v5, v11

    .line 723
    :goto_e
    instance-of v3, v5, Lt60;

    .line 724
    .line 725
    if-eqz v3, :cond_1d

    .line 726
    .line 727
    new-instance v3, Lu60;

    .line 728
    .line 729
    check-cast v5, Lt60;

    .line 730
    .line 731
    iget-object v4, v5, Lt60;->k:Ls3;

    .line 732
    .line 733
    invoke-direct {v3, v4, v0, v1}, Lun0;-><init>(Ls3;Ls3;Ly71;)V

    .line 734
    .line 735
    .line 736
    iput-object v5, v3, Lu60;->e:Lt60;

    .line 737
    .line 738
    iget-object v4, v5, Lt60;->j:Lsn0;

    .line 739
    .line 740
    iget-object v4, v4, Lsn0;->c:Lo;

    .line 741
    .line 742
    instance-of v5, v4, Lc0;

    .line 743
    .line 744
    if-eqz v5, :cond_1b

    .line 745
    .line 746
    instance-of v5, v4, Lc0;

    .line 747
    .line 748
    if-eqz v5, :cond_1a

    .line 749
    .line 750
    check-cast v4, Lc0;

    .line 751
    .line 752
    invoke-virtual {v14, v4, v6}, Le0;->g(Lc0;Z)Lv;

    .line 753
    .line 754
    .line 755
    move-result-object v4

    .line 756
    check-cast v4, Ls;

    .line 757
    .line 758
    goto :goto_f

    .line 759
    :cond_1a
    invoke-static {v4}, Lv50;->i(Lo;)Lv50;

    .line 760
    .line 761
    .line 762
    move-result-object v4

    .line 763
    :goto_f
    invoke-static {v4}, Ls;->r(Ljava/lang/Object;)Ls;

    .line 764
    .line 765
    .line 766
    move-result-object v4

    .line 767
    new-instance v5, Ls60;

    .line 768
    .line 769
    iget-object v4, v4, Ls;->c:[B

    .line 770
    .line 771
    move-object/from16 v7, v19

    .line 772
    .line 773
    invoke-direct {v5, v7, v7, v4}, Ls60;-><init>(Lb61;Ljava/math/BigInteger;[B)V

    .line 774
    .line 775
    .line 776
    :goto_10
    iput-object v5, v3, Lun0;->a:Lrn0;

    .line 777
    .line 778
    goto :goto_12

    .line 779
    :cond_1b
    instance-of v5, v4, Lc0;

    .line 780
    .line 781
    if-eqz v5, :cond_1c

    .line 782
    .line 783
    check-cast v4, Lc0;

    .line 784
    .line 785
    invoke-virtual {v14, v4, v6}, Le0;->g(Lc0;Z)Lv;

    .line 786
    .line 787
    .line 788
    move-result-object v4

    .line 789
    check-cast v4, Ls;

    .line 790
    .line 791
    goto :goto_11

    .line 792
    :cond_1c
    invoke-static {v4}, Lv50;->i(Lo;)Lv50;

    .line 793
    .line 794
    .line 795
    move-result-object v4

    .line 796
    :goto_11
    invoke-static {v4}, Lv50;->i(Lo;)Lv50;

    .line 797
    .line 798
    .line 799
    move-result-object v4

    .line 800
    new-instance v5, Ls60;

    .line 801
    .line 802
    iget-object v7, v4, Lv50;->c:Lb61;

    .line 803
    .line 804
    iget-object v4, v4, Lv50;->j:Ln;

    .line 805
    .line 806
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 807
    .line 808
    .line 809
    new-instance v8, Ljava/math/BigInteger;

    .line 810
    .line 811
    iget-object v4, v4, Ln;->c:[B

    .line 812
    .line 813
    invoke-direct {v8, v4}, Ljava/math/BigInteger;-><init>([B)V

    .line 814
    .line 815
    .line 816
    const/4 v4, 0x0

    .line 817
    invoke-direct {v5, v7, v8, v4}, Ls60;-><init>(Lb61;Ljava/math/BigInteger;[B)V

    .line 818
    .line 819
    .line 820
    goto :goto_10

    .line 821
    :goto_12
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 822
    .line 823
    .line 824
    goto/16 :goto_1a

    .line 825
    .line 826
    :cond_1d
    instance-of v3, v5, Ll60;

    .line 827
    .line 828
    if-eqz v3, :cond_1e

    .line 829
    .line 830
    new-instance v3, Lm60;

    .line 831
    .line 832
    check-cast v5, Ll60;

    .line 833
    .line 834
    iget-object v4, v5, Ll60;->k:Ls3;

    .line 835
    .line 836
    invoke-direct {v3, v4, v0, v1}, Lun0;-><init>(Ls3;Ls3;Ly71;)V

    .line 837
    .line 838
    .line 839
    iget-object v4, v5, Ll60;->j:Lj60;

    .line 840
    .line 841
    new-instance v5, Lk60;

    .line 842
    .line 843
    iget-object v4, v4, Lj60;->c:Ls;

    .line 844
    .line 845
    iget-object v4, v4, Ls;->c:[B

    .line 846
    .line 847
    invoke-direct {v5, v4}, Lk60;-><init>([B)V

    .line 848
    .line 849
    .line 850
    iput-object v5, v3, Lun0;->a:Lrn0;

    .line 851
    .line 852
    goto :goto_12

    .line 853
    :cond_1e
    instance-of v3, v5, Lq60;

    .line 854
    .line 855
    if-eqz v3, :cond_2b

    .line 856
    .line 857
    check-cast v5, Lq60;

    .line 858
    .line 859
    iget-object v3, v5, Lq60;->m:Ly;

    .line 860
    .line 861
    move v7, v6

    .line 862
    :goto_13
    invoke-virtual {v3}, Ly;->size()I

    .line 863
    .line 864
    .line 865
    move-result v8

    .line 866
    if-ge v7, v8, :cond_2c

    .line 867
    .line 868
    invoke-virtual {v3, v7}, Ly;->w(I)Lh;

    .line 869
    .line 870
    .line 871
    move-result-object v8

    .line 872
    instance-of v11, v8, Lqn0;

    .line 873
    .line 874
    if-eqz v11, :cond_1f

    .line 875
    .line 876
    check-cast v8, Lqn0;

    .line 877
    .line 878
    move v6, v4

    .line 879
    move v4, v9

    .line 880
    const/4 v9, 0x1

    .line 881
    goto/16 :goto_18

    .line 882
    .line 883
    :cond_1f
    if-eqz v8, :cond_29

    .line 884
    .line 885
    new-instance v11, Lqn0;

    .line 886
    .line 887
    invoke-static {v8}, Ly;->v(Ljava/lang/Object;)Ly;

    .line 888
    .line 889
    .line 890
    move-result-object v8

    .line 891
    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    .line 892
    .line 893
    .line 894
    invoke-virtual {v8, v6}, Ly;->w(I)Lh;

    .line 895
    .line 896
    .line 897
    move-result-object v12

    .line 898
    if-eqz v12, :cond_20

    .line 899
    .line 900
    instance-of v13, v12, Lp60;

    .line 901
    .line 902
    if-eqz v13, :cond_21

    .line 903
    .line 904
    :cond_20
    move v6, v4

    .line 905
    move v4, v9

    .line 906
    goto/16 :goto_16

    .line 907
    .line 908
    :cond_21
    instance-of v13, v12, Ly;

    .line 909
    .line 910
    if-eqz v13, :cond_22

    .line 911
    .line 912
    new-instance v13, Lp60;

    .line 913
    .line 914
    check-cast v12, Lo;

    .line 915
    .line 916
    invoke-static {v12}, Lv50;->i(Lo;)Lv50;

    .line 917
    .line 918
    .line 919
    move-result-object v12

    .line 920
    invoke-direct {v13}, Ljava/lang/Object;-><init>()V

    .line 921
    .line 922
    .line 923
    iput-object v12, v13, Lp60;->c:Lv50;

    .line 924
    .line 925
    const/4 v12, 0x0

    .line 926
    iput-object v12, v13, Lp60;->j:Lwn0;

    .line 927
    .line 928
    move v6, v4

    .line 929
    move v4, v9

    .line 930
    goto/16 :goto_17

    .line 931
    .line 932
    :cond_22
    instance-of v13, v12, Lc0;

    .line 933
    .line 934
    if-eqz v13, :cond_28

    .line 935
    .line 936
    move-object v13, v12

    .line 937
    check-cast v13, Lc0;

    .line 938
    .line 939
    iget v14, v13, Lc0;->k:I

    .line 940
    .line 941
    if-nez v14, :cond_28

    .line 942
    .line 943
    new-instance v12, Lp60;

    .line 944
    .line 945
    invoke-virtual {v15, v13, v6}, Le0;->g(Lc0;Z)Lv;

    .line 946
    .line 947
    .line 948
    move-result-object v13

    .line 949
    check-cast v13, Ly;

    .line 950
    .line 951
    if-eqz v13, :cond_27

    .line 952
    .line 953
    new-instance v14, Lwn0;

    .line 954
    .line 955
    invoke-static {v13}, Ly;->v(Ljava/lang/Object;)Ly;

    .line 956
    .line 957
    .line 958
    move-result-object v13

    .line 959
    invoke-direct {v14}, Ljava/lang/Object;-><init>()V

    .line 960
    .line 961
    .line 962
    invoke-virtual {v13, v6}, Ly;->w(I)Lh;

    .line 963
    .line 964
    .line 965
    move-result-object v17

    .line 966
    invoke-static/range {v17 .. v17}, Ls;->r(Ljava/lang/Object;)Ls;

    .line 967
    .line 968
    .line 969
    move-result-object v6

    .line 970
    iput-object v6, v14, Lwn0;->c:Ls;

    .line 971
    .line 972
    invoke-virtual {v13}, Ly;->size()I

    .line 973
    .line 974
    .line 975
    move-result v6

    .line 976
    const/4 v9, 0x1

    .line 977
    if-eq v6, v9, :cond_26

    .line 978
    .line 979
    if-eq v6, v4, :cond_24

    .line 980
    .line 981
    const/4 v4, 0x3

    .line 982
    if-ne v6, v4, :cond_23

    .line 983
    .line 984
    invoke-virtual {v13, v9}, Ly;->w(I)Lh;

    .line 985
    .line 986
    .line 987
    move-result-object v6

    .line 988
    invoke-static {v6}, Ll;->u(Lh;)Ll;

    .line 989
    .line 990
    .line 991
    move-result-object v6

    .line 992
    iput-object v6, v14, Lwn0;->j:Ll;

    .line 993
    .line 994
    const/4 v6, 0x2

    .line 995
    invoke-virtual {v13, v6}, Ly;->w(I)Lh;

    .line 996
    .line 997
    .line 998
    move-result-object v13

    .line 999
    invoke-static {v13}, Laj0;->i(Lh;)Laj0;

    .line 1000
    .line 1001
    .line 1002
    move-result-object v6

    .line 1003
    iput-object v6, v14, Lwn0;->k:Laj0;

    .line 1004
    .line 1005
    :goto_14
    const/4 v6, 0x2

    .line 1006
    goto :goto_15

    .line 1007
    :cond_23
    const-string v0, "Invalid RecipientKeyIdentifier"

    .line 1008
    .line 1009
    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    .line 1010
    .line 1011
    .line 1012
    const/16 v19, 0x0

    .line 1013
    .line 1014
    return-object v19

    .line 1015
    :cond_24
    const/4 v4, 0x3

    .line 1016
    invoke-virtual {v13, v9}, Ly;->w(I)Lh;

    .line 1017
    .line 1018
    .line 1019
    move-result-object v6

    .line 1020
    instance-of v6, v6, Ll;

    .line 1021
    .line 1022
    if-eqz v6, :cond_25

    .line 1023
    .line 1024
    invoke-virtual {v13, v9}, Ly;->w(I)Lh;

    .line 1025
    .line 1026
    .line 1027
    move-result-object v6

    .line 1028
    invoke-static {v6}, Ll;->u(Lh;)Ll;

    .line 1029
    .line 1030
    .line 1031
    move-result-object v6

    .line 1032
    iput-object v6, v14, Lwn0;->j:Ll;

    .line 1033
    .line 1034
    goto :goto_14

    .line 1035
    :cond_25
    const/4 v6, 0x2

    .line 1036
    invoke-virtual {v13, v6}, Ly;->w(I)Lh;

    .line 1037
    .line 1038
    .line 1039
    move-result-object v9

    .line 1040
    invoke-static {v9}, Laj0;->i(Lh;)Laj0;

    .line 1041
    .line 1042
    .line 1043
    move-result-object v9

    .line 1044
    iput-object v9, v14, Lwn0;->k:Laj0;

    .line 1045
    .line 1046
    goto :goto_15

    .line 1047
    :cond_26
    move v6, v4

    .line 1048
    const/4 v4, 0x3

    .line 1049
    goto :goto_15

    .line 1050
    :cond_27
    move v6, v4

    .line 1051
    move v4, v9

    .line 1052
    const/4 v14, 0x0

    .line 1053
    :goto_15
    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    .line 1054
    .line 1055
    .line 1056
    const/4 v9, 0x0

    .line 1057
    iput-object v9, v12, Lp60;->c:Lv50;

    .line 1058
    .line 1059
    iput-object v14, v12, Lp60;->j:Lwn0;

    .line 1060
    .line 1061
    move-object v13, v12

    .line 1062
    goto :goto_17

    .line 1063
    :cond_28
    const/4 v9, 0x0

    .line 1064
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1065
    .line 1066
    .line 1067
    move-result-object v0

    .line 1068
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 1069
    .line 1070
    .line 1071
    move-result-object v0

    .line 1072
    const-string v1, "Invalid KeyAgreeRecipientIdentifier: "

    .line 1073
    .line 1074
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 1075
    .line 1076
    .line 1077
    move-result-object v0

    .line 1078
    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    .line 1079
    .line 1080
    .line 1081
    return-object v9

    .line 1082
    :goto_16
    move-object v13, v12

    .line 1083
    check-cast v13, Lp60;

    .line 1084
    .line 1085
    :goto_17
    iput-object v13, v11, Lqn0;->c:Lp60;

    .line 1086
    .line 1087
    const/4 v9, 0x1

    .line 1088
    invoke-virtual {v8, v9}, Ly;->w(I)Lh;

    .line 1089
    .line 1090
    .line 1091
    move-result-object v8

    .line 1092
    check-cast v8, Ls;

    .line 1093
    .line 1094
    iput-object v8, v11, Lqn0;->j:Ls;

    .line 1095
    .line 1096
    move-object v8, v11

    .line 1097
    goto :goto_18

    .line 1098
    :cond_29
    move v6, v4

    .line 1099
    move v4, v9

    .line 1100
    const/4 v9, 0x1

    .line 1101
    const/4 v8, 0x0

    .line 1102
    :goto_18
    iget-object v8, v8, Lqn0;->c:Lp60;

    .line 1103
    .line 1104
    iget-object v11, v8, Lp60;->c:Lv50;

    .line 1105
    .line 1106
    if-eqz v11, :cond_2a

    .line 1107
    .line 1108
    new-instance v8, Lo60;

    .line 1109
    .line 1110
    iget-object v12, v11, Lv50;->c:Lb61;

    .line 1111
    .line 1112
    iget-object v11, v11, Lv50;->j:Ln;

    .line 1113
    .line 1114
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1115
    .line 1116
    .line 1117
    new-instance v13, Ljava/math/BigInteger;

    .line 1118
    .line 1119
    iget-object v11, v11, Ln;->c:[B

    .line 1120
    .line 1121
    invoke-direct {v13, v11}, Ljava/math/BigInteger;-><init>([B)V

    .line 1122
    .line 1123
    .line 1124
    const/4 v11, 0x0

    .line 1125
    invoke-direct {v8, v12, v13, v11}, Lo60;-><init>(Lb61;Ljava/math/BigInteger;[B)V

    .line 1126
    .line 1127
    .line 1128
    goto :goto_19

    .line 1129
    :cond_2a
    const/4 v11, 0x0

    .line 1130
    iget-object v8, v8, Lp60;->j:Lwn0;

    .line 1131
    .line 1132
    new-instance v12, Lo60;

    .line 1133
    .line 1134
    iget-object v8, v8, Lwn0;->c:Ls;

    .line 1135
    .line 1136
    iget-object v8, v8, Ls;->c:[B

    .line 1137
    .line 1138
    invoke-direct {v12, v11, v11, v8}, Lo60;-><init>(Lb61;Ljava/math/BigInteger;[B)V

    .line 1139
    .line 1140
    .line 1141
    move-object v8, v12

    .line 1142
    :goto_19
    new-instance v12, Lr60;

    .line 1143
    .line 1144
    iget-object v13, v5, Lq60;->l:Ls3;

    .line 1145
    .line 1146
    invoke-direct {v12, v13, v0, v1}, Lun0;-><init>(Ls3;Ls3;Ly71;)V

    .line 1147
    .line 1148
    .line 1149
    iput-object v8, v12, Lun0;->a:Lrn0;

    .line 1150
    .line 1151
    invoke-virtual {v2, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1152
    .line 1153
    .line 1154
    add-int/lit8 v7, v7, 0x1

    .line 1155
    .line 1156
    move v9, v4

    .line 1157
    move v4, v6

    .line 1158
    const/4 v6, 0x0

    .line 1159
    goto/16 :goto_13

    .line 1160
    .line 1161
    :cond_2b
    instance-of v3, v5, Luj0;

    .line 1162
    .line 1163
    if-eqz v3, :cond_2c

    .line 1164
    .line 1165
    new-instance v3, Lvj0;

    .line 1166
    .line 1167
    check-cast v5, Luj0;

    .line 1168
    .line 1169
    iget-object v4, v5, Luj0;->k:Ls3;

    .line 1170
    .line 1171
    invoke-direct {v3, v4, v0, v1}, Lun0;-><init>(Ls3;Ls3;Ly71;)V

    .line 1172
    .line 1173
    .line 1174
    new-instance v4, Ltj0;

    .line 1175
    .line 1176
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 1177
    .line 1178
    .line 1179
    iput-object v4, v3, Lun0;->a:Lrn0;

    .line 1180
    .line 1181
    goto/16 :goto_12

    .line 1182
    .line 1183
    :cond_2c
    :goto_1a
    add-int/lit8 v10, v10, 0x1

    .line 1184
    .line 1185
    const/4 v6, 0x0

    .line 1186
    goto/16 :goto_0

    .line 1187
    .line 1188
    :cond_2d
    new-instance v0, Lvn0;

    .line 1189
    .line 1190
    invoke-direct {v0, v2}, Lvn0;-><init>(Ljava/util/ArrayList;)V

    .line 1191
    .line 1192
    .line 1193
    return-object v0
.end method

.method public static b(Landroid/content/Context;)Lip2;
    .locals 16

    .line 1
    sget-object v0, Lyx1;->a:Lip2;

    .line 2
    .line 3
    if-nez v0, :cond_c

    .line 4
    .line 5
    const-class v1, Lyx1;

    .line 6
    .line 7
    monitor-enter v1

    .line 8
    :try_start_0
    sget-object v0, Lyx1;->a:Lip2;

    .line 9
    .line 10
    if-nez v0, :cond_b

    .line 11
    .line 12
    sget-object v0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    .line 13
    .line 14
    sget-object v2, Landroid/os/Build;->TAGS:Ljava/lang/String;

    .line 15
    .line 16
    sget-object v3, Lby1;->a:Ljava/lang/Boolean;

    .line 17
    .line 18
    const-string v3, "eng"

    .line 19
    .line 20
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    move-result v3

    .line 24
    if-nez v3, :cond_0

    .line 25
    .line 26
    const-string v3, "userdebug"

    .line 27
    .line 28
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    if-eqz v0, :cond_1

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :catchall_0
    move-exception v0

    .line 36
    goto/16 :goto_d

    .line 37
    .line 38
    :cond_0
    :goto_0
    const-string v0, "dev-keys"

    .line 39
    .line 40
    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 41
    .line 42
    .line 43
    move-result v0

    .line 44
    if-nez v0, :cond_2

    .line 45
    .line 46
    const-string v0, "test-keys"

    .line 47
    .line 48
    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 49
    .line 50
    .line 51
    move-result v0

    .line 52
    if-eqz v0, :cond_1

    .line 53
    .line 54
    goto :goto_1

    .line 55
    :cond_1
    sget-object v0, Lko2;->c:Lko2;

    .line 56
    .line 57
    goto/16 :goto_a

    .line 58
    .line 59
    :cond_2
    :goto_1
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->isDeviceProtectedStorage()Z

    .line 60
    .line 61
    .line 62
    move-result v0

    .line 63
    if-eqz v0, :cond_3

    .line 64
    .line 65
    move-object/from16 v2, p0

    .line 66
    .line 67
    goto :goto_2

    .line 68
    :cond_3
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    move-object v2, v0

    .line 73
    :goto_2
    invoke-static {}, Landroid/os/StrictMode;->allowThreadDiskReads()Landroid/os/StrictMode$ThreadPolicy;

    .line 74
    .line 75
    .line 76
    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 77
    :try_start_1
    invoke-static {}, Landroid/os/StrictMode;->allowThreadDiskWrites()Landroid/os/StrictMode$ThreadPolicy;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 78
    .line 79
    .line 80
    const/4 v4, 0x0

    .line 81
    :try_start_2
    new-instance v0, Ljava/io/File;

    .line 82
    .line 83
    const-string v5, "phenotype_hermetic"

    .line 84
    .line 85
    invoke-virtual {v2, v5, v4}, Landroid/content/Context;->getDir(Ljava/lang/String;I)Ljava/io/File;

    .line 86
    .line 87
    .line 88
    move-result-object v5

    .line 89
    const-string v6, "overrides.txt"

    .line 90
    .line 91
    invoke-direct {v0, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 92
    .line 93
    .line 94
    :try_start_3
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    .line 95
    .line 96
    .line 97
    move-result v5

    .line 98
    if-eqz v5, :cond_4

    .line 99
    .line 100
    new-instance v5, Lmp2;

    .line 101
    .line 102
    invoke-direct {v5, v0}, Lmp2;-><init>(Ljava/lang/Object;)V

    .line 103
    .line 104
    .line 105
    goto :goto_3

    .line 106
    :cond_4
    sget-object v5, Lko2;->c:Lko2;

    .line 107
    .line 108
    goto :goto_3

    .line 109
    :catchall_1
    move-exception v0

    .line 110
    goto/16 :goto_b

    .line 111
    .line 112
    :catch_0
    move-exception v0

    .line 113
    const-string v5, "HermeticFileOverrides"

    .line 114
    .line 115
    const-string v6, "no data dir"

    .line 116
    .line 117
    invoke-static {v5, v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 118
    .line 119
    .line 120
    sget-object v5, Lko2;->c:Lko2;

    .line 121
    .line 122
    :goto_3
    invoke-virtual {v5}, Lip2;->a()Z

    .line 123
    .line 124
    .line 125
    move-result v0

    .line 126
    if-eqz v0, :cond_a

    .line 127
    .line 128
    invoke-virtual {v5}, Lip2;->b()Ljava/lang/Object;

    .line 129
    .line 130
    .line 131
    move-result-object v0

    .line 132
    check-cast v0, Ljava/io/File;

    .line 133
    .line 134
    const-string v5, "Parsed "

    .line 135
    .line 136
    const-string v6, " for Android package "

    .line 137
    .line 138
    const-string v7, "Invalid: "
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 139
    .line 140
    :try_start_4
    new-instance v8, Ljava/io/BufferedReader;

    .line 141
    .line 142
    new-instance v9, Ljava/io/InputStreamReader;

    .line 143
    .line 144
    new-instance v10, Ljava/io/FileInputStream;

    .line 145
    .line 146
    invoke-direct {v10, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 147
    .line 148
    .line 149
    invoke-direct {v9, v10}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 150
    .line 151
    .line 152
    invoke-direct {v8, v9}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 153
    .line 154
    .line 155
    :try_start_5
    new-instance v9, Lvs0;

    .line 156
    .line 157
    invoke-direct {v9, v4}, Lvs0;-><init>(I)V

    .line 158
    .line 159
    .line 160
    new-instance v10, Ljava/util/HashMap;

    .line 161
    .line 162
    invoke-direct {v10}, Ljava/util/HashMap;-><init>()V

    .line 163
    .line 164
    .line 165
    :goto_4
    invoke-virtual {v8}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    .line 166
    .line 167
    .line 168
    move-result-object v11

    .line 169
    if-eqz v11, :cond_9

    .line 170
    .line 171
    const-string v12, " "

    .line 172
    .line 173
    const/4 v13, 0x3

    .line 174
    invoke-virtual {v11, v12, v13}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    .line 175
    .line 176
    .line 177
    move-result-object v12

    .line 178
    array-length v14, v12

    .line 179
    if-eq v14, v13, :cond_5

    .line 180
    .line 181
    const-string v12, "HermeticFileOverrides"

    .line 182
    .line 183
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    .line 184
    .line 185
    .line 186
    move-result v13

    .line 187
    add-int/lit8 v13, v13, 0x9

    .line 188
    .line 189
    new-instance v14, Ljava/lang/StringBuilder;

    .line 190
    .line 191
    invoke-direct {v14, v13}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 192
    .line 193
    .line 194
    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 195
    .line 196
    .line 197
    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 198
    .line 199
    .line 200
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 201
    .line 202
    .line 203
    move-result-object v11

    .line 204
    invoke-static {v12, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    .line 206
    .line 207
    goto :goto_4

    .line 208
    :catchall_2
    move-exception v0

    .line 209
    move-object v2, v0

    .line 210
    goto/16 :goto_6

    .line 211
    .line 212
    :cond_5
    aget-object v11, v12, v4

    .line 213
    .line 214
    new-instance v13, Ljava/lang/String;

    .line 215
    .line 216
    invoke-direct {v13, v11}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    .line 217
    .line 218
    .line 219
    const/4 v11, 0x1

    .line 220
    aget-object v11, v12, v11

    .line 221
    .line 222
    new-instance v14, Ljava/lang/String;

    .line 223
    .line 224
    invoke-direct {v14, v11}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    .line 225
    .line 226
    .line 227
    invoke-static {v14}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    .line 228
    .line 229
    .line 230
    move-result-object v11

    .line 231
    const/4 v14, 0x2

    .line 232
    aget-object v15, v12, v14

    .line 233
    .line 234
    invoke-virtual {v10, v15}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 235
    .line 236
    .line 237
    move-result-object v15

    .line 238
    check-cast v15, Ljava/lang/String;

    .line 239
    .line 240
    if-nez v15, :cond_7

    .line 241
    .line 242
    aget-object v12, v12, v14

    .line 243
    .line 244
    new-instance v14, Ljava/lang/String;

    .line 245
    .line 246
    invoke-direct {v14, v12}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    .line 247
    .line 248
    .line 249
    invoke-static {v14}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    .line 250
    .line 251
    .line 252
    move-result-object v15

    .line 253
    invoke-virtual {v15}, Ljava/lang/String;->length()I

    .line 254
    .line 255
    .line 256
    move-result v12

    .line 257
    const/16 v4, 0x400

    .line 258
    .line 259
    if-lt v12, v4, :cond_6

    .line 260
    .line 261
    if-ne v15, v14, :cond_7

    .line 262
    .line 263
    :cond_6
    invoke-virtual {v10, v14, v15}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 264
    .line 265
    .line 266
    :cond_7
    invoke-virtual {v9, v13}, Lvs0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 267
    .line 268
    .line 269
    move-result-object v4

    .line 270
    check-cast v4, Lvs0;

    .line 271
    .line 272
    if-nez v4, :cond_8

    .line 273
    .line 274
    new-instance v4, Lvs0;

    .line 275
    .line 276
    const/4 v12, 0x0

    .line 277
    invoke-direct {v4, v12}, Lvs0;-><init>(I)V

    .line 278
    .line 279
    .line 280
    invoke-virtual {v9, v13, v4}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 281
    .line 282
    .line 283
    goto :goto_5

    .line 284
    :cond_8
    const/4 v12, 0x0

    .line 285
    :goto_5
    invoke-virtual {v4, v11, v15}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 286
    .line 287
    .line 288
    move v4, v12

    .line 289
    goto :goto_4

    .line 290
    :cond_9
    const-string v4, "HermeticFileOverrides"

    .line 291
    .line 292
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 293
    .line 294
    .line 295
    move-result-object v0

    .line 296
    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 297
    .line 298
    .line 299
    move-result-object v2

    .line 300
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 301
    .line 302
    .line 303
    move-result v7

    .line 304
    add-int/lit8 v7, v7, 0x1c

    .line 305
    .line 306
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 307
    .line 308
    .line 309
    move-result-object v10

    .line 310
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    .line 311
    .line 312
    .line 313
    move-result v10

    .line 314
    add-int/2addr v7, v10

    .line 315
    new-instance v10, Ljava/lang/StringBuilder;

    .line 316
    .line 317
    invoke-direct {v10, v7}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 318
    .line 319
    .line 320
    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 321
    .line 322
    .line 323
    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 324
    .line 325
    .line 326
    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 327
    .line 328
    .line 329
    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 330
    .line 331
    .line 332
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 333
    .line 334
    .line 335
    move-result-object v0

    .line 336
    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 337
    .line 338
    .line 339
    new-instance v0, Lvx1;

    .line 340
    .line 341
    invoke-direct {v0, v9}, Lvx1;-><init>(Lvs0;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 342
    .line 343
    .line 344
    :try_start_6
    invoke-virtual {v8}, Ljava/io/BufferedReader;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 345
    .line 346
    .line 347
    :try_start_7
    new-instance v2, Lmp2;

    .line 348
    .line 349
    invoke-direct {v2, v0}, Lmp2;-><init>(Ljava/lang/Object;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 350
    .line 351
    .line 352
    goto :goto_9

    .line 353
    :catch_1
    move-exception v0

    .line 354
    goto :goto_8

    .line 355
    :goto_6
    :try_start_8
    invoke-virtual {v8}, Ljava/io/BufferedReader;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 356
    .line 357
    .line 358
    goto :goto_7

    .line 359
    :catchall_3
    move-exception v0

    .line 360
    :try_start_9
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 361
    .line 362
    .line 363
    :goto_7
    throw v2
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_1
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 364
    :goto_8
    :try_start_a
    new-instance v2, Ljava/lang/RuntimeException;

    .line 365
    .line 366
    invoke-direct {v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 367
    .line 368
    .line 369
    throw v2

    .line 370
    :cond_a
    sget-object v2, Lko2;->c:Lko2;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 371
    .line 372
    :goto_9
    :try_start_b
    invoke-static {v3}, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V

    .line 373
    .line 374
    .line 375
    move-object v0, v2

    .line 376
    :goto_a
    sput-object v0, Lyx1;->a:Lip2;

    .line 377
    .line 378
    goto :goto_c

    .line 379
    :goto_b
    invoke-static {v3}, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V

    .line 380
    .line 381
    .line 382
    throw v0

    .line 383
    :cond_b
    :goto_c
    monitor-exit v1

    .line 384
    return-object v0

    .line 385
    :goto_d
    monitor-exit v1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 386
    throw v0

    .line 387
    :cond_c
    return-object v0
.end method
