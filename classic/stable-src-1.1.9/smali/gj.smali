.class public final Lgj;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ldj;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lij;


# direct methods
.method public synthetic constructor <init>(Lij;I)V
    .locals 0

    .line 1
    iput p2, p0, Lgj;->a:I

    .line 2
    .line 3
    iput-object p1, p0, Lgj;->b:Lij;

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
    .locals 12

    .line 1
    iget v0, p0, Lgj;->a:I

    .line 2
    .line 3
    const-class v1, Ljava/util/Collection;

    .line 4
    .line 5
    sget-object v2, Lmc;->o:Ljava/lang/Object;

    .line 6
    .line 7
    const-class v3, Ljava/util/Map;

    .line 8
    .line 9
    const/4 v4, 0x1

    .line 10
    iget-object v5, p0, Lgj;->b:Lij;

    .line 11
    .line 12
    packed-switch v0, :pswitch_data_0

    .line 13
    .line 14
    .line 15
    iget-boolean p0, p1, Lph0;->e:Z

    .line 16
    .line 17
    iget-object v0, v5, Lmc;->d:Ljava/util/HashMap;

    .line 18
    .line 19
    if-eqz p0, :cond_1

    .line 20
    .line 21
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result p0

    .line 25
    if-eqz p0, :cond_0

    .line 26
    .line 27
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    goto :goto_0

    .line 32
    :cond_0
    check-cast p1, Llb0;

    .line 33
    .line 34
    iget-object p0, p1, Llb0;->k:Ljava/util/List;

    .line 35
    .line 36
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 37
    .line 38
    .line 39
    move-result p0

    .line 40
    new-instance p1, Ljava/util/LinkedHashSet;

    .line 41
    .line 42
    invoke-direct {p1, p0}, Ljava/util/LinkedHashSet;-><init>(I)V

    .line 43
    .line 44
    .line 45
    move-object p0, p1

    .line 46
    goto :goto_0

    .line 47
    :cond_1
    check-cast p1, Llb0;

    .line 48
    .line 49
    invoke-virtual {v5, p1}, Lmc;->h(Llh;)Ljava/util/Set;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    invoke-virtual {v5, p1, p0}, Lij;->k(Llb0;Ljava/util/Set;)V

    .line 54
    .line 55
    .line 56
    :goto_0
    return-object p0

    .line 57
    :pswitch_0
    move-object p0, p1

    .line 58
    check-cast p0, Lbs0;

    .line 59
    .line 60
    iget-boolean p1, p1, Lph0;->e:Z

    .line 61
    .line 62
    if-eqz p1, :cond_2

    .line 63
    .line 64
    invoke-virtual {v5, p0}, Lmc;->g(Lbs0;)Ljava/util/List;

    .line 65
    .line 66
    .line 67
    move-result-object p0

    .line 68
    goto :goto_1

    .line 69
    :cond_2
    invoke-virtual {v5, p0}, Lmc;->g(Lbs0;)Ljava/util/List;

    .line 70
    .line 71
    .line 72
    move-result-object p1

    .line 73
    invoke-virtual {v5, p0, p1}, Lmc;->d(Lbs0;Ljava/util/Collection;)V

    .line 74
    .line 75
    .line 76
    move-object p0, p1

    .line 77
    :goto_1
    return-object p0

    .line 78
    :pswitch_1
    move-object p0, p1

    .line 79
    check-cast p0, Llb0;

    .line 80
    .line 81
    iget-boolean p1, p1, Lph0;->e:Z

    .line 82
    .line 83
    if-eqz p1, :cond_3

    .line 84
    .line 85
    iget-object p0, p0, Llb0;->k:Ljava/util/List;

    .line 86
    .line 87
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 88
    .line 89
    .line 90
    move-result p0

    .line 91
    new-instance p1, Ljava/util/LinkedHashMap;

    .line 92
    .line 93
    invoke-direct {p1, p0}, Ljava/util/LinkedHashMap;-><init>(I)V

    .line 94
    .line 95
    .line 96
    goto :goto_3

    .line 97
    :cond_3
    invoke-virtual {v5, v3, p0, v4}, Lmc;->f(Ljava/lang/Class;Lph0;Z)Ljava/lang/Object;

    .line 98
    .line 99
    .line 100
    move-result-object p1

    .line 101
    if-eq p1, v2, :cond_4

    .line 102
    .line 103
    check-cast p1, Ljava/util/Map;

    .line 104
    .line 105
    goto :goto_2

    .line 106
    :cond_4
    iget-object p1, p0, Llb0;->k:Ljava/util/List;

    .line 107
    .line 108
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 109
    .line 110
    .line 111
    move-result p1

    .line 112
    new-instance v0, Ljava/util/LinkedHashMap;

    .line 113
    .line 114
    invoke-direct {v0, p1}, Ljava/util/LinkedHashMap;-><init>(I)V

    .line 115
    .line 116
    .line 117
    move-object p1, v0

    .line 118
    :goto_2
    invoke-virtual {v5, p0, p1}, Lij;->j(Llb0;Ljava/util/Map;)V

    .line 119
    .line 120
    .line 121
    :goto_3
    return-object p1

    .line 122
    :pswitch_2
    :try_start_0
    invoke-virtual {p0, p1}, Lgj;->d(Lph0;)Ldj;

    .line 123
    .line 124
    .line 125
    move-result-object p0

    .line 126
    invoke-interface {p0, p1}, Ldj;->a(Lph0;)Ljava/lang/Object;

    .line 127
    .line 128
    .line 129
    move-result-object p0
    :try_end_0
    .catch Ljj; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 130
    return-object p0

    .line 131
    :catch_0
    move-exception v0

    .line 132
    move-object p0, v0

    .line 133
    move-object v5, p0

    .line 134
    new-instance v0, Ljj;

    .line 135
    .line 136
    new-instance p0, Ljava/lang/StringBuilder;

    .line 137
    .line 138
    const-string v1, "Can\'t construct a java object for "

    .line 139
    .line 140
    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 141
    .line 142
    .line 143
    iget-object v1, p1, Lph0;->a:Lww0;

    .line 144
    .line 145
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 146
    .line 147
    .line 148
    const-string v1, "; exception="

    .line 149
    .line 150
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 151
    .line 152
    .line 153
    invoke-virtual {v5}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 154
    .line 155
    .line 156
    move-result-object v1

    .line 157
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 158
    .line 159
    .line 160
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 161
    .line 162
    .line 163
    move-result-object v3

    .line 164
    iget-object v4, p1, Lph0;->b:Lpb0;

    .line 165
    .line 166
    const/4 v1, 0x0

    .line 167
    const/4 v2, 0x0

    .line 168
    invoke-direct/range {v0 .. v5}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 169
    .line 170
    .line 171
    throw v0

    .line 172
    :catch_1
    move-exception v0

    .line 173
    move-object p0, v0

    .line 174
    throw p0

    .line 175
    :pswitch_3
    move-object p0, p1

    .line 176
    check-cast p0, Lbs0;

    .line 177
    .line 178
    const-class v0, Ljava/util/Set;

    .line 179
    .line 180
    iget-object v2, p1, Lph0;->d:Ljava/lang/Class;

    .line 181
    .line 182
    invoke-virtual {v0, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 183
    .line 184
    .line 185
    move-result v0

    .line 186
    if-eqz v0, :cond_6

    .line 187
    .line 188
    iget-boolean p1, p1, Lph0;->e:Z

    .line 189
    .line 190
    if-nez p1, :cond_5

    .line 191
    .line 192
    invoke-virtual {v5, p0}, Lmc;->h(Llh;)Ljava/util/Set;

    .line 193
    .line 194
    .line 195
    move-result-object p1

    .line 196
    invoke-virtual {v5, p0, p1}, Lmc;->d(Lbs0;Ljava/util/Collection;)V

    .line 197
    .line 198
    .line 199
    goto/16 :goto_a

    .line 200
    .line 201
    :cond_5
    new-instance p0, Lj61;

    .line 202
    .line 203
    const-string p1, "Set cannot be recursive."

    .line 204
    .line 205
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 206
    .line 207
    .line 208
    throw p0

    .line 209
    :cond_6
    iget-object v0, p1, Lph0;->d:Ljava/lang/Class;

    .line 210
    .line 211
    invoke-virtual {v1, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 212
    .line 213
    .line 214
    move-result v0

    .line 215
    if-eqz v0, :cond_8

    .line 216
    .line 217
    iget-boolean p1, p1, Lph0;->e:Z

    .line 218
    .line 219
    if-eqz p1, :cond_7

    .line 220
    .line 221
    invoke-virtual {v5, p0}, Lmc;->g(Lbs0;)Ljava/util/List;

    .line 222
    .line 223
    .line 224
    move-result-object p1

    .line 225
    goto/16 :goto_a

    .line 226
    .line 227
    :cond_7
    invoke-virtual {v5, p0}, Lmc;->g(Lbs0;)Ljava/util/List;

    .line 228
    .line 229
    .line 230
    move-result-object p1

    .line 231
    invoke-virtual {v5, p0, p1}, Lmc;->d(Lbs0;Ljava/util/Collection;)V

    .line 232
    .line 233
    .line 234
    goto/16 :goto_a

    .line 235
    .line 236
    :cond_8
    iget-object v0, p1, Lph0;->d:Ljava/lang/Class;

    .line 237
    .line 238
    invoke-virtual {v0}, Ljava/lang/Class;->isArray()Z

    .line 239
    .line 240
    .line 241
    move-result v0

    .line 242
    if-eqz v0, :cond_a

    .line 243
    .line 244
    iget-boolean v0, p1, Lph0;->e:Z

    .line 245
    .line 246
    if-eqz v0, :cond_9

    .line 247
    .line 248
    iget-object p1, p1, Lph0;->d:Ljava/lang/Class;

    .line 249
    .line 250
    iget-object p0, p0, Lbs0;->k:Ljava/util/ArrayList;

    .line 251
    .line 252
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 253
    .line 254
    .line 255
    move-result p0

    .line 256
    invoke-virtual {p1}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    .line 257
    .line 258
    .line 259
    move-result-object p1

    .line 260
    invoke-static {p1, p0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    .line 261
    .line 262
    .line 263
    move-result-object p1

    .line 264
    goto/16 :goto_a

    .line 265
    .line 266
    :cond_9
    iget-object p1, p0, Lph0;->d:Ljava/lang/Class;

    .line 267
    .line 268
    iget-object v0, p0, Lbs0;->k:Ljava/util/ArrayList;

    .line 269
    .line 270
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 271
    .line 272
    .line 273
    move-result v0

    .line 274
    invoke-virtual {p1}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    .line 275
    .line 276
    .line 277
    move-result-object p1

    .line 278
    invoke-static {p1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    .line 279
    .line 280
    .line 281
    move-result-object p1

    .line 282
    invoke-virtual {v5, p0, p1}, Lmc;->b(Lbs0;Ljava/lang/Object;)V

    .line 283
    .line 284
    .line 285
    goto/16 :goto_a

    .line 286
    .line 287
    :cond_a
    new-instance v0, Ljava/util/ArrayList;

    .line 288
    .line 289
    iget-object v1, p0, Lbs0;->k:Ljava/util/ArrayList;

    .line 290
    .line 291
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 292
    .line 293
    .line 294
    move-result v2

    .line 295
    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 296
    .line 297
    .line 298
    iget-object v2, p1, Lph0;->d:Ljava/lang/Class;

    .line 299
    .line 300
    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredConstructors()[Ljava/lang/reflect/Constructor;

    .line 301
    .line 302
    .line 303
    move-result-object v2

    .line 304
    array-length v3, v2

    .line 305
    const/4 v6, 0x0

    .line 306
    move v7, v6

    .line 307
    :goto_4
    if-ge v7, v3, :cond_c

    .line 308
    .line 309
    aget-object v8, v2, v7

    .line 310
    .line 311
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 312
    .line 313
    .line 314
    move-result v9

    .line 315
    invoke-virtual {v8}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    .line 316
    .line 317
    .line 318
    move-result-object v10

    .line 319
    array-length v10, v10

    .line 320
    if-ne v9, v10, :cond_b

    .line 321
    .line 322
    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 323
    .line 324
    .line 325
    :cond_b
    add-int/lit8 v7, v7, 0x1

    .line 326
    .line 327
    goto :goto_4

    .line 328
    :cond_c
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 329
    .line 330
    .line 331
    move-result v2

    .line 332
    if-nez v2, :cond_1b

    .line 333
    .line 334
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 335
    .line 336
    .line 337
    move-result v2

    .line 338
    if-ne v2, v4, :cond_e

    .line 339
    .line 340
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 341
    .line 342
    .line 343
    move-result p0

    .line 344
    new-array p0, p0, [Ljava/lang/Object;

    .line 345
    .line 346
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 347
    .line 348
    .line 349
    move-result-object p1

    .line 350
    check-cast p1, Ljava/lang/reflect/Constructor;

    .line 351
    .line 352
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 353
    .line 354
    .line 355
    move-result v0

    .line 356
    move v2, v6

    .line 357
    :goto_5
    if-ge v2, v0, :cond_d

    .line 358
    .line 359
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 360
    .line 361
    .line 362
    move-result-object v3

    .line 363
    add-int/lit8 v2, v2, 0x1

    .line 364
    .line 365
    check-cast v3, Lph0;

    .line 366
    .line 367
    invoke-virtual {p1}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    .line 368
    .line 369
    .line 370
    move-result-object v7

    .line 371
    aget-object v7, v7, v6

    .line 372
    .line 373
    invoke-virtual {v3, v7}, Lph0;->b(Ljava/lang/Class;)V

    .line 374
    .line 375
    .line 376
    add-int/lit8 v7, v6, 0x1

    .line 377
    .line 378
    invoke-virtual {v5, v3}, Lmc;->c(Lph0;)Ljava/lang/Object;

    .line 379
    .line 380
    .line 381
    move-result-object v3

    .line 382
    aput-object v3, p0, v6

    .line 383
    .line 384
    move v6, v7

    .line 385
    goto :goto_5

    .line 386
    :cond_d
    :try_start_1
    invoke-virtual {p1, v4}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 387
    .line 388
    .line 389
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    .line 390
    .line 391
    .line 392
    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    .line 393
    goto/16 :goto_a

    .line 394
    .line 395
    :catch_2
    move-exception v0

    .line 396
    move-object p0, v0

    .line 397
    new-instance p1, Lj61;

    .line 398
    .line 399
    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 400
    .line 401
    .line 402
    throw p1

    .line 403
    :cond_e
    invoke-virtual {v5, p0}, Lmc;->g(Lbs0;)Ljava/util/List;

    .line 404
    .line 405
    .line 406
    move-result-object v2

    .line 407
    invoke-virtual {v5, p0, v2}, Lmc;->d(Lbs0;Ljava/util/Collection;)V

    .line 408
    .line 409
    .line 410
    invoke-interface {v2}, Ljava/util/List;->size()I

    .line 411
    .line 412
    .line 413
    move-result p0

    .line 414
    new-array p0, p0, [Ljava/lang/Class;

    .line 415
    .line 416
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 417
    .line 418
    .line 419
    move-result-object v3

    .line 420
    move v5, v6

    .line 421
    :goto_6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 422
    .line 423
    .line 424
    move-result v7

    .line 425
    if-eqz v7, :cond_f

    .line 426
    .line 427
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 428
    .line 429
    .line 430
    move-result-object v7

    .line 431
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 432
    .line 433
    .line 434
    move-result-object v7

    .line 435
    aput-object v7, p0, v5

    .line 436
    .line 437
    add-int/2addr v5, v4

    .line 438
    goto :goto_6

    .line 439
    :cond_f
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 440
    .line 441
    .line 442
    move-result v3

    .line 443
    move v5, v6

    .line 444
    :goto_7
    if-ge v5, v3, :cond_1b

    .line 445
    .line 446
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 447
    .line 448
    .line 449
    move-result-object v7

    .line 450
    add-int/lit8 v5, v5, 0x1

    .line 451
    .line 452
    check-cast v7, Ljava/lang/reflect/Constructor;

    .line 453
    .line 454
    invoke-virtual {v7}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    .line 455
    .line 456
    .line 457
    move-result-object v8

    .line 458
    move v9, v6

    .line 459
    :goto_8
    array-length v10, v8

    .line 460
    if-ge v9, v10, :cond_1a

    .line 461
    .line 462
    aget-object v10, v8, v9

    .line 463
    .line 464
    invoke-virtual {v10}, Ljava/lang/Class;->isPrimitive()Z

    .line 465
    .line 466
    .line 467
    move-result v11

    .line 468
    if-nez v11, :cond_10

    .line 469
    .line 470
    goto :goto_9

    .line 471
    :cond_10
    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    .line 472
    .line 473
    if-ne v10, v11, :cond_11

    .line 474
    .line 475
    const-class v10, Ljava/lang/Integer;

    .line 476
    .line 477
    goto :goto_9

    .line 478
    :cond_11
    sget-object v11, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    .line 479
    .line 480
    if-ne v10, v11, :cond_12

    .line 481
    .line 482
    const-class v10, Ljava/lang/Float;

    .line 483
    .line 484
    goto :goto_9

    .line 485
    :cond_12
    sget-object v11, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    .line 486
    .line 487
    if-ne v10, v11, :cond_13

    .line 488
    .line 489
    const-class v10, Ljava/lang/Double;

    .line 490
    .line 491
    goto :goto_9

    .line 492
    :cond_13
    sget-object v11, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    .line 493
    .line 494
    if-ne v10, v11, :cond_14

    .line 495
    .line 496
    const-class v10, Ljava/lang/Boolean;

    .line 497
    .line 498
    goto :goto_9

    .line 499
    :cond_14
    sget-object v11, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    .line 500
    .line 501
    if-ne v10, v11, :cond_15

    .line 502
    .line 503
    const-class v10, Ljava/lang/Long;

    .line 504
    .line 505
    goto :goto_9

    .line 506
    :cond_15
    sget-object v11, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    .line 507
    .line 508
    if-ne v10, v11, :cond_16

    .line 509
    .line 510
    const-class v10, Ljava/lang/Character;

    .line 511
    .line 512
    goto :goto_9

    .line 513
    :cond_16
    sget-object v11, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    .line 514
    .line 515
    if-ne v10, v11, :cond_17

    .line 516
    .line 517
    const-class v10, Ljava/lang/Short;

    .line 518
    .line 519
    goto :goto_9

    .line 520
    :cond_17
    sget-object v11, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    .line 521
    .line 522
    if-ne v10, v11, :cond_19

    .line 523
    .line 524
    const-class v10, Ljava/lang/Byte;

    .line 525
    .line 526
    :goto_9
    aget-object v11, p0, v9

    .line 527
    .line 528
    invoke-virtual {v10, v11}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 529
    .line 530
    .line 531
    move-result v10

    .line 532
    if-nez v10, :cond_18

    .line 533
    .line 534
    goto :goto_7

    .line 535
    :cond_18
    add-int/lit8 v9, v9, 0x1

    .line 536
    .line 537
    goto :goto_8

    .line 538
    :cond_19
    const-string p0, "Unexpected primitive "

    .line 539
    .line 540
    invoke-static {v10, p0}, Lw9;->h(Ljava/lang/Object;Ljava/lang/String;)V

    .line 541
    .line 542
    .line 543
    const/4 p1, 0x0

    .line 544
    goto :goto_a

    .line 545
    :cond_1a
    :try_start_2
    invoke-virtual {v7, v4}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 546
    .line 547
    .line 548
    invoke-interface {v2}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    .line 549
    .line 550
    .line 551
    move-result-object p0

    .line 552
    invoke-virtual {v7, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    .line 553
    .line 554
    .line 555
    move-result-object p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    .line 556
    :goto_a
    return-object p1

    .line 557
    :catch_3
    move-exception v0

    .line 558
    move-object p0, v0

    .line 559
    new-instance p1, Lj61;

    .line 560
    .line 561
    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 562
    .line 563
    .line 564
    throw p1

    .line 565
    :cond_1b
    new-instance p0, Lj61;

    .line 566
    .line 567
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 568
    .line 569
    .line 570
    move-result v0

    .line 571
    iget-object p1, p1, Lph0;->d:Ljava/lang/Class;

    .line 572
    .line 573
    new-instance v1, Ljava/lang/StringBuilder;

    .line 574
    .line 575
    const-string v2, "No suitable constructor with "

    .line 576
    .line 577
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 578
    .line 579
    .line 580
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 581
    .line 582
    .line 583
    const-string v0, " arguments found for "

    .line 584
    .line 585
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 586
    .line 587
    .line 588
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 589
    .line 590
    .line 591
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 592
    .line 593
    .line 594
    move-result-object p1

    .line 595
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 596
    .line 597
    .line 598
    throw p0

    .line 599
    :pswitch_4
    move-object v0, p1

    .line 600
    check-cast v0, Llb0;

    .line 601
    .line 602
    iget-object v6, p1, Lph0;->d:Ljava/lang/Class;

    .line 603
    .line 604
    invoke-virtual {v3, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 605
    .line 606
    .line 607
    move-result v6

    .line 608
    if-eqz v6, :cond_1f

    .line 609
    .line 610
    iget-boolean p0, p1, Lph0;->e:Z

    .line 611
    .line 612
    if-eqz p0, :cond_1d

    .line 613
    .line 614
    invoke-virtual {v5, v3, v0, v4}, Lmc;->f(Ljava/lang/Class;Lph0;Z)Ljava/lang/Object;

    .line 615
    .line 616
    .line 617
    move-result-object p0

    .line 618
    if-eq p0, v2, :cond_1c

    .line 619
    .line 620
    check-cast p0, Ljava/util/Map;

    .line 621
    .line 622
    goto :goto_d

    .line 623
    :cond_1c
    iget-object p0, v0, Llb0;->k:Ljava/util/List;

    .line 624
    .line 625
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 626
    .line 627
    .line 628
    move-result p0

    .line 629
    new-instance p1, Ljava/util/LinkedHashMap;

    .line 630
    .line 631
    invoke-direct {p1, p0}, Ljava/util/LinkedHashMap;-><init>(I)V

    .line 632
    .line 633
    .line 634
    move-object p0, p1

    .line 635
    goto :goto_d

    .line 636
    :cond_1d
    invoke-virtual {v5, v3, v0, v4}, Lmc;->f(Ljava/lang/Class;Lph0;Z)Ljava/lang/Object;

    .line 637
    .line 638
    .line 639
    move-result-object p0

    .line 640
    if-eq p0, v2, :cond_1e

    .line 641
    .line 642
    check-cast p0, Ljava/util/Map;

    .line 643
    .line 644
    goto :goto_b

    .line 645
    :cond_1e
    iget-object p0, v0, Llb0;->k:Ljava/util/List;

    .line 646
    .line 647
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 648
    .line 649
    .line 650
    move-result p0

    .line 651
    new-instance p1, Ljava/util/LinkedHashMap;

    .line 652
    .line 653
    invoke-direct {p1, p0}, Ljava/util/LinkedHashMap;-><init>(I)V

    .line 654
    .line 655
    .line 656
    move-object p0, p1

    .line 657
    :goto_b
    invoke-virtual {v5, v0, p0}, Lij;->j(Llb0;Ljava/util/Map;)V

    .line 658
    .line 659
    .line 660
    goto :goto_d

    .line 661
    :cond_1f
    iget-object v3, p1, Lph0;->d:Ljava/lang/Class;

    .line 662
    .line 663
    invoke-virtual {v1, v3}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 664
    .line 665
    .line 666
    move-result v1

    .line 667
    if-eqz v1, :cond_21

    .line 668
    .line 669
    iget-boolean p0, p1, Lph0;->e:Z

    .line 670
    .line 671
    if-eqz p0, :cond_20

    .line 672
    .line 673
    invoke-virtual {v5, v0}, Lmc;->h(Llh;)Ljava/util/Set;

    .line 674
    .line 675
    .line 676
    move-result-object p0

    .line 677
    goto :goto_d

    .line 678
    :cond_20
    invoke-virtual {v5, v0}, Lmc;->h(Llh;)Ljava/util/Set;

    .line 679
    .line 680
    .line 681
    move-result-object p0

    .line 682
    invoke-virtual {v5, v0, p0}, Lij;->k(Llb0;Ljava/util/Set;)V

    .line 683
    .line 684
    .line 685
    goto :goto_d

    .line 686
    :cond_21
    const-class v1, Ljava/lang/Object;

    .line 687
    .line 688
    invoke-virtual {v5, v1, v0, v4}, Lmc;->f(Ljava/lang/Class;Lph0;Z)Ljava/lang/Object;

    .line 689
    .line 690
    .line 691
    move-result-object v1

    .line 692
    if-eq v1, v2, :cond_23

    .line 693
    .line 694
    iget-boolean p1, p1, Lph0;->e:Z

    .line 695
    .line 696
    if-eqz p1, :cond_22

    .line 697
    .line 698
    :goto_c
    move-object p0, v1

    .line 699
    goto :goto_d

    .line 700
    :cond_22
    invoke-virtual {p0, v0, v1}, Lgj;->c(Llb0;Ljava/lang/Object;)V

    .line 701
    .line 702
    .line 703
    goto :goto_c

    .line 704
    :goto_d
    return-object p0

    .line 705
    :cond_23
    move-object p0, v0

    .line 706
    new-instance v0, Ljj;

    .line 707
    .line 708
    new-instance v1, Ljava/lang/StringBuilder;

    .line 709
    .line 710
    const-string v2, "Can\'t create an instance for "

    .line 711
    .line 712
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 713
    .line 714
    .line 715
    iget-object p0, p0, Lph0;->a:Lww0;

    .line 716
    .line 717
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 718
    .line 719
    .line 720
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 721
    .line 722
    .line 723
    move-result-object v3

    .line 724
    iget-object v4, p1, Lph0;->b:Lpb0;

    .line 725
    .line 726
    const/4 v5, 0x0

    .line 727
    const/4 v1, 0x0

    .line 728
    move-object v2, v1

    .line 729
    invoke-direct/range {v0 .. v5}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 730
    .line 731
    .line 732
    throw v0

    .line 733
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final b(Lph0;Ljava/lang/Object;)V
    .locals 6

    .line 1
    iget v0, p0, Lgj;->a:I

    .line 2
    .line 3
    iget-object v1, p0, Lgj;->b:Lij;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    iget-boolean p0, p1, Lph0;->e:Z

    .line 9
    .line 10
    if-eqz p0, :cond_0

    .line 11
    .line 12
    check-cast p1, Llb0;

    .line 13
    .line 14
    check-cast p2, Ljava/util/Set;

    .line 15
    .line 16
    invoke-virtual {v1, p1, p2}, Lij;->k(Llb0;Ljava/util/Set;)V

    .line 17
    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    const-string p0, "Unexpected recursive set structure. Node: "

    .line 21
    .line 22
    invoke-static {p1, p0}, Lw9;->h(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    return-void

    .line 26
    :pswitch_0
    iget-boolean p0, p1, Lph0;->e:Z

    .line 27
    .line 28
    if-eqz p0, :cond_1

    .line 29
    .line 30
    check-cast p1, Lbs0;

    .line 31
    .line 32
    check-cast p2, Ljava/util/List;

    .line 33
    .line 34
    invoke-virtual {v1, p1, p2}, Lmc;->d(Lbs0;Ljava/util/Collection;)V

    .line 35
    .line 36
    .line 37
    goto :goto_1

    .line 38
    :cond_1
    const-string p0, "Unexpected recursive sequence structure. Node: "

    .line 39
    .line 40
    invoke-static {p1, p0}, Lw9;->h(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    :goto_1
    return-void

    .line 44
    :pswitch_1
    iget-boolean p0, p1, Lph0;->e:Z

    .line 45
    .line 46
    if-eqz p0, :cond_2

    .line 47
    .line 48
    check-cast p1, Llb0;

    .line 49
    .line 50
    check-cast p2, Ljava/util/Map;

    .line 51
    .line 52
    invoke-virtual {v1, p1, p2}, Lij;->j(Llb0;Ljava/util/Map;)V

    .line 53
    .line 54
    .line 55
    goto :goto_2

    .line 56
    :cond_2
    const-string p0, "Unexpected recursive mapping structure. Node: "

    .line 57
    .line 58
    invoke-static {p1, p0}, Lw9;->h(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    :goto_2
    return-void

    .line 62
    :pswitch_2
    :try_start_0
    invoke-virtual {p0, p1}, Lgj;->d(Lph0;)Ldj;

    .line 63
    .line 64
    .line 65
    move-result-object p0

    .line 66
    invoke-interface {p0, p1, p2}, Ldj;->b(Lph0;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 67
    .line 68
    .line 69
    return-void

    .line 70
    :catch_0
    move-exception v0

    .line 71
    move-object p0, v0

    .line 72
    move-object v5, p0

    .line 73
    new-instance v0, Ljj;

    .line 74
    .line 75
    new-instance p0, Ljava/lang/StringBuilder;

    .line 76
    .line 77
    const-string p2, "Can\'t construct a second step for a java object for "

    .line 78
    .line 79
    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    iget-object p2, p1, Lph0;->a:Lww0;

    .line 83
    .line 84
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 85
    .line 86
    .line 87
    const-string p2, "; exception="

    .line 88
    .line 89
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    .line 91
    .line 92
    invoke-virtual {v5}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object p2

    .line 96
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    .line 98
    .line 99
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v3

    .line 103
    iget-object v4, p1, Lph0;->b:Lpb0;

    .line 104
    .line 105
    const/4 v1, 0x0

    .line 106
    const/4 v2, 0x0

    .line 107
    invoke-direct/range {v0 .. v5}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 108
    .line 109
    .line 110
    throw v0

    .line 111
    :pswitch_3
    move-object p0, p1

    .line 112
    check-cast p0, Lbs0;

    .line 113
    .line 114
    const-class v0, Ljava/util/List;

    .line 115
    .line 116
    iget-object v2, p1, Lph0;->d:Ljava/lang/Class;

    .line 117
    .line 118
    invoke-virtual {v0, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 119
    .line 120
    .line 121
    move-result v0

    .line 122
    if-eqz v0, :cond_3

    .line 123
    .line 124
    check-cast p2, Ljava/util/List;

    .line 125
    .line 126
    invoke-virtual {v1, p0, p2}, Lmc;->d(Lbs0;Ljava/util/Collection;)V

    .line 127
    .line 128
    .line 129
    goto :goto_3

    .line 130
    :cond_3
    iget-object p1, p1, Lph0;->d:Ljava/lang/Class;

    .line 131
    .line 132
    invoke-virtual {p1}, Ljava/lang/Class;->isArray()Z

    .line 133
    .line 134
    .line 135
    move-result p1

    .line 136
    if-eqz p1, :cond_4

    .line 137
    .line 138
    invoke-virtual {v1, p0, p2}, Lmc;->b(Lbs0;Ljava/lang/Object;)V

    .line 139
    .line 140
    .line 141
    :goto_3
    return-void

    .line 142
    :cond_4
    new-instance p0, Lj61;

    .line 143
    .line 144
    const-string p1, "Immutable objects cannot be recursive."

    .line 145
    .line 146
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 147
    .line 148
    .line 149
    throw p0

    .line 150
    :pswitch_4
    const-class v0, Ljava/util/Map;

    .line 151
    .line 152
    iget-object v2, p1, Lph0;->d:Ljava/lang/Class;

    .line 153
    .line 154
    invoke-virtual {v0, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 155
    .line 156
    .line 157
    move-result v0

    .line 158
    if-eqz v0, :cond_5

    .line 159
    .line 160
    check-cast p1, Llb0;

    .line 161
    .line 162
    check-cast p2, Ljava/util/Map;

    .line 163
    .line 164
    invoke-virtual {v1, p1, p2}, Lij;->j(Llb0;Ljava/util/Map;)V

    .line 165
    .line 166
    .line 167
    goto :goto_4

    .line 168
    :cond_5
    const-class v0, Ljava/util/Set;

    .line 169
    .line 170
    iget-object v2, p1, Lph0;->d:Ljava/lang/Class;

    .line 171
    .line 172
    invoke-virtual {v0, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 173
    .line 174
    .line 175
    move-result v0

    .line 176
    if-eqz v0, :cond_6

    .line 177
    .line 178
    check-cast p1, Llb0;

    .line 179
    .line 180
    check-cast p2, Ljava/util/Set;

    .line 181
    .line 182
    invoke-virtual {v1, p1, p2}, Lij;->k(Llb0;Ljava/util/Set;)V

    .line 183
    .line 184
    .line 185
    goto :goto_4

    .line 186
    :cond_6
    check-cast p1, Llb0;

    .line 187
    .line 188
    invoke-virtual {p0, p1, p2}, Lgj;->c(Llb0;Ljava/lang/Object;)V

    .line 189
    .line 190
    .line 191
    :goto_4
    return-void

    .line 192
    nop

    .line 193
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public c(Llb0;Ljava/lang/Object;)V
    .locals 12

    .line 1
    iget-object p0, p0, Lgj;->b:Lij;

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    invoke-virtual {p0, p1, v0}, Lij;->l(Llb0;Z)V

    .line 5
    .line 6
    .line 7
    iget-object v1, p1, Lph0;->d:Ljava/lang/Class;

    .line 8
    .line 9
    iget-object v2, p1, Llb0;->k:Ljava/util/List;

    .line 10
    .line 11
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 16
    .line 17
    .line 18
    move-result v3

    .line 19
    if-eqz v3, :cond_b

    .line 20
    .line 21
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v3

    .line 25
    check-cast v3, Lsh0;

    .line 26
    .line 27
    iget-object v4, v3, Lsh0;->b:Lph0;

    .line 28
    .line 29
    iget-object v3, v3, Lsh0;->a:Lph0;

    .line 30
    .line 31
    invoke-virtual {p0, v3}, Lmc;->c(Lph0;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v3

    .line 35
    check-cast v3, Ljava/lang/String;

    .line 36
    .line 37
    :try_start_0
    iget-object v5, p0, Lmc;->l:Ljava/util/HashMap;

    .line 38
    .line 39
    invoke-virtual {v5, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    move-result-object v5

    .line 43
    check-cast v5, Lc01;

    .line 44
    .line 45
    if-nez v5, :cond_1

    .line 46
    .line 47
    iget-object v6, p0, Lmc;->i:Lzl0;

    .line 48
    .line 49
    if-nez v6, :cond_0

    .line 50
    .line 51
    new-instance v6, Lzl0;

    .line 52
    .line 53
    invoke-direct {v6}, Lzl0;-><init>()V

    .line 54
    .line 55
    .line 56
    iput-object v6, p0, Lmc;->i:Lzl0;

    .line 57
    .line 58
    :cond_0
    iget-object v6, p0, Lmc;->i:Lzl0;

    .line 59
    .line 60
    iget v7, v6, Lzl0;->b:I

    .line 61
    .line 62
    invoke-virtual {v6, v1, v3, v7}, Lzl0;->b(Ljava/lang/Class;Ljava/lang/String;I)Lxl0;

    .line 63
    .line 64
    .line 65
    move-result-object v6

    .line 66
    goto :goto_2

    .line 67
    :goto_1
    move-object v10, p0

    .line 68
    goto/16 :goto_7

    .line 69
    .line 70
    :cond_1
    invoke-virtual {v5, v3}, Lc01;->b(Ljava/lang/String;)Lxl0;

    .line 71
    .line 72
    .line 73
    move-result-object v6

    .line 74
    :goto_2
    invoke-virtual {v6}, Lxl0;->d()Z

    .line 75
    .line 76
    .line 77
    move-result v7

    .line 78
    if-eqz v7, :cond_a

    .line 79
    .line 80
    invoke-virtual {v6}, Lxl0;->c()Ljava/lang/Class;

    .line 81
    .line 82
    .line 83
    move-result-object v7

    .line 84
    invoke-virtual {v4, v7}, Lph0;->b(Ljava/lang/Class;)V

    .line 85
    .line 86
    .line 87
    invoke-virtual {v4}, Lph0;->a()Lrh0;

    .line 88
    .line 89
    .line 90
    move-result-object v7

    .line 91
    sget-object v8, Lrh0;->c:Lrh0;

    .line 92
    .line 93
    if-eq v7, v8, :cond_5

    .line 94
    .line 95
    invoke-virtual {v6}, Lxl0;->a()[Ljava/lang/Class;

    .line 96
    .line 97
    .line 98
    move-result-object v7

    .line 99
    if-eqz v7, :cond_5

    .line 100
    .line 101
    array-length v8, v7

    .line 102
    if-lez v8, :cond_5

    .line 103
    .line 104
    invoke-virtual {v4}, Lph0;->a()Lrh0;

    .line 105
    .line 106
    .line 107
    move-result-object v8

    .line 108
    sget-object v9, Lrh0;->j:Lrh0;

    .line 109
    .line 110
    const/4 v10, 0x0

    .line 111
    if-ne v8, v9, :cond_2

    .line 112
    .line 113
    aget-object v7, v7, v10

    .line 114
    .line 115
    move-object v8, v4

    .line 116
    check-cast v8, Lbs0;

    .line 117
    .line 118
    iget-object v8, v8, Lbs0;->k:Ljava/util/ArrayList;

    .line 119
    .line 120
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 121
    .line 122
    .line 123
    move-result v9

    .line 124
    :goto_3
    if-ge v10, v9, :cond_5

    .line 125
    .line 126
    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 127
    .line 128
    .line 129
    move-result-object v11

    .line 130
    add-int/lit8 v10, v10, 0x1

    .line 131
    .line 132
    check-cast v11, Lph0;

    .line 133
    .line 134
    invoke-virtual {v11, v7}, Lph0;->b(Ljava/lang/Class;)V

    .line 135
    .line 136
    .line 137
    goto :goto_3

    .line 138
    :catch_0
    move-exception v0

    .line 139
    move-object p0, v0

    .line 140
    goto :goto_1

    .line 141
    :cond_2
    const-class v8, Ljava/util/Map;

    .line 142
    .line 143
    iget-object v9, v4, Lph0;->d:Ljava/lang/Class;

    .line 144
    .line 145
    invoke-virtual {v8, v9}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 146
    .line 147
    .line 148
    move-result v8

    .line 149
    if-eqz v8, :cond_3

    .line 150
    .line 151
    aget-object v8, v7, v10

    .line 152
    .line 153
    aget-object v7, v7, v0

    .line 154
    .line 155
    move-object v9, v4

    .line 156
    check-cast v9, Llb0;

    .line 157
    .line 158
    invoke-virtual {v9, v8, v7}, Llb0;->d(Ljava/lang/Class;Ljava/lang/Class;)V

    .line 159
    .line 160
    .line 161
    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 162
    .line 163
    iput-object v7, v9, Lph0;->j:Ljava/lang/Boolean;

    .line 164
    .line 165
    goto :goto_5

    .line 166
    :cond_3
    const-class v8, Ljava/util/Collection;

    .line 167
    .line 168
    iget-object v9, v4, Lph0;->d:Ljava/lang/Class;

    .line 169
    .line 170
    invoke-virtual {v8, v9}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 171
    .line 172
    .line 173
    move-result v8

    .line 174
    if-eqz v8, :cond_5

    .line 175
    .line 176
    aget-object v7, v7, v10

    .line 177
    .line 178
    move-object v8, v4

    .line 179
    check-cast v8, Llb0;

    .line 180
    .line 181
    iget-object v9, v8, Llb0;->k:Ljava/util/List;

    .line 182
    .line 183
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 184
    .line 185
    .line 186
    move-result-object v9

    .line 187
    :goto_4
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    .line 188
    .line 189
    .line 190
    move-result v10

    .line 191
    if-eqz v10, :cond_4

    .line 192
    .line 193
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 194
    .line 195
    .line 196
    move-result-object v10

    .line 197
    check-cast v10, Lsh0;

    .line 198
    .line 199
    iget-object v10, v10, Lsh0;->a:Lph0;

    .line 200
    .line 201
    invoke-virtual {v10, v7}, Lph0;->b(Ljava/lang/Class;)V

    .line 202
    .line 203
    .line 204
    goto :goto_4

    .line 205
    :cond_4
    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 206
    .line 207
    iput-object v7, v8, Lph0;->j:Ljava/lang/Boolean;

    .line 208
    .line 209
    :cond_5
    :goto_5
    if-eqz v5, :cond_6

    .line 210
    .line 211
    invoke-virtual {p0, v4}, Lmc;->c(Lph0;)Ljava/lang/Object;

    .line 212
    .line 213
    .line 214
    move-result-object v5

    .line 215
    goto :goto_6

    .line 216
    :cond_6
    invoke-virtual {p0, v4}, Lmc;->c(Lph0;)Ljava/lang/Object;

    .line 217
    .line 218
    .line 219
    move-result-object v5

    .line 220
    :goto_6
    invoke-virtual {v6}, Lxl0;->c()Ljava/lang/Class;

    .line 221
    .line 222
    .line 223
    move-result-object v7

    .line 224
    sget-object v8, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    .line 225
    .line 226
    if-eq v7, v8, :cond_7

    .line 227
    .line 228
    invoke-virtual {v6}, Lxl0;->c()Ljava/lang/Class;

    .line 229
    .line 230
    .line 231
    move-result-object v7

    .line 232
    const-class v8, Ljava/lang/Float;

    .line 233
    .line 234
    if-ne v7, v8, :cond_8

    .line 235
    .line 236
    :cond_7
    instance-of v7, v5, Ljava/lang/Double;

    .line 237
    .line 238
    if-eqz v7, :cond_8

    .line 239
    .line 240
    check-cast v5, Ljava/lang/Double;

    .line 241
    .line 242
    invoke-virtual {v5}, Ljava/lang/Double;->floatValue()F

    .line 243
    .line 244
    .line 245
    move-result v5

    .line 246
    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 247
    .line 248
    .line 249
    move-result-object v5

    .line 250
    :cond_8
    invoke-virtual {v6}, Lxl0;->c()Ljava/lang/Class;

    .line 251
    .line 252
    .line 253
    move-result-object v7

    .line 254
    const-class v8, Ljava/lang/String;

    .line 255
    .line 256
    if-ne v7, v8, :cond_9

    .line 257
    .line 258
    sget-object v7, Lww0;->h:Lww0;

    .line 259
    .line 260
    iget-object v8, v4, Lph0;->a:Lww0;

    .line 261
    .line 262
    invoke-virtual {v7, v8}, Lww0;->equals(Ljava/lang/Object;)Z

    .line 263
    .line 264
    .line 265
    move-result v7

    .line 266
    if-eqz v7, :cond_9

    .line 267
    .line 268
    instance-of v7, v5, [B

    .line 269
    .line 270
    if-eqz v7, :cond_9

    .line 271
    .line 272
    new-instance v7, Ljava/lang/String;

    .line 273
    .line 274
    check-cast v5, [B

    .line 275
    .line 276
    invoke-direct {v7, v5}, Ljava/lang/String;-><init>([B)V

    .line 277
    .line 278
    .line 279
    move-object v5, v7

    .line 280
    :cond_9
    invoke-virtual {v6, p2, v5}, Lxl0;->e(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 281
    .line 282
    .line 283
    goto/16 :goto_0

    .line 284
    .line 285
    :cond_a
    new-instance p0, Lj61;

    .line 286
    .line 287
    new-instance v0, Ljava/lang/StringBuilder;

    .line 288
    .line 289
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 290
    .line 291
    .line 292
    const-string v2, "No writable property \'"

    .line 293
    .line 294
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 295
    .line 296
    .line 297
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 298
    .line 299
    .line 300
    const-string v2, "\' on class: "

    .line 301
    .line 302
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 303
    .line 304
    .line 305
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 306
    .line 307
    .line 308
    move-result-object v1

    .line 309
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 310
    .line 311
    .line 312
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 313
    .line 314
    .line 315
    move-result-object v0

    .line 316
    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 317
    .line 318
    .line 319
    throw p0
    :try_end_0
    .catch Lxq; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 320
    :goto_7
    new-instance v5, Ljj;

    .line 321
    .line 322
    new-instance p0, Ljava/lang/StringBuilder;

    .line 323
    .line 324
    const-string v0, "Cannot create property="

    .line 325
    .line 326
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 327
    .line 328
    .line 329
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 330
    .line 331
    .line 332
    const-string v0, " for JavaBean="

    .line 333
    .line 334
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 335
    .line 336
    .line 337
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 338
    .line 339
    .line 340
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 341
    .line 342
    .line 343
    move-result-object v6

    .line 344
    iget-object v7, p1, Lph0;->b:Lpb0;

    .line 345
    .line 346
    invoke-virtual {v10}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 347
    .line 348
    .line 349
    move-result-object v8

    .line 350
    iget-object v9, v4, Lph0;->b:Lpb0;

    .line 351
    .line 352
    invoke-direct/range {v5 .. v10}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 353
    .line 354
    .line 355
    throw v5

    .line 356
    :catch_1
    move-exception v0

    .line 357
    move-object p0, v0

    .line 358
    throw p0

    .line 359
    :cond_b
    return-void
.end method

.method public d(Lph0;)Ldj;
    .locals 4

    .line 1
    iget-object p0, p0, Lgj;->b:Lij;

    .line 2
    .line 3
    iget-object v0, p0, Lmc;->m:Ljava/util/HashMap;

    .line 4
    .line 5
    iget-object v1, p1, Lph0;->a:Lww0;

    .line 6
    .line 7
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    check-cast v1, Ljava/lang/Class;

    .line 12
    .line 13
    if-nez v1, :cond_1

    .line 14
    .line 15
    iget-object v1, p1, Lph0;->a:Lww0;

    .line 16
    .line 17
    iget-boolean v2, v1, Lww0;->b:Z

    .line 18
    .line 19
    iget-object v1, v1, Lww0;->a:Ljava/lang/String;

    .line 20
    .line 21
    if-nez v2, :cond_0

    .line 22
    .line 23
    const/16 v2, 0x12

    .line 24
    .line 25
    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    sget-object v2, Lw01;->a:Ljava/nio/charset/CharsetDecoder;

    .line 30
    .line 31
    :try_start_0
    const-string v2, "UTF-8"

    .line 32
    .line 33
    invoke-static {v1, v2}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v1
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_2

    .line 37
    :try_start_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    invoke-virtual {v2}, Ljava/lang/Thread;->getContextClassLoader()Ljava/lang/ClassLoader;

    .line 42
    .line 43
    .line 44
    move-result-object v2

    .line 45
    const/4 v3, 0x1

    .line 46
    invoke-static {v1, v3, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    .line 47
    .line 48
    .line 49
    move-result-object v1
    :try_end_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_0

    .line 50
    goto :goto_0

    .line 51
    :catch_0
    :try_start_2
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 52
    .line 53
    .line 54
    move-result-object v1
    :try_end_2
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_2} :catch_1

    .line 55
    :goto_0
    iget-object v2, p1, Lph0;->a:Lww0;

    .line 56
    .line 57
    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    goto :goto_1

    .line 61
    :catch_1
    new-instance p0, Lj61;

    .line 62
    .line 63
    const-string p1, "Class not found: "

    .line 64
    .line 65
    invoke-static {p1, v1}, Lqt0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object p1

    .line 69
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 70
    .line 71
    .line 72
    throw p0

    .line 73
    :catch_2
    move-exception p0

    .line 74
    new-instance p1, Lj61;

    .line 75
    .line 76
    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 77
    .line 78
    .line 79
    throw p1

    .line 80
    :cond_0
    new-instance p0, Lj61;

    .line 81
    .line 82
    const-string p1, "Invalid tag: "

    .line 83
    .line 84
    invoke-static {p1, v1}, Lqt0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object p1

    .line 88
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 89
    .line 90
    .line 91
    throw p0

    .line 92
    :cond_1
    :goto_1
    invoke-virtual {p1, v1}, Lph0;->b(Ljava/lang/Class;)V

    .line 93
    .line 94
    .line 95
    iget-object p0, p0, Lmc;->a:Ljava/util/EnumMap;

    .line 96
    .line 97
    invoke-virtual {p1}, Lph0;->a()Lrh0;

    .line 98
    .line 99
    .line 100
    move-result-object p1

    .line 101
    invoke-virtual {p0, p1}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    .line 103
    .line 104
    move-result-object p0

    .line 105
    check-cast p0, Ldj;

    .line 106
    .line 107
    return-object p0
.end method
