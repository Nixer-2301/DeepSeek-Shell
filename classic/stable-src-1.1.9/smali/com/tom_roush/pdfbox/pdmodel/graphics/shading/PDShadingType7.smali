.class public Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShadingType7;
.super Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDMeshBasedShadingType;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final c(Li3;Lcom/tom_roush/pdfbox/util/Matrix;)Landroid/graphics/RectF;
    .locals 1

    .line 1
    const/16 v0, 0x10

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2, v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDMeshBasedShadingType;->o(Li3;Lcom/tom_roush/pdfbox/util/Matrix;I)Landroid/graphics/RectF;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final l([Landroid/graphics/PointF;[[F)Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;
    .locals 35

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/TensorPatch;

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;-><init>([[F)V

    .line 6
    .line 7
    .line 8
    const/4 v1, 0x2

    .line 9
    new-array v2, v1, [I

    .line 10
    .line 11
    const/4 v3, 0x1

    .line 12
    const/4 v4, 0x4

    .line 13
    aput v4, v2, v3

    .line 14
    .line 15
    const/4 v5, 0x0

    .line 16
    aput v4, v2, v5

    .line 17
    .line 18
    const-class v6, Landroid/graphics/PointF;

    .line 19
    .line 20
    invoke-static {v6, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    check-cast v2, [[Landroid/graphics/PointF;

    .line 25
    .line 26
    move v6, v5

    .line 27
    :goto_0
    const/4 v7, 0x3

    .line 28
    if-gt v6, v7, :cond_0

    .line 29
    .line 30
    aget-object v8, v2, v5

    .line 31
    .line 32
    aget-object v9, p1, v6

    .line 33
    .line 34
    aput-object v9, v8, v6

    .line 35
    .line 36
    aget-object v7, v2, v7

    .line 37
    .line 38
    rsub-int/lit8 v8, v6, 0x9

    .line 39
    .line 40
    aget-object v8, p1, v8

    .line 41
    .line 42
    aput-object v8, v7, v6

    .line 43
    .line 44
    add-int/lit8 v6, v6, 0x1

    .line 45
    .line 46
    goto :goto_0

    .line 47
    :cond_0
    move v6, v3

    .line 48
    :goto_1
    if-gt v6, v1, :cond_1

    .line 49
    .line 50
    aget-object v8, v2, v6

    .line 51
    .line 52
    rsub-int/lit8 v9, v6, 0xc

    .line 53
    .line 54
    aget-object v9, p1, v9

    .line 55
    .line 56
    aput-object v9, v8, v5

    .line 57
    .line 58
    aget-object v8, v2, v6

    .line 59
    .line 60
    add-int/lit8 v9, v6, 0xc

    .line 61
    .line 62
    aget-object v9, p1, v9

    .line 63
    .line 64
    aput-object v9, v8, v1

    .line 65
    .line 66
    aget-object v8, v2, v6

    .line 67
    .line 68
    add-int/lit8 v9, v6, 0x3

    .line 69
    .line 70
    aget-object v9, p1, v9

    .line 71
    .line 72
    aput-object v9, v8, v7

    .line 73
    .line 74
    add-int/lit8 v6, v6, 0x1

    .line 75
    .line 76
    goto :goto_1

    .line 77
    :cond_1
    aget-object v6, v2, v3

    .line 78
    .line 79
    const/16 v8, 0xc

    .line 80
    .line 81
    aget-object v8, p1, v8

    .line 82
    .line 83
    aput-object v8, v6, v3

    .line 84
    .line 85
    aget-object v6, v2, v1

    .line 86
    .line 87
    const/16 v8, 0xf

    .line 88
    .line 89
    aget-object v8, p1, v8

    .line 90
    .line 91
    aput-object v8, v6, v3

    .line 92
    .line 93
    iput-object v2, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a:[[Landroid/graphics/PointF;

    .line 94
    .line 95
    new-array v2, v1, [I

    .line 96
    .line 97
    aput v4, v2, v5

    .line 98
    .line 99
    aput v4, v2, v3

    .line 100
    .line 101
    new-array v6, v4, [Landroid/graphics/PointF;

    .line 102
    .line 103
    new-array v8, v4, [Landroid/graphics/PointF;

    .line 104
    .line 105
    move v9, v5

    .line 106
    :goto_2
    if-ge v9, v4, :cond_2

    .line 107
    .line 108
    iget-object v10, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a:[[Landroid/graphics/PointF;

    .line 109
    .line 110
    aget-object v11, v10, v9

    .line 111
    .line 112
    aget-object v11, v11, v5

    .line 113
    .line 114
    aput-object v11, v6, v9

    .line 115
    .line 116
    aget-object v10, v10, v9

    .line 117
    .line 118
    aget-object v10, v10, v7

    .line 119
    .line 120
    aput-object v10, v8, v9

    .line 121
    .line 122
    add-int/lit8 v9, v9, 0x1

    .line 123
    .line 124
    goto :goto_2

    .line 125
    :cond_2
    invoke-static {v6}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->j([Landroid/graphics/PointF;)Z

    .line 126
    .line 127
    .line 128
    move-result v9

    .line 129
    const-wide/high16 v10, 0x4069000000000000L    # 200.0

    .line 130
    .line 131
    const-wide/high16 v12, 0x4079000000000000L    # 400.0

    .line 132
    .line 133
    const-wide/high16 v14, 0x4089000000000000L    # 800.0

    .line 134
    .line 135
    if-eqz v9, :cond_9

    .line 136
    .line 137
    invoke-static {v8}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->j([Landroid/graphics/PointF;)Z

    .line 138
    .line 139
    .line 140
    move-result v9

    .line 141
    if-eqz v9, :cond_9

    .line 142
    .line 143
    iget-object v9, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a:[[Landroid/graphics/PointF;

    .line 144
    .line 145
    aget-object v9, v9, v3

    .line 146
    .line 147
    aget-object v9, v9, v3

    .line 148
    .line 149
    invoke-virtual {v0, v9}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/TensorPatch;->m(Landroid/graphics/PointF;)Z

    .line 150
    .line 151
    .line 152
    move-result v9

    .line 153
    if-nez v9, :cond_9

    .line 154
    .line 155
    iget-object v9, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a:[[Landroid/graphics/PointF;

    .line 156
    .line 157
    aget-object v9, v9, v3

    .line 158
    .line 159
    aget-object v9, v9, v1

    .line 160
    .line 161
    invoke-virtual {v0, v9}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/TensorPatch;->m(Landroid/graphics/PointF;)Z

    .line 162
    .line 163
    .line 164
    move-result v9

    .line 165
    if-nez v9, :cond_9

    .line 166
    .line 167
    iget-object v9, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a:[[Landroid/graphics/PointF;

    .line 168
    .line 169
    aget-object v9, v9, v1

    .line 170
    .line 171
    aget-object v9, v9, v3

    .line 172
    .line 173
    invoke-virtual {v0, v9}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/TensorPatch;->m(Landroid/graphics/PointF;)Z

    .line 174
    .line 175
    .line 176
    move-result v9

    .line 177
    if-nez v9, :cond_9

    .line 178
    .line 179
    iget-object v9, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a:[[Landroid/graphics/PointF;

    .line 180
    .line 181
    aget-object v9, v9, v1

    .line 182
    .line 183
    aget-object v9, v9, v1

    .line 184
    .line 185
    invoke-virtual {v0, v9}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/TensorPatch;->m(Landroid/graphics/PointF;)Z

    .line 186
    .line 187
    .line 188
    move-result v9

    .line 189
    if-eqz v9, :cond_3

    .line 190
    .line 191
    goto :goto_5

    .line 192
    :cond_3
    aget-object v9, v6, v5

    .line 193
    .line 194
    aget-object v6, v6, v7

    .line 195
    .line 196
    invoke-static {v9, v6}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->h(Landroid/graphics/PointF;Landroid/graphics/PointF;)D

    .line 197
    .line 198
    .line 199
    move-result-wide v16

    .line 200
    aget-object v6, v8, v5

    .line 201
    .line 202
    aget-object v8, v8, v7

    .line 203
    .line 204
    invoke-static {v6, v8}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->h(Landroid/graphics/PointF;Landroid/graphics/PointF;)D

    .line 205
    .line 206
    .line 207
    move-result-wide v8

    .line 208
    cmpl-double v6, v16, v14

    .line 209
    .line 210
    if-gtz v6, :cond_9

    .line 211
    .line 212
    cmpl-double v6, v8, v14

    .line 213
    .line 214
    if-lez v6, :cond_4

    .line 215
    .line 216
    goto :goto_5

    .line 217
    :cond_4
    cmpl-double v6, v16, v12

    .line 218
    .line 219
    if-gtz v6, :cond_8

    .line 220
    .line 221
    cmpl-double v6, v8, v12

    .line 222
    .line 223
    if-lez v6, :cond_5

    .line 224
    .line 225
    goto :goto_4

    .line 226
    :cond_5
    cmpl-double v6, v16, v10

    .line 227
    .line 228
    if-gtz v6, :cond_7

    .line 229
    .line 230
    cmpl-double v6, v8, v10

    .line 231
    .line 232
    if-lez v6, :cond_6

    .line 233
    .line 234
    goto :goto_3

    .line 235
    :cond_6
    aput v3, v2, v5

    .line 236
    .line 237
    goto :goto_5

    .line 238
    :cond_7
    :goto_3
    aput v1, v2, v5

    .line 239
    .line 240
    goto :goto_5

    .line 241
    :cond_8
    :goto_4
    aput v7, v2, v5

    .line 242
    .line 243
    :cond_9
    :goto_5
    iget-object v6, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a:[[Landroid/graphics/PointF;

    .line 244
    .line 245
    aget-object v6, v6, v5

    .line 246
    .line 247
    invoke-static {v6}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->j([Landroid/graphics/PointF;)Z

    .line 248
    .line 249
    .line 250
    move-result v6

    .line 251
    if-eqz v6, :cond_a

    .line 252
    .line 253
    iget-object v6, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a:[[Landroid/graphics/PointF;

    .line 254
    .line 255
    aget-object v6, v6, v7

    .line 256
    .line 257
    invoke-static {v6}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->j([Landroid/graphics/PointF;)Z

    .line 258
    .line 259
    .line 260
    move-result v6

    .line 261
    if-eqz v6, :cond_a

    .line 262
    .line 263
    iget-object v6, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a:[[Landroid/graphics/PointF;

    .line 264
    .line 265
    aget-object v6, v6, v3

    .line 266
    .line 267
    aget-object v6, v6, v3

    .line 268
    .line 269
    invoke-virtual {v0, v6}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/TensorPatch;->n(Landroid/graphics/PointF;)Z

    .line 270
    .line 271
    .line 272
    move-result v6

    .line 273
    if-nez v6, :cond_a

    .line 274
    .line 275
    iget-object v6, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a:[[Landroid/graphics/PointF;

    .line 276
    .line 277
    aget-object v6, v6, v3

    .line 278
    .line 279
    aget-object v6, v6, v1

    .line 280
    .line 281
    invoke-virtual {v0, v6}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/TensorPatch;->n(Landroid/graphics/PointF;)Z

    .line 282
    .line 283
    .line 284
    move-result v6

    .line 285
    if-nez v6, :cond_a

    .line 286
    .line 287
    iget-object v6, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a:[[Landroid/graphics/PointF;

    .line 288
    .line 289
    aget-object v6, v6, v1

    .line 290
    .line 291
    aget-object v6, v6, v3

    .line 292
    .line 293
    invoke-virtual {v0, v6}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/TensorPatch;->n(Landroid/graphics/PointF;)Z

    .line 294
    .line 295
    .line 296
    move-result v6

    .line 297
    if-nez v6, :cond_a

    .line 298
    .line 299
    iget-object v6, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a:[[Landroid/graphics/PointF;

    .line 300
    .line 301
    aget-object v6, v6, v1

    .line 302
    .line 303
    aget-object v6, v6, v1

    .line 304
    .line 305
    invoke-virtual {v0, v6}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/TensorPatch;->n(Landroid/graphics/PointF;)Z

    .line 306
    .line 307
    .line 308
    move-result v6

    .line 309
    if-eqz v6, :cond_b

    .line 310
    .line 311
    :cond_a
    move/from16 p0, v3

    .line 312
    .line 313
    goto :goto_8

    .line 314
    :cond_b
    iget-object v6, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a:[[Landroid/graphics/PointF;

    .line 315
    .line 316
    aget-object v6, v6, v5

    .line 317
    .line 318
    aget-object v8, v6, v5

    .line 319
    .line 320
    aget-object v6, v6, v7

    .line 321
    .line 322
    invoke-static {v8, v6}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->h(Landroid/graphics/PointF;Landroid/graphics/PointF;)D

    .line 323
    .line 324
    .line 325
    move-result-wide v8

    .line 326
    iget-object v6, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a:[[Landroid/graphics/PointF;

    .line 327
    .line 328
    aget-object v6, v6, v7

    .line 329
    .line 330
    move/from16 p0, v3

    .line 331
    .line 332
    aget-object v3, v6, v5

    .line 333
    .line 334
    aget-object v6, v6, v7

    .line 335
    .line 336
    invoke-static {v3, v6}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->h(Landroid/graphics/PointF;Landroid/graphics/PointF;)D

    .line 337
    .line 338
    .line 339
    move-result-wide v16

    .line 340
    cmpl-double v3, v8, v14

    .line 341
    .line 342
    if-gtz v3, :cond_11

    .line 343
    .line 344
    cmpl-double v3, v16, v14

    .line 345
    .line 346
    if-lez v3, :cond_c

    .line 347
    .line 348
    goto :goto_8

    .line 349
    :cond_c
    cmpl-double v3, v8, v12

    .line 350
    .line 351
    if-gtz v3, :cond_10

    .line 352
    .line 353
    cmpl-double v3, v16, v12

    .line 354
    .line 355
    if-lez v3, :cond_d

    .line 356
    .line 357
    goto :goto_7

    .line 358
    :cond_d
    cmpl-double v3, v8, v10

    .line 359
    .line 360
    if-gtz v3, :cond_f

    .line 361
    .line 362
    cmpl-double v3, v16, v10

    .line 363
    .line 364
    if-lez v3, :cond_e

    .line 365
    .line 366
    goto :goto_6

    .line 367
    :cond_e
    aput p0, v2, p0

    .line 368
    .line 369
    goto :goto_8

    .line 370
    :cond_f
    :goto_6
    aput v1, v2, p0

    .line 371
    .line 372
    goto :goto_8

    .line 373
    :cond_10
    :goto_7
    aput v7, v2, p0

    .line 374
    .line 375
    :cond_11
    :goto_8
    iput-object v2, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->c:[I

    .line 376
    .line 377
    iget-object v3, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->b:[[F

    .line 378
    .line 379
    aget-object v6, v3, v5

    .line 380
    .line 381
    array-length v6, v6

    .line 382
    aget v2, v2, v5

    .line 383
    .line 384
    invoke-static {v2}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/TensorPatch;->l(I)[[D

    .line 385
    .line 386
    .line 387
    move-result-object v2

    .line 388
    aget-object v8, v2, v5

    .line 389
    .line 390
    array-length v8, v8

    .line 391
    iget-object v9, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->c:[I

    .line 392
    .line 393
    aget v9, v9, p0

    .line 394
    .line 395
    invoke-static {v9}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/TensorPatch;->l(I)[[D

    .line 396
    .line 397
    .line 398
    move-result-object v9

    .line 399
    aget-object v10, v9, v5

    .line 400
    .line 401
    array-length v10, v10

    .line 402
    new-array v11, v1, [I

    .line 403
    .line 404
    aput v8, v11, p0

    .line 405
    .line 406
    aput v10, v11, v5

    .line 407
    .line 408
    const-class v12, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/CoordinateColorPair;

    .line 409
    .line 410
    invoke-static {v12, v11}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    .line 411
    .line 412
    .line 413
    move-result-object v11

    .line 414
    check-cast v11, [[Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/CoordinateColorPair;

    .line 415
    .line 416
    add-int/lit8 v12, v8, -0x1

    .line 417
    .line 418
    int-to-double v12, v12

    .line 419
    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    .line 420
    .line 421
    div-double v12, v14, v12

    .line 422
    .line 423
    move/from16 p2, v1

    .line 424
    .line 425
    add-int/lit8 v1, v10, -0x1

    .line 426
    .line 427
    move-wide/from16 v16, v14

    .line 428
    .line 429
    int-to-double v14, v1

    .line 430
    div-double v14, v16, v14

    .line 431
    .line 432
    move v1, v5

    .line 433
    move/from16 p1, v6

    .line 434
    .line 435
    neg-double v5, v14

    .line 436
    move/from16 v18, v1

    .line 437
    .line 438
    :goto_9
    if-ge v1, v10, :cond_16

    .line 439
    .line 440
    add-double/2addr v5, v14

    .line 441
    move-wide/from16 v20, v5

    .line 442
    .line 443
    neg-double v4, v12

    .line 444
    move/from16 v6, v18

    .line 445
    .line 446
    :goto_a
    if-ge v6, v8, :cond_15

    .line 447
    .line 448
    const-wide/16 v22, 0x0

    .line 449
    .line 450
    move-object/from16 v19, v2

    .line 451
    .line 452
    move-wide/from16 v26, v4

    .line 453
    .line 454
    move/from16 v24, v7

    .line 455
    .line 456
    move/from16 v25, v8

    .line 457
    .line 458
    move-wide/from16 v7, v22

    .line 459
    .line 460
    move/from16 v22, v1

    .line 461
    .line 462
    move-object/from16 v23, v3

    .line 463
    .line 464
    move/from16 v3, v18

    .line 465
    .line 466
    move-wide v1, v7

    .line 467
    :goto_b
    const/4 v4, 0x4

    .line 468
    if-ge v3, v4, :cond_13

    .line 469
    .line 470
    move/from16 v5, v18

    .line 471
    .line 472
    :goto_c
    if-ge v5, v4, :cond_12

    .line 473
    .line 474
    iget-object v4, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a:[[Landroid/graphics/PointF;

    .line 475
    .line 476
    aget-object v4, v4, v3

    .line 477
    .line 478
    aget-object v4, v4, v5

    .line 479
    .line 480
    move-wide/from16 v28, v1

    .line 481
    .line 482
    iget v1, v4, Landroid/graphics/PointF;->x:F

    .line 483
    .line 484
    float-to-double v1, v1

    .line 485
    aget-object v30, v19, v3

    .line 486
    .line 487
    aget-wide v31, v30, v6

    .line 488
    .line 489
    mul-double v1, v1, v31

    .line 490
    .line 491
    aget-object v30, v9, v5

    .line 492
    .line 493
    aget-wide v33, v30, v22

    .line 494
    .line 495
    mul-double v1, v1, v33

    .line 496
    .line 497
    add-double/2addr v7, v1

    .line 498
    iget v1, v4, Landroid/graphics/PointF;->y:F

    .line 499
    .line 500
    float-to-double v1, v1

    .line 501
    mul-double v1, v1, v31

    .line 502
    .line 503
    mul-double v1, v1, v33

    .line 504
    .line 505
    add-double v1, v1, v28

    .line 506
    .line 507
    add-int/lit8 v5, v5, 0x1

    .line 508
    .line 509
    const/4 v4, 0x4

    .line 510
    goto :goto_c

    .line 511
    :cond_12
    move-wide/from16 v28, v1

    .line 512
    .line 513
    add-int/lit8 v3, v3, 0x1

    .line 514
    .line 515
    goto :goto_b

    .line 516
    :cond_13
    new-instance v3, Landroid/graphics/PointF;

    .line 517
    .line 518
    double-to-float v4, v7

    .line 519
    double-to-float v1, v1

    .line 520
    invoke-direct {v3, v4, v1}, Landroid/graphics/PointF;-><init>(FF)V

    .line 521
    .line 522
    .line 523
    add-double v4, v26, v12

    .line 524
    .line 525
    move/from16 v1, p1

    .line 526
    .line 527
    new-array v2, v1, [F

    .line 528
    .line 529
    move/from16 v7, v18

    .line 530
    .line 531
    :goto_d
    if-ge v7, v1, :cond_14

    .line 532
    .line 533
    sub-double v26, v16, v20

    .line 534
    .line 535
    sub-double v28, v16, v4

    .line 536
    .line 537
    aget-object v8, v23, v18

    .line 538
    .line 539
    aget v8, v8, v7

    .line 540
    .line 541
    move-wide/from16 v30, v4

    .line 542
    .line 543
    float-to-double v4, v8

    .line 544
    mul-double v4, v4, v28

    .line 545
    .line 546
    aget-object v8, v23, v24

    .line 547
    .line 548
    aget v8, v8, v7

    .line 549
    .line 550
    move-wide/from16 v32, v4

    .line 551
    .line 552
    float-to-double v4, v8

    .line 553
    mul-double v4, v4, v30

    .line 554
    .line 555
    add-double v4, v4, v32

    .line 556
    .line 557
    mul-double v4, v4, v26

    .line 558
    .line 559
    aget-object v8, v23, p0

    .line 560
    .line 561
    aget v8, v8, v7

    .line 562
    .line 563
    move-wide/from16 v26, v4

    .line 564
    .line 565
    float-to-double v4, v8

    .line 566
    mul-double v28, v28, v4

    .line 567
    .line 568
    aget-object v4, v23, p2

    .line 569
    .line 570
    aget v4, v4, v7

    .line 571
    .line 572
    float-to-double v4, v4

    .line 573
    mul-double v4, v4, v30

    .line 574
    .line 575
    add-double v4, v4, v28

    .line 576
    .line 577
    mul-double v4, v4, v20

    .line 578
    .line 579
    add-double v4, v4, v26

    .line 580
    .line 581
    double-to-float v4, v4

    .line 582
    aput v4, v2, v7

    .line 583
    .line 584
    add-int/lit8 v7, v7, 0x1

    .line 585
    .line 586
    move-wide/from16 v4, v30

    .line 587
    .line 588
    goto :goto_d

    .line 589
    :cond_14
    move-wide/from16 v30, v4

    .line 590
    .line 591
    aget-object v4, v11, v22

    .line 592
    .line 593
    new-instance v5, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/CoordinateColorPair;

    .line 594
    .line 595
    invoke-direct {v5, v3, v2}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/CoordinateColorPair;-><init>(Landroid/graphics/PointF;[F)V

    .line 596
    .line 597
    .line 598
    aput-object v5, v4, v6

    .line 599
    .line 600
    add-int/lit8 v6, v6, 0x1

    .line 601
    .line 602
    move/from16 p1, v1

    .line 603
    .line 604
    move-object/from16 v2, v19

    .line 605
    .line 606
    move/from16 v1, v22

    .line 607
    .line 608
    move-object/from16 v3, v23

    .line 609
    .line 610
    move/from16 v7, v24

    .line 611
    .line 612
    move/from16 v8, v25

    .line 613
    .line 614
    move-wide/from16 v4, v30

    .line 615
    .line 616
    goto/16 :goto_a

    .line 617
    .line 618
    :cond_15
    move/from16 v22, v1

    .line 619
    .line 620
    move-object/from16 v19, v2

    .line 621
    .line 622
    move-object/from16 v23, v3

    .line 623
    .line 624
    move/from16 v24, v7

    .line 625
    .line 626
    move/from16 v25, v8

    .line 627
    .line 628
    move/from16 v1, p1

    .line 629
    .line 630
    add-int/lit8 v2, v22, 0x1

    .line 631
    .line 632
    move v1, v2

    .line 633
    move-object/from16 v2, v19

    .line 634
    .line 635
    move-wide/from16 v5, v20

    .line 636
    .line 637
    const/4 v4, 0x4

    .line 638
    goto/16 :goto_9

    .line 639
    .line 640
    :cond_16
    invoke-static {v11}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->i([[Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/CoordinateColorPair;)Ljava/util/ArrayList;

    .line 641
    .line 642
    .line 643
    move-result-object v1

    .line 644
    iput-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->d:Ljava/util/ArrayList;

    .line 645
    .line 646
    return-object v0
.end method
