.class public final Lal2;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, Lal2;->a:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 24

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget v0, v0, Lal2;->a:I

    .line 6
    .line 7
    const-wide/16 v2, 0x0

    .line 8
    .line 9
    const/4 v4, 0x5

    .line 10
    const/4 v5, 0x0

    .line 11
    const/4 v6, 0x0

    .line 12
    const/4 v7, 0x4

    .line 13
    const/4 v8, 0x3

    .line 14
    const/4 v9, 0x1

    .line 15
    const/4 v10, 0x2

    .line 16
    const/4 v11, 0x0

    .line 17
    packed-switch v0, :pswitch_data_0

    .line 18
    .line 19
    .line 20
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    move-wide/from16 v19, v2

    .line 25
    .line 26
    move/from16 v17, v6

    .line 27
    .line 28
    move/from16 v18, v17

    .line 29
    .line 30
    move/from16 v22, v18

    .line 31
    .line 32
    move-object v13, v11

    .line 33
    move-object v14, v13

    .line 34
    move-object v15, v14

    .line 35
    move-object/from16 v16, v15

    .line 36
    .line 37
    move-object/from16 v21, v16

    .line 38
    .line 39
    :goto_0
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 40
    .line 41
    .line 42
    move-result v2

    .line 43
    if-ge v2, v0, :cond_0

    .line 44
    .line 45
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 46
    .line 47
    .line 48
    move-result v2

    .line 49
    int-to-char v3, v2

    .line 50
    packed-switch v3, :pswitch_data_1

    .line 51
    .line 52
    .line 53
    invoke-static {v1, v2}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 54
    .line 55
    .line 56
    goto :goto_0

    .line 57
    :pswitch_0
    invoke-static {v1, v2}, Llb2;->j(Landroid/os/Parcel;I)Z

    .line 58
    .line 59
    .line 60
    move-result v2

    .line 61
    move/from16 v22, v2

    .line 62
    .line 63
    goto :goto_0

    .line 64
    :pswitch_1
    sget-object v3, Landroid/accounts/Account;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 65
    .line 66
    invoke-static {v1, v2, v3}, Llb2;->e(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 67
    .line 68
    .line 69
    move-result-object v2

    .line 70
    check-cast v2, Landroid/accounts/Account;

    .line 71
    .line 72
    move-object/from16 v21, v2

    .line 73
    .line 74
    goto :goto_0

    .line 75
    :pswitch_2
    invoke-static {v1, v2}, Llb2;->n(Landroid/os/Parcel;I)J

    .line 76
    .line 77
    .line 78
    move-result-wide v2

    .line 79
    move-wide/from16 v19, v2

    .line 80
    .line 81
    goto :goto_0

    .line 82
    :pswitch_3
    invoke-static {v1, v2}, Llb2;->j(Landroid/os/Parcel;I)Z

    .line 83
    .line 84
    .line 85
    move-result v2

    .line 86
    move/from16 v18, v2

    .line 87
    .line 88
    goto :goto_0

    .line 89
    :pswitch_4
    invoke-static {v1, v2}, Llb2;->j(Landroid/os/Parcel;I)Z

    .line 90
    .line 91
    .line 92
    move-result v2

    .line 93
    move/from16 v17, v2

    .line 94
    .line 95
    goto :goto_0

    .line 96
    :pswitch_5
    invoke-static {v1, v2}, Llb2;->b(Landroid/os/Parcel;I)[B

    .line 97
    .line 98
    .line 99
    move-result-object v2

    .line 100
    move-object/from16 v16, v2

    .line 101
    .line 102
    goto :goto_0

    .line 103
    :pswitch_6
    invoke-static {v1, v2}, Llb2;->b(Landroid/os/Parcel;I)[B

    .line 104
    .line 105
    .line 106
    move-result-object v2

    .line 107
    move-object v15, v2

    .line 108
    goto :goto_0

    .line 109
    :pswitch_7
    invoke-static {v1, v2}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object v2

    .line 113
    move-object v14, v2

    .line 114
    goto :goto_0

    .line 115
    :pswitch_8
    invoke-static {v1, v2}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 116
    .line 117
    .line 118
    move-result-object v2

    .line 119
    move-object v13, v2

    .line 120
    goto :goto_0

    .line 121
    :cond_0
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 122
    .line 123
    .line 124
    new-instance v12, Llv;

    .line 125
    .line 126
    invoke-direct/range {v12 .. v22}, Llv;-><init>(Ljava/lang/String;Ljava/lang/String;[B[BZZJLandroid/accounts/Account;Z)V

    .line 127
    .line 128
    .line 129
    return-object v12

    .line 130
    :pswitch_9
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 131
    .line 132
    .line 133
    move-result v0

    .line 134
    :goto_1
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 135
    .line 136
    .line 137
    move-result v2

    .line 138
    if-ge v2, v0, :cond_2

    .line 139
    .line 140
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 141
    .line 142
    .line 143
    move-result v2

    .line 144
    int-to-char v3, v2

    .line 145
    if-eq v3, v10, :cond_1

    .line 146
    .line 147
    invoke-static {v1, v2}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 148
    .line 149
    .line 150
    goto :goto_1

    .line 151
    :cond_1
    invoke-static {v1, v2}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object v11

    .line 155
    goto :goto_1

    .line 156
    :cond_2
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 157
    .line 158
    .line 159
    new-instance v0, Lkv;

    .line 160
    .line 161
    invoke-direct {v0, v11}, Lkv;-><init>(Ljava/lang/String;)V

    .line 162
    .line 163
    .line 164
    return-object v0

    .line 165
    :pswitch_a
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 166
    .line 167
    .line 168
    move-result v0

    .line 169
    :try_start_0
    invoke-static {v0}, Lct;->a(I)Lct;

    .line 170
    .line 171
    .line 172
    move-result-object v0
    :try_end_0
    .catch Lbt; {:try_start_0 .. :try_end_0} :catch_0

    .line 173
    return-object v0

    .line 174
    :catch_0
    move-exception v0

    .line 175
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 176
    .line 177
    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    .line 178
    .line 179
    .line 180
    throw v1

    .line 181
    :pswitch_b
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 182
    .line 183
    .line 184
    move-result v0

    .line 185
    move/from16 v16, v5

    .line 186
    .line 187
    move/from16 v17, v16

    .line 188
    .line 189
    move-object v13, v11

    .line 190
    move-object v14, v13

    .line 191
    move-object v15, v14

    .line 192
    :goto_2
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 193
    .line 194
    .line 195
    move-result v2

    .line 196
    if-ge v2, v0, :cond_8

    .line 197
    .line 198
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 199
    .line 200
    .line 201
    move-result v2

    .line 202
    int-to-char v3, v2

    .line 203
    if-eq v3, v9, :cond_7

    .line 204
    .line 205
    if-eq v3, v10, :cond_6

    .line 206
    .line 207
    if-eq v3, v8, :cond_5

    .line 208
    .line 209
    if-eq v3, v7, :cond_4

    .line 210
    .line 211
    if-eq v3, v4, :cond_3

    .line 212
    .line 213
    invoke-static {v1, v2}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 214
    .line 215
    .line 216
    goto :goto_2

    .line 217
    :cond_3
    invoke-static {v1, v2}, Llb2;->k(Landroid/os/Parcel;I)F

    .line 218
    .line 219
    .line 220
    move-result v17

    .line 221
    goto :goto_2

    .line 222
    :cond_4
    invoke-static {v1, v2}, Llb2;->k(Landroid/os/Parcel;I)F

    .line 223
    .line 224
    .line 225
    move-result v16

    .line 226
    goto :goto_2

    .line 227
    :cond_5
    sget-object v3, Landroid/graphics/Point;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 228
    .line 229
    invoke-static {v1, v2, v3}, Llb2;->h(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 230
    .line 231
    .line 232
    move-result-object v15

    .line 233
    goto :goto_2

    .line 234
    :cond_6
    sget-object v3, Landroid/graphics/Rect;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 235
    .line 236
    invoke-static {v1, v2, v3}, Llb2;->e(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 237
    .line 238
    .line 239
    move-result-object v2

    .line 240
    move-object v14, v2

    .line 241
    check-cast v14, Landroid/graphics/Rect;

    .line 242
    .line 243
    goto :goto_2

    .line 244
    :cond_7
    invoke-static {v1, v2}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 245
    .line 246
    .line 247
    move-result-object v13

    .line 248
    goto :goto_2

    .line 249
    :cond_8
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 250
    .line 251
    .line 252
    new-instance v12, Lnz2;

    .line 253
    .line 254
    invoke-direct/range {v12 .. v17}, Lnz2;-><init>(Ljava/lang/String;Landroid/graphics/Rect;Ljava/util/ArrayList;FF)V

    .line 255
    .line 256
    .line 257
    return-object v12

    .line 258
    :pswitch_c
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 259
    .line 260
    .line 261
    move-result v0

    .line 262
    move/from16 v16, v6

    .line 263
    .line 264
    move/from16 v17, v16

    .line 265
    .line 266
    move/from16 v19, v17

    .line 267
    .line 268
    move-object v13, v11

    .line 269
    move-object v14, v13

    .line 270
    move-object v15, v14

    .line 271
    move-object/from16 v18, v15

    .line 272
    .line 273
    :goto_3
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 274
    .line 275
    .line 276
    move-result v2

    .line 277
    if-ge v2, v0, :cond_9

    .line 278
    .line 279
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 280
    .line 281
    .line 282
    move-result v2

    .line 283
    int-to-char v3, v2

    .line 284
    packed-switch v3, :pswitch_data_2

    .line 285
    .line 286
    .line 287
    invoke-static {v1, v2}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 288
    .line 289
    .line 290
    goto :goto_3

    .line 291
    :pswitch_d
    invoke-static {v1, v2}, Llb2;->j(Landroid/os/Parcel;I)Z

    .line 292
    .line 293
    .line 294
    move-result v19

    .line 295
    goto :goto_3

    .line 296
    :pswitch_e
    invoke-static {v1, v2}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 297
    .line 298
    .line 299
    move-result-object v18

    .line 300
    goto :goto_3

    .line 301
    :pswitch_f
    invoke-static {v1, v2}, Llb2;->l(Landroid/os/Parcel;I)I

    .line 302
    .line 303
    .line 304
    move-result v17

    .line 305
    goto :goto_3

    .line 306
    :pswitch_10
    invoke-static {v1, v2}, Llb2;->j(Landroid/os/Parcel;I)Z

    .line 307
    .line 308
    .line 309
    move-result v16

    .line 310
    goto :goto_3

    .line 311
    :pswitch_11
    invoke-static {v1, v2}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 312
    .line 313
    .line 314
    move-result-object v15

    .line 315
    goto :goto_3

    .line 316
    :pswitch_12
    invoke-static {v1, v2}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 317
    .line 318
    .line 319
    move-result-object v14

    .line 320
    goto :goto_3

    .line 321
    :pswitch_13
    invoke-static {v1, v2}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 322
    .line 323
    .line 324
    move-result-object v13

    .line 325
    goto :goto_3

    .line 326
    :cond_9
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 327
    .line 328
    .line 329
    new-instance v12, Llz2;

    .line 330
    .line 331
    invoke-direct/range {v12 .. v19}, Llz2;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;Z)V

    .line 332
    .line 333
    .line 334
    return-object v12

    .line 335
    :pswitch_14
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 336
    .line 337
    .line 338
    move-result v0

    .line 339
    move-object v2, v11

    .line 340
    :goto_4
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 341
    .line 342
    .line 343
    move-result v3

    .line 344
    if-ge v3, v0, :cond_c

    .line 345
    .line 346
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 347
    .line 348
    .line 349
    move-result v3

    .line 350
    int-to-char v4, v3

    .line 351
    if-eq v4, v9, :cond_b

    .line 352
    .line 353
    if-eq v4, v10, :cond_a

    .line 354
    .line 355
    invoke-static {v1, v3}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 356
    .line 357
    .line 358
    goto :goto_4

    .line 359
    :cond_a
    sget-object v2, Lzy2;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 360
    .line 361
    invoke-static {v1, v3, v2}, Llb2;->h(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 362
    .line 363
    .line 364
    move-result-object v2

    .line 365
    goto :goto_4

    .line 366
    :cond_b
    invoke-static {v1, v3}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 367
    .line 368
    .line 369
    move-result-object v11

    .line 370
    goto :goto_4

    .line 371
    :cond_c
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 372
    .line 373
    .line 374
    new-instance v0, Liz2;

    .line 375
    .line 376
    invoke-direct {v0, v2, v11}, Liz2;-><init>(Ljava/util/ArrayList;Ljava/lang/String;)V

    .line 377
    .line 378
    .line 379
    return-object v0

    .line 380
    :pswitch_15
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 381
    .line 382
    .line 383
    move-result v0

    .line 384
    move v13, v5

    .line 385
    move v14, v13

    .line 386
    move-object v15, v11

    .line 387
    move-object/from16 v16, v15

    .line 388
    .line 389
    move-object/from16 v17, v16

    .line 390
    .line 391
    move-object/from16 v18, v17

    .line 392
    .line 393
    move-object/from16 v19, v18

    .line 394
    .line 395
    :goto_5
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 396
    .line 397
    .line 398
    move-result v2

    .line 399
    if-ge v2, v0, :cond_d

    .line 400
    .line 401
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 402
    .line 403
    .line 404
    move-result v2

    .line 405
    int-to-char v3, v2

    .line 406
    packed-switch v3, :pswitch_data_3

    .line 407
    .line 408
    .line 409
    invoke-static {v1, v2}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 410
    .line 411
    .line 412
    goto :goto_5

    .line 413
    :pswitch_16
    invoke-static {v1, v2}, Llb2;->k(Landroid/os/Parcel;I)F

    .line 414
    .line 415
    .line 416
    move-result v14

    .line 417
    goto :goto_5

    .line 418
    :pswitch_17
    invoke-static {v1, v2}, Llb2;->k(Landroid/os/Parcel;I)F

    .line 419
    .line 420
    .line 421
    move-result v13

    .line 422
    goto :goto_5

    .line 423
    :pswitch_18
    sget-object v3, Ldz2;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 424
    .line 425
    invoke-static {v1, v2, v3}, Llb2;->h(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 426
    .line 427
    .line 428
    move-result-object v19

    .line 429
    goto :goto_5

    .line 430
    :pswitch_19
    invoke-static {v1, v2}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 431
    .line 432
    .line 433
    move-result-object v17

    .line 434
    goto :goto_5

    .line 435
    :pswitch_1a
    sget-object v3, Landroid/graphics/Point;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 436
    .line 437
    invoke-static {v1, v2, v3}, Llb2;->h(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 438
    .line 439
    .line 440
    move-result-object v18

    .line 441
    goto :goto_5

    .line 442
    :pswitch_1b
    sget-object v3, Landroid/graphics/Rect;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 443
    .line 444
    invoke-static {v1, v2, v3}, Llb2;->e(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 445
    .line 446
    .line 447
    move-result-object v2

    .line 448
    move-object v15, v2

    .line 449
    check-cast v15, Landroid/graphics/Rect;

    .line 450
    .line 451
    goto :goto_5

    .line 452
    :pswitch_1c
    invoke-static {v1, v2}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 453
    .line 454
    .line 455
    move-result-object v16

    .line 456
    goto :goto_5

    .line 457
    :cond_d
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 458
    .line 459
    .line 460
    new-instance v12, Lfz2;

    .line 461
    .line 462
    invoke-direct/range {v12 .. v19}, Lfz2;-><init>(FFLandroid/graphics/Rect;Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    .line 463
    .line 464
    .line 465
    return-object v12

    .line 466
    :pswitch_1d
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 467
    .line 468
    .line 469
    move-result v0

    .line 470
    move v13, v5

    .line 471
    move v14, v13

    .line 472
    move-object v15, v11

    .line 473
    move-object/from16 v16, v15

    .line 474
    .line 475
    move-object/from16 v17, v16

    .line 476
    .line 477
    move-object/from16 v18, v17

    .line 478
    .line 479
    move-object/from16 v19, v18

    .line 480
    .line 481
    :goto_6
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 482
    .line 483
    .line 484
    move-result v2

    .line 485
    if-ge v2, v0, :cond_e

    .line 486
    .line 487
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 488
    .line 489
    .line 490
    move-result v2

    .line 491
    int-to-char v3, v2

    .line 492
    packed-switch v3, :pswitch_data_4

    .line 493
    .line 494
    .line 495
    invoke-static {v1, v2}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 496
    .line 497
    .line 498
    goto :goto_6

    .line 499
    :pswitch_1e
    sget-object v3, Lnz2;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 500
    .line 501
    invoke-static {v1, v2, v3}, Llb2;->h(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 502
    .line 503
    .line 504
    move-result-object v19

    .line 505
    goto :goto_6

    .line 506
    :pswitch_1f
    invoke-static {v1, v2}, Llb2;->k(Landroid/os/Parcel;I)F

    .line 507
    .line 508
    .line 509
    move-result v14

    .line 510
    goto :goto_6

    .line 511
    :pswitch_20
    invoke-static {v1, v2}, Llb2;->k(Landroid/os/Parcel;I)F

    .line 512
    .line 513
    .line 514
    move-result v13

    .line 515
    goto :goto_6

    .line 516
    :pswitch_21
    invoke-static {v1, v2}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 517
    .line 518
    .line 519
    move-result-object v17

    .line 520
    goto :goto_6

    .line 521
    :pswitch_22
    sget-object v3, Landroid/graphics/Point;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 522
    .line 523
    invoke-static {v1, v2, v3}, Llb2;->h(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 524
    .line 525
    .line 526
    move-result-object v18

    .line 527
    goto :goto_6

    .line 528
    :pswitch_23
    sget-object v3, Landroid/graphics/Rect;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 529
    .line 530
    invoke-static {v1, v2, v3}, Llb2;->e(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 531
    .line 532
    .line 533
    move-result-object v2

    .line 534
    move-object v15, v2

    .line 535
    check-cast v15, Landroid/graphics/Rect;

    .line 536
    .line 537
    goto :goto_6

    .line 538
    :pswitch_24
    invoke-static {v1, v2}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 539
    .line 540
    .line 541
    move-result-object v16

    .line 542
    goto :goto_6

    .line 543
    :cond_e
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 544
    .line 545
    .line 546
    new-instance v12, Ldz2;

    .line 547
    .line 548
    invoke-direct/range {v12 .. v19}, Ldz2;-><init>(FFLandroid/graphics/Rect;Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    .line 549
    .line 550
    .line 551
    return-object v12

    .line 552
    :pswitch_25
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 553
    .line 554
    .line 555
    move-result v0

    .line 556
    move-object v13, v11

    .line 557
    move-object v14, v13

    .line 558
    move-object v15, v14

    .line 559
    move-object/from16 v16, v15

    .line 560
    .line 561
    move-object/from16 v17, v16

    .line 562
    .line 563
    :goto_7
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 564
    .line 565
    .line 566
    move-result v2

    .line 567
    if-ge v2, v0, :cond_14

    .line 568
    .line 569
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 570
    .line 571
    .line 572
    move-result v2

    .line 573
    int-to-char v3, v2

    .line 574
    if-eq v3, v9, :cond_13

    .line 575
    .line 576
    if-eq v3, v10, :cond_12

    .line 577
    .line 578
    if-eq v3, v8, :cond_11

    .line 579
    .line 580
    if-eq v3, v7, :cond_10

    .line 581
    .line 582
    if-eq v3, v4, :cond_f

    .line 583
    .line 584
    invoke-static {v1, v2}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 585
    .line 586
    .line 587
    goto :goto_7

    .line 588
    :cond_f
    sget-object v3, Lfz2;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 589
    .line 590
    invoke-static {v1, v2, v3}, Llb2;->h(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 591
    .line 592
    .line 593
    move-result-object v17

    .line 594
    goto :goto_7

    .line 595
    :cond_10
    invoke-static {v1, v2}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 596
    .line 597
    .line 598
    move-result-object v16

    .line 599
    goto :goto_7

    .line 600
    :cond_11
    sget-object v3, Landroid/graphics/Point;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 601
    .line 602
    invoke-static {v1, v2, v3}, Llb2;->h(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 603
    .line 604
    .line 605
    move-result-object v15

    .line 606
    goto :goto_7

    .line 607
    :cond_12
    sget-object v3, Landroid/graphics/Rect;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 608
    .line 609
    invoke-static {v1, v2, v3}, Llb2;->e(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 610
    .line 611
    .line 612
    move-result-object v2

    .line 613
    move-object v14, v2

    .line 614
    check-cast v14, Landroid/graphics/Rect;

    .line 615
    .line 616
    goto :goto_7

    .line 617
    :cond_13
    invoke-static {v1, v2}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 618
    .line 619
    .line 620
    move-result-object v13

    .line 621
    goto :goto_7

    .line 622
    :cond_14
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 623
    .line 624
    .line 625
    new-instance v12, Lzy2;

    .line 626
    .line 627
    invoke-direct/range {v12 .. v17}, Lzy2;-><init>(Ljava/lang/String;Landroid/graphics/Rect;Ljava/util/ArrayList;Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 628
    .line 629
    .line 630
    return-object v12

    .line 631
    :pswitch_26
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 632
    .line 633
    .line 634
    move-result v0

    .line 635
    :goto_8
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 636
    .line 637
    .line 638
    move-result v2

    .line 639
    if-ge v2, v0, :cond_16

    .line 640
    .line 641
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 642
    .line 643
    .line 644
    move-result v2

    .line 645
    int-to-char v3, v2

    .line 646
    if-eq v3, v9, :cond_15

    .line 647
    .line 648
    invoke-static {v1, v2}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 649
    .line 650
    .line 651
    goto :goto_8

    .line 652
    :cond_15
    invoke-static {v1, v2}, Llb2;->j(Landroid/os/Parcel;I)Z

    .line 653
    .line 654
    .line 655
    goto :goto_8

    .line 656
    :cond_16
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 657
    .line 658
    .line 659
    new-instance v0, Lxx2;

    .line 660
    .line 661
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 662
    .line 663
    .line 664
    return-object v0

    .line 665
    :pswitch_27
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 666
    .line 667
    .line 668
    move-result v0

    .line 669
    :goto_9
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 670
    .line 671
    .line 672
    move-result v2

    .line 673
    if-ge v2, v0, :cond_18

    .line 674
    .line 675
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 676
    .line 677
    .line 678
    move-result v2

    .line 679
    int-to-char v3, v2

    .line 680
    if-eq v3, v9, :cond_17

    .line 681
    .line 682
    invoke-static {v1, v2}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 683
    .line 684
    .line 685
    goto :goto_9

    .line 686
    :cond_17
    sget-object v3, Lsr2;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 687
    .line 688
    invoke-static {v1, v2, v3}, Llb2;->h(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 689
    .line 690
    .line 691
    move-result-object v11

    .line 692
    goto :goto_9

    .line 693
    :cond_18
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 694
    .line 695
    .line 696
    new-instance v0, Lav2;

    .line 697
    .line 698
    invoke-direct {v0, v11}, Lav2;-><init>(Ljava/util/ArrayList;)V

    .line 699
    .line 700
    .line 701
    return-object v0

    .line 702
    :pswitch_28
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 703
    .line 704
    .line 705
    move-result v0

    .line 706
    move/from16 v17, v5

    .line 707
    .line 708
    move/from16 v19, v6

    .line 709
    .line 710
    move-object v13, v11

    .line 711
    move-object v14, v13

    .line 712
    move-object v15, v14

    .line 713
    move-object/from16 v16, v15

    .line 714
    .line 715
    move-object/from16 v18, v16

    .line 716
    .line 717
    :goto_a
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 718
    .line 719
    .line 720
    move-result v2

    .line 721
    if-ge v2, v0, :cond_19

    .line 722
    .line 723
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 724
    .line 725
    .line 726
    move-result v2

    .line 727
    int-to-char v3, v2

    .line 728
    packed-switch v3, :pswitch_data_5

    .line 729
    .line 730
    .line 731
    invoke-static {v1, v2}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 732
    .line 733
    .line 734
    goto :goto_a

    .line 735
    :pswitch_29
    invoke-static {v1, v2}, Llb2;->j(Landroid/os/Parcel;I)Z

    .line 736
    .line 737
    .line 738
    move-result v19

    .line 739
    goto :goto_a

    .line 740
    :pswitch_2a
    invoke-static {v1, v2}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 741
    .line 742
    .line 743
    move-result-object v18

    .line 744
    goto :goto_a

    .line 745
    :pswitch_2b
    invoke-static {v1, v2}, Llb2;->k(Landroid/os/Parcel;I)F

    .line 746
    .line 747
    .line 748
    move-result v17

    .line 749
    goto :goto_a

    .line 750
    :pswitch_2c
    invoke-static {v1, v2}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 751
    .line 752
    .line 753
    move-result-object v16

    .line 754
    goto :goto_a

    .line 755
    :pswitch_2d
    sget-object v3, Lk42;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 756
    .line 757
    invoke-static {v1, v2, v3}, Llb2;->e(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 758
    .line 759
    .line 760
    move-result-object v2

    .line 761
    move-object v15, v2

    .line 762
    check-cast v15, Lk42;

    .line 763
    .line 764
    goto :goto_a

    .line 765
    :pswitch_2e
    sget-object v3, Lk42;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 766
    .line 767
    invoke-static {v1, v2, v3}, Llb2;->e(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 768
    .line 769
    .line 770
    move-result-object v2

    .line 771
    move-object v14, v2

    .line 772
    check-cast v14, Lk42;

    .line 773
    .line 774
    goto :goto_a

    .line 775
    :pswitch_2f
    sget-object v3, Lfn2;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 776
    .line 777
    invoke-static {v1, v2, v3}, Llb2;->g(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    .line 778
    .line 779
    .line 780
    move-result-object v2

    .line 781
    move-object v13, v2

    .line 782
    check-cast v13, [Lfn2;

    .line 783
    .line 784
    goto :goto_a

    .line 785
    :cond_19
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 786
    .line 787
    .line 788
    new-instance v12, Lot2;

    .line 789
    .line 790
    invoke-direct/range {v12 .. v19}, Lot2;-><init>([Lfn2;Lk42;Lk42;Ljava/lang/String;FLjava/lang/String;Z)V

    .line 791
    .line 792
    .line 793
    return-object v12

    .line 794
    :pswitch_30
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 795
    .line 796
    .line 797
    move-result v0

    .line 798
    move-wide v13, v2

    .line 799
    move-object v15, v11

    .line 800
    move-object/from16 v16, v15

    .line 801
    .line 802
    move-object/from16 v17, v16

    .line 803
    .line 804
    :goto_b
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 805
    .line 806
    .line 807
    move-result v2

    .line 808
    if-ge v2, v0, :cond_1e

    .line 809
    .line 810
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 811
    .line 812
    .line 813
    move-result v2

    .line 814
    int-to-char v3, v2

    .line 815
    if-eq v3, v9, :cond_1d

    .line 816
    .line 817
    if-eq v3, v10, :cond_1c

    .line 818
    .line 819
    if-eq v3, v8, :cond_1b

    .line 820
    .line 821
    if-eq v3, v7, :cond_1a

    .line 822
    .line 823
    invoke-static {v1, v2}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 824
    .line 825
    .line 826
    goto :goto_b

    .line 827
    :cond_1a
    invoke-static {v1, v2}, Llb2;->b(Landroid/os/Parcel;I)[B

    .line 828
    .line 829
    .line 830
    move-result-object v2

    .line 831
    move-object/from16 v17, v2

    .line 832
    .line 833
    goto :goto_b

    .line 834
    :cond_1b
    invoke-static {v1, v2}, Llb2;->b(Landroid/os/Parcel;I)[B

    .line 835
    .line 836
    .line 837
    move-result-object v2

    .line 838
    move-object/from16 v16, v2

    .line 839
    .line 840
    goto :goto_b

    .line 841
    :cond_1c
    invoke-static {v1, v2}, Llb2;->b(Landroid/os/Parcel;I)[B

    .line 842
    .line 843
    .line 844
    move-result-object v2

    .line 845
    move-object v15, v2

    .line 846
    goto :goto_b

    .line 847
    :cond_1d
    invoke-static {v1, v2}, Llb2;->n(Landroid/os/Parcel;I)J

    .line 848
    .line 849
    .line 850
    move-result-wide v2

    .line 851
    move-wide v13, v2

    .line 852
    goto :goto_b

    .line 853
    :cond_1e
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 854
    .line 855
    .line 856
    new-instance v12, Lsr2;

    .line 857
    .line 858
    invoke-direct/range {v12 .. v17}, Lsr2;-><init>(J[B[B[B)V

    .line 859
    .line 860
    .line 861
    return-object v12

    .line 862
    :pswitch_31
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 863
    .line 864
    .line 865
    move-result v0

    .line 866
    :goto_c
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 867
    .line 868
    .line 869
    move-result v2

    .line 870
    if-ge v2, v0, :cond_20

    .line 871
    .line 872
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 873
    .line 874
    .line 875
    move-result v2

    .line 876
    int-to-char v3, v2

    .line 877
    if-eq v3, v10, :cond_1f

    .line 878
    .line 879
    invoke-static {v1, v2}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 880
    .line 881
    .line 882
    goto :goto_c

    .line 883
    :cond_1f
    invoke-static {v1, v2}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 884
    .line 885
    .line 886
    move-result-object v11

    .line 887
    goto :goto_c

    .line 888
    :cond_20
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 889
    .line 890
    .line 891
    new-instance v0, Lbq2;

    .line 892
    .line 893
    invoke-direct {v0, v11}, Lbq2;-><init>(Ljava/lang/String;)V

    .line 894
    .line 895
    .line 896
    return-object v0

    .line 897
    :pswitch_32
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 898
    .line 899
    .line 900
    move-result v0

    .line 901
    :try_start_1
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 902
    .line 903
    .line 904
    move-result-object v0

    .line 905
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 906
    .line 907
    .line 908
    move-result v0

    .line 909
    invoke-static {v0}, Lne;->a(I)Lne;

    .line 910
    .line 911
    .line 912
    move-result-object v11
    :try_end_1
    .catch Lme; {:try_start_1 .. :try_end_1} :catch_1

    .line 913
    goto :goto_d

    .line 914
    :catch_1
    move-exception v0

    .line 915
    invoke-static {v0}, Lky0;->f(Ljava/lang/Throwable;)V

    .line 916
    .line 917
    .line 918
    :goto_d
    return-object v11

    .line 919
    :pswitch_33
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 920
    .line 921
    .line 922
    move-result v0

    .line 923
    :goto_e
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 924
    .line 925
    .line 926
    move-result v2

    .line 927
    if-ge v2, v0, :cond_21

    .line 928
    .line 929
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 930
    .line 931
    .line 932
    move-result v2

    .line 933
    invoke-static {v1, v2}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 934
    .line 935
    .line 936
    goto :goto_e

    .line 937
    :cond_21
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 938
    .line 939
    .line 940
    new-instance v0, Lfn2;

    .line 941
    .line 942
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 943
    .line 944
    .line 945
    return-object v0

    .line 946
    :pswitch_34
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 947
    .line 948
    .line 949
    move-result v0

    .line 950
    move-object v2, v11

    .line 951
    move-object v3, v2

    .line 952
    :goto_f
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 953
    .line 954
    .line 955
    move-result v4

    .line 956
    if-ge v4, v0, :cond_25

    .line 957
    .line 958
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 959
    .line 960
    .line 961
    move-result v4

    .line 962
    int-to-char v5, v4

    .line 963
    if-eq v5, v10, :cond_24

    .line 964
    .line 965
    if-eq v5, v8, :cond_23

    .line 966
    .line 967
    if-eq v5, v7, :cond_22

    .line 968
    .line 969
    invoke-static {v1, v4}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 970
    .line 971
    .line 972
    goto :goto_f

    .line 973
    :cond_22
    invoke-static {v1, v4}, Llb2;->b(Landroid/os/Parcel;I)[B

    .line 974
    .line 975
    .line 976
    move-result-object v3

    .line 977
    goto :goto_f

    .line 978
    :cond_23
    sget-object v2, Landroid/net/Uri;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 979
    .line 980
    invoke-static {v1, v4, v2}, Llb2;->e(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 981
    .line 982
    .line 983
    move-result-object v2

    .line 984
    check-cast v2, Landroid/net/Uri;

    .line 985
    .line 986
    goto :goto_f

    .line 987
    :cond_24
    sget-object v5, Lim0;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 988
    .line 989
    invoke-static {v1, v4, v5}, Llb2;->e(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 990
    .line 991
    .line 992
    move-result-object v4

    .line 993
    move-object v11, v4

    .line 994
    check-cast v11, Lim0;

    .line 995
    .line 996
    goto :goto_f

    .line 997
    :cond_25
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 998
    .line 999
    .line 1000
    new-instance v0, Lud;

    .line 1001
    .line 1002
    invoke-direct {v0, v11, v2, v3}, Lud;-><init>(Lim0;Landroid/net/Uri;[B)V

    .line 1003
    .line 1004
    .line 1005
    return-object v0

    .line 1006
    :pswitch_35
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 1007
    .line 1008
    .line 1009
    move-result v0

    .line 1010
    move-object v2, v11

    .line 1011
    move-object v3, v2

    .line 1012
    move-object v5, v3

    .line 1013
    :goto_10
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1014
    .line 1015
    .line 1016
    move-result v6

    .line 1017
    if-ge v6, v0, :cond_2a

    .line 1018
    .line 1019
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1020
    .line 1021
    .line 1022
    move-result v6

    .line 1023
    int-to-char v9, v6

    .line 1024
    if-eq v9, v10, :cond_29

    .line 1025
    .line 1026
    if-eq v9, v8, :cond_28

    .line 1027
    .line 1028
    if-eq v9, v7, :cond_27

    .line 1029
    .line 1030
    if-eq v9, v4, :cond_26

    .line 1031
    .line 1032
    invoke-static {v1, v6}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 1033
    .line 1034
    .line 1035
    goto :goto_10

    .line 1036
    :cond_26
    invoke-static {v1, v6}, Llb2;->a(Landroid/os/Parcel;I)Landroid/os/Bundle;

    .line 1037
    .line 1038
    .line 1039
    move-result-object v5

    .line 1040
    goto :goto_10

    .line 1041
    :cond_27
    invoke-static {v1, v6}, Llb2;->b(Landroid/os/Parcel;I)[B

    .line 1042
    .line 1043
    .line 1044
    move-result-object v3

    .line 1045
    goto :goto_10

    .line 1046
    :cond_28
    sget-object v2, Landroid/net/Uri;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1047
    .line 1048
    invoke-static {v1, v6, v2}, Llb2;->e(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1049
    .line 1050
    .line 1051
    move-result-object v2

    .line 1052
    check-cast v2, Landroid/net/Uri;

    .line 1053
    .line 1054
    goto :goto_10

    .line 1055
    :cond_29
    sget-object v9, Lem0;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1056
    .line 1057
    invoke-static {v1, v6, v9}, Llb2;->e(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1058
    .line 1059
    .line 1060
    move-result-object v6

    .line 1061
    move-object v11, v6

    .line 1062
    check-cast v11, Lem0;

    .line 1063
    .line 1064
    goto :goto_10

    .line 1065
    :cond_2a
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 1066
    .line 1067
    .line 1068
    new-instance v0, Ltd;

    .line 1069
    .line 1070
    invoke-direct {v0, v11, v2, v3, v5}, Ltd;-><init>(Lem0;Landroid/net/Uri;[BLandroid/os/Bundle;)V

    .line 1071
    .line 1072
    .line 1073
    return-object v0

    .line 1074
    :pswitch_36
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 1075
    .line 1076
    .line 1077
    move-result v0

    .line 1078
    move/from16 v18, v5

    .line 1079
    .line 1080
    move/from16 v20, v6

    .line 1081
    .line 1082
    move/from16 v21, v20

    .line 1083
    .line 1084
    move/from16 v22, v21

    .line 1085
    .line 1086
    move/from16 v23, v22

    .line 1087
    .line 1088
    move-object v13, v11

    .line 1089
    move-object v14, v13

    .line 1090
    move-object v15, v14

    .line 1091
    move-object/from16 v16, v15

    .line 1092
    .line 1093
    move-object/from16 v17, v16

    .line 1094
    .line 1095
    move-object/from16 v19, v17

    .line 1096
    .line 1097
    :goto_11
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1098
    .line 1099
    .line 1100
    move-result v2

    .line 1101
    if-ge v2, v0, :cond_2b

    .line 1102
    .line 1103
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1104
    .line 1105
    .line 1106
    move-result v2

    .line 1107
    int-to-char v3, v2

    .line 1108
    packed-switch v3, :pswitch_data_6

    .line 1109
    .line 1110
    .line 1111
    invoke-static {v1, v2}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 1112
    .line 1113
    .line 1114
    goto :goto_11

    .line 1115
    :pswitch_37
    invoke-static {v1, v2}, Llb2;->l(Landroid/os/Parcel;I)I

    .line 1116
    .line 1117
    .line 1118
    move-result v23

    .line 1119
    goto :goto_11

    .line 1120
    :pswitch_38
    invoke-static {v1, v2}, Llb2;->l(Landroid/os/Parcel;I)I

    .line 1121
    .line 1122
    .line 1123
    move-result v22

    .line 1124
    goto :goto_11

    .line 1125
    :pswitch_39
    invoke-static {v1, v2}, Llb2;->j(Landroid/os/Parcel;I)Z

    .line 1126
    .line 1127
    .line 1128
    move-result v21

    .line 1129
    goto :goto_11

    .line 1130
    :pswitch_3a
    invoke-static {v1, v2}, Llb2;->l(Landroid/os/Parcel;I)I

    .line 1131
    .line 1132
    .line 1133
    move-result v20

    .line 1134
    goto :goto_11

    .line 1135
    :pswitch_3b
    invoke-static {v1, v2}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1136
    .line 1137
    .line 1138
    move-result-object v19

    .line 1139
    goto :goto_11

    .line 1140
    :pswitch_3c
    invoke-static {v1, v2}, Llb2;->k(Landroid/os/Parcel;I)F

    .line 1141
    .line 1142
    .line 1143
    move-result v18

    .line 1144
    goto :goto_11

    .line 1145
    :pswitch_3d
    invoke-static {v1, v2}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1146
    .line 1147
    .line 1148
    move-result-object v17

    .line 1149
    goto :goto_11

    .line 1150
    :pswitch_3e
    sget-object v3, Lk42;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1151
    .line 1152
    invoke-static {v1, v2, v3}, Llb2;->e(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1153
    .line 1154
    .line 1155
    move-result-object v2

    .line 1156
    move-object/from16 v16, v2

    .line 1157
    .line 1158
    check-cast v16, Lk42;

    .line 1159
    .line 1160
    goto :goto_11

    .line 1161
    :pswitch_3f
    sget-object v3, Lk42;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1162
    .line 1163
    invoke-static {v1, v2, v3}, Llb2;->e(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1164
    .line 1165
    .line 1166
    move-result-object v2

    .line 1167
    move-object v15, v2

    .line 1168
    check-cast v15, Lk42;

    .line 1169
    .line 1170
    goto :goto_11

    .line 1171
    :pswitch_40
    sget-object v3, Lk42;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1172
    .line 1173
    invoke-static {v1, v2, v3}, Llb2;->e(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1174
    .line 1175
    .line 1176
    move-result-object v2

    .line 1177
    move-object v14, v2

    .line 1178
    check-cast v14, Lk42;

    .line 1179
    .line 1180
    goto :goto_11

    .line 1181
    :pswitch_41
    sget-object v3, Lot2;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1182
    .line 1183
    invoke-static {v1, v2, v3}, Llb2;->g(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    .line 1184
    .line 1185
    .line 1186
    move-result-object v2

    .line 1187
    move-object v13, v2

    .line 1188
    check-cast v13, [Lot2;

    .line 1189
    .line 1190
    goto :goto_11

    .line 1191
    :cond_2b
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 1192
    .line 1193
    .line 1194
    new-instance v12, Lwi2;

    .line 1195
    .line 1196
    invoke-direct/range {v12 .. v23}, Lwi2;-><init>([Lot2;Lk42;Lk42;Lk42;Ljava/lang/String;FLjava/lang/String;IZII)V

    .line 1197
    .line 1198
    .line 1199
    return-object v12

    .line 1200
    :pswitch_42
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 1201
    .line 1202
    .line 1203
    move-result v0

    .line 1204
    move-object v2, v11

    .line 1205
    move-object v3, v2

    .line 1206
    move-object v5, v3

    .line 1207
    move-object v12, v5

    .line 1208
    :goto_12
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1209
    .line 1210
    .line 1211
    move-result v13

    .line 1212
    if-ge v13, v0, :cond_32

    .line 1213
    .line 1214
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1215
    .line 1216
    .line 1217
    move-result v13

    .line 1218
    int-to-char v14, v13

    .line 1219
    if-eq v14, v10, :cond_31

    .line 1220
    .line 1221
    if-eq v14, v8, :cond_2e

    .line 1222
    .line 1223
    if-eq v14, v7, :cond_2d

    .line 1224
    .line 1225
    if-eq v14, v4, :cond_2c

    .line 1226
    .line 1227
    invoke-static {v1, v13}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 1228
    .line 1229
    .line 1230
    goto :goto_12

    .line 1231
    :cond_2c
    invoke-static {v1, v13}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1232
    .line 1233
    .line 1234
    move-result-object v12

    .line 1235
    goto :goto_12

    .line 1236
    :cond_2d
    invoke-static {v1, v13}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1237
    .line 1238
    .line 1239
    move-result-object v5

    .line 1240
    goto :goto_12

    .line 1241
    :cond_2e
    invoke-static {v1, v13}, Llb2;->o(Landroid/os/Parcel;I)I

    .line 1242
    .line 1243
    .line 1244
    move-result v3

    .line 1245
    if-nez v3, :cond_2f

    .line 1246
    .line 1247
    move-object v3, v11

    .line 1248
    goto :goto_12

    .line 1249
    :cond_2f
    invoke-static {v1, v3, v7}, Llb2;->s(Landroid/os/Parcel;II)V

    .line 1250
    .line 1251
    .line 1252
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1253
    .line 1254
    .line 1255
    move-result v3

    .line 1256
    if-eqz v3, :cond_30

    .line 1257
    .line 1258
    move v3, v9

    .line 1259
    goto :goto_13

    .line 1260
    :cond_30
    move v3, v6

    .line 1261
    :goto_13
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 1262
    .line 1263
    .line 1264
    move-result-object v3

    .line 1265
    goto :goto_12

    .line 1266
    :cond_31
    invoke-static {v1, v13}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 1267
    .line 1268
    .line 1269
    move-result-object v2

    .line 1270
    goto :goto_12

    .line 1271
    :cond_32
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 1272
    .line 1273
    .line 1274
    new-instance v0, Lma;

    .line 1275
    .line 1276
    invoke-direct {v0, v2, v3, v5, v12}, Lma;-><init>(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;Ljava/lang/String;)V

    .line 1277
    .line 1278
    .line 1279
    return-object v0

    .line 1280
    nop

    .line 1281
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_42
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_1d
        :pswitch_15
        :pswitch_14
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
    .end packed-switch

    .line 1282
    .line 1283
    .line 1284
    .line 1285
    .line 1286
    .line 1287
    .line 1288
    .line 1289
    .line 1290
    .line 1291
    .line 1292
    .line 1293
    .line 1294
    .line 1295
    .line 1296
    .line 1297
    .line 1298
    .line 1299
    .line 1300
    .line 1301
    .line 1302
    .line 1303
    .line 1304
    .line 1305
    .line 1306
    .line 1307
    .line 1308
    .line 1309
    .line 1310
    .line 1311
    .line 1312
    .line 1313
    .line 1314
    .line 1315
    .line 1316
    .line 1317
    .line 1318
    .line 1319
    .line 1320
    .line 1321
    .line 1322
    .line 1323
    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    .line 1324
    .line 1325
    .line 1326
    .line 1327
    .line 1328
    .line 1329
    .line 1330
    .line 1331
    .line 1332
    .line 1333
    .line 1334
    .line 1335
    .line 1336
    .line 1337
    .line 1338
    .line 1339
    .line 1340
    .line 1341
    .line 1342
    .line 1343
    .line 1344
    .line 1345
    :pswitch_data_2
    .packed-switch 0x1
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
    .end packed-switch

    .line 1346
    .line 1347
    .line 1348
    .line 1349
    .line 1350
    .line 1351
    .line 1352
    .line 1353
    .line 1354
    .line 1355
    .line 1356
    .line 1357
    .line 1358
    .line 1359
    .line 1360
    .line 1361
    .line 1362
    .line 1363
    :pswitch_data_3
    .packed-switch 0x1
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
    .end packed-switch

    .line 1364
    .line 1365
    .line 1366
    .line 1367
    .line 1368
    .line 1369
    .line 1370
    .line 1371
    .line 1372
    .line 1373
    .line 1374
    .line 1375
    .line 1376
    .line 1377
    .line 1378
    .line 1379
    .line 1380
    .line 1381
    :pswitch_data_4
    .packed-switch 0x1
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
    .end packed-switch

    .line 1382
    .line 1383
    .line 1384
    .line 1385
    .line 1386
    .line 1387
    .line 1388
    .line 1389
    .line 1390
    .line 1391
    .line 1392
    .line 1393
    .line 1394
    .line 1395
    .line 1396
    .line 1397
    .line 1398
    .line 1399
    :pswitch_data_5
    .packed-switch 0x2
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
    .end packed-switch

    .line 1400
    .line 1401
    .line 1402
    .line 1403
    .line 1404
    .line 1405
    .line 1406
    .line 1407
    .line 1408
    .line 1409
    .line 1410
    .line 1411
    .line 1412
    .line 1413
    .line 1414
    .line 1415
    .line 1416
    .line 1417
    :pswitch_data_6
    .packed-switch 0x2
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
    .end packed-switch
.end method

.method public final synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 1
    iget p0, p0, Lal2;->a:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    new-array p0, p1, [Llv;

    .line 7
    .line 8
    return-object p0

    .line 9
    :pswitch_0
    new-array p0, p1, [Lkv;

    .line 10
    .line 11
    return-object p0

    .line 12
    :pswitch_1
    new-array p0, p1, [Lct;

    .line 13
    .line 14
    return-object p0

    .line 15
    :pswitch_2
    new-array p0, p1, [Lnz2;

    .line 16
    .line 17
    return-object p0

    .line 18
    :pswitch_3
    new-array p0, p1, [Llz2;

    .line 19
    .line 20
    return-object p0

    .line 21
    :pswitch_4
    new-array p0, p1, [Liz2;

    .line 22
    .line 23
    return-object p0

    .line 24
    :pswitch_5
    new-array p0, p1, [Lfz2;

    .line 25
    .line 26
    return-object p0

    .line 27
    :pswitch_6
    new-array p0, p1, [Ldz2;

    .line 28
    .line 29
    return-object p0

    .line 30
    :pswitch_7
    new-array p0, p1, [Lzy2;

    .line 31
    .line 32
    return-object p0

    .line 33
    :pswitch_8
    new-array p0, p1, [Lxx2;

    .line 34
    .line 35
    return-object p0

    .line 36
    :pswitch_9
    new-array p0, p1, [Lav2;

    .line 37
    .line 38
    return-object p0

    .line 39
    :pswitch_a
    new-array p0, p1, [Lot2;

    .line 40
    .line 41
    return-object p0

    .line 42
    :pswitch_b
    new-array p0, p1, [Lsr2;

    .line 43
    .line 44
    return-object p0

    .line 45
    :pswitch_c
    new-array p0, p1, [Lbq2;

    .line 46
    .line 47
    return-object p0

    .line 48
    :pswitch_d
    new-array p0, p1, [Lne;

    .line 49
    .line 50
    return-object p0

    .line 51
    :pswitch_e
    new-array p0, p1, [Lfn2;

    .line 52
    .line 53
    return-object p0

    .line 54
    :pswitch_f
    new-array p0, p1, [Lud;

    .line 55
    .line 56
    return-object p0

    .line 57
    :pswitch_10
    new-array p0, p1, [Ltd;

    .line 58
    .line 59
    return-object p0

    .line 60
    :pswitch_11
    new-array p0, p1, [Lwi2;

    .line 61
    .line 62
    return-object p0

    .line 63
    :pswitch_12
    new-array p0, p1, [Lma;

    .line 64
    .line 65
    return-object p0

    .line 66
    nop

    .line 67
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
