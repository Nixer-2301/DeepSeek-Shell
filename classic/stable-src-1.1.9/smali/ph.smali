.class public abstract Lph;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final a:Ljava/lang/ThreadLocal;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/ThreadLocal;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lph;->a:Ljava/lang/ThreadLocal;

    .line 7
    .line 8
    return-void
.end method

.method public static a(Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Landroid/content/res/Resources$Theme;)Landroid/content/res/ColorStateList;
    .locals 36

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    invoke-static/range {p1 .. p1}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    .line 6
    .line 7
    .line 8
    move-result-object v2

    .line 9
    :goto_0
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 10
    .line 11
    .line 12
    move-result v3

    .line 13
    const/4 v4, 0x1

    .line 14
    const/4 v5, 0x2

    .line 15
    if-eq v3, v5, :cond_0

    .line 16
    .line 17
    if-eq v3, v4, :cond_0

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    if-ne v3, v5, :cond_27

    .line 21
    .line 22
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v3

    .line 26
    const-string v6, "selector"

    .line 27
    .line 28
    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    move-result v6

    .line 32
    if-eqz v6, :cond_26

    .line 33
    .line 34
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    .line 35
    .line 36
    .line 37
    move-result v3

    .line 38
    add-int/2addr v3, v4

    .line 39
    const/16 v6, 0x14

    .line 40
    .line 41
    new-array v7, v6, [[I

    .line 42
    .line 43
    new-array v6, v6, [I

    .line 44
    .line 45
    const/4 v8, 0x0

    .line 46
    move v9, v8

    .line 47
    :goto_1
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 48
    .line 49
    .line 50
    move-result v10

    .line 51
    if-eq v10, v4, :cond_25

    .line 52
    .line 53
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    .line 54
    .line 55
    .line 56
    move-result v11

    .line 57
    if-ge v11, v3, :cond_1

    .line 58
    .line 59
    const/4 v12, 0x3

    .line 60
    if-eq v10, v12, :cond_25

    .line 61
    .line 62
    :cond_1
    if-ne v10, v5, :cond_2

    .line 63
    .line 64
    if-gt v11, v3, :cond_2

    .line 65
    .line 66
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object v10

    .line 70
    const-string v11, "item"

    .line 71
    .line 72
    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 73
    .line 74
    .line 75
    move-result v10

    .line 76
    if-nez v10, :cond_3

    .line 77
    .line 78
    :cond_2
    move-object/from16 v33, v2

    .line 79
    .line 80
    move/from16 v35, v3

    .line 81
    .line 82
    move/from16 v16, v4

    .line 83
    .line 84
    move/from16 v17, v5

    .line 85
    .line 86
    goto/16 :goto_1a

    .line 87
    .line 88
    :cond_3
    sget-object v10, Lhn0;->ColorStateListItem:[I

    .line 89
    .line 90
    if-nez v1, :cond_4

    .line 91
    .line 92
    invoke-virtual {v0, v2, v10}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    .line 93
    .line 94
    .line 95
    move-result-object v10

    .line 96
    goto :goto_2

    .line 97
    :cond_4
    invoke-virtual {v1, v2, v10, v8, v8}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    .line 98
    .line 99
    .line 100
    move-result-object v10

    .line 101
    :goto_2
    sget v11, Lhn0;->ColorStateListItem_android_color:I

    .line 102
    .line 103
    const/4 v12, -0x1

    .line 104
    invoke-virtual {v10, v11, v12}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 105
    .line 106
    .line 107
    move-result v11

    .line 108
    const v13, -0xff01

    .line 109
    .line 110
    .line 111
    const/16 v14, 0x1f

    .line 112
    .line 113
    if-eq v11, v12, :cond_7

    .line 114
    .line 115
    sget-object v12, Lph;->a:Ljava/lang/ThreadLocal;

    .line 116
    .line 117
    invoke-virtual {v12}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    .line 118
    .line 119
    .line 120
    move-result-object v15

    .line 121
    check-cast v15, Landroid/util/TypedValue;

    .line 122
    .line 123
    if-nez v15, :cond_5

    .line 124
    .line 125
    new-instance v15, Landroid/util/TypedValue;

    .line 126
    .line 127
    invoke-direct {v15}, Landroid/util/TypedValue;-><init>()V

    .line 128
    .line 129
    .line 130
    invoke-virtual {v12, v15}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 131
    .line 132
    .line 133
    :cond_5
    invoke-virtual {v0, v11, v15, v4}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    .line 134
    .line 135
    .line 136
    iget v12, v15, Landroid/util/TypedValue;->type:I

    .line 137
    .line 138
    const/16 v15, 0x1c

    .line 139
    .line 140
    if-lt v12, v15, :cond_6

    .line 141
    .line 142
    if-gt v12, v14, :cond_6

    .line 143
    .line 144
    goto :goto_3

    .line 145
    :cond_6
    :try_start_0
    invoke-virtual {v0, v11}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    .line 146
    .line 147
    .line 148
    move-result-object v11

    .line 149
    invoke-static {v0, v11, v1}, Lph;->a(Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Landroid/content/res/Resources$Theme;)Landroid/content/res/ColorStateList;

    .line 150
    .line 151
    .line 152
    move-result-object v11

    .line 153
    invoke-virtual {v11}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    .line 154
    .line 155
    .line 156
    move-result v11
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 157
    goto :goto_4

    .line 158
    :catch_0
    sget v11, Lhn0;->ColorStateListItem_android_color:I

    .line 159
    .line 160
    invoke-virtual {v10, v11, v13}, Landroid/content/res/TypedArray;->getColor(II)I

    .line 161
    .line 162
    .line 163
    move-result v11

    .line 164
    goto :goto_4

    .line 165
    :cond_7
    :goto_3
    sget v11, Lhn0;->ColorStateListItem_android_color:I

    .line 166
    .line 167
    invoke-virtual {v10, v11, v13}, Landroid/content/res/TypedArray;->getColor(II)I

    .line 168
    .line 169
    .line 170
    move-result v11

    .line 171
    :goto_4
    sget v12, Lhn0;->ColorStateListItem_android_alpha:I

    .line 172
    .line 173
    invoke-virtual {v10, v12}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 174
    .line 175
    .line 176
    move-result v12

    .line 177
    const/high16 v13, 0x3f800000    # 1.0f

    .line 178
    .line 179
    if-eqz v12, :cond_8

    .line 180
    .line 181
    sget v12, Lhn0;->ColorStateListItem_android_alpha:I

    .line 182
    .line 183
    invoke-virtual {v10, v12, v13}, Landroid/content/res/TypedArray;->getFloat(IF)F

    .line 184
    .line 185
    .line 186
    move-result v12

    .line 187
    goto :goto_5

    .line 188
    :cond_8
    sget v12, Lhn0;->ColorStateListItem_alpha:I

    .line 189
    .line 190
    invoke-virtual {v10, v12}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 191
    .line 192
    .line 193
    move-result v12

    .line 194
    if-eqz v12, :cond_9

    .line 195
    .line 196
    sget v12, Lhn0;->ColorStateListItem_alpha:I

    .line 197
    .line 198
    invoke-virtual {v10, v12, v13}, Landroid/content/res/TypedArray;->getFloat(IF)F

    .line 199
    .line 200
    .line 201
    move-result v12

    .line 202
    goto :goto_5

    .line 203
    :cond_9
    move v12, v13

    .line 204
    :goto_5
    sget v15, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 205
    .line 206
    move/from16 v16, v4

    .line 207
    .line 208
    const/high16 v4, -0x40800000    # -1.0f

    .line 209
    .line 210
    if-lt v15, v14, :cond_a

    .line 211
    .line 212
    sget v14, Lhn0;->ColorStateListItem_android_lStar:I

    .line 213
    .line 214
    invoke-virtual {v10, v14}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 215
    .line 216
    .line 217
    move-result v14

    .line 218
    if-eqz v14, :cond_a

    .line 219
    .line 220
    sget v14, Lhn0;->ColorStateListItem_android_lStar:I

    .line 221
    .line 222
    invoke-virtual {v10, v14, v4}, Landroid/content/res/TypedArray;->getFloat(IF)F

    .line 223
    .line 224
    .line 225
    move-result v4

    .line 226
    goto :goto_6

    .line 227
    :cond_a
    sget v14, Lhn0;->ColorStateListItem_lStar:I

    .line 228
    .line 229
    invoke-virtual {v10, v14, v4}, Landroid/content/res/TypedArray;->getFloat(IF)F

    .line 230
    .line 231
    .line 232
    move-result v4

    .line 233
    :goto_6
    invoke-virtual {v10}, Landroid/content/res/TypedArray;->recycle()V

    .line 234
    .line 235
    .line 236
    invoke-interface {v2}, Landroid/util/AttributeSet;->getAttributeCount()I

    .line 237
    .line 238
    .line 239
    move-result v10

    .line 240
    new-array v14, v10, [I

    .line 241
    .line 242
    move/from16 v17, v5

    .line 243
    .line 244
    move v5, v8

    .line 245
    move v15, v5

    .line 246
    :goto_7
    if-ge v15, v10, :cond_d

    .line 247
    .line 248
    move/from16 v18, v13

    .line 249
    .line 250
    invoke-interface {v2, v15}, Landroid/util/AttributeSet;->getAttributeNameResource(I)I

    .line 251
    .line 252
    .line 253
    move-result v13

    .line 254
    const v8, 0x10101a5

    .line 255
    .line 256
    .line 257
    if-eq v13, v8, :cond_c

    .line 258
    .line 259
    const v8, 0x101031f

    .line 260
    .line 261
    .line 262
    if-eq v13, v8, :cond_c

    .line 263
    .line 264
    sget v8, Lpm0;->alpha:I

    .line 265
    .line 266
    if-eq v13, v8, :cond_c

    .line 267
    .line 268
    sget v8, Lpm0;->lStar:I

    .line 269
    .line 270
    if-eq v13, v8, :cond_c

    .line 271
    .line 272
    add-int/lit8 v8, v5, 0x1

    .line 273
    .line 274
    const/4 v0, 0x0

    .line 275
    invoke-interface {v2, v15, v0}, Landroid/util/AttributeSet;->getAttributeBooleanValue(IZ)Z

    .line 276
    .line 277
    .line 278
    move-result v20

    .line 279
    if-eqz v20, :cond_b

    .line 280
    .line 281
    goto :goto_8

    .line 282
    :cond_b
    neg-int v13, v13

    .line 283
    :goto_8
    aput v13, v14, v5

    .line 284
    .line 285
    move v5, v8

    .line 286
    :cond_c
    add-int/lit8 v15, v15, 0x1

    .line 287
    .line 288
    move-object/from16 v0, p0

    .line 289
    .line 290
    move/from16 v13, v18

    .line 291
    .line 292
    const/4 v8, 0x0

    .line 293
    goto :goto_7

    .line 294
    :cond_d
    move/from16 v18, v13

    .line 295
    .line 296
    invoke-static {v14, v5}, Landroid/util/StateSet;->trimStateSet([II)[I

    .line 297
    .line 298
    .line 299
    move-result-object v0

    .line 300
    const/4 v5, 0x0

    .line 301
    cmpl-float v8, v4, v5

    .line 302
    .line 303
    const/high16 v10, 0x42c80000    # 100.0f

    .line 304
    .line 305
    if-ltz v8, :cond_e

    .line 306
    .line 307
    cmpg-float v8, v4, v10

    .line 308
    .line 309
    if-gtz v8, :cond_e

    .line 310
    .line 311
    move/from16 v8, v16

    .line 312
    .line 313
    goto :goto_9

    .line 314
    :cond_e
    const/4 v8, 0x0

    .line 315
    :goto_9
    cmpl-float v13, v12, v18

    .line 316
    .line 317
    if-nez v13, :cond_f

    .line 318
    .line 319
    if-nez v8, :cond_f

    .line 320
    .line 321
    move-object/from16 v31, v0

    .line 322
    .line 323
    move-object/from16 v33, v2

    .line 324
    .line 325
    move/from16 v35, v3

    .line 326
    .line 327
    goto/16 :goto_17

    .line 328
    .line 329
    :cond_f
    invoke-static {v11}, Landroid/graphics/Color;->alpha(I)I

    .line 330
    .line 331
    .line 332
    move-result v13

    .line 333
    int-to-float v13, v13

    .line 334
    mul-float/2addr v13, v12

    .line 335
    const/high16 v12, 0x3f000000    # 0.5f

    .line 336
    .line 337
    add-float/2addr v13, v12

    .line 338
    float-to-int v12, v13

    .line 339
    if-gez v12, :cond_10

    .line 340
    .line 341
    const/4 v13, 0x0

    .line 342
    goto :goto_a

    .line 343
    :cond_10
    const/16 v13, 0xff

    .line 344
    .line 345
    if-le v12, v13, :cond_11

    .line 346
    .line 347
    goto :goto_a

    .line 348
    :cond_11
    move v13, v12

    .line 349
    :goto_a
    if-eqz v8, :cond_20

    .line 350
    .line 351
    invoke-static {v11}, Loe;->a(I)Loe;

    .line 352
    .line 353
    .line 354
    move-result-object v8

    .line 355
    iget v11, v8, Loe;->a:F

    .line 356
    .line 357
    iget v8, v8, Loe;->b:F

    .line 358
    .line 359
    sget-object v12, Lk31;->k:Lk31;

    .line 360
    .line 361
    float-to-double v14, v8

    .line 362
    const-wide/high16 v20, 0x3ff0000000000000L    # 1.0

    .line 363
    .line 364
    cmpg-double v14, v14, v20

    .line 365
    .line 366
    if-ltz v14, :cond_12

    .line 367
    .line 368
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    .line 369
    .line 370
    .line 371
    move-result v14

    .line 372
    int-to-double v14, v14

    .line 373
    const-wide/16 v20, 0x0

    .line 374
    .line 375
    cmpg-double v14, v14, v20

    .line 376
    .line 377
    if-lez v14, :cond_12

    .line 378
    .line 379
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    .line 380
    .line 381
    .line 382
    move-result v14

    .line 383
    int-to-double v14, v14

    .line 384
    const-wide/high16 v20, 0x4059000000000000L    # 100.0

    .line 385
    .line 386
    cmpl-double v14, v14, v20

    .line 387
    .line 388
    if-ltz v14, :cond_13

    .line 389
    .line 390
    :cond_12
    move-object/from16 v31, v0

    .line 391
    .line 392
    move-object/from16 v33, v2

    .line 393
    .line 394
    move/from16 v35, v3

    .line 395
    .line 396
    goto/16 :goto_15

    .line 397
    .line 398
    :cond_13
    cmpg-float v14, v11, v5

    .line 399
    .line 400
    if-gez v14, :cond_14

    .line 401
    .line 402
    move v11, v5

    .line 403
    goto :goto_b

    .line 404
    :cond_14
    const/high16 v14, 0x43b40000    # 360.0f

    .line 405
    .line 406
    invoke-static {v14, v11}, Ljava/lang/Math;->min(FF)F

    .line 407
    .line 408
    .line 409
    move-result v11

    .line 410
    :goto_b
    move/from16 v21, v5

    .line 411
    .line 412
    move/from16 v22, v21

    .line 413
    .line 414
    move v15, v8

    .line 415
    move/from16 v20, v16

    .line 416
    .line 417
    const/4 v5, 0x0

    .line 418
    :goto_c
    sub-float v23, v21, v8

    .line 419
    .line 420
    invoke-static/range {v23 .. v23}, Ljava/lang/Math;->abs(F)F

    .line 421
    .line 422
    .line 423
    move-result v23

    .line 424
    const v24, 0x3ecccccd    # 0.4f

    .line 425
    .line 426
    .line 427
    cmpl-float v23, v23, v24

    .line 428
    .line 429
    if-ltz v23, :cond_1e

    .line 430
    .line 431
    const/high16 v23, 0x447a0000    # 1000.0f

    .line 432
    .line 433
    move/from16 v26, v10

    .line 434
    .line 435
    move/from16 v25, v22

    .line 436
    .line 437
    move/from16 v24, v23

    .line 438
    .line 439
    const/16 v27, 0x0

    .line 440
    .line 441
    :goto_d
    sub-float v28, v25, v26

    .line 442
    .line 443
    invoke-static/range {v28 .. v28}, Ljava/lang/Math;->abs(F)F

    .line 444
    .line 445
    .line 446
    move-result v28

    .line 447
    const v29, 0x3c23d70a    # 0.01f

    .line 448
    .line 449
    .line 450
    cmpl-float v28, v28, v29

    .line 451
    .line 452
    const/high16 v29, 0x40000000    # 2.0f

    .line 453
    .line 454
    if-lez v28, :cond_1a

    .line 455
    .line 456
    sub-float v28, v26, v25

    .line 457
    .line 458
    div-float v28, v28, v29

    .line 459
    .line 460
    move/from16 v30, v10

    .line 461
    .line 462
    add-float v10, v28, v25

    .line 463
    .line 464
    invoke-static {v10, v15, v11}, Loe;->b(FFF)Loe;

    .line 465
    .line 466
    .line 467
    move-result-object v14

    .line 468
    move-object/from16 v31, v0

    .line 469
    .line 470
    sget-object v0, Lk31;->k:Lk31;

    .line 471
    .line 472
    invoke-virtual {v14, v0}, Loe;->c(Lk31;)I

    .line 473
    .line 474
    .line 475
    move-result v0

    .line 476
    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    .line 477
    .line 478
    .line 479
    move-result v14

    .line 480
    invoke-static {v14}, Lm50;->b(I)F

    .line 481
    .line 482
    .line 483
    move-result v14

    .line 484
    invoke-static {v0}, Landroid/graphics/Color;->green(I)I

    .line 485
    .line 486
    .line 487
    move-result v32

    .line 488
    invoke-static/range {v32 .. v32}, Lm50;->b(I)F

    .line 489
    .line 490
    .line 491
    move-result v32

    .line 492
    invoke-static {v0}, Landroid/graphics/Color;->blue(I)I

    .line 493
    .line 494
    .line 495
    move-result v33

    .line 496
    invoke-static/range {v33 .. v33}, Lm50;->b(I)F

    .line 497
    .line 498
    .line 499
    move-result v33

    .line 500
    sget-object v34, Lm50;->f:[[F

    .line 501
    .line 502
    aget-object v34, v34, v16

    .line 503
    .line 504
    const/16 v19, 0x0

    .line 505
    .line 506
    aget v35, v34, v19

    .line 507
    .line 508
    mul-float v14, v14, v35

    .line 509
    .line 510
    aget v35, v34, v16

    .line 511
    .line 512
    mul-float v32, v32, v35

    .line 513
    .line 514
    add-float v32, v32, v14

    .line 515
    .line 516
    aget v14, v34, v17

    .line 517
    .line 518
    mul-float v33, v33, v14

    .line 519
    .line 520
    add-float v33, v33, v32

    .line 521
    .line 522
    div-float v14, v33, v30

    .line 523
    .line 524
    const v32, 0x3c111aa7

    .line 525
    .line 526
    .line 527
    cmpg-float v32, v14, v32

    .line 528
    .line 529
    if-gtz v32, :cond_15

    .line 530
    .line 531
    const v32, 0x4461d2f7

    .line 532
    .line 533
    .line 534
    mul-float v14, v14, v32

    .line 535
    .line 536
    move/from16 v32, v0

    .line 537
    .line 538
    goto :goto_e

    .line 539
    :cond_15
    move/from16 v32, v0

    .line 540
    .line 541
    float-to-double v0, v14

    .line 542
    invoke-static {v0, v1}, Ljava/lang/Math;->cbrt(D)D

    .line 543
    .line 544
    .line 545
    move-result-wide v0

    .line 546
    double-to-float v0, v0

    .line 547
    const/high16 v1, 0x42e80000    # 116.0f

    .line 548
    .line 549
    mul-float/2addr v0, v1

    .line 550
    const/high16 v1, 0x41800000    # 16.0f

    .line 551
    .line 552
    sub-float v14, v0, v1

    .line 553
    .line 554
    :goto_e
    sub-float v0, v4, v14

    .line 555
    .line 556
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    .line 557
    .line 558
    .line 559
    move-result v0

    .line 560
    const v1, 0x3e4ccccd    # 0.2f

    .line 561
    .line 562
    .line 563
    cmpg-float v1, v0, v1

    .line 564
    .line 565
    if-gez v1, :cond_16

    .line 566
    .line 567
    invoke-static/range {v32 .. v32}, Loe;->a(I)Loe;

    .line 568
    .line 569
    .line 570
    move-result-object v1

    .line 571
    move/from16 v32, v0

    .line 572
    .line 573
    iget v0, v1, Loe;->c:F

    .line 574
    .line 575
    move-object/from16 v33, v2

    .line 576
    .line 577
    iget v2, v1, Loe;->b:F

    .line 578
    .line 579
    invoke-static {v0, v2, v11}, Loe;->b(FFF)Loe;

    .line 580
    .line 581
    .line 582
    move-result-object v0

    .line 583
    iget v2, v1, Loe;->d:F

    .line 584
    .line 585
    move/from16 v34, v2

    .line 586
    .line 587
    iget v2, v0, Loe;->d:F

    .line 588
    .line 589
    sub-float v2, v34, v2

    .line 590
    .line 591
    move/from16 v34, v2

    .line 592
    .line 593
    iget v2, v1, Loe;->e:F

    .line 594
    .line 595
    move/from16 v35, v2

    .line 596
    .line 597
    iget v2, v0, Loe;->e:F

    .line 598
    .line 599
    sub-float v2, v35, v2

    .line 600
    .line 601
    move/from16 v35, v2

    .line 602
    .line 603
    iget v2, v1, Loe;->f:F

    .line 604
    .line 605
    iget v0, v0, Loe;->f:F

    .line 606
    .line 607
    sub-float/2addr v2, v0

    .line 608
    mul-float v0, v34, v34

    .line 609
    .line 610
    mul-float v34, v35, v35

    .line 611
    .line 612
    add-float v34, v34, v0

    .line 613
    .line 614
    mul-float/2addr v2, v2

    .line 615
    add-float v2, v2, v34

    .line 616
    .line 617
    move-object/from16 v34, v1

    .line 618
    .line 619
    float-to-double v0, v2

    .line 620
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    .line 621
    .line 622
    .line 623
    move-result-wide v0

    .line 624
    move/from16 v35, v3

    .line 625
    .line 626
    const-wide v2, 0x3fe428f5c28f5c29L    # 0.63

    .line 627
    .line 628
    .line 629
    .line 630
    .line 631
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    .line 632
    .line 633
    .line 634
    move-result-wide v0

    .line 635
    const-wide v2, 0x3ff68f5c28f5c28fL    # 1.41

    .line 636
    .line 637
    .line 638
    .line 639
    .line 640
    mul-double/2addr v0, v2

    .line 641
    double-to-float v0, v0

    .line 642
    cmpg-float v1, v0, v18

    .line 643
    .line 644
    if-gtz v1, :cond_17

    .line 645
    .line 646
    move/from16 v24, v0

    .line 647
    .line 648
    move/from16 v23, v32

    .line 649
    .line 650
    move-object/from16 v27, v34

    .line 651
    .line 652
    goto :goto_f

    .line 653
    :cond_16
    move-object/from16 v33, v2

    .line 654
    .line 655
    move/from16 v35, v3

    .line 656
    .line 657
    :cond_17
    :goto_f
    cmpl-float v0, v23, v22

    .line 658
    .line 659
    if-nez v0, :cond_18

    .line 660
    .line 661
    cmpl-float v0, v24, v22

    .line 662
    .line 663
    if-nez v0, :cond_18

    .line 664
    .line 665
    :goto_10
    move-object/from16 v0, v27

    .line 666
    .line 667
    goto :goto_12

    .line 668
    :cond_18
    cmpg-float v0, v14, v4

    .line 669
    .line 670
    if-gez v0, :cond_19

    .line 671
    .line 672
    move/from16 v25, v10

    .line 673
    .line 674
    goto :goto_11

    .line 675
    :cond_19
    move/from16 v26, v10

    .line 676
    .line 677
    :goto_11
    move-object/from16 v1, p2

    .line 678
    .line 679
    move/from16 v10, v30

    .line 680
    .line 681
    move-object/from16 v0, v31

    .line 682
    .line 683
    move-object/from16 v2, v33

    .line 684
    .line 685
    move/from16 v3, v35

    .line 686
    .line 687
    goto/16 :goto_d

    .line 688
    .line 689
    :cond_1a
    move-object/from16 v31, v0

    .line 690
    .line 691
    move-object/from16 v33, v2

    .line 692
    .line 693
    move/from16 v35, v3

    .line 694
    .line 695
    move/from16 v30, v10

    .line 696
    .line 697
    goto :goto_10

    .line 698
    :goto_12
    if-eqz v20, :cond_1c

    .line 699
    .line 700
    if-eqz v0, :cond_1b

    .line 701
    .line 702
    invoke-virtual {v0, v12}, Loe;->c(Lk31;)I

    .line 703
    .line 704
    .line 705
    move-result v0

    .line 706
    :goto_13
    move v11, v0

    .line 707
    goto :goto_16

    .line 708
    :cond_1b
    sub-float v0, v8, v21

    .line 709
    .line 710
    div-float v0, v0, v29

    .line 711
    .line 712
    add-float v15, v0, v21

    .line 713
    .line 714
    move-object/from16 v1, p2

    .line 715
    .line 716
    move/from16 v10, v30

    .line 717
    .line 718
    move-object/from16 v0, v31

    .line 719
    .line 720
    move-object/from16 v2, v33

    .line 721
    .line 722
    move/from16 v3, v35

    .line 723
    .line 724
    const/16 v20, 0x0

    .line 725
    .line 726
    goto/16 :goto_c

    .line 727
    .line 728
    :cond_1c
    if-nez v0, :cond_1d

    .line 729
    .line 730
    move v8, v15

    .line 731
    goto :goto_14

    .line 732
    :cond_1d
    move-object v5, v0

    .line 733
    move/from16 v21, v15

    .line 734
    .line 735
    :goto_14
    sub-float v0, v8, v21

    .line 736
    .line 737
    div-float v0, v0, v29

    .line 738
    .line 739
    add-float v15, v0, v21

    .line 740
    .line 741
    move-object/from16 v1, p2

    .line 742
    .line 743
    move/from16 v10, v30

    .line 744
    .line 745
    move-object/from16 v0, v31

    .line 746
    .line 747
    move-object/from16 v2, v33

    .line 748
    .line 749
    move/from16 v3, v35

    .line 750
    .line 751
    goto/16 :goto_c

    .line 752
    .line 753
    :cond_1e
    move-object/from16 v31, v0

    .line 754
    .line 755
    move-object/from16 v33, v2

    .line 756
    .line 757
    move/from16 v35, v3

    .line 758
    .line 759
    if-nez v5, :cond_1f

    .line 760
    .line 761
    invoke-static {v4}, Lm50;->a(F)I

    .line 762
    .line 763
    .line 764
    move-result v0

    .line 765
    goto :goto_13

    .line 766
    :cond_1f
    invoke-virtual {v5, v12}, Loe;->c(Lk31;)I

    .line 767
    .line 768
    .line 769
    move-result v0

    .line 770
    goto :goto_13

    .line 771
    :goto_15
    invoke-static {v4}, Lm50;->a(F)I

    .line 772
    .line 773
    .line 774
    move-result v0

    .line 775
    goto :goto_13

    .line 776
    :cond_20
    move-object/from16 v31, v0

    .line 777
    .line 778
    move-object/from16 v33, v2

    .line 779
    .line 780
    move/from16 v35, v3

    .line 781
    .line 782
    :goto_16
    const v0, 0xffffff

    .line 783
    .line 784
    .line 785
    and-int/2addr v0, v11

    .line 786
    shl-int/lit8 v1, v13, 0x18

    .line 787
    .line 788
    or-int v11, v0, v1

    .line 789
    .line 790
    :goto_17
    add-int/lit8 v0, v9, 0x1

    .line 791
    .line 792
    array-length v1, v6

    .line 793
    const/16 v2, 0x8

    .line 794
    .line 795
    const/4 v3, 0x4

    .line 796
    if-le v0, v1, :cond_22

    .line 797
    .line 798
    if-gt v9, v3, :cond_21

    .line 799
    .line 800
    move v1, v2

    .line 801
    goto :goto_18

    .line 802
    :cond_21
    mul-int/lit8 v1, v9, 0x2

    .line 803
    .line 804
    :goto_18
    new-array v1, v1, [I

    .line 805
    .line 806
    const/4 v4, 0x0

    .line 807
    invoke-static {v6, v4, v1, v4, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 808
    .line 809
    .line 810
    move-object v6, v1

    .line 811
    :cond_22
    aput v11, v6, v9

    .line 812
    .line 813
    array-length v1, v7

    .line 814
    if-le v0, v1, :cond_24

    .line 815
    .line 816
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 817
    .line 818
    .line 819
    move-result-object v1

    .line 820
    invoke-virtual {v1}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    .line 821
    .line 822
    .line 823
    move-result-object v1

    .line 824
    if-gt v9, v3, :cond_23

    .line 825
    .line 826
    goto :goto_19

    .line 827
    :cond_23
    mul-int/lit8 v2, v9, 0x2

    .line 828
    .line 829
    :goto_19
    invoke-static {v1, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    .line 830
    .line 831
    .line 832
    move-result-object v1

    .line 833
    check-cast v1, [Ljava/lang/Object;

    .line 834
    .line 835
    const/4 v4, 0x0

    .line 836
    invoke-static {v7, v4, v1, v4, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 837
    .line 838
    .line 839
    move-object v7, v1

    .line 840
    :cond_24
    aput-object v31, v7, v9

    .line 841
    .line 842
    check-cast v7, [[I

    .line 843
    .line 844
    move-object/from16 v1, p2

    .line 845
    .line 846
    move v9, v0

    .line 847
    move/from16 v4, v16

    .line 848
    .line 849
    move/from16 v5, v17

    .line 850
    .line 851
    move-object/from16 v2, v33

    .line 852
    .line 853
    move/from16 v3, v35

    .line 854
    .line 855
    const/4 v8, 0x0

    .line 856
    move-object/from16 v0, p0

    .line 857
    .line 858
    goto/16 :goto_1

    .line 859
    .line 860
    :goto_1a
    move-object/from16 v0, p0

    .line 861
    .line 862
    move-object/from16 v1, p2

    .line 863
    .line 864
    move/from16 v4, v16

    .line 865
    .line 866
    move/from16 v5, v17

    .line 867
    .line 868
    move-object/from16 v2, v33

    .line 869
    .line 870
    move/from16 v3, v35

    .line 871
    .line 872
    const/4 v8, 0x0

    .line 873
    goto/16 :goto_1

    .line 874
    .line 875
    :cond_25
    new-array v0, v9, [I

    .line 876
    .line 877
    new-array v1, v9, [[I

    .line 878
    .line 879
    const/4 v4, 0x0

    .line 880
    invoke-static {v6, v4, v0, v4, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 881
    .line 882
    .line 883
    invoke-static {v7, v4, v1, v4, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 884
    .line 885
    .line 886
    new-instance v2, Landroid/content/res/ColorStateList;

    .line 887
    .line 888
    invoke-direct {v2, v1, v0}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    .line 889
    .line 890
    .line 891
    return-object v2

    .line 892
    :cond_26
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    .line 893
    .line 894
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getPositionDescription()Ljava/lang/String;

    .line 895
    .line 896
    .line 897
    move-result-object v1

    .line 898
    new-instance v2, Ljava/lang/StringBuilder;

    .line 899
    .line 900
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 901
    .line 902
    .line 903
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 904
    .line 905
    .line 906
    const-string v1, ": invalid color state list tag "

    .line 907
    .line 908
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 909
    .line 910
    .line 911
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 912
    .line 913
    .line 914
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 915
    .line 916
    .line 917
    move-result-object v1

    .line 918
    invoke-direct {v0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    .line 919
    .line 920
    .line 921
    throw v0

    .line 922
    :cond_27
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    .line 923
    .line 924
    const-string v1, "No start tag found"

    .line 925
    .line 926
    invoke-direct {v0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    .line 927
    .line 928
    .line 929
    throw v0
.end method
