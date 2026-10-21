.class public abstract Lgl2;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lsn2;


# instance fields
.field public final c:Lgl2;

.field public final j:Ljava/util/UUID;

.field public final k:Ljava/lang/String;

.field public final l:Ljava/lang/String;

.field public m:Ljava/lang/Thread;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lgl2;Lpn2;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lgl2;->l:Ljava/lang/String;

    .line 5
    .line 6
    iput-object p2, p0, Lgl2;->c:Lgl2;

    .line 7
    .line 8
    iget-object p1, p2, Lgl2;->j:Ljava/util/UUID;

    .line 9
    .line 10
    iput-object p1, p0, Lgl2;->j:Ljava/util/UUID;

    .line 11
    .line 12
    iget-object p1, p2, Lgl2;->k:Ljava/lang/String;

    .line 13
    .line 14
    iput-object p1, p0, Lgl2;->k:Ljava/lang/String;

    .line 15
    .line 16
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    iput-object p1, p0, Lgl2;->m:Ljava/lang/Thread;

    .line 21
    .line 22
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/UUID;Ljava/lang/String;Lpn2;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgl2;->l:Ljava/lang/String;

    const/4 p1, 0x0

    iput-object p1, p0, Lgl2;->c:Lgl2;

    iput-object p2, p0, Lgl2;->j:Ljava/util/UUID;

    iput-object p3, p0, Lgl2;->k:Ljava/lang/String;

    .line 24
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 25
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    iput-object p1, p0, Lgl2;->m:Ljava/lang/Thread;

    return-void
.end method

.method public static b(Ljava/util/UUID;)Ljava/lang/String;
    .locals 2

    .line 1
    invoke-virtual {p0}, Ljava/util/UUID;->getLeastSignificantBits()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    const/4 p0, 0x1

    .line 6
    ushr-long/2addr v0, p0

    .line 7
    const/16 p0, 0x24

    .line 8
    .line 9
    invoke-static {v0, v1, p0}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    const-string v0, "tk-trace-id: "

    .line 18
    .line 19
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    return-object p0
.end method


# virtual methods
.method public final close()V
    .locals 5

    .line 1
    invoke-static {}, Lbm2;->c()Lpn2;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v1, v0, Lpn2;->b:Lsn2;

    .line 6
    .line 7
    iget-object v2, p0, Lgl2;->l:Ljava/lang/String;

    .line 8
    .line 9
    if-eqz v1, :cond_1

    .line 10
    .line 11
    if-ne p0, v1, :cond_0

    .line 12
    .line 13
    check-cast v1, Lgl2;

    .line 14
    .line 15
    iget-object v1, v1, Lgl2;->c:Lgl2;

    .line 16
    .line 17
    invoke-static {v0, v1}, Lbm2;->b(Lpn2;Lsn2;)Lsn2;

    .line 18
    .line 19
    .line 20
    const/4 v0, 0x0

    .line 21
    iput-object v0, p0, Lgl2;->m:Ljava/lang/Thread;

    .line 22
    .line 23
    return-void

    .line 24
    :cond_0
    check-cast v1, Lgl2;

    .line 25
    .line 26
    iget-object p0, v1, Lgl2;->l:Ljava/lang/String;

    .line 27
    .line 28
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 33
    .line 34
    .line 35
    move-result v1

    .line 36
    add-int/lit8 v0, v0, 0x4f

    .line 37
    .line 38
    add-int/2addr v0, v1

    .line 39
    new-instance v1, Lyq;

    .line 40
    .line 41
    new-instance v3, Ljava/lang/StringBuilder;

    .line 42
    .line 43
    add-int/lit8 v0, v0, 0x1

    .line 44
    .line 45
    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 46
    .line 47
    .line 48
    const-string v0, "Tried to end span "

    .line 49
    .line 50
    const-string v4, ", but that span is not the current span. The current span is "

    .line 51
    .line 52
    invoke-static {v3, v0, v2, v4, p0}, Lj01;->r(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    const-string p0, "."

    .line 56
    .line 57
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    .line 59
    .line 60
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object p0

    .line 64
    invoke-direct {v1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    throw v1

    .line 68
    :cond_1
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 69
    .line 70
    .line 71
    move-result p0

    .line 72
    new-instance v0, Lyq;

    .line 73
    .line 74
    new-instance v1, Ljava/lang/StringBuilder;

    .line 75
    .line 76
    add-int/lit8 p0, p0, 0x65

    .line 77
    .line 78
    invoke-direct {v1, p0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 79
    .line 80
    .line 81
    const-string p0, "Tried to end ["

    .line 82
    .line 83
    const-string v3, "], but no trace was active. This is caused by mismatched or missing calls to beginSpan."

    .line 84
    .line 85
    invoke-static {v1, p0, v2, v3}, Lqt0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object p0

    .line 89
    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 90
    .line 91
    .line 92
    throw v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 20

    .line 1
    sget-object v0, Lbm2;->a:Ljava/util/concurrent/atomic/AtomicReference;

    .line 2
    .line 3
    const/4 v2, 0x0

    .line 4
    const/4 v3, 0x0

    .line 5
    move-object/from16 v1, p0

    .line 6
    .line 7
    :cond_0
    :goto_0
    if-eqz v1, :cond_1

    .line 8
    .line 9
    add-int/lit8 v2, v2, 0x1

    .line 10
    .line 11
    iget-object v4, v1, Lgl2;->l:Ljava/lang/String;

    .line 12
    .line 13
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 14
    .line 15
    .line 16
    move-result v4

    .line 17
    add-int/2addr v3, v4

    .line 18
    iget-object v1, v1, Lgl2;->c:Lgl2;

    .line 19
    .line 20
    if-eqz v1, :cond_0

    .line 21
    .line 22
    add-int/lit8 v3, v3, 0x4

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_1
    const/16 v1, 0xfa

    .line 26
    .line 27
    const/4 v4, 0x4

    .line 28
    const-string v5, " -> "

    .line 29
    .line 30
    if-le v2, v1, :cond_1d

    .line 31
    .line 32
    add-int/lit8 v1, v2, -0x1

    .line 33
    .line 34
    new-array v6, v2, [Ljava/lang/String;

    .line 35
    .line 36
    move-object/from16 v7, p0

    .line 37
    .line 38
    :goto_1
    if-ltz v1, :cond_2

    .line 39
    .line 40
    iget-object v8, v7, Lgl2;->l:Ljava/lang/String;

    .line 41
    .line 42
    aput-object v8, v6, v1

    .line 43
    .line 44
    iget-object v7, v7, Lgl2;->c:Lgl2;

    .line 45
    .line 46
    add-int/lit8 v1, v1, -0x1

    .line 47
    .line 48
    goto :goto_1

    .line 49
    :cond_2
    new-instance v1, La0;

    .line 50
    .line 51
    const/16 v7, 0xa

    .line 52
    .line 53
    invoke-direct {v1, v4, v7}, La0;-><init>(II)V

    .line 54
    .line 55
    .line 56
    invoke-virtual {v6}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object v7

    .line 60
    check-cast v7, [Ljava/lang/Object;

    .line 61
    .line 62
    invoke-static {v2, v7}, Lor2;->h(I[Ljava/lang/Object;)Lor2;

    .line 63
    .line 64
    .line 65
    move-result-object v7

    .line 66
    invoke-virtual {v7}, Lwq2;->a()Lq01;

    .line 67
    .line 68
    .line 69
    move-result-object v7

    .line 70
    const/4 v8, 0x0

    .line 71
    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    .line 72
    .line 73
    .line 74
    move-result v9

    .line 75
    if-eqz v9, :cond_3

    .line 76
    .line 77
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object v9

    .line 81
    add-int/lit8 v10, v8, 0x1

    .line 82
    .line 83
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 84
    .line 85
    .line 86
    move-result-object v8

    .line 87
    invoke-virtual {v1, v9, v8}, La0;->n(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 88
    .line 89
    .line 90
    move v8, v10

    .line 91
    goto :goto_2

    .line 92
    :cond_3
    const/4 v7, 0x1

    .line 93
    invoke-virtual {v1, v7}, La0;->p(Z)Lht2;

    .line 94
    .line 95
    .line 96
    move-result-object v1

    .line 97
    iget v8, v1, Lht2;->o:I

    .line 98
    .line 99
    shr-int/lit8 v9, v2, 0x2

    .line 100
    .line 101
    if-le v8, v9, :cond_4

    .line 102
    .line 103
    :goto_3
    const/4 v10, 0x0

    .line 104
    goto/16 :goto_10

    .line 105
    .line 106
    :cond_4
    add-int/lit8 v11, v2, 0x1

    .line 107
    .line 108
    new-array v12, v11, [I

    .line 109
    .line 110
    const/4 v13, 0x0

    .line 111
    :goto_4
    if-ge v13, v2, :cond_5

    .line 112
    .line 113
    aget-object v14, v6, v13

    .line 114
    .line 115
    invoke-virtual {v1, v14}, Lht2;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    .line 117
    .line 118
    move-result-object v14

    .line 119
    check-cast v14, Ljava/lang/Integer;

    .line 120
    .line 121
    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    .line 122
    .line 123
    .line 124
    move-result v14

    .line 125
    aput v14, v12, v13

    .line 126
    .line 127
    add-int/lit8 v13, v13, 0x1

    .line 128
    .line 129
    goto :goto_4

    .line 130
    :cond_5
    aput v8, v12, v2

    .line 131
    .line 132
    new-instance v1, Lms;

    .line 133
    .line 134
    invoke-direct {v1, v12}, Lms;-><init>([I)V

    .line 135
    .line 136
    .line 137
    const/4 v8, 0x0

    .line 138
    :goto_5
    const/4 v13, -0x1

    .line 139
    if-ge v8, v11, :cond_e

    .line 140
    .line 141
    iget v14, v1, Lms;->d:I

    .line 142
    .line 143
    add-int/2addr v14, v7

    .line 144
    iput v14, v1, Lms;->d:I

    .line 145
    .line 146
    aget v14, v12, v8

    .line 147
    .line 148
    :goto_6
    const/4 v15, 0x0

    .line 149
    :goto_7
    iget v10, v1, Lms;->d:I

    .line 150
    .line 151
    if-lez v10, :cond_d

    .line 152
    .line 153
    iget v10, v1, Lms;->c:I

    .line 154
    .line 155
    iget-object v4, v1, Lms;->g:Ljava/lang/Object;

    .line 156
    .line 157
    check-cast v4, Lln2;

    .line 158
    .line 159
    move/from16 v16, v7

    .line 160
    .line 161
    const/high16 v7, 0x40000000    # 2.0f

    .line 162
    .line 163
    if-nez v10, :cond_9

    .line 164
    .line 165
    iget-object v4, v4, Lln2;->d:Ljava/util/HashMap;

    .line 166
    .line 167
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 168
    .line 169
    .line 170
    move-result-object v10

    .line 171
    invoke-virtual {v4, v10}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 172
    .line 173
    .line 174
    move-result v4

    .line 175
    if-nez v4, :cond_7

    .line 176
    .line 177
    new-instance v4, Lln2;

    .line 178
    .line 179
    invoke-direct {v4, v8, v7}, Lln2;-><init>(II)V

    .line 180
    .line 181
    .line 182
    iget-object v7, v1, Lms;->g:Ljava/lang/Object;

    .line 183
    .line 184
    check-cast v7, Lln2;

    .line 185
    .line 186
    iget-object v7, v7, Lln2;->d:Ljava/util/HashMap;

    .line 187
    .line 188
    invoke-virtual {v7, v10, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 189
    .line 190
    .line 191
    if-eqz v15, :cond_6

    .line 192
    .line 193
    iget-object v4, v1, Lms;->g:Ljava/lang/Object;

    .line 194
    .line 195
    check-cast v4, Lln2;

    .line 196
    .line 197
    iput-object v4, v15, Lln2;->c:Lln2;

    .line 198
    .line 199
    :cond_6
    iget v4, v1, Lms;->d:I

    .line 200
    .line 201
    add-int/2addr v4, v13

    .line 202
    iput v4, v1, Lms;->d:I

    .line 203
    .line 204
    invoke-virtual {v1}, Lms;->e()V

    .line 205
    .line 206
    .line 207
    move/from16 v7, v16

    .line 208
    .line 209
    const/4 v4, 0x4

    .line 210
    goto :goto_6

    .line 211
    :cond_7
    if-eqz v15, :cond_8

    .line 212
    .line 213
    iget-object v4, v1, Lms;->g:Ljava/lang/Object;

    .line 214
    .line 215
    check-cast v4, Lln2;

    .line 216
    .line 217
    iput-object v4, v15, Lln2;->c:Lln2;

    .line 218
    .line 219
    :cond_8
    iput v8, v1, Lms;->b:I

    .line 220
    .line 221
    iget v4, v1, Lms;->c:I

    .line 222
    .line 223
    add-int/lit8 v4, v4, 0x1

    .line 224
    .line 225
    iput v4, v1, Lms;->c:I

    .line 226
    .line 227
    invoke-virtual {v1}, Lms;->d()V

    .line 228
    .line 229
    .line 230
    goto/16 :goto_8

    .line 231
    .line 232
    :cond_9
    iget-object v4, v4, Lln2;->d:Ljava/util/HashMap;

    .line 233
    .line 234
    iget v10, v1, Lms;->b:I

    .line 235
    .line 236
    aget v10, v12, v10

    .line 237
    .line 238
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 239
    .line 240
    .line 241
    move-result-object v10

    .line 242
    invoke-virtual {v4, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 243
    .line 244
    .line 245
    move-result-object v4

    .line 246
    check-cast v4, Lln2;

    .line 247
    .line 248
    iget v4, v4, Lln2;->a:I

    .line 249
    .line 250
    iget v10, v1, Lms;->c:I

    .line 251
    .line 252
    add-int/2addr v4, v10

    .line 253
    aget v4, v12, v4

    .line 254
    .line 255
    if-ne v4, v14, :cond_b

    .line 256
    .line 257
    if-eqz v15, :cond_a

    .line 258
    .line 259
    iget-object v4, v1, Lms;->g:Ljava/lang/Object;

    .line 260
    .line 261
    check-cast v4, Lln2;

    .line 262
    .line 263
    iput-object v4, v15, Lln2;->c:Lln2;

    .line 264
    .line 265
    :cond_a
    add-int/lit8 v10, v10, 0x1

    .line 266
    .line 267
    iput v10, v1, Lms;->c:I

    .line 268
    .line 269
    invoke-virtual {v1}, Lms;->d()V

    .line 270
    .line 271
    .line 272
    goto :goto_8

    .line 273
    :cond_b
    iget-object v4, v1, Lms;->g:Ljava/lang/Object;

    .line 274
    .line 275
    check-cast v4, Lln2;

    .line 276
    .line 277
    iget-object v4, v4, Lln2;->d:Ljava/util/HashMap;

    .line 278
    .line 279
    iget v10, v1, Lms;->b:I

    .line 280
    .line 281
    aget v10, v12, v10

    .line 282
    .line 283
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 284
    .line 285
    .line 286
    move-result-object v10

    .line 287
    invoke-virtual {v4, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 288
    .line 289
    .line 290
    move-result-object v4

    .line 291
    check-cast v4, Lln2;

    .line 292
    .line 293
    new-instance v10, Lln2;

    .line 294
    .line 295
    iget v0, v4, Lln2;->a:I

    .line 296
    .line 297
    move/from16 v17, v13

    .line 298
    .line 299
    iget v13, v1, Lms;->c:I

    .line 300
    .line 301
    add-int/2addr v13, v0

    .line 302
    add-int/lit8 v13, v13, -0x1

    .line 303
    .line 304
    invoke-direct {v10, v0, v13}, Lln2;-><init>(II)V

    .line 305
    .line 306
    .line 307
    iget-object v0, v1, Lms;->g:Ljava/lang/Object;

    .line 308
    .line 309
    check-cast v0, Lln2;

    .line 310
    .line 311
    iget-object v0, v0, Lln2;->d:Ljava/util/HashMap;

    .line 312
    .line 313
    iget v13, v1, Lms;->b:I

    .line 314
    .line 315
    aget v13, v12, v13

    .line 316
    .line 317
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 318
    .line 319
    .line 320
    move-result-object v13

    .line 321
    invoke-virtual {v0, v13, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 322
    .line 323
    .line 324
    iget v0, v10, Lln2;->b:I

    .line 325
    .line 326
    add-int/lit8 v0, v0, 0x1

    .line 327
    .line 328
    aget v13, v12, v0

    .line 329
    .line 330
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 331
    .line 332
    .line 333
    move-result-object v13

    .line 334
    iget-object v7, v10, Lln2;->d:Ljava/util/HashMap;

    .line 335
    .line 336
    invoke-virtual {v7, v13, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 337
    .line 338
    .line 339
    iput v0, v4, Lln2;->a:I

    .line 340
    .line 341
    if-eqz v15, :cond_c

    .line 342
    .line 343
    iput-object v10, v15, Lln2;->c:Lln2;

    .line 344
    .line 345
    :cond_c
    new-instance v0, Lln2;

    .line 346
    .line 347
    const/high16 v4, 0x40000000    # 2.0f

    .line 348
    .line 349
    invoke-direct {v0, v8, v4}, Lln2;-><init>(II)V

    .line 350
    .line 351
    .line 352
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 353
    .line 354
    .line 355
    move-result-object v4

    .line 356
    invoke-virtual {v7, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 357
    .line 358
    .line 359
    iget v0, v1, Lms;->d:I

    .line 360
    .line 361
    add-int/lit8 v0, v0, -0x1

    .line 362
    .line 363
    iput v0, v1, Lms;->d:I

    .line 364
    .line 365
    invoke-virtual {v1}, Lms;->e()V

    .line 366
    .line 367
    .line 368
    move-object v15, v10

    .line 369
    move/from16 v7, v16

    .line 370
    .line 371
    move/from16 v13, v17

    .line 372
    .line 373
    const/4 v4, 0x4

    .line 374
    goto/16 :goto_7

    .line 375
    .line 376
    :cond_d
    move/from16 v16, v7

    .line 377
    .line 378
    :goto_8
    add-int/lit8 v8, v8, 0x1

    .line 379
    .line 380
    move/from16 v7, v16

    .line 381
    .line 382
    const/4 v4, 0x4

    .line 383
    goto/16 :goto_5

    .line 384
    .line 385
    :cond_e
    move/from16 v16, v7

    .line 386
    .line 387
    move/from16 v17, v13

    .line 388
    .line 389
    new-instance v0, Ljava/util/ArrayDeque;

    .line 390
    .line 391
    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    .line 392
    .line 393
    .line 394
    new-instance v4, Ljn2;

    .line 395
    .line 396
    iget-object v7, v1, Lms;->f:Ljava/lang/Object;

    .line 397
    .line 398
    check-cast v7, Lln2;

    .line 399
    .line 400
    move/from16 v8, v17

    .line 401
    .line 402
    const/4 v10, 0x0

    .line 403
    invoke-direct {v4, v7, v10, v8, v8}, Ljn2;-><init>(Lln2;III)V

    .line 404
    .line 405
    .line 406
    invoke-virtual {v0, v4}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    .line 407
    .line 408
    .line 409
    :goto_9
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 410
    .line 411
    .line 412
    move-result v8

    .line 413
    if-nez v8, :cond_14

    .line 414
    .line 415
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    .line 416
    .line 417
    .line 418
    move-result-object v8

    .line 419
    check-cast v8, Ljn2;

    .line 420
    .line 421
    iget-object v10, v8, Ljn2;->d:Lln2;

    .line 422
    .line 423
    iget-object v10, v10, Lln2;->d:Ljava/util/HashMap;

    .line 424
    .line 425
    invoke-virtual {v10}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 426
    .line 427
    .line 428
    move-result-object v10

    .line 429
    invoke-interface {v10}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 430
    .line 431
    .line 432
    move-result-object v10

    .line 433
    :goto_a
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    .line 434
    .line 435
    .line 436
    move-result v11

    .line 437
    if-eqz v11, :cond_13

    .line 438
    .line 439
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 440
    .line 441
    .line 442
    move-result-object v11

    .line 443
    check-cast v11, Lln2;

    .line 444
    .line 445
    iget v13, v8, Ljn2;->b:I

    .line 446
    .line 447
    iget v14, v8, Ljn2;->c:I

    .line 448
    .line 449
    iget v15, v11, Lln2;->a:I

    .line 450
    .line 451
    move-object/from16 v17, v7

    .line 452
    .line 453
    iget v7, v11, Lln2;->b:I

    .line 454
    .line 455
    invoke-virtual {v1, v13, v14, v15, v7}, Lms;->h(IIII)Z

    .line 456
    .line 457
    .line 458
    move-result v15

    .line 459
    if-nez v15, :cond_11

    .line 460
    .line 461
    iget-object v15, v11, Lln2;->d:Ljava/util/HashMap;

    .line 462
    .line 463
    invoke-virtual {v15}, Ljava/util/HashMap;->isEmpty()Z

    .line 464
    .line 465
    .line 466
    move-result v15

    .line 467
    if-eqz v15, :cond_f

    .line 468
    .line 469
    iget v15, v11, Lln2;->a:I

    .line 470
    .line 471
    add-int v18, v15, v14

    .line 472
    .line 473
    move-object/from16 v19, v10

    .line 474
    .line 475
    sub-int v10, v18, v13

    .line 476
    .line 477
    invoke-virtual {v1, v13, v14, v15, v10}, Lms;->h(IIII)Z

    .line 478
    .line 479
    .line 480
    move-result v10

    .line 481
    if-eqz v10, :cond_10

    .line 482
    .line 483
    :goto_b
    move/from16 v15, v16

    .line 484
    .line 485
    goto :goto_c

    .line 486
    :cond_f
    move-object/from16 v19, v10

    .line 487
    .line 488
    :cond_10
    new-instance v10, Ljn2;

    .line 489
    .line 490
    iget v13, v11, Lln2;->a:I

    .line 491
    .line 492
    move/from16 v15, v16

    .line 493
    .line 494
    invoke-direct {v10, v11, v15, v13, v7}, Ljn2;-><init>(Lln2;III)V

    .line 495
    .line 496
    .line 497
    goto :goto_d

    .line 498
    :cond_11
    move-object/from16 v19, v10

    .line 499
    .line 500
    goto :goto_b

    .line 501
    :goto_c
    new-instance v10, Ljn2;

    .line 502
    .line 503
    iget v7, v8, Ljn2;->a:I

    .line 504
    .line 505
    add-int/2addr v7, v15

    .line 506
    invoke-direct {v10, v11, v7, v13, v14}, Ljn2;-><init>(Lln2;III)V

    .line 507
    .line 508
    .line 509
    :goto_d
    iget v7, v4, Ljn2;->a:I

    .line 510
    .line 511
    iget v11, v10, Ljn2;->a:I

    .line 512
    .line 513
    if-ge v7, v11, :cond_12

    .line 514
    .line 515
    move-object v4, v10

    .line 516
    :cond_12
    invoke-virtual {v0, v10}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    .line 517
    .line 518
    .line 519
    move-object/from16 v7, v17

    .line 520
    .line 521
    move-object/from16 v10, v19

    .line 522
    .line 523
    const/16 v16, 0x1

    .line 524
    .line 525
    goto :goto_a

    .line 526
    :cond_13
    const/16 v16, 0x1

    .line 527
    .line 528
    goto :goto_9

    .line 529
    :cond_14
    move-object/from16 v17, v7

    .line 530
    .line 531
    iget v0, v4, Ljn2;->c:I

    .line 532
    .line 533
    const/16 v16, 0x1

    .line 534
    .line 535
    add-int/lit8 v0, v0, 0x1

    .line 536
    .line 537
    array-length v1, v12

    .line 538
    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    .line 539
    .line 540
    .line 541
    move-result v0

    .line 542
    const/4 v10, 0x0

    .line 543
    :cond_15
    iget v1, v4, Ljn2;->b:I

    .line 544
    .line 545
    sub-int v8, v0, v1

    .line 546
    .line 547
    rem-int v11, v10, v8

    .line 548
    .line 549
    add-int/2addr v11, v1

    .line 550
    aget v11, v12, v11

    .line 551
    .line 552
    iget-object v7, v7, Lln2;->d:Ljava/util/HashMap;

    .line 553
    .line 554
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 555
    .line 556
    .line 557
    move-result-object v11

    .line 558
    invoke-virtual {v7, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 559
    .line 560
    .line 561
    move-result-object v7

    .line 562
    check-cast v7, Lln2;

    .line 563
    .line 564
    if-nez v7, :cond_16

    .line 565
    .line 566
    goto :goto_f

    .line 567
    :cond_16
    iget v11, v7, Lln2;->a:I

    .line 568
    .line 569
    :goto_e
    iget v13, v7, Lln2;->b:I

    .line 570
    .line 571
    const/16 v16, 0x1

    .line 572
    .line 573
    add-int/lit8 v13, v13, 0x1

    .line 574
    .line 575
    if-ge v11, v13, :cond_15

    .line 576
    .line 577
    array-length v13, v12

    .line 578
    if-ge v11, v13, :cond_15

    .line 579
    .line 580
    rem-int v13, v10, v8

    .line 581
    .line 582
    add-int/2addr v13, v1

    .line 583
    aget v13, v12, v13

    .line 584
    .line 585
    aget v14, v12, v11

    .line 586
    .line 587
    if-ne v13, v14, :cond_17

    .line 588
    .line 589
    add-int/lit8 v10, v10, 0x1

    .line 590
    .line 591
    add-int/lit8 v11, v11, 0x1

    .line 592
    .line 593
    goto :goto_e

    .line 594
    :cond_17
    :goto_f
    new-instance v4, Li1;

    .line 595
    .line 596
    div-int/2addr v10, v8

    .line 597
    invoke-direct {v4, v1, v0, v10}, Li1;-><init>(III)V

    .line 598
    .line 599
    .line 600
    mul-int/2addr v8, v10

    .line 601
    if-ge v8, v9, :cond_18

    .line 602
    .line 603
    goto/16 :goto_3

    .line 604
    .line 605
    :cond_18
    move-object v10, v4

    .line 606
    :goto_10
    const-string v0, ""

    .line 607
    .line 608
    if-nez v10, :cond_19

    .line 609
    .line 610
    goto :goto_12

    .line 611
    :cond_19
    iget v1, v10, Li1;->a:I

    .line 612
    .line 613
    if-lez v1, :cond_1a

    .line 614
    .line 615
    invoke-static {v6, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 616
    .line 617
    .line 618
    move-result-object v4

    .line 619
    invoke-static {v5, v4}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    .line 620
    .line 621
    .line 622
    move-result-object v4

    .line 623
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 624
    .line 625
    .line 626
    move-result-object v4

    .line 627
    invoke-virtual {v4, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 628
    .line 629
    .line 630
    move-result-object v4

    .line 631
    goto :goto_11

    .line 632
    :cond_1a
    move-object v4, v0

    .line 633
    :goto_11
    iget v7, v10, Li1;->b:I

    .line 634
    .line 635
    iget v8, v10, Li1;->c:I

    .line 636
    .line 637
    sub-int v9, v7, v1

    .line 638
    .line 639
    mul-int/2addr v9, v8

    .line 640
    add-int/2addr v9, v1

    .line 641
    if-ge v9, v2, :cond_1b

    .line 642
    .line 643
    invoke-static {v6, v9, v2}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;

    .line 644
    .line 645
    .line 646
    move-result-object v0

    .line 647
    invoke-static {v5, v0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    .line 648
    .line 649
    .line 650
    move-result-object v0

    .line 651
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 652
    .line 653
    .line 654
    move-result-object v0

    .line 655
    invoke-virtual {v5, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 656
    .line 657
    .line 658
    move-result-object v0

    .line 659
    :cond_1b
    invoke-static {v6, v1, v7}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;

    .line 660
    .line 661
    .line 662
    move-result-object v1

    .line 663
    invoke-static {v5, v1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    .line 664
    .line 665
    .line 666
    move-result-object v1

    .line 667
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 668
    .line 669
    new-instance v2, Ljava/lang/StringBuilder;

    .line 670
    .line 671
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 672
    .line 673
    .line 674
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 675
    .line 676
    .line 677
    const-string v4, "{"

    .line 678
    .line 679
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 680
    .line 681
    .line 682
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 683
    .line 684
    .line 685
    const-string v1, "}x"

    .line 686
    .line 687
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 688
    .line 689
    .line 690
    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 691
    .line 692
    .line 693
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 694
    .line 695
    .line 696
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 697
    .line 698
    .line 699
    move-result-object v0

    .line 700
    :goto_12
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 701
    .line 702
    .line 703
    move-result v1

    .line 704
    if-eqz v1, :cond_1c

    .line 705
    .line 706
    goto :goto_13

    .line 707
    :cond_1c
    return-object v0

    .line 708
    :cond_1d
    :goto_13
    new-array v0, v3, [C

    .line 709
    .line 710
    move-object/from16 v1, p0

    .line 711
    .line 712
    :cond_1e
    :goto_14
    if-eqz v1, :cond_1f

    .line 713
    .line 714
    iget-object v2, v1, Lgl2;->l:Ljava/lang/String;

    .line 715
    .line 716
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 717
    .line 718
    .line 719
    move-result v4

    .line 720
    sub-int/2addr v3, v4

    .line 721
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 722
    .line 723
    .line 724
    move-result v4

    .line 725
    const/4 v10, 0x0

    .line 726
    invoke-virtual {v2, v10, v4, v0, v3}, Ljava/lang/String;->getChars(II[CI)V

    .line 727
    .line 728
    .line 729
    iget-object v1, v1, Lgl2;->c:Lgl2;

    .line 730
    .line 731
    if-eqz v1, :cond_1e

    .line 732
    .line 733
    add-int/lit8 v3, v3, -0x4

    .line 734
    .line 735
    const/4 v2, 0x4

    .line 736
    invoke-virtual {v5, v10, v2, v0, v3}, Ljava/lang/String;->getChars(II[CI)V

    .line 737
    .line 738
    .line 739
    goto :goto_14

    .line 740
    :cond_1f
    new-instance v1, Ljava/lang/String;

    .line 741
    .line 742
    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([C)V

    .line 743
    .line 744
    .line 745
    return-object v1
.end method
