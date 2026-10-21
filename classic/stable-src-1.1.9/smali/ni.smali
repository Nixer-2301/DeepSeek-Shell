.class public final Lni;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Lpj0;

.field public final b:Lip0;

.field public final c:Ljava/util/HashMap;

.field public final d:Ljava/util/HashSet;

.field public e:I

.field public final f:Ly71;

.field public final g:Lv6;

.field public final h:Lv6;

.field public i:I

.field public final j:I


# direct methods
.method public constructor <init>(Lpj0;Lip0;Ly71;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput v0, p0, Lni;->e:I

    .line 6
    .line 7
    iput v0, p0, Lni;->i:I

    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    if-eqz p2, :cond_1

    .line 11
    .line 12
    if-eqz p3, :cond_0

    .line 13
    .line 14
    iput-object p1, p0, Lni;->a:Lpj0;

    .line 15
    .line 16
    iput-object p2, p0, Lni;->b:Lip0;

    .line 17
    .line 18
    new-instance p2, Ljava/util/HashMap;

    .line 19
    .line 20
    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    .line 21
    .line 22
    .line 23
    iput-object p2, p0, Lni;->c:Ljava/util/HashMap;

    .line 24
    .line 25
    new-instance p2, Ljava/util/HashSet;

    .line 26
    .line 27
    invoke-direct {p2}, Ljava/util/HashSet;-><init>()V

    .line 28
    .line 29
    .line 30
    iput-object p2, p0, Lni;->d:Ljava/util/HashSet;

    .line 31
    .line 32
    iput-object p3, p0, Lni;->f:Ly71;

    .line 33
    .line 34
    new-instance p2, Lv6;

    .line 35
    .line 36
    const/4 p3, 0x1

    .line 37
    const/4 v0, 0x2

    .line 38
    filled-new-array {p3, v0}, [I

    .line 39
    .line 40
    .line 41
    move-result-object p3

    .line 42
    invoke-direct {p2, p1, p3}, Lv6;-><init>(Lpj0;[I)V

    .line 43
    .line 44
    .line 45
    iput-object p2, p0, Lni;->g:Lv6;

    .line 46
    .line 47
    new-instance p2, Lv6;

    .line 48
    .line 49
    const/4 p3, 0x3

    .line 50
    filled-new-array {p3}, [I

    .line 51
    .line 52
    .line 53
    move-result-object p3

    .line 54
    invoke-direct {p2, p1, p3}, Lv6;-><init>(Lpj0;[I)V

    .line 55
    .line 56
    .line 57
    iput-object p2, p0, Lni;->h:Lv6;

    .line 58
    .line 59
    const/16 p1, 0x32

    .line 60
    .line 61
    iput p1, p0, Lni;->j:I

    .line 62
    .line 63
    return-void

    .line 64
    :cond_0
    const-string p0, "LoaderOptions must be provided"

    .line 65
    .line 66
    invoke-static {p0}, Ls31;->f(Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    throw v0

    .line 70
    :cond_1
    const-string p0, "Resolver must be provided"

    .line 71
    .line 72
    invoke-static {p0}, Ls31;->f(Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    throw v0
.end method


# virtual methods
.method public final a(Llh;)Lph0;
    .locals 25

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v2, v0, Lni;->g:Lv6;

    .line 6
    .line 7
    invoke-virtual {v2}, Lv6;->g()V

    .line 8
    .line 9
    .line 10
    iget-object v3, v0, Lni;->d:Ljava/util/HashSet;

    .line 11
    .line 12
    if-eqz v1, :cond_0

    .line 13
    .line 14
    invoke-virtual {v3, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    :cond_0
    iget-object v4, v0, Lni;->a:Lpj0;

    .line 18
    .line 19
    const/4 v5, 0x1

    .line 20
    invoke-virtual {v4, v5}, Lpj0;->c(I)Z

    .line 21
    .line 22
    .line 23
    move-result v6

    .line 24
    iget-object v7, v0, Lni;->h:Lv6;

    .line 25
    .line 26
    iget-object v8, v0, Lni;->f:Ly71;

    .line 27
    .line 28
    const/4 v10, 0x0

    .line 29
    iget-object v9, v0, Lni;->c:Ljava/util/HashMap;

    .line 30
    .line 31
    if-eqz v6, :cond_5

    .line 32
    .line 33
    invoke-virtual {v4}, Lpj0;->d()Let;

    .line 34
    .line 35
    .line 36
    move-result-object v4

    .line 37
    check-cast v4, Lt3;

    .line 38
    .line 39
    iget-object v6, v4, Lqh0;->c:Ljava/lang/String;

    .line 40
    .line 41
    invoke-virtual {v9, v6}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 42
    .line 43
    .line 44
    move-result v11

    .line 45
    if-eqz v11, :cond_4

    .line 46
    .line 47
    invoke-virtual {v9, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object v4

    .line 51
    check-cast v4, Lph0;

    .line 52
    .line 53
    instance-of v6, v4, Lrq0;

    .line 54
    .line 55
    if-nez v6, :cond_2

    .line 56
    .line 57
    iget v6, v0, Lni;->e:I

    .line 58
    .line 59
    add-int/2addr v6, v5

    .line 60
    iput v6, v0, Lni;->e:I

    .line 61
    .line 62
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 63
    .line 64
    .line 65
    const/16 v0, 0x32

    .line 66
    .line 67
    if-gt v6, v0, :cond_1

    .line 68
    .line 69
    goto :goto_0

    .line 70
    :cond_1
    new-instance v0, Lj61;

    .line 71
    .line 72
    const-string v1, "Number of aliases for non-scalar nodes exceeds the specified max=50"

    .line 73
    .line 74
    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 75
    .line 76
    .line 77
    throw v0

    .line 78
    :cond_2
    :goto_0
    invoke-virtual {v3, v4}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 79
    .line 80
    .line 81
    move-result v0

    .line 82
    if-eqz v0, :cond_3

    .line 83
    .line 84
    iput-boolean v5, v4, Lph0;->e:Z

    .line 85
    .line 86
    :cond_3
    invoke-virtual {v2}, Lv6;->j()Ljava/util/List;

    .line 87
    .line 88
    .line 89
    invoke-virtual {v7}, Lv6;->g()V

    .line 90
    .line 91
    .line 92
    invoke-virtual {v7}, Lv6;->j()Ljava/util/List;

    .line 93
    .line 94
    .line 95
    goto/16 :goto_10

    .line 96
    .line 97
    :cond_4
    new-instance v9, Loi;

    .line 98
    .line 99
    const-string v0, "found undefined alias "

    .line 100
    .line 101
    invoke-static {v0, v6}, Lqt0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 102
    .line 103
    .line 104
    move-result-object v12

    .line 105
    iget-object v13, v4, Let;->a:Lpb0;

    .line 106
    .line 107
    const/4 v14, 0x0

    .line 108
    move-object v11, v10

    .line 109
    invoke-direct/range {v9 .. v14}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 110
    .line 111
    .line 112
    throw v9

    .line 113
    :cond_5
    invoke-virtual {v4}, Lpj0;->f()Let;

    .line 114
    .line 115
    .line 116
    move-result-object v6

    .line 117
    check-cast v6, Lqh0;

    .line 118
    .line 119
    iget-object v6, v6, Lqh0;->c:Ljava/lang/String;

    .line 120
    .line 121
    iget v11, v0, Lni;->i:I

    .line 122
    .line 123
    iget v12, v0, Lni;->j:I

    .line 124
    .line 125
    if-gt v11, v12, :cond_1f

    .line 126
    .line 127
    add-int/2addr v11, v5

    .line 128
    iput v11, v0, Lni;->i:I

    .line 129
    .line 130
    const/4 v11, 0x7

    .line 131
    invoke-virtual {v4, v11}, Lpj0;->c(I)Z

    .line 132
    .line 133
    .line 134
    move-result v11

    .line 135
    iget-object v12, v0, Lni;->b:Lip0;

    .line 136
    .line 137
    const-string v13, "Global tag is not allowed: "

    .line 138
    .line 139
    const-string v14, "!"

    .line 140
    .line 141
    if-eqz v11, :cond_a

    .line 142
    .line 143
    invoke-virtual {v2}, Lv6;->j()Ljava/util/List;

    .line 144
    .line 145
    .line 146
    move-result-object v2

    .line 147
    invoke-virtual {v4}, Lpj0;->d()Let;

    .line 148
    .line 149
    .line 150
    move-result-object v4

    .line 151
    check-cast v4, Lqq0;

    .line 152
    .line 153
    iget-object v11, v4, Lqq0;->d:Ljava/lang/String;

    .line 154
    .line 155
    if-eqz v11, :cond_8

    .line 156
    .line 157
    invoke-virtual {v11, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 158
    .line 159
    .line 160
    move-result v14

    .line 161
    if-eqz v14, :cond_6

    .line 162
    .line 163
    goto :goto_2

    .line 164
    :cond_6
    new-instance v12, Lww0;

    .line 165
    .line 166
    invoke-direct {v12, v11}, Lww0;-><init>(Ljava/lang/String;)V

    .line 167
    .line 168
    .line 169
    invoke-virtual {v12}, Lww0;->a()Z

    .line 170
    .line 171
    .line 172
    move-result v14

    .line 173
    if-nez v14, :cond_7

    .line 174
    .line 175
    const/4 v15, 0x0

    .line 176
    :goto_1
    move-object v14, v12

    .line 177
    goto :goto_3

    .line 178
    :cond_7
    iget-object v0, v8, Ly71;->j:Ljava/lang/Object;

    .line 179
    .line 180
    check-cast v0, Lbh;

    .line 181
    .line 182
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 183
    .line 184
    .line 185
    new-instance v9, Loi;

    .line 186
    .line 187
    invoke-virtual {v13, v11}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 188
    .line 189
    .line 190
    move-result-object v12

    .line 191
    iget-object v13, v4, Let;->a:Lpb0;

    .line 192
    .line 193
    const/4 v14, 0x0

    .line 194
    move-object v11, v10

    .line 195
    invoke-direct/range {v9 .. v14}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 196
    .line 197
    .line 198
    throw v9

    .line 199
    :cond_8
    :goto_2
    iget-object v8, v4, Lqq0;->f:Ljava/lang/String;

    .line 200
    .line 201
    iget-object v10, v4, Lqq0;->g:Le50;

    .line 202
    .line 203
    iget-boolean v10, v10, Le50;->a:Z

    .line 204
    .line 205
    sget-object v11, Lrh0;->c:Lrh0;

    .line 206
    .line 207
    invoke-virtual {v12, v11, v8, v10}, Lip0;->b(Lrh0;Ljava/lang/String;Z)Lww0;

    .line 208
    .line 209
    .line 210
    move-result-object v12

    .line 211
    move v15, v5

    .line 212
    goto :goto_1

    .line 213
    :goto_3
    new-instance v13, Lrq0;

    .line 214
    .line 215
    iget-object v8, v4, Lqq0;->f:Ljava/lang/String;

    .line 216
    .line 217
    iget-object v10, v4, Let;->a:Lpb0;

    .line 218
    .line 219
    iget-object v11, v4, Let;->b:Lpb0;

    .line 220
    .line 221
    iget-object v4, v4, Lqq0;->e:Lvq;

    .line 222
    .line 223
    move-object/from16 v19, v4

    .line 224
    .line 225
    move-object/from16 v16, v8

    .line 226
    .line 227
    move-object/from16 v17, v10

    .line 228
    .line 229
    move-object/from16 v18, v11

    .line 230
    .line 231
    invoke-direct/range {v13 .. v19}, Lrq0;-><init>(Lww0;ZLjava/lang/String;Lpb0;Lpb0;Lvq;)V

    .line 232
    .line 233
    .line 234
    if-eqz v6, :cond_9

    .line 235
    .line 236
    invoke-virtual {v9, v6, v13}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 237
    .line 238
    .line 239
    :cond_9
    iput-object v2, v13, Lph0;->g:Ljava/util/List;

    .line 240
    .line 241
    invoke-virtual {v7}, Lv6;->g()V

    .line 242
    .line 243
    .line 244
    invoke-virtual {v7}, Lv6;->j()Ljava/util/List;

    .line 245
    .line 246
    .line 247
    move-result-object v2

    .line 248
    iput-object v2, v13, Lph0;->f:Ljava/util/List;

    .line 249
    .line 250
    move-object v4, v13

    .line 251
    goto/16 :goto_f

    .line 252
    .line 253
    :cond_a
    const/16 v11, 0x9

    .line 254
    .line 255
    invoke-virtual {v4, v11}, Lpj0;->c(I)Z

    .line 256
    .line 257
    .line 258
    move-result v11

    .line 259
    move-object/from16 v16, v10

    .line 260
    .line 261
    sget-object v10, Luq;->j:Luq;

    .line 262
    .line 263
    if-eqz v11, :cond_14

    .line 264
    .line 265
    invoke-virtual {v4}, Lpj0;->d()Let;

    .line 266
    .line 267
    .line 268
    move-result-object v11

    .line 269
    check-cast v11, Lcs0;

    .line 270
    .line 271
    iget-object v15, v11, Lmh;->d:Ljava/lang/String;

    .line 272
    .line 273
    iget-object v5, v11, Lmh;->f:Luq;

    .line 274
    .line 275
    if-eqz v15, :cond_b

    .line 276
    .line 277
    invoke-virtual {v15, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 278
    .line 279
    .line 280
    move-result v14

    .line 281
    if-eqz v14, :cond_c

    .line 282
    .line 283
    :cond_b
    move-object/from16 v15, v16

    .line 284
    .line 285
    goto :goto_5

    .line 286
    :cond_c
    new-instance v12, Lww0;

    .line 287
    .line 288
    invoke-direct {v12, v15}, Lww0;-><init>(Ljava/lang/String;)V

    .line 289
    .line 290
    .line 291
    invoke-virtual {v12}, Lww0;->a()Z

    .line 292
    .line 293
    .line 294
    move-result v14

    .line 295
    if-nez v14, :cond_d

    .line 296
    .line 297
    const/16 v20, 0x0

    .line 298
    .line 299
    :goto_4
    move-object/from16 v19, v12

    .line 300
    .line 301
    goto :goto_6

    .line 302
    :cond_d
    iget-object v0, v8, Ly71;->j:Ljava/lang/Object;

    .line 303
    .line 304
    check-cast v0, Lbh;

    .line 305
    .line 306
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 307
    .line 308
    .line 309
    new-instance v9, Loi;

    .line 310
    .line 311
    invoke-virtual {v13, v15}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 312
    .line 313
    .line 314
    move-result-object v12

    .line 315
    iget-object v13, v11, Let;->a:Lpb0;

    .line 316
    .line 317
    const/4 v14, 0x0

    .line 318
    move-object/from16 v11, v16

    .line 319
    .line 320
    move-object/from16 v10, v16

    .line 321
    .line 322
    invoke-direct/range {v9 .. v14}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 323
    .line 324
    .line 325
    throw v9

    .line 326
    :goto_5
    sget-object v8, Lrh0;->j:Lrh0;

    .line 327
    .line 328
    iget-boolean v13, v11, Lmh;->e:Z

    .line 329
    .line 330
    invoke-virtual {v12, v8, v15, v13}, Lip0;->b(Lrh0;Ljava/lang/String;Z)Lww0;

    .line 331
    .line 332
    .line 333
    move-result-object v12

    .line 334
    const/16 v20, 0x1

    .line 335
    .line 336
    goto :goto_4

    .line 337
    :goto_6
    new-instance v21, Ljava/util/ArrayList;

    .line 338
    .line 339
    invoke-direct/range {v21 .. v21}, Ljava/util/ArrayList;-><init>()V

    .line 340
    .line 341
    .line 342
    new-instance v18, Lbs0;

    .line 343
    .line 344
    iget-object v8, v11, Let;->a:Lpb0;

    .line 345
    .line 346
    move-object/from16 v23, v5

    .line 347
    .line 348
    move-object/from16 v22, v8

    .line 349
    .line 350
    invoke-direct/range {v18 .. v23}, Lbs0;-><init>(Lww0;ZLjava/util/ArrayList;Lpb0;Luq;)V

    .line 351
    .line 352
    .line 353
    move-object/from16 v11, v18

    .line 354
    .line 355
    move-object/from16 v8, v21

    .line 356
    .line 357
    if-ne v10, v5, :cond_e

    .line 358
    .line 359
    invoke-virtual {v2}, Lv6;->j()Ljava/util/List;

    .line 360
    .line 361
    .line 362
    move-result-object v12

    .line 363
    iput-object v12, v11, Lph0;->g:Ljava/util/List;

    .line 364
    .line 365
    :cond_e
    if-eqz v6, :cond_f

    .line 366
    .line 367
    invoke-virtual {v9, v6, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 368
    .line 369
    .line 370
    :cond_f
    :goto_7
    const/16 v6, 0x8

    .line 371
    .line 372
    invoke-virtual {v4, v6}, Lpj0;->c(I)Z

    .line 373
    .line 374
    .line 375
    move-result v9

    .line 376
    if-nez v9, :cond_11

    .line 377
    .line 378
    invoke-virtual {v2}, Lv6;->g()V

    .line 379
    .line 380
    .line 381
    invoke-virtual {v4, v6}, Lpj0;->c(I)Z

    .line 382
    .line 383
    .line 384
    move-result v6

    .line 385
    if-eqz v6, :cond_10

    .line 386
    .line 387
    goto :goto_8

    .line 388
    :cond_10
    invoke-virtual {v0, v11}, Lni;->a(Llh;)Lph0;

    .line 389
    .line 390
    .line 391
    move-result-object v6

    .line 392
    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 393
    .line 394
    .line 395
    goto :goto_7

    .line 396
    :cond_11
    :goto_8
    if-ne v10, v5, :cond_12

    .line 397
    .line 398
    invoke-virtual {v7}, Lv6;->g()V

    .line 399
    .line 400
    .line 401
    invoke-virtual {v7}, Lv6;->j()Ljava/util/List;

    .line 402
    .line 403
    .line 404
    move-result-object v2

    .line 405
    iput-object v2, v11, Lph0;->f:Ljava/util/List;

    .line 406
    .line 407
    :cond_12
    invoke-virtual {v4}, Lpj0;->d()Let;

    .line 408
    .line 409
    .line 410
    move-result-object v2

    .line 411
    iget-object v2, v2, Let;->b:Lpb0;

    .line 412
    .line 413
    iput-object v2, v11, Lph0;->c:Lpb0;

    .line 414
    .line 415
    invoke-virtual {v7}, Lv6;->g()V

    .line 416
    .line 417
    .line 418
    iget-object v2, v7, Lv6;->j:Ljava/lang/Object;

    .line 419
    .line 420
    check-cast v2, Ljava/util/ArrayList;

    .line 421
    .line 422
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    .line 423
    .line 424
    .line 425
    move-result v2

    .line 426
    if-nez v2, :cond_13

    .line 427
    .line 428
    invoke-virtual {v7}, Lv6;->j()Ljava/util/List;

    .line 429
    .line 430
    .line 431
    move-result-object v2

    .line 432
    iput-object v2, v11, Lph0;->f:Ljava/util/List;

    .line 433
    .line 434
    :cond_13
    :goto_9
    move-object v4, v11

    .line 435
    goto/16 :goto_f

    .line 436
    .line 437
    :cond_14
    move-object/from16 v15, v16

    .line 438
    .line 439
    invoke-virtual {v4}, Lpj0;->d()Let;

    .line 440
    .line 441
    .line 442
    move-result-object v5

    .line 443
    check-cast v5, Lmb0;

    .line 444
    .line 445
    iget-object v11, v5, Lmh;->d:Ljava/lang/String;

    .line 446
    .line 447
    iget-object v15, v5, Lmh;->f:Luq;

    .line 448
    .line 449
    if-eqz v11, :cond_15

    .line 450
    .line 451
    invoke-virtual {v11, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 452
    .line 453
    .line 454
    move-result v14

    .line 455
    if-eqz v14, :cond_16

    .line 456
    .line 457
    :cond_15
    move-object/from16 v8, v16

    .line 458
    .line 459
    goto :goto_b

    .line 460
    :cond_16
    new-instance v12, Lww0;

    .line 461
    .line 462
    invoke-direct {v12, v11}, Lww0;-><init>(Ljava/lang/String;)V

    .line 463
    .line 464
    .line 465
    invoke-virtual {v12}, Lww0;->a()Z

    .line 466
    .line 467
    .line 468
    move-result v14

    .line 469
    if-nez v14, :cond_17

    .line 470
    .line 471
    const/16 v20, 0x0

    .line 472
    .line 473
    :goto_a
    move-object/from16 v19, v12

    .line 474
    .line 475
    goto :goto_c

    .line 476
    :cond_17
    iget-object v0, v8, Ly71;->j:Ljava/lang/Object;

    .line 477
    .line 478
    check-cast v0, Lbh;

    .line 479
    .line 480
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 481
    .line 482
    .line 483
    new-instance v9, Loi;

    .line 484
    .line 485
    invoke-virtual {v13, v11}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 486
    .line 487
    .line 488
    move-result-object v12

    .line 489
    iget-object v13, v5, Let;->a:Lpb0;

    .line 490
    .line 491
    const/4 v14, 0x0

    .line 492
    move-object/from16 v11, v16

    .line 493
    .line 494
    move-object/from16 v10, v16

    .line 495
    .line 496
    invoke-direct/range {v9 .. v14}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 497
    .line 498
    .line 499
    throw v9

    .line 500
    :goto_b
    sget-object v11, Lrh0;->k:Lrh0;

    .line 501
    .line 502
    iget-boolean v13, v5, Lmh;->e:Z

    .line 503
    .line 504
    invoke-virtual {v12, v11, v8, v13}, Lip0;->b(Lrh0;Ljava/lang/String;Z)Lww0;

    .line 505
    .line 506
    .line 507
    move-result-object v12

    .line 508
    const/16 v20, 0x1

    .line 509
    .line 510
    goto :goto_a

    .line 511
    :goto_c
    new-instance v21, Ljava/util/ArrayList;

    .line 512
    .line 513
    invoke-direct/range {v21 .. v21}, Ljava/util/ArrayList;-><init>()V

    .line 514
    .line 515
    .line 516
    new-instance v18, Llb0;

    .line 517
    .line 518
    iget-object v5, v5, Let;->a:Lpb0;

    .line 519
    .line 520
    move-object/from16 v22, v5

    .line 521
    .line 522
    move-object/from16 v23, v15

    .line 523
    .line 524
    invoke-direct/range {v18 .. v23}, Llb0;-><init>(Lww0;ZLjava/util/List;Lpb0;Luq;)V

    .line 525
    .line 526
    .line 527
    move-object/from16 v11, v18

    .line 528
    .line 529
    move-object/from16 v8, v21

    .line 530
    .line 531
    move-object/from16 v5, v23

    .line 532
    .line 533
    if-ne v10, v5, :cond_18

    .line 534
    .line 535
    invoke-virtual {v2}, Lv6;->j()Ljava/util/List;

    .line 536
    .line 537
    .line 538
    move-result-object v12

    .line 539
    iput-object v12, v11, Lph0;->g:Ljava/util/List;

    .line 540
    .line 541
    :cond_18
    if-eqz v6, :cond_19

    .line 542
    .line 543
    invoke-virtual {v9, v6, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 544
    .line 545
    .line 546
    :cond_19
    :goto_d
    const/4 v6, 0x5

    .line 547
    invoke-virtual {v4, v6}, Lpj0;->c(I)Z

    .line 548
    .line 549
    .line 550
    move-result v9

    .line 551
    if-nez v9, :cond_1c

    .line 552
    .line 553
    invoke-virtual {v2}, Lv6;->g()V

    .line 554
    .line 555
    .line 556
    invoke-virtual {v4, v6}, Lpj0;->c(I)Z

    .line 557
    .line 558
    .line 559
    move-result v6

    .line 560
    if-eqz v6, :cond_1a

    .line 561
    .line 562
    goto :goto_e

    .line 563
    :cond_1a
    invoke-virtual {v0, v11}, Lni;->a(Llh;)Lph0;

    .line 564
    .line 565
    .line 566
    move-result-object v6

    .line 567
    iget-object v9, v6, Lph0;->a:Lww0;

    .line 568
    .line 569
    sget-object v12, Lww0;->d:Lww0;

    .line 570
    .line 571
    invoke-virtual {v9, v12}, Lww0;->equals(Ljava/lang/Object;)Z

    .line 572
    .line 573
    .line 574
    move-result v9

    .line 575
    if-eqz v9, :cond_1b

    .line 576
    .line 577
    const/4 v9, 0x1

    .line 578
    iput-boolean v9, v11, Llb0;->l:Z

    .line 579
    .line 580
    :cond_1b
    invoke-virtual {v0, v11}, Lni;->a(Llh;)Lph0;

    .line 581
    .line 582
    .line 583
    move-result-object v9

    .line 584
    new-instance v12, Lsh0;

    .line 585
    .line 586
    invoke-direct {v12, v6, v9}, Lsh0;-><init>(Lph0;Lph0;)V

    .line 587
    .line 588
    .line 589
    invoke-virtual {v8, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 590
    .line 591
    .line 592
    goto :goto_d

    .line 593
    :cond_1c
    :goto_e
    if-ne v10, v5, :cond_1d

    .line 594
    .line 595
    invoke-virtual {v7}, Lv6;->g()V

    .line 596
    .line 597
    .line 598
    invoke-virtual {v7}, Lv6;->j()Ljava/util/List;

    .line 599
    .line 600
    .line 601
    move-result-object v2

    .line 602
    iput-object v2, v11, Lph0;->f:Ljava/util/List;

    .line 603
    .line 604
    :cond_1d
    invoke-virtual {v4}, Lpj0;->d()Let;

    .line 605
    .line 606
    .line 607
    move-result-object v2

    .line 608
    iget-object v2, v2, Let;->b:Lpb0;

    .line 609
    .line 610
    iput-object v2, v11, Lph0;->c:Lpb0;

    .line 611
    .line 612
    invoke-virtual {v7}, Lv6;->g()V

    .line 613
    .line 614
    .line 615
    iget-object v2, v7, Lv6;->j:Ljava/lang/Object;

    .line 616
    .line 617
    check-cast v2, Ljava/util/ArrayList;

    .line 618
    .line 619
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    .line 620
    .line 621
    .line 622
    move-result v2

    .line 623
    if-nez v2, :cond_13

    .line 624
    .line 625
    invoke-virtual {v7}, Lv6;->j()Ljava/util/List;

    .line 626
    .line 627
    .line 628
    move-result-object v2

    .line 629
    iput-object v2, v11, Lph0;->f:Ljava/util/List;

    .line 630
    .line 631
    goto/16 :goto_9

    .line 632
    .line 633
    :goto_f
    iget v2, v0, Lni;->i:I

    .line 634
    .line 635
    if-lez v2, :cond_1e

    .line 636
    .line 637
    const/16 v24, 0x1

    .line 638
    .line 639
    add-int/lit8 v2, v2, -0x1

    .line 640
    .line 641
    iput v2, v0, Lni;->i:I

    .line 642
    .line 643
    :goto_10
    invoke-virtual {v3, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 644
    .line 645
    .line 646
    return-object v4

    .line 647
    :cond_1e
    new-instance v0, Lj61;

    .line 648
    .line 649
    const-string v1, "Nesting Depth cannot be negative"

    .line 650
    .line 651
    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 652
    .line 653
    .line 654
    throw v0

    .line 655
    :cond_1f
    new-instance v0, Lj61;

    .line 656
    .line 657
    const-string v1, "Nesting Depth exceeded max "

    .line 658
    .line 659
    invoke-static {v12, v1}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 660
    .line 661
    .line 662
    move-result-object v1

    .line 663
    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 664
    .line 665
    .line 666
    throw v0
.end method
