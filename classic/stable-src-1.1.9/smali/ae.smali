.class public final Lae;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public a:Z

.field public b:Ljava/lang/Object;

.field public c:Ljava/lang/Object;

.field public d:Ljava/lang/Object;

.field public e:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 1
    return-void
.end method

.method public constructor <init>(Lcv;Llw;Lby0;Loy2;Z)V
    .locals 0

    .line 968
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 969
    iput-object p1, p0, Lae;->b:Ljava/lang/Object;

    .line 970
    iput-object p2, p0, Lae;->c:Ljava/lang/Object;

    .line 971
    iput-object p3, p0, Lae;->d:Ljava/lang/Object;

    .line 972
    iput-object p4, p0, Lae;->e:Ljava/lang/Object;

    .line 973
    iput-boolean p5, p0, Lae;->a:Z

    return-void
.end method

.method public constructor <init>(Lqa2;Lih;)V
    .locals 8

    .line 946
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lae;->a:Z

    invoke-static {}, Lqa2;->A()Lqa2;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcr1;->equals(Ljava/lang/Object;)Z

    .line 947
    invoke-virtual {p1}, Lqa2;->s()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lae;->b:Ljava/lang/Object;

    .line 948
    invoke-virtual {p1}, Lqa2;->t()Lmq1;

    move-result-object v1

    iput-object v1, p0, Lae;->c:Ljava/lang/Object;

    .line 949
    sget v1, Lor2;->k:I

    .line 950
    sget-object v1, Ljt2;->q:[Ljava/lang/Object;

    .line 951
    invoke-virtual {p1}, Lqa2;->x()I

    move-result v1

    const/4 v2, 0x3

    add-int/2addr v1, v2

    .line 952
    const-string v3, "expectedSize"

    invoke-static {v1, v3}, Lii2;->b(ILjava/lang/String;)V

    new-instance v3, La0;

    const/16 v4, 0xa

    .line 953
    invoke-direct {v3, v1, v4}, La0;-><init>(II)V

    .line 954
    invoke-virtual {p1}, Lqa2;->w()Lhr1;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lwa2;

    .line 955
    invoke-virtual {v4}, Lwa2;->F()I

    move-result v5

    add-int/lit8 v6, v5, -0x1

    if-eqz v5, :cond_5

    if-eqz v6, :cond_4

    const/4 v5, 0x1

    if-eq v6, v5, :cond_3

    const/4 v5, 0x2

    if-eq v6, v5, :cond_2

    if-eq v6, v2, :cond_1

    const/4 v5, 0x4

    if-eq v6, v5, :cond_0

    goto :goto_0

    .line 956
    :cond_0
    invoke-virtual {v4}, Lwa2;->s()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Lwa2;->x()Lmq1;

    move-result-object v4

    invoke-virtual {v4}, Lmq1;->m()[B

    move-result-object v4

    invoke-virtual {v3, v5, v4}, La0;->n(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    .line 957
    :cond_1
    invoke-virtual {v4}, Lwa2;->s()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Lwa2;->w()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v5, v4}, La0;->n(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    .line 958
    :cond_2
    invoke-virtual {v4}, Lwa2;->s()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Lwa2;->v()D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    invoke-virtual {v3, v5, v4}, La0;->n(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    .line 959
    :cond_3
    invoke-virtual {v4}, Lwa2;->s()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Lwa2;->u()Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v3, v5, v4}, La0;->n(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    .line 960
    :cond_4
    invoke-virtual {v4}, Lwa2;->s()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Lwa2;->t()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v3, v5, v4}, La0;->n(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    :cond_5
    const/4 p0, 0x0

    .line 961
    throw p0

    .line 962
    :cond_6
    invoke-virtual {p1}, Lqa2;->u()Ljava/lang/String;

    move-result-object v1

    const-string v2, "__phenotype_server_token"

    invoke-virtual {v3, v2, v1}, La0;->n(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 963
    invoke-virtual {p1}, Lqa2;->s()Ljava/lang/String;

    move-result-object v1

    const-string v2, "__phenotype_snapshot_token"

    invoke-virtual {v3, v2, v1}, La0;->n(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 964
    invoke-virtual {p1}, Lqa2;->v()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string v1, "__phenotype_configuration_version"

    .line 965
    invoke-virtual {v3, v1, p1}, La0;->n(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 966
    invoke-virtual {v3, v0}, La0;->p(Z)Lht2;

    move-result-object p1

    .line 967
    iput-object p1, p0, Lae;->d:Ljava/lang/Object;

    iput-object p2, p0, Lae;->e:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lu12;Lih;)V
    .locals 32

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    const/4 v2, 0x1

    .line 9
    iput-boolean v2, v0, Lae;->a:Z

    .line 10
    .line 11
    iget-object v3, v1, Lu12;->a:Lh12;

    .line 12
    .line 13
    iget-object v4, v1, Lu12;->b:Lr02;

    .line 14
    .line 15
    iget-object v3, v3, Lh12;->a:Lds2;

    .line 16
    .line 17
    invoke-virtual {v3}, Ljava/util/AbstractCollection;->isEmpty()Z

    .line 18
    .line 19
    .line 20
    move-result v3

    .line 21
    if-eqz v3, :cond_0

    .line 22
    .line 23
    invoke-static {}, Lr02;->z()Lr02;

    .line 24
    .line 25
    .line 26
    move-result-object v3

    .line 27
    invoke-virtual {v3, v4}, Lcr1;->equals(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    move-result v3

    .line 31
    :cond_0
    invoke-virtual {v4}, Lr02;->s()Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v3

    .line 35
    iput-object v3, v0, Lae;->b:Ljava/lang/Object;

    .line 36
    .line 37
    invoke-virtual {v4}, Lr02;->t()Lmq1;

    .line 38
    .line 39
    .line 40
    move-result-object v3

    .line 41
    iput-object v3, v0, Lae;->c:Ljava/lang/Object;

    .line 42
    .line 43
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 44
    .line 45
    .line 46
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 47
    .line 48
    .line 49
    invoke-virtual {v4}, Lr02;->w()I

    .line 50
    .line 51
    .line 52
    move-result v3

    .line 53
    const/4 v5, 0x0

    .line 54
    if-nez v3, :cond_1

    .line 55
    .line 56
    move-object v3, v5

    .line 57
    goto :goto_0

    .line 58
    :cond_1
    invoke-virtual {v4}, Lr02;->x()Ljava/util/Map;

    .line 59
    .line 60
    .line 61
    move-result-object v3

    .line 62
    :goto_0
    if-eqz v3, :cond_3

    .line 63
    .line 64
    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 65
    .line 66
    .line 67
    move-result-object v3

    .line 68
    instance-of v6, v3, Lor2;

    .line 69
    .line 70
    if-eqz v6, :cond_2

    .line 71
    .line 72
    instance-of v6, v3, Ljava/util/SortedSet;

    .line 73
    .line 74
    if-nez v6, :cond_2

    .line 75
    .line 76
    move-object v6, v3

    .line 77
    check-cast v6, Lor2;

    .line 78
    .line 79
    invoke-virtual {v6}, Lwq2;->f()Z

    .line 80
    .line 81
    .line 82
    move-result v6

    .line 83
    if-nez v6, :cond_2

    .line 84
    .line 85
    goto :goto_1

    .line 86
    :cond_2
    invoke-interface {v3}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    move-result-object v3

    .line 90
    array-length v6, v3

    .line 91
    invoke-static {v6, v3}, Lor2;->h(I[Ljava/lang/Object;)Lor2;

    .line 92
    .line 93
    .line 94
    goto :goto_1

    .line 95
    :cond_3
    sget-object v3, Ljt2;->q:[Ljava/lang/Object;

    .line 96
    .line 97
    :goto_1
    invoke-virtual {v4}, Lr02;->w()I

    .line 98
    .line 99
    .line 100
    move-result v3

    .line 101
    iget-object v1, v1, Lu12;->a:Lh12;

    .line 102
    .line 103
    const/16 v6, 0xa

    .line 104
    .line 105
    const/4 v7, 0x3

    .line 106
    const/4 v8, 0x0

    .line 107
    if-lez v3, :cond_26

    .line 108
    .line 109
    invoke-virtual {v4}, Lr02;->x()Ljava/util/Map;

    .line 110
    .line 111
    .line 112
    move-result-object v3

    .line 113
    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 114
    .line 115
    .line 116
    move-result-object v3

    .line 117
    if-nez v3, :cond_4

    .line 118
    .line 119
    sget-object v3, Lht2;->p:Lht2;

    .line 120
    .line 121
    goto/16 :goto_3

    .line 122
    .line 123
    :cond_4
    new-instance v9, La0;

    .line 124
    .line 125
    const/4 v10, 0x4

    .line 126
    invoke-direct {v9, v10, v6}, La0;-><init>(II)V

    .line 127
    .line 128
    .line 129
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 130
    .line 131
    .line 132
    move-result-object v3

    .line 133
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 134
    .line 135
    .line 136
    move-result v11

    .line 137
    if-eqz v11, :cond_b

    .line 138
    .line 139
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 140
    .line 141
    .line 142
    move-result-object v11

    .line 143
    check-cast v11, Lvz1;

    .line 144
    .line 145
    invoke-virtual {v11}, Lvz1;->G()I

    .line 146
    .line 147
    .line 148
    move-result v12

    .line 149
    add-int/lit8 v13, v12, -0x1

    .line 150
    .line 151
    if-eqz v12, :cond_a

    .line 152
    .line 153
    if-eqz v13, :cond_9

    .line 154
    .line 155
    if-eq v13, v2, :cond_8

    .line 156
    .line 157
    const/4 v12, 0x2

    .line 158
    if-eq v13, v12, :cond_7

    .line 159
    .line 160
    if-eq v13, v7, :cond_6

    .line 161
    .line 162
    if-ne v13, v10, :cond_5

    .line 163
    .line 164
    invoke-virtual {v11}, Lvz1;->s()Ljava/lang/String;

    .line 165
    .line 166
    .line 167
    move-result-object v12

    .line 168
    invoke-virtual {v11}, Lvz1;->x()Lmq1;

    .line 169
    .line 170
    .line 171
    move-result-object v11

    .line 172
    invoke-virtual {v11}, Lmq1;->m()[B

    .line 173
    .line 174
    .line 175
    move-result-object v11

    .line 176
    invoke-virtual {v9, v12, v11}, La0;->n(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 177
    .line 178
    .line 179
    goto :goto_2

    .line 180
    :cond_5
    invoke-virtual {v11}, Lvz1;->s()Ljava/lang/String;

    .line 181
    .line 182
    .line 183
    move-result-object v0

    .line 184
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 185
    .line 186
    .line 187
    move-result-object v0

    .line 188
    const-string v1, "Could not serialize Flag for override: "

    .line 189
    .line 190
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 191
    .line 192
    .line 193
    move-result-object v0

    .line 194
    invoke-static {v0}, Loy;->i(Ljava/lang/String;)V

    .line 195
    .line 196
    .line 197
    throw v5

    .line 198
    :cond_6
    invoke-virtual {v11}, Lvz1;->s()Ljava/lang/String;

    .line 199
    .line 200
    .line 201
    move-result-object v12

    .line 202
    invoke-virtual {v11}, Lvz1;->w()Ljava/lang/String;

    .line 203
    .line 204
    .line 205
    move-result-object v11

    .line 206
    invoke-virtual {v9, v12, v11}, La0;->n(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 207
    .line 208
    .line 209
    goto :goto_2

    .line 210
    :cond_7
    invoke-virtual {v11}, Lvz1;->s()Ljava/lang/String;

    .line 211
    .line 212
    .line 213
    move-result-object v12

    .line 214
    invoke-virtual {v11}, Lvz1;->v()D

    .line 215
    .line 216
    .line 217
    move-result-wide v13

    .line 218
    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 219
    .line 220
    .line 221
    move-result-object v11

    .line 222
    invoke-virtual {v9, v12, v11}, La0;->n(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 223
    .line 224
    .line 225
    goto :goto_2

    .line 226
    :cond_8
    invoke-virtual {v11}, Lvz1;->s()Ljava/lang/String;

    .line 227
    .line 228
    .line 229
    move-result-object v12

    .line 230
    invoke-virtual {v11}, Lvz1;->u()Z

    .line 231
    .line 232
    .line 233
    move-result v11

    .line 234
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 235
    .line 236
    .line 237
    move-result-object v11

    .line 238
    invoke-virtual {v9, v12, v11}, La0;->n(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 239
    .line 240
    .line 241
    goto :goto_2

    .line 242
    :cond_9
    invoke-virtual {v11}, Lvz1;->s()Ljava/lang/String;

    .line 243
    .line 244
    .line 245
    move-result-object v12

    .line 246
    invoke-virtual {v11}, Lvz1;->t()J

    .line 247
    .line 248
    .line 249
    move-result-wide v13

    .line 250
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 251
    .line 252
    .line 253
    move-result-object v11

    .line 254
    invoke-virtual {v9, v12, v11}, La0;->n(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 255
    .line 256
    .line 257
    goto :goto_2

    .line 258
    :cond_a
    throw v5

    .line 259
    :cond_b
    invoke-virtual {v9, v8}, La0;->p(Z)Lht2;

    .line 260
    .line 261
    .line 262
    move-result-object v3

    .line 263
    :goto_3
    invoke-virtual {v3}, Lkr2;->isEmpty()Z

    .line 264
    .line 265
    .line 266
    move-result v9

    .line 267
    if-nez v9, :cond_26

    .line 268
    .line 269
    new-instance v9, Ljava/util/HashMap;

    .line 270
    .line 271
    invoke-direct {v9, v3}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 272
    .line 273
    .line 274
    new-instance v3, Lbc;

    .line 275
    .line 276
    invoke-direct {v3, v7, v8}, Lbc;-><init>(IB)V

    .line 277
    .line 278
    .line 279
    iget-object v1, v1, Lh12;->a:Lds2;

    .line 280
    .line 281
    invoke-virtual {v1}, Lwq2;->a()Lq01;

    .line 282
    .line 283
    .line 284
    move-result-object v1

    .line 285
    :goto_4
    move-object v10, v1

    .line 286
    check-cast v10, Lzq2;

    .line 287
    .line 288
    invoke-virtual {v10}, Lzq2;->hasNext()Z

    .line 289
    .line 290
    .line 291
    move-result v11

    .line 292
    const-string v12, ": "

    .line 293
    .line 294
    if-eqz v11, :cond_14

    .line 295
    .line 296
    invoke-virtual {v10}, Lzq2;->next()Ljava/lang/Object;

    .line 297
    .line 298
    .line 299
    move-result-object v10

    .line 300
    check-cast v10, Le12;

    .line 301
    .line 302
    iget-object v11, v10, Le12;->j:Ljava/lang/String;

    .line 303
    .line 304
    iget-wide v13, v10, Le12;->c:J

    .line 305
    .line 306
    if-eqz v11, :cond_c

    .line 307
    .line 308
    goto :goto_5

    .line 309
    :cond_c
    invoke-static {v13, v14}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    .line 310
    .line 311
    .line 312
    move-result-object v11

    .line 313
    :goto_5
    invoke-virtual {v9, v11}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 314
    .line 315
    .line 316
    move-result-object v11

    .line 317
    if-nez v11, :cond_d

    .line 318
    .line 319
    invoke-virtual {v3, v10}, Lbc;->c(Ljava/lang/Object;)V

    .line 320
    .line 321
    .line 322
    goto :goto_4

    .line 323
    :cond_d
    instance-of v15, v11, Ljava/lang/String;

    .line 324
    .line 325
    if-eqz v15, :cond_e

    .line 326
    .line 327
    new-instance v15, Le12;

    .line 328
    .line 329
    iget-wide v12, v10, Le12;->c:J

    .line 330
    .line 331
    iget-object v10, v10, Le12;->j:Ljava/lang/String;

    .line 332
    .line 333
    const/16 v19, 0x4

    .line 334
    .line 335
    const-wide/16 v20, 0x0

    .line 336
    .line 337
    move-object/from16 v18, v10

    .line 338
    .line 339
    move-object/from16 v22, v11

    .line 340
    .line 341
    move-wide/from16 v16, v12

    .line 342
    .line 343
    invoke-direct/range {v15 .. v22}, Le12;-><init>(JLjava/lang/String;IJLjava/lang/Object;)V

    .line 344
    .line 345
    .line 346
    invoke-virtual {v3, v15}, Lbc;->c(Ljava/lang/Object;)V

    .line 347
    .line 348
    .line 349
    goto :goto_4

    .line 350
    :cond_e
    instance-of v15, v11, [B

    .line 351
    .line 352
    if-eqz v15, :cond_f

    .line 353
    .line 354
    new-instance v15, Le12;

    .line 355
    .line 356
    iget-wide v12, v10, Le12;->c:J

    .line 357
    .line 358
    iget-object v10, v10, Le12;->j:Ljava/lang/String;

    .line 359
    .line 360
    const/16 v19, 0x5

    .line 361
    .line 362
    const-wide/16 v20, 0x0

    .line 363
    .line 364
    move-object/from16 v18, v10

    .line 365
    .line 366
    move-object/from16 v22, v11

    .line 367
    .line 368
    move-wide/from16 v16, v12

    .line 369
    .line 370
    invoke-direct/range {v15 .. v22}, Le12;-><init>(JLjava/lang/String;IJLjava/lang/Object;)V

    .line 371
    .line 372
    .line 373
    invoke-virtual {v3, v15}, Lbc;->c(Ljava/lang/Object;)V

    .line 374
    .line 375
    .line 376
    goto :goto_4

    .line 377
    :cond_f
    instance-of v15, v11, Ljava/lang/Boolean;

    .line 378
    .line 379
    if-eqz v15, :cond_10

    .line 380
    .line 381
    check-cast v11, Ljava/lang/Boolean;

    .line 382
    .line 383
    new-instance v12, Le12;

    .line 384
    .line 385
    iget-wide v13, v10, Le12;->c:J

    .line 386
    .line 387
    iget-object v15, v10, Le12;->j:Ljava/lang/String;

    .line 388
    .line 389
    invoke-virtual {v11}, Ljava/lang/Boolean;->booleanValue()Z

    .line 390
    .line 391
    .line 392
    move-result v16

    .line 393
    const-wide/16 v17, 0x0

    .line 394
    .line 395
    const/16 v19, 0x0

    .line 396
    .line 397
    invoke-direct/range {v12 .. v19}, Le12;-><init>(JLjava/lang/String;IJLjava/lang/Object;)V

    .line 398
    .line 399
    .line 400
    invoke-virtual {v3, v12}, Lbc;->c(Ljava/lang/Object;)V

    .line 401
    .line 402
    .line 403
    goto :goto_4

    .line 404
    :cond_10
    instance-of v15, v11, Ljava/lang/Long;

    .line 405
    .line 406
    if-eqz v15, :cond_11

    .line 407
    .line 408
    new-instance v16, Le12;

    .line 409
    .line 410
    iget-wide v12, v10, Le12;->c:J

    .line 411
    .line 412
    iget-object v10, v10, Le12;->j:Ljava/lang/String;

    .line 413
    .line 414
    check-cast v11, Ljava/lang/Long;

    .line 415
    .line 416
    invoke-virtual {v11}, Ljava/lang/Long;->longValue()J

    .line 417
    .line 418
    .line 419
    move-result-wide v21

    .line 420
    const/16 v23, 0x0

    .line 421
    .line 422
    const/16 v20, 0x2

    .line 423
    .line 424
    move-object/from16 v19, v10

    .line 425
    .line 426
    move-wide/from16 v17, v12

    .line 427
    .line 428
    invoke-direct/range {v16 .. v23}, Le12;-><init>(JLjava/lang/String;IJLjava/lang/Object;)V

    .line 429
    .line 430
    .line 431
    move-object/from16 v10, v16

    .line 432
    .line 433
    invoke-virtual {v3, v10}, Lbc;->c(Ljava/lang/Object;)V

    .line 434
    .line 435
    .line 436
    goto/16 :goto_4

    .line 437
    .line 438
    :cond_11
    instance-of v15, v11, Ljava/lang/Double;

    .line 439
    .line 440
    if-eqz v15, :cond_12

    .line 441
    .line 442
    check-cast v11, Ljava/lang/Double;

    .line 443
    .line 444
    new-instance v12, Le12;

    .line 445
    .line 446
    iget-wide v13, v10, Le12;->c:J

    .line 447
    .line 448
    iget-object v15, v10, Le12;->j:Ljava/lang/String;

    .line 449
    .line 450
    invoke-virtual {v11}, Ljava/lang/Double;->doubleValue()D

    .line 451
    .line 452
    .line 453
    move-result-wide v10

    .line 454
    invoke-static {v10, v11}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    .line 455
    .line 456
    .line 457
    move-result-wide v17

    .line 458
    const/16 v19, 0x0

    .line 459
    .line 460
    const/16 v16, 0x3

    .line 461
    .line 462
    invoke-direct/range {v12 .. v19}, Le12;-><init>(JLjava/lang/String;IJLjava/lang/Object;)V

    .line 463
    .line 464
    .line 465
    invoke-virtual {v3, v12}, Lbc;->c(Ljava/lang/Object;)V

    .line 466
    .line 467
    .line 468
    goto/16 :goto_4

    .line 469
    .line 470
    :cond_12
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 471
    .line 472
    iget-object v1, v10, Le12;->j:Ljava/lang/String;

    .line 473
    .line 474
    if-eqz v1, :cond_13

    .line 475
    .line 476
    goto :goto_6

    .line 477
    :cond_13
    invoke-static {v13, v14}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    .line 478
    .line 479
    .line 480
    move-result-object v1

    .line 481
    :goto_6
    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 482
    .line 483
    .line 484
    move-result-object v2

    .line 485
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 486
    .line 487
    .line 488
    move-result-object v3

    .line 489
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 490
    .line 491
    .line 492
    move-result v3

    .line 493
    add-int/lit8 v3, v3, 0x2e

    .line 494
    .line 495
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 496
    .line 497
    .line 498
    move-result v4

    .line 499
    new-instance v5, Ljava/lang/StringBuilder;

    .line 500
    .line 501
    add-int/2addr v3, v4

    .line 502
    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 503
    .line 504
    .line 505
    const-string v3, "Cannot serialize override for existing flag "

    .line 506
    .line 507
    invoke-static {v5, v3, v1, v12, v2}, Lyh;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 508
    .line 509
    .line 510
    move-result-object v1

    .line 511
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 512
    .line 513
    .line 514
    throw v0

    .line 515
    :cond_14
    invoke-virtual {v9}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    .line 516
    .line 517
    .line 518
    move-result-object v1

    .line 519
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 520
    .line 521
    .line 522
    move-result-object v1

    .line 523
    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 524
    .line 525
    .line 526
    move-result v10

    .line 527
    if-eqz v10, :cond_25

    .line 528
    .line 529
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 530
    .line 531
    .line 532
    move-result-object v10

    .line 533
    check-cast v10, Ljava/lang/String;

    .line 534
    .line 535
    invoke-virtual {v9, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 536
    .line 537
    .line 538
    move-result-object v11

    .line 539
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    .line 540
    .line 541
    .line 542
    move-result v13

    .line 543
    const/16 v14, 0x13

    .line 544
    .line 545
    const-wide/16 v15, 0x0

    .line 546
    .line 547
    if-gt v13, v14, :cond_15

    .line 548
    .line 549
    if-nez v13, :cond_17

    .line 550
    .line 551
    :cond_15
    move-object/from16 v23, v5

    .line 552
    .line 553
    move/from16 p1, v7

    .line 554
    .line 555
    :cond_16
    :goto_8
    move-wide/from16 v25, v15

    .line 556
    .line 557
    goto :goto_e

    .line 558
    :cond_17
    invoke-virtual {v10, v8}, Ljava/lang/String;->charAt(I)C

    .line 559
    .line 560
    .line 561
    move-result v14

    .line 562
    add-int/lit8 v14, v14, -0x30

    .line 563
    .line 564
    move/from16 p1, v7

    .line 565
    .line 566
    int-to-long v7, v14

    .line 567
    const-wide/16 v17, 0x1

    .line 568
    .line 569
    cmp-long v14, v7, v17

    .line 570
    .line 571
    if-ltz v14, :cond_18

    .line 572
    .line 573
    const-wide/16 v17, 0x9

    .line 574
    .line 575
    cmp-long v14, v7, v17

    .line 576
    .line 577
    if-lez v14, :cond_19

    .line 578
    .line 579
    :cond_18
    move-object/from16 v23, v5

    .line 580
    .line 581
    goto :goto_8

    .line 582
    :cond_19
    move v14, v2

    .line 583
    :goto_9
    if-ge v14, v13, :cond_1d

    .line 584
    .line 585
    invoke-virtual {v10, v14}, Ljava/lang/String;->charAt(I)C

    .line 586
    .line 587
    .line 588
    move-result v17

    .line 589
    add-int/lit8 v2, v17, -0x30

    .line 590
    .line 591
    if-gez v2, :cond_1a

    .line 592
    .line 593
    const/16 v17, 0x1

    .line 594
    .line 595
    :goto_a
    move-object/from16 v23, v5

    .line 596
    .line 597
    goto :goto_b

    .line 598
    :cond_1a
    const/16 v17, 0x0

    .line 599
    .line 600
    goto :goto_a

    .line 601
    :goto_b
    const/16 v5, 0x9

    .line 602
    .line 603
    if-le v2, v5, :cond_1b

    .line 604
    .line 605
    const/4 v5, 0x1

    .line 606
    goto :goto_c

    .line 607
    :cond_1b
    const/4 v5, 0x0

    .line 608
    :goto_c
    or-int v5, v17, v5

    .line 609
    .line 610
    if-eqz v5, :cond_1c

    .line 611
    .line 612
    :goto_d
    goto :goto_8

    .line 613
    :cond_1c
    const-wide/16 v17, 0xa

    .line 614
    .line 615
    mul-long v7, v7, v17

    .line 616
    .line 617
    move-wide/from16 v17, v7

    .line 618
    .line 619
    int-to-long v6, v2

    .line 620
    add-long v7, v17, v6

    .line 621
    .line 622
    add-int/lit8 v14, v14, 0x1

    .line 623
    .line 624
    move-object/from16 v5, v23

    .line 625
    .line 626
    const/4 v2, 0x1

    .line 627
    const/16 v6, 0xa

    .line 628
    .line 629
    goto :goto_9

    .line 630
    :cond_1d
    move-object/from16 v23, v5

    .line 631
    .line 632
    cmp-long v2, v7, v15

    .line 633
    .line 634
    if-ltz v2, :cond_16

    .line 635
    .line 636
    const-wide v13, 0x1fffffffffffffffL

    .line 637
    .line 638
    .line 639
    .line 640
    .line 641
    cmp-long v2, v7, v13

    .line 642
    .line 643
    if-lez v2, :cond_1e

    .line 644
    .line 645
    goto :goto_d

    .line 646
    :cond_1e
    move-wide/from16 v25, v7

    .line 647
    .line 648
    :goto_e
    cmp-long v2, v25, v15

    .line 649
    .line 650
    if-nez v2, :cond_1f

    .line 651
    .line 652
    move-object/from16 v27, v10

    .line 653
    .line 654
    goto :goto_f

    .line 655
    :cond_1f
    move-object/from16 v27, v23

    .line 656
    .line 657
    :goto_f
    instance-of v2, v11, Ljava/lang/String;

    .line 658
    .line 659
    if-eqz v2, :cond_20

    .line 660
    .line 661
    new-instance v13, Le12;

    .line 662
    .line 663
    const/16 v17, 0x4

    .line 664
    .line 665
    const-wide/16 v18, 0x0

    .line 666
    .line 667
    move-object/from16 v20, v11

    .line 668
    .line 669
    move-wide/from16 v14, v25

    .line 670
    .line 671
    move-object/from16 v16, v27

    .line 672
    .line 673
    invoke-direct/range {v13 .. v20}, Le12;-><init>(JLjava/lang/String;IJLjava/lang/Object;)V

    .line 674
    .line 675
    .line 676
    invoke-virtual {v3, v13}, Lbc;->c(Ljava/lang/Object;)V

    .line 677
    .line 678
    .line 679
    :goto_10
    move/from16 v7, p1

    .line 680
    .line 681
    move-object/from16 v5, v23

    .line 682
    .line 683
    const/4 v2, 0x1

    .line 684
    const/16 v6, 0xa

    .line 685
    .line 686
    const/4 v8, 0x0

    .line 687
    goto/16 :goto_7

    .line 688
    .line 689
    :cond_20
    move-object v2, v11

    .line 690
    instance-of v6, v2, [B

    .line 691
    .line 692
    if-eqz v6, :cond_21

    .line 693
    .line 694
    new-instance v13, Le12;

    .line 695
    .line 696
    const/16 v17, 0x5

    .line 697
    .line 698
    const-wide/16 v18, 0x0

    .line 699
    .line 700
    move-object/from16 v20, v2

    .line 701
    .line 702
    move-wide/from16 v14, v25

    .line 703
    .line 704
    move-object/from16 v16, v27

    .line 705
    .line 706
    invoke-direct/range {v13 .. v20}, Le12;-><init>(JLjava/lang/String;IJLjava/lang/Object;)V

    .line 707
    .line 708
    .line 709
    invoke-virtual {v3, v13}, Lbc;->c(Ljava/lang/Object;)V

    .line 710
    .line 711
    .line 712
    goto :goto_10

    .line 713
    :cond_21
    instance-of v6, v2, Ljava/lang/Boolean;

    .line 714
    .line 715
    if-eqz v6, :cond_22

    .line 716
    .line 717
    move-object v11, v2

    .line 718
    check-cast v11, Ljava/lang/Boolean;

    .line 719
    .line 720
    new-instance v24, Le12;

    .line 721
    .line 722
    invoke-virtual {v11}, Ljava/lang/Boolean;->booleanValue()Z

    .line 723
    .line 724
    .line 725
    move-result v28

    .line 726
    const-wide/16 v29, 0x0

    .line 727
    .line 728
    const/16 v31, 0x0

    .line 729
    .line 730
    invoke-direct/range {v24 .. v31}, Le12;-><init>(JLjava/lang/String;IJLjava/lang/Object;)V

    .line 731
    .line 732
    .line 733
    move-object/from16 v2, v24

    .line 734
    .line 735
    invoke-virtual {v3, v2}, Lbc;->c(Ljava/lang/Object;)V

    .line 736
    .line 737
    .line 738
    goto :goto_10

    .line 739
    :cond_22
    instance-of v6, v2, Ljava/lang/Long;

    .line 740
    .line 741
    if-eqz v6, :cond_23

    .line 742
    .line 743
    new-instance v24, Le12;

    .line 744
    .line 745
    move-object v11, v2

    .line 746
    check-cast v11, Ljava/lang/Long;

    .line 747
    .line 748
    invoke-virtual {v11}, Ljava/lang/Long;->longValue()J

    .line 749
    .line 750
    .line 751
    move-result-wide v29

    .line 752
    const/16 v31, 0x0

    .line 753
    .line 754
    const/16 v28, 0x2

    .line 755
    .line 756
    invoke-direct/range {v24 .. v31}, Le12;-><init>(JLjava/lang/String;IJLjava/lang/Object;)V

    .line 757
    .line 758
    .line 759
    move-object/from16 v2, v24

    .line 760
    .line 761
    invoke-virtual {v3, v2}, Lbc;->c(Ljava/lang/Object;)V

    .line 762
    .line 763
    .line 764
    goto :goto_10

    .line 765
    :cond_23
    instance-of v6, v2, Ljava/lang/Double;

    .line 766
    .line 767
    if-eqz v6, :cond_24

    .line 768
    .line 769
    move-object v11, v2

    .line 770
    check-cast v11, Ljava/lang/Double;

    .line 771
    .line 772
    new-instance v24, Le12;

    .line 773
    .line 774
    invoke-virtual {v11}, Ljava/lang/Double;->doubleValue()D

    .line 775
    .line 776
    .line 777
    move-result-wide v6

    .line 778
    invoke-static {v6, v7}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    .line 779
    .line 780
    .line 781
    move-result-wide v29

    .line 782
    const/16 v31, 0x0

    .line 783
    .line 784
    const/16 v28, 0x3

    .line 785
    .line 786
    invoke-direct/range {v24 .. v31}, Le12;-><init>(JLjava/lang/String;IJLjava/lang/Object;)V

    .line 787
    .line 788
    .line 789
    move-object/from16 v2, v24

    .line 790
    .line 791
    invoke-virtual {v3, v2}, Lbc;->c(Ljava/lang/Object;)V

    .line 792
    .line 793
    .line 794
    goto :goto_10

    .line 795
    :cond_24
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 796
    .line 797
    .line 798
    move-result-object v0

    .line 799
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    .line 800
    .line 801
    .line 802
    move-result v1

    .line 803
    add-int/lit8 v1, v1, 0x1c

    .line 804
    .line 805
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 806
    .line 807
    .line 808
    move-result v2

    .line 809
    new-instance v3, Ljava/lang/StringBuilder;

    .line 810
    .line 811
    add-int/2addr v1, v2

    .line 812
    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 813
    .line 814
    .line 815
    const-string v1, "Cannot serialize override "

    .line 816
    .line 817
    invoke-static {v3, v1, v10, v12, v0}, Lyh;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 818
    .line 819
    .line 820
    move-result-object v0

    .line 821
    invoke-static {v0}, Loy;->i(Ljava/lang/String;)V

    .line 822
    .line 823
    .line 824
    throw v23

    .line 825
    :cond_25
    move/from16 p1, v7

    .line 826
    .line 827
    new-instance v1, Lh12;

    .line 828
    .line 829
    invoke-virtual {v3}, Lbc;->e()Llt2;

    .line 830
    .line 831
    .line 832
    move-result-object v2

    .line 833
    invoke-direct {v1, v2}, Lh12;-><init>(Lds2;)V

    .line 834
    .line 835
    .line 836
    goto :goto_11

    .line 837
    :cond_26
    move/from16 p1, v7

    .line 838
    .line 839
    :goto_11
    iget-object v2, v1, Lh12;->a:Lds2;

    .line 840
    .line 841
    check-cast v2, Llt2;

    .line 842
    .line 843
    iget-object v2, v2, Llt2;->o:Lfr2;

    .line 844
    .line 845
    invoke-virtual {v2}, Ljava/util/AbstractCollection;->size()I

    .line 846
    .line 847
    .line 848
    move-result v2

    .line 849
    add-int/lit8 v2, v2, 0x3

    .line 850
    .line 851
    const-string v3, "expectedSize"

    .line 852
    .line 853
    invoke-static {v2, v3}, Lii2;->b(ILjava/lang/String;)V

    .line 854
    .line 855
    .line 856
    new-instance v3, La0;

    .line 857
    .line 858
    const/16 v5, 0xa

    .line 859
    .line 860
    invoke-direct {v3, v2, v5}, La0;-><init>(II)V

    .line 861
    .line 862
    .line 863
    iget-object v1, v1, Lh12;->a:Lds2;

    .line 864
    .line 865
    invoke-virtual {v1}, Lwq2;->a()Lq01;

    .line 866
    .line 867
    .line 868
    move-result-object v1

    .line 869
    :goto_12
    move-object v2, v1

    .line 870
    check-cast v2, Lzq2;

    .line 871
    .line 872
    invoke-virtual {v2}, Lzq2;->hasNext()Z

    .line 873
    .line 874
    .line 875
    move-result v5

    .line 876
    if-eqz v5, :cond_28

    .line 877
    .line 878
    invoke-virtual {v2}, Lzq2;->next()Ljava/lang/Object;

    .line 879
    .line 880
    .line 881
    move-result-object v2

    .line 882
    check-cast v2, Le12;

    .line 883
    .line 884
    iget-object v5, v2, Le12;->j:Ljava/lang/String;

    .line 885
    .line 886
    if-eqz v5, :cond_27

    .line 887
    .line 888
    goto :goto_13

    .line 889
    :cond_27
    iget-wide v5, v2, Le12;->c:J

    .line 890
    .line 891
    invoke-static {v5, v6}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    .line 892
    .line 893
    .line 894
    move-result-object v5

    .line 895
    :goto_13
    invoke-virtual {v2}, Le12;->a()Ljava/lang/Object;

    .line 896
    .line 897
    .line 898
    move-result-object v2

    .line 899
    invoke-virtual {v3, v5, v2}, La0;->n(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 900
    .line 901
    .line 902
    goto :goto_12

    .line 903
    :cond_28
    invoke-virtual {v4}, Lr02;->u()Ljava/lang/String;

    .line 904
    .line 905
    .line 906
    move-result-object v1

    .line 907
    const-string v2, "__phenotype_server_token"

    .line 908
    .line 909
    invoke-virtual {v3, v2, v1}, La0;->n(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 910
    .line 911
    .line 912
    invoke-virtual {v4}, Lr02;->s()Ljava/lang/String;

    .line 913
    .line 914
    .line 915
    move-result-object v1

    .line 916
    const-string v2, "__phenotype_snapshot_token"

    .line 917
    .line 918
    invoke-virtual {v3, v2, v1}, La0;->n(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 919
    .line 920
    .line 921
    invoke-virtual {v4}, Lr02;->v()J

    .line 922
    .line 923
    .line 924
    move-result-wide v1

    .line 925
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 926
    .line 927
    .line 928
    move-result-object v1

    .line 929
    const-string v2, "__phenotype_configuration_version"

    .line 930
    .line 931
    invoke-virtual {v3, v2, v1}, La0;->n(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 932
    .line 933
    .line 934
    const/4 v1, 0x0

    .line 935
    invoke-virtual {v3, v1}, La0;->p(Z)Lht2;

    .line 936
    .line 937
    .line 938
    move-result-object v1

    .line 939
    iput-object v1, v0, Lae;->d:Ljava/lang/Object;

    .line 940
    .line 941
    move-object/from16 v1, p2

    .line 942
    .line 943
    iput-object v1, v0, Lae;->e:Ljava/lang/Object;

    .line 944
    .line 945
    return-void
.end method


# virtual methods
.method public a(IIII[II[I)Z
    .locals 14

    .line 1
    move-object/from16 v1, p5

    .line 2
    .line 3
    move/from16 v8, p6

    .line 4
    .line 5
    iget-object v0, p0, Lae;->d:Ljava/lang/Object;

    .line 6
    .line 7
    move-object v3, v0

    .line 8
    check-cast v3, Landroidx/core/widget/NestedScrollView;

    .line 9
    .line 10
    iget-boolean v0, p0, Lae;->a:Z

    .line 11
    .line 12
    const/4 v10, 0x0

    .line 13
    if-eqz v0, :cond_a

    .line 14
    .line 15
    invoke-virtual {p0, v8}, Lae;->b(I)Landroid/view/ViewParent;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    if-nez v2, :cond_0

    .line 20
    .line 21
    goto/16 :goto_4

    .line 22
    .line 23
    :cond_0
    const/4 v11, 0x1

    .line 24
    if-nez p1, :cond_2

    .line 25
    .line 26
    if-nez p2, :cond_2

    .line 27
    .line 28
    if-nez p3, :cond_2

    .line 29
    .line 30
    if-eqz p4, :cond_1

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_1
    if-eqz v1, :cond_a

    .line 34
    .line 35
    aput v10, v1, v10

    .line 36
    .line 37
    aput v10, v1, v11

    .line 38
    .line 39
    return v10

    .line 40
    :cond_2
    :goto_0
    if-eqz v1, :cond_3

    .line 41
    .line 42
    invoke-virtual {v3, v1}, Landroid/view/View;->getLocationInWindow([I)V

    .line 43
    .line 44
    .line 45
    aget v0, v1, v10

    .line 46
    .line 47
    aget v4, v1, v11

    .line 48
    .line 49
    move v12, v0

    .line 50
    move v13, v4

    .line 51
    goto :goto_1

    .line 52
    :cond_3
    move v12, v10

    .line 53
    move v13, v12

    .line 54
    :goto_1
    if-nez p7, :cond_5

    .line 55
    .line 56
    iget-object v0, p0, Lae;->e:Ljava/lang/Object;

    .line 57
    .line 58
    check-cast v0, [I

    .line 59
    .line 60
    if-nez v0, :cond_4

    .line 61
    .line 62
    const/4 v0, 0x2

    .line 63
    new-array v0, v0, [I

    .line 64
    .line 65
    iput-object v0, p0, Lae;->e:Ljava/lang/Object;

    .line 66
    .line 67
    :cond_4
    iget-object p0, p0, Lae;->e:Ljava/lang/Object;

    .line 68
    .line 69
    check-cast p0, [I

    .line 70
    .line 71
    aput v10, p0, v10

    .line 72
    .line 73
    aput v10, p0, v11

    .line 74
    .line 75
    move-object v9, p0

    .line 76
    goto :goto_2

    .line 77
    :cond_5
    move-object/from16 v9, p7

    .line 78
    .line 79
    :goto_2
    instance-of p0, v2, Lih0;

    .line 80
    .line 81
    if-eqz p0, :cond_6

    .line 82
    .line 83
    check-cast v2, Lih0;

    .line 84
    .line 85
    move v4, p1

    .line 86
    move/from16 v5, p2

    .line 87
    .line 88
    move/from16 v6, p3

    .line 89
    .line 90
    move/from16 v7, p4

    .line 91
    .line 92
    invoke-interface/range {v2 .. v9}, Lih0;->c(Landroidx/core/widget/NestedScrollView;IIIII[I)V

    .line 93
    .line 94
    .line 95
    goto :goto_3

    .line 96
    :cond_6
    aget p0, v9, v10

    .line 97
    .line 98
    add-int p0, p0, p3

    .line 99
    .line 100
    aput p0, v9, v10

    .line 101
    .line 102
    aget p0, v9, v11

    .line 103
    .line 104
    add-int p0, p0, p4

    .line 105
    .line 106
    aput p0, v9, v11

    .line 107
    .line 108
    instance-of p0, v2, Lhh0;

    .line 109
    .line 110
    if-eqz p0, :cond_7

    .line 111
    .line 112
    check-cast v2, Lhh0;

    .line 113
    .line 114
    move v4, p1

    .line 115
    move/from16 v5, p2

    .line 116
    .line 117
    move/from16 v6, p3

    .line 118
    .line 119
    move/from16 v7, p4

    .line 120
    .line 121
    move/from16 v8, p6

    .line 122
    .line 123
    invoke-interface/range {v2 .. v8}, Lhh0;->e(Landroidx/core/widget/NestedScrollView;IIIII)V

    .line 124
    .line 125
    .line 126
    goto :goto_3

    .line 127
    :cond_7
    if-nez p6, :cond_8

    .line 128
    .line 129
    move v4, p1

    .line 130
    move/from16 v5, p2

    .line 131
    .line 132
    move/from16 v6, p3

    .line 133
    .line 134
    move/from16 v7, p4

    .line 135
    .line 136
    :try_start_0
    invoke-interface/range {v2 .. v7}, Landroid/view/ViewParent;->onNestedScroll(Landroid/view/View;IIII)V
    :try_end_0
    .catch Ljava/lang/AbstractMethodError; {:try_start_0 .. :try_end_0} :catch_0

    .line 137
    .line 138
    .line 139
    goto :goto_3

    .line 140
    :catch_0
    move-exception v0

    .line 141
    move-object p0, v0

    .line 142
    new-instance p1, Ljava/lang/StringBuilder;

    .line 143
    .line 144
    const-string v0, "ViewParent "

    .line 145
    .line 146
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 147
    .line 148
    .line 149
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 150
    .line 151
    .line 152
    const-string v0, " does not implement interface method onNestedScroll"

    .line 153
    .line 154
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 155
    .line 156
    .line 157
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 158
    .line 159
    .line 160
    move-result-object p1

    .line 161
    const-string v0, "ViewParentCompat"

    .line 162
    .line 163
    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 164
    .line 165
    .line 166
    :cond_8
    :goto_3
    if-eqz v1, :cond_9

    .line 167
    .line 168
    invoke-virtual {v3, v1}, Landroid/view/View;->getLocationInWindow([I)V

    .line 169
    .line 170
    .line 171
    aget p0, v1, v10

    .line 172
    .line 173
    sub-int/2addr p0, v12

    .line 174
    aput p0, v1, v10

    .line 175
    .line 176
    aget p0, v1, v11

    .line 177
    .line 178
    sub-int/2addr p0, v13

    .line 179
    aput p0, v1, v11

    .line 180
    .line 181
    :cond_9
    return v11

    .line 182
    :cond_a
    :goto_4
    return v10
.end method

.method public b(I)Landroid/view/ViewParent;
    .locals 1

    .line 1
    if-eqz p1, :cond_1

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    if-eq p1, v0, :cond_0

    .line 5
    .line 6
    const/4 p0, 0x0

    .line 7
    return-object p0

    .line 8
    :cond_0
    iget-object p0, p0, Lae;->c:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast p0, Landroid/view/ViewParent;

    .line 11
    .line 12
    return-object p0

    .line 13
    :cond_1
    iget-object p0, p0, Lae;->b:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast p0, Landroid/view/ViewParent;

    .line 16
    .line 17
    return-object p0
.end method

.method public c()V
    .locals 3

    .line 1
    iget-object v0, p0, Lae;->c:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/util/ArrayDeque;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->descendingIterator()Ljava/util/Iterator;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    if-eqz v1, :cond_1

    .line 14
    .line 15
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    check-cast v1, Lqw;

    .line 20
    .line 21
    iget-boolean v2, v1, Lqw;->a:Z

    .line 22
    .line 23
    if-nez v2, :cond_0

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    iget-object p0, v1, Lqw;->b:Lsw;

    .line 27
    .line 28
    invoke-virtual {p0}, Lsw;->a()V

    .line 29
    .line 30
    .line 31
    const/4 p0, 0x0

    .line 32
    throw p0

    .line 33
    :cond_1
    iget-object p0, p0, Lae;->b:Ljava/lang/Object;

    .line 34
    .line 35
    check-cast p0, Lx2;

    .line 36
    .line 37
    if-eqz p0, :cond_2

    .line 38
    .line 39
    invoke-virtual {p0}, Lx2;->run()V

    .line 40
    .line 41
    .line 42
    :cond_2
    return-void
.end method

.method public d()V
    .locals 5

    .line 1
    iget-object v0, p0, Lae;->c:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/util/ArrayDeque;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->descendingIterator()Ljava/util/Iterator;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    const/4 v2, 0x1

    .line 14
    const/4 v3, 0x0

    .line 15
    if-eqz v1, :cond_1

    .line 16
    .line 17
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    check-cast v1, Lqw;

    .line 22
    .line 23
    iget-boolean v1, v1, Lqw;->a:Z

    .line 24
    .line 25
    if-eqz v1, :cond_0

    .line 26
    .line 27
    move v0, v2

    .line 28
    goto :goto_0

    .line 29
    :cond_1
    move v0, v3

    .line 30
    :goto_0
    iget-object v1, p0, Lae;->e:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast v1, Landroid/window/OnBackInvokedDispatcher;

    .line 33
    .line 34
    if-eqz v1, :cond_3

    .line 35
    .line 36
    if-eqz v0, :cond_2

    .line 37
    .line 38
    iget-boolean v4, p0, Lae;->a:Z

    .line 39
    .line 40
    if-nez v4, :cond_2

    .line 41
    .line 42
    iget-object v0, p0, Lae;->d:Ljava/lang/Object;

    .line 43
    .line 44
    check-cast v0, Landroid/window/OnBackInvokedCallback;

    .line 45
    .line 46
    invoke-static {v1, v3, v0}, Lgi0;->b(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 47
    .line 48
    .line 49
    iput-boolean v2, p0, Lae;->a:Z

    .line 50
    .line 51
    return-void

    .line 52
    :cond_2
    if-nez v0, :cond_3

    .line 53
    .line 54
    iget-boolean v0, p0, Lae;->a:Z

    .line 55
    .line 56
    if-eqz v0, :cond_3

    .line 57
    .line 58
    iget-object v0, p0, Lae;->d:Ljava/lang/Object;

    .line 59
    .line 60
    check-cast v0, Landroid/window/OnBackInvokedCallback;

    .line 61
    .line 62
    invoke-static {v1, v0}, Lgi0;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 63
    .line 64
    .line 65
    iput-boolean v3, p0, Lae;->a:Z

    .line 66
    .line 67
    :cond_3
    return-void
.end method
