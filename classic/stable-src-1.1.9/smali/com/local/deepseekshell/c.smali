.class final Lcom/local/deepseekshell/c;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/local/deepseekshell/c$c;,
        Lcom/local/deepseekshell/c$a;,
        Lcom/local/deepseekshell/c$b;
    }
.end annotation


# instance fields
.field private final a:Lcom/local/deepseekshell/n1;

.field private final b:Lcom/local/deepseekshell/t;

.field private final c:Lcom/local/deepseekshell/c$c;

.field private final d:Ljava/lang/String;

.field private final e:Ljava/lang/Object;

.field private final f:Ljava/lang/Object;

.field private g:Lorg/json/JSONObject;

.field private h:Ljava/lang/String;

.field private i:J


# direct methods
.method public constructor <init>(Lcom/local/deepseekshell/n1;Lcom/local/deepseekshell/t;)V
    .locals 1

    .line 68
    new-instance v0, Lcom/local/deepseekshell/b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-direct {p0, p1, p2, v0}, Lcom/local/deepseekshell/c;-><init>(Lcom/local/deepseekshell/n1;Lcom/local/deepseekshell/t;Lcom/local/deepseekshell/c$c;)V

    return-void
.end method

.method public constructor <init>(Lcom/local/deepseekshell/n1;Lcom/local/deepseekshell/t;Lcom/local/deepseekshell/c$c;)V
    .locals 1

    .line 67
    const-string v0, "MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAErjiec/245VPNS+K6dkQQ+Tw6AETbxOjku6d79yrqdH0yscFKIftSDSbUNWTCMen7tSSNJ0fGFaHekFHouFOgEA=="

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/local/deepseekshell/c;-><init>(Lcom/local/deepseekshell/n1;Lcom/local/deepseekshell/t;Lcom/local/deepseekshell/c$c;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lcom/local/deepseekshell/n1;Lcom/local/deepseekshell/t;Lcom/local/deepseekshell/c$c;Ljava/lang/String;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/lang/Object;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/local/deepseekshell/c;->e:Ljava/lang/Object;

    .line 10
    .line 11
    new-instance v0, Ljava/lang/Object;

    .line 12
    .line 13
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Lcom/local/deepseekshell/c;->f:Ljava/lang/Object;

    .line 17
    .line 18
    const-string v0, ""

    .line 19
    .line 20
    iput-object v0, p0, Lcom/local/deepseekshell/c;->h:Ljava/lang/String;

    .line 21
    .line 22
    iput-object p1, p0, Lcom/local/deepseekshell/c;->a:Lcom/local/deepseekshell/n1;

    .line 23
    .line 24
    iput-object p2, p0, Lcom/local/deepseekshell/c;->b:Lcom/local/deepseekshell/t;

    .line 25
    .line 26
    iput-object p3, p0, Lcom/local/deepseekshell/c;->c:Lcom/local/deepseekshell/c$c;

    .line 27
    .line 28
    iput-object p4, p0, Lcom/local/deepseekshell/c;->d:Ljava/lang/String;

    .line 29
    .line 30
    const-string p2, "account-session"

    .line 31
    .line 32
    invoke-virtual {p1, p2}, Lcom/local/deepseekshell/n1;->d(Ljava/lang/String;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    if-nez p1, :cond_0

    .line 37
    .line 38
    new-instance p1, Lorg/json/JSONObject;

    .line 39
    .line 40
    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 41
    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_0
    new-instance p2, Lorg/json/JSONObject;

    .line 45
    .line 46
    invoke-direct {p2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    move-object p1, p2

    .line 50
    :goto_0
    const-string p2, "session"

    .line 51
    .line 52
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 53
    .line 54
    .line 55
    move-result-object p2

    .line 56
    iput-object p2, p0, Lcom/local/deepseekshell/c;->g:Lorg/json/JSONObject;

    .line 57
    .line 58
    const-string p2, "pendingRefresh"

    .line 59
    .line 60
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object p1

    .line 64
    iput-object p1, p0, Lcom/local/deepseekshell/c;->h:Ljava/lang/String;

    .line 65
    .line 66
    return-void
.end method

.method private A(Ljava/lang/String;Lorg/json/JSONObject;Lcom/local/deepseekshell/c$b;)Lorg/json/JSONObject;
    .locals 25

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    new-instance v2, Lcom/local/deepseekshell/j1;

    .line 6
    .line 7
    invoke-direct {v2}, Lcom/local/deepseekshell/j1;-><init>()V

    .line 8
    .line 9
    .line 10
    invoke-virtual/range {p2 .. p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v3

    .line 14
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    .line 15
    .line 16
    .line 17
    move-result-object v4

    .line 18
    invoke-virtual {v4}, Ljava/util/UUID;->toString()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v4

    .line 22
    iget-object v5, v0, Lcom/local/deepseekshell/c;->b:Lcom/local/deepseekshell/t;

    .line 23
    .line 24
    invoke-virtual {v5}, Lcom/local/deepseekshell/t;->b()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v5

    .line 28
    iget-object v6, v0, Lcom/local/deepseekshell/c;->b:Lcom/local/deepseekshell/t;

    .line 29
    .line 30
    const/4 v7, 0x0

    .line 31
    invoke-virtual {v6, v7}, Lcom/local/deepseekshell/t;->d(Z)Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v6

    .line 35
    invoke-virtual/range {p3 .. p3}, Lcom/local/deepseekshell/c$b;->a()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v8

    .line 39
    invoke-static {v3}, Lcom/local/deepseekshell/t;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v9

    .line 43
    iget-object v10, v0, Lcom/local/deepseekshell/c;->c:Lcom/local/deepseekshell/c$c;

    .line 44
    .line 45
    new-instance v11, Lorg/json/JSONObject;

    .line 46
    .line 47
    invoke-direct {v11}, Lorg/json/JSONObject;-><init>()V

    .line 48
    .line 49
    .line 50
    const-string v12, "purpose"

    .line 51
    .line 52
    const-string v13, "resource"

    .line 53
    .line 54
    invoke-virtual {v11, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 55
    .line 56
    .line 57
    move-result-object v11

    .line 58
    invoke-virtual {v11, v13, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 59
    .line 60
    .line 61
    move-result-object v11

    .line 62
    const-string v14, "request_hash"

    .line 63
    .line 64
    invoke-virtual {v11, v14, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 65
    .line 66
    .line 67
    move-result-object v11

    .line 68
    const-string v15, "request_id"

    .line 69
    .line 70
    invoke-virtual {v11, v15, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 71
    .line 72
    .line 73
    move-result-object v11

    .line 74
    const-string v7, "access_token"

    .line 75
    .line 76
    invoke-virtual {v11, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 77
    .line 78
    .line 79
    move-result-object v11

    .line 80
    move-object/from16 v16, v2

    .line 81
    .line 82
    const-string v2, "device_id"

    .line 83
    .line 84
    invoke-virtual {v11, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 85
    .line 86
    .line 87
    move-result-object v11

    .line 88
    const-string v0, "device_public_key"

    .line 89
    .line 90
    invoke-virtual {v11, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 91
    .line 92
    .line 93
    move-result-object v11

    .line 94
    move-object/from16 p3, v0

    .line 95
    .line 96
    invoke-virtual/range {v16 .. v16}, Lcom/local/deepseekshell/j1;->k()Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object v0

    .line 100
    move-object/from16 v17, v7

    .line 101
    .line 102
    const-string v7, "response_public_key"

    .line 103
    .line 104
    invoke-virtual {v11, v7, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 105
    .line 106
    .line 107
    move-result-object v0

    .line 108
    const-string v11, "/v1/auth/challenge"

    .line 109
    .line 110
    move-object/from16 v18, v7

    .line 111
    .line 112
    const/4 v7, 0x0

    .line 113
    invoke-interface {v10, v11, v0, v7}, Lcom/local/deepseekshell/c$c;->b(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 114
    .line 115
    .line 116
    move-result-object v0

    .line 117
    const-string v10, "signing_payload"

    .line 118
    .line 119
    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object v10

    .line 123
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    .line 124
    .line 125
    .line 126
    move-result v11

    .line 127
    const/16 v7, 0x2000

    .line 128
    .line 129
    if-gt v11, v7, :cond_5

    .line 130
    .line 131
    new-instance v7, Lorg/json/JSONObject;

    .line 132
    .line 133
    invoke-direct {v7, v10}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 134
    .line 135
    .line 136
    move-object/from16 p2, v10

    .line 137
    .line 138
    const/4 v11, 0x0

    .line 139
    invoke-static {v6, v11}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 140
    .line 141
    .line 142
    move-result-object v10

    .line 143
    new-instance v11, Ljava/lang/StringBuilder;

    .line 144
    .line 145
    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    .line 146
    .line 147
    .line 148
    const-string v21, "SHA-256"

    .line 149
    .line 150
    move-object/from16 v22, v6

    .line 151
    .line 152
    invoke-static/range {v21 .. v21}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 153
    .line 154
    .line 155
    move-result-object v6

    .line 156
    invoke-virtual {v6, v10}, Ljava/security/MessageDigest;->digest([B)[B

    .line 157
    .line 158
    .line 159
    move-result-object v6

    .line 160
    array-length v10, v6

    .line 161
    move-object/from16 v21, v6

    .line 162
    .line 163
    const/4 v6, 0x0

    .line 164
    :goto_0
    if-ge v6, v10, :cond_0

    .line 165
    .line 166
    aget-byte v20, v21, v6

    .line 167
    .line 168
    move/from16 v23, v6

    .line 169
    .line 170
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 171
    .line 172
    invoke-static/range {v20 .. v20}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 173
    .line 174
    .line 175
    move-result-object v20

    .line 176
    move/from16 v24, v10

    .line 177
    .line 178
    filled-new-array/range {v20 .. v20}, [Ljava/lang/Object;

    .line 179
    .line 180
    .line 181
    move-result-object v10

    .line 182
    move-object/from16 v20, v8

    .line 183
    .line 184
    const-string v8, "%02x"

    .line 185
    .line 186
    invoke-static {v6, v8, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 187
    .line 188
    .line 189
    move-result-object v6

    .line 190
    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 191
    .line 192
    .line 193
    add-int/lit8 v6, v23, 0x1

    .line 194
    .line 195
    move-object/from16 v8, v20

    .line 196
    .line 197
    move/from16 v10, v24

    .line 198
    .line 199
    goto :goto_0

    .line 200
    :cond_0
    move-object/from16 v20, v8

    .line 201
    .line 202
    const-string v6, "version"

    .line 203
    .line 204
    invoke-virtual {v7, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    .line 205
    .line 206
    .line 207
    move-result v6

    .line 208
    const/4 v8, 0x1

    .line 209
    if-ne v6, v8, :cond_4

    .line 210
    .line 211
    const-string v6, "audience"

    .line 212
    .line 213
    invoke-virtual {v7, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 214
    .line 215
    .line 216
    move-result-object v6

    .line 217
    const-string v8, "offline://disabled"

    .line 218
    .line 219
    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 220
    .line 221
    .line 222
    move-result v6

    .line 223
    if-eqz v6, :cond_4

    .line 224
    .line 225
    invoke-virtual {v7, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 226
    .line 227
    .line 228
    move-result-object v6

    .line 229
    invoke-virtual {v13, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 230
    .line 231
    .line 232
    move-result v6

    .line 233
    if-eqz v6, :cond_4

    .line 234
    .line 235
    invoke-virtual {v7, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 236
    .line 237
    .line 238
    move-result-object v6

    .line 239
    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 240
    .line 241
    .line 242
    move-result v6

    .line 243
    if-eqz v6, :cond_4

    .line 244
    .line 245
    invoke-virtual {v7, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 246
    .line 247
    .line 248
    move-result-object v6

    .line 249
    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 250
    .line 251
    .line 252
    move-result v6

    .line 253
    if-eqz v6, :cond_4

    .line 254
    .line 255
    invoke-virtual {v7, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 256
    .line 257
    .line 258
    move-result-object v6

    .line 259
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 260
    .line 261
    .line 262
    move-result v6

    .line 263
    if-eqz v6, :cond_4

    .line 264
    .line 265
    invoke-virtual {v7, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 266
    .line 267
    .line 268
    move-result-object v6

    .line 269
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 270
    .line 271
    .line 272
    move-result v6

    .line 273
    if-eqz v6, :cond_4

    .line 274
    .line 275
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 276
    .line 277
    .line 278
    move-result-object v6

    .line 279
    const-string v8, "key_hash"

    .line 280
    .line 281
    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 282
    .line 283
    .line 284
    move-result-object v8

    .line 285
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 286
    .line 287
    .line 288
    move-result v6

    .line 289
    if-eqz v6, :cond_4

    .line 290
    .line 291
    invoke-static/range {v20 .. v20}, Lcom/local/deepseekshell/t;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 292
    .line 293
    .line 294
    move-result-object v6

    .line 295
    const-string v8, "access_hash"

    .line 296
    .line 297
    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 298
    .line 299
    .line 300
    move-result-object v8

    .line 301
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 302
    .line 303
    .line 304
    move-result v6

    .line 305
    if-eqz v6, :cond_4

    .line 306
    .line 307
    const-string v6, "challenge_id"

    .line 308
    .line 309
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 310
    .line 311
    .line 312
    move-result-object v8

    .line 313
    invoke-virtual {v7, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 314
    .line 315
    .line 316
    move-result-object v9

    .line 317
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 318
    .line 319
    .line 320
    move-result v8

    .line 321
    if-eqz v8, :cond_4

    .line 322
    .line 323
    const-string v8, "nonce"

    .line 324
    .line 325
    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 326
    .line 327
    .line 328
    move-result-object v8

    .line 329
    const-string v9, "[A-Za-z0-9_-]{43}"

    .line 330
    .line 331
    invoke-virtual {v8, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 332
    .line 333
    .line 334
    move-result v8

    .line 335
    if-eqz v8, :cond_4

    .line 336
    .line 337
    const-string v8, "response_protocol"

    .line 338
    .line 339
    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 340
    .line 341
    .line 342
    move-result-object v8

    .line 343
    const-string v9, "jose-v1"

    .line 344
    .line 345
    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 346
    .line 347
    .line 348
    move-result v8

    .line 349
    if-eqz v8, :cond_3

    .line 350
    .line 351
    invoke-virtual/range {v16 .. v16}, Lcom/local/deepseekshell/j1;->h()Ljava/lang/String;

    .line 352
    .line 353
    .line 354
    move-result-object v8

    .line 355
    const-string v9, "response_key_hash"

    .line 356
    .line 357
    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 358
    .line 359
    .line 360
    move-result-object v9

    .line 361
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 362
    .line 363
    .line 364
    move-result v8

    .line 365
    if-eqz v8, :cond_3

    .line 366
    .line 367
    const-string v8, "expires_at"

    .line 368
    .line 369
    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    .line 370
    .line 371
    .line 372
    move-result-wide v7

    .line 373
    const-wide/16 v9, 0x0

    .line 374
    .line 375
    cmp-long v7, v7, v9

    .line 376
    .line 377
    if-lez v7, :cond_3

    .line 378
    .line 379
    new-instance v7, Lorg/json/JSONObject;

    .line 380
    .line 381
    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    .line 382
    .line 383
    .line 384
    const-string v8, "payload"

    .line 385
    .line 386
    invoke-virtual {v7, v8, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 387
    .line 388
    .line 389
    move-result-object v3

    .line 390
    invoke-virtual {v3, v15, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 391
    .line 392
    .line 393
    move-result-object v3

    .line 394
    move-object/from16 v7, v17

    .line 395
    .line 396
    move-object/from16 v4, v20

    .line 397
    .line 398
    invoke-virtual {v3, v7, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 399
    .line 400
    .line 401
    move-result-object v3

    .line 402
    invoke-virtual {v3, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 403
    .line 404
    .line 405
    move-result-object v2

    .line 406
    move-object/from16 v4, p3

    .line 407
    .line 408
    move-object/from16 v3, v22

    .line 409
    .line 410
    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 411
    .line 412
    .line 413
    move-result-object v2

    .line 414
    invoke-virtual/range {v16 .. v16}, Lcom/local/deepseekshell/j1;->k()Ljava/lang/String;

    .line 415
    .line 416
    .line 417
    move-result-object v3

    .line 418
    move-object/from16 v4, v18

    .line 419
    .line 420
    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 421
    .line 422
    .line 423
    move-result-object v2

    .line 424
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 425
    .line 426
    .line 427
    move-result-object v0

    .line 428
    invoke-virtual {v2, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 429
    .line 430
    .line 431
    move-result-object v0

    .line 432
    move-object/from16 v2, p0

    .line 433
    .line 434
    iget-object v3, v2, Lcom/local/deepseekshell/c;->b:Lcom/local/deepseekshell/t;

    .line 435
    .line 436
    move-object/from16 v4, p2

    .line 437
    .line 438
    invoke-virtual {v3, v4}, Lcom/local/deepseekshell/t;->f(Ljava/lang/String;)Ljava/lang/String;

    .line 439
    .line 440
    .line 441
    move-result-object v3

    .line 442
    const-string v5, "signature"

    .line 443
    .line 444
    invoke-virtual {v0, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 445
    .line 446
    .line 447
    move-result-object v0

    .line 448
    iget-object v3, v2, Lcom/local/deepseekshell/c;->c:Lcom/local/deepseekshell/c$c;

    .line 449
    .line 450
    new-instance v5, Ljava/lang/StringBuilder;

    .line 451
    .line 452
    const-string v6, "/v1/resources/"

    .line 453
    .line 454
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 455
    .line 456
    .line 457
    const-string v6, "prompt_catalog"

    .line 458
    .line 459
    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 460
    .line 461
    .line 462
    move-result v6

    .line 463
    if-eqz v6, :cond_1

    .line 464
    .line 465
    const-string v1, "catalog"

    .line 466
    .line 467
    goto :goto_1

    .line 468
    :cond_1
    const-string v6, "prompt_resolve"

    .line 469
    .line 470
    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 471
    .line 472
    .line 473
    move-result v1

    .line 474
    if-eqz v1, :cond_2

    .line 475
    .line 476
    const-string v1, "resolve"

    .line 477
    .line 478
    goto :goto_1

    .line 479
    :cond_2
    const-string v1, "events"

    .line 480
    .line 481
    :goto_1
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 482
    .line 483
    .line 484
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 485
    .line 486
    .line 487
    move-result-object v1

    .line 488
    const/4 v5, 0x0

    .line 489
    invoke-interface {v3, v1, v0, v5}, Lcom/local/deepseekshell/c$c;->b(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 490
    .line 491
    .line 492
    move-result-object v0

    .line 493
    iget-object v1, v2, Lcom/local/deepseekshell/c;->d:Ljava/lang/String;

    .line 494
    .line 495
    move-object/from16 v2, v16

    .line 496
    .line 497
    invoke-virtual {v2, v0, v4, v1}, Lcom/local/deepseekshell/j1;->j(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 498
    .line 499
    .line 500
    move-result-object v0

    .line 501
    return-object v0

    .line 502
    :cond_3
    const/4 v5, 0x0

    .line 503
    const-string v0, "\u670d\u52a1\u5c1a\u672a\u542f\u7528\u5b89\u5168\u54cd\u5e94\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    .line 504
    .line 505
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 506
    .line 507
    .line 508
    return-object v5

    .line 509
    :cond_4
    const-string v0, "\u8d44\u6e90\u6311\u6218\u4e0d\u5339\u914d\uff0c\u672a\u7b7e\u540d"

    .line 510
    .line 511
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 512
    .line 513
    .line 514
    const/16 v19, 0x0

    .line 515
    .line 516
    return-object v19

    .line 517
    :cond_5
    const/16 v19, 0x0

    .line 518
    .line 519
    const-string v0, "\u8d44\u6e90\u6311\u6218\u8fc7\u5927"

    .line 520
    .line 521
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 522
    .line 523
    .line 524
    return-object v19
.end method

.method private B()Lcom/local/deepseekshell/c$b;
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/c;->e:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    iget-object v1, p0, Lcom/local/deepseekshell/c;->g:Lorg/json/JSONObject;

    .line 5
    .line 6
    if-eqz v1, :cond_0

    .line 7
    .line 8
    new-instance v1, Lcom/local/deepseekshell/c$b;

    .line 9
    .line 10
    new-instance v2, Lorg/json/JSONObject;

    .line 11
    .line 12
    iget-object v3, p0, Lcom/local/deepseekshell/c;->g:Lorg/json/JSONObject;

    .line 13
    .line 14
    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v3

    .line 18
    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    iget-object v3, p0, Lcom/local/deepseekshell/c;->h:Ljava/lang/String;

    .line 22
    .line 23
    iget-wide v4, p0, Lcom/local/deepseekshell/c;->i:J

    .line 24
    .line 25
    invoke-direct {v1, v2, v3, v4, v5}, Lcom/local/deepseekshell/c$b;-><init>(Lorg/json/JSONObject;Ljava/lang/String;J)V

    .line 26
    .line 27
    .line 28
    monitor-exit v0

    .line 29
    return-object v1

    .line 30
    :catchall_0
    move-exception p0

    .line 31
    goto :goto_0

    .line 32
    :cond_0
    new-instance p0, Lcom/local/deepseekshell/c$a;

    .line 33
    .line 34
    const-string v1, "login_required"

    .line 35
    .line 36
    const-string v2, "\u8bf7\u5148\u767b\u5f55 Shell \u6388\u6743\u8d26\u53f7"

    .line 37
    .line 38
    const/4 v3, 0x1

    .line 39
    invoke-direct {p0, v1, v2, v3}, Lcom/local/deepseekshell/c$a;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 40
    .line 41
    .line 42
    throw p0

    .line 43
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 44
    throw p0
.end method

.method public static synthetic a()Z
    .locals 1

    .line 1
    invoke-static {}, Lcom/local/deepseekshell/c;->n()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    return v0
.end method

.method public static synthetic b()Z
    .locals 1

    .line 1
    invoke-static {}, Lcom/local/deepseekshell/c;->o()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    return v0
.end method

.method private d(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 6

    .line 1
    const-string p0, "user"

    .line 2
    .line 3
    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    const-string v0, "id"

    .line 8
    .line 9
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    const-string v1, "[a-f0-9-]{36}"

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    const/4 v1, 0x0

    .line 20
    if-eqz v0, :cond_3

    .line 21
    .line 22
    const-string v0, "status"

    .line 23
    .line 24
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    const-string v0, "active"

    .line 29
    .line 30
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 31
    .line 32
    .line 33
    move-result p0

    .line 34
    if-eqz p0, :cond_3

    .line 35
    .line 36
    const-string p0, "access_token"

    .line 37
    .line 38
    const-string v0, "refresh_token"

    .line 39
    .line 40
    filled-new-array {p0, v0}, [Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    const/4 v0, 0x0

    .line 45
    :goto_0
    const/4 v2, 0x2

    .line 46
    if-ge v0, v2, :cond_1

    .line 47
    .line 48
    aget-object v2, p0, v0

    .line 49
    .line 50
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v2

    .line 54
    const-string v3, "[A-Za-z0-9_-]{43}"

    .line 55
    .line 56
    invoke-virtual {v2, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 57
    .line 58
    .line 59
    move-result v2

    .line 60
    if-eqz v2, :cond_0

    .line 61
    .line 62
    add-int/lit8 v0, v0, 0x1

    .line 63
    .line 64
    goto :goto_0

    .line 65
    :cond_0
    const-string p0, "\u8d26\u53f7\u51ed\u636e\u683c\u5f0f\u65e0\u6548"

    .line 66
    .line 67
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 68
    .line 69
    .line 70
    return-object v1

    .line 71
    :cond_1
    const-string p0, "access_expires_at"

    .line 72
    .line 73
    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    .line 74
    .line 75
    .line 76
    move-result-wide v2

    .line 77
    const-wide/16 v4, 0x0

    .line 78
    .line 79
    cmp-long p0, v2, v4

    .line 80
    .line 81
    if-lez p0, :cond_2

    .line 82
    .line 83
    const-string p0, "refresh_expires_at"

    .line 84
    .line 85
    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    .line 86
    .line 87
    .line 88
    move-result-wide v2

    .line 89
    cmp-long p0, v2, v4

    .line 90
    .line 91
    if-lez p0, :cond_2

    .line 92
    .line 93
    return-object p1

    .line 94
    :cond_2
    const-string p0, "\u6388\u6743\u65f6\u95f4\u65e0\u6548"

    .line 95
    .line 96
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 97
    .line 98
    .line 99
    return-object v1

    .line 100
    :cond_3
    const-string p0, "\u8d26\u53f7\u54cd\u5e94\u65e0\u6548"

    .line 101
    .line 102
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 103
    .line 104
    .line 105
    return-object v1
.end method

.method private g(Ljava/lang/String;Ljava/lang/String;Lcom/local/deepseekshell/c$b;Ljava/util/function/BooleanSupplier;)Lorg/json/JSONObject;
    .locals 9

    .line 1
    new-instance v0, Lcom/local/deepseekshell/j1;

    .line 2
    .line 3
    const v1, 0x401000

    .line 4
    .line 5
    .line 6
    invoke-direct {v0, v1}, Lcom/local/deepseekshell/j1;-><init>(I)V

    .line 7
    .line 8
    .line 9
    iget-object v1, p0, Lcom/local/deepseekshell/c;->b:Lcom/local/deepseekshell/t;

    .line 10
    .line 11
    const/4 v2, 0x0

    .line 12
    invoke-virtual {v1, v2}, Lcom/local/deepseekshell/t;->d(Z)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    invoke-virtual {p3}, Lcom/local/deepseekshell/c$b;->a()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v3

    .line 20
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 21
    .line 22
    .line 23
    move-result-wide v4

    .line 24
    new-instance v6, Lorg/json/JSONObject;

    .line 25
    .line 26
    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 27
    .line 28
    .line 29
    const-string v7, "version"

    .line 30
    .line 31
    const/4 v8, 0x1

    .line 32
    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 33
    .line 34
    .line 35
    move-result-object v6

    .line 36
    const-string v7, "audience"

    .line 37
    .line 38
    const-string v8, "offline://disabled"

    .line 39
    .line 40
    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 41
    .line 42
    .line 43
    move-result-object v6

    .line 44
    const-string v7, "purpose"

    .line 45
    .line 46
    const-string v8, "core"

    .line 47
    .line 48
    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 49
    .line 50
    .line 51
    move-result-object v6

    .line 52
    const-string v7, "operation"

    .line 53
    .line 54
    invoke-virtual {v6, v7, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 55
    .line 56
    .line 57
    move-result-object v6

    .line 58
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    .line 59
    .line 60
    .line 61
    move-result-object v7

    .line 62
    invoke-virtual {v7}, Ljava/util/UUID;->toString()Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v7

    .line 66
    const-string v8, "request_id"

    .line 67
    .line 68
    invoke-virtual {v6, v8, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 69
    .line 70
    .line 71
    move-result-object v6

    .line 72
    const-string v7, "issued_at"

    .line 73
    .line 74
    invoke-virtual {v6, v7, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 75
    .line 76
    .line 77
    move-result-object v6

    .line 78
    const-wide/32 v7, 0xea60

    .line 79
    .line 80
    .line 81
    add-long/2addr v4, v7

    .line 82
    const-string v7, "expires_at"

    .line 83
    .line 84
    invoke-virtual {v6, v7, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 85
    .line 86
    .line 87
    move-result-object v4

    .line 88
    iget-object v5, p0, Lcom/local/deepseekshell/c;->b:Lcom/local/deepseekshell/t;

    .line 89
    .line 90
    invoke-virtual {v5}, Lcom/local/deepseekshell/t;->b()Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v5

    .line 94
    const-string v6, "device_id"

    .line 95
    .line 96
    invoke-virtual {v4, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 97
    .line 98
    .line 99
    move-result-object v4

    .line 100
    invoke-static {}, Ljava/util/Base64;->getDecoder()Ljava/util/Base64$Decoder;

    .line 101
    .line 102
    .line 103
    move-result-object v5

    .line 104
    invoke-virtual {v5, v1}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    .line 105
    .line 106
    .line 107
    move-result-object v5

    .line 108
    invoke-static {v5}, Lcom/local/deepseekshell/j1;->f([B)Ljava/lang/String;

    .line 109
    .line 110
    .line 111
    move-result-object v5

    .line 112
    const-string v6, "key_hash"

    .line 113
    .line 114
    invoke-virtual {v4, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 115
    .line 116
    .line 117
    move-result-object v4

    .line 118
    const-string v5, "access_hash"

    .line 119
    .line 120
    invoke-static {v3}, Lcom/local/deepseekshell/t;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    move-result-object v6

    .line 124
    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 125
    .line 126
    .line 127
    move-result-object v4

    .line 128
    const-string v5, "request_hash"

    .line 129
    .line 130
    invoke-static {p2}, Lcom/local/deepseekshell/t;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 131
    .line 132
    .line 133
    move-result-object v6

    .line 134
    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 135
    .line 136
    .line 137
    move-result-object v4

    .line 138
    const-string v5, "response_key_hash"

    .line 139
    .line 140
    invoke-virtual {v0}, Lcom/local/deepseekshell/j1;->h()Ljava/lang/String;

    .line 141
    .line 142
    .line 143
    move-result-object v6

    .line 144
    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 145
    .line 146
    .line 147
    move-result-object v4

    .line 148
    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 149
    .line 150
    .line 151
    move-result-object v4

    .line 152
    new-instance v5, Lorg/json/JSONObject;

    .line 153
    .line 154
    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 155
    .line 156
    .line 157
    const-string v6, "access_token"

    .line 158
    .line 159
    invoke-virtual {v5, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 160
    .line 161
    .line 162
    move-result-object v3

    .line 163
    const-string v5, "device_public_key"

    .line 164
    .line 165
    invoke-virtual {v3, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 166
    .line 167
    .line 168
    move-result-object v1

    .line 169
    const-string v3, "response_public_key"

    .line 170
    .line 171
    invoke-virtual {v0}, Lcom/local/deepseekshell/j1;->k()Ljava/lang/String;

    .line 172
    .line 173
    .line 174
    move-result-object v5

    .line 175
    invoke-virtual {v1, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 176
    .line 177
    .line 178
    move-result-object v1

    .line 179
    const-string v3, "statement"

    .line 180
    .line 181
    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 182
    .line 183
    .line 184
    move-result-object v1

    .line 185
    iget-object v3, p0, Lcom/local/deepseekshell/c;->b:Lcom/local/deepseekshell/t;

    .line 186
    .line 187
    invoke-virtual {v3, v4}, Lcom/local/deepseekshell/t;->f(Ljava/lang/String;)Ljava/lang/String;

    .line 188
    .line 189
    .line 190
    move-result-object v3

    .line 191
    const-string v5, "signature"

    .line 192
    .line 193
    invoke-virtual {v1, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 194
    .line 195
    .line 196
    move-result-object v1

    .line 197
    const-string v3, "payload"

    .line 198
    .line 199
    invoke-virtual {v1, v3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 200
    .line 201
    .line 202
    move-result-object p2

    .line 203
    invoke-direct {p0, p3}, Lcom/local/deepseekshell/c;->y(Lcom/local/deepseekshell/c$b;)V

    .line 204
    .line 205
    .line 206
    invoke-interface {p4}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    .line 207
    .line 208
    .line 209
    move-result p3

    .line 210
    if-eqz p3, :cond_0

    .line 211
    .line 212
    iget-object p3, p0, Lcom/local/deepseekshell/c;->c:Lcom/local/deepseekshell/c$c;

    .line 213
    .line 214
    const-string p4, "/v1/core/"

    .line 215
    .line 216
    invoke-static {p4, p1}, Lqt0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 217
    .line 218
    .line 219
    move-result-object p1

    .line 220
    const/4 p4, 0x0

    .line 221
    invoke-interface {p3, p1, p2, p4}, Lcom/local/deepseekshell/c$c;->b(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 222
    .line 223
    .line 224
    move-result-object p1

    .line 225
    :try_start_0
    iget-object p0, p0, Lcom/local/deepseekshell/c;->d:Ljava/lang/String;

    .line 226
    .line 227
    invoke-virtual {v0, p1, v4, p0}, Lcom/local/deepseekshell/j1;->j(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 228
    .line 229
    .line 230
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 231
    return-object p0

    .line 232
    :catch_0
    new-instance p0, Lcom/local/deepseekshell/c$a;

    .line 233
    .line 234
    const-string p1, "core_invalid_response"

    .line 235
    .line 236
    const-string p2, "\u670d\u52a1\u5668\u54cd\u5e94\u6821\u9a8c\u5931\u8d25\uff0c\u672a\u91cd\u65b0\u53d1\u9001\u95ee\u9898"

    .line 237
    .line 238
    invoke-direct {p0, p1, p2, v2}, Lcom/local/deepseekshell/c$a;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 239
    .line 240
    .line 241
    throw p0

    .line 242
    :cond_0
    new-instance p0, Lcom/local/deepseekshell/c$a;

    .line 243
    .line 244
    const-string p1, "core_cancelled"

    .line 245
    .line 246
    const-string p2, "\u5904\u7406\u5df2\u505c\u6b62\uff0c\u672c\u673a\u6570\u636e\u4fdd\u7559"

    .line 247
    .line 248
    invoke-direct {p0, p1, p2, v2}, Lcom/local/deepseekshell/c$a;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 249
    .line 250
    .line 251
    throw p0
.end method

.method private h(Ljava/lang/String;Ljava/lang/String;Lcom/local/deepseekshell/c$b;Ljava/util/function/BooleanSupplier;)Lorg/json/JSONObject;
    .locals 8

    .line 1
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 2
    .line 3
    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    array-length v0, v0

    .line 8
    const/high16 v1, 0x10000

    .line 9
    .line 10
    if-gt v0, v1, :cond_4

    .line 11
    .line 12
    const/4 v0, 0x0

    .line 13
    move v1, v0

    .line 14
    :goto_0
    invoke-interface {p4}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    const-string v3, "\u5904\u7406\u5df2\u505c\u6b62\uff0c\u672c\u673a\u6570\u636e\u4fdd\u7559"

    .line 19
    .line 20
    const-string v4, "core_cancelled"

    .line 21
    .line 22
    if-eqz v2, :cond_3

    .line 23
    .line 24
    invoke-direct {p0, p3}, Lcom/local/deepseekshell/c;->y(Lcom/local/deepseekshell/c$b;)V

    .line 25
    .line 26
    .line 27
    invoke-direct {p0}, Lcom/local/deepseekshell/c;->k()Lcom/local/deepseekshell/c$b;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    :try_start_0
    invoke-direct {p0, p1, p2, v2, p4}, Lcom/local/deepseekshell/c;->g(Ljava/lang/String;Ljava/lang/String;Lcom/local/deepseekshell/c$b;Ljava/util/function/BooleanSupplier;)Lorg/json/JSONObject;

    .line 32
    .line 33
    .line 34
    move-result-object v5
    :try_end_0
    .catch Lcom/local/deepseekshell/c$a; {:try_start_0 .. :try_end_0} :catch_0

    .line 35
    goto :goto_1

    .line 36
    :catch_0
    move-exception v5

    .line 37
    :try_start_1
    iget-object v6, v5, Lcom/local/deepseekshell/c$a;->c:Ljava/lang/String;

    .line 38
    .line 39
    const-string v7, "unauthorized"

    .line 40
    .line 41
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 42
    .line 43
    .line 44
    move-result v6

    .line 45
    if-eqz v6, :cond_1

    .line 46
    .line 47
    invoke-direct {p0, v2}, Lcom/local/deepseekshell/c;->x(Lcom/local/deepseekshell/c$b;)Lcom/local/deepseekshell/c$b;

    .line 48
    .line 49
    .line 50
    move-result-object v2

    .line 51
    invoke-direct {p0, p1, p2, v2, p4}, Lcom/local/deepseekshell/c;->g(Ljava/lang/String;Ljava/lang/String;Lcom/local/deepseekshell/c$b;Ljava/util/function/BooleanSupplier;)Lorg/json/JSONObject;

    .line 52
    .line 53
    .line 54
    move-result-object v5

    .line 55
    :goto_1
    invoke-direct {p0, p3}, Lcom/local/deepseekshell/c;->y(Lcom/local/deepseekshell/c$b;)V

    .line 56
    .line 57
    .line 58
    invoke-interface {p4}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    .line 59
    .line 60
    .line 61
    move-result v6

    .line 62
    if-eqz v6, :cond_0

    .line 63
    .line 64
    return-object v5

    .line 65
    :cond_0
    new-instance v5, Lcom/local/deepseekshell/c$a;

    .line 66
    .line 67
    invoke-direct {v5, v4, v3, v0}, Lcom/local/deepseekshell/c$a;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 68
    .line 69
    .line 70
    throw v5

    .line 71
    :catch_1
    move-exception v3

    .line 72
    goto :goto_2

    .line 73
    :cond_1
    throw v5
    :try_end_1
    .catch Lcom/local/deepseekshell/c$a; {:try_start_1 .. :try_end_1} :catch_1

    .line 74
    :goto_2
    invoke-direct {p0, v2, v3}, Lcom/local/deepseekshell/c;->i(Lcom/local/deepseekshell/c$b;Lcom/local/deepseekshell/c$a;)V

    .line 75
    .line 76
    .line 77
    const-string v2, "core_network"

    .line 78
    .line 79
    iget-object v4, v3, Lcom/local/deepseekshell/c$a;->c:Ljava/lang/String;

    .line 80
    .line 81
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 82
    .line 83
    .line 84
    move-result v2

    .line 85
    if-eqz v2, :cond_2

    .line 86
    .line 87
    const/4 v2, 0x1

    .line 88
    if-ge v1, v2, :cond_2

    .line 89
    .line 90
    add-int/lit8 v1, v1, 0x1

    .line 91
    .line 92
    goto :goto_0

    .line 93
    :cond_2
    throw v3

    .line 94
    :cond_3
    new-instance p0, Lcom/local/deepseekshell/c$a;

    .line 95
    .line 96
    invoke-direct {p0, v4, v3, v0}, Lcom/local/deepseekshell/c$a;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 97
    .line 98
    .line 99
    throw p0

    .line 100
    :cond_4
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 101
    .line 102
    .line 103
    move-result-object p0

    .line 104
    throw p0
.end method

.method private i(Lcom/local/deepseekshell/c$b;Lcom/local/deepseekshell/c$a;)V
    .locals 4

    .line 1
    iget-boolean p2, p2, Lcom/local/deepseekshell/c$a;->j:Z

    .line 2
    .line 3
    if-nez p2, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iget-object p2, p0, Lcom/local/deepseekshell/c;->e:Ljava/lang/Object;

    .line 7
    .line 8
    monitor-enter p2

    .line 9
    :try_start_0
    iget-object v0, p0, Lcom/local/deepseekshell/c;->g:Lorg/json/JSONObject;

    .line 10
    .line 11
    if-eqz v0, :cond_1

    .line 12
    .line 13
    iget-wide v0, p1, Lcom/local/deepseekshell/c$b;->c:J

    .line 14
    .line 15
    iget-wide v2, p0, Lcom/local/deepseekshell/c;->i:J

    .line 16
    .line 17
    cmp-long v0, v0, v2

    .line 18
    .line 19
    if-nez v0, :cond_1

    .line 20
    .line 21
    invoke-virtual {p1}, Lcom/local/deepseekshell/c$b;->a()Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    iget-object v0, p0, Lcom/local/deepseekshell/c;->g:Lorg/json/JSONObject;

    .line 26
    .line 27
    const-string v1, "access_token"

    .line 28
    .line 29
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    move-result p1

    .line 37
    if-eqz p1, :cond_1

    .line 38
    .line 39
    const/4 p1, 0x0

    .line 40
    iput-object p1, p0, Lcom/local/deepseekshell/c;->g:Lorg/json/JSONObject;

    .line 41
    .line 42
    const-string p1, ""

    .line 43
    .line 44
    iput-object p1, p0, Lcom/local/deepseekshell/c;->h:Ljava/lang/String;

    .line 45
    .line 46
    iget-wide v0, p0, Lcom/local/deepseekshell/c;->i:J

    .line 47
    .line 48
    const-wide/16 v2, 0x1

    .line 49
    .line 50
    add-long/2addr v0, v2

    .line 51
    iput-wide v0, p0, Lcom/local/deepseekshell/c;->i:J

    .line 52
    .line 53
    invoke-direct {p0}, Lcom/local/deepseekshell/c;->t()V

    .line 54
    .line 55
    .line 56
    goto :goto_0

    .line 57
    :catchall_0
    move-exception p0

    .line 58
    goto :goto_1

    .line 59
    :cond_1
    :goto_0
    monitor-exit p2

    .line 60
    return-void

    .line 61
    :goto_1
    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 62
    throw p0
.end method

.method private static j(Lcom/local/deepseekshell/c$b;)Z
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/c$b;->a:Lorg/json/JSONObject;

    .line 2
    .line 3
    const-string v1, "access_expires_at"

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    .line 6
    .line 7
    .line 8
    move-result-wide v0

    .line 9
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 10
    .line 11
    .line 12
    move-result-wide v2

    .line 13
    sub-long/2addr v0, v2

    .line 14
    const-wide/32 v2, 0xea60

    .line 15
    .line 16
    .line 17
    cmp-long v0, v0, v2

    .line 18
    .line 19
    if-ltz v0, :cond_0

    .line 20
    .line 21
    iget-object p0, p0, Lcom/local/deepseekshell/c$b;->b:Ljava/lang/String;

    .line 22
    .line 23
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    .line 24
    .line 25
    .line 26
    move-result p0

    .line 27
    if-eqz p0, :cond_0

    .line 28
    .line 29
    const/4 p0, 0x1

    .line 30
    return p0

    .line 31
    :cond_0
    const/4 p0, 0x0

    .line 32
    return p0
.end method

.method private k()Lcom/local/deepseekshell/c$b;
    .locals 3

    .line 1
    invoke-direct {p0}, Lcom/local/deepseekshell/c;->B()Lcom/local/deepseekshell/c$b;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/local/deepseekshell/c;->j(Lcom/local/deepseekshell/c$b;)Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    return-object v0

    .line 12
    :cond_0
    iget-object v1, p0, Lcom/local/deepseekshell/c;->f:Ljava/lang/Object;

    .line 13
    .line 14
    monitor-enter v1

    .line 15
    :try_start_0
    invoke-direct {p0, v0}, Lcom/local/deepseekshell/c;->y(Lcom/local/deepseekshell/c$b;)V

    .line 16
    .line 17
    .line 18
    invoke-direct {p0}, Lcom/local/deepseekshell/c;->B()Lcom/local/deepseekshell/c$b;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    invoke-static {v0}, Lcom/local/deepseekshell/c;->j(Lcom/local/deepseekshell/c$b;)Z

    .line 23
    .line 24
    .line 25
    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 26
    if-nez v2, :cond_1

    .line 27
    .line 28
    :try_start_1
    invoke-direct {p0}, Lcom/local/deepseekshell/c;->w()V
    :try_end_1
    .catch Lcom/local/deepseekshell/c$a; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 29
    .line 30
    .line 31
    goto :goto_0

    .line 32
    :catchall_0
    move-exception p0

    .line 33
    goto :goto_1

    .line 34
    :catch_0
    move-exception v2

    .line 35
    :try_start_2
    invoke-direct {p0, v0, v2}, Lcom/local/deepseekshell/c;->i(Lcom/local/deepseekshell/c$b;Lcom/local/deepseekshell/c$a;)V

    .line 36
    .line 37
    .line 38
    throw v2

    .line 39
    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/local/deepseekshell/c;->B()Lcom/local/deepseekshell/c$b;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    monitor-exit v1

    .line 44
    return-object p0

    .line 45
    :goto_1
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 46
    throw p0
.end method

.method public static m(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 21

    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u79bb\u7ebf\u7248\u5df2\u79fb\u9664 Shell \u6388\u6743\u670d\u52a1"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    const-string v2, "application/json"

    .line 6
    .line 7
    const-string v3, "error"

    .line 8
    .line 9
    const-string v4, "\u6bcf 3 \u5929\u53ef\u6362\u673a\u4e00\u6b21\uff0c\u4e0b\u6b21\u53ef\u7528\uff1a"

    .line 10
    .line 11
    const-string v5, "\u65b0\u8bbe\u5907\u6216\u91cd\u88c5\u6062\u590d\u9700\u7ba1\u7406\u5458\u786e\u8ba4\uff0c\u8bf7\u8054\u7cfb\u7ba1\u7406\u5458\u540e\u91cd\u65b0\u767b\u5f55\n\u7533\u8bf7\u7f16\u53f7\uff1a"

    .line 12
    .line 13
    const-string v6, "Bearer "

    .line 14
    .line 15
    const-string v7, "/v1/core/"

    .line 16
    .line 17
    invoke-virtual {v0, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 18
    .line 19
    .line 20
    move-result v7

    .line 21
    const/16 v8, 0x9

    .line 22
    .line 23
    const/4 v9, 0x0

    .line 24
    const/4 v10, 0x1

    .line 25
    if-eqz v7, :cond_0

    .line 26
    .line 27
    invoke-virtual {v0, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v7

    .line 31
    invoke-static {v7}, Lcom/local/deepseekshell/s;->k(Ljava/lang/String;)Z

    .line 32
    .line 33
    .line 34
    move-result v7

    .line 35
    if-eqz v7, :cond_0

    .line 36
    .line 37
    move v7, v10

    .line 38
    goto :goto_0

    .line 39
    :cond_0
    move v7, v9

    .line 40
    :goto_0
    if-nez v7, :cond_4

    .line 41
    .line 42
    const-string v18, "/v1/resources/resolve"

    .line 43
    .line 44
    const-string v19, "/v1/resources/events"

    .line 45
    .line 46
    const-string v11, "/v1/auth/challenge"

    .line 47
    .line 48
    const-string v12, "/v1/auth/register"

    .line 49
    .line 50
    const-string v13, "/v1/auth/login"

    .line 51
    .line 52
    const-string v14, "/v1/auth/session"

    .line 53
    .line 54
    const-string v15, "/v1/auth/refresh"

    .line 55
    .line 56
    const-string v16, "/v1/auth/logout"

    .line 57
    .line 58
    const-string v17, "/v1/resources/catalog"

    .line 59
    .line 60
    filled-new-array/range {v11 .. v19}, [Ljava/lang/Object;

    .line 61
    .line 62
    .line 63
    move-result-object v11

    .line 64
    new-instance v12, Ljava/util/HashSet;

    .line 65
    .line 66
    invoke-direct {v12, v8}, Ljava/util/HashSet;-><init>(I)V

    .line 67
    .line 68
    .line 69
    move v13, v9

    .line 70
    :goto_1
    const/4 v14, 0x0

    .line 71
    if-ge v13, v8, :cond_2

    .line 72
    .line 73
    aget-object v15, v11, v13

    .line 74
    .line 75
    invoke-static {v15}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    invoke-virtual {v12, v15}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 79
    .line 80
    .line 81
    move-result v16

    .line 82
    if-eqz v16, :cond_1

    .line 83
    .line 84
    add-int/lit8 v13, v13, 0x1

    .line 85
    .line 86
    goto :goto_1

    .line 87
    :cond_1
    const-string v0, "duplicate element: "

    .line 88
    .line 89
    invoke-static {v15, v0}, Lqt0;->i(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    .line 94
    .line 95
    .line 96
    return-object v14

    .line 97
    :cond_2
    invoke-static {v12}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    .line 98
    .line 99
    .line 100
    move-result-object v11

    .line 101
    invoke-interface {v11, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 102
    .line 103
    .line 104
    move-result v11

    .line 105
    if-eqz v11, :cond_3

    .line 106
    .line 107
    goto :goto_2

    .line 108
    :cond_3
    const-string v0, "\u8d26\u53f7\u63a5\u53e3\u65e0\u6548"

    .line 109
    .line 110
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 111
    .line 112
    .line 113
    return-object v14

    .line 114
    :cond_4
    :goto_2
    new-instance v11, Ljava/net/URL;

    .line 115
    .line 116
    const-string v12, "offline://disabled"

    .line 117
    .line 118
    invoke-virtual {v12, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 119
    .line 120
    .line 121
    move-result-object v0

    .line 122
    invoke-direct {v11, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 123
    .line 124
    .line 125
    invoke-virtual {v11}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    .line 126
    .line 127
    .line 128
    move-result-object v0

    .line 129
    move-object v11, v0

    .line 130
    check-cast v11, Ljava/net/HttpURLConnection;

    .line 131
    .line 132
    :try_start_0
    invoke-virtual {v11, v9}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 133
    .line 134
    .line 135
    invoke-virtual {v11, v9}, Ljava/net/URLConnection;->setUseCaches(Z)V

    .line 136
    .line 137
    .line 138
    const/16 v0, 0x1f40

    .line 139
    .line 140
    invoke-virtual {v11, v0}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    .line 141
    .line 142
    .line 143
    const/16 v0, 0x2ee0

    .line 144
    .line 145
    invoke-virtual {v11, v0}, Ljava/net/URLConnection;->setReadTimeout(I)V

    .line 146
    .line 147
    .line 148
    const-string v0, "POST"

    .line 149
    .line 150
    invoke-virtual {v11, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 151
    .line 152
    .line 153
    const-string v0, "Content-Type"

    .line 154
    .line 155
    invoke-virtual {v11, v0, v2}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 156
    .line 157
    .line 158
    const-string v0, "Accept"

    .line 159
    .line 160
    invoke-virtual {v11, v0, v2}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    .line 162
    .line 163
    if-eqz v1, :cond_5

    .line 164
    .line 165
    const-string v0, "Authorization"

    .line 166
    .line 167
    invoke-virtual {v6, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 168
    .line 169
    .line 170
    move-result-object v1

    .line 171
    invoke-virtual {v11, v0, v1}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 172
    .line 173
    .line 174
    goto :goto_3

    .line 175
    :catchall_0
    move-exception v0

    .line 176
    goto/16 :goto_c

    .line 177
    .line 178
    :catch_0
    move/from16 v17, v9

    .line 179
    .line 180
    goto/16 :goto_a

    .line 181
    .line 182
    :catch_1
    move-exception v0

    .line 183
    goto/16 :goto_b

    .line 184
    .line 185
    :cond_5
    :goto_3
    invoke-virtual/range {p1 .. p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 186
    .line 187
    .line 188
    move-result-object v0

    .line 189
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 190
    .line 191
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 192
    .line 193
    .line 194
    move-result-object v0

    .line 195
    invoke-virtual {v11, v10}, Ljava/net/URLConnection;->setDoOutput(Z)V

    .line 196
    .line 197
    .line 198
    array-length v1, v0

    .line 199
    invoke-virtual {v11, v1}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 200
    .line 201
    .line 202
    invoke-virtual {v11}, Ljava/net/URLConnection;->getOutputStream()Ljava/io/OutputStream;

    .line 203
    .line 204
    .line 205
    move-result-object v1
    :try_end_0
    .catch Lcom/local/deepseekshell/c$a; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 206
    :try_start_1
    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 207
    .line 208
    .line 209
    :try_start_2
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 210
    .line 211
    .line 212
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->getResponseCode()I

    .line 213
    .line 214
    .line 215
    move-result v0

    .line 216
    const/16 v1, 0x12c

    .line 217
    .line 218
    const/16 v2, 0xc8

    .line 219
    .line 220
    if-lt v0, v2, :cond_6

    .line 221
    .line 222
    if-ge v0, v1, :cond_6

    .line 223
    .line 224
    invoke-virtual {v11}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    .line 225
    .line 226
    .line 227
    move-result-object v6

    .line 228
    goto :goto_4

    .line 229
    :cond_6
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    .line 230
    .line 231
    .line 232
    move-result-object v6

    .line 233
    :goto_4
    if-eqz v7, :cond_7

    .line 234
    .line 235
    if-lt v0, v2, :cond_7

    .line 236
    .line 237
    if-ge v0, v1, :cond_7

    .line 238
    .line 239
    const/high16 v12, 0x800000

    .line 240
    .line 241
    goto :goto_5

    .line 242
    :cond_7
    const/high16 v12, 0x60000

    .line 243
    .line 244
    :goto_5
    invoke-static {v6, v12}, Lcom/local/deepseekshell/c;->v(Ljava/io/InputStream;I)Ljava/lang/String;

    .line 245
    .line 246
    .line 247
    move-result-object v6
    :try_end_2
    .catch Lcom/local/deepseekshell/c$a; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 248
    :try_start_3
    new-instance v12, Lorg/json/JSONObject;

    .line 249
    .line 250
    invoke-direct {v12, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 251
    .line 252
    .line 253
    if-lt v0, v2, :cond_9

    .line 254
    .line 255
    if-lt v0, v1, :cond_8

    .line 256
    .line 257
    goto :goto_6

    .line 258
    :cond_8
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 259
    .line 260
    .line 261
    return-object v12

    .line 262
    :cond_9
    :goto_6
    :try_start_4
    invoke-virtual {v12, v3}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 263
    .line 264
    .line 265
    move-result-object v1

    .line 266
    instance-of v1, v1, Ljava/lang/String;

    .line 267
    .line 268
    if-eqz v1, :cond_a

    .line 269
    .line 270
    invoke-virtual {v12, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 271
    .line 272
    .line 273
    move-result-object v1

    .line 274
    goto :goto_7

    .line 275
    :cond_a
    invoke-virtual {v12, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 276
    .line 277
    .line 278
    move-result-object v1

    .line 279
    if-nez v1, :cond_b

    .line 280
    .line 281
    const-string v1, "unknown"

    .line 282
    .line 283
    goto :goto_7

    .line 284
    :cond_b
    invoke-virtual {v12, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 285
    .line 286
    .line 287
    move-result-object v1

    .line 288
    const-string v2, "code"

    .line 289
    .line 290
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 291
    .line 292
    .line 293
    move-result-object v1

    .line 294
    :goto_7
    const-string v2, "account_disabled"

    .line 295
    .line 296
    const-string v3, "\u8d26\u53f7\u5df2\u505c\u7528\uff0c\u8bf7\u8054\u7cfb\u7ba1\u7406\u5458"

    .line 297
    .line 298
    new-instance v6, Ljava/util/AbstractMap$SimpleImmutableEntry;

    .line 299
    .line 300
    invoke-direct {v6, v2, v3}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 301
    .line 302
    .line 303
    const-string v2, "license_expired"

    .line 304
    .line 305
    const-string v3, "\u8d26\u53f7\u6388\u6743\u5df2\u5230\u671f\uff0c\u8bf7\u8054\u7cfb\u7ba1\u7406\u5458\u7eed\u671f"

    .line 306
    .line 307
    new-instance v13, Ljava/util/AbstractMap$SimpleImmutableEntry;

    .line 308
    .line 309
    invoke-direct {v13, v2, v3}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 310
    .line 311
    .line 312
    const-string v2, "device_revoked"

    .line 313
    .line 314
    const-string v3, "\u6b64\u8bbe\u5907\u5df2\u88ab\u7981\u7528\u6216\u89e3\u7ed1\uff0c\u8bf7\u8054\u7cfb\u7ba1\u7406\u5458"

    .line 315
    .line 316
    new-instance v14, Ljava/util/AbstractMap$SimpleImmutableEntry;

    .line 317
    .line 318
    invoke-direct {v14, v2, v3}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 319
    .line 320
    .line 321
    const-string v2, "device_limit"

    .line 322
    .line 323
    const-string v3, "\u8bbe\u5907\u6570\u91cf\u5df2\u8fbe\u5230\u4e0a\u9650\uff0c\u8bf7\u5148\u5728\u540e\u53f0\u89e3\u7ed1\u65e7\u8bbe\u5907"

    .line 324
    .line 325
    new-instance v15, Ljava/util/AbstractMap$SimpleImmutableEntry;

    .line 326
    .line 327
    invoke-direct {v15, v2, v3}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 328
    .line 329
    .line 330
    const-string v2, "device_recovery_unavailable"

    .line 331
    .line 332
    const-string v3, "\u65e7\u8bbe\u5907\u672a\u767b\u8bb0\u6062\u590d\u4fe1\u606f\uff0c\u8bf7\u7ba1\u7406\u5458\u89e3\u7ed1\u65e7\u8bb0\u5f55"

    .line 333
    .line 334
    move/from16 v16, v8

    .line 335
    .line 336
    new-instance v8, Ljava/util/AbstractMap$SimpleImmutableEntry;

    .line 337
    .line 338
    invoke-direct {v8, v2, v3}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 339
    .line 340
    .line 341
    const-string v2, "unauthorized"

    .line 342
    .line 343
    const-string v3, "\u8d26\u53f7\u6216\u5bc6\u7801\u4e0d\u6b63\u786e\uff0c\u6216\u767b\u5f55\u5df2\u8fc7\u671f"
    :try_end_4
    .catch Lcom/local/deepseekshell/c$a; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 344
    .line 345
    move/from16 v17, v9

    .line 346
    .line 347
    :try_start_5
    new-instance v9, Ljava/util/AbstractMap$SimpleImmutableEntry;

    .line 348
    .line 349
    invoke-direct {v9, v2, v3}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 350
    .line 351
    .line 352
    const-string v2, "username_taken"

    .line 353
    .line 354
    const-string v3, "\u8be5\u8d26\u53f7\u540d\u79f0\u5df2\u88ab\u4f7f\u7528"

    .line 355
    .line 356
    move/from16 v18, v10

    .line 357
    .line 358
    new-instance v10, Ljava/util/AbstractMap$SimpleImmutableEntry;

    .line 359
    .line 360
    invoke-direct {v10, v2, v3}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 361
    .line 362
    .line 363
    const-string v2, "invalid_invitation"

    .line 364
    .line 365
    const-string v3, "\u9080\u8bf7\u7801\u65e0\u6548\u3001\u8fc7\u671f\u6216\u5df2\u7528\u5c3d"

    .line 366
    .line 367
    move-object/from16 p0, v6

    .line 368
    .line 369
    new-instance v6, Ljava/util/AbstractMap$SimpleImmutableEntry;

    .line 370
    .line 371
    invoke-direct {v6, v2, v3}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 372
    .line 373
    .line 374
    const-string v2, "rate_limited"

    .line 375
    .line 376
    const-string v3, "\u64cd\u4f5c\u9891\u7e41\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    .line 377
    .line 378
    move-object/from16 p1, v6

    .line 379
    .line 380
    new-instance v6, Ljava/util/AbstractMap$SimpleImmutableEntry;

    .line 381
    .line 382
    invoke-direct {v6, v2, v3}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 383
    .line 384
    .line 385
    const-string v2, "invalid_challenge"

    .line 386
    .line 387
    const-string v3, "\u8bbe\u5907\u9a8c\u8bc1\u5df2\u8fc7\u671f\uff0c\u8bf7\u91cd\u65b0\u64cd\u4f5c"

    .line 388
    .line 389
    move-object/from16 p2, v6

    .line 390
    .line 391
    new-instance v6, Ljava/util/AbstractMap$SimpleImmutableEntry;

    .line 392
    .line 393
    invoke-direct {v6, v2, v3}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 394
    .line 395
    .line 396
    const-string v2, "refresh_reused"

    .line 397
    .line 398
    const-string v3, "\u767b\u5f55\u5df2\u5931\u6548\uff0c\u8bf7\u91cd\u65b0\u767b\u5f55"

    .line 399
    .line 400
    move-object/from16 v19, v6

    .line 401
    .line 402
    new-instance v6, Ljava/util/AbstractMap$SimpleImmutableEntry;

    .line 403
    .line 404
    invoke-direct {v6, v2, v3}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 405
    .line 406
    .line 407
    const-string v2, "session_revoked"

    .line 408
    .line 409
    const-string v3, "\u767b\u5f55\u5df2\u64a4\u9500\uff0c\u8bf7\u91cd\u65b0\u767b\u5f55"

    .line 410
    .line 411
    move-object/from16 v20, v6

    .line 412
    .line 413
    new-instance v6, Ljava/util/AbstractMap$SimpleImmutableEntry;

    .line 414
    .line 415
    invoke-direct {v6, v2, v3}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 416
    .line 417
    .line 418
    const/16 v2, 0xc

    .line 419
    .line 420
    new-array v2, v2, [Ljava/util/Map$Entry;

    .line 421
    .line 422
    aput-object p0, v2, v17

    .line 423
    .line 424
    aput-object v13, v2, v18

    .line 425
    .line 426
    const/4 v3, 0x2

    .line 427
    aput-object v14, v2, v3

    .line 428
    .line 429
    const/4 v3, 0x3

    .line 430
    aput-object v15, v2, v3

    .line 431
    .line 432
    const/4 v13, 0x4

    .line 433
    aput-object v8, v2, v13

    .line 434
    .line 435
    const/4 v8, 0x5

    .line 436
    aput-object v9, v2, v8

    .line 437
    .line 438
    const/4 v8, 0x6

    .line 439
    aput-object v10, v2, v8

    .line 440
    .line 441
    const/4 v8, 0x7

    .line 442
    aput-object p1, v2, v8

    .line 443
    .line 444
    const/16 v8, 0x8

    .line 445
    .line 446
    aput-object p2, v2, v8

    .line 447
    .line 448
    aput-object v19, v2, v16

    .line 449
    .line 450
    const/16 v8, 0xa

    .line 451
    .line 452
    aput-object v20, v2, v8

    .line 453
    .line 454
    const/16 v8, 0xb

    .line 455
    .line 456
    aput-object v6, v2, v8

    .line 457
    .line 458
    invoke-static {v2}, Lqt0;->q([Ljava/util/Map$Entry;)Ljava/util/Map;

    .line 459
    .line 460
    .line 461
    move-result-object v2

    .line 462
    const/16 v6, 0x1f4

    .line 463
    .line 464
    if-lt v0, v6, :cond_c

    .line 465
    .line 466
    const-string v0, "\u8d26\u53f7\u670d\u52a1\u6682\u4e0d\u53ef\u7528\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    .line 467
    .line 468
    goto :goto_8

    .line 469
    :cond_c
    const-string v0, "\u8d26\u53f7\u9a8c\u8bc1\u5931\u8d25\uff0c\u8bf7\u68c0\u67e5\u8f93\u5165\u6216\u91cd\u65b0\u767b\u5f55"

    .line 470
    .line 471
    :goto_8
    invoke-interface {v2, v1, v0}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 472
    .line 473
    .line 474
    move-result-object v0

    .line 475
    check-cast v0, Ljava/lang/String;

    .line 476
    .line 477
    const-string v2, "prompt_unavailable"

    .line 478
    .line 479
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 480
    .line 481
    .line 482
    move-result v2

    .line 483
    if-eqz v2, :cond_d

    .line 484
    .line 485
    const-string v0, "\u6a21\u677f\u5df2\u4e0b\u67b6\u6216\u5220\u9664\uff0c\u8bf7\u5237\u65b0\u6a21\u677f\u5217\u8868"

    .line 486
    .line 487
    :cond_d
    const-string v2, "invalid_prompt_selection"

    .line 488
    .line 489
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 490
    .line 491
    .line 492
    move-result v2

    .line 493
    if-eqz v2, :cond_e

    .line 494
    .line 495
    const-string v0, "\u8bf7\u9009\u62e9\u4e00\u4e2a\u6709\u6548\u6a21\u677f"

    .line 496
    .line 497
    :cond_e
    const-string v2, "client_update_required"

    .line 498
    .line 499
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 500
    .line 501
    .line 502
    move-result v2

    .line 503
    if-eqz v2, :cond_f

    .line 504
    .line 505
    const-string v0, "\u8bf7\u66f4\u65b0 App \u540e\u83b7\u53d6\u6a21\u677f"

    .line 506
    .line 507
    :cond_f
    const-string v2, "weak_password"

    .line 508
    .line 509
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 510
    .line 511
    .line 512
    move-result v2

    .line 513
    if-eqz v2, :cond_10

    .line 514
    .line 515
    const-string v0, "\u65b0\u5bc6\u7801\u81f3\u5c11 15 \u4e2a\u5b57\u7b26\uff0c\u8bf7\u52ff\u4f7f\u7528\u8fde\u7eed\u6570\u5b57\u3001\u91cd\u590d\u5b57\u7b26\u3001\u5e38\u89c1\u5bc6\u7801\u6216\u8d26\u53f7\u540d"

    .line 516
    .line 517
    :cond_10
    const-string v2, "login_backoff"

    .line 518
    .line 519
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 520
    .line 521
    .line 522
    move-result v2

    .line 523
    if-eqz v2, :cond_11

    .line 524
    .line 525
    const-string v0, "\u8be5\u8d26\u53f7\u5c1d\u8bd5\u8fc7\u4e8e\u9891\u7e41\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    .line 526
    .line 527
    :cond_11
    const-string v2, "device_approval_required"

    .line 528
    .line 529
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 530
    .line 531
    .line 532
    move-result v2
    :try_end_5
    .catch Lcom/local/deepseekshell/c$a; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_4
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 533
    const-string v6, "message"

    .line 534
    .line 535
    if-eqz v2, :cond_12

    .line 536
    .line 537
    :try_start_6
    const-string v0, "\u65b0\u8bbe\u5907\u6216\u91cd\u88c5\u6062\u590d\u9700\u7ba1\u7406\u5458\u786e\u8ba4\uff0c\u8bf7\u8054\u7cfb\u7ba1\u7406\u5458\u540e\u91cd\u65b0\u767b\u5f55"

    .line 538
    .line 539
    invoke-virtual {v12, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 540
    .line 541
    .line 542
    move-result-object v2

    .line 543
    const-string v8, "\u7533\u8bf7\u7f16\u53f7\uff1a([a-f0-9]{8})"

    .line 544
    .line 545
    invoke-static {v8}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 546
    .line 547
    .line 548
    move-result-object v8

    .line 549
    invoke-virtual {v8, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 550
    .line 551
    .line 552
    move-result-object v2

    .line 553
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    .line 554
    .line 555
    .line 556
    move-result v8

    .line 557
    if-eqz v8, :cond_12

    .line 558
    .line 559
    new-instance v0, Ljava/lang/StringBuilder;

    .line 560
    .line 561
    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 562
    .line 563
    .line 564
    move/from16 v5, v18

    .line 565
    .line 566
    invoke-virtual {v2, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 567
    .line 568
    .line 569
    move-result-object v2

    .line 570
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 571
    .line 572
    .line 573
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 574
    .line 575
    .line 576
    move-result-object v0

    .line 577
    :cond_12
    const-string v2, "device_transfer_cooldown"

    .line 578
    .line 579
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 580
    .line 581
    .line 582
    move-result v2

    .line 583
    if-eqz v2, :cond_13

    .line 584
    .line 585
    const-string v0, "\u6362\u673a\u6bcf 3 \u5929\u4e00\u6b21\uff0c\u8bf7\u7a0d\u540e\u518d\u8bd5"

    .line 586
    .line 587
    invoke-virtual {v12, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 588
    .line 589
    .line 590
    move-result-object v2

    .line 591
    const v5, 0xff1a

    .line 592
    .line 593
    .line 594
    invoke-virtual {v2, v5}, Ljava/lang/String;->indexOf(I)I

    .line 595
    .line 596
    .line 597
    move-result v5
    :try_end_6
    .catch Lcom/local/deepseekshell/c$a; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_4
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 598
    if-ltz v5, :cond_13

    .line 599
    .line 600
    const/16 v18, 0x1

    .line 601
    .line 602
    add-int/lit8 v5, v5, 0x1

    .line 603
    .line 604
    :try_start_7
    invoke-virtual {v2, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 605
    .line 606
    .line 607
    move-result-object v2

    .line 608
    invoke-static {v2}, Ljava/time/Instant;->parse(Ljava/lang/CharSequence;)Ljava/time/Instant;

    .line 609
    .line 610
    .line 611
    move-result-object v2

    .line 612
    invoke-virtual {v2}, Ljava/time/Instant;->toEpochMilli()J

    .line 613
    .line 614
    .line 615
    move-result-wide v5

    .line 616
    new-instance v2, Ljava/lang/StringBuilder;

    .line 617
    .line 618
    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 619
    .line 620
    .line 621
    invoke-static {v3, v3}, Ljava/text/DateFormat;->getDateTimeInstance(II)Ljava/text/DateFormat;

    .line 622
    .line 623
    .line 624
    move-result-object v3

    .line 625
    new-instance v4, Ljava/util/Date;

    .line 626
    .line 627
    invoke-direct {v4, v5, v6}, Ljava/util/Date;-><init>(J)V

    .line 628
    .line 629
    .line 630
    invoke-virtual {v3, v4}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    .line 631
    .line 632
    .line 633
    move-result-object v3

    .line 634
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 635
    .line 636
    .line 637
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 638
    .line 639
    .line 640
    move-result-object v0
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 641
    :catch_2
    :cond_13
    :try_start_8
    const-string v2, "core_busy"

    .line 642
    .line 643
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 644
    .line 645
    .line 646
    move-result v2

    .line 647
    if-nez v2, :cond_14

    .line 648
    .line 649
    const-string v2, "core_unavailable"

    .line 650
    .line 651
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 652
    .line 653
    .line 654
    move-result v2

    .line 655
    if-eqz v2, :cond_15

    .line 656
    .line 657
    :cond_14
    const-string v0, "\u6838\u5fc3\u670d\u52a1\u6682\u65f6\u7e41\u5fd9\uff0c\u5df2\u6536\u5230\u5185\u5bb9\u4fdd\u7559\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    .line 658
    .line 659
    :cond_15
    const-string v2, "core_session_missing"

    .line 660
    .line 661
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 662
    .line 663
    .line 664
    move-result v2

    .line 665
    if-eqz v2, :cond_16

    .line 666
    .line 667
    const-string v0, "\u5904\u7406\u4f1a\u8bdd\u5df2\u7ed3\u675f\uff0c\u8bf7\u5237\u65b0\u67e5\u770b\u5df2\u4fdd\u5b58\u5185\u5bb9\uff1b\u672a\u91cd\u65b0\u53d1\u9001\u95ee\u9898"

    .line 668
    .line 669
    :cond_16
    const-string v2, "core_checkpoint_invalid"

    .line 670
    .line 671
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 672
    .line 673
    .line 674
    move-result v2

    .line 675
    if-eqz v2, :cond_17

    .line 676
    .line 677
    const-string v0, "\u6062\u590d\u72b6\u6001\u5df2\u8fc7\u671f\u6216\u6821\u9a8c\u5931\u8d25\uff0c\u8bf7\u6838\u5bf9\u5b98\u7f51\u5386\u53f2\uff1b\u672a\u91cd\u65b0\u53d1\u9001\u95ee\u9898"

    .line 678
    .line 679
    :cond_17
    const-string v2, "core_sequence_conflict"

    .line 680
    .line 681
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 682
    .line 683
    .line 684
    move-result v2

    .line 685
    if-nez v2, :cond_18

    .line 686
    .line 687
    const-string v2, "core_cancelled"

    .line 688
    .line 689
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 690
    .line 691
    .line 692
    move-result v2

    .line 693
    if-eqz v2, :cond_19

    .line 694
    .line 695
    :cond_18
    const-string v0, "\u5904\u7406\u72b6\u6001\u5df2\u53d8\u5316\uff0c\u8bf7\u5237\u65b0\u67e5\u770b\uff1b\u672a\u91cd\u65b0\u53d1\u9001\u95ee\u9898"

    .line 696
    .line 697
    :cond_19
    const-string v2, "invalid_core_proof"

    .line 698
    .line 699
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 700
    .line 701
    .line 702
    move-result v2

    .line 703
    if-nez v2, :cond_1a

    .line 704
    .line 705
    const-string v2, "core_replay"

    .line 706
    .line 707
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 708
    .line 709
    .line 710
    move-result v2

    .line 711
    if-eqz v2, :cond_1b

    .line 712
    .line 713
    :cond_1a
    const-string v0, "\u6838\u5fc3\u8bf7\u6c42\u9a8c\u8bc1\u5931\u8d25\uff0c\u8bf7\u786e\u8ba4\u7cfb\u7edf\u65f6\u95f4\u6b63\u786e\u540e\u91cd\u8bd5"

    .line 714
    .line 715
    :cond_1b
    const-string v2, "invalid_core_input"

    .line 716
    .line 717
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 718
    .line 719
    .line 720
    move-result v2

    .line 721
    if-nez v2, :cond_1c

    .line 722
    .line 723
    const-string v2, "core_limit"

    .line 724
    .line 725
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 726
    .line 727
    .line 728
    move-result v2

    .line 729
    if-eqz v2, :cond_1d

    .line 730
    .line 731
    :cond_1c
    const-string v0, "\u56de\u590d\u8d85\u51fa\u5904\u7406\u8303\u56f4\uff0c\u5df2\u6536\u5230\u5185\u5bb9\u4fdd\u7559"

    .line 732
    .line 733
    :cond_1d
    new-instance v2, Lcom/local/deepseekshell/c$a;

    .line 734
    .line 735
    invoke-static {}, Lqt0;->r()Ljava/util/Set;

    .line 736
    .line 737
    .line 738
    move-result-object v3

    .line 739
    invoke-interface {v3, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 740
    .line 741
    .line 742
    move-result v3

    .line 743
    invoke-direct {v2, v1, v0, v3}, Lcom/local/deepseekshell/c$a;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 744
    .line 745
    .line 746
    throw v2

    .line 747
    :catch_3
    move/from16 v17, v9

    .line 748
    .line 749
    new-instance v0, Ljava/io/IOException;

    .line 750
    .line 751
    const-string v1, "\u8d26\u53f7\u670d\u52a1\u54cd\u5e94\u5f02\u5e38\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    .line 752
    .line 753
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 754
    .line 755
    .line 756
    throw v0
    :try_end_8
    .catch Lcom/local/deepseekshell/c$a; {:try_start_8 .. :try_end_8} :catch_1
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_4
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 757
    :catchall_1
    move-exception v0

    .line 758
    move/from16 v17, v9

    .line 759
    .line 760
    move-object v2, v0

    .line 761
    if-eqz v1, :cond_1e

    .line 762
    .line 763
    :try_start_9
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 764
    .line 765
    .line 766
    goto :goto_9

    .line 767
    :catchall_2
    move-exception v0

    .line 768
    :try_start_a
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 769
    .line 770
    .line 771
    :cond_1e
    :goto_9
    throw v2
    :try_end_a
    .catch Lcom/local/deepseekshell/c$a; {:try_start_a .. :try_end_a} :catch_1
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_4
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 772
    :catch_4
    :goto_a
    if-eqz v7, :cond_1f

    .line 773
    .line 774
    :try_start_b
    new-instance v0, Lcom/local/deepseekshell/c$a;

    .line 775
    .line 776
    const-string v1, "core_network"

    .line 777
    .line 778
    const-string v2, "\u6838\u5fc3\u670d\u52a1\u8fde\u63a5\u4e2d\u65ad\uff0c\u5df2\u6536\u5230\u5185\u5bb9\u4fdd\u7559\uff1b\u672a\u91cd\u65b0\u53d1\u9001\u95ee\u9898"

    .line 779
    .line 780
    move/from16 v3, v17

    .line 781
    .line 782
    invoke-direct {v0, v1, v2, v3}, Lcom/local/deepseekshell/c$a;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 783
    .line 784
    .line 785
    throw v0

    .line 786
    :cond_1f
    new-instance v0, Ljava/io/IOException;

    .line 787
    .line 788
    const-string v1, "\u8d26\u53f7\u670d\u52a1\u8fde\u63a5\u5931\u8d25\uff0c\u8bf7\u68c0\u67e5\u7f51\u7edc\u540e\u91cd\u8bd5\uff1b\u672a\u5220\u9664\u672c\u673a\u804a\u5929"

    .line 789
    .line 790
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 791
    .line 792
    .line 793
    throw v0

    .line 794
    :goto_b
    throw v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 795
    :goto_c
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 796
    .line 797
    .line 798
    throw v0
.end method

.method private static synthetic n()Z
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    return v0
.end method

.method private static synthetic o()Z
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    return v0
.end method

.method private t()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/c;->a:Lcom/local/deepseekshell/n1;

    .line 2
    .line 3
    new-instance v1, Lorg/json/JSONObject;

    .line 4
    .line 5
    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 6
    .line 7
    .line 8
    iget-object v2, p0, Lcom/local/deepseekshell/c;->g:Lorg/json/JSONObject;

    .line 9
    .line 10
    if-nez v2, :cond_0

    .line 11
    .line 12
    sget-object v2, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    .line 13
    .line 14
    :cond_0
    const-string v3, "session"

    .line 15
    .line 16
    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    const-string v2, "pendingRefresh"

    .line 21
    .line 22
    iget-object p0, p0, Lcom/local/deepseekshell/c;->h:Ljava/lang/String;

    .line 23
    .line 24
    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    const-string v1, "account-session"

    .line 33
    .line 34
    invoke-virtual {v0, v1, p0}, Lcom/local/deepseekshell/n1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    return-void
.end method

.method private u(Ljava/lang/String;Lorg/json/JSONObject;Z)Lorg/json/JSONObject;
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/c;->b:Lcom/local/deepseekshell/t;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/local/deepseekshell/t;->b()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object v1, p0, Lcom/local/deepseekshell/c;->b:Lcom/local/deepseekshell/t;

    .line 8
    .line 9
    invoke-virtual {v1, p3}, Lcom/local/deepseekshell/t;->d(Z)Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object p3

    .line 13
    new-instance v1, Lorg/json/JSONObject;

    .line 14
    .line 15
    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 16
    .line 17
    .line 18
    const-string v2, "purpose"

    .line 19
    .line 20
    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    const-string v2, "device_id"

    .line 25
    .line 26
    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    const-string v3, "device_public_key"

    .line 31
    .line 32
    invoke-virtual {v1, v3, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    const-string v4, "login"

    .line 37
    .line 38
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 39
    .line 40
    .line 41
    move-result v4

    .line 42
    if-nez v4, :cond_3

    .line 43
    .line 44
    const-string v4, "register"

    .line 45
    .line 46
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 47
    .line 48
    .line 49
    move-result v4

    .line 50
    if-eqz v4, :cond_0

    .line 51
    .line 52
    goto :goto_1

    .line 53
    :cond_0
    const-string v4, "refresh"

    .line 54
    .line 55
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 56
    .line 57
    .line 58
    move-result v5

    .line 59
    const-string v6, "access_token"

    .line 60
    .line 61
    const-string v7, "refresh_token"

    .line 62
    .line 63
    if-eqz v5, :cond_1

    .line 64
    .line 65
    move-object v5, v7

    .line 66
    goto :goto_0

    .line 67
    :cond_1
    move-object v5, v6

    .line 68
    :goto_0
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 69
    .line 70
    .line 71
    move-result v4

    .line 72
    if-eqz v4, :cond_2

    .line 73
    .line 74
    move-object v6, v7

    .line 75
    :cond_2
    invoke-virtual {p2, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object v4

    .line 79
    invoke-virtual {v1, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 80
    .line 81
    .line 82
    move-result-object v4

    .line 83
    const-string v5, "request_id"

    .line 84
    .line 85
    invoke-virtual {p2, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object v6

    .line 89
    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 90
    .line 91
    .line 92
    goto :goto_2

    .line 93
    :cond_3
    :goto_1
    const-string v4, "username"

    .line 94
    .line 95
    invoke-virtual {p2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object v5

    .line 99
    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 100
    .line 101
    .line 102
    :goto_2
    const-string v4, "replace_device"

    .line 103
    .line 104
    invoke-virtual {p2, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    .line 105
    .line 106
    .line 107
    move-result v5

    .line 108
    const/4 v6, 0x1

    .line 109
    if-eqz v5, :cond_4

    .line 110
    .line 111
    invoke-virtual {v1, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 112
    .line 113
    .line 114
    :cond_4
    iget-object v5, p0, Lcom/local/deepseekshell/c;->c:Lcom/local/deepseekshell/c$c;

    .line 115
    .line 116
    const-string v7, "/v1/auth/challenge"

    .line 117
    .line 118
    const/4 v8, 0x0

    .line 119
    invoke-interface {v5, v7, v1, v8}, Lcom/local/deepseekshell/c$c;->b(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 120
    .line 121
    .line 122
    move-result-object v1

    .line 123
    const-string v5, "signing_payload"

    .line 124
    .line 125
    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 126
    .line 127
    .line 128
    move-result-object v5

    .line 129
    invoke-virtual {p2, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    .line 130
    .line 131
    .line 132
    move-result v7

    .line 133
    if-eqz v7, :cond_6

    .line 134
    .line 135
    new-instance v7, Lorg/json/JSONObject;

    .line 136
    .line 137
    invoke-direct {v7, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 138
    .line 139
    .line 140
    invoke-virtual {v7, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    .line 141
    .line 142
    .line 143
    move-result v4

    .line 144
    if-eqz v4, :cond_5

    .line 145
    .line 146
    goto :goto_3

    .line 147
    :cond_5
    const-string p0, "\u5f53\u524d\u670d\u52a1\u6682\u4e0d\u652f\u6301\u81ea\u52a9\u6362\u673a\uff0c\u8bf7\u8054\u7cfb\u7ba1\u7406\u5458"

    .line 148
    .line 149
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 150
    .line 151
    .line 152
    return-object v8

    .line 153
    :cond_6
    :goto_3
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    .line 154
    .line 155
    .line 156
    move-result v4

    .line 157
    const/16 v7, 0x2000

    .line 158
    .line 159
    if-gt v4, v7, :cond_8

    .line 160
    .line 161
    new-instance v4, Lorg/json/JSONObject;

    .line 162
    .line 163
    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 164
    .line 165
    .line 166
    const-string v7, "audience"

    .line 167
    .line 168
    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 169
    .line 170
    .line 171
    move-result-object v4

    .line 172
    const-string v7, "offline://disabled"

    .line 173
    .line 174
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 175
    .line 176
    .line 177
    move-result v4

    .line 178
    if-eqz v4, :cond_8

    .line 179
    .line 180
    invoke-virtual {p2, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 181
    .line 182
    .line 183
    move-result-object v0

    .line 184
    invoke-virtual {v0, v3, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 185
    .line 186
    .line 187
    move-result-object p3

    .line 188
    const-string v0, "challenge_id"

    .line 189
    .line 190
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 191
    .line 192
    .line 193
    move-result-object v2

    .line 194
    invoke-virtual {p3, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 195
    .line 196
    .line 197
    move-result-object p3

    .line 198
    iget-object v0, p0, Lcom/local/deepseekshell/c;->b:Lcom/local/deepseekshell/t;

    .line 199
    .line 200
    invoke-virtual {v0, v5}, Lcom/local/deepseekshell/t;->f(Ljava/lang/String;)Ljava/lang/String;

    .line 201
    .line 202
    .line 203
    move-result-object v0

    .line 204
    const-string v2, "signature"

    .line 205
    .line 206
    invoke-virtual {p3, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 207
    .line 208
    .line 209
    iget-object p3, p0, Lcom/local/deepseekshell/c;->b:Lcom/local/deepseekshell/t;

    .line 210
    .line 211
    invoke-virtual {p3}, Lcom/local/deepseekshell/t;->e()Ljava/lang/String;

    .line 212
    .line 213
    .line 214
    move-result-object p3

    .line 215
    const-string v0, "device_recovery_version"

    .line 216
    .line 217
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    .line 218
    .line 219
    .line 220
    move-result v0

    .line 221
    if-ne v0, v6, :cond_7

    .line 222
    .line 223
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    .line 224
    .line 225
    .line 226
    move-result v0

    .line 227
    if-nez v0, :cond_7

    .line 228
    .line 229
    const-string v0, "device_recovery_hint"

    .line 230
    .line 231
    invoke-virtual {p2, v0, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 232
    .line 233
    .line 234
    move-result-object v0

    .line 235
    iget-object v1, p0, Lcom/local/deepseekshell/c;->b:Lcom/local/deepseekshell/t;

    .line 236
    .line 237
    new-instance v2, Ljava/lang/StringBuilder;

    .line 238
    .line 239
    const-string v3, "deepseek-shell-device-recovery-v1\n"

    .line 240
    .line 241
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 242
    .line 243
    .line 244
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 245
    .line 246
    .line 247
    const-string v3, "\n"

    .line 248
    .line 249
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 250
    .line 251
    .line 252
    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 253
    .line 254
    .line 255
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 256
    .line 257
    .line 258
    move-result-object p3

    .line 259
    invoke-virtual {v1, p3}, Lcom/local/deepseekshell/t;->f(Ljava/lang/String;)Ljava/lang/String;

    .line 260
    .line 261
    .line 262
    move-result-object p3

    .line 263
    const-string v1, "device_recovery_signature"

    .line 264
    .line 265
    invoke-virtual {v0, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 266
    .line 267
    .line 268
    :cond_7
    iget-object p0, p0, Lcom/local/deepseekshell/c;->c:Lcom/local/deepseekshell/c$c;

    .line 269
    .line 270
    const-string p3, "/v1/auth/"

    .line 271
    .line 272
    invoke-virtual {p3, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 273
    .line 274
    .line 275
    move-result-object p1

    .line 276
    invoke-interface {p0, p1, p2, v8}, Lcom/local/deepseekshell/c$c;->b(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 277
    .line 278
    .line 279
    move-result-object p0

    .line 280
    return-object p0

    .line 281
    :cond_8
    const-string p0, "\u8d26\u53f7\u6311\u6218\u6765\u6e90\u5f02\u5e38\uff0c\u672a\u7b7e\u540d"

    .line 282
    .line 283
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 284
    .line 285
    .line 286
    return-object v8
.end method

.method public static v(Ljava/io/InputStream;I)Ljava/lang/String;
    .locals 4

    .line 1
    if-nez p0, :cond_0

    .line 2
    .line 3
    const-string p0, "{}"

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_0
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    .line 7
    .line 8
    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 9
    .line 10
    .line 11
    const/16 v1, 0x1000

    .line 12
    .line 13
    :try_start_1
    new-array v1, v1, [B

    .line 14
    .line 15
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    .line 16
    .line 17
    .line 18
    move-result v2

    .line 19
    const/4 v3, -0x1

    .line 20
    if-eq v2, v3, :cond_2

    .line 21
    .line 22
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    .line 23
    .line 24
    .line 25
    move-result v3

    .line 26
    add-int/2addr v3, v2

    .line 27
    if-gt v3, p1, :cond_1

    .line 28
    .line 29
    const/4 v3, 0x0

    .line 30
    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 31
    .line 32
    .line 33
    goto :goto_0

    .line 34
    :catchall_0
    move-exception p1

    .line 35
    goto :goto_1

    .line 36
    :cond_1
    new-instance p1, Ljava/io/IOException;

    .line 37
    .line 38
    const-string v1, "limit"

    .line 39
    .line 40
    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    throw p1

    .line 44
    :cond_2
    new-instance p1, Ljava/lang/String;

    .line 45
    .line 46
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 47
    .line 48
    .line 49
    move-result-object v1

    .line 50
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 51
    .line 52
    invoke-direct {p1, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 53
    .line 54
    .line 55
    :try_start_2
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 56
    .line 57
    .line 58
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 59
    .line 60
    .line 61
    return-object p1

    .line 62
    :catchall_1
    move-exception p1

    .line 63
    goto :goto_3

    .line 64
    :goto_1
    :try_start_3
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 65
    .line 66
    .line 67
    goto :goto_2

    .line 68
    :catchall_2
    move-exception v0

    .line 69
    :try_start_4
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 70
    .line 71
    .line 72
    :goto_2
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 73
    :goto_3
    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 74
    .line 75
    .line 76
    goto :goto_4

    .line 77
    :catchall_3
    move-exception p0

    .line 78
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 79
    .line 80
    .line 81
    :goto_4
    throw p1
.end method

.method private w()V
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/c;->e:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    iget-object v1, p0, Lcom/local/deepseekshell/c;->g:Lorg/json/JSONObject;

    .line 5
    .line 6
    if-eqz v1, :cond_2

    .line 7
    .line 8
    iget-object v1, p0, Lcom/local/deepseekshell/c;->h:Ljava/lang/String;

    .line 9
    .line 10
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    if-eqz v1, :cond_0

    .line 15
    .line 16
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    iput-object v1, p0, Lcom/local/deepseekshell/c;->h:Ljava/lang/String;

    .line 25
    .line 26
    invoke-direct {p0}, Lcom/local/deepseekshell/c;->t()V

    .line 27
    .line 28
    .line 29
    goto :goto_0

    .line 30
    :catchall_0
    move-exception p0

    .line 31
    goto/16 :goto_2

    .line 32
    .line 33
    :cond_0
    :goto_0
    invoke-direct {p0}, Lcom/local/deepseekshell/c;->B()Lcom/local/deepseekshell/c$b;

    .line 34
    .line 35
    .line 36
    move-result-object v1

    .line 37
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 38
    const-string v0, "refresh"

    .line 39
    .line 40
    new-instance v2, Lorg/json/JSONObject;

    .line 41
    .line 42
    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 43
    .line 44
    .line 45
    const-string v3, "refresh_token"

    .line 46
    .line 47
    iget-object v4, v1, Lcom/local/deepseekshell/c$b;->a:Lorg/json/JSONObject;

    .line 48
    .line 49
    const-string v5, "refresh_token"

    .line 50
    .line 51
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v4

    .line 55
    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 56
    .line 57
    .line 58
    move-result-object v2

    .line 59
    const-string v3, "request_id"

    .line 60
    .line 61
    iget-object v4, v1, Lcom/local/deepseekshell/c$b;->b:Ljava/lang/String;

    .line 62
    .line 63
    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 64
    .line 65
    .line 66
    move-result-object v2

    .line 67
    const/4 v3, 0x0

    .line 68
    invoke-direct {p0, v0, v2, v3}, Lcom/local/deepseekshell/c;->u(Ljava/lang/String;Lorg/json/JSONObject;Z)Lorg/json/JSONObject;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    invoke-direct {p0, v0}, Lcom/local/deepseekshell/c;->d(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 73
    .line 74
    .line 75
    move-result-object v0

    .line 76
    const-string v2, "user"

    .line 77
    .line 78
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 79
    .line 80
    .line 81
    move-result-object v2

    .line 82
    const-string v3, "id"

    .line 83
    .line 84
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object v2

    .line 88
    iget-object v3, v1, Lcom/local/deepseekshell/c$b;->a:Lorg/json/JSONObject;

    .line 89
    .line 90
    const-string v4, "user"

    .line 91
    .line 92
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 93
    .line 94
    .line 95
    move-result-object v3

    .line 96
    const-string v4, "id"

    .line 97
    .line 98
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v3

    .line 102
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 103
    .line 104
    .line 105
    move-result v2

    .line 106
    if-eqz v2, :cond_1

    .line 107
    .line 108
    iget-object v2, p0, Lcom/local/deepseekshell/c;->e:Ljava/lang/Object;

    .line 109
    .line 110
    monitor-enter v2

    .line 111
    :try_start_1
    invoke-direct {p0, v1}, Lcom/local/deepseekshell/c;->y(Lcom/local/deepseekshell/c$b;)V

    .line 112
    .line 113
    .line 114
    iget-object v1, p0, Lcom/local/deepseekshell/c;->g:Lorg/json/JSONObject;

    .line 115
    .line 116
    iget-object v3, p0, Lcom/local/deepseekshell/c;->h:Ljava/lang/String;

    .line 117
    .line 118
    iput-object v0, p0, Lcom/local/deepseekshell/c;->g:Lorg/json/JSONObject;

    .line 119
    .line 120
    const-string v0, ""

    .line 121
    .line 122
    iput-object v0, p0, Lcom/local/deepseekshell/c;->h:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 123
    .line 124
    :try_start_2
    invoke-direct {p0}, Lcom/local/deepseekshell/c;->t()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 125
    .line 126
    .line 127
    :try_start_3
    monitor-exit v2

    .line 128
    return-void

    .line 129
    :catchall_1
    move-exception p0

    .line 130
    goto :goto_1

    .line 131
    :catch_0
    iput-object v1, p0, Lcom/local/deepseekshell/c;->g:Lorg/json/JSONObject;

    .line 132
    .line 133
    iput-object v3, p0, Lcom/local/deepseekshell/c;->h:Ljava/lang/String;

    .line 134
    .line 135
    new-instance p0, Ljava/io/IOException;

    .line 136
    .line 137
    const-string v0, "\u66f4\u65b0\u540e\u7684\u767b\u5f55\u72b6\u6001\u672a\u80fd\u4fdd\u5b58\uff0c\u8bf7\u91cd\u8bd5\uff1b\u672a\u6e05\u9664\u672c\u673a\u6570\u636e"

    .line 138
    .line 139
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 140
    .line 141
    .line 142
    throw p0

    .line 143
    :goto_1
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 144
    throw p0

    .line 145
    :cond_1
    const-string p0, "\u5237\u65b0\u8d26\u53f7\u4e0d\u5339\u914d"

    .line 146
    .line 147
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 148
    .line 149
    .line 150
    return-void

    .line 151
    :cond_2
    :try_start_4
    new-instance p0, Lcom/local/deepseekshell/c$a;

    .line 152
    .line 153
    const-string v1, "login_required"

    .line 154
    .line 155
    const-string v2, "\u8bf7\u5148\u767b\u5f55 Shell \u6388\u6743\u8d26\u53f7"

    .line 156
    .line 157
    const/4 v3, 0x1

    .line 158
    invoke-direct {p0, v1, v2, v3}, Lcom/local/deepseekshell/c$a;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 159
    .line 160
    .line 161
    throw p0

    .line 162
    :goto_2
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 163
    throw p0
.end method

.method private x(Lcom/local/deepseekshell/c$b;)Lcom/local/deepseekshell/c$b;
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/c;->f:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/c;->y(Lcom/local/deepseekshell/c$b;)V

    .line 5
    .line 6
    .line 7
    invoke-direct {p0}, Lcom/local/deepseekshell/c;->B()Lcom/local/deepseekshell/c$b;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    invoke-virtual {p1}, Lcom/local/deepseekshell/c$b;->a()Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    invoke-virtual {v1}, Lcom/local/deepseekshell/c$b;->a()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 20
    .line 21
    .line 22
    move-result p1

    .line 23
    if-nez p1, :cond_0

    .line 24
    .line 25
    iget-object p1, v1, Lcom/local/deepseekshell/c$b;->b:Ljava/lang/String;

    .line 26
    .line 27
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    .line 28
    .line 29
    .line 30
    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 31
    if-nez p1, :cond_1

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :catchall_0
    move-exception p0

    .line 35
    goto :goto_1

    .line 36
    :cond_0
    :goto_0
    :try_start_1
    invoke-direct {p0}, Lcom/local/deepseekshell/c;->w()V
    :try_end_1
    .catch Lcom/local/deepseekshell/c$a; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 37
    .line 38
    .line 39
    :cond_1
    :try_start_2
    invoke-direct {p0}, Lcom/local/deepseekshell/c;->B()Lcom/local/deepseekshell/c$b;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    monitor-exit v0

    .line 44
    return-object p0

    .line 45
    :catch_0
    move-exception p1

    .line 46
    invoke-direct {p0, v1, p1}, Lcom/local/deepseekshell/c;->i(Lcom/local/deepseekshell/c$b;Lcom/local/deepseekshell/c$a;)V

    .line 47
    .line 48
    .line 49
    throw p1

    .line 50
    :goto_1
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 51
    throw p0
.end method

.method private y(Lcom/local/deepseekshell/c$b;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/c;->e:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    iget-object v1, p0, Lcom/local/deepseekshell/c;->g:Lorg/json/JSONObject;

    .line 5
    .line 6
    if-eqz v1, :cond_0

    .line 7
    .line 8
    iget-wide v1, p1, Lcom/local/deepseekshell/c$b;->c:J

    .line 9
    .line 10
    iget-wide p0, p0, Lcom/local/deepseekshell/c;->i:J

    .line 11
    .line 12
    cmp-long p0, v1, p0

    .line 13
    .line 14
    if-nez p0, :cond_0

    .line 15
    .line 16
    monitor-exit v0

    .line 17
    return-void

    .line 18
    :catchall_0
    move-exception p0

    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance p0, Lcom/local/deepseekshell/c$a;

    .line 21
    .line 22
    const-string p1, "session_changed"

    .line 23
    .line 24
    const-string v1, "\u8d26\u53f7\u5df2\u5207\u6362\uff0c\u8bf7\u91cd\u65b0\u64cd\u4f5c"

    .line 25
    .line 26
    const/4 v2, 0x0

    .line 27
    invoke-direct {p0, p1, v1, v2}, Lcom/local/deepseekshell/c$a;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 28
    .line 29
    .line 30
    throw p0

    .line 31
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 32
    throw p0
.end method


# virtual methods
.method public C()Lorg/json/JSONObject;
    .locals 3

    invoke-static {}, Lcom/local/deepseekshell/Offline;->account()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/c;->e:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    iget-object v1, p0, Lcom/local/deepseekshell/c;->g:Lorg/json/JSONObject;

    .line 5
    .line 6
    if-nez v1, :cond_0

    .line 7
    .line 8
    const/4 p0, 0x0

    .line 9
    goto :goto_0

    .line 10
    :cond_0
    new-instance v1, Lorg/json/JSONObject;

    .line 11
    .line 12
    iget-object p0, p0, Lcom/local/deepseekshell/c;->g:Lorg/json/JSONObject;

    .line 13
    .line 14
    const-string v2, "user"

    .line 15
    .line 16
    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    move-object p0, v1

    .line 28
    :goto_0
    monitor-exit v0

    .line 29
    return-object p0

    .line 30
    :catchall_0
    move-exception p0

    .line 31
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 32
    throw p0
.end method

.method public c()Lorg/json/JSONObject;
    .locals 7

    invoke-static {}, Lcom/local/deepseekshell/Offline;->account()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/c;->f:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    invoke-direct {p0}, Lcom/local/deepseekshell/c;->k()Lcom/local/deepseekshell/c$b;

    .line 5
    .line 6
    .line 7
    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 8
    const/4 v2, 0x0

    .line 9
    :try_start_1
    const-string v3, "session"

    .line 10
    .line 11
    new-instance v4, Lorg/json/JSONObject;

    .line 12
    .line 13
    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 14
    .line 15
    .line 16
    const-string v5, "access_token"

    .line 17
    .line 18
    invoke-virtual {v1}, Lcom/local/deepseekshell/c$b;->a()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v6

    .line 22
    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 23
    .line 24
    .line 25
    move-result-object v4

    .line 26
    const-string v5, "request_id"

    .line 27
    .line 28
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    .line 29
    .line 30
    .line 31
    move-result-object v6

    .line 32
    invoke-virtual {v6}, Ljava/util/UUID;->toString()Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v6

    .line 36
    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 37
    .line 38
    .line 39
    move-result-object v4

    .line 40
    invoke-direct {p0, v3, v4, v2}, Lcom/local/deepseekshell/c;->u(Ljava/lang/String;Lorg/json/JSONObject;Z)Lorg/json/JSONObject;

    .line 41
    .line 42
    .line 43
    move-result-object v2
    :try_end_1
    .catch Lcom/local/deepseekshell/c$a; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 44
    goto :goto_0

    .line 45
    :catchall_0
    move-exception p0

    .line 46
    goto/16 :goto_4

    .line 47
    .line 48
    :catch_0
    move-exception v3

    .line 49
    :try_start_2
    iget-object v4, v3, Lcom/local/deepseekshell/c$a;->c:Ljava/lang/String;

    .line 50
    .line 51
    const-string v5, "unauthorized"

    .line 52
    .line 53
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 54
    .line 55
    .line 56
    move-result v4

    .line 57
    if-eqz v4, :cond_2

    .line 58
    .line 59
    invoke-direct {p0, v1}, Lcom/local/deepseekshell/c;->x(Lcom/local/deepseekshell/c$b;)Lcom/local/deepseekshell/c$b;

    .line 60
    .line 61
    .line 62
    move-result-object v1

    .line 63
    const-string v3, "session"

    .line 64
    .line 65
    new-instance v4, Lorg/json/JSONObject;

    .line 66
    .line 67
    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 68
    .line 69
    .line 70
    const-string v5, "access_token"

    .line 71
    .line 72
    invoke-virtual {v1}, Lcom/local/deepseekshell/c$b;->a()Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v6

    .line 76
    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 77
    .line 78
    .line 79
    move-result-object v4

    .line 80
    const-string v5, "request_id"

    .line 81
    .line 82
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    .line 83
    .line 84
    .line 85
    move-result-object v6

    .line 86
    invoke-virtual {v6}, Ljava/util/UUID;->toString()Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object v6

    .line 90
    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 91
    .line 92
    .line 93
    move-result-object v4

    .line 94
    invoke-direct {p0, v3, v4, v2}, Lcom/local/deepseekshell/c;->u(Ljava/lang/String;Lorg/json/JSONObject;Z)Lorg/json/JSONObject;

    .line 95
    .line 96
    .line 97
    move-result-object v2

    .line 98
    :goto_0
    const-string v3, "user"

    .line 99
    .line 100
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 101
    .line 102
    .line 103
    move-result-object v2

    .line 104
    const-string v3, "id"

    .line 105
    .line 106
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object v3

    .line 110
    iget-object v4, v1, Lcom/local/deepseekshell/c$b;->a:Lorg/json/JSONObject;

    .line 111
    .line 112
    const-string v5, "user"

    .line 113
    .line 114
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 115
    .line 116
    .line 117
    move-result-object v4

    .line 118
    const-string v5, "id"

    .line 119
    .line 120
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    move-result-object v4

    .line 124
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 125
    .line 126
    .line 127
    move-result v3

    .line 128
    if-eqz v3, :cond_1

    .line 129
    .line 130
    iget-object v3, p0, Lcom/local/deepseekshell/c;->e:Ljava/lang/Object;

    .line 131
    .line 132
    monitor-enter v3
    :try_end_2
    .catch Lcom/local/deepseekshell/c$a; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 133
    :try_start_3
    invoke-direct {p0, v1}, Lcom/local/deepseekshell/c;->y(Lcom/local/deepseekshell/c$b;)V

    .line 134
    .line 135
    .line 136
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 137
    .line 138
    .line 139
    move-result-object v4

    .line 140
    iget-object v5, p0, Lcom/local/deepseekshell/c;->g:Lorg/json/JSONObject;

    .line 141
    .line 142
    const-string v6, "user"

    .line 143
    .line 144
    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 145
    .line 146
    .line 147
    move-result-object v5

    .line 148
    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 149
    .line 150
    .line 151
    move-result-object v5

    .line 152
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 153
    .line 154
    .line 155
    move-result v4

    .line 156
    if-nez v4, :cond_0

    .line 157
    .line 158
    iget-object v4, p0, Lcom/local/deepseekshell/c;->g:Lorg/json/JSONObject;

    .line 159
    .line 160
    const-string v5, "user"

    .line 161
    .line 162
    invoke-virtual {v4, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 163
    .line 164
    .line 165
    invoke-direct {p0}, Lcom/local/deepseekshell/c;->t()V

    .line 166
    .line 167
    .line 168
    goto :goto_1

    .line 169
    :catchall_1
    move-exception v2

    .line 170
    goto :goto_2

    .line 171
    :cond_0
    :goto_1
    invoke-virtual {p0}, Lcom/local/deepseekshell/c;->C()Lorg/json/JSONObject;

    .line 172
    .line 173
    .line 174
    move-result-object v2

    .line 175
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 176
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 177
    return-object v2

    .line 178
    :goto_2
    :try_start_5
    monitor-exit v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 179
    :try_start_6
    throw v2

    .line 180
    :catch_1
    move-exception v2

    .line 181
    goto :goto_3

    .line 182
    :cond_1
    new-instance v2, Ljava/io/IOException;

    .line 183
    .line 184
    const-string v3, "\u8d26\u53f7\u6821\u9a8c\u4e0d\u5339\u914d"

    .line 185
    .line 186
    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 187
    .line 188
    .line 189
    throw v2

    .line 190
    :cond_2
    throw v3
    :try_end_6
    .catch Lcom/local/deepseekshell/c$a; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 191
    :goto_3
    :try_start_7
    invoke-direct {p0, v1, v2}, Lcom/local/deepseekshell/c;->i(Lcom/local/deepseekshell/c$b;Lcom/local/deepseekshell/c$a;)V

    .line 192
    .line 193
    .line 194
    throw v2

    .line 195
    :goto_4
    monitor-exit v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 196
    throw p0
.end method

.method public e(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 2

    .line 1
    new-instance v0, Lcom/local/deepseekshell/a;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Lcom/local/deepseekshell/a;-><init>(I)V

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0, p1, p2, v0}, Lcom/local/deepseekshell/c;->f(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/function/BooleanSupplier;)Lorg/json/JSONObject;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method

.method public f(Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/function/BooleanSupplier;)Lorg/json/JSONObject;
    .locals 11

    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u79bb\u7ebf\u7248\u5df2\u7981\u7528 Shell core \u7f51\u7edc\u5165\u53e3"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1
    :try_start_0
    invoke-static {p1, p2}, Lcom/local/deepseekshell/s;->u(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p2
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5
    invoke-direct {p0}, Lcom/local/deepseekshell/c;->B()Lcom/local/deepseekshell/c$b;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 10
    .line 11
    invoke-virtual {p2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    array-length v1, v1

    .line 16
    const v2, 0xc000

    .line 17
    .line 18
    .line 19
    if-gt v1, v2, :cond_0

    .line 20
    .line 21
    invoke-direct {p0, p1, p2, v0, p3}, Lcom/local/deepseekshell/c;->h(Ljava/lang/String;Ljava/lang/String;Lcom/local/deepseekshell/c$b;Ljava/util/function/BooleanSupplier;)Lorg/json/JSONObject;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    return-object p0

    .line 26
    :cond_0
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    invoke-virtual {v2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    invoke-static {p2}, Lcom/local/deepseekshell/t;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v3

    .line 38
    invoke-static {p2}, Lcom/local/deepseekshell/s;->b(Ljava/lang/String;)Ljava/util/List;

    .line 39
    .line 40
    .line 41
    move-result-object p2

    .line 42
    const/4 v4, 0x0

    .line 43
    const/4 v5, 0x0

    .line 44
    move v6, v4

    .line 45
    :goto_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 46
    .line 47
    .line 48
    move-result v7

    .line 49
    if-ge v6, v7, :cond_4

    .line 50
    .line 51
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 52
    .line 53
    .line 54
    move-result v5

    .line 55
    const/4 v7, 0x1

    .line 56
    sub-int/2addr v5, v7

    .line 57
    if-ne v6, v5, :cond_1

    .line 58
    .line 59
    goto :goto_1

    .line 60
    :cond_1
    move v7, v4

    .line 61
    :goto_1
    new-instance v5, Lorg/json/JSONObject;

    .line 62
    .line 63
    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 64
    .line 65
    .line 66
    new-instance v8, Lorg/json/JSONObject;

    .line 67
    .line 68
    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 69
    .line 70
    .line 71
    const-string v9, "id"

    .line 72
    .line 73
    invoke-virtual {v8, v9, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 74
    .line 75
    .line 76
    move-result-object v8

    .line 77
    add-int/lit8 v9, v6, 0x1

    .line 78
    .line 79
    const-string v10, "seq"

    .line 80
    .line 81
    invoke-virtual {v8, v10, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 82
    .line 83
    .line 84
    move-result-object v8

    .line 85
    const-string v10, "total_bytes"

    .line 86
    .line 87
    invoke-virtual {v8, v10, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 88
    .line 89
    .line 90
    move-result-object v8

    .line 91
    const-string v10, "sha256"

    .line 92
    .line 93
    invoke-virtual {v8, v10, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 94
    .line 95
    .line 96
    move-result-object v8

    .line 97
    const-string v10, "text"

    .line 98
    .line 99
    invoke-interface {p2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    move-result-object v6

    .line 103
    invoke-virtual {v8, v10, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 104
    .line 105
    .line 106
    move-result-object v6

    .line 107
    const-string v8, "final"

    .line 108
    .line 109
    invoke-virtual {v6, v8, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 110
    .line 111
    .line 112
    move-result-object v6

    .line 113
    const-string v8, "transfer"

    .line 114
    .line 115
    invoke-virtual {v5, v8, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 116
    .line 117
    .line 118
    move-result-object v5

    .line 119
    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object v5

    .line 123
    invoke-direct {p0, p1, v5, v0, p3}, Lcom/local/deepseekshell/c;->h(Ljava/lang/String;Ljava/lang/String;Lcom/local/deepseekshell/c$b;Ljava/util/function/BooleanSupplier;)Lorg/json/JSONObject;

    .line 124
    .line 125
    .line 126
    move-result-object v5

    .line 127
    if-nez v7, :cond_3

    .line 128
    .line 129
    invoke-virtual {v5}, Lorg/json/JSONObject;->length()I

    .line 130
    .line 131
    .line 132
    move-result v6

    .line 133
    const/4 v7, 0x3

    .line 134
    if-ne v6, v7, :cond_2

    .line 135
    .line 136
    const-string v6, "transfer_id"

    .line 137
    .line 138
    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 139
    .line 140
    .line 141
    move-result-object v6

    .line 142
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 143
    .line 144
    .line 145
    move-result v6

    .line 146
    if-eqz v6, :cond_2

    .line 147
    .line 148
    const-string v6, "ack_seq"

    .line 149
    .line 150
    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    .line 151
    .line 152
    .line 153
    move-result v6

    .line 154
    if-ne v6, v9, :cond_2

    .line 155
    .line 156
    sget-object v6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 157
    .line 158
    const-string v7, "complete"

    .line 159
    .line 160
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 161
    .line 162
    .line 163
    move-result-object v7

    .line 164
    invoke-virtual {v6, v7}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    .line 165
    .line 166
    .line 167
    move-result v6

    .line 168
    if-eqz v6, :cond_2

    .line 169
    .line 170
    goto :goto_2

    .line 171
    :cond_2
    new-instance p0, Lcom/local/deepseekshell/c$a;

    .line 172
    .line 173
    const-string p1, "core_invalid_response"

    .line 174
    .line 175
    const-string p2, "\u5904\u7406\u8fdb\u5ea6\u6821\u9a8c\u5931\u8d25\uff0c\u672a\u91cd\u65b0\u53d1\u9001\u95ee\u9898"

    .line 176
    .line 177
    invoke-direct {p0, p1, p2, v4}, Lcom/local/deepseekshell/c$a;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 178
    .line 179
    .line 180
    throw p0

    .line 181
    :cond_3
    :goto_2
    move v6, v9

    .line 182
    goto/16 :goto_0

    .line 183
    .line 184
    :cond_4
    return-object v5

    .line 185
    :catch_0
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 186
    .line 187
    .line 188
    move-result-object p0

    .line 189
    throw p0
.end method

.method public l()Z
    .locals 1

    const/4 v0, 0x1

    return v0

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/c;->e:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    iget-object p0, p0, Lcom/local/deepseekshell/c;->g:Lorg/json/JSONObject;

    .line 5
    .line 6
    if-eqz p0, :cond_0

    .line 7
    .line 8
    const/4 p0, 0x1

    .line 9
    goto :goto_0

    .line 10
    :cond_0
    const/4 p0, 0x0

    .line 11
    :goto_0
    monitor-exit v0

    .line 12
    return p0

    .line 13
    :catchall_0
    move-exception p0

    .line 14
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 15
    throw p0
.end method

.method public p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 2

    .line 1
    new-instance v0, Lcom/local/deepseekshell/a;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Lcom/local/deepseekshell/a;-><init>(I)V

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/local/deepseekshell/c;->q(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/function/BooleanSupplier;)Lorg/json/JSONObject;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method

.method public q(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/function/BooleanSupplier;)Lorg/json/JSONObject;
    .locals 6

    .line 1
    const/4 v5, 0x0

    .line 2
    move-object v0, p0

    .line 3
    move-object v1, p1

    .line 4
    move-object v2, p2

    .line 5
    move-object v3, p3

    .line 6
    move-object v4, p4

    .line 7
    invoke-virtual/range {v0 .. v5}, Lcom/local/deepseekshell/c;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/function/BooleanSupplier;Z)Lorg/json/JSONObject;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method

.method public r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/function/BooleanSupplier;Z)Lorg/json/JSONObject;
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/c;->f:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    .line 5
    .line 6
    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 7
    .line 8
    .line 9
    const-string v2, "username"

    .line 10
    .line 11
    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    const-string v1, "password"

    .line 16
    .line 17
    invoke-virtual {p1, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    const/4 p2, 0x1

    .line 22
    if-eqz p3, :cond_0

    .line 23
    .line 24
    move v1, p2

    .line 25
    goto :goto_0

    .line 26
    :cond_0
    const/4 v1, 0x0

    .line 27
    :goto_0
    if-eqz p5, :cond_2

    .line 28
    .line 29
    if-nez v1, :cond_1

    .line 30
    .line 31
    const-string p5, "replace_device"

    .line 32
    .line 33
    invoke-virtual {p1, p5, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 34
    .line 35
    .line 36
    goto :goto_1

    .line 37
    :catchall_0
    move-exception p0

    .line 38
    goto :goto_4

    .line 39
    :cond_1
    new-instance p0, Ljava/io/IOException;

    .line 40
    .line 41
    const-string p1, "\u6ce8\u518c\u4e0d\u80fd\u66ff\u6362\u8bbe\u5907"

    .line 42
    .line 43
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    throw p0

    .line 47
    :cond_2
    :goto_1
    if-eqz v1, :cond_3

    .line 48
    .line 49
    const-string p5, "invitation_code"

    .line 50
    .line 51
    invoke-virtual {p1, p5, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 52
    .line 53
    .line 54
    :cond_3
    if-eqz v1, :cond_4

    .line 55
    .line 56
    const-string p3, "register"

    .line 57
    .line 58
    goto :goto_2

    .line 59
    :cond_4
    const-string p3, "login"

    .line 60
    .line 61
    :goto_2
    invoke-direct {p0, p3, p1, p2}, Lcom/local/deepseekshell/c;->u(Ljava/lang/String;Lorg/json/JSONObject;Z)Lorg/json/JSONObject;

    .line 62
    .line 63
    .line 64
    move-result-object p1

    .line 65
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/c;->d(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 66
    .line 67
    .line 68
    move-result-object p1

    .line 69
    invoke-interface {p4}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    .line 70
    .line 71
    .line 72
    move-result p2

    .line 73
    if-eqz p2, :cond_5

    .line 74
    .line 75
    iget-object p2, p0, Lcom/local/deepseekshell/c;->e:Ljava/lang/Object;

    .line 76
    .line 77
    monitor-enter p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 78
    :try_start_1
    iget-object p3, p0, Lcom/local/deepseekshell/c;->g:Lorg/json/JSONObject;

    .line 79
    .line 80
    iget-object p4, p0, Lcom/local/deepseekshell/c;->h:Ljava/lang/String;

    .line 81
    .line 82
    iput-object p1, p0, Lcom/local/deepseekshell/c;->g:Lorg/json/JSONObject;

    .line 83
    .line 84
    const-string p1, ""

    .line 85
    .line 86
    iput-object p1, p0, Lcom/local/deepseekshell/c;->h:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 87
    .line 88
    :try_start_2
    invoke-direct {p0}, Lcom/local/deepseekshell/c;->t()V

    .line 89
    .line 90
    .line 91
    iget-wide v1, p0, Lcom/local/deepseekshell/c;->i:J

    .line 92
    .line 93
    const-wide/16 v3, 0x1

    .line 94
    .line 95
    add-long/2addr v1, v3

    .line 96
    iput-wide v1, p0, Lcom/local/deepseekshell/c;->i:J
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 97
    .line 98
    :try_start_3
    invoke-virtual {p0}, Lcom/local/deepseekshell/c;->C()Lorg/json/JSONObject;

    .line 99
    .line 100
    .line 101
    move-result-object p0

    .line 102
    monitor-exit p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 103
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 104
    return-object p0

    .line 105
    :catchall_1
    move-exception p0

    .line 106
    goto :goto_3

    .line 107
    :catch_0
    :try_start_5
    iput-object p3, p0, Lcom/local/deepseekshell/c;->g:Lorg/json/JSONObject;

    .line 108
    .line 109
    iput-object p4, p0, Lcom/local/deepseekshell/c;->h:Ljava/lang/String;

    .line 110
    .line 111
    new-instance p0, Ljava/io/IOException;

    .line 112
    .line 113
    const-string p1, "\u767b\u5f55\u72b6\u6001\u672a\u80fd\u5b89\u5168\u4fdd\u5b58\uff0c\u8bf7\u91cd\u8bd5\uff1b\u672a\u6e05\u9664\u672c\u673a\u6570\u636e"

    .line 114
    .line 115
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 116
    .line 117
    .line 118
    throw p0

    .line 119
    :goto_3
    monitor-exit p2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 120
    :try_start_6
    throw p0

    .line 121
    :cond_5
    new-instance p0, Ljava/io/IOException;

    .line 122
    .line 123
    const-string p1, "\u767b\u5f55\u64cd\u4f5c\u5df2\u53d6\u6d88\uff0c\u672a\u5728\u672c\u673a\u4fdd\u5b58\u767b\u5f55"

    .line 124
    .line 125
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 126
    .line 127
    .line 128
    throw p0

    .line 129
    :goto_4
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 130
    throw p0
.end method

.method public s()V
    .locals 8

    return-void

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/c;->f:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    iget-object v1, p0, Lcom/local/deepseekshell/c;->e:Ljava/lang/Object;

    .line 5
    .line 6
    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 7
    :try_start_1
    iget-object v2, p0, Lcom/local/deepseekshell/c;->g:Lorg/json/JSONObject;

    .line 8
    .line 9
    iget-object v3, p0, Lcom/local/deepseekshell/c;->h:Ljava/lang/String;

    .line 10
    .line 11
    const/4 v4, 0x0

    .line 12
    iput-object v4, p0, Lcom/local/deepseekshell/c;->g:Lorg/json/JSONObject;

    .line 13
    .line 14
    const-string v4, ""

    .line 15
    .line 16
    iput-object v4, p0, Lcom/local/deepseekshell/c;->h:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 17
    .line 18
    :try_start_2
    invoke-direct {p0}, Lcom/local/deepseekshell/c;->t()V

    .line 19
    .line 20
    .line 21
    iget-wide v4, p0, Lcom/local/deepseekshell/c;->i:J

    .line 22
    .line 23
    const-wide/16 v6, 0x1

    .line 24
    .line 25
    add-long/2addr v4, v6

    .line 26
    iput-wide v4, p0, Lcom/local/deepseekshell/c;->i:J
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 27
    .line 28
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 29
    if-eqz v2, :cond_0

    .line 30
    .line 31
    :try_start_4
    iget-object p0, p0, Lcom/local/deepseekshell/c;->c:Lcom/local/deepseekshell/c$c;

    .line 32
    .line 33
    const-string v1, "/v1/auth/logout"

    .line 34
    .line 35
    new-instance v3, Lorg/json/JSONObject;

    .line 36
    .line 37
    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 38
    .line 39
    .line 40
    const-string v4, "refresh_token"

    .line 41
    .line 42
    const-string v5, "refresh_token"

    .line 43
    .line 44
    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v5

    .line 48
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 49
    .line 50
    .line 51
    move-result-object v3

    .line 52
    const-string v4, "access_token"

    .line 53
    .line 54
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v2

    .line 58
    invoke-interface {p0, v1, v3, v2}, Lcom/local/deepseekshell/c$c;->b(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 59
    .line 60
    .line 61
    goto :goto_0

    .line 62
    :catchall_0
    move-exception p0

    .line 63
    goto :goto_2

    .line 64
    :cond_0
    :goto_0
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 65
    return-void

    .line 66
    :catchall_1
    move-exception p0

    .line 67
    goto :goto_1

    .line 68
    :catch_0
    :try_start_5
    iput-object v2, p0, Lcom/local/deepseekshell/c;->g:Lorg/json/JSONObject;

    .line 69
    .line 70
    iput-object v3, p0, Lcom/local/deepseekshell/c;->h:Ljava/lang/String;

    .line 71
    .line 72
    new-instance p0, Ljava/io/IOException;

    .line 73
    .line 74
    const-string v2, "\u9000\u51fa\u72b6\u6001\u672a\u80fd\u5b89\u5168\u4fdd\u5b58\uff0c\u8bf7\u91cd\u8bd5\uff1b\u4e0d\u8981\u6e05\u9664\u5e94\u7528\u6570\u636e"

    .line 75
    .line 76
    invoke-direct {p0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    throw p0

    .line 80
    :goto_1
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 81
    :try_start_6
    throw p0

    .line 82
    :goto_2
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 83
    throw p0
.end method

.method public z(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 7

    invoke-static {}, Lcom/local/deepseekshell/Offline;->empty()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 1
    const-string v0, "prompt_catalog"

    .line 2
    .line 3
    const-string v1, "prompt_resolve"

    .line 4
    .line 5
    const-string v2, "offline_usage_disabled"

    .line 6
    .line 7
    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    new-instance v1, Ljava/util/HashSet;

    .line 12
    .line 13
    const/4 v2, 0x3

    .line 14
    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(I)V

    .line 15
    .line 16
    .line 17
    const/4 v3, 0x0

    .line 18
    :goto_0
    const/4 v4, 0x0

    .line 19
    if-ge v3, v2, :cond_1

    .line 20
    .line 21
    aget-object v5, v0, v3

    .line 22
    .line 23
    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    invoke-virtual {v1, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result v6

    .line 30
    if-eqz v6, :cond_0

    .line 31
    .line 32
    add-int/lit8 v3, v3, 0x1

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_0
    const-string p0, "duplicate element: "

    .line 36
    .line 37
    invoke-static {v5, p0}, Lqt0;->i(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    return-object v4

    .line 45
    :cond_1
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 50
    .line 51
    .line 52
    move-result v0

    .line 53
    if-eqz v0, :cond_3

    .line 54
    .line 55
    invoke-direct {p0}, Lcom/local/deepseekshell/c;->k()Lcom/local/deepseekshell/c$b;

    .line 56
    .line 57
    .line 58
    move-result-object v0

    .line 59
    :try_start_0
    invoke-direct {p0, p1, p2, v0}, Lcom/local/deepseekshell/c;->A(Ljava/lang/String;Lorg/json/JSONObject;Lcom/local/deepseekshell/c$b;)Lorg/json/JSONObject;

    .line 60
    .line 61
    .line 62
    move-result-object p1
    :try_end_0
    .catch Lcom/local/deepseekshell/c$a; {:try_start_0 .. :try_end_0} :catch_0

    .line 63
    goto :goto_1

    .line 64
    :catch_0
    move-exception v1

    .line 65
    :try_start_1
    iget-object v2, v1, Lcom/local/deepseekshell/c$a;->c:Ljava/lang/String;

    .line 66
    .line 67
    const-string v3, "unauthorized"

    .line 68
    .line 69
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 70
    .line 71
    .line 72
    move-result v2

    .line 73
    if-eqz v2, :cond_2

    .line 74
    .line 75
    invoke-direct {p0, v0}, Lcom/local/deepseekshell/c;->x(Lcom/local/deepseekshell/c$b;)Lcom/local/deepseekshell/c$b;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    invoke-direct {p0, p1, p2, v0}, Lcom/local/deepseekshell/c;->A(Ljava/lang/String;Lorg/json/JSONObject;Lcom/local/deepseekshell/c$b;)Lorg/json/JSONObject;

    .line 80
    .line 81
    .line 82
    move-result-object p1

    .line 83
    :goto_1
    invoke-direct {p0, v0}, Lcom/local/deepseekshell/c;->y(Lcom/local/deepseekshell/c$b;)V

    .line 84
    .line 85
    .line 86
    return-object p1

    .line 87
    :catch_1
    move-exception p1

    .line 88
    goto :goto_2

    .line 89
    :cond_2
    throw v1
    :try_end_1
    .catch Lcom/local/deepseekshell/c$a; {:try_start_1 .. :try_end_1} :catch_1

    .line 90
    :goto_2
    invoke-direct {p0, v0, p1}, Lcom/local/deepseekshell/c;->i(Lcom/local/deepseekshell/c$b;Lcom/local/deepseekshell/c$a;)V

    .line 91
    .line 92
    .line 93
    throw p1

    .line 94
    :cond_3
    const-string p0, "\u8d44\u6e90\u63a5\u53e3\u65e0\u6548"

    .line 95
    .line 96
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 97
    .line 98
    .line 99
    return-object v4
.end method
