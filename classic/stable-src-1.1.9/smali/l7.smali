.class public final synthetic Ll7;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Ljava/lang/Object;

.field public final synthetic k:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Ll7;->c:I

    .line 2
    .line 3
    iput-object p2, p0, Ll7;->j:Ljava/lang/Object;

    .line 4
    .line 5
    iput-object p3, p0, Ll7;->k:Ljava/lang/Object;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Ll7;->c:I

    .line 4
    .line 5
    const/4 v2, 0x2

    .line 6
    const/4 v3, 0x4

    .line 7
    const/4 v6, 0x5

    .line 8
    const/4 v7, 0x0

    .line 9
    packed-switch v1, :pswitch_data_0

    .line 10
    .line 11
    .line 12
    iget-object v1, v0, Ll7;->j:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast v1, Lqz0;

    .line 15
    .line 16
    iget-object v0, v0, Ll7;->k:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast v0, Ldm;

    .line 19
    .line 20
    monitor-enter v0

    .line 21
    monitor-exit v0

    .line 22
    iget-object v1, v1, Lqz0;->k:Ljava/lang/Object;

    .line 23
    .line 24
    check-cast v1, Lb21;

    .line 25
    .line 26
    sget-object v2, Lb11;->a:Ljava/lang/String;

    .line 27
    .line 28
    check-cast v1, Llu;

    .line 29
    .line 30
    iget-object v1, v1, Llu;->c:Lqu;

    .line 31
    .line 32
    iget-object v1, v1, Lqu;->r:Ltm;

    .line 33
    .line 34
    iget-object v2, v1, Ltm;->d:Lh5;

    .line 35
    .line 36
    iget-object v2, v2, Lh5;->m:Ljava/lang/Object;

    .line 37
    .line 38
    check-cast v2, Lmd0;

    .line 39
    .line 40
    invoke-virtual {v1, v2}, Ltm;->h(Lmd0;)Lx3;

    .line 41
    .line 42
    .line 43
    move-result-object v2

    .line 44
    new-instance v3, Laa;

    .line 45
    .line 46
    invoke-direct {v3, v2, v0, v6}, Laa;-><init>(Lx3;Ljava/lang/Object;I)V

    .line 47
    .line 48
    .line 49
    const/16 v0, 0x3fc

    .line 50
    .line 51
    invoke-virtual {v1, v2, v0, v3}, Ltm;->l(Lx3;ILc80;)V

    .line 52
    .line 53
    .line 54
    return-void

    .line 55
    :pswitch_0
    iget-object v1, v0, Ll7;->j:Ljava/lang/Object;

    .line 56
    .line 57
    check-cast v1, Lqz0;

    .line 58
    .line 59
    iget-object v0, v0, Ll7;->k:Ljava/lang/Object;

    .line 60
    .line 61
    check-cast v0, Lg21;

    .line 62
    .line 63
    iget-object v1, v1, Lqz0;->k:Ljava/lang/Object;

    .line 64
    .line 65
    check-cast v1, Lb21;

    .line 66
    .line 67
    sget-object v2, Lb11;->a:Ljava/lang/String;

    .line 68
    .line 69
    check-cast v1, Llu;

    .line 70
    .line 71
    iget-object v1, v1, Llu;->c:Lqu;

    .line 72
    .line 73
    iget-object v1, v1, Lqu;->m:Lf80;

    .line 74
    .line 75
    new-instance v2, Lrm;

    .line 76
    .line 77
    invoke-direct {v2, v0}, Lrm;-><init>(Lg21;)V

    .line 78
    .line 79
    .line 80
    const/16 v0, 0x19

    .line 81
    .line 82
    invoke-virtual {v1, v0, v2}, Lf80;->e(ILc80;)V

    .line 83
    .line 84
    .line 85
    return-void

    .line 86
    :pswitch_1
    iget-object v1, v0, Ll7;->j:Ljava/lang/Object;

    .line 87
    .line 88
    check-cast v1, Lup0;

    .line 89
    .line 90
    iget-object v0, v0, Ll7;->k:Ljava/lang/Object;

    .line 91
    .line 92
    check-cast v0, Llu0;

    .line 93
    .line 94
    iget-object v1, v1, Lup0;->j:Ljava/lang/Object;

    .line 95
    .line 96
    check-cast v1, Lnu0;

    .line 97
    .line 98
    iget-object v1, v1, Lnu0;->e:Lor1;

    .line 99
    .line 100
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 101
    .line 102
    .line 103
    iget-object v1, v1, Lor1;->j:Ljava/lang/Object;

    .line 104
    .line 105
    check-cast v1, Lh10;

    .line 106
    .line 107
    iget-boolean v2, v1, Lh10;->k:Z

    .line 108
    .line 109
    invoke-static {v2}, Lza2;->p(Z)V

    .line 110
    .line 111
    .line 112
    iget-object v2, v0, Llu0;->e:Lv40;

    .line 113
    .line 114
    iget-object v6, v1, Lh10;->h:Ljava/util/HashSet;

    .line 115
    .line 116
    invoke-virtual {v2, v7}, Lv40;->l(I)Ls40;

    .line 117
    .line 118
    .line 119
    move-result-object v2

    .line 120
    :cond_0
    :goto_0
    invoke-virtual {v2}, Ls40;->hasNext()Z

    .line 121
    .line 122
    .line 123
    move-result v9

    .line 124
    if-eqz v9, :cond_8

    .line 125
    .line 126
    invoke-virtual {v2}, Ls40;->next()Ljava/lang/Object;

    .line 127
    .line 128
    .line 129
    move-result-object v9

    .line 130
    check-cast v9, Lju0;

    .line 131
    .line 132
    iget-object v10, v9, Lju0;->a:Ljava/lang/String;

    .line 133
    .line 134
    iget-object v11, v9, Lju0;->c:Lku0;

    .line 135
    .line 136
    iget-object v12, v9, Lju0;->b:Ljava/lang/String;

    .line 137
    .line 138
    invoke-virtual {v6, v10}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 139
    .line 140
    .line 141
    move-result v13

    .line 142
    if-eqz v13, :cond_0

    .line 143
    .line 144
    invoke-virtual {v6, v12}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 145
    .line 146
    .line 147
    move-result v13

    .line 148
    if-eqz v13, :cond_1

    .line 149
    .line 150
    goto :goto_0

    .line 151
    :cond_1
    new-instance v13, Lr40;

    .line 152
    .line 153
    invoke-direct {v13, v3}, Ln40;-><init>(I)V

    .line 154
    .line 155
    .line 156
    new-instance v14, Lr40;

    .line 157
    .line 158
    invoke-direct {v14, v3}, Ln40;-><init>(I)V

    .line 159
    .line 160
    .line 161
    iget-object v15, v1, Lh10;->d:Lv40;

    .line 162
    .line 163
    iget-object v7, v11, Lku0;->c:Lz40;

    .line 164
    .line 165
    invoke-virtual {v15}, Ljava/util/AbstractCollection;->size()I

    .line 166
    .line 167
    .line 168
    move-result v3

    .line 169
    const/4 v8, 0x0

    .line 170
    :cond_2
    :goto_1
    if-ge v8, v3, :cond_4

    .line 171
    .line 172
    invoke-interface {v15, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 173
    .line 174
    .line 175
    move-result-object v16

    .line 176
    add-int/lit8 v8, v8, 0x1

    .line 177
    .line 178
    move-object/from16 v4, v16

    .line 179
    .line 180
    check-cast v4, Lf20;

    .line 181
    .line 182
    iget-object v5, v4, Lf20;->b:Ljava/util/HashMap;

    .line 183
    .line 184
    invoke-virtual {v5, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 185
    .line 186
    .line 187
    move-result-object v5

    .line 188
    check-cast v5, Landroid/net/Uri;

    .line 189
    .line 190
    iget-object v4, v4, Lf20;->a:Le20;

    .line 191
    .line 192
    iget-object v4, v4, Le20;->b:Ljava/lang/String;

    .line 193
    .line 194
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 195
    .line 196
    .line 197
    invoke-virtual {v7, v4}, Lz40;->containsKey(Ljava/lang/Object;)Z

    .line 198
    .line 199
    .line 200
    move-result v16

    .line 201
    if-eqz v16, :cond_3

    .line 202
    .line 203
    invoke-virtual {v7, v4}, Lz40;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 204
    .line 205
    .line 206
    move-result-object v4

    .line 207
    check-cast v4, Landroid/net/Uri;

    .line 208
    .line 209
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 210
    .line 211
    .line 212
    goto :goto_2

    .line 213
    :cond_3
    invoke-static {v5, v11}, Lh10;->b(Landroid/net/Uri;Lku0;)Landroid/net/Uri$Builder;

    .line 214
    .line 215
    .line 216
    move-result-object v4

    .line 217
    invoke-virtual {v4}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    .line 218
    .line 219
    .line 220
    move-result-object v4

    .line 221
    :goto_2
    if-eqz v4, :cond_2

    .line 222
    .line 223
    invoke-virtual {v13, v4}, Ln40;->b(Ljava/lang/Object;)V

    .line 224
    .line 225
    .line 226
    invoke-virtual {v14, v5}, Ln40;->b(Ljava/lang/Object;)V

    .line 227
    .line 228
    .line 229
    goto :goto_1

    .line 230
    :cond_4
    iget-object v3, v1, Lh10;->e:Lv40;

    .line 231
    .line 232
    invoke-static {v9, v3, v13, v14}, Lh10;->d(Lju0;Ljava/util/List;Lr40;Lr40;)V

    .line 233
    .line 234
    .line 235
    iget-object v3, v1, Lh10;->f:Lv40;

    .line 236
    .line 237
    invoke-static {v9, v3, v13, v14}, Lh10;->d(Lju0;Ljava/util/List;Lr40;Lr40;)V

    .line 238
    .line 239
    .line 240
    iget-object v3, v1, Lh10;->g:Lv40;

    .line 241
    .line 242
    invoke-static {v9, v3, v13, v14}, Lh10;->d(Lju0;Ljava/util/List;Lr40;Lr40;)V

    .line 243
    .line 244
    .line 245
    invoke-virtual {v6, v12}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 246
    .line 247
    .line 248
    iget-object v3, v1, Lh10;->b:Lor1;

    .line 249
    .line 250
    if-eqz v3, :cond_7

    .line 251
    .line 252
    invoke-virtual {v13}, Lr40;->f()Lzn0;

    .line 253
    .line 254
    .line 255
    move-result-object v4

    .line 256
    invoke-virtual {v14}, Lr40;->f()Lzn0;

    .line 257
    .line 258
    .line 259
    move-result-object v5

    .line 260
    iget-object v3, v3, Lor1;->j:Ljava/lang/Object;

    .line 261
    .line 262
    check-cast v3, Lon;

    .line 263
    .line 264
    iget-object v3, v3, Lon;->l:Ljava/util/HashMap;

    .line 265
    .line 266
    iget v7, v4, Lzn0;->l:I

    .line 267
    .line 268
    iget v8, v5, Lzn0;->l:I

    .line 269
    .line 270
    if-ne v7, v8, :cond_5

    .line 271
    .line 272
    const/4 v7, 0x1

    .line 273
    goto :goto_3

    .line 274
    :cond_5
    const/4 v7, 0x0

    .line 275
    :goto_3
    invoke-static {v7}, Lza2;->p(Z)V

    .line 276
    .line 277
    .line 278
    const/4 v7, 0x0

    .line 279
    :goto_4
    iget v8, v4, Lzn0;->l:I

    .line 280
    .line 281
    if-ge v7, v8, :cond_7

    .line 282
    .line 283
    invoke-virtual {v5, v7}, Lzn0;->get(I)Ljava/lang/Object;

    .line 284
    .line 285
    .line 286
    move-result-object v8

    .line 287
    invoke-virtual {v3, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 288
    .line 289
    .line 290
    move-result-object v8

    .line 291
    check-cast v8, Lnn;

    .line 292
    .line 293
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 294
    .line 295
    .line 296
    invoke-virtual {v4, v7}, Lzn0;->get(I)Ljava/lang/Object;

    .line 297
    .line 298
    .line 299
    move-result-object v9

    .line 300
    check-cast v9, Landroid/net/Uri;

    .line 301
    .line 302
    iget-object v10, v8, Lnn;->a:Lf20;

    .line 303
    .line 304
    iget-object v10, v10, Lf20;->b:Ljava/util/HashMap;

    .line 305
    .line 306
    invoke-virtual {v10, v12, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 307
    .line 308
    .line 309
    iget-object v10, v8, Lnn;->b:Ljava/util/HashMap;

    .line 310
    .line 311
    invoke-virtual {v10, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 312
    .line 313
    .line 314
    move-result-object v11

    .line 315
    check-cast v11, Lmn;

    .line 316
    .line 317
    if-nez v11, :cond_6

    .line 318
    .line 319
    new-instance v11, Lmn;

    .line 320
    .line 321
    iget-object v13, v8, Lnn;->d:Lon;

    .line 322
    .line 323
    invoke-direct {v11, v13, v9, v12}, Lmn;-><init>(Lon;Landroid/net/Uri;Ljava/lang/String;)V

    .line 324
    .line 325
    .line 326
    invoke-virtual {v10, v9, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 327
    .line 328
    .line 329
    goto :goto_5

    .line 330
    :cond_6
    iget-object v10, v11, Lmn;->j:Ljava/util/HashSet;

    .line 331
    .line 332
    invoke-virtual {v10, v12}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 333
    .line 334
    .line 335
    :goto_5
    invoke-virtual {v3, v9, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 336
    .line 337
    .line 338
    add-int/lit8 v7, v7, 0x1

    .line 339
    .line 340
    goto :goto_4

    .line 341
    :cond_7
    const/4 v3, 0x4

    .line 342
    const/4 v7, 0x0

    .line 343
    goto/16 :goto_0

    .line 344
    .line 345
    :cond_8
    iget-object v0, v0, Llu0;->d:Lv40;

    .line 346
    .line 347
    iput-object v0, v1, Lh10;->m:Lv40;

    .line 348
    .line 349
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    .line 350
    .line 351
    .line 352
    .line 353
    .line 354
    invoke-virtual {v1, v2, v3}, Lh10;->e(J)V

    .line 355
    .line 356
    .line 357
    return-void

    .line 358
    :pswitch_2
    iget-object v1, v0, Ll7;->j:Ljava/lang/Object;

    .line 359
    .line 360
    check-cast v1, Landroidx/media3/exoplayer/video/spherical/SphericalGLSurfaceView;

    .line 361
    .line 362
    iget-object v0, v0, Ll7;->k:Ljava/lang/Object;

    .line 363
    .line 364
    check-cast v0, Landroid/graphics/SurfaceTexture;

    .line 365
    .line 366
    iget-object v2, v1, Landroidx/media3/exoplayer/video/spherical/SphericalGLSurfaceView;->o:Landroid/graphics/SurfaceTexture;

    .line 367
    .line 368
    iget-object v3, v1, Landroidx/media3/exoplayer/video/spherical/SphericalGLSurfaceView;->p:Landroid/view/Surface;

    .line 369
    .line 370
    new-instance v4, Landroid/view/Surface;

    .line 371
    .line 372
    invoke-direct {v4, v0}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    .line 373
    .line 374
    .line 375
    iput-object v0, v1, Landroidx/media3/exoplayer/video/spherical/SphericalGLSurfaceView;->o:Landroid/graphics/SurfaceTexture;

    .line 376
    .line 377
    iput-object v4, v1, Landroidx/media3/exoplayer/video/spherical/SphericalGLSurfaceView;->p:Landroid/view/Surface;

    .line 378
    .line 379
    iget-object v0, v1, Landroidx/media3/exoplayer/video/spherical/SphericalGLSurfaceView;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 380
    .line 381
    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    .line 382
    .line 383
    .line 384
    move-result-object v0

    .line 385
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 386
    .line 387
    .line 388
    move-result v1

    .line 389
    if-eqz v1, :cond_9

    .line 390
    .line 391
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 392
    .line 393
    .line 394
    move-result-object v1

    .line 395
    check-cast v1, Llu;

    .line 396
    .line 397
    iget-object v1, v1, Llu;->c:Lqu;

    .line 398
    .line 399
    invoke-virtual {v1, v4}, Lqu;->x(Landroid/view/Surface;)V

    .line 400
    .line 401
    .line 402
    goto :goto_6

    .line 403
    :cond_9
    if-eqz v2, :cond_a

    .line 404
    .line 405
    invoke-virtual {v2}, Landroid/graphics/SurfaceTexture;->release()V

    .line 406
    .line 407
    .line 408
    :cond_a
    if-eqz v3, :cond_b

    .line 409
    .line 410
    invoke-virtual {v3}, Landroid/view/Surface;->release()V

    .line 411
    .line 412
    .line 413
    :cond_b
    return-void

    .line 414
    :pswitch_3
    iget-object v1, v0, Ll7;->j:Ljava/lang/Object;

    .line 415
    .line 416
    check-cast v1, Ljs0;

    .line 417
    .line 418
    iget-object v0, v0, Ll7;->k:Ljava/lang/Object;

    .line 419
    .line 420
    check-cast v0, Landroid/os/IBinder;

    .line 421
    .line 422
    iget-object v1, v1, Ljs0;->a:Lks0;

    .line 423
    .line 424
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 425
    .line 426
    .line 427
    iget-boolean v2, v1, Lks0;->f:Z

    .line 428
    .line 429
    if-eqz v2, :cond_c

    .line 430
    .line 431
    goto :goto_7

    .line 432
    :cond_c
    const/4 v2, 0x1

    .line 433
    iput-boolean v2, v1, Lks0;->f:Z

    .line 434
    .line 435
    invoke-virtual {v1, v0}, Lks0;->b(Landroid/os/IBinder;)V

    .line 436
    .line 437
    .line 438
    :goto_7
    return-void

    .line 439
    :pswitch_4
    iget-object v1, v0, Ll7;->j:Ljava/lang/Object;

    .line 440
    .line 441
    check-cast v1, Lb6;

    .line 442
    .line 443
    iget-object v0, v0, Ll7;->k:Ljava/lang/Object;

    .line 444
    .line 445
    check-cast v0, Landroid/graphics/Typeface;

    .line 446
    .line 447
    invoke-virtual {v1, v0}, Lb6;->e(Landroid/graphics/Typeface;)V

    .line 448
    .line 449
    .line 450
    return-void

    .line 451
    :pswitch_5
    iget-object v1, v0, Ll7;->j:Ljava/lang/Object;

    .line 452
    .line 453
    check-cast v1, Lb5;

    .line 454
    .line 455
    iget-object v0, v0, Ll7;->k:Ljava/lang/Object;

    .line 456
    .line 457
    check-cast v0, Landroid/content/Context;

    .line 458
    .line 459
    iget-object v1, v1, Lb5;->b:Ljava/lang/Object;

    .line 460
    .line 461
    check-cast v1, Loh0;

    .line 462
    .line 463
    const-string v3, "connectivity"

    .line 464
    .line 465
    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 466
    .line 467
    .line 468
    move-result-object v3

    .line 469
    check-cast v3, Landroid/net/ConnectivityManager;

    .line 470
    .line 471
    if-nez v3, :cond_e

    .line 472
    .line 473
    :catch_0
    :cond_d
    const/4 v2, 0x0

    .line 474
    goto :goto_9

    .line 475
    :cond_e
    :try_start_0
    invoke-virtual {v3}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    .line 476
    .line 477
    .line 478
    move-result-object v3
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 479
    if-eqz v3, :cond_14

    .line 480
    .line 481
    invoke-virtual {v3}, Landroid/net/NetworkInfo;->isConnected()Z

    .line 482
    .line 483
    .line 484
    move-result v4

    .line 485
    if-nez v4, :cond_f

    .line 486
    .line 487
    goto :goto_8

    .line 488
    :cond_f
    invoke-virtual {v3}, Landroid/net/NetworkInfo;->getType()I

    .line 489
    .line 490
    .line 491
    move-result v4

    .line 492
    const/16 v5, 0x9

    .line 493
    .line 494
    const/4 v7, 0x6

    .line 495
    if-eqz v4, :cond_12

    .line 496
    .line 497
    const/4 v8, 0x1

    .line 498
    if-eq v4, v8, :cond_15

    .line 499
    .line 500
    const/4 v8, 0x4

    .line 501
    if-eq v4, v8, :cond_13

    .line 502
    .line 503
    if-eq v4, v6, :cond_13

    .line 504
    .line 505
    if-eq v4, v7, :cond_11

    .line 506
    .line 507
    if-eq v4, v5, :cond_10

    .line 508
    .line 509
    const/16 v2, 0x8

    .line 510
    .line 511
    goto :goto_9

    .line 512
    :cond_10
    const/4 v2, 0x7

    .line 513
    goto :goto_9

    .line 514
    :cond_11
    :pswitch_6
    move v2, v6

    .line 515
    goto :goto_9

    .line 516
    :cond_12
    const/4 v8, 0x4

    .line 517
    :cond_13
    invoke-virtual {v3}, Landroid/net/NetworkInfo;->getSubtype()I

    .line 518
    .line 519
    .line 520
    move-result v3

    .line 521
    packed-switch v3, :pswitch_data_1

    .line 522
    .line 523
    .line 524
    :pswitch_7
    move v2, v7

    .line 525
    goto :goto_9

    .line 526
    :pswitch_8
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 527
    .line 528
    const/16 v3, 0x1d

    .line 529
    .line 530
    if-lt v2, v3, :cond_d

    .line 531
    .line 532
    move v2, v5

    .line 533
    goto :goto_9

    .line 534
    :pswitch_9
    move v2, v8

    .line 535
    goto :goto_9

    .line 536
    :pswitch_a
    const/4 v2, 0x3

    .line 537
    goto :goto_9

    .line 538
    :cond_14
    :goto_8
    const/4 v2, 0x1

    .line 539
    :cond_15
    :goto_9
    :pswitch_b
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 540
    .line 541
    const/16 v4, 0x1f

    .line 542
    .line 543
    if-lt v3, v4, :cond_16

    .line 544
    .line 545
    if-ne v2, v6, :cond_16

    .line 546
    .line 547
    invoke-static {v0, v1}, Lj8;->a(Landroid/content/Context;Loh0;)V

    .line 548
    .line 549
    .line 550
    goto :goto_a

    .line 551
    :cond_16
    invoke-virtual {v1, v2}, Loh0;->c(I)V

    .line 552
    .line 553
    .line 554
    :goto_a
    return-void

    .line 555
    :pswitch_c
    iget-object v1, v0, Ll7;->j:Ljava/lang/Object;

    .line 556
    .line 557
    check-cast v1, Loh0;

    .line 558
    .line 559
    iget-object v0, v0, Ll7;->k:Ljava/lang/Object;

    .line 560
    .line 561
    check-cast v0, Landroid/content/Context;

    .line 562
    .line 563
    new-instance v3, Landroid/content/IntentFilter;

    .line 564
    .line 565
    invoke-direct {v3}, Landroid/content/IntentFilter;-><init>()V

    .line 566
    .line 567
    .line 568
    const-string v4, "android.net.conn.CONNECTIVITY_CHANGE"

    .line 569
    .line 570
    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 571
    .line 572
    .line 573
    new-instance v4, Lb5;

    .line 574
    .line 575
    invoke-direct {v4, v1, v2}, Lb5;-><init>(Ljava/lang/Object;I)V

    .line 576
    .line 577
    .line 578
    invoke-virtual {v0, v4, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 579
    .line 580
    .line 581
    return-void

    .line 582
    :pswitch_d
    iget-object v1, v0, Ll7;->j:Ljava/lang/Object;

    .line 583
    .line 584
    check-cast v1, Lkj;

    .line 585
    .line 586
    iget-object v0, v0, Ll7;->k:Ljava/lang/Object;

    .line 587
    .line 588
    check-cast v0, Lrd0;

    .line 589
    .line 590
    invoke-interface {v1, v0}, Lkj;->accept(Ljava/lang/Object;)V

    .line 591
    .line 592
    .line 593
    return-void

    .line 594
    :pswitch_e
    iget-object v1, v0, Ll7;->j:Ljava/lang/Object;

    .line 595
    .line 596
    check-cast v1, Lgd0;

    .line 597
    .line 598
    iget-object v0, v0, Ll7;->k:Ljava/lang/Object;

    .line 599
    .line 600
    check-cast v0, Landroid/media/metrics/PlaybackStateEvent;

    .line 601
    .line 602
    invoke-static {v1, v0}, Lgd0;->e(Lgd0;Landroid/media/metrics/PlaybackStateEvent;)V

    .line 603
    .line 604
    .line 605
    return-void

    .line 606
    :pswitch_f
    iget-object v1, v0, Ll7;->j:Ljava/lang/Object;

    .line 607
    .line 608
    check-cast v1, Lgd0;

    .line 609
    .line 610
    iget-object v0, v0, Ll7;->k:Ljava/lang/Object;

    .line 611
    .line 612
    check-cast v0, Landroid/media/metrics/PlaybackMetrics;

    .line 613
    .line 614
    invoke-static {v1, v0}, Lgd0;->b(Lgd0;Landroid/media/metrics/PlaybackMetrics;)V

    .line 615
    .line 616
    .line 617
    return-void

    .line 618
    :pswitch_10
    iget-object v1, v0, Ll7;->j:Ljava/lang/Object;

    .line 619
    .line 620
    check-cast v1, Lgd0;

    .line 621
    .line 622
    iget-object v0, v0, Ll7;->k:Ljava/lang/Object;

    .line 623
    .line 624
    check-cast v0, Landroid/media/metrics/PlaybackErrorEvent;

    .line 625
    .line 626
    invoke-static {v1, v0}, Lgd0;->a(Lgd0;Landroid/media/metrics/PlaybackErrorEvent;)V

    .line 627
    .line 628
    .line 629
    return-void

    .line 630
    :pswitch_11
    iget-object v1, v0, Ll7;->j:Ljava/lang/Object;

    .line 631
    .line 632
    check-cast v1, Lgd0;

    .line 633
    .line 634
    iget-object v0, v0, Ll7;->k:Ljava/lang/Object;

    .line 635
    .line 636
    check-cast v0, Landroid/media/metrics/NetworkEvent;

    .line 637
    .line 638
    invoke-static {v1, v0}, Lgd0;->c(Lgd0;Landroid/media/metrics/NetworkEvent;)V

    .line 639
    .line 640
    .line 641
    return-void

    .line 642
    :pswitch_12
    iget-object v1, v0, Ll7;->j:Ljava/lang/Object;

    .line 643
    .line 644
    check-cast v1, Lgd0;

    .line 645
    .line 646
    iget-object v0, v0, Ll7;->k:Ljava/lang/Object;

    .line 647
    .line 648
    check-cast v0, Landroid/media/metrics/TrackChangeEvent;

    .line 649
    .line 650
    invoke-static {v1, v0}, Lgd0;->d(Lgd0;Landroid/media/metrics/TrackChangeEvent;)V

    .line 651
    .line 652
    .line 653
    return-void

    .line 654
    :pswitch_13
    iget-object v1, v0, Ll7;->j:Ljava/lang/Object;

    .line 655
    .line 656
    check-cast v1, Lgc0;

    .line 657
    .line 658
    iget-object v0, v0, Ll7;->k:Ljava/lang/Object;

    .line 659
    .line 660
    check-cast v0, Lm5;

    .line 661
    .line 662
    iget-object v2, v1, Lgc0;->L:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 663
    .line 664
    iget-object v3, v1, Lgc0;->F:Lgm;

    .line 665
    .line 666
    const/4 v4, 0x0

    .line 667
    invoke-virtual {v1, v0, v3, v4}, Lxc;->A(Lm5;Lgm;I)I

    .line 668
    .line 669
    .line 670
    move-result v0

    .line 671
    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 672
    .line 673
    .line 674
    return-void

    .line 675
    :pswitch_14
    iget-object v1, v0, Ll7;->j:Ljava/lang/Object;

    .line 676
    .line 677
    check-cast v1, Ljava/util/concurrent/CountDownLatch;

    .line 678
    .line 679
    iget-object v0, v0, Ll7;->k:Ljava/lang/Object;

    .line 680
    .line 681
    check-cast v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 682
    .line 683
    invoke-static {v1, v0}, Lcom/local/deepseekshell/MainActivity;->e0(Ljava/util/concurrent/CountDownLatch;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    .line 684
    .line 685
    .line 686
    return-void

    .line 687
    :pswitch_15
    iget-object v1, v0, Ll7;->j:Ljava/lang/Object;

    .line 688
    .line 689
    check-cast v1, Lcom/local/deepseekshell/MainActivity;

    .line 690
    .line 691
    iget-object v0, v0, Ll7;->k:Ljava/lang/Object;

    .line 692
    .line 693
    check-cast v0, Ljava/lang/String;

    .line 694
    .line 695
    invoke-static {v1, v0}, Lcom/local/deepseekshell/MainActivity;->P0(Lcom/local/deepseekshell/MainActivity;Ljava/lang/String;)V

    .line 696
    .line 697
    .line 698
    return-void

    .line 699
    :pswitch_16
    iget-object v1, v0, Ll7;->j:Ljava/lang/Object;

    .line 700
    .line 701
    check-cast v1, Lk20;

    .line 702
    .line 703
    iget-object v0, v0, Ll7;->k:Ljava/lang/Object;

    .line 704
    .line 705
    check-cast v0, Li10;

    .line 706
    .line 707
    iget-object v1, v1, Lk20;->k:Lup0;

    .line 708
    .line 709
    iget-object v0, v0, Li10;->m:Landroid/net/Uri;

    .line 710
    .line 711
    iget-object v1, v1, Lup0;->j:Ljava/lang/Object;

    .line 712
    .line 713
    check-cast v1, Lj10;

    .line 714
    .line 715
    iget-object v1, v1, Lj10;->j:Lon;

    .line 716
    .line 717
    iget-object v1, v1, Lon;->l:Ljava/util/HashMap;

    .line 718
    .line 719
    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 720
    .line 721
    .line 722
    move-result-object v1

    .line 723
    check-cast v1, Lnn;

    .line 724
    .line 725
    if-eqz v1, :cond_17

    .line 726
    .line 727
    const/4 v2, 0x1

    .line 728
    invoke-static {v1, v0, v2}, Lnn;->b(Lnn;Landroid/net/Uri;Z)V

    .line 729
    .line 730
    .line 731
    :cond_17
    return-void

    .line 732
    :pswitch_17
    iget-object v1, v0, Ll7;->j:Ljava/lang/Object;

    .line 733
    .line 734
    check-cast v1, Lh10;

    .line 735
    .line 736
    iget-object v0, v0, Ll7;->k:Ljava/lang/Object;

    .line 737
    .line 738
    check-cast v0, Ljava/lang/String;

    .line 739
    .line 740
    iget-boolean v2, v1, Lh10;->k:Z

    .line 741
    .line 742
    invoke-static {v2}, Lza2;->p(Z)V

    .line 743
    .line 744
    .line 745
    iget-object v2, v1, Lh10;->i:Ljava/util/HashSet;

    .line 746
    .line 747
    invoke-virtual {v2, v0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 748
    .line 749
    .line 750
    iget-object v0, v1, Lh10;->m:Lv40;

    .line 751
    .line 752
    if-eqz v0, :cond_18

    .line 753
    .line 754
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    .line 755
    .line 756
    .line 757
    .line 758
    .line 759
    invoke-virtual {v1, v2, v3}, Lh10;->e(J)V

    .line 760
    .line 761
    .line 762
    :cond_18
    return-void

    .line 763
    :pswitch_18
    iget-object v1, v0, Ll7;->j:Ljava/lang/Object;

    .line 764
    .line 765
    check-cast v1, Lorg/mozilla/geckoview/GeckoResult;

    .line 766
    .line 767
    iget-object v0, v0, Ll7;->k:Ljava/lang/Object;

    .line 768
    .line 769
    check-cast v0, Lorg/mozilla/geckoview/GeckoResult;

    .line 770
    .line 771
    invoke-static {v1, v0}, Lorg/mozilla/geckoview/GeckoResult;->j(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoResult;)V

    .line 772
    .line 773
    .line 774
    return-void

    .line 775
    :pswitch_19
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    .line 776
    .line 777
    .line 778
    .line 779
    .line 780
    iget-object v1, v0, Ll7;->j:Ljava/lang/Object;

    .line 781
    .line 782
    move-object v4, v1

    .line 783
    check-cast v4, Lqu;

    .line 784
    .line 785
    iget-object v0, v0, Ll7;->k:Ljava/lang/Object;

    .line 786
    .line 787
    check-cast v0, Lvu;

    .line 788
    .line 789
    iget v1, v4, Lqu;->G:I

    .line 790
    .line 791
    iget v5, v0, Lvu;->a:I

    .line 792
    .line 793
    sub-int/2addr v1, v5

    .line 794
    iput v1, v4, Lqu;->G:I

    .line 795
    .line 796
    iget-boolean v5, v0, Lvu;->c:Z

    .line 797
    .line 798
    if-eqz v5, :cond_19

    .line 799
    .line 800
    iget v5, v0, Lvu;->d:I

    .line 801
    .line 802
    iput v5, v4, Lqu;->H:I

    .line 803
    .line 804
    const/4 v8, 0x1

    .line 805
    iput-boolean v8, v4, Lqu;->I:Z

    .line 806
    .line 807
    :cond_19
    if-nez v1, :cond_25

    .line 808
    .line 809
    iget-object v1, v0, Lvu;->e:Ljava/lang/Object;

    .line 810
    .line 811
    check-cast v1, Ldk0;

    .line 812
    .line 813
    iget-object v1, v1, Ldk0;->a:Lzx0;

    .line 814
    .line 815
    iget-object v5, v4, Lqu;->Y:Ldk0;

    .line 816
    .line 817
    iget-object v5, v5, Ldk0;->a:Lzx0;

    .line 818
    .line 819
    invoke-virtual {v5}, Lzx0;->p()Z

    .line 820
    .line 821
    .line 822
    move-result v5

    .line 823
    const/4 v6, -0x1

    .line 824
    if-nez v5, :cond_1a

    .line 825
    .line 826
    invoke-virtual {v1}, Lzx0;->p()Z

    .line 827
    .line 828
    .line 829
    move-result v5

    .line 830
    if-eqz v5, :cond_1a

    .line 831
    .line 832
    iput v6, v4, Lqu;->Z:I

    .line 833
    .line 834
    const-wide/16 v7, 0x0

    .line 835
    .line 836
    iput-wide v7, v4, Lqu;->a0:J

    .line 837
    .line 838
    :cond_1a
    invoke-virtual {v1}, Lzx0;->p()Z

    .line 839
    .line 840
    .line 841
    move-result v5

    .line 842
    if-nez v5, :cond_1c

    .line 843
    .line 844
    move-object v5, v1

    .line 845
    check-cast v5, Lwk0;

    .line 846
    .line 847
    iget-object v5, v5, Lwk0;->h:[Lzx0;

    .line 848
    .line 849
    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 850
    .line 851
    .line 852
    move-result-object v5

    .line 853
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 854
    .line 855
    .line 856
    move-result v7

    .line 857
    iget-object v8, v4, Lqu;->p:Ljava/util/ArrayList;

    .line 858
    .line 859
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 860
    .line 861
    .line 862
    move-result v8

    .line 863
    if-ne v7, v8, :cond_1b

    .line 864
    .line 865
    const/4 v7, 0x1

    .line 866
    goto :goto_b

    .line 867
    :cond_1b
    const/4 v7, 0x0

    .line 868
    :goto_b
    invoke-static {v7}, Lza2;->p(Z)V

    .line 869
    .line 870
    .line 871
    const/4 v7, 0x0

    .line 872
    :goto_c
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 873
    .line 874
    .line 875
    move-result v8

    .line 876
    if-ge v7, v8, :cond_1c

    .line 877
    .line 878
    iget-object v8, v4, Lqu;->p:Ljava/util/ArrayList;

    .line 879
    .line 880
    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 881
    .line 882
    .line 883
    move-result-object v8

    .line 884
    check-cast v8, Lnu;

    .line 885
    .line 886
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 887
    .line 888
    .line 889
    move-result-object v9

    .line 890
    check-cast v9, Lzx0;

    .line 891
    .line 892
    iput-object v9, v8, Lnu;->b:Lzx0;

    .line 893
    .line 894
    add-int/lit8 v7, v7, 0x1

    .line 895
    .line 896
    goto :goto_c

    .line 897
    :cond_1c
    iget-boolean v5, v4, Lqu;->I:Z

    .line 898
    .line 899
    if-eqz v5, :cond_24

    .line 900
    .line 901
    iget-object v5, v0, Lvu;->e:Ljava/lang/Object;

    .line 902
    .line 903
    check-cast v5, Ldk0;

    .line 904
    .line 905
    iget-object v5, v5, Ldk0;->a:Lzx0;

    .line 906
    .line 907
    invoke-virtual {v5}, Lzx0;->p()Z

    .line 908
    .line 909
    .line 910
    move-result v5

    .line 911
    if-eqz v5, :cond_1d

    .line 912
    .line 913
    iget-object v5, v4, Lqu;->Y:Ldk0;

    .line 914
    .line 915
    iget-object v5, v5, Ldk0;->a:Lzx0;

    .line 916
    .line 917
    invoke-virtual {v5}, Lzx0;->p()Z

    .line 918
    .line 919
    .line 920
    move-result v5

    .line 921
    if-eqz v5, :cond_1d

    .line 922
    .line 923
    const/4 v5, 0x1

    .line 924
    goto :goto_d

    .line 925
    :cond_1d
    const/4 v5, 0x0

    .line 926
    :goto_d
    iget-object v7, v0, Lvu;->e:Ljava/lang/Object;

    .line 927
    .line 928
    check-cast v7, Ldk0;

    .line 929
    .line 930
    iget-object v7, v7, Ldk0;->b:Lmd0;

    .line 931
    .line 932
    iget-object v8, v4, Lqu;->Y:Ldk0;

    .line 933
    .line 934
    iget-object v8, v8, Ldk0;->b:Lmd0;

    .line 935
    .line 936
    invoke-virtual {v7, v8}, Lmd0;->b(Lmd0;)Z

    .line 937
    .line 938
    .line 939
    move-result v7

    .line 940
    iget-object v8, v0, Lvu;->e:Ljava/lang/Object;

    .line 941
    .line 942
    check-cast v8, Ldk0;

    .line 943
    .line 944
    iget-wide v8, v8, Ldk0;->d:J

    .line 945
    .line 946
    iget-object v10, v4, Lqu;->Y:Ldk0;

    .line 947
    .line 948
    iget-wide v10, v10, Ldk0;->s:J

    .line 949
    .line 950
    cmp-long v8, v8, v10

    .line 951
    .line 952
    if-nez v8, :cond_1e

    .line 953
    .line 954
    const/4 v8, 0x1

    .line 955
    goto :goto_e

    .line 956
    :cond_1e
    const/4 v8, 0x0

    .line 957
    :goto_e
    if-nez v5, :cond_20

    .line 958
    .line 959
    if-eqz v7, :cond_1f

    .line 960
    .line 961
    if-nez v8, :cond_20

    .line 962
    .line 963
    :cond_1f
    const/4 v8, 0x1

    .line 964
    goto :goto_f

    .line 965
    :cond_20
    const/4 v8, 0x0

    .line 966
    :goto_f
    if-eqz v8, :cond_23

    .line 967
    .line 968
    invoke-virtual {v4}, Lqu;->g()I

    .line 969
    .line 970
    .line 971
    move-result v6

    .line 972
    invoke-virtual {v1}, Lzx0;->p()Z

    .line 973
    .line 974
    .line 975
    move-result v2

    .line 976
    if-nez v2, :cond_22

    .line 977
    .line 978
    iget-object v2, v0, Lvu;->e:Ljava/lang/Object;

    .line 979
    .line 980
    check-cast v2, Ldk0;

    .line 981
    .line 982
    iget-object v2, v2, Ldk0;->b:Lmd0;

    .line 983
    .line 984
    invoke-virtual {v2}, Lmd0;->c()Z

    .line 985
    .line 986
    .line 987
    move-result v2

    .line 988
    if-eqz v2, :cond_21

    .line 989
    .line 990
    goto :goto_10

    .line 991
    :cond_21
    iget-object v2, v0, Lvu;->e:Ljava/lang/Object;

    .line 992
    .line 993
    check-cast v2, Ldk0;

    .line 994
    .line 995
    iget-object v3, v2, Ldk0;->b:Lmd0;

    .line 996
    .line 997
    iget-wide v9, v2, Ldk0;->d:J

    .line 998
    .line 999
    iget-object v2, v3, Lmd0;->a:Ljava/lang/Object;

    .line 1000
    .line 1001
    iget-object v3, v4, Lqu;->o:Lxx0;

    .line 1002
    .line 1003
    invoke-virtual {v1, v2, v3}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 1004
    .line 1005
    .line 1006
    iget-wide v1, v3, Lxx0;->e:J

    .line 1007
    .line 1008
    add-long/2addr v9, v1

    .line 1009
    move-wide v1, v9

    .line 1010
    goto :goto_11

    .line 1011
    :cond_22
    :goto_10
    iget-object v1, v0, Lvu;->e:Ljava/lang/Object;

    .line 1012
    .line 1013
    check-cast v1, Ldk0;

    .line 1014
    .line 1015
    iget-wide v1, v1, Ldk0;->d:J

    .line 1016
    .line 1017
    :goto_11
    move-wide v9, v1

    .line 1018
    :goto_12
    move v11, v6

    .line 1019
    move v7, v8

    .line 1020
    const/4 v1, 0x0

    .line 1021
    goto :goto_13

    .line 1022
    :cond_23
    move-wide v9, v2

    .line 1023
    goto :goto_12

    .line 1024
    :cond_24
    move-wide v9, v2

    .line 1025
    move v11, v6

    .line 1026
    const/4 v1, 0x0

    .line 1027
    const/4 v7, 0x0

    .line 1028
    :goto_13
    iput-boolean v1, v4, Lqu;->I:Z

    .line 1029
    .line 1030
    iget-object v0, v0, Lvu;->e:Ljava/lang/Object;

    .line 1031
    .line 1032
    move-object v5, v0

    .line 1033
    check-cast v5, Ldk0;

    .line 1034
    .line 1035
    const/4 v6, 0x1

    .line 1036
    iget v8, v4, Lqu;->H:I

    .line 1037
    .line 1038
    invoke-virtual/range {v4 .. v11}, Lqu;->A(Ldk0;IZIJI)V

    .line 1039
    .line 1040
    .line 1041
    :cond_25
    return-void

    .line 1042
    :pswitch_1a
    iget-object v1, v0, Ll7;->j:Ljava/lang/Object;

    .line 1043
    .line 1044
    check-cast v1, Lm5;

    .line 1045
    .line 1046
    iget-object v0, v0, Ll7;->k:Ljava/lang/Object;

    .line 1047
    .line 1048
    check-cast v0, Lg21;

    .line 1049
    .line 1050
    iget-object v1, v1, Lm5;->k:Ljava/lang/Object;

    .line 1051
    .line 1052
    check-cast v1, Lyo;

    .line 1053
    .line 1054
    iget-object v1, v1, Lyo;->i:Ld21;

    .line 1055
    .line 1056
    invoke-interface {v1, v0}, Ld21;->onVideoSizeChanged(Lg21;)V

    .line 1057
    .line 1058
    .line 1059
    return-void

    .line 1060
    :pswitch_1b
    iget-object v1, v0, Ll7;->j:Ljava/lang/Object;

    .line 1061
    .line 1062
    check-cast v1, Lmn;

    .line 1063
    .line 1064
    iget-object v0, v0, Ll7;->k:Ljava/lang/Object;

    .line 1065
    .line 1066
    check-cast v0, Landroid/net/Uri;

    .line 1067
    .line 1068
    const/4 v4, 0x0

    .line 1069
    iput-boolean v4, v1, Lmn;->r:Z

    .line 1070
    .line 1071
    iget-object v2, v1, Lmn;->c:Landroid/net/Uri;

    .line 1072
    .line 1073
    iget-object v3, v1, Lmn;->u:Lon;

    .line 1074
    .line 1075
    iget-object v3, v3, Lon;->z:Landroid/net/Uri;

    .line 1076
    .line 1077
    invoke-virtual {v2, v3}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    .line 1078
    .line 1079
    .line 1080
    move-result v2

    .line 1081
    if-nez v2, :cond_26

    .line 1082
    .line 1083
    iget-boolean v2, v1, Lmn;->t:Z

    .line 1084
    .line 1085
    if-eqz v2, :cond_27

    .line 1086
    .line 1087
    :cond_26
    invoke-virtual {v1, v0}, Lmn;->b(Landroid/net/Uri;)V

    .line 1088
    .line 1089
    .line 1090
    :cond_27
    return-void

    .line 1091
    :pswitch_1c
    iget-object v1, v0, Ll7;->j:Ljava/lang/Object;

    .line 1092
    .line 1093
    check-cast v1, Lq4;

    .line 1094
    .line 1095
    iget-object v0, v0, Ll7;->k:Ljava/lang/Object;

    .line 1096
    .line 1097
    check-cast v0, Lom;

    .line 1098
    .line 1099
    iget-object v2, v1, Lq4;->f:Ljava/lang/Object;

    .line 1100
    .line 1101
    invoke-virtual {v0, v2}, Lom;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1102
    .line 1103
    .line 1104
    move-result-object v0

    .line 1105
    iput-object v0, v1, Lq4;->f:Ljava/lang/Object;

    .line 1106
    .line 1107
    new-instance v2, Lec;

    .line 1108
    .line 1109
    const/4 v8, 0x1

    .line 1110
    invoke-direct {v2, v1, v0, v8}, Lec;-><init>(Lq4;Ljava/lang/Object;I)V

    .line 1111
    .line 1112
    .line 1113
    iget-object v0, v1, Lq4;->c:Ljava/lang/Object;

    .line 1114
    .line 1115
    check-cast v0, Ltw0;

    .line 1116
    .line 1117
    iget-object v1, v0, Ltw0;->a:Landroid/os/Handler;

    .line 1118
    .line 1119
    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    .line 1120
    .line 1121
    .line 1122
    move-result-object v1

    .line 1123
    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    .line 1124
    .line 1125
    .line 1126
    move-result-object v1

    .line 1127
    invoke-virtual {v1}, Ljava/lang/Thread;->isAlive()Z

    .line 1128
    .line 1129
    .line 1130
    move-result v1

    .line 1131
    if-nez v1, :cond_28

    .line 1132
    .line 1133
    goto :goto_14

    .line 1134
    :cond_28
    invoke-virtual {v0, v2}, Ltw0;->d(Ljava/lang/Runnable;)V

    .line 1135
    .line 1136
    .line 1137
    :goto_14
    return-void

    .line 1138
    :pswitch_1d
    iget-object v1, v0, Ll7;->j:Ljava/lang/Object;

    .line 1139
    .line 1140
    check-cast v1, Lk9;

    .line 1141
    .line 1142
    iget-object v0, v0, Ll7;->k:Ljava/lang/Object;

    .line 1143
    .line 1144
    check-cast v0, Landroid/media/AudioDeviceInfo;

    .line 1145
    .line 1146
    iget-object v2, v1, Lk9;->m:Ljava/lang/Object;

    .line 1147
    .line 1148
    check-cast v2, Lt9;

    .line 1149
    .line 1150
    if-nez v2, :cond_29

    .line 1151
    .line 1152
    goto :goto_15

    .line 1153
    :cond_29
    iget-object v1, v1, Lk9;->k:Ljava/lang/Object;

    .line 1154
    .line 1155
    check-cast v1, Ly31;

    .line 1156
    .line 1157
    iget-object v1, v1, Ly31;->j:Ljava/lang/Object;

    .line 1158
    .line 1159
    check-cast v1, Lda;

    .line 1160
    .line 1161
    iget-object v1, v1, Lda;->i:Lg8;

    .line 1162
    .line 1163
    if-eqz v1, :cond_2b

    .line 1164
    .line 1165
    iget-object v2, v1, Lg8;->i:Landroid/media/AudioDeviceInfo;

    .line 1166
    .line 1167
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1168
    .line 1169
    .line 1170
    move-result v2

    .line 1171
    if-eqz v2, :cond_2a

    .line 1172
    .line 1173
    goto :goto_15

    .line 1174
    :cond_2a
    iput-object v0, v1, Lg8;->i:Landroid/media/AudioDeviceInfo;

    .line 1175
    .line 1176
    iget-object v2, v1, Lg8;->a:Landroid/content/Context;

    .line 1177
    .line 1178
    iget-object v3, v1, Lg8;->j:Lz7;

    .line 1179
    .line 1180
    invoke-virtual {v1}, Lg8;->a()Ljava/util/List;

    .line 1181
    .line 1182
    .line 1183
    move-result-object v4

    .line 1184
    sget-object v5, Ld8;->e:Lzn0;

    .line 1185
    .line 1186
    new-instance v5, Landroid/content/IntentFilter;

    .line 1187
    .line 1188
    const-string v6, "android.media.action.HDMI_AUDIO_PLUG"

    .line 1189
    .line 1190
    invoke-direct {v5, v6}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 1191
    .line 1192
    .line 1193
    const/4 v6, 0x0

    .line 1194
    invoke-virtual {v2, v6, v5}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 1195
    .line 1196
    .line 1197
    move-result-object v5

    .line 1198
    invoke-static {v2, v5, v3, v0, v4}, Ld8;->b(Landroid/content/Context;Landroid/content/Intent;Lz7;Landroid/media/AudioDeviceInfo;Ljava/util/List;)Ld8;

    .line 1199
    .line 1200
    .line 1201
    move-result-object v0

    .line 1202
    invoke-virtual {v1, v0}, Lg8;->b(Ld8;)V

    .line 1203
    .line 1204
    .line 1205
    :cond_2b
    :goto_15
    return-void

    .line 1206
    :pswitch_1e
    iget-object v1, v0, Ll7;->j:Ljava/lang/Object;

    .line 1207
    .line 1208
    check-cast v1, Lk9;

    .line 1209
    .line 1210
    iget-object v0, v0, Ll7;->k:Ljava/lang/Object;

    .line 1211
    .line 1212
    check-cast v0, Landroid/media/AudioRouting;

    .line 1213
    .line 1214
    invoke-interface {v0}, Landroid/media/AudioRouting;->getRoutedDevice()Landroid/media/AudioDeviceInfo;

    .line 1215
    .line 1216
    .line 1217
    move-result-object v0

    .line 1218
    if-eqz v0, :cond_2c

    .line 1219
    .line 1220
    iget-object v2, v1, Lk9;->l:Ljava/lang/Object;

    .line 1221
    .line 1222
    check-cast v2, Landroid/os/Handler;

    .line 1223
    .line 1224
    new-instance v3, Ll7;

    .line 1225
    .line 1226
    invoke-direct {v3, v6, v1, v0}, Ll7;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 1227
    .line 1228
    .line 1229
    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1230
    .line 1231
    .line 1232
    :cond_2c
    return-void

    .line 1233
    :pswitch_1f
    iget-object v1, v0, Ll7;->j:Ljava/lang/Object;

    .line 1234
    .line 1235
    check-cast v1, Lm5;

    .line 1236
    .line 1237
    iget-object v0, v0, Ll7;->k:Ljava/lang/Object;

    .line 1238
    .line 1239
    check-cast v0, Lhh;

    .line 1240
    .line 1241
    iget-object v1, v1, Lm5;->k:Ljava/lang/Object;

    .line 1242
    .line 1243
    check-cast v1, Llu;

    .line 1244
    .line 1245
    sget-object v2, Lb11;->a:Ljava/lang/String;

    .line 1246
    .line 1247
    iget-object v1, v1, Llu;->c:Lqu;

    .line 1248
    .line 1249
    iget-object v1, v1, Lqu;->E:Lm5;

    .line 1250
    .line 1251
    invoke-static {v1, v0}, Lm5;->a(Lm5;Lhh;)V

    .line 1252
    .line 1253
    .line 1254
    return-void

    .line 1255
    :pswitch_20
    iget-object v1, v0, Ll7;->j:Ljava/lang/Object;

    .line 1256
    .line 1257
    check-cast v1, Lm5;

    .line 1258
    .line 1259
    iget-object v0, v0, Ll7;->k:Ljava/lang/Object;

    .line 1260
    .line 1261
    check-cast v0, Ldm;

    .line 1262
    .line 1263
    monitor-enter v0

    .line 1264
    monitor-exit v0

    .line 1265
    iget-object v0, v1, Lm5;->k:Ljava/lang/Object;

    .line 1266
    .line 1267
    check-cast v0, Llu;

    .line 1268
    .line 1269
    sget-object v1, Lb11;->a:Ljava/lang/String;

    .line 1270
    .line 1271
    iget-object v0, v0, Llu;->c:Lqu;

    .line 1272
    .line 1273
    iget-object v0, v0, Lqu;->r:Ltm;

    .line 1274
    .line 1275
    iget-object v1, v0, Ltm;->d:Lh5;

    .line 1276
    .line 1277
    iget-object v1, v1, Lh5;->m:Ljava/lang/Object;

    .line 1278
    .line 1279
    check-cast v1, Lmd0;

    .line 1280
    .line 1281
    invoke-virtual {v0, v1}, Ltm;->h(Lmd0;)Lx3;

    .line 1282
    .line 1283
    .line 1284
    move-result-object v1

    .line 1285
    new-instance v2, Lnm;

    .line 1286
    .line 1287
    const/16 v3, 0xd

    .line 1288
    .line 1289
    invoke-direct {v2, v3}, Lnm;-><init>(I)V

    .line 1290
    .line 1291
    .line 1292
    const/16 v3, 0x3f5

    .line 1293
    .line 1294
    invoke-virtual {v0, v1, v3, v2}, Ltm;->l(Lx3;ILc80;)V

    .line 1295
    .line 1296
    .line 1297
    return-void

    .line 1298
    :pswitch_21
    iget-object v1, v0, Ll7;->j:Ljava/lang/Object;

    .line 1299
    .line 1300
    check-cast v1, Landroid/content/Context;

    .line 1301
    .line 1302
    iget-object v0, v0, Ll7;->k:Ljava/lang/Object;

    .line 1303
    .line 1304
    check-cast v0, Lxi;

    .line 1305
    .line 1306
    const-string v2, "audio"

    .line 1307
    .line 1308
    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 1309
    .line 1310
    .line 1311
    move-result-object v1

    .line 1312
    check-cast v1, Landroid/media/AudioManager;

    .line 1313
    .line 1314
    sput-object v1, Lo8;->a:Landroid/media/AudioManager;

    .line 1315
    .line 1316
    invoke-virtual {v0}, Lxi;->c()V

    .line 1317
    .line 1318
    .line 1319
    return-void

    .line 1320
    :pswitch_22
    iget-object v1, v0, Ll7;->j:Ljava/lang/Object;

    .line 1321
    .line 1322
    check-cast v1, Lo7;

    .line 1323
    .line 1324
    iget-object v0, v0, Ll7;->k:Ljava/lang/Object;

    .line 1325
    .line 1326
    check-cast v0, Ll7;

    .line 1327
    .line 1328
    iget-object v2, v1, Lo7;->c:Lbc0;

    .line 1329
    .line 1330
    invoke-interface {v2}, Lbc0;->a()V

    .line 1331
    .line 1332
    .line 1333
    iget-object v1, v1, Lo7;->b:Lr7;

    .line 1334
    .line 1335
    iget-object v2, v1, Lr7;->a:Ljava/lang/Object;

    .line 1336
    .line 1337
    monitor-enter v2

    .line 1338
    :try_start_1
    invoke-virtual {v1}, Lr7;->b()V

    .line 1339
    .line 1340
    .line 1341
    invoke-virtual {v0}, Ll7;->run()V

    .line 1342
    .line 1343
    .line 1344
    monitor-exit v2

    .line 1345
    return-void

    .line 1346
    :catchall_0
    move-exception v0

    .line 1347
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1348
    throw v0

    .line 1349
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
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
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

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
    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_a
        :pswitch_a
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_6
        :pswitch_9
        :pswitch_9
        :pswitch_7
        :pswitch_9
        :pswitch_b
        :pswitch_7
        :pswitch_8
    .end packed-switch
.end method
