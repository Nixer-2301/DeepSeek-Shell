.class public final synthetic Ls9;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Ljava/lang/Object;

.field public final synthetic k:Ljava/lang/Object;

.field public final synthetic l:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p4, p0, Ls9;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Ls9;->j:Ljava/lang/Object;

    .line 4
    .line 5
    iput-object p2, p0, Ls9;->k:Ljava/lang/Object;

    .line 6
    .line 7
    iput-object p3, p0, Ls9;->l:Ljava/lang/Object;

    .line 8
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 1
    iget v0, p0, Ls9;->c:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    packed-switch v0, :pswitch_data_0

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Ls9;->j:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v0, Lld0;

    .line 10
    .line 11
    iget-object v2, p0, Ls9;->k:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v2, Lr40;

    .line 14
    .line 15
    iget-object p0, p0, Ls9;->l:Ljava/lang/Object;

    .line 16
    .line 17
    check-cast p0, Lmd0;

    .line 18
    .line 19
    iget-object v0, v0, Lld0;->c:Ltm;

    .line 20
    .line 21
    invoke-virtual {v2}, Lr40;->f()Lzn0;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    iget-object v3, v0, Ltm;->d:Lh5;

    .line 26
    .line 27
    iget-object v0, v0, Ltm;->g:Lrk0;

    .line 28
    .line 29
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 30
    .line 31
    .line 32
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 33
    .line 34
    .line 35
    invoke-static {v2}, Lv40;->j(Ljava/util/Collection;)Lv40;

    .line 36
    .line 37
    .line 38
    move-result-object v4

    .line 39
    iput-object v4, v3, Lh5;->j:Ljava/lang/Object;

    .line 40
    .line 41
    invoke-virtual {v2}, Ljava/util/AbstractCollection;->isEmpty()Z

    .line 42
    .line 43
    .line 44
    move-result v4

    .line 45
    if-nez v4, :cond_0

    .line 46
    .line 47
    invoke-virtual {v2, v1}, Lzn0;->get(I)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object v1

    .line 51
    check-cast v1, Lmd0;

    .line 52
    .line 53
    iput-object v1, v3, Lh5;->m:Ljava/lang/Object;

    .line 54
    .line 55
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 56
    .line 57
    .line 58
    iput-object p0, v3, Lh5;->n:Ljava/lang/Object;

    .line 59
    .line 60
    :cond_0
    iget-object p0, v3, Lh5;->l:Ljava/lang/Object;

    .line 61
    .line 62
    check-cast p0, Lmd0;

    .line 63
    .line 64
    if-nez p0, :cond_1

    .line 65
    .line 66
    iget-object p0, v3, Lh5;->j:Ljava/lang/Object;

    .line 67
    .line 68
    check-cast p0, Lv40;

    .line 69
    .line 70
    iget-object v1, v3, Lh5;->m:Ljava/lang/Object;

    .line 71
    .line 72
    check-cast v1, Lmd0;

    .line 73
    .line 74
    iget-object v2, v3, Lh5;->c:Ljava/lang/Object;

    .line 75
    .line 76
    check-cast v2, Lxx0;

    .line 77
    .line 78
    invoke-static {v0, p0, v1, v2}, Lh5;->f(Lrk0;Lv40;Lmd0;Lxx0;)Lmd0;

    .line 79
    .line 80
    .line 81
    move-result-object p0

    .line 82
    iput-object p0, v3, Lh5;->l:Ljava/lang/Object;

    .line 83
    .line 84
    :cond_1
    check-cast v0, Lqu;

    .line 85
    .line 86
    invoke-virtual {v0}, Lqu;->k()Lzx0;

    .line 87
    .line 88
    .line 89
    move-result-object p0

    .line 90
    invoke-virtual {v3, p0}, Lh5;->k(Lzx0;)V

    .line 91
    .line 92
    .line 93
    return-void

    .line 94
    :pswitch_0
    iget-object v0, p0, Ls9;->j:Ljava/lang/Object;

    .line 95
    .line 96
    check-cast v0, Lcom/local/deepseekshell/MainActivity;

    .line 97
    .line 98
    iget-object v1, p0, Ls9;->k:Ljava/lang/Object;

    .line 99
    .line 100
    check-cast v1, Ljava/lang/String;

    .line 101
    .line 102
    iget-object p0, p0, Ls9;->l:Ljava/lang/Object;

    .line 103
    .line 104
    check-cast p0, Ljava/lang/String;

    .line 105
    .line 106
    invoke-static {v0, v1, p0}, Lcom/local/deepseekshell/MainActivity;->f(Lcom/local/deepseekshell/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    .line 108
    .line 109
    return-void

    .line 110
    :pswitch_1
    iget-object v0, p0, Ls9;->j:Ljava/lang/Object;

    .line 111
    .line 112
    check-cast v0, Landroid/widget/Button;

    .line 113
    .line 114
    iget-object v1, p0, Ls9;->k:Ljava/lang/Object;

    .line 115
    .line 116
    check-cast v1, Landroid/widget/Button;

    .line 117
    .line 118
    iget-object p0, p0, Ls9;->l:Ljava/lang/Object;

    .line 119
    .line 120
    check-cast p0, Landroid/widget/Switch;

    .line 121
    .line 122
    invoke-static {v0, v1, p0}, Lcom/local/deepseekshell/MainActivity;->x(Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Switch;)V

    .line 123
    .line 124
    .line 125
    return-void

    .line 126
    :pswitch_2
    iget-object v0, p0, Ls9;->j:Ljava/lang/Object;

    .line 127
    .line 128
    check-cast v0, Landroid/widget/LinearLayout;

    .line 129
    .line 130
    iget-object v1, p0, Ls9;->k:Ljava/lang/Object;

    .line 131
    .line 132
    check-cast v1, Landroid/widget/Switch;

    .line 133
    .line 134
    iget-object p0, p0, Ls9;->l:Ljava/lang/Object;

    .line 135
    .line 136
    check-cast p0, Landroid/widget/TextView;

    .line 137
    .line 138
    invoke-static {v0, v1, p0}, Lcom/local/deepseekshell/MainActivity;->J0(Landroid/widget/LinearLayout;Landroid/widget/Switch;Landroid/widget/TextView;)V

    .line 139
    .line 140
    .line 141
    return-void

    .line 142
    :pswitch_3
    iget-object v0, p0, Ls9;->j:Ljava/lang/Object;

    .line 143
    .line 144
    check-cast v0, Lorg/mozilla/geckoview/GeckoResult;

    .line 145
    .line 146
    iget-object v1, p0, Ls9;->k:Ljava/lang/Object;

    .line 147
    .line 148
    check-cast v1, Ljava/io/InputStream;

    .line 149
    .line 150
    iget-object p0, p0, Ls9;->l:Ljava/lang/Object;

    .line 151
    .line 152
    check-cast p0, Landroid/content/Context;

    .line 153
    .line 154
    invoke-static {v0, v1, p0}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->a(Lorg/mozilla/geckoview/GeckoResult;Ljava/io/InputStream;Landroid/content/Context;)V

    .line 155
    .line 156
    .line 157
    return-void

    .line 158
    :pswitch_4
    iget-object v0, p0, Ls9;->j:Ljava/lang/Object;

    .line 159
    .line 160
    check-cast v0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;

    .line 161
    .line 162
    iget-object v1, p0, Ls9;->k:Ljava/lang/Object;

    .line 163
    .line 164
    check-cast v1, Landroid/os/ParcelFileDescriptor;

    .line 165
    .line 166
    iget-object p0, p0, Ls9;->l:Ljava/lang/Object;

    .line 167
    .line 168
    check-cast p0, Landroid/print/PrintDocumentAdapter$WriteResultCallback;

    .line 169
    .line 170
    invoke-static {v0, v1, p0}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->b(Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;Landroid/os/ParcelFileDescriptor;Landroid/print/PrintDocumentAdapter$WriteResultCallback;)V

    .line 171
    .line 172
    .line 173
    return-void

    .line 174
    :pswitch_5
    iget-object v0, p0, Ls9;->j:Ljava/lang/Object;

    .line 175
    .line 176
    check-cast v0, Lorg/mozilla/geckoview/GeckoSession;

    .line 177
    .line 178
    iget-object v1, p0, Ls9;->k:Ljava/lang/Object;

    .line 179
    .line 180
    check-cast v1, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    .line 181
    .line 182
    iget-object p0, p0, Ls9;->l:Ljava/lang/Object;

    .line 183
    .line 184
    check-cast p0, Lorg/mozilla/geckoview/GeckoSession$Loader;

    .line 185
    .line 186
    invoke-static {v0, v1, p0}, Lorg/mozilla/geckoview/GeckoSession;->h(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;)V

    .line 187
    .line 188
    .line 189
    return-void

    .line 190
    :pswitch_6
    iget-object v0, p0, Ls9;->j:Ljava/lang/Object;

    .line 191
    .line 192
    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntime;

    .line 193
    .line 194
    iget-object v1, p0, Ls9;->k:Ljava/lang/Object;

    .line 195
    .line 196
    check-cast v1, Landroid/app/PendingIntent;

    .line 197
    .line 198
    iget-object p0, p0, Ls9;->l:Ljava/lang/Object;

    .line 199
    .line 200
    check-cast p0, Lorg/mozilla/geckoview/GeckoResult;

    .line 201
    .line 202
    invoke-static {v0, v1, p0}, Lorg/mozilla/geckoview/GeckoRuntime;->g(Lorg/mozilla/geckoview/GeckoRuntime;Landroid/app/PendingIntent;Lorg/mozilla/geckoview/GeckoResult;)V

    .line 203
    .line 204
    .line 205
    return-void

    .line 206
    :pswitch_7
    iget-object v0, p0, Ls9;->j:Ljava/lang/Object;

    .line 207
    .line 208
    check-cast v0, Lk9;

    .line 209
    .line 210
    iget-object v2, p0, Ls9;->k:Ljava/lang/Object;

    .line 211
    .line 212
    check-cast v2, Lorg/mozilla/geckoview/GeckoResult;

    .line 213
    .line 214
    iget-object p0, p0, Ls9;->l:Ljava/lang/Object;

    .line 215
    .line 216
    check-cast p0, Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 217
    .line 218
    sget-object v3, Lorg/mozilla/gecko/process/GeckoProcessManager;->n:Lorg/mozilla/gecko/process/GeckoProcessManager;

    .line 219
    .line 220
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 221
    .line 222
    .line 223
    new-instance v4, Ljava/util/ArrayList;

    .line 224
    .line 225
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 226
    .line 227
    .line 228
    invoke-virtual {v3, v0, v4}, Lorg/mozilla/gecko/process/GeckoProcessManager;->l(Lk9;Ljava/util/ArrayList;)Lorg/mozilla/geckoview/GeckoResult;

    .line 229
    .line 230
    .line 231
    move-result-object v3

    .line 232
    new-instance v4, Lqy;

    .line 233
    .line 234
    invoke-direct {v4, v2, v1}, Lqy;-><init>(Lorg/mozilla/geckoview/GeckoResult;I)V

    .line 235
    .line 236
    .line 237
    new-instance v1, Lqm;

    .line 238
    .line 239
    const/4 v5, 0x3

    .line 240
    invoke-direct {v1, v5, p0, v2}, Lqm;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 241
    .line 242
    .line 243
    invoke-virtual {v3, v4, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 244
    .line 245
    .line 246
    move-result-object p0

    .line 247
    new-instance v1, Lx2;

    .line 248
    .line 249
    const/16 v2, 0x12

    .line 250
    .line 251
    invoke-direct {v1, v0, v2}, Lx2;-><init>(Ljava/lang/Object;I)V

    .line 252
    .line 253
    .line 254
    invoke-virtual {p0, v1}, Lorg/mozilla/geckoview/GeckoResult;->finally_(Ljava/lang/Runnable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 255
    .line 256
    .line 257
    return-void

    .line 258
    :pswitch_8
    iget-object v0, p0, Ls9;->j:Ljava/lang/Object;

    .line 259
    .line 260
    check-cast v0, Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 261
    .line 262
    iget-object v1, p0, Ls9;->k:Ljava/lang/Object;

    .line 263
    .line 264
    check-cast v1, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;

    .line 265
    .line 266
    iget-object p0, p0, Ls9;->l:Ljava/lang/Object;

    .line 267
    .line 268
    check-cast p0, Ljava/lang/String;

    .line 269
    .line 270
    invoke-static {v0, v1, p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->c(Lorg/mozilla/gecko/media/GeckoHlsPlayer;Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;Ljava/lang/String;)V

    .line 271
    .line 272
    .line 273
    return-void

    .line 274
    :pswitch_9
    iget-object v0, p0, Ls9;->j:Ljava/lang/Object;

    .line 275
    .line 276
    check-cast v0, Lii;

    .line 277
    .line 278
    iget-object v1, p0, Ls9;->k:Ljava/lang/Object;

    .line 279
    .line 280
    check-cast v1, Lq02;

    .line 281
    .line 282
    iget-object p0, p0, Ls9;->l:Ljava/lang/Object;

    .line 283
    .line 284
    check-cast p0, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 285
    .line 286
    :try_start_0
    iget-object v0, v0, Lii;->c:Landroid/content/Context;

    .line 287
    .line 288
    invoke-static {v0}, Lzz1;->a(Landroid/content/Context;)Law;

    .line 289
    .line 290
    .line 291
    move-result-object v0

    .line 292
    if-eqz v0, :cond_2

    .line 293
    .line 294
    iget-object v2, v0, Law;->a:Lcs;

    .line 295
    .line 296
    check-cast v2, Lzv;

    .line 297
    .line 298
    iget-object v3, v2, Lzv;->l:Ljava/lang/Object;

    .line 299
    .line 300
    monitor-enter v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 301
    :try_start_1
    iput-object p0, v2, Lzv;->n:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 302
    .line 303
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 304
    :try_start_2
    iget-object v0, v0, Law;->a:Lcs;

    .line 305
    .line 306
    new-instance v2, Lfs;

    .line 307
    .line 308
    invoke-direct {v2, v1, p0}, Lfs;-><init>(Lq02;Ljava/util/concurrent/ThreadPoolExecutor;)V

    .line 309
    .line 310
    .line 311
    invoke-interface {v0, v2}, Lcs;->a(Lq02;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 312
    .line 313
    .line 314
    goto :goto_1

    .line 315
    :catchall_0
    move-exception v0

    .line 316
    goto :goto_0

    .line 317
    :catchall_1
    move-exception v0

    .line 318
    :try_start_3
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 319
    :try_start_4
    throw v0

    .line 320
    :cond_2
    new-instance v0, Ljava/lang/RuntimeException;

    .line 321
    .line 322
    const-string v2, "EmojiCompat font provider not available on this device."

    .line 323
    .line 324
    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 325
    .line 326
    .line 327
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 328
    :goto_0
    invoke-virtual {v1, v0}, Lq02;->a(Ljava/lang/Throwable;)V

    .line 329
    .line 330
    .line 331
    invoke-virtual {p0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdown()V

    .line 332
    .line 333
    .line 334
    :goto_1
    return-void

    .line 335
    :pswitch_a
    iget-object v0, p0, Ls9;->j:Ljava/lang/Object;

    .line 336
    .line 337
    check-cast v0, Landroid/media/AudioTrack;

    .line 338
    .line 339
    iget-object v1, p0, Ls9;->k:Ljava/lang/Object;

    .line 340
    .line 341
    check-cast v1, Landroid/os/Handler;

    .line 342
    .line 343
    iget-object p0, p0, Ls9;->l:Ljava/lang/Object;

    .line 344
    .line 345
    check-cast p0, Lf80;

    .line 346
    .line 347
    const/4 v2, 0x5

    .line 348
    const/4 v3, 0x0

    .line 349
    :try_start_5
    invoke-virtual {v0}, Landroid/media/AudioTrack;->flush()V

    .line 350
    .line 351
    .line 352
    invoke-virtual {v0}, Landroid/media/AudioTrack;->release()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 353
    .line 354
    .line 355
    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    .line 356
    .line 357
    .line 358
    move-result-object v0

    .line 359
    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    .line 360
    .line 361
    .line 362
    move-result-object v0

    .line 363
    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    .line 364
    .line 365
    .line 366
    move-result v0

    .line 367
    if-eqz v0, :cond_3

    .line 368
    .line 369
    new-instance v0, Lx2;

    .line 370
    .line 371
    invoke-direct {v0, p0, v2}, Lx2;-><init>(Ljava/lang/Object;I)V

    .line 372
    .line 373
    .line 374
    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 375
    .line 376
    .line 377
    :cond_3
    sget-object v0, Lz9;->q:Ljava/lang/Object;

    .line 378
    .line 379
    monitor-enter v0

    .line 380
    :try_start_6
    sget p0, Lz9;->s:I

    .line 381
    .line 382
    add-int/lit8 p0, p0, -0x1

    .line 383
    .line 384
    sput p0, Lz9;->s:I

    .line 385
    .line 386
    if-nez p0, :cond_4

    .line 387
    .line 388
    sget-object p0, Lz9;->r:Ljava/util/concurrent/ScheduledExecutorService;

    .line 389
    .line 390
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 391
    .line 392
    .line 393
    invoke-interface {p0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 394
    .line 395
    .line 396
    sput-object v3, Lz9;->r:Ljava/util/concurrent/ScheduledExecutorService;

    .line 397
    .line 398
    goto :goto_2

    .line 399
    :catchall_2
    move-exception p0

    .line 400
    goto :goto_3

    .line 401
    :cond_4
    :goto_2
    monitor-exit v0

    .line 402
    return-void

    .line 403
    :goto_3
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 404
    throw p0

    .line 405
    :catchall_3
    move-exception v0

    .line 406
    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    .line 407
    .line 408
    .line 409
    move-result-object v4

    .line 410
    invoke-virtual {v4}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    .line 411
    .line 412
    .line 413
    move-result-object v4

    .line 414
    invoke-virtual {v4}, Ljava/lang/Thread;->isAlive()Z

    .line 415
    .line 416
    .line 417
    move-result v4

    .line 418
    if-eqz v4, :cond_5

    .line 419
    .line 420
    new-instance v4, Lx2;

    .line 421
    .line 422
    invoke-direct {v4, p0, v2}, Lx2;-><init>(Ljava/lang/Object;I)V

    .line 423
    .line 424
    .line 425
    invoke-virtual {v1, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 426
    .line 427
    .line 428
    :cond_5
    sget-object p0, Lz9;->q:Ljava/lang/Object;

    .line 429
    .line 430
    monitor-enter p0

    .line 431
    :try_start_7
    sget v1, Lz9;->s:I

    .line 432
    .line 433
    add-int/lit8 v1, v1, -0x1

    .line 434
    .line 435
    sput v1, Lz9;->s:I

    .line 436
    .line 437
    if-nez v1, :cond_6

    .line 438
    .line 439
    sget-object v1, Lz9;->r:Ljava/util/concurrent/ScheduledExecutorService;

    .line 440
    .line 441
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 442
    .line 443
    .line 444
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 445
    .line 446
    .line 447
    sput-object v3, Lz9;->r:Ljava/util/concurrent/ScheduledExecutorService;

    .line 448
    .line 449
    goto :goto_4

    .line 450
    :catchall_4
    move-exception v0

    .line 451
    goto :goto_5

    .line 452
    :cond_6
    :goto_4
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 453
    throw v0

    .line 454
    :goto_5
    :try_start_8
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 455
    throw v0

    .line 456
    nop

    .line 457
    :pswitch_data_0
    .packed-switch 0x0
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
