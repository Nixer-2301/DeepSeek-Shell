.class public final Lem0;
.super Lep0;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lem0;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final c:Ljm0;

.field public final j:Lmm0;

.field public final k:[B

.field public final l:Ljava/util/List;

.field public final m:Ljava/lang/Double;

.field public final n:Ljava/util/List;

.field public final o:Lma;

.field public final p:Ljava/lang/Integer;

.field public final q:Ljy0;

.field public final r:Lw7;

.field public final s:Lfa;

.field public final t:Ljava/lang/String;

.field public final u:Landroid/os/ResultReceiver;

.field public final v:Ljava/util/List;

.field public final w:Ljava/util/List;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Llk1;

    .line 2
    .line 3
    const/16 v1, 0x14

    .line 4
    .line 5
    invoke-direct {v0, v1}, Llk1;-><init>(I)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Lem0;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 9
    .line 10
    return-void
.end method

.method public constructor <init>(Ljm0;Lmm0;[BLjava/util/ArrayList;Ljava/lang/Double;Ljava/util/ArrayList;Lma;Ljava/lang/Integer;Ljy0;Ljava/lang/String;Lfa;Ljava/lang/String;Landroid/os/ResultReceiver;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p13, p0, Lem0;->u:Landroid/os/ResultReceiver;

    if-eqz p12, :cond_0

    .line 3
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p12}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lem0;->a(Lorg/json/JSONObject;)Lem0;

    move-result-object p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object p2, p1, Lem0;->c:Ljm0;

    iput-object p2, p0, Lem0;->c:Ljm0;

    iget-object p2, p1, Lem0;->j:Lmm0;

    iput-object p2, p0, Lem0;->j:Lmm0;

    iget-object p2, p1, Lem0;->k:[B

    iput-object p2, p0, Lem0;->k:[B

    iget-object p2, p1, Lem0;->l:Ljava/util/List;

    iput-object p2, p0, Lem0;->l:Ljava/util/List;

    iget-object p2, p1, Lem0;->m:Ljava/lang/Double;

    iput-object p2, p0, Lem0;->m:Ljava/lang/Double;

    iget-object p2, p1, Lem0;->n:Ljava/util/List;

    iput-object p2, p0, Lem0;->n:Ljava/util/List;

    iget-object p2, p1, Lem0;->o:Lma;

    iput-object p2, p0, Lem0;->o:Lma;

    iget-object p2, p1, Lem0;->p:Ljava/lang/Integer;

    iput-object p2, p0, Lem0;->p:Ljava/lang/Integer;

    iget-object p2, p1, Lem0;->q:Ljy0;

    iput-object p2, p0, Lem0;->q:Ljy0;

    iget-object p2, p1, Lem0;->r:Lw7;

    iput-object p2, p0, Lem0;->r:Lw7;

    iget-object p2, p1, Lem0;->s:Lfa;

    iput-object p2, p0, Lem0;->s:Lfa;

    iget-object p2, p1, Lem0;->v:Ljava/util/List;

    iput-object p2, p0, Lem0;->v:Ljava/util/List;

    iget-object p1, p1, Lem0;->w:Ljava/util/List;

    iput-object p1, p0, Lem0;->w:Ljava/util/List;

    iput-object p12, p0, Lem0;->t:Ljava/lang/String;

    return-void

    :catch_0
    move-exception v0

    move-object p0, v0

    .line 4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 5
    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 6
    :cond_0
    invoke-static {p1}, Lxa2;->f(Ljava/lang/Object;)V

    iput-object p1, p0, Lem0;->c:Ljm0;

    .line 7
    invoke-static {p2}, Lxa2;->f(Ljava/lang/Object;)V

    iput-object p2, p0, Lem0;->j:Lmm0;

    .line 8
    invoke-static {p3}, Lxa2;->f(Ljava/lang/Object;)V

    iput-object p3, p0, Lem0;->k:[B

    .line 9
    invoke-static {p4}, Lxa2;->f(Ljava/lang/Object;)V

    iput-object p4, p0, Lem0;->l:Ljava/util/List;

    iput-object p5, p0, Lem0;->m:Ljava/lang/Double;

    iput-object p6, p0, Lem0;->n:Ljava/util/List;

    iput-object p7, p0, Lem0;->o:Lma;

    iput-object p8, p0, Lem0;->p:Ljava/lang/Integer;

    iput-object p9, p0, Lem0;->q:Ljy0;

    const/4 p1, 0x0

    if-eqz p10, :cond_1

    .line 10
    :try_start_1
    invoke-static {p10}, Lw7;->a(Ljava/lang/String;)Lw7;

    move-result-object p2

    iput-object p2, p0, Lem0;->r:Lw7;
    :try_end_1
    .catch Lv7; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    move-object p0, v0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 11
    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 12
    :cond_1
    iput-object p1, p0, Lem0;->r:Lw7;

    .line 13
    :goto_0
    iput-object p11, p0, Lem0;->s:Lfa;

    move-object/from16 p2, p15

    iput-object p2, p0, Lem0;->w:Ljava/util/List;

    iput-object p1, p0, Lem0;->t:Ljava/lang/String;

    move-object p1, p14

    iput-object p1, p0, Lem0;->v:Ljava/util/List;

    return-void
.end method

.method public static a(Lorg/json/JSONObject;)Lem0;
    .locals 25

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    const-string v0, "rp"

    .line 4
    .line 5
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    const-string v2, "id"

    .line 10
    .line 11
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v3

    .line 15
    const-string v4, "name"

    .line 16
    .line 17
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v5

    .line 21
    const-string v6, "icon"

    .line 22
    .line 23
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 24
    .line 25
    .line 26
    move-result v7

    .line 27
    const/4 v8, 0x0

    .line 28
    if-eqz v7, :cond_0

    .line 29
    .line 30
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    goto :goto_0

    .line 35
    :cond_0
    move-object v0, v8

    .line 36
    :goto_0
    new-instance v10, Ljm0;

    .line 37
    .line 38
    invoke-direct {v10, v3, v5, v0}, Ljm0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    const-string v0, "user"

    .line 42
    .line 43
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v2

    .line 51
    invoke-static {v2}, Lrw1;->a(Ljava/lang/String;)[B

    .line 52
    .line 53
    .line 54
    move-result-object v2

    .line 55
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v3

    .line 59
    const-string v4, "displayName"

    .line 60
    .line 61
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v4

    .line 65
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 66
    .line 67
    .line 68
    move-result v5

    .line 69
    if-eqz v5, :cond_1

    .line 70
    .line 71
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    goto :goto_1

    .line 76
    :cond_1
    move-object v0, v8

    .line 77
    :goto_1
    new-instance v11, Lmm0;

    .line 78
    .line 79
    invoke-direct {v11, v3, v0, v4, v2}, Lmm0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)V

    .line 80
    .line 81
    .line 82
    const-string v0, "challenge"

    .line 83
    .line 84
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object v0

    .line 88
    invoke-static {v0}, Lrw1;->a(Ljava/lang/String;)[B

    .line 89
    .line 90
    .line 91
    move-result-object v12

    .line 92
    invoke-static {v12}, Lxa2;->f(Ljava/lang/Object;)V

    .line 93
    .line 94
    .line 95
    const-string v0, "pubKeyCredParams"

    .line 96
    .line 97
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 98
    .line 99
    .line 100
    move-result-object v0

    .line 101
    new-instance v13, Ljava/util/ArrayList;

    .line 102
    .line 103
    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 104
    .line 105
    .line 106
    const/4 v2, 0x0

    .line 107
    move v3, v2

    .line 108
    :goto_2
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    .line 109
    .line 110
    .line 111
    move-result v4

    .line 112
    if-ge v3, v4, :cond_3

    .line 113
    .line 114
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    .line 115
    .line 116
    .line 117
    move-result-object v4

    .line 118
    :try_start_0
    new-instance v5, Lhm0;

    .line 119
    .line 120
    const-string v6, "type"

    .line 121
    .line 122
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 123
    .line 124
    .line 125
    move-result-object v6

    .line 126
    const-string v7, "alg"

    .line 127
    .line 128
    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    .line 129
    .line 130
    .line 131
    move-result v4

    .line 132
    invoke-direct {v5, v6, v4}, Lhm0;-><init>(Ljava/lang/String;I)V

    .line 133
    .line 134
    .line 135
    new-instance v4, Lmp2;

    .line 136
    .line 137
    invoke-direct {v4, v5}, Lmp2;-><init>(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 138
    .line 139
    .line 140
    goto :goto_3

    .line 141
    :catch_0
    sget-object v4, Lko2;->c:Lko2;

    .line 142
    .line 143
    :goto_3
    invoke-virtual {v4}, Lip2;->a()Z

    .line 144
    .line 145
    .line 146
    move-result v5

    .line 147
    if-eqz v5, :cond_2

    .line 148
    .line 149
    invoke-virtual {v4}, Lip2;->b()Ljava/lang/Object;

    .line 150
    .line 151
    .line 152
    move-result-object v4

    .line 153
    check-cast v4, Lhm0;

    .line 154
    .line 155
    invoke-virtual {v13, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 156
    .line 157
    .line 158
    :cond_2
    add-int/lit8 v3, v3, 0x1

    .line 159
    .line 160
    goto :goto_2

    .line 161
    :cond_3
    const-string v0, "timeout"

    .line 162
    .line 163
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 164
    .line 165
    .line 166
    move-result v3

    .line 167
    if-eqz v3, :cond_4

    .line 168
    .line 169
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    .line 170
    .line 171
    .line 172
    move-result-wide v3

    .line 173
    const-wide v5, 0x408f400000000000L    # 1000.0

    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    div-double/2addr v3, v5

    .line 179
    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 180
    .line 181
    .line 182
    move-result-object v0

    .line 183
    move-object v14, v0

    .line 184
    goto :goto_4

    .line 185
    :cond_4
    move-object v14, v8

    .line 186
    :goto_4
    const-string v0, "excludeCredentials"

    .line 187
    .line 188
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 189
    .line 190
    .line 191
    move-result v3

    .line 192
    if-eqz v3, :cond_6

    .line 193
    .line 194
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 195
    .line 196
    .line 197
    move-result-object v0

    .line 198
    new-instance v3, Ljava/util/ArrayList;

    .line 199
    .line 200
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 201
    .line 202
    .line 203
    move v4, v2

    .line 204
    :goto_5
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    .line 205
    .line 206
    .line 207
    move-result v5

    .line 208
    if-ge v4, v5, :cond_5

    .line 209
    .line 210
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    .line 211
    .line 212
    .line 213
    move-result-object v5

    .line 214
    invoke-static {v5}, Lfm0;->a(Lorg/json/JSONObject;)Lfm0;

    .line 215
    .line 216
    .line 217
    move-result-object v5

    .line 218
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 219
    .line 220
    .line 221
    add-int/lit8 v4, v4, 0x1

    .line 222
    .line 223
    goto :goto_5

    .line 224
    :cond_5
    move-object v15, v3

    .line 225
    goto :goto_6

    .line 226
    :cond_6
    move-object v15, v8

    .line 227
    :goto_6
    const-string v0, "authenticatorSelection"

    .line 228
    .line 229
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 230
    .line 231
    .line 232
    move-result v3

    .line 233
    if-eqz v3, :cond_b

    .line 234
    .line 235
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 236
    .line 237
    .line 238
    move-result-object v0

    .line 239
    const-string v3, "authenticatorAttachment"

    .line 240
    .line 241
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 242
    .line 243
    .line 244
    move-result v4

    .line 245
    if-eqz v4, :cond_7

    .line 246
    .line 247
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 248
    .line 249
    .line 250
    move-result-object v3

    .line 251
    goto :goto_7

    .line 252
    :cond_7
    move-object v3, v8

    .line 253
    :goto_7
    const-string v4, "residentKey"

    .line 254
    .line 255
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 256
    .line 257
    .line 258
    move-result v5

    .line 259
    if-eqz v5, :cond_8

    .line 260
    .line 261
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 262
    .line 263
    .line 264
    move-result-object v4

    .line 265
    goto :goto_8

    .line 266
    :cond_8
    move-object v4, v8

    .line 267
    :goto_8
    const-string v5, "requireResidentKey"

    .line 268
    .line 269
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 270
    .line 271
    .line 272
    move-result v6

    .line 273
    if-eqz v6, :cond_9

    .line 274
    .line 275
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    .line 276
    .line 277
    .line 278
    move-result v5

    .line 279
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 280
    .line 281
    .line 282
    move-result-object v5

    .line 283
    goto :goto_9

    .line 284
    :cond_9
    move-object v5, v8

    .line 285
    :goto_9
    const-string v6, "userVerification"

    .line 286
    .line 287
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 288
    .line 289
    .line 290
    move-result v7

    .line 291
    if-eqz v7, :cond_a

    .line 292
    .line 293
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 294
    .line 295
    .line 296
    move-result-object v0

    .line 297
    goto :goto_a

    .line 298
    :cond_a
    move-object v0, v8

    .line 299
    :goto_a
    new-instance v6, Lma;

    .line 300
    .line 301
    invoke-direct {v6, v3, v5, v0, v4}, Lma;-><init>(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;Ljava/lang/String;)V

    .line 302
    .line 303
    .line 304
    move-object/from16 v16, v6

    .line 305
    .line 306
    goto :goto_b

    .line 307
    :cond_b
    move-object/from16 v16, v8

    .line 308
    .line 309
    :goto_b
    const-string v0, "extensions"

    .line 310
    .line 311
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 312
    .line 313
    .line 314
    move-result v3

    .line 315
    if-eqz v3, :cond_c

    .line 316
    .line 317
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 318
    .line 319
    .line 320
    move-result-object v0

    .line 321
    invoke-static {v0}, Lfa;->a(Lorg/json/JSONObject;)Lfa;

    .line 322
    .line 323
    .line 324
    move-result-object v0

    .line 325
    move-object/from16 v20, v0

    .line 326
    .line 327
    goto :goto_c

    .line 328
    :cond_c
    move-object/from16 v20, v8

    .line 329
    .line 330
    :goto_c
    const-string v0, "attestation"

    .line 331
    .line 332
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 333
    .line 334
    .line 335
    move-result v3

    .line 336
    const-string v4, "PKCCreationOptions"

    .line 337
    .line 338
    if-eqz v3, :cond_d

    .line 339
    .line 340
    :try_start_1
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 341
    .line 342
    .line 343
    move-result-object v0

    .line 344
    invoke-static {v0}, Lw7;->a(Ljava/lang/String;)Lw7;

    .line 345
    .line 346
    .line 347
    move-result-object v0
    :try_end_1
    .catch Lv7; {:try_start_1 .. :try_end_1} :catch_1

    .line 348
    :goto_d
    move-object v3, v0

    .line 349
    goto :goto_e

    .line 350
    :catch_1
    move-exception v0

    .line 351
    const-string v3, "Invalid AttestationConveyancePreference"

    .line 352
    .line 353
    invoke-static {v4, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 354
    .line 355
    .line 356
    sget-object v0, Lw7;->j:Lw7;

    .line 357
    .line 358
    goto :goto_d

    .line 359
    :cond_d
    move-object v3, v8

    .line 360
    :goto_e
    const-string v0, "attestationFormats"

    .line 361
    .line 362
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 363
    .line 364
    .line 365
    move-result v5

    .line 366
    if-eqz v5, :cond_f

    .line 367
    .line 368
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 369
    .line 370
    .line 371
    move-result-object v0

    .line 372
    new-instance v5, Ljava/util/ArrayList;

    .line 373
    .line 374
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 375
    .line 376
    .line 377
    move v6, v2

    .line 378
    :goto_f
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    .line 379
    .line 380
    .line 381
    move-result v7

    .line 382
    if-ge v6, v7, :cond_e

    .line 383
    .line 384
    invoke-virtual {v0, v6}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    .line 385
    .line 386
    .line 387
    move-result-object v7

    .line 388
    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 389
    .line 390
    .line 391
    add-int/lit8 v6, v6, 0x1

    .line 392
    .line 393
    goto :goto_f

    .line 394
    :cond_e
    move-object/from16 v23, v5

    .line 395
    .line 396
    goto :goto_10

    .line 397
    :cond_f
    move-object/from16 v23, v8

    .line 398
    .line 399
    :goto_10
    const-string v0, "hints"

    .line 400
    .line 401
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 402
    .line 403
    .line 404
    move-result v5

    .line 405
    if-eqz v5, :cond_11

    .line 406
    .line 407
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 408
    .line 409
    .line 410
    move-result-object v5

    .line 411
    new-instance v6, Ljava/util/ArrayList;

    .line 412
    .line 413
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 414
    .line 415
    .line 416
    :goto_11
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    .line 417
    .line 418
    .line 419
    move-result v0

    .line 420
    if-ge v2, v0, :cond_10

    .line 421
    .line 422
    :try_start_2
    invoke-virtual {v5, v2}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    .line 423
    .line 424
    .line 425
    move-result-object v0

    .line 426
    invoke-static {v0}, Lgm0;->a(Ljava/lang/String;)Lgm0;

    .line 427
    .line 428
    .line 429
    move-result-object v0

    .line 430
    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_2

    .line 431
    .line 432
    .line 433
    goto :goto_12

    .line 434
    :catch_2
    move-exception v0

    .line 435
    const-string v7, "Invalid PublicKeyCredentialHints"

    .line 436
    .line 437
    invoke-static {v4, v7, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 438
    .line 439
    .line 440
    :goto_12
    add-int/lit8 v2, v2, 0x1

    .line 441
    .line 442
    goto :goto_11

    .line 443
    :cond_10
    move-object/from16 v24, v6

    .line 444
    .line 445
    goto :goto_13

    .line 446
    :cond_11
    move-object/from16 v24, v8

    .line 447
    .line 448
    :goto_13
    const-string v0, "requestId"

    .line 449
    .line 450
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 451
    .line 452
    .line 453
    move-result v2

    .line 454
    if-eqz v2, :cond_12

    .line 455
    .line 456
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    .line 457
    .line 458
    .line 459
    move-result v0

    .line 460
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 461
    .line 462
    .line 463
    move-result-object v0

    .line 464
    move-object/from16 v17, v0

    .line 465
    .line 466
    goto :goto_14

    .line 467
    :cond_12
    move-object/from16 v17, v8

    .line 468
    .line 469
    :goto_14
    new-instance v9, Lem0;

    .line 470
    .line 471
    if-nez v3, :cond_13

    .line 472
    .line 473
    :goto_15
    move-object/from16 v19, v8

    .line 474
    .line 475
    goto :goto_16

    .line 476
    :cond_13
    iget-object v8, v3, Lw7;->c:Ljava/lang/String;

    .line 477
    .line 478
    goto :goto_15

    .line 479
    :goto_16
    const/16 v21, 0x0

    .line 480
    .line 481
    const/16 v22, 0x0

    .line 482
    .line 483
    const/16 v18, 0x0

    .line 484
    .line 485
    invoke-direct/range {v9 .. v24}, Lem0;-><init>(Ljm0;Lmm0;[BLjava/util/ArrayList;Ljava/lang/Double;Ljava/util/ArrayList;Lma;Ljava/lang/Integer;Ljy0;Ljava/lang/String;Lfa;Ljava/lang/String;Landroid/os/ResultReceiver;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    .line 486
    .line 487
    .line 488
    return-object v9
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 6

    .line 1
    instance-of v0, p1, Lem0;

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
    check-cast p1, Lem0;

    .line 8
    .line 9
    iget-object v0, p1, Lem0;->v:Ljava/util/List;

    .line 10
    .line 11
    iget-object v2, p1, Lem0;->n:Ljava/util/List;

    .line 12
    .line 13
    iget-object v3, p0, Lem0;->c:Ljm0;

    .line 14
    .line 15
    iget-object v4, p1, Lem0;->c:Ljm0;

    .line 16
    .line 17
    invoke-static {v3, v4}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    move-result v3

    .line 21
    if-eqz v3, :cond_5

    .line 22
    .line 23
    iget-object v3, p0, Lem0;->j:Lmm0;

    .line 24
    .line 25
    iget-object v4, p1, Lem0;->j:Lmm0;

    .line 26
    .line 27
    invoke-static {v3, v4}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    move-result v3

    .line 31
    if-eqz v3, :cond_5

    .line 32
    .line 33
    iget-object v3, p0, Lem0;->k:[B

    .line 34
    .line 35
    iget-object v4, p1, Lem0;->k:[B

    .line 36
    .line 37
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    .line 38
    .line 39
    .line 40
    move-result v3

    .line 41
    if-eqz v3, :cond_5

    .line 42
    .line 43
    iget-object v3, p0, Lem0;->m:Ljava/lang/Double;

    .line 44
    .line 45
    iget-object v4, p1, Lem0;->m:Ljava/lang/Double;

    .line 46
    .line 47
    invoke-static {v3, v4}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    move-result v3

    .line 51
    if-eqz v3, :cond_5

    .line 52
    .line 53
    iget-object v3, p1, Lem0;->l:Ljava/util/List;

    .line 54
    .line 55
    iget-object v4, p0, Lem0;->l:Ljava/util/List;

    .line 56
    .line 57
    invoke-interface {v4, v3}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    .line 58
    .line 59
    .line 60
    move-result v5

    .line 61
    if-eqz v5, :cond_5

    .line 62
    .line 63
    invoke-interface {v3, v4}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    .line 64
    .line 65
    .line 66
    move-result v3

    .line 67
    if-eqz v3, :cond_5

    .line 68
    .line 69
    iget-object v3, p0, Lem0;->n:Ljava/util/List;

    .line 70
    .line 71
    if-nez v3, :cond_1

    .line 72
    .line 73
    if-eqz v2, :cond_2

    .line 74
    .line 75
    :cond_1
    if-eqz v3, :cond_5

    .line 76
    .line 77
    if-eqz v2, :cond_5

    .line 78
    .line 79
    invoke-interface {v3, v2}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    .line 80
    .line 81
    .line 82
    move-result v4

    .line 83
    if-eqz v4, :cond_5

    .line 84
    .line 85
    invoke-interface {v2, v3}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    .line 86
    .line 87
    .line 88
    move-result v2

    .line 89
    if-eqz v2, :cond_5

    .line 90
    .line 91
    :cond_2
    iget-object v2, p0, Lem0;->o:Lma;

    .line 92
    .line 93
    iget-object v3, p1, Lem0;->o:Lma;

    .line 94
    .line 95
    invoke-static {v2, v3}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 96
    .line 97
    .line 98
    move-result v2

    .line 99
    if-eqz v2, :cond_5

    .line 100
    .line 101
    iget-object v2, p0, Lem0;->p:Ljava/lang/Integer;

    .line 102
    .line 103
    iget-object v3, p1, Lem0;->p:Ljava/lang/Integer;

    .line 104
    .line 105
    invoke-static {v2, v3}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 106
    .line 107
    .line 108
    move-result v2

    .line 109
    if-eqz v2, :cond_5

    .line 110
    .line 111
    iget-object v2, p0, Lem0;->q:Ljy0;

    .line 112
    .line 113
    iget-object v3, p1, Lem0;->q:Ljy0;

    .line 114
    .line 115
    invoke-static {v2, v3}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 116
    .line 117
    .line 118
    move-result v2

    .line 119
    if-eqz v2, :cond_5

    .line 120
    .line 121
    iget-object v2, p0, Lem0;->r:Lw7;

    .line 122
    .line 123
    iget-object v3, p1, Lem0;->r:Lw7;

    .line 124
    .line 125
    invoke-static {v2, v3}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 126
    .line 127
    .line 128
    move-result v2

    .line 129
    if-eqz v2, :cond_5

    .line 130
    .line 131
    iget-object v2, p0, Lem0;->s:Lfa;

    .line 132
    .line 133
    iget-object v3, p1, Lem0;->s:Lfa;

    .line 134
    .line 135
    invoke-static {v2, v3}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 136
    .line 137
    .line 138
    move-result v2

    .line 139
    if-eqz v2, :cond_5

    .line 140
    .line 141
    iget-object v2, p0, Lem0;->t:Ljava/lang/String;

    .line 142
    .line 143
    iget-object v3, p1, Lem0;->t:Ljava/lang/String;

    .line 144
    .line 145
    invoke-static {v2, v3}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 146
    .line 147
    .line 148
    move-result v2

    .line 149
    if-eqz v2, :cond_5

    .line 150
    .line 151
    iget-object v2, p0, Lem0;->v:Ljava/util/List;

    .line 152
    .line 153
    if-nez v2, :cond_3

    .line 154
    .line 155
    if-eqz v0, :cond_4

    .line 156
    .line 157
    :cond_3
    if-eqz v2, :cond_5

    .line 158
    .line 159
    if-eqz v0, :cond_5

    .line 160
    .line 161
    invoke-interface {v2, v0}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    .line 162
    .line 163
    .line 164
    move-result v3

    .line 165
    if-eqz v3, :cond_5

    .line 166
    .line 167
    invoke-interface {v0, v2}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    .line 168
    .line 169
    .line 170
    move-result v0

    .line 171
    if-eqz v0, :cond_5

    .line 172
    .line 173
    :cond_4
    iget-object p0, p0, Lem0;->w:Ljava/util/List;

    .line 174
    .line 175
    iget-object p1, p1, Lem0;->w:Ljava/util/List;

    .line 176
    .line 177
    invoke-static {p0, p1}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 178
    .line 179
    .line 180
    move-result p0

    .line 181
    if-eqz p0, :cond_5

    .line 182
    .line 183
    const/4 p0, 0x1

    .line 184
    return p0

    .line 185
    :cond_5
    return v1
.end method

.method public final hashCode()I
    .locals 15

    .line 1
    iget-object v0, p0, Lem0;->k:[B

    .line 2
    .line 3
    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 8
    .line 9
    .line 10
    move-result-object v3

    .line 11
    iget-object v13, p0, Lem0;->v:Ljava/util/List;

    .line 12
    .line 13
    iget-object v14, p0, Lem0;->w:Ljava/util/List;

    .line 14
    .line 15
    iget-object v1, p0, Lem0;->c:Ljm0;

    .line 16
    .line 17
    iget-object v2, p0, Lem0;->j:Lmm0;

    .line 18
    .line 19
    iget-object v4, p0, Lem0;->l:Ljava/util/List;

    .line 20
    .line 21
    iget-object v5, p0, Lem0;->m:Ljava/lang/Double;

    .line 22
    .line 23
    iget-object v6, p0, Lem0;->n:Ljava/util/List;

    .line 24
    .line 25
    iget-object v7, p0, Lem0;->o:Lma;

    .line 26
    .line 27
    iget-object v8, p0, Lem0;->p:Ljava/lang/Integer;

    .line 28
    .line 29
    iget-object v9, p0, Lem0;->q:Ljy0;

    .line 30
    .line 31
    iget-object v10, p0, Lem0;->r:Lw7;

    .line 32
    .line 33
    iget-object v11, p0, Lem0;->s:Lfa;

    .line 34
    .line 35
    iget-object v12, p0, Lem0;->t:Ljava/lang/String;

    .line 36
    .line 37
    filled-new-array/range {v1 .. v14}, [Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    invoke-static {p0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    .line 42
    .line 43
    .line 44
    move-result p0

    .line 45
    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 26

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lem0;->c:Ljm0;

    .line 4
    .line 5
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    iget-object v2, v0, Lem0;->j:Lmm0;

    .line 10
    .line 11
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    iget-object v3, v0, Lem0;->k:[B

    .line 16
    .line 17
    invoke-static {v3}, Lrw1;->b([B)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v3

    .line 21
    iget-object v4, v0, Lem0;->l:Ljava/util/List;

    .line 22
    .line 23
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v4

    .line 27
    iget-object v5, v0, Lem0;->n:Ljava/util/List;

    .line 28
    .line 29
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v5

    .line 33
    iget-object v6, v0, Lem0;->o:Lma;

    .line 34
    .line 35
    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v6

    .line 39
    iget-object v7, v0, Lem0;->q:Ljy0;

    .line 40
    .line 41
    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v7

    .line 45
    iget-object v8, v0, Lem0;->r:Lw7;

    .line 46
    .line 47
    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v8

    .line 51
    iget-object v9, v0, Lem0;->s:Lfa;

    .line 52
    .line 53
    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v9

    .line 57
    iget-object v10, v0, Lem0;->v:Ljava/util/List;

    .line 58
    .line 59
    invoke-static {v10}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v10

    .line 63
    iget-object v11, v0, Lem0;->w:Ljava/util/List;

    .line 64
    .line 65
    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v11

    .line 69
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 70
    .line 71
    .line 72
    move-result v12

    .line 73
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 74
    .line 75
    .line 76
    move-result v13

    .line 77
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v14

    .line 81
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    .line 82
    .line 83
    .line 84
    move-result v14

    .line 85
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 86
    .line 87
    .line 88
    move-result v15

    .line 89
    move/from16 v16, v12

    .line 90
    .line 91
    iget-object v12, v0, Lem0;->m:Ljava/lang/Double;

    .line 92
    .line 93
    invoke-static {v12}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object v17

    .line 97
    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->length()I

    .line 98
    .line 99
    .line 100
    move-result v17

    .line 101
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    .line 102
    .line 103
    .line 104
    move-result v18

    .line 105
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    .line 106
    .line 107
    .line 108
    move-result v19

    .line 109
    iget-object v0, v0, Lem0;->p:Ljava/lang/Integer;

    .line 110
    .line 111
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 112
    .line 113
    .line 114
    move-result-object v20

    .line 115
    invoke-virtual/range {v20 .. v20}, Ljava/lang/String;->length()I

    .line 116
    .line 117
    .line 118
    move-result v20

    .line 119
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    .line 120
    .line 121
    .line 122
    move-result v21

    .line 123
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    .line 124
    .line 125
    .line 126
    move-result v22

    .line 127
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    .line 128
    .line 129
    .line 130
    move-result v23

    .line 131
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    .line 132
    .line 133
    .line 134
    move-result v24

    .line 135
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    .line 136
    .line 137
    .line 138
    move-result v25

    .line 139
    add-int/lit8 v16, v16, 0x31

    .line 140
    .line 141
    add-int v16, v16, v13

    .line 142
    .line 143
    add-int/lit8 v16, v16, 0xe

    .line 144
    .line 145
    add-int v16, v16, v14

    .line 146
    .line 147
    add-int/lit8 v16, v16, 0xf

    .line 148
    .line 149
    add-int v16, v16, v15

    .line 150
    .line 151
    add-int/lit8 v16, v16, 0x13

    .line 152
    .line 153
    add-int v16, v16, v17

    .line 154
    .line 155
    add-int/lit8 v16, v16, 0x10

    .line 156
    .line 157
    add-int v16, v16, v18

    .line 158
    .line 159
    add-int/lit8 v16, v16, 0x1b

    .line 160
    .line 161
    add-int v16, v16, v19

    .line 162
    .line 163
    add-int/lit8 v16, v16, 0xe

    .line 164
    .line 165
    add-int v16, v16, v20

    .line 166
    .line 167
    add-int/lit8 v16, v16, 0x11

    .line 168
    .line 169
    add-int v16, v16, v21

    .line 170
    .line 171
    add-int/lit8 v16, v16, 0x24

    .line 172
    .line 173
    add-int v16, v16, v22

    .line 174
    .line 175
    add-int/lit8 v16, v16, 0x1d

    .line 176
    .line 177
    add-int v16, v16, v23

    .line 178
    .line 179
    add-int/lit8 v16, v16, 0x17

    .line 180
    .line 181
    add-int v16, v16, v24

    .line 182
    .line 183
    add-int/lit8 v16, v16, 0xa

    .line 184
    .line 185
    add-int v16, v16, v25

    .line 186
    .line 187
    new-instance v13, Ljava/lang/StringBuilder;

    .line 188
    .line 189
    add-int/lit8 v14, v16, 0x1

    .line 190
    .line 191
    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 192
    .line 193
    .line 194
    const-string v14, "PublicKeyCredentialCreationOptions{\n rp="

    .line 195
    .line 196
    const-string v15, ", \n user="

    .line 197
    .line 198
    invoke-static {v13, v14, v1, v15, v2}, Lj01;->r(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 199
    .line 200
    .line 201
    const-string v1, ", \n challenge="

    .line 202
    .line 203
    const-string v2, ", \n parameters="

    .line 204
    .line 205
    invoke-static {v13, v1, v3, v2, v4}, Lj01;->r(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    .line 207
    .line 208
    const-string v1, ", \n timeoutSeconds="

    .line 209
    .line 210
    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 211
    .line 212
    .line 213
    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 214
    .line 215
    .line 216
    const-string v1, ", \n excludeList="

    .line 217
    .line 218
    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 219
    .line 220
    .line 221
    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 222
    .line 223
    .line 224
    const-string v1, ", \n authenticatorSelection="

    .line 225
    .line 226
    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 227
    .line 228
    .line 229
    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 230
    .line 231
    .line 232
    const-string v1, ", \n requestId="

    .line 233
    .line 234
    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 235
    .line 236
    .line 237
    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 238
    .line 239
    .line 240
    const-string v0, ", \n tokenBinding="

    .line 241
    .line 242
    const-string v1, ", \n attestationConveyancePreference="

    .line 243
    .line 244
    invoke-static {v13, v0, v7, v1, v8}, Lj01;->r(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 245
    .line 246
    .line 247
    const-string v0, ", \n authenticationExtensions="

    .line 248
    .line 249
    const-string v1, ", \n attestationFormats="

    .line 250
    .line 251
    invoke-static {v13, v0, v9, v1, v10}, Lj01;->r(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 252
    .line 253
    .line 254
    const-string v0, ", \n hints="

    .line 255
    .line 256
    const-string v1, "}"

    .line 257
    .line 258
    invoke-static {v13, v0, v11, v1}, Lqt0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 259
    .line 260
    .line 261
    move-result-object v0

    .line 262
    return-object v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 4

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
    iget-object v2, p0, Lem0;->c:Ljm0;

    .line 9
    .line 10
    invoke-static {p1, v1, v2, p2}, Lnb2;->f(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 11
    .line 12
    .line 13
    const/4 v1, 0x3

    .line 14
    iget-object v2, p0, Lem0;->j:Lmm0;

    .line 15
    .line 16
    invoke-static {p1, v1, v2, p2}, Lnb2;->f(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 17
    .line 18
    .line 19
    const/4 v1, 0x4

    .line 20
    iget-object v2, p0, Lem0;->k:[B

    .line 21
    .line 22
    invoke-static {p1, v1, v2}, Lnb2;->b(Landroid/os/Parcel;I[B)V

    .line 23
    .line 24
    .line 25
    const/4 v1, 0x5

    .line 26
    iget-object v2, p0, Lem0;->l:Ljava/util/List;

    .line 27
    .line 28
    invoke-static {p1, v1, v2}, Lnb2;->i(Landroid/os/Parcel;ILjava/util/List;)V

    .line 29
    .line 30
    .line 31
    const/16 v1, 0x8

    .line 32
    .line 33
    iget-object v2, p0, Lem0;->m:Ljava/lang/Double;

    .line 34
    .line 35
    if-nez v2, :cond_0

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_0
    const/4 v3, 0x6

    .line 39
    invoke-static {p1, v3, v1}, Lnb2;->j(Landroid/os/Parcel;II)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    .line 43
    .line 44
    .line 45
    move-result-wide v2

    .line 46
    invoke-virtual {p1, v2, v3}, Landroid/os/Parcel;->writeDouble(D)V

    .line 47
    .line 48
    .line 49
    :goto_0
    const/4 v2, 0x7

    .line 50
    iget-object v3, p0, Lem0;->n:Ljava/util/List;

    .line 51
    .line 52
    invoke-static {p1, v2, v3}, Lnb2;->i(Landroid/os/Parcel;ILjava/util/List;)V

    .line 53
    .line 54
    .line 55
    iget-object v2, p0, Lem0;->o:Lma;

    .line 56
    .line 57
    invoke-static {p1, v1, v2, p2}, Lnb2;->f(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 58
    .line 59
    .line 60
    const/16 v1, 0x9

    .line 61
    .line 62
    iget-object v2, p0, Lem0;->p:Ljava/lang/Integer;

    .line 63
    .line 64
    invoke-static {p1, v1, v2}, Lnb2;->e(Landroid/os/Parcel;ILjava/lang/Integer;)V

    .line 65
    .line 66
    .line 67
    const/16 v1, 0xa

    .line 68
    .line 69
    iget-object v2, p0, Lem0;->q:Ljy0;

    .line 70
    .line 71
    invoke-static {p1, v1, v2, p2}, Lnb2;->f(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 72
    .line 73
    .line 74
    iget-object v1, p0, Lem0;->r:Lw7;

    .line 75
    .line 76
    if-nez v1, :cond_1

    .line 77
    .line 78
    const/4 v1, 0x0

    .line 79
    goto :goto_1

    .line 80
    :cond_1
    iget-object v1, v1, Lw7;->c:Ljava/lang/String;

    .line 81
    .line 82
    :goto_1
    const/16 v2, 0xb

    .line 83
    .line 84
    invoke-static {p1, v2, v1}, Lnb2;->g(Landroid/os/Parcel;ILjava/lang/String;)V

    .line 85
    .line 86
    .line 87
    const/16 v1, 0xc

    .line 88
    .line 89
    iget-object v2, p0, Lem0;->s:Lfa;

    .line 90
    .line 91
    invoke-static {p1, v1, v2, p2}, Lnb2;->f(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 92
    .line 93
    .line 94
    const/16 v1, 0xd

    .line 95
    .line 96
    iget-object v2, p0, Lem0;->t:Ljava/lang/String;

    .line 97
    .line 98
    invoke-static {p1, v1, v2}, Lnb2;->g(Landroid/os/Parcel;ILjava/lang/String;)V

    .line 99
    .line 100
    .line 101
    const/16 v1, 0xe

    .line 102
    .line 103
    iget-object v2, p0, Lem0;->u:Landroid/os/ResultReceiver;

    .line 104
    .line 105
    invoke-static {p1, v1, v2, p2}, Lnb2;->f(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 106
    .line 107
    .line 108
    iget-object p2, p0, Lem0;->v:Ljava/util/List;

    .line 109
    .line 110
    if-nez p2, :cond_2

    .line 111
    .line 112
    goto :goto_2

    .line 113
    :cond_2
    const/16 v1, 0xf

    .line 114
    .line 115
    invoke-static {p1, v1}, Lnb2;->k(Landroid/os/Parcel;I)I

    .line 116
    .line 117
    .line 118
    move-result v1

    .line 119
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 120
    .line 121
    .line 122
    invoke-static {p1, v1}, Lnb2;->l(Landroid/os/Parcel;I)V

    .line 123
    .line 124
    .line 125
    :goto_2
    const/16 p2, 0x10

    .line 126
    .line 127
    iget-object p0, p0, Lem0;->w:Ljava/util/List;

    .line 128
    .line 129
    invoke-static {p1, p2, p0}, Lnb2;->i(Landroid/os/Parcel;ILjava/util/List;)V

    .line 130
    .line 131
    .line 132
    invoke-static {p1, v0}, Lnb2;->l(Landroid/os/Parcel;I)V

    .line 133
    .line 134
    .line 135
    return-void
.end method
