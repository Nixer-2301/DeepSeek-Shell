.class public final Lu60;
.super Lun0;


# instance fields
.field public e:Lt60;


# virtual methods
.method public final c(Lk9;)Ly31;
    .locals 14

    .line 1
    iget-object v0, p0, Lu60;->e:Lt60;

    .line 2
    .line 3
    iget-object v0, v0, Lt60;->l:Ls;

    .line 4
    .line 5
    iget-object v0, v0, Ls;->c:[B

    .line 6
    .line 7
    iget-object v1, p1, Lk9;->j:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v1, Ljava/security/PrivateKey;

    .line 10
    .line 11
    iget-object v2, p1, Lk9;->m:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v2, Ljava/util/HashMap;

    .line 14
    .line 15
    iget-object v3, p1, Lk9;->k:Ljava/lang/Object;

    .line 16
    .line 17
    check-cast v3, Lat;

    .line 18
    .line 19
    iget-object v4, p0, Lun0;->b:Ls3;

    .line 20
    .line 21
    iget-object v5, v4, Ls3;->c:Lr;

    .line 22
    .line 23
    sget-object v6, Lke;->a:Ljava/util/HashSet;

    .line 24
    .line 25
    invoke-virtual {v6, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    move-result v6

    .line 29
    const/4 v7, 0x4

    .line 30
    iget-object v10, p0, Lun0;->c:Ls3;

    .line 31
    .line 32
    const-string p0, "exception unwrapping key: "

    .line 33
    .line 34
    if-eqz v6, :cond_5

    .line 35
    .line 36
    :try_start_0
    instance-of v2, v0, Ll00;

    .line 37
    .line 38
    if-eqz v2, :cond_0

    .line 39
    .line 40
    check-cast v0, Ll00;

    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_0
    if-eqz v0, :cond_1

    .line 44
    .line 45
    new-instance v2, Ll00;

    .line 46
    .line 47
    invoke-static {v0}, Ly;->v(Ljava/lang/Object;)Ly;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    invoke-direct {v2, v0}, Ll00;-><init>(Ly;)V

    .line 52
    .line 53
    .line 54
    move-object v0, v2

    .line 55
    goto :goto_0

    .line 56
    :cond_1
    const/4 v0, 0x0

    .line 57
    :goto_0
    iget-object v2, v0, Ll00;->j:Lm00;

    .line 58
    .line 59
    invoke-virtual {v3, v5}, Lat;->c(Lr;)Ljava/security/KeyFactory;

    .line 60
    .line 61
    .line 62
    move-result-object v4

    .line 63
    new-instance v6, Ljava/security/spec/X509EncodedKeySpec;

    .line 64
    .line 65
    iget-object v8, v2, Lm00;->j:Lev0;

    .line 66
    .line 67
    iget-object v9, v2, Lm00;->k:[B

    .line 68
    .line 69
    invoke-virtual {v8}, Lo;->g()[B

    .line 70
    .line 71
    .line 72
    move-result-object v8

    .line 73
    invoke-direct {v6, v8}, Ljava/security/spec/X509EncodedKeySpec;-><init>([B)V

    .line 74
    .line 75
    .line 76
    invoke-virtual {v4, v6}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    .line 77
    .line 78
    .line 79
    move-result-object v4

    .line 80
    invoke-virtual {v3, v5}, Lat;->b(Lr;)Ljavax/crypto/KeyAgreement;

    .line 81
    .line 82
    .line 83
    move-result-object v5

    .line 84
    new-instance v6, Ly01;

    .line 85
    .line 86
    invoke-static {v9}, Low1;->a([B)[B

    .line 87
    .line 88
    .line 89
    move-result-object v8

    .line 90
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 91
    .line 92
    .line 93
    invoke-static {v8}, Low1;->a([B)[B

    .line 94
    .line 95
    .line 96
    invoke-virtual {v5, v1, v6}, Ljavax/crypto/KeyAgreement;->init(Ljava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 97
    .line 98
    .line 99
    const/4 v1, 0x1

    .line 100
    invoke-virtual {v5, v4, v1}, Ljavax/crypto/KeyAgreement;->doPhase(Ljava/security/Key;Z)Ljava/security/Key;

    .line 101
    .line 102
    .line 103
    sget-object v1, Lek;->c:Lr;

    .line 104
    .line 105
    iget-object v4, v1, Lr;->c:Ljava/lang/String;

    .line 106
    .line 107
    invoke-virtual {v5, v4}, Ljavax/crypto/KeyAgreement;->generateSecret(Ljava/lang/String;)Ljavax/crypto/SecretKey;

    .line 108
    .line 109
    .line 110
    move-result-object v4

    .line 111
    invoke-virtual {v3, v1}, Lat;->a(Lr;)Ljavax/crypto/Cipher;

    .line 112
    .line 113
    .line 114
    move-result-object v1

    .line 115
    new-instance v3, Ldx;

    .line 116
    .line 117
    iget-object v2, v2, Lm00;->c:Lr;

    .line 118
    .line 119
    invoke-static {v9}, Low1;->a([B)[B

    .line 120
    .line 121
    .line 122
    move-result-object v5

    .line 123
    invoke-direct {v3, v2, v5}, Ldx;-><init>(Lr;[B)V

    .line 124
    .line 125
    .line 126
    invoke-virtual {v1, v7, v4, v3}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 127
    .line 128
    .line 129
    iget-object v0, v0, Ll00;->c:Lk00;

    .line 130
    .line 131
    iget-object v2, v0, Lk00;->c:[B

    .line 132
    .line 133
    invoke-static {v2}, Low1;->a([B)[B

    .line 134
    .line 135
    .line 136
    move-result-object v2

    .line 137
    iget-object v0, v0, Lk00;->k:[B

    .line 138
    .line 139
    invoke-static {v0}, Low1;->a([B)[B

    .line 140
    .line 141
    .line 142
    move-result-object v0

    .line 143
    if-nez v2, :cond_2

    .line 144
    .line 145
    invoke-static {v0}, Low1;->a([B)[B

    .line 146
    .line 147
    .line 148
    move-result-object v0

    .line 149
    goto :goto_1

    .line 150
    :cond_2
    if-nez v0, :cond_3

    .line 151
    .line 152
    invoke-static {v2}, Low1;->a([B)[B

    .line 153
    .line 154
    .line 155
    move-result-object v0

    .line 156
    goto :goto_1

    .line 157
    :cond_3
    array-length v3, v2

    .line 158
    array-length v4, v0

    .line 159
    add-int/2addr v3, v4

    .line 160
    new-array v3, v3, [B

    .line 161
    .line 162
    array-length v4, v2

    .line 163
    const/4 v5, 0x0

    .line 164
    invoke-static {v2, v5, v3, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 165
    .line 166
    .line 167
    array-length v2, v2

    .line 168
    array-length v4, v0

    .line 169
    invoke-static {v0, v5, v3, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 170
    .line 171
    .line 172
    move-object v0, v3

    .line 173
    :goto_1
    iget-object v2, v10, Ls3;->c:Lr;

    .line 174
    .line 175
    sget-object v3, Lat;->a:Ljava/util/HashMap;

    .line 176
    .line 177
    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 178
    .line 179
    .line 180
    move-result-object v3

    .line 181
    check-cast v3, Ljava/lang/String;

    .line 182
    .line 183
    if-nez v3, :cond_4

    .line 184
    .line 185
    iget-object v3, v2, Lr;->c:Ljava/lang/String;

    .line 186
    .line 187
    :cond_4
    const/4 v2, 0x3

    .line 188
    invoke-virtual {v1, v0, v3, v2}, Ljavax/crypto/Cipher;->unwrap([BLjava/lang/String;I)Ljava/security/Key;

    .line 189
    .line 190
    .line 191
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 192
    :goto_2
    move-object v11, p0

    .line 193
    goto/16 :goto_4

    .line 194
    .line 195
    :catch_0
    move-exception v0

    .line 196
    move-object p1, v0

    .line 197
    new-instance v0, Lge;

    .line 198
    .line 199
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 200
    .line 201
    .line 202
    move-result-object v1

    .line 203
    new-instance v2, Ljava/lang/StringBuilder;

    .line 204
    .line 205
    invoke-direct {v2, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 206
    .line 207
    .line 208
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 209
    .line 210
    .line 211
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 212
    .line 213
    .line 214
    move-result-object p0

    .line 215
    invoke-direct {v0, p0, p1}, Lge;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 216
    .line 217
    .line 218
    throw v0

    .line 219
    :cond_5
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 220
    .line 221
    .line 222
    new-instance v3, Lk9;

    .line 223
    .line 224
    invoke-direct {v3, v7}, Lk9;-><init>(I)V

    .line 225
    .line 226
    .line 227
    iput-object v4, v3, Lk9;->j:Ljava/lang/Object;

    .line 228
    .line 229
    new-instance v4, Lqi0;

    .line 230
    .line 231
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 232
    .line 233
    .line 234
    iput-object v4, v3, Lk9;->k:Ljava/lang/Object;

    .line 235
    .line 236
    new-instance v4, Ljava/util/HashMap;

    .line 237
    .line 238
    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 239
    .line 240
    .line 241
    iput-object v4, v3, Lk9;->l:Ljava/lang/Object;

    .line 242
    .line 243
    iput-object v1, v3, Lk9;->m:Ljava/lang/Object;

    .line 244
    .line 245
    invoke-virtual {v2}, Ljava/util/HashMap;->isEmpty()Z

    .line 246
    .line 247
    .line 248
    move-result v1

    .line 249
    if-nez v1, :cond_6

    .line 250
    .line 251
    invoke-virtual {v2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    .line 252
    .line 253
    .line 254
    move-result-object v1

    .line 255
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 256
    .line 257
    .line 258
    move-result-object v1

    .line 259
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 260
    .line 261
    .line 262
    move-result v4

    .line 263
    if-eqz v4, :cond_6

    .line 264
    .line 265
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 266
    .line 267
    .line 268
    move-result-object v4

    .line 269
    check-cast v4, Lr;

    .line 270
    .line 271
    invoke-virtual {v2, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 272
    .line 273
    .line 274
    move-result-object v5

    .line 275
    check-cast v5, Ljava/lang/String;

    .line 276
    .line 277
    iget-object v6, v3, Lk9;->l:Ljava/lang/Object;

    .line 278
    .line 279
    check-cast v6, Ljava/util/HashMap;

    .line 280
    .line 281
    invoke-virtual {v6, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 282
    .line 283
    .line 284
    goto :goto_3

    .line 285
    :cond_6
    :try_start_1
    iget-object v1, v10, Ls3;->c:Lr;

    .line 286
    .line 287
    invoke-virtual {v3, v10, v0}, Lk9;->d(Ls3;[B)Ly71;

    .line 288
    .line 289
    .line 290
    move-result-object v0

    .line 291
    iget-object v0, v0, Ly71;->j:Ljava/lang/Object;

    .line 292
    .line 293
    check-cast v0, Ljava/io/Serializable;

    .line 294
    .line 295
    instance-of v2, v0, Ljava/security/Key;

    .line 296
    .line 297
    if-eqz v2, :cond_7

    .line 298
    .line 299
    check-cast v0, Ljava/security/Key;

    .line 300
    .line 301
    move-object p0, v0

    .line 302
    goto :goto_2

    .line 303
    :cond_7
    instance-of v2, v0, [B

    .line 304
    .line 305
    if-eqz v2, :cond_9

    .line 306
    .line 307
    new-instance v2, Ljavax/crypto/spec/SecretKeySpec;

    .line 308
    .line 309
    check-cast v0, [B

    .line 310
    .line 311
    sget-object v3, Lat;->a:Ljava/util/HashMap;

    .line 312
    .line 313
    invoke-virtual {v3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 314
    .line 315
    .line 316
    move-result-object v3

    .line 317
    check-cast v3, Ljava/lang/String;

    .line 318
    .line 319
    if-nez v3, :cond_8

    .line 320
    .line 321
    iget-object v3, v1, Lr;->c:Ljava/lang/String;

    .line 322
    .line 323
    :cond_8
    invoke-direct {v2, v0, v3}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V
    :try_end_1
    .catch Lpi0; {:try_start_1 .. :try_end_1} :catch_7

    .line 324
    .line 325
    .line 326
    move-object p0, v2

    .line 327
    goto/16 :goto_2

    .line 328
    .line 329
    :goto_4
    iget-object p0, p1, Lk9;->l:Ljava/lang/Object;

    .line 330
    .line 331
    move-object v9, p0

    .line 332
    check-cast v9, Lat;

    .line 333
    .line 334
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 335
    .line 336
    .line 337
    new-instance v8, Lv6;

    .line 338
    .line 339
    const/16 v12, 0xa

    .line 340
    .line 341
    const/4 v13, 0x0

    .line 342
    invoke-direct/range {v8 .. v13}, Lv6;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 343
    .line 344
    .line 345
    :try_start_2
    invoke-virtual {v8}, Lv6;->l()Ljavax/crypto/Cipher;

    .line 346
    .line 347
    .line 348
    move-result-object p0
    :try_end_2
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_2 .. :try_end_2} :catch_6
    .catch Ljava/security/InvalidKeyException; {:try_start_2 .. :try_end_2} :catch_5
    .catch Ljava/security/NoSuchProviderException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljavax/crypto/NoSuchPaddingException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/security/spec/InvalidParameterSpecException; {:try_start_2 .. :try_end_2} :catch_1

    .line 349
    new-instance p1, Ly31;

    .line 350
    .line 351
    new-instance v0, Ly31;

    .line 352
    .line 353
    const/16 v1, 0xc

    .line 354
    .line 355
    invoke-direct {v0, p0, v1}, Ly31;-><init>(Ljava/lang/Object;I)V

    .line 356
    .line 357
    .line 358
    const/16 p0, 0xf

    .line 359
    .line 360
    invoke-direct {p1, v0, p0}, Ly31;-><init>(Ljava/lang/Object;I)V

    .line 361
    .line 362
    .line 363
    return-object p1

    .line 364
    :catch_1
    move-exception v0

    .line 365
    move-object p0, v0

    .line 366
    new-instance p1, Lge;

    .line 367
    .line 368
    const-string v0, "MAC algorithm parameter spec invalid."

    .line 369
    .line 370
    invoke-direct {p1, v0, p0}, Lge;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 371
    .line 372
    .line 373
    throw p1

    .line 374
    :catch_2
    move-exception v0

    .line 375
    move-object p0, v0

    .line 376
    new-instance p1, Lge;

    .line 377
    .line 378
    const-string v0, "algorithm parameters invalid."

    .line 379
    .line 380
    invoke-direct {p1, v0, p0}, Lge;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 381
    .line 382
    .line 383
    throw p1

    .line 384
    :catch_3
    move-exception v0

    .line 385
    move-object p0, v0

    .line 386
    new-instance p1, Lge;

    .line 387
    .line 388
    const-string v0, "required padding not supported."

    .line 389
    .line 390
    invoke-direct {p1, v0, p0}, Lge;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 391
    .line 392
    .line 393
    throw p1

    .line 394
    :catch_4
    move-exception v0

    .line 395
    move-object p0, v0

    .line 396
    new-instance p1, Lge;

    .line 397
    .line 398
    const-string v0, "can\'t find provider."

    .line 399
    .line 400
    invoke-direct {p1, v0, p0}, Lge;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 401
    .line 402
    .line 403
    throw p1

    .line 404
    :catch_5
    move-exception v0

    .line 405
    move-object p0, v0

    .line 406
    new-instance p1, Lge;

    .line 407
    .line 408
    const-string v0, "key invalid in message."

    .line 409
    .line 410
    invoke-direct {p1, v0, p0}, Lge;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 411
    .line 412
    .line 413
    throw p1

    .line 414
    :catch_6
    move-exception v0

    .line 415
    move-object p0, v0

    .line 416
    new-instance p1, Lge;

    .line 417
    .line 418
    const-string v0, "can\'t find algorithm."

    .line 419
    .line 420
    invoke-direct {p1, v0, p0}, Lge;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 421
    .line 422
    .line 423
    throw p1

    .line 424
    :cond_9
    :try_start_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 425
    .line 426
    const-string v0, "unknown generic key type"

    .line 427
    .line 428
    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 429
    .line 430
    .line 431
    throw p1
    :try_end_3
    .catch Lpi0; {:try_start_3 .. :try_end_3} :catch_7

    .line 432
    :catch_7
    move-exception v0

    .line 433
    move-object p1, v0

    .line 434
    new-instance v0, Lge;

    .line 435
    .line 436
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 437
    .line 438
    .line 439
    move-result-object v1

    .line 440
    new-instance v2, Ljava/lang/StringBuilder;

    .line 441
    .line 442
    invoke-direct {v2, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 443
    .line 444
    .line 445
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 446
    .line 447
    .line 448
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 449
    .line 450
    .line 451
    move-result-object p0

    .line 452
    invoke-direct {v0, p0, p1}, Lge;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 453
    .line 454
    .line 455
    throw v0
.end method
