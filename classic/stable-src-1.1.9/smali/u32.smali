.class public final Lu32;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lwp2;


# instance fields
.field public final c:Lv62;

.field public volatile j:I

.field public k:Lor1;

.field public volatile l:Z


# direct methods
.method public constructor <init>(Lv62;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lu32;->c:Lv62;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final g()Ljava/lang/Object;
    .locals 11

    .line 1
    sget-object v0, Lvv1;->c:Lo9;

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    sget-object v0, Lhy1;->j:Ljava/lang/Object;

    .line 7
    .line 8
    new-instance v0, Lo9;

    .line 9
    .line 10
    invoke-direct {v0, v1}, Lo9;-><init>(I)V

    .line 11
    .line 12
    .line 13
    sput-object v0, Lvv1;->c:Lo9;

    .line 14
    .line 15
    :cond_0
    sget-object v0, Lhy1;->k:Ljava/util/concurrent/atomic/AtomicReference;

    .line 16
    .line 17
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    check-cast v0, Landroid/content/Context;

    .line 22
    .line 23
    const/4 v2, 0x0

    .line 24
    if-eqz v0, :cond_15

    .line 25
    .line 26
    sget-object v3, Lhy1;->l:Lhy1;

    .line 27
    .line 28
    const/4 v4, 0x0

    .line 29
    if-eqz v3, :cond_1

    .line 30
    .line 31
    goto :goto_1

    .line 32
    :cond_1
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    :try_start_0
    const-string v3, "Given application context does not implement GeneratedComponentManager: "

    .line 37
    .line 38
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 39
    .line 40
    .line 41
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 42
    .line 43
    .line 44
    move-result-object v5

    .line 45
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 46
    .line 47
    .line 48
    new-instance v6, Ljava/lang/IllegalStateException;

    .line 49
    .line 50
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 51
    .line 52
    .line 53
    move-result-object v5

    .line 54
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v7

    .line 58
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    .line 59
    .line 60
    .line 61
    move-result v7

    .line 62
    add-int/lit8 v7, v7, 0x48

    .line 63
    .line 64
    new-instance v8, Ljava/lang/StringBuilder;

    .line 65
    .line 66
    invoke-direct {v8, v7}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v5

    .line 76
    invoke-virtual {v3, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object v3

    .line 80
    invoke-direct {v6, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 81
    .line 82
    .line 83
    throw v6
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 84
    :catch_0
    sget-object v3, Lhy1;->j:Ljava/lang/Object;

    .line 85
    .line 86
    monitor-enter v3

    .line 87
    :try_start_1
    sget-object v5, Lhy1;->l:Lhy1;

    .line 88
    .line 89
    if-eqz v5, :cond_2

    .line 90
    .line 91
    sget-object v0, Lhy1;->l:Lhy1;

    .line 92
    .line 93
    monitor-exit v3

    .line 94
    :goto_0
    move-object v3, v0

    .line 95
    goto :goto_1

    .line 96
    :catchall_0
    move-exception p0

    .line 97
    goto/16 :goto_d

    .line 98
    .line 99
    :cond_2
    new-instance v5, Lsl;

    .line 100
    .line 101
    invoke-direct {v5, v0}, Lsl;-><init>(Landroid/content/Context;)V

    .line 102
    .line 103
    .line 104
    invoke-virtual {v5}, Lsl;->g()Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object v0

    .line 108
    check-cast v0, Lhy1;

    .line 109
    .line 110
    sput-object v0, Lhy1;->l:Lhy1;

    .line 111
    .line 112
    sget-object v5, Ljava/util/logging/Level;->CONFIG:Ljava/util/logging/Level;

    .line 113
    .line 114
    invoke-virtual {v0}, Lhy1;->a()Lk23;

    .line 115
    .line 116
    .line 117
    move-result-object v6

    .line 118
    const-string v7, "Application doesn\'t implement PhenotypeApplication interface, falling back to globally set context. See go/phenotype-flag#process-stable-init for more info."

    .line 119
    .line 120
    new-array v8, v4, [Ljava/lang/Object;

    .line 121
    .line 122
    invoke-static {v5, v6, v2, v7, v8}, Ldh2;->a(Ljava/util/logging/Level;Lk23;Ljava/lang/Exception;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 123
    .line 124
    .line 125
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 126
    goto :goto_0

    .line 127
    :goto_1
    iget v0, p0, Lu32;->j:I

    .line 128
    .line 129
    const/4 v5, -0x1

    .line 130
    if-eq v0, v5, :cond_3

    .line 131
    .line 132
    iget-object v6, p0, Lu32;->k:Lor1;

    .line 133
    .line 134
    iget-object v6, v6, Lor1;->j:Ljava/lang/Object;

    .line 135
    .line 136
    check-cast v6, Ljava/util/concurrent/atomic/AtomicInteger;

    .line 137
    .line 138
    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    .line 139
    .line 140
    .line 141
    move-result v6

    .line 142
    if-ge v0, v6, :cond_14

    .line 143
    .line 144
    :cond_3
    monitor-enter p0

    .line 145
    :try_start_2
    iget v0, p0, Lu32;->j:I

    .line 146
    .line 147
    if-ne v0, v5, :cond_6

    .line 148
    .line 149
    sget-object v5, Lvv1;->a:Ljava/lang/Object;

    .line 150
    .line 151
    monitor-enter v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 152
    :try_start_3
    monitor-exit v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 153
    :try_start_4
    sget-object v5, Lhy1;->k:Ljava/util/concurrent/atomic/AtomicReference;

    .line 154
    .line 155
    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 156
    .line 157
    .line 158
    move-result-object v5

    .line 159
    if-nez v5, :cond_4

    .line 160
    .line 161
    sget-object v5, Lvv1;->b:Lo9;

    .line 162
    .line 163
    if-nez v5, :cond_4

    .line 164
    .line 165
    new-instance v5, Lo9;

    .line 166
    .line 167
    invoke-direct {v5, v1}, Lo9;-><init>(I)V

    .line 168
    .line 169
    .line 170
    sput-object v5, Lvv1;->b:Lo9;

    .line 171
    .line 172
    :cond_4
    if-eqz v3, :cond_5

    .line 173
    .line 174
    iget-object v5, p0, Lu32;->c:Lv62;

    .line 175
    .line 176
    invoke-virtual {v5, v3}, Lv62;->a(Lhy1;)Lq62;

    .line 177
    .line 178
    .line 179
    move-result-object v5

    .line 180
    iget-object v6, v5, Lq62;->g:Lor1;

    .line 181
    .line 182
    iput-object v6, p0, Lu32;->k:Lor1;

    .line 183
    .line 184
    goto :goto_2

    .line 185
    :catchall_1
    move-exception v0

    .line 186
    goto/16 :goto_c

    .line 187
    .line 188
    :cond_5
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 189
    :catchall_2
    move-exception v0

    .line 190
    :try_start_5
    monitor-exit v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 191
    :try_start_6
    throw v0

    .line 192
    :cond_6
    move-object v5, v2

    .line 193
    :goto_2
    iget-object v6, p0, Lu32;->k:Lor1;

    .line 194
    .line 195
    iget-object v6, v6, Lor1;->j:Ljava/lang/Object;

    .line 196
    .line 197
    check-cast v6, Ljava/util/concurrent/atomic/AtomicInteger;

    .line 198
    .line 199
    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    .line 200
    .line 201
    .line 202
    move-result v6

    .line 203
    if-ge v0, v6, :cond_13

    .line 204
    .line 205
    sget-object v0, Lvv1;->a:Ljava/lang/Object;

    .line 206
    .line 207
    monitor-enter v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 208
    :try_start_7
    monitor-exit v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 209
    :try_start_8
    sget-object v0, Lhy1;->k:Ljava/util/concurrent/atomic/AtomicReference;

    .line 210
    .line 211
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 212
    .line 213
    .line 214
    move-result-object v0

    .line 215
    if-nez v0, :cond_7

    .line 216
    .line 217
    sget-object v0, Lvv1;->b:Lo9;

    .line 218
    .line 219
    if-nez v0, :cond_7

    .line 220
    .line 221
    new-instance v0, Lo9;

    .line 222
    .line 223
    invoke-direct {v0, v1}, Lo9;-><init>(I)V

    .line 224
    .line 225
    .line 226
    sput-object v0, Lvv1;->b:Lo9;

    .line 227
    .line 228
    :cond_7
    if-nez v3, :cond_8

    .line 229
    .line 230
    move-object v3, v2

    .line 231
    :cond_8
    if-eqz v3, :cond_12

    .line 232
    .line 233
    iget-object v0, v3, Lhy1;->b:Landroid/content/Context;

    .line 234
    .line 235
    invoke-static {v0}, Lyx1;->b(Landroid/content/Context;)Lip2;

    .line 236
    .line 237
    .line 238
    move-result-object v0

    .line 239
    invoke-virtual {v0}, Lip2;->a()Z

    .line 240
    .line 241
    .line 242
    move-result v1

    .line 243
    if-eqz v1, :cond_b

    .line 244
    .line 245
    invoke-virtual {v0}, Lip2;->b()Ljava/lang/Object;

    .line 246
    .line 247
    .line 248
    move-result-object v1

    .line 249
    check-cast v1, Lvx1;

    .line 250
    .line 251
    invoke-static {}, Lby1;->b()Landroid/net/Uri;

    .line 252
    .line 253
    .line 254
    move-result-object v7

    .line 255
    const-string v8, "Passkeys__json_for_parcelables"

    .line 256
    .line 257
    if-eqz v7, :cond_9

    .line 258
    .line 259
    iget-object v1, v1, Lvx1;->a:Lvs0;

    .line 260
    .line 261
    invoke-virtual {v7}, Landroid/net/Uri;->toString()Ljava/lang/String;

    .line 262
    .line 263
    .line 264
    move-result-object v7

    .line 265
    invoke-virtual {v1, v7}, Lvs0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 266
    .line 267
    .line 268
    move-result-object v1

    .line 269
    check-cast v1, Lvs0;

    .line 270
    .line 271
    goto :goto_3

    .line 272
    :cond_9
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 273
    .line 274
    .line 275
    move-object v1, v2

    .line 276
    :goto_3
    if-nez v1, :cond_a

    .line 277
    .line 278
    move-object v1, v2

    .line 279
    goto :goto_4

    .line 280
    :cond_a
    invoke-virtual {v1, v8}, Lvs0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 281
    .line 282
    .line 283
    move-result-object v1

    .line 284
    check-cast v1, Ljava/lang/String;

    .line 285
    .line 286
    :goto_4
    if-nez v1, :cond_c

    .line 287
    .line 288
    :cond_b
    :goto_5
    move-object v1, v2

    .line 289
    goto :goto_7

    .line 290
    :cond_c
    const-string v7, "Invalid Phenotype flag value for flag "
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 291
    .line 292
    :try_start_9
    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    .line 293
    .line 294
    .line 295
    move-result v1

    .line 296
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 297
    .line 298
    .line 299
    move-result-object v1
    :try_end_9
    .catch Ljava/lang/IllegalArgumentException; {:try_start_9 .. :try_end_9} :catch_2
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_1
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 300
    goto :goto_7

    .line 301
    :catch_1
    move-exception v1

    .line 302
    goto :goto_6

    .line 303
    :catch_2
    move-exception v1

    .line 304
    :goto_6
    :try_start_a
    const-string v8, "FilePhenotypeFlags"

    .line 305
    .line 306
    const-string v9, "Passkeys__json_for_parcelables"

    .line 307
    .line 308
    invoke-virtual {v7, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 309
    .line 310
    .line 311
    move-result-object v7

    .line 312
    invoke-static {v8, v7, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 313
    .line 314
    .line 315
    goto :goto_5

    .line 316
    :goto_7
    if-nez v5, :cond_d

    .line 317
    .line 318
    iget-object v5, p0, Lu32;->c:Lv62;

    .line 319
    .line 320
    invoke-virtual {v5, v3}, Lv62;->a(Lhy1;)Lq62;

    .line 321
    .line 322
    .line 323
    move-result-object v5

    .line 324
    :cond_d
    iget-object v7, v5, Lq62;->c:Ljava/lang/String;

    .line 325
    .line 326
    iget-object v8, v3, Lhy1;->b:Landroid/content/Context;

    .line 327
    .line 328
    invoke-virtual {v8}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 329
    .line 330
    .line 331
    move-result-object v8

    .line 332
    const-string v9, "com.android.vending"

    .line 333
    .line 334
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 335
    .line 336
    .line 337
    move-result v8

    .line 338
    if-nez v8, :cond_e

    .line 339
    .line 340
    iget-object v8, v3, Lhy1;->b:Landroid/content/Context;

    .line 341
    .line 342
    invoke-virtual {v8}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 343
    .line 344
    .line 345
    move-result-object v8

    .line 346
    const-string v9, "com.google.android.wearable.app.cn"

    .line 347
    .line 348
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 349
    .line 350
    .line 351
    move-result v8

    .line 352
    if-nez v8, :cond_e

    .line 353
    .line 354
    const-string v8, "com.google.android.gms.measurement#"

    .line 355
    .line 356
    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 357
    .line 358
    .line 359
    move-result v8

    .line 360
    if-nez v8, :cond_e

    .line 361
    .line 362
    invoke-virtual {v3}, Lhy1;->a()Lk23;

    .line 363
    .line 364
    .line 365
    move-result-object v8

    .line 366
    new-instance v9, Ll2;

    .line 367
    .line 368
    const/16 v10, 0x11

    .line 369
    .line 370
    invoke-direct {v9, v3, v7, v10, v4}, Ll2;-><init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 371
    .line 372
    .line 373
    invoke-virtual {v8, v9}, Lk23;->b(Ll2;)Lg23;

    .line 374
    .line 375
    .line 376
    move-result-object v3

    .line 377
    new-instance v4, Lua;

    .line 378
    .line 379
    const/16 v7, 0x16

    .line 380
    .line 381
    invoke-direct {v4, v3, v7}, Lua;-><init>(Ljava/lang/Object;I)V

    .line 382
    .line 383
    .line 384
    sget-object v7, Lr13;->c:Lr13;

    .line 385
    .line 386
    invoke-interface {v3, v4, v7}, Lg23;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 387
    .line 388
    .line 389
    :cond_e
    const-string v3, "Invalid Phenotype flag value for flag "

    .line 390
    .line 391
    const-string v4, "Passkeys__json_for_parcelables"

    .line 392
    .line 393
    invoke-virtual {v5}, Lq62;->a()Lae;

    .line 394
    .line 395
    .line 396
    move-result-object v5

    .line 397
    iget-object v5, v5, Lae;->d:Ljava/lang/Object;

    .line 398
    .line 399
    check-cast v5, Lht2;

    .line 400
    .line 401
    invoke-virtual {v5, v4}, Lht2;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 402
    .line 403
    .line 404
    move-result-object v4
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 405
    if-nez v4, :cond_f

    .line 406
    .line 407
    goto :goto_9

    .line 408
    :cond_f
    :try_start_b
    check-cast v4, Ljava/lang/Boolean;
    :try_end_b
    .catch Ljava/lang/ClassCastException; {:try_start_b .. :try_end_b} :catch_4
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_3
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .line 409
    .line 410
    move-object v2, v4

    .line 411
    goto :goto_9

    .line 412
    :catch_3
    move-exception v4

    .line 413
    goto :goto_8

    .line 414
    :catch_4
    move-exception v4

    .line 415
    :goto_8
    :try_start_c
    const-string v5, "FilePhenotypeFlags"

    .line 416
    .line 417
    const-string v7, "Passkeys__json_for_parcelables"

    .line 418
    .line 419
    invoke-virtual {v3, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 420
    .line 421
    .line 422
    move-result-object v3

    .line 423
    invoke-static {v5, v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 424
    .line 425
    .line 426
    :goto_9
    invoke-virtual {v0}, Lip2;->a()Z

    .line 427
    .line 428
    .line 429
    move-result v0

    .line 430
    const/4 v3, 0x1

    .line 431
    if-ne v3, v0, :cond_10

    .line 432
    .line 433
    goto :goto_a

    .line 434
    :cond_10
    move-object v1, v2

    .line 435
    :goto_a
    if-nez v1, :cond_11

    .line 436
    .line 437
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 438
    .line 439
    :cond_11
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 440
    .line 441
    .line 442
    move-result v0

    .line 443
    iput-boolean v0, p0, Lu32;->l:Z

    .line 444
    .line 445
    iput v6, p0, Lu32;->j:I

    .line 446
    .line 447
    monitor-exit p0

    .line 448
    goto :goto_b

    .line 449
    :cond_12
    throw v2
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    .line 450
    :catchall_3
    move-exception v1

    .line 451
    :try_start_d
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    .line 452
    :try_start_e
    throw v1

    .line 453
    :cond_13
    monitor-exit p0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_1

    .line 454
    :cond_14
    iget-boolean p0, p0, Lu32;->l:Z

    .line 455
    .line 456
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 457
    .line 458
    .line 459
    move-result-object v1

    .line 460
    :goto_b
    return-object v1

    .line 461
    :goto_c
    :try_start_f
    monitor-exit p0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_1

    .line 462
    throw v0

    .line 463
    :goto_d
    :try_start_10
    monitor-exit v3
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_0

    .line 464
    throw p0

    .line 465
    :cond_15
    sget-object p0, Lvv1;->a:Ljava/lang/Object;

    .line 466
    .line 467
    monitor-enter p0

    .line 468
    :try_start_11
    monitor-exit p0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_4

    .line 469
    const-string p0, "Must call PhenotypeContext.setContext() first"

    .line 470
    .line 471
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 472
    .line 473
    .line 474
    return-object v2

    .line 475
    :catchall_4
    move-exception v0

    .line 476
    :try_start_12
    monitor-exit p0
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_4

    .line 477
    throw v0
.end method
