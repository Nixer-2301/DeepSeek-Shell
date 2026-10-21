.class public Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDLinkAppearanceHandler;
.super Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final a()V
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    const-string v1, "PdfBox-Android"

    .line 4
    .line 5
    iget-object v2, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->a:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;

    .line 6
    .line 7
    move-object v3, v2

    .line 8
    check-cast v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationLink;

    .line 9
    .line 10
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->k()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 11
    .line 12
    .line 13
    move-result-object v4

    .line 14
    if-nez v4, :cond_0

    .line 15
    .line 16
    return-void

    .line 17
    :cond_0
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationLink;->q()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;

    .line 18
    .line 19
    .line 20
    move-result-object v5

    .line 21
    const/4 v6, 0x3

    .line 22
    const/4 v7, 0x2

    .line 23
    if-eqz v5, :cond_1

    .line 24
    .line 25
    invoke-virtual {v5}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;->c()F

    .line 26
    .line 27
    .line 28
    move-result v5

    .line 29
    goto :goto_0

    .line 30
    :cond_1
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->f()Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 31
    .line 32
    .line 33
    move-result-object v5

    .line 34
    iget-object v8, v5, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 35
    .line 36
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 37
    .line 38
    .line 39
    move-result v8

    .line 40
    if-lt v8, v6, :cond_2

    .line 41
    .line 42
    invoke-virtual {v5, v7}, Lcom/tom_roush/pdfbox/cos/COSArray;->C(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 43
    .line 44
    .line 45
    move-result-object v5

    .line 46
    instance-of v8, v5, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 47
    .line 48
    if-eqz v8, :cond_2

    .line 49
    .line 50
    check-cast v5, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 51
    .line 52
    invoke-virtual {v5}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 53
    .line 54
    .line 55
    move-result v5

    .line 56
    goto :goto_0

    .line 57
    :cond_2
    const/high16 v5, 0x3f800000    # 1.0f

    .line 58
    .line 59
    :goto_0
    const/4 v8, 0x0

    .line 60
    const/4 v9, 0x0

    .line 61
    :try_start_0
    invoke-virtual {v0, v9}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->i(Z)Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;

    .line 62
    .line 63
    .line 64
    move-result-object v10
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 65
    :try_start_1
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->e0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 66
    .line 67
    invoke-virtual {v3, v0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->h(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 68
    .line 69
    .line 70
    move-result-object v0

    .line 71
    const/4 v11, 0x1

    .line 72
    if-nez v0, :cond_3

    .line 73
    .line 74
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 75
    .line 76
    new-array v12, v11, [F

    .line 77
    .line 78
    const/4 v13, 0x0

    .line 79
    aput v13, v12, v9

    .line 80
    .line 81
    sget-object v13, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceGray;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceGray;

    .line 82
    .line 83
    invoke-direct {v0, v12, v13}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;-><init>([FLcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;)V

    .line 84
    .line 85
    .line 86
    goto :goto_1

    .line 87
    :catchall_0
    move-exception v0

    .line 88
    move-object v8, v10

    .line 89
    goto/16 :goto_9

    .line 90
    .line 91
    :catch_0
    move-exception v0

    .line 92
    move-object v8, v10

    .line 93
    goto/16 :goto_8

    .line 94
    .line 95
    :cond_3
    :goto_1
    invoke-virtual {v10, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->S(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;)Z

    .line 96
    .line 97
    .line 98
    move-result v0

    .line 99
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationLink;->q()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;

    .line 100
    .line 101
    .line 102
    move-result-object v12

    .line 103
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->f()Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 104
    .line 105
    .line 106
    move-result-object v13

    .line 107
    invoke-virtual {v10, v5, v12, v13}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->G(FLcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;Lcom/tom_roush/pdfbox/cos/COSArray;)V

    .line 108
    .line 109
    .line 110
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->k()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 111
    .line 112
    .line 113
    move-result-object v2

    .line 114
    const/high16 v12, 0x40000000    # 2.0f

    .line 115
    .line 116
    div-float v12, v5, v12

    .line 117
    .line 118
    invoke-static {v2, v12}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->j(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;F)Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 119
    .line 120
    .line 121
    move-result-object v2

    .line 122
    iget-object v12, v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 123
    .line 124
    sget-object v13, Lcom/tom_roush/pdfbox/cos/COSName;->b4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 125
    .line 126
    invoke-virtual {v12, v13}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 127
    .line 128
    .line 129
    move-result-object v12

    .line 130
    instance-of v13, v12, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 131
    .line 132
    if-eqz v13, :cond_4

    .line 133
    .line 134
    check-cast v12, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 135
    .line 136
    invoke-virtual {v12}, Lcom/tom_roush/pdfbox/cos/COSArray;->G()[F

    .line 137
    .line 138
    .line 139
    move-result-object v12

    .line 140
    goto :goto_2

    .line 141
    :cond_4
    move-object v12, v8

    .line 142
    :goto_2
    if-eqz v12, :cond_6

    .line 143
    .line 144
    move v13, v9

    .line 145
    :goto_3
    array-length v14, v12

    .line 146
    div-int/2addr v14, v7

    .line 147
    if-ge v13, v14, :cond_6

    .line 148
    .line 149
    mul-int/lit8 v14, v13, 0x2

    .line 150
    .line 151
    aget v15, v12, v14

    .line 152
    .line 153
    add-int/lit8 v16, v14, 0x1

    .line 154
    .line 155
    move/from16 v17, v6

    .line 156
    .line 157
    aget v6, v12, v16

    .line 158
    .line 159
    invoke-virtual {v4, v15, v6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->a(FF)Z

    .line 160
    .line 161
    .line 162
    move-result v6

    .line 163
    if-nez v6, :cond_5

    .line 164
    .line 165
    new-instance v6, Ljava/lang/StringBuilder;

    .line 166
    .line 167
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 168
    .line 169
    .line 170
    const-string v13, "At least one /QuadPoints entry ("

    .line 171
    .line 172
    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 173
    .line 174
    .line 175
    aget v13, v12, v14

    .line 176
    .line 177
    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 178
    .line 179
    .line 180
    const-string v13, ";"

    .line 181
    .line 182
    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 183
    .line 184
    .line 185
    aget v12, v12, v16

    .line 186
    .line 187
    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 188
    .line 189
    .line 190
    const-string v12, ") is outside of rectangle, "

    .line 191
    .line 192
    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 193
    .line 194
    .line 195
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 196
    .line 197
    .line 198
    const-string v4, ", /QuadPoints are ignored and /Rect is used instead"

    .line 199
    .line 200
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 201
    .line 202
    .line 203
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 204
    .line 205
    .line 206
    move-result-object v4

    .line 207
    invoke-static {v1, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 208
    .line 209
    .line 210
    goto :goto_4

    .line 211
    :cond_5
    add-int/lit8 v13, v13, 0x1

    .line 212
    .line 213
    move/from16 v6, v17

    .line 214
    .line 215
    goto :goto_3

    .line 216
    :cond_6
    move/from16 v17, v6

    .line 217
    .line 218
    move-object v8, v12

    .line 219
    :goto_4
    const/16 v4, 0x8

    .line 220
    .line 221
    if-nez v8, :cond_7

    .line 222
    .line 223
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 224
    .line 225
    .line 226
    move-result v6

    .line 227
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 228
    .line 229
    .line 230
    move-result v8

    .line 231
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->h()F

    .line 232
    .line 233
    .line 234
    move-result v12

    .line 235
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 236
    .line 237
    .line 238
    move-result v13

    .line 239
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->h()F

    .line 240
    .line 241
    .line 242
    move-result v14

    .line 243
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    .line 244
    .line 245
    .line 246
    move-result v15

    .line 247
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 248
    .line 249
    .line 250
    move-result v16

    .line 251
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    .line 252
    .line 253
    .line 254
    move-result v2

    .line 255
    move/from16 v18, v7

    .line 256
    .line 257
    new-array v7, v4, [F

    .line 258
    .line 259
    aput v6, v7, v9

    .line 260
    .line 261
    aput v8, v7, v11

    .line 262
    .line 263
    aput v12, v7, v18

    .line 264
    .line 265
    aput v13, v7, v17

    .line 266
    .line 267
    const/4 v6, 0x4

    .line 268
    aput v14, v7, v6

    .line 269
    .line 270
    const/4 v6, 0x5

    .line 271
    aput v15, v7, v6

    .line 272
    .line 273
    const/4 v6, 0x6

    .line 274
    aput v16, v7, v6

    .line 275
    .line 276
    const/4 v6, 0x7

    .line 277
    aput v2, v7, v6

    .line 278
    .line 279
    move-object v8, v7

    .line 280
    :cond_7
    array-length v2, v8

    .line 281
    if-lt v2, v4, :cond_9

    .line 282
    .line 283
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationLink;->q()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;

    .line 284
    .line 285
    .line 286
    move-result-object v2

    .line 287
    if-eqz v2, :cond_9

    .line 288
    .line 289
    const-string v3, "U"

    .line 290
    .line 291
    iget-object v2, v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 292
    .line 293
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->r4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 294
    .line 295
    const-string v6, "S"

    .line 296
    .line 297
    invoke-virtual {v2, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->O(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/String;

    .line 298
    .line 299
    .line 300
    move-result-object v2

    .line 301
    if-nez v2, :cond_8

    .line 302
    .line 303
    goto :goto_5

    .line 304
    :cond_8
    move-object v6, v2

    .line 305
    :goto_5
    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 306
    .line 307
    .line 308
    move-result v2

    .line 309
    goto :goto_6

    .line 310
    :cond_9
    move v2, v9

    .line 311
    :goto_6
    move v3, v9

    .line 312
    :goto_7
    add-int/lit8 v4, v3, 0x7

    .line 313
    .line 314
    array-length v6, v8

    .line 315
    if-ge v4, v6, :cond_b

    .line 316
    .line 317
    aget v6, v8, v3

    .line 318
    .line 319
    add-int/lit8 v7, v3, 0x1

    .line 320
    .line 321
    aget v7, v8, v7

    .line 322
    .line 323
    invoke-virtual {v10, v6, v7}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->n(FF)V

    .line 324
    .line 325
    .line 326
    add-int/lit8 v6, v3, 0x2

    .line 327
    .line 328
    aget v6, v8, v6

    .line 329
    .line 330
    add-int/lit8 v7, v3, 0x3

    .line 331
    .line 332
    aget v7, v8, v7

    .line 333
    .line 334
    invoke-virtual {v10, v6, v7}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->m(FF)V

    .line 335
    .line 336
    .line 337
    if-nez v2, :cond_a

    .line 338
    .line 339
    add-int/lit8 v6, v3, 0x4

    .line 340
    .line 341
    aget v6, v8, v6

    .line 342
    .line 343
    add-int/lit8 v7, v3, 0x5

    .line 344
    .line 345
    aget v7, v8, v7

    .line 346
    .line 347
    invoke-virtual {v10, v6, v7}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->m(FF)V

    .line 348
    .line 349
    .line 350
    add-int/lit8 v6, v3, 0x6

    .line 351
    .line 352
    aget v6, v8, v6

    .line 353
    .line 354
    aget v4, v8, v4

    .line 355
    .line 356
    invoke-virtual {v10, v6, v4}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->m(FF)V

    .line 357
    .line 358
    .line 359
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->z()V

    .line 360
    .line 361
    .line 362
    :cond_a
    add-int/lit8 v3, v3, 0x8

    .line 363
    .line 364
    goto :goto_7

    .line 365
    :cond_b
    invoke-virtual {v10, v5, v0, v9}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->A(FZZ)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 366
    .line 367
    .line 368
    invoke-static {v10}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 369
    .line 370
    .line 371
    return-void

    .line 372
    :catchall_1
    move-exception v0

    .line 373
    goto :goto_9

    .line 374
    :catch_1
    move-exception v0

    .line 375
    :goto_8
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 376
    .line 377
    .line 378
    move-result-object v2

    .line 379
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 380
    .line 381
    .line 382
    invoke-static {v8}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 383
    .line 384
    .line 385
    return-void

    .line 386
    :goto_9
    invoke-static {v8}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 387
    .line 388
    .line 389
    throw v0
.end method
