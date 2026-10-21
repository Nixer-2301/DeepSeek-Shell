.class abstract Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDMeshBasedShadingType;
.super Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShadingType4;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public abstract l([Landroid/graphics/PointF;[[F)Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;
.end method

.method public final o(Li3;Lcom/tom_roush/pdfbox/util/Matrix;I)Landroid/graphics/RectF;
    .locals 29

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    const-string v15, "PdfBox-Android"

    .line 4
    .line 5
    iget-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShading;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 6
    .line 7
    instance-of v2, v1, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 8
    .line 9
    const/4 v3, 0x0

    .line 10
    const/4 v4, 0x2

    .line 11
    const/4 v5, 0x0

    .line 12
    const/4 v6, 0x1

    .line 13
    if-nez v2, :cond_0

    .line 14
    .line 15
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 16
    .line 17
    move-object/from16 v19, v3

    .line 18
    .line 19
    move v13, v4

    .line 20
    move/from16 v21, v5

    .line 21
    .line 22
    goto/16 :goto_b

    .line 23
    .line 24
    :cond_0
    invoke-virtual {v0, v5}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShadingType4;->h(I)Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;

    .line 25
    .line 26
    .line 27
    move-result-object v9

    .line 28
    invoke-virtual {v0, v6}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShadingType4;->h(I)Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;

    .line 29
    .line 30
    .line 31
    move-result-object v10

    .line 32
    invoke-virtual {v9}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->c()F

    .line 33
    .line 34
    .line 35
    move-result v2

    .line 36
    invoke-virtual {v9}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->a()F

    .line 37
    .line 38
    .line 39
    move-result v7

    .line 40
    invoke-static {v2, v7}, Ljava/lang/Float;->compare(FF)I

    .line 41
    .line 42
    .line 43
    move-result v2

    .line 44
    if-eqz v2, :cond_1

    .line 45
    .line 46
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->c()F

    .line 47
    .line 48
    .line 49
    move-result v2

    .line 50
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->a()F

    .line 51
    .line 52
    .line 53
    move-result v7

    .line 54
    invoke-static {v2, v7}, Ljava/lang/Float;->compare(FF)I

    .line 55
    .line 56
    .line 57
    move-result v2

    .line 58
    if-nez v2, :cond_2

    .line 59
    .line 60
    :cond_1
    move-object/from16 v19, v3

    .line 61
    .line 62
    move v13, v4

    .line 63
    move/from16 v21, v5

    .line 64
    .line 65
    goto/16 :goto_a

    .line 66
    .line 67
    :cond_2
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->V:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 68
    .line 69
    const/4 v7, -0x1

    .line 70
    invoke-virtual {v1, v2, v3, v7}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 71
    .line 72
    .line 73
    move-result v2

    .line 74
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShadingType4;->i()I

    .line 75
    .line 76
    .line 77
    move-result v7

    .line 78
    new-array v11, v7, [Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;

    .line 79
    .line 80
    move v8, v5

    .line 81
    :goto_0
    if-ge v8, v7, :cond_4

    .line 82
    .line 83
    add-int/lit8 v12, v8, 0x2

    .line 84
    .line 85
    invoke-virtual {v0, v12}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShadingType4;->h(I)Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;

    .line 86
    .line 87
    .line 88
    move-result-object v12

    .line 89
    aput-object v12, v11, v8

    .line 90
    .line 91
    if-eqz v12, :cond_3

    .line 92
    .line 93
    add-int/lit8 v8, v8, 0x1

    .line 94
    .line 95
    goto :goto_0

    .line 96
    :cond_3
    const-string v0, "Range missing in shading /Decode entry"

    .line 97
    .line 98
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 99
    .line 100
    .line 101
    return-object v3

    .line 102
    :cond_4
    new-instance v8, Ljava/util/ArrayList;

    .line 103
    .line 104
    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 105
    .line 106
    .line 107
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShadingType4;->f()I

    .line 108
    .line 109
    .line 110
    move-result v12

    .line 111
    int-to-double v12, v12

    .line 112
    move v14, v5

    .line 113
    move/from16 v16, v6

    .line 114
    .line 115
    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    .line 116
    .line 117
    invoke-static {v5, v6, v12, v13}, Ljava/lang/Math;->pow(DD)D

    .line 118
    .line 119
    .line 120
    move-result-wide v12

    .line 121
    double-to-long v12, v12

    .line 122
    const-wide/16 v17, 0x1

    .line 123
    .line 124
    sub-long v12, v12, v17

    .line 125
    .line 126
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShadingType4;->p()I

    .line 127
    .line 128
    .line 129
    move-result v3

    .line 130
    move/from16 v21, v14

    .line 131
    .line 132
    move-object/from16 v20, v15

    .line 133
    .line 134
    int-to-double v14, v3

    .line 135
    invoke-static {v5, v6, v14, v15}, Ljava/lang/Math;->pow(DD)D

    .line 136
    .line 137
    .line 138
    move-result-wide v5

    .line 139
    double-to-long v5, v5

    .line 140
    sub-long v5, v5, v17

    .line 141
    .line 142
    check-cast v1, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 143
    .line 144
    new-instance v3, Lbe0;

    .line 145
    .line 146
    sget-object v14, Lcom/tom_roush/pdfbox/filter/DecodeOptions;->b:Lcom/tom_roush/pdfbox/filter/DecodeOptions;

    .line 147
    .line 148
    invoke-virtual {v1, v14}, Lcom/tom_roush/pdfbox/cos/COSStream;->Z(Lcom/tom_roush/pdfbox/filter/DecodeOptions;)Lcom/tom_roush/pdfbox/cos/COSInputStream;

    .line 149
    .line 150
    .line 151
    move-result-object v1

    .line 152
    invoke-direct {v3, v1}, Lbe0;-><init>(Ljava/io/InputStream;)V

    .line 153
    .line 154
    .line 155
    const/4 v1, 0x4

    .line 156
    :try_start_0
    new-array v1, v1, [Landroid/graphics/PointF;

    .line 157
    .line 158
    new-array v14, v4, [I

    .line 159
    .line 160
    aput v7, v14, v16

    .line 161
    .line 162
    aput v4, v14, v21

    .line 163
    .line 164
    sget-object v7, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    .line 165
    .line 166
    invoke-static {v7, v14}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    .line 167
    .line 168
    .line 169
    move-result-object v7

    .line 170
    check-cast v7, [[F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 171
    .line 172
    :try_start_1
    invoke-virtual {v3, v2}, Lf40;->c(I)J

    .line 173
    .line 174
    .line 175
    move-result-wide v14
    :try_end_1
    .catch Ljava/io/EOFException; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 176
    const-wide/16 v17, 0x3

    .line 177
    .line 178
    and-long v14, v14, v17

    .line 179
    .line 180
    long-to-int v14, v14

    .line 181
    int-to-byte v14, v14

    .line 182
    move v15, v14

    .line 183
    move/from16 v22, v21

    .line 184
    .line 185
    :goto_1
    if-nez v22, :cond_b

    .line 186
    .line 187
    move/from16 v24, v2

    .line 188
    .line 189
    if-nez v15, :cond_5

    .line 190
    .line 191
    move/from16 v2, v16

    .line 192
    .line 193
    move-object v4, v3

    .line 194
    move-object v3, v1

    .line 195
    move-object v1, v4

    .line 196
    move/from16 v14, p3

    .line 197
    .line 198
    move-object v4, v7

    .line 199
    const/16 v19, 0x0

    .line 200
    .line 201
    move/from16 v16, v15

    .line 202
    .line 203
    :goto_2
    move-object v15, v8

    .line 204
    move-wide v7, v5

    .line 205
    move-wide v5, v12

    .line 206
    move-object/from16 v13, p1

    .line 207
    .line 208
    move-object/from16 v12, p2

    .line 209
    .line 210
    goto :goto_3

    .line 211
    :cond_5
    move/from16 v2, v21

    .line 212
    .line 213
    move-object v4, v3

    .line 214
    move-object v3, v1

    .line 215
    move-object v1, v4

    .line 216
    move/from16 v14, p3

    .line 217
    .line 218
    move-object v4, v7

    .line 219
    move/from16 v16, v15

    .line 220
    .line 221
    const/16 v19, 0x0

    .line 222
    .line 223
    goto :goto_2

    .line 224
    :goto_3
    :try_start_2
    invoke-virtual/range {v0 .. v14}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDMeshBasedShadingType;->q(Lbe0;Z[Landroid/graphics/PointF;[[FJJLcom/tom_roush/pdfbox/pdmodel/common/PDRange;Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;[Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;Lcom/tom_roush/pdfbox/util/Matrix;Li3;I)Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;

    .line 225
    .line 226
    .line 227
    move-result-object v2

    .line 228
    if-nez v2, :cond_6

    .line 229
    .line 230
    const/4 v13, 0x2

    .line 231
    goto/16 :goto_8

    .line 232
    .line 233
    :cond_6
    invoke-virtual {v15, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/io/EOFException; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 234
    .line 235
    .line 236
    move/from16 v0, v24

    .line 237
    .line 238
    :try_start_3
    invoke-virtual {v1, v0}, Lf40;->c(I)J

    .line 239
    .line 240
    .line 241
    move-result-wide v12
    :try_end_3
    .catch Ljava/io/EOFException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 242
    and-long v12, v12, v17

    .line 243
    .line 244
    long-to-int v12, v12

    .line 245
    int-to-byte v12, v12

    .line 246
    if-eqz v12, :cond_a

    .line 247
    .line 248
    const/4 v13, 0x1

    .line 249
    if-eq v12, v13, :cond_9

    .line 250
    .line 251
    const/4 v13, 0x2

    .line 252
    if-eq v12, v13, :cond_8

    .line 253
    .line 254
    const/4 v14, 0x3

    .line 255
    if-eq v12, v14, :cond_7

    .line 256
    .line 257
    :try_start_4
    new-instance v2, Ljava/lang/StringBuilder;

    .line 258
    .line 259
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 260
    .line 261
    .line 262
    const-string v14, "bad flag: "

    .line 263
    .line 264
    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 265
    .line 266
    .line 267
    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 268
    .line 269
    .line 270
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 271
    .line 272
    .line 273
    move-result-object v2
    :try_end_4
    .catch Ljava/io/EOFException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 274
    move-object/from16 v14, v20

    .line 275
    .line 276
    :try_start_5
    invoke-static {v14, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 277
    .line 278
    .line 279
    goto :goto_4

    .line 280
    :catchall_0
    move-exception v0

    .line 281
    goto/16 :goto_9

    .line 282
    .line 283
    :catch_0
    move-object/from16 v14, v20

    .line 284
    .line 285
    goto :goto_7

    .line 286
    :cond_7
    move-object/from16 v14, v20

    .line 287
    .line 288
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->g()[Landroid/graphics/PointF;

    .line 289
    .line 290
    .line 291
    move-result-object v3

    .line 292
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->f()[[F

    .line 293
    .line 294
    .line 295
    move-result-object v2

    .line 296
    goto :goto_5

    .line 297
    :cond_8
    move-object/from16 v14, v20

    .line 298
    .line 299
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->e()[Landroid/graphics/PointF;

    .line 300
    .line 301
    .line 302
    move-result-object v3

    .line 303
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->d()[[F

    .line 304
    .line 305
    .line 306
    move-result-object v2

    .line 307
    goto :goto_5

    .line 308
    :cond_9
    move-object/from16 v14, v20

    .line 309
    .line 310
    const/4 v13, 0x2

    .line 311
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->c()[Landroid/graphics/PointF;

    .line 312
    .line 313
    .line 314
    move-result-object v3

    .line 315
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->b()[[F

    .line 316
    .line 317
    .line 318
    move-result-object v2
    :try_end_5
    .catch Ljava/io/EOFException; {:try_start_5 .. :try_end_5} :catch_3
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 319
    goto :goto_5

    .line 320
    :cond_a
    move-object/from16 v14, v20

    .line 321
    .line 322
    const/4 v13, 0x2

    .line 323
    :goto_4
    move-object v2, v4

    .line 324
    :goto_5
    move-object v4, v3

    .line 325
    move-object v3, v1

    .line 326
    move-object v1, v4

    .line 327
    move v4, v13

    .line 328
    move-object/from16 v20, v14

    .line 329
    .line 330
    const/16 v16, 0x1

    .line 331
    .line 332
    move/from16 v25, v0

    .line 333
    .line 334
    move-object/from16 v0, p0

    .line 335
    .line 336
    move-object/from16 v26, v2

    .line 337
    .line 338
    move/from16 v2, v25

    .line 339
    .line 340
    move-wide/from16 v27, v7

    .line 341
    .line 342
    move-object/from16 v7, v26

    .line 343
    .line 344
    move-object v8, v15

    .line 345
    move v15, v12

    .line 346
    move-wide v12, v5

    .line 347
    move-wide/from16 v5, v27

    .line 348
    .line 349
    goto/16 :goto_1

    .line 350
    .line 351
    :catch_1
    move-object/from16 v14, v20

    .line 352
    .line 353
    :goto_6
    const/4 v13, 0x2

    .line 354
    move/from16 v12, v16

    .line 355
    .line 356
    goto :goto_7

    .line 357
    :catch_2
    move-object/from16 v14, v20

    .line 358
    .line 359
    move/from16 v0, v24

    .line 360
    .line 361
    goto :goto_6

    .line 362
    :catch_3
    :goto_7
    move-object v2, v3

    .line 363
    move-object v3, v1

    .line 364
    move-object v1, v2

    .line 365
    move v2, v0

    .line 366
    move-object/from16 v20, v14

    .line 367
    .line 368
    const/16 v16, 0x1

    .line 369
    .line 370
    const/16 v22, 0x1

    .line 371
    .line 372
    move-object/from16 v0, p0

    .line 373
    .line 374
    move-wide/from16 v25, v7

    .line 375
    .line 376
    move-object v7, v4

    .line 377
    move v4, v13

    .line 378
    move-object v8, v15

    .line 379
    move v15, v12

    .line 380
    move-wide v12, v5

    .line 381
    move-wide/from16 v5, v25

    .line 382
    .line 383
    goto/16 :goto_1

    .line 384
    .line 385
    :cond_b
    move-object v1, v3

    .line 386
    move v13, v4

    .line 387
    move-object v15, v8

    .line 388
    const/16 v19, 0x0

    .line 389
    .line 390
    :goto_8
    invoke-virtual {v1}, Lbe0;->close()V

    .line 391
    .line 392
    .line 393
    move-object v0, v15

    .line 394
    goto :goto_b

    .line 395
    :catchall_1
    move-exception v0

    .line 396
    move-object v1, v3

    .line 397
    goto :goto_9

    .line 398
    :catch_4
    move-exception v0

    .line 399
    move-object v1, v3

    .line 400
    move v13, v4

    .line 401
    move-object v15, v8

    .line 402
    move-object/from16 v14, v20

    .line 403
    .line 404
    const/16 v19, 0x0

    .line 405
    .line 406
    :try_start_6
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 407
    .line 408
    .line 409
    move-result-object v2

    .line 410
    invoke-static {v14, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 411
    .line 412
    .line 413
    goto :goto_8

    .line 414
    :goto_9
    invoke-virtual {v1}, Lbe0;->close()V

    .line 415
    .line 416
    .line 417
    throw v0

    .line 418
    :goto_a
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 419
    .line 420
    :goto_b
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 421
    .line 422
    .line 423
    move-result-object v0

    .line 424
    move-object/from16 v3, v19

    .line 425
    .line 426
    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 427
    .line 428
    .line 429
    move-result v1

    .line 430
    if-eqz v1, :cond_e

    .line 431
    .line 432
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 433
    .line 434
    .line 435
    move-result-object v1

    .line 436
    check-cast v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;

    .line 437
    .line 438
    iget-object v1, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->d:Ljava/util/ArrayList;

    .line 439
    .line 440
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 441
    .line 442
    .line 443
    move-result v2

    .line 444
    move/from16 v5, v21

    .line 445
    .line 446
    :goto_d
    if-ge v5, v2, :cond_d

    .line 447
    .line 448
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 449
    .line 450
    .line 451
    move-result-object v4

    .line 452
    add-int/lit8 v5, v5, 0x1

    .line 453
    .line 454
    check-cast v4, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;

    .line 455
    .line 456
    if-nez v3, :cond_c

    .line 457
    .line 458
    new-instance v3, Landroid/graphics/RectF;

    .line 459
    .line 460
    iget-object v6, v4, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;->a:[Landroid/graphics/PointF;

    .line 461
    .line 462
    aget-object v6, v6, v21

    .line 463
    .line 464
    iget v7, v6, Landroid/graphics/PointF;->x:F

    .line 465
    .line 466
    iget v6, v6, Landroid/graphics/PointF;->y:F

    .line 467
    .line 468
    const/4 v8, 0x0

    .line 469
    invoke-direct {v3, v7, v6, v8, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 470
    .line 471
    .line 472
    :cond_c
    iget-object v4, v4, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;->a:[Landroid/graphics/PointF;

    .line 473
    .line 474
    aget-object v6, v4, v21

    .line 475
    .line 476
    iget v7, v6, Landroid/graphics/PointF;->x:F

    .line 477
    .line 478
    iget v6, v6, Landroid/graphics/PointF;->y:F

    .line 479
    .line 480
    invoke-virtual {v3, v7, v6}, Landroid/graphics/RectF;->union(FF)V

    .line 481
    .line 482
    .line 483
    const/16 v23, 0x1

    .line 484
    .line 485
    aget-object v6, v4, v23

    .line 486
    .line 487
    iget v7, v6, Landroid/graphics/PointF;->x:F

    .line 488
    .line 489
    iget v6, v6, Landroid/graphics/PointF;->y:F

    .line 490
    .line 491
    invoke-virtual {v3, v7, v6}, Landroid/graphics/RectF;->union(FF)V

    .line 492
    .line 493
    .line 494
    aget-object v4, v4, v13

    .line 495
    .line 496
    iget v6, v4, Landroid/graphics/PointF;->x:F

    .line 497
    .line 498
    iget v4, v4, Landroid/graphics/PointF;->y:F

    .line 499
    .line 500
    invoke-virtual {v3, v6, v4}, Landroid/graphics/RectF;->union(FF)V

    .line 501
    .line 502
    .line 503
    goto :goto_d

    .line 504
    :cond_d
    const/16 v23, 0x1

    .line 505
    .line 506
    goto :goto_c

    .line 507
    :cond_e
    return-object v3
.end method

.method public final q(Lbe0;Z[Landroid/graphics/PointF;[[FJJLcom/tom_roush/pdfbox/pdmodel/common/PDRange;Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;[Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;Lcom/tom_roush/pdfbox/util/Matrix;Li3;I)Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;
    .locals 16

    move-object/from16 v0, p1

    move-wide/from16 v1, p5

    move/from16 v3, p14

    .line 1
    invoke-virtual/range {p0 .. p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShadingType4;->i()I

    move-result v4

    const/4 v5, 0x2

    .line 2
    new-array v6, v5, [I

    const/4 v7, 0x1

    aput v4, v6, v7

    const/4 v8, 0x0

    const/4 v9, 0x4

    aput v9, v6, v8

    sget-object v10, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v10, v6}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [[F

    .line 3
    new-array v10, v3, [Landroid/graphics/PointF;

    if-eqz p2, :cond_0

    move v5, v8

    move v7, v5

    goto :goto_1

    .line 4
    :cond_0
    aget-object v11, p3, v8

    aput-object v11, v10, v8

    .line 5
    aget-object v11, p3, v7

    aput-object v11, v10, v7

    .line 6
    aget-object v11, p3, v5

    aput-object v11, v10, v5

    const/4 v11, 0x3

    .line 7
    aget-object v12, p3, v11

    aput-object v12, v10, v11

    move v11, v8

    :goto_0
    if-ge v11, v4, :cond_1

    .line 8
    aget-object v12, v6, v8

    aget-object v13, p4, v8

    aget v13, v13, v11

    aput v13, v12, v11

    .line 9
    aget-object v12, v6, v7

    aget-object v13, p4, v7

    aget v13, v13, v11

    aput v13, v12, v11

    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    :cond_1
    move v7, v9

    :goto_1
    if-ge v7, v3, :cond_2

    .line 10
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShadingType4;->f()I

    move-result v11

    invoke-virtual {v0, v11}, Lf40;->c(I)J

    move-result-wide v11

    .line 11
    invoke-virtual/range {p0 .. p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShadingType4;->f()I

    move-result v13

    invoke-virtual {v0, v13}, Lf40;->c(I)J

    move-result-wide v13

    long-to-float v11, v11

    .line 12
    invoke-virtual/range {p9 .. p9}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->c()F

    move-result v12

    invoke-virtual/range {p9 .. p9}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->a()F

    move-result v15

    invoke-static {v11, v1, v2, v12, v15}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->j(FJFF)F

    move-result v11

    long-to-float v12, v13

    .line 13
    invoke-virtual/range {p10 .. p10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->c()F

    move-result v13

    invoke-virtual/range {p10 .. p10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->a()F

    move-result v14

    invoke-static {v12, v1, v2, v13, v14}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->j(FJFF)F

    move-result v12

    move-object/from16 v13, p12

    .line 14
    invoke-virtual {v13, v11, v12}, Lcom/tom_roush/pdfbox/util/Matrix;->o(FF)Landroid/graphics/PointF;

    move-result-object v11

    move-object/from16 v12, p13

    .line 15
    invoke-virtual {v12, v11, v11}, Li3;->h(Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    .line 16
    aput-object v11, v10, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_2
    :goto_2
    if-ge v5, v9, :cond_4

    move v1, v8

    :goto_3
    if-ge v1, v4, :cond_3

    .line 17
    invoke-virtual/range {p0 .. p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShadingType4;->p()I

    move-result v2

    invoke-virtual {v0, v2}, Lf40;->c(I)J

    move-result-wide v2

    .line 18
    aget-object v7, v6, v5

    long-to-float v2, v2

    aget-object v3, p11, v1

    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->c()F

    move-result v3

    aget-object v11, p11, v1

    .line 19
    invoke-virtual {v11}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->a()F

    move-result v11

    move-wide/from16 v12, p7

    .line 20
    invoke-static {v2, v12, v13, v3, v11}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->j(FJFF)F

    move-result v2

    aput v2, v7, v1
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :catch_0
    move-exception v0

    .line 21
    const-string v1, "PdfBox-Android"

    const-string v2, "EOF"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return-object v0

    :cond_3
    move-wide/from16 v12, p7

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_4
    move-object/from16 v1, p0

    .line 22
    invoke-virtual {v1, v10, v6}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDMeshBasedShadingType;->l([Landroid/graphics/PointF;[[F)Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;

    move-result-object v0

    return-object v0
.end method
