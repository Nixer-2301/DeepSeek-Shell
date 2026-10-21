.class public Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShadingType4;
.super Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final e(Li3;Lcom/tom_roush/pdfbox/util/Matrix;)Ljava/util/List;
    .locals 23

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    const-string v12, "PdfBox-Android"

    .line 4
    .line 5
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->V:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 6
    .line 7
    iget-object v2, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShading;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 8
    .line 9
    const/4 v3, 0x0

    .line 10
    const/4 v4, -0x1

    .line 11
    invoke-virtual {v2, v0, v3, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 12
    .line 13
    .line 14
    move-result v13

    .line 15
    instance-of v0, v2, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 16
    .line 17
    if-nez v0, :cond_0

    .line 18
    .line 19
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 20
    .line 21
    return-object v0

    .line 22
    :cond_0
    const/4 v14, 0x0

    .line 23
    invoke-super {v1, v14}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->h(I)Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;

    .line 24
    .line 25
    .line 26
    move-result-object v7

    .line 27
    const/4 v15, 0x1

    .line 28
    invoke-super {v1, v15}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->h(I)Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;

    .line 29
    .line 30
    .line 31
    move-result-object v8

    .line 32
    if-eqz v7, :cond_c

    .line 33
    .line 34
    if-eqz v8, :cond_c

    .line 35
    .line 36
    invoke-virtual {v7}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->c()F

    .line 37
    .line 38
    .line 39
    move-result v0

    .line 40
    invoke-virtual {v7}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->a()F

    .line 41
    .line 42
    .line 43
    move-result v4

    .line 44
    invoke-static {v0, v4}, Ljava/lang/Float;->compare(FF)I

    .line 45
    .line 46
    .line 47
    move-result v0

    .line 48
    if-eqz v0, :cond_c

    .line 49
    .line 50
    invoke-virtual {v8}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->c()F

    .line 51
    .line 52
    .line 53
    move-result v0

    .line 54
    invoke-virtual {v8}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->a()F

    .line 55
    .line 56
    .line 57
    move-result v4

    .line 58
    invoke-static {v0, v4}, Ljava/lang/Float;->compare(FF)I

    .line 59
    .line 60
    .line 61
    move-result v0

    .line 62
    if-nez v0, :cond_1

    .line 63
    .line 64
    goto/16 :goto_f

    .line 65
    .line 66
    :cond_1
    invoke-super {v1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->i()I

    .line 67
    .line 68
    .line 69
    move-result v0

    .line 70
    new-array v9, v0, [Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;

    .line 71
    .line 72
    move v4, v14

    .line 73
    :goto_0
    if-ge v4, v0, :cond_3

    .line 74
    .line 75
    add-int/lit8 v5, v4, 0x2

    .line 76
    .line 77
    invoke-super {v1, v5}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->h(I)Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;

    .line 78
    .line 79
    .line 80
    move-result-object v5

    .line 81
    aput-object v5, v9, v4

    .line 82
    .line 83
    if-eqz v5, :cond_2

    .line 84
    .line 85
    add-int/lit8 v4, v4, 0x1

    .line 86
    .line 87
    goto :goto_0

    .line 88
    :cond_2
    const-string v0, "Range missing in shading /Decode entry"

    .line 89
    .line 90
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 91
    .line 92
    .line 93
    return-object v3

    .line 94
    :cond_3
    new-instance v3, Ljava/util/ArrayList;

    .line 95
    .line 96
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 97
    .line 98
    .line 99
    invoke-super {v1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->f()I

    .line 100
    .line 101
    .line 102
    move-result v0

    .line 103
    int-to-double v4, v0

    .line 104
    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    .line 105
    .line 106
    invoke-static {v10, v11, v4, v5}, Ljava/lang/Math;->pow(DD)D

    .line 107
    .line 108
    .line 109
    move-result-wide v4

    .line 110
    double-to-long v4, v4

    .line 111
    const-wide/16 v16, 0x1

    .line 112
    .line 113
    sub-long v4, v4, v16

    .line 114
    .line 115
    invoke-super {v1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->p()I

    .line 116
    .line 117
    .line 118
    move-result v0

    .line 119
    move/from16 v18, v14

    .line 120
    .line 121
    int-to-double v14, v0

    .line 122
    invoke-static {v10, v11, v14, v15}, Ljava/lang/Math;->pow(DD)D

    .line 123
    .line 124
    .line 125
    move-result-wide v10

    .line 126
    double-to-long v10, v10

    .line 127
    sub-long v10, v10, v16

    .line 128
    .line 129
    check-cast v2, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 130
    .line 131
    new-instance v6, Lbe0;

    .line 132
    .line 133
    sget-object v0, Lcom/tom_roush/pdfbox/filter/DecodeOptions;->b:Lcom/tom_roush/pdfbox/filter/DecodeOptions;

    .line 134
    .line 135
    invoke-virtual {v2, v0}, Lcom/tom_roush/pdfbox/cos/COSStream;->Z(Lcom/tom_roush/pdfbox/filter/DecodeOptions;)Lcom/tom_roush/pdfbox/cos/COSInputStream;

    .line 136
    .line 137
    .line 138
    move-result-object v0

    .line 139
    invoke-direct {v6, v0}, Lbe0;-><init>(Ljava/io/InputStream;)V

    .line 140
    .line 141
    .line 142
    :try_start_0
    invoke-virtual {v6, v13}, Lf40;->c(I)J

    .line 143
    .line 144
    .line 145
    move-result-wide v16
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 146
    const-wide/16 v20, 0x3

    .line 147
    .line 148
    and-long v14, v16, v20

    .line 149
    .line 150
    long-to-int v0, v14

    .line 151
    int-to-byte v0, v0

    .line 152
    goto :goto_1

    .line 153
    :catchall_0
    move-exception v0

    .line 154
    move-object v2, v6

    .line 155
    goto/16 :goto_e

    .line 156
    .line 157
    :catch_0
    move-exception v0

    .line 158
    const-wide/16 v20, 0x3

    .line 159
    .line 160
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 161
    .line 162
    .line 163
    move-result-object v2

    .line 164
    invoke-static {v12, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 165
    .line 166
    .line 167
    move/from16 v0, v18

    .line 168
    .line 169
    :goto_1
    move/from16 v14, v18

    .line 170
    .line 171
    :goto_2
    if-nez v14, :cond_b

    .line 172
    .line 173
    if-eqz v0, :cond_8

    .line 174
    .line 175
    const/4 v15, 0x2

    .line 176
    const/4 v2, 0x1

    .line 177
    if-eq v0, v2, :cond_4

    .line 178
    .line 179
    if-eq v0, v15, :cond_4

    .line 180
    .line 181
    :try_start_2
    new-instance v2, Ljava/lang/StringBuilder;

    .line 182
    .line 183
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 184
    .line 185
    .line 186
    const-string v15, "bad flag: "

    .line 187
    .line 188
    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 189
    .line 190
    .line 191
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 192
    .line 193
    .line 194
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 195
    .line 196
    .line 197
    move-result-object v2

    .line 198
    invoke-static {v12, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    .line 200
    .line 201
    goto :goto_3

    .line 202
    :catch_1
    move-object v15, v3

    .line 203
    move-wide v3, v4

    .line 204
    move-object v2, v6

    .line 205
    move-wide v5, v10

    .line 206
    move-object v14, v12

    .line 207
    goto/16 :goto_d

    .line 208
    .line 209
    :cond_4
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 210
    .line 211
    .line 212
    move-result v2

    .line 213
    const/16 v19, 0x1

    .line 214
    .line 215
    add-int/lit8 v2, v2, -0x1

    .line 216
    .line 217
    if-gez v2, :cond_5

    .line 218
    .line 219
    new-instance v2, Ljava/lang/StringBuilder;

    .line 220
    .line 221
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 222
    .line 223
    .line 224
    const-string v15, "broken data stream: "

    .line 225
    .line 226
    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 227
    .line 228
    .line 229
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 230
    .line 231
    .line 232
    move-result v15

    .line 233
    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 234
    .line 235
    .line 236
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 237
    .line 238
    .line 239
    move-result-object v2

    .line 240
    invoke-static {v12, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 241
    .line 242
    .line 243
    :goto_3
    move-object v15, v3

    .line 244
    move-wide v3, v4

    .line 245
    move-object v2, v6

    .line 246
    move-wide v5, v10

    .line 247
    move/from16 v17, v14

    .line 248
    .line 249
    move-object v14, v12

    .line 250
    goto/16 :goto_a

    .line 251
    .line 252
    :cond_5
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 253
    .line 254
    .line 255
    move-result-object v2

    .line 256
    check-cast v2, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;
    :try_end_2
    .catch Ljava/io/EOFException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 257
    .line 258
    move-object/from16 v22, v12

    .line 259
    .line 260
    move/from16 v17, v14

    .line 261
    .line 262
    move/from16 v16, v15

    .line 263
    .line 264
    move-object v14, v2

    .line 265
    move-object v15, v3

    .line 266
    move-wide v3, v4

    .line 267
    move-object v2, v6

    .line 268
    move-wide v5, v10

    .line 269
    move-object/from16 v11, p1

    .line 270
    .line 271
    move-object/from16 v10, p2

    .line 272
    .line 273
    :try_start_3
    invoke-virtual/range {v1 .. v11}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->k(Lbe0;JJLcom/tom_roush/pdfbox/pdmodel/common/PDRange;Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;[Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;Lcom/tom_roush/pdfbox/util/Matrix;Li3;)Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;

    .line 274
    .line 275
    .line 276
    move-result-object v12

    .line 277
    const/4 v1, 0x1

    .line 278
    if-ne v0, v1, :cond_6

    .line 279
    .line 280
    iget-object v10, v14, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;->a:[Landroid/graphics/PointF;

    .line 281
    .line 282
    aget-object v10, v10, v1

    .line 283
    .line 284
    goto :goto_4

    .line 285
    :catchall_1
    move-exception v0

    .line 286
    goto/16 :goto_e

    .line 287
    .line 288
    :catch_2
    move-object/from16 v14, v22

    .line 289
    .line 290
    goto/16 :goto_d

    .line 291
    .line 292
    :cond_6
    iget-object v1, v14, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;->a:[Landroid/graphics/PointF;

    .line 293
    .line 294
    aget-object v10, v1, v18

    .line 295
    .line 296
    :goto_4
    iget-object v1, v14, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;->a:[Landroid/graphics/PointF;

    .line 297
    .line 298
    aget-object v1, v1, v16

    .line 299
    .line 300
    iget-object v11, v12, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;->a:Landroid/graphics/PointF;

    .line 301
    .line 302
    filled-new-array {v10, v1, v11}, [Landroid/graphics/PointF;

    .line 303
    .line 304
    .line 305
    move-result-object v1
    :try_end_3
    .catch Ljava/io/EOFException; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 306
    iget-object v10, v14, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;->b:[[F

    .line 307
    .line 308
    const/4 v14, 0x1

    .line 309
    if-ne v0, v14, :cond_7

    .line 310
    .line 311
    :try_start_4
    aget-object v11, v10, v14

    .line 312
    .line 313
    goto :goto_5

    .line 314
    :cond_7
    aget-object v11, v10, v18

    .line 315
    .line 316
    :goto_5
    aget-object v10, v10, v16

    .line 317
    .line 318
    iget-object v12, v12, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;->b:[F

    .line 319
    .line 320
    filled-new-array {v11, v10, v12}, [[F

    .line 321
    .line 322
    .line 323
    move-result-object v10

    .line 324
    new-instance v11, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;

    .line 325
    .line 326
    invoke-direct {v11, v1, v10}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;-><init>([Landroid/graphics/PointF;[[F)V

    .line 327
    .line 328
    .line 329
    invoke-virtual {v15, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 330
    .line 331
    .line 332
    invoke-virtual {v2, v13}, Lf40;->c(I)J

    .line 333
    .line 334
    .line 335
    move-result-wide v0

    .line 336
    and-long v0, v0, v20

    .line 337
    .line 338
    long-to-int v0, v0

    .line 339
    int-to-byte v0, v0

    .line 340
    move-object/from16 v14, v22

    .line 341
    .line 342
    goto/16 :goto_a

    .line 343
    .line 344
    :cond_8
    move-object v15, v3

    .line 345
    move-wide v3, v4

    .line 346
    move-object v2, v6

    .line 347
    move-wide v5, v10

    .line 348
    move-object/from16 v22, v12

    .line 349
    .line 350
    move/from16 v17, v14

    .line 351
    .line 352
    const/4 v14, 0x1

    .line 353
    move-object/from16 v11, p1

    .line 354
    .line 355
    move-object/from16 v10, p2

    .line 356
    .line 357
    invoke-virtual/range {v1 .. v11}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->k(Lbe0;JJLcom/tom_roush/pdfbox/pdmodel/common/PDRange;Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;[Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;Lcom/tom_roush/pdfbox/util/Matrix;Li3;)Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;

    .line 358
    .line 359
    .line 360
    move-result-object v12

    .line 361
    invoke-virtual {v2, v13}, Lf40;->c(I)J

    .line 362
    .line 363
    .line 364
    move-result-wide v0
    :try_end_4
    .catch Ljava/io/EOFException; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 365
    and-long v0, v0, v20

    .line 366
    .line 367
    long-to-int v0, v0

    .line 368
    int-to-byte v0, v0

    .line 369
    const-string v1, "bad triangle: "

    .line 370
    .line 371
    if-eqz v0, :cond_9

    .line 372
    .line 373
    :try_start_5
    new-instance v10, Ljava/lang/StringBuilder;

    .line 374
    .line 375
    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    .line 376
    .line 377
    .line 378
    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 379
    .line 380
    .line 381
    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 382
    .line 383
    .line 384
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 385
    .line 386
    .line 387
    move-result-object v10
    :try_end_5
    .catch Ljava/io/EOFException; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 388
    move-object/from16 v11, v22

    .line 389
    .line 390
    :try_start_6
    invoke-static {v11, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catch Ljava/io/EOFException; {:try_start_6 .. :try_end_6} :catch_3
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 391
    .line 392
    .line 393
    move-object v14, v11

    .line 394
    move-object/from16 v10, p2

    .line 395
    .line 396
    move-object/from16 v22, v12

    .line 397
    .line 398
    move-object/from16 v16, v15

    .line 399
    .line 400
    move-object/from16 v11, p1

    .line 401
    .line 402
    move-object v15, v1

    .line 403
    :goto_6
    move-object/from16 v1, p0

    .line 404
    .line 405
    goto :goto_7

    .line 406
    :catch_3
    move-object v14, v11

    .line 407
    goto/16 :goto_d

    .line 408
    .line 409
    :cond_9
    move-object/from16 v14, v22

    .line 410
    .line 411
    move-object/from16 v11, p1

    .line 412
    .line 413
    move-object/from16 v10, p2

    .line 414
    .line 415
    move-object/from16 v16, v15

    .line 416
    .line 417
    move-object v15, v1

    .line 418
    move-object/from16 v22, v12

    .line 419
    .line 420
    goto :goto_6

    .line 421
    :goto_7
    :try_start_7
    invoke-virtual/range {v1 .. v11}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->k(Lbe0;JJLcom/tom_roush/pdfbox/pdmodel/common/PDRange;Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;[Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;Lcom/tom_roush/pdfbox/util/Matrix;Li3;)Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;

    .line 422
    .line 423
    .line 424
    move-result-object v12

    .line 425
    invoke-virtual {v2, v13}, Lf40;->c(I)J
    :try_end_7
    .catch Ljava/io/EOFException; {:try_start_7 .. :try_end_7} :catch_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 426
    .line 427
    .line 428
    if-eqz v0, :cond_a

    .line 429
    .line 430
    :try_start_8
    new-instance v1, Ljava/lang/StringBuilder;

    .line 431
    .line 432
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 433
    .line 434
    .line 435
    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 436
    .line 437
    .line 438
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 439
    .line 440
    .line 441
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 442
    .line 443
    .line 444
    move-result-object v1

    .line 445
    invoke-static {v14, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8
    .catch Ljava/io/EOFException; {:try_start_8 .. :try_end_8} :catch_4
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 446
    .line 447
    .line 448
    :cond_a
    move-object/from16 v1, p0

    .line 449
    .line 450
    move-object/from16 v11, p1

    .line 451
    .line 452
    move-object/from16 v10, p2

    .line 453
    .line 454
    goto :goto_9

    .line 455
    :catch_4
    :goto_8
    move-object/from16 v15, v16

    .line 456
    .line 457
    goto :goto_d

    .line 458
    :goto_9
    :try_start_9
    invoke-virtual/range {v1 .. v11}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->k(Lbe0;JJLcom/tom_roush/pdfbox/pdmodel/common/PDRange;Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;[Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;Lcom/tom_roush/pdfbox/util/Matrix;Li3;)Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;

    .line 459
    .line 460
    .line 461
    move-result-object v15

    .line 462
    move-object/from16 v1, v22

    .line 463
    .line 464
    iget-object v10, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;->a:Landroid/graphics/PointF;

    .line 465
    .line 466
    iget-object v11, v12, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;->a:Landroid/graphics/PointF;
    :try_end_9
    .catch Ljava/io/EOFException; {:try_start_9 .. :try_end_9} :catch_7
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 467
    .line 468
    move/from16 v22, v0

    .line 469
    .line 470
    :try_start_a
    iget-object v0, v15, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;->a:Landroid/graphics/PointF;

    .line 471
    .line 472
    filled-new-array {v10, v11, v0}, [Landroid/graphics/PointF;

    .line 473
    .line 474
    .line 475
    move-result-object v0

    .line 476
    iget-object v1, v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;->b:[F

    .line 477
    .line 478
    iget-object v10, v12, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;->b:[F

    .line 479
    .line 480
    iget-object v11, v15, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;->b:[F

    .line 481
    .line 482
    filled-new-array {v1, v10, v11}, [[F

    .line 483
    .line 484
    .line 485
    move-result-object v1

    .line 486
    new-instance v10, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;

    .line 487
    .line 488
    invoke-direct {v10, v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;-><init>([Landroid/graphics/PointF;[[F)V
    :try_end_a
    .catch Ljava/io/EOFException; {:try_start_a .. :try_end_a} :catch_6
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 489
    .line 490
    .line 491
    move-object/from16 v15, v16

    .line 492
    .line 493
    :try_start_b
    invoke-virtual {v15, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 494
    .line 495
    .line 496
    invoke-virtual {v2, v13}, Lf40;->c(I)J

    .line 497
    .line 498
    .line 499
    move-result-wide v0
    :try_end_b
    .catch Ljava/io/EOFException; {:try_start_b .. :try_end_b} :catch_5
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .line 500
    and-long v0, v0, v20

    .line 501
    .line 502
    long-to-int v0, v0

    .line 503
    int-to-byte v0, v0

    .line 504
    :goto_a
    move-object/from16 v1, p0

    .line 505
    .line 506
    move-wide v10, v5

    .line 507
    move-object v12, v14

    .line 508
    move/from16 v14, v17

    .line 509
    .line 510
    :goto_b
    move-object v6, v2

    .line 511
    move-wide v4, v3

    .line 512
    move-object v3, v15

    .line 513
    goto/16 :goto_2

    .line 514
    .line 515
    :catch_5
    :goto_c
    move/from16 v0, v22

    .line 516
    .line 517
    goto :goto_d

    .line 518
    :catch_6
    move-object/from16 v15, v16

    .line 519
    .line 520
    goto :goto_c

    .line 521
    :catch_7
    move/from16 v22, v0

    .line 522
    .line 523
    goto :goto_8

    .line 524
    :goto_d
    move-object/from16 v1, p0

    .line 525
    .line 526
    move-wide v10, v5

    .line 527
    move-object v12, v14

    .line 528
    const/4 v14, 0x1

    .line 529
    goto :goto_b

    .line 530
    :cond_b
    move-object v15, v3

    .line 531
    move-object v2, v6

    .line 532
    invoke-virtual {v2}, Lbe0;->close()V

    .line 533
    .line 534
    .line 535
    return-object v15

    .line 536
    :goto_e
    invoke-virtual {v2}, Lbe0;->close()V

    .line 537
    .line 538
    .line 539
    throw v0

    .line 540
    :cond_c
    :goto_f
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 541
    .line 542
    return-object v0
.end method
