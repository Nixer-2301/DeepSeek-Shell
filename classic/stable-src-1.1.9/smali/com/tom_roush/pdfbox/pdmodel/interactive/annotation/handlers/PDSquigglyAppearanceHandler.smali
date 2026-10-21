.class public Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDSquigglyAppearanceHandler;
.super Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final a()V
    .locals 23

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->a:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;

    .line 4
    .line 5
    check-cast v1, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationTextMarkup;

    .line 6
    .line 7
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->k()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 8
    .line 9
    .line 10
    move-result-object v2

    .line 11
    if-nez v2, :cond_0

    .line 12
    .line 13
    goto/16 :goto_6

    .line 14
    .line 15
    :cond_0
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationTextMarkup;->I()[F

    .line 16
    .line 17
    .line 18
    move-result-object v3

    .line 19
    if-nez v3, :cond_1

    .line 20
    .line 21
    goto/16 :goto_6

    .line 22
    .line 23
    :cond_1
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->s()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;

    .line 24
    .line 25
    .line 26
    move-result-object v4

    .line 27
    invoke-static {v1, v4}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->a(Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;)Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;

    .line 28
    .line 29
    .line 30
    move-result-object v4

    .line 31
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->e0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 32
    .line 33
    invoke-virtual {v1, v5}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->h(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 34
    .line 35
    .line 36
    move-result-object v5

    .line 37
    if-eqz v5, :cond_6

    .line 38
    .line 39
    invoke-virtual {v5}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;->a()[F

    .line 40
    .line 41
    .line 42
    move-result-object v6

    .line 43
    array-length v6, v6

    .line 44
    if-nez v6, :cond_2

    .line 45
    .line 46
    goto/16 :goto_6

    .line 47
    .line 48
    :cond_2
    iget v6, v4, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 49
    .line 50
    const/4 v7, 0x0

    .line 51
    invoke-static {v6, v7}, Ljava/lang/Float;->compare(FF)I

    .line 52
    .line 53
    .line 54
    move-result v6

    .line 55
    if-nez v6, :cond_3

    .line 56
    .line 57
    const/high16 v6, 0x3fc00000    # 1.5f

    .line 58
    .line 59
    iput v6, v4, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 60
    .line 61
    :cond_3
    const/4 v6, 0x1

    .line 62
    const v8, 0x7f7fffff    # Float.MAX_VALUE

    .line 63
    .line 64
    .line 65
    const/4 v9, 0x0

    .line 66
    move v10, v8

    .line 67
    move v11, v10

    .line 68
    move v12, v9

    .line 69
    move v8, v6

    .line 70
    :goto_0
    array-length v13, v3

    .line 71
    const/4 v14, 0x2

    .line 72
    div-int/2addr v13, v14

    .line 73
    const/4 v15, 0x1

    .line 74
    if-ge v12, v13, :cond_4

    .line 75
    .line 76
    mul-int/lit8 v13, v12, 0x2

    .line 77
    .line 78
    aget v14, v3, v13

    .line 79
    .line 80
    add-int/2addr v13, v15

    .line 81
    aget v13, v3, v13

    .line 82
    .line 83
    invoke-static {v10, v14}, Ljava/lang/Math;->min(FF)F

    .line 84
    .line 85
    .line 86
    move-result v10

    .line 87
    invoke-static {v11, v13}, Ljava/lang/Math;->min(FF)F

    .line 88
    .line 89
    .line 90
    move-result v11

    .line 91
    invoke-static {v6, v14}, Ljava/lang/Math;->max(FF)F

    .line 92
    .line 93
    .line 94
    move-result v6

    .line 95
    invoke-static {v8, v13}, Ljava/lang/Math;->max(FF)F

    .line 96
    .line 97
    .line 98
    move-result v8

    .line 99
    add-int/lit8 v12, v12, 0x1

    .line 100
    .line 101
    goto :goto_0

    .line 102
    :cond_4
    iget v12, v4, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 103
    .line 104
    const/high16 v13, 0x40000000    # 2.0f

    .line 105
    .line 106
    div-float/2addr v12, v13

    .line 107
    sub-float/2addr v10, v12

    .line 108
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 109
    .line 110
    .line 111
    move-result v12

    .line 112
    invoke-static {v10, v12}, Ljava/lang/Math;->min(FF)F

    .line 113
    .line 114
    .line 115
    move-result v10

    .line 116
    invoke-virtual {v2, v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->k(F)V

    .line 117
    .line 118
    .line 119
    iget v10, v4, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 120
    .line 121
    div-float/2addr v10, v13

    .line 122
    sub-float/2addr v11, v10

    .line 123
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 124
    .line 125
    .line 126
    move-result v10

    .line 127
    invoke-static {v11, v10}, Ljava/lang/Math;->min(FF)F

    .line 128
    .line 129
    .line 130
    move-result v10

    .line 131
    invoke-virtual {v2, v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->l(F)V

    .line 132
    .line 133
    .line 134
    iget v10, v4, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 135
    .line 136
    div-float/2addr v10, v13

    .line 137
    add-float/2addr v10, v6

    .line 138
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->h()F

    .line 139
    .line 140
    .line 141
    move-result v6

    .line 142
    invoke-static {v10, v6}, Ljava/lang/Math;->max(FF)F

    .line 143
    .line 144
    .line 145
    move-result v6

    .line 146
    invoke-virtual {v2, v6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->o(F)V

    .line 147
    .line 148
    .line 149
    iget v4, v4, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 150
    .line 151
    div-float/2addr v4, v13

    .line 152
    add-float/2addr v4, v8

    .line 153
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    .line 154
    .line 155
    .line 156
    move-result v6

    .line 157
    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F

    .line 158
    .line 159
    .line 160
    move-result v4

    .line 161
    invoke-virtual {v2, v4}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->q(F)V

    .line 162
    .line 163
    .line 164
    invoke-virtual {v1, v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->o(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V

    .line 165
    .line 166
    .line 167
    :try_start_0
    invoke-virtual {v0, v9}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->i(Z)Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;

    .line 168
    .line 169
    .line 170
    move-result-object v4
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 171
    :try_start_1
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->t()F

    .line 172
    .line 173
    .line 174
    move-result v1

    .line 175
    invoke-static {v4, v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->l(Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;F)V

    .line 176
    .line 177
    .line 178
    invoke-virtual {v4, v5}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->R(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;)V

    .line 179
    .line 180
    .line 181
    :goto_1
    array-length v1, v3

    .line 182
    div-int/lit8 v1, v1, 0x8

    .line 183
    .line 184
    if-ge v9, v1, :cond_5

    .line 185
    .line 186
    mul-int/lit8 v1, v9, 0x8

    .line 187
    .line 188
    add-int/lit8 v5, v1, 0x1

    .line 189
    .line 190
    aget v5, v3, v5

    .line 191
    .line 192
    add-int/lit8 v6, v1, 0x5

    .line 193
    .line 194
    aget v22, v3, v6

    .line 195
    .line 196
    sub-float v5, v5, v22

    .line 197
    .line 198
    new-instance v16, Lcom/tom_roush/pdfbox/util/Matrix;

    .line 199
    .line 200
    const/high16 v6, 0x42200000    # 40.0f

    .line 201
    .line 202
    div-float v17, v5, v6

    .line 203
    .line 204
    const v8, 0x3fe66666    # 1.8f

    .line 205
    .line 206
    .line 207
    div-float v20, v17, v8

    .line 208
    .line 209
    add-int/lit8 v8, v1, 0x4

    .line 210
    .line 211
    aget v21, v3, v8

    .line 212
    .line 213
    const/16 v18, 0x0

    .line 214
    .line 215
    const/16 v19, 0x0

    .line 216
    .line 217
    invoke-direct/range {v16 .. v22}, Lcom/tom_roush/pdfbox/util/Matrix;-><init>(FFFFFF)V

    .line 218
    .line 219
    .line 220
    move-object/from16 v8, v16

    .line 221
    .line 222
    invoke-virtual {v4, v8}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->U(Lcom/tom_roush/pdfbox/util/Matrix;)V

    .line 223
    .line 224
    .line 225
    new-instance v8, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;

    .line 226
    .line 227
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->c()Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 228
    .line 229
    .line 230
    move-result-object v10

    .line 231
    invoke-direct {v8, v10}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;-><init>(Lcom/tom_roush/pdfbox/cos/COSStream;)V

    .line 232
    .line 233
    .line 234
    new-instance v10, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 235
    .line 236
    add-int/lit8 v11, v1, 0x2

    .line 237
    .line 238
    aget v12, v3, v11

    .line 239
    .line 240
    aget v13, v3, v1

    .line 241
    .line 242
    sub-float/2addr v12, v13

    .line 243
    div-float/2addr v12, v5

    .line 244
    mul-float/2addr v12, v6

    .line 245
    const/high16 v13, 0x3f000000    # 0.5f

    .line 246
    .line 247
    add-float/2addr v12, v13

    .line 248
    const/high16 v13, 0x41500000    # 13.0f

    .line 249
    .line 250
    const/high16 v2, -0x41000000    # -0.5f

    .line 251
    .line 252
    invoke-direct {v10, v2, v2, v12, v13}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;-><init>(FFFF)V

    .line 253
    .line 254
    .line 255
    invoke-virtual {v8, v10}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->i(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V

    .line 256
    .line 257
    .line 258
    new-instance v2, Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 259
    .line 260
    invoke-direct {v2}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;-><init>()V

    .line 261
    .line 262
    .line 263
    iget-object v10, v8, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDXObject;->c:Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 264
    .line 265
    iget-object v10, v10, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 266
    .line 267
    sget-object v12, Lcom/tom_roush/pdfbox/cos/COSName;->i4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 268
    .line 269
    invoke-virtual {v10, v12, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->U(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;)V

    .line 270
    .line 271
    .line 272
    const-wide/high16 v13, 0x3fe0000000000000L    # 0.5

    .line 273
    .line 274
    invoke-static {v13, v14, v13, v14}, Li3;->e(DD)Li3;

    .line 275
    .line 276
    .line 277
    move-result-object v13

    .line 278
    invoke-virtual {v8, v13}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->j(Li3;)V

    .line 279
    .line 280
    .line 281
    invoke-virtual {v4, v8}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->d(Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 282
    .line 283
    .line 284
    :try_start_2
    new-instance v13, Lcom/tom_roush/pdfbox/pdmodel/PDFormContentStream;

    .line 285
    .line 286
    invoke-direct {v13, v8}, Lcom/tom_roush/pdfbox/pdmodel/PDFormContentStream;-><init>(Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    .line 287
    .line 288
    .line 289
    :try_start_3
    new-instance v14, Lcom/tom_roush/pdfbox/pdmodel/graphics/pattern/PDTilingPattern;

    .line 290
    .line 291
    new-instance v2, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 292
    .line 293
    invoke-direct {v2}, Lcom/tom_roush/pdfbox/cos/COSStream;-><init>()V

    .line 294
    .line 295
    .line 296
    invoke-direct {v14, v2}, Lcom/tom_roush/pdfbox/pdmodel/graphics/pattern/PDAbstractPattern;-><init>(Lcom/tom_roush/pdfbox/cos/COSStream;)V

    .line 297
    .line 298
    .line 299
    move/from16 v18, v6

    .line 300
    .line 301
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->X4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 302
    .line 303
    sget-object v10, Lcom/tom_roush/pdfbox/cos/COSName;->R3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 304
    .line 305
    iget-object v7, v10, Lcom/tom_roush/pdfbox/cos/COSName;->c:Ljava/lang/String;

    .line 306
    .line 307
    invoke-virtual {v2, v6, v7}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->V(Lcom/tom_roush/pdfbox/cos/COSName;Ljava/lang/String;)V

    .line 308
    .line 309
    .line 310
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->S3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 311
    .line 312
    invoke-virtual {v2, v6, v15}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->S(Lcom/tom_roush/pdfbox/cos/COSName;I)V

    .line 313
    .line 314
    .line 315
    new-instance v6, Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 316
    .line 317
    invoke-direct {v6}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;-><init>()V

    .line 318
    .line 319
    .line 320
    invoke-virtual {v2, v12, v6}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->U(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;)V

    .line 321
    .line 322
    .line 323
    new-instance v6, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 324
    .line 325
    const/high16 v7, 0x41400000    # 12.0f

    .line 326
    .line 327
    const/high16 v12, 0x41200000    # 10.0f

    .line 328
    .line 329
    const/4 v15, 0x0

    .line 330
    invoke-direct {v6, v15, v15, v12, v7}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;-><init>(FFFF)V

    .line 331
    .line 332
    .line 333
    sget-object v15, Lcom/tom_roush/pdfbox/cos/COSName;->P:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 334
    .line 335
    iget-object v6, v6, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 336
    .line 337
    invoke-virtual {v2, v15, v6}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 338
    .line 339
    .line 340
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->n5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 341
    .line 342
    invoke-virtual {v2, v6, v12}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->R(Lcom/tom_roush/pdfbox/cos/COSName;F)V

    .line 343
    .line 344
    .line 345
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->s5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 346
    .line 347
    const/high16 v15, 0x41500000    # 13.0f

    .line 348
    .line 349
    invoke-virtual {v2, v6, v15}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->R(Lcom/tom_roush/pdfbox/cos/COSName;F)V

    .line 350
    .line 351
    .line 352
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->O4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 353
    .line 354
    const/4 v15, 0x3

    .line 355
    invoke-virtual {v2, v6, v15}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->S(Lcom/tom_roush/pdfbox/cos/COSName;I)V

    .line 356
    .line 357
    .line 358
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->L3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 359
    .line 360
    const/4 v15, 0x2

    .line 361
    invoke-virtual {v2, v6, v15}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->S(Lcom/tom_roush/pdfbox/cos/COSName;I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 362
    .line 363
    .line 364
    :try_start_4
    new-instance v2, Lcom/tom_roush/pdfbox/pdmodel/PDPatternContentStream;

    .line 365
    .line 366
    invoke-direct {v2, v14}, Lcom/tom_roush/pdfbox/pdmodel/PDPatternContentStream;-><init>(Lcom/tom_roush/pdfbox/pdmodel/graphics/pattern/PDTilingPattern;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 367
    .line 368
    .line 369
    const/4 v6, 0x1

    .line 370
    :try_start_5
    invoke-virtual {v2, v6}, Lcom/tom_roush/pdfbox/pdmodel/PDPatternContentStream;->w(I)V

    .line 371
    .line 372
    .line 373
    invoke-virtual {v2, v6}, Lcom/tom_roush/pdfbox/pdmodel/PDPatternContentStream;->x(I)V

    .line 374
    .line 375
    .line 376
    const/high16 v6, 0x3f800000    # 1.0f

    .line 377
    .line 378
    invoke-virtual {v2, v6}, Lcom/tom_roush/pdfbox/pdmodel/PDPatternContentStream;->y(F)V

    .line 379
    .line 380
    .line 381
    invoke-virtual {v2, v12}, Lcom/tom_roush/pdfbox/pdmodel/PDPatternContentStream;->z(F)V

    .line 382
    .line 383
    .line 384
    const/4 v15, 0x0

    .line 385
    invoke-virtual {v2, v15, v6}, Lcom/tom_roush/pdfbox/pdmodel/PDPatternContentStream;->n(FF)V

    .line 386
    .line 387
    .line 388
    const/high16 v15, 0x40a00000    # 5.0f

    .line 389
    .line 390
    const/high16 v7, 0x41300000    # 11.0f

    .line 391
    .line 392
    invoke-virtual {v2, v15, v7}, Lcom/tom_roush/pdfbox/pdmodel/PDPatternContentStream;->m(FF)V

    .line 393
    .line 394
    .line 395
    invoke-virtual {v2, v12, v6}, Lcom/tom_roush/pdfbox/pdmodel/PDPatternContentStream;->m(FF)V

    .line 396
    .line 397
    .line 398
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/PDPatternContentStream;->p()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 399
    .line 400
    .line 401
    :try_start_6
    invoke-static {v2}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 402
    .line 403
    .line 404
    invoke-virtual {v8}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->e()Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 405
    .line 406
    .line 407
    move-result-object v2

    .line 408
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 409
    .line 410
    .line 411
    const-string v6, "p"

    .line 412
    .line 413
    invoke-virtual {v2, v10, v6, v14}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->a(Lcom/tom_roush/pdfbox/cos/COSName;Ljava/lang/String;Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;)Lcom/tom_roush/pdfbox/cos/COSName;

    .line 414
    .line 415
    .line 416
    aget v2, v3, v11

    .line 417
    .line 418
    aget v1, v3, v1

    .line 419
    .line 420
    sub-float/2addr v2, v1

    .line 421
    div-float/2addr v2, v5

    .line 422
    mul-float v2, v2, v18

    .line 423
    .line 424
    const/high16 v1, 0x41400000    # 12.0f

    .line 425
    .line 426
    const/4 v15, 0x0

    .line 427
    invoke-virtual {v13, v15, v15, v2, v1}, Lcom/tom_roush/pdfbox/pdmodel/PDFormContentStream;->b(FFFF)V

    .line 428
    .line 429
    .line 430
    invoke-virtual {v13}, Lcom/tom_roush/pdfbox/pdmodel/PDFormContentStream;->g()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 431
    .line 432
    .line 433
    :try_start_7
    invoke-static {v13}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 434
    .line 435
    .line 436
    add-int/lit8 v9, v9, 0x1

    .line 437
    .line 438
    move v7, v15

    .line 439
    const/4 v14, 0x2

    .line 440
    const/4 v15, 0x1

    .line 441
    goto/16 :goto_1

    .line 442
    .line 443
    :catchall_0
    move-exception v0

    .line 444
    move-object v2, v4

    .line 445
    goto :goto_5

    .line 446
    :catch_0
    move-exception v0

    .line 447
    move-object v2, v4

    .line 448
    goto :goto_4

    .line 449
    :catchall_1
    move-exception v0

    .line 450
    move-object v2, v13

    .line 451
    goto :goto_3

    .line 452
    :catchall_2
    move-exception v0

    .line 453
    goto :goto_2

    .line 454
    :catchall_3
    move-exception v0

    .line 455
    const/4 v2, 0x0

    .line 456
    :goto_2
    :try_start_8
    invoke-static {v2}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 457
    .line 458
    .line 459
    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 460
    :catchall_4
    move-exception v0

    .line 461
    const/4 v2, 0x0

    .line 462
    :goto_3
    :try_start_9
    invoke-static {v2}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 463
    .line 464
    .line 465
    throw v0
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 466
    :cond_5
    invoke-static {v4}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 467
    .line 468
    .line 469
    return-void

    .line 470
    :catchall_5
    move-exception v0

    .line 471
    const/4 v2, 0x0

    .line 472
    goto :goto_5

    .line 473
    :catch_1
    move-exception v0

    .line 474
    const/4 v2, 0x0

    .line 475
    :goto_4
    :try_start_a
    const-string v1, "PdfBox-Android"

    .line 476
    .line 477
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 478
    .line 479
    .line 480
    move-result-object v3

    .line 481
    invoke-static {v1, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    .line 482
    .line 483
    .line 484
    invoke-static {v2}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 485
    .line 486
    .line 487
    return-void

    .line 488
    :catchall_6
    move-exception v0

    .line 489
    :goto_5
    invoke-static {v2}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 490
    .line 491
    .line 492
    throw v0

    .line 493
    :cond_6
    :goto_6
    return-void
.end method
