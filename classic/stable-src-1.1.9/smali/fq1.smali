.class public final Lfq1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# static fields
.field public static final b:Lfq1;


# instance fields
.field public final synthetic a:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lfq1;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Lfq1;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Lfq1;->b:Lfq1;

    .line 8
    .line 9
    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, Lfq1;->a:I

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
    .locals 23

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget v0, v0, Lfq1;->a:I

    .line 6
    .line 7
    const/4 v2, 0x5

    .line 8
    const-wide/16 v3, 0x0

    .line 9
    .line 10
    const/4 v5, 0x4

    .line 11
    const/4 v6, 0x3

    .line 12
    const/4 v7, 0x2

    .line 13
    const/4 v8, 0x0

    .line 14
    const/4 v9, 0x1

    .line 15
    const/4 v10, 0x0

    .line 16
    packed-switch v0, :pswitch_data_0

    .line 17
    .line 18
    .line 19
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    move-wide/from16 v16, v3

    .line 24
    .line 25
    move v12, v10

    .line 26
    move v13, v12

    .line 27
    move v14, v13

    .line 28
    move v15, v14

    .line 29
    :goto_0
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 30
    .line 31
    .line 32
    move-result v3

    .line 33
    if-ge v3, v0, :cond_5

    .line 34
    .line 35
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 36
    .line 37
    .line 38
    move-result v3

    .line 39
    int-to-char v4, v3

    .line 40
    if-eq v4, v9, :cond_4

    .line 41
    .line 42
    if-eq v4, v7, :cond_3

    .line 43
    .line 44
    if-eq v4, v6, :cond_2

    .line 45
    .line 46
    if-eq v4, v5, :cond_1

    .line 47
    .line 48
    if-eq v4, v2, :cond_0

    .line 49
    .line 50
    invoke-static {v1, v3}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 51
    .line 52
    .line 53
    goto :goto_0

    .line 54
    :cond_0
    invoke-static {v1, v3}, Llb2;->n(Landroid/os/Parcel;I)J

    .line 55
    .line 56
    .line 57
    move-result-wide v3

    .line 58
    move-wide/from16 v16, v3

    .line 59
    .line 60
    goto :goto_0

    .line 61
    :cond_1
    invoke-static {v1, v3}, Llb2;->l(Landroid/os/Parcel;I)I

    .line 62
    .line 63
    .line 64
    move-result v3

    .line 65
    move v15, v3

    .line 66
    goto :goto_0

    .line 67
    :cond_2
    invoke-static {v1, v3}, Llb2;->l(Landroid/os/Parcel;I)I

    .line 68
    .line 69
    .line 70
    move-result v3

    .line 71
    move v14, v3

    .line 72
    goto :goto_0

    .line 73
    :cond_3
    invoke-static {v1, v3}, Llb2;->l(Landroid/os/Parcel;I)I

    .line 74
    .line 75
    .line 76
    move-result v3

    .line 77
    move v13, v3

    .line 78
    goto :goto_0

    .line 79
    :cond_4
    invoke-static {v1, v3}, Llb2;->l(Landroid/os/Parcel;I)I

    .line 80
    .line 81
    .line 82
    move-result v3

    .line 83
    move v12, v3

    .line 84
    goto :goto_0

    .line 85
    :cond_5
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 86
    .line 87
    .line 88
    new-instance v11, Lfk1;

    .line 89
    .line 90
    invoke-direct/range {v11 .. v17}, Lfk1;-><init>(IIIIJ)V

    .line 91
    .line 92
    .line 93
    return-object v11

    .line 94
    :pswitch_0
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 95
    .line 96
    .line 97
    move-result v0

    .line 98
    move v2, v10

    .line 99
    move v3, v2

    .line 100
    :goto_1
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 101
    .line 102
    .line 103
    move-result v4

    .line 104
    if-ge v4, v0, :cond_a

    .line 105
    .line 106
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 107
    .line 108
    .line 109
    move-result v4

    .line 110
    int-to-char v11, v4

    .line 111
    if-eq v11, v9, :cond_9

    .line 112
    .line 113
    if-eq v11, v7, :cond_8

    .line 114
    .line 115
    if-eq v11, v6, :cond_7

    .line 116
    .line 117
    if-eq v11, v5, :cond_6

    .line 118
    .line 119
    invoke-static {v1, v4}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 120
    .line 121
    .line 122
    goto :goto_1

    .line 123
    :cond_6
    sget-object v8, Lcom/google/android/gms/common/api/Scope;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 124
    .line 125
    invoke-static {v1, v4, v8}, Llb2;->g(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    .line 126
    .line 127
    .line 128
    move-result-object v4

    .line 129
    move-object v8, v4

    .line 130
    check-cast v8, [Lcom/google/android/gms/common/api/Scope;

    .line 131
    .line 132
    goto :goto_1

    .line 133
    :cond_7
    invoke-static {v1, v4}, Llb2;->l(Landroid/os/Parcel;I)I

    .line 134
    .line 135
    .line 136
    move-result v3

    .line 137
    goto :goto_1

    .line 138
    :cond_8
    invoke-static {v1, v4}, Llb2;->l(Landroid/os/Parcel;I)I

    .line 139
    .line 140
    .line 141
    move-result v2

    .line 142
    goto :goto_1

    .line 143
    :cond_9
    invoke-static {v1, v4}, Llb2;->l(Landroid/os/Parcel;I)I

    .line 144
    .line 145
    .line 146
    move-result v10

    .line 147
    goto :goto_1

    .line 148
    :cond_a
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 149
    .line 150
    .line 151
    new-instance v0, Lx71;

    .line 152
    .line 153
    invoke-direct {v0, v10, v2, v3, v8}, Lx71;-><init>(III[Lcom/google/android/gms/common/api/Scope;)V

    .line 154
    .line 155
    .line 156
    return-object v0

    .line 157
    :pswitch_1
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 158
    .line 159
    .line 160
    move-result v0

    .line 161
    move-object v13, v8

    .line 162
    move-object v14, v13

    .line 163
    move v12, v10

    .line 164
    move v15, v12

    .line 165
    move/from16 v16, v15

    .line 166
    .line 167
    :goto_2
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 168
    .line 169
    .line 170
    move-result v3

    .line 171
    if-ge v3, v0, :cond_11

    .line 172
    .line 173
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 174
    .line 175
    .line 176
    move-result v3

    .line 177
    int-to-char v4, v3

    .line 178
    if-eq v4, v9, :cond_10

    .line 179
    .line 180
    if-eq v4, v7, :cond_e

    .line 181
    .line 182
    if-eq v4, v6, :cond_d

    .line 183
    .line 184
    if-eq v4, v5, :cond_c

    .line 185
    .line 186
    if-eq v4, v2, :cond_b

    .line 187
    .line 188
    invoke-static {v1, v3}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 189
    .line 190
    .line 191
    goto :goto_2

    .line 192
    :cond_b
    invoke-static {v1, v3}, Llb2;->j(Landroid/os/Parcel;I)Z

    .line 193
    .line 194
    .line 195
    move-result v16

    .line 196
    goto :goto_2

    .line 197
    :cond_c
    invoke-static {v1, v3}, Llb2;->j(Landroid/os/Parcel;I)Z

    .line 198
    .line 199
    .line 200
    move-result v15

    .line 201
    goto :goto_2

    .line 202
    :cond_d
    sget-object v4, Lyi;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 203
    .line 204
    invoke-static {v1, v3, v4}, Llb2;->e(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 205
    .line 206
    .line 207
    move-result-object v3

    .line 208
    move-object v14, v3

    .line 209
    check-cast v14, Lyi;

    .line 210
    .line 211
    goto :goto_2

    .line 212
    :cond_e
    invoke-static {v1, v3}, Llb2;->o(Landroid/os/Parcel;I)I

    .line 213
    .line 214
    .line 215
    move-result v3

    .line 216
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 217
    .line 218
    .line 219
    move-result v4

    .line 220
    if-nez v3, :cond_f

    .line 221
    .line 222
    move-object v13, v8

    .line 223
    goto :goto_2

    .line 224
    :cond_f
    invoke-virtual {v1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 225
    .line 226
    .line 227
    move-result-object v10

    .line 228
    add-int/2addr v4, v3

    .line 229
    invoke-virtual {v1, v4}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 230
    .line 231
    .line 232
    move-object v13, v10

    .line 233
    goto :goto_2

    .line 234
    :cond_10
    invoke-static {v1, v3}, Llb2;->l(Landroid/os/Parcel;I)I

    .line 235
    .line 236
    .line 237
    move-result v12

    .line 238
    goto :goto_2

    .line 239
    :cond_11
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 240
    .line 241
    .line 242
    new-instance v11, Lw71;

    .line 243
    .line 244
    invoke-direct/range {v11 .. v16}, Lw71;-><init>(ILandroid/os/IBinder;Lyi;ZZ)V

    .line 245
    .line 246
    .line 247
    return-object v11

    .line 248
    :pswitch_2
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 249
    .line 250
    .line 251
    move-result v0

    .line 252
    move-object v2, v8

    .line 253
    move v3, v10

    .line 254
    :goto_3
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 255
    .line 256
    .line 257
    move-result v4

    .line 258
    if-ge v4, v0, :cond_16

    .line 259
    .line 260
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 261
    .line 262
    .line 263
    move-result v4

    .line 264
    int-to-char v11, v4

    .line 265
    if-eq v11, v9, :cond_15

    .line 266
    .line 267
    if-eq v11, v7, :cond_14

    .line 268
    .line 269
    if-eq v11, v6, :cond_13

    .line 270
    .line 271
    if-eq v11, v5, :cond_12

    .line 272
    .line 273
    invoke-static {v1, v4}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 274
    .line 275
    .line 276
    goto :goto_3

    .line 277
    :cond_12
    sget-object v2, Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 278
    .line 279
    invoke-static {v1, v4, v2}, Llb2;->e(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 280
    .line 281
    .line 282
    move-result-object v2

    .line 283
    check-cast v2, Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    .line 284
    .line 285
    goto :goto_3

    .line 286
    :cond_13
    invoke-static {v1, v4}, Llb2;->l(Landroid/os/Parcel;I)I

    .line 287
    .line 288
    .line 289
    move-result v3

    .line 290
    goto :goto_3

    .line 291
    :cond_14
    sget-object v8, Landroid/accounts/Account;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 292
    .line 293
    invoke-static {v1, v4, v8}, Llb2;->e(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 294
    .line 295
    .line 296
    move-result-object v4

    .line 297
    move-object v8, v4

    .line 298
    check-cast v8, Landroid/accounts/Account;

    .line 299
    .line 300
    goto :goto_3

    .line 301
    :cond_15
    invoke-static {v1, v4}, Llb2;->l(Landroid/os/Parcel;I)I

    .line 302
    .line 303
    .line 304
    move-result v10

    .line 305
    goto :goto_3

    .line 306
    :cond_16
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 307
    .line 308
    .line 309
    new-instance v0, Lv71;

    .line 310
    .line 311
    invoke-direct {v0, v10, v8, v3, v2}, Lv71;-><init>(ILandroid/accounts/Account;ILcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)V

    .line 312
    .line 313
    .line 314
    return-object v0

    .line 315
    :pswitch_3
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 316
    .line 317
    .line 318
    move-result v0

    .line 319
    const/4 v2, -0x1

    .line 320
    move/from16 v22, v2

    .line 321
    .line 322
    move-wide v15, v3

    .line 323
    move-wide/from16 v17, v15

    .line 324
    .line 325
    move-object/from16 v19, v8

    .line 326
    .line 327
    move-object/from16 v20, v19

    .line 328
    .line 329
    move v12, v10

    .line 330
    move v13, v12

    .line 331
    move v14, v13

    .line 332
    move/from16 v21, v14

    .line 333
    .line 334
    :goto_4
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 335
    .line 336
    .line 337
    move-result v2

    .line 338
    if-ge v2, v0, :cond_17

    .line 339
    .line 340
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 341
    .line 342
    .line 343
    move-result v2

    .line 344
    int-to-char v3, v2

    .line 345
    packed-switch v3, :pswitch_data_1

    .line 346
    .line 347
    .line 348
    invoke-static {v1, v2}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 349
    .line 350
    .line 351
    goto :goto_4

    .line 352
    :pswitch_4
    invoke-static {v1, v2}, Llb2;->l(Landroid/os/Parcel;I)I

    .line 353
    .line 354
    .line 355
    move-result v2

    .line 356
    move/from16 v22, v2

    .line 357
    .line 358
    goto :goto_4

    .line 359
    :pswitch_5
    invoke-static {v1, v2}, Llb2;->l(Landroid/os/Parcel;I)I

    .line 360
    .line 361
    .line 362
    move-result v2

    .line 363
    move/from16 v21, v2

    .line 364
    .line 365
    goto :goto_4

    .line 366
    :pswitch_6
    invoke-static {v1, v2}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 367
    .line 368
    .line 369
    move-result-object v2

    .line 370
    move-object/from16 v20, v2

    .line 371
    .line 372
    goto :goto_4

    .line 373
    :pswitch_7
    invoke-static {v1, v2}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 374
    .line 375
    .line 376
    move-result-object v2

    .line 377
    move-object/from16 v19, v2

    .line 378
    .line 379
    goto :goto_4

    .line 380
    :pswitch_8
    invoke-static {v1, v2}, Llb2;->n(Landroid/os/Parcel;I)J

    .line 381
    .line 382
    .line 383
    move-result-wide v2

    .line 384
    move-wide/from16 v17, v2

    .line 385
    .line 386
    goto :goto_4

    .line 387
    :pswitch_9
    invoke-static {v1, v2}, Llb2;->n(Landroid/os/Parcel;I)J

    .line 388
    .line 389
    .line 390
    move-result-wide v2

    .line 391
    move-wide v15, v2

    .line 392
    goto :goto_4

    .line 393
    :pswitch_a
    invoke-static {v1, v2}, Llb2;->l(Landroid/os/Parcel;I)I

    .line 394
    .line 395
    .line 396
    move-result v2

    .line 397
    move v14, v2

    .line 398
    goto :goto_4

    .line 399
    :pswitch_b
    invoke-static {v1, v2}, Llb2;->l(Landroid/os/Parcel;I)I

    .line 400
    .line 401
    .line 402
    move-result v2

    .line 403
    move v13, v2

    .line 404
    goto :goto_4

    .line 405
    :pswitch_c
    invoke-static {v1, v2}, Llb2;->l(Landroid/os/Parcel;I)I

    .line 406
    .line 407
    .line 408
    move-result v2

    .line 409
    move v12, v2

    .line 410
    goto :goto_4

    .line 411
    :cond_17
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 412
    .line 413
    .line 414
    new-instance v11, Llf0;

    .line 415
    .line 416
    invoke-direct/range {v11 .. v22}, Llf0;-><init>(IIIJJLjava/lang/String;Ljava/lang/String;II)V

    .line 417
    .line 418
    .line 419
    return-object v11

    .line 420
    :pswitch_d
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 421
    .line 422
    .line 423
    move-result v0

    .line 424
    move-object v2, v8

    .line 425
    :goto_5
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 426
    .line 427
    .line 428
    move-result v3

    .line 429
    if-ge v3, v0, :cond_1b

    .line 430
    .line 431
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 432
    .line 433
    .line 434
    move-result v3

    .line 435
    int-to-char v4, v3

    .line 436
    if-eq v4, v9, :cond_1a

    .line 437
    .line 438
    if-eq v4, v7, :cond_19

    .line 439
    .line 440
    if-eq v4, v6, :cond_18

    .line 441
    .line 442
    invoke-static {v1, v3}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 443
    .line 444
    .line 445
    goto :goto_5

    .line 446
    :cond_18
    sget-object v2, Lw71;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 447
    .line 448
    invoke-static {v1, v3, v2}, Llb2;->e(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 449
    .line 450
    .line 451
    move-result-object v2

    .line 452
    check-cast v2, Lw71;

    .line 453
    .line 454
    goto :goto_5

    .line 455
    :cond_19
    sget-object v4, Lyi;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 456
    .line 457
    invoke-static {v1, v3, v4}, Llb2;->e(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 458
    .line 459
    .line 460
    move-result-object v3

    .line 461
    move-object v8, v3

    .line 462
    check-cast v8, Lyi;

    .line 463
    .line 464
    goto :goto_5

    .line 465
    :cond_1a
    invoke-static {v1, v3}, Llb2;->l(Landroid/os/Parcel;I)I

    .line 466
    .line 467
    .line 468
    move-result v10

    .line 469
    goto :goto_5

    .line 470
    :cond_1b
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 471
    .line 472
    .line 473
    new-instance v0, Lo71;

    .line 474
    .line 475
    invoke-direct {v0, v10, v8, v2}, Lo71;-><init>(ILyi;Lw71;)V

    .line 476
    .line 477
    .line 478
    return-object v0

    .line 479
    :pswitch_e
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 480
    .line 481
    .line 482
    move-result v0

    .line 483
    :goto_6
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 484
    .line 485
    .line 486
    move-result v2

    .line 487
    if-ge v2, v0, :cond_1e

    .line 488
    .line 489
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 490
    .line 491
    .line 492
    move-result v2

    .line 493
    int-to-char v3, v2

    .line 494
    if-eq v3, v9, :cond_1d

    .line 495
    .line 496
    if-eq v3, v7, :cond_1c

    .line 497
    .line 498
    invoke-static {v1, v2}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 499
    .line 500
    .line 501
    goto :goto_6

    .line 502
    :cond_1c
    sget-object v3, Lv71;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 503
    .line 504
    invoke-static {v1, v2, v3}, Llb2;->e(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 505
    .line 506
    .line 507
    move-result-object v2

    .line 508
    move-object v8, v2

    .line 509
    check-cast v8, Lv71;

    .line 510
    .line 511
    goto :goto_6

    .line 512
    :cond_1d
    invoke-static {v1, v2}, Llb2;->l(Landroid/os/Parcel;I)I

    .line 513
    .line 514
    .line 515
    move-result v10

    .line 516
    goto :goto_6

    .line 517
    :cond_1e
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 518
    .line 519
    .line 520
    new-instance v0, Ln71;

    .line 521
    .line 522
    invoke-direct {v0, v10, v8}, Ln71;-><init>(ILv71;)V

    .line 523
    .line 524
    .line 525
    return-object v0

    .line 526
    :pswitch_f
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 527
    .line 528
    .line 529
    move-result v0

    .line 530
    move-object v2, v8

    .line 531
    move-object v3, v2

    .line 532
    :goto_7
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 533
    .line 534
    .line 535
    move-result v4

    .line 536
    if-ge v4, v0, :cond_22

    .line 537
    .line 538
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 539
    .line 540
    .line 541
    move-result v4

    .line 542
    int-to-char v5, v4

    .line 543
    if-eq v5, v9, :cond_20

    .line 544
    .line 545
    if-eq v5, v7, :cond_1f

    .line 546
    .line 547
    invoke-static {v1, v4}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 548
    .line 549
    .line 550
    goto :goto_7

    .line 551
    :cond_1f
    invoke-static {v1, v4}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 552
    .line 553
    .line 554
    move-result-object v3

    .line 555
    goto :goto_7

    .line 556
    :cond_20
    invoke-static {v1, v4}, Llb2;->o(Landroid/os/Parcel;I)I

    .line 557
    .line 558
    .line 559
    move-result v2

    .line 560
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 561
    .line 562
    .line 563
    move-result v4

    .line 564
    if-nez v2, :cond_21

    .line 565
    .line 566
    move-object v2, v8

    .line 567
    goto :goto_7

    .line 568
    :cond_21
    invoke-virtual {v1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    .line 569
    .line 570
    .line 571
    move-result-object v5

    .line 572
    add-int/2addr v4, v2

    .line 573
    invoke-virtual {v1, v4}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 574
    .line 575
    .line 576
    move-object v2, v5

    .line 577
    goto :goto_7

    .line 578
    :cond_22
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 579
    .line 580
    .line 581
    new-instance v0, Lk71;

    .line 582
    .line 583
    invoke-direct {v0, v2, v3}, Lk71;-><init>(Ljava/util/ArrayList;Ljava/lang/String;)V

    .line 584
    .line 585
    .line 586
    return-object v0

    .line 587
    :pswitch_10
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 588
    .line 589
    .line 590
    move-result v0

    .line 591
    move-object v2, v8

    .line 592
    move-object v3, v2

    .line 593
    :goto_8
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 594
    .line 595
    .line 596
    move-result v4

    .line 597
    if-ge v4, v0, :cond_27

    .line 598
    .line 599
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 600
    .line 601
    .line 602
    move-result v4

    .line 603
    int-to-char v11, v4

    .line 604
    if-eq v11, v9, :cond_26

    .line 605
    .line 606
    if-eq v11, v7, :cond_25

    .line 607
    .line 608
    if-eq v11, v6, :cond_24

    .line 609
    .line 610
    if-eq v11, v5, :cond_23

    .line 611
    .line 612
    invoke-static {v1, v4}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 613
    .line 614
    .line 615
    goto :goto_8

    .line 616
    :cond_23
    invoke-static {v1, v4}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 617
    .line 618
    .line 619
    move-result-object v3

    .line 620
    goto :goto_8

    .line 621
    :cond_24
    invoke-static {v1, v4}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 622
    .line 623
    .line 624
    move-result-object v2

    .line 625
    goto :goto_8

    .line 626
    :cond_25
    invoke-static {v1, v4}, Llb2;->j(Landroid/os/Parcel;I)Z

    .line 627
    .line 628
    .line 629
    move-result v10

    .line 630
    goto :goto_8

    .line 631
    :cond_26
    sget-object v8, Lhv;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 632
    .line 633
    invoke-static {v1, v4, v8}, Llb2;->h(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 634
    .line 635
    .line 636
    move-result-object v8

    .line 637
    goto :goto_8

    .line 638
    :cond_27
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 639
    .line 640
    .line 641
    new-instance v0, Ll4;

    .line 642
    .line 643
    invoke-direct {v0, v8, v10, v2, v3}, Ll4;-><init>(Ljava/util/ArrayList;ZLjava/lang/String;Ljava/lang/String;)V

    .line 644
    .line 645
    .line 646
    return-object v0

    .line 647
    :pswitch_11
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 648
    .line 649
    .line 650
    move-result v0

    .line 651
    move v2, v10

    .line 652
    :goto_9
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 653
    .line 654
    .line 655
    move-result v3

    .line 656
    if-ge v3, v0, :cond_2a

    .line 657
    .line 658
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 659
    .line 660
    .line 661
    move-result v3

    .line 662
    int-to-char v4, v3

    .line 663
    if-eq v4, v9, :cond_29

    .line 664
    .line 665
    if-eq v4, v7, :cond_28

    .line 666
    .line 667
    invoke-static {v1, v3}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 668
    .line 669
    .line 670
    goto :goto_9

    .line 671
    :cond_28
    invoke-static {v1, v3}, Llb2;->j(Landroid/os/Parcel;I)Z

    .line 672
    .line 673
    .line 674
    move-result v2

    .line 675
    goto :goto_9

    .line 676
    :cond_29
    invoke-static {v1, v3}, Llb2;->l(Landroid/os/Parcel;I)I

    .line 677
    .line 678
    .line 679
    move-result v10

    .line 680
    goto :goto_9

    .line 681
    :cond_2a
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 682
    .line 683
    .line 684
    new-instance v0, Lxf0;

    .line 685
    .line 686
    invoke-direct {v0, v10, v2}, Lxf0;-><init>(IZ)V

    .line 687
    .line 688
    .line 689
    return-object v0

    .line 690
    :pswitch_12
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 691
    .line 692
    .line 693
    move-result v0

    .line 694
    move-wide/from16 v16, v3

    .line 695
    .line 696
    move-object v10, v8

    .line 697
    move-object v11, v10

    .line 698
    move-object v12, v11

    .line 699
    move-object v13, v12

    .line 700
    move-object v14, v13

    .line 701
    move-object v15, v14

    .line 702
    move-object/from16 v18, v15

    .line 703
    .line 704
    move-object/from16 v19, v18

    .line 705
    .line 706
    move-object/from16 v20, v19

    .line 707
    .line 708
    move-object/from16 v21, v20

    .line 709
    .line 710
    :goto_a
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 711
    .line 712
    .line 713
    move-result v2

    .line 714
    if-ge v2, v0, :cond_2b

    .line 715
    .line 716
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 717
    .line 718
    .line 719
    move-result v2

    .line 720
    int-to-char v3, v2

    .line 721
    packed-switch v3, :pswitch_data_2

    .line 722
    .line 723
    .line 724
    invoke-static {v1, v2}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 725
    .line 726
    .line 727
    goto :goto_a

    .line 728
    :pswitch_13
    invoke-static {v1, v2}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 729
    .line 730
    .line 731
    move-result-object v2

    .line 732
    move-object/from16 v21, v2

    .line 733
    .line 734
    goto :goto_a

    .line 735
    :pswitch_14
    invoke-static {v1, v2}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 736
    .line 737
    .line 738
    move-result-object v2

    .line 739
    move-object/from16 v20, v2

    .line 740
    .line 741
    goto :goto_a

    .line 742
    :pswitch_15
    sget-object v3, Lcom/google/android/gms/common/api/Scope;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 743
    .line 744
    invoke-static {v1, v2, v3}, Llb2;->h(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 745
    .line 746
    .line 747
    move-result-object v2

    .line 748
    move-object/from16 v19, v2

    .line 749
    .line 750
    goto :goto_a

    .line 751
    :pswitch_16
    invoke-static {v1, v2}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 752
    .line 753
    .line 754
    move-result-object v2

    .line 755
    move-object/from16 v18, v2

    .line 756
    .line 757
    goto :goto_a

    .line 758
    :pswitch_17
    invoke-static {v1, v2}, Llb2;->n(Landroid/os/Parcel;I)J

    .line 759
    .line 760
    .line 761
    move-result-wide v2

    .line 762
    move-wide/from16 v16, v2

    .line 763
    .line 764
    goto :goto_a

    .line 765
    :pswitch_18
    invoke-static {v1, v2}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 766
    .line 767
    .line 768
    move-result-object v2

    .line 769
    move-object v15, v2

    .line 770
    goto :goto_a

    .line 771
    :pswitch_19
    sget-object v3, Landroid/net/Uri;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 772
    .line 773
    invoke-static {v1, v2, v3}, Llb2;->e(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 774
    .line 775
    .line 776
    move-result-object v2

    .line 777
    check-cast v2, Landroid/net/Uri;

    .line 778
    .line 779
    move-object v14, v2

    .line 780
    goto :goto_a

    .line 781
    :pswitch_1a
    invoke-static {v1, v2}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 782
    .line 783
    .line 784
    move-result-object v2

    .line 785
    move-object v13, v2

    .line 786
    goto :goto_a

    .line 787
    :pswitch_1b
    invoke-static {v1, v2}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 788
    .line 789
    .line 790
    move-result-object v2

    .line 791
    move-object v12, v2

    .line 792
    goto :goto_a

    .line 793
    :pswitch_1c
    invoke-static {v1, v2}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 794
    .line 795
    .line 796
    move-result-object v2

    .line 797
    move-object v11, v2

    .line 798
    goto :goto_a

    .line 799
    :pswitch_1d
    invoke-static {v1, v2}, Llb2;->f(Landroid/os/Parcel;I)Ljava/lang/String;

    .line 800
    .line 801
    .line 802
    move-result-object v2

    .line 803
    move-object v10, v2

    .line 804
    goto :goto_a

    .line 805
    :cond_2b
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 806
    .line 807
    .line 808
    new-instance v9, Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    .line 809
    .line 810
    invoke-direct/range {v9 .. v21}, Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;JLjava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;)V

    .line 811
    .line 812
    .line 813
    return-object v9

    .line 814
    :pswitch_1e
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 815
    .line 816
    .line 817
    move-result v0

    .line 818
    move v2, v10

    .line 819
    :goto_b
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 820
    .line 821
    .line 822
    move-result v3

    .line 823
    if-ge v3, v0, :cond_2f

    .line 824
    .line 825
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 826
    .line 827
    .line 828
    move-result v3

    .line 829
    int-to-char v4, v3

    .line 830
    if-eq v4, v9, :cond_2e

    .line 831
    .line 832
    if-eq v4, v7, :cond_2d

    .line 833
    .line 834
    if-eq v4, v6, :cond_2c

    .line 835
    .line 836
    invoke-static {v1, v3}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 837
    .line 838
    .line 839
    goto :goto_b

    .line 840
    :cond_2c
    sget-object v4, Landroid/content/Intent;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 841
    .line 842
    invoke-static {v1, v3, v4}, Llb2;->e(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 843
    .line 844
    .line 845
    move-result-object v3

    .line 846
    move-object v8, v3

    .line 847
    check-cast v8, Landroid/content/Intent;

    .line 848
    .line 849
    goto :goto_b

    .line 850
    :cond_2d
    invoke-static {v1, v3}, Llb2;->l(Landroid/os/Parcel;I)I

    .line 851
    .line 852
    .line 853
    move-result v2

    .line 854
    goto :goto_b

    .line 855
    :cond_2e
    invoke-static {v1, v3}, Llb2;->l(Landroid/os/Parcel;I)I

    .line 856
    .line 857
    .line 858
    move-result v10

    .line 859
    goto :goto_b

    .line 860
    :cond_2f
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 861
    .line 862
    .line 863
    new-instance v0, Ln61;

    .line 864
    .line 865
    invoke-direct {v0, v10, v2, v8}, Ln61;-><init>(IILandroid/content/Intent;)V

    .line 866
    .line 867
    .line 868
    return-object v0

    .line 869
    :pswitch_1f
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 870
    .line 871
    .line 872
    move-result v0

    .line 873
    :goto_c
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 874
    .line 875
    .line 876
    move-result v2

    .line 877
    if-ge v2, v0, :cond_31

    .line 878
    .line 879
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 880
    .line 881
    .line 882
    move-result v2

    .line 883
    int-to-char v3, v2

    .line 884
    if-eq v3, v9, :cond_30

    .line 885
    .line 886
    invoke-static {v1, v2}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 887
    .line 888
    .line 889
    goto :goto_c

    .line 890
    :cond_30
    sget-object v3, Landroid/app/PendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 891
    .line 892
    invoke-static {v1, v2, v3}, Llb2;->e(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 893
    .line 894
    .line 895
    move-result-object v2

    .line 896
    move-object v8, v2

    .line 897
    check-cast v8, Landroid/app/PendingIntent;

    .line 898
    .line 899
    goto :goto_c

    .line 900
    :cond_31
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 901
    .line 902
    .line 903
    new-instance v0, Lwf0;

    .line 904
    .line 905
    invoke-direct {v0, v8}, Lwf0;-><init>(Landroid/app/PendingIntent;)V

    .line 906
    .line 907
    .line 908
    return-object v0

    .line 909
    :pswitch_20
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 910
    .line 911
    .line 912
    move-result v0

    .line 913
    :goto_d
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 914
    .line 915
    .line 916
    move-result v2

    .line 917
    if-ge v2, v0, :cond_34

    .line 918
    .line 919
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 920
    .line 921
    .line 922
    move-result v2

    .line 923
    int-to-char v3, v2

    .line 924
    if-eq v3, v9, :cond_33

    .line 925
    .line 926
    if-eq v3, v7, :cond_32

    .line 927
    .line 928
    invoke-static {v1, v2}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 929
    .line 930
    .line 931
    goto :goto_d

    .line 932
    :cond_32
    sget-object v3, Llf0;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 933
    .line 934
    invoke-static {v1, v2, v3}, Llb2;->h(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 935
    .line 936
    .line 937
    move-result-object v8

    .line 938
    goto :goto_d

    .line 939
    :cond_33
    invoke-static {v1, v2}, Llb2;->l(Landroid/os/Parcel;I)I

    .line 940
    .line 941
    .line 942
    move-result v10

    .line 943
    goto :goto_d

    .line 944
    :cond_34
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 945
    .line 946
    .line 947
    new-instance v0, Lbx0;

    .line 948
    .line 949
    invoke-direct {v0, v8, v10}, Lbx0;-><init>(Ljava/util/List;I)V

    .line 950
    .line 951
    .line 952
    return-object v0

    .line 953
    :pswitch_21
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 954
    .line 955
    .line 956
    move-result v0

    .line 957
    move v2, v10

    .line 958
    :goto_e
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 959
    .line 960
    .line 961
    move-result v3

    .line 962
    if-ge v3, v0, :cond_37

    .line 963
    .line 964
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 965
    .line 966
    .line 967
    move-result v3

    .line 968
    int-to-char v4, v3

    .line 969
    if-eq v4, v9, :cond_36

    .line 970
    .line 971
    if-eq v4, v7, :cond_35

    .line 972
    .line 973
    invoke-static {v1, v3}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 974
    .line 975
    .line 976
    goto :goto_e

    .line 977
    :cond_35
    invoke-static {v1, v3}, Llb2;->l(Landroid/os/Parcel;I)I

    .line 978
    .line 979
    .line 980
    move-result v2

    .line 981
    goto :goto_e

    .line 982
    :cond_36
    invoke-static {v1, v3}, Llb2;->j(Landroid/os/Parcel;I)Z

    .line 983
    .line 984
    .line 985
    move-result v10

    .line 986
    goto :goto_e

    .line 987
    :cond_37
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 988
    .line 989
    .line 990
    new-instance v0, Lvf0;

    .line 991
    .line 992
    invoke-direct {v0, v2, v10}, Lvf0;-><init>(IZ)V

    .line 993
    .line 994
    .line 995
    return-object v0

    .line 996
    :pswitch_22
    new-instance v0, Lqu0;

    .line 997
    .line 998
    invoke-direct {v0, v1}, Lqu0;-><init>(Landroid/os/Parcel;)V

    .line 999
    .line 1000
    .line 1001
    return-object v0

    .line 1002
    :pswitch_23
    new-instance v0, Lorg/mozilla/gecko/mozglue/SharedMemory;

    .line 1003
    .line 1004
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 1005
    .line 1006
    .line 1007
    invoke-virtual {v1}, Landroid/os/Parcel;->readFileDescriptor()Landroid/os/ParcelFileDescriptor;

    .line 1008
    .line 1009
    .line 1010
    move-result-object v2

    .line 1011
    iput-object v2, v0, Lorg/mozilla/gecko/mozglue/SharedMemory;->c:Landroid/os/ParcelFileDescriptor;

    .line 1012
    .line 1013
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1014
    .line 1015
    .line 1016
    move-result v2

    .line 1017
    iput v2, v0, Lorg/mozilla/gecko/mozglue/SharedMemory;->j:I

    .line 1018
    .line 1019
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1020
    .line 1021
    .line 1022
    move-result v1

    .line 1023
    iput v1, v0, Lorg/mozilla/gecko/mozglue/SharedMemory;->k:I

    .line 1024
    .line 1025
    return-object v0

    .line 1026
    :pswitch_24
    new-instance v0, Lorg/mozilla/gecko/media/SessionKeyInfo;

    .line 1027
    .line 1028
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 1029
    .line 1030
    .line 1031
    invoke-virtual {v1}, Landroid/os/Parcel;->createByteArray()[B

    .line 1032
    .line 1033
    .line 1034
    move-result-object v2

    .line 1035
    iput-object v2, v0, Lorg/mozilla/gecko/media/SessionKeyInfo;->keyId:[B

    .line 1036
    .line 1037
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1038
    .line 1039
    .line 1040
    move-result v1

    .line 1041
    iput v1, v0, Lorg/mozilla/gecko/media/SessionKeyInfo;->status:I

    .line 1042
    .line 1043
    return-object v0

    .line 1044
    :pswitch_25
    new-instance v0, Lorg/mozilla/gecko/media/SampleBuffer;

    .line 1045
    .line 1046
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 1047
    .line 1048
    .line 1049
    const-class v2, Lorg/mozilla/gecko/media/SampleBuffer;

    .line 1050
    .line 1051
    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    .line 1052
    .line 1053
    .line 1054
    move-result-object v2

    .line 1055
    invoke-virtual {v1, v2}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    .line 1056
    .line 1057
    .line 1058
    move-result-object v1

    .line 1059
    check-cast v1, Lorg/mozilla/gecko/mozglue/SharedMemory;

    .line 1060
    .line 1061
    iput-object v1, v0, Lorg/mozilla/gecko/media/SampleBuffer;->c:Lorg/mozilla/gecko/mozglue/SharedMemory;

    .line 1062
    .line 1063
    return-object v0

    .line 1064
    :pswitch_26
    invoke-static {}, Lorg/mozilla/gecko/media/Sample;->d()Lorg/mozilla/gecko/media/Sample;

    .line 1065
    .line 1066
    .line 1067
    move-result-object v0

    .line 1068
    invoke-virtual {v1}, Landroid/os/Parcel;->readLong()J

    .line 1069
    .line 1070
    .line 1071
    move-result-wide v2

    .line 1072
    iput-wide v2, v0, Lorg/mozilla/gecko/media/Sample;->session:J

    .line 1073
    .line 1074
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1075
    .line 1076
    .line 1077
    move-result v2

    .line 1078
    iput v2, v0, Lorg/mozilla/gecko/media/Sample;->c:I

    .line 1079
    .line 1080
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1081
    .line 1082
    .line 1083
    move-result v10

    .line 1084
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1085
    .line 1086
    .line 1087
    move-result v11

    .line 1088
    invoke-virtual {v1}, Landroid/os/Parcel;->readLong()J

    .line 1089
    .line 1090
    .line 1091
    move-result-wide v12

    .line 1092
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1093
    .line 1094
    .line 1095
    move-result v14

    .line 1096
    iget-object v9, v0, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 1097
    .line 1098
    invoke-virtual/range {v9 .. v14}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    .line 1099
    .line 1100
    .line 1101
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1102
    .line 1103
    .line 1104
    move-result v2

    .line 1105
    if-nez v2, :cond_38

    .line 1106
    .line 1107
    iput-object v8, v0, Lorg/mozilla/gecko/media/Sample;->j:Landroid/media/MediaCodec$CryptoInfo;

    .line 1108
    .line 1109
    goto :goto_f

    .line 1110
    :cond_38
    invoke-virtual {v1}, Landroid/os/Parcel;->createByteArray()[B

    .line 1111
    .line 1112
    .line 1113
    move-result-object v14

    .line 1114
    invoke-virtual {v1}, Landroid/os/Parcel;->createByteArray()[B

    .line 1115
    .line 1116
    .line 1117
    move-result-object v13

    .line 1118
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1119
    .line 1120
    .line 1121
    move-result v15

    .line 1122
    invoke-virtual {v1}, Landroid/os/Parcel;->createIntArray()[I

    .line 1123
    .line 1124
    .line 1125
    move-result-object v11

    .line 1126
    invoke-virtual {v1}, Landroid/os/Parcel;->createIntArray()[I

    .line 1127
    .line 1128
    .line 1129
    move-result-object v12

    .line 1130
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1131
    .line 1132
    .line 1133
    move-result v10

    .line 1134
    iget-object v2, v0, Lorg/mozilla/gecko/media/Sample;->j:Landroid/media/MediaCodec$CryptoInfo;

    .line 1135
    .line 1136
    if-nez v2, :cond_39

    .line 1137
    .line 1138
    new-instance v2, Landroid/media/MediaCodec$CryptoInfo;

    .line 1139
    .line 1140
    invoke-direct {v2}, Landroid/media/MediaCodec$CryptoInfo;-><init>()V

    .line 1141
    .line 1142
    .line 1143
    iput-object v2, v0, Lorg/mozilla/gecko/media/Sample;->j:Landroid/media/MediaCodec$CryptoInfo;

    .line 1144
    .line 1145
    :cond_39
    iget-object v9, v0, Lorg/mozilla/gecko/media/Sample;->j:Landroid/media/MediaCodec$CryptoInfo;

    .line 1146
    .line 1147
    invoke-virtual/range {v9 .. v15}, Landroid/media/MediaCodec$CryptoInfo;->set(I[I[I[B[BI)V

    .line 1148
    .line 1149
    .line 1150
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1151
    .line 1152
    .line 1153
    move-result v2

    .line 1154
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1155
    .line 1156
    .line 1157
    move-result v1

    .line 1158
    iget-object v3, v0, Lorg/mozilla/gecko/media/Sample;->j:Landroid/media/MediaCodec$CryptoInfo;

    .line 1159
    .line 1160
    new-instance v4, Landroid/media/MediaCodec$CryptoInfo$Pattern;

    .line 1161
    .line 1162
    invoke-direct {v4, v2, v1}, Landroid/media/MediaCodec$CryptoInfo$Pattern;-><init>(II)V

    .line 1163
    .line 1164
    .line 1165
    invoke-virtual {v3, v4}, Landroid/media/MediaCodec$CryptoInfo;->setPattern(Landroid/media/MediaCodec$CryptoInfo$Pattern;)V

    .line 1166
    .line 1167
    .line 1168
    :goto_f
    return-object v0

    .line 1169
    :pswitch_27
    new-instance v0, Landroidx/versionedparcelable/ParcelImpl;

    .line 1170
    .line 1171
    invoke-direct {v0, v1}, Landroidx/versionedparcelable/ParcelImpl;-><init>(Landroid/os/Parcel;)V

    .line 1172
    .line 1173
    .line 1174
    return-object v0

    .line 1175
    :pswitch_28
    new-instance v0, Lgh0;

    .line 1176
    .line 1177
    invoke-direct {v0, v1}, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcel;)V

    .line 1178
    .line 1179
    .line 1180
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1181
    .line 1182
    .line 1183
    move-result v1

    .line 1184
    iput v1, v0, Lgh0;->c:I

    .line 1185
    .line 1186
    return-object v0

    .line 1187
    :pswitch_29
    new-instance v0, Lorg/mozilla/gecko/gfx/GeckoSurface;

    .line 1188
    .line 1189
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 1190
    .line 1191
    .line 1192
    iput-boolean v9, v0, Lorg/mozilla/gecko/gfx/GeckoSurface;->m:Z

    .line 1193
    .line 1194
    iput-boolean v10, v0, Lorg/mozilla/gecko/gfx/GeckoSurface;->n:Z

    .line 1195
    .line 1196
    sget-object v2, Landroid/view/Surface;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1197
    .line 1198
    invoke-interface {v2, v1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    .line 1199
    .line 1200
    .line 1201
    move-result-object v2

    .line 1202
    check-cast v2, Landroid/view/Surface;

    .line 1203
    .line 1204
    iput-object v2, v0, Lorg/mozilla/gecko/gfx/GeckoSurface;->c:Landroid/view/Surface;

    .line 1205
    .line 1206
    invoke-virtual {v1}, Landroid/os/Parcel;->readLong()J

    .line 1207
    .line 1208
    .line 1209
    move-result-wide v2

    .line 1210
    iput-wide v2, v0, Lorg/mozilla/gecko/gfx/GeckoSurface;->j:J

    .line 1211
    .line 1212
    invoke-virtual {v1}, Landroid/os/Parcel;->readByte()B

    .line 1213
    .line 1214
    .line 1215
    move-result v2

    .line 1216
    if-ne v2, v9, :cond_3a

    .line 1217
    .line 1218
    move v2, v9

    .line 1219
    goto :goto_10

    .line 1220
    :cond_3a
    move v2, v10

    .line 1221
    :goto_10
    iput-boolean v2, v0, Lorg/mozilla/gecko/gfx/GeckoSurface;->k:Z

    .line 1222
    .line 1223
    invoke-virtual {v1}, Landroid/os/Parcel;->readByte()B

    .line 1224
    .line 1225
    .line 1226
    move-result v1

    .line 1227
    if-ne v1, v9, :cond_3b

    .line 1228
    .line 1229
    goto :goto_11

    .line 1230
    :cond_3b
    move v9, v10

    .line 1231
    :goto_11
    iput-boolean v9, v0, Lorg/mozilla/gecko/gfx/GeckoSurface;->l:Z

    .line 1232
    .line 1233
    return-object v0

    .line 1234
    :pswitch_2a
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1235
    .line 1236
    invoke-direct {v0, v10}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 1237
    .line 1238
    .line 1239
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->x(Landroid/os/Parcel;)V

    .line 1240
    .line 1241
    .line 1242
    return-object v0

    .line 1243
    :pswitch_2b
    new-instance v0, Luw;

    .line 1244
    .line 1245
    invoke-direct {v0, v1}, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcel;)V

    .line 1246
    .line 1247
    .line 1248
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 1249
    .line 1250
    .line 1251
    move-result-object v1

    .line 1252
    iput-object v1, v0, Luw;->c:Ljava/lang/String;

    .line 1253
    .line 1254
    return-object v0

    .line 1255
    :pswitch_2c
    new-instance v0, Lmw;

    .line 1256
    .line 1257
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 1258
    .line 1259
    .line 1260
    new-instance v2, Landroid/media/MediaFormat;

    .line 1261
    .line 1262
    invoke-direct {v2}, Landroid/media/MediaFormat;-><init>()V

    .line 1263
    .line 1264
    .line 1265
    iput-object v2, v0, Lmw;->c:Landroid/media/MediaFormat;

    .line 1266
    .line 1267
    invoke-virtual {v0, v1}, Lmw;->a(Landroid/os/Parcel;)V

    .line 1268
    .line 1269
    .line 1270
    return-object v0

    .line 1271
    :pswitch_2d
    new-instance v0, Lfq;

    .line 1272
    .line 1273
    invoke-direct {v0, v1}, Lfq;-><init>(Landroid/os/Parcel;)V

    .line 1274
    .line 1275
    .line 1276
    return-object v0

    .line 1277
    :pswitch_2e
    new-instance v0, Lgq;

    .line 1278
    .line 1279
    invoke-direct {v0, v1}, Lgq;-><init>(Landroid/os/Parcel;)V

    .line 1280
    .line 1281
    .line 1282
    return-object v0

    .line 1283
    :pswitch_2f
    new-instance v0, Ly5;

    .line 1284
    .line 1285
    invoke-direct {v0, v1}, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcel;)V

    .line 1286
    .line 1287
    .line 1288
    invoke-virtual {v1}, Landroid/os/Parcel;->readByte()B

    .line 1289
    .line 1290
    .line 1291
    move-result v1

    .line 1292
    if-eqz v1, :cond_3c

    .line 1293
    .line 1294
    goto :goto_12

    .line 1295
    :cond_3c
    move v9, v10

    .line 1296
    :goto_12
    iput-boolean v9, v0, Ly5;->c:Z

    .line 1297
    .line 1298
    return-object v0

    .line 1299
    :pswitch_30
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1300
    .line 1301
    .line 1302
    move-result v0

    .line 1303
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1304
    .line 1305
    .line 1306
    move-result v2

    .line 1307
    const v3, -0xc2a5d3a

    .line 1308
    .line 1309
    .line 1310
    if-ne v2, v3, :cond_40

    .line 1311
    .line 1312
    invoke-static {v1}, Llb2;->q(Landroid/os/Parcel;)I

    .line 1313
    .line 1314
    .line 1315
    move-result v0

    .line 1316
    :goto_13
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1317
    .line 1318
    .line 1319
    move-result v2

    .line 1320
    if-ge v2, v0, :cond_3f

    .line 1321
    .line 1322
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1323
    .line 1324
    .line 1325
    move-result v2

    .line 1326
    int-to-char v3, v2

    .line 1327
    if-eq v3, v9, :cond_3e

    .line 1328
    .line 1329
    if-eq v3, v7, :cond_3d

    .line 1330
    .line 1331
    invoke-static {v1, v2}, Llb2;->p(Landroid/os/Parcel;I)V

    .line 1332
    .line 1333
    .line 1334
    goto :goto_13

    .line 1335
    :cond_3d
    invoke-static {v1, v2}, Llb2;->j(Landroid/os/Parcel;I)Z

    .line 1336
    .line 1337
    .line 1338
    move-result v10

    .line 1339
    goto :goto_13

    .line 1340
    :cond_3e
    sget-object v3, Lei;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1341
    .line 1342
    invoke-static {v1, v2, v3}, Llb2;->e(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1343
    .line 1344
    .line 1345
    move-result-object v2

    .line 1346
    move-object v8, v2

    .line 1347
    check-cast v8, Lei;

    .line 1348
    .line 1349
    goto :goto_13

    .line 1350
    :cond_3f
    invoke-static {v1, v0}, Llb2;->i(Landroid/os/Parcel;I)V

    .line 1351
    .line 1352
    .line 1353
    new-instance v0, Lo4;

    .line 1354
    .line 1355
    invoke-direct {v0, v8, v10}, Lo4;-><init>(Lei;Z)V

    .line 1356
    .line 1357
    .line 1358
    goto :goto_14

    .line 1359
    :cond_40
    add-int/lit8 v0, v0, -0x4

    .line 1360
    .line 1361
    invoke-virtual {v1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 1362
    .line 1363
    .line 1364
    sget-object v0, Lo4;->l:Lo4;

    .line 1365
    .line 1366
    :goto_14
    return-object v0

    .line 1367
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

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
    .line 1418
    .line 1419
    .line 1420
    .line 1421
    .line 1422
    .line 1423
    .line 1424
    .line 1425
    .line 1426
    .line 1427
    .line 1428
    .line 1429
    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
    .end packed-switch

    .line 1430
    .line 1431
    .line 1432
    .line 1433
    .line 1434
    .line 1435
    .line 1436
    .line 1437
    .line 1438
    .line 1439
    .line 1440
    .line 1441
    .line 1442
    .line 1443
    .line 1444
    .line 1445
    .line 1446
    .line 1447
    .line 1448
    .line 1449
    .line 1450
    .line 1451
    :pswitch_data_2
    .packed-switch 0x2
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
    .end packed-switch
.end method

.method public final newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 1
    iget p0, p0, Lfq1;->a:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    new-array p0, p1, [Lfk1;

    .line 7
    .line 8
    return-object p0

    .line 9
    :pswitch_0
    new-array p0, p1, [Lx71;

    .line 10
    .line 11
    return-object p0

    .line 12
    :pswitch_1
    new-array p0, p1, [Lw71;

    .line 13
    .line 14
    return-object p0

    .line 15
    :pswitch_2
    new-array p0, p1, [Lv71;

    .line 16
    .line 17
    return-object p0

    .line 18
    :pswitch_3
    new-array p0, p1, [Llf0;

    .line 19
    .line 20
    return-object p0

    .line 21
    :pswitch_4
    new-array p0, p1, [Lo71;

    .line 22
    .line 23
    return-object p0

    .line 24
    :pswitch_5
    new-array p0, p1, [Ln71;

    .line 25
    .line 26
    return-object p0

    .line 27
    :pswitch_6
    new-array p0, p1, [Lk71;

    .line 28
    .line 29
    return-object p0

    .line 30
    :pswitch_7
    new-array p0, p1, [Ll4;

    .line 31
    .line 32
    return-object p0

    .line 33
    :pswitch_8
    new-array p0, p1, [Lxf0;

    .line 34
    .line 35
    return-object p0

    .line 36
    :pswitch_9
    new-array p0, p1, [Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    .line 37
    .line 38
    return-object p0

    .line 39
    :pswitch_a
    new-array p0, p1, [Ln61;

    .line 40
    .line 41
    return-object p0

    .line 42
    :pswitch_b
    new-array p0, p1, [Lwf0;

    .line 43
    .line 44
    return-object p0

    .line 45
    :pswitch_c
    new-array p0, p1, [Lbx0;

    .line 46
    .line 47
    return-object p0

    .line 48
    :pswitch_d
    new-array p0, p1, [Lvf0;

    .line 49
    .line 50
    return-object p0

    .line 51
    :pswitch_e
    new-array p0, p1, [Lqu0;

    .line 52
    .line 53
    return-object p0

    .line 54
    :pswitch_f
    new-array p0, p1, [Lorg/mozilla/gecko/mozglue/SharedMemory;

    .line 55
    .line 56
    return-object p0

    .line 57
    :pswitch_10
    new-array p0, p1, [Lorg/mozilla/gecko/media/SessionKeyInfo;

    .line 58
    .line 59
    return-object p0

    .line 60
    :pswitch_11
    new-array p0, p1, [Lorg/mozilla/gecko/media/SampleBuffer;

    .line 61
    .line 62
    return-object p0

    .line 63
    :pswitch_12
    new-array p0, p1, [Lorg/mozilla/gecko/media/Sample;

    .line 64
    .line 65
    return-object p0

    .line 66
    :pswitch_13
    new-array p0, p1, [Landroidx/versionedparcelable/ParcelImpl;

    .line 67
    .line 68
    return-object p0

    .line 69
    :pswitch_14
    new-array p0, p1, [Lgh0;

    .line 70
    .line 71
    return-object p0

    .line 72
    :pswitch_15
    new-array p0, p1, [Lorg/mozilla/gecko/gfx/GeckoSurface;

    .line 73
    .line 74
    return-object p0

    .line 75
    :pswitch_16
    new-array p0, p1, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 76
    .line 77
    return-object p0

    .line 78
    :pswitch_17
    new-array p0, p1, [Luw;

    .line 79
    .line 80
    return-object p0

    .line 81
    :pswitch_18
    new-array p0, p1, [Lmw;

    .line 82
    .line 83
    return-object p0

    .line 84
    :pswitch_19
    new-array p0, p1, [Lfq;

    .line 85
    .line 86
    return-object p0

    .line 87
    :pswitch_1a
    new-array p0, p1, [Lgq;

    .line 88
    .line 89
    return-object p0

    .line 90
    :pswitch_1b
    new-array p0, p1, [Ly5;

    .line 91
    .line 92
    return-object p0

    .line 93
    :pswitch_1c
    new-array p0, p1, [Lo4;

    .line 94
    .line 95
    return-object p0

    .line 96
    nop

    .line 97
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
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
