.class public abstract Lgg2;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# direct methods
.method public static final a(Lft1;)Ldt1;
    .locals 10

    .line 1
    const-string v0, "Unidentifiable major type: "

    .line 2
    .line 3
    :try_start_0
    invoke-virtual {p0}, Lft1;->b()Let1;

    .line 4
    .line 5
    .line 6
    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    .line 7
    if-eqz v1, :cond_10

    .line 8
    .line 9
    :try_start_1
    iget-byte v2, v1, Let1;->b:B

    .line 10
    .line 11
    iget-byte v1, v1, Let1;->a:B
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    .line 12
    .line 13
    const/16 v3, -0x80

    .line 14
    .line 15
    const-wide/16 v4, 0x3e8

    .line 16
    .line 17
    const/4 v6, 0x0

    .line 18
    if-eq v1, v3, :cond_d

    .line 19
    .line 20
    const/16 v3, -0x60

    .line 21
    .line 22
    if-eq v1, v3, :cond_6

    .line 23
    .line 24
    const/16 v3, -0x40

    .line 25
    .line 26
    if-eq v1, v3, :cond_5

    .line 27
    .line 28
    const/16 v3, -0x20

    .line 29
    .line 30
    if-eq v1, v3, :cond_4

    .line 31
    .line 32
    if-eqz v1, :cond_2

    .line 33
    .line 34
    const/16 v3, 0x20

    .line 35
    .line 36
    if-eq v1, v3, :cond_2

    .line 37
    .line 38
    const/16 v3, 0x40

    .line 39
    .line 40
    if-eq v1, v3, :cond_1

    .line 41
    .line 42
    const/16 v3, 0x60

    .line 43
    .line 44
    if-ne v1, v3, :cond_0

    .line 45
    .line 46
    :try_start_2
    invoke-virtual {p0, v3}, Lft1;->r(B)V

    .line 47
    .line 48
    .line 49
    new-instance v0, Ljava/lang/String;

    .line 50
    .line 51
    invoke-virtual {p0}, Lft1;->n()[B

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 56
    .line 57
    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    .line 58
    .line 59
    .line 60
    :try_start_3
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 61
    .line 62
    .line 63
    move-result-object p0

    .line 64
    array-length p0, p0

    .line 65
    int-to-long v3, p0

    .line 66
    invoke-static {v2, v3, v4}, Lgg2;->b(BJ)V

    .line 67
    .line 68
    .line 69
    new-instance p0, Lbt1;

    .line 70
    .line 71
    invoke-direct {p0, v0}, Lbt1;-><init>(Ljava/lang/String;)V

    .line 72
    .line 73
    .line 74
    return-object p0

    .line 75
    :catch_0
    move-exception p0

    .line 76
    goto/16 :goto_5

    .line 77
    .line 78
    :cond_0
    new-instance p0, Lys1;

    .line 79
    .line 80
    shr-int/lit8 v1, v1, 0x5

    .line 81
    .line 82
    and-int/lit8 v1, v1, 0x7

    .line 83
    .line 84
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object v2

    .line 88
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 89
    .line 90
    .line 91
    move-result v2

    .line 92
    add-int/lit8 v2, v2, 0x1b

    .line 93
    .line 94
    new-instance v3, Ljava/lang/StringBuilder;

    .line 95
    .line 96
    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 97
    .line 98
    .line 99
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    .line 101
    .line 102
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 103
    .line 104
    .line 105
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object v0

    .line 109
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 110
    .line 111
    .line 112
    throw p0
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_1

    .line 113
    :cond_1
    :try_start_4
    invoke-virtual {p0, v3}, Lft1;->r(B)V

    .line 114
    .line 115
    .line 116
    invoke-virtual {p0}, Lft1;->n()[B

    .line 117
    .line 118
    .line 119
    move-result-object p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0

    .line 120
    :try_start_5
    array-length v0, p0

    .line 121
    int-to-long v3, v0

    .line 122
    invoke-static {v2, v3, v4}, Lgg2;->b(BJ)V

    .line 123
    .line 124
    .line 125
    new-instance v1, Lxs1;

    .line 126
    .line 127
    invoke-static {p0, v6, v0}, Lmq1;->k([BII)Llq1;

    .line 128
    .line 129
    .line 130
    move-result-object p0

    .line 131
    invoke-direct {v1, p0}, Lxs1;-><init>(Llq1;)V

    .line 132
    .line 133
    .line 134
    return-object v1

    .line 135
    :cond_2
    invoke-virtual {p0}, Lft1;->c()J

    .line 136
    .line 137
    .line 138
    move-result-wide v0

    .line 139
    const-wide/16 v3, 0x0

    .line 140
    .line 141
    cmp-long p0, v0, v3

    .line 142
    .line 143
    if-lez p0, :cond_3

    .line 144
    .line 145
    move-wide v3, v0

    .line 146
    goto :goto_0

    .line 147
    :cond_3
    not-long v3, v0

    .line 148
    :goto_0
    invoke-static {v2, v3, v4}, Lgg2;->b(BJ)V

    .line 149
    .line 150
    .line 151
    new-instance p0, Lzs1;

    .line 152
    .line 153
    invoke-direct {p0, v0, v1}, Lzs1;-><init>(J)V

    .line 154
    .line 155
    .line 156
    return-object p0

    .line 157
    :cond_4
    invoke-virtual {p0}, Lft1;->m()Z

    .line 158
    .line 159
    .line 160
    move-result p0

    .line 161
    new-instance v0, Lws1;

    .line 162
    .line 163
    invoke-direct {v0, p0}, Lws1;-><init>(Z)V

    .line 164
    .line 165
    .line 166
    return-object v0

    .line 167
    :cond_5
    new-instance p0, Lys1;

    .line 168
    .line 169
    const-string v0, "Tags are currently unsupported"

    .line 170
    .line 171
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 172
    .line 173
    .line 174
    throw p0

    .line 175
    :cond_6
    invoke-virtual {p0}, Lft1;->g()J

    .line 176
    .line 177
    .line 178
    move-result-wide v0

    .line 179
    cmp-long v3, v0, v4

    .line 180
    .line 181
    if-gtz v3, :cond_c

    .line 182
    .line 183
    invoke-static {v2, v0, v1}, Lgg2;->b(BJ)V

    .line 184
    .line 185
    .line 186
    long-to-int v2, v0

    .line 187
    new-array v3, v2, [Lqz0;

    .line 188
    .line 189
    const/4 v4, 0x0

    .line 190
    move v5, v6

    .line 191
    :goto_1
    int-to-long v7, v5

    .line 192
    cmp-long v7, v7, v0

    .line 193
    .line 194
    if-gez v7, :cond_9

    .line 195
    .line 196
    invoke-static {p0}, Lgg2;->a(Lft1;)Ldt1;

    .line 197
    .line 198
    .line 199
    move-result-object v7

    .line 200
    if-eqz v4, :cond_8

    .line 201
    .line 202
    invoke-interface {v7, v4}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    .line 203
    .line 204
    .line 205
    move-result v8

    .line 206
    if-lez v8, :cond_7

    .line 207
    .line 208
    goto :goto_2

    .line 209
    :cond_7
    new-instance p0, Lc20;

    .line 210
    .line 211
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 212
    .line 213
    .line 214
    move-result-object v0

    .line 215
    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 216
    .line 217
    .line 218
    move-result-object v1
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_1

    .line 219
    :try_start_6
    new-instance v2, Ljava/lang/StringBuilder;

    .line 220
    .line 221
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 222
    .line 223
    .line 224
    const-string v3, "Keys in CBOR Map not in strictly ascending natural order:\nPrevious key: "

    .line 225
    .line 226
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 227
    .line 228
    .line 229
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 230
    .line 231
    .line 232
    const-string v0, "\nCurrent key: "

    .line 233
    .line 234
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 235
    .line 236
    .line 237
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 238
    .line 239
    .line 240
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 241
    .line 242
    .line 243
    move-result-object v0
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_0

    .line 244
    :try_start_7
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 245
    .line 246
    .line 247
    throw p0

    .line 248
    :cond_8
    :goto_2
    new-instance v4, Lqz0;

    .line 249
    .line 250
    invoke-static {p0}, Lgg2;->a(Lft1;)Ldt1;

    .line 251
    .line 252
    .line 253
    move-result-object v8

    .line 254
    const/16 v9, 0xc

    .line 255
    .line 256
    invoke-direct {v4, v9, v7, v8}, Lqz0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 257
    .line 258
    .line 259
    aput-object v4, v3, v5

    .line 260
    .line 261
    add-int/lit8 v5, v5, 0x1

    .line 262
    .line 263
    move-object v4, v7

    .line 264
    goto :goto_1

    .line 265
    :cond_9
    new-instance p0, Ljava/util/TreeMap;

    .line 266
    .line 267
    invoke-direct {p0}, Ljava/util/TreeMap;-><init>()V

    .line 268
    .line 269
    .line 270
    :goto_3
    if-ge v6, v2, :cond_b

    .line 271
    .line 272
    aget-object v0, v3, v6
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_1

    .line 273
    .line 274
    :try_start_8
    iget-object v1, v0, Lqz0;->j:Ljava/lang/Object;

    .line 275
    .line 276
    check-cast v1, Ldt1;
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_8} :catch_0

    .line 277
    .line 278
    :try_start_9
    invoke-virtual {p0, v1}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    .line 279
    .line 280
    .line 281
    move-result v1
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_9} :catch_1

    .line 282
    if-nez v1, :cond_a

    .line 283
    .line 284
    :try_start_a
    iget-object v1, v0, Lqz0;->j:Ljava/lang/Object;

    .line 285
    .line 286
    check-cast v1, Ldt1;

    .line 287
    .line 288
    iget-object v0, v0, Lqz0;->k:Ljava/lang/Object;

    .line 289
    .line 290
    check-cast v0, Ldt1;
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_a} :catch_0

    .line 291
    .line 292
    :try_start_b
    invoke-virtual {p0, v1, v0}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 293
    .line 294
    .line 295
    add-int/lit8 v6, v6, 0x1

    .line 296
    .line 297
    goto :goto_3

    .line 298
    :cond_a
    new-instance p0, Lc20;

    .line 299
    .line 300
    const-string v0, "Attempted to add duplicate key to canonical CBOR Map."

    .line 301
    .line 302
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 303
    .line 304
    .line 305
    throw p0

    .line 306
    :cond_b
    new-instance v0, Lat1;

    .line 307
    .line 308
    invoke-static {p0}, Las2;->h(Ljava/util/TreeMap;)Las2;

    .line 309
    .line 310
    .line 311
    move-result-object p0

    .line 312
    invoke-direct {v0, p0}, Lat1;-><init>(Las2;)V

    .line 313
    .line 314
    .line 315
    return-object v0

    .line 316
    :cond_c
    new-instance p0, Lys1;

    .line 317
    .line 318
    const-string v0, "Parser being asked to read a large CBOR map"

    .line 319
    .line 320
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 321
    .line 322
    .line 323
    throw p0

    .line 324
    :cond_d
    invoke-virtual {p0}, Lft1;->d()J

    .line 325
    .line 326
    .line 327
    move-result-wide v0

    .line 328
    cmp-long v3, v0, v4

    .line 329
    .line 330
    if-gtz v3, :cond_f

    .line 331
    .line 332
    invoke-static {v2, v0, v1}, Lgg2;->b(BJ)V

    .line 333
    .line 334
    .line 335
    long-to-int v2, v0

    .line 336
    new-array v2, v2, [Ldt1;

    .line 337
    .line 338
    :goto_4
    int-to-long v3, v6

    .line 339
    cmp-long v3, v3, v0

    .line 340
    .line 341
    if-gez v3, :cond_e

    .line 342
    .line 343
    invoke-static {p0}, Lgg2;->a(Lft1;)Ldt1;

    .line 344
    .line 345
    .line 346
    move-result-object v3

    .line 347
    aput-object v3, v2, v6

    .line 348
    .line 349
    add-int/lit8 v6, v6, 0x1

    .line 350
    .line 351
    goto :goto_4

    .line 352
    :cond_e
    new-instance p0, Lvs1;

    .line 353
    .line 354
    invoke-static {v2}, Lfr2;->l([Ljava/lang/Object;)Lxs2;

    .line 355
    .line 356
    .line 357
    move-result-object v0

    .line 358
    invoke-direct {p0, v0}, Lvs1;-><init>(Lxs2;)V

    .line 359
    .line 360
    .line 361
    return-object p0

    .line 362
    :cond_f
    new-instance p0, Lys1;

    .line 363
    .line 364
    const-string v0, "Parser being asked to read a large CBOR array"

    .line 365
    .line 366
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 367
    .line 368
    .line 369
    throw p0
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_b} :catch_1

    .line 370
    :catch_1
    move-exception p0

    .line 371
    :goto_5
    new-instance v0, Lys1;

    .line 372
    .line 373
    invoke-direct {v0, p0}, Lys1;-><init>(Ljava/lang/Exception;)V

    .line 374
    .line 375
    .line 376
    throw v0

    .line 377
    :cond_10
    new-instance p0, Lys1;

    .line 378
    .line 379
    const-string v0, "Parser being asked to parse an empty input stream"

    .line 380
    .line 381
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 382
    .line 383
    .line 384
    throw p0

    .line 385
    :catch_2
    move-exception p0

    .line 386
    new-instance v0, Lys1;

    .line 387
    .line 388
    invoke-direct {v0, p0}, Lys1;-><init>(Ljava/lang/Exception;)V

    .line 389
    .line 390
    .line 391
    throw v0
.end method

.method public static final b(BJ)V
    .locals 2

    .line 1
    packed-switch p0, :pswitch_data_0

    .line 2
    .line 3
    .line 4
    goto :goto_0

    .line 5
    :pswitch_0
    const-wide v0, 0x100000000L

    .line 6
    .line 7
    .line 8
    .line 9
    .line 10
    cmp-long p0, p1, v0

    .line 11
    .line 12
    if-ltz p0, :cond_0

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_0
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 20
    .line 21
    .line 22
    move-result p0

    .line 23
    add-int/lit8 p0, p0, 0x5d

    .line 24
    .line 25
    const-string v0, " after add info could have been represented in 0-4 additional bytes, but used 8"

    .line 26
    .line 27
    invoke-static {p0, p1, p2, v0}, Ls31;->e(IJLjava/lang/Object;)V

    .line 28
    .line 29
    .line 30
    return-void

    .line 31
    :pswitch_1
    const-wide/32 v0, 0x10000

    .line 32
    .line 33
    .line 34
    cmp-long p0, p1, v0

    .line 35
    .line 36
    if-ltz p0, :cond_1

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_1
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 44
    .line 45
    .line 46
    move-result p0

    .line 47
    add-int/lit8 p0, p0, 0x5d

    .line 48
    .line 49
    const-string v0, " after add info could have been represented in 0-2 additional bytes, but used 4"

    .line 50
    .line 51
    invoke-static {p0, p1, p2, v0}, Ls31;->e(IJLjava/lang/Object;)V

    .line 52
    .line 53
    .line 54
    return-void

    .line 55
    :pswitch_2
    const-wide/16 v0, 0x100

    .line 56
    .line 57
    cmp-long p0, p1, v0

    .line 58
    .line 59
    if-ltz p0, :cond_2

    .line 60
    .line 61
    goto :goto_0

    .line 62
    :cond_2
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object p0

    .line 66
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 67
    .line 68
    .line 69
    move-result p0

    .line 70
    add-int/lit8 p0, p0, 0x5d

    .line 71
    .line 72
    const-string v0, " after add info could have been represented in 0-1 additional bytes, but used 2"

    .line 73
    .line 74
    invoke-static {p0, p1, p2, v0}, Ls31;->e(IJLjava/lang/Object;)V

    .line 75
    .line 76
    .line 77
    return-void

    .line 78
    :pswitch_3
    const-wide/16 v0, 0x18

    .line 79
    .line 80
    cmp-long p0, p1, v0

    .line 81
    .line 82
    if-ltz p0, :cond_3

    .line 83
    .line 84
    :goto_0
    return-void

    .line 85
    :cond_3
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object p0

    .line 89
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 90
    .line 91
    .line 92
    move-result p0

    .line 93
    add-int/lit8 p0, p0, 0x5b

    .line 94
    .line 95
    const-string v0, " after add info could have been represented in 0 additional bytes, but used 1"

    .line 96
    .line 97
    invoke-static {p0, p1, p2, v0}, Ls31;->e(IJLjava/lang/Object;)V

    .line 98
    .line 99
    .line 100
    return-void

    .line 101
    :pswitch_data_0
    .packed-switch 0x18
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
