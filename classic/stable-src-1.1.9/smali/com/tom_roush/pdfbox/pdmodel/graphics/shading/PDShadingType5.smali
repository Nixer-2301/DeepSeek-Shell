.class public Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShadingType5;
.super Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final e(Li3;Lcom/tom_roush/pdfbox/util/Matrix;)Ljava/util/List;
    .locals 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShading;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 4
    .line 5
    instance-of v2, v1, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 6
    .line 7
    if-nez v2, :cond_0

    .line 8
    .line 9
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 10
    .line 11
    return-object v0

    .line 12
    :cond_0
    const/4 v11, 0x0

    .line 13
    invoke-super {v0, v11}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->h(I)Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;

    .line 14
    .line 15
    .line 16
    move-result-object v6

    .line 17
    const/4 v12, 0x1

    .line 18
    invoke-super {v0, v12}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->h(I)Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;

    .line 19
    .line 20
    .line 21
    move-result-object v7

    .line 22
    if-eqz v6, :cond_a

    .line 23
    .line 24
    if-eqz v7, :cond_a

    .line 25
    .line 26
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->c()F

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->a()F

    .line 31
    .line 32
    .line 33
    move-result v3

    .line 34
    invoke-static {v2, v3}, Ljava/lang/Float;->compare(FF)I

    .line 35
    .line 36
    .line 37
    move-result v2

    .line 38
    if-eqz v2, :cond_a

    .line 39
    .line 40
    invoke-virtual {v7}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->c()F

    .line 41
    .line 42
    .line 43
    move-result v2

    .line 44
    invoke-virtual {v7}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->a()F

    .line 45
    .line 46
    .line 47
    move-result v3

    .line 48
    invoke-static {v2, v3}, Ljava/lang/Float;->compare(FF)I

    .line 49
    .line 50
    .line 51
    move-result v2

    .line 52
    if-nez v2, :cond_1

    .line 53
    .line 54
    goto/16 :goto_7

    .line 55
    .line 56
    :cond_1
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->h5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 57
    .line 58
    const/4 v3, -0x1

    .line 59
    const/4 v4, 0x0

    .line 60
    invoke-virtual {v1, v2, v4, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 61
    .line 62
    .line 63
    move-result v13

    .line 64
    invoke-super {v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->i()I

    .line 65
    .line 66
    .line 67
    move-result v2

    .line 68
    new-array v8, v2, [Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;

    .line 69
    .line 70
    move v3, v11

    .line 71
    :goto_0
    if-ge v3, v2, :cond_3

    .line 72
    .line 73
    add-int/lit8 v5, v3, 0x2

    .line 74
    .line 75
    invoke-super {v0, v5}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->h(I)Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;

    .line 76
    .line 77
    .line 78
    move-result-object v5

    .line 79
    aput-object v5, v8, v3

    .line 80
    .line 81
    if-eqz v5, :cond_2

    .line 82
    .line 83
    add-int/lit8 v3, v3, 0x1

    .line 84
    .line 85
    goto :goto_0

    .line 86
    :cond_2
    const-string v0, "Range missing in shading /Decode entry"

    .line 87
    .line 88
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 89
    .line 90
    .line 91
    return-object v4

    .line 92
    :cond_3
    new-instance v14, Ljava/util/ArrayList;

    .line 93
    .line 94
    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 95
    .line 96
    .line 97
    invoke-super {v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->f()I

    .line 98
    .line 99
    .line 100
    move-result v2

    .line 101
    int-to-double v2, v2

    .line 102
    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    .line 103
    .line 104
    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->pow(DD)D

    .line 105
    .line 106
    .line 107
    move-result-wide v2

    .line 108
    double-to-long v2, v2

    .line 109
    const-wide/16 v9, 0x1

    .line 110
    .line 111
    sub-long/2addr v2, v9

    .line 112
    invoke-super {v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->p()I

    .line 113
    .line 114
    .line 115
    move-result v15

    .line 116
    move-wide/from16 v16, v9

    .line 117
    .line 118
    int-to-double v9, v15

    .line 119
    invoke-static {v4, v5, v9, v10}, Ljava/lang/Math;->pow(DD)D

    .line 120
    .line 121
    .line 122
    move-result-wide v4

    .line 123
    double-to-long v4, v4

    .line 124
    sub-long v4, v4, v16

    .line 125
    .line 126
    check-cast v1, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 127
    .line 128
    new-instance v9, Lbe0;

    .line 129
    .line 130
    sget-object v10, Lcom/tom_roush/pdfbox/filter/DecodeOptions;->b:Lcom/tom_roush/pdfbox/filter/DecodeOptions;

    .line 131
    .line 132
    invoke-virtual {v1, v10}, Lcom/tom_roush/pdfbox/cos/COSStream;->Z(Lcom/tom_roush/pdfbox/filter/DecodeOptions;)Lcom/tom_roush/pdfbox/cos/COSInputStream;

    .line 133
    .line 134
    .line 135
    move-result-object v1

    .line 136
    invoke-direct {v9, v1}, Lbe0;-><init>(Ljava/io/InputStream;)V

    .line 137
    .line 138
    .line 139
    move v15, v11

    .line 140
    :goto_1
    if-nez v15, :cond_4

    .line 141
    .line 142
    move-object/from16 v10, p1

    .line 143
    .line 144
    move-object v1, v9

    .line 145
    move/from16 v16, v11

    .line 146
    .line 147
    move-object/from16 v9, p2

    .line 148
    .line 149
    :try_start_0
    invoke-virtual/range {v0 .. v10}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDTriangleBasedShadingType;->k(Lbe0;JJLcom/tom_roush/pdfbox/pdmodel/common/PDRange;Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;[Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;Lcom/tom_roush/pdfbox/util/Matrix;Li3;)Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;

    .line 150
    .line 151
    .line 152
    move-result-object v11

    .line 153
    invoke-virtual {v14, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 154
    .line 155
    .line 156
    move-object/from16 v0, p0

    .line 157
    .line 158
    move-object v9, v1

    .line 159
    :goto_2
    move/from16 v11, v16

    .line 160
    .line 161
    goto :goto_1

    .line 162
    :catchall_0
    move-exception v0

    .line 163
    invoke-virtual {v1}, Lbe0;->close()V

    .line 164
    .line 165
    .line 166
    throw v0

    .line 167
    :catch_0
    move-object/from16 v0, p0

    .line 168
    .line 169
    move-object v9, v1

    .line 170
    move v15, v12

    .line 171
    goto :goto_2

    .line 172
    :cond_4
    move-object v1, v9

    .line 173
    move/from16 v16, v11

    .line 174
    .line 175
    invoke-virtual {v1}, Lbe0;->close()V

    .line 176
    .line 177
    .line 178
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    .line 179
    .line 180
    .line 181
    move-result v0

    .line 182
    div-int/2addr v0, v13

    .line 183
    const/4 v1, 0x2

    .line 184
    if-ge v0, v1, :cond_5

    .line 185
    .line 186
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 187
    .line 188
    return-object v0

    .line 189
    :cond_5
    new-array v2, v1, [I

    .line 190
    .line 191
    aput v13, v2, v12

    .line 192
    .line 193
    aput v0, v2, v16

    .line 194
    .line 195
    const-class v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;

    .line 196
    .line 197
    invoke-static {v3, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    .line 198
    .line 199
    .line 200
    move-result-object v2

    .line 201
    check-cast v2, [[Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;

    .line 202
    .line 203
    move/from16 v3, v16

    .line 204
    .line 205
    :goto_3
    if-ge v3, v0, :cond_7

    .line 206
    .line 207
    move/from16 v4, v16

    .line 208
    .line 209
    :goto_4
    if-ge v4, v13, :cond_6

    .line 210
    .line 211
    aget-object v5, v2, v3

    .line 212
    .line 213
    mul-int v6, v3, v13

    .line 214
    .line 215
    add-int/2addr v6, v4

    .line 216
    invoke-virtual {v14, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 217
    .line 218
    .line 219
    move-result-object v6

    .line 220
    check-cast v6, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;

    .line 221
    .line 222
    aput-object v6, v5, v4

    .line 223
    .line 224
    add-int/lit8 v4, v4, 0x1

    .line 225
    .line 226
    goto :goto_4

    .line 227
    :cond_6
    add-int/lit8 v3, v3, 0x1

    .line 228
    .line 229
    goto :goto_3

    .line 230
    :cond_7
    const/4 v3, 0x3

    .line 231
    new-array v4, v3, [Landroid/graphics/PointF;

    .line 232
    .line 233
    new-array v3, v3, [[F

    .line 234
    .line 235
    new-instance v5, Ljava/util/ArrayList;

    .line 236
    .line 237
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 238
    .line 239
    .line 240
    move/from16 v6, v16

    .line 241
    .line 242
    :goto_5
    add-int/lit8 v7, v0, -0x1

    .line 243
    .line 244
    if-ge v6, v7, :cond_9

    .line 245
    .line 246
    move/from16 v7, v16

    .line 247
    .line 248
    :goto_6
    add-int/lit8 v8, v13, -0x1

    .line 249
    .line 250
    if-ge v7, v8, :cond_8

    .line 251
    .line 252
    aget-object v8, v2, v6

    .line 253
    .line 254
    aget-object v8, v8, v7

    .line 255
    .line 256
    iget-object v8, v8, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;->a:Landroid/graphics/PointF;

    .line 257
    .line 258
    aput-object v8, v4, v16

    .line 259
    .line 260
    aget-object v8, v2, v6

    .line 261
    .line 262
    add-int/lit8 v9, v7, 0x1

    .line 263
    .line 264
    aget-object v8, v8, v9

    .line 265
    .line 266
    iget-object v8, v8, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;->a:Landroid/graphics/PointF;

    .line 267
    .line 268
    aput-object v8, v4, v12

    .line 269
    .line 270
    add-int/lit8 v8, v6, 0x1

    .line 271
    .line 272
    aget-object v10, v2, v8

    .line 273
    .line 274
    aget-object v10, v10, v7

    .line 275
    .line 276
    iget-object v10, v10, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;->a:Landroid/graphics/PointF;

    .line 277
    .line 278
    aput-object v10, v4, v1

    .line 279
    .line 280
    aget-object v10, v2, v6

    .line 281
    .line 282
    aget-object v10, v10, v7

    .line 283
    .line 284
    iget-object v10, v10, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;->b:[F

    .line 285
    .line 286
    aput-object v10, v3, v16

    .line 287
    .line 288
    aget-object v10, v2, v6

    .line 289
    .line 290
    aget-object v10, v10, v9

    .line 291
    .line 292
    iget-object v10, v10, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;->b:[F

    .line 293
    .line 294
    aput-object v10, v3, v12

    .line 295
    .line 296
    aget-object v10, v2, v8

    .line 297
    .line 298
    aget-object v10, v10, v7

    .line 299
    .line 300
    iget-object v10, v10, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;->b:[F

    .line 301
    .line 302
    aput-object v10, v3, v1

    .line 303
    .line 304
    new-instance v10, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;

    .line 305
    .line 306
    invoke-direct {v10, v4, v3}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;-><init>([Landroid/graphics/PointF;[[F)V

    .line 307
    .line 308
    .line 309
    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 310
    .line 311
    .line 312
    aget-object v10, v2, v6

    .line 313
    .line 314
    aget-object v10, v10, v9

    .line 315
    .line 316
    iget-object v10, v10, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;->a:Landroid/graphics/PointF;

    .line 317
    .line 318
    aput-object v10, v4, v16

    .line 319
    .line 320
    aget-object v10, v2, v8

    .line 321
    .line 322
    aget-object v10, v10, v7

    .line 323
    .line 324
    iget-object v10, v10, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;->a:Landroid/graphics/PointF;

    .line 325
    .line 326
    aput-object v10, v4, v12

    .line 327
    .line 328
    aget-object v10, v2, v8

    .line 329
    .line 330
    aget-object v10, v10, v9

    .line 331
    .line 332
    iget-object v10, v10, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;->a:Landroid/graphics/PointF;

    .line 333
    .line 334
    aput-object v10, v4, v1

    .line 335
    .line 336
    aget-object v10, v2, v6

    .line 337
    .line 338
    aget-object v10, v10, v9

    .line 339
    .line 340
    iget-object v10, v10, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;->b:[F

    .line 341
    .line 342
    aput-object v10, v3, v16

    .line 343
    .line 344
    aget-object v10, v2, v8

    .line 345
    .line 346
    aget-object v7, v10, v7

    .line 347
    .line 348
    iget-object v7, v7, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;->b:[F

    .line 349
    .line 350
    aput-object v7, v3, v12

    .line 351
    .line 352
    aget-object v7, v2, v8

    .line 353
    .line 354
    aget-object v7, v7, v9

    .line 355
    .line 356
    iget-object v7, v7, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Vertex;->b:[F

    .line 357
    .line 358
    aput-object v7, v3, v1

    .line 359
    .line 360
    new-instance v7, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;

    .line 361
    .line 362
    invoke-direct {v7, v4, v3}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;-><init>([Landroid/graphics/PointF;[[F)V

    .line 363
    .line 364
    .line 365
    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 366
    .line 367
    .line 368
    move v7, v9

    .line 369
    goto :goto_6

    .line 370
    :cond_8
    add-int/lit8 v6, v6, 0x1

    .line 371
    .line 372
    goto/16 :goto_5

    .line 373
    .line 374
    :cond_9
    return-object v5

    .line 375
    :cond_a
    :goto_7
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 376
    .line 377
    return-object v0
.end method
