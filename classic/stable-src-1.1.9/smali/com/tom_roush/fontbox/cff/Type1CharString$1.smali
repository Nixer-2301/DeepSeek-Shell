.class Lcom/tom_roush/fontbox/cff/Type1CharString$1;
.super Lcom/tom_roush/fontbox/cff/CharStringHandler;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final synthetic a:Lcom/tom_roush/fontbox/cff/Type1CharString;


# direct methods
.method public constructor <init>(Lcom/tom_roush/fontbox/cff/Type1CharString;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/tom_roush/fontbox/cff/Type1CharString$1;->a:Lcom/tom_roush/fontbox/cff/Type1CharString;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final a(Ljava/util/ArrayList;Lcom/tom_roush/fontbox/cff/CharStringCommand;)Ljava/util/List;
    .locals 17

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    move-object/from16 v1, p0

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    iget-object v1, v1, Lcom/tom_roush/fontbox/cff/Type1CharString$1;->a:Lcom/tom_roush/fontbox/cff/Type1CharString;

    .line 8
    .line 9
    iget-object v7, v1, Lcom/tom_roush/fontbox/cff/Type1CharString;->i:Ljava/util/ArrayList;

    .line 10
    .line 11
    iget-object v3, v1, Lcom/tom_roush/fontbox/cff/Type1CharString;->g:Landroid/graphics/PointF;

    .line 12
    .line 13
    iget-object v4, v1, Lcom/tom_roush/fontbox/cff/Type1CharString;->c:Ljava/lang/String;

    .line 14
    .line 15
    iget-object v5, v1, Lcom/tom_roush/fontbox/cff/Type1CharString;->b:Ljava/lang/String;

    .line 16
    .line 17
    const/4 v6, 0x0

    .line 18
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 19
    .line 20
    .line 21
    move-result-object v8

    .line 22
    iget v9, v1, Lcom/tom_roush/fontbox/cff/Type1CharString;->k:I

    .line 23
    .line 24
    const/4 v10, 0x1

    .line 25
    add-int/2addr v9, v10

    .line 26
    iput v9, v1, Lcom/tom_roush/fontbox/cff/Type1CharString;->k:I

    .line 27
    .line 28
    sget-object v9, Lcom/tom_roush/fontbox/cff/CharStringCommand;->b:Ljava/util/Map;

    .line 29
    .line 30
    iget-object v11, v2, Lcom/tom_roush/fontbox/cff/CharStringCommand;->a:Lcom/tom_roush/fontbox/cff/CharStringCommand$Key;

    .line 31
    .line 32
    invoke-interface {v9, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v9

    .line 36
    check-cast v9, Ljava/lang/String;

    .line 37
    .line 38
    const-string v11, "rmoveto"

    .line 39
    .line 40
    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 41
    .line 42
    .line 43
    move-result v11

    .line 44
    const/4 v13, 0x2

    .line 45
    if-eqz v11, :cond_2

    .line 46
    .line 47
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 48
    .line 49
    .line 50
    move-result v2

    .line 51
    if-lt v2, v13, :cond_0

    .line 52
    .line 53
    iget-boolean v2, v1, Lcom/tom_roush/fontbox/cff/Type1CharString;->h:Z

    .line 54
    .line 55
    if-eqz v2, :cond_1

    .line 56
    .line 57
    new-instance v1, Landroid/graphics/PointF;

    .line 58
    .line 59
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object v2

    .line 63
    check-cast v2, Ljava/lang/Number;

    .line 64
    .line 65
    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    .line 66
    .line 67
    .line 68
    move-result v2

    .line 69
    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object v0

    .line 73
    check-cast v0, Ljava/lang/Number;

    .line 74
    .line 75
    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    .line 76
    .line 77
    .line 78
    move-result v0

    .line 79
    invoke-direct {v1, v2, v0}, Landroid/graphics/PointF;-><init>(FF)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 83
    .line 84
    .line 85
    :cond_0
    :goto_0
    const/16 p0, 0x0

    .line 86
    .line 87
    goto/16 :goto_5

    .line 88
    .line 89
    :cond_1
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 90
    .line 91
    .line 92
    move-result-object v2

    .line 93
    check-cast v2, Ljava/lang/Number;

    .line 94
    .line 95
    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    move-result-object v0

    .line 99
    check-cast v0, Ljava/lang/Number;

    .line 100
    .line 101
    invoke-virtual {v1, v2, v0}, Lcom/tom_roush/fontbox/cff/Type1CharString;->e(Ljava/lang/Number;Ljava/lang/Number;)V

    .line 102
    .line 103
    .line 104
    goto :goto_0

    .line 105
    :cond_2
    const-string v11, "vmoveto"

    .line 106
    .line 107
    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 108
    .line 109
    .line 110
    move-result v11

    .line 111
    const/4 v14, 0x0

    .line 112
    if-eqz v11, :cond_4

    .line 113
    .line 114
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 115
    .line 116
    .line 117
    move-result v2

    .line 118
    if-nez v2, :cond_0

    .line 119
    .line 120
    iget-boolean v2, v1, Lcom/tom_roush/fontbox/cff/Type1CharString;->h:Z

    .line 121
    .line 122
    if-eqz v2, :cond_3

    .line 123
    .line 124
    new-instance v1, Landroid/graphics/PointF;

    .line 125
    .line 126
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 127
    .line 128
    .line 129
    move-result-object v0

    .line 130
    check-cast v0, Ljava/lang/Number;

    .line 131
    .line 132
    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    .line 133
    .line 134
    .line 135
    move-result v0

    .line 136
    invoke-direct {v1, v14, v0}, Landroid/graphics/PointF;-><init>(FF)V

    .line 137
    .line 138
    .line 139
    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 140
    .line 141
    .line 142
    goto :goto_0

    .line 143
    :cond_3
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 144
    .line 145
    .line 146
    move-result-object v0

    .line 147
    check-cast v0, Ljava/lang/Number;

    .line 148
    .line 149
    invoke-virtual {v1, v8, v0}, Lcom/tom_roush/fontbox/cff/Type1CharString;->e(Ljava/lang/Number;Ljava/lang/Number;)V

    .line 150
    .line 151
    .line 152
    goto :goto_0

    .line 153
    :cond_4
    const-string v11, "hmoveto"

    .line 154
    .line 155
    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 156
    .line 157
    .line 158
    move-result v11

    .line 159
    if-eqz v11, :cond_6

    .line 160
    .line 161
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 162
    .line 163
    .line 164
    move-result v2

    .line 165
    if-nez v2, :cond_0

    .line 166
    .line 167
    iget-boolean v2, v1, Lcom/tom_roush/fontbox/cff/Type1CharString;->h:Z

    .line 168
    .line 169
    if-eqz v2, :cond_5

    .line 170
    .line 171
    new-instance v1, Landroid/graphics/PointF;

    .line 172
    .line 173
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 174
    .line 175
    .line 176
    move-result-object v0

    .line 177
    check-cast v0, Ljava/lang/Number;

    .line 178
    .line 179
    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    .line 180
    .line 181
    .line 182
    move-result v0

    .line 183
    invoke-direct {v1, v0, v14}, Landroid/graphics/PointF;-><init>(FF)V

    .line 184
    .line 185
    .line 186
    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 187
    .line 188
    .line 189
    goto :goto_0

    .line 190
    :cond_5
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 191
    .line 192
    .line 193
    move-result-object v0

    .line 194
    check-cast v0, Ljava/lang/Number;

    .line 195
    .line 196
    invoke-virtual {v1, v0, v8}, Lcom/tom_roush/fontbox/cff/Type1CharString;->e(Ljava/lang/Number;Ljava/lang/Number;)V

    .line 197
    .line 198
    .line 199
    goto :goto_0

    .line 200
    :cond_6
    const-string v11, "rlineto"

    .line 201
    .line 202
    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 203
    .line 204
    .line 205
    move-result v11

    .line 206
    if-eqz v11, :cond_7

    .line 207
    .line 208
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 209
    .line 210
    .line 211
    move-result v2

    .line 212
    if-lt v2, v13, :cond_0

    .line 213
    .line 214
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 215
    .line 216
    .line 217
    move-result-object v2

    .line 218
    check-cast v2, Ljava/lang/Number;

    .line 219
    .line 220
    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 221
    .line 222
    .line 223
    move-result-object v0

    .line 224
    check-cast v0, Ljava/lang/Number;

    .line 225
    .line 226
    invoke-virtual {v1, v2, v0}, Lcom/tom_roush/fontbox/cff/Type1CharString;->d(Ljava/lang/Number;Ljava/lang/Number;)V

    .line 227
    .line 228
    .line 229
    goto/16 :goto_0

    .line 230
    .line 231
    :cond_7
    const-string v11, "hlineto"

    .line 232
    .line 233
    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 234
    .line 235
    .line 236
    move-result v11

    .line 237
    if-eqz v11, :cond_8

    .line 238
    .line 239
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 240
    .line 241
    .line 242
    move-result v2

    .line 243
    if-nez v2, :cond_0

    .line 244
    .line 245
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 246
    .line 247
    .line 248
    move-result-object v0

    .line 249
    check-cast v0, Ljava/lang/Number;

    .line 250
    .line 251
    invoke-virtual {v1, v0, v8}, Lcom/tom_roush/fontbox/cff/Type1CharString;->d(Ljava/lang/Number;Ljava/lang/Number;)V

    .line 252
    .line 253
    .line 254
    goto/16 :goto_0

    .line 255
    .line 256
    :cond_8
    const-string v11, "vlineto"

    .line 257
    .line 258
    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 259
    .line 260
    .line 261
    move-result v11

    .line 262
    if-eqz v11, :cond_9

    .line 263
    .line 264
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 265
    .line 266
    .line 267
    move-result v2

    .line 268
    if-nez v2, :cond_0

    .line 269
    .line 270
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 271
    .line 272
    .line 273
    move-result-object v0

    .line 274
    check-cast v0, Ljava/lang/Number;

    .line 275
    .line 276
    invoke-virtual {v1, v8, v0}, Lcom/tom_roush/fontbox/cff/Type1CharString;->d(Ljava/lang/Number;Ljava/lang/Number;)V

    .line 277
    .line 278
    .line 279
    goto/16 :goto_0

    .line 280
    .line 281
    :cond_9
    const-string v11, "rrcurveto"

    .line 282
    .line 283
    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 284
    .line 285
    .line 286
    move-result v11

    .line 287
    const/4 v15, 0x6

    .line 288
    const/16 p0, 0x0

    .line 289
    .line 290
    const/4 v14, 0x4

    .line 291
    const/4 v12, 0x3

    .line 292
    if-eqz v11, :cond_a

    .line 293
    .line 294
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 295
    .line 296
    .line 297
    move-result v2

    .line 298
    if-lt v2, v15, :cond_20

    .line 299
    .line 300
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 301
    .line 302
    .line 303
    move-result-object v2

    .line 304
    check-cast v2, Ljava/lang/Number;

    .line 305
    .line 306
    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 307
    .line 308
    .line 309
    move-result-object v3

    .line 310
    check-cast v3, Ljava/lang/Number;

    .line 311
    .line 312
    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 313
    .line 314
    .line 315
    move-result-object v4

    .line 316
    check-cast v4, Ljava/lang/Number;

    .line 317
    .line 318
    invoke-virtual {v0, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 319
    .line 320
    .line 321
    move-result-object v5

    .line 322
    check-cast v5, Ljava/lang/Number;

    .line 323
    .line 324
    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 325
    .line 326
    .line 327
    move-result-object v6

    .line 328
    check-cast v6, Ljava/lang/Number;

    .line 329
    .line 330
    const/4 v7, 0x5

    .line 331
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 332
    .line 333
    .line 334
    move-result-object v0

    .line 335
    check-cast v0, Ljava/lang/Number;

    .line 336
    .line 337
    move-object/from16 v16, v6

    .line 338
    .line 339
    move-object v6, v0

    .line 340
    move-object v0, v1

    .line 341
    move-object v1, v2

    .line 342
    move-object v2, v3

    .line 343
    move-object v3, v4

    .line 344
    move-object v4, v5

    .line 345
    move-object/from16 v5, v16

    .line 346
    .line 347
    invoke-virtual/range {v0 .. v6}, Lcom/tom_roush/fontbox/cff/Type1CharString;->f(Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;)V

    .line 348
    .line 349
    .line 350
    goto/16 :goto_5

    .line 351
    .line 352
    :cond_a
    const-string v11, "closepath"

    .line 353
    .line 354
    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 355
    .line 356
    .line 357
    move-result v11

    .line 358
    const-string v15, ", glyph "

    .line 359
    .line 360
    const-string v14, "PdfBox-Android"

    .line 361
    .line 362
    if-eqz v11, :cond_c

    .line 363
    .line 364
    iget-object v0, v1, Lcom/tom_roush/fontbox/cff/Type1CharString;->d:Landroid/graphics/Path;

    .line 365
    .line 366
    invoke-virtual {v0}, Landroid/graphics/Path;->isEmpty()Z

    .line 367
    .line 368
    .line 369
    move-result v0

    .line 370
    if-eqz v0, :cond_b

    .line 371
    .line 372
    new-instance v0, Ljava/lang/StringBuilder;

    .line 373
    .line 374
    const-string v2, "closepath without initial moveTo in font "

    .line 375
    .line 376
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 377
    .line 378
    .line 379
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 380
    .line 381
    .line 382
    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 383
    .line 384
    .line 385
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 386
    .line 387
    .line 388
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 389
    .line 390
    .line 391
    move-result-object v0

    .line 392
    invoke-static {v14, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 393
    .line 394
    .line 395
    goto :goto_1

    .line 396
    :cond_b
    iget-object v0, v1, Lcom/tom_roush/fontbox/cff/Type1CharString;->d:Landroid/graphics/Path;

    .line 397
    .line 398
    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 399
    .line 400
    .line 401
    :goto_1
    iget-object v0, v1, Lcom/tom_roush/fontbox/cff/Type1CharString;->d:Landroid/graphics/Path;

    .line 402
    .line 403
    iget v1, v3, Landroid/graphics/PointF;->x:F

    .line 404
    .line 405
    iget v2, v3, Landroid/graphics/PointF;->y:F

    .line 406
    .line 407
    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 408
    .line 409
    .line 410
    goto/16 :goto_5

    .line 411
    .line 412
    :cond_c
    const-string v11, "sbw"

    .line 413
    .line 414
    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 415
    .line 416
    .line 417
    move-result v11

    .line 418
    if-eqz v11, :cond_d

    .line 419
    .line 420
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 421
    .line 422
    .line 423
    move-result v2

    .line 424
    if-lt v2, v12, :cond_20

    .line 425
    .line 426
    new-instance v2, Landroid/graphics/PointF;

    .line 427
    .line 428
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 429
    .line 430
    .line 431
    move-result-object v4

    .line 432
    check-cast v4, Ljava/lang/Number;

    .line 433
    .line 434
    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    .line 435
    .line 436
    .line 437
    move-result v4

    .line 438
    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 439
    .line 440
    .line 441
    move-result-object v5

    .line 442
    check-cast v5, Ljava/lang/Number;

    .line 443
    .line 444
    invoke-virtual {v5}, Ljava/lang/Number;->floatValue()F

    .line 445
    .line 446
    .line 447
    move-result v5

    .line 448
    invoke-direct {v2, v4, v5}, Landroid/graphics/PointF;-><init>(FF)V

    .line 449
    .line 450
    .line 451
    iput-object v2, v1, Lcom/tom_roush/fontbox/cff/Type1CharString;->f:Landroid/graphics/PointF;

    .line 452
    .line 453
    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 454
    .line 455
    .line 456
    move-result-object v0

    .line 457
    check-cast v0, Ljava/lang/Number;

    .line 458
    .line 459
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    .line 460
    .line 461
    .line 462
    move-result v0

    .line 463
    iput v0, v1, Lcom/tom_roush/fontbox/cff/Type1CharString;->e:I

    .line 464
    .line 465
    iget-object v0, v1, Lcom/tom_roush/fontbox/cff/Type1CharString;->f:Landroid/graphics/PointF;

    .line 466
    .line 467
    invoke-virtual {v3, v0}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    .line 468
    .line 469
    .line 470
    goto/16 :goto_5

    .line 471
    .line 472
    :cond_d
    const-string v11, "hsbw"

    .line 473
    .line 474
    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 475
    .line 476
    .line 477
    move-result v11

    .line 478
    if-eqz v11, :cond_e

    .line 479
    .line 480
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 481
    .line 482
    .line 483
    move-result v2

    .line 484
    if-lt v2, v13, :cond_20

    .line 485
    .line 486
    new-instance v2, Landroid/graphics/PointF;

    .line 487
    .line 488
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 489
    .line 490
    .line 491
    move-result-object v4

    .line 492
    check-cast v4, Ljava/lang/Number;

    .line 493
    .line 494
    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    .line 495
    .line 496
    .line 497
    move-result v4

    .line 498
    const/4 v5, 0x0

    .line 499
    invoke-direct {v2, v4, v5}, Landroid/graphics/PointF;-><init>(FF)V

    .line 500
    .line 501
    .line 502
    iput-object v2, v1, Lcom/tom_roush/fontbox/cff/Type1CharString;->f:Landroid/graphics/PointF;

    .line 503
    .line 504
    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 505
    .line 506
    .line 507
    move-result-object v0

    .line 508
    check-cast v0, Ljava/lang/Number;

    .line 509
    .line 510
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    .line 511
    .line 512
    .line 513
    move-result v0

    .line 514
    iput v0, v1, Lcom/tom_roush/fontbox/cff/Type1CharString;->e:I

    .line 515
    .line 516
    iget-object v0, v1, Lcom/tom_roush/fontbox/cff/Type1CharString;->f:Landroid/graphics/PointF;

    .line 517
    .line 518
    invoke-virtual {v3, v0}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    .line 519
    .line 520
    .line 521
    goto/16 :goto_5

    .line 522
    .line 523
    :cond_e
    const-string v11, "vhcurveto"

    .line 524
    .line 525
    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 526
    .line 527
    .line 528
    move-result v11

    .line 529
    if-eqz v11, :cond_f

    .line 530
    .line 531
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 532
    .line 533
    .line 534
    move-result v2

    .line 535
    const/4 v3, 0x4

    .line 536
    if-lt v2, v3, :cond_20

    .line 537
    .line 538
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 539
    .line 540
    .line 541
    move-result-object v2

    .line 542
    check-cast v2, Ljava/lang/Number;

    .line 543
    .line 544
    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 545
    .line 546
    .line 547
    move-result-object v3

    .line 548
    check-cast v3, Ljava/lang/Number;

    .line 549
    .line 550
    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 551
    .line 552
    .line 553
    move-result-object v4

    .line 554
    check-cast v4, Ljava/lang/Number;

    .line 555
    .line 556
    invoke-virtual {v0, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 557
    .line 558
    .line 559
    move-result-object v0

    .line 560
    move-object v5, v0

    .line 561
    check-cast v5, Ljava/lang/Number;

    .line 562
    .line 563
    move-object v6, v8

    .line 564
    move-object v0, v1

    .line 565
    move-object v1, v8

    .line 566
    invoke-virtual/range {v0 .. v6}, Lcom/tom_roush/fontbox/cff/Type1CharString;->f(Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;)V

    .line 567
    .line 568
    .line 569
    goto/16 :goto_5

    .line 570
    .line 571
    :cond_f
    move-object/from16 v16, v8

    .line 572
    .line 573
    move-object v8, v1

    .line 574
    move-object/from16 v1, v16

    .line 575
    .line 576
    const-string v11, "hvcurveto"

    .line 577
    .line 578
    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 579
    .line 580
    .line 581
    move-result v11

    .line 582
    if-eqz v11, :cond_10

    .line 583
    .line 584
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 585
    .line 586
    .line 587
    move-result v2

    .line 588
    const/4 v3, 0x4

    .line 589
    if-lt v2, v3, :cond_20

    .line 590
    .line 591
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 592
    .line 593
    .line 594
    move-result-object v2

    .line 595
    check-cast v2, Ljava/lang/Number;

    .line 596
    .line 597
    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 598
    .line 599
    .line 600
    move-result-object v3

    .line 601
    check-cast v3, Ljava/lang/Number;

    .line 602
    .line 603
    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 604
    .line 605
    .line 606
    move-result-object v4

    .line 607
    check-cast v4, Ljava/lang/Number;

    .line 608
    .line 609
    invoke-virtual {v0, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 610
    .line 611
    .line 612
    move-result-object v0

    .line 613
    move-object v6, v0

    .line 614
    check-cast v6, Ljava/lang/Number;

    .line 615
    .line 616
    move-object v5, v1

    .line 617
    move-object v0, v2

    .line 618
    move-object v2, v1

    .line 619
    move-object v1, v0

    .line 620
    move-object v0, v8

    .line 621
    invoke-virtual/range {v0 .. v6}, Lcom/tom_roush/fontbox/cff/Type1CharString;->f(Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;)V

    .line 622
    .line 623
    .line 624
    goto/16 :goto_5

    .line 625
    .line 626
    :cond_10
    move-object v1, v8

    .line 627
    const-string v8, "seac"

    .line 628
    .line 629
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 630
    .line 631
    .line 632
    move-result v8

    .line 633
    const-string v11, " of font "

    .line 634
    .line 635
    if-eqz v8, :cond_14

    .line 636
    .line 637
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 638
    .line 639
    .line 640
    move-result v2

    .line 641
    const/4 v7, 0x5

    .line 642
    if-lt v2, v7, :cond_20

    .line 643
    .line 644
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 645
    .line 646
    .line 647
    move-result-object v2

    .line 648
    check-cast v2, Ljava/lang/Number;

    .line 649
    .line 650
    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 651
    .line 652
    .line 653
    move-result-object v3

    .line 654
    check-cast v3, Ljava/lang/Number;

    .line 655
    .line 656
    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 657
    .line 658
    .line 659
    move-result-object v6

    .line 660
    check-cast v6, Ljava/lang/Number;

    .line 661
    .line 662
    invoke-virtual {v0, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 663
    .line 664
    .line 665
    move-result-object v7

    .line 666
    check-cast v7, Ljava/lang/Number;

    .line 667
    .line 668
    const/4 v8, 0x4

    .line 669
    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 670
    .line 671
    .line 672
    move-result-object v0

    .line 673
    check-cast v0, Ljava/lang/Number;

    .line 674
    .line 675
    const-string v8, "invalid seac character in glyph "

    .line 676
    .line 677
    iget-object v9, v1, Lcom/tom_roush/fontbox/cff/Type1CharString;->a:Lcom/tom_roush/fontbox/type1/Type1CharStringReader;

    .line 678
    .line 679
    const-string v10, "Path for "

    .line 680
    .line 681
    sget-object v12, Lcom/tom_roush/fontbox/encoding/StandardEncoding;->d:Lcom/tom_roush/fontbox/encoding/StandardEncoding;

    .line 682
    .line 683
    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    .line 684
    .line 685
    .line 686
    move-result v7

    .line 687
    iget-object v12, v12, Lcom/tom_roush/fontbox/encoding/Encoding;->a:Ljava/util/HashMap;

    .line 688
    .line 689
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 690
    .line 691
    .line 692
    move-result-object v7

    .line 693
    invoke-virtual {v12, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 694
    .line 695
    .line 696
    move-result-object v7

    .line 697
    check-cast v7, Ljava/lang/String;

    .line 698
    .line 699
    const-string v12, ".notdef"

    .line 700
    .line 701
    if-eqz v7, :cond_11

    .line 702
    .line 703
    goto :goto_2

    .line 704
    :cond_11
    move-object v7, v12

    .line 705
    :goto_2
    :try_start_0
    invoke-interface {v9, v7}, Lcom/tom_roush/fontbox/type1/Type1CharStringReader;->b(Ljava/lang/String;)Lcom/tom_roush/fontbox/cff/Type1CharString;

    .line 706
    .line 707
    .line 708
    move-result-object v13

    .line 709
    iget-object v15, v1, Lcom/tom_roush/fontbox/cff/Type1CharString;->d:Landroid/graphics/Path;

    .line 710
    .line 711
    invoke-virtual {v13}, Lcom/tom_roush/fontbox/cff/Type1CharString;->a()Landroid/graphics/Path;

    .line 712
    .line 713
    .line 714
    move-result-object v13
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 715
    move-object/from16 p1, v0

    .line 716
    .line 717
    :try_start_1
    sget-object v0, Landroid/graphics/Path$Op;->UNION:Landroid/graphics/Path$Op;

    .line 718
    .line 719
    invoke-virtual {v15, v13, v0}, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 720
    .line 721
    .line 722
    goto :goto_3

    .line 723
    :catch_0
    move-object/from16 p1, v0

    .line 724
    .line 725
    :catch_1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 726
    .line 727
    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 728
    .line 729
    .line 730
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 731
    .line 732
    .line 733
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 734
    .line 735
    .line 736
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 737
    .line 738
    .line 739
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 740
    .line 741
    .line 742
    move-result-object v0

    .line 743
    invoke-static {v14, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 744
    .line 745
    .line 746
    :goto_3
    sget-object v0, Lcom/tom_roush/fontbox/encoding/StandardEncoding;->d:Lcom/tom_roush/fontbox/encoding/StandardEncoding;

    .line 747
    .line 748
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Number;->intValue()I

    .line 749
    .line 750
    .line 751
    move-result v13

    .line 752
    iget-object v0, v0, Lcom/tom_roush/fontbox/encoding/Encoding;->a:Ljava/util/HashMap;

    .line 753
    .line 754
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 755
    .line 756
    .line 757
    move-result-object v13

    .line 758
    invoke-virtual {v0, v13}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 759
    .line 760
    .line 761
    move-result-object v0

    .line 762
    check-cast v0, Ljava/lang/String;

    .line 763
    .line 764
    if-eqz v0, :cond_12

    .line 765
    .line 766
    move-object v12, v0

    .line 767
    :cond_12
    :try_start_2
    invoke-interface {v9, v12}, Lcom/tom_roush/fontbox/type1/Type1CharStringReader;->b(Ljava/lang/String;)Lcom/tom_roush/fontbox/cff/Type1CharString;

    .line 768
    .line 769
    .line 770
    move-result-object v0

    .line 771
    iget-object v9, v1, Lcom/tom_roush/fontbox/cff/Type1CharString;->d:Landroid/graphics/Path;

    .line 772
    .line 773
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/cff/Type1CharString;->a()Landroid/graphics/Path;

    .line 774
    .line 775
    .line 776
    move-result-object v13

    .line 777
    if-ne v9, v13, :cond_13

    .line 778
    .line 779
    new-instance v0, Ljava/lang/StringBuilder;

    .line 780
    .line 781
    invoke-direct {v0, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 782
    .line 783
    .line 784
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 785
    .line 786
    .line 787
    const-string v1, " and for accent "

    .line 788
    .line 789
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 790
    .line 791
    .line 792
    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 793
    .line 794
    .line 795
    const-string v1, " are same, ignored"

    .line 796
    .line 797
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 798
    .line 799
    .line 800
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 801
    .line 802
    .line 803
    move-result-object v0

    .line 804
    invoke-static {v14, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 805
    .line 806
    .line 807
    goto/16 :goto_5

    .line 808
    .line 809
    :cond_13
    iget-object v7, v1, Lcom/tom_roush/fontbox/cff/Type1CharString;->f:Landroid/graphics/PointF;

    .line 810
    .line 811
    iget v7, v7, Landroid/graphics/PointF;->x:F

    .line 812
    .line 813
    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    .line 814
    .line 815
    .line 816
    move-result v3

    .line 817
    add-float/2addr v7, v3

    .line 818
    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    .line 819
    .line 820
    .line 821
    move-result v2

    .line 822
    sub-float/2addr v7, v2

    .line 823
    float-to-double v2, v7

    .line 824
    iget-object v7, v1, Lcom/tom_roush/fontbox/cff/Type1CharString;->f:Landroid/graphics/PointF;

    .line 825
    .line 826
    iget v7, v7, Landroid/graphics/PointF;->y:F

    .line 827
    .line 828
    invoke-virtual {v6}, Ljava/lang/Number;->floatValue()F

    .line 829
    .line 830
    .line 831
    move-result v6

    .line 832
    add-float/2addr v7, v6

    .line 833
    float-to-double v6, v7

    .line 834
    invoke-static {v2, v3, v6, v7}, Li3;->e(DD)Li3;

    .line 835
    .line 836
    .line 837
    iget-object v1, v1, Lcom/tom_roush/fontbox/cff/Type1CharString;->d:Landroid/graphics/Path;

    .line 838
    .line 839
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/cff/Type1CharString;->a()Landroid/graphics/Path;

    .line 840
    .line 841
    .line 842
    move-result-object v0

    .line 843
    sget-object v2, Landroid/graphics/Path$Op;->UNION:Landroid/graphics/Path$Op;

    .line 844
    .line 845
    invoke-virtual {v1, v0, v2}, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    .line 846
    .line 847
    .line 848
    goto/16 :goto_5

    .line 849
    .line 850
    :catch_2
    new-instance v0, Ljava/lang/StringBuilder;

    .line 851
    .line 852
    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 853
    .line 854
    .line 855
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 856
    .line 857
    .line 858
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 859
    .line 860
    .line 861
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 862
    .line 863
    .line 864
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 865
    .line 866
    .line 867
    move-result-object v0

    .line 868
    invoke-static {v14, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 869
    .line 870
    .line 871
    goto/16 :goto_5

    .line 872
    .line 873
    :cond_14
    const-string v8, "setcurrentpoint"

    .line 874
    .line 875
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 876
    .line 877
    .line 878
    move-result v8

    .line 879
    if-eqz v8, :cond_15

    .line 880
    .line 881
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 882
    .line 883
    .line 884
    move-result v1

    .line 885
    if-lt v1, v13, :cond_20

    .line 886
    .line 887
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 888
    .line 889
    .line 890
    move-result-object v1

    .line 891
    check-cast v1, Ljava/lang/Number;

    .line 892
    .line 893
    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 894
    .line 895
    .line 896
    move-result-object v0

    .line 897
    check-cast v0, Ljava/lang/Number;

    .line 898
    .line 899
    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    .line 900
    .line 901
    .line 902
    move-result v1

    .line 903
    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    .line 904
    .line 905
    .line 906
    move-result v0

    .line 907
    invoke-virtual {v3, v1, v0}, Landroid/graphics/PointF;->set(FF)V

    .line 908
    .line 909
    .line 910
    goto/16 :goto_5

    .line 911
    .line 912
    :cond_15
    const-string v8, "callothersubr"

    .line 913
    .line 914
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 915
    .line 916
    .line 917
    move-result v8

    .line 918
    if-eqz v8, :cond_19

    .line 919
    .line 920
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 921
    .line 922
    .line 923
    move-result v2

    .line 924
    if-nez v2, :cond_20

    .line 925
    .line 926
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 927
    .line 928
    .line 929
    move-result-object v0

    .line 930
    check-cast v0, Ljava/lang/Number;

    .line 931
    .line 932
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    .line 933
    .line 934
    .line 935
    move-result v0

    .line 936
    if-nez v0, :cond_17

    .line 937
    .line 938
    iput-boolean v6, v1, Lcom/tom_roush/fontbox/cff/Type1CharString;->h:Z

    .line 939
    .line 940
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    .line 941
    .line 942
    .line 943
    move-result v0

    .line 944
    const/4 v2, 0x7

    .line 945
    if-ge v0, v2, :cond_16

    .line 946
    .line 947
    new-instance v0, Ljava/lang/StringBuilder;

    .line 948
    .line 949
    const-string v2, "flex without moveTo in font "

    .line 950
    .line 951
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 952
    .line 953
    .line 954
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 955
    .line 956
    .line 957
    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 958
    .line 959
    .line 960
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 961
    .line 962
    .line 963
    const-string v2, ", command "

    .line 964
    .line 965
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 966
    .line 967
    .line 968
    iget v1, v1, Lcom/tom_roush/fontbox/cff/Type1CharString;->k:I

    .line 969
    .line 970
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 971
    .line 972
    .line 973
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 974
    .line 975
    .line 976
    move-result-object v0

    .line 977
    invoke-static {v14, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 978
    .line 979
    .line 980
    goto/16 :goto_5

    .line 981
    .line 982
    :cond_16
    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 983
    .line 984
    .line 985
    move-result-object v0

    .line 986
    check-cast v0, Landroid/graphics/PointF;

    .line 987
    .line 988
    iget v2, v3, Landroid/graphics/PointF;->x:F

    .line 989
    .line 990
    iget v4, v0, Landroid/graphics/PointF;->x:F

    .line 991
    .line 992
    add-float/2addr v2, v4

    .line 993
    iget v4, v3, Landroid/graphics/PointF;->y:F

    .line 994
    .line 995
    iget v5, v0, Landroid/graphics/PointF;->y:F

    .line 996
    .line 997
    add-float/2addr v4, v5

    .line 998
    invoke-virtual {v0, v2, v4}, Landroid/graphics/PointF;->set(FF)V

    .line 999
    .line 1000
    .line 1001
    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1002
    .line 1003
    .line 1004
    move-result-object v2

    .line 1005
    check-cast v2, Landroid/graphics/PointF;

    .line 1006
    .line 1007
    iget v4, v0, Landroid/graphics/PointF;->x:F

    .line 1008
    .line 1009
    iget v5, v2, Landroid/graphics/PointF;->x:F

    .line 1010
    .line 1011
    add-float/2addr v4, v5

    .line 1012
    iget v0, v0, Landroid/graphics/PointF;->y:F

    .line 1013
    .line 1014
    iget v5, v2, Landroid/graphics/PointF;->y:F

    .line 1015
    .line 1016
    add-float/2addr v0, v5

    .line 1017
    invoke-virtual {v2, v4, v0}, Landroid/graphics/PointF;->set(FF)V

    .line 1018
    .line 1019
    .line 1020
    iget v0, v2, Landroid/graphics/PointF;->x:F

    .line 1021
    .line 1022
    iget v4, v3, Landroid/graphics/PointF;->x:F

    .line 1023
    .line 1024
    sub-float/2addr v0, v4

    .line 1025
    iget v4, v2, Landroid/graphics/PointF;->y:F

    .line 1026
    .line 1027
    iget v3, v3, Landroid/graphics/PointF;->y:F

    .line 1028
    .line 1029
    sub-float/2addr v4, v3

    .line 1030
    invoke-virtual {v2, v0, v4}, Landroid/graphics/PointF;->set(FF)V

    .line 1031
    .line 1032
    .line 1033
    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1034
    .line 1035
    .line 1036
    move-result-object v0

    .line 1037
    check-cast v0, Landroid/graphics/PointF;

    .line 1038
    .line 1039
    invoke-virtual {v7, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1040
    .line 1041
    .line 1042
    move-result-object v2

    .line 1043
    check-cast v2, Landroid/graphics/PointF;

    .line 1044
    .line 1045
    invoke-virtual {v7, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1046
    .line 1047
    .line 1048
    move-result-object v3

    .line 1049
    check-cast v3, Landroid/graphics/PointF;

    .line 1050
    .line 1051
    iget v4, v0, Landroid/graphics/PointF;->x:F

    .line 1052
    .line 1053
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 1054
    .line 1055
    .line 1056
    move-result-object v4

    .line 1057
    iget v0, v0, Landroid/graphics/PointF;->y:F

    .line 1058
    .line 1059
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 1060
    .line 1061
    .line 1062
    move-result-object v0

    .line 1063
    iget v5, v2, Landroid/graphics/PointF;->x:F

    .line 1064
    .line 1065
    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 1066
    .line 1067
    .line 1068
    move-result-object v5

    .line 1069
    iget v2, v2, Landroid/graphics/PointF;->y:F

    .line 1070
    .line 1071
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 1072
    .line 1073
    .line 1074
    move-result-object v2

    .line 1075
    iget v6, v3, Landroid/graphics/PointF;->x:F

    .line 1076
    .line 1077
    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 1078
    .line 1079
    .line 1080
    move-result-object v6

    .line 1081
    iget v3, v3, Landroid/graphics/PointF;->y:F

    .line 1082
    .line 1083
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 1084
    .line 1085
    .line 1086
    move-result-object v3

    .line 1087
    move-object/from16 v16, v2

    .line 1088
    .line 1089
    move-object v2, v0

    .line 1090
    move-object v0, v1

    .line 1091
    move-object v1, v4

    .line 1092
    move-object/from16 v4, v16

    .line 1093
    .line 1094
    move-object/from16 v16, v6

    .line 1095
    .line 1096
    move-object v6, v3

    .line 1097
    move-object v3, v5

    .line 1098
    move-object/from16 v5, v16

    .line 1099
    .line 1100
    invoke-virtual/range {v0 .. v6}, Lcom/tom_roush/fontbox/cff/Type1CharString;->f(Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;)V

    .line 1101
    .line 1102
    .line 1103
    const/4 v3, 0x4

    .line 1104
    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1105
    .line 1106
    .line 1107
    move-result-object v1

    .line 1108
    check-cast v1, Landroid/graphics/PointF;

    .line 1109
    .line 1110
    const/4 v2, 0x5

    .line 1111
    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1112
    .line 1113
    .line 1114
    move-result-object v2

    .line 1115
    check-cast v2, Landroid/graphics/PointF;

    .line 1116
    .line 1117
    const/4 v3, 0x6

    .line 1118
    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1119
    .line 1120
    .line 1121
    move-result-object v3

    .line 1122
    check-cast v3, Landroid/graphics/PointF;

    .line 1123
    .line 1124
    iget v4, v1, Landroid/graphics/PointF;->x:F

    .line 1125
    .line 1126
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 1127
    .line 1128
    .line 1129
    move-result-object v4

    .line 1130
    iget v1, v1, Landroid/graphics/PointF;->y:F

    .line 1131
    .line 1132
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 1133
    .line 1134
    .line 1135
    move-result-object v1

    .line 1136
    iget v5, v2, Landroid/graphics/PointF;->x:F

    .line 1137
    .line 1138
    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 1139
    .line 1140
    .line 1141
    move-result-object v5

    .line 1142
    iget v2, v2, Landroid/graphics/PointF;->y:F

    .line 1143
    .line 1144
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 1145
    .line 1146
    .line 1147
    move-result-object v2

    .line 1148
    iget v6, v3, Landroid/graphics/PointF;->x:F

    .line 1149
    .line 1150
    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 1151
    .line 1152
    .line 1153
    move-result-object v6

    .line 1154
    iget v3, v3, Landroid/graphics/PointF;->y:F

    .line 1155
    .line 1156
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 1157
    .line 1158
    .line 1159
    move-result-object v3

    .line 1160
    move-object/from16 v16, v2

    .line 1161
    .line 1162
    move-object v2, v1

    .line 1163
    move-object v1, v4

    .line 1164
    move-object/from16 v4, v16

    .line 1165
    .line 1166
    move-object/from16 v16, v6

    .line 1167
    .line 1168
    move-object v6, v3

    .line 1169
    move-object v3, v5

    .line 1170
    move-object/from16 v5, v16

    .line 1171
    .line 1172
    invoke-virtual/range {v0 .. v6}, Lcom/tom_roush/fontbox/cff/Type1CharString;->f(Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;)V

    .line 1173
    .line 1174
    .line 1175
    invoke-virtual {v7}, Ljava/util/ArrayList;->clear()V

    .line 1176
    .line 1177
    .line 1178
    goto/16 :goto_5

    .line 1179
    .line 1180
    :cond_17
    if-ne v0, v10, :cond_18

    .line 1181
    .line 1182
    iput-boolean v10, v1, Lcom/tom_roush/fontbox/cff/Type1CharString;->h:Z

    .line 1183
    .line 1184
    goto/16 :goto_5

    .line 1185
    .line 1186
    :cond_18
    new-instance v1, Ljava/lang/StringBuilder;

    .line 1187
    .line 1188
    const-string v2, "Invalid callothersubr parameter: "

    .line 1189
    .line 1190
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1191
    .line 1192
    .line 1193
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1194
    .line 1195
    .line 1196
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1197
    .line 1198
    .line 1199
    move-result-object v0

    .line 1200
    invoke-static {v14, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1201
    .line 1202
    .line 1203
    goto/16 :goto_5

    .line 1204
    .line 1205
    :cond_19
    const-string v1, "div"

    .line 1206
    .line 1207
    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1208
    .line 1209
    .line 1210
    move-result v1

    .line 1211
    if-eqz v1, :cond_1a

    .line 1212
    .line 1213
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 1214
    .line 1215
    .line 1216
    move-result v1

    .line 1217
    if-lt v1, v13, :cond_20

    .line 1218
    .line 1219
    invoke-static {v10, v0}, Lqt0;->h(ILjava/util/ArrayList;)Ljava/lang/Object;

    .line 1220
    .line 1221
    .line 1222
    move-result-object v1

    .line 1223
    check-cast v1, Ljava/lang/Number;

    .line 1224
    .line 1225
    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    .line 1226
    .line 1227
    .line 1228
    move-result v1

    .line 1229
    invoke-static {v13, v0}, Lqt0;->h(ILjava/util/ArrayList;)Ljava/lang/Object;

    .line 1230
    .line 1231
    .line 1232
    move-result-object v2

    .line 1233
    check-cast v2, Ljava/lang/Number;

    .line 1234
    .line 1235
    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    .line 1236
    .line 1237
    .line 1238
    move-result v2

    .line 1239
    div-float/2addr v2, v1

    .line 1240
    new-instance v1, Ljava/util/ArrayList;

    .line 1241
    .line 1242
    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1243
    .line 1244
    .line 1245
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 1246
    .line 1247
    .line 1248
    move-result v0

    .line 1249
    sub-int/2addr v0, v10

    .line 1250
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 1251
    .line 1252
    .line 1253
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 1254
    .line 1255
    .line 1256
    move-result v0

    .line 1257
    sub-int/2addr v0, v10

    .line 1258
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 1259
    .line 1260
    .line 1261
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 1262
    .line 1263
    .line 1264
    move-result-object v0

    .line 1265
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1266
    .line 1267
    .line 1268
    return-object v1

    .line 1269
    :cond_1a
    const-string v0, "hstem"

    .line 1270
    .line 1271
    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1272
    .line 1273
    .line 1274
    move-result v0

    .line 1275
    if-nez v0, :cond_20

    .line 1276
    .line 1277
    const-string v0, "vstem"

    .line 1278
    .line 1279
    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1280
    .line 1281
    .line 1282
    move-result v0

    .line 1283
    if-nez v0, :cond_20

    .line 1284
    .line 1285
    const-string v0, "hstem3"

    .line 1286
    .line 1287
    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1288
    .line 1289
    .line 1290
    move-result v0

    .line 1291
    if-nez v0, :cond_20

    .line 1292
    .line 1293
    const-string v0, "vstem3"

    .line 1294
    .line 1295
    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1296
    .line 1297
    .line 1298
    move-result v0

    .line 1299
    if-nez v0, :cond_20

    .line 1300
    .line 1301
    const-string v0, "dotsection"

    .line 1302
    .line 1303
    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1304
    .line 1305
    .line 1306
    move-result v0

    .line 1307
    if-eqz v0, :cond_1b

    .line 1308
    .line 1309
    goto :goto_5

    .line 1310
    :cond_1b
    const-string v0, "endchar"

    .line 1311
    .line 1312
    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1313
    .line 1314
    .line 1315
    move-result v0

    .line 1316
    if-eqz v0, :cond_1c

    .line 1317
    .line 1318
    goto :goto_5

    .line 1319
    :cond_1c
    const-string v0, "return"

    .line 1320
    .line 1321
    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1322
    .line 1323
    .line 1324
    move-result v0

    .line 1325
    const-string v1, " in glyph "

    .line 1326
    .line 1327
    if-nez v0, :cond_1f

    .line 1328
    .line 1329
    const-string v0, "callsubr"

    .line 1330
    .line 1331
    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1332
    .line 1333
    .line 1334
    move-result v0

    .line 1335
    if-eqz v0, :cond_1d

    .line 1336
    .line 1337
    goto :goto_4

    .line 1338
    :cond_1d
    if-nez v9, :cond_1e

    .line 1339
    .line 1340
    new-instance v0, Ljava/lang/StringBuilder;

    .line 1341
    .line 1342
    const-string v3, "Unknown charstring command: "

    .line 1343
    .line 1344
    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1345
    .line 1346
    .line 1347
    iget-object v2, v2, Lcom/tom_roush/fontbox/cff/CharStringCommand;->a:Lcom/tom_roush/fontbox/cff/CharStringCommand$Key;

    .line 1348
    .line 1349
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1350
    .line 1351
    .line 1352
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1353
    .line 1354
    .line 1355
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1356
    .line 1357
    .line 1358
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1359
    .line 1360
    .line 1361
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1362
    .line 1363
    .line 1364
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1365
    .line 1366
    .line 1367
    move-result-object v0

    .line 1368
    invoke-static {v14, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1369
    .line 1370
    .line 1371
    goto :goto_5

    .line 1372
    :cond_1e
    const-string v0, "Unhandled command: "

    .line 1373
    .line 1374
    invoke-virtual {v0, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 1375
    .line 1376
    .line 1377
    move-result-object v0

    .line 1378
    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    .line 1379
    .line 1380
    .line 1381
    return-object p0

    .line 1382
    :cond_1f
    :goto_4
    new-instance v0, Ljava/lang/StringBuilder;

    .line 1383
    .line 1384
    const-string v2, "Unexpected charstring command: "

    .line 1385
    .line 1386
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1387
    .line 1388
    .line 1389
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1390
    .line 1391
    .line 1392
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1393
    .line 1394
    .line 1395
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1396
    .line 1397
    .line 1398
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1399
    .line 1400
    .line 1401
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1402
    .line 1403
    .line 1404
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1405
    .line 1406
    .line 1407
    move-result-object v0

    .line 1408
    invoke-static {v14, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1409
    .line 1410
    .line 1411
    :cond_20
    :goto_5
    return-object p0
.end method
