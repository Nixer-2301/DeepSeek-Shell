.class public final Lja;
.super Lla;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lja;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final c:Llq1;

.field public final j:Llq1;

.field public final k:Llq1;

.field public final l:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lzu1;

    .line 2
    .line 3
    const/16 v1, 0x1a

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lzu1;-><init>(I)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Lja;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 9
    .line 10
    return-void
.end method

.method public constructor <init>([B[B[B[Ljava/lang/String;)V
    .locals 2

    .line 1
    invoke-static {p1}, Lxa2;->f(Ljava/lang/Object;)V

    .line 2
    .line 3
    .line 4
    array-length v0, p1

    .line 5
    const/4 v1, 0x0

    .line 6
    invoke-static {p1, v1, v0}, Lmq1;->k([BII)Llq1;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    invoke-static {p2}, Lxa2;->f(Ljava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    array-length v0, p2

    .line 14
    invoke-static {p2, v1, v0}, Lmq1;->k([BII)Llq1;

    .line 15
    .line 16
    .line 17
    move-result-object p2

    .line 18
    invoke-static {p3}, Lxa2;->f(Ljava/lang/Object;)V

    .line 19
    .line 20
    .line 21
    array-length v0, p3

    .line 22
    invoke-static {p3, v1, v0}, Lmq1;->k([BII)Llq1;

    .line 23
    .line 24
    .line 25
    move-result-object p3

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    .line 28
    .line 29
    invoke-static {p1}, Lxa2;->f(Ljava/lang/Object;)V

    .line 30
    .line 31
    .line 32
    iput-object p1, p0, Lja;->c:Llq1;

    .line 33
    .line 34
    invoke-static {p2}, Lxa2;->f(Ljava/lang/Object;)V

    .line 35
    .line 36
    .line 37
    iput-object p2, p0, Lja;->j:Llq1;

    .line 38
    .line 39
    invoke-static {p3}, Lxa2;->f(Ljava/lang/Object;)V

    .line 40
    .line 41
    .line 42
    iput-object p3, p0, Lja;->k:Llq1;

    .line 43
    .line 44
    invoke-static {p4}, Lxa2;->f(Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    iput-object p4, p0, Lja;->l:[Ljava/lang/String;

    .line 48
    .line 49
    return-void
.end method


# virtual methods
.method public final a()Lorg/json/JSONObject;
    .locals 22

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    const-class v1, Lat1;

    .line 4
    .line 5
    const-class v2, Lzs1;

    .line 6
    .line 7
    const-class v3, Lxs1;

    .line 8
    .line 9
    :try_start_0
    new-instance v5, Lorg/json/JSONObject;

    .line 10
    .line 11
    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 12
    .line 13
    .line 14
    iget-object v6, v0, Lja;->j:Llq1;

    .line 15
    .line 16
    const/16 v7, 0xb

    .line 17
    .line 18
    if-eqz v6, :cond_0

    .line 19
    .line 20
    const-string v8, "clientDataJSON"

    .line 21
    .line 22
    invoke-virtual {v6}, Lmq1;->m()[B

    .line 23
    .line 24
    .line 25
    move-result-object v6

    .line 26
    invoke-static {v6, v7}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v6

    .line 30
    invoke-virtual {v5, v8, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 31
    .line 32
    .line 33
    goto :goto_0

    .line 34
    :catch_0
    move-exception v0

    .line 35
    const/16 v20, 0x0

    .line 36
    .line 37
    goto/16 :goto_d

    .line 38
    .line 39
    :cond_0
    :goto_0
    iget-object v6, v0, Lja;->k:Llq1;

    .line 40
    .line 41
    if-eqz v6, :cond_1

    .line 42
    .line 43
    :try_start_1
    const-string v8, "attestationObject"

    .line 44
    .line 45
    invoke-virtual {v6}, Lmq1;->m()[B

    .line 46
    .line 47
    .line 48
    move-result-object v9

    .line 49
    invoke-static {v9, v7}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v9

    .line 53
    invoke-virtual {v5, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 54
    .line 55
    .line 56
    :cond_1
    new-instance v8, Lorg/json/JSONArray;

    .line 57
    .line 58
    invoke-direct {v8}, Lorg/json/JSONArray;-><init>()V

    .line 59
    .line 60
    .line 61
    const/4 v9, 0x0

    .line 62
    move v10, v9

    .line 63
    :goto_1
    iget-object v11, v0, Lja;->l:[Ljava/lang/String;

    .line 64
    .line 65
    array-length v12, v11

    .line 66
    if-ge v10, v12, :cond_3

    .line 67
    .line 68
    aget-object v12, v11, v10

    .line 69
    .line 70
    const-string v13, "cable"

    .line 71
    .line 72
    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 73
    .line 74
    .line 75
    move-result v12

    .line 76
    if-eqz v12, :cond_2

    .line 77
    .line 78
    const-string v11, "hybrid"

    .line 79
    .line 80
    invoke-virtual {v8, v10, v11}, Lorg/json/JSONArray;->put(ILjava/lang/Object;)Lorg/json/JSONArray;

    .line 81
    .line 82
    .line 83
    goto :goto_2

    .line 84
    :cond_2
    aget-object v11, v11, v10

    .line 85
    .line 86
    invoke-virtual {v8, v10, v11}, Lorg/json/JSONArray;->put(ILjava/lang/Object;)Lorg/json/JSONArray;

    .line 87
    .line 88
    .line 89
    :goto_2
    add-int/lit8 v10, v10, 0x1

    .line 90
    .line 91
    goto :goto_1

    .line 92
    :cond_3
    const-string v0, "transports"

    .line 93
    .line 94
    invoke-virtual {v5, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 95
    .line 96
    .line 97
    invoke-virtual {v6}, Lmq1;->m()[B

    .line 98
    .line 99
    .line 100
    move-result-object v0
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    .line 101
    :try_start_2
    invoke-static {v0}, Ldt1;->d([B)Ldt1;

    .line 102
    .line 103
    .line 104
    move-result-object v0

    .line 105
    invoke-virtual {v0, v1}, Ldt1;->c(Ljava/lang/Class;)Ldt1;

    .line 106
    .line 107
    .line 108
    move-result-object v0

    .line 109
    check-cast v0, Lat1;
    :try_end_2
    .catch Lct1; {:try_start_2 .. :try_end_2} :catch_f
    .catch Lys1; {:try_start_2 .. :try_end_2} :catch_e
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    .line 110
    .line 111
    :try_start_3
    iget-object v0, v0, Lat1;->j:Las2;

    .line 112
    .line 113
    const-string v6, "authData"

    .line 114
    .line 115
    new-instance v8, Lbt1;

    .line 116
    .line 117
    invoke-direct {v8, v6}, Lbt1;-><init>(Ljava/lang/String;)V

    .line 118
    .line 119
    .line 120
    invoke-virtual {v0, v8}, Las2;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    .line 122
    .line 123
    move-result-object v0

    .line 124
    check-cast v0, Ldt1;

    .line 125
    .line 126
    if-eqz v0, :cond_10

    .line 127
    .line 128
    invoke-virtual {v0, v3}, Ldt1;->c(Ljava/lang/Class;)Ldt1;

    .line 129
    .line 130
    .line 131
    move-result-object v0

    .line 132
    check-cast v0, Lxs1;

    .line 133
    .line 134
    iget-object v0, v0, Lxs1;->c:Lmq1;
    :try_end_3
    .catch Lct1; {:try_start_3 .. :try_end_3} :catch_c
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_0

    .line 135
    .line 136
    :try_start_4
    invoke-virtual {v0}, Lmq1;->f()Ljava/nio/ByteBuffer;

    .line 137
    .line 138
    .line 139
    move-result-object v6
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_0

    .line 140
    :try_start_5
    invoke-virtual {v6}, Ljava/nio/Buffer;->position()I

    .line 141
    .line 142
    .line 143
    move-result v8

    .line 144
    const/16 v10, 0x20

    .line 145
    .line 146
    add-int/2addr v8, v10

    .line 147
    invoke-virtual {v6, v8}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 148
    .line 149
    .line 150
    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->get()B

    .line 151
    .line 152
    .line 153
    move-result v8

    .line 154
    and-int/lit8 v8, v8, 0x40

    .line 155
    .line 156
    if-eqz v8, :cond_f

    .line 157
    .line 158
    invoke-virtual {v6}, Ljava/nio/Buffer;->position()I

    .line 159
    .line 160
    .line 161
    move-result v8

    .line 162
    add-int/lit8 v8, v8, 0x4

    .line 163
    .line 164
    invoke-virtual {v6, v8}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 165
    .line 166
    .line 167
    invoke-virtual {v6}, Ljava/nio/Buffer;->position()I

    .line 168
    .line 169
    .line 170
    move-result v8

    .line 171
    add-int/lit8 v8, v8, 0x10

    .line 172
    .line 173
    invoke-virtual {v6, v8}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 174
    .line 175
    .line 176
    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->getShort()S

    .line 177
    .line 178
    .line 179
    move-result v8

    .line 180
    invoke-virtual {v6}, Ljava/nio/Buffer;->position()I

    .line 181
    .line 182
    .line 183
    move-result v11

    .line 184
    add-int/2addr v11, v8

    .line 185
    invoke-virtual {v6, v11}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
    :try_end_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_5} :catch_a
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_0

    .line 186
    .line 187
    .line 188
    :try_start_6
    invoke-virtual {v6}, Ljava/nio/Buffer;->position()I

    .line 189
    .line 190
    .line 191
    move-result v6

    .line 192
    invoke-virtual {v0}, Lmq1;->b()I

    .line 193
    .line 194
    .line 195
    move-result v8

    .line 196
    invoke-virtual {v0, v6, v8}, Lmq1;->c(II)Lkq1;

    .line 197
    .line 198
    .line 199
    move-result-object v6

    .line 200
    invoke-virtual {v6}, Lmq1;->j()Ljava/io/ByteArrayInputStream;

    .line 201
    .line 202
    .line 203
    move-result-object v6

    .line 204
    new-instance v8, Lft1;

    .line 205
    .line 206
    invoke-direct {v8, v6}, Lft1;-><init>(Ljava/io/InputStream;)V
    :try_end_6
    .catch Lct1; {:try_start_6 .. :try_end_6} :catch_9
    .catch Lys1; {:try_start_6 .. :try_end_6} :catch_8
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_6} :catch_0

    .line 207
    .line 208
    .line 209
    :try_start_7
    invoke-static {v8}, Lgg2;->a(Lft1;)Ldt1;

    .line 210
    .line 211
    .line 212
    move-result-object v6
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 213
    :try_start_8
    invoke-virtual {v8}, Lft1;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_1
    .catch Lct1; {:try_start_8 .. :try_end_8} :catch_9
    .catch Lorg/json/JSONException; {:try_start_8 .. :try_end_8} :catch_0

    .line 214
    .line 215
    .line 216
    :catch_1
    :try_start_9
    invoke-virtual {v6, v1}, Ldt1;->c(Ljava/lang/Class;)Ldt1;

    .line 217
    .line 218
    .line 219
    move-result-object v1

    .line 220
    check-cast v1, Lat1;
    :try_end_9
    .catch Lct1; {:try_start_9 .. :try_end_9} :catch_9
    .catch Lys1; {:try_start_9 .. :try_end_9} :catch_8
    .catch Lorg/json/JSONException; {:try_start_9 .. :try_end_9} :catch_0

    .line 221
    .line 222
    :try_start_a
    iget-object v1, v1, Lat1;->j:Las2;

    .line 223
    .line 224
    new-instance v6, Lzs1;

    .line 225
    .line 226
    const-wide/16 v11, 0x3

    .line 227
    .line 228
    invoke-direct {v6, v11, v12}, Lzs1;-><init>(J)V

    .line 229
    .line 230
    .line 231
    invoke-virtual {v1, v6}, Las2;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 232
    .line 233
    .line 234
    move-result-object v6

    .line 235
    check-cast v6, Ldt1;

    .line 236
    .line 237
    new-instance v8, Lzs1;

    .line 238
    .line 239
    const-wide/16 v11, 0x1

    .line 240
    .line 241
    invoke-direct {v8, v11, v12}, Lzs1;-><init>(J)V

    .line 242
    .line 243
    .line 244
    invoke-virtual {v1, v8}, Las2;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 245
    .line 246
    .line 247
    move-result-object v8

    .line 248
    check-cast v8, Ldt1;
    :try_end_a
    .catch Lorg/json/JSONException; {:try_start_a .. :try_end_a} :catch_0

    .line 249
    .line 250
    const-string v13, "COSE key missing required fields"

    .line 251
    .line 252
    if-eqz v6, :cond_e

    .line 253
    .line 254
    if-eqz v8, :cond_e

    .line 255
    .line 256
    :try_start_b
    invoke-virtual {v6, v2}, Ldt1;->c(Ljava/lang/Class;)Ldt1;

    .line 257
    .line 258
    .line 259
    move-result-object v6

    .line 260
    check-cast v6, Lzs1;

    .line 261
    .line 262
    iget-wide v14, v6, Lzs1;->c:J

    .line 263
    .line 264
    invoke-virtual {v8, v2}, Ldt1;->c(Ljava/lang/Class;)Ldt1;

    .line 265
    .line 266
    .line 267
    move-result-object v6

    .line 268
    check-cast v6, Lzs1;

    .line 269
    .line 270
    move-wide/from16 v16, v11

    .line 271
    .line 272
    iget-wide v11, v6, Lzs1;->c:J

    .line 273
    .line 274
    cmp-long v6, v11, v16

    .line 275
    .line 276
    const-wide/16 v18, 0x2

    .line 277
    .line 278
    if-eqz v6, :cond_5

    .line 279
    .line 280
    cmp-long v6, v11, v18

    .line 281
    .line 282
    if-nez v6, :cond_4

    .line 283
    .line 284
    move-wide/from16 v11, v18

    .line 285
    .line 286
    goto :goto_3

    .line 287
    :cond_4
    move-object/from16 v21, v5

    .line 288
    .line 289
    const/4 v1, 0x0

    .line 290
    const/16 v20, 0x0

    .line 291
    .line 292
    goto/16 :goto_4

    .line 293
    .line 294
    :cond_5
    :goto_3
    new-instance v6, Lzs1;
    :try_end_b
    .catch Lct1; {:try_start_b .. :try_end_b} :catch_4
    .catch Lorg/json/JSONException; {:try_start_b .. :try_end_b} :catch_0

    .line 295
    .line 296
    move-object/from16 v21, v5

    .line 297
    .line 298
    const/16 v20, 0x0

    .line 299
    .line 300
    const-wide/16 v4, -0x1

    .line 301
    .line 302
    :try_start_c
    invoke-direct {v6, v4, v5}, Lzs1;-><init>(J)V

    .line 303
    .line 304
    .line 305
    invoke-virtual {v1, v6}, Las2;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 306
    .line 307
    .line 308
    move-result-object v4

    .line 309
    check-cast v4, Ldt1;

    .line 310
    .line 311
    if-eqz v4, :cond_d

    .line 312
    .line 313
    invoke-virtual {v4, v2}, Ldt1;->c(Ljava/lang/Class;)Ldt1;

    .line 314
    .line 315
    .line 316
    move-result-object v2

    .line 317
    check-cast v2, Lzs1;

    .line 318
    .line 319
    iget-wide v4, v2, Lzs1;->c:J
    :try_end_c
    .catch Lct1; {:try_start_c .. :try_end_c} :catch_3
    .catch Lorg/json/JSONException; {:try_start_c .. :try_end_c} :catch_2

    .line 320
    .line 321
    cmp-long v2, v11, v18

    .line 322
    .line 323
    const-string v6, "COSE coordinates are the wrong size"

    .line 324
    .line 325
    const-wide/16 v7, -0x2

    .line 326
    .line 327
    if-nez v2, :cond_8

    .line 328
    .line 329
    cmp-long v2, v4, v16

    .line 330
    .line 331
    if-nez v2, :cond_8

    .line 332
    .line 333
    :try_start_d
    new-instance v2, Lzs1;

    .line 334
    .line 335
    invoke-direct {v2, v7, v8}, Lzs1;-><init>(J)V

    .line 336
    .line 337
    .line 338
    invoke-virtual {v1, v2}, Las2;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 339
    .line 340
    .line 341
    move-result-object v2

    .line 342
    check-cast v2, Ldt1;

    .line 343
    .line 344
    new-instance v4, Lzs1;

    .line 345
    .line 346
    const-wide/16 v7, -0x3

    .line 347
    .line 348
    invoke-direct {v4, v7, v8}, Lzs1;-><init>(J)V

    .line 349
    .line 350
    .line 351
    invoke-virtual {v1, v4}, Las2;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 352
    .line 353
    .line 354
    move-result-object v1

    .line 355
    check-cast v1, Ldt1;

    .line 356
    .line 357
    if-eqz v2, :cond_7

    .line 358
    .line 359
    if-eqz v1, :cond_7

    .line 360
    .line 361
    invoke-virtual {v2, v3}, Ldt1;->c(Ljava/lang/Class;)Ldt1;

    .line 362
    .line 363
    .line 364
    move-result-object v2

    .line 365
    check-cast v2, Lxs1;

    .line 366
    .line 367
    iget-object v2, v2, Lxs1;->c:Lmq1;

    .line 368
    .line 369
    invoke-virtual {v1, v3}, Ldt1;->c(Ljava/lang/Class;)Ldt1;

    .line 370
    .line 371
    .line 372
    move-result-object v1

    .line 373
    check-cast v1, Lxs1;

    .line 374
    .line 375
    iget-object v1, v1, Lxs1;->c:Lmq1;

    .line 376
    .line 377
    invoke-virtual {v2}, Lmq1;->b()I

    .line 378
    .line 379
    .line 380
    move-result v3

    .line 381
    if-ne v3, v10, :cond_6

    .line 382
    .line 383
    invoke-virtual {v1}, Lmq1;->b()I

    .line 384
    .line 385
    .line 386
    move-result v3

    .line 387
    if-ne v3, v10, :cond_6

    .line 388
    .line 389
    const-string v3, "MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAE"

    .line 390
    .line 391
    invoke-static {v3, v9}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 392
    .line 393
    .line 394
    move-result-object v3

    .line 395
    invoke-virtual {v2}, Lmq1;->m()[B

    .line 396
    .line 397
    .line 398
    move-result-object v2

    .line 399
    invoke-virtual {v1}, Lmq1;->m()[B

    .line 400
    .line 401
    .line 402
    move-result-object v1

    .line 403
    filled-new-array {v3, v2, v1}, [[B

    .line 404
    .line 405
    .line 406
    move-result-object v1

    .line 407
    invoke-static {v1}, Lhk2;->a([[B)[B

    .line 408
    .line 409
    .line 410
    move-result-object v1

    .line 411
    goto :goto_4

    .line 412
    :catch_2
    move-exception v0

    .line 413
    goto/16 :goto_d

    .line 414
    .line 415
    :catch_3
    move-exception v0

    .line 416
    goto/16 :goto_5

    .line 417
    .line 418
    :cond_6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 419
    .line 420
    invoke-direct {v0, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 421
    .line 422
    .line 423
    throw v0

    .line 424
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 425
    .line 426
    invoke-direct {v0, v13}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 427
    .line 428
    .line 429
    throw v0

    .line 430
    :cond_8
    cmp-long v2, v11, v16

    .line 431
    .line 432
    if-nez v2, :cond_b

    .line 433
    .line 434
    const-wide/16 v11, 0x6

    .line 435
    .line 436
    cmp-long v2, v4, v11

    .line 437
    .line 438
    if-nez v2, :cond_b

    .line 439
    .line 440
    new-instance v2, Lzs1;

    .line 441
    .line 442
    invoke-direct {v2, v7, v8}, Lzs1;-><init>(J)V

    .line 443
    .line 444
    .line 445
    invoke-virtual {v1, v2}, Las2;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 446
    .line 447
    .line 448
    move-result-object v1

    .line 449
    check-cast v1, Ldt1;

    .line 450
    .line 451
    if-eqz v1, :cond_a

    .line 452
    .line 453
    invoke-virtual {v1, v3}, Ldt1;->c(Ljava/lang/Class;)Ldt1;

    .line 454
    .line 455
    .line 456
    move-result-object v1

    .line 457
    check-cast v1, Lxs1;

    .line 458
    .line 459
    iget-object v1, v1, Lxs1;->c:Lmq1;

    .line 460
    .line 461
    invoke-virtual {v1}, Lmq1;->b()I

    .line 462
    .line 463
    .line 464
    move-result v2

    .line 465
    if-ne v2, v10, :cond_9

    .line 466
    .line 467
    const-string v2, "MCowBQYDK2VwAyEA"

    .line 468
    .line 469
    invoke-static {v2, v9}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 470
    .line 471
    .line 472
    move-result-object v2

    .line 473
    invoke-virtual {v1}, Lmq1;->m()[B

    .line 474
    .line 475
    .line 476
    move-result-object v1

    .line 477
    filled-new-array {v2, v1}, [[B

    .line 478
    .line 479
    .line 480
    move-result-object v1

    .line 481
    invoke-static {v1}, Lhk2;->a([[B)[B

    .line 482
    .line 483
    .line 484
    move-result-object v1

    .line 485
    goto :goto_4

    .line 486
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 487
    .line 488
    invoke-direct {v0, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 489
    .line 490
    .line 491
    throw v0

    .line 492
    :cond_a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 493
    .line 494
    invoke-direct {v0, v13}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 495
    .line 496
    .line 497
    throw v0
    :try_end_d
    .catch Lct1; {:try_start_d .. :try_end_d} :catch_3
    .catch Lorg/json/JSONException; {:try_start_d .. :try_end_d} :catch_2

    .line 498
    :cond_b
    move-object/from16 v1, v20

    .line 499
    .line 500
    :goto_4
    :try_start_e
    const-string v2, "authenticatorData"

    .line 501
    .line 502
    invoke-virtual {v0}, Lmq1;->m()[B

    .line 503
    .line 504
    .line 505
    move-result-object v0

    .line 506
    const/16 v3, 0xb

    .line 507
    .line 508
    invoke-static {v0, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    .line 509
    .line 510
    .line 511
    move-result-object v0

    .line 512
    move-object/from16 v4, v21

    .line 513
    .line 514
    invoke-virtual {v4, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 515
    .line 516
    .line 517
    const-string v0, "publicKeyAlgorithm"

    .line 518
    .line 519
    invoke-virtual {v4, v0, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 520
    .line 521
    .line 522
    if-eqz v1, :cond_c

    .line 523
    .line 524
    const-string v0, "publicKey"

    .line 525
    .line 526
    invoke-static {v1, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    .line 527
    .line 528
    .line 529
    move-result-object v1

    .line 530
    invoke-virtual {v4, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_e
    .catch Lorg/json/JSONException; {:try_start_e .. :try_end_e} :catch_2

    .line 531
    .line 532
    .line 533
    :cond_c
    return-object v4

    .line 534
    :cond_d
    :try_start_f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 535
    .line 536
    invoke-direct {v0, v13}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 537
    .line 538
    .line 539
    throw v0
    :try_end_f
    .catch Lct1; {:try_start_f .. :try_end_f} :catch_3
    .catch Lorg/json/JSONException; {:try_start_f .. :try_end_f} :catch_2

    .line 540
    :catch_4
    move-exception v0

    .line 541
    const/16 v20, 0x0

    .line 542
    .line 543
    :goto_5
    :try_start_10
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 544
    .line 545
    const-string v2, "COSE key ill-formed"

    .line 546
    .line 547
    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 548
    .line 549
    .line 550
    throw v1

    .line 551
    :cond_e
    const/16 v20, 0x0

    .line 552
    .line 553
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 554
    .line 555
    invoke-direct {v0, v13}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 556
    .line 557
    .line 558
    throw v0
    :try_end_10
    .catch Lorg/json/JSONException; {:try_start_10 .. :try_end_10} :catch_2

    .line 559
    :catchall_0
    move-exception v0

    .line 560
    const/16 v20, 0x0

    .line 561
    .line 562
    :try_start_11
    invoke-virtual {v8}, Lft1;->close()V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_11} :catch_6
    .catch Lct1; {:try_start_11 .. :try_end_11} :catch_5
    .catch Lorg/json/JSONException; {:try_start_11 .. :try_end_11} :catch_2

    .line 563
    .line 564
    .line 565
    goto :goto_6

    .line 566
    :catch_5
    move-exception v0

    .line 567
    goto :goto_8

    .line 568
    :catch_6
    :goto_6
    :try_start_12
    throw v0
    :try_end_12
    .catch Lct1; {:try_start_12 .. :try_end_12} :catch_5
    .catch Lys1; {:try_start_12 .. :try_end_12} :catch_7
    .catch Lorg/json/JSONException; {:try_start_12 .. :try_end_12} :catch_2

    .line 569
    :catch_7
    move-exception v0

    .line 570
    goto :goto_8

    .line 571
    :catch_8
    move-exception v0

    .line 572
    :goto_7
    const/16 v20, 0x0

    .line 573
    .line 574
    goto :goto_8

    .line 575
    :catch_9
    move-exception v0

    .line 576
    goto :goto_7

    .line 577
    :goto_8
    :try_start_13
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 578
    .line 579
    const-string v2, "failed to parse COSE key"

    .line 580
    .line 581
    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 582
    .line 583
    .line 584
    throw v1
    :try_end_13
    .catch Lorg/json/JSONException; {:try_start_13 .. :try_end_13} :catch_2

    .line 585
    :catch_a
    move-exception v0

    .line 586
    const/16 v20, 0x0

    .line 587
    .line 588
    goto :goto_9

    .line 589
    :cond_f
    const/16 v20, 0x0

    .line 590
    .line 591
    :try_start_14
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 592
    .line 593
    const-string v1, "authData does not include credential data"

    .line 594
    .line 595
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 596
    .line 597
    .line 598
    throw v0
    :try_end_14
    .catch Ljava/lang/IllegalArgumentException; {:try_start_14 .. :try_end_14} :catch_b
    .catch Lorg/json/JSONException; {:try_start_14 .. :try_end_14} :catch_2

    .line 599
    :catch_b
    move-exception v0

    .line 600
    :goto_9
    :try_start_15
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 601
    .line 602
    const-string v2, "ill-formed authenticator data"

    .line 603
    .line 604
    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 605
    .line 606
    .line 607
    throw v1
    :try_end_15
    .catch Lorg/json/JSONException; {:try_start_15 .. :try_end_15} :catch_2

    .line 608
    :catch_c
    move-exception v0

    .line 609
    const/16 v20, 0x0

    .line 610
    .line 611
    goto :goto_a

    .line 612
    :cond_10
    const/16 v20, 0x0

    .line 613
    .line 614
    :try_start_16
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 615
    .line 616
    const-string v1, "attestation object missing authData"

    .line 617
    .line 618
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 619
    .line 620
    .line 621
    throw v0
    :try_end_16
    .catch Lct1; {:try_start_16 .. :try_end_16} :catch_d
    .catch Lorg/json/JSONException; {:try_start_16 .. :try_end_16} :catch_2

    .line 622
    :catch_d
    move-exception v0

    .line 623
    :goto_a
    :try_start_17
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 624
    .line 625
    const-string v2, "authData value has wrong type"

    .line 626
    .line 627
    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 628
    .line 629
    .line 630
    throw v1

    .line 631
    :catch_e
    move-exception v0

    .line 632
    :goto_b
    const/16 v20, 0x0

    .line 633
    .line 634
    goto :goto_c

    .line 635
    :catch_f
    move-exception v0

    .line 636
    goto :goto_b

    .line 637
    :goto_c
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 638
    .line 639
    const-string v2, "failed to parse attestation object"

    .line 640
    .line 641
    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 642
    .line 643
    .line 644
    throw v1
    :try_end_17
    .catch Lorg/json/JSONException; {:try_start_17 .. :try_end_17} :catch_2

    .line 645
    :goto_d
    const-string v1, "Error encoding AuthenticatorAttestationResponse to JSON object"

    .line 646
    .line 647
    invoke-static {v1, v0}, Ls31;->g(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 648
    .line 649
    .line 650
    return-object v20
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 2

    .line 1
    instance-of v0, p1, Lja;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    check-cast p1, Lja;

    .line 7
    .line 8
    iget-object v0, p0, Lja;->c:Llq1;

    .line 9
    .line 10
    iget-object v1, p1, Lja;->c:Llq1;

    .line 11
    .line 12
    invoke-static {v0, v1}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    if-eqz v0, :cond_1

    .line 17
    .line 18
    iget-object v0, p0, Lja;->j:Llq1;

    .line 19
    .line 20
    iget-object v1, p1, Lja;->j:Llq1;

    .line 21
    .line 22
    invoke-static {v0, v1}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-eqz v0, :cond_1

    .line 27
    .line 28
    iget-object p0, p0, Lja;->k:Llq1;

    .line 29
    .line 30
    iget-object p1, p1, Lja;->k:Llq1;

    .line 31
    .line 32
    invoke-static {p0, p1}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result p0

    .line 36
    if-eqz p0, :cond_1

    .line 37
    .line 38
    const/4 p0, 0x1

    .line 39
    return p0

    .line 40
    :cond_1
    :goto_0
    const/4 p0, 0x0

    .line 41
    return p0
.end method

.method public final hashCode()I
    .locals 2

    .line 1
    iget-object v0, p0, Lja;->c:Llq1;

    .line 2
    .line 3
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    iget-object v1, p0, Lja;->j:Llq1;

    .line 16
    .line 17
    filled-new-array {v1}, [Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    invoke-static {v1}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    .line 22
    .line 23
    .line 24
    move-result v1

    .line 25
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    iget-object p0, p0, Lja;->k:Llq1;

    .line 30
    .line 31
    filled-new-array {p0}, [Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    invoke-static {p0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    .line 36
    .line 37
    .line 38
    move-result p0

    .line 39
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    invoke-static {p0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    .line 48
    .line 49
    .line 50
    move-result p0

    .line 51
    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 4

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    new-instance v1, Liw1;

    .line 6
    .line 7
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-direct {v1, v0}, Liw1;-><init>(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    sget-object v0, Lh03;->e:Lf03;

    .line 15
    .line 16
    iget-object v2, p0, Lja;->c:Llq1;

    .line 17
    .line 18
    invoke-virtual {v2}, Lmq1;->m()[B

    .line 19
    .line 20
    .line 21
    move-result-object v2

    .line 22
    array-length v3, v2

    .line 23
    invoke-virtual {v0, v3, v2}, Lh03;->c(I[B)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    const-string v3, "keyHandle"

    .line 28
    .line 29
    invoke-virtual {v1, v2, v3}, Liw1;->c(Ljava/lang/Object;Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    iget-object v2, p0, Lja;->j:Llq1;

    .line 33
    .line 34
    invoke-virtual {v2}, Lmq1;->m()[B

    .line 35
    .line 36
    .line 37
    move-result-object v2

    .line 38
    array-length v3, v2

    .line 39
    invoke-virtual {v0, v3, v2}, Lh03;->c(I[B)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v2

    .line 43
    const-string v3, "clientDataJSON"

    .line 44
    .line 45
    invoke-virtual {v1, v2, v3}, Liw1;->c(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    iget-object v2, p0, Lja;->k:Llq1;

    .line 49
    .line 50
    invoke-virtual {v2}, Lmq1;->m()[B

    .line 51
    .line 52
    .line 53
    move-result-object v2

    .line 54
    array-length v3, v2

    .line 55
    invoke-virtual {v0, v3, v2}, Lh03;->c(I[B)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v0

    .line 59
    const-string v2, "attestationObject"

    .line 60
    .line 61
    invoke-virtual {v1, v0, v2}, Liw1;->c(Ljava/lang/Object;Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    const-string v0, "transports"

    .line 65
    .line 66
    iget-object p0, p0, Lja;->l:[Ljava/lang/String;

    .line 67
    .line 68
    invoke-static {p0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object p0

    .line 72
    invoke-virtual {v1, p0, v0}, Liw1;->c(Ljava/lang/Object;Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    invoke-virtual {v1}, Liw1;->toString()Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object p0

    .line 79
    return-object p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 1
    const/16 p2, 0x4f45

    .line 2
    .line 3
    invoke-static {p1, p2}, Lnb2;->k(Landroid/os/Parcel;I)I

    .line 4
    .line 5
    .line 6
    move-result p2

    .line 7
    iget-object v0, p0, Lja;->c:Llq1;

    .line 8
    .line 9
    invoke-virtual {v0}, Lmq1;->m()[B

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    const/4 v1, 0x2

    .line 14
    invoke-static {p1, v1, v0}, Lnb2;->b(Landroid/os/Parcel;I[B)V

    .line 15
    .line 16
    .line 17
    iget-object v0, p0, Lja;->j:Llq1;

    .line 18
    .line 19
    invoke-virtual {v0}, Lmq1;->m()[B

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    const/4 v1, 0x3

    .line 24
    invoke-static {p1, v1, v0}, Lnb2;->b(Landroid/os/Parcel;I[B)V

    .line 25
    .line 26
    .line 27
    iget-object v0, p0, Lja;->k:Llq1;

    .line 28
    .line 29
    invoke-virtual {v0}, Lmq1;->m()[B

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    const/4 v1, 0x4

    .line 34
    invoke-static {p1, v1, v0}, Lnb2;->b(Landroid/os/Parcel;I[B)V

    .line 35
    .line 36
    .line 37
    iget-object p0, p0, Lja;->l:[Ljava/lang/String;

    .line 38
    .line 39
    if-nez p0, :cond_0

    .line 40
    .line 41
    goto :goto_0

    .line 42
    :cond_0
    const/4 v0, 0x5

    .line 43
    invoke-static {p1, v0}, Lnb2;->k(Landroid/os/Parcel;I)I

    .line 44
    .line 45
    .line 46
    move-result v0

    .line 47
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    invoke-static {p1, v0}, Lnb2;->l(Landroid/os/Parcel;I)V

    .line 51
    .line 52
    .line 53
    :goto_0
    invoke-static {p1, p2}, Lnb2;->l(Landroid/os/Parcel;I)V

    .line 54
    .line 55
    .line 56
    return-void
.end method
