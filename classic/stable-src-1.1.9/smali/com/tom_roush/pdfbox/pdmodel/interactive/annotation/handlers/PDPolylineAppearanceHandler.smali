.class public Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDPolylineAppearanceHandler;
.super Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final a()V
    .locals 28

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    const-string v1, "None"

    .line 4
    .line 5
    iget-object v2, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->a:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;

    .line 6
    .line 7
    check-cast v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;

    .line 8
    .line 9
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->k()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 10
    .line 11
    .line 12
    move-result-object v3

    .line 13
    if-nez v3, :cond_0

    .line 14
    .line 15
    goto/16 :goto_d

    .line 16
    .line 17
    :cond_0
    iget-object v4, v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 18
    .line 19
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->g5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 20
    .line 21
    invoke-virtual {v4, v5}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 22
    .line 23
    .line 24
    move-result-object v4

    .line 25
    instance-of v5, v4, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 26
    .line 27
    if-eqz v5, :cond_1

    .line 28
    .line 29
    check-cast v4, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 30
    .line 31
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/cos/COSArray;->G()[F

    .line 32
    .line 33
    .line 34
    move-result-object v4

    .line 35
    goto :goto_0

    .line 36
    :cond_1
    const/4 v4, 0x0

    .line 37
    :goto_0
    if-eqz v4, :cond_10

    .line 38
    .line 39
    array-length v5, v4

    .line 40
    const/4 v7, 0x4

    .line 41
    if-ge v5, v7, :cond_2

    .line 42
    .line 43
    goto/16 :goto_d

    .line 44
    .line 45
    :cond_2
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->s()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;

    .line 46
    .line 47
    .line 48
    move-result-object v5

    .line 49
    invoke-static {v2, v5}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->a(Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;)Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;

    .line 50
    .line 51
    .line 52
    move-result-object v5

    .line 53
    sget-object v8, Lcom/tom_roush/pdfbox/cos/COSName;->e0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 54
    .line 55
    invoke-virtual {v2, v8}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->h(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 56
    .line 57
    .line 58
    move-result-object v8

    .line 59
    if-eqz v8, :cond_10

    .line 60
    .line 61
    invoke-virtual {v8}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;->a()[F

    .line 62
    .line 63
    .line 64
    move-result-object v9

    .line 65
    array-length v9, v9

    .line 66
    if-eqz v9, :cond_10

    .line 67
    .line 68
    iget v9, v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 69
    .line 70
    const/4 v10, 0x0

    .line 71
    invoke-static {v9, v10}, Ljava/lang/Float;->compare(FF)I

    .line 72
    .line 73
    .line 74
    move-result v9

    .line 75
    if-nez v9, :cond_3

    .line 76
    .line 77
    goto/16 :goto_d

    .line 78
    .line 79
    :cond_3
    const/4 v9, 0x1

    .line 80
    const v11, 0x7f7fffff    # Float.MAX_VALUE

    .line 81
    .line 82
    .line 83
    const/4 v12, 0x0

    .line 84
    move v13, v11

    .line 85
    move v14, v13

    .line 86
    move v15, v12

    .line 87
    move v11, v9

    .line 88
    :goto_1
    array-length v6, v4

    .line 89
    const/16 v16, 0x2

    .line 90
    .line 91
    div-int/lit8 v6, v6, 0x2

    .line 92
    .line 93
    const/16 v17, 0x1

    .line 94
    .line 95
    if-ge v15, v6, :cond_4

    .line 96
    .line 97
    mul-int/lit8 v6, v15, 0x2

    .line 98
    .line 99
    move/from16 v18, v7

    .line 100
    .line 101
    aget v7, v4, v6

    .line 102
    .line 103
    add-int/lit8 v6, v6, 0x1

    .line 104
    .line 105
    aget v6, v4, v6

    .line 106
    .line 107
    invoke-static {v13, v7}, Ljava/lang/Math;->min(FF)F

    .line 108
    .line 109
    .line 110
    move-result v13

    .line 111
    invoke-static {v14, v6}, Ljava/lang/Math;->min(FF)F

    .line 112
    .line 113
    .line 114
    move-result v14

    .line 115
    invoke-static {v9, v7}, Ljava/lang/Math;->max(FF)F

    .line 116
    .line 117
    .line 118
    move-result v9

    .line 119
    invoke-static {v11, v6}, Ljava/lang/Math;->max(FF)F

    .line 120
    .line 121
    .line 122
    move-result v11

    .line 123
    add-int/lit8 v15, v15, 0x1

    .line 124
    .line 125
    move/from16 v7, v18

    .line 126
    .line 127
    goto :goto_1

    .line 128
    :cond_4
    move/from16 v18, v7

    .line 129
    .line 130
    iget v6, v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 131
    .line 132
    const/high16 v7, 0x41200000    # 10.0f

    .line 133
    .line 134
    mul-float/2addr v6, v7

    .line 135
    sub-float/2addr v13, v6

    .line 136
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 137
    .line 138
    .line 139
    move-result v6

    .line 140
    invoke-static {v13, v6}, Ljava/lang/Math;->min(FF)F

    .line 141
    .line 142
    .line 143
    move-result v6

    .line 144
    invoke-virtual {v3, v6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->k(F)V

    .line 145
    .line 146
    .line 147
    iget v6, v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 148
    .line 149
    mul-float/2addr v6, v7

    .line 150
    sub-float/2addr v14, v6

    .line 151
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 152
    .line 153
    .line 154
    move-result v6

    .line 155
    invoke-static {v14, v6}, Ljava/lang/Math;->min(FF)F

    .line 156
    .line 157
    .line 158
    move-result v6

    .line 159
    invoke-virtual {v3, v6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->l(F)V

    .line 160
    .line 161
    .line 162
    iget v6, v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 163
    .line 164
    mul-float/2addr v6, v7

    .line 165
    add-float/2addr v6, v9

    .line 166
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->h()F

    .line 167
    .line 168
    .line 169
    move-result v9

    .line 170
    invoke-static {v6, v9}, Ljava/lang/Math;->max(FF)F

    .line 171
    .line 172
    .line 173
    move-result v6

    .line 174
    invoke-virtual {v3, v6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->o(F)V

    .line 175
    .line 176
    .line 177
    iget v6, v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 178
    .line 179
    mul-float/2addr v6, v7

    .line 180
    add-float/2addr v6, v11

    .line 181
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    .line 182
    .line 183
    .line 184
    move-result v7

    .line 185
    invoke-static {v6, v7}, Ljava/lang/Math;->max(FF)F

    .line 186
    .line 187
    .line 188
    move-result v6

    .line 189
    invoke-virtual {v3, v6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->q(F)V

    .line 190
    .line 191
    .line 192
    invoke-virtual {v2, v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->o(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V

    .line 193
    .line 194
    .line 195
    :try_start_0
    invoke-virtual {v0, v12}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->i(Z)Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;

    .line 196
    .line 197
    .line 198
    move-result-object v6
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 199
    :try_start_1
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->B()Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 200
    .line 201
    .line 202
    move-result-object v0

    .line 203
    invoke-virtual {v6, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->Q(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;)Z

    .line 204
    .line 205
    .line 206
    move-result v25

    .line 207
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->t()F

    .line 208
    .line 209
    .line 210
    move-result v0

    .line 211
    invoke-static {v6, v0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->l(Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;F)V

    .line 212
    .line 213
    .line 214
    invoke-virtual {v6, v8}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->S(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;)Z

    .line 215
    .line 216
    .line 217
    move-result v24

    .line 218
    iget-object v0, v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->a:[F
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 219
    .line 220
    if-eqz v0, :cond_5

    .line 221
    .line 222
    :try_start_2
    invoke-virtual {v6, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->K([F)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 223
    .line 224
    .line 225
    goto :goto_2

    .line 226
    :catchall_0
    move-exception v0

    .line 227
    goto/16 :goto_c

    .line 228
    .line 229
    :catch_0
    move-exception v0

    .line 230
    goto/16 :goto_b

    .line 231
    .line 232
    :cond_5
    :goto_2
    :try_start_3
    iget v0, v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 233
    .line 234
    invoke-virtual {v6, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->M(F)V

    .line 235
    .line 236
    .line 237
    move v0, v12

    .line 238
    :goto_3
    array-length v3, v4

    .line 239
    div-int/lit8 v3, v3, 0x2
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 240
    .line 241
    const/4 v7, 0x3

    .line 242
    if-ge v0, v3, :cond_b

    .line 243
    .line 244
    mul-int/lit8 v3, v0, 0x2

    .line 245
    .line 246
    :try_start_4
    aget v8, v4, v3

    .line 247
    .line 248
    add-int/lit8 v3, v3, 0x1

    .line 249
    .line 250
    aget v3, v4, v3
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 251
    .line 252
    sget-object v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->c:Ljava/util/Set;

    .line 253
    .line 254
    const-wide/high16 v13, 0x4000000000000000L    # 2.0

    .line 255
    .line 256
    if-nez v0, :cond_8

    .line 257
    .line 258
    :try_start_5
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->E()Ljava/lang/String;

    .line 259
    .line 260
    .line 261
    move-result-object v11

    .line 262
    invoke-interface {v9, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 263
    .line 264
    .line 265
    move-result v9

    .line 266
    if-eqz v9, :cond_6

    .line 267
    .line 268
    aget v9, v4, v16

    .line 269
    .line 270
    aget v7, v4, v7

    .line 271
    .line 272
    sub-float v11, v8, v9

    .line 273
    .line 274
    float-to-double v10, v11

    .line 275
    invoke-static {v10, v11, v13, v14}, Ljava/lang/Math;->pow(DD)D

    .line 276
    .line 277
    .line 278
    move-result-wide v10

    .line 279
    move/from16 v19, v12

    .line 280
    .line 281
    sub-float v12, v3, v7

    .line 282
    .line 283
    move-object/from16 v27, v2

    .line 284
    .line 285
    move/from16 p0, v3

    .line 286
    .line 287
    float-to-double v2, v12

    .line 288
    invoke-static {v2, v3, v13, v14}, Ljava/lang/Math;->pow(DD)D

    .line 289
    .line 290
    .line 291
    move-result-wide v2

    .line 292
    add-double/2addr v10, v2

    .line 293
    invoke-static {v10, v11}, Ljava/lang/Math;->sqrt(D)D

    .line 294
    .line 295
    .line 296
    move-result-wide v2

    .line 297
    double-to-float v2, v2

    .line 298
    const/4 v15, 0x0

    .line 299
    invoke-static {v2, v15}, Ljava/lang/Float;->compare(FF)I

    .line 300
    .line 301
    .line 302
    move-result v3

    .line 303
    if-eqz v3, :cond_7

    .line 304
    .line 305
    sub-float/2addr v9, v8

    .line 306
    div-float/2addr v9, v2

    .line 307
    iget v3, v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 308
    .line 309
    mul-float/2addr v9, v3

    .line 310
    add-float/2addr v8, v9

    .line 311
    sub-float v7, v7, p0

    .line 312
    .line 313
    div-float/2addr v7, v2

    .line 314
    mul-float/2addr v7, v3

    .line 315
    add-float v3, v7, p0

    .line 316
    .line 317
    goto :goto_4

    .line 318
    :cond_6
    move-object/from16 v27, v2

    .line 319
    .line 320
    move/from16 p0, v3

    .line 321
    .line 322
    move/from16 v19, v12

    .line 323
    .line 324
    :cond_7
    move/from16 v3, p0

    .line 325
    .line 326
    :goto_4
    invoke-virtual {v6, v8, v3}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->n(FF)V

    .line 327
    .line 328
    .line 329
    const/4 v15, 0x0

    .line 330
    goto :goto_6

    .line 331
    :cond_8
    move-object/from16 v27, v2

    .line 332
    .line 333
    move/from16 p0, v3

    .line 334
    .line 335
    move/from16 v19, v12

    .line 336
    .line 337
    array-length v2, v4

    .line 338
    div-int/lit8 v2, v2, 0x2

    .line 339
    .line 340
    add-int/lit8 v2, v2, -0x1

    .line 341
    .line 342
    if-ne v0, v2, :cond_9

    .line 343
    .line 344
    invoke-virtual/range {v27 .. v27}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->z()Ljava/lang/String;

    .line 345
    .line 346
    .line 347
    move-result-object v2

    .line 348
    invoke-interface {v9, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 349
    .line 350
    .line 351
    move-result v2

    .line 352
    if-eqz v2, :cond_9

    .line 353
    .line 354
    array-length v2, v4

    .line 355
    add-int/lit8 v2, v2, -0x4

    .line 356
    .line 357
    aget v2, v4, v2

    .line 358
    .line 359
    array-length v3, v4

    .line 360
    sub-int/2addr v3, v7

    .line 361
    aget v3, v4, v3

    .line 362
    .line 363
    sub-float v7, v2, v8

    .line 364
    .line 365
    float-to-double v9, v7

    .line 366
    invoke-static {v9, v10, v13, v14}, Ljava/lang/Math;->pow(DD)D

    .line 367
    .line 368
    .line 369
    move-result-wide v9

    .line 370
    sub-float v7, v3, p0

    .line 371
    .line 372
    float-to-double v11, v7

    .line 373
    invoke-static {v11, v12, v13, v14}, Ljava/lang/Math;->pow(DD)D

    .line 374
    .line 375
    .line 376
    move-result-wide v11

    .line 377
    add-double/2addr v9, v11

    .line 378
    invoke-static {v9, v10}, Ljava/lang/Math;->sqrt(D)D

    .line 379
    .line 380
    .line 381
    move-result-wide v9

    .line 382
    double-to-float v7, v9

    .line 383
    const/4 v15, 0x0

    .line 384
    invoke-static {v7, v15}, Ljava/lang/Float;->compare(FF)I

    .line 385
    .line 386
    .line 387
    move-result v9

    .line 388
    if-eqz v9, :cond_a

    .line 389
    .line 390
    sub-float v2, v8, v2

    .line 391
    .line 392
    div-float/2addr v2, v7

    .line 393
    iget v9, v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 394
    .line 395
    mul-float/2addr v2, v9

    .line 396
    sub-float/2addr v8, v2

    .line 397
    sub-float v3, p0, v3

    .line 398
    .line 399
    div-float/2addr v3, v7

    .line 400
    mul-float/2addr v3, v9

    .line 401
    sub-float v3, p0, v3

    .line 402
    .line 403
    goto :goto_5

    .line 404
    :cond_9
    const/4 v15, 0x0

    .line 405
    :cond_a
    move/from16 v3, p0

    .line 406
    .line 407
    :goto_5
    invoke-virtual {v6, v8, v3}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->m(FF)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 408
    .line 409
    .line 410
    :goto_6
    add-int/lit8 v0, v0, 0x1

    .line 411
    .line 412
    move v10, v15

    .line 413
    move/from16 v12, v19

    .line 414
    .line 415
    move-object/from16 v2, v27

    .line 416
    .line 417
    goto/16 :goto_3

    .line 418
    .line 419
    :cond_b
    move-object/from16 v27, v2

    .line 420
    .line 421
    move/from16 v19, v12

    .line 422
    .line 423
    :try_start_6
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->p()V

    .line 424
    .line 425
    .line 426
    invoke-virtual/range {v27 .. v27}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->E()Ljava/lang/String;

    .line 427
    .line 428
    .line 429
    move-result-object v0

    .line 430
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 431
    .line 432
    .line 433
    move-result v0
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 434
    sget-object v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->f:Ljava/util/Set;

    .line 435
    .line 436
    if-nez v0, :cond_d

    .line 437
    .line 438
    :try_start_7
    aget v0, v4, v16

    .line 439
    .line 440
    aget v3, v4, v7

    .line 441
    .line 442
    aget v8, v4, v19

    .line 443
    .line 444
    aget v9, v4, v17

    .line 445
    .line 446
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->F()V

    .line 447
    .line 448
    .line 449
    invoke-virtual/range {v27 .. v27}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->E()Ljava/lang/String;

    .line 450
    .line 451
    .line 452
    move-result-object v10

    .line 453
    invoke-interface {v2, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 454
    .line 455
    .line 456
    move-result v10

    .line 457
    if-eqz v10, :cond_c

    .line 458
    .line 459
    sub-float/2addr v3, v9

    .line 460
    float-to-double v10, v3

    .line 461
    sub-float/2addr v0, v8

    .line 462
    float-to-double v12, v0

    .line 463
    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->atan2(DD)D

    .line 464
    .line 465
    .line 466
    move-result-wide v10

    .line 467
    invoke-static {v10, v11, v8, v9}, Lcom/tom_roush/pdfbox/util/Matrix;->e(DFF)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 468
    .line 469
    .line 470
    move-result-object v0

    .line 471
    invoke-virtual {v6, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->U(Lcom/tom_roush/pdfbox/util/Matrix;)V

    .line 472
    .line 473
    .line 474
    goto :goto_7

    .line 475
    :cond_c
    invoke-static {v8, v9}, Lcom/tom_roush/pdfbox/util/Matrix;->i(FF)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 476
    .line 477
    .line 478
    move-result-object v0

    .line 479
    invoke-virtual {v6, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->U(Lcom/tom_roush/pdfbox/util/Matrix;)V

    .line 480
    .line 481
    .line 482
    :goto_7
    invoke-virtual/range {v27 .. v27}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->E()Ljava/lang/String;

    .line 483
    .line 484
    .line 485
    move-result-object v19

    .line 486
    iget v0, v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 487
    .line 488
    const/16 v26, 0x0

    .line 489
    .line 490
    const/16 v21, 0x0

    .line 491
    .line 492
    const/16 v22, 0x0

    .line 493
    .line 494
    move/from16 v23, v0

    .line 495
    .line 496
    move-object/from16 v20, v6

    .line 497
    .line 498
    :try_start_8
    invoke-static/range {v19 .. v26}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->g(Ljava/lang/String;Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;FFFZZZ)V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_1
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 499
    .line 500
    .line 501
    :try_start_9
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->E()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 502
    .line 503
    .line 504
    goto :goto_8

    .line 505
    :catchall_1
    move-exception v0

    .line 506
    move-object/from16 v6, v20

    .line 507
    .line 508
    goto/16 :goto_c

    .line 509
    .line 510
    :catch_1
    move-exception v0

    .line 511
    move-object/from16 v6, v20

    .line 512
    .line 513
    goto :goto_b

    .line 514
    :cond_d
    :goto_8
    :try_start_a
    invoke-virtual/range {v27 .. v27}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->z()Ljava/lang/String;

    .line 515
    .line 516
    .line 517
    move-result-object v0

    .line 518
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 519
    .line 520
    .line 521
    move-result v0

    .line 522
    if-nez v0, :cond_f

    .line 523
    .line 524
    array-length v0, v4

    .line 525
    add-int/lit8 v0, v0, -0x4

    .line 526
    .line 527
    aget v0, v4, v0

    .line 528
    .line 529
    array-length v1, v4

    .line 530
    sub-int/2addr v1, v7

    .line 531
    aget v1, v4, v1

    .line 532
    .line 533
    array-length v3, v4

    .line 534
    add-int/lit8 v3, v3, -0x2

    .line 535
    .line 536
    aget v3, v4, v3

    .line 537
    .line 538
    array-length v7, v4

    .line 539
    add-int/lit8 v7, v7, -0x1

    .line 540
    .line 541
    aget v4, v4, v7

    .line 542
    .line 543
    invoke-virtual/range {v27 .. v27}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->z()Ljava/lang/String;

    .line 544
    .line 545
    .line 546
    move-result-object v7

    .line 547
    invoke-interface {v2, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 548
    .line 549
    .line 550
    move-result v2
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_2
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 551
    if-eqz v2, :cond_e

    .line 552
    .line 553
    sub-float v1, v4, v1

    .line 554
    .line 555
    float-to-double v1, v1

    .line 556
    sub-float v0, v3, v0

    .line 557
    .line 558
    float-to-double v7, v0

    .line 559
    :try_start_b
    invoke-static {v1, v2, v7, v8}, Ljava/lang/Math;->atan2(DD)D

    .line 560
    .line 561
    .line 562
    move-result-wide v0

    .line 563
    invoke-static {v0, v1, v3, v4}, Lcom/tom_roush/pdfbox/util/Matrix;->e(DFF)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 564
    .line 565
    .line 566
    move-result-object v0

    .line 567
    invoke-virtual {v6, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->U(Lcom/tom_roush/pdfbox/util/Matrix;)V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_0
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 568
    .line 569
    .line 570
    goto :goto_9

    .line 571
    :cond_e
    :try_start_c
    invoke-static {v3, v4}, Lcom/tom_roush/pdfbox/util/Matrix;->i(FF)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 572
    .line 573
    .line 574
    move-result-object v0

    .line 575
    invoke-virtual {v6, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->U(Lcom/tom_roush/pdfbox/util/Matrix;)V

    .line 576
    .line 577
    .line 578
    :goto_9
    invoke-virtual/range {v27 .. v27}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->z()Ljava/lang/String;

    .line 579
    .line 580
    .line 581
    move-result-object v19

    .line 582
    iget v0, v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_2
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    .line 583
    .line 584
    const/16 v26, 0x1

    .line 585
    .line 586
    const/16 v21, 0x0

    .line 587
    .line 588
    const/16 v22, 0x0

    .line 589
    .line 590
    move/from16 v23, v0

    .line 591
    .line 592
    move-object/from16 v20, v6

    .line 593
    .line 594
    :try_start_d
    invoke-static/range {v19 .. v26}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->g(Ljava/lang/String;Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;FFFZZZ)V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_1
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    .line 595
    .line 596
    .line 597
    goto :goto_a

    .line 598
    :catchall_2
    move-exception v0

    .line 599
    move-object/from16 v20, v6

    .line 600
    .line 601
    goto :goto_c

    .line 602
    :catch_2
    move-exception v0

    .line 603
    move-object/from16 v20, v6

    .line 604
    .line 605
    goto :goto_b

    .line 606
    :cond_f
    move-object/from16 v20, v6

    .line 607
    .line 608
    :goto_a
    invoke-static/range {v20 .. v20}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 609
    .line 610
    .line 611
    return-void

    .line 612
    :catchall_3
    move-exception v0

    .line 613
    const/4 v6, 0x0

    .line 614
    goto :goto_c

    .line 615
    :catch_3
    move-exception v0

    .line 616
    const/4 v6, 0x0

    .line 617
    :goto_b
    :try_start_e
    const-string v1, "PdfBox-Android"

    .line 618
    .line 619
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 620
    .line 621
    .line 622
    move-result-object v2

    .line 623
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_0

    .line 624
    .line 625
    .line 626
    invoke-static {v6}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 627
    .line 628
    .line 629
    return-void

    .line 630
    :goto_c
    invoke-static {v6}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 631
    .line 632
    .line 633
    throw v0

    .line 634
    :cond_10
    :goto_d
    return-void
.end method
