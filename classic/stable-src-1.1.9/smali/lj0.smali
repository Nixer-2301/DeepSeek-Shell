.class public final Llj0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lll0;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lpj0;


# direct methods
.method public synthetic constructor <init>(Lpj0;I)V
    .locals 0

    .line 1
    iput p2, p0, Llj0;->a:I

    .line 2
    .line 3
    iput-object p1, p0, Llj0;->b:Lpj0;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final a()Let;
    .locals 24

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Llj0;->a:I

    .line 4
    .line 5
    const-string v2, "expected <block end>, but found \'"

    .line 6
    .line 7
    const-string v4, "\'"

    .line 8
    .line 9
    const/16 v5, 0xa

    .line 10
    .line 11
    const/16 v6, 0x9

    .line 12
    .line 13
    const/16 v7, 0xf

    .line 14
    .line 15
    const/16 v9, 0xd

    .line 16
    .line 17
    const/16 v10, 0x14

    .line 18
    .line 19
    const/16 v11, 0x8

    .line 20
    .line 21
    const/4 v12, 0x7

    .line 22
    const/16 v13, 0x11

    .line 23
    .line 24
    const/4 v14, 0x3

    .line 25
    const/4 v15, 0x2

    .line 26
    const/16 v16, 0x16

    .line 27
    .line 28
    const/16 v17, 0x4

    .line 29
    .line 30
    const/4 v8, 0x0

    .line 31
    const/4 v3, 0x1

    .line 32
    iget-object v0, v0, Llj0;->b:Lpj0;

    .line 33
    .line 34
    packed-switch v1, :pswitch_data_0

    .line 35
    .line 36
    .line 37
    iget-object v1, v0, Lpj0;->a:Luq0;

    .line 38
    .line 39
    invoke-virtual {v1}, Luq0;->j()Lgy0;

    .line 40
    .line 41
    .line 42
    move-result-object v1

    .line 43
    check-cast v1, Lsu0;

    .line 44
    .line 45
    new-instance v2, Ltp;

    .line 46
    .line 47
    iget-object v3, v1, Lgy0;->a:Lpb0;

    .line 48
    .line 49
    iget-object v1, v1, Lgy0;->b:Lpb0;

    .line 50
    .line 51
    invoke-direct {v2, v3, v1, v14}, Ltp;-><init>(Lpb0;Lpb0;I)V

    .line 52
    .line 53
    .line 54
    new-instance v1, Llj0;

    .line 55
    .line 56
    invoke-direct {v1, v0, v13}, Llj0;-><init>(Lpj0;I)V

    .line 57
    .line 58
    .line 59
    iput-object v1, v0, Lpj0;->e:Lll0;

    .line 60
    .line 61
    return-object v2

    .line 62
    :pswitch_0
    iget-object v1, v0, Lpj0;->a:Luq0;

    .line 63
    .line 64
    iget-object v2, v0, Lpj0;->a:Luq0;

    .line 65
    .line 66
    filled-new-array/range {v16 .. v16}, [I

    .line 67
    .line 68
    .line 69
    move-result-object v4

    .line 70
    invoke-virtual {v1, v4}, Luq0;->c([I)Z

    .line 71
    .line 72
    .line 73
    move-result v1

    .line 74
    if-eqz v1, :cond_0

    .line 75
    .line 76
    new-instance v1, Llj0;

    .line 77
    .line 78
    const/16 v3, 0x12

    .line 79
    .line 80
    invoke-direct {v1, v0, v3}, Llj0;-><init>(Lpj0;I)V

    .line 81
    .line 82
    .line 83
    iput-object v1, v0, Lpj0;->e:Lll0;

    .line 84
    .line 85
    invoke-virtual {v2}, Luq0;->j()Lgy0;

    .line 86
    .line 87
    .line 88
    move-result-object v1

    .line 89
    check-cast v1, Lxh;

    .line 90
    .line 91
    invoke-static {v0, v1}, Lpj0;->b(Lpj0;Lxh;)Lth;

    .line 92
    .line 93
    .line 94
    move-result-object v0

    .line 95
    goto :goto_0

    .line 96
    :cond_0
    filled-new-array/range {v17 .. v17}, [I

    .line 97
    .line 98
    .line 99
    move-result-object v1

    .line 100
    invoke-virtual {v2, v1}, Luq0;->c([I)Z

    .line 101
    .line 102
    .line 103
    move-result v1

    .line 104
    if-eqz v1, :cond_1

    .line 105
    .line 106
    invoke-virtual {v2}, Luq0;->j()Lgy0;

    .line 107
    .line 108
    .line 109
    move-result-object v1

    .line 110
    check-cast v1, Lkd;

    .line 111
    .line 112
    new-instance v2, Lnj0;

    .line 113
    .line 114
    invoke-direct {v2, v0, v1, v3}, Lnj0;-><init>(Lpj0;Lkd;I)V

    .line 115
    .line 116
    .line 117
    invoke-virtual {v2}, Lnj0;->a()Let;

    .line 118
    .line 119
    .line 120
    move-result-object v0

    .line 121
    goto :goto_0

    .line 122
    :cond_1
    invoke-virtual {v2}, Luq0;->l()Lgy0;

    .line 123
    .line 124
    .line 125
    move-result-object v1

    .line 126
    new-instance v2, Lkb0;

    .line 127
    .line 128
    iget-object v4, v1, Lgy0;->a:Lpb0;

    .line 129
    .line 130
    iget-object v1, v1, Lgy0;->b:Lpb0;

    .line 131
    .line 132
    invoke-direct {v2, v4, v1, v3}, Lkb0;-><init>(Lpb0;Lpb0;I)V

    .line 133
    .line 134
    .line 135
    iget-object v1, v0, Lpj0;->c:Ly31;

    .line 136
    .line 137
    invoke-virtual {v1}, Ly31;->o()Ljava/lang/Object;

    .line 138
    .line 139
    .line 140
    move-result-object v1

    .line 141
    check-cast v1, Lll0;

    .line 142
    .line 143
    iput-object v1, v0, Lpj0;->e:Lll0;

    .line 144
    .line 145
    move-object v0, v2

    .line 146
    :goto_0
    return-object v0

    .line 147
    :pswitch_1
    iget-object v1, v0, Lpj0;->a:Luq0;

    .line 148
    .line 149
    filled-new-array/range {v16 .. v16}, [I

    .line 150
    .line 151
    .line 152
    move-result-object v2

    .line 153
    invoke-virtual {v1, v2}, Luq0;->c([I)Z

    .line 154
    .line 155
    .line 156
    move-result v2

    .line 157
    if-eqz v2, :cond_2

    .line 158
    .line 159
    new-instance v2, Llj0;

    .line 160
    .line 161
    invoke-direct {v2, v0, v13}, Llj0;-><init>(Lpj0;I)V

    .line 162
    .line 163
    .line 164
    iput-object v2, v0, Lpj0;->e:Lll0;

    .line 165
    .line 166
    invoke-virtual {v1}, Luq0;->j()Lgy0;

    .line 167
    .line 168
    .line 169
    move-result-object v1

    .line 170
    check-cast v1, Lxh;

    .line 171
    .line 172
    invoke-static {v0, v1}, Lpj0;->b(Lpj0;Lxh;)Lth;

    .line 173
    .line 174
    .line 175
    move-result-object v0

    .line 176
    goto :goto_1

    .line 177
    :cond_2
    filled-new-array {v12, v6, v13}, [I

    .line 178
    .line 179
    .line 180
    move-result-object v2

    .line 181
    invoke-virtual {v1, v2}, Luq0;->c([I)Z

    .line 182
    .line 183
    .line 184
    move-result v2

    .line 185
    if-nez v2, :cond_3

    .line 186
    .line 187
    invoke-virtual {v1}, Luq0;->l()Lgy0;

    .line 188
    .line 189
    .line 190
    move-result-object v1

    .line 191
    iget-object v1, v1, Lgy0;->a:Lpb0;

    .line 192
    .line 193
    new-instance v2, Ltp;

    .line 194
    .line 195
    invoke-direct {v2, v1, v1, v3}, Ltp;-><init>(Lpb0;Lpb0;I)V

    .line 196
    .line 197
    .line 198
    iget-object v1, v0, Lpj0;->c:Ly31;

    .line 199
    .line 200
    new-instance v3, Llj0;

    .line 201
    .line 202
    invoke-direct {v3, v0, v12}, Llj0;-><init>(Lpj0;I)V

    .line 203
    .line 204
    .line 205
    invoke-virtual {v1, v3}, Ly31;->p(Ljava/lang/Object;)V

    .line 206
    .line 207
    .line 208
    new-instance v1, Llj0;

    .line 209
    .line 210
    invoke-direct {v1, v0, v14}, Llj0;-><init>(Lpj0;I)V

    .line 211
    .line 212
    .line 213
    iput-object v1, v0, Lpj0;->e:Lll0;

    .line 214
    .line 215
    move-object v0, v2

    .line 216
    goto :goto_1

    .line 217
    :cond_3
    new-instance v1, Llj0;

    .line 218
    .line 219
    invoke-direct {v1, v0, v11}, Llj0;-><init>(Lpj0;I)V

    .line 220
    .line 221
    .line 222
    invoke-virtual {v1}, Llj0;->a()Let;

    .line 223
    .line 224
    .line 225
    move-result-object v0

    .line 226
    :goto_1
    return-object v0

    .line 227
    :pswitch_2
    iget-object v1, v0, Lpj0;->a:Luq0;

    .line 228
    .line 229
    invoke-virtual {v1}, Luq0;->j()Lgy0;

    .line 230
    .line 231
    .line 232
    move-result-object v1

    .line 233
    iget-object v2, v0, Lpj0;->d:Ly31;

    .line 234
    .line 235
    iget-object v1, v1, Lgy0;->a:Lpb0;

    .line 236
    .line 237
    invoke-virtual {v2, v1}, Ly31;->p(Ljava/lang/Object;)V

    .line 238
    .line 239
    .line 240
    new-instance v1, Loj0;

    .line 241
    .line 242
    invoke-direct {v1, v0, v3, v3}, Loj0;-><init>(Lpj0;ZI)V

    .line 243
    .line 244
    .line 245
    invoke-virtual {v1}, Loj0;->a()Let;

    .line 246
    .line 247
    .line 248
    move-result-object v0

    .line 249
    return-object v0

    .line 250
    :pswitch_3
    iget-object v1, v0, Lpj0;->a:Luq0;

    .line 251
    .line 252
    filled-new-array {v10}, [I

    .line 253
    .line 254
    .line 255
    move-result-object v2

    .line 256
    invoke-virtual {v1, v2}, Luq0;->c([I)Z

    .line 257
    .line 258
    .line 259
    move-result v2

    .line 260
    if-eqz v2, :cond_5

    .line 261
    .line 262
    invoke-virtual {v1}, Luq0;->j()Lgy0;

    .line 263
    .line 264
    .line 265
    move-result-object v2

    .line 266
    filled-new-array {v5, v9}, [I

    .line 267
    .line 268
    .line 269
    move-result-object v3

    .line 270
    invoke-virtual {v1, v3}, Luq0;->c([I)Z

    .line 271
    .line 272
    .line 273
    move-result v1

    .line 274
    if-nez v1, :cond_4

    .line 275
    .line 276
    iget-object v1, v0, Lpj0;->c:Ly31;

    .line 277
    .line 278
    new-instance v2, Llj0;

    .line 279
    .line 280
    invoke-direct {v2, v0, v9}, Llj0;-><init>(Lpj0;I)V

    .line 281
    .line 282
    .line 283
    invoke-virtual {v1, v2}, Ly31;->p(Ljava/lang/Object;)V

    .line 284
    .line 285
    .line 286
    invoke-virtual {v0, v8, v8}, Lpj0;->e(ZZ)Lqh0;

    .line 287
    .line 288
    .line 289
    move-result-object v0

    .line 290
    goto :goto_2

    .line 291
    :cond_4
    new-instance v1, Llj0;

    .line 292
    .line 293
    invoke-direct {v1, v0, v9}, Llj0;-><init>(Lpj0;I)V

    .line 294
    .line 295
    .line 296
    iput-object v1, v0, Lpj0;->e:Lll0;

    .line 297
    .line 298
    iget-object v1, v2, Lgy0;->b:Lpb0;

    .line 299
    .line 300
    invoke-static {v0, v1}, Lpj0;->a(Lpj0;Lpb0;)Lqq0;

    .line 301
    .line 302
    .line 303
    move-result-object v0

    .line 304
    goto :goto_2

    .line 305
    :cond_5
    new-instance v2, Llj0;

    .line 306
    .line 307
    invoke-direct {v2, v0, v9}, Llj0;-><init>(Lpj0;I)V

    .line 308
    .line 309
    .line 310
    iput-object v2, v0, Lpj0;->e:Lll0;

    .line 311
    .line 312
    invoke-virtual {v1}, Luq0;->l()Lgy0;

    .line 313
    .line 314
    .line 315
    move-result-object v1

    .line 316
    iget-object v1, v1, Lgy0;->a:Lpb0;

    .line 317
    .line 318
    invoke-static {v0, v1}, Lpj0;->a(Lpj0;Lpb0;)Lqq0;

    .line 319
    .line 320
    .line 321
    move-result-object v0

    .line 322
    :goto_2
    return-object v0

    .line 323
    :pswitch_4
    iget-object v1, v0, Lpj0;->a:Luq0;

    .line 324
    .line 325
    invoke-virtual {v1}, Luq0;->j()Lgy0;

    .line 326
    .line 327
    .line 328
    move-result-object v2

    .line 329
    filled-new-array {v10, v5, v9}, [I

    .line 330
    .line 331
    .line 332
    move-result-object v3

    .line 333
    invoke-virtual {v1, v3}, Luq0;->c([I)Z

    .line 334
    .line 335
    .line 336
    move-result v1

    .line 337
    if-nez v1, :cond_6

    .line 338
    .line 339
    iget-object v1, v0, Lpj0;->c:Ly31;

    .line 340
    .line 341
    new-instance v2, Llj0;

    .line 342
    .line 343
    invoke-direct {v2, v0, v7}, Llj0;-><init>(Lpj0;I)V

    .line 344
    .line 345
    .line 346
    invoke-virtual {v1, v2}, Ly31;->p(Ljava/lang/Object;)V

    .line 347
    .line 348
    .line 349
    invoke-virtual {v0, v8, v8}, Lpj0;->e(ZZ)Lqh0;

    .line 350
    .line 351
    .line 352
    move-result-object v0

    .line 353
    goto :goto_3

    .line 354
    :cond_6
    new-instance v1, Llj0;

    .line 355
    .line 356
    invoke-direct {v1, v0, v7}, Llj0;-><init>(Lpj0;I)V

    .line 357
    .line 358
    .line 359
    iput-object v1, v0, Lpj0;->e:Lll0;

    .line 360
    .line 361
    iget-object v1, v2, Lgy0;->b:Lpb0;

    .line 362
    .line 363
    invoke-static {v0, v1}, Lpj0;->a(Lpj0;Lpb0;)Lqq0;

    .line 364
    .line 365
    .line 366
    move-result-object v0

    .line 367
    :goto_3
    return-object v0

    .line 368
    :pswitch_5
    new-instance v1, Loj0;

    .line 369
    .line 370
    invoke-direct {v1, v0, v8, v3}, Loj0;-><init>(Lpj0;ZI)V

    .line 371
    .line 372
    .line 373
    iput-object v1, v0, Lpj0;->e:Lll0;

    .line 374
    .line 375
    iget-object v0, v0, Lpj0;->a:Luq0;

    .line 376
    .line 377
    invoke-virtual {v0}, Luq0;->l()Lgy0;

    .line 378
    .line 379
    .line 380
    move-result-object v0

    .line 381
    new-instance v1, Lkb0;

    .line 382
    .line 383
    iget-object v2, v0, Lgy0;->a:Lpb0;

    .line 384
    .line 385
    iget-object v0, v0, Lgy0;->b:Lpb0;

    .line 386
    .line 387
    invoke-direct {v1, v2, v0, v8}, Lkb0;-><init>(Lpb0;Lpb0;I)V

    .line 388
    .line 389
    .line 390
    return-object v1

    .line 391
    :pswitch_6
    iget-object v1, v0, Lpj0;->a:Luq0;

    .line 392
    .line 393
    filled-new-array {v10}, [I

    .line 394
    .line 395
    .line 396
    move-result-object v2

    .line 397
    invoke-virtual {v1, v2}, Luq0;->c([I)Z

    .line 398
    .line 399
    .line 400
    move-result v2

    .line 401
    if-eqz v2, :cond_8

    .line 402
    .line 403
    invoke-virtual {v1}, Luq0;->j()Lgy0;

    .line 404
    .line 405
    .line 406
    move-result-object v2

    .line 407
    const/16 v3, 0xb

    .line 408
    .line 409
    filled-new-array {v5, v3}, [I

    .line 410
    .line 411
    .line 412
    move-result-object v3

    .line 413
    invoke-virtual {v1, v3}, Luq0;->c([I)Z

    .line 414
    .line 415
    .line 416
    move-result v1

    .line 417
    if-nez v1, :cond_7

    .line 418
    .line 419
    iget-object v1, v0, Lpj0;->c:Ly31;

    .line 420
    .line 421
    new-instance v2, Loj0;

    .line 422
    .line 423
    invoke-direct {v2, v0, v8, v8}, Loj0;-><init>(Lpj0;ZI)V

    .line 424
    .line 425
    .line 426
    invoke-virtual {v1, v2}, Ly31;->p(Ljava/lang/Object;)V

    .line 427
    .line 428
    .line 429
    invoke-virtual {v0, v8, v8}, Lpj0;->e(ZZ)Lqh0;

    .line 430
    .line 431
    .line 432
    move-result-object v0

    .line 433
    goto :goto_4

    .line 434
    :cond_7
    new-instance v1, Loj0;

    .line 435
    .line 436
    invoke-direct {v1, v0, v8, v8}, Loj0;-><init>(Lpj0;ZI)V

    .line 437
    .line 438
    .line 439
    iput-object v1, v0, Lpj0;->e:Lll0;

    .line 440
    .line 441
    iget-object v1, v2, Lgy0;->b:Lpb0;

    .line 442
    .line 443
    invoke-static {v0, v1}, Lpj0;->a(Lpj0;Lpb0;)Lqq0;

    .line 444
    .line 445
    .line 446
    move-result-object v0

    .line 447
    goto :goto_4

    .line 448
    :cond_8
    new-instance v2, Loj0;

    .line 449
    .line 450
    invoke-direct {v2, v0, v8, v8}, Loj0;-><init>(Lpj0;ZI)V

    .line 451
    .line 452
    .line 453
    iput-object v2, v0, Lpj0;->e:Lll0;

    .line 454
    .line 455
    invoke-virtual {v1}, Luq0;->l()Lgy0;

    .line 456
    .line 457
    .line 458
    move-result-object v1

    .line 459
    iget-object v1, v1, Lgy0;->a:Lpb0;

    .line 460
    .line 461
    invoke-static {v0, v1}, Lpj0;->a(Lpj0;Lpb0;)Lqq0;

    .line 462
    .line 463
    .line 464
    move-result-object v0

    .line 465
    :goto_4
    return-object v0

    .line 466
    :pswitch_7
    iget-object v1, v0, Lpj0;->a:Luq0;

    .line 467
    .line 468
    invoke-virtual {v1}, Luq0;->j()Lgy0;

    .line 469
    .line 470
    .line 471
    move-result-object v1

    .line 472
    iget-object v2, v0, Lpj0;->d:Ly31;

    .line 473
    .line 474
    iget-object v1, v1, Lgy0;->a:Lpb0;

    .line 475
    .line 476
    invoke-virtual {v2, v1}, Ly31;->p(Ljava/lang/Object;)V

    .line 477
    .line 478
    .line 479
    new-instance v1, Loj0;

    .line 480
    .line 481
    invoke-direct {v1, v0, v3, v8}, Loj0;-><init>(Lpj0;ZI)V

    .line 482
    .line 483
    .line 484
    invoke-virtual {v1}, Loj0;->a()Let;

    .line 485
    .line 486
    .line 487
    move-result-object v0

    .line 488
    return-object v0

    .line 489
    :pswitch_8
    new-instance v1, Loj0;

    .line 490
    .line 491
    invoke-direct {v1, v0, v8, v8}, Loj0;-><init>(Lpj0;ZI)V

    .line 492
    .line 493
    .line 494
    iput-object v1, v0, Lpj0;->e:Lll0;

    .line 495
    .line 496
    iget-object v1, v0, Lpj0;->a:Luq0;

    .line 497
    .line 498
    invoke-virtual {v1}, Luq0;->l()Lgy0;

    .line 499
    .line 500
    .line 501
    move-result-object v1

    .line 502
    iget-object v1, v1, Lgy0;->a:Lpb0;

    .line 503
    .line 504
    invoke-static {v0, v1}, Lpj0;->a(Lpj0;Lpb0;)Lqq0;

    .line 505
    .line 506
    .line 507
    move-result-object v0

    .line 508
    return-object v0

    .line 509
    :pswitch_9
    iget-object v1, v0, Lpj0;->a:Luq0;

    .line 510
    .line 511
    invoke-virtual {v1}, Luq0;->j()Lgy0;

    .line 512
    .line 513
    .line 514
    move-result-object v2

    .line 515
    check-cast v2, Lxh;

    .line 516
    .line 517
    invoke-static {v0, v2}, Lpj0;->b(Lpj0;Lxh;)Lth;

    .line 518
    .line 519
    .line 520
    move-result-object v2

    .line 521
    filled-new-array/range {v16 .. v16}, [I

    .line 522
    .line 523
    .line 524
    move-result-object v3

    .line 525
    invoke-virtual {v1, v3}, Luq0;->c([I)Z

    .line 526
    .line 527
    .line 528
    move-result v1

    .line 529
    if-nez v1, :cond_9

    .line 530
    .line 531
    iget-object v1, v0, Lpj0;->c:Ly31;

    .line 532
    .line 533
    invoke-virtual {v1}, Ly31;->o()Ljava/lang/Object;

    .line 534
    .line 535
    .line 536
    move-result-object v1

    .line 537
    check-cast v1, Lll0;

    .line 538
    .line 539
    iput-object v1, v0, Lpj0;->e:Lll0;

    .line 540
    .line 541
    :cond_9
    return-object v2

    .line 542
    :pswitch_a
    iget-object v1, v0, Lpj0;->d:Ly31;

    .line 543
    .line 544
    iget-object v2, v0, Lpj0;->c:Ly31;

    .line 545
    .line 546
    iget-object v5, v0, Lpj0;->a:Luq0;

    .line 547
    .line 548
    :goto_5
    filled-new-array {v11}, [I

    .line 549
    .line 550
    .line 551
    move-result-object v7

    .line 552
    invoke-virtual {v5, v7}, Luq0;->c([I)Z

    .line 553
    .line 554
    .line 555
    move-result v7

    .line 556
    if-eqz v7, :cond_a

    .line 557
    .line 558
    invoke-virtual {v5}, Luq0;->j()Lgy0;

    .line 559
    .line 560
    .line 561
    goto :goto_5

    .line 562
    :cond_a
    filled-new-array {v13}, [I

    .line 563
    .line 564
    .line 565
    move-result-object v7

    .line 566
    invoke-virtual {v5, v7}, Luq0;->c([I)Z

    .line 567
    .line 568
    .line 569
    move-result v7

    .line 570
    const/4 v9, 0x0

    .line 571
    if-nez v7, :cond_19

    .line 572
    .line 573
    iget-object v7, v5, Luq0;->a:Lru0;

    .line 574
    .line 575
    iput v8, v7, Lru0;->g:I

    .line 576
    .line 577
    invoke-virtual {v5}, Luq0;->l()Lgy0;

    .line 578
    .line 579
    .line 580
    move-result-object v7

    .line 581
    iget-object v7, v7, Lgy0;->a:Lpb0;

    .line 582
    .line 583
    new-instance v10, Ljava/util/HashMap;

    .line 584
    .line 585
    iget-object v11, v0, Lpj0;->f:Lqz0;

    .line 586
    .line 587
    iget-object v11, v11, Lqz0;->k:Ljava/lang/Object;

    .line 588
    .line 589
    check-cast v11, Ljava/util/HashMap;

    .line 590
    .line 591
    invoke-direct {v10, v11}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 592
    .line 593
    .line 594
    sget-object v11, Lpj0;->g:Ljava/util/HashMap;

    .line 595
    .line 596
    invoke-virtual {v11}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    .line 597
    .line 598
    .line 599
    move-result-object v14

    .line 600
    invoke-interface {v14}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 601
    .line 602
    .line 603
    move-result-object v14

    .line 604
    :goto_6
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    .line 605
    .line 606
    .line 607
    move-result v17

    .line 608
    if-eqz v17, :cond_b

    .line 609
    .line 610
    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 611
    .line 612
    .line 613
    move-result-object v17

    .line 614
    move/from16 v18, v6

    .line 615
    .line 616
    move-object/from16 v6, v17

    .line 617
    .line 618
    check-cast v6, Ljava/lang/String;

    .line 619
    .line 620
    invoke-virtual {v10, v6}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 621
    .line 622
    .line 623
    move/from16 v6, v18

    .line 624
    .line 625
    goto :goto_6

    .line 626
    :cond_b
    move/from16 v18, v6

    .line 627
    .line 628
    new-instance v6, Lqz0;

    .line 629
    .line 630
    invoke-direct {v6, v15, v9, v10}, Lqz0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 631
    .line 632
    .line 633
    iput-object v6, v0, Lpj0;->f:Lqz0;

    .line 634
    .line 635
    :goto_7
    filled-new-array {v12}, [I

    .line 636
    .line 637
    .line 638
    move-result-object v6

    .line 639
    invoke-virtual {v5, v6}, Luq0;->c([I)Z

    .line 640
    .line 641
    .line 642
    move-result v6

    .line 643
    if-eqz v6, :cond_12

    .line 644
    .line 645
    invoke-virtual {v5}, Luq0;->j()Lgy0;

    .line 646
    .line 647
    .line 648
    move-result-object v6

    .line 649
    check-cast v6, Lop;

    .line 650
    .line 651
    iget-object v14, v6, Lop;->c:Ljava/lang/String;

    .line 652
    .line 653
    move-object/from16 v19, v9

    .line 654
    .line 655
    iget-object v9, v6, Lop;->d:Ljava/util/List;

    .line 656
    .line 657
    move/from16 v20, v13

    .line 658
    .line 659
    iget-object v13, v6, Lgy0;->a:Lpb0;

    .line 660
    .line 661
    const-string v12, "YAML"

    .line 662
    .line 663
    invoke-virtual {v14, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 664
    .line 665
    .line 666
    move-result v12

    .line 667
    if-eqz v12, :cond_f

    .line 668
    .line 669
    iget-object v6, v0, Lpj0;->f:Lqz0;

    .line 670
    .line 671
    iget-object v6, v6, Lqz0;->j:Ljava/lang/Object;

    .line 672
    .line 673
    check-cast v6, Lwq;

    .line 674
    .line 675
    if-nez v6, :cond_e

    .line 676
    .line 677
    invoke-interface {v9, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 678
    .line 679
    .line 680
    move-result-object v6

    .line 681
    check-cast v6, Ljava/lang/Integer;

    .line 682
    .line 683
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    .line 684
    .line 685
    .line 686
    move-result v6

    .line 687
    if-ne v6, v3, :cond_d

    .line 688
    .line 689
    invoke-interface {v9, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 690
    .line 691
    .line 692
    move-result-object v6

    .line 693
    check-cast v6, Ljava/lang/Integer;

    .line 694
    .line 695
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    .line 696
    .line 697
    .line 698
    move-result v6

    .line 699
    if-nez v6, :cond_c

    .line 700
    .line 701
    new-instance v6, Lqz0;

    .line 702
    .line 703
    sget-object v9, Lwq;->j:Lwq;

    .line 704
    .line 705
    invoke-direct {v6, v15, v9, v10}, Lqz0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 706
    .line 707
    .line 708
    iput-object v6, v0, Lpj0;->f:Lqz0;

    .line 709
    .line 710
    goto :goto_8

    .line 711
    :cond_c
    new-instance v6, Lqz0;

    .line 712
    .line 713
    sget-object v9, Lwq;->k:Lwq;

    .line 714
    .line 715
    invoke-direct {v6, v15, v9, v10}, Lqz0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 716
    .line 717
    .line 718
    iput-object v6, v0, Lpj0;->f:Lqz0;

    .line 719
    .line 720
    goto :goto_8

    .line 721
    :cond_d
    new-instance v18, Ljj0;

    .line 722
    .line 723
    const-string v21, "found incompatible YAML document (version 1.* is required)"

    .line 724
    .line 725
    const/16 v23, 0x0

    .line 726
    .line 727
    move-object/from16 v20, v19

    .line 728
    .line 729
    move-object/from16 v22, v13

    .line 730
    .line 731
    invoke-direct/range {v18 .. v23}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 732
    .line 733
    .line 734
    throw v18

    .line 735
    :cond_e
    move-object/from16 v22, v13

    .line 736
    .line 737
    new-instance v18, Ljj0;

    .line 738
    .line 739
    const-string v21, "found duplicate YAML directive"

    .line 740
    .line 741
    const/16 v23, 0x0

    .line 742
    .line 743
    move-object/from16 v20, v19

    .line 744
    .line 745
    invoke-direct/range {v18 .. v23}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 746
    .line 747
    .line 748
    throw v18

    .line 749
    :cond_f
    move-object/from16 v22, v13

    .line 750
    .line 751
    iget-object v6, v6, Lop;->c:Ljava/lang/String;

    .line 752
    .line 753
    const-string v12, "TAG"

    .line 754
    .line 755
    invoke-virtual {v6, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 756
    .line 757
    .line 758
    move-result v6

    .line 759
    if-eqz v6, :cond_11

    .line 760
    .line 761
    invoke-interface {v9, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 762
    .line 763
    .line 764
    move-result-object v6

    .line 765
    check-cast v6, Ljava/lang/String;

    .line 766
    .line 767
    invoke-interface {v9, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 768
    .line 769
    .line 770
    move-result-object v9

    .line 771
    check-cast v9, Ljava/lang/String;

    .line 772
    .line 773
    invoke-virtual {v10, v6}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 774
    .line 775
    .line 776
    move-result v12

    .line 777
    if-nez v12, :cond_10

    .line 778
    .line 779
    invoke-virtual {v10, v6, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 780
    .line 781
    .line 782
    goto :goto_8

    .line 783
    :cond_10
    new-instance v18, Ljj0;

    .line 784
    .line 785
    const-string v0, "duplicate tag handle "

    .line 786
    .line 787
    invoke-static {v0, v6}, Lqt0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 788
    .line 789
    .line 790
    move-result-object v21

    .line 791
    const/16 v23, 0x0

    .line 792
    .line 793
    move-object/from16 v20, v19

    .line 794
    .line 795
    invoke-direct/range {v18 .. v23}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 796
    .line 797
    .line 798
    throw v18

    .line 799
    :cond_11
    :goto_8
    move-object/from16 v9, v19

    .line 800
    .line 801
    move/from16 v13, v20

    .line 802
    .line 803
    const/4 v12, 0x7

    .line 804
    goto/16 :goto_7

    .line 805
    .line 806
    :cond_12
    move-object/from16 v19, v9

    .line 807
    .line 808
    move/from16 v20, v13

    .line 809
    .line 810
    new-instance v6, Ljava/util/HashMap;

    .line 811
    .line 812
    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 813
    .line 814
    .line 815
    invoke-virtual {v10}, Ljava/util/HashMap;->isEmpty()Z

    .line 816
    .line 817
    .line 818
    move-result v6

    .line 819
    if-nez v6, :cond_13

    .line 820
    .line 821
    new-instance v6, Ljava/util/HashMap;

    .line 822
    .line 823
    invoke-direct {v6, v10}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 824
    .line 825
    .line 826
    :cond_13
    invoke-virtual {v11}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    .line 827
    .line 828
    .line 829
    move-result-object v6

    .line 830
    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 831
    .line 832
    .line 833
    move-result-object v6

    .line 834
    :cond_14
    :goto_9
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 835
    .line 836
    .line 837
    move-result v8

    .line 838
    if-eqz v8, :cond_15

    .line 839
    .line 840
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 841
    .line 842
    .line 843
    move-result-object v8

    .line 844
    check-cast v8, Ljava/lang/String;

    .line 845
    .line 846
    invoke-virtual {v10, v8}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 847
    .line 848
    .line 849
    move-result v9

    .line 850
    if-nez v9, :cond_14

    .line 851
    .line 852
    invoke-virtual {v11, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 853
    .line 854
    .line 855
    move-result-object v9

    .line 856
    invoke-virtual {v10, v8, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 857
    .line 858
    .line 859
    goto :goto_9

    .line 860
    :cond_15
    iget-object v6, v0, Lpj0;->f:Lqz0;

    .line 861
    .line 862
    iget-object v6, v6, Lqz0;->j:Ljava/lang/Object;

    .line 863
    .line 864
    :goto_a
    filled-new-array/range {v16 .. v16}, [I

    .line 865
    .line 866
    .line 867
    move-result-object v6

    .line 868
    invoke-virtual {v5, v6}, Luq0;->c([I)Z

    .line 869
    .line 870
    .line 871
    move-result v6

    .line 872
    if-eqz v6, :cond_16

    .line 873
    .line 874
    invoke-virtual {v5}, Luq0;->j()Lgy0;

    .line 875
    .line 876
    .line 877
    goto :goto_a

    .line 878
    :cond_16
    filled-new-array/range {v20 .. v20}, [I

    .line 879
    .line 880
    .line 881
    move-result-object v6

    .line 882
    invoke-virtual {v5, v6}, Luq0;->c([I)Z

    .line 883
    .line 884
    .line 885
    move-result v6

    .line 886
    if-nez v6, :cond_18

    .line 887
    .line 888
    filled-new-array/range {v18 .. v18}, [I

    .line 889
    .line 890
    .line 891
    move-result-object v1

    .line 892
    invoke-virtual {v5, v1}, Luq0;->c([I)Z

    .line 893
    .line 894
    .line 895
    move-result v1

    .line 896
    if-eqz v1, :cond_17

    .line 897
    .line 898
    invoke-virtual {v5}, Luq0;->j()Lgy0;

    .line 899
    .line 900
    .line 901
    move-result-object v1

    .line 902
    iget-object v1, v1, Lgy0;->b:Lpb0;

    .line 903
    .line 904
    new-instance v4, Ltp;

    .line 905
    .line 906
    invoke-direct {v4, v7, v1, v3}, Ltp;-><init>(Lpb0;Lpb0;I)V

    .line 907
    .line 908
    .line 909
    new-instance v1, Llj0;

    .line 910
    .line 911
    const/4 v3, 0x7

    .line 912
    invoke-direct {v1, v0, v3}, Llj0;-><init>(Lpj0;I)V

    .line 913
    .line 914
    .line 915
    invoke-virtual {v2, v1}, Ly31;->p(Ljava/lang/Object;)V

    .line 916
    .line 917
    .line 918
    new-instance v1, Llj0;

    .line 919
    .line 920
    const/4 v2, 0x6

    .line 921
    invoke-direct {v1, v0, v2}, Llj0;-><init>(Lpj0;I)V

    .line 922
    .line 923
    .line 924
    iput-object v1, v0, Lpj0;->e:Lll0;

    .line 925
    .line 926
    goto :goto_d

    .line 927
    :cond_17
    new-instance v18, Ljj0;

    .line 928
    .line 929
    new-instance v0, Ljava/lang/StringBuilder;

    .line 930
    .line 931
    const-string v1, "expected \'<document start>\', but found \'"

    .line 932
    .line 933
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 934
    .line 935
    .line 936
    invoke-virtual {v5}, Luq0;->l()Lgy0;

    .line 937
    .line 938
    .line 939
    move-result-object v1

    .line 940
    invoke-virtual {v1}, Lgy0;->a()I

    .line 941
    .line 942
    .line 943
    move-result v1

    .line 944
    invoke-static {v1}, Lyh;->v(I)Ljava/lang/String;

    .line 945
    .line 946
    .line 947
    move-result-object v1

    .line 948
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 949
    .line 950
    .line 951
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 952
    .line 953
    .line 954
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 955
    .line 956
    .line 957
    move-result-object v21

    .line 958
    invoke-virtual {v5}, Luq0;->l()Lgy0;

    .line 959
    .line 960
    .line 961
    move-result-object v0

    .line 962
    iget-object v0, v0, Lgy0;->a:Lpb0;

    .line 963
    .line 964
    const/16 v23, 0x0

    .line 965
    .line 966
    move-object/from16 v20, v19

    .line 967
    .line 968
    move-object/from16 v22, v0

    .line 969
    .line 970
    invoke-direct/range {v18 .. v23}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 971
    .line 972
    .line 973
    throw v18

    .line 974
    :cond_18
    move-object/from16 v3, v19

    .line 975
    .line 976
    goto :goto_b

    .line 977
    :cond_19
    move-object v3, v9

    .line 978
    :goto_b
    invoke-virtual {v5}, Luq0;->j()Lgy0;

    .line 979
    .line 980
    .line 981
    move-result-object v4

    .line 982
    check-cast v4, Lpu0;

    .line 983
    .line 984
    new-instance v5, Ltp;

    .line 985
    .line 986
    iget-object v6, v4, Lgy0;->a:Lpb0;

    .line 987
    .line 988
    iget-object v4, v4, Lgy0;->b:Lpb0;

    .line 989
    .line 990
    invoke-direct {v5, v6, v4, v15}, Ltp;-><init>(Lpb0;Lpb0;I)V

    .line 991
    .line 992
    .line 993
    iget-object v4, v2, Ly31;->j:Ljava/lang/Object;

    .line 994
    .line 995
    check-cast v4, Ljava/util/ArrayList;

    .line 996
    .line 997
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    .line 998
    .line 999
    .line 1000
    move-result v4

    .line 1001
    const/4 v6, 0x0

    .line 1002
    if-eqz v4, :cond_1b

    .line 1003
    .line 1004
    iget-object v2, v1, Ly31;->j:Ljava/lang/Object;

    .line 1005
    .line 1006
    check-cast v2, Ljava/util/ArrayList;

    .line 1007
    .line 1008
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    .line 1009
    .line 1010
    .line 1011
    move-result v2

    .line 1012
    if-eqz v2, :cond_1a

    .line 1013
    .line 1014
    iput-object v3, v0, Lpj0;->e:Lll0;

    .line 1015
    .line 1016
    move-object v4, v5

    .line 1017
    goto :goto_d

    .line 1018
    :cond_1a
    const-string v0, "Unexpected end of stream. Marks left: "

    .line 1019
    .line 1020
    invoke-static {v1, v0}, Lw9;->h(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1021
    .line 1022
    .line 1023
    :goto_c
    move-object v4, v6

    .line 1024
    goto :goto_d

    .line 1025
    :cond_1b
    const-string v0, "Unexpected end of stream. States left: "

    .line 1026
    .line 1027
    invoke-static {v2, v0}, Lw9;->h(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1028
    .line 1029
    .line 1030
    goto :goto_c

    .line 1031
    :goto_d
    return-object v4

    .line 1032
    :pswitch_b
    iget-object v1, v0, Lpj0;->a:Luq0;

    .line 1033
    .line 1034
    invoke-virtual {v1}, Luq0;->l()Lgy0;

    .line 1035
    .line 1036
    .line 1037
    move-result-object v2

    .line 1038
    iget-object v2, v2, Lgy0;->a:Lpb0;

    .line 1039
    .line 1040
    filled-new-array {v11}, [I

    .line 1041
    .line 1042
    .line 1043
    move-result-object v3

    .line 1044
    invoke-virtual {v1, v3}, Luq0;->c([I)Z

    .line 1045
    .line 1046
    .line 1047
    move-result v3

    .line 1048
    if-eqz v3, :cond_1c

    .line 1049
    .line 1050
    invoke-virtual {v1}, Luq0;->j()Lgy0;

    .line 1051
    .line 1052
    .line 1053
    move-result-object v1

    .line 1054
    iget-object v1, v1, Lgy0;->b:Lpb0;

    .line 1055
    .line 1056
    goto :goto_e

    .line 1057
    :cond_1c
    move-object v1, v2

    .line 1058
    :goto_e
    new-instance v3, Ltp;

    .line 1059
    .line 1060
    invoke-direct {v3, v2, v1, v8}, Ltp;-><init>(Lpb0;Lpb0;I)V

    .line 1061
    .line 1062
    .line 1063
    new-instance v1, Llj0;

    .line 1064
    .line 1065
    invoke-direct {v1, v0, v11}, Llj0;-><init>(Lpj0;I)V

    .line 1066
    .line 1067
    .line 1068
    iput-object v1, v0, Lpj0;->e:Lll0;

    .line 1069
    .line 1070
    return-object v3

    .line 1071
    :pswitch_c
    move/from16 v18, v6

    .line 1072
    .line 1073
    move/from16 v20, v13

    .line 1074
    .line 1075
    iget-object v1, v0, Lpj0;->a:Luq0;

    .line 1076
    .line 1077
    filled-new-array/range {v16 .. v16}, [I

    .line 1078
    .line 1079
    .line 1080
    move-result-object v2

    .line 1081
    invoke-virtual {v1, v2}, Luq0;->c([I)Z

    .line 1082
    .line 1083
    .line 1084
    move-result v2

    .line 1085
    if-eqz v2, :cond_1d

    .line 1086
    .line 1087
    new-instance v2, Llj0;

    .line 1088
    .line 1089
    const/4 v3, 0x6

    .line 1090
    invoke-direct {v2, v0, v3}, Llj0;-><init>(Lpj0;I)V

    .line 1091
    .line 1092
    .line 1093
    iput-object v2, v0, Lpj0;->e:Lll0;

    .line 1094
    .line 1095
    invoke-virtual {v1}, Luq0;->j()Lgy0;

    .line 1096
    .line 1097
    .line 1098
    move-result-object v1

    .line 1099
    check-cast v1, Lxh;

    .line 1100
    .line 1101
    invoke-static {v0, v1}, Lpj0;->b(Lpj0;Lxh;)Lth;

    .line 1102
    .line 1103
    .line 1104
    move-result-object v0

    .line 1105
    goto :goto_f

    .line 1106
    :cond_1d
    move/from16 v2, v18

    .line 1107
    .line 1108
    move/from16 v5, v20

    .line 1109
    .line 1110
    const/4 v4, 0x7

    .line 1111
    filled-new-array {v4, v2, v11, v5}, [I

    .line 1112
    .line 1113
    .line 1114
    move-result-object v2

    .line 1115
    invoke-virtual {v1, v2}, Luq0;->c([I)Z

    .line 1116
    .line 1117
    .line 1118
    move-result v2

    .line 1119
    if-eqz v2, :cond_1e

    .line 1120
    .line 1121
    invoke-virtual {v1}, Luq0;->l()Lgy0;

    .line 1122
    .line 1123
    .line 1124
    move-result-object v1

    .line 1125
    iget-object v1, v1, Lgy0;->a:Lpb0;

    .line 1126
    .line 1127
    invoke-static {v0, v1}, Lpj0;->a(Lpj0;Lpb0;)Lqq0;

    .line 1128
    .line 1129
    .line 1130
    move-result-object v1

    .line 1131
    iget-object v2, v0, Lpj0;->c:Ly31;

    .line 1132
    .line 1133
    invoke-virtual {v2}, Ly31;->o()Ljava/lang/Object;

    .line 1134
    .line 1135
    .line 1136
    move-result-object v2

    .line 1137
    check-cast v2, Lll0;

    .line 1138
    .line 1139
    iput-object v2, v0, Lpj0;->e:Lll0;

    .line 1140
    .line 1141
    move-object v0, v1

    .line 1142
    goto :goto_f

    .line 1143
    :cond_1e
    sget-object v1, Lpj0;->g:Ljava/util/HashMap;

    .line 1144
    .line 1145
    invoke-virtual {v0, v3, v8}, Lpj0;->e(ZZ)Lqh0;

    .line 1146
    .line 1147
    .line 1148
    move-result-object v0

    .line 1149
    :goto_f
    return-object v0

    .line 1150
    :pswitch_d
    iget-object v1, v0, Lpj0;->a:Luq0;

    .line 1151
    .line 1152
    invoke-virtual {v1}, Luq0;->j()Lgy0;

    .line 1153
    .line 1154
    .line 1155
    move-result-object v1

    .line 1156
    iget-object v2, v0, Lpj0;->d:Ly31;

    .line 1157
    .line 1158
    iget-object v1, v1, Lgy0;->a:Lpb0;

    .line 1159
    .line 1160
    invoke-virtual {v2, v1}, Ly31;->p(Ljava/lang/Object;)V

    .line 1161
    .line 1162
    .line 1163
    new-instance v1, Llj0;

    .line 1164
    .line 1165
    move/from16 v5, v17

    .line 1166
    .line 1167
    invoke-direct {v1, v0, v5}, Llj0;-><init>(Lpj0;I)V

    .line 1168
    .line 1169
    .line 1170
    invoke-virtual {v1}, Llj0;->a()Let;

    .line 1171
    .line 1172
    .line 1173
    move-result-object v0

    .line 1174
    return-object v0

    .line 1175
    :pswitch_e
    move/from16 v5, v17

    .line 1176
    .line 1177
    iget-object v1, v0, Lpj0;->a:Luq0;

    .line 1178
    .line 1179
    iget-object v6, v0, Lpj0;->d:Ly31;

    .line 1180
    .line 1181
    iget-object v7, v0, Lpj0;->a:Luq0;

    .line 1182
    .line 1183
    filled-new-array/range {v16 .. v16}, [I

    .line 1184
    .line 1185
    .line 1186
    move-result-object v9

    .line 1187
    invoke-virtual {v1, v9}, Luq0;->c([I)Z

    .line 1188
    .line 1189
    .line 1190
    move-result v1

    .line 1191
    if-eqz v1, :cond_1f

    .line 1192
    .line 1193
    new-instance v1, Llj0;

    .line 1194
    .line 1195
    invoke-direct {v1, v0, v5}, Llj0;-><init>(Lpj0;I)V

    .line 1196
    .line 1197
    .line 1198
    iput-object v1, v0, Lpj0;->e:Lll0;

    .line 1199
    .line 1200
    invoke-virtual {v7}, Luq0;->j()Lgy0;

    .line 1201
    .line 1202
    .line 1203
    move-result-object v1

    .line 1204
    check-cast v1, Lxh;

    .line 1205
    .line 1206
    invoke-static {v0, v1}, Lpj0;->b(Lpj0;Lxh;)Lth;

    .line 1207
    .line 1208
    .line 1209
    move-result-object v0

    .line 1210
    goto :goto_10

    .line 1211
    :cond_1f
    filled-new-array {v5}, [I

    .line 1212
    .line 1213
    .line 1214
    move-result-object v1

    .line 1215
    invoke-virtual {v7, v1}, Luq0;->c([I)Z

    .line 1216
    .line 1217
    .line 1218
    move-result v1

    .line 1219
    if-eqz v1, :cond_20

    .line 1220
    .line 1221
    invoke-virtual {v7}, Luq0;->j()Lgy0;

    .line 1222
    .line 1223
    .line 1224
    move-result-object v1

    .line 1225
    check-cast v1, Lkd;

    .line 1226
    .line 1227
    new-instance v2, Lnj0;

    .line 1228
    .line 1229
    invoke-direct {v2, v0, v1, v8}, Lnj0;-><init>(Lpj0;Lkd;I)V

    .line 1230
    .line 1231
    .line 1232
    invoke-virtual {v2}, Lnj0;->a()Let;

    .line 1233
    .line 1234
    .line 1235
    move-result-object v0

    .line 1236
    goto :goto_10

    .line 1237
    :cond_20
    filled-new-array {v14}, [I

    .line 1238
    .line 1239
    .line 1240
    move-result-object v1

    .line 1241
    invoke-virtual {v7, v1}, Luq0;->c([I)Z

    .line 1242
    .line 1243
    .line 1244
    move-result v1

    .line 1245
    if-eqz v1, :cond_21

    .line 1246
    .line 1247
    invoke-virtual {v7}, Luq0;->j()Lgy0;

    .line 1248
    .line 1249
    .line 1250
    move-result-object v1

    .line 1251
    new-instance v2, Lkb0;

    .line 1252
    .line 1253
    iget-object v4, v1, Lgy0;->a:Lpb0;

    .line 1254
    .line 1255
    iget-object v1, v1, Lgy0;->b:Lpb0;

    .line 1256
    .line 1257
    invoke-direct {v2, v4, v1, v3}, Lkb0;-><init>(Lpb0;Lpb0;I)V

    .line 1258
    .line 1259
    .line 1260
    iget-object v1, v0, Lpj0;->c:Ly31;

    .line 1261
    .line 1262
    invoke-virtual {v1}, Ly31;->o()Ljava/lang/Object;

    .line 1263
    .line 1264
    .line 1265
    move-result-object v1

    .line 1266
    check-cast v1, Lll0;

    .line 1267
    .line 1268
    iput-object v1, v0, Lpj0;->e:Lll0;

    .line 1269
    .line 1270
    invoke-virtual {v6}, Ly31;->o()Ljava/lang/Object;

    .line 1271
    .line 1272
    .line 1273
    move-object v0, v2

    .line 1274
    :goto_10
    return-object v0

    .line 1275
    :cond_21
    invoke-virtual {v7}, Luq0;->l()Lgy0;

    .line 1276
    .line 1277
    .line 1278
    move-result-object v0

    .line 1279
    new-instance v7, Ljj0;

    .line 1280
    .line 1281
    invoke-virtual {v6}, Ly31;->o()Ljava/lang/Object;

    .line 1282
    .line 1283
    .line 1284
    move-result-object v1

    .line 1285
    move-object v9, v1

    .line 1286
    check-cast v9, Lpb0;

    .line 1287
    .line 1288
    new-instance v1, Ljava/lang/StringBuilder;

    .line 1289
    .line 1290
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1291
    .line 1292
    .line 1293
    invoke-virtual {v0}, Lgy0;->a()I

    .line 1294
    .line 1295
    .line 1296
    move-result v2

    .line 1297
    invoke-static {v2}, Lyh;->v(I)Ljava/lang/String;

    .line 1298
    .line 1299
    .line 1300
    move-result-object v2

    .line 1301
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1302
    .line 1303
    .line 1304
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1305
    .line 1306
    .line 1307
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1308
    .line 1309
    .line 1310
    move-result-object v10

    .line 1311
    iget-object v11, v0, Lgy0;->a:Lpb0;

    .line 1312
    .line 1313
    const/4 v12, 0x0

    .line 1314
    const-string v8, "while parsing a block collection"

    .line 1315
    .line 1316
    invoke-direct/range {v7 .. v12}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 1317
    .line 1318
    .line 1319
    throw v7

    .line 1320
    :pswitch_f
    sget-object v1, Lpj0;->g:Ljava/util/HashMap;

    .line 1321
    .line 1322
    invoke-virtual {v0, v3, v8}, Lpj0;->e(ZZ)Lqh0;

    .line 1323
    .line 1324
    .line 1325
    move-result-object v0

    .line 1326
    return-object v0

    .line 1327
    :pswitch_10
    iget-object v1, v0, Lpj0;->a:Luq0;

    .line 1328
    .line 1329
    iget-object v2, v0, Lpj0;->c:Ly31;

    .line 1330
    .line 1331
    filled-new-array {v10}, [I

    .line 1332
    .line 1333
    .line 1334
    move-result-object v4

    .line 1335
    invoke-virtual {v1, v4}, Luq0;->c([I)Z

    .line 1336
    .line 1337
    .line 1338
    move-result v1

    .line 1339
    iget-object v4, v0, Lpj0;->a:Luq0;

    .line 1340
    .line 1341
    if-eqz v1, :cond_24

    .line 1342
    .line 1343
    invoke-virtual {v4}, Luq0;->j()Lgy0;

    .line 1344
    .line 1345
    .line 1346
    move-result-object v1

    .line 1347
    filled-new-array/range {v16 .. v16}, [I

    .line 1348
    .line 1349
    .line 1350
    move-result-object v5

    .line 1351
    invoke-virtual {v4, v5}, Luq0;->c([I)Z

    .line 1352
    .line 1353
    .line 1354
    move-result v5

    .line 1355
    if-eqz v5, :cond_22

    .line 1356
    .line 1357
    new-instance v1, Lmj0;

    .line 1358
    .line 1359
    invoke-direct {v1, v0}, Lmj0;-><init>(Lpj0;)V

    .line 1360
    .line 1361
    .line 1362
    iput-object v1, v0, Lpj0;->e:Lll0;

    .line 1363
    .line 1364
    invoke-interface {v1}, Lll0;->a()Let;

    .line 1365
    .line 1366
    .line 1367
    move-result-object v0

    .line 1368
    goto :goto_11

    .line 1369
    :cond_22
    filled-new-array {v7, v10, v14}, [I

    .line 1370
    .line 1371
    .line 1372
    move-result-object v5

    .line 1373
    invoke-virtual {v4, v5}, Luq0;->c([I)Z

    .line 1374
    .line 1375
    .line 1376
    move-result v4

    .line 1377
    if-nez v4, :cond_23

    .line 1378
    .line 1379
    new-instance v1, Llj0;

    .line 1380
    .line 1381
    invoke-direct {v1, v0, v3}, Llj0;-><init>(Lpj0;I)V

    .line 1382
    .line 1383
    .line 1384
    invoke-virtual {v2, v1}, Ly31;->p(Ljava/lang/Object;)V

    .line 1385
    .line 1386
    .line 1387
    invoke-virtual {v0, v3, v3}, Lpj0;->e(ZZ)Lqh0;

    .line 1388
    .line 1389
    .line 1390
    move-result-object v0

    .line 1391
    goto :goto_11

    .line 1392
    :cond_23
    new-instance v2, Llj0;

    .line 1393
    .line 1394
    invoke-direct {v2, v0, v3}, Llj0;-><init>(Lpj0;I)V

    .line 1395
    .line 1396
    .line 1397
    iput-object v2, v0, Lpj0;->e:Lll0;

    .line 1398
    .line 1399
    iget-object v1, v1, Lgy0;->b:Lpb0;

    .line 1400
    .line 1401
    invoke-static {v0, v1}, Lpj0;->a(Lpj0;Lpb0;)Lqq0;

    .line 1402
    .line 1403
    .line 1404
    move-result-object v0

    .line 1405
    goto :goto_11

    .line 1406
    :cond_24
    const/16 v1, 0x10

    .line 1407
    .line 1408
    filled-new-array {v1}, [I

    .line 1409
    .line 1410
    .line 1411
    move-result-object v1

    .line 1412
    invoke-virtual {v4, v1}, Luq0;->c([I)Z

    .line 1413
    .line 1414
    .line 1415
    move-result v1

    .line 1416
    if-eqz v1, :cond_25

    .line 1417
    .line 1418
    new-instance v1, Llj0;

    .line 1419
    .line 1420
    invoke-direct {v1, v0, v3}, Llj0;-><init>(Lpj0;I)V

    .line 1421
    .line 1422
    .line 1423
    invoke-virtual {v2, v1}, Ly31;->p(Ljava/lang/Object;)V

    .line 1424
    .line 1425
    .line 1426
    invoke-virtual {v0, v3, v3}, Lpj0;->e(ZZ)Lqh0;

    .line 1427
    .line 1428
    .line 1429
    move-result-object v0

    .line 1430
    goto :goto_11

    .line 1431
    :cond_25
    new-instance v1, Llj0;

    .line 1432
    .line 1433
    invoke-direct {v1, v0, v3}, Llj0;-><init>(Lpj0;I)V

    .line 1434
    .line 1435
    .line 1436
    iput-object v1, v0, Lpj0;->e:Lll0;

    .line 1437
    .line 1438
    invoke-virtual {v4}, Luq0;->l()Lgy0;

    .line 1439
    .line 1440
    .line 1441
    move-result-object v1

    .line 1442
    iget-object v1, v1, Lgy0;->a:Lpb0;

    .line 1443
    .line 1444
    invoke-static {v0, v1}, Lpj0;->a(Lpj0;Lpb0;)Lqq0;

    .line 1445
    .line 1446
    .line 1447
    move-result-object v0

    .line 1448
    :goto_11
    return-object v0

    .line 1449
    :pswitch_11
    iget-object v1, v0, Lpj0;->a:Luq0;

    .line 1450
    .line 1451
    iget-object v5, v0, Lpj0;->d:Ly31;

    .line 1452
    .line 1453
    iget-object v6, v0, Lpj0;->c:Ly31;

    .line 1454
    .line 1455
    iget-object v9, v0, Lpj0;->a:Luq0;

    .line 1456
    .line 1457
    filled-new-array/range {v16 .. v16}, [I

    .line 1458
    .line 1459
    .line 1460
    move-result-object v11

    .line 1461
    invoke-virtual {v1, v11}, Luq0;->c([I)Z

    .line 1462
    .line 1463
    .line 1464
    move-result v1

    .line 1465
    if-eqz v1, :cond_26

    .line 1466
    .line 1467
    new-instance v1, Llj0;

    .line 1468
    .line 1469
    invoke-direct {v1, v0, v3}, Llj0;-><init>(Lpj0;I)V

    .line 1470
    .line 1471
    .line 1472
    iput-object v1, v0, Lpj0;->e:Lll0;

    .line 1473
    .line 1474
    invoke-virtual {v9}, Luq0;->j()Lgy0;

    .line 1475
    .line 1476
    .line 1477
    move-result-object v1

    .line 1478
    check-cast v1, Lxh;

    .line 1479
    .line 1480
    invoke-static {v0, v1}, Lpj0;->b(Lpj0;Lxh;)Lth;

    .line 1481
    .line 1482
    .line 1483
    move-result-object v0

    .line 1484
    goto :goto_12

    .line 1485
    :cond_26
    filled-new-array {v7}, [I

    .line 1486
    .line 1487
    .line 1488
    move-result-object v1

    .line 1489
    invoke-virtual {v9, v1}, Luq0;->c([I)Z

    .line 1490
    .line 1491
    .line 1492
    move-result v1

    .line 1493
    if-eqz v1, :cond_28

    .line 1494
    .line 1495
    invoke-virtual {v9}, Luq0;->j()Lgy0;

    .line 1496
    .line 1497
    .line 1498
    move-result-object v1

    .line 1499
    filled-new-array {v7, v10, v14}, [I

    .line 1500
    .line 1501
    .line 1502
    move-result-object v2

    .line 1503
    invoke-virtual {v9, v2}, Luq0;->c([I)Z

    .line 1504
    .line 1505
    .line 1506
    move-result v2

    .line 1507
    if-nez v2, :cond_27

    .line 1508
    .line 1509
    new-instance v1, Llj0;

    .line 1510
    .line 1511
    invoke-direct {v1, v0, v15}, Llj0;-><init>(Lpj0;I)V

    .line 1512
    .line 1513
    .line 1514
    invoke-virtual {v6, v1}, Ly31;->p(Ljava/lang/Object;)V

    .line 1515
    .line 1516
    .line 1517
    invoke-virtual {v0, v3, v3}, Lpj0;->e(ZZ)Lqh0;

    .line 1518
    .line 1519
    .line 1520
    move-result-object v0

    .line 1521
    goto :goto_12

    .line 1522
    :cond_27
    new-instance v2, Llj0;

    .line 1523
    .line 1524
    invoke-direct {v2, v0, v15}, Llj0;-><init>(Lpj0;I)V

    .line 1525
    .line 1526
    .line 1527
    iput-object v2, v0, Lpj0;->e:Lll0;

    .line 1528
    .line 1529
    iget-object v1, v1, Lgy0;->b:Lpb0;

    .line 1530
    .line 1531
    invoke-static {v0, v1}, Lpj0;->a(Lpj0;Lpb0;)Lqq0;

    .line 1532
    .line 1533
    .line 1534
    move-result-object v0

    .line 1535
    goto :goto_12

    .line 1536
    :cond_28
    filled-new-array {v14}, [I

    .line 1537
    .line 1538
    .line 1539
    move-result-object v1

    .line 1540
    invoke-virtual {v9, v1}, Luq0;->c([I)Z

    .line 1541
    .line 1542
    .line 1543
    move-result v1

    .line 1544
    if-eqz v1, :cond_29

    .line 1545
    .line 1546
    invoke-virtual {v9}, Luq0;->j()Lgy0;

    .line 1547
    .line 1548
    .line 1549
    move-result-object v1

    .line 1550
    new-instance v2, Lkb0;

    .line 1551
    .line 1552
    iget-object v3, v1, Lgy0;->a:Lpb0;

    .line 1553
    .line 1554
    iget-object v1, v1, Lgy0;->b:Lpb0;

    .line 1555
    .line 1556
    invoke-direct {v2, v3, v1, v8}, Lkb0;-><init>(Lpb0;Lpb0;I)V

    .line 1557
    .line 1558
    .line 1559
    invoke-virtual {v6}, Ly31;->o()Ljava/lang/Object;

    .line 1560
    .line 1561
    .line 1562
    move-result-object v1

    .line 1563
    check-cast v1, Lll0;

    .line 1564
    .line 1565
    iput-object v1, v0, Lpj0;->e:Lll0;

    .line 1566
    .line 1567
    invoke-virtual {v5}, Ly31;->o()Ljava/lang/Object;

    .line 1568
    .line 1569
    .line 1570
    move-object v0, v2

    .line 1571
    :goto_12
    return-object v0

    .line 1572
    :cond_29
    invoke-virtual {v9}, Luq0;->l()Lgy0;

    .line 1573
    .line 1574
    .line 1575
    move-result-object v0

    .line 1576
    new-instance v6, Ljj0;

    .line 1577
    .line 1578
    invoke-virtual {v5}, Ly31;->o()Ljava/lang/Object;

    .line 1579
    .line 1580
    .line 1581
    move-result-object v1

    .line 1582
    move-object v8, v1

    .line 1583
    check-cast v8, Lpb0;

    .line 1584
    .line 1585
    new-instance v1, Ljava/lang/StringBuilder;

    .line 1586
    .line 1587
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1588
    .line 1589
    .line 1590
    invoke-virtual {v0}, Lgy0;->a()I

    .line 1591
    .line 1592
    .line 1593
    move-result v2

    .line 1594
    invoke-static {v2}, Lyh;->v(I)Ljava/lang/String;

    .line 1595
    .line 1596
    .line 1597
    move-result-object v2

    .line 1598
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1599
    .line 1600
    .line 1601
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1602
    .line 1603
    .line 1604
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1605
    .line 1606
    .line 1607
    move-result-object v9

    .line 1608
    iget-object v10, v0, Lgy0;->a:Lpb0;

    .line 1609
    .line 1610
    const/4 v11, 0x0

    .line 1611
    const-string v7, "while parsing a block mapping"

    .line 1612
    .line 1613
    invoke-direct/range {v6 .. v11}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 1614
    .line 1615
    .line 1616
    throw v6

    .line 1617
    :pswitch_12
    iget-object v1, v0, Lpj0;->a:Luq0;

    .line 1618
    .line 1619
    invoke-virtual {v1}, Luq0;->j()Lgy0;

    .line 1620
    .line 1621
    .line 1622
    move-result-object v1

    .line 1623
    iget-object v2, v0, Lpj0;->d:Ly31;

    .line 1624
    .line 1625
    iget-object v1, v1, Lgy0;->a:Lpb0;

    .line 1626
    .line 1627
    invoke-virtual {v2, v1}, Ly31;->p(Ljava/lang/Object;)V

    .line 1628
    .line 1629
    .line 1630
    new-instance v1, Llj0;

    .line 1631
    .line 1632
    invoke-direct {v1, v0, v3}, Llj0;-><init>(Lpj0;I)V

    .line 1633
    .line 1634
    .line 1635
    invoke-virtual {v1}, Llj0;->a()Let;

    .line 1636
    .line 1637
    .line 1638
    move-result-object v0

    .line 1639
    return-object v0

    .line 1640
    nop

    .line 1641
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
