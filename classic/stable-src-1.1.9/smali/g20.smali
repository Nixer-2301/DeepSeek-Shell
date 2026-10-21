.class public final Lg20;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Loq0;


# instance fields
.field public final c:I

.field public final j:Lk20;

.field public k:I


# direct methods
.method public constructor <init>(Lk20;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lg20;->j:Lk20;

    .line 5
    .line 6
    iput p2, p0, Lg20;->c:I

    .line 7
    .line 8
    const/4 p1, -0x1

    .line 9
    iput p1, p0, Lg20;->k:I

    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 6

    .line 1
    iget v0, p0, Lg20;->k:I

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    const/4 v2, -0x1

    .line 5
    if-ne v0, v2, :cond_0

    .line 6
    .line 7
    move v0, v1

    .line 8
    goto :goto_0

    .line 9
    :cond_0
    const/4 v0, 0x0

    .line 10
    :goto_0
    invoke-static {v0}, Lza2;->f(Z)V

    .line 11
    .line 12
    .line 13
    iget-object v0, p0, Lg20;->j:Lk20;

    .line 14
    .line 15
    invoke-virtual {v0}, Lk20;->c()V

    .line 16
    .line 17
    .line 18
    iget-object v3, v0, Lk20;->S:[I

    .line 19
    .line 20
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    iget-object v3, v0, Lk20;->S:[I

    .line 24
    .line 25
    iget v4, p0, Lg20;->c:I

    .line 26
    .line 27
    aget v3, v3, v4

    .line 28
    .line 29
    const/4 v5, -0x2

    .line 30
    if-ne v3, v2, :cond_2

    .line 31
    .line 32
    iget-object v1, v0, Lk20;->R:Ljava/util/Set;

    .line 33
    .line 34
    iget-object v0, v0, Lk20;->Q:Lzy0;

    .line 35
    .line 36
    invoke-virtual {v0, v4}, Lzy0;->a(I)Lyy0;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 41
    .line 42
    .line 43
    move-result v0

    .line 44
    if-eqz v0, :cond_1

    .line 45
    .line 46
    const/4 v3, -0x3

    .line 47
    goto :goto_2

    .line 48
    :cond_1
    :goto_1
    move v3, v5

    .line 49
    goto :goto_2

    .line 50
    :cond_2
    iget-object v0, v0, Lk20;->V:[Z

    .line 51
    .line 52
    aget-boolean v2, v0, v3

    .line 53
    .line 54
    if-eqz v2, :cond_3

    .line 55
    .line 56
    goto :goto_1

    .line 57
    :cond_3
    aput-boolean v1, v0, v3

    .line 58
    .line 59
    :goto_2
    iput v3, p0, Lg20;->k:I

    .line 60
    .line 61
    return-void
.end method

.method public final b(Lm5;Lgm;I)I
    .locals 26

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    iget v3, v0, Lg20;->k:I

    .line 8
    .line 9
    const/4 v4, -0x4

    .line 10
    const/4 v5, 0x4

    .line 11
    const/4 v6, -0x3

    .line 12
    if-ne v3, v6, :cond_0

    .line 13
    .line 14
    iget v0, v2, Lwd;->j:I

    .line 15
    .line 16
    or-int/2addr v0, v5

    .line 17
    iput v0, v2, Lwd;->j:I

    .line 18
    .line 19
    return v4

    .line 20
    :cond_0
    invoke-virtual {v0}, Lg20;->c()Z

    .line 21
    .line 22
    .line 23
    move-result v3

    .line 24
    if-eqz v3, :cond_1

    .line 25
    .line 26
    iget-object v3, v0, Lg20;->j:Lk20;

    .line 27
    .line 28
    iget v0, v0, Lg20;->k:I

    .line 29
    .line 30
    invoke-virtual {v3}, Lk20;->D()Z

    .line 31
    .line 32
    .line 33
    move-result v7

    .line 34
    if-eqz v7, :cond_2

    .line 35
    .line 36
    :cond_1
    :goto_0
    move/from16 v16, v6

    .line 37
    .line 38
    goto/16 :goto_1a

    .line 39
    .line 40
    :cond_2
    iget-object v7, v3, Lk20;->v:Ljava/util/ArrayList;

    .line 41
    .line 42
    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    .line 43
    .line 44
    .line 45
    move-result v7

    .line 46
    const/4 v8, 0x0

    .line 47
    const/4 v9, 0x1

    .line 48
    if-nez v7, :cond_9

    .line 49
    .line 50
    move v7, v8

    .line 51
    :goto_1
    iget-object v10, v3, Lk20;->v:Ljava/util/ArrayList;

    .line 52
    .line 53
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    .line 54
    .line 55
    .line 56
    move-result v10

    .line 57
    sub-int/2addr v10, v9

    .line 58
    if-ge v7, v10, :cond_5

    .line 59
    .line 60
    iget-object v10, v3, Lk20;->v:Ljava/util/ArrayList;

    .line 61
    .line 62
    invoke-virtual {v10, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    move-result-object v10

    .line 66
    check-cast v10, Li10;

    .line 67
    .line 68
    iget v10, v10, Li10;->k:I

    .line 69
    .line 70
    iget-object v11, v3, Lk20;->D:[Lj20;

    .line 71
    .line 72
    array-length v11, v11

    .line 73
    move v12, v8

    .line 74
    :goto_2
    if-ge v12, v11, :cond_4

    .line 75
    .line 76
    iget-object v13, v3, Lk20;->V:[Z

    .line 77
    .line 78
    aget-boolean v13, v13, v12

    .line 79
    .line 80
    if-eqz v13, :cond_3

    .line 81
    .line 82
    iget-object v13, v3, Lk20;->D:[Lj20;

    .line 83
    .line 84
    aget-object v13, v13, v12

    .line 85
    .line 86
    invoke-virtual {v13}, Lj20;->o()J

    .line 87
    .line 88
    .line 89
    move-result-wide v13

    .line 90
    int-to-long v4, v10

    .line 91
    cmp-long v4, v13, v4

    .line 92
    .line 93
    if-nez v4, :cond_3

    .line 94
    .line 95
    goto :goto_3

    .line 96
    :cond_3
    add-int/lit8 v12, v12, 0x1

    .line 97
    .line 98
    const/4 v4, -0x4

    .line 99
    const/4 v5, 0x4

    .line 100
    goto :goto_2

    .line 101
    :cond_4
    add-int/lit8 v7, v7, 0x1

    .line 102
    .line 103
    const/4 v4, -0x4

    .line 104
    const/4 v5, 0x4

    .line 105
    goto :goto_1

    .line 106
    :cond_5
    :goto_3
    iget-object v4, v3, Lk20;->v:Ljava/util/ArrayList;

    .line 107
    .line 108
    sget-object v5, Lb11;->a:Ljava/lang/String;

    .line 109
    .line 110
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 111
    .line 112
    .line 113
    move-result v5

    .line 114
    if-gt v7, v5, :cond_8

    .line 115
    .line 116
    if-ltz v7, :cond_8

    .line 117
    .line 118
    if-eqz v7, :cond_6

    .line 119
    .line 120
    invoke-virtual {v4, v8, v7}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    .line 121
    .line 122
    .line 123
    move-result-object v4

    .line 124
    invoke-interface {v4}, Ljava/util/List;->clear()V

    .line 125
    .line 126
    .line 127
    :cond_6
    iget-object v4, v3, Lk20;->v:Ljava/util/ArrayList;

    .line 128
    .line 129
    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 130
    .line 131
    .line 132
    move-result-object v4

    .line 133
    check-cast v4, Li10;

    .line 134
    .line 135
    iget-object v5, v4, Lng;->d:Llw;

    .line 136
    .line 137
    iget-object v7, v3, Lk20;->O:Llw;

    .line 138
    .line 139
    invoke-virtual {v5, v7}, Llw;->equals(Ljava/lang/Object;)Z

    .line 140
    .line 141
    .line 142
    move-result v7

    .line 143
    if-nez v7, :cond_7

    .line 144
    .line 145
    iget-object v7, v3, Lk20;->s:Ljq;

    .line 146
    .line 147
    iget v10, v3, Lk20;->j:I

    .line 148
    .line 149
    iget v11, v4, Lng;->e:I

    .line 150
    .line 151
    iget-object v12, v4, Lng;->f:Ljava/lang/Object;

    .line 152
    .line 153
    iget-wide v13, v4, Lng;->g:J

    .line 154
    .line 155
    new-instance v16, Lbd0;

    .line 156
    .line 157
    invoke-static {v13, v14}, Lb11;->T(J)J

    .line 158
    .line 159
    .line 160
    move-result-wide v22

    .line 161
    const-wide v24, -0x7fffffffffffffffL    # -4.9E-324

    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    const/16 v17, 0x1

    .line 167
    .line 168
    move-object/from16 v19, v5

    .line 169
    .line 170
    move/from16 v18, v10

    .line 171
    .line 172
    move/from16 v20, v11

    .line 173
    .line 174
    move-object/from16 v21, v12

    .line 175
    .line 176
    invoke-direct/range {v16 .. v25}, Lbd0;-><init>(IILlw;ILjava/lang/Object;JJ)V

    .line 177
    .line 178
    .line 179
    move-object/from16 v5, v16

    .line 180
    .line 181
    move-object/from16 v4, v19

    .line 182
    .line 183
    new-instance v10, Lqm;

    .line 184
    .line 185
    const/4 v11, 0x6

    .line 186
    invoke-direct {v10, v11, v7, v5}, Lqm;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 187
    .line 188
    .line 189
    invoke-virtual {v7, v10}, Ljq;->a(Lkj;)V

    .line 190
    .line 191
    .line 192
    goto :goto_4

    .line 193
    :cond_7
    move-object v4, v5

    .line 194
    :goto_4
    iput-object v4, v3, Lk20;->O:Llw;

    .line 195
    .line 196
    goto :goto_5

    .line 197
    :cond_8
    invoke-static {}, Lyf0;->d()V

    .line 198
    .line 199
    .line 200
    return v8

    .line 201
    :cond_9
    :goto_5
    iget-object v4, v3, Lk20;->v:Ljava/util/ArrayList;

    .line 202
    .line 203
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    .line 204
    .line 205
    .line 206
    move-result v4

    .line 207
    if-nez v4, :cond_a

    .line 208
    .line 209
    iget-object v4, v3, Lk20;->v:Ljava/util/ArrayList;

    .line 210
    .line 211
    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 212
    .line 213
    .line 214
    move-result-object v4

    .line 215
    check-cast v4, Li10;

    .line 216
    .line 217
    invoke-virtual {v4}, Li10;->f()Z

    .line 218
    .line 219
    .line 220
    move-result v4

    .line 221
    if-nez v4, :cond_a

    .line 222
    .line 223
    goto/16 :goto_0

    .line 224
    .line 225
    :cond_a
    iget-object v4, v3, Lk20;->D:[Lj20;

    .line 226
    .line 227
    aget-object v4, v4, v0

    .line 228
    .line 229
    iget-boolean v5, v3, Lk20;->b0:Z

    .line 230
    .line 231
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 232
    .line 233
    .line 234
    and-int/lit8 v7, p3, 0x2

    .line 235
    .line 236
    if-eqz v7, :cond_b

    .line 237
    .line 238
    move v7, v9

    .line 239
    goto :goto_6

    .line 240
    :cond_b
    move v7, v8

    .line 241
    :goto_6
    iget-object v10, v4, Lj20;->b:Ltf;

    .line 242
    .line 243
    monitor-enter v4

    .line 244
    :try_start_0
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 245
    .line 246
    .line 247
    invoke-virtual {v4}, Lj20;->j()I

    .line 248
    .line 249
    .line 250
    move-result v11

    .line 251
    iget v12, v4, Lj20;->x:I

    .line 252
    .line 253
    const/4 v13, -0x1

    .line 254
    if-eq v12, v13, :cond_c

    .line 255
    .line 256
    if-lt v11, v12, :cond_c

    .line 257
    .line 258
    move v14, v9

    .line 259
    :goto_7
    move/from16 v16, v6

    .line 260
    .line 261
    goto :goto_8

    .line 262
    :cond_c
    move v14, v8

    .line 263
    goto :goto_7

    .line 264
    :goto_8
    iget v6, v4, Lj20;->s:I

    .line 265
    .line 266
    iget v8, v4, Lj20;->p:I

    .line 267
    .line 268
    if-eq v6, v8, :cond_d

    .line 269
    .line 270
    move v6, v9

    .line 271
    goto :goto_9

    .line 272
    :cond_d
    const/4 v6, 0x0

    .line 273
    :goto_9
    const/4 v8, -0x5

    .line 274
    if-eqz v6, :cond_15

    .line 275
    .line 276
    if-ne v12, v13, :cond_e

    .line 277
    .line 278
    iget v6, v4, Lj20;->y:I

    .line 279
    .line 280
    if-eq v6, v13, :cond_e

    .line 281
    .line 282
    invoke-virtual {v4}, Lj20;->j()I

    .line 283
    .line 284
    .line 285
    move-result v6

    .line 286
    iget v12, v4, Lj20;->y:I

    .line 287
    .line 288
    if-lt v6, v12, :cond_e

    .line 289
    .line 290
    move v6, v9

    .line 291
    goto :goto_a

    .line 292
    :cond_e
    const/4 v6, 0x0

    .line 293
    :goto_a
    if-nez v6, :cond_15

    .line 294
    .line 295
    if-eqz v14, :cond_f

    .line 296
    .line 297
    goto :goto_12

    .line 298
    :cond_f
    iget-object v6, v4, Lj20;->c:La0;

    .line 299
    .line 300
    invoke-virtual {v6, v11}, La0;->f(I)Ljava/lang/Object;

    .line 301
    .line 302
    .line 303
    move-result-object v6

    .line 304
    check-cast v6, Lnq0;

    .line 305
    .line 306
    iget-object v6, v6, Lnq0;->a:Llw;

    .line 307
    .line 308
    if-nez v7, :cond_14

    .line 309
    .line 310
    iget-object v7, v4, Lj20;->g:Llw;

    .line 311
    .line 312
    if-eq v6, v7, :cond_10

    .line 313
    .line 314
    goto :goto_10

    .line 315
    :cond_10
    iget v6, v4, Lj20;->s:I

    .line 316
    .line 317
    invoke-virtual {v4, v6}, Lj20;->k(I)I

    .line 318
    .line 319
    .line 320
    move-result v6

    .line 321
    invoke-virtual {v4, v6}, Lj20;->m(I)Z

    .line 322
    .line 323
    .line 324
    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 325
    if-nez v7, :cond_11

    .line 326
    .line 327
    monitor-exit v4

    .line 328
    :goto_b
    move/from16 v6, v16

    .line 329
    .line 330
    :goto_c
    const/4 v5, 0x4

    .line 331
    :goto_d
    const/4 v15, -0x4

    .line 332
    goto :goto_14

    .line 333
    :cond_11
    :try_start_1
    iget-object v7, v4, Lj20;->m:[I

    .line 334
    .line 335
    aget v7, v7, v6

    .line 336
    .line 337
    iput v7, v2, Lwd;->j:I

    .line 338
    .line 339
    iget v11, v4, Lj20;->s:I

    .line 340
    .line 341
    iget v12, v4, Lj20;->p:I

    .line 342
    .line 343
    sub-int/2addr v12, v9

    .line 344
    if-ne v11, v12, :cond_13

    .line 345
    .line 346
    if-nez v5, :cond_12

    .line 347
    .line 348
    iget-boolean v5, v4, Lj20;->z:Z

    .line 349
    .line 350
    if-eqz v5, :cond_13

    .line 351
    .line 352
    goto :goto_e

    .line 353
    :catchall_0
    move-exception v0

    .line 354
    goto/16 :goto_19

    .line 355
    .line 356
    :cond_12
    :goto_e
    const/high16 v5, 0x20000000

    .line 357
    .line 358
    or-int/2addr v5, v7

    .line 359
    iput v5, v2, Lwd;->j:I

    .line 360
    .line 361
    :cond_13
    iget-object v5, v4, Lj20;->n:[J

    .line 362
    .line 363
    aget-wide v11, v5, v6

    .line 364
    .line 365
    iput-wide v11, v2, Lgm;->n:J

    .line 366
    .line 367
    iget-object v5, v4, Lj20;->l:[I

    .line 368
    .line 369
    aget v5, v5, v6

    .line 370
    .line 371
    iput v5, v10, Ltf;->a:I

    .line 372
    .line 373
    iget-object v5, v4, Lj20;->k:[J

    .line 374
    .line 375
    aget-wide v11, v5, v6

    .line 376
    .line 377
    iput-wide v11, v10, Ltf;->b:J

    .line 378
    .line 379
    iget-object v5, v4, Lj20;->o:[Laz0;

    .line 380
    .line 381
    aget-object v5, v5, v6

    .line 382
    .line 383
    iput-object v5, v10, Ltf;->c:Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 384
    .line 385
    monitor-exit v4

    .line 386
    const/4 v5, 0x4

    .line 387
    :goto_f
    const/4 v6, -0x4

    .line 388
    goto :goto_d

    .line 389
    :cond_14
    :goto_10
    :try_start_2
    invoke-virtual {v4, v6, v1}, Lj20;->n(Llw;Lm5;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 390
    .line 391
    .line 392
    monitor-exit v4

    .line 393
    :goto_11
    move v6, v8

    .line 394
    goto :goto_c

    .line 395
    :cond_15
    :goto_12
    if-nez v5, :cond_16

    .line 396
    .line 397
    :try_start_3
    iget-boolean v5, v4, Lj20;->z:Z

    .line 398
    .line 399
    if-nez v5, :cond_16

    .line 400
    .line 401
    if-eqz v14, :cond_17

    .line 402
    .line 403
    :cond_16
    const/4 v5, 0x4

    .line 404
    goto :goto_13

    .line 405
    :cond_17
    iget-object v5, v4, Lj20;->E:Llw;

    .line 406
    .line 407
    if-eqz v5, :cond_19

    .line 408
    .line 409
    if-nez v7, :cond_18

    .line 410
    .line 411
    iget-object v6, v4, Lj20;->g:Llw;

    .line 412
    .line 413
    if-eq v5, v6, :cond_19

    .line 414
    .line 415
    :cond_18
    invoke-virtual {v4, v5, v1}, Lj20;->n(Llw;Lm5;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 416
    .line 417
    .line 418
    monitor-exit v4

    .line 419
    goto :goto_11

    .line 420
    :cond_19
    monitor-exit v4

    .line 421
    goto :goto_b

    .line 422
    :goto_13
    :try_start_4
    iput v5, v2, Lwd;->j:I

    .line 423
    .line 424
    const-wide/high16 v6, -0x8000000000000000L

    .line 425
    .line 426
    iput-wide v6, v2, Lgm;->n:J
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 427
    .line 428
    monitor-exit v4

    .line 429
    goto :goto_f

    .line 430
    :goto_14
    if-ne v6, v15, :cond_1d

    .line 431
    .line 432
    invoke-virtual {v2, v5}, Lwd;->c(I)Z

    .line 433
    .line 434
    .line 435
    move-result v7

    .line 436
    if-nez v7, :cond_1d

    .line 437
    .line 438
    and-int/lit8 v7, p3, 0x1

    .line 439
    .line 440
    if-eqz v7, :cond_1a

    .line 441
    .line 442
    move v7, v9

    .line 443
    goto :goto_15

    .line 444
    :cond_1a
    const/4 v7, 0x0

    .line 445
    :goto_15
    and-int/lit8 v5, p3, 0x4

    .line 446
    .line 447
    if-nez v5, :cond_1c

    .line 448
    .line 449
    iget-object v5, v4, Lj20;->a:Llq0;

    .line 450
    .line 451
    iget-object v10, v4, Lj20;->b:Ltf;

    .line 452
    .line 453
    if-eqz v7, :cond_1b

    .line 454
    .line 455
    iget-object v11, v5, Llq0;->e:Lpd;

    .line 456
    .line 457
    iget-object v5, v5, Llq0;->c:Lij0;

    .line 458
    .line 459
    invoke-static {v11, v2, v10, v5}, Llq0;->e(Lpd;Lgm;Ltf;Lij0;)Lpd;

    .line 460
    .line 461
    .line 462
    goto :goto_16

    .line 463
    :cond_1b
    iget-object v11, v5, Llq0;->e:Lpd;

    .line 464
    .line 465
    iget-object v12, v5, Llq0;->c:Lij0;

    .line 466
    .line 467
    invoke-static {v11, v2, v10, v12}, Llq0;->e(Lpd;Lgm;Ltf;Lij0;)Lpd;

    .line 468
    .line 469
    .line 470
    move-result-object v2

    .line 471
    iput-object v2, v5, Llq0;->e:Lpd;

    .line 472
    .line 473
    :cond_1c
    :goto_16
    if-nez v7, :cond_1d

    .line 474
    .line 475
    iget v2, v4, Lj20;->s:I

    .line 476
    .line 477
    add-int/2addr v2, v9

    .line 478
    iput v2, v4, Lj20;->s:I

    .line 479
    .line 480
    :cond_1d
    if-ne v6, v8, :cond_21

    .line 481
    .line 482
    iget-object v2, v1, Lm5;->k:Ljava/lang/Object;

    .line 483
    .line 484
    check-cast v2, Llw;

    .line 485
    .line 486
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 487
    .line 488
    .line 489
    iget v4, v3, Lk20;->J:I

    .line 490
    .line 491
    if-ne v0, v4, :cond_20

    .line 492
    .line 493
    iget-object v4, v3, Lk20;->D:[Lj20;

    .line 494
    .line 495
    aget-object v0, v4, v0

    .line 496
    .line 497
    invoke-virtual {v0}, Lj20;->o()J

    .line 498
    .line 499
    .line 500
    move-result-wide v4

    .line 501
    invoke-static {v4, v5}, Ld22;->b(J)I

    .line 502
    .line 503
    .line 504
    move-result v0

    .line 505
    const/4 v8, 0x0

    .line 506
    :goto_17
    iget-object v4, v3, Lk20;->v:Ljava/util/ArrayList;

    .line 507
    .line 508
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 509
    .line 510
    .line 511
    move-result v4

    .line 512
    if-ge v8, v4, :cond_1e

    .line 513
    .line 514
    iget-object v4, v3, Lk20;->v:Ljava/util/ArrayList;

    .line 515
    .line 516
    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 517
    .line 518
    .line 519
    move-result-object v4

    .line 520
    check-cast v4, Li10;

    .line 521
    .line 522
    iget v4, v4, Li10;->k:I

    .line 523
    .line 524
    if-eq v4, v0, :cond_1e

    .line 525
    .line 526
    add-int/lit8 v8, v8, 0x1

    .line 527
    .line 528
    goto :goto_17

    .line 529
    :cond_1e
    iget-object v0, v3, Lk20;->v:Ljava/util/ArrayList;

    .line 530
    .line 531
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 532
    .line 533
    .line 534
    move-result v0

    .line 535
    if-ge v8, v0, :cond_1f

    .line 536
    .line 537
    iget-object v0, v3, Lk20;->v:Ljava/util/ArrayList;

    .line 538
    .line 539
    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 540
    .line 541
    .line 542
    move-result-object v0

    .line 543
    check-cast v0, Li10;

    .line 544
    .line 545
    iget-object v0, v0, Lng;->d:Llw;

    .line 546
    .line 547
    goto :goto_18

    .line 548
    :cond_1f
    iget-object v0, v3, Lk20;->N:Llw;

    .line 549
    .line 550
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 551
    .line 552
    .line 553
    :goto_18
    invoke-virtual {v2, v0}, Llw;->d(Llw;)Llw;

    .line 554
    .line 555
    .line 556
    move-result-object v2

    .line 557
    :cond_20
    iput-object v2, v1, Lm5;->k:Ljava/lang/Object;

    .line 558
    .line 559
    :cond_21
    return v6

    .line 560
    :goto_19
    :try_start_5
    monitor-exit v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 561
    throw v0

    .line 562
    :goto_1a
    return v16
.end method

.method public final c()Z
    .locals 1

    .line 1
    iget p0, p0, Lg20;->k:I

    .line 2
    .line 3
    const/4 v0, -0x1

    .line 4
    if-eq p0, v0, :cond_0

    .line 5
    .line 6
    const/4 v0, -0x3

    .line 7
    if-eq p0, v0, :cond_0

    .line 8
    .line 9
    const/4 v0, -0x2

    .line 10
    if-eq p0, v0, :cond_0

    .line 11
    .line 12
    const/4 p0, 0x1

    .line 13
    return p0

    .line 14
    :cond_0
    const/4 p0, 0x0

    .line 15
    return p0
.end method

.method public final d()Z
    .locals 8

    .line 1
    iget v0, p0, Lg20;->k:I

    .line 2
    .line 3
    const/4 v1, -0x3

    .line 4
    const/4 v2, 0x1

    .line 5
    if-eq v0, v1, :cond_a

    .line 6
    .line 7
    invoke-virtual {p0}, Lg20;->c()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    const/4 v1, 0x0

    .line 12
    if-eqz v0, :cond_9

    .line 13
    .line 14
    iget-object v0, p0, Lg20;->j:Lk20;

    .line 15
    .line 16
    iget p0, p0, Lg20;->k:I

    .line 17
    .line 18
    invoke-virtual {v0}, Lk20;->D()Z

    .line 19
    .line 20
    .line 21
    move-result v3

    .line 22
    if-nez v3, :cond_8

    .line 23
    .line 24
    iget-object v3, v0, Lk20;->D:[Lj20;

    .line 25
    .line 26
    aget-object p0, v3, p0

    .line 27
    .line 28
    iget-boolean v0, v0, Lk20;->b0:Z

    .line 29
    .line 30
    monitor-enter p0

    .line 31
    :try_start_0
    invoke-virtual {p0}, Lj20;->j()I

    .line 32
    .line 33
    .line 34
    move-result v3

    .line 35
    iget v4, p0, Lj20;->x:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 36
    .line 37
    const/4 v5, -0x1

    .line 38
    if-eq v4, v5, :cond_0

    .line 39
    .line 40
    if-lt v3, v4, :cond_0

    .line 41
    .line 42
    monitor-exit p0

    .line 43
    :goto_0
    move v0, v2

    .line 44
    goto :goto_6

    .line 45
    :cond_0
    :try_start_1
    iget v6, p0, Lj20;->s:I

    .line 46
    .line 47
    iget v7, p0, Lj20;->p:I

    .line 48
    .line 49
    if-eq v6, v7, :cond_1

    .line 50
    .line 51
    move v6, v2

    .line 52
    goto :goto_1

    .line 53
    :cond_1
    move v6, v1

    .line 54
    :goto_1
    if-eqz v6, :cond_5

    .line 55
    .line 56
    if-ne v4, v5, :cond_2

    .line 57
    .line 58
    iget v4, p0, Lj20;->y:I

    .line 59
    .line 60
    if-eq v4, v5, :cond_2

    .line 61
    .line 62
    invoke-virtual {p0}, Lj20;->j()I

    .line 63
    .line 64
    .line 65
    move-result v4

    .line 66
    iget v5, p0, Lj20;->y:I

    .line 67
    .line 68
    if-lt v4, v5, :cond_2

    .line 69
    .line 70
    move v4, v2

    .line 71
    goto :goto_2

    .line 72
    :cond_2
    move v4, v1

    .line 73
    :goto_2
    if-eqz v4, :cond_3

    .line 74
    .line 75
    goto :goto_3

    .line 76
    :cond_3
    iget-object v0, p0, Lj20;->c:La0;

    .line 77
    .line 78
    invoke-virtual {v0, v3}, La0;->f(I)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object v0

    .line 82
    check-cast v0, Lnq0;

    .line 83
    .line 84
    iget-object v0, v0, Lnq0;->a:Llw;

    .line 85
    .line 86
    iget-object v3, p0, Lj20;->g:Llw;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 87
    .line 88
    if-eq v0, v3, :cond_4

    .line 89
    .line 90
    monitor-exit p0

    .line 91
    goto :goto_0

    .line 92
    :cond_4
    :try_start_2
    iget v0, p0, Lj20;->s:I

    .line 93
    .line 94
    invoke-virtual {p0, v0}, Lj20;->k(I)I

    .line 95
    .line 96
    .line 97
    move-result v0

    .line 98
    invoke-virtual {p0, v0}, Lj20;->m(I)Z

    .line 99
    .line 100
    .line 101
    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 102
    monitor-exit p0

    .line 103
    goto :goto_6

    .line 104
    :catchall_0
    move-exception v0

    .line 105
    goto :goto_7

    .line 106
    :cond_5
    :goto_3
    if-nez v0, :cond_7

    .line 107
    .line 108
    :try_start_3
    iget-boolean v0, p0, Lj20;->z:Z

    .line 109
    .line 110
    if-nez v0, :cond_7

    .line 111
    .line 112
    iget-object v0, p0, Lj20;->E:Llw;

    .line 113
    .line 114
    if-eqz v0, :cond_6

    .line 115
    .line 116
    iget-object v3, p0, Lj20;->g:Llw;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 117
    .line 118
    if-eq v0, v3, :cond_6

    .line 119
    .line 120
    goto :goto_4

    .line 121
    :cond_6
    move v0, v1

    .line 122
    goto :goto_5

    .line 123
    :cond_7
    :goto_4
    move v0, v2

    .line 124
    :goto_5
    monitor-exit p0

    .line 125
    :goto_6
    if-eqz v0, :cond_8

    .line 126
    .line 127
    move p0, v2

    .line 128
    goto :goto_8

    .line 129
    :goto_7
    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 130
    throw v0

    .line 131
    :cond_8
    move p0, v1

    .line 132
    :goto_8
    if-eqz p0, :cond_9

    .line 133
    .line 134
    goto :goto_9

    .line 135
    :cond_9
    return v1

    .line 136
    :cond_a
    :goto_9
    return v2
.end method

.method public final g()V
    .locals 3

    .line 1
    iget v0, p0, Lg20;->k:I

    .line 2
    .line 3
    const/4 v1, -0x2

    .line 4
    iget-object v2, p0, Lg20;->j:Lk20;

    .line 5
    .line 6
    if-eq v0, v1, :cond_3

    .line 7
    .line 8
    const/4 p0, -0x1

    .line 9
    if-ne v0, p0, :cond_0

    .line 10
    .line 11
    invoke-virtual {v2}, Lk20;->F()V

    .line 12
    .line 13
    .line 14
    return-void

    .line 15
    :cond_0
    const/4 p0, -0x3

    .line 16
    if-eq v0, p0, :cond_2

    .line 17
    .line 18
    invoke-virtual {v2}, Lk20;->F()V

    .line 19
    .line 20
    .line 21
    iget-object p0, v2, Lk20;->D:[Lj20;

    .line 22
    .line 23
    aget-object p0, p0, v0

    .line 24
    .line 25
    iget-object v0, p0, Lj20;->h:Ly71;

    .line 26
    .line 27
    if-eqz v0, :cond_2

    .line 28
    .line 29
    invoke-virtual {v0}, Ly71;->v()I

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    const/4 v1, 0x1

    .line 34
    if-eq v0, v1, :cond_1

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_1
    iget-object p0, p0, Lj20;->h:Ly71;

    .line 38
    .line 39
    invoke-virtual {p0}, Ly71;->r()Lhq;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 44
    .line 45
    .line 46
    throw p0

    .line 47
    :cond_2
    :goto_0
    return-void

    .line 48
    :cond_3
    new-instance v0, Lc20;

    .line 49
    .line 50
    invoke-virtual {v2}, Lk20;->c()V

    .line 51
    .line 52
    .line 53
    iget-object v1, v2, Lk20;->Q:Lzy0;

    .line 54
    .line 55
    iget p0, p0, Lg20;->c:I

    .line 56
    .line 57
    invoke-virtual {v1, p0}, Lzy0;->a(I)Lyy0;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    const/4 v1, 0x0

    .line 62
    iget-object p0, p0, Lyy0;->d:[Llw;

    .line 63
    .line 64
    aget-object p0, p0, v1

    .line 65
    .line 66
    iget-object p0, p0, Llw;->o:Ljava/lang/String;

    .line 67
    .line 68
    const-string v1, "Unable to bind a sample queue to TrackGroup with MIME type "

    .line 69
    .line 70
    const-string v2, "."

    .line 71
    .line 72
    invoke-static {v1, p0, v2}, Lyh;->j(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object p0

    .line 76
    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    throw v0
.end method

.method public final h(J)I
    .locals 12

    .line 1
    invoke-virtual {p0}, Lg20;->c()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-eqz v0, :cond_c

    .line 7
    .line 8
    iget-object v0, p0, Lg20;->j:Lk20;

    .line 9
    .line 10
    iget p0, p0, Lg20;->k:I

    .line 11
    .line 12
    invoke-virtual {v0}, Lk20;->D()Z

    .line 13
    .line 14
    .line 15
    move-result v2

    .line 16
    if-eqz v2, :cond_0

    .line 17
    .line 18
    goto/16 :goto_9

    .line 19
    .line 20
    :cond_0
    iget-object v2, v0, Lk20;->D:[Lj20;

    .line 21
    .line 22
    aget-object v3, v2, p0

    .line 23
    .line 24
    iget-boolean v2, v0, Lk20;->b0:Z

    .line 25
    .line 26
    monitor-enter v3

    .line 27
    :try_start_0
    iget v4, v3, Lj20;->s:I

    .line 28
    .line 29
    invoke-virtual {v3, v4}, Lj20;->k(I)I

    .line 30
    .line 31
    .line 32
    move-result v4

    .line 33
    iget v5, v3, Lj20;->s:I

    .line 34
    .line 35
    iget v6, v3, Lj20;->p:I

    .line 36
    .line 37
    const/4 v9, 0x1

    .line 38
    if-eq v5, v6, :cond_1

    .line 39
    .line 40
    move v7, v9

    .line 41
    goto :goto_0

    .line 42
    :cond_1
    move v7, v1

    .line 43
    :goto_0
    if-eqz v7, :cond_5

    .line 44
    .line 45
    iget-object v7, v3, Lj20;->n:[J

    .line 46
    .line 47
    aget-wide v10, v7, v4

    .line 48
    .line 49
    cmp-long v7, p1, v10

    .line 50
    .line 51
    if-gez v7, :cond_2

    .line 52
    .line 53
    goto :goto_2

    .line 54
    :cond_2
    iget-wide v7, v3, Lj20;->w:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 55
    .line 56
    cmp-long v7, p1, v7

    .line 57
    .line 58
    if-lez v7, :cond_3

    .line 59
    .line 60
    if-eqz v2, :cond_3

    .line 61
    .line 62
    sub-int/2addr v6, v5

    .line 63
    monitor-exit v3

    .line 64
    goto :goto_3

    .line 65
    :cond_3
    sub-int v5, v6, v5

    .line 66
    .line 67
    const/4 v8, 0x1

    .line 68
    move-wide v6, p1

    .line 69
    :try_start_1
    invoke-virtual/range {v3 .. v8}, Lj20;->h(IIJZ)I

    .line 70
    .line 71
    .line 72
    move-result v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 73
    const/4 p1, -0x1

    .line 74
    if-ne v6, p1, :cond_4

    .line 75
    .line 76
    monitor-exit v3

    .line 77
    :goto_1
    move v6, v1

    .line 78
    goto :goto_3

    .line 79
    :cond_4
    monitor-exit v3

    .line 80
    goto :goto_3

    .line 81
    :catchall_0
    move-exception v0

    .line 82
    move-object p0, v0

    .line 83
    goto :goto_8

    .line 84
    :cond_5
    :goto_2
    monitor-exit v3

    .line 85
    goto :goto_1

    .line 86
    :goto_3
    iget-object p1, v0, Lk20;->v:Ljava/util/ArrayList;

    .line 87
    .line 88
    if-eqz p1, :cond_7

    .line 89
    .line 90
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 91
    .line 92
    .line 93
    move-result p2

    .line 94
    if-eqz p2, :cond_6

    .line 95
    .line 96
    goto :goto_4

    .line 97
    :cond_6
    invoke-static {v9, p1}, Lqt0;->h(ILjava/util/ArrayList;)Ljava/lang/Object;

    .line 98
    .line 99
    .line 100
    move-result-object p1

    .line 101
    goto :goto_5

    .line 102
    :cond_7
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 103
    .line 104
    .line 105
    move-result-object p1

    .line 106
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 107
    .line 108
    .line 109
    move-result p2

    .line 110
    if-eqz p2, :cond_9

    .line 111
    .line 112
    :cond_8
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 113
    .line 114
    .line 115
    move-result-object p2

    .line 116
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 117
    .line 118
    .line 119
    move-result v0

    .line 120
    if-nez v0, :cond_8

    .line 121
    .line 122
    move-object p1, p2

    .line 123
    goto :goto_5

    .line 124
    :cond_9
    :goto_4
    const/4 p1, 0x0

    .line 125
    :goto_5
    check-cast p1, Li10;

    .line 126
    .line 127
    if-eqz p1, :cond_a

    .line 128
    .line 129
    invoke-virtual {p1}, Li10;->f()Z

    .line 130
    .line 131
    .line 132
    move-result p2

    .line 133
    if-nez p2, :cond_a

    .line 134
    .line 135
    invoke-virtual {v3}, Lj20;->j()I

    .line 136
    .line 137
    .line 138
    move-result p2

    .line 139
    invoke-virtual {p1, p0}, Li10;->e(I)I

    .line 140
    .line 141
    .line 142
    move-result p0

    .line 143
    sub-int/2addr p0, p2

    .line 144
    invoke-static {v6, p0}, Ljava/lang/Math;->min(II)I

    .line 145
    .line 146
    .line 147
    move-result v6

    .line 148
    :cond_a
    monitor-enter v3

    .line 149
    if-ltz v6, :cond_b

    .line 150
    .line 151
    :try_start_2
    iget p0, v3, Lj20;->s:I

    .line 152
    .line 153
    add-int/2addr p0, v6

    .line 154
    iget p1, v3, Lj20;->p:I

    .line 155
    .line 156
    if-gt p0, p1, :cond_b

    .line 157
    .line 158
    move v1, v9

    .line 159
    goto :goto_6

    .line 160
    :catchall_1
    move-exception v0

    .line 161
    move-object p0, v0

    .line 162
    goto :goto_7

    .line 163
    :cond_b
    :goto_6
    invoke-static {v1}, Lza2;->f(Z)V

    .line 164
    .line 165
    .line 166
    iget p0, v3, Lj20;->s:I

    .line 167
    .line 168
    add-int/2addr p0, v6

    .line 169
    iput p0, v3, Lj20;->s:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 170
    .line 171
    monitor-exit v3

    .line 172
    return v6

    .line 173
    :goto_7
    :try_start_3
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 174
    throw p0

    .line 175
    :goto_8
    :try_start_4
    monitor-exit v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 176
    throw p0

    .line 177
    :cond_c
    :goto_9
    return v1
.end method
