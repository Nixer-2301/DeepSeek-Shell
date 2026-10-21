.class public Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDStrikeoutAppearanceHandler;
.super Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final a()V
    .locals 18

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
    goto/16 :goto_5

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
    goto/16 :goto_5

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
    if-eqz v5, :cond_9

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
    goto/16 :goto_5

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
    div-int/lit8 v13, v13, 0x2

    .line 72
    .line 73
    if-ge v12, v13, :cond_4

    .line 74
    .line 75
    mul-int/lit8 v13, v12, 0x2

    .line 76
    .line 77
    aget v14, v3, v13

    .line 78
    .line 79
    add-int/lit8 v13, v13, 0x1

    .line 80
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
    iget v6, v4, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 150
    .line 151
    div-float/2addr v6, v13

    .line 152
    add-float/2addr v6, v8

    .line 153
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    .line 154
    .line 155
    .line 156
    move-result v8

    .line 157
    invoke-static {v6, v8}, Ljava/lang/Math;->max(FF)F

    .line 158
    .line 159
    .line 160
    move-result v6

    .line 161
    invoke-virtual {v2, v6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->q(F)V

    .line 162
    .line 163
    .line 164
    invoke-virtual {v1, v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->o(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V

    .line 165
    .line 166
    .line 167
    const/4 v2, 0x0

    .line 168
    :try_start_0
    invoke-virtual {v0, v9}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->i(Z)Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;

    .line 169
    .line 170
    .line 171
    move-result-object v2

    .line 172
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->t()F

    .line 173
    .line 174
    .line 175
    move-result v0

    .line 176
    invoke-static {v2, v0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->l(Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;F)V

    .line 177
    .line 178
    .line 179
    invoke-virtual {v2, v5}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->R(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;)V

    .line 180
    .line 181
    .line 182
    iget-object v0, v4, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->a:[F

    .line 183
    .line 184
    if-eqz v0, :cond_5

    .line 185
    .line 186
    invoke-virtual {v2, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->K([F)V

    .line 187
    .line 188
    .line 189
    goto :goto_1

    .line 190
    :catchall_0
    move-exception v0

    .line 191
    goto/16 :goto_4

    .line 192
    .line 193
    :catch_0
    move-exception v0

    .line 194
    goto/16 :goto_3

    .line 195
    .line 196
    :cond_5
    :goto_1
    iget v0, v4, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 197
    .line 198
    invoke-virtual {v2, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->M(F)V

    .line 199
    .line 200
    .line 201
    :goto_2
    array-length v0, v3

    .line 202
    div-int/lit8 v0, v0, 0x8

    .line 203
    .line 204
    if-ge v9, v0, :cond_8

    .line 205
    .line 206
    mul-int/lit8 v0, v9, 0x8

    .line 207
    .line 208
    aget v1, v3, v0

    .line 209
    .line 210
    add-int/lit8 v5, v0, 0x4

    .line 211
    .line 212
    aget v6, v3, v5

    .line 213
    .line 214
    sub-float/2addr v1, v6

    .line 215
    float-to-double v10, v1

    .line 216
    const-wide/high16 v14, 0x4000000000000000L    # 2.0

    .line 217
    .line 218
    invoke-static {v10, v11, v14, v15}, Ljava/lang/Math;->pow(DD)D

    .line 219
    .line 220
    .line 221
    move-result-wide v10

    .line 222
    add-int/lit8 v1, v0, 0x1

    .line 223
    .line 224
    aget v6, v3, v1

    .line 225
    .line 226
    add-int/lit8 v8, v0, 0x5

    .line 227
    .line 228
    aget v12, v3, v8

    .line 229
    .line 230
    sub-float/2addr v6, v12

    .line 231
    move/from16 p0, v8

    .line 232
    .line 233
    float-to-double v7, v6

    .line 234
    invoke-static {v7, v8, v14, v15}, Ljava/lang/Math;->pow(DD)D

    .line 235
    .line 236
    .line 237
    move-result-wide v6

    .line 238
    add-double/2addr v10, v6

    .line 239
    invoke-static {v10, v11}, Ljava/lang/Math;->sqrt(D)D

    .line 240
    .line 241
    .line 242
    move-result-wide v6

    .line 243
    double-to-float v6, v6

    .line 244
    aget v7, v3, v5

    .line 245
    .line 246
    aget v8, v3, p0

    .line 247
    .line 248
    const/4 v12, 0x0

    .line 249
    invoke-static {v6, v12}, Ljava/lang/Float;->compare(FF)I

    .line 250
    .line 251
    .line 252
    move-result v10

    .line 253
    if-eqz v10, :cond_6

    .line 254
    .line 255
    aget v10, v3, v0

    .line 256
    .line 257
    aget v5, v3, v5

    .line 258
    .line 259
    sub-float/2addr v10, v5

    .line 260
    div-float/2addr v10, v6

    .line 261
    div-float v5, v6, v13

    .line 262
    .line 263
    iget v11, v4, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 264
    .line 265
    sub-float/2addr v5, v11

    .line 266
    mul-float/2addr v10, v5

    .line 267
    add-float/2addr v7, v10

    .line 268
    aget v1, v3, v1

    .line 269
    .line 270
    aget v10, v3, p0

    .line 271
    .line 272
    sub-float/2addr v1, v10

    .line 273
    div-float/2addr v1, v6

    .line 274
    mul-float/2addr v1, v5

    .line 275
    add-float/2addr v8, v1

    .line 276
    :cond_6
    add-int/lit8 v1, v0, 0x2

    .line 277
    .line 278
    aget v5, v3, v1

    .line 279
    .line 280
    add-int/lit8 v6, v0, 0x6

    .line 281
    .line 282
    aget v10, v3, v6

    .line 283
    .line 284
    sub-float/2addr v5, v10

    .line 285
    float-to-double v10, v5

    .line 286
    invoke-static {v10, v11, v14, v15}, Ljava/lang/Math;->pow(DD)D

    .line 287
    .line 288
    .line 289
    move-result-wide v10

    .line 290
    add-int/lit8 v5, v0, 0x3

    .line 291
    .line 292
    aget v16, v3, v5

    .line 293
    .line 294
    add-int/lit8 v0, v0, 0x7

    .line 295
    .line 296
    aget v17, v3, v0

    .line 297
    .line 298
    sub-float v12, v16, v17

    .line 299
    .line 300
    move/from16 v17, v0

    .line 301
    .line 302
    move/from16 v16, v1

    .line 303
    .line 304
    float-to-double v0, v12

    .line 305
    invoke-static {v0, v1, v14, v15}, Ljava/lang/Math;->pow(DD)D

    .line 306
    .line 307
    .line 308
    move-result-wide v0

    .line 309
    add-double/2addr v10, v0

    .line 310
    invoke-static {v10, v11}, Ljava/lang/Math;->sqrt(D)D

    .line 311
    .line 312
    .line 313
    move-result-wide v0

    .line 314
    double-to-float v0, v0

    .line 315
    aget v1, v3, v6

    .line 316
    .line 317
    aget v10, v3, v17

    .line 318
    .line 319
    const/4 v12, 0x0

    .line 320
    invoke-static {v0, v12}, Ljava/lang/Float;->compare(FF)I

    .line 321
    .line 322
    .line 323
    move-result v11

    .line 324
    if-eqz v11, :cond_7

    .line 325
    .line 326
    aget v11, v3, v16

    .line 327
    .line 328
    aget v6, v3, v6

    .line 329
    .line 330
    sub-float/2addr v11, v6

    .line 331
    div-float/2addr v11, v0

    .line 332
    div-float v6, v0, v13

    .line 333
    .line 334
    iget v14, v4, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 335
    .line 336
    sub-float/2addr v6, v14

    .line 337
    mul-float/2addr v11, v6

    .line 338
    add-float/2addr v1, v11

    .line 339
    aget v5, v3, v5

    .line 340
    .line 341
    aget v11, v3, v17

    .line 342
    .line 343
    sub-float/2addr v5, v11

    .line 344
    div-float/2addr v5, v0

    .line 345
    mul-float/2addr v5, v6

    .line 346
    add-float/2addr v10, v5

    .line 347
    :cond_7
    invoke-virtual {v2, v7, v8}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->n(FF)V

    .line 348
    .line 349
    .line 350
    invoke-virtual {v2, v1, v10}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->m(FF)V

    .line 351
    .line 352
    .line 353
    add-int/lit8 v9, v9, 0x1

    .line 354
    .line 355
    move v7, v12

    .line 356
    goto/16 :goto_2

    .line 357
    .line 358
    :cond_8
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->p()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 359
    .line 360
    .line 361
    invoke-static {v2}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 362
    .line 363
    .line 364
    return-void

    .line 365
    :goto_3
    :try_start_1
    const-string v1, "PdfBox-Android"

    .line 366
    .line 367
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 368
    .line 369
    .line 370
    move-result-object v3

    .line 371
    invoke-static {v1, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 372
    .line 373
    .line 374
    invoke-static {v2}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 375
    .line 376
    .line 377
    return-void

    .line 378
    :goto_4
    invoke-static {v2}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 379
    .line 380
    .line 381
    throw v0

    .line 382
    :cond_9
    :goto_5
    return-void
.end method
