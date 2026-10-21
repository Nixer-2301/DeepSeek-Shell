.class public Lcom/tom_roush/fontbox/ttf/CmapTable;
.super Lcom/tom_roush/fontbox/ttf/TTFTable;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public f:[Lcom/tom_roush/fontbox/ttf/CmapSubtable;


# virtual methods
.method public final a(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;Lcom/tom_roush/fontbox/ttf/TTFDataStream;)V
    .locals 36

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 6
    .line 7
    .line 8
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    new-array v3, v2, [Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 13
    .line 14
    iput-object v3, v0, Lcom/tom_roush/fontbox/ttf/CmapTable;->f:[Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 15
    .line 16
    const/4 v4, 0x0

    .line 17
    :goto_0
    if-ge v4, v2, :cond_0

    .line 18
    .line 19
    new-instance v5, Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 20
    .line 21
    invoke-direct {v5}, Lcom/tom_roush/fontbox/ttf/CmapSubtable;-><init>()V

    .line 22
    .line 23
    .line 24
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 25
    .line 26
    .line 27
    move-result v6

    .line 28
    iput v6, v5, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->a:I

    .line 29
    .line 30
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 31
    .line 32
    .line 33
    move-result v6

    .line 34
    iput v6, v5, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->b:I

    .line 35
    .line 36
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->v()J

    .line 37
    .line 38
    .line 39
    move-result-wide v6

    .line 40
    iput-wide v6, v5, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->c:J

    .line 41
    .line 42
    iget-object v6, v0, Lcom/tom_roush/fontbox/ttf/CmapTable;->f:[Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 43
    .line 44
    aput-object v5, v6, v4

    .line 45
    .line 46
    add-int/lit8 v4, v4, 0x1

    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->p()I

    .line 50
    .line 51
    .line 52
    move-result v4

    .line 53
    const/4 v5, 0x0

    .line 54
    :goto_1
    const/4 v6, 0x1

    .line 55
    if-ge v5, v2, :cond_37

    .line 56
    .line 57
    iget-object v7, v0, Lcom/tom_roush/fontbox/ttf/CmapTable;->f:[Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 58
    .line 59
    aget-object v7, v7, v5

    .line 60
    .line 61
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 62
    .line 63
    .line 64
    iget-wide v8, v0, Lcom/tom_roush/fontbox/ttf/TTFTable;->b:J

    .line 65
    .line 66
    iget-wide v10, v7, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->c:J

    .line 67
    .line 68
    add-long/2addr v8, v10

    .line 69
    invoke-virtual {v1, v8, v9}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->seek(J)V

    .line 70
    .line 71
    .line 72
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 73
    .line 74
    .line 75
    move-result v8

    .line 76
    const/16 v9, 0x8

    .line 77
    .line 78
    if-ge v8, v9, :cond_1

    .line 79
    .line 80
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 81
    .line 82
    .line 83
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 84
    .line 85
    .line 86
    goto :goto_2

    .line 87
    :cond_1
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 88
    .line 89
    .line 90
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->v()J

    .line 91
    .line 92
    .line 93
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->v()J

    .line 94
    .line 95
    .line 96
    :goto_2
    const/16 v10, 0x100

    .line 97
    .line 98
    if-eqz v8, :cond_35

    .line 99
    .line 100
    const/4 v11, 0x2

    .line 101
    const-string v12, "subtable has no glyphs"

    .line 102
    .line 103
    const-string v13, "PdfBox-Android"

    .line 104
    .line 105
    if-eq v8, v11, :cond_2e

    .line 106
    .line 107
    const/4 v10, 0x4

    .line 108
    if-eq v8, v10, :cond_28

    .line 109
    .line 110
    const/4 v10, 0x6

    .line 111
    if-eq v8, v10, :cond_25

    .line 112
    .line 113
    const/16 v10, 0xa

    .line 114
    .line 115
    const-wide/16 v16, 0x1

    .line 116
    .line 117
    const-wide/16 v18, 0x0

    .line 118
    .line 119
    if-eq v8, v9, :cond_1b

    .line 120
    .line 121
    const-wide/32 v20, 0x10ffff

    .line 122
    .line 123
    .line 124
    const-wide/32 v22, 0xd800

    .line 125
    .line 126
    .line 127
    const-wide/32 v24, 0xdfff

    .line 128
    .line 129
    .line 130
    if-eq v8, v10, :cond_18

    .line 131
    .line 132
    const-string v6, "0x%X"

    .line 133
    .line 134
    const-string v9, "Invalid character code "

    .line 135
    .line 136
    packed-switch v8, :pswitch_data_0

    .line 137
    .line 138
    .line 139
    const-string v0, "Unknown cmap format:"

    .line 140
    .line 141
    invoke-static {v8, v0}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 142
    .line 143
    .line 144
    move-result-object v0

    .line 145
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 146
    .line 147
    .line 148
    return-void

    .line 149
    :pswitch_0
    const-string v6, "Format 14 cmap table is not supported and will be ignored"

    .line 150
    .line 151
    invoke-static {v13, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    .line 153
    .line 154
    :goto_3
    move/from16 v19, v2

    .line 155
    .line 156
    move/from16 p1, v5

    .line 157
    .line 158
    goto/16 :goto_18

    .line 159
    .line 160
    :pswitch_1
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->v()J

    .line 161
    .line 162
    .line 163
    move-result-wide v10

    .line 164
    invoke-static {v4}, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->d(I)[I

    .line 165
    .line 166
    .line 167
    move-result-object v8

    .line 168
    iput-object v8, v7, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->d:[I

    .line 169
    .line 170
    new-instance v8, Ljava/util/HashMap;

    .line 171
    .line 172
    invoke-direct {v8, v4}, Ljava/util/HashMap;-><init>(I)V

    .line 173
    .line 174
    .line 175
    iput-object v8, v7, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->f:Ljava/util/HashMap;

    .line 176
    .line 177
    if-nez v4, :cond_2

    .line 178
    .line 179
    invoke-static {v13, v12}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    .line 181
    .line 182
    goto :goto_3

    .line 183
    :cond_2
    move-wide/from16 v26, v18

    .line 184
    .line 185
    :goto_4
    cmp-long v8, v26, v10

    .line 186
    .line 187
    if-gez v8, :cond_d

    .line 188
    .line 189
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->v()J

    .line 190
    .line 191
    .line 192
    move-result-wide v28

    .line 193
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->v()J

    .line 194
    .line 195
    .line 196
    move-result-wide v30

    .line 197
    const-wide/32 v32, 0x7fffffff

    .line 198
    .line 199
    .line 200
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->v()J

    .line 201
    .line 202
    .line 203
    move-result-wide v14

    .line 204
    move v8, v2

    .line 205
    int-to-long v2, v4

    .line 206
    cmp-long v2, v14, v2

    .line 207
    .line 208
    if-lez v2, :cond_4

    .line 209
    .line 210
    const-string v2, "Format 13 cmap contains an invalid glyph index"

    .line 211
    .line 212
    invoke-static {v13, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    .line 214
    .line 215
    move/from16 p1, v5

    .line 216
    .line 217
    :cond_3
    :goto_5
    move/from16 v19, v8

    .line 218
    .line 219
    goto/16 :goto_18

    .line 220
    .line 221
    :cond_4
    cmp-long v2, v28, v18

    .line 222
    .line 223
    if-ltz v2, :cond_c

    .line 224
    .line 225
    cmp-long v2, v28, v20

    .line 226
    .line 227
    if-gtz v2, :cond_c

    .line 228
    .line 229
    cmp-long v2, v28, v22

    .line 230
    .line 231
    if-ltz v2, :cond_5

    .line 232
    .line 233
    cmp-long v2, v28, v24

    .line 234
    .line 235
    if-lez v2, :cond_c

    .line 236
    .line 237
    :cond_5
    cmp-long v2, v30, v18

    .line 238
    .line 239
    if-lez v2, :cond_6

    .line 240
    .line 241
    cmp-long v2, v30, v28

    .line 242
    .line 243
    if-ltz v2, :cond_b

    .line 244
    .line 245
    :cond_6
    cmp-long v2, v30, v20

    .line 246
    .line 247
    if-gtz v2, :cond_b

    .line 248
    .line 249
    cmp-long v2, v30, v22

    .line 250
    .line 251
    if-ltz v2, :cond_7

    .line 252
    .line 253
    cmp-long v2, v30, v24

    .line 254
    .line 255
    if-lez v2, :cond_b

    .line 256
    .line 257
    :cond_7
    move-wide/from16 v2, v18

    .line 258
    .line 259
    :goto_6
    sub-long v34, v30, v28

    .line 260
    .line 261
    cmp-long v12, v2, v34

    .line 262
    .line 263
    if-gtz v12, :cond_a

    .line 264
    .line 265
    move-wide/from16 v34, v2

    .line 266
    .line 267
    add-long v2, v28, v34

    .line 268
    .line 269
    cmp-long v12, v2, v32

    .line 270
    .line 271
    if-gtz v12, :cond_9

    .line 272
    .line 273
    cmp-long v12, v2, v20

    .line 274
    .line 275
    if-lez v12, :cond_8

    .line 276
    .line 277
    const-string v12, "Format 13 cmap contains character beyond UCS-4"

    .line 278
    .line 279
    invoke-static {v13, v12}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 280
    .line 281
    .line 282
    :cond_8
    iget-object v12, v7, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->d:[I

    .line 283
    .line 284
    move/from16 p1, v5

    .line 285
    .line 286
    long-to-int v5, v14

    .line 287
    long-to-int v2, v2

    .line 288
    aput v2, v12, v5

    .line 289
    .line 290
    iget-object v3, v7, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->f:Ljava/util/HashMap;

    .line 291
    .line 292
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 293
    .line 294
    .line 295
    move-result-object v2

    .line 296
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 297
    .line 298
    .line 299
    move-result-object v5

    .line 300
    invoke-virtual {v3, v2, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 301
    .line 302
    .line 303
    add-long v2, v34, v16

    .line 304
    .line 305
    move/from16 v5, p1

    .line 306
    .line 307
    goto :goto_6

    .line 308
    :cond_9
    const-string v0, "Character Code greater than Integer.MAX_VALUE"

    .line 309
    .line 310
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 311
    .line 312
    .line 313
    return-void

    .line 314
    :cond_a
    move/from16 p1, v5

    .line 315
    .line 316
    add-long v26, v26, v16

    .line 317
    .line 318
    move v2, v8

    .line 319
    goto/16 :goto_4

    .line 320
    .line 321
    :cond_b
    invoke-static/range {v30 .. v31}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 322
    .line 323
    .line 324
    move-result-object v0

    .line 325
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 326
    .line 327
    .line 328
    move-result-object v0

    .line 329
    invoke-static {v6, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 330
    .line 331
    .line 332
    move-result-object v0

    .line 333
    invoke-virtual {v9, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 334
    .line 335
    .line 336
    move-result-object v0

    .line 337
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 338
    .line 339
    .line 340
    return-void

    .line 341
    :cond_c
    invoke-static/range {v28 .. v29}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 342
    .line 343
    .line 344
    move-result-object v0

    .line 345
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 346
    .line 347
    .line 348
    move-result-object v0

    .line 349
    invoke-static {v6, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 350
    .line 351
    .line 352
    move-result-object v0

    .line 353
    invoke-virtual {v9, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 354
    .line 355
    .line 356
    move-result-object v0

    .line 357
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 358
    .line 359
    .line 360
    return-void

    .line 361
    :cond_d
    move/from16 p1, v5

    .line 362
    .line 363
    move/from16 v19, v2

    .line 364
    .line 365
    goto/16 :goto_18

    .line 366
    .line 367
    :pswitch_2
    move v8, v2

    .line 368
    move/from16 p1, v5

    .line 369
    .line 370
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->v()J

    .line 371
    .line 372
    .line 373
    move-result-wide v2

    .line 374
    invoke-static {v4}, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->d(I)[I

    .line 375
    .line 376
    .line 377
    move-result-object v5

    .line 378
    iput-object v5, v7, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->d:[I

    .line 379
    .line 380
    new-instance v5, Ljava/util/HashMap;

    .line 381
    .line 382
    invoke-direct {v5, v4}, Ljava/util/HashMap;-><init>(I)V

    .line 383
    .line 384
    .line 385
    iput-object v5, v7, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->f:Ljava/util/HashMap;

    .line 386
    .line 387
    if-nez v4, :cond_e

    .line 388
    .line 389
    invoke-static {v13, v12}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 390
    .line 391
    .line 392
    goto/16 :goto_5

    .line 393
    .line 394
    :cond_e
    move-wide/from16 v10, v18

    .line 395
    .line 396
    const/4 v5, 0x0

    .line 397
    :goto_7
    cmp-long v12, v10, v2

    .line 398
    .line 399
    if-gez v12, :cond_17

    .line 400
    .line 401
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->v()J

    .line 402
    .line 403
    .line 404
    move-result-wide v14

    .line 405
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->v()J

    .line 406
    .line 407
    .line 408
    move-result-wide v26

    .line 409
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->v()J

    .line 410
    .line 411
    .line 412
    move-result-wide v28

    .line 413
    cmp-long v12, v14, v18

    .line 414
    .line 415
    if-ltz v12, :cond_16

    .line 416
    .line 417
    cmp-long v12, v14, v20

    .line 418
    .line 419
    if-gtz v12, :cond_16

    .line 420
    .line 421
    cmp-long v12, v14, v22

    .line 422
    .line 423
    if-ltz v12, :cond_f

    .line 424
    .line 425
    cmp-long v12, v14, v24

    .line 426
    .line 427
    if-lez v12, :cond_16

    .line 428
    .line 429
    :cond_f
    cmp-long v12, v26, v18

    .line 430
    .line 431
    if-lez v12, :cond_10

    .line 432
    .line 433
    cmp-long v12, v26, v14

    .line 434
    .line 435
    if-ltz v12, :cond_15

    .line 436
    .line 437
    :cond_10
    cmp-long v12, v26, v20

    .line 438
    .line 439
    if-gtz v12, :cond_15

    .line 440
    .line 441
    cmp-long v12, v26, v22

    .line 442
    .line 443
    if-ltz v12, :cond_11

    .line 444
    .line 445
    cmp-long v12, v26, v24

    .line 446
    .line 447
    if-lez v12, :cond_15

    .line 448
    .line 449
    :cond_11
    move-wide/from16 v30, v18

    .line 450
    .line 451
    :goto_8
    sub-long v32, v26, v14

    .line 452
    .line 453
    cmp-long v12, v30, v32

    .line 454
    .line 455
    move-wide/from16 v32, v2

    .line 456
    .line 457
    if-gtz v12, :cond_14

    .line 458
    .line 459
    add-long v2, v28, v30

    .line 460
    .line 461
    move-wide/from16 v34, v10

    .line 462
    .line 463
    int-to-long v10, v4

    .line 464
    cmp-long v10, v2, v10

    .line 465
    .line 466
    if-ltz v10, :cond_12

    .line 467
    .line 468
    const-string v2, "Format 12 cmap contains an invalid glyph index"

    .line 469
    .line 470
    invoke-static {v13, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 471
    .line 472
    .line 473
    goto :goto_9

    .line 474
    :cond_12
    add-long v10, v14, v30

    .line 475
    .line 476
    cmp-long v12, v10, v20

    .line 477
    .line 478
    if-lez v12, :cond_13

    .line 479
    .line 480
    const-string v12, "Format 12 cmap contains character beyond UCS-4"

    .line 481
    .line 482
    invoke-static {v13, v12}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 483
    .line 484
    .line 485
    :cond_13
    long-to-int v2, v2

    .line 486
    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    .line 487
    .line 488
    .line 489
    move-result v5

    .line 490
    iget-object v3, v7, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->f:Ljava/util/HashMap;

    .line 491
    .line 492
    long-to-int v10, v10

    .line 493
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 494
    .line 495
    .line 496
    move-result-object v10

    .line 497
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 498
    .line 499
    .line 500
    move-result-object v2

    .line 501
    invoke-virtual {v3, v10, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 502
    .line 503
    .line 504
    add-long v30, v30, v16

    .line 505
    .line 506
    move-wide/from16 v2, v32

    .line 507
    .line 508
    move-wide/from16 v10, v34

    .line 509
    .line 510
    goto :goto_8

    .line 511
    :cond_14
    move-wide/from16 v34, v10

    .line 512
    .line 513
    :goto_9
    add-long v10, v34, v16

    .line 514
    .line 515
    move-wide/from16 v2, v32

    .line 516
    .line 517
    goto :goto_7

    .line 518
    :cond_15
    invoke-static/range {v26 .. v27}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 519
    .line 520
    .line 521
    move-result-object v0

    .line 522
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 523
    .line 524
    .line 525
    move-result-object v0

    .line 526
    invoke-static {v6, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 527
    .line 528
    .line 529
    move-result-object v0

    .line 530
    invoke-virtual {v9, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 531
    .line 532
    .line 533
    move-result-object v0

    .line 534
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 535
    .line 536
    .line 537
    return-void

    .line 538
    :cond_16
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 539
    .line 540
    .line 541
    move-result-object v0

    .line 542
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 543
    .line 544
    .line 545
    move-result-object v0

    .line 546
    invoke-static {v6, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 547
    .line 548
    .line 549
    move-result-object v0

    .line 550
    invoke-virtual {v9, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 551
    .line 552
    .line 553
    move-result-object v0

    .line 554
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 555
    .line 556
    .line 557
    return-void

    .line 558
    :cond_17
    invoke-virtual {v7, v5}, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->c(I)V

    .line 559
    .line 560
    .line 561
    goto/16 :goto_5

    .line 562
    .line 563
    :cond_18
    move v8, v2

    .line 564
    move/from16 p1, v5

    .line 565
    .line 566
    const-wide/32 v32, 0x7fffffff

    .line 567
    .line 568
    .line 569
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->v()J

    .line 570
    .line 571
    .line 572
    move-result-wide v2

    .line 573
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->v()J

    .line 574
    .line 575
    .line 576
    move-result-wide v5

    .line 577
    cmp-long v7, v5, v32

    .line 578
    .line 579
    if-gtz v7, :cond_1a

    .line 580
    .line 581
    cmp-long v7, v2, v18

    .line 582
    .line 583
    if-ltz v7, :cond_19

    .line 584
    .line 585
    cmp-long v7, v2, v20

    .line 586
    .line 587
    if-gtz v7, :cond_19

    .line 588
    .line 589
    add-long v9, v2, v5

    .line 590
    .line 591
    cmp-long v7, v9, v20

    .line 592
    .line 593
    if-gtz v7, :cond_19

    .line 594
    .line 595
    cmp-long v7, v9, v22

    .line 596
    .line 597
    if-ltz v7, :cond_3

    .line 598
    .line 599
    cmp-long v7, v9, v24

    .line 600
    .line 601
    if-lez v7, :cond_19

    .line 602
    .line 603
    :goto_a
    goto/16 :goto_5

    .line 604
    .line 605
    :cond_19
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 606
    .line 607
    .line 608
    move-result-object v0

    .line 609
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 610
    .line 611
    .line 612
    move-result-object v1

    .line 613
    filled-new-array {v0, v1}, [Ljava/lang/Object;

    .line 614
    .line 615
    .line 616
    move-result-object v0

    .line 617
    const-string v1, "startCode: 0x%X, numChars: %d"

    .line 618
    .line 619
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 620
    .line 621
    .line 622
    move-result-object v0

    .line 623
    const-string v1, "Invalid character codes, "

    .line 624
    .line 625
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 626
    .line 627
    .line 628
    move-result-object v0

    .line 629
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 630
    .line 631
    .line 632
    return-void

    .line 633
    :cond_1a
    const-string v0, "Invalid number of Characters"

    .line 634
    .line 635
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 636
    .line 637
    .line 638
    return-void

    .line 639
    :cond_1b
    move v8, v2

    .line 640
    move/from16 p1, v5

    .line 641
    .line 642
    const-wide/32 v32, 0x7fffffff

    .line 643
    .line 644
    .line 645
    const/16 v2, 0x2000

    .line 646
    .line 647
    invoke-virtual {v1, v2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->u(I)[I

    .line 648
    .line 649
    .line 650
    move-result-object v2

    .line 651
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->v()J

    .line 652
    .line 653
    .line 654
    move-result-wide v14

    .line 655
    const-wide/32 v20, 0x10000

    .line 656
    .line 657
    .line 658
    cmp-long v3, v14, v20

    .line 659
    .line 660
    if-gtz v3, :cond_24

    .line 661
    .line 662
    invoke-static {v4}, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->d(I)[I

    .line 663
    .line 664
    .line 665
    move-result-object v3

    .line 666
    iput-object v3, v7, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->d:[I

    .line 667
    .line 668
    new-instance v3, Ljava/util/HashMap;

    .line 669
    .line 670
    invoke-direct {v3, v4}, Ljava/util/HashMap;-><init>(I)V

    .line 671
    .line 672
    .line 673
    iput-object v3, v7, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->f:Ljava/util/HashMap;

    .line 674
    .line 675
    if-nez v4, :cond_1c

    .line 676
    .line 677
    invoke-static {v13, v12}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 678
    .line 679
    .line 680
    goto/16 :goto_5

    .line 681
    .line 682
    :cond_1c
    move-wide/from16 v11, v18

    .line 683
    .line 684
    :goto_b
    cmp-long v3, v11, v14

    .line 685
    .line 686
    if-gez v3, :cond_3

    .line 687
    .line 688
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->v()J

    .line 689
    .line 690
    .line 691
    move-result-wide v20

    .line 692
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->v()J

    .line 693
    .line 694
    .line 695
    move-result-wide v22

    .line 696
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->v()J

    .line 697
    .line 698
    .line 699
    move-result-wide v24

    .line 700
    cmp-long v3, v20, v22

    .line 701
    .line 702
    if-gtz v3, :cond_23

    .line 703
    .line 704
    cmp-long v3, v18, v20

    .line 705
    .line 706
    if-gtz v3, :cond_23

    .line 707
    .line 708
    move v3, v10

    .line 709
    move-wide/from16 v26, v11

    .line 710
    .line 711
    move-wide/from16 v10, v20

    .line 712
    .line 713
    :goto_c
    cmp-long v5, v10, v22

    .line 714
    .line 715
    if-gtz v5, :cond_22

    .line 716
    .line 717
    cmp-long v5, v10, v32

    .line 718
    .line 719
    const-string v9, "[Sub Format 8] Invalid character code "

    .line 720
    .line 721
    if-gtz v5, :cond_21

    .line 722
    .line 723
    long-to-int v5, v10

    .line 724
    div-int/lit8 v12, v5, 0x8

    .line 725
    .line 726
    array-length v13, v2

    .line 727
    if-ge v12, v13, :cond_20

    .line 728
    .line 729
    aget v12, v2, v12

    .line 730
    .line 731
    rem-int/lit8 v13, v5, 0x8

    .line 732
    .line 733
    shl-int v13, v6, v13

    .line 734
    .line 735
    and-int/2addr v12, v13

    .line 736
    if-nez v12, :cond_1d

    .line 737
    .line 738
    goto :goto_d

    .line 739
    :cond_1d
    const-wide/32 v12, 0xd7c0

    .line 740
    .line 741
    .line 742
    shr-long v28, v10, v3

    .line 743
    .line 744
    add-long v28, v28, v12

    .line 745
    .line 746
    const-wide/16 v12, 0x3ff

    .line 747
    .line 748
    and-long/2addr v12, v10

    .line 749
    const-wide/32 v30, 0xdc00

    .line 750
    .line 751
    .line 752
    add-long v12, v12, v30

    .line 753
    .line 754
    shl-long v28, v28, v3

    .line 755
    .line 756
    add-long v28, v28, v12

    .line 757
    .line 758
    const-wide/32 v12, -0x35fdc00

    .line 759
    .line 760
    .line 761
    add-long v12, v28, v12

    .line 762
    .line 763
    cmp-long v5, v12, v32

    .line 764
    .line 765
    if-gtz v5, :cond_1f

    .line 766
    .line 767
    long-to-int v5, v12

    .line 768
    :goto_d
    sub-long v12, v10, v20

    .line 769
    .line 770
    add-long v12, v12, v24

    .line 771
    .line 772
    move/from16 v28, v6

    .line 773
    .line 774
    move-object/from16 v29, v7

    .line 775
    .line 776
    int-to-long v6, v4

    .line 777
    cmp-long v6, v12, v6

    .line 778
    .line 779
    if-gtz v6, :cond_1e

    .line 780
    .line 781
    cmp-long v6, v12, v32

    .line 782
    .line 783
    if-gtz v6, :cond_1e

    .line 784
    .line 785
    move-object/from16 v6, v29

    .line 786
    .line 787
    iget-object v7, v6, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->d:[I

    .line 788
    .line 789
    long-to-int v9, v12

    .line 790
    aput v5, v7, v9

    .line 791
    .line 792
    iget-object v7, v6, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->f:Ljava/util/HashMap;

    .line 793
    .line 794
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 795
    .line 796
    .line 797
    move-result-object v5

    .line 798
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 799
    .line 800
    .line 801
    move-result-object v9

    .line 802
    invoke-virtual {v7, v5, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 803
    .line 804
    .line 805
    add-long v10, v10, v16

    .line 806
    .line 807
    move-object v7, v6

    .line 808
    move/from16 v6, v28

    .line 809
    .line 810
    goto :goto_c

    .line 811
    :cond_1e
    const-string v0, "CMap contains an invalid glyph index"

    .line 812
    .line 813
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 814
    .line 815
    .line 816
    return-void

    .line 817
    :cond_1f
    invoke-static {v12, v13, v9}, Lw9;->g(JLjava/lang/String;)V

    .line 818
    .line 819
    .line 820
    return-void

    .line 821
    :cond_20
    invoke-static {v10, v11, v9}, Lw9;->g(JLjava/lang/String;)V

    .line 822
    .line 823
    .line 824
    return-void

    .line 825
    :cond_21
    invoke-static {v10, v11, v9}, Lw9;->g(JLjava/lang/String;)V

    .line 826
    .line 827
    .line 828
    return-void

    .line 829
    :cond_22
    move/from16 v28, v6

    .line 830
    .line 831
    move-object v6, v7

    .line 832
    add-long v11, v26, v16

    .line 833
    .line 834
    move v10, v3

    .line 835
    move/from16 v6, v28

    .line 836
    .line 837
    goto/16 :goto_b

    .line 838
    .line 839
    :cond_23
    const-string v0, "Range invalid"

    .line 840
    .line 841
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 842
    .line 843
    .line 844
    return-void

    .line 845
    :cond_24
    const-string v0, "CMap ( Subtype8 ) is invalid"

    .line 846
    .line 847
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 848
    .line 849
    .line 850
    return-void

    .line 851
    :cond_25
    move v8, v2

    .line 852
    move/from16 p1, v5

    .line 853
    .line 854
    move-object v6, v7

    .line 855
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 856
    .line 857
    .line 858
    move-result v2

    .line 859
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 860
    .line 861
    .line 862
    move-result v3

    .line 863
    if-nez v3, :cond_26

    .line 864
    .line 865
    goto/16 :goto_a

    .line 866
    .line 867
    :cond_26
    new-instance v5, Ljava/util/HashMap;

    .line 868
    .line 869
    invoke-direct {v5, v4}, Ljava/util/HashMap;-><init>(I)V

    .line 870
    .line 871
    .line 872
    iput-object v5, v6, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->f:Ljava/util/HashMap;

    .line 873
    .line 874
    invoke-virtual {v1, v3}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->x(I)[I

    .line 875
    .line 876
    .line 877
    move-result-object v5

    .line 878
    const/4 v7, 0x0

    .line 879
    const/4 v9, 0x0

    .line 880
    :goto_e
    if-ge v7, v3, :cond_27

    .line 881
    .line 882
    aget v10, v5, v7

    .line 883
    .line 884
    invoke-static {v9, v10}, Ljava/lang/Math;->max(II)I

    .line 885
    .line 886
    .line 887
    move-result v9

    .line 888
    iget-object v10, v6, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->f:Ljava/util/HashMap;

    .line 889
    .line 890
    add-int v11, v2, v7

    .line 891
    .line 892
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 893
    .line 894
    .line 895
    move-result-object v11

    .line 896
    aget v12, v5, v7

    .line 897
    .line 898
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 899
    .line 900
    .line 901
    move-result-object v12

    .line 902
    invoke-virtual {v10, v11, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 903
    .line 904
    .line 905
    add-int/lit8 v7, v7, 0x1

    .line 906
    .line 907
    goto :goto_e

    .line 908
    :cond_27
    invoke-virtual {v6, v9}, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->c(I)V

    .line 909
    .line 910
    .line 911
    goto/16 :goto_5

    .line 912
    .line 913
    :cond_28
    move v8, v2

    .line 914
    move/from16 p1, v5

    .line 915
    .line 916
    move-object v6, v7

    .line 917
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 918
    .line 919
    .line 920
    move-result v2

    .line 921
    div-int/2addr v2, v11

    .line 922
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 923
    .line 924
    .line 925
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 926
    .line 927
    .line 928
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 929
    .line 930
    .line 931
    invoke-virtual {v1, v2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->x(I)[I

    .line 932
    .line 933
    .line 934
    move-result-object v3

    .line 935
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 936
    .line 937
    .line 938
    invoke-virtual {v1, v2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->x(I)[I

    .line 939
    .line 940
    .line 941
    move-result-object v5

    .line 942
    invoke-virtual {v1, v2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->x(I)[I

    .line 943
    .line 944
    .line 945
    move-result-object v7

    .line 946
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->b()J

    .line 947
    .line 948
    .line 949
    move-result-wide v9

    .line 950
    invoke-virtual {v1, v2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->x(I)[I

    .line 951
    .line 952
    .line 953
    move-result-object v11

    .line 954
    new-instance v12, Ljava/util/HashMap;

    .line 955
    .line 956
    invoke-direct {v12, v4}, Ljava/util/HashMap;-><init>(I)V

    .line 957
    .line 958
    .line 959
    iput-object v12, v6, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->f:Ljava/util/HashMap;

    .line 960
    .line 961
    const/4 v12, 0x0

    .line 962
    const/4 v14, 0x0

    .line 963
    :goto_f
    if-ge v12, v2, :cond_2c

    .line 964
    .line 965
    aget v15, v5, v12

    .line 966
    .line 967
    move/from16 v16, v2

    .line 968
    .line 969
    aget v2, v3, v12

    .line 970
    .line 971
    aget v17, v7, v12

    .line 972
    .line 973
    move-object/from16 v18, v3

    .line 974
    .line 975
    aget v3, v11, v12

    .line 976
    .line 977
    move-object/from16 v20, v7

    .line 978
    .line 979
    move/from16 v19, v8

    .line 980
    .line 981
    int-to-long v7, v12

    .line 982
    const-wide/16 v21, 0x2

    .line 983
    .line 984
    mul-long v7, v7, v21

    .line 985
    .line 986
    add-long/2addr v7, v9

    .line 987
    move-wide/from16 v23, v7

    .line 988
    .line 989
    int-to-long v7, v3

    .line 990
    add-long v7, v23, v7

    .line 991
    .line 992
    move/from16 v23, v3

    .line 993
    .line 994
    const v3, 0xffff

    .line 995
    .line 996
    .line 997
    if-eq v15, v3, :cond_2b

    .line 998
    .line 999
    if-eq v2, v3, :cond_2b

    .line 1000
    .line 1001
    move/from16 v24, v3

    .line 1002
    .line 1003
    move v3, v15

    .line 1004
    :goto_10
    if-gt v3, v2, :cond_2b

    .line 1005
    .line 1006
    if-nez v23, :cond_29

    .line 1007
    .line 1008
    add-int v25, v3, v17

    .line 1009
    .line 1010
    move/from16 v26, v2

    .line 1011
    .line 1012
    and-int v2, v25, v24

    .line 1013
    .line 1014
    invoke-static {v2, v14}, Ljava/lang/Math;->max(II)I

    .line 1015
    .line 1016
    .line 1017
    move-result v14

    .line 1018
    move/from16 v25, v2

    .line 1019
    .line 1020
    iget-object v2, v6, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->f:Ljava/util/HashMap;

    .line 1021
    .line 1022
    move/from16 v27, v3

    .line 1023
    .line 1024
    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1025
    .line 1026
    .line 1027
    move-result-object v3

    .line 1028
    move-object/from16 v28, v5

    .line 1029
    .line 1030
    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1031
    .line 1032
    .line 1033
    move-result-object v5

    .line 1034
    invoke-virtual {v2, v3, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1035
    .line 1036
    .line 1037
    goto :goto_11

    .line 1038
    :cond_29
    move/from16 v26, v2

    .line 1039
    .line 1040
    move/from16 v27, v3

    .line 1041
    .line 1042
    move-object/from16 v28, v5

    .line 1043
    .line 1044
    sub-int v3, v27, v15

    .line 1045
    .line 1046
    int-to-long v2, v3

    .line 1047
    mul-long v2, v2, v21

    .line 1048
    .line 1049
    add-long/2addr v2, v7

    .line 1050
    invoke-virtual {v1, v2, v3}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->seek(J)V

    .line 1051
    .line 1052
    .line 1053
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 1054
    .line 1055
    .line 1056
    move-result v2

    .line 1057
    if-eqz v2, :cond_2a

    .line 1058
    .line 1059
    add-int v2, v2, v17

    .line 1060
    .line 1061
    and-int v2, v2, v24

    .line 1062
    .line 1063
    invoke-static {v2, v14}, Ljava/lang/Math;->max(II)I

    .line 1064
    .line 1065
    .line 1066
    move-result v3

    .line 1067
    iget-object v5, v6, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->f:Ljava/util/HashMap;

    .line 1068
    .line 1069
    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1070
    .line 1071
    .line 1072
    move-result-object v14

    .line 1073
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1074
    .line 1075
    .line 1076
    move-result-object v2

    .line 1077
    invoke-virtual {v5, v14, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1078
    .line 1079
    .line 1080
    move v14, v3

    .line 1081
    :cond_2a
    :goto_11
    add-int/lit8 v3, v27, 0x1

    .line 1082
    .line 1083
    move/from16 v2, v26

    .line 1084
    .line 1085
    move-object/from16 v5, v28

    .line 1086
    .line 1087
    goto :goto_10

    .line 1088
    :cond_2b
    move-object/from16 v28, v5

    .line 1089
    .line 1090
    add-int/lit8 v12, v12, 0x1

    .line 1091
    .line 1092
    move/from16 v2, v16

    .line 1093
    .line 1094
    move-object/from16 v3, v18

    .line 1095
    .line 1096
    move/from16 v8, v19

    .line 1097
    .line 1098
    move-object/from16 v7, v20

    .line 1099
    .line 1100
    move-object/from16 v5, v28

    .line 1101
    .line 1102
    goto/16 :goto_f

    .line 1103
    .line 1104
    :cond_2c
    move/from16 v19, v8

    .line 1105
    .line 1106
    iget-object v2, v6, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->f:Ljava/util/HashMap;

    .line 1107
    .line 1108
    invoke-virtual {v2}, Ljava/util/HashMap;->isEmpty()Z

    .line 1109
    .line 1110
    .line 1111
    move-result v2

    .line 1112
    if-eqz v2, :cond_2d

    .line 1113
    .line 1114
    const-string v2, "cmap format 4 subtable is empty"

    .line 1115
    .line 1116
    invoke-static {v13, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1117
    .line 1118
    .line 1119
    goto/16 :goto_18

    .line 1120
    .line 1121
    :cond_2d
    invoke-virtual {v6, v14}, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->c(I)V

    .line 1122
    .line 1123
    .line 1124
    goto/16 :goto_18

    .line 1125
    .line 1126
    :cond_2e
    move/from16 v19, v2

    .line 1127
    .line 1128
    move/from16 p1, v5

    .line 1129
    .line 1130
    move/from16 v28, v6

    .line 1131
    .line 1132
    move-object v6, v7

    .line 1133
    new-array v2, v10, [I

    .line 1134
    .line 1135
    const/4 v3, 0x0

    .line 1136
    const/4 v5, 0x0

    .line 1137
    :goto_12
    if-ge v3, v10, :cond_2f

    .line 1138
    .line 1139
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 1140
    .line 1141
    .line 1142
    move-result v7

    .line 1143
    aput v7, v2, v3

    .line 1144
    .line 1145
    div-int/2addr v7, v9

    .line 1146
    invoke-static {v5, v7}, Ljava/lang/Math;->max(II)I

    .line 1147
    .line 1148
    .line 1149
    move-result v5

    .line 1150
    add-int/lit8 v3, v3, 0x1

    .line 1151
    .line 1152
    goto :goto_12

    .line 1153
    :cond_2f
    add-int/lit8 v2, v5, 0x1

    .line 1154
    .line 1155
    new-array v3, v2, [Lcom/tom_roush/fontbox/ttf/CmapSubtable$SubHeader;

    .line 1156
    .line 1157
    const/4 v7, 0x0

    .line 1158
    :goto_13
    if-gt v7, v5, :cond_30

    .line 1159
    .line 1160
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 1161
    .line 1162
    .line 1163
    move-result v8

    .line 1164
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 1165
    .line 1166
    .line 1167
    move-result v10

    .line 1168
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->p()S

    .line 1169
    .line 1170
    .line 1171
    move-result v14

    .line 1172
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 1173
    .line 1174
    .line 1175
    move-result v15

    .line 1176
    sub-int v16, v2, v7

    .line 1177
    .line 1178
    add-int/lit8 v16, v16, -0x1

    .line 1179
    .line 1180
    mul-int/lit8 v16, v16, 0x8

    .line 1181
    .line 1182
    sub-int v15, v15, v16

    .line 1183
    .line 1184
    sub-int/2addr v15, v11

    .line 1185
    new-instance v9, Lcom/tom_roush/fontbox/ttf/CmapSubtable$SubHeader;

    .line 1186
    .line 1187
    invoke-direct {v9, v8, v10, v14, v15}, Lcom/tom_roush/fontbox/ttf/CmapSubtable$SubHeader;-><init>(IISI)V

    .line 1188
    .line 1189
    .line 1190
    aput-object v9, v3, v7

    .line 1191
    .line 1192
    add-int/lit8 v7, v7, 0x1

    .line 1193
    .line 1194
    const/16 v9, 0x8

    .line 1195
    .line 1196
    goto :goto_13

    .line 1197
    :cond_30
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->b()J

    .line 1198
    .line 1199
    .line 1200
    move-result-wide v7

    .line 1201
    invoke-static {v4}, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->d(I)[I

    .line 1202
    .line 1203
    .line 1204
    move-result-object v2

    .line 1205
    iput-object v2, v6, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->d:[I

    .line 1206
    .line 1207
    new-instance v2, Ljava/util/HashMap;

    .line 1208
    .line 1209
    invoke-direct {v2, v4}, Ljava/util/HashMap;-><init>(I)V

    .line 1210
    .line 1211
    .line 1212
    iput-object v2, v6, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->f:Ljava/util/HashMap;

    .line 1213
    .line 1214
    if-nez v4, :cond_31

    .line 1215
    .line 1216
    invoke-static {v13, v12}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1217
    .line 1218
    .line 1219
    goto/16 :goto_18

    .line 1220
    .line 1221
    :cond_31
    const/4 v2, 0x0

    .line 1222
    :goto_14
    if-gt v2, v5, :cond_36

    .line 1223
    .line 1224
    aget-object v9, v3, v2

    .line 1225
    .line 1226
    iget v10, v9, Lcom/tom_roush/fontbox/ttf/CmapSubtable$SubHeader;->a:I

    .line 1227
    .line 1228
    iget v11, v9, Lcom/tom_roush/fontbox/ttf/CmapSubtable$SubHeader;->d:I

    .line 1229
    .line 1230
    iget-short v12, v9, Lcom/tom_roush/fontbox/ttf/CmapSubtable$SubHeader;->c:S

    .line 1231
    .line 1232
    iget v9, v9, Lcom/tom_roush/fontbox/ttf/CmapSubtable$SubHeader;->b:I

    .line 1233
    .line 1234
    int-to-long v14, v11

    .line 1235
    add-long/2addr v14, v7

    .line 1236
    invoke-virtual {v1, v14, v15}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->seek(J)V

    .line 1237
    .line 1238
    .line 1239
    const/4 v11, 0x0

    .line 1240
    :goto_15
    if-ge v11, v9, :cond_34

    .line 1241
    .line 1242
    shl-int/lit8 v14, v2, 0x8

    .line 1243
    .line 1244
    add-int v15, v10, v11

    .line 1245
    .line 1246
    add-int/2addr v15, v14

    .line 1247
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 1248
    .line 1249
    .line 1250
    move-result v14

    .line 1251
    if-lez v14, :cond_32

    .line 1252
    .line 1253
    add-int/2addr v14, v12

    .line 1254
    const/high16 v16, 0x10000

    .line 1255
    .line 1256
    rem-int v14, v14, v16

    .line 1257
    .line 1258
    if-gez v14, :cond_32

    .line 1259
    .line 1260
    add-int v14, v14, v16

    .line 1261
    .line 1262
    :cond_32
    if-lt v14, v4, :cond_33

    .line 1263
    .line 1264
    move/from16 v16, v2

    .line 1265
    .line 1266
    const-string v2, " for charcode "

    .line 1267
    .line 1268
    move-object/from16 v17, v3

    .line 1269
    .line 1270
    const-string v3, " ignored, numGlyphs is "

    .line 1271
    .line 1272
    move/from16 v18, v5

    .line 1273
    .line 1274
    const-string v5, "glyphId "

    .line 1275
    .line 1276
    invoke-static {v14, v5, v2, v3, v15}, Lyh;->o(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/StringBuilder;

    .line 1277
    .line 1278
    .line 1279
    move-result-object v2

    .line 1280
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1281
    .line 1282
    .line 1283
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1284
    .line 1285
    .line 1286
    move-result-object v2

    .line 1287
    invoke-static {v13, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1288
    .line 1289
    .line 1290
    goto :goto_16

    .line 1291
    :cond_33
    move/from16 v16, v2

    .line 1292
    .line 1293
    move-object/from16 v17, v3

    .line 1294
    .line 1295
    move/from16 v18, v5

    .line 1296
    .line 1297
    iget-object v2, v6, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->d:[I

    .line 1298
    .line 1299
    aput v15, v2, v14

    .line 1300
    .line 1301
    iget-object v2, v6, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->f:Ljava/util/HashMap;

    .line 1302
    .line 1303
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1304
    .line 1305
    .line 1306
    move-result-object v3

    .line 1307
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1308
    .line 1309
    .line 1310
    move-result-object v5

    .line 1311
    invoke-virtual {v2, v3, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1312
    .line 1313
    .line 1314
    :goto_16
    add-int/lit8 v11, v11, 0x1

    .line 1315
    .line 1316
    move/from16 v2, v16

    .line 1317
    .line 1318
    move-object/from16 v3, v17

    .line 1319
    .line 1320
    move/from16 v5, v18

    .line 1321
    .line 1322
    goto :goto_15

    .line 1323
    :cond_34
    move/from16 v16, v2

    .line 1324
    .line 1325
    move-object/from16 v17, v3

    .line 1326
    .line 1327
    move/from16 v18, v5

    .line 1328
    .line 1329
    add-int/lit8 v2, v16, 0x1

    .line 1330
    .line 1331
    goto :goto_14

    .line 1332
    :cond_35
    move/from16 v19, v2

    .line 1333
    .line 1334
    move/from16 p1, v5

    .line 1335
    .line 1336
    move-object v6, v7

    .line 1337
    invoke-virtual {v1, v10}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->g(I)[B

    .line 1338
    .line 1339
    .line 1340
    move-result-object v2

    .line 1341
    invoke-static {v10}, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->d(I)[I

    .line 1342
    .line 1343
    .line 1344
    move-result-object v3

    .line 1345
    iput-object v3, v6, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->d:[I

    .line 1346
    .line 1347
    new-instance v3, Ljava/util/HashMap;

    .line 1348
    .line 1349
    array-length v5, v2

    .line 1350
    invoke-direct {v3, v5}, Ljava/util/HashMap;-><init>(I)V

    .line 1351
    .line 1352
    .line 1353
    iput-object v3, v6, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->f:Ljava/util/HashMap;

    .line 1354
    .line 1355
    const/4 v3, 0x0

    .line 1356
    :goto_17
    array-length v5, v2

    .line 1357
    if-ge v3, v5, :cond_36

    .line 1358
    .line 1359
    aget-byte v5, v2, v3

    .line 1360
    .line 1361
    and-int/lit16 v5, v5, 0xff

    .line 1362
    .line 1363
    iget-object v7, v6, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->d:[I

    .line 1364
    .line 1365
    aput v3, v7, v5

    .line 1366
    .line 1367
    iget-object v7, v6, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->f:Ljava/util/HashMap;

    .line 1368
    .line 1369
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1370
    .line 1371
    .line 1372
    move-result-object v8

    .line 1373
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1374
    .line 1375
    .line 1376
    move-result-object v5

    .line 1377
    invoke-virtual {v7, v8, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1378
    .line 1379
    .line 1380
    add-int/lit8 v3, v3, 0x1

    .line 1381
    .line 1382
    goto :goto_17

    .line 1383
    :cond_36
    :goto_18
    add-int/lit8 v5, p1, 0x1

    .line 1384
    .line 1385
    move/from16 v2, v19

    .line 1386
    .line 1387
    goto/16 :goto_1

    .line 1388
    .line 1389
    :cond_37
    move v2, v6

    .line 1390
    iput-boolean v2, v0, Lcom/tom_roush/fontbox/ttf/TTFTable;->d:Z

    .line 1391
    .line 1392
    return-void

    .line 1393
    :pswitch_data_0
    .packed-switch 0xc
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final b(II)Lcom/tom_roush/fontbox/ttf/CmapSubtable;
    .locals 4

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/CmapTable;->f:[Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 2
    .line 3
    array-length v0, p0

    .line 4
    const/4 v1, 0x0

    .line 5
    :goto_0
    if-ge v1, v0, :cond_1

    .line 6
    .line 7
    aget-object v2, p0, v1

    .line 8
    .line 9
    iget v3, v2, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->a:I

    .line 10
    .line 11
    if-ne v3, p1, :cond_0

    .line 12
    .line 13
    iget v3, v2, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->b:I

    .line 14
    .line 15
    if-ne v3, p2, :cond_0

    .line 16
    .line 17
    return-object v2

    .line 18
    :cond_0
    add-int/lit8 v1, v1, 0x1

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_1
    const/4 p0, 0x0

    .line 22
    return-object p0
.end method
