.class public final Lo20;
.super Lnc;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final e:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

.field public final f:Ljava/lang/String;

.field public final g:Lm5;

.field public final h:Lm5;

.field public i:Z

.field public j:J

.field public k:Lam;

.field public l:Ljava/io/InputStream;

.field public m:I

.field public n:Ljava/util/Map;

.field public o:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;Ljava/lang/String;Lm5;)V
    .locals 2

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, Lnc;-><init>(Z)V

    .line 3
    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    iput-boolean v0, p0, Lo20;->i:Z

    .line 7
    .line 8
    const-wide/16 v0, -0x1

    .line 9
    .line 10
    iput-wide v0, p0, Lo20;->j:J

    .line 11
    .line 12
    const/4 v0, 0x0

    .line 13
    iput-object v0, p0, Lo20;->k:Lam;

    .line 14
    .line 15
    iput-object v0, p0, Lo20;->l:Ljava/io/InputStream;

    .line 16
    .line 17
    const/4 v1, -0x1

    .line 18
    iput v1, p0, Lo20;->m:I

    .line 19
    .line 20
    sget-object v1, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 21
    .line 22
    iput-object v1, p0, Lo20;->n:Ljava/util/Map;

    .line 23
    .line 24
    iput-object v0, p0, Lo20;->o:Ljava/lang/String;

    .line 25
    .line 26
    iput-object p1, p0, Lo20;->e:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 27
    .line 28
    iput-object p2, p0, Lo20;->f:Ljava/lang/String;

    .line 29
    .line 30
    iput-object p3, p0, Lo20;->g:Lm5;

    .line 31
    .line 32
    new-instance p1, Lm5;

    .line 33
    .line 34
    const/16 p2, 0x16

    .line 35
    .line 36
    invoke-direct {p1, p2}, Lm5;-><init>(I)V

    .line 37
    .line 38
    .line 39
    iput-object p1, p0, Lo20;->h:Lm5;

    .line 40
    .line 41
    return-void
.end method

.method public static h(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    check-cast p0, Ljava/util/List;

    .line 6
    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    if-nez p1, :cond_0

    .line 14
    .line 15
    const/4 p1, 0x0

    .line 16
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    check-cast p0, Ljava/lang/String;

    .line 21
    .line 22
    return-object p0

    .line 23
    :cond_0
    const/4 p0, 0x0

    .line 24
    return-object p0
.end method


# virtual methods
.method public final a()Ljava/util/Map;
    .locals 0

    .line 1
    iget-object p0, p0, Lo20;->n:Ljava/util/Map;

    .line 2
    .line 3
    return-object p0
.end method

.method public final b(Lam;)J
    .locals 28

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-boolean v2, v0, Lo20;->i:Z

    .line 6
    .line 7
    if-nez v2, :cond_1f

    .line 8
    .line 9
    iput-object v1, v0, Lo20;->k:Lam;

    .line 10
    .line 11
    const-wide/16 v5, -0x1

    .line 12
    .line 13
    iput-wide v5, v0, Lo20;->j:J

    .line 14
    .line 15
    const/4 v2, -0x1

    .line 16
    iput v2, v0, Lo20;->m:I

    .line 17
    .line 18
    sget-object v7, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 19
    .line 20
    iput-object v7, v0, Lo20;->n:Ljava/util/Map;

    .line 21
    .line 22
    const/4 v7, 0x0

    .line 23
    iput-object v7, v0, Lo20;->o:Ljava/lang/String;

    .line 24
    .line 25
    new-instance v8, Lorg/mozilla/geckoview/WebRequest$Builder;

    .line 26
    .line 27
    iget-object v9, v1, Lam;->a:Landroid/net/Uri;

    .line 28
    .line 29
    iget-wide v10, v1, Lam;->f:J

    .line 30
    .line 31
    iget-wide v12, v1, Lam;->e:J

    .line 32
    .line 33
    invoke-virtual {v9}, Landroid/net/Uri;->toString()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v9

    .line 37
    invoke-direct {v8, v9}, Lorg/mozilla/geckoview/WebRequest$Builder;-><init>(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    iget-object v9, v0, Lo20;->g:Lm5;

    .line 41
    .line 42
    if-eqz v9, :cond_0

    .line 43
    .line 44
    invoke-virtual {v9}, Lm5;->o()Ljava/util/Map;

    .line 45
    .line 46
    .line 47
    move-result-object v9

    .line 48
    invoke-interface {v9}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 49
    .line 50
    .line 51
    move-result-object v9

    .line 52
    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 53
    .line 54
    .line 55
    move-result-object v9

    .line 56
    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    .line 57
    .line 58
    .line 59
    move-result v14

    .line 60
    if-eqz v14, :cond_0

    .line 61
    .line 62
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    move-result-object v14

    .line 66
    check-cast v14, Ljava/util/Map$Entry;

    .line 67
    .line 68
    invoke-interface {v14}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object v15

    .line 72
    check-cast v15, Ljava/lang/String;

    .line 73
    .line 74
    invoke-interface {v14}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object v14

    .line 78
    check-cast v14, Ljava/lang/String;

    .line 79
    .line 80
    invoke-virtual {v8, v15, v14}, Lorg/mozilla/geckoview/WebRequest$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebRequest$Builder;

    .line 81
    .line 82
    .line 83
    goto :goto_0

    .line 84
    :cond_0
    iget-object v9, v0, Lo20;->h:Lm5;

    .line 85
    .line 86
    invoke-virtual {v9}, Lm5;->o()Ljava/util/Map;

    .line 87
    .line 88
    .line 89
    move-result-object v9

    .line 90
    invoke-interface {v9}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 91
    .line 92
    .line 93
    move-result-object v9

    .line 94
    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 95
    .line 96
    .line 97
    move-result-object v9

    .line 98
    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    .line 99
    .line 100
    .line 101
    move-result v14

    .line 102
    if-eqz v14, :cond_1

    .line 103
    .line 104
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object v14

    .line 108
    check-cast v14, Ljava/util/Map$Entry;

    .line 109
    .line 110
    invoke-interface {v14}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 111
    .line 112
    .line 113
    move-result-object v15

    .line 114
    check-cast v15, Ljava/lang/String;

    .line 115
    .line 116
    invoke-interface {v14}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 117
    .line 118
    .line 119
    move-result-object v14

    .line 120
    check-cast v14, Ljava/lang/String;

    .line 121
    .line 122
    invoke-virtual {v8, v15, v14}, Lorg/mozilla/geckoview/WebRequest$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebRequest$Builder;

    .line 123
    .line 124
    .line 125
    goto :goto_1

    .line 126
    :cond_1
    iget-object v9, v1, Lam;->d:Ljava/util/Map;

    .line 127
    .line 128
    invoke-interface {v9}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 129
    .line 130
    .line 131
    move-result-object v9

    .line 132
    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 133
    .line 134
    .line 135
    move-result-object v9

    .line 136
    :goto_2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    .line 137
    .line 138
    .line 139
    move-result v14

    .line 140
    if-eqz v14, :cond_2

    .line 141
    .line 142
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 143
    .line 144
    .line 145
    move-result-object v14

    .line 146
    check-cast v14, Ljava/util/Map$Entry;

    .line 147
    .line 148
    invoke-interface {v14}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 149
    .line 150
    .line 151
    move-result-object v15

    .line 152
    check-cast v15, Ljava/lang/String;

    .line 153
    .line 154
    invoke-interface {v14}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 155
    .line 156
    .line 157
    move-result-object v14

    .line 158
    check-cast v14, Ljava/lang/String;

    .line 159
    .line 160
    invoke-virtual {v8, v15, v14}, Lorg/mozilla/geckoview/WebRequest$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebRequest$Builder;

    .line 161
    .line 162
    .line 163
    goto :goto_2

    .line 164
    :cond_2
    invoke-static {v12, v13, v10, v11}, Lt20;->a(JJ)Ljava/lang/String;

    .line 165
    .line 166
    .line 167
    move-result-object v9

    .line 168
    if-eqz v9, :cond_3

    .line 169
    .line 170
    const-string v14, "Range"

    .line 171
    .line 172
    invoke-virtual {v8, v14, v9}, Lorg/mozilla/geckoview/WebRequest$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebRequest$Builder;

    .line 173
    .line 174
    .line 175
    :cond_3
    iget-object v9, v0, Lo20;->f:Ljava/lang/String;

    .line 176
    .line 177
    if-eqz v9, :cond_4

    .line 178
    .line 179
    const-string v14, "User-Agent"

    .line 180
    .line 181
    invoke-virtual {v8, v14, v9}, Lorg/mozilla/geckoview/WebRequest$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebRequest$Builder;

    .line 182
    .line 183
    .line 184
    :cond_4
    iget v9, v1, Lam;->g:I

    .line 185
    .line 186
    const/4 v14, 0x1

    .line 187
    and-int/2addr v9, v14

    .line 188
    const-string v15, "identity"

    .line 189
    .line 190
    if-ne v9, v14, :cond_5

    .line 191
    .line 192
    goto :goto_3

    .line 193
    :cond_5
    const-string v9, "Accept-Encoding"

    .line 194
    .line 195
    invoke-virtual {v8, v9, v15}, Lorg/mozilla/geckoview/WebRequest$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebRequest$Builder;

    .line 196
    .line 197
    .line 198
    :goto_3
    invoke-virtual {v0}, Lnc;->f()V

    .line 199
    .line 200
    .line 201
    :try_start_0
    iget-object v9, v0, Lo20;->e:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 202
    .line 203
    invoke-virtual {v8}, Lorg/mozilla/geckoview/WebRequest$Builder;->build()Lorg/mozilla/geckoview/WebRequest;

    .line 204
    .line 205
    .line 206
    move-result-object v8

    .line 207
    invoke-virtual {v9, v8}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->openChannel(Lorg/mozilla/geckoview/WebRequest;)Lorg/mozilla/geckoview/GeckoResult;

    .line 208
    .line 209
    .line 210
    move-result-object v8

    .line 211
    invoke-virtual {v8}, Lorg/mozilla/geckoview/GeckoResult;->poll()Ljava/lang/Object;

    .line 212
    .line 213
    .line 214
    move-result-object v8

    .line 215
    check-cast v8, Lorg/mozilla/geckoview/WebResponse;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 216
    .line 217
    if-eqz v8, :cond_19

    .line 218
    .line 219
    iget v9, v8, Lorg/mozilla/geckoview/WebResponse;->statusCode:I

    .line 220
    .line 221
    iput v9, v0, Lo20;->m:I

    .line 222
    .line 223
    new-instance v9, Ljava/util/TreeMap;

    .line 224
    .line 225
    move-wide/from16 v16, v5

    .line 226
    .line 227
    sget-object v5, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    .line 228
    .line 229
    invoke-direct {v9, v5}, Ljava/util/TreeMap;-><init>(Ljava/util/Comparator;)V

    .line 230
    .line 231
    .line 232
    iget-object v5, v8, Lorg/mozilla/geckoview/WebMessage;->headers:Ljava/util/Map;

    .line 233
    .line 234
    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 235
    .line 236
    .line 237
    move-result-object v5

    .line 238
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 239
    .line 240
    .line 241
    move-result-object v5

    .line 242
    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 243
    .line 244
    .line 245
    move-result v6

    .line 246
    if-eqz v6, :cond_6

    .line 247
    .line 248
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 249
    .line 250
    .line 251
    move-result-object v6

    .line 252
    check-cast v6, Ljava/util/Map$Entry;

    .line 253
    .line 254
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 255
    .line 256
    .line 257
    move-result-object v18

    .line 258
    move-object/from16 v7, v18

    .line 259
    .line 260
    check-cast v7, Ljava/lang/String;

    .line 261
    .line 262
    const-wide/16 v20, 0x0

    .line 263
    .line 264
    new-instance v3, Li8;

    .line 265
    .line 266
    const/4 v4, 0x4

    .line 267
    invoke-direct {v3, v4}, Li8;-><init>(I)V

    .line 268
    .line 269
    .line 270
    invoke-virtual {v9, v7, v3}, Ljava/util/TreeMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 271
    .line 272
    .line 273
    move-result-object v3

    .line 274
    check-cast v3, Ljava/util/List;

    .line 275
    .line 276
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 277
    .line 278
    .line 279
    move-result-object v4

    .line 280
    check-cast v4, Ljava/lang/String;

    .line 281
    .line 282
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 283
    .line 284
    .line 285
    const/4 v7, 0x0

    .line 286
    goto :goto_4

    .line 287
    :cond_6
    const-wide/16 v20, 0x0

    .line 288
    .line 289
    invoke-static {v9}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 290
    .line 291
    .line 292
    move-result-object v3

    .line 293
    iput-object v3, v0, Lo20;->n:Ljava/util/Map;

    .line 294
    .line 295
    iget-object v4, v8, Lorg/mozilla/geckoview/WebMessage;->uri:Ljava/lang/String;

    .line 296
    .line 297
    iput-object v4, v0, Lo20;->o:Ljava/lang/String;

    .line 298
    .line 299
    iget-object v4, v8, Lorg/mozilla/geckoview/WebResponse;->body:Ljava/io/InputStream;

    .line 300
    .line 301
    iput-object v4, v0, Lo20;->l:Ljava/io/InputStream;

    .line 302
    .line 303
    iget v4, v0, Lo20;->m:I

    .line 304
    .line 305
    const-string v7, "Content-Range"

    .line 306
    .line 307
    const/16 v8, 0xc8

    .line 308
    .line 309
    if-lt v4, v8, :cond_12

    .line 310
    .line 311
    const/16 v9, 0x12b

    .line 312
    .line 313
    if-le v4, v9, :cond_7

    .line 314
    .line 315
    goto/16 :goto_c

    .line 316
    .line 317
    :cond_7
    if-ne v4, v8, :cond_8

    .line 318
    .line 319
    cmp-long v4, v12, v20

    .line 320
    .line 321
    if-eqz v4, :cond_8

    .line 322
    .line 323
    goto :goto_5

    .line 324
    :cond_8
    move-wide/from16 v12, v20

    .line 325
    .line 326
    :goto_5
    const-string v4, "Content-Encoding"

    .line 327
    .line 328
    invoke-static {v4, v3}, Lo20;->h(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    .line 329
    .line 330
    .line 331
    move-result-object v3

    .line 332
    if-eqz v3, :cond_9

    .line 333
    .line 334
    invoke-virtual {v3, v15}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 335
    .line 336
    .line 337
    move-result v3

    .line 338
    if-nez v3, :cond_9

    .line 339
    .line 340
    iput-wide v10, v0, Lo20;->j:J

    .line 341
    .line 342
    :goto_6
    move-wide/from16 v26, v12

    .line 343
    .line 344
    goto/16 :goto_a

    .line 345
    .line 346
    :cond_9
    cmp-long v3, v10, v16

    .line 347
    .line 348
    if-eqz v3, :cond_a

    .line 349
    .line 350
    iput-wide v10, v0, Lo20;->j:J

    .line 351
    .line 352
    goto :goto_6

    .line 353
    :cond_a
    iget-object v3, v0, Lo20;->n:Ljava/util/Map;

    .line 354
    .line 355
    const-string v4, "Content-Length"

    .line 356
    .line 357
    invoke-static {v4, v3}, Lo20;->h(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    .line 358
    .line 359
    .line 360
    move-result-object v3

    .line 361
    iget-object v4, v0, Lo20;->n:Ljava/util/Map;

    .line 362
    .line 363
    invoke-static {v7, v4}, Lo20;->h(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    .line 364
    .line 365
    .line 366
    move-result-object v4

    .line 367
    const-string v7, "Inconsistent headers ["

    .line 368
    .line 369
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 370
    .line 371
    .line 372
    move-result v8

    .line 373
    const-string v9, "]"

    .line 374
    .line 375
    const-string v10, "HttpUtil"

    .line 376
    .line 377
    if-nez v8, :cond_b

    .line 378
    .line 379
    :try_start_1
    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 380
    .line 381
    .line 382
    move-result-wide v18
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    .line 383
    move-wide/from16 v5, v18

    .line 384
    .line 385
    goto :goto_7

    .line 386
    :catch_0
    new-instance v8, Ljava/lang/StringBuilder;

    .line 387
    .line 388
    const-string v11, "Unexpected Content-Length ["

    .line 389
    .line 390
    invoke-direct {v8, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 391
    .line 392
    .line 393
    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 394
    .line 395
    .line 396
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 397
    .line 398
    .line 399
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 400
    .line 401
    .line 402
    move-result-object v8

    .line 403
    invoke-static {v10, v8}, Lou1;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 404
    .line 405
    .line 406
    :cond_b
    move-wide/from16 v5, v16

    .line 407
    .line 408
    :goto_7
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 409
    .line 410
    .line 411
    move-result v15

    .line 412
    if-nez v15, :cond_d

    .line 413
    .line 414
    sget-object v15, Lt20;->a:Ljava/util/regex/Pattern;

    .line 415
    .line 416
    invoke-virtual {v15, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 417
    .line 418
    .line 419
    move-result-object v15

    .line 420
    invoke-virtual {v15}, Ljava/util/regex/Matcher;->matches()Z

    .line 421
    .line 422
    .line 423
    move-result v18

    .line 424
    if-eqz v18, :cond_d

    .line 425
    .line 426
    const/4 v8, 0x2

    .line 427
    :try_start_2
    invoke-virtual {v15, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 428
    .line 429
    .line 430
    move-result-object v8

    .line 431
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 432
    .line 433
    .line 434
    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 435
    .line 436
    .line 437
    move-result-wide v22

    .line 438
    invoke-virtual {v15, v14}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 439
    .line 440
    .line 441
    move-result-object v8

    .line 442
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 443
    .line 444
    .line 445
    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 446
    .line 447
    .line 448
    move-result-wide v24
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_1

    .line 449
    sub-long v22, v22, v24

    .line 450
    .line 451
    const-wide/16 v24, 0x1

    .line 452
    .line 453
    move-wide/from16 v26, v12

    .line 454
    .line 455
    add-long v11, v22, v24

    .line 456
    .line 457
    cmp-long v13, v5, v20

    .line 458
    .line 459
    if-gez v13, :cond_c

    .line 460
    .line 461
    move-wide v5, v11

    .line 462
    goto :goto_8

    .line 463
    :cond_c
    cmp-long v13, v5, v11

    .line 464
    .line 465
    if-eqz v13, :cond_e

    .line 466
    .line 467
    :try_start_3
    new-instance v13, Ljava/lang/StringBuilder;

    .line 468
    .line 469
    invoke-direct {v13, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 470
    .line 471
    .line 472
    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 473
    .line 474
    .line 475
    const-string v3, "] ["

    .line 476
    .line 477
    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 478
    .line 479
    .line 480
    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 481
    .line 482
    .line 483
    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 484
    .line 485
    .line 486
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 487
    .line 488
    .line 489
    move-result-object v3

    .line 490
    invoke-static {v10, v3}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 491
    .line 492
    .line 493
    invoke-static {v5, v6, v11, v12}, Ljava/lang/Math;->max(JJ)J

    .line 494
    .line 495
    .line 496
    move-result-wide v5
    :try_end_3
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_3} :catch_2

    .line 497
    goto :goto_8

    .line 498
    :catch_1
    move-wide/from16 v26, v12

    .line 499
    .line 500
    :catch_2
    new-instance v3, Ljava/lang/StringBuilder;

    .line 501
    .line 502
    const-string v7, "Unexpected Content-Range ["

    .line 503
    .line 504
    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 505
    .line 506
    .line 507
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 508
    .line 509
    .line 510
    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 511
    .line 512
    .line 513
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 514
    .line 515
    .line 516
    move-result-object v3

    .line 517
    invoke-static {v10, v3}, Lou1;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 518
    .line 519
    .line 520
    goto :goto_8

    .line 521
    :cond_d
    move-wide/from16 v26, v12

    .line 522
    .line 523
    :cond_e
    :goto_8
    cmp-long v3, v5, v16

    .line 524
    .line 525
    if-eqz v3, :cond_f

    .line 526
    .line 527
    sub-long v5, v5, v26

    .line 528
    .line 529
    goto :goto_9

    .line 530
    :cond_f
    move-wide/from16 v5, v16

    .line 531
    .line 532
    :goto_9
    iput-wide v5, v0, Lo20;->j:J

    .line 533
    .line 534
    :goto_a
    iput-boolean v14, v0, Lo20;->i:Z

    .line 535
    .line 536
    invoke-virtual/range {p0 .. p1}, Lnc;->g(Lam;)V

    .line 537
    .line 538
    .line 539
    cmp-long v1, v26, v20

    .line 540
    .line 541
    if-lez v1, :cond_11

    .line 542
    .line 543
    const/16 v11, 0x1000

    .line 544
    .line 545
    new-array v1, v11, [B

    .line 546
    .line 547
    move-wide/from16 v12, v26

    .line 548
    .line 549
    :goto_b
    cmp-long v3, v12, v20

    .line 550
    .line 551
    if-lez v3, :cond_11

    .line 552
    .line 553
    const-wide/16 v3, 0x1000

    .line 554
    .line 555
    invoke-static {v12, v13, v3, v4}, Ljava/lang/Math;->min(JJ)J

    .line 556
    .line 557
    .line 558
    move-result-wide v3

    .line 559
    long-to-int v3, v3

    .line 560
    const/4 v8, 0x0

    .line 561
    invoke-virtual {v0, v1, v8, v3}, Lo20;->i([BII)I

    .line 562
    .line 563
    .line 564
    move-result v3

    .line 565
    if-eq v3, v2, :cond_10

    .line 566
    .line 567
    invoke-virtual {v0, v3}, Lnc;->d(I)V

    .line 568
    .line 569
    .line 570
    int-to-long v3, v3

    .line 571
    sub-long/2addr v12, v3

    .line 572
    goto :goto_b

    .line 573
    :cond_10
    new-instance v0, Lq20;

    .line 574
    .line 575
    invoke-direct {v0}, Lq20;-><init>()V

    .line 576
    .line 577
    .line 578
    throw v0

    .line 579
    :cond_11
    iget-wide v0, v0, Lo20;->j:J

    .line 580
    .line 581
    return-wide v0

    .line 582
    :cond_12
    :goto_c
    const/16 v5, 0x1a0

    .line 583
    .line 584
    if-ne v4, v5, :cond_15

    .line 585
    .line 586
    invoke-static {v7, v3}, Lo20;->h(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    .line 587
    .line 588
    .line 589
    move-result-object v3

    .line 590
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 591
    .line 592
    .line 593
    move-result v4

    .line 594
    if-eqz v4, :cond_13

    .line 595
    .line 596
    goto :goto_d

    .line 597
    :cond_13
    sget-object v4, Lt20;->b:Ljava/util/regex/Pattern;

    .line 598
    .line 599
    invoke-virtual {v4, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 600
    .line 601
    .line 602
    move-result-object v3

    .line 603
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->matches()Z

    .line 604
    .line 605
    .line 606
    move-result v4

    .line 607
    if-eqz v4, :cond_14

    .line 608
    .line 609
    invoke-virtual {v3, v14}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 610
    .line 611
    .line 612
    move-result-object v3

    .line 613
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 614
    .line 615
    .line 616
    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 617
    .line 618
    .line 619
    move-result-wide v3

    .line 620
    move-wide/from16 v16, v3

    .line 621
    .line 622
    :cond_14
    :goto_d
    cmp-long v3, v12, v16

    .line 623
    .line 624
    if-nez v3, :cond_15

    .line 625
    .line 626
    move-wide/from16 v3, v20

    .line 627
    .line 628
    iput-wide v3, v0, Lo20;->j:J

    .line 629
    .line 630
    iput-boolean v14, v0, Lo20;->i:Z

    .line 631
    .line 632
    invoke-virtual/range {p0 .. p1}, Lnc;->g(Lam;)V

    .line 633
    .line 634
    .line 635
    return-wide v3

    .line 636
    :cond_15
    iget-object v1, v0, Lo20;->l:Ljava/io/InputStream;

    .line 637
    .line 638
    if-nez v1, :cond_16

    .line 639
    .line 640
    goto :goto_f

    .line 641
    :cond_16
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    .line 642
    .line 643
    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 644
    .line 645
    .line 646
    const/16 v11, 0x1000

    .line 647
    .line 648
    new-array v3, v11, [B

    .line 649
    .line 650
    :goto_e
    :try_start_4
    iget-object v4, v0, Lo20;->l:Ljava/io/InputStream;

    .line 651
    .line 652
    invoke-virtual {v4, v3}, Ljava/io/InputStream;->read([B)I

    .line 653
    .line 654
    .line 655
    move-result v4

    .line 656
    if-eq v4, v2, :cond_17

    .line 657
    .line 658
    const/4 v8, 0x0

    .line 659
    invoke-virtual {v1, v3, v8, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    .line 660
    .line 661
    .line 662
    goto :goto_e

    .line 663
    :catch_3
    :cond_17
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 664
    .line 665
    .line 666
    :goto_f
    new-instance v1, Ls20;

    .line 667
    .line 668
    iget v2, v0, Lo20;->m:I

    .line 669
    .line 670
    if-ne v2, v5, :cond_18

    .line 671
    .line 672
    new-instance v7, Lq20;

    .line 673
    .line 674
    invoke-direct {v7}, Lq20;-><init>()V

    .line 675
    .line 676
    .line 677
    goto :goto_10

    .line 678
    :cond_18
    const/4 v7, 0x0

    .line 679
    :goto_10
    iget-object v0, v0, Lo20;->n:Ljava/util/Map;

    .line 680
    .line 681
    invoke-direct {v1, v2, v7, v0}, Ls20;-><init>(ILyl;Ljava/util/Map;)V

    .line 682
    .line 683
    .line 684
    throw v1

    .line 685
    :cond_19
    new-instance v0, Lq20;

    .line 686
    .line 687
    const-string v1, "No response received"

    .line 688
    .line 689
    const/16 v2, 0x7d1

    .line 690
    .line 691
    invoke-direct {v0, v1, v2}, Lq20;-><init>(Ljava/lang/String;I)V

    .line 692
    .line 693
    .line 694
    throw v0

    .line 695
    :catchall_0
    move-exception v0

    .line 696
    instance-of v1, v0, Lorg/mozilla/geckoview/WebRequestError;

    .line 697
    .line 698
    if-eqz v1, :cond_1d

    .line 699
    .line 700
    move-object v1, v0

    .line 701
    check-cast v1, Lorg/mozilla/geckoview/WebRequestError;

    .line 702
    .line 703
    iget v1, v1, Lorg/mozilla/geckoview/WebRequestError;->code:I

    .line 704
    .line 705
    const/16 v2, 0x25

    .line 706
    .line 707
    if-eq v1, v2, :cond_1c

    .line 708
    .line 709
    const/16 v2, 0x36

    .line 710
    .line 711
    if-eq v1, v2, :cond_1c

    .line 712
    .line 713
    const/16 v2, 0x33

    .line 714
    .line 715
    if-eq v1, v2, :cond_1b

    .line 716
    .line 717
    const/16 v2, 0x93

    .line 718
    .line 719
    if-eq v1, v2, :cond_1a

    .line 720
    .line 721
    const/16 v2, 0x43

    .line 722
    .line 723
    if-eq v1, v2, :cond_1a

    .line 724
    .line 725
    const/16 v2, 0x23

    .line 726
    .line 727
    if-eq v1, v2, :cond_1a

    .line 728
    .line 729
    goto :goto_11

    .line 730
    :cond_1a
    new-instance v1, Ljava/net/ConnectException;

    .line 731
    .line 732
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 733
    .line 734
    .line 735
    move-result-object v0

    .line 736
    invoke-direct {v1, v0}, Ljava/net/ConnectException;-><init>(Ljava/lang/String;)V

    .line 737
    .line 738
    .line 739
    goto :goto_12

    .line 740
    :cond_1b
    new-instance v1, Ljava/net/SocketTimeoutException;

    .line 741
    .line 742
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 743
    .line 744
    .line 745
    move-result-object v0

    .line 746
    invoke-direct {v1, v0}, Ljava/net/SocketTimeoutException;-><init>(Ljava/lang/String;)V

    .line 747
    .line 748
    .line 749
    goto :goto_12

    .line 750
    :cond_1c
    new-instance v1, Ljava/net/UnknownHostException;

    .line 751
    .line 752
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 753
    .line 754
    .line 755
    move-result-object v0

    .line 756
    invoke-direct {v1, v0}, Ljava/net/UnknownHostException;-><init>(Ljava/lang/String;)V

    .line 757
    .line 758
    .line 759
    goto :goto_12

    .line 760
    :cond_1d
    :goto_11
    instance-of v1, v0, Ljava/io/IOException;

    .line 761
    .line 762
    if-eqz v1, :cond_1e

    .line 763
    .line 764
    move-object v1, v0

    .line 765
    check-cast v1, Ljava/io/IOException;

    .line 766
    .line 767
    goto :goto_12

    .line 768
    :cond_1e
    new-instance v1, Ljava/io/IOException;

    .line 769
    .line 770
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 771
    .line 772
    .line 773
    move-result-object v0

    .line 774
    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 775
    .line 776
    .line 777
    :goto_12
    invoke-static {v1, v14}, Lq20;->a(Ljava/io/IOException;I)Lq20;

    .line 778
    .line 779
    .line 780
    move-result-object v0

    .line 781
    throw v0

    .line 782
    :catch_4
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 783
    .line 784
    .line 785
    move-result-object v0

    .line 786
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 787
    .line 788
    .line 789
    new-instance v0, Ljava/io/InterruptedIOException;

    .line 790
    .line 791
    invoke-direct {v0}, Ljava/io/InterruptedIOException;-><init>()V

    .line 792
    .line 793
    .line 794
    invoke-static {v0, v14}, Lq20;->a(Ljava/io/IOException;I)Lq20;

    .line 795
    .line 796
    .line 797
    move-result-object v0

    .line 798
    throw v0

    .line 799
    :cond_1f
    const-string v0, "DataSource is already open"

    .line 800
    .line 801
    invoke-static {v0}, Loy;->i(Ljava/lang/String;)V

    .line 802
    .line 803
    .line 804
    const-wide/16 v20, 0x0

    .line 805
    .line 806
    return-wide v20
.end method

.method public final close()V
    .locals 4

    .line 1
    iget-object v0, p0, Lo20;->l:Ljava/io/InputStream;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    :try_start_0
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 7
    .line 8
    .line 9
    :catch_0
    iput-object v1, p0, Lo20;->l:Ljava/io/InputStream;

    .line 10
    .line 11
    :cond_0
    iput-object v1, p0, Lo20;->k:Lam;

    .line 12
    .line 13
    const-wide/16 v2, -0x1

    .line 14
    .line 15
    iput-wide v2, p0, Lo20;->j:J

    .line 16
    .line 17
    const/4 v0, -0x1

    .line 18
    iput v0, p0, Lo20;->m:I

    .line 19
    .line 20
    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 21
    .line 22
    iput-object v0, p0, Lo20;->n:Ljava/util/Map;

    .line 23
    .line 24
    iput-object v1, p0, Lo20;->o:Ljava/lang/String;

    .line 25
    .line 26
    iget-boolean v0, p0, Lo20;->i:Z

    .line 27
    .line 28
    if-eqz v0, :cond_1

    .line 29
    .line 30
    const/4 v0, 0x0

    .line 31
    iput-boolean v0, p0, Lo20;->i:Z

    .line 32
    .line 33
    invoke-virtual {p0}, Lnc;->e()V

    .line 34
    .line 35
    .line 36
    :cond_1
    return-void
.end method

.method public final getUri()Landroid/net/Uri;
    .locals 1

    .line 1
    iget-object v0, p0, Lo20;->o:Ljava/lang/String;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0

    .line 10
    :cond_0
    iget-object p0, p0, Lo20;->k:Lam;

    .line 11
    .line 12
    if-eqz p0, :cond_1

    .line 13
    .line 14
    iget-object p0, p0, Lam;->a:Landroid/net/Uri;

    .line 15
    .line 16
    return-object p0

    .line 17
    :cond_1
    const/4 p0, 0x0

    .line 18
    return-object p0
.end method

.method public final i([BII)I
    .locals 3

    .line 1
    iget-object v0, p0, Lo20;->l:Ljava/io/InputStream;

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    const/4 v2, -0x1

    .line 5
    if-nez v0, :cond_1

    .line 6
    .line 7
    iget-wide p0, p0, Lo20;->j:J

    .line 8
    .line 9
    const-wide/16 p2, -0x1

    .line 10
    .line 11
    cmp-long p2, p0, p2

    .line 12
    .line 13
    if-eqz p2, :cond_2

    .line 14
    .line 15
    const-wide/16 p2, 0x0

    .line 16
    .line 17
    cmp-long p0, p0, p2

    .line 18
    .line 19
    if-gtz p0, :cond_0

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_0
    new-instance p0, Ljava/io/IOException;

    .line 23
    .line 24
    const-string p1, "Response body unavailable"

    .line 25
    .line 26
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    invoke-static {p0, v1}, Lq20;->a(Ljava/io/IOException;I)Lq20;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    throw p0

    .line 34
    :cond_1
    :try_start_0
    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    .line 35
    .line 36
    .line 37
    move-result p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 38
    if-ne p0, v2, :cond_3

    .line 39
    .line 40
    :cond_2
    :goto_0
    return v2

    .line 41
    :cond_3
    return p0

    .line 42
    :catch_0
    move-exception p0

    .line 43
    invoke-static {p0, v1}, Lq20;->a(Ljava/io/IOException;I)Lq20;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    throw p0
.end method

.method public final read([BII)I
    .locals 8

    .line 1
    iget-boolean v0, p0, Lo20;->i:Z

    .line 2
    .line 3
    if-eqz v0, :cond_5

    .line 4
    .line 5
    if-nez p3, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x0

    .line 8
    return p0

    .line 9
    :cond_0
    iget-wide v0, p0, Lo20;->j:J

    .line 10
    .line 11
    const-wide/16 v2, -0x1

    .line 12
    .line 13
    cmp-long v4, v0, v2

    .line 14
    .line 15
    const/4 v5, -0x1

    .line 16
    if-eqz v4, :cond_1

    .line 17
    .line 18
    const-wide/16 v6, 0x0

    .line 19
    .line 20
    cmp-long v6, v0, v6

    .line 21
    .line 22
    if-gtz v6, :cond_1

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_1
    if-eqz v4, :cond_2

    .line 26
    .line 27
    int-to-long v6, p3

    .line 28
    invoke-static {v6, v7, v0, v1}, Ljava/lang/Math;->min(JJ)J

    .line 29
    .line 30
    .line 31
    move-result-wide v0

    .line 32
    long-to-int p3, v0

    .line 33
    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lo20;->i([BII)I

    .line 34
    .line 35
    .line 36
    move-result p1

    .line 37
    if-ne p1, v5, :cond_3

    .line 38
    .line 39
    :goto_0
    return v5

    .line 40
    :cond_3
    iget-wide p2, p0, Lo20;->j:J

    .line 41
    .line 42
    cmp-long v0, p2, v2

    .line 43
    .line 44
    if-eqz v0, :cond_4

    .line 45
    .line 46
    int-to-long v0, p1

    .line 47
    sub-long/2addr p2, v0

    .line 48
    iput-wide p2, p0, Lo20;->j:J

    .line 49
    .line 50
    :cond_4
    invoke-virtual {p0, p1}, Lnc;->d(I)V

    .line 51
    .line 52
    .line 53
    return p1

    .line 54
    :cond_5
    const-string p0, "read() called before open()"

    .line 55
    .line 56
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    const/4 p0, 0x0

    .line 60
    return p0
.end method
