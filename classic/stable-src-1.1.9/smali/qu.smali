.class public final Lqu;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ldu;
.implements Lrk0;


# instance fields
.field public final A:J

.field public final B:Lq4;

.field public final C:Lav0;

.field public final D:Lpu;

.field public final E:Lm5;

.field public final F:Lm5;

.field public G:I

.field public H:I

.field public I:Z

.field public final J:Lir0;

.field public K:Lrs0;

.field public L:Lnk0;

.field public M:Led0;

.field public N:Ljava/lang/Object;

.field public O:Landroid/view/Surface;

.field public final P:I

.field public Q:Lbt0;

.field public final R:Lz7;

.field public S:Z

.field public final T:Z

.field public U:Z

.field public final V:I

.field public W:Z

.field public X:Led0;

.field public Y:Ldk0;

.field public Z:I

.field public final a:Lyx0;

.field public a0:J

.field public final b:Lgz0;

.field public final c:Lnk0;

.field public final d:Lxi;

.field public final e:Landroid/content/Context;

.field public final f:Lqu;

.field public final g:[Lqo0;

.field public final h:[Lqo0;

.field public final i:Lto;

.field public final j:Ltw0;

.field public final k:Lgu;

.field public final l:Lyu;

.field public final m:Lf80;

.field public final n:Ljava/util/concurrent/CopyOnWriteArraySet;

.field public final o:Lxx0;

.field public final p:Ljava/util/ArrayList;

.field public final q:Z

.field public final r:Ltm;

.field public final s:Landroid/os/Looper;

.field public final t:Lic;

.field public final u:Lrw0;

.field public final v:Llu;

.field public final w:Lmu;

.field public final x:Lb8;

.field public final y:Lr31;

.field public final z:Lqe;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    const-string v0, "media3.exoplayer"

    .line 2
    .line 3
    invoke-static {v0}, Lad0;->a(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public constructor <init>(Lbu;)V
    .locals 32

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v0, p1

    .line 4
    .line 5
    iget-object v4, v0, Lbu;->h:Landroid/os/Looper;

    .line 6
    .line 7
    const/4 v9, 0x0

    .line 8
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 9
    .line 10
    .line 11
    move-result-object v22

    .line 12
    const-string v2, " [AndroidXMedia3/1.11.0] ["

    .line 13
    .line 14
    const-string v3, "Init "

    .line 15
    .line 16
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 17
    .line 18
    .line 19
    new-instance v5, Lyx0;

    .line 20
    .line 21
    invoke-direct {v5}, Lyx0;-><init>()V

    .line 22
    .line 23
    .line 24
    iput-object v5, v1, Lqu;->a:Lyx0;

    .line 25
    .line 26
    new-instance v5, Lxi;

    .line 27
    .line 28
    invoke-direct {v5}, Lxi;-><init>()V

    .line 29
    .line 30
    .line 31
    iput-object v5, v1, Lqu;->d:Lxi;

    .line 32
    .line 33
    :try_start_0
    const-string v5, "ExoPlayerImpl"

    .line 34
    .line 35
    new-instance v6, Ljava/lang/StringBuilder;

    .line 36
    .line 37
    invoke-direct {v6, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    invoke-static {v1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    .line 41
    .line 42
    .line 43
    move-result v3

    .line 44
    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v3

    .line 48
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    .line 50
    .line 51
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    sget-object v2, Lb11;->a:Ljava/lang/String;

    .line 55
    .line 56
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    const-string v2, "]"

    .line 60
    .line 61
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    .line 63
    .line 64
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object v2

    .line 68
    invoke-static {v5, v2}, Lou1;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    .line 70
    .line 71
    iget-object v10, v0, Lbu;->a:Landroid/content/Context;

    .line 72
    .line 73
    iget-object v6, v0, Lbu;->b:Lrw0;

    .line 74
    .line 75
    invoke-virtual {v10}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 76
    .line 77
    .line 78
    move-result-object v2

    .line 79
    iput-object v2, v1, Lqu;->e:Landroid/content/Context;

    .line 80
    .line 81
    new-instance v2, Ltm;

    .line 82
    .line 83
    invoke-direct {v2, v6}, Ltm;-><init>(Lrw0;)V

    .line 84
    .line 85
    .line 86
    iput-object v2, v1, Lqu;->r:Ltm;

    .line 87
    .line 88
    iget v2, v0, Lbu;->i:I

    .line 89
    .line 90
    iput v2, v1, Lqu;->V:I

    .line 91
    .line 92
    iget-object v2, v0, Lbu;->j:Lz7;

    .line 93
    .line 94
    iput-object v2, v1, Lqu;->R:Lz7;

    .line 95
    .line 96
    iget v2, v0, Lbu;->k:I

    .line 97
    .line 98
    iput v2, v1, Lqu;->P:I

    .line 99
    .line 100
    iput-boolean v9, v1, Lqu;->S:Z

    .line 101
    .line 102
    iget-wide v2, v0, Lbu;->q:J

    .line 103
    .line 104
    iput-wide v2, v1, Lqu;->A:J

    .line 105
    .line 106
    new-instance v13, Llu;

    .line 107
    .line 108
    invoke-direct {v13, v1}, Llu;-><init>(Lqu;)V

    .line 109
    .line 110
    .line 111
    iput-object v13, v1, Lqu;->v:Llu;

    .line 112
    .line 113
    new-instance v2, Lmu;

    .line 114
    .line 115
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 116
    .line 117
    .line 118
    iput-object v2, v1, Lqu;->w:Lmu;

    .line 119
    .line 120
    new-instance v12, Landroid/os/Handler;

    .line 121
    .line 122
    invoke-direct {v12, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 123
    .line 124
    .line 125
    iget-object v2, v0, Lbu;->c:Lrv0;

    .line 126
    .line 127
    invoke-interface {v2}, Lrv0;->get()Ljava/lang/Object;

    .line 128
    .line 129
    .line 130
    move-result-object v2

    .line 131
    move-object v11, v2

    .line 132
    check-cast v11, Lvo0;

    .line 133
    .line 134
    move-object v14, v13

    .line 135
    move-object v15, v13

    .line 136
    move-object/from16 v16, v13

    .line 137
    .line 138
    invoke-interface/range {v11 .. v16}, Lvo0;->a(Landroid/os/Handler;Llu;Llu;Llu;Llu;)[Lqo0;

    .line 139
    .line 140
    .line 141
    move-result-object v2

    .line 142
    iput-object v2, v1, Lqu;->g:[Lqo0;

    .line 143
    .line 144
    array-length v3, v2

    .line 145
    const/4 v12, 0x1

    .line 146
    if-lez v3, :cond_0

    .line 147
    .line 148
    move v3, v12

    .line 149
    goto :goto_0

    .line 150
    :cond_0
    move v3, v9

    .line 151
    :goto_0
    invoke-static {v3}, Lza2;->p(Z)V

    .line 152
    .line 153
    .line 154
    array-length v2, v2

    .line 155
    new-array v2, v2, [Lqo0;

    .line 156
    .line 157
    iput-object v2, v1, Lqu;->h:[Lqo0;

    .line 158
    .line 159
    move v2, v9

    .line 160
    :goto_1
    iget-object v3, v1, Lqu;->h:[Lqo0;

    .line 161
    .line 162
    array-length v5, v3

    .line 163
    const/4 v13, 0x0

    .line 164
    if-ge v2, v5, :cond_1

    .line 165
    .line 166
    iget-object v5, v1, Lqu;->g:[Lqo0;

    .line 167
    .line 168
    aget-object v5, v5, v2

    .line 169
    .line 170
    invoke-interface {v11, v5}, Lvo0;->b(Lqo0;)V

    .line 171
    .line 172
    .line 173
    aput-object v13, v3, v2

    .line 174
    .line 175
    add-int/lit8 v2, v2, 0x1

    .line 176
    .line 177
    goto :goto_1

    .line 178
    :catchall_0
    move-exception v0

    .line 179
    goto/16 :goto_9

    .line 180
    .line 181
    :cond_1
    iget-object v2, v0, Lbu;->e:Lrv0;

    .line 182
    .line 183
    invoke-interface {v2}, Lrv0;->get()Ljava/lang/Object;

    .line 184
    .line 185
    .line 186
    move-result-object v2

    .line 187
    move-object v11, v2

    .line 188
    check-cast v11, Lto;

    .line 189
    .line 190
    iput-object v11, v1, Lqu;->i:Lto;

    .line 191
    .line 192
    iget-object v2, v0, Lbu;->d:Ll8;

    .line 193
    .line 194
    invoke-virtual {v2}, Ll8;->get()Ljava/lang/Object;

    .line 195
    .line 196
    .line 197
    iget-object v2, v0, Lbu;->g:Lrv0;

    .line 198
    .line 199
    invoke-interface {v2}, Lrv0;->get()Ljava/lang/Object;

    .line 200
    .line 201
    .line 202
    move-result-object v2

    .line 203
    move-object v14, v2

    .line 204
    check-cast v14, Lic;

    .line 205
    .line 206
    iput-object v14, v1, Lqu;->t:Lic;

    .line 207
    .line 208
    iget-boolean v2, v0, Lbu;->l:Z

    .line 209
    .line 210
    iput-boolean v2, v1, Lqu;->q:Z

    .line 211
    .line 212
    move-object v15, v11

    .line 213
    iget-object v11, v0, Lbu;->m:Lxr0;

    .line 214
    .line 215
    iget-object v2, v0, Lbu;->n:Lir0;

    .line 216
    .line 217
    iput-object v2, v1, Lqu;->J:Lir0;

    .line 218
    .line 219
    iput-object v4, v1, Lqu;->s:Landroid/os/Looper;

    .line 220
    .line 221
    iput-object v6, v1, Lqu;->u:Lrw0;

    .line 222
    .line 223
    iput-object v1, v1, Lqu;->f:Lqu;

    .line 224
    .line 225
    new-instance v2, Lf80;

    .line 226
    .line 227
    new-instance v7, Lgu;

    .line 228
    .line 229
    invoke-direct {v7, v1}, Lgu;-><init>(Lqu;)V

    .line 230
    .line 231
    .line 232
    new-instance v3, Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 233
    .line 234
    invoke-direct {v3}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    .line 235
    .line 236
    .line 237
    invoke-virtual {v4}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    .line 238
    .line 239
    .line 240
    move-result-object v5

    .line 241
    const/4 v8, 0x1

    .line 242
    invoke-direct/range {v2 .. v8}, Lf80;-><init>(Ljava/util/concurrent/CopyOnWriteArraySet;Landroid/os/Looper;Ljava/lang/Thread;Lrw0;Ld80;Z)V

    .line 243
    .line 244
    .line 245
    iput-object v2, v1, Lqu;->m:Lf80;

    .line 246
    .line 247
    new-instance v2, Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 248
    .line 249
    invoke-direct {v2}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    .line 250
    .line 251
    .line 252
    iput-object v2, v1, Lqu;->n:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 253
    .line 254
    new-instance v3, Ljava/util/ArrayList;

    .line 255
    .line 256
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 257
    .line 258
    .line 259
    iput-object v3, v1, Lqu;->p:Ljava/util/ArrayList;

    .line 260
    .line 261
    new-instance v3, Lrs0;

    .line 262
    .line 263
    invoke-direct {v3}, Lrs0;-><init>()V

    .line 264
    .line 265
    .line 266
    iput-object v3, v1, Lqu;->K:Lrs0;

    .line 267
    .line 268
    new-instance v7, Lgz0;

    .line 269
    .line 270
    iget-object v3, v1, Lqu;->g:[Lqo0;

    .line 271
    .line 272
    array-length v5, v3

    .line 273
    new-array v5, v5, [Lto0;

    .line 274
    .line 275
    array-length v3, v3

    .line 276
    new-array v3, v3, [Lzc;

    .line 277
    .line 278
    sget-object v8, Liz0;->b:Liz0;

    .line 279
    .line 280
    invoke-direct {v7, v5, v3, v8, v13}, Lgz0;-><init>([Lto0;[Lzc;Liz0;Ljava/lang/Object;)V

    .line 281
    .line 282
    .line 283
    iput-object v7, v1, Lqu;->b:Lgz0;

    .line 284
    .line 285
    new-instance v3, Lxx0;

    .line 286
    .line 287
    invoke-direct {v3}, Lxx0;-><init>()V

    .line 288
    .line 289
    .line 290
    iput-object v3, v1, Lqu;->o:Lxx0;

    .line 291
    .line 292
    new-instance v3, Lmk0;

    .line 293
    .line 294
    invoke-direct {v3}, Lmk0;-><init>()V

    .line 295
    .line 296
    .line 297
    iget-object v5, v3, Lmk0;->a:Luv;

    .line 298
    .line 299
    const/16 v8, 0x14

    .line 300
    .line 301
    new-array v13, v8, [I

    .line 302
    .line 303
    fill-array-data v13, :array_0

    .line 304
    .line 305
    .line 306
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 307
    .line 308
    .line 309
    :goto_2
    if-ge v9, v8, :cond_2

    .line 310
    .line 311
    aget v8, v13, v9

    .line 312
    .line 313
    invoke-virtual {v5, v8}, Luv;->a(I)V

    .line 314
    .line 315
    .line 316
    add-int/lit8 v9, v9, 0x1

    .line 317
    .line 318
    const/16 v8, 0x14

    .line 319
    .line 320
    goto :goto_2

    .line 321
    :cond_2
    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 322
    .line 323
    .line 324
    const/16 v8, 0x1d

    .line 325
    .line 326
    invoke-virtual {v3, v8, v12}, Lmk0;->a(IZ)V

    .line 327
    .line 328
    .line 329
    const/16 v8, 0x17

    .line 330
    .line 331
    const/4 v9, 0x0

    .line 332
    invoke-virtual {v3, v8, v9}, Lmk0;->a(IZ)V

    .line 333
    .line 334
    .line 335
    const/16 v8, 0x19

    .line 336
    .line 337
    invoke-virtual {v3, v8, v9}, Lmk0;->a(IZ)V

    .line 338
    .line 339
    .line 340
    const/16 v8, 0x21

    .line 341
    .line 342
    invoke-virtual {v3, v8, v9}, Lmk0;->a(IZ)V

    .line 343
    .line 344
    .line 345
    const/16 v8, 0x1a

    .line 346
    .line 347
    invoke-virtual {v3, v8, v9}, Lmk0;->a(IZ)V

    .line 348
    .line 349
    .line 350
    const/16 v8, 0x22

    .line 351
    .line 352
    invoke-virtual {v3, v8, v9}, Lmk0;->a(IZ)V

    .line 353
    .line 354
    .line 355
    new-instance v3, Lnk0;

    .line 356
    .line 357
    invoke-virtual {v5}, Luv;->b()Lvv;

    .line 358
    .line 359
    .line 360
    move-result-object v5

    .line 361
    invoke-direct {v3, v5}, Lnk0;-><init>(Lvv;)V

    .line 362
    .line 363
    .line 364
    iput-object v3, v1, Lqu;->c:Lnk0;

    .line 365
    .line 366
    new-instance v3, Lmk0;

    .line 367
    .line 368
    invoke-direct {v3}, Lmk0;-><init>()V

    .line 369
    .line 370
    .line 371
    iget-object v3, v3, Lmk0;->a:Luv;

    .line 372
    .line 373
    iget-object v5, v5, Lvv;->a:Landroid/util/SparseBooleanArray;

    .line 374
    .line 375
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 376
    .line 377
    .line 378
    move v13, v9

    .line 379
    :goto_3
    invoke-virtual {v5}, Landroid/util/SparseBooleanArray;->size()I

    .line 380
    .line 381
    .line 382
    move-result v8

    .line 383
    if-ge v13, v8, :cond_3

    .line 384
    .line 385
    invoke-virtual {v5}, Landroid/util/SparseBooleanArray;->size()I

    .line 386
    .line 387
    .line 388
    move-result v8

    .line 389
    invoke-static {v13, v8}, Lza2;->j(II)V

    .line 390
    .line 391
    .line 392
    invoke-virtual {v5, v13}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    .line 393
    .line 394
    .line 395
    move-result v8

    .line 396
    invoke-virtual {v3, v8}, Luv;->a(I)V

    .line 397
    .line 398
    .line 399
    add-int/lit8 v13, v13, 0x1

    .line 400
    .line 401
    goto :goto_3

    .line 402
    :cond_3
    const/4 v5, 0x4

    .line 403
    invoke-virtual {v3, v5}, Luv;->a(I)V

    .line 404
    .line 405
    .line 406
    const/16 v8, 0xa

    .line 407
    .line 408
    invoke-virtual {v3, v8}, Luv;->a(I)V

    .line 409
    .line 410
    .line 411
    new-instance v8, Lnk0;

    .line 412
    .line 413
    invoke-virtual {v3}, Luv;->b()Lvv;

    .line 414
    .line 415
    .line 416
    move-result-object v3

    .line 417
    invoke-direct {v8, v3}, Lnk0;-><init>(Lvv;)V

    .line 418
    .line 419
    .line 420
    iput-object v8, v1, Lqu;->L:Lnk0;

    .line 421
    .line 422
    const/4 v3, 0x0

    .line 423
    invoke-virtual {v6, v4, v3}, Lrw0;->a(Landroid/os/Looper;Landroid/os/Handler$Callback;)Ltw0;

    .line 424
    .line 425
    .line 426
    move-result-object v8

    .line 427
    iput-object v8, v1, Lqu;->j:Ltw0;

    .line 428
    .line 429
    new-instance v8, Lgu;

    .line 430
    .line 431
    invoke-direct {v8, v1}, Lgu;-><init>(Lqu;)V

    .line 432
    .line 433
    .line 434
    iput-object v8, v1, Lqu;->k:Lgu;

    .line 435
    .line 436
    invoke-static {v7}, Ldk0;->j(Lgz0;)Ldk0;

    .line 437
    .line 438
    .line 439
    move-result-object v13

    .line 440
    iput-object v13, v1, Lqu;->Y:Ldk0;

    .line 441
    .line 442
    iget-object v13, v1, Lqu;->r:Ltm;

    .line 443
    .line 444
    invoke-virtual {v13, v1, v4}, Ltm;->m(Lqu;Landroid/os/Looper;)V

    .line 445
    .line 446
    .line 447
    new-instance v13, Lsk0;

    .line 448
    .line 449
    iget-object v3, v0, Lbu;->x:Ljava/lang/String;

    .line 450
    .line 451
    invoke-direct {v13, v3}, Lsk0;-><init>(Ljava/lang/String;)V

    .line 452
    .line 453
    .line 454
    move-object v3, v2

    .line 455
    new-instance v2, Lyu;

    .line 456
    .line 457
    move-object/from16 v18, v3

    .line 458
    .line 459
    iget-object v3, v1, Lqu;->e:Landroid/content/Context;

    .line 460
    .line 461
    move-object/from16 v16, v4

    .line 462
    .line 463
    const/16 v19, 0x0

    .line 464
    .line 465
    iget-object v4, v1, Lqu;->g:[Lqo0;

    .line 466
    .line 467
    move/from16 v20, v5

    .line 468
    .line 469
    iget-object v5, v1, Lqu;->h:[Lqo0;

    .line 470
    .line 471
    iget-object v9, v0, Lbu;->f:Lrv0;

    .line 472
    .line 473
    invoke-interface {v9}, Lrv0;->get()Ljava/lang/Object;

    .line 474
    .line 475
    .line 476
    move-result-object v9

    .line 477
    check-cast v9, Lun;

    .line 478
    .line 479
    move-object/from16 v23, v10

    .line 480
    .line 481
    iget-object v10, v1, Lqu;->r:Ltm;

    .line 482
    .line 483
    move/from16 v24, v12

    .line 484
    .line 485
    iget-object v12, v0, Lbu;->o:Lsn;

    .line 486
    .line 487
    move-object/from16 v25, v18

    .line 488
    .line 489
    move-object/from16 v26, v19

    .line 490
    .line 491
    move-object/from16 v18, v8

    .line 492
    .line 493
    move-object v8, v9

    .line 494
    move-object/from16 v19, v13

    .line 495
    .line 496
    move-object v9, v14

    .line 497
    iget-wide v13, v0, Lbu;->p:J

    .line 498
    .line 499
    move-object/from16 v17, v6

    .line 500
    .line 501
    move-object v6, v15

    .line 502
    const/16 v27, 0x22

    .line 503
    .line 504
    iget-boolean v15, v0, Lbu;->y:Z

    .line 505
    .line 506
    move-object/from16 v28, v2

    .line 507
    .line 508
    iget-object v2, v1, Lqu;->w:Lmu;

    .line 509
    .line 510
    move-object/from16 v29, v2

    .line 511
    .line 512
    iget-boolean v2, v0, Lbu;->z:Z

    .line 513
    .line 514
    move/from16 v21, v2

    .line 515
    .line 516
    move-object/from16 v31, v23

    .line 517
    .line 518
    move/from16 v0, v24

    .line 519
    .line 520
    move-object/from16 v2, v28

    .line 521
    .line 522
    move-object/from16 v20, v29

    .line 523
    .line 524
    invoke-direct/range {v2 .. v21}, Lyu;-><init>(Landroid/content/Context;[Lqo0;[Lqo0;Lto;Lgz0;Lun;Lic;Ltm;Lxr0;Lsn;JZLandroid/os/Looper;Lrw0;Lgu;Lsk0;Lq11;Z)V

    .line 525
    .line 526
    .line 527
    move-object v3, v2

    .line 528
    move-object/from16 v4, v16

    .line 529
    .line 530
    move-object/from16 v6, v17

    .line 531
    .line 532
    move-object/from16 v2, v19

    .line 533
    .line 534
    iget-object v8, v3, Lyu;->o:Ltw0;

    .line 535
    .line 536
    iput-object v3, v1, Lqu;->l:Lyu;

    .line 537
    .line 538
    iget-object v13, v3, Lyu;->q:Landroid/os/Looper;

    .line 539
    .line 540
    sget-object v5, Led0;->A:Led0;

    .line 541
    .line 542
    iput-object v5, v1, Lqu;->M:Led0;

    .line 543
    .line 544
    iput-object v5, v1, Lqu;->X:Led0;

    .line 545
    .line 546
    const/4 v10, -0x1

    .line 547
    iput v10, v1, Lqu;->Z:I

    .line 548
    .line 549
    sget-object v5, Lhk;->b:Lbe;

    .line 550
    .line 551
    iput-boolean v0, v1, Lqu;->T:Z

    .line 552
    .line 553
    iget-object v5, v1, Lqu;->r:Ltm;

    .line 554
    .line 555
    iget-object v7, v1, Lqu;->m:Lf80;

    .line 556
    .line 557
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 558
    .line 559
    .line 560
    invoke-virtual {v7, v5}, Lf80;->a(Ljava/lang/Object;)V

    .line 561
    .line 562
    .line 563
    new-instance v5, Landroid/os/Handler;

    .line 564
    .line 565
    invoke-direct {v5, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 566
    .line 567
    .line 568
    iget-object v7, v1, Lqu;->r:Ltm;

    .line 569
    .line 570
    invoke-interface {v9, v5, v7}, Lic;->d(Landroid/os/Handler;Ltm;)V

    .line 571
    .line 572
    .line 573
    iget-object v5, v1, Lqu;->v:Llu;

    .line 574
    .line 575
    move-object/from16 v7, v25

    .line 576
    .line 577
    invoke-virtual {v7, v5}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    .line 578
    .line 579
    .line 580
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 581
    .line 582
    const/16 v11, 0x1f

    .line 583
    .line 584
    if-lt v9, v11, :cond_4

    .line 585
    .line 586
    iget-object v5, v1, Lqu;->e:Landroid/content/Context;

    .line 587
    .line 588
    move-object/from16 v12, p1

    .line 589
    .line 590
    iget-boolean v7, v12, Lbu;->v:Z

    .line 591
    .line 592
    iget-object v3, v3, Lyu;->q:Landroid/os/Looper;

    .line 593
    .line 594
    const/4 v14, 0x0

    .line 595
    invoke-virtual {v6, v3, v14}, Lrw0;->a(Landroid/os/Looper;Landroid/os/Handler$Callback;)Ltw0;

    .line 596
    .line 597
    .line 598
    move-result-object v3

    .line 599
    new-instance v15, Lju;

    .line 600
    .line 601
    invoke-direct {v15, v5, v7, v1, v2}, Lju;-><init>(Landroid/content/Context;ZLqu;Lsk0;)V

    .line 602
    .line 603
    .line 604
    invoke-virtual {v3, v15}, Ltw0;->d(Ljava/lang/Runnable;)V

    .line 605
    .line 606
    .line 607
    goto :goto_4

    .line 608
    :cond_4
    move-object/from16 v12, p1

    .line 609
    .line 610
    const/4 v14, 0x0

    .line 611
    :goto_4
    new-instance v2, Lq4;

    .line 612
    .line 613
    new-instance v7, Lgu;

    .line 614
    .line 615
    invoke-direct {v7, v1}, Lgu;-><init>(Lqu;)V

    .line 616
    .line 617
    .line 618
    move-object v5, v4

    .line 619
    move-object v4, v13

    .line 620
    move-object/from16 v3, v22

    .line 621
    .line 622
    invoke-direct/range {v2 .. v7}, Lq4;-><init>(Ljava/lang/Object;Landroid/os/Looper;Landroid/os/Looper;Lrw0;Lgu;)V

    .line 623
    .line 624
    .line 625
    iput-object v2, v1, Lqu;->B:Lq4;

    .line 626
    .line 627
    new-instance v5, Lx2;

    .line 628
    .line 629
    const/16 v7, 0xd

    .line 630
    .line 631
    invoke-direct {v5, v1, v7}, Lx2;-><init>(Ljava/lang/Object;I)V

    .line 632
    .line 633
    .line 634
    invoke-virtual {v2, v5}, Lq4;->i(Ljava/lang/Runnable;)V

    .line 635
    .line 636
    .line 637
    move v2, v11

    .line 638
    new-instance v11, Lb8;

    .line 639
    .line 640
    iget-object v5, v12, Lbu;->a:Landroid/content/Context;

    .line 641
    .line 642
    move-object/from16 v16, v14

    .line 643
    .line 644
    iget-object v14, v12, Lbu;->h:Landroid/os/Looper;

    .line 645
    .line 646
    iget-object v15, v1, Lqu;->v:Llu;

    .line 647
    .line 648
    move-object v13, v4

    .line 649
    move-object/from16 v30, v16

    .line 650
    .line 651
    move v4, v2

    .line 652
    move-object/from16 v16, v6

    .line 653
    .line 654
    move-object v2, v12

    .line 655
    move-object v12, v5

    .line 656
    invoke-direct/range {v11 .. v16}, Lb8;-><init>(Landroid/content/Context;Landroid/os/Looper;Landroid/os/Looper;Llu;Lrw0;)V

    .line 657
    .line 658
    .line 659
    move-object/from16 v6, v16

    .line 660
    .line 661
    iput-object v11, v1, Lqu;->x:Lb8;

    .line 662
    .line 663
    invoke-virtual {v11}, Lb8;->e()V

    .line 664
    .line 665
    .line 666
    iget v5, v2, Lbu;->r:I

    .line 667
    .line 668
    const v7, 0x7fffffff

    .line 669
    .line 670
    .line 671
    if-eq v5, v7, :cond_6

    .line 672
    .line 673
    iget v5, v2, Lbu;->s:I

    .line 674
    .line 675
    if-eq v5, v7, :cond_6

    .line 676
    .line 677
    iget v5, v2, Lbu;->t:I

    .line 678
    .line 679
    if-eq v5, v7, :cond_6

    .line 680
    .line 681
    iget v5, v2, Lbu;->u:I

    .line 682
    .line 683
    if-ne v5, v7, :cond_5

    .line 684
    .line 685
    goto :goto_5

    .line 686
    :cond_5
    move v5, v0

    .line 687
    goto :goto_6

    .line 688
    :cond_6
    :goto_5
    const/4 v5, 0x0

    .line 689
    :goto_6
    new-instance v7, Lr31;

    .line 690
    .line 691
    move-object/from16 v11, v31

    .line 692
    .line 693
    invoke-direct {v7, v11, v13, v6}, Lr31;-><init>(Landroid/content/Context;Landroid/os/Looper;Lrw0;)V

    .line 694
    .line 695
    .line 696
    iput-object v7, v1, Lqu;->y:Lr31;

    .line 697
    .line 698
    iget-boolean v12, v7, Lr31;->a:Z

    .line 699
    .line 700
    if-ne v12, v5, :cond_7

    .line 701
    .line 702
    goto :goto_7

    .line 703
    :cond_7
    iput-boolean v5, v7, Lr31;->a:Z

    .line 704
    .line 705
    iget-boolean v12, v7, Lr31;->b:Z

    .line 706
    .line 707
    invoke-virtual {v7, v5, v12}, Lr31;->a(ZZ)V

    .line 708
    .line 709
    .line 710
    :goto_7
    new-instance v5, Lqe;

    .line 711
    .line 712
    invoke-direct {v5, v11, v13, v6}, Lqe;-><init>(Landroid/content/Context;Landroid/os/Looper;Lrw0;)V

    .line 713
    .line 714
    .line 715
    iput-object v5, v1, Lqu;->z:Lqe;

    .line 716
    .line 717
    sget v5, Lfp;->c:I

    .line 718
    .line 719
    sget-object v5, Lg21;->d:Lg21;

    .line 720
    .line 721
    sget-object v5, Lbt0;->c:Lbt0;

    .line 722
    .line 723
    iput-object v5, v1, Lqu;->Q:Lbt0;

    .line 724
    .line 725
    const/16 v5, 0x22

    .line 726
    .line 727
    if-lt v9, v5, :cond_8

    .line 728
    .line 729
    new-instance v13, Lpu;

    .line 730
    .line 731
    invoke-direct {v13, v1, v11}, Lpu;-><init>(Lqu;Landroid/content/Context;)V

    .line 732
    .line 733
    .line 734
    goto :goto_8

    .line 735
    :cond_8
    move-object/from16 v13, v30

    .line 736
    .line 737
    :goto_8
    iput-object v13, v1, Lqu;->D:Lpu;

    .line 738
    .line 739
    new-instance v5, Lm5;

    .line 740
    .line 741
    const/16 v6, 0xf

    .line 742
    .line 743
    invoke-direct {v5, v6}, Lm5;-><init>(I)V

    .line 744
    .line 745
    .line 746
    iput-object v5, v1, Lqu;->E:Lm5;

    .line 747
    .line 748
    new-instance v5, Lm5;

    .line 749
    .line 750
    invoke-direct {v5, v6}, Lm5;-><init>(I)V

    .line 751
    .line 752
    .line 753
    iput-object v5, v1, Lqu;->F:Lm5;

    .line 754
    .line 755
    move/from16 v24, v0

    .line 756
    .line 757
    new-instance v0, Lav0;

    .line 758
    .line 759
    iget-object v5, v1, Lqu;->v:Llu;

    .line 760
    .line 761
    move-object v6, v3

    .line 762
    iget-object v3, v1, Lqu;->u:Lrw0;

    .line 763
    .line 764
    move v7, v4

    .line 765
    iget v4, v2, Lbu;->r:I

    .line 766
    .line 767
    move-object v9, v5

    .line 768
    iget v5, v2, Lbu;->s:I

    .line 769
    .line 770
    move-object v11, v6

    .line 771
    iget v6, v2, Lbu;->t:I

    .line 772
    .line 773
    iget v2, v2, Lbu;->u:I

    .line 774
    .line 775
    move v12, v7

    .line 776
    move v7, v2

    .line 777
    move-object v2, v9

    .line 778
    move v9, v12

    .line 779
    move/from16 v12, v24

    .line 780
    .line 781
    invoke-direct/range {v0 .. v7}, Lav0;-><init>(Lqu;Llu;Lrw0;IIII)V

    .line 782
    .line 783
    .line 784
    iput-object v0, v1, Lqu;->C:Lav0;

    .line 785
    .line 786
    iget-object v0, v1, Lqu;->J:Lir0;

    .line 787
    .line 788
    const/16 v2, 0x26

    .line 789
    .line 790
    invoke-virtual {v8, v2, v0}, Ltw0;->b(ILjava/lang/Object;)Lsw0;

    .line 791
    .line 792
    .line 793
    move-result-object v0

    .line 794
    invoke-virtual {v0}, Lsw0;->b()V

    .line 795
    .line 796
    .line 797
    iget-object v0, v1, Lqu;->R:Lz7;

    .line 798
    .line 799
    invoke-static {}, Ltw0;->c()Lsw0;

    .line 800
    .line 801
    .line 802
    move-result-object v2

    .line 803
    iget-object v3, v8, Ltw0;->a:Landroid/os/Handler;

    .line 804
    .line 805
    const/4 v4, 0x0

    .line 806
    invoke-virtual {v3, v9, v4, v4, v0}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    .line 807
    .line 808
    .line 809
    move-result-object v0

    .line 810
    iput-object v0, v2, Lsw0;->a:Landroid/os/Message;

    .line 811
    .line 812
    invoke-virtual {v2}, Lsw0;->b()V

    .line 813
    .line 814
    .line 815
    iget-object v0, v1, Lqu;->R:Lz7;

    .line 816
    .line 817
    const/4 v2, 0x3

    .line 818
    invoke-virtual {v1, v12, v2, v0}, Lqu;->w(IILjava/lang/Object;)V

    .line 819
    .line 820
    .line 821
    iget v0, v1, Lqu;->P:I

    .line 822
    .line 823
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 824
    .line 825
    .line 826
    move-result-object v0

    .line 827
    const/4 v2, 0x2

    .line 828
    const/4 v3, 0x4

    .line 829
    invoke-virtual {v1, v2, v3, v0}, Lqu;->w(IILjava/lang/Object;)V

    .line 830
    .line 831
    .line 832
    const/4 v0, 0x5

    .line 833
    invoke-virtual {v1, v2, v0, v11}, Lqu;->w(IILjava/lang/Object;)V

    .line 834
    .line 835
    .line 836
    iget-boolean v0, v1, Lqu;->S:Z

    .line 837
    .line 838
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 839
    .line 840
    .line 841
    move-result-object v0

    .line 842
    const/16 v2, 0x9

    .line 843
    .line 844
    invoke-virtual {v1, v12, v2, v0}, Lqu;->w(IILjava/lang/Object;)V

    .line 845
    .line 846
    .line 847
    iget-object v0, v1, Lqu;->w:Lmu;

    .line 848
    .line 849
    const/4 v2, 0x6

    .line 850
    const/16 v3, 0x8

    .line 851
    .line 852
    invoke-virtual {v1, v2, v3, v0}, Lqu;->w(IILjava/lang/Object;)V

    .line 853
    .line 854
    .line 855
    iget v0, v1, Lqu;->V:I

    .line 856
    .line 857
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 858
    .line 859
    .line 860
    move-result-object v0

    .line 861
    const/16 v2, 0x10

    .line 862
    .line 863
    invoke-virtual {v1, v10, v2, v0}, Lqu;->w(IILjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 864
    .line 865
    .line 866
    iget-object v0, v1, Lqu;->d:Lxi;

    .line 867
    .line 868
    invoke-virtual {v0}, Lxi;->c()V

    .line 869
    .line 870
    .line 871
    return-void

    .line 872
    :goto_9
    iget-object v1, v1, Lqu;->d:Lxi;

    .line 873
    .line 874
    invoke-virtual {v1}, Lxi;->c()V

    .line 875
    .line 876
    .line 877
    throw v0

    .line 878
    nop

    .line 879
    :array_0
    .array-data 4
        0x1
        0x2
        0x3
        0xd
        0xe
        0xf
        0x10
        0x11
        0x12
        0x13
        0x1f
        0x14
        0x1e
        0x15
        0x23
        0x16
        0x18
        0x1b
        0x1c
        0x20
    .end array-data
.end method

.method public static a(Lqu;II)V
    .locals 3

    .line 1
    iget-object v0, p0, Lqu;->Q:Lbt0;

    .line 2
    .line 3
    iget v1, v0, Lbt0;->a:I

    .line 4
    .line 5
    if-ne p1, v1, :cond_1

    .line 6
    .line 7
    iget v0, v0, Lbt0;->b:I

    .line 8
    .line 9
    if-eq p2, v0, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    return-void

    .line 13
    :cond_1
    :goto_0
    new-instance v0, Lbt0;

    .line 14
    .line 15
    invoke-direct {v0, p1, p2}, Lbt0;-><init>(II)V

    .line 16
    .line 17
    .line 18
    iput-object v0, p0, Lqu;->Q:Lbt0;

    .line 19
    .line 20
    iget-object v0, p0, Lqu;->m:Lf80;

    .line 21
    .line 22
    new-instance v1, Lhu;

    .line 23
    .line 24
    invoke-direct {v1, p1, p2}, Lhu;-><init>(II)V

    .line 25
    .line 26
    .line 27
    const/16 v2, 0x18

    .line 28
    .line 29
    invoke-virtual {v0, v2, v1}, Lf80;->e(ILc80;)V

    .line 30
    .line 31
    .line 32
    new-instance v0, Lbt0;

    .line 33
    .line 34
    invoke-direct {v0, p1, p2}, Lbt0;-><init>(II)V

    .line 35
    .line 36
    .line 37
    const/4 p1, 0x2

    .line 38
    const/16 p2, 0xe

    .line 39
    .line 40
    invoke-virtual {p0, p1, p2, v0}, Lqu;->w(IILjava/lang/Object;)V

    .line 41
    .line 42
    .line 43
    return-void
.end method

.method public static p(Ldk0;)J
    .locals 6

    .line 1
    new-instance v0, Lyx0;

    .line 2
    .line 3
    invoke-direct {v0}, Lyx0;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Lxx0;

    .line 7
    .line 8
    invoke-direct {v1}, Lxx0;-><init>()V

    .line 9
    .line 10
    .line 11
    iget-object v2, p0, Ldk0;->a:Lzx0;

    .line 12
    .line 13
    iget-object v3, p0, Ldk0;->b:Lmd0;

    .line 14
    .line 15
    iget-object v3, v3, Lmd0;->a:Ljava/lang/Object;

    .line 16
    .line 17
    invoke-virtual {v2, v3, v1}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 18
    .line 19
    .line 20
    iget-wide v2, p0, Ldk0;->c:J

    .line 21
    .line 22
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    cmp-long v4, v2, v4

    .line 28
    .line 29
    if-nez v4, :cond_0

    .line 30
    .line 31
    iget-object p0, p0, Ldk0;->a:Lzx0;

    .line 32
    .line 33
    iget v1, v1, Lxx0;->c:I

    .line 34
    .line 35
    const-wide/16 v2, 0x0

    .line 36
    .line 37
    invoke-virtual {p0, v1, v0, v2, v3}, Lzx0;->m(ILyx0;J)Lyx0;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    iget-wide v0, p0, Lyx0;->k:J

    .line 42
    .line 43
    return-wide v0

    .line 44
    :cond_0
    iget-wide v0, v1, Lxx0;->e:J

    .line 45
    .line 46
    add-long/2addr v0, v2

    .line 47
    return-wide v0
.end method

.method public static r(Ldk0;I)Ldk0;
    .locals 1

    .line 1
    invoke-virtual {p0, p1}, Ldk0;->g(I)Ldk0;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    const/4 v0, 0x1

    .line 6
    if-eq p1, v0, :cond_1

    .line 7
    .line 8
    const/4 v0, 0x4

    .line 9
    if-ne p1, v0, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    return-object p0

    .line 13
    :cond_1
    :goto_0
    const/4 p1, 0x0

    .line 14
    invoke-virtual {p0, p1}, Ldk0;->b(Z)Ldk0;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    return-object p0
.end method


# virtual methods
.method public final A(Ldk0;IZIJI)V
    .locals 35

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p4

    .line 1
    iget-object v3, v0, Lqu;->Y:Ldk0;

    .line 2
    iput-object v1, v0, Lqu;->Y:Ldk0;

    .line 3
    iget-object v4, v1, Ldk0;->a:Lzx0;

    invoke-virtual {v4}, Lzx0;->p()Z

    move-result v4

    const/4 v5, -0x1

    if-nez v4, :cond_1

    .line 4
    iget-object v4, v1, Ldk0;->a:Lzx0;

    iget-object v8, v1, Ldk0;->b:Lmd0;

    iget-object v8, v8, Lmd0;->a:Ljava/lang/Object;

    .line 5
    invoke-virtual {v4, v8}, Lzx0;->b(Ljava/lang/Object;)I

    move-result v4

    if-eq v4, v5, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v9, v1, Ldk0;->b:Lmd0;

    iget-object v9, v9, Lmd0;->a:Ljava/lang/Object;

    iget-object v10, v1, Ldk0;->a:Lzx0;

    .line 6
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    iget-object v11, v1, Ldk0;->a:Lzx0;

    .line 7
    invoke-virtual {v11}, Lzx0;->o()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v9, v10, v11}, [Ljava/lang/Object;

    move-result-object v9

    .line 8
    const-string v10, "periodUid %s not found in timeline %s with size %d"

    invoke-static {v8, v10, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    .line 9
    invoke-static {v8, v4}, Lza2;->o(Ljava/lang/String;Z)V

    .line 10
    :cond_1
    iget-object v4, v3, Ldk0;->a:Lzx0;

    iget-object v8, v1, Ldk0;->a:Lzx0;

    invoke-virtual {v4, v8}, Lzx0;->equals(Ljava/lang/Object;)Z

    move-result v4

    .line 11
    iget-object v8, v0, Lqu;->a:Lyx0;

    iget-object v9, v0, Lqu;->o:Lxx0;

    .line 12
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 13
    iget-object v11, v3, Ldk0;->a:Lzx0;

    iget-object v12, v3, Ldk0;->b:Lmd0;

    .line 14
    iget-object v13, v1, Ldk0;->a:Lzx0;

    iget-object v14, v1, Ldk0;->b:Lmd0;

    .line 15
    invoke-virtual {v13}, Lzx0;->p()Z

    move-result v15

    const/16 v17, 0x3

    const/16 v18, 0x0

    const-wide/16 v5, 0x0

    if-eqz v15, :cond_2

    invoke-virtual {v11}, Lzx0;->p()Z

    move-result v15

    if-eqz v15, :cond_2

    .line 16
    new-instance v8, Landroid/util/Pair;

    sget-object v9, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v8, v9, v10}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_2

    .line 17
    :cond_2
    invoke-virtual {v13}, Lzx0;->p()Z

    move-result v15

    invoke-virtual {v11}, Lzx0;->p()Z

    move-result v7

    if-eq v15, v7, :cond_3

    .line 18
    new-instance v8, Landroid/util/Pair;

    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-direct {v8, v7, v9}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_2

    .line 19
    :cond_3
    iget-object v7, v12, Lmd0;->a:Ljava/lang/Object;

    .line 20
    invoke-virtual {v11, v7, v9}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    move-result-object v7

    iget v7, v7, Lxx0;->c:I

    .line 21
    invoke-virtual {v11, v7, v8, v5, v6}, Lzx0;->m(ILyx0;J)Lyx0;

    move-result-object v7

    .line 22
    iget-object v7, v7, Lyx0;->a:Ljava/lang/Object;

    .line 23
    iget-object v11, v14, Lmd0;->a:Ljava/lang/Object;

    .line 24
    invoke-virtual {v13, v11, v9}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    move-result-object v9

    iget v9, v9, Lxx0;->c:I

    .line 25
    invoke-virtual {v13, v9, v8, v5, v6}, Lzx0;->m(ILyx0;J)Lyx0;

    move-result-object v8

    .line 26
    iget-object v8, v8, Lyx0;->a:Ljava/lang/Object;

    .line 27
    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7

    if-eqz p3, :cond_4

    if-nez v2, :cond_4

    const/4 v7, 0x1

    goto :goto_1

    :cond_4
    if-eqz p3, :cond_5

    const/4 v7, 0x1

    if-ne v2, v7, :cond_5

    const/4 v7, 0x2

    goto :goto_1

    :cond_5
    if-nez v4, :cond_6

    move/from16 v7, v17

    .line 28
    :goto_1
    new-instance v8, Landroid/util/Pair;

    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-direct {v8, v9, v7}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_2

    .line 29
    :cond_6
    invoke-static {}, Lyf0;->n()V

    return-void

    :cond_7
    if-eqz p3, :cond_8

    if-nez v2, :cond_8

    .line 30
    iget-wide v7, v12, Lmd0;->d:J

    iget-wide v11, v14, Lmd0;->d:J

    cmp-long v7, v7, v11

    if-gez v7, :cond_8

    .line 31
    new-instance v8, Landroid/util/Pair;

    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-direct {v8, v7, v9}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_2

    .line 32
    :cond_8
    new-instance v8, Landroid/util/Pair;

    sget-object v7, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v8, v7, v10}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 33
    :goto_2
    iget-object v7, v8, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    .line 34
    iget-object v8, v8, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-eqz v7, :cond_a

    .line 35
    iget-object v10, v1, Ldk0;->a:Lzx0;

    invoke-virtual {v10}, Lzx0;->p()Z

    move-result v10

    if-nez v10, :cond_9

    .line 36
    iget-object v10, v1, Ldk0;->a:Lzx0;

    iget-object v11, v1, Ldk0;->b:Lmd0;

    iget-object v11, v11, Lmd0;->a:Ljava/lang/Object;

    iget-object v12, v0, Lqu;->o:Lxx0;

    .line 37
    invoke-virtual {v10, v11, v12}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    move-result-object v10

    iget v10, v10, Lxx0;->c:I

    .line 38
    iget-object v11, v1, Ldk0;->a:Lzx0;

    iget-object v12, v0, Lqu;->a:Lyx0;

    .line 39
    invoke-virtual {v11, v10, v12, v5, v6}, Lzx0;->m(ILyx0;J)Lyx0;

    move-result-object v10

    .line 40
    iget-object v10, v10, Lyx0;->b:Lzc0;

    goto :goto_3

    :cond_9
    const/4 v10, 0x0

    .line 41
    :goto_3
    sget-object v11, Led0;->A:Led0;

    iput-object v11, v0, Lqu;->X:Led0;

    goto :goto_4

    :cond_a
    const/4 v10, 0x0

    :goto_4
    if-nez v7, :cond_b

    .line 42
    iget-object v11, v3, Ldk0;->j:Ljava/util/List;

    iget-object v12, v1, Ldk0;->j:Ljava/util/List;

    .line 43
    invoke-interface {v11, v12}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_e

    .line 44
    :cond_b
    iget-object v11, v0, Lqu;->X:Led0;

    .line 45
    invoke-virtual {v11}, Led0;->a()Ldd0;

    move-result-object v11

    iget-object v12, v1, Ldk0;->j:Ljava/util/List;

    move/from16 v13, v18

    .line 46
    :goto_5
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v14

    if-ge v13, v14, :cond_d

    .line 47
    invoke-interface {v12, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ldf0;

    move/from16 v15, v18

    .line 48
    :goto_6
    iget-object v9, v14, Ldf0;->a:[Lcf0;

    .line 49
    array-length v5, v9

    if-ge v15, v5, :cond_c

    .line 50
    aget-object v5, v9, v15

    .line 51
    invoke-interface {v5, v11}, Lcf0;->b(Ldd0;)V

    add-int/lit8 v15, v15, 0x1

    const-wide/16 v5, 0x0

    goto :goto_6

    :cond_c
    add-int/lit8 v13, v13, 0x1

    const-wide/16 v5, 0x0

    goto :goto_5

    .line 52
    :cond_d
    new-instance v5, Led0;

    invoke-direct {v5, v11}, Led0;-><init>(Ldd0;)V

    .line 53
    iput-object v5, v0, Lqu;->X:Led0;

    .line 54
    :cond_e
    invoke-virtual {v0}, Lqu;->b()Led0;

    move-result-object v5

    .line 55
    iget-object v6, v0, Lqu;->M:Led0;

    invoke-virtual {v5, v6}, Led0;->equals(Ljava/lang/Object;)Z

    move-result v6

    .line 56
    iput-object v5, v0, Lqu;->M:Led0;

    .line 57
    iget-boolean v5, v3, Ldk0;->l:Z

    iget-boolean v9, v1, Ldk0;->l:Z

    if-eq v5, v9, :cond_f

    const/4 v5, 0x1

    goto :goto_7

    :cond_f
    move/from16 v5, v18

    .line 58
    :goto_7
    iget v9, v3, Ldk0;->e:I

    iget v11, v1, Ldk0;->e:I

    if-eq v9, v11, :cond_10

    const/4 v9, 0x1

    goto :goto_8

    :cond_10
    move/from16 v9, v18

    :goto_8
    if-nez v9, :cond_11

    if-eqz v5, :cond_12

    .line 59
    :cond_11
    invoke-virtual {v0}, Lqu;->B()V

    .line 60
    :cond_12
    iget-boolean v11, v3, Ldk0;->g:Z

    iget-boolean v12, v1, Ldk0;->g:Z

    if-eq v11, v12, :cond_13

    const/4 v11, 0x1

    goto :goto_9

    :cond_13
    move/from16 v11, v18

    :goto_9
    if-nez v4, :cond_14

    .line 61
    iget-object v4, v0, Lqu;->m:Lf80;

    new-instance v12, Leu;

    move/from16 v13, p2

    move/from16 v14, v18

    invoke-direct {v12, v13, v14, v1}, Leu;-><init>(IILjava/lang/Object;)V

    invoke-virtual {v4, v14, v12}, Lf80;->c(ILc80;)V

    :cond_14
    if-eqz p3, :cond_1c

    .line 62
    new-instance v12, Lxx0;

    invoke-direct {v12}, Lxx0;-><init>()V

    .line 63
    iget-object v13, v3, Ldk0;->a:Lzx0;

    invoke-virtual {v13}, Lzx0;->p()Z

    move-result v13

    if-nez v13, :cond_15

    .line 64
    iget-object v13, v3, Ldk0;->b:Lmd0;

    iget-object v13, v13, Lmd0;->a:Ljava/lang/Object;

    .line 65
    iget-object v14, v3, Ldk0;->a:Lzx0;

    invoke-virtual {v14, v13, v12}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 66
    iget v14, v12, Lxx0;->c:I

    .line 67
    iget-object v15, v3, Ldk0;->a:Lzx0;

    invoke-virtual {v15, v13}, Lzx0;->b(Ljava/lang/Object;)I

    move-result v15

    .line 68
    iget-object v4, v3, Ldk0;->a:Lzx0;

    move/from16 v20, v5

    iget-object v5, v0, Lqu;->a:Lyx0;

    move/from16 v22, v6

    move/from16 v21, v7

    const-wide/16 v6, 0x0

    .line 69
    invoke-virtual {v4, v14, v5, v6, v7}, Lzx0;->m(ILyx0;J)Lyx0;

    move-result-object v4

    .line 70
    iget-object v4, v4, Lyx0;->a:Ljava/lang/Object;

    .line 71
    iget-object v5, v0, Lqu;->a:Lyx0;

    iget-object v5, v5, Lyx0;->b:Lzc0;

    move-object/from16 v24, v4

    move-object/from16 v26, v5

    move-object/from16 v27, v13

    move/from16 v25, v14

    move/from16 v28, v15

    goto :goto_a

    :cond_15
    move/from16 v20, v5

    move/from16 v22, v6

    move/from16 v21, v7

    move/from16 v25, p7

    move/from16 v28, v25

    const/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    .line 72
    :goto_a
    iget-object v4, v3, Ldk0;->b:Lmd0;

    if-nez v2, :cond_18

    .line 73
    invoke-virtual {v4}, Lmd0;->c()Z

    move-result v4

    .line 74
    iget-object v5, v3, Ldk0;->b:Lmd0;

    if-eqz v4, :cond_16

    .line 75
    iget v4, v5, Lmd0;->b:I

    iget v5, v5, Lmd0;->c:I

    .line 76
    invoke-virtual {v12, v4, v5}, Lxx0;->a(II)J

    move-result-wide v4

    .line 77
    invoke-static {v3}, Lqu;->p(Ldk0;)J

    move-result-wide v6

    goto :goto_d

    .line 78
    :cond_16
    iget v4, v5, Lmd0;->e:I

    const/4 v5, -0x1

    if-eq v4, v5, :cond_17

    .line 79
    iget-object v4, v0, Lqu;->Y:Ldk0;

    invoke-static {v4}, Lqu;->p(Ldk0;)J

    move-result-wide v4

    :goto_b
    move-wide v6, v4

    goto :goto_d

    .line 80
    :cond_17
    iget-wide v4, v12, Lxx0;->e:J

    iget-wide v6, v12, Lxx0;->d:J

    :goto_c
    add-long/2addr v4, v6

    goto :goto_b

    .line 81
    :cond_18
    invoke-virtual {v4}, Lmd0;->c()Z

    move-result v4

    if-eqz v4, :cond_19

    .line 82
    iget-wide v4, v3, Ldk0;->s:J

    .line 83
    invoke-static {v3}, Lqu;->p(Ldk0;)J

    move-result-wide v6

    goto :goto_d

    .line 84
    :cond_19
    iget-wide v4, v12, Lxx0;->e:J

    iget-wide v6, v3, Ldk0;->s:J

    goto :goto_c

    .line 85
    :goto_d
    new-instance v23, Lqk0;

    .line 86
    invoke-static {v4, v5}, Lb11;->T(J)J

    move-result-wide v29

    .line 87
    invoke-static {v6, v7}, Lb11;->T(J)J

    move-result-wide v31

    iget-object v4, v3, Ldk0;->b:Lmd0;

    iget v5, v4, Lmd0;->b:I

    iget v4, v4, Lmd0;->c:I

    move/from16 v34, v4

    move/from16 v33, v5

    invoke-direct/range {v23 .. v34}, Lqk0;-><init>(Ljava/lang/Object;ILzc0;Ljava/lang/Object;IJJII)V

    move-object/from16 v4, v23

    .line 88
    iget-object v5, v0, Lqu;->a:Lyx0;

    .line 89
    invoke-virtual {v0}, Lqu;->g()I

    move-result v6

    .line 90
    invoke-virtual {v0}, Lqu;->h()I

    move-result v7

    .line 91
    iget-object v12, v0, Lqu;->Y:Ldk0;

    iget-object v12, v12, Ldk0;->a:Lzx0;

    invoke-virtual {v12}, Lzx0;->p()Z

    move-result v12

    if-nez v12, :cond_1a

    .line 92
    iget-object v7, v0, Lqu;->Y:Ldk0;

    iget-object v12, v7, Ldk0;->b:Lmd0;

    iget-object v12, v12, Lmd0;->a:Ljava/lang/Object;

    .line 93
    iget-object v7, v7, Ldk0;->a:Lzx0;

    iget-object v13, v0, Lqu;->o:Lxx0;

    invoke-virtual {v7, v12, v13}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 94
    iget-object v7, v0, Lqu;->Y:Ldk0;

    iget-object v7, v7, Ldk0;->a:Lzx0;

    invoke-virtual {v7, v12}, Lzx0;->b(Ljava/lang/Object;)I

    move-result v7

    .line 95
    iget-object v13, v0, Lqu;->Y:Ldk0;

    iget-object v13, v13, Ldk0;->a:Lzx0;

    const-wide/16 v14, 0x0

    .line 96
    invoke-virtual {v13, v6, v5, v14, v15}, Lzx0;->m(ILyx0;J)Lyx0;

    move-result-object v13

    .line 97
    iget-object v13, v13, Lyx0;->a:Ljava/lang/Object;

    .line 98
    iget-object v5, v5, Lyx0;->b:Lzc0;

    move-object/from16 v26, v5

    move-object/from16 v27, v12

    move-object/from16 v24, v13

    :goto_e
    move/from16 v28, v7

    goto :goto_f

    :cond_1a
    const/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    goto :goto_e

    .line 99
    :goto_f
    invoke-static/range {p5 .. p6}, Lb11;->T(J)J

    move-result-wide v29

    .line 100
    new-instance v23, Lqk0;

    .line 101
    iget-object v5, v0, Lqu;->Y:Ldk0;

    iget-object v5, v5, Ldk0;->b:Lmd0;

    invoke-virtual {v5}, Lmd0;->c()Z

    move-result v5

    if-eqz v5, :cond_1b

    .line 102
    iget-object v5, v0, Lqu;->Y:Ldk0;

    invoke-static {v5}, Lqu;->p(Ldk0;)J

    move-result-wide v12

    invoke-static {v12, v13}, Lb11;->T(J)J

    move-result-wide v12

    move-wide/from16 v31, v12

    goto :goto_10

    :cond_1b
    move-wide/from16 v31, v29

    .line 103
    :goto_10
    iget-object v5, v0, Lqu;->Y:Ldk0;

    iget-object v5, v5, Ldk0;->b:Lmd0;

    iget v7, v5, Lmd0;->b:I

    iget v5, v5, Lmd0;->c:I

    move/from16 v34, v5

    move/from16 v25, v6

    move/from16 v33, v7

    invoke-direct/range {v23 .. v34}, Lqk0;-><init>(Ljava/lang/Object;ILzc0;Ljava/lang/Object;IJJII)V

    move-object/from16 v5, v23

    .line 104
    iget-object v6, v0, Lqu;->m:Lf80;

    new-instance v7, Liu;

    invoke-direct {v7, v4, v5, v2}, Liu;-><init>(Lqk0;Lqk0;I)V

    const/16 v2, 0xb

    invoke-virtual {v6, v2, v7}, Lf80;->c(ILc80;)V

    goto :goto_11

    :cond_1c
    move/from16 v20, v5

    move/from16 v22, v6

    move/from16 v21, v7

    :goto_11
    if-eqz v21, :cond_1d

    .line 105
    iget-object v2, v0, Lqu;->m:Lf80;

    new-instance v4, Leu;

    const/4 v7, 0x1

    invoke-direct {v4, v8, v7, v10}, Leu;-><init>(IILjava/lang/Object;)V

    invoke-virtual {v2, v7, v4}, Lf80;->c(ILc80;)V

    .line 106
    :cond_1d
    iget-object v2, v3, Ldk0;->f:Lzt;

    iget-object v4, v1, Ldk0;->f:Lzt;

    const/16 v5, 0x8

    const/4 v6, 0x7

    const/16 v7, 0xa

    if-eq v2, v4, :cond_1e

    .line 107
    iget-object v2, v0, Lqu;->m:Lf80;

    new-instance v4, Lfu;

    invoke-direct {v4, v1, v6}, Lfu;-><init>(Ldk0;I)V

    invoke-virtual {v2, v7, v4}, Lf80;->c(ILc80;)V

    .line 108
    iget-object v2, v1, Ldk0;->f:Lzt;

    if-eqz v2, :cond_1e

    .line 109
    iget-object v2, v0, Lqu;->m:Lf80;

    new-instance v4, Lfu;

    invoke-direct {v4, v1, v5}, Lfu;-><init>(Ldk0;I)V

    invoke-virtual {v2, v7, v4}, Lf80;->c(ILc80;)V

    .line 110
    :cond_1e
    iget-object v2, v3, Ldk0;->i:Lgz0;

    iget-object v4, v1, Ldk0;->i:Lgz0;

    const/16 v8, 0x9

    if-eq v2, v4, :cond_1f

    .line 111
    iget-object v2, v0, Lqu;->i:Lto;

    iget-object v4, v4, Lgz0;->m:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 112
    check-cast v4, Lnb0;

    iput-object v4, v2, Lto;->c:Lnb0;

    .line 113
    iget-object v2, v0, Lqu;->m:Lf80;

    new-instance v4, Lfu;

    invoke-direct {v4, v1, v8}, Lfu;-><init>(Ldk0;I)V

    const/4 v10, 0x2

    invoke-virtual {v2, v10, v4}, Lf80;->c(ILc80;)V

    :cond_1f
    if-nez v22, :cond_20

    .line 114
    iget-object v2, v0, Lqu;->M:Led0;

    .line 115
    iget-object v4, v0, Lqu;->m:Lf80;

    new-instance v10, Laa;

    invoke-direct {v10, v2, v7}, Laa;-><init>(Ljava/lang/Object;I)V

    const/16 v2, 0xe

    invoke-virtual {v4, v2, v10}, Lf80;->c(ILc80;)V

    :cond_20
    if-eqz v11, :cond_21

    .line 116
    iget-object v2, v0, Lqu;->m:Lf80;

    new-instance v4, Lfu;

    const/4 v14, 0x0

    invoke-direct {v4, v1, v14}, Lfu;-><init>(Ldk0;I)V

    move/from16 v10, v17

    invoke-virtual {v2, v10, v4}, Lf80;->c(ILc80;)V

    :cond_21
    if-nez v9, :cond_23

    if-eqz v20, :cond_22

    goto :goto_12

    :cond_22
    const/4 v10, 0x1

    goto :goto_13

    .line 117
    :cond_23
    :goto_12
    iget-object v2, v0, Lqu;->m:Lf80;

    new-instance v4, Lfu;

    const/4 v10, 0x1

    invoke-direct {v4, v1, v10}, Lfu;-><init>(Ldk0;I)V

    const/4 v11, -0x1

    invoke-virtual {v2, v11, v4}, Lf80;->c(ILc80;)V

    :goto_13
    const/4 v2, 0x4

    if-eqz v9, :cond_24

    .line 118
    iget-object v4, v0, Lqu;->m:Lf80;

    new-instance v9, Lfu;

    const/4 v11, 0x2

    invoke-direct {v9, v1, v11}, Lfu;-><init>(Ldk0;I)V

    invoke-virtual {v4, v2, v9}, Lf80;->c(ILc80;)V

    :cond_24
    const/4 v4, 0x5

    if-nez v20, :cond_25

    .line 119
    iget v9, v3, Ldk0;->m:I

    iget v11, v1, Ldk0;->m:I

    if-eq v9, v11, :cond_26

    .line 120
    :cond_25
    iget-object v9, v0, Lqu;->m:Lf80;

    new-instance v11, Lfu;

    const/4 v12, 0x3

    invoke-direct {v11, v1, v12}, Lfu;-><init>(Ldk0;I)V

    invoke-virtual {v9, v4, v11}, Lf80;->c(ILc80;)V

    .line 121
    :cond_26
    iget v9, v3, Ldk0;->n:I

    iget v11, v1, Ldk0;->n:I

    const/4 v12, 0x6

    if-eq v9, v11, :cond_27

    .line 122
    iget-object v9, v0, Lqu;->m:Lf80;

    new-instance v11, Lfu;

    invoke-direct {v11, v1, v2}, Lfu;-><init>(Ldk0;I)V

    invoke-virtual {v9, v12, v11}, Lf80;->c(ILc80;)V

    .line 123
    :cond_27
    invoke-virtual {v3}, Ldk0;->l()Z

    move-result v9

    invoke-virtual {v1}, Ldk0;->l()Z

    move-result v11

    if-eq v9, v11, :cond_28

    .line 124
    iget-object v9, v0, Lqu;->m:Lf80;

    new-instance v11, Lfu;

    invoke-direct {v11, v1, v4}, Lfu;-><init>(Ldk0;I)V

    invoke-virtual {v9, v6, v11}, Lf80;->c(ILc80;)V

    .line 125
    :cond_28
    iget-object v9, v3, Ldk0;->o:Lfk0;

    iget-object v11, v1, Ldk0;->o:Lfk0;

    invoke-virtual {v9, v11}, Lfk0;->equals(Ljava/lang/Object;)Z

    move-result v9

    const/16 v11, 0xc

    if-nez v9, :cond_29

    .line 126
    iget-object v9, v0, Lqu;->m:Lf80;

    new-instance v13, Lfu;

    invoke-direct {v13, v1, v12}, Lfu;-><init>(Ldk0;I)V

    invoke-virtual {v9, v11, v13}, Lf80;->c(ILc80;)V

    .line 127
    :cond_29
    iget-object v9, v0, Lqu;->L:Lnk0;

    .line 128
    iget-object v13, v0, Lqu;->f:Lqu;

    iget-object v14, v0, Lqu;->c:Lnk0;

    sget-object v15, Lb11;->a:Ljava/lang/String;

    .line 129
    invoke-virtual {v13}, Lqu;->q()Z

    move-result v15

    iget-object v10, v13, Lqu;->a:Lyx0;

    .line 130
    invoke-virtual {v13}, Lqu;->k()Lzx0;

    move-result-object v11

    .line 131
    invoke-virtual {v11}, Lzx0;->p()Z

    move-result v17

    if-nez v17, :cond_2a

    invoke-virtual {v13}, Lqu;->g()I

    move-result v7

    move-object/from16 v17, v9

    const-wide/16 v8, 0x0

    .line 132
    invoke-virtual {v11, v7, v10, v8, v9}, Lzx0;->m(ILyx0;J)Lyx0;

    move-result-object v7

    .line 133
    iget-boolean v7, v7, Lyx0;->g:Z

    if-eqz v7, :cond_2b

    const/4 v7, 0x1

    goto :goto_14

    :cond_2a
    move-object/from16 v17, v9

    :cond_2b
    const/4 v7, 0x0

    .line 134
    :goto_14
    invoke-virtual {v13}, Lqu;->k()Lzx0;

    move-result-object v8

    .line 135
    invoke-virtual {v8}, Lzx0;->p()Z

    move-result v9

    if-eqz v9, :cond_2c

    const/4 v8, -0x1

    :goto_15
    const/4 v11, -0x1

    goto :goto_16

    .line 136
    :cond_2c
    invoke-virtual {v13}, Lqu;->g()I

    move-result v9

    .line 137
    invoke-virtual {v13}, Lqu;->C()V

    .line 138
    invoke-virtual {v13}, Lqu;->C()V

    const/4 v11, 0x0

    .line 139
    invoke-virtual {v8, v9, v11}, Lzx0;->k(II)I

    move-result v8

    goto :goto_15

    :goto_16
    if-eq v8, v11, :cond_2d

    const/4 v8, 0x1

    goto :goto_17

    :cond_2d
    const/4 v8, 0x0

    .line 140
    :goto_17
    invoke-virtual {v13}, Lqu;->k()Lzx0;

    move-result-object v9

    .line 141
    invoke-virtual {v9}, Lzx0;->p()Z

    move-result v11

    if-eqz v11, :cond_2e

    const/4 v5, 0x0

    const/4 v9, -0x1

    :goto_18
    const/4 v11, -0x1

    goto :goto_19

    .line 142
    :cond_2e
    invoke-virtual {v13}, Lqu;->g()I

    move-result v11

    .line 143
    invoke-virtual {v13}, Lqu;->C()V

    .line 144
    invoke-virtual {v13}, Lqu;->C()V

    const/4 v5, 0x0

    .line 145
    invoke-virtual {v9, v11, v5, v5}, Lzx0;->e(IIZ)I

    move-result v9

    goto :goto_18

    :goto_19
    if-eq v9, v11, :cond_2f

    const/4 v9, 0x1

    goto :goto_1a

    :cond_2f
    move v9, v5

    .line 146
    :goto_1a
    invoke-virtual {v13}, Lqu;->k()Lzx0;

    move-result-object v11

    .line 147
    invoke-virtual {v11}, Lzx0;->p()Z

    move-result v16

    if-nez v16, :cond_30

    invoke-virtual {v13}, Lqu;->g()I

    move-result v5

    move/from16 v16, v7

    const-wide/16 v6, 0x0

    .line 148
    invoke-virtual {v11, v5, v10, v6, v7}, Lzx0;->m(ILyx0;J)Lyx0;

    move-result-object v5

    .line 149
    invoke-virtual {v5}, Lyx0;->a()Z

    move-result v5

    if-eqz v5, :cond_31

    const/4 v5, 0x1

    goto :goto_1b

    :cond_30
    move/from16 v16, v7

    const-wide/16 v6, 0x0

    :cond_31
    const/4 v5, 0x0

    .line 150
    :goto_1b
    invoke-virtual {v13}, Lqu;->k()Lzx0;

    move-result-object v11

    .line 151
    invoke-virtual {v11}, Lzx0;->p()Z

    move-result v19

    if-nez v19, :cond_32

    invoke-virtual {v13}, Lqu;->g()I

    move-result v12

    .line 152
    invoke-virtual {v11, v12, v10, v6, v7}, Lzx0;->m(ILyx0;J)Lyx0;

    move-result-object v6

    .line 153
    iget-boolean v6, v6, Lyx0;->h:Z

    if-eqz v6, :cond_32

    const/4 v7, 0x1

    goto :goto_1c

    :cond_32
    const/4 v7, 0x0

    .line 154
    :goto_1c
    invoke-virtual {v13}, Lqu;->k()Lzx0;

    move-result-object v6

    invoke-virtual {v6}, Lzx0;->p()Z

    move-result v6

    .line 155
    new-instance v10, Lmk0;

    invoke-direct {v10}, Lmk0;-><init>()V

    .line 156
    iget-object v11, v10, Lmk0;->a:Luv;

    .line 157
    iget-object v12, v14, Lnk0;->a:Lvv;

    iget-object v12, v12, Lvv;->a:Landroid/util/SparseBooleanArray;

    .line 158
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v14, 0x0

    .line 159
    :goto_1d
    invoke-virtual {v12}, Landroid/util/SparseBooleanArray;->size()I

    move-result v13

    if-ge v14, v13, :cond_33

    .line 160
    invoke-virtual {v12}, Landroid/util/SparseBooleanArray;->size()I

    move-result v13

    .line 161
    invoke-static {v14, v13}, Lza2;->j(II)V

    .line 162
    invoke-virtual {v12, v14}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    move-result v13

    .line 163
    invoke-virtual {v11, v13}, Luv;->a(I)V

    add-int/lit8 v14, v14, 0x1

    goto :goto_1d

    :cond_33
    xor-int/lit8 v11, v15, 0x1

    .line 164
    invoke-virtual {v10, v2, v11}, Lmk0;->a(IZ)V

    if-eqz v16, :cond_34

    if-nez v15, :cond_34

    const/4 v2, 0x1

    goto :goto_1e

    :cond_34
    const/4 v2, 0x0

    .line 165
    :goto_1e
    invoke-virtual {v10, v4, v2}, Lmk0;->a(IZ)V

    if-eqz v8, :cond_35

    if-nez v15, :cond_35

    const/4 v2, 0x1

    :goto_1f
    const/4 v4, 0x6

    goto :goto_20

    :cond_35
    const/4 v2, 0x0

    goto :goto_1f

    .line 166
    :goto_20
    invoke-virtual {v10, v4, v2}, Lmk0;->a(IZ)V

    if-nez v6, :cond_37

    if-nez v8, :cond_36

    if-eqz v5, :cond_36

    if-eqz v16, :cond_37

    :cond_36
    if-nez v15, :cond_37

    const/4 v2, 0x1

    :goto_21
    const/4 v4, 0x7

    goto :goto_22

    :cond_37
    const/4 v2, 0x0

    goto :goto_21

    .line 167
    :goto_22
    invoke-virtual {v10, v4, v2}, Lmk0;->a(IZ)V

    if-eqz v9, :cond_38

    if-nez v15, :cond_38

    const/4 v2, 0x1

    :goto_23
    const/16 v4, 0x8

    goto :goto_24

    :cond_38
    const/4 v2, 0x0

    goto :goto_23

    .line 168
    :goto_24
    invoke-virtual {v10, v4, v2}, Lmk0;->a(IZ)V

    if-nez v6, :cond_3a

    if-nez v9, :cond_39

    if-eqz v5, :cond_3a

    if-eqz v7, :cond_3a

    :cond_39
    if-nez v15, :cond_3a

    const/4 v7, 0x1

    :goto_25
    const/16 v2, 0x9

    goto :goto_26

    :cond_3a
    const/4 v7, 0x0

    goto :goto_25

    .line 169
    :goto_26
    invoke-virtual {v10, v2, v7}, Lmk0;->a(IZ)V

    const/16 v2, 0xa

    .line 170
    invoke-virtual {v10, v2, v11}, Lmk0;->a(IZ)V

    if-eqz v16, :cond_3b

    if-nez v15, :cond_3b

    const/4 v7, 0x1

    :goto_27
    const/16 v2, 0xb

    goto :goto_28

    :cond_3b
    const/4 v7, 0x0

    goto :goto_27

    .line 171
    :goto_28
    invoke-virtual {v10, v2, v7}, Lmk0;->a(IZ)V

    if-eqz v16, :cond_3c

    if-nez v15, :cond_3c

    const/4 v6, 0x1

    :goto_29
    const/16 v2, 0xc

    goto :goto_2a

    :cond_3c
    const/4 v6, 0x0

    goto :goto_29

    .line 172
    :goto_2a
    invoke-virtual {v10, v2, v6}, Lmk0;->a(IZ)V

    .line 173
    new-instance v2, Lnk0;

    iget-object v4, v10, Lmk0;->a:Luv;

    invoke-virtual {v4}, Luv;->b()Lvv;

    move-result-object v4

    invoke-direct {v2, v4}, Lnk0;-><init>(Lvv;)V

    .line 174
    iput-object v2, v0, Lqu;->L:Lnk0;

    move-object/from16 v4, v17

    .line 175
    invoke-virtual {v2, v4}, Lnk0;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3d

    .line 176
    iget-object v2, v0, Lqu;->m:Lf80;

    new-instance v4, Lgu;

    invoke-direct {v4, v0}, Lgu;-><init>(Lqu;)V

    const/16 v5, 0xd

    invoke-virtual {v2, v5, v4}, Lf80;->c(ILc80;)V

    .line 177
    :cond_3d
    iget-object v2, v0, Lqu;->m:Lf80;

    invoke-virtual {v2}, Lf80;->b()V

    .line 178
    iget-boolean v2, v3, Ldk0;->p:Z

    iget-boolean v1, v1, Ldk0;->p:Z

    if-eq v2, v1, :cond_3e

    .line 179
    iget-object v0, v0, Lqu;->n:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Llu;

    .line 180
    iget-object v1, v1, Llu;->c:Lqu;

    .line 181
    invoke-virtual {v1}, Lqu;->B()V

    goto :goto_2b

    :cond_3e
    return-void
.end method

.method public final B()V
    .locals 6

    .line 1
    invoke-virtual {p0}, Lqu;->o()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    iget-object v1, p0, Lqu;->z:Lqe;

    .line 6
    .line 7
    iget-object v2, p0, Lqu;->y:Lr31;

    .line 8
    .line 9
    const/4 v3, 0x0

    .line 10
    const/4 v4, 0x1

    .line 11
    if-eq v0, v4, :cond_3

    .line 12
    .line 13
    const/4 v5, 0x2

    .line 14
    if-eq v0, v5, :cond_1

    .line 15
    .line 16
    const/4 v5, 0x3

    .line 17
    if-eq v0, v5, :cond_1

    .line 18
    .line 19
    const/4 p0, 0x4

    .line 20
    if-ne v0, p0, :cond_0

    .line 21
    .line 22
    goto :goto_0

    .line 23
    :cond_0
    invoke-static {}, Lyf0;->n()V

    .line 24
    .line 25
    .line 26
    return-void

    .line 27
    :cond_1
    invoke-virtual {p0}, Lqu;->C()V

    .line 28
    .line 29
    .line 30
    iget-object v0, p0, Lqu;->Y:Ldk0;

    .line 31
    .line 32
    iget-boolean v0, v0, Ldk0;->p:Z

    .line 33
    .line 34
    invoke-virtual {p0}, Lqu;->n()Z

    .line 35
    .line 36
    .line 37
    move-result v5

    .line 38
    if-eqz v5, :cond_2

    .line 39
    .line 40
    if-nez v0, :cond_2

    .line 41
    .line 42
    move v3, v4

    .line 43
    :cond_2
    invoke-virtual {v2, v3}, Lr31;->b(Z)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {p0}, Lqu;->n()Z

    .line 47
    .line 48
    .line 49
    move-result p0

    .line 50
    invoke-virtual {v1, p0}, Lqe;->k(Z)V

    .line 51
    .line 52
    .line 53
    return-void

    .line 54
    :cond_3
    :goto_0
    invoke-virtual {v2, v3}, Lr31;->b(Z)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {v1, v3}, Lqe;->k(Z)V

    .line 58
    .line 59
    .line 60
    return-void
.end method

.method public final C()V
    .locals 4

    .line 1
    iget-object v0, p0, Lqu;->d:Lxi;

    .line 2
    .line 3
    invoke-virtual {v0}, Lxi;->a()V

    .line 4
    .line 5
    .line 6
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    iget-object v1, p0, Lqu;->s:Landroid/os/Looper;

    .line 11
    .line 12
    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    .line 13
    .line 14
    .line 15
    move-result-object v2

    .line 16
    if-eq v0, v2, :cond_2

    .line 17
    .line 18
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    invoke-virtual {v0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    sget-object v2, Lb11;->a:Ljava/lang/String;

    .line 35
    .line 36
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 37
    .line 38
    new-instance v2, Ljava/lang/StringBuilder;

    .line 39
    .line 40
    const-string v3, "Player is accessed on the wrong thread.\nCurrent thread: \'"

    .line 41
    .line 42
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    const-string v0, "\'\nExpected thread: \'"

    .line 49
    .line 50
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    .line 55
    .line 56
    const-string v0, "\'\nSee https://developer.android.com/guide/topics/media/issues/player-accessed-on-wrong-thread"

    .line 57
    .line 58
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v0

    .line 65
    iget-boolean v1, p0, Lqu;->T:Z

    .line 66
    .line 67
    if-nez v1, :cond_1

    .line 68
    .line 69
    iget-boolean v1, p0, Lqu;->U:Z

    .line 70
    .line 71
    if-eqz v1, :cond_0

    .line 72
    .line 73
    const/4 v1, 0x0

    .line 74
    goto :goto_0

    .line 75
    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 76
    .line 77
    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    .line 78
    .line 79
    .line 80
    :goto_0
    const-string v2, "ExoPlayerImpl"

    .line 81
    .line 82
    invoke-static {v2, v0, v1}, Lou1;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 83
    .line 84
    .line 85
    const/4 v0, 0x1

    .line 86
    iput-boolean v0, p0, Lqu;->U:Z

    .line 87
    .line 88
    return-void

    .line 89
    :cond_1
    invoke-static {v0}, Loy;->i(Ljava/lang/String;)V

    .line 90
    .line 91
    .line 92
    :cond_2
    return-void
.end method

.method public final b()Led0;
    .locals 5

    .line 1
    invoke-virtual {p0}, Lqu;->k()Lzx0;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, Lzx0;->p()Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    iget-object p0, p0, Lqu;->X:Led0;

    .line 12
    .line 13
    return-object p0

    .line 14
    :cond_0
    invoke-virtual {p0}, Lqu;->g()I

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    iget-object v2, p0, Lqu;->a:Lyx0;

    .line 19
    .line 20
    const-wide/16 v3, 0x0

    .line 21
    .line 22
    invoke-virtual {v0, v1, v2, v3, v4}, Lzx0;->m(ILyx0;J)Lyx0;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    iget-object v0, v0, Lyx0;->b:Lzc0;

    .line 27
    .line 28
    iget-object p0, p0, Lqu;->X:Led0;

    .line 29
    .line 30
    invoke-virtual {p0}, Led0;->a()Ldd0;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    iget-object v0, v0, Lzc0;->d:Led0;

    .line 35
    .line 36
    if-nez v0, :cond_1

    .line 37
    .line 38
    goto/16 :goto_1

    .line 39
    .line 40
    :cond_1
    iget-object v1, v0, Led0;->z:Lv40;

    .line 41
    .line 42
    iget-object v2, v0, Led0;->e:[B

    .line 43
    .line 44
    iget-object v3, v0, Led0;->a:Ljava/lang/CharSequence;

    .line 45
    .line 46
    if-eqz v3, :cond_2

    .line 47
    .line 48
    iput-object v3, p0, Ldd0;->a:Ljava/lang/CharSequence;

    .line 49
    .line 50
    :cond_2
    iget-object v3, v0, Led0;->b:Ljava/lang/CharSequence;

    .line 51
    .line 52
    if-eqz v3, :cond_3

    .line 53
    .line 54
    iput-object v3, p0, Ldd0;->b:Ljava/lang/CharSequence;

    .line 55
    .line 56
    :cond_3
    iget-object v3, v0, Led0;->c:Ljava/lang/CharSequence;

    .line 57
    .line 58
    if-eqz v3, :cond_4

    .line 59
    .line 60
    iput-object v3, p0, Ldd0;->c:Ljava/lang/CharSequence;

    .line 61
    .line 62
    :cond_4
    iget-object v3, v0, Led0;->d:Ljava/lang/CharSequence;

    .line 63
    .line 64
    if-eqz v3, :cond_5

    .line 65
    .line 66
    iput-object v3, p0, Ldd0;->d:Ljava/lang/CharSequence;

    .line 67
    .line 68
    :cond_5
    if-eqz v2, :cond_7

    .line 69
    .line 70
    iget-object v3, v0, Led0;->f:Ljava/lang/Integer;

    .line 71
    .line 72
    if-nez v2, :cond_6

    .line 73
    .line 74
    const/4 v2, 0x0

    .line 75
    goto :goto_0

    .line 76
    :cond_6
    invoke-virtual {v2}, [B->clone()Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object v2

    .line 80
    check-cast v2, [B

    .line 81
    .line 82
    :goto_0
    iput-object v2, p0, Ldd0;->e:[B

    .line 83
    .line 84
    iput-object v3, p0, Ldd0;->f:Ljava/lang/Integer;

    .line 85
    .line 86
    sget-object v2, Led0;->A:Led0;

    .line 87
    .line 88
    :cond_7
    iget-object v2, v0, Led0;->g:Ljava/lang/Integer;

    .line 89
    .line 90
    if-eqz v2, :cond_8

    .line 91
    .line 92
    iput-object v2, p0, Ldd0;->g:Ljava/lang/Integer;

    .line 93
    .line 94
    :cond_8
    iget-object v2, v0, Led0;->h:Ljava/lang/Integer;

    .line 95
    .line 96
    if-eqz v2, :cond_9

    .line 97
    .line 98
    iput-object v2, p0, Ldd0;->h:Ljava/lang/Integer;

    .line 99
    .line 100
    :cond_9
    iget-object v2, v0, Led0;->i:Ljava/lang/Integer;

    .line 101
    .line 102
    if-eqz v2, :cond_a

    .line 103
    .line 104
    iput-object v2, p0, Ldd0;->i:Ljava/lang/Integer;

    .line 105
    .line 106
    :cond_a
    iget-object v2, v0, Led0;->j:Ljava/lang/Boolean;

    .line 107
    .line 108
    if-eqz v2, :cond_b

    .line 109
    .line 110
    iput-object v2, p0, Ldd0;->j:Ljava/lang/Boolean;

    .line 111
    .line 112
    :cond_b
    iget-object v2, v0, Led0;->k:Ljava/lang/Integer;

    .line 113
    .line 114
    if-eqz v2, :cond_c

    .line 115
    .line 116
    iput-object v2, p0, Ldd0;->k:Ljava/lang/Integer;

    .line 117
    .line 118
    :cond_c
    iget-object v2, v0, Led0;->l:Ljava/lang/Integer;

    .line 119
    .line 120
    if-eqz v2, :cond_d

    .line 121
    .line 122
    iput-object v2, p0, Ldd0;->k:Ljava/lang/Integer;

    .line 123
    .line 124
    :cond_d
    iget-object v2, v0, Led0;->m:Ljava/lang/Integer;

    .line 125
    .line 126
    if-eqz v2, :cond_e

    .line 127
    .line 128
    iput-object v2, p0, Ldd0;->l:Ljava/lang/Integer;

    .line 129
    .line 130
    :cond_e
    iget-object v2, v0, Led0;->n:Ljava/lang/Integer;

    .line 131
    .line 132
    if-eqz v2, :cond_f

    .line 133
    .line 134
    iput-object v2, p0, Ldd0;->m:Ljava/lang/Integer;

    .line 135
    .line 136
    :cond_f
    iget-object v2, v0, Led0;->o:Ljava/lang/Integer;

    .line 137
    .line 138
    if-eqz v2, :cond_10

    .line 139
    .line 140
    iput-object v2, p0, Ldd0;->n:Ljava/lang/Integer;

    .line 141
    .line 142
    :cond_10
    iget-object v2, v0, Led0;->p:Ljava/lang/Integer;

    .line 143
    .line 144
    if-eqz v2, :cond_11

    .line 145
    .line 146
    iput-object v2, p0, Ldd0;->o:Ljava/lang/Integer;

    .line 147
    .line 148
    :cond_11
    iget-object v2, v0, Led0;->q:Ljava/lang/Integer;

    .line 149
    .line 150
    if-eqz v2, :cond_12

    .line 151
    .line 152
    iput-object v2, p0, Ldd0;->p:Ljava/lang/Integer;

    .line 153
    .line 154
    :cond_12
    iget-object v2, v0, Led0;->r:Ljava/lang/CharSequence;

    .line 155
    .line 156
    if-eqz v2, :cond_13

    .line 157
    .line 158
    iput-object v2, p0, Ldd0;->q:Ljava/lang/CharSequence;

    .line 159
    .line 160
    :cond_13
    iget-object v2, v0, Led0;->s:Ljava/lang/CharSequence;

    .line 161
    .line 162
    if-eqz v2, :cond_14

    .line 163
    .line 164
    iput-object v2, p0, Ldd0;->r:Ljava/lang/CharSequence;

    .line 165
    .line 166
    :cond_14
    iget-object v2, v0, Led0;->t:Ljava/lang/CharSequence;

    .line 167
    .line 168
    if-eqz v2, :cond_15

    .line 169
    .line 170
    iput-object v2, p0, Ldd0;->s:Ljava/lang/CharSequence;

    .line 171
    .line 172
    :cond_15
    iget-object v2, v0, Led0;->u:Ljava/lang/CharSequence;

    .line 173
    .line 174
    if-eqz v2, :cond_16

    .line 175
    .line 176
    iput-object v2, p0, Ldd0;->t:Ljava/lang/CharSequence;

    .line 177
    .line 178
    :cond_16
    iget-object v2, v0, Led0;->v:Ljava/lang/Integer;

    .line 179
    .line 180
    if-eqz v2, :cond_17

    .line 181
    .line 182
    iput-object v2, p0, Ldd0;->u:Ljava/lang/Integer;

    .line 183
    .line 184
    :cond_17
    iget-object v2, v0, Led0;->w:Ljava/lang/Integer;

    .line 185
    .line 186
    if-eqz v2, :cond_18

    .line 187
    .line 188
    iput-object v2, p0, Ldd0;->v:Ljava/lang/Integer;

    .line 189
    .line 190
    :cond_18
    iget-object v2, v0, Led0;->x:Ljava/lang/CharSequence;

    .line 191
    .line 192
    if-eqz v2, :cond_19

    .line 193
    .line 194
    iput-object v2, p0, Ldd0;->w:Ljava/lang/CharSequence;

    .line 195
    .line 196
    :cond_19
    iget-object v0, v0, Led0;->y:Ljava/lang/Integer;

    .line 197
    .line 198
    if-eqz v0, :cond_1a

    .line 199
    .line 200
    iput-object v0, p0, Ldd0;->x:Ljava/lang/Integer;

    .line 201
    .line 202
    :cond_1a
    invoke-virtual {v1}, Ljava/util/AbstractCollection;->isEmpty()Z

    .line 203
    .line 204
    .line 205
    move-result v0

    .line 206
    if-nez v0, :cond_1b

    .line 207
    .line 208
    invoke-static {v1}, Lv40;->j(Ljava/util/Collection;)Lv40;

    .line 209
    .line 210
    .line 211
    move-result-object v0

    .line 212
    iput-object v0, p0, Ldd0;->y:Lv40;

    .line 213
    .line 214
    :cond_1b
    :goto_1
    new-instance v0, Led0;

    .line 215
    .line 216
    invoke-direct {v0, p0}, Led0;-><init>(Ldd0;)V

    .line 217
    .line 218
    .line 219
    return-object v0
.end method

.method public final c()J
    .locals 5

    .line 1
    invoke-virtual {p0}, Lqu;->C()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lqu;->q()Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-eqz v0, :cond_1

    .line 9
    .line 10
    iget-object v0, p0, Lqu;->Y:Ldk0;

    .line 11
    .line 12
    iget-object v1, v0, Ldk0;->k:Lmd0;

    .line 13
    .line 14
    iget-object v0, v0, Ldk0;->b:Lmd0;

    .line 15
    .line 16
    invoke-virtual {v1, v0}, Lmd0;->equals(Ljava/lang/Object;)Z

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    if-eqz v0, :cond_0

    .line 21
    .line 22
    iget-object p0, p0, Lqu;->Y:Ldk0;

    .line 23
    .line 24
    iget-wide v0, p0, Ldk0;->q:J

    .line 25
    .line 26
    invoke-static {v0, v1}, Lb11;->T(J)J

    .line 27
    .line 28
    .line 29
    move-result-wide v0

    .line 30
    return-wide v0

    .line 31
    :cond_0
    invoke-virtual {p0}, Lqu;->m()J

    .line 32
    .line 33
    .line 34
    move-result-wide v0

    .line 35
    return-wide v0

    .line 36
    :cond_1
    invoke-virtual {p0}, Lqu;->C()V

    .line 37
    .line 38
    .line 39
    iget-object v0, p0, Lqu;->Y:Ldk0;

    .line 40
    .line 41
    iget-object v0, v0, Ldk0;->a:Lzx0;

    .line 42
    .line 43
    invoke-virtual {v0}, Lzx0;->p()Z

    .line 44
    .line 45
    .line 46
    move-result v0

    .line 47
    if-eqz v0, :cond_2

    .line 48
    .line 49
    iget-wide v0, p0, Lqu;->a0:J

    .line 50
    .line 51
    return-wide v0

    .line 52
    :cond_2
    iget-object v0, p0, Lqu;->Y:Ldk0;

    .line 53
    .line 54
    iget-object v1, v0, Ldk0;->k:Lmd0;

    .line 55
    .line 56
    iget-wide v1, v1, Lmd0;->d:J

    .line 57
    .line 58
    iget-object v3, v0, Ldk0;->b:Lmd0;

    .line 59
    .line 60
    iget-wide v3, v3, Lmd0;->d:J

    .line 61
    .line 62
    cmp-long v1, v1, v3

    .line 63
    .line 64
    const-wide/16 v2, 0x0

    .line 65
    .line 66
    if-eqz v1, :cond_3

    .line 67
    .line 68
    iget-object v0, v0, Ldk0;->a:Lzx0;

    .line 69
    .line 70
    invoke-virtual {p0}, Lqu;->g()I

    .line 71
    .line 72
    .line 73
    move-result v1

    .line 74
    iget-object p0, p0, Lqu;->a:Lyx0;

    .line 75
    .line 76
    invoke-virtual {v0, v1, p0, v2, v3}, Lzx0;->m(ILyx0;J)Lyx0;

    .line 77
    .line 78
    .line 79
    move-result-object p0

    .line 80
    iget-wide v0, p0, Lyx0;->l:J

    .line 81
    .line 82
    invoke-static {v0, v1}, Lb11;->T(J)J

    .line 83
    .line 84
    .line 85
    move-result-wide v0

    .line 86
    return-wide v0

    .line 87
    :cond_3
    iget-wide v0, v0, Ldk0;->q:J

    .line 88
    .line 89
    iget-object v4, p0, Lqu;->Y:Ldk0;

    .line 90
    .line 91
    iget-object v4, v4, Ldk0;->k:Lmd0;

    .line 92
    .line 93
    invoke-virtual {v4}, Lmd0;->c()Z

    .line 94
    .line 95
    .line 96
    move-result v4

    .line 97
    if-eqz v4, :cond_4

    .line 98
    .line 99
    iget-object v0, p0, Lqu;->Y:Ldk0;

    .line 100
    .line 101
    iget-object v1, v0, Ldk0;->a:Lzx0;

    .line 102
    .line 103
    iget-object v0, v0, Ldk0;->k:Lmd0;

    .line 104
    .line 105
    iget-object v0, v0, Lmd0;->a:Ljava/lang/Object;

    .line 106
    .line 107
    iget-object v4, p0, Lqu;->o:Lxx0;

    .line 108
    .line 109
    invoke-virtual {v1, v0, v4}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 110
    .line 111
    .line 112
    move-result-object v0

    .line 113
    iget-object v1, p0, Lqu;->Y:Ldk0;

    .line 114
    .line 115
    iget-object v1, v1, Ldk0;->k:Lmd0;

    .line 116
    .line 117
    iget v1, v1, Lmd0;->b:I

    .line 118
    .line 119
    invoke-virtual {v0, v1}, Lxx0;->d(I)J

    .line 120
    .line 121
    .line 122
    goto :goto_0

    .line 123
    :cond_4
    move-wide v2, v0

    .line 124
    :goto_0
    iget-object v0, p0, Lqu;->Y:Ldk0;

    .line 125
    .line 126
    iget-object v1, v0, Ldk0;->a:Lzx0;

    .line 127
    .line 128
    iget-object v0, v0, Ldk0;->k:Lmd0;

    .line 129
    .line 130
    iget-object v0, v0, Lmd0;->a:Ljava/lang/Object;

    .line 131
    .line 132
    iget-object p0, p0, Lqu;->o:Lxx0;

    .line 133
    .line 134
    invoke-virtual {v1, v0, p0}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 135
    .line 136
    .line 137
    iget-wide v0, p0, Lxx0;->e:J

    .line 138
    .line 139
    add-long/2addr v2, v0

    .line 140
    invoke-static {v2, v3}, Lb11;->T(J)J

    .line 141
    .line 142
    .line 143
    move-result-wide v0

    .line 144
    return-wide v0
.end method

.method public final d(Ldk0;)J
    .locals 7

    .line 1
    iget-object v0, p1, Ldk0;->b:Lmd0;

    .line 2
    .line 3
    iget-wide v1, p1, Ldk0;->c:J

    .line 4
    .line 5
    iget-object v3, p1, Ldk0;->a:Lzx0;

    .line 6
    .line 7
    invoke-virtual {v0}, Lmd0;->c()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_1

    .line 12
    .line 13
    iget-object v0, p1, Ldk0;->b:Lmd0;

    .line 14
    .line 15
    iget-object v0, v0, Lmd0;->a:Ljava/lang/Object;

    .line 16
    .line 17
    iget-object v4, p0, Lqu;->o:Lxx0;

    .line 18
    .line 19
    invoke-virtual {v3, v0, v4}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 20
    .line 21
    .line 22
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    cmp-long v0, v1, v5

    .line 28
    .line 29
    if-nez v0, :cond_0

    .line 30
    .line 31
    invoke-virtual {p0, p1}, Lqu;->l(Ldk0;)I

    .line 32
    .line 33
    .line 34
    move-result p1

    .line 35
    iget-object p0, p0, Lqu;->a:Lyx0;

    .line 36
    .line 37
    const-wide/16 v0, 0x0

    .line 38
    .line 39
    invoke-virtual {v3, p1, p0, v0, v1}, Lzx0;->m(ILyx0;J)Lyx0;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    iget-wide p0, p0, Lyx0;->k:J

    .line 44
    .line 45
    invoke-static {p0, p1}, Lb11;->T(J)J

    .line 46
    .line 47
    .line 48
    move-result-wide p0

    .line 49
    return-wide p0

    .line 50
    :cond_0
    iget-wide p0, v4, Lxx0;->e:J

    .line 51
    .line 52
    invoke-static {p0, p1}, Lb11;->T(J)J

    .line 53
    .line 54
    .line 55
    move-result-wide p0

    .line 56
    invoke-static {v1, v2}, Lb11;->T(J)J

    .line 57
    .line 58
    .line 59
    move-result-wide v0

    .line 60
    add-long/2addr v0, p0

    .line 61
    return-wide v0

    .line 62
    :cond_1
    invoke-virtual {p0, p1}, Lqu;->j(Ldk0;)J

    .line 63
    .line 64
    .line 65
    move-result-wide p0

    .line 66
    invoke-static {p0, p1}, Lb11;->T(J)J

    .line 67
    .line 68
    .line 69
    move-result-wide p0

    .line 70
    return-wide p0
.end method

.method public final e()I
    .locals 1

    .line 1
    invoke-virtual {p0}, Lqu;->C()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lqu;->q()Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    iget-object p0, p0, Lqu;->Y:Ldk0;

    .line 11
    .line 12
    iget-object p0, p0, Ldk0;->b:Lmd0;

    .line 13
    .line 14
    iget p0, p0, Lmd0;->b:I

    .line 15
    .line 16
    return p0

    .line 17
    :cond_0
    const/4 p0, -0x1

    .line 18
    return p0
.end method

.method public final f()I
    .locals 1

    .line 1
    invoke-virtual {p0}, Lqu;->C()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lqu;->q()Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    iget-object p0, p0, Lqu;->Y:Ldk0;

    .line 11
    .line 12
    iget-object p0, p0, Ldk0;->b:Lmd0;

    .line 13
    .line 14
    iget p0, p0, Lmd0;->c:I

    .line 15
    .line 16
    return p0

    .line 17
    :cond_0
    const/4 p0, -0x1

    .line 18
    return p0
.end method

.method public final g()I
    .locals 1

    .line 1
    invoke-virtual {p0}, Lqu;->C()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lqu;->Y:Ldk0;

    .line 5
    .line 6
    invoke-virtual {p0, v0}, Lqu;->l(Ldk0;)I

    .line 7
    .line 8
    .line 9
    move-result p0

    .line 10
    const/4 v0, -0x1

    .line 11
    if-ne p0, v0, :cond_0

    .line 12
    .line 13
    const/4 p0, 0x0

    .line 14
    :cond_0
    return p0
.end method

.method public final h()I
    .locals 1

    .line 1
    invoke-virtual {p0}, Lqu;->C()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lqu;->Y:Ldk0;

    .line 5
    .line 6
    iget-object v0, v0, Ldk0;->a:Lzx0;

    .line 7
    .line 8
    invoke-virtual {v0}, Lzx0;->p()Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    if-eqz v0, :cond_1

    .line 13
    .line 14
    iget p0, p0, Lqu;->Z:I

    .line 15
    .line 16
    const/4 v0, -0x1

    .line 17
    if-ne p0, v0, :cond_0

    .line 18
    .line 19
    const/4 p0, 0x0

    .line 20
    :cond_0
    return p0

    .line 21
    :cond_1
    iget-object p0, p0, Lqu;->Y:Ldk0;

    .line 22
    .line 23
    iget-object v0, p0, Ldk0;->a:Lzx0;

    .line 24
    .line 25
    iget-object p0, p0, Ldk0;->b:Lmd0;

    .line 26
    .line 27
    iget-object p0, p0, Lmd0;->a:Ljava/lang/Object;

    .line 28
    .line 29
    invoke-virtual {v0, p0}, Lzx0;->b(Ljava/lang/Object;)I

    .line 30
    .line 31
    .line 32
    move-result p0

    .line 33
    return p0
.end method

.method public final i()J
    .locals 2

    .line 1
    invoke-virtual {p0}, Lqu;->C()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lqu;->Y:Ldk0;

    .line 5
    .line 6
    invoke-virtual {p0, v0}, Lqu;->j(Ldk0;)J

    .line 7
    .line 8
    .line 9
    move-result-wide v0

    .line 10
    invoke-static {v0, v1}, Lb11;->T(J)J

    .line 11
    .line 12
    .line 13
    move-result-wide v0

    .line 14
    return-wide v0
.end method

.method public final j(Ldk0;)J
    .locals 3

    .line 1
    iget-object v0, p1, Ldk0;->a:Lzx0;

    .line 2
    .line 3
    invoke-virtual {v0}, Lzx0;->p()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    iget-wide p0, p0, Lqu;->a0:J

    .line 10
    .line 11
    invoke-static {p0, p1}, Lb11;->I(J)J

    .line 12
    .line 13
    .line 14
    move-result-wide p0

    .line 15
    return-wide p0

    .line 16
    :cond_0
    iget-boolean v0, p1, Ldk0;->p:Z

    .line 17
    .line 18
    if-eqz v0, :cond_1

    .line 19
    .line 20
    invoke-virtual {p1}, Ldk0;->k()J

    .line 21
    .line 22
    .line 23
    move-result-wide v0

    .line 24
    goto :goto_0

    .line 25
    :cond_1
    iget-wide v0, p1, Ldk0;->s:J

    .line 26
    .line 27
    :goto_0
    iget-object v2, p1, Ldk0;->b:Lmd0;

    .line 28
    .line 29
    invoke-virtual {v2}, Lmd0;->c()Z

    .line 30
    .line 31
    .line 32
    move-result v2

    .line 33
    if-eqz v2, :cond_2

    .line 34
    .line 35
    return-wide v0

    .line 36
    :cond_2
    iget-object v2, p1, Ldk0;->a:Lzx0;

    .line 37
    .line 38
    iget-object p1, p1, Ldk0;->b:Lmd0;

    .line 39
    .line 40
    iget-object p1, p1, Lmd0;->a:Ljava/lang/Object;

    .line 41
    .line 42
    iget-object p0, p0, Lqu;->o:Lxx0;

    .line 43
    .line 44
    invoke-virtual {v2, p1, p0}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 45
    .line 46
    .line 47
    iget-wide p0, p0, Lxx0;->e:J

    .line 48
    .line 49
    add-long/2addr v0, p0

    .line 50
    return-wide v0
.end method

.method public final k()Lzx0;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lqu;->C()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lqu;->Y:Ldk0;

    .line 5
    .line 6
    iget-object p0, p0, Ldk0;->a:Lzx0;

    .line 7
    .line 8
    return-object p0
.end method

.method public final l(Ldk0;)I
    .locals 1

    .line 1
    iget-object v0, p1, Ldk0;->a:Lzx0;

    .line 2
    .line 3
    invoke-virtual {v0}, Lzx0;->p()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    iget p0, p0, Lqu;->Z:I

    .line 10
    .line 11
    return p0

    .line 12
    :cond_0
    iget-object v0, p1, Ldk0;->a:Lzx0;

    .line 13
    .line 14
    iget-object p1, p1, Ldk0;->b:Lmd0;

    .line 15
    .line 16
    iget-object p1, p1, Lmd0;->a:Ljava/lang/Object;

    .line 17
    .line 18
    iget-object p0, p0, Lqu;->o:Lxx0;

    .line 19
    .line 20
    invoke-virtual {v0, p1, p0}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    iget p0, p0, Lxx0;->c:I

    .line 25
    .line 26
    return p0
.end method

.method public final m()J
    .locals 4

    .line 1
    invoke-virtual {p0}, Lqu;->C()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lqu;->q()Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    iget-object v0, p0, Lqu;->Y:Ldk0;

    .line 11
    .line 12
    iget-object v1, v0, Ldk0;->b:Lmd0;

    .line 13
    .line 14
    iget-object v0, v0, Ldk0;->a:Lzx0;

    .line 15
    .line 16
    iget-object v2, v1, Lmd0;->a:Ljava/lang/Object;

    .line 17
    .line 18
    iget-object p0, p0, Lqu;->o:Lxx0;

    .line 19
    .line 20
    invoke-virtual {v0, v2, p0}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 21
    .line 22
    .line 23
    iget v0, v1, Lmd0;->b:I

    .line 24
    .line 25
    iget v1, v1, Lmd0;->c:I

    .line 26
    .line 27
    invoke-virtual {p0, v0, v1}, Lxx0;->a(II)J

    .line 28
    .line 29
    .line 30
    move-result-wide v0

    .line 31
    invoke-static {v0, v1}, Lb11;->T(J)J

    .line 32
    .line 33
    .line 34
    move-result-wide v0

    .line 35
    return-wide v0

    .line 36
    :cond_0
    invoke-virtual {p0}, Lqu;->k()Lzx0;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    invoke-virtual {v0}, Lzx0;->p()Z

    .line 41
    .line 42
    .line 43
    move-result v1

    .line 44
    if-eqz v1, :cond_1

    .line 45
    .line 46
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 47
    .line 48
    .line 49
    .line 50
    .line 51
    return-wide v0

    .line 52
    :cond_1
    invoke-virtual {p0}, Lqu;->g()I

    .line 53
    .line 54
    .line 55
    move-result v1

    .line 56
    iget-object p0, p0, Lqu;->a:Lyx0;

    .line 57
    .line 58
    const-wide/16 v2, 0x0

    .line 59
    .line 60
    invoke-virtual {v0, v1, p0, v2, v3}, Lzx0;->m(ILyx0;J)Lyx0;

    .line 61
    .line 62
    .line 63
    move-result-object p0

    .line 64
    iget-wide v0, p0, Lyx0;->l:J

    .line 65
    .line 66
    invoke-static {v0, v1}, Lb11;->T(J)J

    .line 67
    .line 68
    .line 69
    move-result-wide v0

    .line 70
    return-wide v0
.end method

.method public final n()Z
    .locals 0

    .line 1
    invoke-virtual {p0}, Lqu;->C()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lqu;->Y:Ldk0;

    .line 5
    .line 6
    iget-boolean p0, p0, Ldk0;->l:Z

    .line 7
    .line 8
    return p0
.end method

.method public final o()I
    .locals 0

    .line 1
    invoke-virtual {p0}, Lqu;->C()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lqu;->Y:Ldk0;

    .line 5
    .line 6
    iget p0, p0, Ldk0;->e:I

    .line 7
    .line 8
    return p0
.end method

.method public final q()Z
    .locals 0

    .line 1
    invoke-virtual {p0}, Lqu;->C()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lqu;->Y:Ldk0;

    .line 5
    .line 6
    iget-object p0, p0, Ldk0;->b:Lmd0;

    .line 7
    .line 8
    invoke-virtual {p0}, Lmd0;->c()Z

    .line 9
    .line 10
    .line 11
    move-result p0

    .line 12
    return p0
.end method

.method public final s(Ldk0;Lzx0;Landroid/util/Pair;)Ldk0;
    .locals 22

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    move-object/from16 v2, p3

    .line 6
    .line 7
    invoke-virtual {v1}, Lzx0;->p()Z

    .line 8
    .line 9
    .line 10
    move-result v3

    .line 11
    const/4 v4, 0x0

    .line 12
    const/4 v5, 0x1

    .line 13
    if-nez v3, :cond_1

    .line 14
    .line 15
    if-eqz v2, :cond_0

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_0
    move v3, v4

    .line 19
    goto :goto_1

    .line 20
    :cond_1
    :goto_0
    move v3, v5

    .line 21
    :goto_1
    invoke-static {v3}, Lza2;->f(Z)V

    .line 22
    .line 23
    .line 24
    move-object/from16 v3, p1

    .line 25
    .line 26
    iget-object v6, v3, Ldk0;->a:Lzx0;

    .line 27
    .line 28
    invoke-virtual/range {p0 .. p1}, Lqu;->d(Ldk0;)J

    .line 29
    .line 30
    .line 31
    move-result-wide v7

    .line 32
    invoke-virtual/range {p1 .. p2}, Ldk0;->i(Lzx0;)Ldk0;

    .line 33
    .line 34
    .line 35
    move-result-object v9

    .line 36
    invoke-virtual {v1}, Lzx0;->p()Z

    .line 37
    .line 38
    .line 39
    move-result v3

    .line 40
    if-eqz v3, :cond_2

    .line 41
    .line 42
    sget-object v10, Ldk0;->u:Lmd0;

    .line 43
    .line 44
    iget-wide v1, v0, Lqu;->a0:J

    .line 45
    .line 46
    invoke-static {v1, v2}, Lb11;->I(J)J

    .line 47
    .line 48
    .line 49
    move-result-wide v11

    .line 50
    sget-object v19, Lzy0;->d:Lzy0;

    .line 51
    .line 52
    iget-object v0, v0, Lqu;->b:Lgz0;

    .line 53
    .line 54
    sget-object v21, Lzn0;->m:Lzn0;

    .line 55
    .line 56
    const-wide/16 v17, 0x0

    .line 57
    .line 58
    move-wide v13, v11

    .line 59
    move-wide v15, v11

    .line 60
    move-object/from16 v20, v0

    .line 61
    .line 62
    invoke-virtual/range {v9 .. v21}, Ldk0;->d(Lmd0;JJJJLzy0;Lgz0;Ljava/util/List;)Ldk0;

    .line 63
    .line 64
    .line 65
    move-result-object v0

    .line 66
    invoke-virtual {v0, v10}, Ldk0;->c(Lmd0;)Ldk0;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    iget-wide v1, v0, Ldk0;->s:J

    .line 71
    .line 72
    iput-wide v1, v0, Ldk0;->q:J

    .line 73
    .line 74
    return-object v0

    .line 75
    :cond_2
    iget-object v3, v9, Ldk0;->b:Lmd0;

    .line 76
    .line 77
    iget-object v3, v3, Lmd0;->a:Ljava/lang/Object;

    .line 78
    .line 79
    iget-object v10, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 80
    .line 81
    invoke-virtual {v3, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 82
    .line 83
    .line 84
    move-result v10

    .line 85
    if-nez v10, :cond_3

    .line 86
    .line 87
    new-instance v11, Lmd0;

    .line 88
    .line 89
    iget-object v12, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 90
    .line 91
    invoke-direct {v11, v12}, Lmd0;-><init>(Ljava/lang/Object;)V

    .line 92
    .line 93
    .line 94
    goto :goto_2

    .line 95
    :cond_3
    iget-object v11, v9, Ldk0;->b:Lmd0;

    .line 96
    .line 97
    :goto_2
    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 98
    .line 99
    check-cast v2, Ljava/lang/Long;

    .line 100
    .line 101
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    .line 102
    .line 103
    .line 104
    move-result-wide v12

    .line 105
    invoke-static {v7, v8}, Lb11;->I(J)J

    .line 106
    .line 107
    .line 108
    move-result-wide v7

    .line 109
    invoke-virtual {v6}, Lzx0;->p()Z

    .line 110
    .line 111
    .line 112
    move-result v2

    .line 113
    if-nez v2, :cond_4

    .line 114
    .line 115
    iget-object v2, v0, Lqu;->o:Lxx0;

    .line 116
    .line 117
    invoke-virtual {v6, v3, v2}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 118
    .line 119
    .line 120
    move-result-object v2

    .line 121
    iget-wide v14, v2, Lxx0;->e:J

    .line 122
    .line 123
    sub-long/2addr v7, v14

    .line 124
    if-eqz v10, :cond_4

    .line 125
    .line 126
    sub-long v14, v7, v12

    .line 127
    .line 128
    const-wide/16 v16, 0x1

    .line 129
    .line 130
    cmp-long v2, v14, v16

    .line 131
    .line 132
    if-nez v2, :cond_4

    .line 133
    .line 134
    iget-object v2, v0, Lqu;->o:Lxx0;

    .line 135
    .line 136
    invoke-virtual {v6, v3, v2}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 137
    .line 138
    .line 139
    move-result-object v2

    .line 140
    iget-wide v2, v2, Lxx0;->d:J

    .line 141
    .line 142
    cmp-long v2, v7, v2

    .line 143
    .line 144
    if-nez v2, :cond_4

    .line 145
    .line 146
    sub-long v7, v7, v16

    .line 147
    .line 148
    :cond_4
    if-eqz v10, :cond_5

    .line 149
    .line 150
    cmp-long v2, v12, v7

    .line 151
    .line 152
    if-gez v2, :cond_6

    .line 153
    .line 154
    :cond_5
    move v1, v10

    .line 155
    move-object v10, v11

    .line 156
    move-wide v11, v12

    .line 157
    goto/16 :goto_6

    .line 158
    .line 159
    :cond_6
    if-nez v2, :cond_a

    .line 160
    .line 161
    iget-object v2, v9, Ldk0;->k:Lmd0;

    .line 162
    .line 163
    iget-object v2, v2, Lmd0;->a:Ljava/lang/Object;

    .line 164
    .line 165
    invoke-virtual {v1, v2}, Lzx0;->b(Ljava/lang/Object;)I

    .line 166
    .line 167
    .line 168
    move-result v2

    .line 169
    const/4 v3, -0x1

    .line 170
    if-eq v2, v3, :cond_8

    .line 171
    .line 172
    iget-object v3, v0, Lqu;->o:Lxx0;

    .line 173
    .line 174
    invoke-virtual {v1, v2, v3, v4}, Lzx0;->f(ILxx0;Z)Lxx0;

    .line 175
    .line 176
    .line 177
    move-result-object v2

    .line 178
    iget v2, v2, Lxx0;->c:I

    .line 179
    .line 180
    iget-object v3, v11, Lmd0;->a:Ljava/lang/Object;

    .line 181
    .line 182
    iget-object v4, v0, Lqu;->o:Lxx0;

    .line 183
    .line 184
    invoke-virtual {v1, v3, v4}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 185
    .line 186
    .line 187
    move-result-object v3

    .line 188
    iget v3, v3, Lxx0;->c:I

    .line 189
    .line 190
    if-eq v2, v3, :cond_7

    .line 191
    .line 192
    goto :goto_3

    .line 193
    :cond_7
    return-object v9

    .line 194
    :cond_8
    :goto_3
    iget-object v2, v11, Lmd0;->a:Ljava/lang/Object;

    .line 195
    .line 196
    iget-object v3, v0, Lqu;->o:Lxx0;

    .line 197
    .line 198
    invoke-virtual {v1, v2, v3}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 199
    .line 200
    .line 201
    invoke-virtual {v11}, Lmd0;->c()Z

    .line 202
    .line 203
    .line 204
    move-result v1

    .line 205
    iget-object v0, v0, Lqu;->o:Lxx0;

    .line 206
    .line 207
    if-eqz v1, :cond_9

    .line 208
    .line 209
    iget v1, v11, Lmd0;->b:I

    .line 210
    .line 211
    iget v2, v11, Lmd0;->c:I

    .line 212
    .line 213
    invoke-virtual {v0, v1, v2}, Lxx0;->a(II)J

    .line 214
    .line 215
    .line 216
    move-result-wide v0

    .line 217
    :goto_4
    move-object v10, v11

    .line 218
    goto :goto_5

    .line 219
    :cond_9
    iget-wide v0, v0, Lxx0;->d:J

    .line 220
    .line 221
    goto :goto_4

    .line 222
    :goto_5
    iget-wide v11, v9, Ldk0;->s:J

    .line 223
    .line 224
    iget-wide v13, v9, Ldk0;->s:J

    .line 225
    .line 226
    iget-wide v2, v9, Ldk0;->d:J

    .line 227
    .line 228
    iget-wide v4, v9, Ldk0;->s:J

    .line 229
    .line 230
    sub-long v17, v0, v4

    .line 231
    .line 232
    iget-object v4, v9, Ldk0;->h:Lzy0;

    .line 233
    .line 234
    iget-object v5, v9, Ldk0;->i:Lgz0;

    .line 235
    .line 236
    iget-object v6, v9, Ldk0;->j:Ljava/util/List;

    .line 237
    .line 238
    move-wide v15, v2

    .line 239
    move-object/from16 v19, v4

    .line 240
    .line 241
    move-object/from16 v20, v5

    .line 242
    .line 243
    move-object/from16 v21, v6

    .line 244
    .line 245
    invoke-virtual/range {v9 .. v21}, Ldk0;->d(Lmd0;JJJJLzy0;Lgz0;Ljava/util/List;)Ldk0;

    .line 246
    .line 247
    .line 248
    move-result-object v2

    .line 249
    invoke-virtual {v2, v10}, Ldk0;->c(Lmd0;)Ldk0;

    .line 250
    .line 251
    .line 252
    move-result-object v2

    .line 253
    iput-wide v0, v2, Ldk0;->q:J

    .line 254
    .line 255
    return-object v2

    .line 256
    :cond_a
    move-object v10, v11

    .line 257
    invoke-virtual {v10}, Lmd0;->c()Z

    .line 258
    .line 259
    .line 260
    move-result v0

    .line 261
    xor-int/2addr v0, v5

    .line 262
    invoke-static {v0}, Lza2;->p(Z)V

    .line 263
    .line 264
    .line 265
    iget-wide v0, v9, Ldk0;->r:J

    .line 266
    .line 267
    sub-long v2, v12, v7

    .line 268
    .line 269
    sub-long/2addr v0, v2

    .line 270
    const-wide/16 v2, 0x0

    .line 271
    .line 272
    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    .line 273
    .line 274
    .line 275
    move-result-wide v17

    .line 276
    iget-wide v0, v9, Ldk0;->q:J

    .line 277
    .line 278
    iget-object v2, v9, Ldk0;->k:Lmd0;

    .line 279
    .line 280
    iget-object v3, v9, Ldk0;->b:Lmd0;

    .line 281
    .line 282
    invoke-virtual {v2, v3}, Lmd0;->equals(Ljava/lang/Object;)Z

    .line 283
    .line 284
    .line 285
    move-result v2

    .line 286
    if-eqz v2, :cond_b

    .line 287
    .line 288
    add-long v0, v12, v17

    .line 289
    .line 290
    :cond_b
    iget-object v2, v9, Ldk0;->h:Lzy0;

    .line 291
    .line 292
    iget-object v3, v9, Ldk0;->i:Lgz0;

    .line 293
    .line 294
    iget-object v4, v9, Ldk0;->j:Ljava/util/List;

    .line 295
    .line 296
    move-wide v11, v12

    .line 297
    move-wide v13, v11

    .line 298
    move-wide v15, v11

    .line 299
    move-object/from16 v19, v2

    .line 300
    .line 301
    move-object/from16 v20, v3

    .line 302
    .line 303
    move-object/from16 v21, v4

    .line 304
    .line 305
    invoke-virtual/range {v9 .. v21}, Ldk0;->d(Lmd0;JJJJLzy0;Lgz0;Ljava/util/List;)Ldk0;

    .line 306
    .line 307
    .line 308
    move-result-object v2

    .line 309
    iput-wide v0, v2, Ldk0;->q:J

    .line 310
    .line 311
    return-object v2

    .line 312
    :goto_6
    invoke-virtual {v10}, Lmd0;->c()Z

    .line 313
    .line 314
    .line 315
    move-result v2

    .line 316
    xor-int/2addr v2, v5

    .line 317
    invoke-static {v2}, Lza2;->p(Z)V

    .line 318
    .line 319
    .line 320
    if-nez v1, :cond_c

    .line 321
    .line 322
    sget-object v2, Lzy0;->d:Lzy0;

    .line 323
    .line 324
    :goto_7
    move-object/from16 v19, v2

    .line 325
    .line 326
    goto :goto_8

    .line 327
    :cond_c
    iget-object v2, v9, Ldk0;->h:Lzy0;

    .line 328
    .line 329
    goto :goto_7

    .line 330
    :goto_8
    if-nez v1, :cond_d

    .line 331
    .line 332
    iget-object v0, v0, Lqu;->b:Lgz0;

    .line 333
    .line 334
    :goto_9
    move-object/from16 v20, v0

    .line 335
    .line 336
    goto :goto_a

    .line 337
    :cond_d
    iget-object v0, v9, Ldk0;->i:Lgz0;

    .line 338
    .line 339
    goto :goto_9

    .line 340
    :goto_a
    if-nez v1, :cond_e

    .line 341
    .line 342
    sget-object v0, Lv40;->j:Ls40;

    .line 343
    .line 344
    sget-object v0, Lzn0;->m:Lzn0;

    .line 345
    .line 346
    :goto_b
    move-object/from16 v21, v0

    .line 347
    .line 348
    goto :goto_c

    .line 349
    :cond_e
    iget-object v0, v9, Ldk0;->j:Ljava/util/List;

    .line 350
    .line 351
    goto :goto_b

    .line 352
    :goto_c
    const-wide/16 v17, 0x0

    .line 353
    .line 354
    move-wide v13, v11

    .line 355
    move-wide v15, v11

    .line 356
    invoke-virtual/range {v9 .. v21}, Ldk0;->d(Lmd0;JJJJLzy0;Lgz0;Ljava/util/List;)Ldk0;

    .line 357
    .line 358
    .line 359
    move-result-object v0

    .line 360
    invoke-virtual {v0, v10}, Ldk0;->c(Lmd0;)Ldk0;

    .line 361
    .line 362
    .line 363
    move-result-object v0

    .line 364
    iput-wide v11, v0, Ldk0;->q:J

    .line 365
    .line 366
    return-object v0
.end method

.method public final t(Lzx0;IJ)Landroid/util/Pair;
    .locals 6

    .line 1
    invoke-virtual {p1}, Lzx0;->p()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const-wide/16 v1, 0x0

    .line 6
    .line 7
    if-eqz v0, :cond_1

    .line 8
    .line 9
    iput p2, p0, Lqu;->Z:I

    .line 10
    .line 11
    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    cmp-long p1, p3, p1

    .line 17
    .line 18
    if-nez p1, :cond_0

    .line 19
    .line 20
    move-wide p3, v1

    .line 21
    :cond_0
    iput-wide p3, p0, Lqu;->a0:J

    .line 22
    .line 23
    const/4 p0, 0x0

    .line 24
    return-object p0

    .line 25
    :cond_1
    const/4 v0, -0x1

    .line 26
    if-eq p2, v0, :cond_3

    .line 27
    .line 28
    invoke-virtual {p1}, Lzx0;->o()I

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    if-lt p2, v0, :cond_2

    .line 33
    .line 34
    goto :goto_1

    .line 35
    :cond_2
    :goto_0
    move v3, p2

    .line 36
    goto :goto_2

    .line 37
    :cond_3
    :goto_1
    const/4 p2, 0x0

    .line 38
    invoke-virtual {p1, p2}, Lzx0;->a(Z)I

    .line 39
    .line 40
    .line 41
    move-result p2

    .line 42
    iget-object p3, p0, Lqu;->a:Lyx0;

    .line 43
    .line 44
    invoke-virtual {p1, p2, p3, v1, v2}, Lzx0;->m(ILyx0;J)Lyx0;

    .line 45
    .line 46
    .line 47
    move-result-object p3

    .line 48
    iget-wide p3, p3, Lyx0;->k:J

    .line 49
    .line 50
    invoke-static {p3, p4}, Lb11;->T(J)J

    .line 51
    .line 52
    .line 53
    move-result-wide p3

    .line 54
    goto :goto_0

    .line 55
    :goto_2
    iget-object v2, p0, Lqu;->o:Lxx0;

    .line 56
    .line 57
    invoke-static {p3, p4}, Lb11;->I(J)J

    .line 58
    .line 59
    .line 60
    move-result-wide v4

    .line 61
    iget-object v1, p0, Lqu;->a:Lyx0;

    .line 62
    .line 63
    move-object v0, p1

    .line 64
    invoke-virtual/range {v0 .. v5}, Lzx0;->i(Lyx0;Lxx0;IJ)Landroid/util/Pair;

    .line 65
    .line 66
    .line 67
    move-result-object p0

    .line 68
    return-object p0
.end method

.method public final u(Lpk0;)V
    .locals 8

    .line 1
    invoke-virtual {p0}, Lqu;->C()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lqu;->m:Lf80;

    .line 8
    .line 9
    iget-boolean v0, p0, Lf80;->i:Z

    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    const/4 v2, 0x1

    .line 13
    if-nez v0, :cond_0

    .line 14
    .line 15
    goto :goto_1

    .line 16
    :cond_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    iget-object v3, p0, Lf80;->a:Ljava/lang/Thread;

    .line 21
    .line 22
    if-ne v0, v3, :cond_1

    .line 23
    .line 24
    move v0, v2

    .line 25
    goto :goto_0

    .line 26
    :cond_1
    move v0, v1

    .line 27
    :goto_0
    invoke-static {v0}, Lza2;->p(Z)V

    .line 28
    .line 29
    .line 30
    :goto_1
    iget-object v0, p0, Lf80;->d:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 31
    .line 32
    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    .line 33
    .line 34
    .line 35
    move-result-object v3

    .line 36
    :cond_2
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 37
    .line 38
    .line 39
    move-result v4

    .line 40
    if-eqz v4, :cond_4

    .line 41
    .line 42
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object v4

    .line 46
    check-cast v4, Le80;

    .line 47
    .line 48
    iget-object v5, v4, Le80;->a:Ljava/lang/Object;

    .line 49
    .line 50
    invoke-virtual {v5, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 51
    .line 52
    .line 53
    move-result v5

    .line 54
    if-eqz v5, :cond_2

    .line 55
    .line 56
    iget-object v5, p0, Lf80;->c:Ld80;

    .line 57
    .line 58
    iput-boolean v2, v4, Le80;->d:Z

    .line 59
    .line 60
    if-eqz v5, :cond_3

    .line 61
    .line 62
    iget-boolean v6, v4, Le80;->c:Z

    .line 63
    .line 64
    if-eqz v6, :cond_3

    .line 65
    .line 66
    iput-boolean v1, v4, Le80;->c:Z

    .line 67
    .line 68
    iget-object v6, v4, Le80;->a:Ljava/lang/Object;

    .line 69
    .line 70
    iget-object v7, v4, Le80;->b:Luv;

    .line 71
    .line 72
    invoke-virtual {v7}, Luv;->b()Lvv;

    .line 73
    .line 74
    .line 75
    move-result-object v7

    .line 76
    invoke-interface {v5, v6, v7}, Ld80;->a(Ljava/lang/Object;Lvv;)V

    .line 77
    .line 78
    .line 79
    :cond_3
    invoke-virtual {v0, v4}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    .line 80
    .line 81
    .line 82
    goto :goto_2

    .line 83
    :cond_4
    return-void
.end method

.method public final v(J)V
    .locals 10

    .line 1
    invoke-virtual {p0}, Lqu;->g()I

    .line 2
    .line 3
    .line 4
    move-result v1

    .line 5
    invoke-virtual {p0}, Lqu;->C()V

    .line 6
    .line 7
    .line 8
    const/4 v2, -0x1

    .line 9
    if-ne v1, v2, :cond_0

    .line 10
    .line 11
    goto :goto_1

    .line 12
    :cond_0
    const/4 v3, 0x1

    .line 13
    if-ltz v1, :cond_1

    .line 14
    .line 15
    move v4, v3

    .line 16
    goto :goto_0

    .line 17
    :cond_1
    const/4 v4, 0x0

    .line 18
    :goto_0
    invoke-static {v4}, Lza2;->f(Z)V

    .line 19
    .line 20
    .line 21
    iget-object v4, p0, Lqu;->Y:Ldk0;

    .line 22
    .line 23
    iget-object v4, v4, Ldk0;->a:Lzx0;

    .line 24
    .line 25
    invoke-virtual {v4}, Lzx0;->p()Z

    .line 26
    .line 27
    .line 28
    move-result v5

    .line 29
    if-nez v5, :cond_2

    .line 30
    .line 31
    invoke-virtual {v4}, Lzx0;->o()I

    .line 32
    .line 33
    .line 34
    move-result v5

    .line 35
    if-lt v1, v5, :cond_2

    .line 36
    .line 37
    :goto_1
    return-void

    .line 38
    :cond_2
    iget-object v5, p0, Lqu;->r:Ltm;

    .line 39
    .line 40
    iget-boolean v6, v5, Ltm;->i:Z

    .line 41
    .line 42
    const/4 v7, 0x3

    .line 43
    if-nez v6, :cond_3

    .line 44
    .line 45
    invoke-virtual {v5}, Ltm;->g()Lx3;

    .line 46
    .line 47
    .line 48
    move-result-object v6

    .line 49
    iput-boolean v3, v5, Ltm;->i:Z

    .line 50
    .line 51
    new-instance v8, Lnm;

    .line 52
    .line 53
    invoke-direct {v8, v7}, Lnm;-><init>(I)V

    .line 54
    .line 55
    .line 56
    invoke-virtual {v5, v6, v2, v8}, Ltm;->l(Lx3;ILc80;)V

    .line 57
    .line 58
    .line 59
    :cond_3
    iget v2, p0, Lqu;->G:I

    .line 60
    .line 61
    add-int/2addr v2, v3

    .line 62
    iput v2, p0, Lqu;->G:I

    .line 63
    .line 64
    invoke-virtual {p0}, Lqu;->q()Z

    .line 65
    .line 66
    .line 67
    move-result v2

    .line 68
    if-eqz v2, :cond_4

    .line 69
    .line 70
    const-string v1, "ExoPlayerImpl"

    .line 71
    .line 72
    const-string v2, "seekTo ignored because an ad is playing"

    .line 73
    .line 74
    invoke-static {v1, v2}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    .line 76
    .line 77
    new-instance v1, Lvu;

    .line 78
    .line 79
    iget-object v2, p0, Lqu;->Y:Ldk0;

    .line 80
    .line 81
    invoke-direct {v1, v2}, Lvu;-><init>(Ldk0;)V

    .line 82
    .line 83
    .line 84
    invoke-virtual {v1, v3}, Lvu;->c(I)V

    .line 85
    .line 86
    .line 87
    iget-object v0, p0, Lqu;->k:Lgu;

    .line 88
    .line 89
    iget-object v0, v0, Lgu;->c:Lqu;

    .line 90
    .line 91
    iget-object v2, v0, Lqu;->j:Ltw0;

    .line 92
    .line 93
    new-instance v3, Ll7;

    .line 94
    .line 95
    const/16 v4, 0x9

    .line 96
    .line 97
    invoke-direct {v3, v4, v0, v1}, Ll7;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 98
    .line 99
    .line 100
    invoke-virtual {v2, v3}, Ltw0;->d(Ljava/lang/Runnable;)V

    .line 101
    .line 102
    .line 103
    return-void

    .line 104
    :cond_4
    iget-object v2, p0, Lqu;->Y:Ldk0;

    .line 105
    .line 106
    iget v3, v2, Ldk0;->e:I

    .line 107
    .line 108
    if-eq v3, v7, :cond_5

    .line 109
    .line 110
    const/4 v5, 0x4

    .line 111
    if-ne v3, v5, :cond_6

    .line 112
    .line 113
    invoke-virtual {v4}, Lzx0;->p()Z

    .line 114
    .line 115
    .line 116
    move-result v3

    .line 117
    if-nez v3, :cond_6

    .line 118
    .line 119
    :cond_5
    iget-object v2, p0, Lqu;->Y:Ldk0;

    .line 120
    .line 121
    const/4 v3, 0x2

    .line 122
    invoke-virtual {v2, v3}, Ldk0;->g(I)Ldk0;

    .line 123
    .line 124
    .line 125
    move-result-object v2

    .line 126
    :cond_6
    invoke-virtual {p0}, Lqu;->g()I

    .line 127
    .line 128
    .line 129
    move-result v3

    .line 130
    invoke-virtual {p0, v4, v1, p1, p2}, Lqu;->t(Lzx0;IJ)Landroid/util/Pair;

    .line 131
    .line 132
    .line 133
    move-result-object v8

    .line 134
    invoke-virtual {p0, v2, v4, v8}, Lqu;->s(Ldk0;Lzx0;Landroid/util/Pair;)Ldk0;

    .line 135
    .line 136
    .line 137
    move-result-object v2

    .line 138
    invoke-static {p1, p2}, Lb11;->I(J)J

    .line 139
    .line 140
    .line 141
    move-result-wide v5

    .line 142
    iget-object v8, p0, Lqu;->l:Lyu;

    .line 143
    .line 144
    iget-object v8, v8, Lyu;->o:Ltw0;

    .line 145
    .line 146
    new-instance v9, Lxu;

    .line 147
    .line 148
    invoke-direct {v9, v4, v1, v5, v6}, Lxu;-><init>(Lzx0;IJ)V

    .line 149
    .line 150
    .line 151
    invoke-virtual {v8, v7, v9}, Ltw0;->b(ILjava/lang/Object;)Lsw0;

    .line 152
    .line 153
    .line 154
    move-result-object v1

    .line 155
    invoke-virtual {v1}, Lsw0;->b()V

    .line 156
    .line 157
    .line 158
    const/4 v4, 0x1

    .line 159
    invoke-virtual {p0, v2}, Lqu;->j(Ldk0;)J

    .line 160
    .line 161
    .line 162
    move-result-wide v5

    .line 163
    move-object v1, v2

    .line 164
    const/4 v2, 0x0

    .line 165
    move v7, v3

    .line 166
    const/4 v3, 0x1

    .line 167
    move-object v0, p0

    .line 168
    invoke-virtual/range {v0 .. v7}, Lqu;->A(Ldk0;IZIJI)V

    .line 169
    .line 170
    .line 171
    return-void
.end method

.method public final w(IILjava/lang/Object;)V
    .locals 12

    .line 1
    iget-object v0, p0, Lqu;->g:[Lqo0;

    .line 2
    .line 3
    array-length v1, v0

    .line 4
    const/4 v2, 0x0

    .line 5
    move v3, v2

    .line 6
    :goto_0
    iget-object v5, p0, Lqu;->l:Lyu;

    .line 7
    .line 8
    const/4 v10, -0x1

    .line 9
    if-ge v3, v1, :cond_3

    .line 10
    .line 11
    aget-object v6, v0, v3

    .line 12
    .line 13
    if-eq p1, v10, :cond_0

    .line 14
    .line 15
    move-object v4, v6

    .line 16
    check-cast v4, Lxc;

    .line 17
    .line 18
    iget v4, v4, Lxc;->j:I

    .line 19
    .line 20
    if-ne v4, p1, :cond_2

    .line 21
    .line 22
    :cond_0
    iget-object v4, p0, Lqu;->Y:Ldk0;

    .line 23
    .line 24
    invoke-virtual {p0, v4}, Lqu;->l(Ldk0;)I

    .line 25
    .line 26
    .line 27
    move-result v4

    .line 28
    move v7, v4

    .line 29
    new-instance v4, Luk0;

    .line 30
    .line 31
    iget-object v8, p0, Lqu;->Y:Ldk0;

    .line 32
    .line 33
    iget-object v8, v8, Ldk0;->a:Lzx0;

    .line 34
    .line 35
    if-ne v7, v10, :cond_1

    .line 36
    .line 37
    move v7, v2

    .line 38
    :cond_1
    iget-object v9, v5, Lyu;->q:Landroid/os/Looper;

    .line 39
    .line 40
    move-object v11, v8

    .line 41
    move v8, v7

    .line 42
    move-object v7, v11

    .line 43
    invoke-direct/range {v4 .. v9}, Luk0;-><init>(Lyu;Ltk0;Lzx0;ILandroid/os/Looper;)V

    .line 44
    .line 45
    .line 46
    iget-boolean v5, v4, Luk0;->f:Z

    .line 47
    .line 48
    xor-int/lit8 v5, v5, 0x1

    .line 49
    .line 50
    invoke-static {v5}, Lza2;->p(Z)V

    .line 51
    .line 52
    .line 53
    iput p2, v4, Luk0;->c:I

    .line 54
    .line 55
    iget-boolean v5, v4, Luk0;->f:Z

    .line 56
    .line 57
    xor-int/lit8 v5, v5, 0x1

    .line 58
    .line 59
    invoke-static {v5}, Lza2;->p(Z)V

    .line 60
    .line 61
    .line 62
    iput-object p3, v4, Luk0;->d:Ljava/lang/Object;

    .line 63
    .line 64
    invoke-virtual {v4}, Luk0;->b()V

    .line 65
    .line 66
    .line 67
    :cond_2
    add-int/lit8 v3, v3, 0x1

    .line 68
    .line 69
    goto :goto_0

    .line 70
    :cond_3
    iget-object v0, p0, Lqu;->h:[Lqo0;

    .line 71
    .line 72
    array-length v1, v0

    .line 73
    move v3, v2

    .line 74
    :goto_1
    if-ge v3, v1, :cond_7

    .line 75
    .line 76
    aget-object v6, v0, v3

    .line 77
    .line 78
    if-eqz v6, :cond_6

    .line 79
    .line 80
    if-eq p1, v10, :cond_4

    .line 81
    .line 82
    move-object v4, v6

    .line 83
    check-cast v4, Lxc;

    .line 84
    .line 85
    iget v4, v4, Lxc;->j:I

    .line 86
    .line 87
    if-ne v4, p1, :cond_6

    .line 88
    .line 89
    :cond_4
    iget-object v4, p0, Lqu;->Y:Ldk0;

    .line 90
    .line 91
    invoke-virtual {p0, v4}, Lqu;->l(Ldk0;)I

    .line 92
    .line 93
    .line 94
    move-result v4

    .line 95
    move v7, v4

    .line 96
    new-instance v4, Luk0;

    .line 97
    .line 98
    iget-object v8, p0, Lqu;->Y:Ldk0;

    .line 99
    .line 100
    iget-object v8, v8, Ldk0;->a:Lzx0;

    .line 101
    .line 102
    if-ne v7, v10, :cond_5

    .line 103
    .line 104
    move v7, v2

    .line 105
    :cond_5
    iget-object v9, v5, Lyu;->q:Landroid/os/Looper;

    .line 106
    .line 107
    move-object v11, v8

    .line 108
    move v8, v7

    .line 109
    move-object v7, v11

    .line 110
    invoke-direct/range {v4 .. v9}, Luk0;-><init>(Lyu;Ltk0;Lzx0;ILandroid/os/Looper;)V

    .line 111
    .line 112
    .line 113
    iget-boolean v6, v4, Luk0;->f:Z

    .line 114
    .line 115
    xor-int/lit8 v6, v6, 0x1

    .line 116
    .line 117
    invoke-static {v6}, Lza2;->p(Z)V

    .line 118
    .line 119
    .line 120
    iput p2, v4, Luk0;->c:I

    .line 121
    .line 122
    iget-boolean v6, v4, Luk0;->f:Z

    .line 123
    .line 124
    xor-int/lit8 v6, v6, 0x1

    .line 125
    .line 126
    invoke-static {v6}, Lza2;->p(Z)V

    .line 127
    .line 128
    .line 129
    iput-object p3, v4, Luk0;->d:Ljava/lang/Object;

    .line 130
    .line 131
    invoke-virtual {v4}, Luk0;->b()V

    .line 132
    .line 133
    .line 134
    :cond_6
    add-int/lit8 v3, v3, 0x1

    .line 135
    .line 136
    goto :goto_1

    .line 137
    :cond_7
    return-void
.end method

.method public final x(Landroid/view/Surface;)V
    .locals 10

    .line 1
    iget-object v0, p0, Lqu;->N:Ljava/lang/Object;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    if-eq v0, p1, :cond_0

    .line 7
    .line 8
    move v0, v1

    .line 9
    goto :goto_0

    .line 10
    :cond_0
    const/4 v0, 0x0

    .line 11
    :goto_0
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    if-eqz v0, :cond_1

    .line 17
    .line 18
    iget-wide v4, p0, Lqu;->A:J

    .line 19
    .line 20
    goto :goto_1

    .line 21
    :cond_1
    move-wide v4, v2

    .line 22
    :goto_1
    iget-object v6, p0, Lqu;->l:Lyu;

    .line 23
    .line 24
    iget-boolean v7, v6, Lyu;->R:Z

    .line 25
    .line 26
    if-nez v7, :cond_3

    .line 27
    .line 28
    iget-object v7, v6, Lyu;->q:Landroid/os/Looper;

    .line 29
    .line 30
    invoke-virtual {v7}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    .line 31
    .line 32
    .line 33
    move-result-object v7

    .line 34
    invoke-virtual {v7}, Ljava/lang/Thread;->isAlive()Z

    .line 35
    .line 36
    .line 37
    move-result v7

    .line 38
    if-nez v7, :cond_2

    .line 39
    .line 40
    goto :goto_2

    .line 41
    :cond_2
    new-instance v7, Lxi;

    .line 42
    .line 43
    iget-object v8, v6, Lyu;->w:Lrw0;

    .line 44
    .line 45
    invoke-direct {v7, v8}, Lxi;-><init>(Lrw0;)V

    .line 46
    .line 47
    .line 48
    iget-object v6, v6, Lyu;->o:Ltw0;

    .line 49
    .line 50
    new-instance v8, Landroid/util/Pair;

    .line 51
    .line 52
    invoke-direct {v8, p1, v7}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 53
    .line 54
    .line 55
    const/16 v9, 0x1e

    .line 56
    .line 57
    invoke-virtual {v6, v9, v8}, Ltw0;->b(ILjava/lang/Object;)Lsw0;

    .line 58
    .line 59
    .line 60
    move-result-object v6

    .line 61
    invoke-virtual {v6}, Lsw0;->b()V

    .line 62
    .line 63
    .line 64
    cmp-long v2, v4, v2

    .line 65
    .line 66
    if-eqz v2, :cond_3

    .line 67
    .line 68
    invoke-virtual {v7, v4, v5}, Lxi;->b(J)Z

    .line 69
    .line 70
    .line 71
    move-result v2

    .line 72
    goto :goto_3

    .line 73
    :cond_3
    :goto_2
    move v2, v1

    .line 74
    :goto_3
    if-eqz v0, :cond_4

    .line 75
    .line 76
    iget-object v0, p0, Lqu;->N:Ljava/lang/Object;

    .line 77
    .line 78
    iget-object v3, p0, Lqu;->O:Landroid/view/Surface;

    .line 79
    .line 80
    if-ne v0, v3, :cond_4

    .line 81
    .line 82
    invoke-virtual {v3}, Landroid/view/Surface;->release()V

    .line 83
    .line 84
    .line 85
    const/4 v0, 0x0

    .line 86
    iput-object v0, p0, Lqu;->O:Landroid/view/Surface;

    .line 87
    .line 88
    :cond_4
    iput-object p1, p0, Lqu;->N:Ljava/lang/Object;

    .line 89
    .line 90
    if-nez v2, :cond_5

    .line 91
    .line 92
    new-instance p1, Lep;

    .line 93
    .line 94
    const-string v0, "Detaching surface timed out."

    .line 95
    .line 96
    invoke-direct {p1, v0, v1}, Lep;-><init>(Ljava/lang/String;I)V

    .line 97
    .line 98
    .line 99
    new-instance v0, Lzt;

    .line 100
    .line 101
    const/4 v1, 0x2

    .line 102
    const/16 v2, 0x3eb

    .line 103
    .line 104
    invoke-direct {v0, v1, p1, v2}, Lzt;-><init>(ILjava/lang/Exception;I)V

    .line 105
    .line 106
    .line 107
    invoke-virtual {p0, v0}, Lqu;->y(Lzt;)V

    .line 108
    .line 109
    .line 110
    :cond_5
    return-void
.end method

.method public final y(Lzt;)V
    .locals 10

    .line 1
    iget-object v0, p0, Lqu;->Y:Ldk0;

    .line 2
    .line 3
    iget-object v1, v0, Ldk0;->b:Lmd0;

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Ldk0;->c(Lmd0;)Ldk0;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    iget-wide v1, v0, Ldk0;->s:J

    .line 10
    .line 11
    iput-wide v1, v0, Ldk0;->q:J

    .line 12
    .line 13
    const-wide/16 v1, 0x0

    .line 14
    .line 15
    iput-wide v1, v0, Ldk0;->r:J

    .line 16
    .line 17
    const/4 v1, 0x1

    .line 18
    invoke-static {v0, v1}, Lqu;->r(Ldk0;I)Ldk0;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    if-eqz p1, :cond_0

    .line 23
    .line 24
    invoke-virtual {v0, p1}, Ldk0;->f(Lzt;)Ldk0;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    :cond_0
    move-object v3, v0

    .line 29
    iget p1, p0, Lqu;->G:I

    .line 30
    .line 31
    add-int/2addr p1, v1

    .line 32
    iput p1, p0, Lqu;->G:I

    .line 33
    .line 34
    iget-object p1, p0, Lqu;->l:Lyu;

    .line 35
    .line 36
    iget-object p1, p1, Lyu;->o:Ltw0;

    .line 37
    .line 38
    const/4 v0, 0x6

    .line 39
    invoke-virtual {p1, v0}, Ltw0;->a(I)Lsw0;

    .line 40
    .line 41
    .line 42
    move-result-object p1

    .line 43
    invoke-virtual {p1}, Lsw0;->b()V

    .line 44
    .line 45
    .line 46
    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    .line 47
    .line 48
    .line 49
    .line 50
    .line 51
    const/4 v9, -0x1

    .line 52
    const/4 v4, 0x0

    .line 53
    const/4 v5, 0x0

    .line 54
    const/4 v6, 0x5

    .line 55
    move-object v2, p0

    .line 56
    invoke-virtual/range {v2 .. v9}, Lqu;->A(Ldk0;IZIJI)V

    .line 57
    .line 58
    .line 59
    return-void
.end method

.method public final z(IZ)V
    .locals 12

    .line 1
    iget-object v0, p0, Lqu;->Y:Ldk0;

    .line 2
    .line 3
    iget v1, v0, Ldk0;->n:I

    .line 4
    .line 5
    const/4 v2, 0x1

    .line 6
    if-ne v1, v2, :cond_0

    .line 7
    .line 8
    if-nez p2, :cond_0

    .line 9
    .line 10
    move v3, v2

    .line 11
    goto :goto_0

    .line 12
    :cond_0
    const/4 v3, 0x0

    .line 13
    :goto_0
    iget-boolean v4, v0, Ldk0;->l:Z

    .line 14
    .line 15
    if-ne v4, p2, :cond_1

    .line 16
    .line 17
    if-ne v1, v3, :cond_1

    .line 18
    .line 19
    iget v1, v0, Ldk0;->m:I

    .line 20
    .line 21
    if-ne v1, p1, :cond_1

    .line 22
    .line 23
    return-void

    .line 24
    :cond_1
    iget v1, p0, Lqu;->G:I

    .line 25
    .line 26
    add-int/2addr v1, v2

    .line 27
    iput v1, p0, Lqu;->G:I

    .line 28
    .line 29
    iget-boolean v1, v0, Ldk0;->p:Z

    .line 30
    .line 31
    if-eqz v1, :cond_2

    .line 32
    .line 33
    invoke-virtual {v0}, Ldk0;->a()Ldk0;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    :cond_2
    invoke-virtual {v0, p1, v3, p2}, Ldk0;->e(IIZ)Ldk0;

    .line 38
    .line 39
    .line 40
    move-result-object v5

    .line 41
    shl-int/lit8 v0, v3, 0x4

    .line 42
    .line 43
    or-int/2addr p1, v0

    .line 44
    iget-object v0, p0, Lqu;->l:Lyu;

    .line 45
    .line 46
    iget-object v0, v0, Lyu;->o:Ltw0;

    .line 47
    .line 48
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 49
    .line 50
    .line 51
    invoke-static {}, Ltw0;->c()Lsw0;

    .line 52
    .line 53
    .line 54
    move-result-object v1

    .line 55
    iget-object v0, v0, Ltw0;->a:Landroid/os/Handler;

    .line 56
    .line 57
    invoke-virtual {v0, v2, p2, p1}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    .line 58
    .line 59
    .line 60
    move-result-object p1

    .line 61
    iput-object p1, v1, Lsw0;->a:Landroid/os/Message;

    .line 62
    .line 63
    invoke-virtual {v1}, Lsw0;->b()V

    .line 64
    .line 65
    .line 66
    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    .line 67
    .line 68
    .line 69
    .line 70
    .line 71
    const/4 v11, -0x1

    .line 72
    const/4 v6, 0x0

    .line 73
    const/4 v7, 0x0

    .line 74
    const/4 v8, 0x5

    .line 75
    move-object v4, p0

    .line 76
    invoke-virtual/range {v4 .. v11}, Lqu;->A(Ldk0;IZIJI)V

    .line 77
    .line 78
    .line 79
    return-void
.end method
