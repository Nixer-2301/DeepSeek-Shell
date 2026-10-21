.class public Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDHighlightAppearanceHandler;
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
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationTextMarkup;->I()[F

    .line 8
    .line 9
    .line 10
    move-result-object v2

    .line 11
    if-nez v2, :cond_0

    .line 12
    .line 13
    goto/16 :goto_c

    .line 14
    .line 15
    :cond_0
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->e0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 16
    .line 17
    invoke-virtual {v1, v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->h(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 18
    .line 19
    .line 20
    move-result-object v3

    .line 21
    if-eqz v3, :cond_c

    .line 22
    .line 23
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;->a()[F

    .line 24
    .line 25
    .line 26
    move-result-object v4

    .line 27
    array-length v4, v4

    .line 28
    if-nez v4, :cond_1

    .line 29
    .line 30
    goto/16 :goto_c

    .line 31
    .line 32
    :cond_1
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->k()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 33
    .line 34
    .line 35
    move-result-object v4

    .line 36
    if-nez v4, :cond_2

    .line 37
    .line 38
    goto/16 :goto_c

    .line 39
    .line 40
    :cond_2
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->s()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;

    .line 41
    .line 42
    .line 43
    move-result-object v5

    .line 44
    invoke-static {v1, v5}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->a(Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;)Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;

    .line 45
    .line 46
    .line 47
    move-result-object v5

    .line 48
    const/4 v6, 0x1

    .line 49
    const v7, 0x7f7fffff    # Float.MAX_VALUE

    .line 50
    .line 51
    .line 52
    const/4 v8, 0x0

    .line 53
    move v9, v7

    .line 54
    move v10, v9

    .line 55
    move v11, v8

    .line 56
    move v7, v6

    .line 57
    :goto_0
    array-length v12, v2

    .line 58
    div-int/lit8 v12, v12, 0x2

    .line 59
    .line 60
    if-ge v11, v12, :cond_3

    .line 61
    .line 62
    mul-int/lit8 v12, v11, 0x2

    .line 63
    .line 64
    aget v13, v2, v12

    .line 65
    .line 66
    add-int/lit8 v12, v12, 0x1

    .line 67
    .line 68
    aget v12, v2, v12

    .line 69
    .line 70
    invoke-static {v9, v13}, Ljava/lang/Math;->min(FF)F

    .line 71
    .line 72
    .line 73
    move-result v9

    .line 74
    invoke-static {v10, v12}, Ljava/lang/Math;->min(FF)F

    .line 75
    .line 76
    .line 77
    move-result v10

    .line 78
    invoke-static {v6, v13}, Ljava/lang/Math;->max(FF)F

    .line 79
    .line 80
    .line 81
    move-result v6

    .line 82
    invoke-static {v7, v12}, Ljava/lang/Math;->max(FF)F

    .line 83
    .line 84
    .line 85
    move-result v7

    .line 86
    add-int/lit8 v11, v11, 0x1

    .line 87
    .line 88
    goto :goto_0

    .line 89
    :cond_3
    const/4 v11, 0x0

    .line 90
    move v12, v8

    .line 91
    move v13, v11

    .line 92
    :goto_1
    array-length v14, v2

    .line 93
    div-int/lit8 v14, v14, 0x8

    .line 94
    .line 95
    const/high16 v15, 0x40800000    # 4.0f

    .line 96
    .line 97
    if-ge v12, v14, :cond_4

    .line 98
    .line 99
    aget v14, v2, v12

    .line 100
    .line 101
    add-int/lit8 v16, v12, 0x4

    .line 102
    .line 103
    aget v16, v2, v16

    .line 104
    .line 105
    sub-float v14, v14, v16

    .line 106
    .line 107
    div-float/2addr v14, v15

    .line 108
    add-int/lit8 v16, v12, 0x1

    .line 109
    .line 110
    aget v17, v2, v16

    .line 111
    .line 112
    add-int/lit8 v12, v12, 0x5

    .line 113
    .line 114
    aget v12, v2, v12

    .line 115
    .line 116
    sub-float v17, v17, v12

    .line 117
    .line 118
    div-float v12, v17, v15

    .line 119
    .line 120
    invoke-static {v14, v12}, Ljava/lang/Math;->max(FF)F

    .line 121
    .line 122
    .line 123
    move-result v12

    .line 124
    invoke-static {v12, v13}, Ljava/lang/Math;->max(FF)F

    .line 125
    .line 126
    .line 127
    move-result v13

    .line 128
    move/from16 v12, v16

    .line 129
    .line 130
    goto :goto_1

    .line 131
    :cond_4
    iget v12, v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 132
    .line 133
    const/high16 v14, 0x40000000    # 2.0f

    .line 134
    .line 135
    div-float/2addr v12, v14

    .line 136
    sub-float/2addr v9, v12

    .line 137
    sub-float/2addr v9, v13

    .line 138
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 139
    .line 140
    .line 141
    move-result v12

    .line 142
    invoke-static {v9, v12}, Ljava/lang/Math;->min(FF)F

    .line 143
    .line 144
    .line 145
    move-result v9

    .line 146
    invoke-virtual {v4, v9}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->k(F)V

    .line 147
    .line 148
    .line 149
    iget v9, v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 150
    .line 151
    div-float/2addr v9, v14

    .line 152
    sub-float/2addr v10, v9

    .line 153
    sub-float/2addr v10, v13

    .line 154
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 155
    .line 156
    .line 157
    move-result v9

    .line 158
    invoke-static {v10, v9}, Ljava/lang/Math;->min(FF)F

    .line 159
    .line 160
    .line 161
    move-result v9

    .line 162
    invoke-virtual {v4, v9}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->l(F)V

    .line 163
    .line 164
    .line 165
    iget v9, v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 166
    .line 167
    add-float/2addr v6, v9

    .line 168
    add-float/2addr v6, v13

    .line 169
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->h()F

    .line 170
    .line 171
    .line 172
    move-result v9

    .line 173
    invoke-static {v6, v9}, Ljava/lang/Math;->max(FF)F

    .line 174
    .line 175
    .line 176
    move-result v6

    .line 177
    invoke-virtual {v4, v6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->o(F)V

    .line 178
    .line 179
    .line 180
    iget v5, v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 181
    .line 182
    add-float/2addr v7, v5

    .line 183
    add-float/2addr v7, v13

    .line 184
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    .line 185
    .line 186
    .line 187
    move-result v5

    .line 188
    invoke-static {v7, v5}, Ljava/lang/Math;->max(FF)F

    .line 189
    .line 190
    .line 191
    move-result v5

    .line 192
    invoke-virtual {v4, v5}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->q(F)V

    .line 193
    .line 194
    .line 195
    invoke-virtual {v1, v4}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->o(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V

    .line 196
    .line 197
    .line 198
    const/4 v4, 0x0

    .line 199
    :try_start_0
    invoke-virtual {v0, v8}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->i(Z)Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;

    .line 200
    .line 201
    .line 202
    move-result-object v5
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_8

    .line 203
    :try_start_1
    new-instance v6, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDExtendedGraphicsState;

    .line 204
    .line 205
    invoke-direct {v6}, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDExtendedGraphicsState;-><init>()V

    .line 206
    .line 207
    .line 208
    new-instance v7, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDExtendedGraphicsState;

    .line 209
    .line 210
    invoke-direct {v7}, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDExtendedGraphicsState;-><init>()V

    .line 211
    .line 212
    .line 213
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDExtendedGraphicsState;->e()V

    .line 214
    .line 215
    .line 216
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->t()F

    .line 217
    .line 218
    .line 219
    move-result v9

    .line 220
    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 221
    .line 222
    .line 223
    move-result-object v9

    .line 224
    invoke-virtual {v6, v9}, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDExtendedGraphicsState;->i(Ljava/lang/Float;)V

    .line 225
    .line 226
    .line 227
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->t()F

    .line 228
    .line 229
    .line 230
    move-result v9

    .line 231
    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 232
    .line 233
    .line 234
    move-result-object v9

    .line 235
    invoke-virtual {v6, v9}, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDExtendedGraphicsState;->h(Ljava/lang/Float;)V

    .line 236
    .line 237
    .line 238
    invoke-virtual {v7}, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDExtendedGraphicsState;->e()V

    .line 239
    .line 240
    .line 241
    sget-object v9, Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/BlendMode;->b:Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/SeparableBlendMode;

    .line 242
    .line 243
    invoke-virtual {v7, v9}, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDExtendedGraphicsState;->f(Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/SeparableBlendMode;)V

    .line 244
    .line 245
    .line 246
    invoke-virtual {v5, v6}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->I(Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDExtendedGraphicsState;)V

    .line 247
    .line 248
    .line 249
    invoke-virtual {v5, v7}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->I(Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDExtendedGraphicsState;)V

    .line 250
    .line 251
    .line 252
    new-instance v6, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;

    .line 253
    .line 254
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->c()Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 255
    .line 256
    .line 257
    move-result-object v7

    .line 258
    invoke-direct {v6, v7}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;-><init>(Lcom/tom_roush/pdfbox/cos/COSStream;)V

    .line 259
    .line 260
    .line 261
    iget-object v7, v6, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDXObject;->c:Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 262
    .line 263
    new-instance v9, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;

    .line 264
    .line 265
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->c()Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 266
    .line 267
    .line 268
    move-result-object v0

    .line 269
    invoke-direct {v9, v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;-><init>(Lcom/tom_roush/pdfbox/cos/COSStream;)V

    .line 270
    .line 271
    .line 272
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 273
    .line 274
    invoke-direct {v0}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;-><init>()V

    .line 275
    .line 276
    .line 277
    iget-object v10, v7, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 278
    .line 279
    sget-object v12, Lcom/tom_roush/pdfbox/cos/COSName;->i4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 280
    .line 281
    invoke-virtual {v10, v12, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->U(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    .line 282
    .line 283
    .line 284
    :try_start_2
    new-instance v10, Lcom/tom_roush/pdfbox/pdmodel/PDFormContentStream;

    .line 285
    .line 286
    invoke-direct {v10, v6}, Lcom/tom_roush/pdfbox/pdmodel/PDFormContentStream;-><init>(Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_7

    .line 287
    .line 288
    .line 289
    :try_start_3
    invoke-virtual {v10, v9}, Lcom/tom_roush/pdfbox/pdmodel/PDFormContentStream;->d(Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    .line 290
    .line 291
    .line 292
    :try_start_4
    invoke-static {v10}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 293
    .line 294
    .line 295
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->k()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 296
    .line 297
    .line 298
    move-result-object v0

    .line 299
    invoke-virtual {v6, v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->i(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V

    .line 300
    .line 301
    .line 302
    new-instance v0, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 303
    .line 304
    invoke-direct {v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;-><init>()V

    .line 305
    .line 306
    .line 307
    sget-object v10, Lcom/tom_roush/pdfbox/cos/COSName;->r4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 308
    .line 309
    sget-object v12, Lcom/tom_roush/pdfbox/cos/COSName;->U4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 310
    .line 311
    invoke-virtual {v0, v10, v12}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 312
    .line 313
    .line 314
    iget-object v7, v7, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 315
    .line 316
    sget-object v10, Lcom/tom_roush/pdfbox/cos/COSName;->b2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 317
    .line 318
    invoke-virtual {v7, v10, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 319
    .line 320
    .line 321
    invoke-virtual {v5, v6}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->d(Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;)V

    .line 322
    .line 323
    .line 324
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->k()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 325
    .line 326
    .line 327
    move-result-object v0

    .line 328
    invoke-virtual {v9, v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->i(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    .line 329
    .line 330
    .line 331
    :try_start_5
    new-instance v1, Lcom/tom_roush/pdfbox/pdmodel/PDFormContentStream;

    .line 332
    .line 333
    invoke-direct {v1, v9}, Lcom/tom_roush/pdfbox/pdmodel/PDFormContentStream;-><init>(Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 334
    .line 335
    .line 336
    :try_start_6
    invoke-virtual {v1, v3}, Lcom/tom_roush/pdfbox/pdmodel/PDFormContentStream;->o(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;)V

    .line 337
    .line 338
    .line 339
    :goto_2
    add-int/lit8 v0, v8, 0x7

    .line 340
    .line 341
    array-length v3, v2

    .line 342
    if-ge v0, v3, :cond_b

    .line 343
    .line 344
    aget v3, v2, v8

    .line 345
    .line 346
    add-int/lit8 v4, v8, 0x4

    .line 347
    .line 348
    aget v6, v2, v4

    .line 349
    .line 350
    invoke-static {v3, v6}, Ljava/lang/Float;->compare(FF)I

    .line 351
    .line 352
    .line 353
    move-result v3

    .line 354
    if-nez v3, :cond_5

    .line 355
    .line 356
    add-int/lit8 v3, v8, 0x1

    .line 357
    .line 358
    aget v6, v2, v3

    .line 359
    .line 360
    add-int/lit8 v7, v8, 0x3

    .line 361
    .line 362
    aget v7, v2, v7

    .line 363
    .line 364
    invoke-static {v6, v7}, Ljava/lang/Float;->compare(FF)I

    .line 365
    .line 366
    .line 367
    move-result v6

    .line 368
    if-nez v6, :cond_5

    .line 369
    .line 370
    add-int/lit8 v6, v8, 0x2

    .line 371
    .line 372
    aget v6, v2, v6

    .line 373
    .line 374
    add-int/lit8 v7, v8, 0x6

    .line 375
    .line 376
    aget v7, v2, v7

    .line 377
    .line 378
    invoke-static {v6, v7}, Ljava/lang/Float;->compare(FF)I

    .line 379
    .line 380
    .line 381
    move-result v6

    .line 382
    if-nez v6, :cond_5

    .line 383
    .line 384
    add-int/lit8 v6, v8, 0x5

    .line 385
    .line 386
    aget v7, v2, v6

    .line 387
    .line 388
    aget v9, v2, v0

    .line 389
    .line 390
    invoke-static {v7, v9}, Ljava/lang/Float;->compare(FF)I

    .line 391
    .line 392
    .line 393
    move-result v7

    .line 394
    if-nez v7, :cond_5

    .line 395
    .line 396
    aget v3, v2, v3

    .line 397
    .line 398
    aget v6, v2, v6

    .line 399
    .line 400
    :goto_3
    sub-float/2addr v3, v6

    .line 401
    div-float/2addr v3, v15

    .line 402
    goto :goto_4

    .line 403
    :catchall_0
    move-exception v0

    .line 404
    move-object v4, v1

    .line 405
    goto/16 :goto_8

    .line 406
    .line 407
    :cond_5
    add-int/lit8 v3, v8, 0x1

    .line 408
    .line 409
    aget v3, v2, v3

    .line 410
    .line 411
    add-int/lit8 v6, v8, 0x5

    .line 412
    .line 413
    aget v6, v2, v6

    .line 414
    .line 415
    invoke-static {v3, v6}, Ljava/lang/Float;->compare(FF)I

    .line 416
    .line 417
    .line 418
    move-result v3

    .line 419
    if-nez v3, :cond_6

    .line 420
    .line 421
    aget v3, v2, v8

    .line 422
    .line 423
    add-int/lit8 v6, v8, 0x2

    .line 424
    .line 425
    aget v6, v2, v6

    .line 426
    .line 427
    invoke-static {v3, v6}, Ljava/lang/Float;->compare(FF)I

    .line 428
    .line 429
    .line 430
    move-result v3

    .line 431
    if-nez v3, :cond_6

    .line 432
    .line 433
    add-int/lit8 v3, v8, 0x3

    .line 434
    .line 435
    aget v3, v2, v3

    .line 436
    .line 437
    aget v6, v2, v0

    .line 438
    .line 439
    invoke-static {v3, v6}, Ljava/lang/Float;->compare(FF)I

    .line 440
    .line 441
    .line 442
    move-result v3

    .line 443
    if-nez v3, :cond_6

    .line 444
    .line 445
    aget v3, v2, v4

    .line 446
    .line 447
    add-int/lit8 v6, v8, 0x6

    .line 448
    .line 449
    aget v6, v2, v6

    .line 450
    .line 451
    invoke-static {v3, v6}, Ljava/lang/Float;->compare(FF)I

    .line 452
    .line 453
    .line 454
    move-result v3

    .line 455
    if-nez v3, :cond_6

    .line 456
    .line 457
    aget v3, v2, v8

    .line 458
    .line 459
    aget v6, v2, v4

    .line 460
    .line 461
    goto :goto_3

    .line 462
    :cond_6
    move v3, v11

    .line 463
    :goto_4
    aget v6, v2, v4

    .line 464
    .line 465
    add-int/lit8 v7, v8, 0x5

    .line 466
    .line 467
    aget v9, v2, v7

    .line 468
    .line 469
    invoke-virtual {v1, v6, v9}, Lcom/tom_roush/pdfbox/pdmodel/PDFormContentStream;->n(FF)V

    .line 470
    .line 471
    .line 472
    aget v6, v2, v8

    .line 473
    .line 474
    aget v9, v2, v4

    .line 475
    .line 476
    invoke-static {v6, v9}, Ljava/lang/Float;->compare(FF)I

    .line 477
    .line 478
    .line 479
    move-result v6
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 480
    if-nez v6, :cond_7

    .line 481
    .line 482
    :try_start_7
    aget v4, v2, v4

    .line 483
    .line 484
    sub-float v17, v4, v3

    .line 485
    .line 486
    aget v4, v2, v7

    .line 487
    .line 488
    add-float v18, v4, v3

    .line 489
    .line 490
    aget v21, v2, v8

    .line 491
    .line 492
    sub-float v19, v21, v3

    .line 493
    .line 494
    add-int/lit8 v4, v8, 0x1

    .line 495
    .line 496
    aget v22, v2, v4
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 497
    .line 498
    sub-float v20, v22, v3

    .line 499
    .line 500
    move-object/from16 v16, v1

    .line 501
    .line 502
    :try_start_8
    invoke-virtual/range {v16 .. v22}, Lcom/tom_roush/pdfbox/pdmodel/PDFormContentStream;->c(FFFFFF)V

    .line 503
    .line 504
    .line 505
    move-object/from16 v4, v16

    .line 506
    .line 507
    goto :goto_6

    .line 508
    :catchall_1
    move-exception v0

    .line 509
    :goto_5
    move-object/from16 v4, v16

    .line 510
    .line 511
    goto/16 :goto_8

    .line 512
    .line 513
    :catchall_2
    move-exception v0

    .line 514
    move-object/from16 v16, v1

    .line 515
    .line 516
    goto :goto_5

    .line 517
    :cond_7
    move-object/from16 v16, v1

    .line 518
    .line 519
    aget v1, v2, v7

    .line 520
    .line 521
    add-int/lit8 v6, v8, 0x1

    .line 522
    .line 523
    aget v9, v2, v6

    .line 524
    .line 525
    invoke-static {v1, v9}, Ljava/lang/Float;->compare(FF)I

    .line 526
    .line 527
    .line 528
    move-result v1

    .line 529
    if-nez v1, :cond_8

    .line 530
    .line 531
    aget v1, v2, v4

    .line 532
    .line 533
    add-float v17, v1, v3

    .line 534
    .line 535
    aget v1, v2, v7

    .line 536
    .line 537
    add-float v18, v1, v3

    .line 538
    .line 539
    aget v21, v2, v8

    .line 540
    .line 541
    sub-float v19, v21, v3

    .line 542
    .line 543
    aget v22, v2, v6

    .line 544
    .line 545
    add-float v20, v22, v3

    .line 546
    .line 547
    invoke-virtual/range {v16 .. v22}, Lcom/tom_roush/pdfbox/pdmodel/PDFormContentStream;->c(FFFFFF)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 548
    .line 549
    .line 550
    move-object/from16 v4, v16

    .line 551
    .line 552
    goto :goto_6

    .line 553
    :cond_8
    move-object/from16 v4, v16

    .line 554
    .line 555
    :try_start_9
    aget v1, v2, v8

    .line 556
    .line 557
    aget v6, v2, v6

    .line 558
    .line 559
    invoke-virtual {v4, v1, v6}, Lcom/tom_roush/pdfbox/pdmodel/PDFormContentStream;->m(FF)V

    .line 560
    .line 561
    .line 562
    :goto_6
    add-int/lit8 v1, v8, 0x2

    .line 563
    .line 564
    aget v6, v2, v1

    .line 565
    .line 566
    add-int/lit8 v7, v8, 0x3

    .line 567
    .line 568
    aget v9, v2, v7

    .line 569
    .line 570
    invoke-virtual {v4, v6, v9}, Lcom/tom_roush/pdfbox/pdmodel/PDFormContentStream;->m(FF)V

    .line 571
    .line 572
    .line 573
    aget v6, v2, v1

    .line 574
    .line 575
    add-int/lit8 v9, v8, 0x6

    .line 576
    .line 577
    aget v10, v2, v9

    .line 578
    .line 579
    invoke-static {v6, v10}, Ljava/lang/Float;->compare(FF)I

    .line 580
    .line 581
    .line 582
    move-result v6
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 583
    if-nez v6, :cond_9

    .line 584
    .line 585
    :try_start_a
    aget v1, v2, v1

    .line 586
    .line 587
    add-float v17, v1, v3

    .line 588
    .line 589
    aget v1, v2, v7

    .line 590
    .line 591
    sub-float v18, v1, v3

    .line 592
    .line 593
    aget v21, v2, v9

    .line 594
    .line 595
    add-float v19, v21, v3

    .line 596
    .line 597
    aget v22, v2, v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 598
    .line 599
    add-float v20, v22, v3

    .line 600
    .line 601
    move-object/from16 v16, v4

    .line 602
    .line 603
    :try_start_b
    invoke-virtual/range {v16 .. v22}, Lcom/tom_roush/pdfbox/pdmodel/PDFormContentStream;->c(FFFFFF)V

    .line 604
    .line 605
    .line 606
    move-object/from16 v4, v16

    .line 607
    .line 608
    goto :goto_7

    .line 609
    :catchall_3
    move-exception v0

    .line 610
    move-object/from16 v16, v4

    .line 611
    .line 612
    goto :goto_8

    .line 613
    :cond_9
    move-object/from16 v16, v4

    .line 614
    .line 615
    aget v4, v2, v7

    .line 616
    .line 617
    aget v6, v2, v0

    .line 618
    .line 619
    invoke-static {v4, v6}, Ljava/lang/Float;->compare(FF)I

    .line 620
    .line 621
    .line 622
    move-result v4

    .line 623
    if-nez v4, :cond_a

    .line 624
    .line 625
    aget v1, v2, v1

    .line 626
    .line 627
    sub-float v17, v1, v3

    .line 628
    .line 629
    aget v1, v2, v7

    .line 630
    .line 631
    sub-float v18, v1, v3

    .line 632
    .line 633
    aget v21, v2, v9

    .line 634
    .line 635
    add-float v19, v21, v3

    .line 636
    .line 637
    aget v22, v2, v0

    .line 638
    .line 639
    sub-float v20, v22, v3

    .line 640
    .line 641
    invoke-virtual/range {v16 .. v22}, Lcom/tom_roush/pdfbox/pdmodel/PDFormContentStream;->c(FFFFFF)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .line 642
    .line 643
    .line 644
    move-object/from16 v4, v16

    .line 645
    .line 646
    goto :goto_7

    .line 647
    :cond_a
    move-object/from16 v4, v16

    .line 648
    .line 649
    :try_start_c
    aget v1, v2, v9

    .line 650
    .line 651
    aget v0, v2, v0

    .line 652
    .line 653
    invoke-virtual {v4, v1, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDFormContentStream;->m(FF)V

    .line 654
    .line 655
    .line 656
    :goto_7
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/pdmodel/PDFormContentStream;->g()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    .line 657
    .line 658
    .line 659
    add-int/lit8 v8, v8, 0x8

    .line 660
    .line 661
    move-object v1, v4

    .line 662
    goto/16 :goto_2

    .line 663
    .line 664
    :catchall_4
    move-exception v0

    .line 665
    goto :goto_8

    .line 666
    :cond_b
    move-object v4, v1

    .line 667
    :try_start_d
    invoke-static {v4}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_0
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    .line 668
    .line 669
    .line 670
    invoke-static {v5}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 671
    .line 672
    .line 673
    return-void

    .line 674
    :catchall_5
    move-exception v0

    .line 675
    move-object v4, v5

    .line 676
    goto :goto_b

    .line 677
    :catch_0
    move-exception v0

    .line 678
    move-object v4, v5

    .line 679
    goto :goto_a

    .line 680
    :goto_8
    :try_start_e
    invoke-static {v4}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 681
    .line 682
    .line 683
    throw v0

    .line 684
    :catchall_6
    move-exception v0

    .line 685
    move-object v4, v10

    .line 686
    goto :goto_9

    .line 687
    :catchall_7
    move-exception v0

    .line 688
    :goto_9
    invoke-static {v4}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 689
    .line 690
    .line 691
    throw v0
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_0
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    .line 692
    :catchall_8
    move-exception v0

    .line 693
    goto :goto_b

    .line 694
    :catch_1
    move-exception v0

    .line 695
    :goto_a
    :try_start_f
    const-string v1, "PdfBox-Android"

    .line 696
    .line 697
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 698
    .line 699
    .line 700
    move-result-object v2

    .line 701
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_8

    .line 702
    .line 703
    .line 704
    invoke-static {v4}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 705
    .line 706
    .line 707
    return-void

    .line 708
    :goto_b
    invoke-static {v4}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 709
    .line 710
    .line 711
    throw v0

    .line 712
    :cond_c
    :goto_c
    return-void
.end method
