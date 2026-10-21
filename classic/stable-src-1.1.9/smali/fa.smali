.class public final Lfa;
.super Lc1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lfa;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final c:Lkv;

.field public final j:Lav2;

.field public final k:Lz01;

.field public final l:Lh23;

.field public final m:Lvq1;

.field public final n:Lzr1;

.field public final o:Lxx2;

.field public final p:Lot1;

.field public final q:Lj00;

.field public final r:Leu1;

.field public final s:Lfv1;

.field public final t:Lxt1;

.field public final u:Lwj0;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lzu1;

    .line 2
    .line 3
    const/16 v1, 0x12

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lzu1;-><init>(I)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Lfa;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 9
    .line 10
    return-void
.end method

.method public constructor <init>(Lkv;Lav2;Lz01;Lh23;Lvq1;Lzr1;Lxx2;Lot1;Lj00;Leu1;Lfv1;Lxt1;Lwj0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lfa;->c:Lkv;

    .line 5
    .line 6
    iput-object p3, p0, Lfa;->k:Lz01;

    .line 7
    .line 8
    iput-object p2, p0, Lfa;->j:Lav2;

    .line 9
    .line 10
    iput-object p4, p0, Lfa;->l:Lh23;

    .line 11
    .line 12
    iput-object p5, p0, Lfa;->m:Lvq1;

    .line 13
    .line 14
    iput-object p6, p0, Lfa;->n:Lzr1;

    .line 15
    .line 16
    iput-object p7, p0, Lfa;->o:Lxx2;

    .line 17
    .line 18
    iput-object p8, p0, Lfa;->p:Lot1;

    .line 19
    .line 20
    iput-object p9, p0, Lfa;->q:Lj00;

    .line 21
    .line 22
    iput-object p10, p0, Lfa;->r:Leu1;

    .line 23
    .line 24
    iput-object p11, p0, Lfa;->s:Lfv1;

    .line 25
    .line 26
    iput-object p12, p0, Lfa;->t:Lxt1;

    .line 27
    .line 28
    iput-object p13, p0, Lfa;->u:Lwj0;

    .line 29
    .line 30
    return-void
.end method

.method public static a(Lorg/json/JSONObject;)Lfa;
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    const-string v1, "fidoAppIdExtension"

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 6
    .line 7
    .line 8
    move-result v2

    .line 9
    const-string v3, "appid"

    .line 10
    .line 11
    const/4 v4, 0x0

    .line 12
    if-eqz v2, :cond_0

    .line 13
    .line 14
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    new-instance v2, Lkv;

    .line 19
    .line 20
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    invoke-direct {v2, v1}, Lkv;-><init>(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    move-object v2, v4

    .line 29
    :goto_0
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 30
    .line 31
    .line 32
    move-result v1

    .line 33
    if-eqz v1, :cond_1

    .line 34
    .line 35
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v1

    .line 39
    new-instance v2, Lkv;

    .line 40
    .line 41
    invoke-direct {v2, v1}, Lkv;-><init>(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    :cond_1
    move-object v6, v2

    .line 45
    const-string v1, "prf"

    .line 46
    .line 47
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 48
    .line 49
    .line 50
    move-result v2

    .line 51
    const/4 v3, 0x0

    .line 52
    const-string v5, "prfAlreadyHashed"

    .line 53
    .line 54
    if-eqz v2, :cond_3

    .line 55
    .line 56
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 57
    .line 58
    .line 59
    move-result v2

    .line 60
    if-nez v2, :cond_2

    .line 61
    .line 62
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 63
    .line 64
    .line 65
    move-result-object v1

    .line 66
    invoke-static {v1, v3}, Leu1;->a(Lorg/json/JSONObject;Z)Leu1;

    .line 67
    .line 68
    .line 69
    move-result-object v1

    .line 70
    :goto_1
    move-object v15, v1

    .line 71
    goto :goto_2

    .line 72
    :cond_2
    new-instance v0, Lorg/json/JSONException;

    .line 73
    .line 74
    const-string v1, "both prf and prfAlreadyHashed extensions found"

    .line 75
    .line 76
    invoke-direct {v0, v1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    throw v0

    .line 80
    :cond_3
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 81
    .line 82
    .line 83
    move-result v1

    .line 84
    if-eqz v1, :cond_4

    .line 85
    .line 86
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 87
    .line 88
    .line 89
    move-result-object v1

    .line 90
    const/4 v2, 0x1

    .line 91
    invoke-static {v1, v2}, Leu1;->a(Lorg/json/JSONObject;Z)Leu1;

    .line 92
    .line 93
    .line 94
    move-result-object v1

    .line 95
    goto :goto_1

    .line 96
    :cond_4
    move-object v15, v4

    .line 97
    :goto_2
    const-string v1, "cableAuthenticationExtension"

    .line 98
    .line 99
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 100
    .line 101
    .line 102
    move-result v2

    .line 103
    if-eqz v2, :cond_6

    .line 104
    .line 105
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 106
    .line 107
    .line 108
    move-result-object v1

    .line 109
    new-instance v2, Ljava/util/ArrayList;

    .line 110
    .line 111
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 112
    .line 113
    .line 114
    :goto_3
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    .line 115
    .line 116
    .line 117
    move-result v5

    .line 118
    if-ge v3, v5, :cond_5

    .line 119
    .line 120
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    .line 121
    .line 122
    .line 123
    move-result-object v5

    .line 124
    new-instance v7, Lsr2;

    .line 125
    .line 126
    const-string v8, "version"

    .line 127
    .line 128
    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    .line 129
    .line 130
    .line 131
    move-result-wide v8

    .line 132
    const-string v10, "clientEid"

    .line 133
    .line 134
    invoke-virtual {v5, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 135
    .line 136
    .line 137
    move-result-object v10

    .line 138
    const/16 v11, 0xb

    .line 139
    .line 140
    invoke-static {v10, v11}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 141
    .line 142
    .line 143
    move-result-object v10

    .line 144
    const-string v12, "authenticatorEid"

    .line 145
    .line 146
    invoke-virtual {v5, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 147
    .line 148
    .line 149
    move-result-object v12

    .line 150
    invoke-static {v12, v11}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 151
    .line 152
    .line 153
    move-result-object v12

    .line 154
    const-string v13, "sessionPreKey"

    .line 155
    .line 156
    invoke-virtual {v5, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 157
    .line 158
    .line 159
    move-result-object v5

    .line 160
    invoke-static {v5, v11}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 161
    .line 162
    .line 163
    move-result-object v5

    .line 164
    move-object v11, v12

    .line 165
    move-object v12, v5

    .line 166
    invoke-direct/range {v7 .. v12}, Lsr2;-><init>(J[B[B[B)V

    .line 167
    .line 168
    .line 169
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 170
    .line 171
    .line 172
    add-int/lit8 v3, v3, 0x1

    .line 173
    .line 174
    goto :goto_3

    .line 175
    :cond_5
    new-instance v1, Lav2;

    .line 176
    .line 177
    invoke-direct {v1, v2}, Lav2;-><init>(Ljava/util/ArrayList;)V

    .line 178
    .line 179
    .line 180
    move-object v7, v1

    .line 181
    goto :goto_4

    .line 182
    :cond_6
    move-object v7, v4

    .line 183
    :goto_4
    const-string v1, "userVerificationMethodExtension"

    .line 184
    .line 185
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 186
    .line 187
    .line 188
    move-result v2

    .line 189
    if-eqz v2, :cond_7

    .line 190
    .line 191
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 192
    .line 193
    .line 194
    move-result-object v1

    .line 195
    new-instance v2, Lz01;

    .line 196
    .line 197
    const-string v3, "uvm"

    .line 198
    .line 199
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    .line 200
    .line 201
    .line 202
    move-result v1

    .line 203
    invoke-direct {v2, v1}, Lz01;-><init>(Z)V

    .line 204
    .line 205
    .line 206
    move-object v8, v2

    .line 207
    goto :goto_5

    .line 208
    :cond_7
    move-object v8, v4

    .line 209
    :goto_5
    const-string v1, "google_multiAssertionExtension"

    .line 210
    .line 211
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 212
    .line 213
    .line 214
    move-result v2

    .line 215
    if-eqz v2, :cond_8

    .line 216
    .line 217
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 218
    .line 219
    .line 220
    move-result-object v1

    .line 221
    new-instance v2, Lh23;

    .line 222
    .line 223
    const-string v3, "requestForMultiAssertion"

    .line 224
    .line 225
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    .line 226
    .line 227
    .line 228
    move-result v1

    .line 229
    invoke-direct {v2, v1}, Lh23;-><init>(Z)V

    .line 230
    .line 231
    .line 232
    move-object v9, v2

    .line 233
    goto :goto_6

    .line 234
    :cond_8
    move-object v9, v4

    .line 235
    :goto_6
    const-string v1, "google_sessionIdExtension"

    .line 236
    .line 237
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 238
    .line 239
    .line 240
    move-result v2

    .line 241
    if-eqz v2, :cond_9

    .line 242
    .line 243
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 244
    .line 245
    .line 246
    move-result-object v1

    .line 247
    new-instance v2, Lvq1;

    .line 248
    .line 249
    const-string v3, "sessionId"

    .line 250
    .line 251
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    .line 252
    .line 253
    .line 254
    move-result v1

    .line 255
    int-to-long v10, v1

    .line 256
    invoke-direct {v2, v10, v11}, Lvq1;-><init>(J)V

    .line 257
    .line 258
    .line 259
    move-object v10, v2

    .line 260
    goto :goto_7

    .line 261
    :cond_9
    move-object v10, v4

    .line 262
    :goto_7
    const-string v1, "google_silentVerificationExtension"

    .line 263
    .line 264
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 265
    .line 266
    .line 267
    move-result v2

    .line 268
    if-eqz v2, :cond_a

    .line 269
    .line 270
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 271
    .line 272
    .line 273
    move-result-object v1

    .line 274
    new-instance v2, Lzr1;

    .line 275
    .line 276
    const-string v3, "silentVerification"

    .line 277
    .line 278
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    .line 279
    .line 280
    .line 281
    move-result v1

    .line 282
    invoke-direct {v2, v1}, Lzr1;-><init>(Z)V

    .line 283
    .line 284
    .line 285
    move-object v11, v2

    .line 286
    goto :goto_8

    .line 287
    :cond_a
    move-object v11, v4

    .line 288
    :goto_8
    const-string v1, "devicePublicKeyExtension"

    .line 289
    .line 290
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 291
    .line 292
    .line 293
    move-result v2

    .line 294
    if-eqz v2, :cond_b

    .line 295
    .line 296
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 297
    .line 298
    .line 299
    move-result-object v1

    .line 300
    new-instance v2, Lxx2;

    .line 301
    .line 302
    const-string v3, "devicePublicKey"

    .line 303
    .line 304
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    .line 305
    .line 306
    .line 307
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 308
    .line 309
    .line 310
    move-object v12, v2

    .line 311
    goto :goto_9

    .line 312
    :cond_b
    move-object v12, v4

    .line 313
    :goto_9
    const-string v1, "google_tunnelServerIdExtension"

    .line 314
    .line 315
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 316
    .line 317
    .line 318
    move-result v2

    .line 319
    if-eqz v2, :cond_c

    .line 320
    .line 321
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 322
    .line 323
    .line 324
    move-result-object v1

    .line 325
    new-instance v2, Lot1;

    .line 326
    .line 327
    const-string v3, "tunnelServerId"

    .line 328
    .line 329
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 330
    .line 331
    .line 332
    move-result-object v1

    .line 333
    invoke-direct {v2, v1}, Lot1;-><init>(Ljava/lang/String;)V

    .line 334
    .line 335
    .line 336
    move-object v13, v2

    .line 337
    goto :goto_a

    .line 338
    :cond_c
    move-object v13, v4

    .line 339
    :goto_a
    const-string v1, "google_thirdPartyPaymentExtension"

    .line 340
    .line 341
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 342
    .line 343
    .line 344
    move-result v2

    .line 345
    if-eqz v2, :cond_d

    .line 346
    .line 347
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 348
    .line 349
    .line 350
    move-result-object v1

    .line 351
    new-instance v2, Lj00;

    .line 352
    .line 353
    const-string v3, "thirdPartyPayment"

    .line 354
    .line 355
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    .line 356
    .line 357
    .line 358
    move-result v1

    .line 359
    invoke-direct {v2, v1}, Lj00;-><init>(Z)V

    .line 360
    .line 361
    .line 362
    move-object v14, v2

    .line 363
    goto :goto_b

    .line 364
    :cond_d
    move-object v14, v4

    .line 365
    :goto_b
    const-string v1, "payment"

    .line 366
    .line 367
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 368
    .line 369
    .line 370
    move-result v2

    .line 371
    if-eqz v2, :cond_e

    .line 372
    .line 373
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 374
    .line 375
    .line 376
    move-result-object v1

    .line 377
    new-instance v2, Lwj0;

    .line 378
    .line 379
    const-string v3, "isPayment"

    .line 380
    .line 381
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    .line 382
    .line 383
    .line 384
    move-result v1

    .line 385
    invoke-direct {v2, v1}, Lwj0;-><init>(Z)V

    .line 386
    .line 387
    .line 388
    move-object/from16 v18, v2

    .line 389
    .line 390
    goto :goto_c

    .line 391
    :cond_e
    move-object/from16 v18, v4

    .line 392
    .line 393
    :goto_c
    const-string v1, "txAuthSimple"

    .line 394
    .line 395
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 396
    .line 397
    .line 398
    move-result v2

    .line 399
    if-eqz v2, :cond_f

    .line 400
    .line 401
    new-instance v4, Lfv1;

    .line 402
    .line 403
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 404
    .line 405
    .line 406
    move-result-object v0

    .line 407
    invoke-direct {v4, v0}, Lfv1;-><init>(Ljava/lang/String;)V

    .line 408
    .line 409
    .line 410
    :cond_f
    move-object/from16 v16, v4

    .line 411
    .line 412
    new-instance v5, Lfa;

    .line 413
    .line 414
    const/16 v17, 0x0

    .line 415
    .line 416
    invoke-direct/range {v5 .. v18}, Lfa;-><init>(Lkv;Lav2;Lz01;Lh23;Lvq1;Lzr1;Lxx2;Lot1;Lj00;Leu1;Lfv1;Lxt1;Lwj0;)V

    .line 417
    .line 418
    .line 419
    return-object v5
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 3

    .line 1
    instance-of v0, p1, Lfa;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    return v1

    .line 7
    :cond_0
    check-cast p1, Lfa;

    .line 8
    .line 9
    iget-object v0, p0, Lfa;->c:Lkv;

    .line 10
    .line 11
    iget-object v2, p1, Lfa;->c:Lkv;

    .line 12
    .line 13
    invoke-static {v0, v2}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-eqz v0, :cond_1

    .line 18
    .line 19
    iget-object v0, p0, Lfa;->j:Lav2;

    .line 20
    .line 21
    iget-object v2, p1, Lfa;->j:Lav2;

    .line 22
    .line 23
    invoke-static {v0, v2}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    if-eqz v0, :cond_1

    .line 28
    .line 29
    iget-object v0, p0, Lfa;->k:Lz01;

    .line 30
    .line 31
    iget-object v2, p1, Lfa;->k:Lz01;

    .line 32
    .line 33
    invoke-static {v0, v2}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    move-result v0

    .line 37
    if-eqz v0, :cond_1

    .line 38
    .line 39
    iget-object v0, p0, Lfa;->l:Lh23;

    .line 40
    .line 41
    iget-object v2, p1, Lfa;->l:Lh23;

    .line 42
    .line 43
    invoke-static {v0, v2}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    move-result v0

    .line 47
    if-eqz v0, :cond_1

    .line 48
    .line 49
    iget-object v0, p0, Lfa;->m:Lvq1;

    .line 50
    .line 51
    iget-object v2, p1, Lfa;->m:Lvq1;

    .line 52
    .line 53
    invoke-static {v0, v2}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 54
    .line 55
    .line 56
    move-result v0

    .line 57
    if-eqz v0, :cond_1

    .line 58
    .line 59
    iget-object v0, p0, Lfa;->n:Lzr1;

    .line 60
    .line 61
    iget-object v2, p1, Lfa;->n:Lzr1;

    .line 62
    .line 63
    invoke-static {v0, v2}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 64
    .line 65
    .line 66
    move-result v0

    .line 67
    if-eqz v0, :cond_1

    .line 68
    .line 69
    iget-object v0, p0, Lfa;->o:Lxx2;

    .line 70
    .line 71
    iget-object v2, p1, Lfa;->o:Lxx2;

    .line 72
    .line 73
    invoke-static {v0, v2}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 74
    .line 75
    .line 76
    move-result v0

    .line 77
    if-eqz v0, :cond_1

    .line 78
    .line 79
    iget-object v0, p0, Lfa;->p:Lot1;

    .line 80
    .line 81
    iget-object v2, p1, Lfa;->p:Lot1;

    .line 82
    .line 83
    invoke-static {v0, v2}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 84
    .line 85
    .line 86
    move-result v0

    .line 87
    if-eqz v0, :cond_1

    .line 88
    .line 89
    iget-object v0, p0, Lfa;->q:Lj00;

    .line 90
    .line 91
    iget-object v2, p1, Lfa;->q:Lj00;

    .line 92
    .line 93
    invoke-static {v0, v2}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 94
    .line 95
    .line 96
    move-result v0

    .line 97
    if-eqz v0, :cond_1

    .line 98
    .line 99
    iget-object v0, p0, Lfa;->r:Leu1;

    .line 100
    .line 101
    iget-object v2, p1, Lfa;->r:Leu1;

    .line 102
    .line 103
    invoke-static {v0, v2}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 104
    .line 105
    .line 106
    move-result v0

    .line 107
    if-eqz v0, :cond_1

    .line 108
    .line 109
    iget-object v0, p0, Lfa;->s:Lfv1;

    .line 110
    .line 111
    iget-object v2, p1, Lfa;->s:Lfv1;

    .line 112
    .line 113
    invoke-static {v0, v2}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 114
    .line 115
    .line 116
    move-result v0

    .line 117
    if-eqz v0, :cond_1

    .line 118
    .line 119
    iget-object v0, p0, Lfa;->t:Lxt1;

    .line 120
    .line 121
    iget-object v2, p1, Lfa;->t:Lxt1;

    .line 122
    .line 123
    invoke-static {v0, v2}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 124
    .line 125
    .line 126
    move-result v0

    .line 127
    if-eqz v0, :cond_1

    .line 128
    .line 129
    iget-object p0, p0, Lfa;->u:Lwj0;

    .line 130
    .line 131
    iget-object p1, p1, Lfa;->u:Lwj0;

    .line 132
    .line 133
    invoke-static {p0, p1}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 134
    .line 135
    .line 136
    move-result p0

    .line 137
    if-eqz p0, :cond_1

    .line 138
    .line 139
    const/4 p0, 0x1

    .line 140
    return p0

    .line 141
    :cond_1
    return v1
.end method

.method public final hashCode()I
    .locals 13

    .line 1
    iget-object v11, p0, Lfa;->t:Lxt1;

    .line 2
    .line 3
    iget-object v12, p0, Lfa;->u:Lwj0;

    .line 4
    .line 5
    iget-object v0, p0, Lfa;->c:Lkv;

    .line 6
    .line 7
    iget-object v1, p0, Lfa;->j:Lav2;

    .line 8
    .line 9
    iget-object v2, p0, Lfa;->k:Lz01;

    .line 10
    .line 11
    iget-object v3, p0, Lfa;->l:Lh23;

    .line 12
    .line 13
    iget-object v4, p0, Lfa;->m:Lvq1;

    .line 14
    .line 15
    iget-object v5, p0, Lfa;->n:Lzr1;

    .line 16
    .line 17
    iget-object v6, p0, Lfa;->o:Lxx2;

    .line 18
    .line 19
    iget-object v7, p0, Lfa;->p:Lot1;

    .line 20
    .line 21
    iget-object v8, p0, Lfa;->q:Lj00;

    .line 22
    .line 23
    iget-object v9, p0, Lfa;->r:Leu1;

    .line 24
    .line 25
    iget-object v10, p0, Lfa;->s:Lfv1;

    .line 26
    .line 27
    filled-new-array/range {v0 .. v12}, [Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    invoke-static {p0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    .line 32
    .line 33
    .line 34
    move-result p0

    .line 35
    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 24

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lfa;->c:Lkv;

    .line 4
    .line 5
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    iget-object v2, v0, Lfa;->j:Lav2;

    .line 10
    .line 11
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    iget-object v3, v0, Lfa;->k:Lz01;

    .line 16
    .line 17
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v3

    .line 21
    iget-object v4, v0, Lfa;->l:Lh23;

    .line 22
    .line 23
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v4

    .line 27
    iget-object v5, v0, Lfa;->m:Lvq1;

    .line 28
    .line 29
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v5

    .line 33
    iget-object v6, v0, Lfa;->n:Lzr1;

    .line 34
    .line 35
    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v6

    .line 39
    iget-object v7, v0, Lfa;->o:Lxx2;

    .line 40
    .line 41
    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v7

    .line 45
    iget-object v8, v0, Lfa;->p:Lot1;

    .line 46
    .line 47
    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v8

    .line 51
    iget-object v9, v0, Lfa;->q:Lj00;

    .line 52
    .line 53
    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v9

    .line 57
    iget-object v10, v0, Lfa;->r:Leu1;

    .line 58
    .line 59
    invoke-static {v10}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v10

    .line 63
    iget-object v11, v0, Lfa;->s:Lfv1;

    .line 64
    .line 65
    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v11

    .line 69
    iget-object v0, v0, Lfa;->u:Lwj0;

    .line 70
    .line 71
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 76
    .line 77
    .line 78
    move-result v12

    .line 79
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 80
    .line 81
    .line 82
    move-result v13

    .line 83
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 84
    .line 85
    .line 86
    move-result v14

    .line 87
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 88
    .line 89
    .line 90
    move-result v15

    .line 91
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    .line 92
    .line 93
    .line 94
    move-result v16

    .line 95
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    .line 96
    .line 97
    .line 98
    move-result v17

    .line 99
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    .line 100
    .line 101
    .line 102
    move-result v18

    .line 103
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    .line 104
    .line 105
    .line 106
    move-result v19

    .line 107
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    .line 108
    .line 109
    .line 110
    move-result v20

    .line 111
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    .line 112
    .line 113
    .line 114
    move-result v21

    .line 115
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    .line 116
    .line 117
    .line 118
    move-result v22

    .line 119
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 120
    .line 121
    .line 122
    move-result v23

    .line 123
    add-int/lit8 v12, v12, 0x4f

    .line 124
    .line 125
    add-int/2addr v12, v13

    .line 126
    add-int/lit8 v12, v12, 0x24

    .line 127
    .line 128
    add-int/2addr v12, v14

    .line 129
    add-int/lit8 v12, v12, 0x22

    .line 130
    .line 131
    add-int/2addr v12, v15

    .line 132
    add-int/lit8 v12, v12, 0x1d

    .line 133
    .line 134
    add-int v12, v12, v16

    .line 135
    .line 136
    add-int/lit8 v12, v12, 0x26

    .line 137
    .line 138
    add-int v12, v12, v17

    .line 139
    .line 140
    add-int/lit8 v12, v12, 0x1d

    .line 141
    .line 142
    add-int v12, v12, v18

    .line 143
    .line 144
    add-int/lit8 v12, v12, 0x22

    .line 145
    .line 146
    add-int v12, v12, v19

    .line 147
    .line 148
    add-int/lit8 v12, v12, 0x25

    .line 149
    .line 150
    add-int v12, v12, v20

    .line 151
    .line 152
    add-int/lit8 v12, v12, 0x11

    .line 153
    .line 154
    add-int v12, v12, v21

    .line 155
    .line 156
    add-int/lit8 v12, v12, 0x2c

    .line 157
    .line 158
    add-int v12, v12, v22

    .line 159
    .line 160
    add-int/lit8 v12, v12, 0x15

    .line 161
    .line 162
    add-int v12, v12, v23

    .line 163
    .line 164
    new-instance v13, Ljava/lang/StringBuilder;

    .line 165
    .line 166
    add-int/lit8 v12, v12, 0x1

    .line 167
    .line 168
    invoke-direct {v13, v12}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 169
    .line 170
    .line 171
    const-string v12, "AuthenticationExtensions{\n fidoAppIdExtension="

    .line 172
    .line 173
    const-string v14, ", \n cableAuthenticationExtension="

    .line 174
    .line 175
    invoke-static {v13, v12, v1, v14, v2}, Lj01;->r(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    .line 177
    .line 178
    const-string v1, ", \n userVerificationMethodExtension="

    .line 179
    .line 180
    const-string v2, ", \n googleMultiAssertionExtension="

    .line 181
    .line 182
    invoke-static {v13, v1, v3, v2, v4}, Lj01;->r(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 183
    .line 184
    .line 185
    const-string v1, ", \n googleSessionIdExtension="

    .line 186
    .line 187
    const-string v2, ", \n googleSilentVerificationExtension="

    .line 188
    .line 189
    invoke-static {v13, v1, v5, v2, v6}, Lj01;->r(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 190
    .line 191
    .line 192
    const-string v1, ", \n devicePublicKeyExtension="

    .line 193
    .line 194
    const-string v2, ", \n googleTunnelServerIdExtension="

    .line 195
    .line 196
    invoke-static {v13, v1, v7, v2, v8}, Lj01;->r(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 197
    .line 198
    .line 199
    const-string v1, ", \n googleThirdPartyPaymentExtension="

    .line 200
    .line 201
    const-string v2, ", \n prfExtension="

    .line 202
    .line 203
    invoke-static {v13, v1, v9, v2, v10}, Lj01;->r(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 204
    .line 205
    .line 206
    const-string v1, ", \n simpleTransactionAuthorizationExtension="

    .line 207
    .line 208
    const-string v2, ", \n paymentExtension="

    .line 209
    .line 210
    invoke-static {v13, v1, v11, v2, v0}, Lj01;->r(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 211
    .line 212
    .line 213
    const-string v0, "}"

    .line 214
    .line 215
    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 216
    .line 217
    .line 218
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 219
    .line 220
    .line 221
    move-result-object v0

    .line 222
    return-object v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 3

    .line 1
    const/16 v0, 0x4f45

    .line 2
    .line 3
    invoke-static {p1, v0}, Lnb2;->k(Landroid/os/Parcel;I)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x2

    .line 8
    iget-object v2, p0, Lfa;->c:Lkv;

    .line 9
    .line 10
    invoke-static {p1, v1, v2, p2}, Lnb2;->f(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 11
    .line 12
    .line 13
    const/4 v1, 0x3

    .line 14
    iget-object v2, p0, Lfa;->j:Lav2;

    .line 15
    .line 16
    invoke-static {p1, v1, v2, p2}, Lnb2;->f(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 17
    .line 18
    .line 19
    const/4 v1, 0x4

    .line 20
    iget-object v2, p0, Lfa;->k:Lz01;

    .line 21
    .line 22
    invoke-static {p1, v1, v2, p2}, Lnb2;->f(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 23
    .line 24
    .line 25
    const/4 v1, 0x5

    .line 26
    iget-object v2, p0, Lfa;->l:Lh23;

    .line 27
    .line 28
    invoke-static {p1, v1, v2, p2}, Lnb2;->f(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 29
    .line 30
    .line 31
    const/4 v1, 0x6

    .line 32
    iget-object v2, p0, Lfa;->m:Lvq1;

    .line 33
    .line 34
    invoke-static {p1, v1, v2, p2}, Lnb2;->f(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 35
    .line 36
    .line 37
    const/4 v1, 0x7

    .line 38
    iget-object v2, p0, Lfa;->n:Lzr1;

    .line 39
    .line 40
    invoke-static {p1, v1, v2, p2}, Lnb2;->f(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 41
    .line 42
    .line 43
    const/16 v1, 0x8

    .line 44
    .line 45
    iget-object v2, p0, Lfa;->o:Lxx2;

    .line 46
    .line 47
    invoke-static {p1, v1, v2, p2}, Lnb2;->f(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 48
    .line 49
    .line 50
    const/16 v1, 0x9

    .line 51
    .line 52
    iget-object v2, p0, Lfa;->p:Lot1;

    .line 53
    .line 54
    invoke-static {p1, v1, v2, p2}, Lnb2;->f(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 55
    .line 56
    .line 57
    const/16 v1, 0xa

    .line 58
    .line 59
    iget-object v2, p0, Lfa;->q:Lj00;

    .line 60
    .line 61
    invoke-static {p1, v1, v2, p2}, Lnb2;->f(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 62
    .line 63
    .line 64
    const/16 v1, 0xb

    .line 65
    .line 66
    iget-object v2, p0, Lfa;->r:Leu1;

    .line 67
    .line 68
    invoke-static {p1, v1, v2, p2}, Lnb2;->f(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 69
    .line 70
    .line 71
    const/16 v1, 0xc

    .line 72
    .line 73
    iget-object v2, p0, Lfa;->s:Lfv1;

    .line 74
    .line 75
    invoke-static {p1, v1, v2, p2}, Lnb2;->f(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 76
    .line 77
    .line 78
    const/16 v1, 0xd

    .line 79
    .line 80
    iget-object v2, p0, Lfa;->t:Lxt1;

    .line 81
    .line 82
    invoke-static {p1, v1, v2, p2}, Lnb2;->f(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 83
    .line 84
    .line 85
    const/16 v1, 0xe

    .line 86
    .line 87
    iget-object p0, p0, Lfa;->u:Lwj0;

    .line 88
    .line 89
    invoke-static {p1, v1, p0, p2}, Lnb2;->f(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 90
    .line 91
    .line 92
    invoke-static {p1, v0}, Lnb2;->l(Landroid/os/Parcel;I)V

    .line 93
    .line 94
    .line 95
    return-void
.end method
