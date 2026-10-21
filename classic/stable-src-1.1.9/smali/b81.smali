.class public final Lb81;
.super Lqd1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lgk1;


# instance fields
.field public final c:Landroid/content/Context;

.field public final j:Ljava/lang/String;

.field public final k:Z

.field public final l:Ljava/lang/String;

.field public final m:Ljava/lang/String;

.field public n:Lr31;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1

    .line 1
    const-string v0, "com.google.mlkit.vision.text.aidls.ITextRecognizer"

    .line 2
    .line 3
    invoke-direct {p0, v0}, Lqd1;-><init>(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iput-object p1, p0, Lb81;->c:Landroid/content/Context;

    .line 7
    .line 8
    iput-object p2, p0, Lb81;->j:Ljava/lang/String;

    .line 9
    .line 10
    iput-object p3, p0, Lb81;->l:Ljava/lang/String;

    .line 11
    .line 12
    iput-object p4, p0, Lb81;->m:Ljava/lang/String;

    .line 13
    .line 14
    iput-boolean p5, p0, Lb81;->k:Z

    .line 15
    .line 16
    return-void
.end method


# virtual methods
.method public final h(ILandroid/os/Parcel;Landroid/os/Parcel;)Z
    .locals 39

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    move-object/from16 v3, p3

    .line 8
    .line 9
    const/4 v4, 0x0

    .line 10
    const/4 v5, 0x1

    .line 11
    if-eq v1, v5, :cond_32

    .line 12
    .line 13
    const/4 v7, 0x2

    .line 14
    if-eq v1, v7, :cond_2b

    .line 15
    .line 16
    const/4 v8, 0x4

    .line 17
    const/4 v9, 0x3

    .line 18
    if-eq v1, v9, :cond_2

    .line 19
    .line 20
    if-eq v1, v8, :cond_0

    .line 21
    .line 22
    return v4

    .line 23
    :cond_0
    invoke-virtual {v2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    invoke-static {v0}, Lzh0;->O(Landroid/os/IBinder;)Lq30;

    .line 28
    .line 29
    .line 30
    sget-object v0, Lfk1;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 31
    .line 32
    sget v1, Lje1;->a:I

    .line 33
    .line 34
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 35
    .line 36
    .line 37
    move-result v1

    .line 38
    if-nez v1, :cond_1

    .line 39
    .line 40
    const/4 v6, 0x0

    .line 41
    goto :goto_0

    .line 42
    :cond_1
    invoke-interface {v0, v2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    move-object v6, v0

    .line 47
    check-cast v6, Landroid/os/Parcelable;

    .line 48
    .line 49
    :goto_0
    check-cast v6, Lfk1;

    .line 50
    .line 51
    invoke-static {v2}, Lje1;->a(Landroid/os/Parcel;)V

    .line 52
    .line 53
    .line 54
    new-instance v0, Landroid/os/RemoteException;

    .line 55
    .line 56
    const-string v1, "#recognizeBitmap should not be triggered from text thick client."

    .line 57
    .line 58
    invoke-direct {v0, v1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    throw v0

    .line 62
    :cond_2
    invoke-virtual {v2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 63
    .line 64
    .line 65
    move-result-object v1

    .line 66
    invoke-static {v1}, Lzh0;->O(Landroid/os/IBinder;)Lq30;

    .line 67
    .line 68
    .line 69
    move-result-object v1

    .line 70
    sget-object v10, Lfk1;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 71
    .line 72
    sget v11, Lje1;->a:I

    .line 73
    .line 74
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 75
    .line 76
    .line 77
    move-result v11

    .line 78
    if-nez v11, :cond_3

    .line 79
    .line 80
    const/4 v10, 0x0

    .line 81
    goto :goto_1

    .line 82
    :cond_3
    invoke-interface {v10, v2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    move-result-object v10

    .line 86
    check-cast v10, Landroid/os/Parcelable;

    .line 87
    .line 88
    :goto_1
    check-cast v10, Lfk1;

    .line 89
    .line 90
    invoke-static {v2}, Lje1;->a(Landroid/os/Parcel;)V

    .line 91
    .line 92
    .line 93
    iget-object v0, v0, Lb81;->n:Lr31;

    .line 94
    .line 95
    if-eqz v0, :cond_2a

    .line 96
    .line 97
    const-string v2, "PipelineManager"

    .line 98
    .line 99
    const-string v11, "Unsupported image format: "

    .line 100
    .line 101
    const-string v12, "Input bitmap is not ARGB_8888 config. Converting it to ARGB_8888 from "

    .line 102
    .line 103
    invoke-virtual {v0}, Lr31;->c()Lpd1;

    .line 104
    .line 105
    .line 106
    move-result-object v13

    .line 107
    iget-object v14, v13, Lpd1;->b:Lri1;

    .line 108
    .line 109
    invoke-virtual {v14}, Lri1;->c()Z

    .line 110
    .line 111
    .line 112
    move-result v14

    .line 113
    if-eqz v14, :cond_4

    .line 114
    .line 115
    invoke-static {v13}, Lc81;->a(Lpd1;)Lc81;

    .line 116
    .line 117
    .line 118
    move-result-object v0

    .line 119
    goto/16 :goto_1f

    .line 120
    .line 121
    :cond_4
    :try_start_0
    iget v13, v10, Lfk1;->c:I
    :try_end_0
    .catch Lpf0; {:try_start_0 .. :try_end_0} :catch_0

    .line 122
    .line 123
    iget v14, v10, Lfk1;->l:I

    .line 124
    .line 125
    const/4 v15, -0x1

    .line 126
    const-wide/16 v16, 0x3e8

    .line 127
    .line 128
    if-ne v13, v15, :cond_9

    .line 129
    .line 130
    :try_start_1
    const-string v11, "Start process bitmap"

    .line 131
    .line 132
    invoke-static {v2, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 133
    .line 134
    .line 135
    invoke-static {v1}, Lzh0;->P(Lq30;)Ljava/lang/Object;

    .line 136
    .line 137
    .line 138
    move-result-object v1

    .line 139
    check-cast v1, Landroid/graphics/Bitmap;

    .line 140
    .line 141
    invoke-static {v1}, Lxa2;->f(Ljava/lang/Object;)V

    .line 142
    .line 143
    .line 144
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    .line 145
    .line 146
    .line 147
    move-result-object v11

    .line 148
    sget-object v13, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 149
    .line 150
    if-eq v11, v13, :cond_5

    .line 151
    .line 152
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    .line 153
    .line 154
    .line 155
    move-result-object v11

    .line 156
    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 157
    .line 158
    .line 159
    move-result-object v11

    .line 160
    invoke-virtual {v12, v11}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 161
    .line 162
    .line 163
    move-result-object v11

    .line 164
    invoke-static {v2, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    .line 166
    .line 167
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isMutable()Z

    .line 168
    .line 169
    .line 170
    move-result v11

    .line 171
    invoke-virtual {v1, v13, v11}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    .line 172
    .line 173
    .line 174
    move-result-object v1

    .line 175
    goto :goto_2

    .line 176
    :catch_0
    move-exception v0

    .line 177
    move/from16 v19, v7

    .line 178
    .line 179
    goto/16 :goto_1e

    .line 180
    .line 181
    :cond_5
    :goto_2
    iget-object v11, v0, Lr31;->e:Ljava/lang/Object;

    .line 182
    .line 183
    check-cast v11, Llh1;

    .line 184
    .line 185
    invoke-static {v11}, Lxa2;->f(Ljava/lang/Object;)V

    .line 186
    .line 187
    .line 188
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 189
    .line 190
    .line 191
    move-result-wide v12

    .line 192
    mul-long v12, v12, v16

    .line 193
    .line 194
    if-eq v14, v5, :cond_8

    .line 195
    .line 196
    if-eq v14, v7, :cond_7

    .line 197
    .line 198
    if-eq v14, v9, :cond_6

    .line 199
    .line 200
    move v15, v5

    .line 201
    goto :goto_3

    .line 202
    :cond_6
    move v15, v7

    .line 203
    goto :goto_3

    .line 204
    :cond_7
    move v15, v9

    .line 205
    goto :goto_3

    .line 206
    :cond_8
    move v15, v8

    .line 207
    :goto_3
    invoke-virtual {v11, v12, v13, v1, v15}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->b(JLandroid/graphics/Bitmap;I)Lri1;

    .line 208
    .line 209
    .line 210
    move-result-object v1

    .line 211
    :goto_4
    move/from16 v19, v7

    .line 212
    .line 213
    goto/16 :goto_a

    .line 214
    .line 215
    :cond_9
    const/16 v12, 0x23

    .line 216
    .line 217
    if-ne v13, v12, :cond_d

    .line 218
    .line 219
    const-string v11, "Start process YUV"

    .line 220
    .line 221
    invoke-static {v2, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    .line 223
    .line 224
    invoke-static {v1}, Lzh0;->P(Lq30;)Ljava/lang/Object;

    .line 225
    .line 226
    .line 227
    move-result-object v1

    .line 228
    invoke-static {v1}, Lxa2;->f(Ljava/lang/Object;)V

    .line 229
    .line 230
    .line 231
    check-cast v1, Landroid/media/Image;

    .line 232
    .line 233
    invoke-virtual {v1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    .line 234
    .line 235
    .line 236
    move-result-object v1

    .line 237
    iget-object v11, v0, Lr31;->e:Ljava/lang/Object;

    .line 238
    .line 239
    move-object/from16 v18, v11

    .line 240
    .line 241
    check-cast v18, Llh1;

    .line 242
    .line 243
    invoke-static/range {v18 .. v18}, Lxa2;->f(Ljava/lang/Object;)V

    .line 244
    .line 245
    .line 246
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 247
    .line 248
    .line 249
    move-result-wide v11

    .line 250
    mul-long v19, v11, v16

    .line 251
    .line 252
    aget-object v11, v1, v4

    .line 253
    .line 254
    invoke-static {v11}, Lxa2;->f(Ljava/lang/Object;)V

    .line 255
    .line 256
    .line 257
    invoke-virtual {v11}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    .line 258
    .line 259
    .line 260
    move-result-object v21

    .line 261
    aget-object v11, v1, v5

    .line 262
    .line 263
    invoke-static {v11}, Lxa2;->f(Ljava/lang/Object;)V

    .line 264
    .line 265
    .line 266
    invoke-virtual {v11}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    .line 267
    .line 268
    .line 269
    move-result-object v22

    .line 270
    aget-object v11, v1, v7

    .line 271
    .line 272
    invoke-static {v11}, Lxa2;->f(Ljava/lang/Object;)V

    .line 273
    .line 274
    .line 275
    invoke-virtual {v11}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    .line 276
    .line 277
    .line 278
    move-result-object v23

    .line 279
    iget v11, v10, Lfk1;->j:I

    .line 280
    .line 281
    iget v12, v10, Lfk1;->k:I

    .line 282
    .line 283
    aget-object v13, v1, v4

    .line 284
    .line 285
    invoke-static {v13}, Lxa2;->f(Ljava/lang/Object;)V

    .line 286
    .line 287
    .line 288
    invoke-virtual {v13}, Landroid/media/Image$Plane;->getRowStride()I

    .line 289
    .line 290
    .line 291
    move-result v26

    .line 292
    aget-object v13, v1, v5

    .line 293
    .line 294
    invoke-static {v13}, Lxa2;->f(Ljava/lang/Object;)V

    .line 295
    .line 296
    .line 297
    invoke-virtual {v13}, Landroid/media/Image$Plane;->getRowStride()I

    .line 298
    .line 299
    .line 300
    move-result v27

    .line 301
    aget-object v1, v1, v5

    .line 302
    .line 303
    invoke-static {v1}, Lxa2;->f(Ljava/lang/Object;)V

    .line 304
    .line 305
    .line 306
    invoke-virtual {v1}, Landroid/media/Image$Plane;->getPixelStride()I

    .line 307
    .line 308
    .line 309
    move-result v28

    .line 310
    if-eq v14, v5, :cond_c

    .line 311
    .line 312
    if-eq v14, v7, :cond_b

    .line 313
    .line 314
    if-eq v14, v9, :cond_a

    .line 315
    .line 316
    move/from16 v29, v5

    .line 317
    .line 318
    :goto_5
    move/from16 v24, v11

    .line 319
    .line 320
    move/from16 v25, v12

    .line 321
    .line 322
    goto :goto_6

    .line 323
    :cond_a
    move/from16 v29, v7

    .line 324
    .line 325
    goto :goto_5

    .line 326
    :cond_b
    move/from16 v29, v9

    .line 327
    .line 328
    goto :goto_5

    .line 329
    :cond_c
    move/from16 v29, v8

    .line 330
    .line 331
    goto :goto_5

    .line 332
    :goto_6
    invoke-virtual/range {v18 .. v29}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->c(JLjava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIII)Lri1;

    .line 333
    .line 334
    .line 335
    move-result-object v1

    .line 336
    goto :goto_4

    .line 337
    :cond_d
    const/16 v12, 0x11

    .line 338
    .line 339
    if-ne v13, v12, :cond_f

    .line 340
    .line 341
    const-string v11, "Start process NV21"

    .line 342
    .line 343
    invoke-static {v2, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 344
    .line 345
    .line 346
    invoke-static {v1}, Lzh0;->P(Lq30;)Ljava/lang/Object;

    .line 347
    .line 348
    .line 349
    move-result-object v1

    .line 350
    check-cast v1, Ljava/nio/ByteBuffer;

    .line 351
    .line 352
    invoke-static {v1}, Lxa2;->f(Ljava/lang/Object;)V

    .line 353
    .line 354
    .line 355
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->hasArray()Z

    .line 356
    .line 357
    .line 358
    move-result v11

    .line 359
    if-eqz v11, :cond_e

    .line 360
    .line 361
    goto :goto_7

    .line 362
    :cond_e
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 363
    .line 364
    .line 365
    invoke-virtual {v1}, Ljava/nio/Buffer;->limit()I

    .line 366
    .line 367
    .line 368
    move-result v11

    .line 369
    new-array v11, v11, [B

    .line 370
    .line 371
    invoke-virtual {v1, v11}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 372
    .line 373
    .line 374
    invoke-static {v11}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 375
    .line 376
    .line 377
    move-result-object v1

    .line 378
    :goto_7
    iget-object v11, v0, Lr31;->e:Ljava/lang/Object;

    .line 379
    .line 380
    check-cast v11, Llh1;

    .line 381
    .line 382
    invoke-static {v11}, Lxa2;->f(Ljava/lang/Object;)V

    .line 383
    .line 384
    .line 385
    invoke-static {v1, v10}, Lhf2;->a(Ljava/nio/ByteBuffer;Lfk1;)Lud1;

    .line 386
    .line 387
    .line 388
    move-result-object v1

    .line 389
    invoke-virtual {v11, v1}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->a(Lud1;)Lri1;

    .line 390
    .line 391
    .line 392
    move-result-object v1

    .line 393
    goto/16 :goto_4

    .line 394
    .line 395
    :cond_f
    const v12, 0x32315659

    .line 396
    .line 397
    .line 398
    if-ne v13, v12, :cond_28

    .line 399
    .line 400
    const-string v11, "Start process YV12"

    .line 401
    .line 402
    invoke-static {v2, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 403
    .line 404
    .line 405
    invoke-static {v1}, Lzh0;->P(Lq30;)Ljava/lang/Object;

    .line 406
    .line 407
    .line 408
    move-result-object v1

    .line 409
    invoke-static {v1}, Lxa2;->f(Ljava/lang/Object;)V

    .line 410
    .line 411
    .line 412
    check-cast v1, Ljava/nio/ByteBuffer;

    .line 413
    .line 414
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 415
    .line 416
    .line 417
    invoke-virtual {v1}, Ljava/nio/Buffer;->limit()I

    .line 418
    .line 419
    .line 420
    move-result v11

    .line 421
    div-int/lit8 v12, v11, 0x6

    .line 422
    .line 423
    invoke-static {v11}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    .line 424
    .line 425
    .line 426
    move-result-object v11

    .line 427
    move v13, v4

    .line 428
    :goto_8
    mul-int/lit8 v15, v12, 0x4

    .line 429
    .line 430
    if-ge v13, v15, :cond_10

    .line 431
    .line 432
    invoke-virtual {v1, v13}, Ljava/nio/ByteBuffer;->get(I)B

    .line 433
    .line 434
    .line 435
    move-result v15

    .line 436
    invoke-virtual {v11, v13, v15}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    .line 437
    .line 438
    .line 439
    add-int/lit8 v13, v13, 0x1

    .line 440
    .line 441
    goto :goto_8

    .line 442
    :cond_10
    move v13, v4

    .line 443
    :goto_9
    add-int v6, v12, v12

    .line 444
    .line 445
    if-ge v13, v6, :cond_11

    .line 446
    .line 447
    add-int v6, v15, v13

    .line 448
    .line 449
    rem-int/lit8 v17, v13, 0x2

    .line 450
    .line 451
    mul-int v17, v17, v12

    .line 452
    .line 453
    add-int v17, v17, v15

    .line 454
    .line 455
    div-int/lit8 v18, v13, 0x2
    :try_end_1
    .catch Lpf0; {:try_start_1 .. :try_end_1} :catch_0

    .line 456
    .line 457
    move/from16 v19, v7

    .line 458
    .line 459
    add-int v7, v18, v17

    .line 460
    .line 461
    :try_start_2
    invoke-virtual {v1, v7}, Ljava/nio/ByteBuffer;->get(I)B

    .line 462
    .line 463
    .line 464
    move-result v7

    .line 465
    invoke-virtual {v11, v6, v7}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    .line 466
    .line 467
    .line 468
    add-int/lit8 v13, v13, 0x1

    .line 469
    .line 470
    move/from16 v7, v19

    .line 471
    .line 472
    goto :goto_9

    .line 473
    :cond_11
    move/from16 v19, v7

    .line 474
    .line 475
    iget-object v1, v0, Lr31;->e:Ljava/lang/Object;

    .line 476
    .line 477
    check-cast v1, Llh1;

    .line 478
    .line 479
    invoke-static {v1}, Lxa2;->f(Ljava/lang/Object;)V

    .line 480
    .line 481
    .line 482
    invoke-static {v11, v10}, Lhf2;->a(Ljava/nio/ByteBuffer;Lfk1;)Lud1;

    .line 483
    .line 484
    .line 485
    move-result-object v6

    .line 486
    invoke-virtual {v1, v6}, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->a(Lud1;)Lri1;

    .line 487
    .line 488
    .line 489
    move-result-object v1
    :try_end_2
    .catch Lpf0; {:try_start_2 .. :try_end_2} :catch_1

    .line 490
    :goto_a
    invoke-virtual {v1}, Lri1;->c()Z

    .line 491
    .line 492
    .line 493
    move-result v6

    .line 494
    if-nez v6, :cond_12

    .line 495
    .line 496
    new-instance v0, Landroid/os/RemoteException;

    .line 497
    .line 498
    const-string v1, "VisionKit pipeline returns empty result."

    .line 499
    .line 500
    invoke-direct {v0, v1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .line 501
    .line 502
    .line 503
    new-instance v1, Lpd1;

    .line 504
    .line 505
    new-instance v2, Lsi1;

    .line 506
    .line 507
    invoke-direct {v2, v0}, Lsi1;-><init>(Ljava/lang/Object;)V

    .line 508
    .line 509
    .line 510
    invoke-direct {v1, v9, v2}, Lpd1;-><init>(ILri1;)V

    .line 511
    .line 512
    .line 513
    invoke-static {v1}, Lc81;->a(Lpd1;)Lc81;

    .line 514
    .line 515
    .line 516
    move-result-object v0

    .line 517
    goto/16 :goto_1f

    .line 518
    .line 519
    :cond_12
    const-string v6, "OCR process succeeded via visionkit pipeline."

    .line 520
    .line 521
    invoke-static {v2, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 522
    .line 523
    .line 524
    invoke-virtual {v1}, Lri1;->a()Ljava/lang/Object;

    .line 525
    .line 526
    .line 527
    move-result-object v1

    .line 528
    check-cast v1, Lcf1;

    .line 529
    .line 530
    iget v2, v10, Lfk1;->j:I

    .line 531
    .line 532
    iget v6, v10, Lfk1;->k:I

    .line 533
    .line 534
    if-nez v14, :cond_13

    .line 535
    .line 536
    const/4 v6, 0x0

    .line 537
    goto :goto_c

    .line 538
    :cond_13
    new-instance v7, Landroid/graphics/Matrix;

    .line 539
    .line 540
    invoke-direct {v7}, Landroid/graphics/Matrix;-><init>()V

    .line 541
    .line 542
    .line 543
    neg-int v10, v2

    .line 544
    neg-int v11, v6

    .line 545
    int-to-float v11, v11

    .line 546
    int-to-float v10, v10

    .line 547
    const/high16 v12, 0x40000000    # 2.0f

    .line 548
    .line 549
    div-float/2addr v10, v12

    .line 550
    div-float/2addr v11, v12

    .line 551
    invoke-virtual {v7, v10, v11}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 552
    .line 553
    .line 554
    mul-int/lit8 v10, v14, 0x5a

    .line 555
    .line 556
    int-to-float v10, v10

    .line 557
    invoke-virtual {v7, v10}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 558
    .line 559
    .line 560
    rem-int/lit8 v14, v14, 0x2

    .line 561
    .line 562
    if-eqz v14, :cond_14

    .line 563
    .line 564
    move v10, v6

    .line 565
    goto :goto_b

    .line 566
    :cond_14
    move v10, v2

    .line 567
    :goto_b
    if-nez v14, :cond_15

    .line 568
    .line 569
    move v2, v6

    .line 570
    :cond_15
    int-to-float v6, v10

    .line 571
    div-float/2addr v6, v12

    .line 572
    int-to-float v2, v2

    .line 573
    div-float/2addr v2, v12

    .line 574
    invoke-virtual {v7, v6, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 575
    .line 576
    .line 577
    move-object v6, v7

    .line 578
    :goto_c
    iget-boolean v2, v0, Lr31;->b:Z

    .line 579
    .line 580
    new-instance v7, Lc81;

    .line 581
    .line 582
    new-instance v10, Lpd1;

    .line 583
    .line 584
    sget-object v11, Lpi1;->c:Lpi1;

    .line 585
    .line 586
    invoke-direct {v10, v4, v11}, Lpd1;-><init>(ILri1;)V

    .line 587
    .line 588
    .line 589
    invoke-virtual {v1}, Lcf1;->q()Lv81;

    .line 590
    .line 591
    .line 592
    move-result-object v1

    .line 593
    invoke-virtual {v1}, Lv81;->p()Lpn1;

    .line 594
    .line 595
    .line 596
    move-result-object v1

    .line 597
    new-instance v11, Ljava/util/HashMap;

    .line 598
    .line 599
    invoke-direct {v11}, Ljava/util/HashMap;-><init>()V

    .line 600
    .line 601
    .line 602
    new-instance v12, Ljava/util/HashMap;

    .line 603
    .line 604
    invoke-direct {v12}, Ljava/util/HashMap;-><init>()V

    .line 605
    .line 606
    .line 607
    new-instance v13, Ljava/util/HashMap;

    .line 608
    .line 609
    invoke-direct {v13}, Ljava/util/HashMap;-><init>()V

    .line 610
    .line 611
    .line 612
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 613
    .line 614
    .line 615
    move-result-object v14

    .line 616
    :goto_d
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    .line 617
    .line 618
    .line 619
    move-result v15

    .line 620
    if-eqz v15, :cond_18

    .line 621
    .line 622
    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 623
    .line 624
    .line 625
    move-result-object v15

    .line 626
    check-cast v15, Lu81;

    .line 627
    .line 628
    invoke-virtual {v15}, Lu81;->p()I

    .line 629
    .line 630
    .line 631
    move-result v4

    .line 632
    const/4 v8, 0x6

    .line 633
    if-ne v4, v8, :cond_17

    .line 634
    .line 635
    invoke-virtual {v15}, Lu81;->s()Lk81;

    .line 636
    .line 637
    .line 638
    move-result-object v4

    .line 639
    invoke-static {v4}, Lcf2;->b(Lk81;)Lvk1;

    .line 640
    .line 641
    .line 642
    move-result-object v4

    .line 643
    invoke-static {v4}, Lcf2;->c(Lvk1;)Ljava/util/List;

    .line 644
    .line 645
    .line 646
    move-result-object v8

    .line 647
    new-instance v19, Lqk1;

    .line 648
    .line 649
    invoke-virtual {v15}, Lu81;->o()Ljava/lang/String;

    .line 650
    .line 651
    .line 652
    move-result-object v20

    .line 653
    invoke-static {v8, v6}, Lcf2;->a(Ljava/util/List;Landroid/graphics/Matrix;)Landroid/graphics/Rect;

    .line 654
    .line 655
    .line 656
    move-result-object v21

    .line 657
    invoke-virtual {v15}, Lu81;->q()F

    .line 658
    .line 659
    .line 660
    move-result v23

    .line 661
    invoke-virtual {v4}, Lvk1;->o()F

    .line 662
    .line 663
    .line 664
    move-result v24

    .line 665
    move-object/from16 v22, v8

    .line 666
    .line 667
    invoke-direct/range {v19 .. v24}, Lqk1;-><init>(Ljava/lang/String;Landroid/graphics/Rect;Ljava/util/List;FF)V

    .line 668
    .line 669
    .line 670
    move-object/from16 v4, v19

    .line 671
    .line 672
    invoke-virtual {v15}, Lu81;->r()I

    .line 673
    .line 674
    .line 675
    move-result v8

    .line 676
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 677
    .line 678
    .line 679
    move-result-object v8

    .line 680
    invoke-virtual {v12, v8}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 681
    .line 682
    .line 683
    move-result v15

    .line 684
    if-eqz v15, :cond_16

    .line 685
    .line 686
    invoke-virtual {v12, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 687
    .line 688
    .line 689
    move-result-object v8

    .line 690
    check-cast v8, Lvi1;

    .line 691
    .line 692
    goto :goto_e

    .line 693
    :cond_16
    new-instance v15, Lvi1;

    .line 694
    .line 695
    invoke-direct {v15}, Lvi1;-><init>()V

    .line 696
    .line 697
    .line 698
    invoke-virtual {v12, v8, v15}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 699
    .line 700
    .line 701
    move-object v8, v15

    .line 702
    :goto_e
    invoke-static {v8}, Lxa2;->f(Ljava/lang/Object;)V

    .line 703
    .line 704
    .line 705
    invoke-virtual {v8, v4}, Lvi1;->a(Lc1;)V

    .line 706
    .line 707
    .line 708
    :cond_17
    const/4 v4, 0x0

    .line 709
    const/4 v8, 0x4

    .line 710
    goto :goto_d

    .line 711
    :cond_18
    const/4 v4, 0x0

    .line 712
    :goto_f
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 713
    .line 714
    .line 715
    move-result v8

    .line 716
    if-ge v4, v8, :cond_1c

    .line 717
    .line 718
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 719
    .line 720
    .line 721
    move-result-object v8

    .line 722
    check-cast v8, Lu81;

    .line 723
    .line 724
    invoke-virtual {v8}, Lu81;->p()I

    .line 725
    .line 726
    .line 727
    move-result v14

    .line 728
    if-eq v14, v5, :cond_19

    .line 729
    .line 730
    goto/16 :goto_13

    .line 731
    .line 732
    :cond_19
    invoke-virtual {v8}, Lu81;->s()Lk81;

    .line 733
    .line 734
    .line 735
    move-result-object v14

    .line 736
    invoke-static {v14}, Lcf2;->b(Lk81;)Lvk1;

    .line 737
    .line 738
    .line 739
    move-result-object v14

    .line 740
    invoke-static {v14}, Lcf2;->c(Lvk1;)Ljava/util/List;

    .line 741
    .line 742
    .line 743
    move-result-object v15

    .line 744
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 745
    .line 746
    .line 747
    move-result-object v5

    .line 748
    invoke-virtual {v12, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 749
    .line 750
    .line 751
    move-result v16

    .line 752
    if-eqz v16, :cond_1a

    .line 753
    .line 754
    invoke-virtual {v12, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 755
    .line 756
    .line 757
    move-result-object v5

    .line 758
    check-cast v5, Lvi1;

    .line 759
    .line 760
    invoke-static {v5}, Lxa2;->f(Ljava/lang/Object;)V

    .line 761
    .line 762
    .line 763
    invoke-virtual {v5}, Lvi1;->b()Lcj1;

    .line 764
    .line 765
    .line 766
    move-result-object v5

    .line 767
    :goto_10
    move-object/from16 v26, v5

    .line 768
    .line 769
    goto :goto_11

    .line 770
    :cond_1a
    sget-object v5, Lyi1;->n:Lwi1;

    .line 771
    .line 772
    sget-object v5, Lcj1;->q:Lcj1;

    .line 773
    .line 774
    goto :goto_10

    .line 775
    :goto_11
    new-instance v19, Lmk1;

    .line 776
    .line 777
    invoke-virtual {v8}, Lu81;->o()Ljava/lang/String;

    .line 778
    .line 779
    .line 780
    move-result-object v23

    .line 781
    invoke-static {v15, v6}, Lcf2;->a(Ljava/util/List;Landroid/graphics/Matrix;)Landroid/graphics/Rect;

    .line 782
    .line 783
    .line 784
    move-result-object v22

    .line 785
    invoke-virtual {v8}, Lu81;->t()Lq81;

    .line 786
    .line 787
    .line 788
    move-result-object v5

    .line 789
    invoke-virtual {v5}, Lq81;->p()Lpn1;

    .line 790
    .line 791
    .line 792
    move-result-object v5

    .line 793
    invoke-static {v5}, Lef2;->a(Lpn1;)Ljava/lang/String;

    .line 794
    .line 795
    .line 796
    move-result-object v24

    .line 797
    invoke-virtual {v8}, Lu81;->q()F

    .line 798
    .line 799
    .line 800
    move-result v20

    .line 801
    invoke-virtual {v14}, Lvk1;->o()F

    .line 802
    .line 803
    .line 804
    move-result v21

    .line 805
    invoke-static/range {v26 .. v26}, Lxa2;->f(Ljava/lang/Object;)V

    .line 806
    .line 807
    .line 808
    move-object/from16 v25, v15

    .line 809
    .line 810
    invoke-direct/range {v19 .. v26}, Lmk1;-><init>(FFLandroid/graphics/Rect;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 811
    .line 812
    .line 813
    move-object/from16 v5, v19

    .line 814
    .line 815
    invoke-virtual {v8}, Lu81;->r()I

    .line 816
    .line 817
    .line 818
    move-result v8

    .line 819
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 820
    .line 821
    .line 822
    move-result-object v8

    .line 823
    invoke-virtual {v11, v8}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 824
    .line 825
    .line 826
    move-result v14

    .line 827
    if-eqz v14, :cond_1b

    .line 828
    .line 829
    invoke-virtual {v11, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 830
    .line 831
    .line 832
    move-result-object v8

    .line 833
    check-cast v8, Lvi1;

    .line 834
    .line 835
    goto :goto_12

    .line 836
    :cond_1b
    new-instance v14, Lvi1;

    .line 837
    .line 838
    invoke-direct {v14}, Lvi1;-><init>()V

    .line 839
    .line 840
    .line 841
    invoke-virtual {v11, v8, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 842
    .line 843
    .line 844
    move-object v8, v14

    .line 845
    :goto_12
    invoke-static {v8}, Lxa2;->f(Ljava/lang/Object;)V

    .line 846
    .line 847
    .line 848
    invoke-virtual {v8, v5}, Lvi1;->a(Lc1;)V

    .line 849
    .line 850
    .line 851
    :goto_13
    add-int/lit8 v4, v4, 0x1

    .line 852
    .line 853
    const/4 v5, 0x1

    .line 854
    goto/16 :goto_f

    .line 855
    .line 856
    :cond_1c
    const/4 v4, 0x0

    .line 857
    :goto_14
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 858
    .line 859
    .line 860
    move-result v5

    .line 861
    if-ge v4, v5, :cond_20

    .line 862
    .line 863
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 864
    .line 865
    .line 866
    move-result-object v5

    .line 867
    check-cast v5, Lu81;

    .line 868
    .line 869
    invoke-virtual {v5}, Lu81;->p()I

    .line 870
    .line 871
    .line 872
    move-result v8

    .line 873
    if-eq v8, v9, :cond_1d

    .line 874
    .line 875
    goto/16 :goto_18

    .line 876
    .line 877
    :cond_1d
    invoke-virtual {v5}, Lu81;->s()Lk81;

    .line 878
    .line 879
    .line 880
    move-result-object v8

    .line 881
    invoke-static {v8}, Lcf2;->b(Lk81;)Lvk1;

    .line 882
    .line 883
    .line 884
    move-result-object v8

    .line 885
    invoke-static {v8}, Lcf2;->c(Lvk1;)Ljava/util/List;

    .line 886
    .line 887
    .line 888
    move-result-object v12

    .line 889
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 890
    .line 891
    .line 892
    move-result-object v14

    .line 893
    invoke-virtual {v11, v14}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 894
    .line 895
    .line 896
    move-result v15

    .line 897
    if-eqz v15, :cond_1e

    .line 898
    .line 899
    invoke-virtual {v11, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 900
    .line 901
    .line 902
    move-result-object v14

    .line 903
    check-cast v14, Lvi1;

    .line 904
    .line 905
    invoke-static {v14}, Lxa2;->f(Ljava/lang/Object;)V

    .line 906
    .line 907
    .line 908
    invoke-virtual {v14}, Lvi1;->b()Lcj1;

    .line 909
    .line 910
    .line 911
    move-result-object v14

    .line 912
    :goto_15
    move-object/from16 v26, v14

    .line 913
    .line 914
    goto :goto_16

    .line 915
    :cond_1e
    sget-object v14, Lyi1;->n:Lwi1;

    .line 916
    .line 917
    sget-object v14, Lcj1;->q:Lcj1;

    .line 918
    .line 919
    goto :goto_15

    .line 920
    :goto_16
    new-instance v19, Lnk1;

    .line 921
    .line 922
    invoke-virtual {v5}, Lu81;->o()Ljava/lang/String;

    .line 923
    .line 924
    .line 925
    move-result-object v23

    .line 926
    invoke-static {v12, v6}, Lcf2;->a(Ljava/util/List;Landroid/graphics/Matrix;)Landroid/graphics/Rect;

    .line 927
    .line 928
    .line 929
    move-result-object v22

    .line 930
    invoke-virtual {v5}, Lu81;->t()Lq81;

    .line 931
    .line 932
    .line 933
    move-result-object v14

    .line 934
    invoke-virtual {v14}, Lq81;->p()Lpn1;

    .line 935
    .line 936
    .line 937
    move-result-object v14

    .line 938
    invoke-static {v14}, Lef2;->a(Lpn1;)Ljava/lang/String;

    .line 939
    .line 940
    .line 941
    move-result-object v24

    .line 942
    invoke-static/range {v26 .. v26}, Lxa2;->f(Ljava/lang/Object;)V

    .line 943
    .line 944
    .line 945
    invoke-virtual {v5}, Lu81;->q()F

    .line 946
    .line 947
    .line 948
    move-result v20

    .line 949
    invoke-virtual {v8}, Lvk1;->o()F

    .line 950
    .line 951
    .line 952
    move-result v21

    .line 953
    move-object/from16 v25, v12

    .line 954
    .line 955
    invoke-direct/range {v19 .. v26}, Lnk1;-><init>(FFLandroid/graphics/Rect;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 956
    .line 957
    .line 958
    move-object/from16 v8, v19

    .line 959
    .line 960
    invoke-virtual {v5}, Lu81;->r()I

    .line 961
    .line 962
    .line 963
    move-result v12

    .line 964
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 965
    .line 966
    .line 967
    move-result-object v12

    .line 968
    invoke-virtual {v13, v12}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 969
    .line 970
    .line 971
    move-result v14

    .line 972
    if-eqz v14, :cond_1f

    .line 973
    .line 974
    invoke-virtual {v13, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 975
    .line 976
    .line 977
    move-result-object v5

    .line 978
    check-cast v5, Lvi1;

    .line 979
    .line 980
    goto :goto_17

    .line 981
    :cond_1f
    new-instance v12, Lvi1;

    .line 982
    .line 983
    invoke-direct {v12}, Lvi1;-><init>()V

    .line 984
    .line 985
    .line 986
    invoke-virtual {v5}, Lu81;->r()I

    .line 987
    .line 988
    .line 989
    move-result v5

    .line 990
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 991
    .line 992
    .line 993
    move-result-object v5

    .line 994
    invoke-virtual {v13, v5, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 995
    .line 996
    .line 997
    move-object v5, v12

    .line 998
    :goto_17
    invoke-static {v5}, Lxa2;->f(Ljava/lang/Object;)V

    .line 999
    .line 1000
    .line 1001
    invoke-virtual {v5, v8}, Lvi1;->a(Lc1;)V

    .line 1002
    .line 1003
    .line 1004
    :goto_18
    add-int/lit8 v4, v4, 0x1

    .line 1005
    .line 1006
    goto/16 :goto_14

    .line 1007
    .line 1008
    :cond_20
    new-instance v4, Lvi1;

    .line 1009
    .line 1010
    invoke-direct {v4}, Lvi1;-><init>()V

    .line 1011
    .line 1012
    .line 1013
    const/4 v5, 0x0

    .line 1014
    :goto_19
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 1015
    .line 1016
    .line 1017
    move-result v8

    .line 1018
    const/16 v9, 0xe

    .line 1019
    .line 1020
    if-ge v5, v8, :cond_24

    .line 1021
    .line 1022
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1023
    .line 1024
    .line 1025
    move-result-object v8

    .line 1026
    check-cast v8, Lu81;

    .line 1027
    .line 1028
    invoke-virtual {v8}, Lu81;->p()I

    .line 1029
    .line 1030
    .line 1031
    move-result v11

    .line 1032
    const/4 v12, 0x4

    .line 1033
    if-eq v11, v12, :cond_21

    .line 1034
    .line 1035
    goto :goto_1b

    .line 1036
    :cond_21
    invoke-virtual {v8}, Lu81;->s()Lk81;

    .line 1037
    .line 1038
    .line 1039
    move-result-object v11

    .line 1040
    invoke-static {v11}, Lcf2;->b(Lk81;)Lvk1;

    .line 1041
    .line 1042
    .line 1043
    move-result-object v11

    .line 1044
    invoke-static {v11}, Lcf2;->c(Lvk1;)Ljava/util/List;

    .line 1045
    .line 1046
    .line 1047
    move-result-object v11

    .line 1048
    sget-object v14, Lyi1;->n:Lwi1;

    .line 1049
    .line 1050
    sget-object v14, Lcj1;->q:Lcj1;

    .line 1051
    .line 1052
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1053
    .line 1054
    .line 1055
    move-result-object v15

    .line 1056
    invoke-virtual {v13, v15}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 1057
    .line 1058
    .line 1059
    move-result v16

    .line 1060
    if-eqz v16, :cond_22

    .line 1061
    .line 1062
    invoke-virtual {v13, v15}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1063
    .line 1064
    .line 1065
    move-result-object v14

    .line 1066
    check-cast v14, Lvi1;

    .line 1067
    .line 1068
    invoke-static {v14}, Lxa2;->f(Ljava/lang/Object;)V

    .line 1069
    .line 1070
    .line 1071
    invoke-virtual {v14}, Lvi1;->b()Lcj1;

    .line 1072
    .line 1073
    .line 1074
    move-result-object v14

    .line 1075
    invoke-virtual {v13, v15}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1076
    .line 1077
    .line 1078
    :cond_22
    new-instance v18, Lkk1;

    .line 1079
    .line 1080
    new-instance v15, Llg0;

    .line 1081
    .line 1082
    invoke-direct {v15, v9}, Llg0;-><init>(I)V

    .line 1083
    .line 1084
    .line 1085
    if-eqz v14, :cond_23

    .line 1086
    .line 1087
    new-instance v9, Laj1;

    .line 1088
    .line 1089
    invoke-direct {v9, v14, v15}, Laj1;-><init>(Ljava/util/List;Lqi1;)V

    .line 1090
    .line 1091
    .line 1092
    goto :goto_1a

    .line 1093
    :cond_23
    new-instance v9, Lbj1;

    .line 1094
    .line 1095
    invoke-direct {v9, v14, v15}, Lbj1;-><init>(Ljava/util/List;Lqi1;)V

    .line 1096
    .line 1097
    .line 1098
    :goto_1a
    invoke-static {v9}, Ljf2;->a(Ljava/util/AbstractList;)Ljava/lang/String;

    .line 1099
    .line 1100
    .line 1101
    move-result-object v19

    .line 1102
    invoke-static {v11, v6}, Lcf2;->a(Ljava/util/List;Landroid/graphics/Matrix;)Landroid/graphics/Rect;

    .line 1103
    .line 1104
    .line 1105
    move-result-object v20

    .line 1106
    invoke-virtual {v8}, Lu81;->t()Lq81;

    .line 1107
    .line 1108
    .line 1109
    move-result-object v8

    .line 1110
    invoke-virtual {v8}, Lq81;->p()Lpn1;

    .line 1111
    .line 1112
    .line 1113
    move-result-object v8

    .line 1114
    invoke-static {v8}, Lef2;->a(Lpn1;)Ljava/lang/String;

    .line 1115
    .line 1116
    .line 1117
    move-result-object v22

    .line 1118
    invoke-static {v14}, Lxa2;->f(Ljava/lang/Object;)V

    .line 1119
    .line 1120
    .line 1121
    move-object/from16 v21, v11

    .line 1122
    .line 1123
    move-object/from16 v23, v14

    .line 1124
    .line 1125
    invoke-direct/range {v18 .. v23}, Lkk1;-><init>(Ljava/lang/String;Landroid/graphics/Rect;Ljava/util/List;Ljava/lang/String;Ljava/util/List;)V

    .line 1126
    .line 1127
    .line 1128
    move-object/from16 v8, v18

    .line 1129
    .line 1130
    invoke-virtual {v4, v8}, Lvi1;->a(Lc1;)V

    .line 1131
    .line 1132
    .line 1133
    :goto_1b
    add-int/lit8 v5, v5, 0x1

    .line 1134
    .line 1135
    goto :goto_19

    .line 1136
    :cond_24
    invoke-virtual {v13}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 1137
    .line 1138
    .line 1139
    move-result-object v1

    .line 1140
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 1141
    .line 1142
    .line 1143
    move-result-object v1

    .line 1144
    :cond_25
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 1145
    .line 1146
    .line 1147
    move-result v5

    .line 1148
    if-eqz v5, :cond_26

    .line 1149
    .line 1150
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1151
    .line 1152
    .line 1153
    move-result-object v5

    .line 1154
    check-cast v5, Lvi1;

    .line 1155
    .line 1156
    invoke-virtual {v5}, Lvi1;->b()Lcj1;

    .line 1157
    .line 1158
    .line 1159
    move-result-object v5

    .line 1160
    iget v6, v5, Lcj1;->p:I

    .line 1161
    .line 1162
    const/4 v8, 0x0

    .line 1163
    :goto_1c
    if-ge v8, v6, :cond_25

    .line 1164
    .line 1165
    invoke-virtual {v5, v8}, Lcj1;->get(I)Ljava/lang/Object;

    .line 1166
    .line 1167
    .line 1168
    move-result-object v11

    .line 1169
    check-cast v11, Lnk1;

    .line 1170
    .line 1171
    new-instance v18, Lkk1;

    .line 1172
    .line 1173
    iget-object v12, v11, Lnk1;->c:Ljava/lang/String;

    .line 1174
    .line 1175
    iget-object v13, v11, Lnk1;->j:Landroid/graphics/Rect;

    .line 1176
    .line 1177
    iget-object v14, v11, Lnk1;->k:Ljava/util/List;

    .line 1178
    .line 1179
    iget-object v15, v11, Lnk1;->l:Ljava/lang/String;

    .line 1180
    .line 1181
    filled-new-array {v11}, [Ljava/lang/Object;

    .line 1182
    .line 1183
    .line 1184
    move-result-object v11

    .line 1185
    new-instance v9, Lcj1;

    .line 1186
    .line 1187
    move-object/from16 p1, v1

    .line 1188
    .line 1189
    const/4 v1, 0x1

    .line 1190
    invoke-direct {v9, v11, v1}, Lcj1;-><init>([Ljava/lang/Object;I)V

    .line 1191
    .line 1192
    .line 1193
    move-object/from16 v23, v9

    .line 1194
    .line 1195
    move-object/from16 v19, v12

    .line 1196
    .line 1197
    move-object/from16 v20, v13

    .line 1198
    .line 1199
    move-object/from16 v21, v14

    .line 1200
    .line 1201
    move-object/from16 v22, v15

    .line 1202
    .line 1203
    invoke-direct/range {v18 .. v23}, Lkk1;-><init>(Ljava/lang/String;Landroid/graphics/Rect;Ljava/util/List;Ljava/lang/String;Ljava/util/List;)V

    .line 1204
    .line 1205
    .line 1206
    move-object/from16 v1, v18

    .line 1207
    .line 1208
    invoke-virtual {v4, v1}, Lvi1;->a(Lc1;)V

    .line 1209
    .line 1210
    .line 1211
    add-int/lit8 v8, v8, 0x1

    .line 1212
    .line 1213
    move-object/from16 v1, p1

    .line 1214
    .line 1215
    const/16 v9, 0xe

    .line 1216
    .line 1217
    goto :goto_1c

    .line 1218
    :cond_26
    invoke-virtual {v4}, Lvi1;->b()Lcj1;

    .line 1219
    .line 1220
    .line 1221
    move-result-object v1

    .line 1222
    new-instance v4, Lok1;

    .line 1223
    .line 1224
    new-instance v5, Ltm2;

    .line 1225
    .line 1226
    const/16 v6, 0xe

    .line 1227
    .line 1228
    invoke-direct {v5, v6}, Ltm2;-><init>(I)V

    .line 1229
    .line 1230
    .line 1231
    if-eqz v1, :cond_27

    .line 1232
    .line 1233
    new-instance v6, Laj1;

    .line 1234
    .line 1235
    invoke-direct {v6, v1, v5}, Laj1;-><init>(Ljava/util/List;Lqi1;)V

    .line 1236
    .line 1237
    .line 1238
    goto :goto_1d

    .line 1239
    :cond_27
    new-instance v6, Lbj1;

    .line 1240
    .line 1241
    invoke-direct {v6, v1, v5}, Lbj1;-><init>(Ljava/util/List;Lqi1;)V

    .line 1242
    .line 1243
    .line 1244
    :goto_1d
    invoke-static {v6}, Ljf2;->a(Ljava/util/AbstractList;)Ljava/lang/String;

    .line 1245
    .line 1246
    .line 1247
    move-result-object v5

    .line 1248
    invoke-direct {v4, v5, v1}, Lok1;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 1249
    .line 1250
    .line 1251
    sget-object v1, Lcj1;->q:Lcj1;

    .line 1252
    .line 1253
    invoke-direct {v7, v10, v4, v1, v2}, Lc81;-><init>(Lpd1;Lok1;Lyi1;Z)V

    .line 1254
    .line 1255
    .line 1256
    const/4 v1, 0x0

    .line 1257
    iput-boolean v1, v0, Lr31;->b:Z

    .line 1258
    .line 1259
    move-object v0, v7

    .line 1260
    goto :goto_1f

    .line 1261
    :catch_1
    move-exception v0

    .line 1262
    goto :goto_1e

    .line 1263
    :cond_28
    move/from16 v19, v7

    .line 1264
    .line 1265
    :try_start_3
    new-instance v0, Lpf0;

    .line 1266
    .line 1267
    iget v1, v10, Lfk1;->c:I

    .line 1268
    .line 1269
    new-instance v2, Ljava/lang/StringBuilder;

    .line 1270
    .line 1271
    invoke-direct {v2, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1272
    .line 1273
    .line 1274
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1275
    .line 1276
    .line 1277
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1278
    .line 1279
    .line 1280
    move-result-object v1

    .line 1281
    invoke-direct {v0, v1, v9}, Lpf0;-><init>(Ljava/lang/String;I)V

    .line 1282
    .line 1283
    .line 1284
    throw v0
    :try_end_3
    .catch Lpf0; {:try_start_3 .. :try_end_3} :catch_1

    .line 1285
    :goto_1e
    new-instance v1, Landroid/os/RemoteException;

    .line 1286
    .line 1287
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 1288
    .line 1289
    .line 1290
    move-result-object v0

    .line 1291
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 1292
    .line 1293
    .line 1294
    move-result-object v0

    .line 1295
    const-string v2, "Failed to process input image."

    .line 1296
    .line 1297
    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 1298
    .line 1299
    .line 1300
    move-result-object v0

    .line 1301
    invoke-direct {v1, v0}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .line 1302
    .line 1303
    .line 1304
    new-instance v0, Lpd1;

    .line 1305
    .line 1306
    new-instance v2, Lsi1;

    .line 1307
    .line 1308
    invoke-direct {v2, v1}, Lsi1;-><init>(Ljava/lang/Object;)V

    .line 1309
    .line 1310
    .line 1311
    move/from16 v1, v19

    .line 1312
    .line 1313
    invoke-direct {v0, v1, v2}, Lpd1;-><init>(ILri1;)V

    .line 1314
    .line 1315
    .line 1316
    invoke-static {v0}, Lc81;->a(Lpd1;)Lc81;

    .line 1317
    .line 1318
    .line 1319
    move-result-object v0

    .line 1320
    :goto_1f
    iget-object v1, v0, Lc81;->a:Lpd1;

    .line 1321
    .line 1322
    iget-object v2, v1, Lpd1;->b:Lri1;

    .line 1323
    .line 1324
    invoke-virtual {v2}, Lri1;->c()Z

    .line 1325
    .line 1326
    .line 1327
    move-result v2

    .line 1328
    if-nez v2, :cond_29

    .line 1329
    .line 1330
    iget-object v0, v0, Lc81;->b:Lok1;

    .line 1331
    .line 1332
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1333
    .line 1334
    .line 1335
    const/4 v1, 0x1

    .line 1336
    invoke-virtual {v3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1337
    .line 1338
    .line 1339
    invoke-virtual {v0, v3, v1}, Lok1;->writeToParcel(Landroid/os/Parcel;I)V

    .line 1340
    .line 1341
    .line 1342
    return v1

    .line 1343
    :cond_29
    iget-object v0, v1, Lpd1;->b:Lri1;

    .line 1344
    .line 1345
    invoke-virtual {v0}, Lri1;->a()Ljava/lang/Object;

    .line 1346
    .line 1347
    .line 1348
    move-result-object v0

    .line 1349
    check-cast v0, Landroid/os/RemoteException;

    .line 1350
    .line 1351
    throw v0

    .line 1352
    :cond_2a
    new-instance v0, Landroid/os/RemoteException;

    .line 1353
    .line 1354
    const-string v1, "Process is started without initiation."

    .line 1355
    .line 1356
    invoke-direct {v0, v1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .line 1357
    .line 1358
    .line 1359
    throw v0

    .line 1360
    :cond_2b
    iget-object v1, v0, Lb81;->n:Lr31;

    .line 1361
    .line 1362
    if-eqz v1, :cond_31

    .line 1363
    .line 1364
    iget-object v2, v1, Lr31;->e:Ljava/lang/Object;

    .line 1365
    .line 1366
    check-cast v2, Llh1;

    .line 1367
    .line 1368
    if-eqz v2, :cond_30

    .line 1369
    .line 1370
    iget-boolean v4, v1, Lr31;->a:Z

    .line 1371
    .line 1372
    const-wide/16 v5, 0x0

    .line 1373
    .line 1374
    if-eqz v4, :cond_2e

    .line 1375
    .line 1376
    iget-wide v7, v2, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->c:J

    .line 1377
    .line 1378
    cmp-long v4, v7, v5

    .line 1379
    .line 1380
    if-eqz v4, :cond_2d

    .line 1381
    .line 1382
    iget-object v2, v2, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->b:La81;

    .line 1383
    .line 1384
    invoke-interface {v2, v7, v8}, La81;->stop(J)Z

    .line 1385
    .line 1386
    .line 1387
    move-result v2

    .line 1388
    if-eqz v2, :cond_2c

    .line 1389
    .line 1390
    goto :goto_20

    .line 1391
    :cond_2c
    const-string v0, "Pipeline did not stop successfully."

    .line 1392
    .line 1393
    invoke-static {v0}, Loy;->i(Ljava/lang/String;)V

    .line 1394
    .line 1395
    .line 1396
    const/16 v17, 0x0

    .line 1397
    .line 1398
    return v17

    .line 1399
    :cond_2d
    const/16 v17, 0x0

    .line 1400
    .line 1401
    const-string v0, "Pipeline has been closed or was not initialized"

    .line 1402
    .line 1403
    invoke-static {v0}, Loy;->i(Ljava/lang/String;)V

    .line 1404
    .line 1405
    .line 1406
    return v17

    .line 1407
    :cond_2e
    :goto_20
    iget-object v2, v1, Lr31;->e:Ljava/lang/Object;

    .line 1408
    .line 1409
    check-cast v2, Llh1;

    .line 1410
    .line 1411
    monitor-enter v2

    .line 1412
    :try_start_4
    iget-wide v7, v2, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->c:J

    .line 1413
    .line 1414
    cmp-long v4, v7, v5

    .line 1415
    .line 1416
    if-eqz v4, :cond_2f

    .line 1417
    .line 1418
    iget-object v4, v2, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->b:La81;

    .line 1419
    .line 1420
    invoke-interface {v4, v7, v8}, La81;->stop(J)Z

    .line 1421
    .line 1422
    .line 1423
    iget-object v4, v2, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->b:La81;

    .line 1424
    .line 1425
    iget-wide v7, v2, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->c:J

    .line 1426
    .line 1427
    iget-wide v9, v2, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->d:J

    .line 1428
    .line 1429
    iget-wide v11, v2, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->e:J

    .line 1430
    .line 1431
    iget-wide v13, v2, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->f:J

    .line 1432
    .line 1433
    iget-wide v5, v2, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->g:J

    .line 1434
    .line 1435
    move-object/from16 v28, v4

    .line 1436
    .line 1437
    move-wide/from16 v37, v5

    .line 1438
    .line 1439
    move-wide/from16 v29, v7

    .line 1440
    .line 1441
    move-wide/from16 v31, v9

    .line 1442
    .line 1443
    move-wide/from16 v33, v11

    .line 1444
    .line 1445
    move-wide/from16 v35, v13

    .line 1446
    .line 1447
    invoke-interface/range {v28 .. v38}, La81;->close(JJJJJ)V

    .line 1448
    .line 1449
    .line 1450
    const-wide/16 v4, 0x0

    .line 1451
    .line 1452
    iput-wide v4, v2, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->c:J

    .line 1453
    .line 1454
    iget-object v4, v2, Lcom/google/android/libraries/vision/visionkit/pipeline/alt/a;->b:La81;

    .line 1455
    .line 1456
    invoke-interface {v4}, La81;->g()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 1457
    .line 1458
    .line 1459
    :cond_2f
    monitor-exit v2

    .line 1460
    const/4 v2, 0x0

    .line 1461
    goto :goto_21

    .line 1462
    :catchall_0
    move-exception v0

    .line 1463
    goto :goto_22

    .line 1464
    :goto_21
    iput-object v2, v1, Lr31;->e:Ljava/lang/Object;

    .line 1465
    .line 1466
    :cond_30
    const/4 v2, 0x0

    .line 1467
    goto :goto_23

    .line 1468
    :goto_22
    :try_start_5
    monitor-exit v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 1469
    throw v0

    .line 1470
    :goto_23
    iput-boolean v2, v1, Lr31;->a:Z

    .line 1471
    .line 1472
    const/4 v2, 0x1

    .line 1473
    iput-boolean v2, v1, Lr31;->b:Z

    .line 1474
    .line 1475
    const/4 v1, 0x0

    .line 1476
    iput-object v1, v0, Lb81;->n:Lr31;

    .line 1477
    .line 1478
    goto :goto_24

    .line 1479
    :cond_31
    const/4 v2, 0x1

    .line 1480
    :goto_24
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1481
    .line 1482
    .line 1483
    return v2

    .line 1484
    :cond_32
    iget-object v1, v0, Lb81;->m:Ljava/lang/String;

    .line 1485
    .line 1486
    iget-object v2, v0, Lb81;->n:Lr31;

    .line 1487
    .line 1488
    if-nez v2, :cond_38

    .line 1489
    .line 1490
    const-string v2, "mlkit_google_ocr_pipeline"

    .line 1491
    .line 1492
    invoke-static {v2}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 1493
    .line 1494
    .line 1495
    if-eqz v1, :cond_33

    .line 1496
    .line 1497
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    .line 1498
    .line 1499
    .line 1500
    move-result v2

    .line 1501
    if-eqz v2, :cond_34

    .line 1502
    .line 1503
    :cond_33
    const-string v1, ""

    .line 1504
    .line 1505
    :cond_34
    iget-object v2, v0, Lb81;->j:Ljava/lang/String;

    .line 1506
    .line 1507
    iget-object v4, v0, Lb81;->l:Ljava/lang/String;

    .line 1508
    .line 1509
    iget-boolean v5, v0, Lb81;->k:Z

    .line 1510
    .line 1511
    if-eqz v2, :cond_37

    .line 1512
    .line 1513
    if-nez v4, :cond_35

    .line 1514
    .line 1515
    const-string v4, "mlkit-google-ocr-models"

    .line 1516
    .line 1517
    :cond_35
    iget-object v6, v0, Lb81;->c:Landroid/content/Context;

    .line 1518
    .line 1519
    new-instance v7, Lxf1;

    .line 1520
    .line 1521
    invoke-direct {v7, v2, v4, v1, v5}, Lxf1;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 1522
    .line 1523
    .line 1524
    new-instance v1, Lr31;

    .line 1525
    .line 1526
    invoke-direct {v1, v6, v7}, Lr31;-><init>(Landroid/content/Context;Lxf1;)V

    .line 1527
    .line 1528
    .line 1529
    iput-object v1, v0, Lb81;->n:Lr31;

    .line 1530
    .line 1531
    invoke-virtual {v1}, Lr31;->c()Lpd1;

    .line 1532
    .line 1533
    .line 1534
    move-result-object v0

    .line 1535
    iget-object v1, v0, Lpd1;->b:Lri1;

    .line 1536
    .line 1537
    invoke-virtual {v1}, Lri1;->c()Z

    .line 1538
    .line 1539
    .line 1540
    move-result v1

    .line 1541
    if-nez v1, :cond_36

    .line 1542
    .line 1543
    goto :goto_25

    .line 1544
    :cond_36
    iget-object v0, v0, Lpd1;->b:Lri1;

    .line 1545
    .line 1546
    invoke-virtual {v0}, Lri1;->a()Ljava/lang/Object;

    .line 1547
    .line 1548
    .line 1549
    move-result-object v0

    .line 1550
    check-cast v0, Landroid/os/RemoteException;

    .line 1551
    .line 1552
    throw v0

    .line 1553
    :cond_37
    const-string v0, "Null configLabel"

    .line 1554
    .line 1555
    invoke-static {v0}, Ls31;->f(Ljava/lang/String;)V

    .line 1556
    .line 1557
    .line 1558
    const/16 v17, 0x0

    .line 1559
    .line 1560
    return v17

    .line 1561
    :cond_38
    :goto_25
    invoke-virtual {v3}, Landroid/os/Parcel;->writeNoException()V

    .line 1562
    .line 1563
    .line 1564
    const/16 v27, 0x1

    .line 1565
    .line 1566
    return v27
.end method
