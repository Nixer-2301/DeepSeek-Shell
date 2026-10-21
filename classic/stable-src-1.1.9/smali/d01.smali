.class public abstract Ld01;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final a:Lmd2;

.field public static final b:Lf90;

.field public static c:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    const-string v0, "TypefaceCompat static init"

    .line 2
    .line 3
    invoke-static {v0}, Landroidx/tracing/Trace;->beginSection(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 7
    .line 8
    const/16 v1, 0x1f

    .line 9
    .line 10
    if-lt v0, v1, :cond_0

    .line 11
    .line 12
    new-instance v0, Lh01;

    .line 13
    .line 14
    invoke-direct {v0}, Lmd2;-><init>()V

    .line 15
    .line 16
    .line 17
    sput-object v0, Ld01;->a:Lmd2;

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    const/16 v1, 0x1d

    .line 21
    .line 22
    if-lt v0, v1, :cond_1

    .line 23
    .line 24
    new-instance v0, Lg01;

    .line 25
    .line 26
    invoke-direct {v0}, Lmd2;-><init>()V

    .line 27
    .line 28
    .line 29
    sput-object v0, Ld01;->a:Lmd2;

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_1
    const/16 v1, 0x1c

    .line 33
    .line 34
    if-lt v0, v1, :cond_2

    .line 35
    .line 36
    new-instance v0, Lf01;

    .line 37
    .line 38
    invoke-direct {v0}, Le01;-><init>()V

    .line 39
    .line 40
    .line 41
    sput-object v0, Ld01;->a:Lmd2;

    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_2
    new-instance v0, Le01;

    .line 45
    .line 46
    invoke-direct {v0}, Le01;-><init>()V

    .line 47
    .line 48
    .line 49
    sput-object v0, Ld01;->a:Lmd2;

    .line 50
    .line 51
    :goto_0
    new-instance v0, Lf90;

    .line 52
    .line 53
    const/16 v1, 0x10

    .line 54
    .line 55
    invoke-direct {v0, v1}, Lf90;-><init>(I)V

    .line 56
    .line 57
    .line 58
    sput-object v0, Ld01;->b:Lf90;

    .line 59
    .line 60
    const/4 v0, 0x0

    .line 61
    sput-object v0, Ld01;->c:Landroid/graphics/Paint;

    .line 62
    .line 63
    invoke-static {}, Landroidx/tracing/Trace;->endSection()V

    .line 64
    .line 65
    .line 66
    return-void
.end method

.method public static a(Landroid/content/Context;Lfw;Landroid/content/res/Resources;ILjava/lang/String;IILb6;)Landroid/graphics/Typeface;
    .locals 14

    .line 1
    move/from16 v4, p6

    .line 2
    .line 3
    move-object/from16 v1, p7

    .line 4
    .line 5
    instance-of v2, p1, Liw;

    .line 6
    .line 7
    const/16 v3, 0x18

    .line 8
    .line 9
    if-eqz v2, :cond_13

    .line 10
    .line 11
    move-object v0, p1

    .line 12
    check-cast v0, Liw;

    .line 13
    .line 14
    const-string v2, "TypefaceCompat"

    .line 15
    .line 16
    iget-object v5, v0, Liw;->d:Ljava/lang/String;

    .line 17
    .line 18
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 19
    .line 20
    .line 21
    move-result v6

    .line 22
    const/4 v7, 0x0

    .line 23
    const/4 v8, 0x1

    .line 24
    const/4 v9, 0x0

    .line 25
    if-nez v6, :cond_0

    .line 26
    .line 27
    invoke-static {v5}, Ld01;->c(Ljava/lang/String;)Landroid/graphics/Typeface;

    .line 28
    .line 29
    .line 30
    move-result-object v5

    .line 31
    if-eqz v5, :cond_0

    .line 32
    .line 33
    goto/16 :goto_6

    .line 34
    .line 35
    :cond_0
    iget-object v5, v0, Liw;->a:Ljava/util/ArrayList;

    .line 36
    .line 37
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 38
    .line 39
    .line 40
    move-result v6

    .line 41
    if-ne v6, v8, :cond_1

    .line 42
    .line 43
    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v2

    .line 47
    check-cast v2, Lyv;

    .line 48
    .line 49
    iget-object v2, v2, Lyv;->e:Ljava/lang/String;

    .line 50
    .line 51
    invoke-static {v2}, Ld01;->c(Ljava/lang/String;)Landroid/graphics/Typeface;

    .line 52
    .line 53
    .line 54
    move-result-object v5

    .line 55
    goto/16 :goto_6

    .line 56
    .line 57
    :cond_1
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 58
    .line 59
    const/16 v10, 0x1f

    .line 60
    .line 61
    if-ge v6, v10, :cond_2

    .line 62
    .line 63
    :goto_0
    move-object v5, v7

    .line 64
    goto/16 :goto_6

    .line 65
    .line 66
    :cond_2
    move v6, v9

    .line 67
    :goto_1
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 68
    .line 69
    .line 70
    move-result v10

    .line 71
    if-ge v6, v10, :cond_4

    .line 72
    .line 73
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    move-result-object v10

    .line 77
    check-cast v10, Lyv;

    .line 78
    .line 79
    iget-object v10, v10, Lyv;->e:Ljava/lang/String;

    .line 80
    .line 81
    invoke-static {v10}, Ld01;->c(Ljava/lang/String;)Landroid/graphics/Typeface;

    .line 82
    .line 83
    .line 84
    move-result-object v10

    .line 85
    if-nez v10, :cond_3

    .line 86
    .line 87
    goto :goto_0

    .line 88
    :cond_3
    add-int/lit8 v6, v6, 0x1

    .line 89
    .line 90
    goto :goto_1

    .line 91
    :cond_4
    move-object v10, v7

    .line 92
    move v6, v9

    .line 93
    :goto_2
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 94
    .line 95
    .line 96
    move-result v11

    .line 97
    if-ge v6, v11, :cond_9

    .line 98
    .line 99
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    move-result-object v11

    .line 103
    check-cast v11, Lyv;

    .line 104
    .line 105
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 106
    .line 107
    .line 108
    move-result v12

    .line 109
    sub-int/2addr v12, v8

    .line 110
    if-ne v6, v12, :cond_5

    .line 111
    .line 112
    iget-object v12, v11, Lyv;->f:Ljava/lang/String;

    .line 113
    .line 114
    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 115
    .line 116
    .line 117
    move-result v12

    .line 118
    if-eqz v12, :cond_5

    .line 119
    .line 120
    iget-object v2, v11, Lyv;->e:Ljava/lang/String;

    .line 121
    .line 122
    invoke-virtual {v10, v2}, Landroid/graphics/Typeface$CustomFallbackBuilder;->setSystemFallback(Ljava/lang/String;)Landroid/graphics/Typeface$CustomFallbackBuilder;

    .line 123
    .line 124
    .line 125
    goto :goto_5

    .line 126
    :cond_5
    iget-object v12, v11, Lyv;->e:Ljava/lang/String;

    .line 127
    .line 128
    iget-object v13, v11, Lyv;->f:Ljava/lang/String;

    .line 129
    .line 130
    invoke-static {v12}, Ld01;->c(Ljava/lang/String;)Landroid/graphics/Typeface;

    .line 131
    .line 132
    .line 133
    move-result-object v12

    .line 134
    invoke-static {v12}, Ld01;->d(Landroid/graphics/Typeface;)Landroid/graphics/fonts/Font;

    .line 135
    .line 136
    .line 137
    move-result-object v12

    .line 138
    if-nez v12, :cond_6

    .line 139
    .line 140
    new-instance v5, Ljava/lang/StringBuilder;

    .line 141
    .line 142
    const-string v6, "Unable identify the primary font for "

    .line 143
    .line 144
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 145
    .line 146
    .line 147
    iget-object v6, v11, Lyv;->e:Ljava/lang/String;

    .line 148
    .line 149
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 150
    .line 151
    .line 152
    const-string v6, ". Falling back to provider font."

    .line 153
    .line 154
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 155
    .line 156
    .line 157
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 158
    .line 159
    .line 160
    move-result-object v5

    .line 161
    invoke-static {v2, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 162
    .line 163
    .line 164
    goto :goto_0

    .line 165
    :cond_6
    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 166
    .line 167
    .line 168
    move-result v11

    .line 169
    if-nez v11, :cond_7

    .line 170
    .line 171
    :try_start_0
    new-instance v11, Landroid/graphics/fonts/FontFamily$Builder;

    .line 172
    .line 173
    new-instance v11, Landroid/graphics/fonts/Font$Builder;

    .line 174
    .line 175
    invoke-static {v12}, Lrj;->a(Landroid/graphics/fonts/Font;)Landroid/graphics/fonts/Font$Builder;

    .line 176
    .line 177
    .line 178
    move-result-object v11

    .line 179
    invoke-virtual {v11, v13}, Landroid/graphics/fonts/Font$Builder;->setFontVariationSettings(Ljava/lang/String;)Landroid/graphics/fonts/Font$Builder;

    .line 180
    .line 181
    .line 182
    move-result-object v11

    .line 183
    invoke-virtual {v11}, Landroid/graphics/fonts/Font$Builder;->build()Landroid/graphics/fonts/Font;

    .line 184
    .line 185
    .line 186
    move-result-object v11

    .line 187
    new-instance v12, Landroid/graphics/fonts/FontFamily$Builder;

    .line 188
    .line 189
    invoke-direct {v12, v11}, Landroid/graphics/fonts/FontFamily$Builder;-><init>(Landroid/graphics/fonts/Font;)V

    .line 190
    .line 191
    .line 192
    invoke-virtual {v12}, Landroid/graphics/fonts/FontFamily$Builder;->build()Landroid/graphics/fonts/FontFamily;

    .line 193
    .line 194
    .line 195
    move-result-object v11
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 196
    goto :goto_3

    .line 197
    :catch_0
    const-string v5, "Failed to clone Font instance. Fall back to provider font."

    .line 198
    .line 199
    invoke-static {v2, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    .line 201
    .line 202
    goto/16 :goto_0

    .line 203
    .line 204
    :cond_7
    new-instance v11, Landroid/graphics/fonts/FontFamily$Builder;

    .line 205
    .line 206
    invoke-direct {v11, v12}, Landroid/graphics/fonts/FontFamily$Builder;-><init>(Landroid/graphics/fonts/Font;)V

    .line 207
    .line 208
    .line 209
    invoke-virtual {v11}, Landroid/graphics/fonts/FontFamily$Builder;->build()Landroid/graphics/fonts/FontFamily;

    .line 210
    .line 211
    .line 212
    move-result-object v11

    .line 213
    :goto_3
    if-nez v10, :cond_8

    .line 214
    .line 215
    new-instance v10, Landroid/graphics/Typeface$CustomFallbackBuilder;

    .line 216
    .line 217
    invoke-direct {v10, v11}, Landroid/graphics/Typeface$CustomFallbackBuilder;-><init>(Landroid/graphics/fonts/FontFamily;)V

    .line 218
    .line 219
    .line 220
    goto :goto_4

    .line 221
    :cond_8
    invoke-virtual {v10, v11}, Landroid/graphics/Typeface$CustomFallbackBuilder;->addCustomFallback(Landroid/graphics/fonts/FontFamily;)Landroid/graphics/Typeface$CustomFallbackBuilder;

    .line 222
    .line 223
    .line 224
    :goto_4
    add-int/lit8 v6, v6, 0x1

    .line 225
    .line 226
    goto/16 :goto_2

    .line 227
    .line 228
    :cond_9
    :goto_5
    invoke-virtual {v10}, Landroid/graphics/Typeface$CustomFallbackBuilder;->build()Landroid/graphics/Typeface;

    .line 229
    .line 230
    .line 231
    move-result-object v5

    .line 232
    :goto_6
    if-eqz v5, :cond_a

    .line 233
    .line 234
    new-instance p0, Landroid/os/Handler;

    .line 235
    .line 236
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 237
    .line 238
    .line 239
    move-result-object v0

    .line 240
    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 241
    .line 242
    .line 243
    new-instance v0, Ll7;

    .line 244
    .line 245
    invoke-direct {v0, v3, v1, v5}, Ll7;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 246
    .line 247
    .line 248
    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 249
    .line 250
    .line 251
    sget-object p0, Ld01;->b:Lf90;

    .line 252
    .line 253
    invoke-static/range {p2 .. p6}, Ld01;->b(Landroid/content/res/Resources;ILjava/lang/String;II)Ljava/lang/String;

    .line 254
    .line 255
    .line 256
    move-result-object v0

    .line 257
    invoke-virtual {p0, v0, v5}, Lf90;->b(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 258
    .line 259
    .line 260
    return-object v5

    .line 261
    :cond_a
    iget v2, v0, Liw;->c:I

    .line 262
    .line 263
    if-nez v2, :cond_b

    .line 264
    .line 265
    move v2, v8

    .line 266
    goto :goto_7

    .line 267
    :cond_b
    move v2, v9

    .line 268
    :goto_7
    iget v6, v0, Liw;->b:I

    .line 269
    .line 270
    new-instance v3, Landroid/os/Handler;

    .line 271
    .line 272
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 273
    .line 274
    .line 275
    move-result-object v5

    .line 276
    invoke-direct {v3, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 277
    .line 278
    .line 279
    new-instance v5, Ly31;

    .line 280
    .line 281
    const/16 v10, 0x15

    .line 282
    .line 283
    invoke-direct {v5, v9, v10}, Ly31;-><init>(CI)V

    .line 284
    .line 285
    .line 286
    iput-object v1, v5, Ly31;->j:Ljava/lang/Object;

    .line 287
    .line 288
    iget-object v0, v0, Liw;->a:Ljava/util/ArrayList;

    .line 289
    .line 290
    new-instance v10, Lm5;

    .line 291
    .line 292
    new-instance v1, Ldp0;

    .line 293
    .line 294
    invoke-direct {v1, v3, v9}, Ldp0;-><init>(Landroid/os/Handler;I)V

    .line 295
    .line 296
    .line 297
    const/16 v3, 0x8

    .line 298
    .line 299
    invoke-direct {v10, v3, v5, v1}, Lm5;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 300
    .line 301
    .line 302
    const/4 v3, 0x5

    .line 303
    if-eqz v2, :cond_f

    .line 304
    .line 305
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 306
    .line 307
    .line 308
    move-result v2

    .line 309
    if-gt v2, v8, :cond_e

    .line 310
    .line 311
    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 312
    .line 313
    .line 314
    move-result-object v0

    .line 315
    check-cast v0, Lyv;

    .line 316
    .line 317
    sget-object v2, Lew;->a:Lf90;

    .line 318
    .line 319
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 320
    .line 321
    .line 322
    move-result-object v2

    .line 323
    new-instance v11, Ljava/util/ArrayList;

    .line 324
    .line 325
    invoke-direct {v11, v8}, Ljava/util/ArrayList;-><init>(I)V

    .line 326
    .line 327
    .line 328
    aget-object v2, v2, v9

    .line 329
    .line 330
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 331
    .line 332
    .line 333
    invoke-virtual {v11, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 334
    .line 335
    .line 336
    invoke-static {v11}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 337
    .line 338
    .line 339
    move-result-object v2

    .line 340
    invoke-static {v2, v4}, Lew;->a(Ljava/util/List;I)Ljava/lang/String;

    .line 341
    .line 342
    .line 343
    move-result-object v2

    .line 344
    sget-object v11, Lew;->a:Lf90;

    .line 345
    .line 346
    invoke-virtual {v11, v2}, Lf90;->a(Ljava/lang/Object;)Ljava/lang/Object;

    .line 347
    .line 348
    .line 349
    move-result-object v11

    .line 350
    check-cast v11, Landroid/graphics/Typeface;

    .line 351
    .line 352
    if-eqz v11, :cond_c

    .line 353
    .line 354
    new-instance p0, Ll2;

    .line 355
    .line 356
    invoke-direct {p0, v5, v11, v3, v9}, Ll2;-><init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 357
    .line 358
    .line 359
    invoke-virtual {v1, p0}, Ldp0;->execute(Ljava/lang/Runnable;)V

    .line 360
    .line 361
    .line 362
    move-object v7, v11

    .line 363
    goto/16 :goto_b

    .line 364
    .line 365
    :cond_c
    const/4 v1, -0x1

    .line 366
    if-ne v6, v1, :cond_d

    .line 367
    .line 368
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 369
    .line 370
    .line 371
    move-result-object v0

    .line 372
    new-instance v1, Ljava/util/ArrayList;

    .line 373
    .line 374
    invoke-direct {v1, v8}, Ljava/util/ArrayList;-><init>(I)V

    .line 375
    .line 376
    .line 377
    aget-object v0, v0, v9

    .line 378
    .line 379
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 380
    .line 381
    .line 382
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 383
    .line 384
    .line 385
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 386
    .line 387
    .line 388
    move-result-object v0

    .line 389
    invoke-static {v2, p0, v0, v4}, Lew;->b(Ljava/lang/String;Landroid/content/Context;Ljava/util/List;I)Ldw;

    .line 390
    .line 391
    .line 392
    move-result-object p0

    .line 393
    invoke-virtual {v10, p0}, Lm5;->u(Ldw;)V

    .line 394
    .line 395
    .line 396
    iget-object v7, p0, Ldw;->a:Landroid/graphics/Typeface;

    .line 397
    .line 398
    goto/16 :goto_b

    .line 399
    .line 400
    :cond_d
    move-object v3, v0

    .line 401
    new-instance v0, Lbw;

    .line 402
    .line 403
    const/4 v5, 0x0

    .line 404
    move-object v1, v2

    .line 405
    move-object v2, p0

    .line 406
    invoke-direct/range {v0 .. v5}, Lbw;-><init>(Ljava/lang/String;Landroid/content/Context;Ljava/lang/Object;II)V

    .line 407
    .line 408
    .line 409
    :try_start_1
    sget-object p0, Lew;->b:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 410
    .line 411
    invoke-interface {p0, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    .line 412
    .line 413
    .line 414
    move-result-object p0
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_4

    .line 415
    int-to-long v0, v6

    .line 416
    :try_start_2
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 417
    .line 418
    invoke-interface {p0, v0, v1, v2}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 419
    .line 420
    .line 421
    move-result-object p0
    :try_end_2
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_2 .. :try_end_2} :catch_3

    .line 422
    :try_start_3
    check-cast p0, Ldw;

    .line 423
    .line 424
    invoke-virtual {v10, p0}, Lm5;->u(Ldw;)V

    .line 425
    .line 426
    .line 427
    iget-object v7, p0, Ldw;->a:Landroid/graphics/Typeface;

    .line 428
    .line 429
    goto/16 :goto_b

    .line 430
    .line 431
    :catch_1
    move-exception v0

    .line 432
    move-object p0, v0

    .line 433
    goto :goto_8

    .line 434
    :catch_2
    move-exception v0

    .line 435
    move-object p0, v0

    .line 436
    goto :goto_9

    .line 437
    :catch_3
    new-instance p0, Ljava/lang/InterruptedException;

    .line 438
    .line 439
    const-string v0, "timeout"

    .line 440
    .line 441
    invoke-direct {p0, v0}, Ljava/lang/InterruptedException;-><init>(Ljava/lang/String;)V

    .line 442
    .line 443
    .line 444
    throw p0

    .line 445
    :goto_8
    throw p0

    .line 446
    :goto_9
    new-instance v0, Ljava/lang/RuntimeException;

    .line 447
    .line 448
    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 449
    .line 450
    .line 451
    throw v0
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_4

    .line 452
    :catch_4
    iget-object p0, v10, Lm5;->k:Ljava/lang/Object;

    .line 453
    .line 454
    check-cast p0, Ldp0;

    .line 455
    .line 456
    iget-object v0, v10, Lm5;->j:Ljava/lang/Object;

    .line 457
    .line 458
    check-cast v0, Ly31;

    .line 459
    .line 460
    new-instance v1, Lj3;

    .line 461
    .line 462
    const/4 v2, -0x3

    .line 463
    invoke-direct {v1, v0, v2}, Lj3;-><init>(Ly31;I)V

    .line 464
    .line 465
    .line 466
    invoke-virtual {p0, v1}, Ldp0;->execute(Ljava/lang/Runnable;)V

    .line 467
    .line 468
    .line 469
    goto/16 :goto_b

    .line 470
    .line 471
    :cond_e
    const-string p0, "Fallbacks with blocking fetches are not supported for performance reasons"

    .line 472
    .line 473
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 474
    .line 475
    .line 476
    return-object v7

    .line 477
    :cond_f
    invoke-static {v0, v4}, Lew;->a(Ljava/util/List;I)Ljava/lang/String;

    .line 478
    .line 479
    .line 480
    move-result-object v2

    .line 481
    sget-object v6, Lew;->a:Lf90;

    .line 482
    .line 483
    invoke-virtual {v6, v2}, Lf90;->a(Ljava/lang/Object;)Ljava/lang/Object;

    .line 484
    .line 485
    .line 486
    move-result-object v6

    .line 487
    check-cast v6, Landroid/graphics/Typeface;

    .line 488
    .line 489
    if-eqz v6, :cond_10

    .line 490
    .line 491
    new-instance p0, Ll2;

    .line 492
    .line 493
    invoke-direct {p0, v5, v6, v3, v9}, Ll2;-><init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 494
    .line 495
    .line 496
    invoke-virtual {v1, p0}, Ldp0;->execute(Ljava/lang/Runnable;)V

    .line 497
    .line 498
    .line 499
    move-object v7, v6

    .line 500
    goto :goto_b

    .line 501
    :cond_10
    new-instance v1, Lcw;

    .line 502
    .line 503
    invoke-direct {v1, v10, v9}, Lcw;-><init>(Ljava/lang/Object;I)V

    .line 504
    .line 505
    .line 506
    sget-object v5, Lew;->c:Ljava/lang/Object;

    .line 507
    .line 508
    monitor-enter v5

    .line 509
    :try_start_4
    sget-object v3, Lew;->d:Lvs0;

    .line 510
    .line 511
    invoke-virtual {v3, v2}, Lvs0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 512
    .line 513
    .line 514
    move-result-object v6

    .line 515
    check-cast v6, Ljava/util/ArrayList;

    .line 516
    .line 517
    if-eqz v6, :cond_11

    .line 518
    .line 519
    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 520
    .line 521
    .line 522
    monitor-exit v5

    .line 523
    goto :goto_b

    .line 524
    :catchall_0
    move-exception v0

    .line 525
    move-object p0, v0

    .line 526
    goto :goto_c

    .line 527
    :cond_11
    new-instance v6, Ljava/util/ArrayList;

    .line 528
    .line 529
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 530
    .line 531
    .line 532
    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 533
    .line 534
    .line 535
    invoke-virtual {v3, v2, v6}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 536
    .line 537
    .line 538
    monitor-exit v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 539
    move-object v3, v0

    .line 540
    new-instance v0, Lbw;

    .line 541
    .line 542
    const/4 v5, 0x1

    .line 543
    move-object v1, v2

    .line 544
    move-object v2, p0

    .line 545
    invoke-direct/range {v0 .. v5}, Lbw;-><init>(Ljava/lang/String;Landroid/content/Context;Ljava/lang/Object;II)V

    .line 546
    .line 547
    .line 548
    sget-object p0, Lew;->b:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 549
    .line 550
    new-instance v2, Lcw;

    .line 551
    .line 552
    invoke-direct {v2, v1, v8}, Lcw;-><init>(Ljava/lang/Object;I)V

    .line 553
    .line 554
    .line 555
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    .line 556
    .line 557
    .line 558
    move-result-object v1

    .line 559
    if-nez v1, :cond_12

    .line 560
    .line 561
    new-instance v1, Landroid/os/Handler;

    .line 562
    .line 563
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 564
    .line 565
    .line 566
    move-result-object v3

    .line 567
    invoke-direct {v1, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 568
    .line 569
    .line 570
    goto :goto_a

    .line 571
    :cond_12
    new-instance v1, Landroid/os/Handler;

    .line 572
    .line 573
    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    .line 574
    .line 575
    .line 576
    :goto_a
    new-instance v3, Lzn;

    .line 577
    .line 578
    invoke-direct {v3}, Lzn;-><init>()V

    .line 579
    .line 580
    .line 581
    iput-object v0, v3, Lzn;->j:Ljava/lang/Object;

    .line 582
    .line 583
    iput-object v2, v3, Lzn;->k:Ljava/lang/Object;

    .line 584
    .line 585
    iput-object v1, v3, Lzn;->l:Ljava/lang/Object;

    .line 586
    .line 587
    invoke-virtual {p0, v3}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    .line 588
    .line 589
    .line 590
    :goto_b
    move-object/from16 v6, p2

    .line 591
    .line 592
    goto :goto_d

    .line 593
    :goto_c
    :try_start_5
    monitor-exit v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 594
    throw p0

    .line 595
    :cond_13
    sget-object v5, Ld01;->a:Lmd2;

    .line 596
    .line 597
    move-object v0, p1

    .line 598
    check-cast v0, Lgw;

    .line 599
    .line 600
    move-object/from16 v6, p2

    .line 601
    .line 602
    invoke-virtual {v5, p0, v0, v6, v4}, Lmd2;->a(Landroid/content/Context;Lgw;Landroid/content/res/Resources;I)Landroid/graphics/Typeface;

    .line 603
    .line 604
    .line 605
    move-result-object v7

    .line 606
    if-eqz v7, :cond_14

    .line 607
    .line 608
    new-instance p0, Landroid/os/Handler;

    .line 609
    .line 610
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 611
    .line 612
    .line 613
    move-result-object v0

    .line 614
    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 615
    .line 616
    .line 617
    new-instance v0, Ll7;

    .line 618
    .line 619
    invoke-direct {v0, v3, v1, v7}, Ll7;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 620
    .line 621
    .line 622
    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 623
    .line 624
    .line 625
    goto :goto_d

    .line 626
    :cond_14
    invoke-virtual {v1}, Lb6;->b()V

    .line 627
    .line 628
    .line 629
    :goto_d
    if-eqz v7, :cond_15

    .line 630
    .line 631
    sget-object p0, Ld01;->b:Lf90;

    .line 632
    .line 633
    invoke-static/range {p2 .. p6}, Ld01;->b(Landroid/content/res/Resources;ILjava/lang/String;II)Ljava/lang/String;

    .line 634
    .line 635
    .line 636
    move-result-object v0

    .line 637
    invoke-virtual {p0, v0, v7}, Lf90;->b(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 638
    .line 639
    .line 640
    :cond_15
    return-object v7
.end method

.method public static b(Landroid/content/res/Resources;ILjava/lang/String;II)Ljava/lang/String;
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getResourcePackageName(I)Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const/16 p0, 0x2d

    .line 14
    .line 15
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    return-object p0
.end method

.method public static c(Ljava/lang/String;)Landroid/graphics/Typeface;
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    if-eqz p0, :cond_1

    .line 3
    .line 4
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    .line 5
    .line 6
    .line 7
    move-result v1

    .line 8
    if-eqz v1, :cond_0

    .line 9
    .line 10
    goto :goto_0

    .line 11
    :cond_0
    const/4 v1, 0x0

    .line 12
    invoke-static {p0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 17
    .line 18
    invoke-static {v2, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    if-eqz p0, :cond_1

    .line 23
    .line 24
    invoke-virtual {p0, v1}, Landroid/graphics/Typeface;->equals(Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    if-nez v1, :cond_1

    .line 29
    .line 30
    return-object p0

    .line 31
    :cond_1
    :goto_0
    return-object v0
.end method

.method public static d(Landroid/graphics/Typeface;)Landroid/graphics/fonts/Font;
    .locals 10

    .line 1
    sget-object v0, Ld01;->c:Landroid/graphics/Paint;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Landroid/graphics/Paint;

    .line 6
    .line 7
    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    .line 8
    .line 9
    .line 10
    sput-object v0, Ld01;->c:Landroid/graphics/Paint;

    .line 11
    .line 12
    :cond_0
    sget-object v0, Ld01;->c:Landroid/graphics/Paint;

    .line 13
    .line 14
    const/high16 v1, 0x41200000    # 10.0f

    .line 15
    .line 16
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 17
    .line 18
    .line 19
    sget-object v0, Ld01;->c:Landroid/graphics/Paint;

    .line 20
    .line 21
    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 22
    .line 23
    .line 24
    const/4 v8, 0x0

    .line 25
    sget-object v9, Ld01;->c:Landroid/graphics/Paint;

    .line 26
    .line 27
    const-string v1, " "

    .line 28
    .line 29
    const/4 v2, 0x0

    .line 30
    const/4 v3, 0x1

    .line 31
    const/4 v4, 0x0

    .line 32
    const/4 v5, 0x1

    .line 33
    const/4 v6, 0x0

    .line 34
    const/4 v7, 0x0

    .line 35
    invoke-static/range {v1 .. v9}, Landroid/graphics/text/TextRunShaper;->shapeTextRun(Ljava/lang/CharSequence;IIIIFFZLandroid/graphics/Paint;)Landroid/graphics/text/PositionedGlyphs;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-virtual {p0}, Landroid/graphics/text/PositionedGlyphs;->glyphCount()I

    .line 40
    .line 41
    .line 42
    move-result v0

    .line 43
    if-nez v0, :cond_1

    .line 44
    .line 45
    const/4 p0, 0x0

    .line 46
    return-object p0

    .line 47
    :cond_1
    const/4 v0, 0x0

    .line 48
    invoke-virtual {p0, v0}, Landroid/graphics/text/PositionedGlyphs;->getFont(I)Landroid/graphics/fonts/Font;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    return-object p0
.end method
