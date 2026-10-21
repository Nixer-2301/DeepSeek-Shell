.class public final Lqf;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Ljava/lang/Object;

.field public final synthetic k:Ljava/lang/Object;

.field public final synthetic l:Ljava/lang/Object;

.field public final synthetic m:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 16
    iput p1, p0, Lqf;->c:I

    iput-object p2, p0, Lqf;->j:Ljava/lang/Object;

    iput-object p3, p0, Lqf;->k:Ljava/lang/Object;

    iput-object p4, p0, Lqf;->l:Ljava/lang/Object;

    iput-object p5, p0, Lqf;->m:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lor1;Lrf;Lke0;Lhe0;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lqf;->c:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lqf;->m:Ljava/lang/Object;

    .line 8
    .line 9
    iput-object p2, p0, Lqf;->j:Ljava/lang/Object;

    .line 10
    .line 11
    iput-object p3, p0, Lqf;->k:Ljava/lang/Object;

    .line 12
    .line 13
    iput-object p4, p0, Lqf;->l:Ljava/lang/Object;

    .line 14
    .line 15
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 14

    .line 1
    iget v0, p0, Lqf;->c:I

    .line 2
    .line 3
    const/4 v1, 0x4

    .line 4
    const/4 v2, 0x0

    .line 5
    const/4 v3, 0x1

    .line 6
    packed-switch v0, :pswitch_data_0

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lqf;->j:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v0, Ldy2;

    .line 12
    .line 13
    iget-object v4, p0, Lqf;->k:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast v4, La0;

    .line 16
    .line 17
    iget-object v5, p0, Lqf;->l:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast v5, Lup2;

    .line 20
    .line 21
    iget-object p0, p0, Lqf;->m:Ljava/lang/Object;

    .line 22
    .line 23
    check-cast p0, Ljava/lang/String;

    .line 24
    .line 25
    iget-object v6, v4, La0;->j:Ljava/lang/Object;

    .line 26
    .line 27
    check-cast v6, Lh5;

    .line 28
    .line 29
    iput-object v5, v6, Lh5;->j:Ljava/lang/Object;

    .line 30
    .line 31
    iget-object v5, v6, Lh5;->c:Ljava/lang/Object;

    .line 32
    .line 33
    check-cast v5, Lfw2;

    .line 34
    .line 35
    if-eqz v5, :cond_0

    .line 36
    .line 37
    iget-object v5, v5, Lfw2;->d:Ljava/lang/String;

    .line 38
    .line 39
    invoke-static {v5}, Lmm2;->b(Ljava/lang/String;)Z

    .line 40
    .line 41
    .line 42
    move-result v6

    .line 43
    if-nez v6, :cond_0

    .line 44
    .line 45
    invoke-static {v5}, Lxa2;->f(Ljava/lang/Object;)V

    .line 46
    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_0
    const-string v5, "NA"

    .line 50
    .line 51
    :goto_0
    new-instance v6, Lsi2;

    .line 52
    .line 53
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 54
    .line 55
    .line 56
    iget-object v7, v0, Ldy2;->a:Ljava/lang/String;

    .line 57
    .line 58
    iput-object v7, v6, Lsi2;->a:Ljava/lang/String;

    .line 59
    .line 60
    iget-object v7, v0, Ldy2;->b:Ljava/lang/String;

    .line 61
    .line 62
    iput-object v7, v6, Lsi2;->b:Ljava/lang/String;

    .line 63
    .line 64
    const-class v7, Ldy2;

    .line 65
    .line 66
    monitor-enter v7

    .line 67
    :try_start_0
    sget-object v8, Ldy2;->k:Lqx1;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 68
    .line 69
    if-eqz v8, :cond_1

    .line 70
    .line 71
    monitor-exit v7

    .line 72
    goto :goto_2

    .line 73
    :cond_1
    :try_start_1
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    .line 74
    .line 75
    .line 76
    move-result-object v8

    .line 77
    invoke-virtual {v8}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 78
    .line 79
    .line 80
    move-result-object v8

    .line 81
    invoke-virtual {v8}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    .line 82
    .line 83
    .line 84
    move-result-object v8

    .line 85
    new-instance v9, Lu80;

    .line 86
    .line 87
    new-instance v10, Lv80;

    .line 88
    .line 89
    invoke-direct {v10, v8}, Lv80;-><init>(Landroid/os/LocaleList;)V

    .line 90
    .line 91
    .line 92
    invoke-direct {v9, v10}, Lu80;-><init>(Lv80;)V

    .line 93
    .line 94
    .line 95
    new-array v1, v1, [Ljava/lang/Object;

    .line 96
    .line 97
    move v8, v2

    .line 98
    :goto_1
    iget-object v10, v9, Lu80;->a:Lv80;

    .line 99
    .line 100
    iget-object v10, v10, Lv80;->a:Landroid/os/LocaleList;

    .line 101
    .line 102
    invoke-virtual {v10}, Landroid/os/LocaleList;->size()I

    .line 103
    .line 104
    .line 105
    move-result v10

    .line 106
    if-ge v2, v10, :cond_5

    .line 107
    .line 108
    iget-object v10, v9, Lu80;->a:Lv80;

    .line 109
    .line 110
    iget-object v10, v10, Lv80;->a:Landroid/os/LocaleList;

    .line 111
    .line 112
    invoke-virtual {v10, v2}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    .line 113
    .line 114
    .line 115
    move-result-object v10

    .line 116
    sget-object v11, Lzh;->a:Ley;

    .line 117
    .line 118
    invoke-virtual {v10}, Ljava/util/Locale;->toLanguageTag()Ljava/lang/String;

    .line 119
    .line 120
    .line 121
    move-result-object v10

    .line 122
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 123
    .line 124
    .line 125
    add-int/lit8 v11, v8, 0x1

    .line 126
    .line 127
    array-length v12, v1

    .line 128
    if-ge v12, v11, :cond_4

    .line 129
    .line 130
    shr-int/lit8 v13, v12, 0x1

    .line 131
    .line 132
    add-int/2addr v12, v13

    .line 133
    add-int/2addr v12, v3

    .line 134
    if-ge v12, v11, :cond_2

    .line 135
    .line 136
    invoke-static {v8}, Ljava/lang/Integer;->highestOneBit(I)I

    .line 137
    .line 138
    .line 139
    move-result v12

    .line 140
    add-int/2addr v12, v12

    .line 141
    :cond_2
    if-gez v12, :cond_3

    .line 142
    .line 143
    const v12, 0x7fffffff

    .line 144
    .line 145
    .line 146
    :cond_3
    invoke-static {v1, v12}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 147
    .line 148
    .line 149
    move-result-object v1

    .line 150
    :cond_4
    aput-object v10, v1, v8

    .line 151
    .line 152
    add-int/lit8 v2, v2, 0x1

    .line 153
    .line 154
    move v8, v11

    .line 155
    goto :goto_1

    .line 156
    :cond_5
    invoke-static {v8, v1}, Lhw1;->m(I[Ljava/lang/Object;)Lqx1;

    .line 157
    .line 158
    .line 159
    move-result-object v8

    .line 160
    sput-object v8, Ldy2;->k:Lqx1;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 161
    .line 162
    monitor-exit v7

    .line 163
    :goto_2
    iput-object v8, v6, Lsi2;->k:Ljava/util/AbstractCollection;

    .line 164
    .line 165
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 166
    .line 167
    iput-object v1, v6, Lsi2;->g:Ljava/lang/Boolean;

    .line 168
    .line 169
    iput-object v5, v6, Lsi2;->d:Ljava/lang/String;

    .line 170
    .line 171
    iput-object p0, v6, Lsi2;->c:Ljava/lang/String;

    .line 172
    .line 173
    iget-object p0, v0, Ldy2;->f:Lwz2;

    .line 174
    .line 175
    invoke-virtual {p0}, Lwz2;->g()Z

    .line 176
    .line 177
    .line 178
    move-result p0

    .line 179
    if-eqz p0, :cond_6

    .line 180
    .line 181
    iget-object p0, v0, Ldy2;->f:Lwz2;

    .line 182
    .line 183
    invoke-virtual {p0}, Lwz2;->e()Ljava/lang/Object;

    .line 184
    .line 185
    .line 186
    move-result-object p0

    .line 187
    check-cast p0, Ljava/lang/String;

    .line 188
    .line 189
    goto :goto_3

    .line 190
    :cond_6
    iget-object p0, v0, Ldy2;->d:Lps0;

    .line 191
    .line 192
    invoke-virtual {p0}, Lps0;->a()Ljava/lang/String;

    .line 193
    .line 194
    .line 195
    move-result-object p0

    .line 196
    :goto_3
    iput-object p0, v6, Lsi2;->e:Ljava/lang/String;

    .line 197
    .line 198
    const/16 p0, 0xa

    .line 199
    .line 200
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 201
    .line 202
    .line 203
    move-result-object p0

    .line 204
    iput-object p0, v6, Lsi2;->i:Ljava/lang/Integer;

    .line 205
    .line 206
    iget p0, v0, Ldy2;->h:I

    .line 207
    .line 208
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 209
    .line 210
    .line 211
    move-result-object p0

    .line 212
    iput-object p0, v6, Lsi2;->j:Ljava/lang/Integer;

    .line 213
    .line 214
    iput-object v6, v4, La0;->k:Ljava/lang/Object;

    .line 215
    .line 216
    iget-object p0, v0, Ldy2;->c:Lsx2;

    .line 217
    .line 218
    invoke-virtual {p0, v4}, Lsx2;->a(La0;)V

    .line 219
    .line 220
    .line 221
    return-void

    .line 222
    :catchall_0
    move-exception p0

    .line 223
    :try_start_2
    monitor-exit v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 224
    throw p0

    .line 225
    :pswitch_0
    sget-object v0, Lty1;->a:Ly71;

    .line 226
    .line 227
    iget-object v1, p0, Lqf;->j:Ljava/lang/Object;

    .line 228
    .line 229
    check-cast v1, Ljava/util/logging/Level;

    .line 230
    .line 231
    iget-object v2, v0, Ly71;->j:Ljava/lang/Object;

    .line 232
    .line 233
    check-cast v2, Le0;

    .line 234
    .line 235
    invoke-virtual {v2, v1}, Le0;->j(Ljava/util/logging/Level;)Z

    .line 236
    .line 237
    .line 238
    move-result v3

    .line 239
    iget-object v2, v2, Le0;->b:Ljava/io/Serializable;

    .line 240
    .line 241
    check-cast v2, Ljava/lang/String;

    .line 242
    .line 243
    sget-object v4, Lby2;->a:Ley2;

    .line 244
    .line 245
    check-cast v4, Liy2;

    .line 246
    .line 247
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 248
    .line 249
    .line 250
    sget-object v4, Lpy2;->b:Lpy2;

    .line 251
    .line 252
    invoke-virtual {v4, v2, v1, v3}, Lpy2;->a(Ljava/lang/String;Ljava/util/logging/Level;Z)V

    .line 253
    .line 254
    .line 255
    if-nez v3, :cond_7

    .line 256
    .line 257
    sget-object v0, Ly71;->l:Lpu2;

    .line 258
    .line 259
    goto :goto_4

    .line 260
    :cond_7
    new-instance v2, Lmu2;

    .line 261
    .line 262
    invoke-direct {v2, v0, v1}, Lmu2;-><init>(Ly71;Ljava/util/logging/Level;)V

    .line 263
    .line 264
    .line 265
    move-object v0, v2

    .line 266
    :goto_4
    iget-object v1, p0, Lqf;->k:Ljava/lang/Object;

    .line 267
    .line 268
    check-cast v1, Ljava/lang/Throwable;

    .line 269
    .line 270
    invoke-interface {v0, v1}, Lov2;->a(Ljava/lang/Throwable;)Lov2;

    .line 271
    .line 272
    .line 273
    move-result-object v0

    .line 274
    check-cast v0, Lku2;

    .line 275
    .line 276
    invoke-interface {v0}, Lov2;->b()Lov2;

    .line 277
    .line 278
    .line 279
    move-result-object v0

    .line 280
    check-cast v0, Lku2;

    .line 281
    .line 282
    iget-object v1, p0, Lqf;->l:Ljava/lang/Object;

    .line 283
    .line 284
    check-cast v1, Ljava/lang/String;

    .line 285
    .line 286
    iget-object p0, p0, Lqf;->m:Ljava/lang/Object;

    .line 287
    .line 288
    check-cast p0, [Ljava/lang/Object;

    .line 289
    .line 290
    invoke-interface {v0, v1, p0}, Lov2;->c(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 291
    .line 292
    .line 293
    return-void

    .line 294
    :pswitch_1
    iget-object v0, p0, Lqf;->j:Ljava/lang/Object;

    .line 295
    .line 296
    check-cast v0, Lm23;

    .line 297
    .line 298
    iget-object v1, p0, Lqf;->k:Ljava/lang/Object;

    .line 299
    .line 300
    check-cast v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 301
    .line 302
    iget-object v4, p0, Lqf;->l:Ljava/lang/Object;

    .line 303
    .line 304
    check-cast v4, Landroid/content/Context;

    .line 305
    .line 306
    iget-object p0, p0, Lqf;->m:Ljava/lang/Object;

    .line 307
    .line 308
    check-cast p0, Ldx1;

    .line 309
    .line 310
    iget-object v0, v0, Lf13;->c:Ljava/lang/Object;

    .line 311
    .line 312
    instance-of v0, v0, Lq03;

    .line 313
    .line 314
    if-eqz v0, :cond_8

    .line 315
    .line 316
    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    .line 317
    .line 318
    .line 319
    move-result v0

    .line 320
    if-eqz v0, :cond_8

    .line 321
    .line 322
    :try_start_3
    invoke-virtual {v4, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_3} :catch_0

    .line 323
    .line 324
    .line 325
    goto :goto_5

    .line 326
    :catch_0
    move-exception p0

    .line 327
    const-string v0, "DirectBootUtils"

    .line 328
    .line 329
    const-string v1, "Failed to unregister receiver"

    .line 330
    .line 331
    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 332
    .line 333
    .line 334
    :cond_8
    :goto_5
    return-void

    .line 335
    :pswitch_2
    iget-object v0, p0, Lqf;->j:Ljava/lang/Object;

    .line 336
    .line 337
    check-cast v0, Landroid/view/View;

    .line 338
    .line 339
    iget-object v1, p0, Lqf;->k:Ljava/lang/Object;

    .line 340
    .line 341
    check-cast v1, Ld51;

    .line 342
    .line 343
    iget-object v2, p0, Lqf;->l:Ljava/lang/Object;

    .line 344
    .line 345
    check-cast v2, Lqz0;

    .line 346
    .line 347
    invoke-static {v0, v1, v2}, Ly41;->i(Landroid/view/View;Ld51;Lqz0;)V

    .line 348
    .line 349
    .line 350
    iget-object p0, p0, Lqf;->m:Ljava/lang/Object;

    .line 351
    .line 352
    check-cast p0, Landroid/animation/ValueAnimator;

    .line 353
    .line 354
    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    .line 355
    .line 356
    .line 357
    return-void

    .line 358
    :pswitch_3
    :try_start_4
    iget-object v0, p0, Lqf;->j:Ljava/lang/Object;

    .line 359
    .line 360
    check-cast v0, Ly31;

    .line 361
    .line 362
    iget-object v1, p0, Lqf;->k:Ljava/lang/Object;

    .line 363
    .line 364
    check-cast v1, Ljava/util/concurrent/Callable;

    .line 365
    .line 366
    invoke-interface {v1}, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;

    .line 367
    .line 368
    .line 369
    move-result-object v1

    .line 370
    iput-object v1, v0, Ly31;->j:Ljava/lang/Object;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    .line 371
    .line 372
    goto :goto_6

    .line 373
    :catch_1
    move-exception v0

    .line 374
    iget-object v1, p0, Lqf;->l:Ljava/lang/Object;

    .line 375
    .line 376
    check-cast v1, Ly71;

    .line 377
    .line 378
    iput-object v0, v1, Ly71;->j:Ljava/lang/Object;

    .line 379
    .line 380
    :goto_6
    iget-object p0, p0, Lqf;->m:Ljava/lang/Object;

    .line 381
    .line 382
    check-cast p0, Ljava/util/concurrent/CountDownLatch;

    .line 383
    .line 384
    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 385
    .line 386
    .line 387
    return-void

    .line 388
    :pswitch_4
    iget-object v0, p0, Lqf;->m:Ljava/lang/Object;

    .line 389
    .line 390
    check-cast v0, Lor1;

    .line 391
    .line 392
    iget-object v0, v0, Lor1;->j:Ljava/lang/Object;

    .line 393
    .line 394
    check-cast v0, Lsf;

    .line 395
    .line 396
    iget-object v4, p0, Lqf;->k:Ljava/lang/Object;

    .line 397
    .line 398
    check-cast v4, Lke0;

    .line 399
    .line 400
    iget-object v5, p0, Lqf;->j:Ljava/lang/Object;

    .line 401
    .line 402
    check-cast v5, Lrf;

    .line 403
    .line 404
    if-eqz v5, :cond_9

    .line 405
    .line 406
    iput-boolean v3, v0, Lsf;->H:Z

    .line 407
    .line 408
    iget-object v3, v5, Lrf;->b:Lhe0;

    .line 409
    .line 410
    invoke-virtual {v3, v2}, Lhe0;->c(Z)V

    .line 411
    .line 412
    .line 413
    iput-boolean v2, v0, Lsf;->H:Z

    .line 414
    .line 415
    :cond_9
    invoke-virtual {v4}, Lke0;->isEnabled()Z

    .line 416
    .line 417
    .line 418
    move-result v0

    .line 419
    if-eqz v0, :cond_a

    .line 420
    .line 421
    invoke-virtual {v4}, Lke0;->hasSubMenu()Z

    .line 422
    .line 423
    .line 424
    move-result v0

    .line 425
    if-eqz v0, :cond_a

    .line 426
    .line 427
    iget-object p0, p0, Lqf;->l:Ljava/lang/Object;

    .line 428
    .line 429
    check-cast p0, Lhe0;

    .line 430
    .line 431
    const/4 v0, 0x0

    .line 432
    invoke-virtual {p0, v4, v0, v1}, Lhe0;->q(Landroid/view/MenuItem;Lxe0;I)Z

    .line 433
    .line 434
    .line 435
    :cond_a
    return-void

    .line 436
    nop

    .line 437
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
