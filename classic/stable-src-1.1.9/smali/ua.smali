.class public final Lua;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final j:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ld71;)V
    .locals 1

    const/16 v0, 0x12

    iput v0, p0, Lua;->c:I

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Lua;->j:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    .line 14
    iput p2, p0, Lua;->c:I

    iput-object p1, p0, Lua;->j:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lo61;Ls71;)V
    .locals 1

    .line 1
    const/16 v0, 0x13

    .line 2
    .line 3
    iput v0, p0, Lua;->c:I

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    iput-object p2, p0, Lua;->j:Ljava/lang/Object;

    .line 12
    .line 13
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/f;Ldz;)V
    .locals 0

    const/16 p2, 0x9

    iput p2, p0, Lua;->c:I

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lua;->j:Ljava/lang/Object;

    return-void
.end method

.method private final a()V
    .locals 1

    .line 1
    iget-object p0, p0, Lua;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Ll92;

    .line 4
    .line 5
    iget-object v0, p0, Ll92;->k:Ljava/lang/Object;

    .line 6
    .line 7
    monitor-enter v0

    .line 8
    :try_start_0
    iget-object p0, p0, Ll92;->l:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast p0, Lhi0;

    .line 11
    .line 12
    if-eqz p0, :cond_0

    .line 13
    .line 14
    invoke-interface {p0}, Lhi0;->f()V

    .line 15
    .line 16
    .line 17
    goto :goto_0

    .line 18
    :catchall_0
    move-exception p0

    .line 19
    goto :goto_1

    .line 20
    :cond_0
    :goto_0
    monitor-exit v0

    .line 21
    return-void

    .line 22
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 23
    throw p0
.end method


# virtual methods
.method public final run()V
    .locals 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lua;->c:I

    .line 4
    .line 5
    const-wide/16 v2, 0x0

    .line 6
    .line 7
    const/4 v4, 0x4

    .line 8
    const/4 v5, 0x3

    .line 9
    const/4 v6, 0x1

    .line 10
    const/4 v7, 0x2

    .line 11
    const/4 v8, 0x0

    .line 12
    const/4 v9, 0x0

    .line 13
    packed-switch v1, :pswitch_data_0

    .line 14
    .line 15
    .line 16
    iget-object v0, v0, Lua;->j:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast v0, Lq13;

    .line 19
    .line 20
    invoke-virtual {v0}, Lq13;->t()V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :pswitch_0
    const-string v1, "StorageInfoHandler"

    .line 25
    .line 26
    iget-object v0, v0, Lua;->j:Ljava/lang/Object;

    .line 27
    .line 28
    check-cast v0, Lx13;

    .line 29
    .line 30
    :try_start_0
    invoke-static {v0}, Lnm2;->e(Ljava/util/concurrent/Future;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 31
    .line 32
    .line 33
    goto :goto_0

    .line 34
    :catch_0
    move-exception v0

    .line 35
    invoke-static {v1, v5}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    .line 36
    .line 37
    .line 38
    move-result v2

    .line 39
    if-eqz v2, :cond_0

    .line 40
    .line 41
    const-string v2, "Failed to get storage info from GMS"

    .line 42
    .line 43
    invoke-static {v1, v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 44
    .line 45
    .line 46
    :cond_0
    :goto_0
    return-void

    .line 47
    :pswitch_1
    iget-object v0, v0, Lua;->j:Ljava/lang/Object;

    .line 48
    .line 49
    check-cast v0, Lf92;

    .line 50
    .line 51
    iget-object v0, v0, Lf92;->c:Ly62;

    .line 52
    .line 53
    invoke-virtual {v0}, Ly62;->g()Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    check-cast v0, Ljava/lang/Boolean;

    .line 58
    .line 59
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 60
    .line 61
    .line 62
    move-result v0

    .line 63
    if-eqz v0, :cond_1

    .line 64
    .line 65
    const-string v0, "PhenotypeProcessReaper"

    .line 66
    .line 67
    const-string v1, "Killing process to refresh experiment configuration"

    .line 68
    .line 69
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    .line 71
    .line 72
    invoke-static {}, Landroid/os/Process;->myPid()I

    .line 73
    .line 74
    .line 75
    move-result v0

    .line 76
    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    .line 77
    .line 78
    .line 79
    invoke-static {v9}, Ljava/lang/System;->exit(I)V

    .line 80
    .line 81
    .line 82
    :cond_1
    return-void

    .line 83
    :pswitch_2
    iget-object v0, v0, Lua;->j:Ljava/lang/Object;

    .line 84
    .line 85
    check-cast v0, Lw13;

    .line 86
    .line 87
    :try_start_1
    invoke-static {v0}, Lnm2;->e(Ljava/util/concurrent/Future;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 88
    .line 89
    .line 90
    goto :goto_1

    .line 91
    :catch_1
    move-exception v0

    .line 92
    const-string v1, "PhFlagUpdateRegistry"

    .line 93
    .line 94
    const-string v2, "Failed to register flag update listener which may lead to stale flags."

    .line 95
    .line 96
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 97
    .line 98
    .line 99
    :goto_1
    return-void

    .line 100
    :pswitch_3
    iget-object v0, v0, Lua;->j:Ljava/lang/Object;

    .line 101
    .line 102
    check-cast v0, Lg23;

    .line 103
    .line 104
    :try_start_2
    invoke-static {v0}, Lnm2;->e(Ljava/util/concurrent/Future;)Ljava/lang/Object;
    :try_end_2
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2 .. :try_end_2} :catch_2

    .line 105
    .line 106
    .line 107
    goto :goto_2

    .line 108
    :catch_2
    move-exception v0

    .line 109
    new-instance v1, Lua;

    .line 110
    .line 111
    const/16 v2, 0x15

    .line 112
    .line 113
    invoke-direct {v1, v0, v2}, Lua;-><init>(Ljava/lang/Object;I)V

    .line 114
    .line 115
    .line 116
    invoke-static {}, Lxv1;->b()Landroid/os/Handler;

    .line 117
    .line 118
    .line 119
    move-result-object v0

    .line 120
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 121
    .line 122
    .line 123
    :goto_2
    return-void

    .line 124
    :pswitch_4
    new-instance v1, Ljava/lang/RuntimeException;

    .line 125
    .line 126
    iget-object v0, v0, Lua;->j:Ljava/lang/Object;

    .line 127
    .line 128
    check-cast v0, Ljava/util/concurrent/ExecutionException;

    .line 129
    .line 130
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 131
    .line 132
    .line 133
    move-result-object v0

    .line 134
    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 135
    .line 136
    .line 137
    throw v1

    .line 138
    :pswitch_5
    invoke-direct {v0}, Lua;->a()V

    .line 139
    .line 140
    .line 141
    return-void

    .line 142
    :pswitch_6
    throw v8

    .line 143
    :pswitch_7
    new-instance v1, Lyi;

    .line 144
    .line 145
    invoke-direct {v1, v4, v8, v8}, Lyi;-><init>(ILandroid/app/PendingIntent;Ljava/lang/String;)V

    .line 146
    .line 147
    .line 148
    iget-object v0, v0, Lua;->j:Ljava/lang/Object;

    .line 149
    .line 150
    check-cast v0, Ld71;

    .line 151
    .line 152
    iget-object v0, v0, Ld71;->p:Lt61;

    .line 153
    .line 154
    invoke-virtual {v0, v1}, Lt61;->a(Lyi;)V

    .line 155
    .line 156
    .line 157
    return-void

    .line 158
    :pswitch_8
    iget-object v0, v0, Lua;->j:Ljava/lang/Object;

    .line 159
    .line 160
    check-cast v0, Ly71;

    .line 161
    .line 162
    iget-object v0, v0, Ly71;->j:Ljava/lang/Object;

    .line 163
    .line 164
    check-cast v0, Lr61;

    .line 165
    .line 166
    iget-object v1, v0, Lr61;->j:Lzz;

    .line 167
    .line 168
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 169
    .line 170
    .line 171
    move-result-object v1

    .line 172
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 173
    .line 174
    .line 175
    move-result-object v1

    .line 176
    const-string v2, " disconnecting because it was signed out."

    .line 177
    .line 178
    iget-object v0, v0, Lr61;->j:Lzz;

    .line 179
    .line 180
    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 181
    .line 182
    .line 183
    move-result-object v1

    .line 184
    check-cast v0, Ltc;

    .line 185
    .line 186
    invoke-virtual {v0, v1}, Ltc;->c(Ljava/lang/String;)V

    .line 187
    .line 188
    .line 189
    return-void

    .line 190
    :pswitch_9
    iget-object v0, v0, Lua;->j:Ljava/lang/Object;

    .line 191
    .line 192
    check-cast v0, Lr61;

    .line 193
    .line 194
    invoke-virtual {v0}, Lr61;->a()V

    .line 195
    .line 196
    .line 197
    return-void

    .line 198
    :pswitch_a
    iget-object v0, v0, Lua;->j:Ljava/lang/Object;

    .line 199
    .line 200
    check-cast v0, Lk9;

    .line 201
    .line 202
    iget-object v1, v0, Lk9;->m:Ljava/lang/Object;

    .line 203
    .line 204
    check-cast v1, Lfq0;

    .line 205
    .line 206
    new-instance v2, Lup0;

    .line 207
    .line 208
    const/16 v3, 0x19

    .line 209
    .line 210
    invoke-direct {v2, v0, v3}, Lup0;-><init>(Ljava/lang/Object;I)V

    .line 211
    .line 212
    .line 213
    invoke-virtual {v1, v2}, Lfq0;->g(Llw0;)Ljava/lang/Object;

    .line 214
    .line 215
    .line 216
    return-void

    .line 217
    :pswitch_b
    iget-object v0, v0, Lua;->j:Ljava/lang/Object;

    .line 218
    .line 219
    check-cast v0, Landroidx/viewpager/widget/ViewPager;

    .line 220
    .line 221
    invoke-virtual {v0, v9}, Landroidx/viewpager/widget/ViewPager;->setScrollState(I)V

    .line 222
    .line 223
    .line 224
    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->i()V

    .line 225
    .line 226
    .line 227
    return-void

    .line 228
    :pswitch_c
    iget-object v0, v0, Lua;->j:Ljava/lang/Object;

    .line 229
    .line 230
    check-cast v0, Lu21;

    .line 231
    .line 232
    invoke-virtual {v0, v9}, Lu21;->q(I)V

    .line 233
    .line 234
    .line 235
    return-void

    .line 236
    :pswitch_d
    iget-object v0, v0, Lua;->j:Ljava/lang/Object;

    .line 237
    .line 238
    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    .line 239
    .line 240
    iget-object v0, v0, Landroidx/appcompat/widget/Toolbar;->c:Landroidx/appcompat/widget/ActionMenuView;

    .line 241
    .line 242
    if-eqz v0, :cond_2

    .line 243
    .line 244
    iget-object v0, v0, Landroidx/appcompat/widget/ActionMenuView;->B:Landroidx/appcompat/widget/a;

    .line 245
    .line 246
    if-eqz v0, :cond_2

    .line 247
    .line 248
    invoke-virtual {v0}, Landroidx/appcompat/widget/a;->l()Z

    .line 249
    .line 250
    .line 251
    :cond_2
    return-void

    .line 252
    :pswitch_e
    const-string v1, "SurfaceTextureHelper"

    .line 253
    .line 254
    new-instance v2, Ljava/lang/StringBuilder;

    .line 255
    .line 256
    const-string v3, "Setting listener to "

    .line 257
    .line 258
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 259
    .line 260
    .line 261
    iget-object v0, v0, Lua;->j:Ljava/lang/Object;

    .line 262
    .line 263
    check-cast v0, Lew0;

    .line 264
    .line 265
    iget-object v3, v0, Lew0;->l:Lorg/webrtc/VideoSink;

    .line 266
    .line 267
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 268
    .line 269
    .line 270
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 271
    .line 272
    .line 273
    move-result-object v2

    .line 274
    invoke-static {v7, v1, v2}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 275
    .line 276
    .line 277
    iget-object v1, v0, Lew0;->l:Lorg/webrtc/VideoSink;

    .line 278
    .line 279
    iput-object v1, v0, Lew0;->g:Lorg/webrtc/VideoSink;

    .line 280
    .line 281
    iput-object v8, v0, Lew0;->l:Lorg/webrtc/VideoSink;

    .line 282
    .line 283
    iget-boolean v1, v0, Lew0;->h:Z

    .line 284
    .line 285
    if-eqz v1, :cond_3

    .line 286
    .line 287
    sget-object v1, Lorg/webrtc/b;->a:Ljava/lang/Object;

    .line 288
    .line 289
    monitor-enter v1

    .line 290
    :try_start_3
    iget-object v2, v0, Lew0;->d:Landroid/graphics/SurfaceTexture;

    .line 291
    .line 292
    invoke-virtual {v2}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    .line 293
    .line 294
    .line 295
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 296
    iput-boolean v9, v0, Lew0;->h:Z

    .line 297
    .line 298
    goto :goto_3

    .line 299
    :catchall_0
    move-exception v0

    .line 300
    :try_start_4
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 301
    throw v0

    .line 302
    :cond_3
    :goto_3
    return-void

    .line 303
    :pswitch_f
    iget-object v0, v0, Lua;->j:Ljava/lang/Object;

    .line 304
    .line 305
    check-cast v0, Lk20;

    .line 306
    .line 307
    iget-object v0, v0, Lk20;->D:[Lj20;

    .line 308
    .line 309
    array-length v1, v0

    .line 310
    :goto_4
    if-ge v9, v1, :cond_5

    .line 311
    .line 312
    aget-object v2, v0, v9

    .line 313
    .line 314
    invoke-virtual {v2, v6}, Lj20;->p(Z)V

    .line 315
    .line 316
    .line 317
    iget-object v3, v2, Lj20;->h:Ly71;

    .line 318
    .line 319
    if-eqz v3, :cond_4

    .line 320
    .line 321
    iget-object v4, v2, Lj20;->e:Ljq;

    .line 322
    .line 323
    invoke-virtual {v3, v4}, Ly71;->C(Ljq;)V

    .line 324
    .line 325
    .line 326
    iput-object v8, v2, Lj20;->h:Ly71;

    .line 327
    .line 328
    iput-object v8, v2, Lj20;->g:Llw;

    .line 329
    .line 330
    :cond_4
    add-int/lit8 v9, v9, 0x1

    .line 331
    .line 332
    goto :goto_4

    .line 333
    :cond_5
    return-void

    .line 334
    :pswitch_10
    iget-object v0, v0, Lua;->j:Ljava/lang/Object;

    .line 335
    .line 336
    check-cast v0, Lorg/mozilla/gecko/f;

    .line 337
    .line 338
    iget-object v0, v0, Lorg/mozilla/gecko/f;->b:Ljava/util/ArrayList;

    .line 339
    .line 340
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 341
    .line 342
    .line 343
    move-result-object v0

    .line 344
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 345
    .line 346
    .line 347
    move-result v1

    .line 348
    if-nez v1, :cond_6

    .line 349
    .line 350
    goto :goto_5

    .line 351
    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 352
    .line 353
    .line 354
    move-result-object v0

    .line 355
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 356
    .line 357
    .line 358
    invoke-static {}, Lky0;->a()V

    .line 359
    .line 360
    .line 361
    :goto_5
    return-void

    .line 362
    :pswitch_11
    iget-object v0, v0, Lua;->j:Ljava/lang/Object;

    .line 363
    .line 364
    check-cast v0, Lly;

    .line 365
    .line 366
    iget-object v1, v0, Lly;->a:Ljava/lang/String;

    .line 367
    .line 368
    iget-object v2, v0, Lly;->k:Lv6;

    .line 369
    .line 370
    if-eqz v2, :cond_8

    .line 371
    .line 372
    :try_start_5
    iget-object v3, v2, Lv6;->j:Ljava/lang/Object;

    .line 373
    .line 374
    check-cast v3, Ljava/nio/ByteBuffer;

    .line 375
    .line 376
    iget-object v4, v2, Lv6;->k:Ljava/lang/Object;

    .line 377
    .line 378
    check-cast v4, [B

    .line 379
    .line 380
    iget-object v2, v2, Lv6;->l:Ljava/lang/Object;

    .line 381
    .line 382
    check-cast v2, Ljava/lang/String;

    .line 383
    .line 384
    invoke-virtual {v0, v3, v4, v2}, Lly;->d(Ljava/nio/ByteBuffer;[BLjava/lang/String;)Landroid/media/MediaDrm$KeyRequest;

    .line 385
    .line 386
    .line 387
    move-result-object v2
    :try_end_5
    .catch Landroid/media/NotProvisionedException; {:try_start_5 .. :try_end_5} :catch_3

    .line 388
    iget-object v3, v0, Lly;->k:Lv6;

    .line 389
    .line 390
    iget-object v3, v3, Lv6;->j:Ljava/lang/Object;

    .line 391
    .line 392
    check-cast v3, Ljava/nio/ByteBuffer;

    .line 393
    .line 394
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->array()[B

    .line 395
    .line 396
    .line 397
    move-result-object v3

    .line 398
    iput-object v8, v0, Lly;->k:Lv6;

    .line 399
    .line 400
    if-nez v2, :cond_7

    .line 401
    .line 402
    const-string v0, "null key request when requesting license"

    .line 403
    .line 404
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 405
    .line 406
    .line 407
    goto :goto_7

    .line 408
    :cond_7
    invoke-virtual {v2}, Landroid/media/MediaDrm$KeyRequest;->getRequestType()I

    .line 409
    .line 410
    .line 411
    move-result v1

    .line 412
    invoke-virtual {v2}, Landroid/media/MediaDrm$KeyRequest;->getData()[B

    .line 413
    .line 414
    .line 415
    move-result-object v2

    .line 416
    iget-object v0, v0, Lly;->l:Lor1;

    .line 417
    .line 418
    if-eqz v0, :cond_a

    .line 419
    .line 420
    invoke-virtual {v0, v3, v1, v2}, Lor1;->onSessionMessage([BI[B)V

    .line 421
    .line 422
    .line 423
    goto :goto_7

    .line 424
    :catch_3
    const-string v2, "Cannot get key request after provisioning!"

    .line 425
    .line 426
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 427
    .line 428
    .line 429
    iput-object v8, v0, Lly;->k:Lv6;

    .line 430
    .line 431
    goto :goto_7

    .line 432
    :cond_8
    :goto_6
    :try_start_6
    iget-object v2, v0, Lly;->j:Ljava/util/ArrayDeque;

    .line 433
    .line 434
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 435
    .line 436
    .line 437
    move-result v2

    .line 438
    if-nez v2, :cond_a

    .line 439
    .line 440
    iget-object v2, v0, Lly;->j:Ljava/util/ArrayDeque;

    .line 441
    .line 442
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    .line 443
    .line 444
    .line 445
    move-result-object v2

    .line 446
    check-cast v2, Ljy;

    .line 447
    .line 448
    if-nez v2, :cond_9

    .line 449
    .line 450
    goto :goto_7

    .line 451
    :cond_9
    iget v3, v2, Ljy;->a:I

    .line 452
    .line 453
    iget v4, v2, Ljy;->b:I

    .line 454
    .line 455
    iget-object v5, v2, Ljy;->d:Ljava/lang/String;

    .line 456
    .line 457
    iget-object v2, v2, Ljy;->c:[B

    .line 458
    .line 459
    invoke-virtual {v0, v3, v4, v5, v2}, Lly;->b(IILjava/lang/String;[B)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4

    .line 460
    .line 461
    .line 462
    goto :goto_6

    .line 463
    :catch_4
    move-exception v0

    .line 464
    const-string v2, "Got exception during processPendingCreateSessionData ..."

    .line 465
    .line 466
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 467
    .line 468
    .line 469
    :cond_a
    :goto_7
    return-void

    .line 470
    :pswitch_12
    iget-object v0, v0, Lua;->j:Ljava/lang/Object;

    .line 471
    .line 472
    check-cast v0, Lsw;

    .line 473
    .line 474
    invoke-virtual {v0}, Lsw;->a()V

    .line 475
    .line 476
    .line 477
    throw v8

    .line 478
    :pswitch_13
    const-string v1, ". Average render time: NA. Average swapBuffer time: NA."

    .line 479
    .line 480
    iget-object v4, v0, Lua;->j:Ljava/lang/Object;

    .line 481
    .line 482
    check-cast v4, Law0;

    .line 483
    .line 484
    const-string v5, ". Dropped: 0. Rendered: 0. Render fps: "

    .line 485
    .line 486
    const-string v6, "Duration: "

    .line 487
    .line 488
    new-instance v8, Ljava/text/DecimalFormat;

    .line 489
    .line 490
    const-string v10, "#.0"

    .line 491
    .line 492
    invoke-direct {v8, v10}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    .line 493
    .line 494
    .line 495
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 496
    .line 497
    .line 498
    move-result-wide v10

    .line 499
    iget-object v12, v4, Law0;->o:Ljava/lang/Object;

    .line 500
    .line 501
    monitor-enter v12

    .line 502
    :try_start_7
    iget-wide v13, v4, Law0;->q:J

    .line 503
    .line 504
    sub-long v13, v10, v13

    .line 505
    .line 506
    cmp-long v2, v13, v2

    .line 507
    .line 508
    if-lez v2, :cond_c

    .line 509
    .line 510
    iget-wide v2, v4, Law0;->l:J

    .line 511
    .line 512
    const-wide v15, 0x7fffffffffffffffL

    .line 513
    .line 514
    .line 515
    .line 516
    .line 517
    cmp-long v2, v2, v15

    .line 518
    .line 519
    if-nez v2, :cond_b

    .line 520
    .line 521
    iget v2, v4, Law0;->p:I

    .line 522
    .line 523
    if-nez v2, :cond_b

    .line 524
    .line 525
    goto :goto_8

    .line 526
    :catchall_1
    move-exception v0

    .line 527
    goto :goto_a

    .line 528
    :cond_b
    const/4 v2, 0x0

    .line 529
    long-to-float v3, v13

    .line 530
    div-float/2addr v2, v3

    .line 531
    new-instance v3, Ljava/lang/StringBuilder;

    .line 532
    .line 533
    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 534
    .line 535
    .line 536
    const-wide/32 v15, 0xf4240

    .line 537
    .line 538
    .line 539
    div-long/2addr v13, v15

    .line 540
    invoke-virtual {v3, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 541
    .line 542
    .line 543
    const-string v6, " ms. Frames received: "

    .line 544
    .line 545
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 546
    .line 547
    .line 548
    iget v6, v4, Law0;->p:I

    .line 549
    .line 550
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 551
    .line 552
    .line 553
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 554
    .line 555
    .line 556
    float-to-double v5, v2

    .line 557
    invoke-virtual {v8, v5, v6}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    .line 558
    .line 559
    .line 560
    move-result-object v2

    .line 561
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 562
    .line 563
    .line 564
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 565
    .line 566
    .line 567
    sget v1, Law0;->y:I

    .line 568
    .line 569
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 570
    .line 571
    .line 572
    move-result-object v1

    .line 573
    const-string v2, "EglRenderer"

    .line 574
    .line 575
    new-instance v3, Ljava/lang/StringBuilder;

    .line 576
    .line 577
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 578
    .line 579
    .line 580
    iget-object v5, v4, Law0;->c:Ljava/lang/String;

    .line 581
    .line 582
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 583
    .line 584
    .line 585
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 586
    .line 587
    .line 588
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 589
    .line 590
    .line 591
    move-result-object v1

    .line 592
    invoke-static {v7, v2, v1}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 593
    .line 594
    .line 595
    iget-object v1, v4, Law0;->o:Ljava/lang/Object;

    .line 596
    .line 597
    monitor-enter v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 598
    :try_start_8
    iput-wide v10, v4, Law0;->q:J

    .line 599
    .line 600
    iput v9, v4, Law0;->p:I

    .line 601
    .line 602
    monitor-exit v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 603
    :try_start_9
    monitor-exit v12
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 604
    goto :goto_9

    .line 605
    :catchall_2
    move-exception v0

    .line 606
    :try_start_a
    monitor-exit v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 607
    :try_start_b
    throw v0

    .line 608
    :cond_c
    :goto_8
    monitor-exit v12
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .line 609
    :goto_9
    iget-object v0, v0, Lua;->j:Ljava/lang/Object;

    .line 610
    .line 611
    check-cast v0, Law0;

    .line 612
    .line 613
    iget-object v1, v0, Law0;->j:Ljava/lang/Object;

    .line 614
    .line 615
    monitor-enter v1

    .line 616
    :try_start_c
    monitor-exit v1

    .line 617
    return-void

    .line 618
    :catchall_3
    move-exception v0

    .line 619
    monitor-exit v1
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    .line 620
    throw v0

    .line 621
    :goto_a
    :try_start_d
    monitor-exit v12
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    .line 622
    throw v0

    .line 623
    :pswitch_14
    iget-object v0, v0, Lua;->j:Ljava/lang/Object;

    .line 624
    .line 625
    check-cast v0, Lrq;

    .line 626
    .line 627
    iput-object v8, v0, Lrq;->t:Lua;

    .line 628
    .line 629
    invoke-virtual {v0}, Lrq;->drawableStateChanged()V

    .line 630
    .line 631
    .line 632
    return-void

    .line 633
    :pswitch_15
    iget-object v0, v0, Lua;->j:Ljava/lang/Object;

    .line 634
    .line 635
    check-cast v0, Landroidx/drawerlayout/widget/a;

    .line 636
    .line 637
    iget-object v1, v0, Landroidx/drawerlayout/widget/a;->d:Landroidx/drawerlayout/widget/DrawerLayout;

    .line 638
    .line 639
    iget-object v2, v0, Landroidx/drawerlayout/widget/a;->b:Lu21;

    .line 640
    .line 641
    iget v2, v2, Lu21;->o:I

    .line 642
    .line 643
    iget v3, v0, Landroidx/drawerlayout/widget/a;->a:I

    .line 644
    .line 645
    if-ne v3, v5, :cond_d

    .line 646
    .line 647
    move v4, v6

    .line 648
    goto :goto_b

    .line 649
    :cond_d
    move v4, v9

    .line 650
    :goto_b
    const/4 v7, 0x5

    .line 651
    if-eqz v4, :cond_f

    .line 652
    .line 653
    invoke-virtual {v1, v5}, Landroidx/drawerlayout/widget/DrawerLayout;->d(I)Landroid/view/View;

    .line 654
    .line 655
    .line 656
    move-result-object v8

    .line 657
    if-eqz v8, :cond_e

    .line 658
    .line 659
    invoke-virtual {v8}, Landroid/view/View;->getWidth()I

    .line 660
    .line 661
    .line 662
    move-result v10

    .line 663
    neg-int v10, v10

    .line 664
    goto :goto_c

    .line 665
    :cond_e
    move v10, v9

    .line 666
    :goto_c
    add-int/2addr v10, v2

    .line 667
    goto :goto_d

    .line 668
    :cond_f
    invoke-virtual {v1, v7}, Landroidx/drawerlayout/widget/DrawerLayout;->d(I)Landroid/view/View;

    .line 669
    .line 670
    .line 671
    move-result-object v8

    .line 672
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    .line 673
    .line 674
    .line 675
    move-result v10

    .line 676
    sub-int/2addr v10, v2

    .line 677
    :goto_d
    if-eqz v8, :cond_15

    .line 678
    .line 679
    if-eqz v4, :cond_10

    .line 680
    .line 681
    invoke-virtual {v8}, Landroid/view/View;->getLeft()I

    .line 682
    .line 683
    .line 684
    move-result v2

    .line 685
    if-lt v2, v10, :cond_11

    .line 686
    .line 687
    :cond_10
    if-nez v4, :cond_15

    .line 688
    .line 689
    invoke-virtual {v8}, Landroid/view/View;->getLeft()I

    .line 690
    .line 691
    .line 692
    move-result v2

    .line 693
    if-le v2, v10, :cond_15

    .line 694
    .line 695
    :cond_11
    invoke-virtual {v1, v8}, Landroidx/drawerlayout/widget/DrawerLayout;->f(Landroid/view/View;)I

    .line 696
    .line 697
    .line 698
    move-result v2

    .line 699
    if-nez v2, :cond_15

    .line 700
    .line 701
    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 702
    .line 703
    .line 704
    move-result-object v2

    .line 705
    check-cast v2, Landroidx/drawerlayout/widget/DrawerLayout$LayoutParams;

    .line 706
    .line 707
    iget-object v0, v0, Landroidx/drawerlayout/widget/a;->b:Lu21;

    .line 708
    .line 709
    invoke-virtual {v8}, Landroid/view/View;->getTop()I

    .line 710
    .line 711
    .line 712
    move-result v4

    .line 713
    invoke-virtual {v0, v8, v10, v4}, Lu21;->s(Landroid/view/View;II)Z

    .line 714
    .line 715
    .line 716
    iput-boolean v6, v2, Landroidx/drawerlayout/widget/DrawerLayout$LayoutParams;->c:Z

    .line 717
    .line 718
    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    .line 719
    .line 720
    .line 721
    if-ne v3, v5, :cond_12

    .line 722
    .line 723
    move v5, v7

    .line 724
    :cond_12
    invoke-virtual {v1, v5}, Landroidx/drawerlayout/widget/DrawerLayout;->d(I)Landroid/view/View;

    .line 725
    .line 726
    .line 727
    move-result-object v0

    .line 728
    if-eqz v0, :cond_13

    .line 729
    .line 730
    invoke-virtual {v1, v0}, Landroidx/drawerlayout/widget/DrawerLayout;->b(Landroid/view/View;)V

    .line 731
    .line 732
    .line 733
    :cond_13
    iget-boolean v0, v1, Landroidx/drawerlayout/widget/DrawerLayout;->y:Z

    .line 734
    .line 735
    if-nez v0, :cond_15

    .line 736
    .line 737
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 738
    .line 739
    .line 740
    move-result-wide v10

    .line 741
    const/16 v16, 0x0

    .line 742
    .line 743
    const/16 v17, 0x0

    .line 744
    .line 745
    const/4 v14, 0x3

    .line 746
    const/4 v15, 0x0

    .line 747
    move-wide v12, v10

    .line 748
    invoke-static/range {v10 .. v17}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    .line 749
    .line 750
    .line 751
    move-result-object v0

    .line 752
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    .line 753
    .line 754
    .line 755
    move-result v2

    .line 756
    :goto_e
    if-ge v9, v2, :cond_14

    .line 757
    .line 758
    invoke-virtual {v1, v9}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 759
    .line 760
    .line 761
    move-result-object v3

    .line 762
    invoke-virtual {v3, v0}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 763
    .line 764
    .line 765
    add-int/lit8 v9, v9, 0x1

    .line 766
    .line 767
    goto :goto_e

    .line 768
    :cond_14
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    .line 769
    .line 770
    .line 771
    iput-boolean v6, v1, Landroidx/drawerlayout/widget/DrawerLayout;->y:Z

    .line 772
    .line 773
    :cond_15
    return-void

    .line 774
    :pswitch_16
    iget-object v0, v0, Lua;->j:Ljava/lang/Object;

    .line 775
    .line 776
    check-cast v0, Llp;

    .line 777
    .line 778
    iget-object v0, v0, Llp;->l:Lkp;

    .line 779
    .line 780
    invoke-virtual {v0, v8}, Lkp;->onDismiss(Landroid/content/DialogInterface;)V

    .line 781
    .line 782
    .line 783
    return-void

    .line 784
    :pswitch_17
    iget-object v1, v0, Lua;->j:Ljava/lang/Object;

    .line 785
    .line 786
    check-cast v1, Lb6;

    .line 787
    .line 788
    iget v1, v1, Lb6;->a:I

    .line 789
    .line 790
    int-to-float v1, v1

    .line 791
    const/high16 v2, 0x447a0000    # 1000.0f

    .line 792
    .line 793
    mul-float/2addr v1, v2

    .line 794
    const/high16 v2, 0x44fa0000    # 2000.0f

    .line 795
    .line 796
    div-float/2addr v1, v2

    .line 797
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    .line 798
    .line 799
    .line 800
    move-result v1

    .line 801
    const-string v2, "CameraStatistics"

    .line 802
    .line 803
    new-instance v3, Ljava/lang/StringBuilder;

    .line 804
    .line 805
    const-string v5, "Camera fps: "

    .line 806
    .line 807
    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 808
    .line 809
    .line 810
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 811
    .line 812
    .line 813
    const-string v1, "."

    .line 814
    .line 815
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 816
    .line 817
    .line 818
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 819
    .line 820
    .line 821
    move-result-object v1

    .line 822
    invoke-static {v7, v2, v1}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 823
    .line 824
    .line 825
    iget-object v1, v0, Lua;->j:Ljava/lang/Object;

    .line 826
    .line 827
    check-cast v1, Lb6;

    .line 828
    .line 829
    iget v3, v1, Lb6;->a:I

    .line 830
    .line 831
    if-nez v3, :cond_16

    .line 832
    .line 833
    iget v3, v1, Lb6;->b:I

    .line 834
    .line 835
    add-int/2addr v3, v6

    .line 836
    iput v3, v1, Lb6;->b:I

    .line 837
    .line 838
    mul-int/lit16 v3, v3, 0x7d0

    .line 839
    .line 840
    const/16 v5, 0xfa0

    .line 841
    .line 842
    if-lt v3, v5, :cond_17

    .line 843
    .line 844
    const-string v1, "Camera freezed."

    .line 845
    .line 846
    invoke-static {v4, v2, v1}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 847
    .line 848
    .line 849
    iget-object v0, v0, Lua;->j:Ljava/lang/Object;

    .line 850
    .line 851
    check-cast v0, Lb6;

    .line 852
    .line 853
    iget-object v0, v0, Lb6;->c:Ljava/lang/Object;

    .line 854
    .line 855
    check-cast v0, Lew0;

    .line 856
    .line 857
    iget-boolean v0, v0, Lew0;->i:Z

    .line 858
    .line 859
    goto :goto_f

    .line 860
    :cond_16
    iput v9, v1, Lb6;->b:I

    .line 861
    .line 862
    :cond_17
    iput v9, v1, Lb6;->a:I

    .line 863
    .line 864
    iget-object v1, v1, Lb6;->c:Ljava/lang/Object;

    .line 865
    .line 866
    check-cast v1, Lew0;

    .line 867
    .line 868
    iget-object v1, v1, Lew0;->b:Landroid/os/Handler;

    .line 869
    .line 870
    const-wide/16 v2, 0x7d0

    .line 871
    .line 872
    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 873
    .line 874
    .line 875
    :goto_f
    return-void

    .line 876
    :pswitch_18
    iget-object v0, v0, Lua;->j:Ljava/lang/Object;

    .line 877
    .line 878
    move-object v1, v0

    .line 879
    check-cast v1, Lcf;

    .line 880
    .line 881
    iget-object v2, v1, Lcf;->d:Lup0;

    .line 882
    .line 883
    iget-object v3, v1, Lcf;->e:Ly71;

    .line 884
    .line 885
    iget-object v4, v1, Lcf;->h:Landroid/content/Context;

    .line 886
    .line 887
    iget-object v5, v1, Lcf;->j:Lew0;

    .line 888
    .line 889
    iget-object v6, v1, Lcf;->n:Ljava/lang/String;

    .line 890
    .line 891
    iget v7, v1, Lcf;->o:I

    .line 892
    .line 893
    iget v8, v1, Lcf;->p:I

    .line 894
    .line 895
    iget v9, v1, Lcf;->q:I

    .line 896
    .line 897
    invoke-virtual/range {v1 .. v9}, Lcf;->c(Lup0;Ly71;Landroid/content/Context;Lew0;Ljava/lang/String;III)V

    .line 898
    .line 899
    .line 900
    return-void

    .line 901
    :pswitch_19
    iget-object v1, v0, Lua;->j:Ljava/lang/Object;

    .line 902
    .line 903
    check-cast v1, Ly70;

    .line 904
    .line 905
    iget-object v4, v1, Ly70;->k:Lrq;

    .line 906
    .line 907
    iget-object v5, v1, Ly70;->c:Lta;

    .line 908
    .line 909
    iget-boolean v6, v1, Ly70;->w:Z

    .line 910
    .line 911
    if-nez v6, :cond_18

    .line 912
    .line 913
    goto/16 :goto_11

    .line 914
    .line 915
    :cond_18
    iget-boolean v6, v1, Ly70;->u:Z

    .line 916
    .line 917
    if-eqz v6, :cond_19

    .line 918
    .line 919
    iput-boolean v9, v1, Ly70;->u:Z

    .line 920
    .line 921
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    .line 922
    .line 923
    .line 924
    move-result-wide v6

    .line 925
    iput-wide v6, v5, Lta;->e:J

    .line 926
    .line 927
    const-wide/16 v10, -0x1

    .line 928
    .line 929
    iput-wide v10, v5, Lta;->g:J

    .line 930
    .line 931
    iput-wide v6, v5, Lta;->f:J

    .line 932
    .line 933
    const/high16 v6, 0x3f000000    # 0.5f

    .line 934
    .line 935
    iput v6, v5, Lta;->h:F

    .line 936
    .line 937
    :cond_19
    iget-wide v6, v5, Lta;->g:J

    .line 938
    .line 939
    cmp-long v6, v6, v2

    .line 940
    .line 941
    if-lez v6, :cond_1a

    .line 942
    .line 943
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    .line 944
    .line 945
    .line 946
    move-result-wide v6

    .line 947
    iget-wide v10, v5, Lta;->g:J

    .line 948
    .line 949
    iget v8, v5, Lta;->i:I

    .line 950
    .line 951
    int-to-long v12, v8

    .line 952
    add-long/2addr v10, v12

    .line 953
    cmp-long v6, v6, v10

    .line 954
    .line 955
    if-lez v6, :cond_1a

    .line 956
    .line 957
    goto :goto_10

    .line 958
    :cond_1a
    invoke-virtual {v1}, Ly70;->e()Z

    .line 959
    .line 960
    .line 961
    move-result v6

    .line 962
    if-nez v6, :cond_1b

    .line 963
    .line 964
    :goto_10
    iput-boolean v9, v1, Ly70;->w:Z

    .line 965
    .line 966
    goto :goto_11

    .line 967
    :cond_1b
    iget-boolean v6, v1, Ly70;->v:Z

    .line 968
    .line 969
    if-eqz v6, :cond_1c

    .line 970
    .line 971
    iput-boolean v9, v1, Ly70;->v:Z

    .line 972
    .line 973
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 974
    .line 975
    .line 976
    move-result-wide v10

    .line 977
    const/16 v16, 0x0

    .line 978
    .line 979
    const/16 v17, 0x0

    .line 980
    .line 981
    const/4 v14, 0x3

    .line 982
    const/4 v15, 0x0

    .line 983
    move-wide v12, v10

    .line 984
    invoke-static/range {v10 .. v17}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    .line 985
    .line 986
    .line 987
    move-result-object v6

    .line 988
    invoke-virtual {v4, v6}, Lrq;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 989
    .line 990
    .line 991
    invoke-virtual {v6}, Landroid/view/MotionEvent;->recycle()V

    .line 992
    .line 993
    .line 994
    :cond_1c
    iget-wide v6, v5, Lta;->f:J

    .line 995
    .line 996
    cmp-long v2, v6, v2

    .line 997
    .line 998
    if-eqz v2, :cond_1d

    .line 999
    .line 1000
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    .line 1001
    .line 1002
    .line 1003
    move-result-wide v2

    .line 1004
    invoke-virtual {v5, v2, v3}, Lta;->a(J)F

    .line 1005
    .line 1006
    .line 1007
    move-result v6

    .line 1008
    const/high16 v7, -0x3f800000    # -4.0f

    .line 1009
    .line 1010
    mul-float/2addr v7, v6

    .line 1011
    mul-float/2addr v7, v6

    .line 1012
    const/high16 v8, 0x40800000    # 4.0f

    .line 1013
    .line 1014
    mul-float/2addr v6, v8

    .line 1015
    add-float/2addr v6, v7

    .line 1016
    iget-wide v7, v5, Lta;->f:J

    .line 1017
    .line 1018
    sub-long v7, v2, v7

    .line 1019
    .line 1020
    iput-wide v2, v5, Lta;->f:J

    .line 1021
    .line 1022
    long-to-float v2, v7

    .line 1023
    mul-float/2addr v2, v6

    .line 1024
    iget v3, v5, Lta;->d:F

    .line 1025
    .line 1026
    mul-float/2addr v2, v3

    .line 1027
    float-to-int v2, v2

    .line 1028
    iget-object v1, v1, Ly70;->y:Lrq;

    .line 1029
    .line 1030
    invoke-virtual {v1, v2}, Landroid/widget/AbsListView;->scrollListBy(I)V

    .line 1031
    .line 1032
    .line 1033
    sget-object v1, Lt21;->a:Ljava/util/WeakHashMap;

    .line 1034
    .line 1035
    invoke-virtual {v4, v0}, Landroid/view/View;->postOnAnimation(Ljava/lang/Runnable;)V

    .line 1036
    .line 1037
    .line 1038
    goto :goto_11

    .line 1039
    :cond_1d
    const-string v0, "Cannot compute scroll delta before calling start()"

    .line 1040
    .line 1041
    invoke-static {v0}, Loy;->h(Ljava/lang/String;)V

    .line 1042
    .line 1043
    .line 1044
    :goto_11
    return-void

    .line 1045
    :pswitch_data_0
    .packed-switch 0x0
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
