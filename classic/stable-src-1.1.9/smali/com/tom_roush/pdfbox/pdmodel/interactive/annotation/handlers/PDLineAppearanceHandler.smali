.class public Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDLineAppearanceHandler;
.super Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final a()V
    .locals 36

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    const-string v1, "None"

    .line 4
    .line 5
    const-string v2, "PdfBox-Android"

    .line 6
    .line 7
    iget-object v3, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->a:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;

    .line 8
    .line 9
    check-cast v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationLine;

    .line 10
    .line 11
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->k()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 12
    .line 13
    .line 14
    move-result-object v4

    .line 15
    iget-object v5, v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 16
    .line 17
    if-nez v4, :cond_0

    .line 18
    .line 19
    goto/16 :goto_18

    .line 20
    .line 21
    :cond_0
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->E2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 22
    .line 23
    invoke-virtual {v5, v6}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 24
    .line 25
    .line 26
    move-result-object v6

    .line 27
    check-cast v6, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 28
    .line 29
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/cos/COSArray;->G()[F

    .line 30
    .line 31
    .line 32
    move-result-object v6

    .line 33
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationLine;->s()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;

    .line 34
    .line 35
    .line 36
    move-result-object v7

    .line 37
    invoke-static {v3, v7}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->a(Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;)Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;

    .line 38
    .line 39
    .line 40
    move-result-object v7

    .line 41
    sget-object v8, Lcom/tom_roush/pdfbox/cos/COSName;->e0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 42
    .line 43
    invoke-virtual {v3, v8}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->h(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 44
    .line 45
    .line 46
    move-result-object v8

    .line 47
    if-eqz v8, :cond_16

    .line 48
    .line 49
    invoke-virtual {v8}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;->a()[F

    .line 50
    .line 51
    .line 52
    move-result-object v9

    .line 53
    array-length v9, v9

    .line 54
    if-nez v9, :cond_1

    .line 55
    .line 56
    goto/16 :goto_18

    .line 57
    .line 58
    :cond_1
    sget-object v9, Lcom/tom_roush/pdfbox/cos/COSName;->P2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 59
    .line 60
    const/4 v10, 0x0

    .line 61
    invoke-virtual {v5, v9, v10}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->K(Lcom/tom_roush/pdfbox/cos/COSName;F)F

    .line 62
    .line 63
    .line 64
    move-result v9

    .line 65
    sget-object v11, Lcom/tom_roush/pdfbox/cos/COSName;->Q2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 66
    .line 67
    invoke-virtual {v5, v11, v10}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->K(Lcom/tom_roush/pdfbox/cos/COSName;F)F

    .line 68
    .line 69
    .line 70
    move-result v11

    .line 71
    sget-object v12, Lcom/tom_roush/pdfbox/cos/COSName;->R2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 72
    .line 73
    invoke-virtual {v5, v12, v10}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->K(Lcom/tom_roush/pdfbox/cos/COSName;F)F

    .line 74
    .line 75
    .line 76
    move-result v12

    .line 77
    const/4 v13, 0x1

    .line 78
    const v14, 0x7f7fffff    # Float.MAX_VALUE

    .line 79
    .line 80
    .line 81
    move-object/from16 v19, v1

    .line 82
    .line 83
    move/from16 v18, v9

    .line 84
    .line 85
    move/from16 v16, v10

    .line 86
    .line 87
    move v10, v14

    .line 88
    move v15, v10

    .line 89
    const/4 v9, 0x0

    .line 90
    move v14, v13

    .line 91
    :goto_0
    array-length v1, v6

    .line 92
    const/16 v20, 0x2

    .line 93
    .line 94
    div-int/lit8 v1, v1, 0x2

    .line 95
    .line 96
    const/16 v21, 0x1

    .line 97
    .line 98
    if-ge v9, v1, :cond_2

    .line 99
    .line 100
    mul-int/lit8 v1, v9, 0x2

    .line 101
    .line 102
    move/from16 v20, v1

    .line 103
    .line 104
    aget v1, v6, v20

    .line 105
    .line 106
    add-int/lit8 v20, v20, 0x1

    .line 107
    .line 108
    move-object/from16 v22, v6

    .line 109
    .line 110
    aget v6, v22, v20

    .line 111
    .line 112
    invoke-static {v10, v1}, Ljava/lang/Math;->min(FF)F

    .line 113
    .line 114
    .line 115
    move-result v10

    .line 116
    invoke-static {v15, v6}, Ljava/lang/Math;->min(FF)F

    .line 117
    .line 118
    .line 119
    move-result v15

    .line 120
    invoke-static {v13, v1}, Ljava/lang/Math;->max(FF)F

    .line 121
    .line 122
    .line 123
    move-result v13

    .line 124
    invoke-static {v14, v6}, Ljava/lang/Math;->max(FF)F

    .line 125
    .line 126
    .line 127
    move-result v14

    .line 128
    add-int/lit8 v9, v9, 0x1

    .line 129
    .line 130
    move-object/from16 v6, v22

    .line 131
    .line 132
    goto :goto_0

    .line 133
    :cond_2
    move-object/from16 v22, v6

    .line 134
    .line 135
    cmpg-float v1, v18, v16

    .line 136
    .line 137
    if-gez v1, :cond_3

    .line 138
    .line 139
    neg-float v12, v12

    .line 140
    neg-float v11, v11

    .line 141
    :cond_3
    iget v1, v7, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 142
    .line 143
    move v6, v10

    .line 144
    float-to-double v9, v1

    .line 145
    const-wide v23, 0x3ee4f8b588e368f1L    # 1.0E-5

    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    cmpg-double v9, v9, v23

    .line 151
    .line 152
    if-gez v9, :cond_4

    .line 153
    .line 154
    const/high16 v1, 0x3f800000    # 1.0f

    .line 155
    .line 156
    :cond_4
    const/high16 v9, 0x41200000    # 10.0f

    .line 157
    .line 158
    mul-float/2addr v9, v1

    .line 159
    add-float v10, v12, v18

    .line 160
    .line 161
    add-float/2addr v11, v10

    .line 162
    move/from16 v18, v6

    .line 163
    .line 164
    invoke-static {v11}, Ljava/lang/Math;->abs(F)F

    .line 165
    .line 166
    .line 167
    move-result v6

    .line 168
    invoke-static {v9, v6}, Ljava/lang/Math;->max(FF)F

    .line 169
    .line 170
    .line 171
    move-result v6

    .line 172
    sub-float v9, v18, v6

    .line 173
    .line 174
    move/from16 v18, v6

    .line 175
    .line 176
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 177
    .line 178
    .line 179
    move-result v6

    .line 180
    invoke-static {v9, v6}, Ljava/lang/Math;->min(FF)F

    .line 181
    .line 182
    .line 183
    move-result v6

    .line 184
    invoke-virtual {v4, v6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->k(F)V

    .line 185
    .line 186
    .line 187
    sub-float v15, v15, v18

    .line 188
    .line 189
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 190
    .line 191
    .line 192
    move-result v6

    .line 193
    invoke-static {v15, v6}, Ljava/lang/Math;->min(FF)F

    .line 194
    .line 195
    .line 196
    move-result v6

    .line 197
    invoke-virtual {v4, v6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->l(F)V

    .line 198
    .line 199
    .line 200
    add-float v13, v13, v18

    .line 201
    .line 202
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->h()F

    .line 203
    .line 204
    .line 205
    move-result v6

    .line 206
    invoke-static {v13, v6}, Ljava/lang/Math;->max(FF)F

    .line 207
    .line 208
    .line 209
    move-result v6

    .line 210
    invoke-virtual {v4, v6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->o(F)V

    .line 211
    .line 212
    .line 213
    add-float v14, v14, v18

    .line 214
    .line 215
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    .line 216
    .line 217
    .line 218
    move-result v6

    .line 219
    invoke-static {v14, v6}, Ljava/lang/Math;->max(FF)F

    .line 220
    .line 221
    .line 222
    move-result v6

    .line 223
    invoke-virtual {v4, v6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->q(F)V

    .line 224
    .line 225
    .line 226
    invoke-virtual {v3, v4}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->o(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V

    .line 227
    .line 228
    .line 229
    const/4 v6, 0x0

    .line 230
    :try_start_0
    invoke-virtual {v0, v6}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->i(Z)Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;

    .line 231
    .line 232
    .line 233
    move-result-object v9
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_8
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    .line 234
    :try_start_1
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->t()F

    .line 235
    .line 236
    .line 237
    move-result v0

    .line 238
    invoke-static {v9, v0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->l(Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;F)V

    .line 239
    .line 240
    .line 241
    invoke-virtual {v9, v8}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->S(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;)Z

    .line 242
    .line 243
    .line 244
    move-result v6

    .line 245
    iget-object v0, v7, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->a:[F
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 246
    .line 247
    if-eqz v0, :cond_5

    .line 248
    .line 249
    :try_start_2
    invoke-virtual {v9, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->K([F)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 250
    .line 251
    .line 252
    goto :goto_1

    .line 253
    :catchall_0
    move-exception v0

    .line 254
    move-object v4, v9

    .line 255
    goto/16 :goto_17

    .line 256
    .line 257
    :catch_0
    move-exception v0

    .line 258
    move-object v4, v9

    .line 259
    goto/16 :goto_16

    .line 260
    .line 261
    :cond_5
    :goto_1
    :try_start_3
    iget v0, v7, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 262
    .line 263
    invoke-virtual {v9, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->M(F)V

    .line 264
    .line 265
    .line 266
    const/16 v17, 0x0

    .line 267
    .line 268
    aget v8, v22, v17

    .line 269
    .line 270
    aget v13, v22, v21

    .line 271
    .line 272
    aget v14, v22, v20

    .line 273
    .line 274
    const/4 v0, 0x3

    .line 275
    aget v15, v22, v0

    .line 276
    .line 277
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->i()Ljava/lang/String;

    .line 278
    .line 279
    .line 280
    move-result-object v0
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 281
    if-nez v0, :cond_6

    .line 282
    .line 283
    :try_start_4
    const-string v0, ""
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 284
    .line 285
    :cond_6
    :try_start_5
    invoke-virtual {v9}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->F()V

    .line 286
    .line 287
    .line 288
    sub-float v4, v15, v13

    .line 289
    .line 290
    move/from16 p0, v14

    .line 291
    .line 292
    move/from16 v20, v15

    .line 293
    .line 294
    float-to-double v14, v4

    .line 295
    move-object/from16 v22, v0

    .line 296
    .line 297
    sub-float v0, p0, v8

    .line 298
    .line 299
    move-object/from16 v33, v3

    .line 300
    .line 301
    move/from16 v25, v4

    .line 302
    .line 303
    float-to-double v3, v0

    .line 304
    invoke-static {v14, v15, v3, v4}, Ljava/lang/Math;->atan2(DD)D

    .line 305
    .line 306
    .line 307
    move-result-wide v3

    .line 308
    invoke-static {v3, v4, v8, v13}, Lcom/tom_roush/pdfbox/util/Matrix;->e(DFF)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 309
    .line 310
    .line 311
    move-result-object v14

    .line 312
    invoke-virtual {v9, v14}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->U(Lcom/tom_roush/pdfbox/util/Matrix;)V

    .line 313
    .line 314
    .line 315
    mul-float/2addr v0, v0

    .line 316
    mul-float v14, v25, v25

    .line 317
    .line 318
    add-float/2addr v14, v0

    .line 319
    float-to-double v14, v14

    .line 320
    invoke-static {v14, v15}, Ljava/lang/Math;->sqrt(D)D

    .line 321
    .line 322
    .line 323
    move-result-wide v14

    .line 324
    double-to-float v14, v14

    .line 325
    move/from16 v15, v16

    .line 326
    .line 327
    invoke-virtual {v9, v15, v12}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->n(FF)V

    .line 328
    .line 329
    .line 330
    invoke-virtual {v9, v15, v11}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->m(FF)V

    .line 331
    .line 332
    .line 333
    invoke-virtual {v9, v14, v12}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->n(FF)V

    .line 334
    .line 335
    .line 336
    invoke-virtual {v9, v14, v11}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->m(FF)V

    .line 337
    .line 338
    .line 339
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->l0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 340
    .line 341
    const/4 v11, 0x0

    .line 342
    const/4 v12, 0x0

    .line 343
    invoke-virtual {v5, v0, v11, v12}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->A(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;Z)Z

    .line 344
    .line 345
    .line 346
    move-result v0
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 347
    sget-object v11, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->c:Ljava/util/Set;

    .line 348
    .line 349
    if-eqz v0, :cond_e

    .line 350
    .line 351
    :try_start_6
    invoke-virtual/range {v22 .. v22}, Ljava/lang/String;->isEmpty()Z

    .line 352
    .line 353
    .line 354
    move-result v0

    .line 355
    if-nez v0, :cond_e

    .line 356
    .line 357
    sget-object v12, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->C:Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 358
    .line 359
    const/high16 v15, 0x41100000    # 9.0f

    .line 360
    .line 361
    :try_start_7
    invoke-virtual/range {v33 .. v33}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->i()Ljava/lang/String;

    .line 362
    .line 363
    .line 364
    move-result-object v0

    .line 365
    invoke-virtual {v12, v0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->B(Ljava/lang/String;)F

    .line 366
    .line 367
    .line 368
    move-result v0
    :try_end_7
    .catch Ljava/lang/IllegalArgumentException; {:try_start_7 .. :try_end_7} :catch_1
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 369
    const/high16 v18, 0x447a0000    # 1000.0f

    .line 370
    .line 371
    div-float v0, v0, v18

    .line 372
    .line 373
    mul-float/2addr v0, v15

    .line 374
    move-wide/from16 v34, v3

    .line 375
    .line 376
    goto :goto_2

    .line 377
    :catch_1
    move-exception v0

    .line 378
    :try_start_8
    new-instance v15, Ljava/lang/StringBuilder;

    .line 379
    .line 380
    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    .line 381
    .line 382
    .line 383
    move-wide/from16 v34, v3

    .line 384
    .line 385
    const-string v3, "line text \'"

    .line 386
    .line 387
    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 388
    .line 389
    .line 390
    invoke-virtual/range {v33 .. v33}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->i()Ljava/lang/String;

    .line 391
    .line 392
    .line 393
    move-result-object v3

    .line 394
    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 395
    .line 396
    .line 397
    const-string v3, "\' can\'t be shown"

    .line 398
    .line 399
    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 400
    .line 401
    .line 402
    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 403
    .line 404
    .line 405
    move-result-object v3

    .line 406
    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 407
    .line 408
    .line 409
    const/4 v0, 0x0

    .line 410
    :goto_2
    sub-float v3, v14, v0

    .line 411
    .line 412
    const/high16 v4, 0x40000000    # 2.0f

    .line 413
    .line 414
    div-float/2addr v3, v4

    .line 415
    sget-object v15, Lcom/tom_roush/pdfbox/cos/COSName;->K0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 416
    .line 417
    invoke-virtual {v5, v15}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->O(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/String;

    .line 418
    .line 419
    .line 420
    move-result-object v15

    .line 421
    move/from16 v22, v4

    .line 422
    .line 423
    invoke-virtual/range {v33 .. v33}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationLine;->E()Ljava/lang/String;

    .line 424
    .line 425
    .line 426
    move-result-object v4

    .line 427
    invoke-interface {v11, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 428
    .line 429
    .line 430
    move-result v4

    .line 431
    if-eqz v4, :cond_7

    .line 432
    .line 433
    invoke-virtual {v9, v1, v10}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->n(FF)V

    .line 434
    .line 435
    .line 436
    goto :goto_3

    .line 437
    :cond_7
    const/4 v4, 0x0

    .line 438
    invoke-virtual {v9, v4, v10}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->n(FF)V

    .line 439
    .line 440
    .line 441
    :goto_3
    const-string v4, "Top"

    .line 442
    .line 443
    invoke-virtual {v4, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 444
    .line 445
    .line 446
    move-result v4

    .line 447
    if-eqz v4, :cond_8

    .line 448
    .line 449
    const v4, 0x3ff43958    # 1.908f

    .line 450
    .line 451
    .line 452
    goto :goto_4

    .line 453
    :cond_8
    sub-float v4, v3, v1

    .line 454
    .line 455
    invoke-virtual {v9, v4, v10}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->m(FF)V

    .line 456
    .line 457
    .line 458
    sub-float v4, v14, v3

    .line 459
    .line 460
    add-float/2addr v4, v1

    .line 461
    invoke-virtual {v9, v4, v10}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->n(FF)V

    .line 462
    .line 463
    .line 464
    const v4, -0x3fd9999a    # -2.6f

    .line 465
    .line 466
    .line 467
    :goto_4
    invoke-virtual/range {v33 .. v33}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationLine;->z()Ljava/lang/String;

    .line 468
    .line 469
    .line 470
    move-result-object v15

    .line 471
    invoke-interface {v11, v15}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 472
    .line 473
    .line 474
    move-result v11

    .line 475
    if-eqz v11, :cond_9

    .line 476
    .line 477
    sub-float v11, v14, v1

    .line 478
    .line 479
    invoke-virtual {v9, v11, v10}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->m(FF)V

    .line 480
    .line 481
    .line 482
    :goto_5
    const/4 v11, 0x0

    .line 483
    goto :goto_6

    .line 484
    :cond_9
    invoke-virtual {v9, v14, v10}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->m(FF)V

    .line 485
    .line 486
    .line 487
    goto :goto_5

    .line 488
    :goto_6
    invoke-virtual {v9, v1, v6, v11}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->A(FZZ)V

    .line 489
    .line 490
    .line 491
    sget-object v15, Lcom/tom_roush/pdfbox/cos/COSName;->A0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 492
    .line 493
    invoke-virtual {v5, v15}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 494
    .line 495
    .line 496
    move-result-object v17

    .line 497
    check-cast v17, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 498
    .line 499
    if-eqz v17, :cond_a

    .line 500
    .line 501
    invoke-virtual/range {v17 .. v17}, Lcom/tom_roush/pdfbox/cos/COSArray;->G()[F

    .line 502
    .line 503
    .line 504
    move-result-object v17

    .line 505
    aget v25, v17, v11

    .line 506
    .line 507
    goto :goto_7

    .line 508
    :cond_a
    const/16 v25, 0x0

    .line 509
    .line 510
    :goto_7
    invoke-virtual {v5, v15}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 511
    .line 512
    .line 513
    move-result-object v5

    .line 514
    check-cast v5, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 515
    .line 516
    if-eqz v5, :cond_b

    .line 517
    .line 518
    invoke-virtual {v5}, Lcom/tom_roush/pdfbox/cos/COSArray;->G()[F

    .line 519
    .line 520
    .line 521
    move-result-object v5

    .line 522
    aget v5, v5, v21

    .line 523
    .line 524
    :goto_8
    const/16 v16, 0x0

    .line 525
    .line 526
    goto :goto_9

    .line 527
    :cond_b
    const/4 v5, 0x0

    .line 528
    goto :goto_8

    .line 529
    :goto_9
    cmpl-float v0, v0, v16

    .line 530
    .line 531
    if-lez v0, :cond_c

    .line 532
    .line 533
    invoke-virtual {v9}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->w()V

    .line 534
    .line 535
    .line 536
    const/high16 v11, 0x41100000    # 9.0f

    .line 537
    .line 538
    invoke-virtual {v9, v12, v11}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->H(Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;F)V

    .line 539
    .line 540
    .line 541
    add-float v3, v3, v25

    .line 542
    .line 543
    add-float/2addr v4, v10

    .line 544
    add-float/2addr v4, v5

    .line 545
    invoke-virtual {v9, v3, v4}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->D(FF)V

    .line 546
    .line 547
    .line 548
    invoke-virtual/range {v33 .. v33}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->i()Ljava/lang/String;

    .line 549
    .line 550
    .line 551
    move-result-object v0

    .line 552
    invoke-virtual {v9, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->T(Ljava/lang/String;)V

    .line 553
    .line 554
    .line 555
    invoke-virtual {v9}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->B()V

    .line 556
    .line 557
    .line 558
    :cond_c
    const/4 v15, 0x0

    .line 559
    invoke-static {v5, v15}, Ljava/lang/Float;->compare(FF)I

    .line 560
    .line 561
    .line 562
    move-result v0

    .line 563
    if-eqz v0, :cond_d

    .line 564
    .line 565
    div-float v14, v14, v22

    .line 566
    .line 567
    add-float/2addr v14, v15

    .line 568
    invoke-virtual {v9, v14, v10}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->n(FF)V

    .line 569
    .line 570
    .line 571
    add-float/2addr v5, v10

    .line 572
    invoke-virtual {v9, v14, v5}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->m(FF)V

    .line 573
    .line 574
    .line 575
    const/4 v11, 0x0

    .line 576
    invoke-virtual {v9, v1, v6, v11}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->A(FZZ)V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 577
    .line 578
    .line 579
    :cond_d
    const/4 v11, 0x0

    .line 580
    goto :goto_d

    .line 581
    :cond_e
    move-wide/from16 v34, v3

    .line 582
    .line 583
    :try_start_9
    invoke-virtual/range {v33 .. v33}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationLine;->E()Ljava/lang/String;

    .line 584
    .line 585
    .line 586
    move-result-object v0

    .line 587
    invoke-interface {v11, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 588
    .line 589
    .line 590
    move-result v0
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_3
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 591
    if-eqz v0, :cond_f

    .line 592
    .line 593
    :try_start_a
    invoke-virtual {v9, v1, v10}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->n(FF)V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_0
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 594
    .line 595
    .line 596
    goto :goto_a

    .line 597
    :cond_f
    const/4 v15, 0x0

    .line 598
    :try_start_b
    invoke-virtual {v9, v15, v10}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->n(FF)V

    .line 599
    .line 600
    .line 601
    :goto_a
    invoke-virtual/range {v33 .. v33}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationLine;->z()Ljava/lang/String;

    .line 602
    .line 603
    .line 604
    move-result-object v0

    .line 605
    invoke-interface {v11, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 606
    .line 607
    .line 608
    move-result v0
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_3
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    .line 609
    if-eqz v0, :cond_10

    .line 610
    .line 611
    sub-float/2addr v14, v1

    .line 612
    :try_start_c
    invoke-virtual {v9, v14, v10}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->m(FF)V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_0
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    .line 613
    .line 614
    .line 615
    :goto_b
    const/4 v11, 0x0

    .line 616
    goto :goto_c

    .line 617
    :cond_10
    :try_start_d
    invoke-virtual {v9, v14, v10}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->m(FF)V

    .line 618
    .line 619
    .line 620
    goto :goto_b

    .line 621
    :goto_c
    invoke-virtual {v9, v1, v6, v11}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->A(FZZ)V

    .line 622
    .line 623
    .line 624
    :goto_d
    invoke-virtual {v9}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->E()V

    .line 625
    .line 626
    .line 627
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->i2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 628
    .line 629
    move-object/from16 v3, v33

    .line 630
    .line 631
    invoke-virtual {v3, v0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->h(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 632
    .line 633
    .line 634
    move-result-object v0

    .line 635
    invoke-virtual {v9, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->Q(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;)Z

    .line 636
    .line 637
    .line 638
    move-result v31

    .line 639
    iget v0, v7, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 640
    .line 641
    float-to-double v4, v0

    .line 642
    cmpg-double v0, v4, v23

    .line 643
    .line 644
    if-gez v0, :cond_11

    .line 645
    .line 646
    move/from16 v30, v11

    .line 647
    .line 648
    goto :goto_e

    .line 649
    :cond_11
    move/from16 v30, v6

    .line 650
    .line 651
    :goto_e
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationLine;->E()Ljava/lang/String;

    .line 652
    .line 653
    .line 654
    move-result-object v0

    .line 655
    move-object/from16 v4, v19

    .line 656
    .line 657
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 658
    .line 659
    .line 660
    move-result v0
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_3
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    .line 661
    sget-object v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->f:Ljava/util/Set;

    .line 662
    .line 663
    if-nez v0, :cond_13

    .line 664
    .line 665
    :try_start_e
    invoke-virtual {v9}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->F()V

    .line 666
    .line 667
    .line 668
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationLine;->E()Ljava/lang/String;

    .line 669
    .line 670
    .line 671
    move-result-object v0

    .line 672
    invoke-interface {v5, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 673
    .line 674
    .line 675
    move-result v0
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_6
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    .line 676
    if-eqz v0, :cond_12

    .line 677
    .line 678
    move-wide/from16 v6, v34

    .line 679
    .line 680
    :try_start_f
    invoke-static {v6, v7, v8, v13}, Lcom/tom_roush/pdfbox/util/Matrix;->e(DFF)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 681
    .line 682
    .line 683
    move-result-object v0

    .line 684
    invoke-virtual {v9, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->U(Lcom/tom_roush/pdfbox/util/Matrix;)V

    .line 685
    .line 686
    .line 687
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationLine;->E()Ljava/lang/String;

    .line 688
    .line 689
    .line 690
    move-result-object v25
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_3
    .catchall {:try_start_f .. :try_end_f} :catchall_2

    .line 691
    const/16 v27, 0x0

    .line 692
    .line 693
    const/16 v32, 0x0

    .line 694
    .line 695
    move/from16 v29, v1

    .line 696
    .line 697
    move-object/from16 v26, v9

    .line 698
    .line 699
    move/from16 v28, v10

    .line 700
    .line 701
    :try_start_10
    invoke-static/range {v25 .. v32}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->g(Ljava/lang/String;Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;FFFZZZ)V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_2
    .catchall {:try_start_10 .. :try_end_10} :catchall_1

    .line 702
    .line 703
    .line 704
    move/from16 v12, v28

    .line 705
    .line 706
    move-object/from16 v1, v26

    .line 707
    .line 708
    goto :goto_11

    .line 709
    :catchall_1
    move-exception v0

    .line 710
    :goto_f
    move-object/from16 v4, v26

    .line 711
    .line 712
    goto/16 :goto_17

    .line 713
    .line 714
    :catch_2
    move-exception v0

    .line 715
    :goto_10
    move-object/from16 v4, v26

    .line 716
    .line 717
    goto/16 :goto_16

    .line 718
    .line 719
    :catchall_2
    move-exception v0

    .line 720
    move-object/from16 v26, v9

    .line 721
    .line 722
    goto :goto_f

    .line 723
    :catch_3
    move-exception v0

    .line 724
    move-object/from16 v26, v9

    .line 725
    .line 726
    goto :goto_10

    .line 727
    :cond_12
    move/from16 v29, v1

    .line 728
    .line 729
    move-object/from16 v26, v9

    .line 730
    .line 731
    move v12, v10

    .line 732
    move-wide/from16 v6, v34

    .line 733
    .line 734
    float-to-double v0, v12

    .line 735
    :try_start_11
    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    .line 736
    .line 737
    .line 738
    move-result-wide v9

    .line 739
    mul-double/2addr v9, v0

    .line 740
    double-to-float v9, v9

    .line 741
    sub-float v27, v8, v9

    .line 742
    .line 743
    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    .line 744
    .line 745
    .line 746
    move-result-wide v8

    .line 747
    mul-double/2addr v0, v8

    .line 748
    double-to-float v0, v0

    .line 749
    add-float v28, v13, v0

    .line 750
    .line 751
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationLine;->E()Ljava/lang/String;

    .line 752
    .line 753
    .line 754
    move-result-object v25

    .line 755
    const/16 v32, 0x0

    .line 756
    .line 757
    invoke-static/range {v25 .. v32}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->g(Ljava/lang/String;Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;FFFZZZ)V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_11} :catch_5
    .catchall {:try_start_11 .. :try_end_11} :catchall_4

    .line 758
    .line 759
    .line 760
    move-object/from16 v1, v26

    .line 761
    .line 762
    :goto_11
    :try_start_12
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->E()V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_12} :catch_4
    .catchall {:try_start_12 .. :try_end_12} :catchall_3

    .line 763
    .line 764
    .line 765
    goto :goto_14

    .line 766
    :catchall_3
    move-exception v0

    .line 767
    :goto_12
    move-object v4, v1

    .line 768
    goto/16 :goto_17

    .line 769
    .line 770
    :catch_4
    move-exception v0

    .line 771
    :goto_13
    move-object v4, v1

    .line 772
    goto/16 :goto_16

    .line 773
    .line 774
    :catchall_4
    move-exception v0

    .line 775
    move-object/from16 v1, v26

    .line 776
    .line 777
    goto :goto_12

    .line 778
    :catch_5
    move-exception v0

    .line 779
    move-object/from16 v1, v26

    .line 780
    .line 781
    goto :goto_13

    .line 782
    :catchall_5
    move-exception v0

    .line 783
    move-object v1, v9

    .line 784
    goto :goto_12

    .line 785
    :catch_6
    move-exception v0

    .line 786
    move-object v1, v9

    .line 787
    goto :goto_13

    .line 788
    :cond_13
    move/from16 v29, v1

    .line 789
    .line 790
    move-object v1, v9

    .line 791
    move v12, v10

    .line 792
    move-wide/from16 v6, v34

    .line 793
    .line 794
    :goto_14
    :try_start_13
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationLine;->z()Ljava/lang/String;

    .line 795
    .line 796
    .line 797
    move-result-object v0

    .line 798
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 799
    .line 800
    .line 801
    move-result v0

    .line 802
    if-nez v0, :cond_15

    .line 803
    .line 804
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationLine;->z()Ljava/lang/String;

    .line 805
    .line 806
    .line 807
    move-result-object v0

    .line 808
    invoke-interface {v5, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 809
    .line 810
    .line 811
    move-result v0

    .line 812
    if-eqz v0, :cond_14

    .line 813
    .line 814
    move/from16 v4, p0

    .line 815
    .line 816
    move/from16 v5, v20

    .line 817
    .line 818
    invoke-static {v6, v7, v4, v5}, Lcom/tom_roush/pdfbox/util/Matrix;->e(DFF)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 819
    .line 820
    .line 821
    move-result-object v0

    .line 822
    invoke-virtual {v1, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->U(Lcom/tom_roush/pdfbox/util/Matrix;)V

    .line 823
    .line 824
    .line 825
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationLine;->z()Ljava/lang/String;

    .line 826
    .line 827
    .line 828
    move-result-object v25
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_13} :catch_7
    .catchall {:try_start_13 .. :try_end_13} :catchall_6

    .line 829
    const/16 v27, 0x0

    .line 830
    .line 831
    const/16 v32, 0x1

    .line 832
    .line 833
    move-object/from16 v26, v1

    .line 834
    .line 835
    move/from16 v28, v12

    .line 836
    .line 837
    :try_start_14
    invoke-static/range {v25 .. v32}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->g(Ljava/lang/String;Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;FFFZZZ)V

    .line 838
    .line 839
    .line 840
    goto :goto_15

    .line 841
    :catchall_6
    move-exception v0

    .line 842
    move-object/from16 v26, v1

    .line 843
    .line 844
    goto/16 :goto_f

    .line 845
    .line 846
    :catch_7
    move-exception v0

    .line 847
    move-object/from16 v26, v1

    .line 848
    .line 849
    goto/16 :goto_10

    .line 850
    .line 851
    :cond_14
    move/from16 v4, p0

    .line 852
    .line 853
    move-object/from16 v26, v1

    .line 854
    .line 855
    move/from16 v5, v20

    .line 856
    .line 857
    float-to-double v0, v12

    .line 858
    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    .line 859
    .line 860
    .line 861
    move-result-wide v8

    .line 862
    mul-double/2addr v8, v0

    .line 863
    double-to-float v8, v8

    .line 864
    sub-float v27, v4, v8

    .line 865
    .line 866
    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    .line 867
    .line 868
    .line 869
    move-result-wide v6

    .line 870
    mul-double/2addr v0, v6

    .line 871
    double-to-float v0, v0

    .line 872
    add-float v28, v5, v0

    .line 873
    .line 874
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationLine;->z()Ljava/lang/String;

    .line 875
    .line 876
    .line 877
    move-result-object v25

    .line 878
    const/16 v32, 0x1

    .line 879
    .line 880
    invoke-static/range {v25 .. v32}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->g(Ljava/lang/String;Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;FFFZZZ)V
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_14} :catch_2
    .catchall {:try_start_14 .. :try_end_14} :catchall_1

    .line 881
    .line 882
    .line 883
    goto :goto_15

    .line 884
    :cond_15
    move-object/from16 v26, v1

    .line 885
    .line 886
    :goto_15
    invoke-static/range {v26 .. v26}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 887
    .line 888
    .line 889
    goto :goto_18

    .line 890
    :catchall_7
    move-exception v0

    .line 891
    const/4 v11, 0x0

    .line 892
    move-object v4, v11

    .line 893
    goto :goto_17

    .line 894
    :catch_8
    move-exception v0

    .line 895
    const/4 v11, 0x0

    .line 896
    move-object v4, v11

    .line 897
    :goto_16
    :try_start_15
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 898
    .line 899
    .line 900
    move-result-object v1

    .line 901
    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_8

    .line 902
    .line 903
    .line 904
    invoke-static {v4}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 905
    .line 906
    .line 907
    goto :goto_18

    .line 908
    :catchall_8
    move-exception v0

    .line 909
    :goto_17
    invoke-static {v4}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 910
    .line 911
    .line 912
    throw v0

    .line 913
    :cond_16
    :goto_18
    return-void
.end method
