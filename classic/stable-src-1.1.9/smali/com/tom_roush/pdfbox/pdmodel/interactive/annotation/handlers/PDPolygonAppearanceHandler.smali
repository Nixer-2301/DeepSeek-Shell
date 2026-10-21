.class public Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDPolygonAppearanceHandler;
.super Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final a()V
    .locals 26

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->a:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;

    .line 4
    .line 5
    move-object v2, v1

    .line 6
    check-cast v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;

    .line 7
    .line 8
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->s()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;

    .line 9
    .line 10
    .line 11
    move-result-object v3

    .line 12
    const/4 v4, 0x3

    .line 13
    const/4 v5, 0x2

    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;->c()F

    .line 17
    .line 18
    .line 19
    move-result v3

    .line 20
    goto :goto_0

    .line 21
    :cond_0
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->f()Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 22
    .line 23
    .line 24
    move-result-object v3

    .line 25
    iget-object v6, v3, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 26
    .line 27
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 28
    .line 29
    .line 30
    move-result v6

    .line 31
    if-lt v6, v4, :cond_1

    .line 32
    .line 33
    invoke-virtual {v3, v5}, Lcom/tom_roush/pdfbox/cos/COSArray;->C(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 34
    .line 35
    .line 36
    move-result-object v3

    .line 37
    instance-of v6, v3, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 38
    .line 39
    if-eqz v6, :cond_1

    .line 40
    .line 41
    check-cast v3, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 42
    .line 43
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 44
    .line 45
    .line 46
    move-result v3

    .line 47
    goto :goto_0

    .line 48
    :cond_1
    const/high16 v3, 0x3f800000    # 1.0f

    .line 49
    .line 50
    :goto_0
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->k()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 51
    .line 52
    .line 53
    move-result-object v6

    .line 54
    iget-object v7, v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 55
    .line 56
    if-nez v6, :cond_2

    .line 57
    .line 58
    goto/16 :goto_6

    .line 59
    .line 60
    :cond_2
    sget-object v8, Lcom/tom_roush/pdfbox/cos/COSName;->Q3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 61
    .line 62
    invoke-virtual {v7, v8}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 63
    .line 64
    .line 65
    move-result-object v8

    .line 66
    instance-of v9, v8, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 67
    .line 68
    const/4 v11, 0x0

    .line 69
    if-eqz v9, :cond_4

    .line 70
    .line 71
    check-cast v8, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 72
    .line 73
    iget-object v9, v8, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 74
    .line 75
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    .line 76
    .line 77
    .line 78
    move-result v12

    .line 79
    new-array v12, v12, [[F

    .line 80
    .line 81
    move v13, v11

    .line 82
    :goto_1
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    .line 83
    .line 84
    .line 85
    move-result v14

    .line 86
    if-ge v13, v14, :cond_5

    .line 87
    .line 88
    invoke-virtual {v8, v13}, Lcom/tom_roush/pdfbox/cos/COSArray;->C(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 89
    .line 90
    .line 91
    move-result-object v14

    .line 92
    instance-of v15, v14, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 93
    .line 94
    if-eqz v15, :cond_3

    .line 95
    .line 96
    check-cast v14, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 97
    .line 98
    invoke-virtual {v14}, Lcom/tom_roush/pdfbox/cos/COSArray;->G()[F

    .line 99
    .line 100
    .line 101
    move-result-object v14

    .line 102
    aput-object v14, v12, v13

    .line 103
    .line 104
    goto :goto_2

    .line 105
    :cond_3
    new-array v14, v11, [F

    .line 106
    .line 107
    aput-object v14, v12, v13

    .line 108
    .line 109
    :goto_2
    add-int/lit8 v13, v13, 0x1

    .line 110
    .line 111
    goto :goto_1

    .line 112
    :cond_4
    const/4 v12, 0x0

    .line 113
    :cond_5
    const/4 v8, 0x1

    .line 114
    if-nez v12, :cond_8

    .line 115
    .line 116
    sget-object v9, Lcom/tom_roush/pdfbox/cos/COSName;->g5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 117
    .line 118
    invoke-virtual {v7, v9}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 119
    .line 120
    .line 121
    move-result-object v7

    .line 122
    instance-of v9, v7, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 123
    .line 124
    if-eqz v9, :cond_6

    .line 125
    .line 126
    check-cast v7, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 127
    .line 128
    invoke-virtual {v7}, Lcom/tom_roush/pdfbox/cos/COSArray;->G()[F

    .line 129
    .line 130
    .line 131
    move-result-object v7

    .line 132
    goto :goto_3

    .line 133
    :cond_6
    const/4 v7, 0x0

    .line 134
    :goto_3
    if-nez v7, :cond_7

    .line 135
    .line 136
    const/4 v12, 0x0

    .line 137
    goto :goto_5

    .line 138
    :cond_7
    array-length v9, v7

    .line 139
    div-int/2addr v9, v5

    .line 140
    new-array v12, v5, [I

    .line 141
    .line 142
    aput v5, v12, v8

    .line 143
    .line 144
    aput v9, v12, v11

    .line 145
    .line 146
    sget-object v13, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    .line 147
    .line 148
    invoke-static {v13, v12}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    .line 149
    .line 150
    .line 151
    move-result-object v12

    .line 152
    check-cast v12, [[F

    .line 153
    .line 154
    move v13, v11

    .line 155
    :goto_4
    if-ge v13, v9, :cond_8

    .line 156
    .line 157
    aget-object v14, v12, v13

    .line 158
    .line 159
    mul-int/lit8 v15, v13, 0x2

    .line 160
    .line 161
    aget v16, v7, v15

    .line 162
    .line 163
    aput v16, v14, v11

    .line 164
    .line 165
    add-int/2addr v15, v8

    .line 166
    aget v15, v7, v15

    .line 167
    .line 168
    aput v15, v14, v8

    .line 169
    .line 170
    add-int/lit8 v13, v13, 0x1

    .line 171
    .line 172
    goto :goto_4

    .line 173
    :cond_8
    :goto_5
    if-nez v12, :cond_9

    .line 174
    .line 175
    :goto_6
    return-void

    .line 176
    :cond_9
    const/4 v7, 0x1

    .line 177
    const v9, 0x7f7fffff    # Float.MAX_VALUE

    .line 178
    .line 179
    .line 180
    move/from16 v16, v4

    .line 181
    .line 182
    move v13, v9

    .line 183
    move v14, v13

    .line 184
    move v15, v11

    .line 185
    move v9, v7

    .line 186
    :goto_7
    array-length v4, v12

    .line 187
    if-ge v15, v4, :cond_b

    .line 188
    .line 189
    move/from16 v17, v8

    .line 190
    .line 191
    move v4, v11

    .line 192
    :goto_8
    aget-object v8, v12, v15

    .line 193
    .line 194
    array-length v10, v8

    .line 195
    div-int/2addr v10, v5

    .line 196
    if-ge v4, v10, :cond_a

    .line 197
    .line 198
    mul-int/lit8 v10, v4, 0x2

    .line 199
    .line 200
    aget v5, v8, v10

    .line 201
    .line 202
    add-int/lit8 v10, v10, 0x1

    .line 203
    .line 204
    aget v8, v8, v10

    .line 205
    .line 206
    invoke-static {v13, v5}, Ljava/lang/Math;->min(FF)F

    .line 207
    .line 208
    .line 209
    move-result v13

    .line 210
    invoke-static {v14, v8}, Ljava/lang/Math;->min(FF)F

    .line 211
    .line 212
    .line 213
    move-result v14

    .line 214
    invoke-static {v7, v5}, Ljava/lang/Math;->max(FF)F

    .line 215
    .line 216
    .line 217
    move-result v7

    .line 218
    invoke-static {v9, v8}, Ljava/lang/Math;->max(FF)F

    .line 219
    .line 220
    .line 221
    move-result v9

    .line 222
    add-int/lit8 v4, v4, 0x1

    .line 223
    .line 224
    const/4 v5, 0x2

    .line 225
    goto :goto_8

    .line 226
    :cond_a
    add-int/lit8 v15, v15, 0x1

    .line 227
    .line 228
    move/from16 v8, v17

    .line 229
    .line 230
    const/4 v5, 0x2

    .line 231
    goto :goto_7

    .line 232
    :cond_b
    move/from16 v17, v8

    .line 233
    .line 234
    sub-float/2addr v13, v3

    .line 235
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 236
    .line 237
    .line 238
    move-result v4

    .line 239
    invoke-static {v13, v4}, Ljava/lang/Math;->min(FF)F

    .line 240
    .line 241
    .line 242
    move-result v4

    .line 243
    invoke-virtual {v6, v4}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->k(F)V

    .line 244
    .line 245
    .line 246
    sub-float/2addr v14, v3

    .line 247
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 248
    .line 249
    .line 250
    move-result v4

    .line 251
    invoke-static {v14, v4}, Ljava/lang/Math;->min(FF)F

    .line 252
    .line 253
    .line 254
    move-result v4

    .line 255
    invoke-virtual {v6, v4}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->l(F)V

    .line 256
    .line 257
    .line 258
    add-float/2addr v7, v3

    .line 259
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->h()F

    .line 260
    .line 261
    .line 262
    move-result v4

    .line 263
    invoke-static {v7, v4}, Ljava/lang/Math;->max(FF)F

    .line 264
    .line 265
    .line 266
    move-result v4

    .line 267
    invoke-virtual {v6, v4}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->o(F)V

    .line 268
    .line 269
    .line 270
    add-float/2addr v9, v3

    .line 271
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    .line 272
    .line 273
    .line 274
    move-result v4

    .line 275
    invoke-static {v9, v4}, Ljava/lang/Math;->max(FF)F

    .line 276
    .line 277
    .line 278
    move-result v4

    .line 279
    invoke-virtual {v6, v4}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->q(F)V

    .line 280
    .line 281
    .line 282
    invoke-virtual {v2, v6}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->o(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V

    .line 283
    .line 284
    .line 285
    :try_start_0
    invoke-virtual {v0, v11}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->i(Z)Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;

    .line 286
    .line 287
    .line 288
    move-result-object v4
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 289
    :try_start_1
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->h()Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 290
    .line 291
    .line 292
    move-result-object v0

    .line 293
    invoke-virtual {v4, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->S(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;)Z

    .line 294
    .line 295
    .line 296
    move-result v0

    .line 297
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->B()Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 298
    .line 299
    .line 300
    move-result-object v5

    .line 301
    invoke-virtual {v4, v5}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->Q(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;)Z

    .line 302
    .line 303
    .line 304
    move-result v5

    .line 305
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->t()F

    .line 306
    .line 307
    .line 308
    move-result v6

    .line 309
    invoke-static {v4, v6}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->l(Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;F)V

    .line 310
    .line 311
    .line 312
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->s()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;

    .line 313
    .line 314
    .line 315
    move-result-object v6

    .line 316
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->f()Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 317
    .line 318
    .line 319
    move-result-object v7

    .line 320
    invoke-virtual {v4, v3, v6, v7}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->G(FLcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;Lcom/tom_roush/pdfbox/cos/COSArray;)V

    .line 321
    .line 322
    .line 323
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->q()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderEffectDictionary;

    .line 324
    .line 325
    .line 326
    move-result-object v6

    .line 327
    if-eqz v6, :cond_d

    .line 328
    .line 329
    iget-object v6, v6, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderEffectDictionary;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 330
    .line 331
    const-string v7, "S"

    .line 332
    .line 333
    invoke-static {v7}, Lcom/tom_roush/pdfbox/cos/COSName;->c(Ljava/lang/String;)Lcom/tom_roush/pdfbox/cos/COSName;

    .line 334
    .line 335
    .line 336
    move-result-object v8

    .line 337
    invoke-virtual {v6, v8}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->O(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/String;

    .line 338
    .line 339
    .line 340
    move-result-object v8

    .line 341
    if-nez v8, :cond_c

    .line 342
    .line 343
    goto :goto_9

    .line 344
    :cond_c
    move-object v7, v8

    .line 345
    :goto_9
    const-string v8, "C"

    .line 346
    .line 347
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 348
    .line 349
    .line 350
    move-result v7

    .line 351
    if-eqz v7, :cond_d

    .line 352
    .line 353
    new-instance v19, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/CloudyBorder;

    .line 354
    .line 355
    const-string v7, "I"

    .line 356
    .line 357
    invoke-static {v7}, Lcom/tom_roush/pdfbox/cos/COSName;->c(Ljava/lang/String;)Lcom/tom_roush/pdfbox/cos/COSName;

    .line 358
    .line 359
    .line 360
    move-result-object v7

    .line 361
    const/4 v8, 0x0

    .line 362
    invoke-virtual {v6, v7, v8}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->K(Lcom/tom_roush/pdfbox/cos/COSName;F)F

    .line 363
    .line 364
    .line 365
    move-result v6

    .line 366
    float-to-double v6, v6

    .line 367
    float-to-double v8, v3

    .line 368
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->k()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 369
    .line 370
    .line 371
    move-result-object v25
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 372
    move-object/from16 v20, v4

    .line 373
    .line 374
    move-wide/from16 v21, v6

    .line 375
    .line 376
    move-wide/from16 v23, v8

    .line 377
    .line 378
    :try_start_2
    invoke-direct/range {v19 .. v25}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/CloudyBorder;-><init>(Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;DDLcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 379
    .line 380
    .line 381
    move-object/from16 v1, v19

    .line 382
    .line 383
    move-object/from16 v10, v20

    .line 384
    .line 385
    :try_start_3
    invoke-virtual {v1, v12}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/CloudyBorder;->f([[F)V

    .line 386
    .line 387
    .line 388
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/CloudyBorder;->m()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 389
    .line 390
    .line 391
    move-result-object v4

    .line 392
    invoke-virtual {v2, v4}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->o(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V

    .line 393
    .line 394
    .line 395
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->j()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceStream;

    .line 396
    .line 397
    .line 398
    move-result-object v2

    .line 399
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/CloudyBorder;->m()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 400
    .line 401
    .line 402
    move-result-object v4

    .line 403
    invoke-virtual {v2, v4}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->i(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V

    .line 404
    .line 405
    .line 406
    iget-wide v6, v1, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/CloudyBorder;->g:D

    .line 407
    .line 408
    neg-double v6, v6

    .line 409
    iget-wide v8, v1, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/CloudyBorder;->h:D

    .line 410
    .line 411
    neg-double v8, v8

    .line 412
    invoke-static {v6, v7, v8, v9}, Li3;->e(DD)Li3;

    .line 413
    .line 414
    .line 415
    move-result-object v1

    .line 416
    invoke-virtual {v2, v1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->j(Li3;)V

    .line 417
    .line 418
    .line 419
    goto/16 :goto_d

    .line 420
    .line 421
    :catchall_0
    move-exception v0

    .line 422
    goto/16 :goto_f

    .line 423
    .line 424
    :catch_0
    move-exception v0

    .line 425
    goto/16 :goto_e

    .line 426
    .line 427
    :catchall_1
    move-exception v0

    .line 428
    move-object/from16 v10, v20

    .line 429
    .line 430
    goto/16 :goto_f

    .line 431
    .line 432
    :catch_1
    move-exception v0

    .line 433
    move-object/from16 v10, v20

    .line 434
    .line 435
    goto/16 :goto_e

    .line 436
    .line 437
    :catchall_2
    move-exception v0

    .line 438
    move-object v10, v4

    .line 439
    goto/16 :goto_f

    .line 440
    .line 441
    :catch_2
    move-exception v0

    .line 442
    move-object v10, v4

    .line 443
    goto :goto_e

    .line 444
    :cond_d
    move-object v10, v4

    .line 445
    move v1, v11

    .line 446
    :goto_a
    array-length v2, v12

    .line 447
    if-ge v1, v2, :cond_11

    .line 448
    .line 449
    aget-object v2, v12, v1

    .line 450
    .line 451
    if-nez v1, :cond_f

    .line 452
    .line 453
    array-length v4, v2

    .line 454
    const/4 v6, 0x2

    .line 455
    if-ne v4, v6, :cond_f

    .line 456
    .line 457
    aget v4, v2, v11

    .line 458
    .line 459
    aget v2, v2, v17

    .line 460
    .line 461
    invoke-virtual {v10, v4, v2}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->n(FF)V

    .line 462
    .line 463
    .line 464
    :cond_e
    :goto_b
    const/16 v18, 0x2

    .line 465
    .line 466
    goto :goto_c

    .line 467
    :cond_f
    array-length v4, v2

    .line 468
    const/4 v6, 0x2

    .line 469
    if-ne v4, v6, :cond_10

    .line 470
    .line 471
    aget v4, v2, v11

    .line 472
    .line 473
    aget v2, v2, v17

    .line 474
    .line 475
    invoke-virtual {v10, v4, v2}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->m(FF)V

    .line 476
    .line 477
    .line 478
    goto :goto_b

    .line 479
    :cond_10
    array-length v4, v2

    .line 480
    const/4 v6, 0x6

    .line 481
    if-ne v4, v6, :cond_e

    .line 482
    .line 483
    aget v20, v2, v11

    .line 484
    .line 485
    aget v21, v2, v17

    .line 486
    .line 487
    const/16 v18, 0x2

    .line 488
    .line 489
    aget v22, v2, v18

    .line 490
    .line 491
    aget v23, v2, v16

    .line 492
    .line 493
    const/4 v4, 0x4

    .line 494
    aget v24, v2, v4

    .line 495
    .line 496
    const/4 v4, 0x5

    .line 497
    aget v25, v2, v4
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 498
    .line 499
    move-object/from16 v19, v10

    .line 500
    .line 501
    :try_start_4
    invoke-virtual/range {v19 .. v25}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->c(FFFFFF)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 502
    .line 503
    .line 504
    move-object/from16 v10, v19

    .line 505
    .line 506
    goto :goto_c

    .line 507
    :catchall_3
    move-exception v0

    .line 508
    move-object/from16 v10, v19

    .line 509
    .line 510
    goto :goto_f

    .line 511
    :catch_3
    move-exception v0

    .line 512
    move-object/from16 v10, v19

    .line 513
    .line 514
    goto :goto_e

    .line 515
    :goto_c
    add-int/lit8 v1, v1, 0x1

    .line 516
    .line 517
    goto :goto_a

    .line 518
    :cond_11
    :try_start_5
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->z()V

    .line 519
    .line 520
    .line 521
    :goto_d
    invoke-virtual {v10, v3, v0, v5}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->A(FZZ)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 522
    .line 523
    .line 524
    invoke-static {v10}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 525
    .line 526
    .line 527
    return-void

    .line 528
    :catchall_4
    move-exception v0

    .line 529
    const/4 v10, 0x0

    .line 530
    goto :goto_f

    .line 531
    :catch_4
    move-exception v0

    .line 532
    const/4 v10, 0x0

    .line 533
    :goto_e
    :try_start_6
    const-string v1, "PdfBox-Android"

    .line 534
    .line 535
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 536
    .line 537
    .line 538
    move-result-object v2

    .line 539
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 540
    .line 541
    .line 542
    invoke-static {v10}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 543
    .line 544
    .line 545
    return-void

    .line 546
    :goto_f
    invoke-static {v10}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 547
    .line 548
    .line 549
    throw v0
.end method
