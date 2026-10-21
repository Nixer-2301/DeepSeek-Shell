.class public final Lpj0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final g:Ljava/util/HashMap;


# instance fields
.field public final a:Luq0;

.field public b:Let;

.field public final c:Ly31;

.field public final d:Ly31;

.field public e:Lll0;

.field public f:Lqz0;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lpj0;->g:Ljava/util/HashMap;

    .line 7
    .line 8
    const-string v1, "!"

    .line 9
    .line 10
    invoke-virtual {v0, v1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    const-string v1, "!!"

    .line 14
    .line 15
    const-string v2, "tag:yaml.org,2002:"

    .line 16
    .line 17
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    return-void
.end method

.method public constructor <init>(Lru0;Ly71;)V
    .locals 2

    .line 1
    new-instance v0, Luq0;

    .line 2
    .line 3
    invoke-direct {v0, p1, p2}, Luq0;-><init>(Lru0;Ly71;)V

    .line 4
    .line 5
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lpj0;->a:Luq0;

    .line 10
    .line 11
    const/4 p1, 0x0

    .line 12
    iput-object p1, p0, Lpj0;->b:Let;

    .line 13
    .line 14
    new-instance p2, Lqz0;

    .line 15
    .line 16
    new-instance v0, Ljava/util/HashMap;

    .line 17
    .line 18
    sget-object v1, Lpj0;->g:Ljava/util/HashMap;

    .line 19
    .line 20
    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 21
    .line 22
    .line 23
    const/4 v1, 0x2

    .line 24
    invoke-direct {p2, v1, p1, v0}, Lqz0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 25
    .line 26
    .line 27
    iput-object p2, p0, Lpj0;->f:Lqz0;

    .line 28
    .line 29
    new-instance p1, Ly31;

    .line 30
    .line 31
    const/16 p2, 0x64

    .line 32
    .line 33
    invoke-direct {p1, p2}, Ly31;-><init>(I)V

    .line 34
    .line 35
    .line 36
    iput-object p1, p0, Lpj0;->c:Ly31;

    .line 37
    .line 38
    new-instance p1, Ly31;

    .line 39
    .line 40
    const/16 p2, 0xa

    .line 41
    .line 42
    invoke-direct {p1, p2}, Ly31;-><init>(I)V

    .line 43
    .line 44
    .line 45
    iput-object p1, p0, Lpj0;->d:Ly31;

    .line 46
    .line 47
    new-instance p1, Llj0;

    .line 48
    .line 49
    const/16 p2, 0x13

    .line 50
    .line 51
    invoke-direct {p1, p0, p2}, Llj0;-><init>(Lpj0;I)V

    .line 52
    .line 53
    .line 54
    iput-object p1, p0, Lpj0;->e:Lll0;

    .line 55
    .line 56
    return-void
.end method

.method public static a(Lpj0;Lpb0;)Lqq0;
    .locals 8

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    new-instance v0, Lqq0;

    .line 5
    .line 6
    new-instance v3, Le50;

    .line 7
    .line 8
    const/4 p0, 0x1

    .line 9
    const/4 v1, 0x0

    .line 10
    invoke-direct {v3, p0, v1}, Le50;-><init>(ZZ)V

    .line 11
    .line 12
    .line 13
    const-string v4, ""

    .line 14
    .line 15
    sget-object v7, Lvq;->n:Lvq;

    .line 16
    .line 17
    const/4 v1, 0x0

    .line 18
    const/4 v2, 0x0

    .line 19
    move-object v6, p1

    .line 20
    move-object v5, p1

    .line 21
    invoke-direct/range {v0 .. v7}, Lqq0;-><init>(Ljava/lang/String;Ljava/lang/String;Le50;Ljava/lang/String;Lpb0;Lpb0;Lvq;)V

    .line 22
    .line 23
    .line 24
    return-object v0
.end method

.method public static b(Lpj0;Lxh;)Lth;
    .locals 3

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object p0, p1, Lgy0;->a:Lpb0;

    .line 5
    .line 6
    iget-object v0, p1, Lgy0;->b:Lpb0;

    .line 7
    .line 8
    iget-object v1, p1, Lxh;->d:Ljava/lang/String;

    .line 9
    .line 10
    iget p1, p1, Lxh;->c:I

    .line 11
    .line 12
    new-instance v2, Lth;

    .line 13
    .line 14
    invoke-direct {v2, p1, v1, p0, v0}, Lth;-><init>(ILjava/lang/String;Lpb0;Lpb0;)V

    .line 15
    .line 16
    .line 17
    return-object v2
.end method


# virtual methods
.method public final c(I)Z
    .locals 0

    .line 1
    invoke-virtual {p0}, Lpj0;->f()Let;

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lpj0;->b:Let;

    .line 5
    .line 6
    if-eqz p0, :cond_0

    .line 7
    .line 8
    invoke-virtual {p0}, Let;->b()I

    .line 9
    .line 10
    .line 11
    move-result p0

    .line 12
    if-ne p0, p1, :cond_0

    .line 13
    .line 14
    const/4 p0, 0x1

    .line 15
    return p0

    .line 16
    :cond_0
    const/4 p0, 0x0

    .line 17
    return p0
.end method

.method public final d()Let;
    .locals 2

    .line 1
    invoke-virtual {p0}, Lpj0;->f()Let;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lpj0;->b:Let;

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    iput-object v1, p0, Lpj0;->b:Let;

    .line 8
    .line 9
    return-object v0
.end method

.method public final e(ZZ)Lqh0;
    .locals 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    filled-new-array {v1}, [I

    .line 5
    .line 6
    .line 7
    move-result-object v2

    .line 8
    iget-object v3, v0, Lpj0;->a:Luq0;

    .line 9
    .line 10
    invoke-virtual {v3, v2}, Luq0;->c([I)Z

    .line 11
    .line 12
    .line 13
    move-result v2

    .line 14
    iget-object v4, v0, Lpj0;->c:Ly31;

    .line 15
    .line 16
    const/4 v5, 0x0

    .line 17
    if-eqz v2, :cond_1

    .line 18
    .line 19
    invoke-virtual {v3}, Luq0;->j()Lgy0;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    check-cast v1, Lu3;

    .line 24
    .line 25
    new-instance v2, Lt3;

    .line 26
    .line 27
    iget-object v3, v1, Lu3;->c:Ljava/lang/String;

    .line 28
    .line 29
    iget-object v6, v1, Lgy0;->a:Lpb0;

    .line 30
    .line 31
    iget-object v1, v1, Lgy0;->b:Lpb0;

    .line 32
    .line 33
    invoke-direct {v2, v3, v6, v1}, Lqh0;-><init>(Ljava/lang/String;Lpb0;Lpb0;)V

    .line 34
    .line 35
    .line 36
    if-eqz v3, :cond_0

    .line 37
    .line 38
    invoke-virtual {v4}, Ly31;->o()Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    check-cast v1, Lll0;

    .line 43
    .line 44
    iput-object v1, v0, Lpj0;->e:Lll0;

    .line 45
    .line 46
    return-object v2

    .line 47
    :cond_0
    const-string v0, "anchor is not specified for alias"

    .line 48
    .line 49
    invoke-static {v0}, Ls31;->f(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    return-object v5

    .line 53
    :cond_1
    const/4 v2, 0x2

    .line 54
    filled-new-array {v2}, [I

    .line 55
    .line 56
    .line 57
    move-result-object v6

    .line 58
    invoke-virtual {v3, v6}, Luq0;->c([I)Z

    .line 59
    .line 60
    .line 61
    move-result v6

    .line 62
    const/16 v7, 0x13

    .line 63
    .line 64
    if-eqz v6, :cond_3

    .line 65
    .line 66
    invoke-virtual {v3}, Luq0;->j()Lgy0;

    .line 67
    .line 68
    .line 69
    move-result-object v2

    .line 70
    check-cast v2, La4;

    .line 71
    .line 72
    iget-object v6, v2, Lgy0;->a:Lpb0;

    .line 73
    .line 74
    iget-object v8, v2, Lgy0;->b:Lpb0;

    .line 75
    .line 76
    iget-object v2, v2, La4;->c:Ljava/lang/String;

    .line 77
    .line 78
    filled-new-array {v7}, [I

    .line 79
    .line 80
    .line 81
    move-result-object v7

    .line 82
    invoke-virtual {v3, v7}, Luq0;->c([I)Z

    .line 83
    .line 84
    .line 85
    move-result v7

    .line 86
    if-eqz v7, :cond_2

    .line 87
    .line 88
    invoke-virtual {v3}, Luq0;->j()Lgy0;

    .line 89
    .line 90
    .line 91
    move-result-object v7

    .line 92
    check-cast v7, Lxw0;

    .line 93
    .line 94
    iget-object v8, v7, Lgy0;->a:Lpb0;

    .line 95
    .line 96
    iget-object v9, v7, Lgy0;->b:Lpb0;

    .line 97
    .line 98
    iget-object v7, v7, Lxw0;->c:Ley;

    .line 99
    .line 100
    goto :goto_0

    .line 101
    :cond_2
    move-object v7, v5

    .line 102
    move-object v9, v8

    .line 103
    move-object v8, v7

    .line 104
    :goto_0
    move-object v11, v2

    .line 105
    move-object v14, v6

    .line 106
    move-object/from16 v16, v8

    .line 107
    .line 108
    goto :goto_2

    .line 109
    :cond_3
    filled-new-array {v7}, [I

    .line 110
    .line 111
    .line 112
    move-result-object v6

    .line 113
    invoke-virtual {v3, v6}, Luq0;->c([I)Z

    .line 114
    .line 115
    .line 116
    move-result v6

    .line 117
    if-eqz v6, :cond_5

    .line 118
    .line 119
    invoke-virtual {v3}, Luq0;->j()Lgy0;

    .line 120
    .line 121
    .line 122
    move-result-object v6

    .line 123
    check-cast v6, Lxw0;

    .line 124
    .line 125
    iget-object v7, v6, Lgy0;->a:Lpb0;

    .line 126
    .line 127
    iget-object v9, v6, Lgy0;->b:Lpb0;

    .line 128
    .line 129
    iget-object v6, v6, Lxw0;->c:Ley;

    .line 130
    .line 131
    filled-new-array {v2}, [I

    .line 132
    .line 133
    .line 134
    move-result-object v2

    .line 135
    invoke-virtual {v3, v2}, Luq0;->c([I)Z

    .line 136
    .line 137
    .line 138
    move-result v2

    .line 139
    if-eqz v2, :cond_4

    .line 140
    .line 141
    invoke-virtual {v3}, Luq0;->j()Lgy0;

    .line 142
    .line 143
    .line 144
    move-result-object v2

    .line 145
    check-cast v2, La4;

    .line 146
    .line 147
    iget-object v9, v2, Lgy0;->b:Lpb0;

    .line 148
    .line 149
    iget-object v2, v2, La4;->c:Ljava/lang/String;

    .line 150
    .line 151
    move-object v11, v2

    .line 152
    :goto_1
    move-object v14, v7

    .line 153
    move-object/from16 v16, v14

    .line 154
    .line 155
    move-object v7, v6

    .line 156
    goto :goto_2

    .line 157
    :cond_4
    move-object v11, v5

    .line 158
    goto :goto_1

    .line 159
    :cond_5
    move-object v7, v5

    .line 160
    move-object v9, v7

    .line 161
    move-object v11, v9

    .line 162
    move-object v14, v11

    .line 163
    move-object/from16 v16, v14

    .line 164
    .line 165
    :goto_2
    if-eqz v7, :cond_6

    .line 166
    .line 167
    iget-object v2, v7, Ley;->a:Ljava/lang/String;

    .line 168
    .line 169
    iget-object v5, v7, Ley;->b:Ljava/lang/String;

    .line 170
    .line 171
    if-eqz v2, :cond_6

    .line 172
    .line 173
    iget-object v6, v0, Lpj0;->f:Lqz0;

    .line 174
    .line 175
    iget-object v6, v6, Lqz0;->k:Ljava/lang/Object;

    .line 176
    .line 177
    check-cast v6, Ljava/util/HashMap;

    .line 178
    .line 179
    invoke-interface {v6, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 180
    .line 181
    .line 182
    move-result v6

    .line 183
    if-eqz v6, :cond_7

    .line 184
    .line 185
    new-instance v6, Ljava/lang/StringBuilder;

    .line 186
    .line 187
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 188
    .line 189
    .line 190
    iget-object v7, v0, Lpj0;->f:Lqz0;

    .line 191
    .line 192
    iget-object v7, v7, Lqz0;->k:Ljava/lang/Object;

    .line 193
    .line 194
    check-cast v7, Ljava/util/HashMap;

    .line 195
    .line 196
    invoke-interface {v7, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 197
    .line 198
    .line 199
    move-result-object v2

    .line 200
    check-cast v2, Ljava/lang/String;

    .line 201
    .line 202
    invoke-static {v6, v2, v5}, Lqt0;->l(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 203
    .line 204
    .line 205
    move-result-object v5

    .line 206
    :cond_6
    move-object v12, v5

    .line 207
    goto :goto_3

    .line 208
    :cond_7
    new-instance v12, Ljj0;

    .line 209
    .line 210
    const-string v0, "found undefined tag handle "

    .line 211
    .line 212
    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 213
    .line 214
    .line 215
    move-result-object v15

    .line 216
    const/16 v17, 0x0

    .line 217
    .line 218
    const-string v13, "while parsing a node"

    .line 219
    .line 220
    invoke-direct/range {v12 .. v17}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 221
    .line 222
    .line 223
    throw v12

    .line 224
    :goto_3
    if-nez v14, :cond_8

    .line 225
    .line 226
    invoke-virtual {v3}, Luq0;->l()Lgy0;

    .line 227
    .line 228
    .line 229
    move-result-object v2

    .line 230
    iget-object v14, v2, Lgy0;->a:Lpb0;

    .line 231
    .line 232
    move-object/from16 v16, v14

    .line 233
    .line 234
    goto :goto_4

    .line 235
    :cond_8
    move-object/from16 v16, v9

    .line 236
    .line 237
    :goto_4
    const-string v2, "!"

    .line 238
    .line 239
    const/4 v5, 0x0

    .line 240
    if-eqz v12, :cond_a

    .line 241
    .line 242
    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 243
    .line 244
    .line 245
    move-result v6

    .line 246
    if-eqz v6, :cond_9

    .line 247
    .line 248
    goto :goto_6

    .line 249
    :cond_9
    move v13, v5

    .line 250
    :goto_5
    move-object/from16 v9, v16

    .line 251
    .line 252
    goto :goto_7

    .line 253
    :cond_a
    :goto_6
    move v13, v1

    .line 254
    goto :goto_5

    .line 255
    :goto_7
    sget-object v16, Luq;->k:Luq;

    .line 256
    .line 257
    if-eqz p2, :cond_b

    .line 258
    .line 259
    const/4 v6, 0x4

    .line 260
    filled-new-array {v6}, [I

    .line 261
    .line 262
    .line 263
    move-result-object v6

    .line 264
    invoke-virtual {v3, v6}, Luq0;->c([I)Z

    .line 265
    .line 266
    .line 267
    move-result v6

    .line 268
    if-eqz v6, :cond_b

    .line 269
    .line 270
    invoke-virtual {v3}, Luq0;->l()Lgy0;

    .line 271
    .line 272
    .line 273
    move-result-object v1

    .line 274
    iget-object v15, v1, Lgy0;->b:Lpb0;

    .line 275
    .line 276
    new-instance v10, Lcs0;

    .line 277
    .line 278
    invoke-direct/range {v10 .. v16}, Lmh;-><init>(Ljava/lang/String;Ljava/lang/String;ZLpb0;Lpb0;Luq;)V

    .line 279
    .line 280
    .line 281
    new-instance v1, Llj0;

    .line 282
    .line 283
    const/16 v2, 0x12

    .line 284
    .line 285
    invoke-direct {v1, v0, v2}, Llj0;-><init>(Lpj0;I)V

    .line 286
    .line 287
    .line 288
    iput-object v1, v0, Lpj0;->e:Lll0;

    .line 289
    .line 290
    return-object v10

    .line 291
    :cond_b
    const/16 v6, 0x10

    .line 292
    .line 293
    filled-new-array {v6}, [I

    .line 294
    .line 295
    .line 296
    move-result-object v7

    .line 297
    invoke-virtual {v3, v7}, Luq0;->c([I)Z

    .line 298
    .line 299
    .line 300
    move-result v7

    .line 301
    if-eqz v7, :cond_10

    .line 302
    .line 303
    invoke-virtual {v3}, Luq0;->j()Lgy0;

    .line 304
    .line 305
    .line 306
    move-result-object v3

    .line 307
    check-cast v3, Lsq0;

    .line 308
    .line 309
    iget-object v6, v3, Lgy0;->b:Lpb0;

    .line 310
    .line 311
    iget-boolean v7, v3, Lsq0;->d:Z

    .line 312
    .line 313
    if-eqz v7, :cond_c

    .line 314
    .line 315
    if-eqz v12, :cond_d

    .line 316
    .line 317
    :cond_c
    invoke-virtual {v2, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 318
    .line 319
    .line 320
    move-result v2

    .line 321
    if-eqz v2, :cond_e

    .line 322
    .line 323
    :cond_d
    new-instance v2, Le50;

    .line 324
    .line 325
    invoke-direct {v2, v1, v5}, Le50;-><init>(ZZ)V

    .line 326
    .line 327
    .line 328
    :goto_8
    move-object v13, v2

    .line 329
    goto :goto_9

    .line 330
    :cond_e
    if-nez v12, :cond_f

    .line 331
    .line 332
    new-instance v2, Le50;

    .line 333
    .line 334
    invoke-direct {v2, v5, v1}, Le50;-><init>(ZZ)V

    .line 335
    .line 336
    .line 337
    goto :goto_8

    .line 338
    :cond_f
    new-instance v2, Le50;

    .line 339
    .line 340
    invoke-direct {v2, v5, v5}, Le50;-><init>(ZZ)V

    .line 341
    .line 342
    .line 343
    goto :goto_8

    .line 344
    :goto_9
    new-instance v10, Lqq0;

    .line 345
    .line 346
    move-object v15, v14

    .line 347
    iget-object v14, v3, Lsq0;->c:Ljava/lang/String;

    .line 348
    .line 349
    iget-object v1, v3, Lsq0;->e:Lvq;

    .line 350
    .line 351
    move-object/from16 v17, v1

    .line 352
    .line 353
    move-object/from16 v16, v6

    .line 354
    .line 355
    invoke-direct/range {v10 .. v17}, Lqq0;-><init>(Ljava/lang/String;Ljava/lang/String;Le50;Ljava/lang/String;Lpb0;Lpb0;Lvq;)V

    .line 356
    .line 357
    .line 358
    invoke-virtual {v4}, Ly31;->o()Ljava/lang/Object;

    .line 359
    .line 360
    .line 361
    move-result-object v1

    .line 362
    check-cast v1, Lll0;

    .line 363
    .line 364
    iput-object v1, v0, Lpj0;->e:Lll0;

    .line 365
    .line 366
    return-object v10

    .line 367
    :cond_10
    const/16 v1, 0xe

    .line 368
    .line 369
    filled-new-array {v1}, [I

    .line 370
    .line 371
    .line 372
    move-result-object v1

    .line 373
    invoke-virtual {v3, v1}, Luq0;->c([I)Z

    .line 374
    .line 375
    .line 376
    move-result v1

    .line 377
    move-object/from16 v2, v16

    .line 378
    .line 379
    sget-object v16, Luq;->j:Luq;

    .line 380
    .line 381
    if-eqz v1, :cond_11

    .line 382
    .line 383
    invoke-virtual {v3}, Luq0;->l()Lgy0;

    .line 384
    .line 385
    .line 386
    move-result-object v1

    .line 387
    iget-object v15, v1, Lgy0;->b:Lpb0;

    .line 388
    .line 389
    new-instance v10, Lcs0;

    .line 390
    .line 391
    invoke-direct/range {v10 .. v16}, Lmh;-><init>(Ljava/lang/String;Ljava/lang/String;ZLpb0;Lpb0;Luq;)V

    .line 392
    .line 393
    .line 394
    new-instance v1, Llj0;

    .line 395
    .line 396
    invoke-direct {v1, v0, v6}, Llj0;-><init>(Lpj0;I)V

    .line 397
    .line 398
    .line 399
    iput-object v1, v0, Lpj0;->e:Lll0;

    .line 400
    .line 401
    return-object v10

    .line 402
    :cond_11
    const/16 v1, 0xc

    .line 403
    .line 404
    filled-new-array {v1}, [I

    .line 405
    .line 406
    .line 407
    move-result-object v1

    .line 408
    invoke-virtual {v3, v1}, Luq0;->c([I)Z

    .line 409
    .line 410
    .line 411
    move-result v1

    .line 412
    if-eqz v1, :cond_12

    .line 413
    .line 414
    invoke-virtual {v3}, Luq0;->l()Lgy0;

    .line 415
    .line 416
    .line 417
    move-result-object v1

    .line 418
    iget-object v15, v1, Lgy0;->b:Lpb0;

    .line 419
    .line 420
    new-instance v10, Lmb0;

    .line 421
    .line 422
    invoke-direct/range {v10 .. v16}, Lmh;-><init>(Ljava/lang/String;Ljava/lang/String;ZLpb0;Lpb0;Luq;)V

    .line 423
    .line 424
    .line 425
    new-instance v1, Llj0;

    .line 426
    .line 427
    const/16 v2, 0xb

    .line 428
    .line 429
    invoke-direct {v1, v0, v2}, Llj0;-><init>(Lpj0;I)V

    .line 430
    .line 431
    .line 432
    iput-object v1, v0, Lpj0;->e:Lll0;

    .line 433
    .line 434
    return-object v10

    .line 435
    :cond_12
    const/4 v1, 0x5

    .line 436
    if-eqz p1, :cond_13

    .line 437
    .line 438
    const/4 v6, 0x6

    .line 439
    filled-new-array {v6}, [I

    .line 440
    .line 441
    .line 442
    move-result-object v6

    .line 443
    invoke-virtual {v3, v6}, Luq0;->c([I)Z

    .line 444
    .line 445
    .line 446
    move-result v6

    .line 447
    if-eqz v6, :cond_13

    .line 448
    .line 449
    invoke-virtual {v3}, Luq0;->l()Lgy0;

    .line 450
    .line 451
    .line 452
    move-result-object v3

    .line 453
    iget-object v15, v3, Lgy0;->a:Lpb0;

    .line 454
    .line 455
    new-instance v10, Lcs0;

    .line 456
    .line 457
    move-object/from16 v16, v2

    .line 458
    .line 459
    invoke-direct/range {v10 .. v16}, Lmh;-><init>(Ljava/lang/String;Ljava/lang/String;ZLpb0;Lpb0;Luq;)V

    .line 460
    .line 461
    .line 462
    new-instance v2, Llj0;

    .line 463
    .line 464
    invoke-direct {v2, v0, v1}, Llj0;-><init>(Lpj0;I)V

    .line 465
    .line 466
    .line 467
    iput-object v2, v0, Lpj0;->e:Lll0;

    .line 468
    .line 469
    return-object v10

    .line 470
    :cond_13
    move-object/from16 v16, v2

    .line 471
    .line 472
    if-eqz p1, :cond_14

    .line 473
    .line 474
    filled-new-array {v1}, [I

    .line 475
    .line 476
    .line 477
    move-result-object v1

    .line 478
    invoke-virtual {v3, v1}, Luq0;->c([I)Z

    .line 479
    .line 480
    .line 481
    move-result v1

    .line 482
    if-eqz v1, :cond_14

    .line 483
    .line 484
    invoke-virtual {v3}, Luq0;->l()Lgy0;

    .line 485
    .line 486
    .line 487
    move-result-object v1

    .line 488
    iget-object v15, v1, Lgy0;->a:Lpb0;

    .line 489
    .line 490
    new-instance v10, Lmb0;

    .line 491
    .line 492
    invoke-direct/range {v10 .. v16}, Lmh;-><init>(Ljava/lang/String;Ljava/lang/String;ZLpb0;Lpb0;Luq;)V

    .line 493
    .line 494
    .line 495
    new-instance v1, Llj0;

    .line 496
    .line 497
    invoke-direct {v1, v0, v5}, Llj0;-><init>(Lpj0;I)V

    .line 498
    .line 499
    .line 500
    iput-object v1, v0, Lpj0;->e:Lll0;

    .line 501
    .line 502
    return-object v10

    .line 503
    :cond_14
    if-nez v11, :cond_17

    .line 504
    .line 505
    if-eqz v12, :cond_15

    .line 506
    .line 507
    goto :goto_b

    .line 508
    :cond_15
    invoke-virtual {v3}, Luq0;->l()Lgy0;

    .line 509
    .line 510
    .line 511
    move-result-object v0

    .line 512
    new-instance v5, Ljj0;

    .line 513
    .line 514
    new-instance v1, Ljava/lang/StringBuilder;

    .line 515
    .line 516
    const-string v2, "while parsing a "

    .line 517
    .line 518
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 519
    .line 520
    .line 521
    if-eqz p1, :cond_16

    .line 522
    .line 523
    const-string v2, "block"

    .line 524
    .line 525
    goto :goto_a

    .line 526
    :cond_16
    const-string v2, "flow"

    .line 527
    .line 528
    :goto_a
    const-string v3, " node"

    .line 529
    .line 530
    invoke-static {v1, v2, v3}, Lqt0;->l(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 531
    .line 532
    .line 533
    move-result-object v6

    .line 534
    new-instance v1, Ljava/lang/StringBuilder;

    .line 535
    .line 536
    const-string v2, "expected the node content, but found \'"

    .line 537
    .line 538
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 539
    .line 540
    .line 541
    invoke-virtual {v0}, Lgy0;->a()I

    .line 542
    .line 543
    .line 544
    move-result v2

    .line 545
    invoke-static {v2}, Lyh;->v(I)Ljava/lang/String;

    .line 546
    .line 547
    .line 548
    move-result-object v2

    .line 549
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 550
    .line 551
    .line 552
    const-string v2, "\'"

    .line 553
    .line 554
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 555
    .line 556
    .line 557
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 558
    .line 559
    .line 560
    move-result-object v8

    .line 561
    iget-object v9, v0, Lgy0;->a:Lpb0;

    .line 562
    .line 563
    const/4 v10, 0x0

    .line 564
    move-object v7, v14

    .line 565
    invoke-direct/range {v5 .. v10}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 566
    .line 567
    .line 568
    throw v5

    .line 569
    :cond_17
    :goto_b
    new-instance v10, Lqq0;

    .line 570
    .line 571
    new-instance v1, Le50;

    .line 572
    .line 573
    invoke-direct {v1, v13, v5}, Le50;-><init>(ZZ)V

    .line 574
    .line 575
    .line 576
    move-object v15, v14

    .line 577
    const-string v14, ""

    .line 578
    .line 579
    sget-object v17, Lvq;->n:Lvq;

    .line 580
    .line 581
    move-object v13, v1

    .line 582
    move-object/from16 v16, v9

    .line 583
    .line 584
    invoke-direct/range {v10 .. v17}, Lqq0;-><init>(Ljava/lang/String;Ljava/lang/String;Le50;Ljava/lang/String;Lpb0;Lpb0;Lvq;)V

    .line 585
    .line 586
    .line 587
    invoke-virtual {v4}, Ly31;->o()Ljava/lang/Object;

    .line 588
    .line 589
    .line 590
    move-result-object v1

    .line 591
    check-cast v1, Lll0;

    .line 592
    .line 593
    iput-object v1, v0, Lpj0;->e:Lll0;

    .line 594
    .line 595
    return-object v10
.end method

.method public final f()Let;
    .locals 1

    .line 1
    iget-object v0, p0, Lpj0;->b:Let;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, Lpj0;->e:Lll0;

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    invoke-interface {v0}, Lll0;->a()Let;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    iput-object v0, p0, Lpj0;->b:Let;

    .line 14
    .line 15
    :cond_0
    iget-object p0, p0, Lpj0;->b:Let;

    .line 16
    .line 17
    return-object p0
.end method
