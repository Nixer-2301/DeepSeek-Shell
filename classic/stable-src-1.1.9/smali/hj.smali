.class public final Lhj;
.super Lj0;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final synthetic a:I

.field public b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>()V
    .locals 1

    .line 9
    const/4 v0, 0x4

    iput v0, p0, Lhj;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lij;I)V
    .locals 0

    .line 1
    iput p2, p0, Lhj;->a:I

    .line 2
    .line 3
    iput-object p1, p0, Lhj;->b:Ljava/lang/Object;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final a(Lph0;)Ljava/lang/Object;
    .locals 24

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget v2, v0, Lhj;->a:I

    .line 6
    .line 7
    const-string v3, "expected a sequence, but found "

    .line 8
    .line 9
    const-string v4, "expected a mapping of length 1, but found "

    .line 10
    .line 11
    const-string v5, " items"

    .line 12
    .line 13
    const-string v6, "expected a single mapping item, but found "

    .line 14
    .line 15
    const-string v7, ":"

    .line 16
    .line 17
    const/16 v8, 0x8

    .line 18
    .line 19
    const/4 v9, 0x2

    .line 20
    const/4 v10, 0x0

    .line 21
    const/4 v11, 0x1

    .line 22
    packed-switch v2, :pswitch_data_0

    .line 23
    .line 24
    .line 25
    check-cast v1, Lrq0;

    .line 26
    .line 27
    iget-object v1, v1, Lrq0;->k:Ljava/lang/String;

    .line 28
    .line 29
    sget-object v2, Lij;->t:Ljava/util/regex/Pattern;

    .line 30
    .line 31
    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 32
    .line 33
    .line 34
    move-result-object v2

    .line 35
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->matches()Z

    .line 36
    .line 37
    .line 38
    move-result v3

    .line 39
    const-string v4, "UTC"

    .line 40
    .line 41
    const/4 v5, 0x3

    .line 42
    const/4 v6, 0x5

    .line 43
    if-eqz v3, :cond_0

    .line 44
    .line 45
    invoke-virtual {v2, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    invoke-virtual {v2, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v3

    .line 53
    invoke-virtual {v2, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v2

    .line 57
    invoke-static {v4}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    .line 58
    .line 59
    .line 60
    move-result-object v4

    .line 61
    invoke-static {v4}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    .line 62
    .line 63
    .line 64
    move-result-object v4

    .line 65
    iput-object v4, v0, Lhj;->b:Ljava/lang/Object;

    .line 66
    .line 67
    invoke-virtual {v4}, Ljava/util/Calendar;->clear()V

    .line 68
    .line 69
    .line 70
    iget-object v4, v0, Lhj;->b:Ljava/lang/Object;

    .line 71
    .line 72
    check-cast v4, Ljava/util/Calendar;

    .line 73
    .line 74
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 75
    .line 76
    .line 77
    move-result v1

    .line 78
    invoke-virtual {v4, v11, v1}, Ljava/util/Calendar;->set(II)V

    .line 79
    .line 80
    .line 81
    iget-object v1, v0, Lhj;->b:Ljava/lang/Object;

    .line 82
    .line 83
    check-cast v1, Ljava/util/Calendar;

    .line 84
    .line 85
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 86
    .line 87
    .line 88
    move-result v3

    .line 89
    sub-int/2addr v3, v11

    .line 90
    invoke-virtual {v1, v9, v3}, Ljava/util/Calendar;->set(II)V

    .line 91
    .line 92
    .line 93
    iget-object v1, v0, Lhj;->b:Ljava/lang/Object;

    .line 94
    .line 95
    check-cast v1, Ljava/util/Calendar;

    .line 96
    .line 97
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 98
    .line 99
    .line 100
    move-result v2

    .line 101
    invoke-virtual {v1, v6, v2}, Ljava/util/Calendar;->set(II)V

    .line 102
    .line 103
    .line 104
    iget-object v0, v0, Lhj;->b:Ljava/lang/Object;

    .line 105
    .line 106
    check-cast v0, Ljava/util/Calendar;

    .line 107
    .line 108
    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    .line 109
    .line 110
    .line 111
    move-result-object v0

    .line 112
    goto/16 :goto_2

    .line 113
    .line 114
    :cond_0
    sget-object v2, Lij;->s:Ljava/util/regex/Pattern;

    .line 115
    .line 116
    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 117
    .line 118
    .line 119
    move-result-object v2

    .line 120
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->matches()Z

    .line 121
    .line 122
    .line 123
    move-result v3

    .line 124
    if-eqz v3, :cond_4

    .line 125
    .line 126
    invoke-virtual {v2, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 127
    .line 128
    .line 129
    move-result-object v1

    .line 130
    invoke-virtual {v2, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 131
    .line 132
    .line 133
    move-result-object v3

    .line 134
    invoke-virtual {v2, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 135
    .line 136
    .line 137
    move-result-object v5

    .line 138
    const/4 v10, 0x4

    .line 139
    invoke-virtual {v2, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 140
    .line 141
    .line 142
    move-result-object v10

    .line 143
    invoke-virtual {v2, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 144
    .line 145
    .line 146
    move-result-object v12

    .line 147
    const/4 v13, 0x6

    .line 148
    invoke-virtual {v2, v13}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 149
    .line 150
    .line 151
    move-result-object v13

    .line 152
    const/4 v14, 0x7

    .line 153
    invoke-virtual {v2, v14}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 154
    .line 155
    .line 156
    move-result-object v14

    .line 157
    if-eqz v14, :cond_1

    .line 158
    .line 159
    new-instance v15, Ljava/lang/StringBuilder;

    .line 160
    .line 161
    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    .line 162
    .line 163
    .line 164
    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 165
    .line 166
    .line 167
    const-string v13, "."

    .line 168
    .line 169
    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 170
    .line 171
    .line 172
    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 173
    .line 174
    .line 175
    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 176
    .line 177
    .line 178
    move-result-object v13

    .line 179
    :cond_1
    invoke-static {v13}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    .line 180
    .line 181
    .line 182
    move-result-wide v13

    .line 183
    invoke-static {v13, v14}, Ljava/lang/Math;->floor(D)D

    .line 184
    .line 185
    .line 186
    move-result-wide v15

    .line 187
    move-object/from16 p1, v10

    .line 188
    .line 189
    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->round(D)J

    .line 190
    .line 191
    .line 192
    move-result-wide v9

    .line 193
    long-to-int v9, v9

    .line 194
    move-object v10, v12

    .line 195
    int-to-double v11, v9

    .line 196
    sub-double/2addr v13, v11

    .line 197
    const-wide v11, 0x408f400000000000L    # 1000.0

    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    mul-double/2addr v13, v11

    .line 203
    invoke-static {v13, v14}, Ljava/lang/Math;->round(D)J

    .line 204
    .line 205
    .line 206
    move-result-wide v11

    .line 207
    long-to-int v11, v11

    .line 208
    invoke-virtual {v2, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 209
    .line 210
    .line 211
    move-result-object v8

    .line 212
    const/16 v12, 0x9

    .line 213
    .line 214
    invoke-virtual {v2, v12}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 215
    .line 216
    .line 217
    move-result-object v2

    .line 218
    if-eqz v8, :cond_3

    .line 219
    .line 220
    if-eqz v2, :cond_2

    .line 221
    .line 222
    invoke-virtual {v7, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 223
    .line 224
    .line 225
    move-result-object v2

    .line 226
    goto :goto_0

    .line 227
    :cond_2
    const-string v2, "00"

    .line 228
    .line 229
    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    .line 230
    .line 231
    const-string v7, "GMT"

    .line 232
    .line 233
    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 234
    .line 235
    .line 236
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 237
    .line 238
    .line 239
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 240
    .line 241
    .line 242
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 243
    .line 244
    .line 245
    move-result-object v2

    .line 246
    invoke-static {v2}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    .line 247
    .line 248
    .line 249
    move-result-object v2

    .line 250
    goto :goto_1

    .line 251
    :cond_3
    invoke-static {v4}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    .line 252
    .line 253
    .line 254
    move-result-object v2

    .line 255
    :goto_1
    invoke-static {v2}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    .line 256
    .line 257
    .line 258
    move-result-object v2

    .line 259
    iput-object v2, v0, Lhj;->b:Ljava/lang/Object;

    .line 260
    .line 261
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 262
    .line 263
    .line 264
    move-result v1

    .line 265
    const/4 v15, 0x1

    .line 266
    invoke-virtual {v2, v15, v1}, Ljava/util/Calendar;->set(II)V

    .line 267
    .line 268
    .line 269
    iget-object v1, v0, Lhj;->b:Ljava/lang/Object;

    .line 270
    .line 271
    check-cast v1, Ljava/util/Calendar;

    .line 272
    .line 273
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 274
    .line 275
    .line 276
    move-result v2

    .line 277
    sub-int/2addr v2, v15

    .line 278
    const/4 v3, 0x2

    .line 279
    invoke-virtual {v1, v3, v2}, Ljava/util/Calendar;->set(II)V

    .line 280
    .line 281
    .line 282
    iget-object v1, v0, Lhj;->b:Ljava/lang/Object;

    .line 283
    .line 284
    check-cast v1, Ljava/util/Calendar;

    .line 285
    .line 286
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 287
    .line 288
    .line 289
    move-result v2

    .line 290
    invoke-virtual {v1, v6, v2}, Ljava/util/Calendar;->set(II)V

    .line 291
    .line 292
    .line 293
    iget-object v1, v0, Lhj;->b:Ljava/lang/Object;

    .line 294
    .line 295
    check-cast v1, Ljava/util/Calendar;

    .line 296
    .line 297
    const/16 v2, 0xb

    .line 298
    .line 299
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 300
    .line 301
    .line 302
    move-result v3

    .line 303
    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->set(II)V

    .line 304
    .line 305
    .line 306
    iget-object v1, v0, Lhj;->b:Ljava/lang/Object;

    .line 307
    .line 308
    check-cast v1, Ljava/util/Calendar;

    .line 309
    .line 310
    const/16 v2, 0xc

    .line 311
    .line 312
    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 313
    .line 314
    .line 315
    move-result v3

    .line 316
    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->set(II)V

    .line 317
    .line 318
    .line 319
    iget-object v1, v0, Lhj;->b:Ljava/lang/Object;

    .line 320
    .line 321
    check-cast v1, Ljava/util/Calendar;

    .line 322
    .line 323
    const/16 v2, 0xd

    .line 324
    .line 325
    invoke-virtual {v1, v2, v9}, Ljava/util/Calendar;->set(II)V

    .line 326
    .line 327
    .line 328
    iget-object v1, v0, Lhj;->b:Ljava/lang/Object;

    .line 329
    .line 330
    check-cast v1, Ljava/util/Calendar;

    .line 331
    .line 332
    const/16 v2, 0xe

    .line 333
    .line 334
    invoke-virtual {v1, v2, v11}, Ljava/util/Calendar;->set(II)V

    .line 335
    .line 336
    .line 337
    iget-object v0, v0, Lhj;->b:Ljava/lang/Object;

    .line 338
    .line 339
    check-cast v0, Ljava/util/Calendar;

    .line 340
    .line 341
    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    .line 342
    .line 343
    .line 344
    move-result-object v0

    .line 345
    :goto_2
    return-object v0

    .line 346
    :cond_4
    new-instance v0, Lj61;

    .line 347
    .line 348
    const-string v2, "Unexpected timestamp: "

    .line 349
    .line 350
    invoke-static {v2, v1}, Lqt0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 351
    .line 352
    .line 353
    move-result-object v1

    .line 354
    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 355
    .line 356
    .line 357
    throw v0

    .line 358
    :pswitch_0
    iget-object v0, v0, Lhj;->b:Ljava/lang/Object;

    .line 359
    .line 360
    check-cast v0, Lij;

    .line 361
    .line 362
    instance-of v2, v1, Lbs0;

    .line 363
    .line 364
    const-string v17, "while constructing pairs"

    .line 365
    .line 366
    if-eqz v2, :cond_8

    .line 367
    .line 368
    iget-object v2, v1, Lph0;->b:Lpb0;

    .line 369
    .line 370
    check-cast v1, Lbs0;

    .line 371
    .line 372
    iget-object v1, v1, Lbs0;->k:Ljava/util/ArrayList;

    .line 373
    .line 374
    new-instance v3, Ljava/util/ArrayList;

    .line 375
    .line 376
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 377
    .line 378
    .line 379
    move-result v7

    .line 380
    invoke-direct {v3, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 381
    .line 382
    .line 383
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 384
    .line 385
    .line 386
    move-result v7

    .line 387
    move v8, v10

    .line 388
    :goto_3
    if-ge v8, v7, :cond_7

    .line 389
    .line 390
    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 391
    .line 392
    .line 393
    move-result-object v9

    .line 394
    add-int/lit8 v8, v8, 0x1

    .line 395
    .line 396
    check-cast v9, Lph0;

    .line 397
    .line 398
    instance-of v11, v9, Llb0;

    .line 399
    .line 400
    if-eqz v11, :cond_6

    .line 401
    .line 402
    check-cast v9, Llb0;

    .line 403
    .line 404
    iget-object v11, v9, Llb0;->k:Ljava/util/List;

    .line 405
    .line 406
    invoke-interface {v11}, Ljava/util/List;->size()I

    .line 407
    .line 408
    .line 409
    move-result v11

    .line 410
    iget-object v12, v9, Llb0;->k:Ljava/util/List;

    .line 411
    .line 412
    const/4 v15, 0x1

    .line 413
    if-ne v11, v15, :cond_5

    .line 414
    .line 415
    invoke-interface {v12, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 416
    .line 417
    .line 418
    move-result-object v11

    .line 419
    check-cast v11, Lsh0;

    .line 420
    .line 421
    iget-object v11, v11, Lsh0;->a:Lph0;

    .line 422
    .line 423
    iget-object v9, v9, Llb0;->k:Ljava/util/List;

    .line 424
    .line 425
    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 426
    .line 427
    .line 428
    move-result-object v9

    .line 429
    check-cast v9, Lsh0;

    .line 430
    .line 431
    iget-object v9, v9, Lsh0;->b:Lph0;

    .line 432
    .line 433
    invoke-virtual {v0, v11}, Lmc;->c(Lph0;)Ljava/lang/Object;

    .line 434
    .line 435
    .line 436
    move-result-object v11

    .line 437
    invoke-virtual {v0, v9}, Lmc;->c(Lph0;)Ljava/lang/Object;

    .line 438
    .line 439
    .line 440
    move-result-object v9

    .line 441
    filled-new-array {v11, v9}, [Ljava/lang/Object;

    .line 442
    .line 443
    .line 444
    move-result-object v9

    .line 445
    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 446
    .line 447
    .line 448
    goto :goto_3

    .line 449
    :cond_5
    new-instance v16, Ljj;

    .line 450
    .line 451
    new-instance v0, Ljava/lang/StringBuilder;

    .line 452
    .line 453
    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 454
    .line 455
    .line 456
    invoke-interface {v12}, Ljava/util/List;->size()I

    .line 457
    .line 458
    .line 459
    move-result v1

    .line 460
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 461
    .line 462
    .line 463
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 464
    .line 465
    .line 466
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 467
    .line 468
    .line 469
    move-result-object v19

    .line 470
    iget-object v0, v9, Lph0;->b:Lpb0;

    .line 471
    .line 472
    const/16 v21, 0x0

    .line 473
    .line 474
    move-object/from16 v20, v0

    .line 475
    .line 476
    move-object/from16 v18, v2

    .line 477
    .line 478
    invoke-direct/range {v16 .. v21}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 479
    .line 480
    .line 481
    throw v16

    .line 482
    :cond_6
    move-object/from16 v18, v2

    .line 483
    .line 484
    new-instance v0, Ljj;

    .line 485
    .line 486
    new-instance v1, Ljava/lang/StringBuilder;

    .line 487
    .line 488
    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 489
    .line 490
    .line 491
    invoke-virtual {v9}, Lph0;->a()Lrh0;

    .line 492
    .line 493
    .line 494
    move-result-object v2

    .line 495
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 496
    .line 497
    .line 498
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 499
    .line 500
    .line 501
    move-result-object v21

    .line 502
    iget-object v1, v9, Lph0;->b:Lpb0;

    .line 503
    .line 504
    const/16 v23, 0x0

    .line 505
    .line 506
    const-string v19, "while constructingpairs"

    .line 507
    .line 508
    move-object/from16 v22, v1

    .line 509
    .line 510
    move-object/from16 v20, v18

    .line 511
    .line 512
    move-object/from16 v18, v0

    .line 513
    .line 514
    invoke-direct/range {v18 .. v23}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 515
    .line 516
    .line 517
    throw v18

    .line 518
    :cond_7
    return-object v3

    .line 519
    :cond_8
    new-instance v16, Ljj;

    .line 520
    .line 521
    iget-object v0, v1, Lph0;->b:Lpb0;

    .line 522
    .line 523
    new-instance v2, Ljava/lang/StringBuilder;

    .line 524
    .line 525
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 526
    .line 527
    .line 528
    invoke-virtual {v1}, Lph0;->a()Lrh0;

    .line 529
    .line 530
    .line 531
    move-result-object v3

    .line 532
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 533
    .line 534
    .line 535
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 536
    .line 537
    .line 538
    move-result-object v19

    .line 539
    iget-object v1, v1, Lph0;->b:Lpb0;

    .line 540
    .line 541
    const/16 v21, 0x0

    .line 542
    .line 543
    move-object/from16 v18, v0

    .line 544
    .line 545
    move-object/from16 v20, v1

    .line 546
    .line 547
    invoke-direct/range {v16 .. v21}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 548
    .line 549
    .line 550
    throw v16

    .line 551
    :pswitch_1
    iget-object v0, v0, Lhj;->b:Ljava/lang/Object;

    .line 552
    .line 553
    check-cast v0, Lij;

    .line 554
    .line 555
    new-instance v2, Ljava/util/LinkedHashMap;

    .line 556
    .line 557
    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 558
    .line 559
    .line 560
    instance-of v7, v1, Lbs0;

    .line 561
    .line 562
    const-string v17, "while constructing an ordered map"

    .line 563
    .line 564
    if-eqz v7, :cond_c

    .line 565
    .line 566
    iget-object v3, v1, Lph0;->b:Lpb0;

    .line 567
    .line 568
    check-cast v1, Lbs0;

    .line 569
    .line 570
    iget-object v1, v1, Lbs0;->k:Ljava/util/ArrayList;

    .line 571
    .line 572
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 573
    .line 574
    .line 575
    move-result v7

    .line 576
    move v8, v10

    .line 577
    :goto_4
    if-ge v8, v7, :cond_b

    .line 578
    .line 579
    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 580
    .line 581
    .line 582
    move-result-object v9

    .line 583
    add-int/lit8 v8, v8, 0x1

    .line 584
    .line 585
    check-cast v9, Lph0;

    .line 586
    .line 587
    instance-of v11, v9, Llb0;

    .line 588
    .line 589
    if-eqz v11, :cond_a

    .line 590
    .line 591
    check-cast v9, Llb0;

    .line 592
    .line 593
    iget-object v11, v9, Llb0;->k:Ljava/util/List;

    .line 594
    .line 595
    invoke-interface {v11}, Ljava/util/List;->size()I

    .line 596
    .line 597
    .line 598
    move-result v11

    .line 599
    iget-object v12, v9, Llb0;->k:Ljava/util/List;

    .line 600
    .line 601
    const/4 v15, 0x1

    .line 602
    if-ne v11, v15, :cond_9

    .line 603
    .line 604
    invoke-interface {v12, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 605
    .line 606
    .line 607
    move-result-object v11

    .line 608
    check-cast v11, Lsh0;

    .line 609
    .line 610
    iget-object v11, v11, Lsh0;->a:Lph0;

    .line 611
    .line 612
    iget-object v9, v9, Llb0;->k:Ljava/util/List;

    .line 613
    .line 614
    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 615
    .line 616
    .line 617
    move-result-object v9

    .line 618
    check-cast v9, Lsh0;

    .line 619
    .line 620
    iget-object v9, v9, Lsh0;->b:Lph0;

    .line 621
    .line 622
    invoke-virtual {v0, v11}, Lmc;->c(Lph0;)Ljava/lang/Object;

    .line 623
    .line 624
    .line 625
    move-result-object v11

    .line 626
    invoke-virtual {v0, v9}, Lmc;->c(Lph0;)Ljava/lang/Object;

    .line 627
    .line 628
    .line 629
    move-result-object v9

    .line 630
    invoke-interface {v2, v11, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 631
    .line 632
    .line 633
    goto :goto_4

    .line 634
    :cond_9
    new-instance v16, Ljj;

    .line 635
    .line 636
    new-instance v0, Ljava/lang/StringBuilder;

    .line 637
    .line 638
    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 639
    .line 640
    .line 641
    invoke-interface {v12}, Ljava/util/List;->size()I

    .line 642
    .line 643
    .line 644
    move-result v1

    .line 645
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 646
    .line 647
    .line 648
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 649
    .line 650
    .line 651
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 652
    .line 653
    .line 654
    move-result-object v19

    .line 655
    iget-object v0, v9, Lph0;->b:Lpb0;

    .line 656
    .line 657
    const/16 v21, 0x0

    .line 658
    .line 659
    move-object/from16 v20, v0

    .line 660
    .line 661
    move-object/from16 v18, v3

    .line 662
    .line 663
    invoke-direct/range {v16 .. v21}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 664
    .line 665
    .line 666
    throw v16

    .line 667
    :cond_a
    move-object/from16 v18, v3

    .line 668
    .line 669
    new-instance v16, Ljj;

    .line 670
    .line 671
    new-instance v0, Ljava/lang/StringBuilder;

    .line 672
    .line 673
    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 674
    .line 675
    .line 676
    invoke-virtual {v9}, Lph0;->a()Lrh0;

    .line 677
    .line 678
    .line 679
    move-result-object v1

    .line 680
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 681
    .line 682
    .line 683
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 684
    .line 685
    .line 686
    move-result-object v19

    .line 687
    iget-object v0, v9, Lph0;->b:Lpb0;

    .line 688
    .line 689
    const/16 v21, 0x0

    .line 690
    .line 691
    move-object/from16 v20, v0

    .line 692
    .line 693
    invoke-direct/range {v16 .. v21}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 694
    .line 695
    .line 696
    throw v16

    .line 697
    :cond_b
    return-object v2

    .line 698
    :cond_c
    new-instance v16, Ljj;

    .line 699
    .line 700
    iget-object v0, v1, Lph0;->b:Lpb0;

    .line 701
    .line 702
    new-instance v2, Ljava/lang/StringBuilder;

    .line 703
    .line 704
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 705
    .line 706
    .line 707
    invoke-virtual {v1}, Lph0;->a()Lrh0;

    .line 708
    .line 709
    .line 710
    move-result-object v3

    .line 711
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 712
    .line 713
    .line 714
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 715
    .line 716
    .line 717
    move-result-object v19

    .line 718
    iget-object v1, v1, Lph0;->b:Lpb0;

    .line 719
    .line 720
    const/16 v21, 0x0

    .line 721
    .line 722
    move-object/from16 v18, v0

    .line 723
    .line 724
    move-object/from16 v20, v1

    .line 725
    .line 726
    invoke-direct/range {v16 .. v21}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 727
    .line 728
    .line 729
    throw v16

    .line 730
    :pswitch_2
    iget-object v0, v0, Lhj;->b:Ljava/lang/Object;

    .line 731
    .line 732
    check-cast v0, Lij;

    .line 733
    .line 734
    move-object v2, v1

    .line 735
    check-cast v2, Lrq0;

    .line 736
    .line 737
    iget-object v2, v2, Lrq0;->k:Ljava/lang/String;

    .line 738
    .line 739
    const-string v3, "_"

    .line 740
    .line 741
    const-string v4, ""

    .line 742
    .line 743
    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 744
    .line 745
    .line 746
    move-result-object v2

    .line 747
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    .line 748
    .line 749
    .line 750
    move-result v3

    .line 751
    if-nez v3, :cond_15

    .line 752
    .line 753
    invoke-virtual {v2, v10}, Ljava/lang/String;->charAt(I)C

    .line 754
    .line 755
    .line 756
    move-result v1

    .line 757
    const/16 v3, 0x2d

    .line 758
    .line 759
    const/4 v4, -0x1

    .line 760
    if-ne v1, v3, :cond_d

    .line 761
    .line 762
    const/4 v15, 0x1

    .line 763
    invoke-virtual {v2, v15}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 764
    .line 765
    .line 766
    move-result-object v2

    .line 767
    move v1, v4

    .line 768
    goto :goto_5

    .line 769
    :cond_d
    const/4 v15, 0x1

    .line 770
    const/16 v3, 0x2b

    .line 771
    .line 772
    if-ne v1, v3, :cond_e

    .line 773
    .line 774
    invoke-virtual {v2, v15}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 775
    .line 776
    .line 777
    move-result-object v2

    .line 778
    :cond_e
    const/4 v1, 0x1

    .line 779
    :goto_5
    const-string v3, "0"

    .line 780
    .line 781
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 782
    .line 783
    .line 784
    move-result v5

    .line 785
    if-eqz v5, :cond_f

    .line 786
    .line 787
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 788
    .line 789
    .line 790
    move-result-object v0

    .line 791
    goto :goto_8

    .line 792
    :cond_f
    const-string v5, "0b"

    .line 793
    .line 794
    invoke-virtual {v2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 795
    .line 796
    .line 797
    move-result v5

    .line 798
    if-eqz v5, :cond_10

    .line 799
    .line 800
    const/4 v5, 0x2

    .line 801
    invoke-virtual {v2, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 802
    .line 803
    .line 804
    move-result-object v2

    .line 805
    move v8, v5

    .line 806
    goto :goto_6

    .line 807
    :cond_10
    const/4 v5, 0x2

    .line 808
    const-string v6, "0x"

    .line 809
    .line 810
    invoke-virtual {v2, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 811
    .line 812
    .line 813
    move-result v6

    .line 814
    if-eqz v6, :cond_11

    .line 815
    .line 816
    invoke-virtual {v2, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 817
    .line 818
    .line 819
    move-result-object v2

    .line 820
    const/16 v8, 0x10

    .line 821
    .line 822
    goto :goto_6

    .line 823
    :cond_11
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 824
    .line 825
    .line 826
    move-result v3

    .line 827
    if-eqz v3, :cond_12

    .line 828
    .line 829
    const/4 v15, 0x1

    .line 830
    invoke-virtual {v2, v15}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 831
    .line 832
    .line 833
    move-result-object v2

    .line 834
    :goto_6
    invoke-static {v0, v1, v2, v8}, Lij;->i(Lij;ILjava/lang/String;I)Ljava/lang/Number;

    .line 835
    .line 836
    .line 837
    move-result-object v0

    .line 838
    goto :goto_8

    .line 839
    :cond_12
    const/16 v3, 0x3a

    .line 840
    .line 841
    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    .line 842
    .line 843
    .line 844
    move-result v3

    .line 845
    const/16 v5, 0xa

    .line 846
    .line 847
    if-eq v3, v4, :cond_14

    .line 848
    .line 849
    invoke-virtual {v2, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 850
    .line 851
    .line 852
    move-result-object v2

    .line 853
    array-length v3, v2

    .line 854
    move v4, v10

    .line 855
    const/4 v6, 0x1

    .line 856
    :goto_7
    if-ge v10, v3, :cond_13

    .line 857
    .line 858
    int-to-long v7, v4

    .line 859
    sub-int v4, v3, v10

    .line 860
    .line 861
    const/4 v15, 0x1

    .line 862
    sub-int/2addr v4, v15

    .line 863
    aget-object v4, v2, v4

    .line 864
    .line 865
    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 866
    .line 867
    .line 868
    move-result-wide v11

    .line 869
    int-to-long v13, v6

    .line 870
    mul-long/2addr v11, v13

    .line 871
    add-long/2addr v11, v7

    .line 872
    long-to-int v4, v11

    .line 873
    mul-int/lit8 v6, v6, 0x3c

    .line 874
    .line 875
    add-int/lit8 v10, v10, 0x1

    .line 876
    .line 877
    goto :goto_7

    .line 878
    :cond_13
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 879
    .line 880
    .line 881
    move-result-object v2

    .line 882
    invoke-static {v0, v1, v2, v5}, Lij;->i(Lij;ILjava/lang/String;I)Ljava/lang/Number;

    .line 883
    .line 884
    .line 885
    move-result-object v0

    .line 886
    goto :goto_8

    .line 887
    :cond_14
    invoke-static {v0, v1, v2, v5}, Lij;->i(Lij;ILjava/lang/String;I)Ljava/lang/Number;

    .line 888
    .line 889
    .line 890
    move-result-object v0

    .line 891
    :goto_8
    return-object v0

    .line 892
    :cond_15
    new-instance v0, Ljj;

    .line 893
    .line 894
    iget-object v3, v1, Lph0;->b:Lpb0;

    .line 895
    .line 896
    const-string v4, "found empty value"

    .line 897
    .line 898
    const/4 v6, 0x0

    .line 899
    const-string v2, "while constructing an int"

    .line 900
    .line 901
    move-object v5, v3

    .line 902
    move-object v1, v0

    .line 903
    invoke-direct/range {v1 .. v6}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 904
    .line 905
    .line 906
    throw v1

    .line 907
    :pswitch_3
    check-cast v1, Lrq0;

    .line 908
    .line 909
    iget-object v2, v1, Lph0;->d:Ljava/lang/Class;

    .line 910
    .line 911
    iget-object v3, v0, Lhj;->b:Ljava/lang/Object;

    .line 912
    .line 913
    check-cast v3, Lij;

    .line 914
    .line 915
    invoke-virtual {v3, v2, v1, v10}, Lmc;->f(Ljava/lang/Class;Lph0;Z)Ljava/lang/Object;

    .line 916
    .line 917
    .line 918
    move-result-object v3

    .line 919
    sget-object v4, Lmc;->o:Ljava/lang/Object;

    .line 920
    .line 921
    if-eq v3, v4, :cond_16

    .line 922
    .line 923
    goto/16 :goto_d

    .line 924
    .line 925
    :cond_16
    invoke-virtual {v2}, Ljava/lang/Class;->isPrimitive()Z

    .line 926
    .line 927
    .line 928
    move-result v3

    .line 929
    if-nez v3, :cond_1c

    .line 930
    .line 931
    const-class v3, Ljava/lang/String;

    .line 932
    .line 933
    if-eq v2, v3, :cond_1c

    .line 934
    .line 935
    const-class v4, Ljava/lang/Number;

    .line 936
    .line 937
    invoke-virtual {v4, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 938
    .line 939
    .line 940
    move-result v4

    .line 941
    if-nez v4, :cond_1c

    .line 942
    .line 943
    const-class v4, Ljava/lang/Boolean;

    .line 944
    .line 945
    if-eq v2, v4, :cond_1c

    .line 946
    .line 947
    const-class v4, Ljava/util/Date;

    .line 948
    .line 949
    invoke-virtual {v4, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 950
    .line 951
    .line 952
    move-result v4

    .line 953
    if-nez v4, :cond_1c

    .line 954
    .line 955
    const-class v4, Ljava/lang/Character;

    .line 956
    .line 957
    if-eq v2, v4, :cond_1c

    .line 958
    .line 959
    const-class v4, Ljava/math/BigInteger;

    .line 960
    .line 961
    if-eq v2, v4, :cond_1c

    .line 962
    .line 963
    const-class v4, Ljava/math/BigDecimal;

    .line 964
    .line 965
    if-eq v2, v4, :cond_1c

    .line 966
    .line 967
    const-class v4, Ljava/lang/Enum;

    .line 968
    .line 969
    invoke-virtual {v4, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 970
    .line 971
    .line 972
    move-result v4

    .line 973
    if-nez v4, :cond_1c

    .line 974
    .line 975
    sget-object v4, Lww0;->h:Lww0;

    .line 976
    .line 977
    iget-object v5, v1, Lph0;->a:Lww0;

    .line 978
    .line 979
    invoke-virtual {v4, v5}, Lww0;->equals(Ljava/lang/Object;)Z

    .line 980
    .line 981
    .line 982
    move-result v4

    .line 983
    if-nez v4, :cond_1c

    .line 984
    .line 985
    const-class v4, Ljava/util/Calendar;

    .line 986
    .line 987
    invoke-virtual {v4, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 988
    .line 989
    .line 990
    move-result v4

    .line 991
    if-nez v4, :cond_1c

    .line 992
    .line 993
    const-class v4, Ljava/util/UUID;

    .line 994
    .line 995
    if-ne v2, v4, :cond_17

    .line 996
    .line 997
    goto/16 :goto_c

    .line 998
    .line 999
    :cond_17
    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredConstructors()[Ljava/lang/reflect/Constructor;

    .line 1000
    .line 1001
    .line 1002
    move-result-object v4

    .line 1003
    array-length v5, v4

    .line 1004
    const/4 v6, 0x0

    .line 1005
    move-object v8, v6

    .line 1006
    move v7, v10

    .line 1007
    move v9, v7

    .line 1008
    :goto_9
    if-ge v7, v5, :cond_19

    .line 1009
    .line 1010
    aget-object v11, v4, v7

    .line 1011
    .line 1012
    invoke-virtual {v11}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    .line 1013
    .line 1014
    .line 1015
    move-result-object v12

    .line 1016
    array-length v12, v12

    .line 1017
    const/4 v15, 0x1

    .line 1018
    if-ne v12, v15, :cond_18

    .line 1019
    .line 1020
    add-int/lit8 v9, v9, 0x1

    .line 1021
    .line 1022
    move-object v8, v11

    .line 1023
    :cond_18
    add-int/lit8 v7, v7, 0x1

    .line 1024
    .line 1025
    goto :goto_9

    .line 1026
    :cond_19
    const/4 v15, 0x1

    .line 1027
    if-eqz v8, :cond_1b

    .line 1028
    .line 1029
    const-string v4, "Can\'t construct a java object for scalar "

    .line 1030
    .line 1031
    if-ne v9, v15, :cond_1a

    .line 1032
    .line 1033
    invoke-virtual {v8}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    .line 1034
    .line 1035
    .line 1036
    move-result-object v2

    .line 1037
    aget-object v2, v2, v10

    .line 1038
    .line 1039
    invoke-virtual {v0, v2, v1}, Lhj;->c(Ljava/lang/Class;Lrq0;)Ljava/lang/Object;

    .line 1040
    .line 1041
    .line 1042
    move-result-object v0

    .line 1043
    :goto_a
    const/4 v15, 0x1

    .line 1044
    goto :goto_b

    .line 1045
    :cond_1a
    iget-object v0, v1, Lrq0;->k:Ljava/lang/String;

    .line 1046
    .line 1047
    :try_start_0
    filled-new-array {v3}, [Ljava/lang/Class;

    .line 1048
    .line 1049
    .line 1050
    move-result-object v3

    .line 1051
    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    .line 1052
    .line 1053
    .line 1054
    move-result-object v8
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 1055
    goto :goto_a

    .line 1056
    :goto_b
    :try_start_1
    invoke-virtual {v8, v15}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 1057
    .line 1058
    .line 1059
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 1060
    .line 1061
    .line 1062
    move-result-object v0

    .line 1063
    invoke-virtual {v8, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    .line 1064
    .line 1065
    .line 1066
    move-result-object v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 1067
    goto :goto_d

    .line 1068
    :catch_0
    move-exception v0

    .line 1069
    move-object v10, v0

    .line 1070
    new-instance v5, Ljj;

    .line 1071
    .line 1072
    new-instance v0, Ljava/lang/StringBuilder;

    .line 1073
    .line 1074
    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1075
    .line 1076
    .line 1077
    iget-object v2, v1, Lph0;->a:Lww0;

    .line 1078
    .line 1079
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1080
    .line 1081
    .line 1082
    const-string v2, "; exception="

    .line 1083
    .line 1084
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1085
    .line 1086
    .line 1087
    invoke-virtual {v10}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 1088
    .line 1089
    .line 1090
    move-result-object v2

    .line 1091
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1092
    .line 1093
    .line 1094
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1095
    .line 1096
    .line 1097
    move-result-object v8

    .line 1098
    iget-object v9, v1, Lph0;->b:Lpb0;

    .line 1099
    .line 1100
    const/4 v6, 0x0

    .line 1101
    const/4 v7, 0x0

    .line 1102
    invoke-direct/range {v5 .. v10}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 1103
    .line 1104
    .line 1105
    throw v5

    .line 1106
    :catch_1
    move-exception v0

    .line 1107
    new-instance v2, Lj61;

    .line 1108
    .line 1109
    new-instance v3, Ljava/lang/StringBuilder;

    .line 1110
    .line 1111
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1112
    .line 1113
    .line 1114
    iget-object v1, v1, Lph0;->a:Lww0;

    .line 1115
    .line 1116
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1117
    .line 1118
    .line 1119
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 1120
    .line 1121
    .line 1122
    move-result-object v1

    .line 1123
    const-string v4, "; No String constructor found. Exception="

    .line 1124
    .line 1125
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1126
    .line 1127
    .line 1128
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1129
    .line 1130
    .line 1131
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1132
    .line 1133
    .line 1134
    move-result-object v1

    .line 1135
    invoke-direct {v2, v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1136
    .line 1137
    .line 1138
    throw v2

    .line 1139
    :cond_1b
    const-string v0, "No single argument constructor found for "

    .line 1140
    .line 1141
    invoke-static {v2, v0}, Lw9;->h(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1142
    .line 1143
    .line 1144
    move-object v3, v6

    .line 1145
    goto :goto_d

    .line 1146
    :cond_1c
    :goto_c
    invoke-virtual {v0, v2, v1}, Lhj;->c(Ljava/lang/Class;Lrq0;)Ljava/lang/Object;

    .line 1147
    .line 1148
    .line 1149
    move-result-object v3

    .line 1150
    :goto_d
    return-object v3

    .line 1151
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public c(Ljava/lang/Class;Lrq0;)Ljava/lang/Object;
    .locals 11

    .line 1
    iget-object p0, p0, Lhj;->b:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lij;

    .line 4
    .line 5
    iget-object v0, p0, Lmc;->b:Ljava/util/HashMap;

    .line 6
    .line 7
    const-class v1, Ljava/lang/String;

    .line 8
    .line 9
    if-ne p1, v1, :cond_0

    .line 10
    .line 11
    sget-object p0, Lww0;->n:Lww0;

    .line 12
    .line 13
    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    check-cast p0, Ldj;

    .line 18
    .line 19
    invoke-interface {p0, p2}, Ldj;->a(Lph0;)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    return-object p0

    .line 24
    :cond_0
    const-class v1, Ljava/lang/Boolean;

    .line 25
    .line 26
    if-eq p1, v1, :cond_1c

    .line 27
    .line 28
    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    .line 29
    .line 30
    if-ne p1, v1, :cond_1

    .line 31
    .line 32
    goto/16 :goto_8

    .line 33
    .line 34
    :cond_1
    const-class v1, Ljava/lang/Character;

    .line 35
    .line 36
    const/4 v2, 0x0

    .line 37
    if-eq p1, v1, :cond_19

    .line 38
    .line 39
    sget-object v1, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    .line 40
    .line 41
    if-ne p1, v1, :cond_2

    .line 42
    .line 43
    goto/16 :goto_7

    .line 44
    .line 45
    :cond_2
    const-class v1, Ljava/util/Date;

    .line 46
    .line 47
    invoke-virtual {v1, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 48
    .line 49
    .line 50
    move-result v3

    .line 51
    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    .line 52
    .line 53
    if-eqz v3, :cond_4

    .line 54
    .line 55
    sget-object p0, Lww0;->k:Lww0;

    .line 56
    .line 57
    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    check-cast p0, Ldj;

    .line 62
    .line 63
    invoke-interface {p0, p2}, Ldj;->a(Lph0;)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    check-cast p0, Ljava/util/Date;

    .line 68
    .line 69
    if-ne p1, v1, :cond_3

    .line 70
    .line 71
    return-object p0

    .line 72
    :cond_3
    :try_start_0
    filled-new-array {v4}, [Ljava/lang/Class;

    .line 73
    .line 74
    .line 75
    move-result-object p2

    .line 76
    invoke-virtual {p1, p2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    .line 77
    .line 78
    .line 79
    move-result-object p2

    .line 80
    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    .line 81
    .line 82
    .line 83
    move-result-wide v0

    .line 84
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 85
    .line 86
    .line 87
    move-result-object p0

    .line 88
    filled-new-array {p0}, [Ljava/lang/Object;

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    invoke-virtual {p2, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 96
    return-object p0

    .line 97
    :catch_0
    new-instance p0, Lj61;

    .line 98
    .line 99
    new-instance p2, Ljava/lang/StringBuilder;

    .line 100
    .line 101
    const-string v0, "Cannot construct: \'"

    .line 102
    .line 103
    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 104
    .line 105
    .line 106
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 107
    .line 108
    .line 109
    const-string p1, "\'"

    .line 110
    .line 111
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    .line 113
    .line 114
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 115
    .line 116
    .line 117
    move-result-object p1

    .line 118
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 119
    .line 120
    .line 121
    throw p0

    .line 122
    :catch_1
    move-exception p0

    .line 123
    throw p0

    .line 124
    :cond_4
    const-class v1, Ljava/math/BigDecimal;

    .line 125
    .line 126
    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    .line 127
    .line 128
    const-class v5, Ljava/lang/Float;

    .line 129
    .line 130
    if-eq p1, v5, :cond_15

    .line 131
    .line 132
    const-class v6, Ljava/lang/Double;

    .line 133
    .line 134
    if-eq p1, v6, :cond_15

    .line 135
    .line 136
    if-eq p1, v3, :cond_15

    .line 137
    .line 138
    sget-object v6, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    .line 139
    .line 140
    if-eq p1, v6, :cond_15

    .line 141
    .line 142
    if-ne p1, v1, :cond_5

    .line 143
    .line 144
    goto/16 :goto_5

    .line 145
    .line 146
    :cond_5
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    .line 147
    .line 148
    sget-object v3, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    .line 149
    .line 150
    sget-object v5, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    .line 151
    .line 152
    const-class v6, Ljava/lang/Long;

    .line 153
    .line 154
    const-class v7, Ljava/lang/Integer;

    .line 155
    .line 156
    const-class v8, Ljava/lang/Short;

    .line 157
    .line 158
    const-class v9, Ljava/lang/Byte;

    .line 159
    .line 160
    if-eq p1, v9, :cond_c

    .line 161
    .line 162
    if-eq p1, v8, :cond_c

    .line 163
    .line 164
    if-eq p1, v7, :cond_c

    .line 165
    .line 166
    if-eq p1, v6, :cond_c

    .line 167
    .line 168
    const-class v10, Ljava/math/BigInteger;

    .line 169
    .line 170
    if-eq p1, v10, :cond_c

    .line 171
    .line 172
    if-eq p1, v5, :cond_c

    .line 173
    .line 174
    if-eq p1, v3, :cond_c

    .line 175
    .line 176
    if-eq p1, v1, :cond_c

    .line 177
    .line 178
    if-ne p1, v4, :cond_6

    .line 179
    .line 180
    goto :goto_0

    .line 181
    :cond_6
    const-class v1, Ljava/lang/Enum;

    .line 182
    .line 183
    invoke-virtual {v1, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 184
    .line 185
    .line 186
    move-result v1

    .line 187
    if-eqz v1, :cond_7

    .line 188
    .line 189
    iget-object p2, p2, Lrq0;->k:Ljava/lang/String;

    .line 190
    .line 191
    :try_start_1
    iget-object p0, p0, Lmc;->n:Ly71;

    .line 192
    .line 193
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 194
    .line 195
    .line 196
    invoke-static {p1, p2}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 197
    .line 198
    .line 199
    move-result-object p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    .line 200
    return-object p0

    .line 201
    :catch_2
    const-string p0, "\' for enum class: "

    .line 202
    .line 203
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 204
    .line 205
    .line 206
    move-result-object p1

    .line 207
    const-string v0, "Unable to find enum value \'"

    .line 208
    .line 209
    invoke-static {v0, p2, p0, p1}, Lyf0;->l(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 210
    .line 211
    .line 212
    return-object v2

    .line 213
    :cond_7
    const-class v1, Ljava/util/Calendar;

    .line 214
    .line 215
    invoke-virtual {v1, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 216
    .line 217
    .line 218
    move-result v1

    .line 219
    if-eqz v1, :cond_8

    .line 220
    .line 221
    new-instance p0, Lhj;

    .line 222
    .line 223
    invoke-direct {p0}, Lhj;-><init>()V

    .line 224
    .line 225
    .line 226
    invoke-virtual {p0, p2}, Lhj;->a(Lph0;)Ljava/lang/Object;

    .line 227
    .line 228
    .line 229
    iget-object p0, p0, Lhj;->b:Ljava/lang/Object;

    .line 230
    .line 231
    check-cast p0, Ljava/util/Calendar;

    .line 232
    .line 233
    return-object p0

    .line 234
    :cond_8
    const-class v1, Ljava/lang/Number;

    .line 235
    .line 236
    invoke-virtual {v1, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 237
    .line 238
    .line 239
    move-result v1

    .line 240
    if-eqz v1, :cond_9

    .line 241
    .line 242
    new-instance p1, Lgq0;

    .line 243
    .line 244
    const/4 v0, 0x3

    .line 245
    invoke-direct {p1, p0, v0}, Lgq0;-><init>(Lij;I)V

    .line 246
    .line 247
    .line 248
    invoke-virtual {p1, p2}, Lgq0;->a(Lph0;)Ljava/lang/Object;

    .line 249
    .line 250
    .line 251
    move-result-object p0

    .line 252
    return-object p0

    .line 253
    :cond_9
    const-class p0, Ljava/util/UUID;

    .line 254
    .line 255
    if-ne p0, p1, :cond_a

    .line 256
    .line 257
    iget-object p0, p2, Lrq0;->k:Ljava/lang/String;

    .line 258
    .line 259
    invoke-static {p0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    .line 260
    .line 261
    .line 262
    move-result-object p0

    .line 263
    return-object p0

    .line 264
    :cond_a
    iget-object p0, p2, Lph0;->a:Lww0;

    .line 265
    .line 266
    invoke-virtual {v0, p0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 267
    .line 268
    .line 269
    move-result p0

    .line 270
    if-eqz p0, :cond_b

    .line 271
    .line 272
    iget-object p0, p2, Lph0;->a:Lww0;

    .line 273
    .line 274
    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 275
    .line 276
    .line 277
    move-result-object p0

    .line 278
    check-cast p0, Ldj;

    .line 279
    .line 280
    invoke-interface {p0, p2}, Ldj;->a(Lph0;)Ljava/lang/Object;

    .line 281
    .line 282
    .line 283
    move-result-object p0

    .line 284
    return-object p0

    .line 285
    :cond_b
    const-string p0, "Unsupported class: "

    .line 286
    .line 287
    invoke-static {p1, p0}, Lw9;->h(Ljava/lang/Object;Ljava/lang/String;)V

    .line 288
    .line 289
    .line 290
    return-object v2

    .line 291
    :cond_c
    :goto_0
    sget-object p0, Lww0;->i:Lww0;

    .line 292
    .line 293
    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 294
    .line 295
    .line 296
    move-result-object p0

    .line 297
    check-cast p0, Ldj;

    .line 298
    .line 299
    invoke-interface {p0, p2}, Ldj;->a(Lph0;)Ljava/lang/Object;

    .line 300
    .line 301
    .line 302
    move-result-object p0

    .line 303
    if-eq p1, v9, :cond_14

    .line 304
    .line 305
    if-ne p1, v5, :cond_d

    .line 306
    .line 307
    goto :goto_4

    .line 308
    :cond_d
    if-eq p1, v8, :cond_13

    .line 309
    .line 310
    if-ne p1, v3, :cond_e

    .line 311
    .line 312
    goto :goto_3

    .line 313
    :cond_e
    if-eq p1, v7, :cond_12

    .line 314
    .line 315
    if-ne p1, v1, :cond_f

    .line 316
    .line 317
    goto :goto_2

    .line 318
    :cond_f
    if-eq p1, v6, :cond_11

    .line 319
    .line 320
    if-ne p1, v4, :cond_10

    .line 321
    .line 322
    goto :goto_1

    .line 323
    :cond_10
    new-instance p1, Ljava/math/BigInteger;

    .line 324
    .line 325
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 326
    .line 327
    .line 328
    move-result-object p0

    .line 329
    invoke-direct {p1, p0}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    .line 330
    .line 331
    .line 332
    return-object p1

    .line 333
    :cond_11
    :goto_1
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 334
    .line 335
    .line 336
    move-result-object p0

    .line 337
    invoke-static {p0}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    .line 338
    .line 339
    .line 340
    move-result-object p0

    .line 341
    return-object p0

    .line 342
    :cond_12
    :goto_2
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 343
    .line 344
    .line 345
    move-result-object p0

    .line 346
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 347
    .line 348
    .line 349
    move-result p0

    .line 350
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 351
    .line 352
    .line 353
    move-result-object p0

    .line 354
    return-object p0

    .line 355
    :cond_13
    :goto_3
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 356
    .line 357
    .line 358
    move-result-object p0

    .line 359
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    .line 360
    .line 361
    .line 362
    move-result-object p0

    .line 363
    invoke-virtual {p0}, Ljava/lang/Integer;->shortValue()S

    .line 364
    .line 365
    .line 366
    move-result p0

    .line 367
    invoke-static {p0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    .line 368
    .line 369
    .line 370
    move-result-object p0

    .line 371
    return-object p0

    .line 372
    :cond_14
    :goto_4
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 373
    .line 374
    .line 375
    move-result-object p0

    .line 376
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    .line 377
    .line 378
    .line 379
    move-result-object p0

    .line 380
    invoke-virtual {p0}, Ljava/lang/Integer;->byteValue()B

    .line 381
    .line 382
    .line 383
    move-result p0

    .line 384
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 385
    .line 386
    .line 387
    move-result-object p0

    .line 388
    return-object p0

    .line 389
    :cond_15
    :goto_5
    if-ne p1, v1, :cond_16

    .line 390
    .line 391
    new-instance p0, Ljava/math/BigDecimal;

    .line 392
    .line 393
    iget-object p1, p2, Lrq0;->k:Ljava/lang/String;

    .line 394
    .line 395
    invoke-direct {p0, p1}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    .line 396
    .line 397
    .line 398
    return-object p0

    .line 399
    :cond_16
    sget-object p0, Lww0;->j:Lww0;

    .line 400
    .line 401
    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 402
    .line 403
    .line 404
    move-result-object p0

    .line 405
    check-cast p0, Ldj;

    .line 406
    .line 407
    invoke-interface {p0, p2}, Ldj;->a(Lph0;)Ljava/lang/Object;

    .line 408
    .line 409
    .line 410
    move-result-object p0

    .line 411
    if-eq p1, v5, :cond_18

    .line 412
    .line 413
    if-ne p1, v3, :cond_17

    .line 414
    .line 415
    goto :goto_6

    .line 416
    :cond_17
    return-object p0

    .line 417
    :cond_18
    :goto_6
    check-cast p0, Ljava/lang/Double;

    .line 418
    .line 419
    invoke-virtual {p0}, Ljava/lang/Double;->floatValue()F

    .line 420
    .line 421
    .line 422
    move-result p0

    .line 423
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 424
    .line 425
    .line 426
    move-result-object p0

    .line 427
    return-object p0

    .line 428
    :cond_19
    :goto_7
    sget-object p0, Lww0;->n:Lww0;

    .line 429
    .line 430
    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 431
    .line 432
    .line 433
    move-result-object p0

    .line 434
    check-cast p0, Ldj;

    .line 435
    .line 436
    invoke-interface {p0, p2}, Ldj;->a(Lph0;)Ljava/lang/Object;

    .line 437
    .line 438
    .line 439
    move-result-object p0

    .line 440
    check-cast p0, Ljava/lang/String;

    .line 441
    .line 442
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 443
    .line 444
    .line 445
    move-result p1

    .line 446
    if-nez p1, :cond_1a

    .line 447
    .line 448
    return-object v2

    .line 449
    :cond_1a
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 450
    .line 451
    .line 452
    move-result p1

    .line 453
    const/4 p2, 0x1

    .line 454
    if-ne p1, p2, :cond_1b

    .line 455
    .line 456
    const/4 p1, 0x0

    .line 457
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    .line 458
    .line 459
    .line 460
    move-result p0

    .line 461
    invoke-static {p0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 462
    .line 463
    .line 464
    move-result-object p0

    .line 465
    return-object p0

    .line 466
    :cond_1b
    new-instance p1, Lj61;

    .line 467
    .line 468
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 469
    .line 470
    .line 471
    move-result p2

    .line 472
    new-instance v0, Ljava/lang/StringBuilder;

    .line 473
    .line 474
    const-string v1, "Invalid node Character: \'"

    .line 475
    .line 476
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 477
    .line 478
    .line 479
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 480
    .line 481
    .line 482
    const-string p0, "\'; length: "

    .line 483
    .line 484
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 485
    .line 486
    .line 487
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 488
    .line 489
    .line 490
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 491
    .line 492
    .line 493
    move-result-object p0

    .line 494
    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 495
    .line 496
    .line 497
    throw p1

    .line 498
    :cond_1c
    :goto_8
    sget-object p0, Lww0;->l:Lww0;

    .line 499
    .line 500
    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 501
    .line 502
    .line 503
    move-result-object p0

    .line 504
    check-cast p0, Ldj;

    .line 505
    .line 506
    invoke-interface {p0, p2}, Ldj;->a(Lph0;)Ljava/lang/Object;

    .line 507
    .line 508
    .line 509
    move-result-object p0

    .line 510
    return-object p0
.end method
