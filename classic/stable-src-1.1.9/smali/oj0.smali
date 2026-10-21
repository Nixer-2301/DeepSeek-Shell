.class public final Loj0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lll0;


# instance fields
.field public final synthetic a:I

.field public final b:Z

.field public final synthetic c:Lpj0;


# direct methods
.method public synthetic constructor <init>(Lpj0;ZI)V
    .locals 0

    .line 1
    iput p3, p0, Loj0;->a:I

    .line 2
    .line 3
    iput-object p1, p0, Loj0;->c:Lpj0;

    .line 4
    .line 5
    iput-boolean p2, p0, Loj0;->b:Z

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final a()Let;
    .locals 12

    .line 1
    iget v0, p0, Loj0;->a:I

    .line 2
    .line 3
    const/16 v1, 0x9

    .line 4
    .line 5
    const/16 v2, 0xf

    .line 6
    .line 7
    const/16 v3, 0x16

    .line 8
    .line 9
    iget-object v4, p0, Loj0;->c:Lpj0;

    .line 10
    .line 11
    iget-boolean p0, p0, Loj0;->b:Z

    .line 12
    .line 13
    const/16 v5, 0xa

    .line 14
    .line 15
    const/4 v6, 0x0

    .line 16
    const/4 v7, 0x1

    .line 17
    packed-switch v0, :pswitch_data_0

    .line 18
    .line 19
    .line 20
    iget-object v0, v4, Lpj0;->c:Ly31;

    .line 21
    .line 22
    iget-object v8, v4, Lpj0;->d:Ly31;

    .line 23
    .line 24
    iget-object v9, v4, Lpj0;->a:Luq0;

    .line 25
    .line 26
    filled-new-array {v3}, [I

    .line 27
    .line 28
    .line 29
    move-result-object v10

    .line 30
    invoke-virtual {v9, v10}, Luq0;->c([I)Z

    .line 31
    .line 32
    .line 33
    move-result v10

    .line 34
    if-eqz v10, :cond_0

    .line 35
    .line 36
    new-instance v0, Loj0;

    .line 37
    .line 38
    invoke-direct {v0, v4, p0, v7}, Loj0;-><init>(Lpj0;ZI)V

    .line 39
    .line 40
    .line 41
    iput-object v0, v4, Lpj0;->e:Lll0;

    .line 42
    .line 43
    invoke-virtual {v9}, Luq0;->j()Lgy0;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    check-cast p0, Lxh;

    .line 48
    .line 49
    invoke-static {v4, p0}, Lpj0;->b(Lpj0;Lxh;)Lth;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    goto/16 :goto_1

    .line 54
    .line 55
    :cond_0
    const/16 v10, 0xd

    .line 56
    .line 57
    filled-new-array {v10}, [I

    .line 58
    .line 59
    .line 60
    move-result-object v11

    .line 61
    invoke-virtual {v9, v11}, Luq0;->c([I)Z

    .line 62
    .line 63
    .line 64
    move-result v11

    .line 65
    if-nez v11, :cond_4

    .line 66
    .line 67
    if-nez p0, :cond_2

    .line 68
    .line 69
    filled-new-array {v5}, [I

    .line 70
    .line 71
    .line 72
    move-result-object p0

    .line 73
    invoke-virtual {v9, p0}, Luq0;->c([I)Z

    .line 74
    .line 75
    .line 76
    move-result p0

    .line 77
    if-eqz p0, :cond_1

    .line 78
    .line 79
    invoke-virtual {v9}, Luq0;->j()Lgy0;

    .line 80
    .line 81
    .line 82
    filled-new-array {v3}, [I

    .line 83
    .line 84
    .line 85
    move-result-object p0

    .line 86
    invoke-virtual {v9, p0}, Luq0;->c([I)Z

    .line 87
    .line 88
    .line 89
    move-result p0

    .line 90
    if-eqz p0, :cond_2

    .line 91
    .line 92
    new-instance p0, Loj0;

    .line 93
    .line 94
    invoke-direct {p0, v4, v7, v7}, Loj0;-><init>(Lpj0;ZI)V

    .line 95
    .line 96
    .line 97
    iput-object p0, v4, Lpj0;->e:Lll0;

    .line 98
    .line 99
    invoke-virtual {v9}, Luq0;->j()Lgy0;

    .line 100
    .line 101
    .line 102
    move-result-object p0

    .line 103
    check-cast p0, Lxh;

    .line 104
    .line 105
    invoke-static {v4, p0}, Lpj0;->b(Lpj0;Lxh;)Lth;

    .line 106
    .line 107
    .line 108
    move-result-object p0

    .line 109
    goto/16 :goto_1

    .line 110
    .line 111
    :cond_1
    invoke-virtual {v9}, Luq0;->l()Lgy0;

    .line 112
    .line 113
    .line 114
    move-result-object p0

    .line 115
    new-instance v0, Ljj0;

    .line 116
    .line 117
    invoke-virtual {v8}, Ly31;->o()Ljava/lang/Object;

    .line 118
    .line 119
    .line 120
    move-result-object v1

    .line 121
    move-object v2, v1

    .line 122
    check-cast v2, Lpb0;

    .line 123
    .line 124
    invoke-virtual {p0}, Lgy0;->a()I

    .line 125
    .line 126
    .line 127
    move-result v1

    .line 128
    invoke-static {v1}, Lyh;->v(I)Ljava/lang/String;

    .line 129
    .line 130
    .line 131
    move-result-object v1

    .line 132
    const-string v3, "expected \',\' or \']\', but got "

    .line 133
    .line 134
    invoke-virtual {v3, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 135
    .line 136
    .line 137
    move-result-object v3

    .line 138
    iget-object v4, p0, Lgy0;->a:Lpb0;

    .line 139
    .line 140
    const/4 v5, 0x0

    .line 141
    const-string v1, "while parsing a flow sequence"

    .line 142
    .line 143
    invoke-direct/range {v0 .. v5}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 144
    .line 145
    .line 146
    throw v0

    .line 147
    :cond_2
    filled-new-array {v2}, [I

    .line 148
    .line 149
    .line 150
    move-result-object p0

    .line 151
    invoke-virtual {v9, p0}, Luq0;->c([I)Z

    .line 152
    .line 153
    .line 154
    move-result p0

    .line 155
    if-eqz p0, :cond_3

    .line 156
    .line 157
    invoke-virtual {v9}, Luq0;->l()Lgy0;

    .line 158
    .line 159
    .line 160
    move-result-object p0

    .line 161
    new-instance v5, Lmb0;

    .line 162
    .line 163
    iget-object v9, p0, Lgy0;->a:Lpb0;

    .line 164
    .line 165
    iget-object v10, p0, Lgy0;->b:Lpb0;

    .line 166
    .line 167
    sget-object v11, Luq;->j:Luq;

    .line 168
    .line 169
    const/4 v6, 0x0

    .line 170
    const/4 v7, 0x0

    .line 171
    const/4 v8, 0x1

    .line 172
    invoke-direct/range {v5 .. v11}, Lmh;-><init>(Ljava/lang/String;Ljava/lang/String;ZLpb0;Lpb0;Luq;)V

    .line 173
    .line 174
    .line 175
    new-instance p0, Llj0;

    .line 176
    .line 177
    const/16 v0, 0xe

    .line 178
    .line 179
    invoke-direct {p0, v4, v0}, Llj0;-><init>(Lpj0;I)V

    .line 180
    .line 181
    .line 182
    iput-object p0, v4, Lpj0;->e:Lll0;

    .line 183
    .line 184
    move-object p0, v5

    .line 185
    goto :goto_1

    .line 186
    :cond_3
    filled-new-array {v10}, [I

    .line 187
    .line 188
    .line 189
    move-result-object p0

    .line 190
    invoke-virtual {v9, p0}, Luq0;->c([I)Z

    .line 191
    .line 192
    .line 193
    move-result p0

    .line 194
    if-nez p0, :cond_4

    .line 195
    .line 196
    new-instance p0, Loj0;

    .line 197
    .line 198
    invoke-direct {p0, v4, v6, v7}, Loj0;-><init>(Lpj0;ZI)V

    .line 199
    .line 200
    .line 201
    invoke-virtual {v0, p0}, Ly31;->p(Ljava/lang/Object;)V

    .line 202
    .line 203
    .line 204
    invoke-virtual {v4, v6, v6}, Lpj0;->e(ZZ)Lqh0;

    .line 205
    .line 206
    .line 207
    move-result-object p0

    .line 208
    goto :goto_1

    .line 209
    :cond_4
    invoke-virtual {v9}, Luq0;->j()Lgy0;

    .line 210
    .line 211
    .line 212
    move-result-object p0

    .line 213
    new-instance v2, Lkb0;

    .line 214
    .line 215
    iget-object v5, p0, Lgy0;->a:Lpb0;

    .line 216
    .line 217
    iget-object p0, p0, Lgy0;->b:Lpb0;

    .line 218
    .line 219
    invoke-direct {v2, v5, p0, v7}, Lkb0;-><init>(Lpb0;Lpb0;I)V

    .line 220
    .line 221
    .line 222
    filled-new-array {v3}, [I

    .line 223
    .line 224
    .line 225
    move-result-object p0

    .line 226
    invoke-virtual {v9, p0}, Luq0;->c([I)Z

    .line 227
    .line 228
    .line 229
    move-result p0

    .line 230
    if-nez p0, :cond_5

    .line 231
    .line 232
    invoke-virtual {v0}, Ly31;->o()Ljava/lang/Object;

    .line 233
    .line 234
    .line 235
    move-result-object p0

    .line 236
    check-cast p0, Lll0;

    .line 237
    .line 238
    iput-object p0, v4, Lpj0;->e:Lll0;

    .line 239
    .line 240
    goto :goto_0

    .line 241
    :cond_5
    new-instance p0, Llj0;

    .line 242
    .line 243
    invoke-direct {p0, v4, v1}, Llj0;-><init>(Lpj0;I)V

    .line 244
    .line 245
    .line 246
    iput-object p0, v4, Lpj0;->e:Lll0;

    .line 247
    .line 248
    :goto_0
    invoke-virtual {v8}, Ly31;->o()Ljava/lang/Object;

    .line 249
    .line 250
    .line 251
    move-object p0, v2

    .line 252
    :goto_1
    return-object p0

    .line 253
    :pswitch_0
    iget-object v0, v4, Lpj0;->d:Ly31;

    .line 254
    .line 255
    iget-object v8, v4, Lpj0;->c:Ly31;

    .line 256
    .line 257
    iget-object v9, v4, Lpj0;->a:Luq0;

    .line 258
    .line 259
    filled-new-array {v3}, [I

    .line 260
    .line 261
    .line 262
    move-result-object v10

    .line 263
    invoke-virtual {v9, v10}, Luq0;->c([I)Z

    .line 264
    .line 265
    .line 266
    move-result v10

    .line 267
    if-eqz v10, :cond_6

    .line 268
    .line 269
    new-instance v0, Loj0;

    .line 270
    .line 271
    invoke-direct {v0, v4, p0, v6}, Loj0;-><init>(Lpj0;ZI)V

    .line 272
    .line 273
    .line 274
    iput-object v0, v4, Lpj0;->e:Lll0;

    .line 275
    .line 276
    invoke-virtual {v9}, Luq0;->j()Lgy0;

    .line 277
    .line 278
    .line 279
    move-result-object p0

    .line 280
    check-cast p0, Lxh;

    .line 281
    .line 282
    invoke-static {v4, p0}, Lpj0;->b(Lpj0;Lxh;)Lth;

    .line 283
    .line 284
    .line 285
    move-result-object p0

    .line 286
    goto/16 :goto_3

    .line 287
    .line 288
    :cond_6
    const/16 v10, 0xb

    .line 289
    .line 290
    filled-new-array {v10}, [I

    .line 291
    .line 292
    .line 293
    move-result-object v11

    .line 294
    invoke-virtual {v9, v11}, Luq0;->c([I)Z

    .line 295
    .line 296
    .line 297
    move-result v11

    .line 298
    if-nez v11, :cond_b

    .line 299
    .line 300
    if-nez p0, :cond_8

    .line 301
    .line 302
    filled-new-array {v5}, [I

    .line 303
    .line 304
    .line 305
    move-result-object p0

    .line 306
    invoke-virtual {v9, p0}, Luq0;->c([I)Z

    .line 307
    .line 308
    .line 309
    move-result p0

    .line 310
    if-eqz p0, :cond_7

    .line 311
    .line 312
    invoke-virtual {v9}, Luq0;->j()Lgy0;

    .line 313
    .line 314
    .line 315
    filled-new-array {v3}, [I

    .line 316
    .line 317
    .line 318
    move-result-object p0

    .line 319
    invoke-virtual {v9, p0}, Luq0;->c([I)Z

    .line 320
    .line 321
    .line 322
    move-result p0

    .line 323
    if-eqz p0, :cond_8

    .line 324
    .line 325
    new-instance p0, Loj0;

    .line 326
    .line 327
    invoke-direct {p0, v4, v7, v6}, Loj0;-><init>(Lpj0;ZI)V

    .line 328
    .line 329
    .line 330
    iput-object p0, v4, Lpj0;->e:Lll0;

    .line 331
    .line 332
    invoke-virtual {v9}, Luq0;->j()Lgy0;

    .line 333
    .line 334
    .line 335
    move-result-object p0

    .line 336
    check-cast p0, Lxh;

    .line 337
    .line 338
    invoke-static {v4, p0}, Lpj0;->b(Lpj0;Lxh;)Lth;

    .line 339
    .line 340
    .line 341
    move-result-object p0

    .line 342
    goto/16 :goto_3

    .line 343
    .line 344
    :cond_7
    invoke-virtual {v9}, Luq0;->l()Lgy0;

    .line 345
    .line 346
    .line 347
    move-result-object p0

    .line 348
    new-instance v1, Ljj0;

    .line 349
    .line 350
    invoke-virtual {v0}, Ly31;->o()Ljava/lang/Object;

    .line 351
    .line 352
    .line 353
    move-result-object v0

    .line 354
    move-object v3, v0

    .line 355
    check-cast v3, Lpb0;

    .line 356
    .line 357
    invoke-virtual {p0}, Lgy0;->a()I

    .line 358
    .line 359
    .line 360
    move-result v0

    .line 361
    invoke-static {v0}, Lyh;->v(I)Ljava/lang/String;

    .line 362
    .line 363
    .line 364
    move-result-object v0

    .line 365
    const-string v2, "expected \',\' or \'}\', but got "

    .line 366
    .line 367
    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 368
    .line 369
    .line 370
    move-result-object v4

    .line 371
    iget-object v5, p0, Lgy0;->a:Lpb0;

    .line 372
    .line 373
    const/4 v6, 0x0

    .line 374
    const-string v2, "while parsing a flow mapping"

    .line 375
    .line 376
    invoke-direct/range {v1 .. v6}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 377
    .line 378
    .line 379
    throw v1

    .line 380
    :cond_8
    filled-new-array {v2}, [I

    .line 381
    .line 382
    .line 383
    move-result-object p0

    .line 384
    invoke-virtual {v9, p0}, Luq0;->c([I)Z

    .line 385
    .line 386
    .line 387
    move-result p0

    .line 388
    if-eqz p0, :cond_a

    .line 389
    .line 390
    invoke-virtual {v9}, Luq0;->j()Lgy0;

    .line 391
    .line 392
    .line 393
    move-result-object p0

    .line 394
    const/16 v0, 0x14

    .line 395
    .line 396
    filled-new-array {v0, v5, v10}, [I

    .line 397
    .line 398
    .line 399
    move-result-object v0

    .line 400
    invoke-virtual {v9, v0}, Luq0;->c([I)Z

    .line 401
    .line 402
    .line 403
    move-result v0

    .line 404
    const/16 v1, 0xc

    .line 405
    .line 406
    if-nez v0, :cond_9

    .line 407
    .line 408
    new-instance p0, Llj0;

    .line 409
    .line 410
    invoke-direct {p0, v4, v1}, Llj0;-><init>(Lpj0;I)V

    .line 411
    .line 412
    .line 413
    invoke-virtual {v8, p0}, Ly31;->p(Ljava/lang/Object;)V

    .line 414
    .line 415
    .line 416
    invoke-virtual {v4, v6, v6}, Lpj0;->e(ZZ)Lqh0;

    .line 417
    .line 418
    .line 419
    move-result-object p0

    .line 420
    goto :goto_3

    .line 421
    :cond_9
    new-instance v0, Llj0;

    .line 422
    .line 423
    invoke-direct {v0, v4, v1}, Llj0;-><init>(Lpj0;I)V

    .line 424
    .line 425
    .line 426
    iput-object v0, v4, Lpj0;->e:Lll0;

    .line 427
    .line 428
    iget-object p0, p0, Lgy0;->b:Lpb0;

    .line 429
    .line 430
    invoke-static {v4, p0}, Lpj0;->a(Lpj0;Lpb0;)Lqq0;

    .line 431
    .line 432
    .line 433
    move-result-object p0

    .line 434
    goto :goto_3

    .line 435
    :cond_a
    filled-new-array {v10}, [I

    .line 436
    .line 437
    .line 438
    move-result-object p0

    .line 439
    invoke-virtual {v9, p0}, Luq0;->c([I)Z

    .line 440
    .line 441
    .line 442
    move-result p0

    .line 443
    if-nez p0, :cond_b

    .line 444
    .line 445
    new-instance p0, Llj0;

    .line 446
    .line 447
    invoke-direct {p0, v4, v5}, Llj0;-><init>(Lpj0;I)V

    .line 448
    .line 449
    .line 450
    invoke-virtual {v8, p0}, Ly31;->p(Ljava/lang/Object;)V

    .line 451
    .line 452
    .line 453
    invoke-virtual {v4, v6, v6}, Lpj0;->e(ZZ)Lqh0;

    .line 454
    .line 455
    .line 456
    move-result-object p0

    .line 457
    goto :goto_3

    .line 458
    :cond_b
    invoke-virtual {v9}, Luq0;->j()Lgy0;

    .line 459
    .line 460
    .line 461
    move-result-object p0

    .line 462
    new-instance v2, Lkb0;

    .line 463
    .line 464
    iget-object v5, p0, Lgy0;->a:Lpb0;

    .line 465
    .line 466
    iget-object p0, p0, Lgy0;->b:Lpb0;

    .line 467
    .line 468
    invoke-direct {v2, v5, p0, v6}, Lkb0;-><init>(Lpb0;Lpb0;I)V

    .line 469
    .line 470
    .line 471
    invoke-virtual {v0}, Ly31;->o()Ljava/lang/Object;

    .line 472
    .line 473
    .line 474
    filled-new-array {v3}, [I

    .line 475
    .line 476
    .line 477
    move-result-object p0

    .line 478
    invoke-virtual {v9, p0}, Luq0;->c([I)Z

    .line 479
    .line 480
    .line 481
    move-result p0

    .line 482
    if-nez p0, :cond_c

    .line 483
    .line 484
    invoke-virtual {v8}, Ly31;->o()Ljava/lang/Object;

    .line 485
    .line 486
    .line 487
    move-result-object p0

    .line 488
    check-cast p0, Lll0;

    .line 489
    .line 490
    iput-object p0, v4, Lpj0;->e:Lll0;

    .line 491
    .line 492
    :goto_2
    move-object p0, v2

    .line 493
    goto :goto_3

    .line 494
    :cond_c
    new-instance p0, Llj0;

    .line 495
    .line 496
    invoke-direct {p0, v4, v1}, Llj0;-><init>(Lpj0;I)V

    .line 497
    .line 498
    .line 499
    iput-object p0, v4, Lpj0;->e:Lll0;

    .line 500
    .line 501
    goto :goto_2

    .line 502
    :goto_3
    return-object p0

    .line 503
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
