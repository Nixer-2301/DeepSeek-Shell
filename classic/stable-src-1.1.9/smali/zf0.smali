.class public final Lzf0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcv;


# instance fields
.field public final a:J

.field public final b:Lij0;

.field public final c:Lig0;

.field public final d:Lex;

.field public final e:Ly71;

.field public final f:Lpp;

.field public g:Ldv;

.field public h:Lbz0;

.field public i:Lbz0;

.field public j:I

.field public k:Ldf0;

.field public l:Ldf0;

.field public m:J

.field public n:J

.field public o:J

.field public p:J

.field public q:I

.field public r:Lyr0;

.field public s:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 1
    return-void
.end method

.method public constructor <init>(J)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-wide p1, p0, Lzf0;->a:J

    .line 5
    .line 6
    new-instance p1, Lij0;

    .line 7
    .line 8
    const/16 p2, 0xa

    .line 9
    .line 10
    invoke-direct {p1, p2}, Lij0;-><init>(I)V

    .line 11
    .line 12
    .line 13
    iput-object p1, p0, Lzf0;->b:Lij0;

    .line 14
    .line 15
    new-instance p1, Lig0;

    .line 16
    .line 17
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 18
    .line 19
    .line 20
    iput-object p1, p0, Lzf0;->c:Lig0;

    .line 21
    .line 22
    new-instance p1, Lex;

    .line 23
    .line 24
    invoke-direct {p1}, Lex;-><init>()V

    .line 25
    .line 26
    .line 27
    iput-object p1, p0, Lzf0;->d:Lex;

    .line 28
    .line 29
    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    iput-wide p1, p0, Lzf0;->m:J

    .line 35
    .line 36
    new-instance p1, Ly71;

    .line 37
    .line 38
    const/16 p2, 0xb

    .line 39
    .line 40
    invoke-direct {p1, p2}, Ly71;-><init>(I)V

    .line 41
    .line 42
    .line 43
    iput-object p1, p0, Lzf0;->e:Ly71;

    .line 44
    .line 45
    new-instance p1, Lpp;

    .line 46
    .line 47
    invoke-direct {p1}, Lpp;-><init>()V

    .line 48
    .line 49
    .line 50
    iput-object p1, p0, Lzf0;->f:Lpp;

    .line 51
    .line 52
    iput-object p1, p0, Lzf0;->i:Lbz0;

    .line 53
    .line 54
    const-wide/16 p1, -0x1

    .line 55
    .line 56
    iput-wide p1, p0, Lzf0;->p:J

    .line 57
    .line 58
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 5

    .line 1
    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lzf0;->j:I

    .line 3
    .line 4
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    .line 5
    .line 6
    .line 7
    .line 8
    .line 9
    iput-wide v1, p0, Lzf0;->m:J

    .line 10
    .line 11
    const-wide/16 v1, 0x0

    .line 12
    .line 13
    iput-wide v1, p0, Lzf0;->n:J

    .line 14
    .line 15
    iput v0, p0, Lzf0;->q:I

    .line 16
    .line 17
    const-wide/16 v3, -0x1

    .line 18
    .line 19
    iput-wide v3, p0, Lzf0;->p:J

    .line 20
    .line 21
    iget-object v0, p0, Lzf0;->r:Lyr0;

    .line 22
    .line 23
    instance-of v3, v0, Lh50;

    .line 24
    .line 25
    if-eqz v3, :cond_0

    .line 26
    .line 27
    check-cast v0, Lh50;

    .line 28
    .line 29
    invoke-virtual {v0, v1, v2}, Lh50;->f(J)Z

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    if-nez v0, :cond_0

    .line 34
    .line 35
    const/4 v0, 0x1

    .line 36
    iput-boolean v0, p0, Lzf0;->s:Z

    .line 37
    .line 38
    iget-object v0, p0, Lzf0;->f:Lpp;

    .line 39
    .line 40
    iput-object v0, p0, Lzf0;->i:Lbz0;

    .line 41
    .line 42
    :cond_0
    return-void
.end method

.method public final b(Lin;)Z
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-virtual {p0, p1, v0}, Lzf0;->g(Lin;Z)Z

    .line 3
    .line 4
    .line 5
    move-result p0

    .line 6
    return p0
.end method

.method public final c(Lin;)I
    .locals 54

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v2, v0, Lzf0;->h:Lbz0;

    .line 6
    .line 7
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    sget-object v2, Lb11;->a:Ljava/lang/String;

    .line 11
    .line 12
    iget v2, v0, Lzf0;->j:I

    .line 13
    .line 14
    iget-object v8, v0, Lzf0;->d:Lex;

    .line 15
    .line 16
    iget-object v14, v0, Lzf0;->c:Lig0;

    .line 17
    .line 18
    const/4 v15, 0x0

    .line 19
    if-nez v2, :cond_0

    .line 20
    .line 21
    :try_start_0
    invoke-virtual {v0, v1, v15}, Lzf0;->g(Lin;Z)Z
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    .line 22
    .line 23
    .line 24
    goto :goto_0

    .line 25
    :catch_0
    const/4 v1, -0x1

    .line 26
    const/4 v15, -0x1

    .line 27
    const/16 v16, 0x0

    .line 28
    .line 29
    const-wide/32 v17, 0xf4240

    .line 30
    .line 31
    .line 32
    const-wide/16 v19, 0x1

    .line 33
    .line 34
    const-wide v21, -0x7fffffffffffffffL    # -4.9E-324

    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    goto/16 :goto_28

    .line 40
    .line 41
    :cond_0
    :goto_0
    iget-object v2, v0, Lzf0;->r:Lyr0;

    .line 42
    .line 43
    const/16 v16, 0x0

    .line 44
    .line 45
    iget-object v3, v0, Lzf0;->b:Lij0;

    .line 46
    .line 47
    const-wide/32 v17, 0xf4240

    .line 48
    .line 49
    .line 50
    const/4 v4, 0x1

    .line 51
    if-nez v2, :cond_35

    .line 52
    .line 53
    new-instance v2, Lij0;

    .line 54
    .line 55
    iget v5, v14, Lig0;->c:I

    .line 56
    .line 57
    invoke-direct {v2, v5}, Lij0;-><init>(I)V

    .line 58
    .line 59
    .line 60
    iget-object v5, v2, Lij0;->a:[B

    .line 61
    .line 62
    const-wide/16 v19, 0x1

    .line 63
    .line 64
    iget v6, v14, Lig0;->c:I

    .line 65
    .line 66
    invoke-virtual {v1, v5, v15, v6, v15}, Lin;->e([BIIZ)Z

    .line 67
    .line 68
    .line 69
    iget-wide v5, v1, Lin;->c:J

    .line 70
    .line 71
    iget v7, v14, Lig0;->a:I

    .line 72
    .line 73
    and-int/2addr v7, v4

    .line 74
    const-wide v21, -0x7fffffffffffffffL    # -4.9E-324

    .line 75
    .line 76
    .line 77
    .line 78
    .line 79
    iget v9, v14, Lig0;->e:I

    .line 80
    .line 81
    const/16 v10, 0x24

    .line 82
    .line 83
    if-eqz v7, :cond_2

    .line 84
    .line 85
    if-eq v9, v4, :cond_1

    .line 86
    .line 87
    move v7, v10

    .line 88
    goto :goto_2

    .line 89
    :cond_1
    :goto_1
    const/16 v7, 0x15

    .line 90
    .line 91
    goto :goto_2

    .line 92
    :cond_2
    if-eq v9, v4, :cond_3

    .line 93
    .line 94
    goto :goto_1

    .line 95
    :cond_3
    const/16 v7, 0xd

    .line 96
    .line 97
    :goto_2
    iget v9, v2, Lij0;->c:I

    .line 98
    .line 99
    const-wide/16 v23, 0x0

    .line 100
    .line 101
    add-int/lit8 v11, v7, 0x4

    .line 102
    .line 103
    const v12, 0x496e666f

    .line 104
    .line 105
    .line 106
    const v13, 0x56425249

    .line 107
    .line 108
    .line 109
    const v4, 0x58696e67

    .line 110
    .line 111
    .line 112
    if-lt v9, v11, :cond_4

    .line 113
    .line 114
    invoke-virtual {v2, v7}, Lij0;->F(I)V

    .line 115
    .line 116
    .line 117
    invoke-virtual {v2}, Lij0;->l()I

    .line 118
    .line 119
    .line 120
    move-result v7

    .line 121
    if-eq v7, v4, :cond_6

    .line 122
    .line 123
    if-ne v7, v12, :cond_4

    .line 124
    .line 125
    goto :goto_3

    .line 126
    :cond_4
    iget v7, v2, Lij0;->c:I

    .line 127
    .line 128
    const/16 v9, 0x28

    .line 129
    .line 130
    if-lt v7, v9, :cond_5

    .line 131
    .line 132
    invoke-virtual {v2, v10}, Lij0;->F(I)V

    .line 133
    .line 134
    .line 135
    invoke-virtual {v2}, Lij0;->l()I

    .line 136
    .line 137
    .line 138
    move-result v7

    .line 139
    if-ne v7, v13, :cond_5

    .line 140
    .line 141
    move v7, v13

    .line 142
    goto :goto_3

    .line 143
    :cond_5
    move v7, v15

    .line 144
    :cond_6
    :goto_3
    const-wide/16 v26, -0x1

    .line 145
    .line 146
    if-eq v7, v12, :cond_8

    .line 147
    .line 148
    if-eq v7, v13, :cond_9

    .line 149
    .line 150
    if-eq v7, v4, :cond_8

    .line 151
    .line 152
    iput v15, v1, Lin;->f:I

    .line 153
    .line 154
    move-object/from16 v39, v3

    .line 155
    .line 156
    :cond_7
    :goto_4
    move-object/from16 v30, v16

    .line 157
    .line 158
    goto/16 :goto_15

    .line 159
    .line 160
    :cond_8
    move-object/from16 v32, v2

    .line 161
    .line 162
    move-object/from16 v39, v3

    .line 163
    .line 164
    goto/16 :goto_9

    .line 165
    .line 166
    :cond_9
    iget-wide v12, v1, Lin;->d:J

    .line 167
    .line 168
    const/4 v4, 0x6

    .line 169
    invoke-virtual {v2, v4}, Lij0;->G(I)V

    .line 170
    .line 171
    .line 172
    invoke-virtual {v2}, Lij0;->l()I

    .line 173
    .line 174
    .line 175
    move-result v4

    .line 176
    iget v7, v14, Lig0;->c:I

    .line 177
    .line 178
    int-to-long v9, v7

    .line 179
    add-long v35, v12, v9

    .line 180
    .line 181
    int-to-long v9, v4

    .line 182
    add-long v9, v35, v9

    .line 183
    .line 184
    invoke-virtual {v2}, Lij0;->l()I

    .line 185
    .line 186
    .line 187
    move-result v4

    .line 188
    if-gtz v4, :cond_a

    .line 189
    .line 190
    move-object/from16 v39, v3

    .line 191
    .line 192
    :goto_5
    move-object/from16 v30, v16

    .line 193
    .line 194
    goto/16 :goto_8

    .line 195
    .line 196
    :cond_a
    iget v7, v14, Lig0;->d:I

    .line 197
    .line 198
    move-wide/from16 v31, v12

    .line 199
    .line 200
    int-to-long v11, v4

    .line 201
    iget v4, v14, Lig0;->g:I

    .line 202
    .line 203
    move-wide/from16 v33, v11

    .line 204
    .line 205
    int-to-long v11, v4

    .line 206
    mul-long v11, v11, v33

    .line 207
    .line 208
    sub-long v11, v11, v19

    .line 209
    .line 210
    invoke-static {v7, v11, v12}, Lb11;->N(IJ)J

    .line 211
    .line 212
    .line 213
    move-result-wide v33

    .line 214
    invoke-virtual {v2}, Lij0;->A()I

    .line 215
    .line 216
    .line 217
    move-result v4

    .line 218
    invoke-virtual {v2}, Lij0;->A()I

    .line 219
    .line 220
    .line 221
    move-result v7

    .line 222
    invoke-virtual {v2}, Lij0;->A()I

    .line 223
    .line 224
    .line 225
    move-result v11

    .line 226
    const/4 v12, 0x2

    .line 227
    invoke-virtual {v2, v12}, Lij0;->G(I)V

    .line 228
    .line 229
    .line 230
    iget v12, v14, Lig0;->c:I

    .line 231
    .line 232
    int-to-long v12, v12

    .line 233
    add-long v12, v31, v12

    .line 234
    .line 235
    new-array v15, v4, [J

    .line 236
    .line 237
    move-wide/from16 v31, v12

    .line 238
    .line 239
    new-array v12, v4, [J

    .line 240
    .line 241
    move-object/from16 v37, v12

    .line 242
    .line 243
    move-wide/from16 v12, v31

    .line 244
    .line 245
    move-object/from16 v31, v15

    .line 246
    .line 247
    const/4 v15, 0x0

    .line 248
    :goto_6
    if-ge v15, v4, :cond_f

    .line 249
    .line 250
    move-object/from16 v32, v2

    .line 251
    .line 252
    move-object/from16 v39, v3

    .line 253
    .line 254
    int-to-long v2, v15

    .line 255
    mul-long v2, v2, v33

    .line 256
    .line 257
    move-wide/from16 v40, v2

    .line 258
    .line 259
    int-to-long v2, v4

    .line 260
    div-long v2, v40, v2

    .line 261
    .line 262
    aput-wide v2, v31, v15

    .line 263
    .line 264
    aput-wide v12, v37, v15

    .line 265
    .line 266
    const/4 v2, 0x1

    .line 267
    if-eq v11, v2, :cond_e

    .line 268
    .line 269
    const/4 v2, 0x2

    .line 270
    if-eq v11, v2, :cond_d

    .line 271
    .line 272
    const/4 v2, 0x3

    .line 273
    if-eq v11, v2, :cond_c

    .line 274
    .line 275
    const/4 v2, 0x4

    .line 276
    if-eq v11, v2, :cond_b

    .line 277
    .line 278
    goto :goto_5

    .line 279
    :cond_b
    invoke-virtual/range {v32 .. v32}, Lij0;->x()I

    .line 280
    .line 281
    .line 282
    move-result v2

    .line 283
    goto :goto_7

    .line 284
    :cond_c
    invoke-virtual/range {v32 .. v32}, Lij0;->w()I

    .line 285
    .line 286
    .line 287
    move-result v2

    .line 288
    goto :goto_7

    .line 289
    :cond_d
    invoke-virtual/range {v32 .. v32}, Lij0;->A()I

    .line 290
    .line 291
    .line 292
    move-result v2

    .line 293
    goto :goto_7

    .line 294
    :cond_e
    invoke-virtual/range {v32 .. v32}, Lij0;->t()I

    .line 295
    .line 296
    .line 297
    move-result v2

    .line 298
    :goto_7
    int-to-long v2, v2

    .line 299
    move-wide/from16 v40, v2

    .line 300
    .line 301
    int-to-long v2, v7

    .line 302
    mul-long v2, v2, v40

    .line 303
    .line 304
    add-long/2addr v12, v2

    .line 305
    add-int/lit8 v15, v15, 0x1

    .line 306
    .line 307
    move-object/from16 v2, v32

    .line 308
    .line 309
    move-object/from16 v3, v39

    .line 310
    .line 311
    goto :goto_6

    .line 312
    :cond_f
    move-object/from16 v39, v3

    .line 313
    .line 314
    cmp-long v2, v5, v26

    .line 315
    .line 316
    const-string v3, ", "

    .line 317
    .line 318
    const-string v4, "VbriSeeker"

    .line 319
    .line 320
    if-eqz v2, :cond_10

    .line 321
    .line 322
    cmp-long v2, v5, v9

    .line 323
    .line 324
    if-eqz v2, :cond_10

    .line 325
    .line 326
    new-instance v2, Ljava/lang/StringBuilder;

    .line 327
    .line 328
    const-string v7, "VBRI data size mismatch: "

    .line 329
    .line 330
    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 331
    .line 332
    .line 333
    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 334
    .line 335
    .line 336
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 337
    .line 338
    .line 339
    invoke-virtual {v2, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 340
    .line 341
    .line 342
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 343
    .line 344
    .line 345
    move-result-object v2

    .line 346
    invoke-static {v4, v2}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 347
    .line 348
    .line 349
    :cond_10
    cmp-long v2, v9, v12

    .line 350
    .line 351
    if-eqz v2, :cond_11

    .line 352
    .line 353
    new-instance v2, Ljava/lang/StringBuilder;

    .line 354
    .line 355
    const-string v5, "VBRI bytes and ToC mismatch (using max): "

    .line 356
    .line 357
    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 358
    .line 359
    .line 360
    invoke-virtual {v2, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 361
    .line 362
    .line 363
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 364
    .line 365
    .line 366
    invoke-virtual {v2, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 367
    .line 368
    .line 369
    const-string v3, "\nSeeking will be inaccurate."

    .line 370
    .line 371
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 372
    .line 373
    .line 374
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 375
    .line 376
    .line 377
    move-result-object v2

    .line 378
    invoke-static {v4, v2}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 379
    .line 380
    .line 381
    invoke-static {v9, v10, v12, v13}, Ljava/lang/Math;->max(JJ)J

    .line 382
    .line 383
    .line 384
    move-result-wide v9

    .line 385
    :cond_11
    new-instance v30, Lg11;

    .line 386
    .line 387
    move-object/from16 v32, v37

    .line 388
    .line 389
    move-wide/from16 v37, v9

    .line 390
    .line 391
    invoke-direct/range {v30 .. v38}, Lg11;-><init>([J[JJJJ)V

    .line 392
    .line 393
    .line 394
    :goto_8
    iget v2, v14, Lig0;->c:I

    .line 395
    .line 396
    const/4 v3, 0x0

    .line 397
    invoke-virtual {v1, v2, v3}, Lin;->h(IZ)V

    .line 398
    .line 399
    .line 400
    goto/16 :goto_15

    .line 401
    .line 402
    :goto_9
    invoke-virtual/range {v32 .. v32}, Lij0;->l()I

    .line 403
    .line 404
    .line 405
    move-result v2

    .line 406
    and-int/lit8 v3, v2, 0x1

    .line 407
    .line 408
    if-eqz v3, :cond_12

    .line 409
    .line 410
    invoke-virtual/range {v32 .. v32}, Lij0;->x()I

    .line 411
    .line 412
    .line 413
    move-result v3

    .line 414
    goto :goto_a

    .line 415
    :cond_12
    const/4 v3, -0x1

    .line 416
    :goto_a
    and-int/lit8 v9, v2, 0x2

    .line 417
    .line 418
    if-eqz v9, :cond_13

    .line 419
    .line 420
    invoke-virtual/range {v32 .. v32}, Lij0;->v()J

    .line 421
    .line 422
    .line 423
    move-result-wide v9

    .line 424
    goto :goto_b

    .line 425
    :cond_13
    move-wide/from16 v9, v26

    .line 426
    .line 427
    :goto_b
    and-int/lit8 v11, v2, 0x4

    .line 428
    .line 429
    const/4 v12, 0x4

    .line 430
    if-ne v11, v12, :cond_15

    .line 431
    .line 432
    const/16 v11, 0x64

    .line 433
    .line 434
    new-array v12, v11, [J

    .line 435
    .line 436
    const/4 v13, 0x0

    .line 437
    :goto_c
    if-ge v13, v11, :cond_14

    .line 438
    .line 439
    invoke-virtual/range {v32 .. v32}, Lij0;->t()I

    .line 440
    .line 441
    .line 442
    move-result v15

    .line 443
    move-object/from16 v33, v12

    .line 444
    .line 445
    int-to-long v11, v15

    .line 446
    aput-wide v11, v33, v13

    .line 447
    .line 448
    add-int/lit8 v13, v13, 0x1

    .line 449
    .line 450
    move-object/from16 v12, v33

    .line 451
    .line 452
    const/16 v11, 0x64

    .line 453
    .line 454
    goto :goto_c

    .line 455
    :cond_14
    move-object/from16 v33, v12

    .line 456
    .line 457
    move-object/from16 v48, v33

    .line 458
    .line 459
    goto :goto_d

    .line 460
    :cond_15
    move-object/from16 v48, v16

    .line 461
    .line 462
    :goto_d
    and-int/lit8 v2, v2, 0x8

    .line 463
    .line 464
    if-eqz v2, :cond_16

    .line 465
    .line 466
    move-object/from16 v2, v32

    .line 467
    .line 468
    const/4 v12, 0x4

    .line 469
    invoke-virtual {v2, v12}, Lij0;->G(I)V

    .line 470
    .line 471
    .line 472
    goto :goto_e

    .line 473
    :cond_16
    move-object/from16 v2, v32

    .line 474
    .line 475
    :goto_e
    invoke-virtual {v2}, Lij0;->a()I

    .line 476
    .line 477
    .line 478
    move-result v11

    .line 479
    const/16 v12, 0x18

    .line 480
    .line 481
    if-lt v11, v12, :cond_19

    .line 482
    .line 483
    const/16 v11, 0x9

    .line 484
    .line 485
    sget-object v12, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 486
    .line 487
    invoke-virtual {v2, v11, v12}, Lij0;->r(ILjava/nio/charset/Charset;)Ljava/lang/String;

    .line 488
    .line 489
    .line 490
    move-result-object v11

    .line 491
    const/4 v12, 0x2

    .line 492
    invoke-virtual {v2, v12}, Lij0;->G(I)V

    .line 493
    .line 494
    .line 495
    invoke-virtual {v2}, Lij0;->l()I

    .line 496
    .line 497
    .line 498
    move-result v12

    .line 499
    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    .line 500
    .line 501
    .line 502
    move-result v12

    .line 503
    invoke-virtual {v2}, Lij0;->A()I

    .line 504
    .line 505
    .line 506
    move-result v13

    .line 507
    invoke-virtual {v2}, Lij0;->A()I

    .line 508
    .line 509
    .line 510
    move-result v15

    .line 511
    invoke-static {v13}, Lag0;->a(I)Lag0;

    .line 512
    .line 513
    .line 514
    move-result-object v13

    .line 515
    invoke-static {v15}, Lag0;->a(I)Lag0;

    .line 516
    .line 517
    .line 518
    move-result-object v15

    .line 519
    const/16 v31, 0x0

    .line 520
    .line 521
    cmpg-float v31, v12, v31

    .line 522
    .line 523
    if-gtz v31, :cond_17

    .line 524
    .line 525
    if-nez v13, :cond_17

    .line 526
    .line 527
    if-nez v15, :cond_17

    .line 528
    .line 529
    move-object/from16 v4, v16

    .line 530
    .line 531
    :goto_f
    const/4 v12, 0x2

    .line 532
    goto :goto_10

    .line 533
    :cond_17
    new-instance v4, Lbg0;

    .line 534
    .line 535
    invoke-direct {v4, v12, v13, v15}, Lbg0;-><init>(FLag0;Lag0;)V

    .line 536
    .line 537
    .line 538
    goto :goto_f

    .line 539
    :goto_10
    invoke-virtual {v2, v12}, Lij0;->G(I)V

    .line 540
    .line 541
    .line 542
    invoke-virtual {v2}, Lij0;->w()I

    .line 543
    .line 544
    .line 545
    move-result v2

    .line 546
    const v12, 0xfff000

    .line 547
    .line 548
    .line 549
    and-int/2addr v12, v2

    .line 550
    shr-int/lit8 v12, v12, 0xc

    .line 551
    .line 552
    and-int/lit16 v2, v2, 0xfff

    .line 553
    .line 554
    const-string v13, "LAME"

    .line 555
    .line 556
    invoke-virtual {v11, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 557
    .line 558
    .line 559
    move-result v13

    .line 560
    if-nez v13, :cond_18

    .line 561
    .line 562
    const-string v13, "Lavf"

    .line 563
    .line 564
    invoke-virtual {v11, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 565
    .line 566
    .line 567
    move-result v13

    .line 568
    if-nez v13, :cond_18

    .line 569
    .line 570
    const-string v13, "Lavc"

    .line 571
    .line 572
    invoke-virtual {v11, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 573
    .line 574
    .line 575
    move-result v11

    .line 576
    if-eqz v11, :cond_1a

    .line 577
    .line 578
    :cond_18
    add-int/lit16 v12, v12, 0x211

    .line 579
    .line 580
    add-int/lit16 v2, v2, -0x211

    .line 581
    .line 582
    const/4 v11, 0x0

    .line 583
    invoke-static {v11, v2}, Ljava/lang/Math;->max(II)I

    .line 584
    .line 585
    .line 586
    move-result v2

    .line 587
    goto :goto_11

    .line 588
    :cond_19
    move-object/from16 v4, v16

    .line 589
    .line 590
    const/4 v2, -0x1

    .line 591
    const/4 v12, -0x1

    .line 592
    :cond_1a
    :goto_11
    new-instance v11, Lh61;

    .line 593
    .line 594
    move-object v13, v4

    .line 595
    int-to-long v3, v3

    .line 596
    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    .line 597
    .line 598
    .line 599
    new-instance v15, Lig0;

    .line 600
    .line 601
    invoke-direct {v15}, Ljava/lang/Object;-><init>()V

    .line 602
    .line 603
    .line 604
    move-wide/from16 v32, v5

    .line 605
    .line 606
    iget v5, v14, Lig0;->a:I

    .line 607
    .line 608
    iput v5, v15, Lig0;->a:I

    .line 609
    .line 610
    iget-object v5, v14, Lig0;->b:Ljava/lang/String;

    .line 611
    .line 612
    iput-object v5, v15, Lig0;->b:Ljava/lang/String;

    .line 613
    .line 614
    iget v5, v14, Lig0;->c:I

    .line 615
    .line 616
    iput v5, v15, Lig0;->c:I

    .line 617
    .line 618
    iget v5, v14, Lig0;->d:I

    .line 619
    .line 620
    iput v5, v15, Lig0;->d:I

    .line 621
    .line 622
    iget v5, v14, Lig0;->e:I

    .line 623
    .line 624
    iput v5, v15, Lig0;->e:I

    .line 625
    .line 626
    iget v5, v14, Lig0;->f:I

    .line 627
    .line 628
    iput v5, v15, Lig0;->f:I

    .line 629
    .line 630
    iget v5, v14, Lig0;->g:I

    .line 631
    .line 632
    iput v5, v15, Lig0;->g:I

    .line 633
    .line 634
    iput-object v15, v11, Lh61;->d:Ljava/lang/Object;

    .line 635
    .line 636
    iput-wide v3, v11, Lh61;->b:J

    .line 637
    .line 638
    iput v12, v11, Lh61;->a:I

    .line 639
    .line 640
    iput v2, v11, Lh61;->c:I

    .line 641
    .line 642
    iget-object v5, v11, Lh61;->d:Ljava/lang/Object;

    .line 643
    .line 644
    check-cast v5, Lig0;

    .line 645
    .line 646
    iget v6, v8, Lex;->a:I

    .line 647
    .line 648
    const/4 v15, -0x1

    .line 649
    if-eq v6, v15, :cond_1b

    .line 650
    .line 651
    iget v6, v8, Lex;->b:I

    .line 652
    .line 653
    if-eq v6, v15, :cond_1b

    .line 654
    .line 655
    goto :goto_12

    .line 656
    :cond_1b
    if-eq v12, v15, :cond_1c

    .line 657
    .line 658
    if-eq v2, v15, :cond_1c

    .line 659
    .line 660
    iput v12, v8, Lex;->a:I

    .line 661
    .line 662
    iput v2, v8, Lex;->b:I

    .line 663
    .line 664
    :cond_1c
    :goto_12
    if-eqz v13, :cond_1d

    .line 665
    .line 666
    new-instance v2, Ldf0;

    .line 667
    .line 668
    const/4 v6, 0x1

    .line 669
    new-array v12, v6, [Lcf0;

    .line 670
    .line 671
    const/4 v6, 0x0

    .line 672
    aput-object v13, v12, v6

    .line 673
    .line 674
    invoke-direct {v2, v12}, Ldf0;-><init>([Lcf0;)V

    .line 675
    .line 676
    .line 677
    goto :goto_13

    .line 678
    :cond_1d
    const/4 v6, 0x0

    .line 679
    move-object/from16 v2, v16

    .line 680
    .line 681
    :goto_13
    iput-object v2, v0, Lzf0;->l:Ldf0;

    .line 682
    .line 683
    iget-wide v12, v1, Lin;->d:J

    .line 684
    .line 685
    iget v2, v14, Lig0;->c:I

    .line 686
    .line 687
    invoke-virtual {v1, v2, v6}, Lin;->h(IZ)V

    .line 688
    .line 689
    .line 690
    const v2, 0x58696e67

    .line 691
    .line 692
    .line 693
    if-ne v7, v2, :cond_20

    .line 694
    .line 695
    invoke-virtual {v11}, Lh61;->a()J

    .line 696
    .line 697
    .line 698
    move-result-wide v44

    .line 699
    cmp-long v2, v44, v21

    .line 700
    .line 701
    if-nez v2, :cond_1e

    .line 702
    .line 703
    goto/16 :goto_4

    .line 704
    .line 705
    :cond_1e
    cmp-long v2, v9, v26

    .line 706
    .line 707
    if-eqz v2, :cond_1f

    .line 708
    .line 709
    cmp-long v2, v32, v26

    .line 710
    .line 711
    if-eqz v2, :cond_1f

    .line 712
    .line 713
    add-long v2, v12, v9

    .line 714
    .line 715
    cmp-long v2, v2, v32

    .line 716
    .line 717
    if-eqz v2, :cond_1f

    .line 718
    .line 719
    sub-long v2, v32, v12

    .line 720
    .line 721
    new-instance v4, Ljava/lang/StringBuilder;

    .line 722
    .line 723
    const-string v6, "Data size mismatch between stream ("

    .line 724
    .line 725
    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 726
    .line 727
    .line 728
    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 729
    .line 730
    .line 731
    const-string v6, ") and Xing frame ("

    .line 732
    .line 733
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 734
    .line 735
    .line 736
    invoke-virtual {v4, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 737
    .line 738
    .line 739
    const-string v6, "), using smaller value."

    .line 740
    .line 741
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 742
    .line 743
    .line 744
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 745
    .line 746
    .line 747
    move-result-object v4

    .line 748
    const-string v6, "XingSeeker"

    .line 749
    .line 750
    invoke-static {v6, v4}, Lou1;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 751
    .line 752
    .line 753
    invoke-static {v9, v10, v2, v3}, Ljava/lang/Math;->min(JJ)J

    .line 754
    .line 755
    .line 756
    move-result-wide v9

    .line 757
    :cond_1f
    move-wide/from16 v46, v9

    .line 758
    .line 759
    new-instance v40, Li61;

    .line 760
    .line 761
    iget v2, v5, Lig0;->c:I

    .line 762
    .line 763
    move/from16 v43, v2

    .line 764
    .line 765
    move-wide/from16 v41, v12

    .line 766
    .line 767
    invoke-direct/range {v40 .. v48}, Li61;-><init>(JIJJ[J)V

    .line 768
    .line 769
    .line 770
    move-object/from16 v30, v40

    .line 771
    .line 772
    goto :goto_15

    .line 773
    :cond_20
    move-wide/from16 v41, v12

    .line 774
    .line 775
    invoke-virtual {v11}, Lh61;->a()J

    .line 776
    .line 777
    .line 778
    move-result-wide v6

    .line 779
    cmp-long v2, v6, v21

    .line 780
    .line 781
    if-nez v2, :cond_21

    .line 782
    .line 783
    goto/16 :goto_4

    .line 784
    .line 785
    :cond_21
    cmp-long v2, v9, v26

    .line 786
    .line 787
    if-eqz v2, :cond_22

    .line 788
    .line 789
    add-long v11, v41, v9

    .line 790
    .line 791
    iget v2, v5, Lig0;->c:I

    .line 792
    .line 793
    move-wide/from16 v30, v9

    .line 794
    .line 795
    int-to-long v9, v2

    .line 796
    sub-long v9, v30, v9

    .line 797
    .line 798
    move-wide/from16 v44, v11

    .line 799
    .line 800
    goto :goto_14

    .line 801
    :cond_22
    cmp-long v2, v32, v26

    .line 802
    .line 803
    if-eqz v2, :cond_7

    .line 804
    .line 805
    sub-long v9, v32, v41

    .line 806
    .line 807
    iget v2, v5, Lig0;->c:I

    .line 808
    .line 809
    int-to-long v11, v2

    .line 810
    sub-long/2addr v9, v11

    .line 811
    move-wide/from16 v44, v32

    .line 812
    .line 813
    :goto_14
    invoke-static {v9, v10, v6, v7}, Lz92;->a(JJ)I

    .line 814
    .line 815
    .line 816
    move-result v2

    .line 817
    const v11, -0x7fffffff

    .line 818
    .line 819
    .line 820
    if-ne v2, v11, :cond_23

    .line 821
    .line 822
    goto/16 :goto_4

    .line 823
    .line 824
    :cond_23
    sget-object v11, Ljava/math/RoundingMode;->HALF_UP:Ljava/math/RoundingMode;

    .line 825
    .line 826
    invoke-static {v9, v10, v3, v4, v11}, Lv22;->b(JJLjava/math/RoundingMode;)J

    .line 827
    .line 828
    .line 829
    move-result-wide v3

    .line 830
    invoke-static {v3, v4}, Ld22;->b(J)I

    .line 831
    .line 832
    .line 833
    move-result v49

    .line 834
    new-instance v43, Lcj;

    .line 835
    .line 836
    iget v3, v5, Lig0;->c:I

    .line 837
    .line 838
    int-to-long v3, v3

    .line 839
    add-long v46, v41, v3

    .line 840
    .line 841
    const/16 v50, 0x0

    .line 842
    .line 843
    const/16 v53, 0x0

    .line 844
    .line 845
    move/from16 v48, v2

    .line 846
    .line 847
    move-wide/from16 v51, v6

    .line 848
    .line 849
    invoke-direct/range {v43 .. v53}, Lcj;-><init>(JJIIZJI)V

    .line 850
    .line 851
    .line 852
    move-object/from16 v30, v43

    .line 853
    .line 854
    :goto_15
    iget-object v2, v0, Lzf0;->k:Ldf0;

    .line 855
    .line 856
    iget-wide v3, v1, Lin;->d:J

    .line 857
    .line 858
    if-nez v2, :cond_24

    .line 859
    .line 860
    :goto_16
    move-object/from16 v2, v16

    .line 861
    .line 862
    goto/16 :goto_1f

    .line 863
    .line 864
    :cond_24
    iget-object v5, v2, Ldf0;->a:[Lcf0;

    .line 865
    .line 866
    array-length v6, v5

    .line 867
    const/4 v7, 0x0

    .line 868
    :goto_17
    if-ge v7, v6, :cond_27

    .line 869
    .line 870
    aget-object v9, v5, v7

    .line 871
    .line 872
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 873
    .line 874
    .line 875
    move-result-object v10

    .line 876
    const-class v11, Lrf0;

    .line 877
    .line 878
    invoke-virtual {v11, v10}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 879
    .line 880
    .line 881
    move-result v10

    .line 882
    if-eqz v10, :cond_25

    .line 883
    .line 884
    invoke-virtual {v11, v9}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    .line 885
    .line 886
    .line 887
    move-result-object v9

    .line 888
    check-cast v9, Lcf0;

    .line 889
    .line 890
    sget-object v10, Lel0;->c:Lal0;

    .line 891
    .line 892
    invoke-interface {v10, v9}, Lzk0;->apply(Ljava/lang/Object;)Z

    .line 893
    .line 894
    .line 895
    move-result v10

    .line 896
    if-eqz v10, :cond_25

    .line 897
    .line 898
    goto :goto_18

    .line 899
    :cond_25
    move-object/from16 v9, v16

    .line 900
    .line 901
    :goto_18
    if-eqz v9, :cond_26

    .line 902
    .line 903
    goto :goto_19

    .line 904
    :cond_26
    add-int/lit8 v7, v7, 0x1

    .line 905
    .line 906
    goto :goto_17

    .line 907
    :cond_27
    move-object/from16 v9, v16

    .line 908
    .line 909
    :goto_19
    check-cast v9, Lrf0;

    .line 910
    .line 911
    if-nez v9, :cond_28

    .line 912
    .line 913
    goto :goto_16

    .line 914
    :cond_28
    iget-object v5, v9, Lrf0;->e:[I

    .line 915
    .line 916
    iget-object v2, v2, Ldf0;->a:[Lcf0;

    .line 917
    .line 918
    array-length v6, v2

    .line 919
    const/4 v7, 0x0

    .line 920
    :goto_1a
    if-ge v7, v6, :cond_2b

    .line 921
    .line 922
    aget-object v10, v2, v7

    .line 923
    .line 924
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 925
    .line 926
    .line 927
    move-result-object v11

    .line 928
    const-class v12, Ljx0;

    .line 929
    .line 930
    invoke-virtual {v12, v11}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 931
    .line 932
    .line 933
    move-result v11

    .line 934
    if-eqz v11, :cond_29

    .line 935
    .line 936
    invoke-virtual {v12, v10}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    .line 937
    .line 938
    .line 939
    move-result-object v10

    .line 940
    check-cast v10, Lcf0;

    .line 941
    .line 942
    move-object v11, v10

    .line 943
    check-cast v11, Ljx0;

    .line 944
    .line 945
    iget-object v11, v11, Lc40;->a:Ljava/lang/String;

    .line 946
    .line 947
    const-string v12, "TLEN"

    .line 948
    .line 949
    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 950
    .line 951
    .line 952
    move-result v11

    .line 953
    if-eqz v11, :cond_29

    .line 954
    .line 955
    goto :goto_1b

    .line 956
    :cond_29
    move-object/from16 v10, v16

    .line 957
    .line 958
    :goto_1b
    if-eqz v10, :cond_2a

    .line 959
    .line 960
    goto :goto_1c

    .line 961
    :cond_2a
    add-int/lit8 v7, v7, 0x1

    .line 962
    .line 963
    goto :goto_1a

    .line 964
    :cond_2b
    move-object/from16 v10, v16

    .line 965
    .line 966
    :goto_1c
    check-cast v10, Ljx0;

    .line 967
    .line 968
    if-nez v10, :cond_2c

    .line 969
    .line 970
    move-wide/from16 v10, v21

    .line 971
    .line 972
    const/4 v6, 0x0

    .line 973
    goto :goto_1d

    .line 974
    :cond_2c
    iget-object v2, v10, Ljx0;->c:Lv40;

    .line 975
    .line 976
    const/4 v6, 0x0

    .line 977
    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 978
    .line 979
    .line 980
    move-result-object v2

    .line 981
    check-cast v2, Ljava/lang/String;

    .line 982
    .line 983
    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 984
    .line 985
    .line 986
    move-result-wide v10

    .line 987
    invoke-static {v10, v11}, Lb11;->I(J)J

    .line 988
    .line 989
    .line 990
    move-result-wide v10

    .line 991
    :goto_1d
    array-length v2, v5

    .line 992
    add-int/lit8 v7, v2, 0x1

    .line 993
    .line 994
    new-array v12, v7, [J

    .line 995
    .line 996
    new-array v7, v7, [J

    .line 997
    .line 998
    aput-wide v3, v12, v6

    .line 999
    .line 1000
    aput-wide v23, v7, v6

    .line 1001
    .line 1002
    move-wide/from16 v26, v3

    .line 1003
    .line 1004
    move-wide/from16 v31, v23

    .line 1005
    .line 1006
    const/4 v3, 0x1

    .line 1007
    :goto_1e
    if-gt v3, v2, :cond_2d

    .line 1008
    .line 1009
    iget v4, v9, Lrf0;->c:I

    .line 1010
    .line 1011
    add-int/lit8 v6, v3, -0x1

    .line 1012
    .line 1013
    aget v13, v5, v6

    .line 1014
    .line 1015
    add-int/2addr v4, v13

    .line 1016
    move v13, v2

    .line 1017
    move v15, v3

    .line 1018
    int-to-long v2, v4

    .line 1019
    add-long v26, v26, v2

    .line 1020
    .line 1021
    iget v2, v9, Lrf0;->d:I

    .line 1022
    .line 1023
    iget-object v3, v9, Lrf0;->f:[I

    .line 1024
    .line 1025
    aget v3, v3, v6

    .line 1026
    .line 1027
    add-int/2addr v2, v3

    .line 1028
    int-to-long v2, v2

    .line 1029
    add-long v31, v31, v2

    .line 1030
    .line 1031
    aput-wide v26, v12, v15

    .line 1032
    .line 1033
    aput-wide v31, v7, v15

    .line 1034
    .line 1035
    add-int/lit8 v3, v15, 0x1

    .line 1036
    .line 1037
    move v2, v13

    .line 1038
    goto :goto_1e

    .line 1039
    :cond_2d
    new-instance v2, Lsf0;

    .line 1040
    .line 1041
    invoke-direct {v2, v12, v7, v10, v11}, Lsf0;-><init>([J[JJ)V

    .line 1042
    .line 1043
    .line 1044
    :goto_1f
    if-eqz v2, :cond_2e

    .line 1045
    .line 1046
    move-object v3, v2

    .line 1047
    :goto_20
    move-object/from16 v2, v39

    .line 1048
    .line 1049
    goto :goto_21

    .line 1050
    :cond_2e
    if-eqz v30, :cond_2f

    .line 1051
    .line 1052
    move-object/from16 v3, v30

    .line 1053
    .line 1054
    goto :goto_20

    .line 1055
    :cond_2f
    move-object/from16 v2, v39

    .line 1056
    .line 1057
    iget-object v3, v2, Lij0;->a:[B

    .line 1058
    .line 1059
    const/4 v6, 0x0

    .line 1060
    const/4 v12, 0x4

    .line 1061
    invoke-virtual {v1, v3, v6, v12, v6}, Lin;->e([BIIZ)Z

    .line 1062
    .line 1063
    .line 1064
    invoke-virtual {v2, v6}, Lij0;->F(I)V

    .line 1065
    .line 1066
    .line 1067
    invoke-virtual {v2}, Lij0;->l()I

    .line 1068
    .line 1069
    .line 1070
    move-result v3

    .line 1071
    invoke-virtual {v14, v3}, Lig0;->a(I)Z

    .line 1072
    .line 1073
    .line 1074
    new-instance v39, Lcj;

    .line 1075
    .line 1076
    iget-wide v3, v1, Lin;->c:J

    .line 1077
    .line 1078
    iget-wide v5, v1, Lin;->d:J

    .line 1079
    .line 1080
    iget v7, v14, Lig0;->f:I

    .line 1081
    .line 1082
    iget v9, v14, Lig0;->c:I

    .line 1083
    .line 1084
    const-wide v47, -0x7fffffffffffffffL    # -4.9E-324

    .line 1085
    .line 1086
    .line 1087
    .line 1088
    .line 1089
    const/16 v49, 0x0

    .line 1090
    .line 1091
    const/16 v46, 0x0

    .line 1092
    .line 1093
    move-wide/from16 v40, v3

    .line 1094
    .line 1095
    move-wide/from16 v42, v5

    .line 1096
    .line 1097
    move/from16 v44, v7

    .line 1098
    .line 1099
    move/from16 v45, v9

    .line 1100
    .line 1101
    invoke-direct/range {v39 .. v49}, Lcj;-><init>(JJIIZJI)V

    .line 1102
    .line 1103
    .line 1104
    move-object/from16 v3, v39

    .line 1105
    .line 1106
    :goto_21
    instance-of v4, v3, Lcj;

    .line 1107
    .line 1108
    if-eqz v4, :cond_30

    .line 1109
    .line 1110
    goto :goto_22

    .line 1111
    :cond_30
    invoke-interface {v3}, Lwr0;->b()Z

    .line 1112
    .line 1113
    .line 1114
    :goto_22
    iput-object v3, v0, Lzf0;->r:Lyr0;

    .line 1115
    .line 1116
    iget-object v4, v0, Lzf0;->h:Lbz0;

    .line 1117
    .line 1118
    invoke-interface {v3}, Lwr0;->e()J

    .line 1119
    .line 1120
    .line 1121
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1122
    .line 1123
    .line 1124
    iget-object v3, v0, Lzf0;->g:Ldv;

    .line 1125
    .line 1126
    iget-object v4, v0, Lzf0;->r:Lyr0;

    .line 1127
    .line 1128
    invoke-interface {v3, v4}, Ldv;->s(Lwr0;)V

    .line 1129
    .line 1130
    .line 1131
    iget-object v3, v0, Lzf0;->k:Ldf0;

    .line 1132
    .line 1133
    iget-object v4, v0, Lzf0;->l:Ldf0;

    .line 1134
    .line 1135
    if-eqz v3, :cond_32

    .line 1136
    .line 1137
    if-eqz v4, :cond_31

    .line 1138
    .line 1139
    invoke-virtual {v3, v4}, Ldf0;->b(Ldf0;)Ldf0;

    .line 1140
    .line 1141
    .line 1142
    move-result-object v3

    .line 1143
    :cond_31
    move-object v4, v3

    .line 1144
    :cond_32
    new-instance v3, Lkw;

    .line 1145
    .line 1146
    invoke-direct {v3}, Lkw;-><init>()V

    .line 1147
    .line 1148
    .line 1149
    const-string v5, "audio/mpeg"

    .line 1150
    .line 1151
    invoke-static {v5}, Lnf0;->m(Ljava/lang/String;)Ljava/lang/String;

    .line 1152
    .line 1153
    .line 1154
    move-result-object v5

    .line 1155
    iput-object v5, v3, Lkw;->m:Ljava/lang/String;

    .line 1156
    .line 1157
    iget-object v5, v14, Lig0;->b:Ljava/lang/String;

    .line 1158
    .line 1159
    invoke-static {v5}, Lnf0;->m(Ljava/lang/String;)Ljava/lang/String;

    .line 1160
    .line 1161
    .line 1162
    move-result-object v5

    .line 1163
    iput-object v5, v3, Lkw;->n:Ljava/lang/String;

    .line 1164
    .line 1165
    const/16 v5, 0x1000

    .line 1166
    .line 1167
    iput v5, v3, Lkw;->o:I

    .line 1168
    .line 1169
    iget v5, v14, Lig0;->e:I

    .line 1170
    .line 1171
    iput v5, v3, Lkw;->H:I

    .line 1172
    .line 1173
    iget v5, v14, Lig0;->d:I

    .line 1174
    .line 1175
    iput v5, v3, Lkw;->J:I

    .line 1176
    .line 1177
    iget v5, v8, Lex;->a:I

    .line 1178
    .line 1179
    iput v5, v3, Lkw;->L:I

    .line 1180
    .line 1181
    iget v5, v8, Lex;->b:I

    .line 1182
    .line 1183
    iput v5, v3, Lkw;->M:I

    .line 1184
    .line 1185
    iput-object v4, v3, Lkw;->k:Ldf0;

    .line 1186
    .line 1187
    iget-object v4, v0, Lzf0;->r:Lyr0;

    .line 1188
    .line 1189
    invoke-interface {v4}, Lyr0;->d()I

    .line 1190
    .line 1191
    .line 1192
    move-result v4

    .line 1193
    const v11, -0x7fffffff

    .line 1194
    .line 1195
    .line 1196
    if-eq v4, v11, :cond_33

    .line 1197
    .line 1198
    iget-object v4, v0, Lzf0;->r:Lyr0;

    .line 1199
    .line 1200
    invoke-interface {v4}, Lyr0;->d()I

    .line 1201
    .line 1202
    .line 1203
    move-result v4

    .line 1204
    iput v4, v3, Lkw;->h:I

    .line 1205
    .line 1206
    :cond_33
    iget-object v4, v0, Lzf0;->i:Lbz0;

    .line 1207
    .line 1208
    new-instance v5, Llw;

    .line 1209
    .line 1210
    invoke-direct {v5, v3}, Llw;-><init>(Lkw;)V

    .line 1211
    .line 1212
    .line 1213
    invoke-interface {v4, v5}, Lbz0;->d(Llw;)V

    .line 1214
    .line 1215
    .line 1216
    iget-wide v3, v1, Lin;->d:J

    .line 1217
    .line 1218
    iput-wide v3, v0, Lzf0;->o:J

    .line 1219
    .line 1220
    :cond_34
    const/4 v6, 0x0

    .line 1221
    goto :goto_23

    .line 1222
    :cond_35
    move-object v2, v3

    .line 1223
    const-wide/16 v19, 0x1

    .line 1224
    .line 1225
    const-wide v21, -0x7fffffffffffffffL    # -4.9E-324

    .line 1226
    .line 1227
    .line 1228
    .line 1229
    .line 1230
    const-wide/16 v23, 0x0

    .line 1231
    .line 1232
    iget-wide v3, v0, Lzf0;->o:J

    .line 1233
    .line 1234
    cmp-long v5, v3, v23

    .line 1235
    .line 1236
    if-eqz v5, :cond_34

    .line 1237
    .line 1238
    iget-wide v5, v1, Lin;->d:J

    .line 1239
    .line 1240
    cmp-long v7, v5, v3

    .line 1241
    .line 1242
    if-gez v7, :cond_34

    .line 1243
    .line 1244
    sub-long/2addr v3, v5

    .line 1245
    long-to-int v3, v3

    .line 1246
    const/4 v6, 0x0

    .line 1247
    invoke-virtual {v1, v3, v6}, Lin;->h(IZ)V

    .line 1248
    .line 1249
    .line 1250
    :goto_23
    iget v3, v0, Lzf0;->q:I

    .line 1251
    .line 1252
    if-nez v3, :cond_39

    .line 1253
    .line 1254
    iput v6, v1, Lin;->f:I

    .line 1255
    .line 1256
    invoke-virtual/range {p0 .. p1}, Lzf0;->f(Lin;)Z

    .line 1257
    .line 1258
    .line 1259
    move-result v3

    .line 1260
    if-eqz v3, :cond_36

    .line 1261
    .line 1262
    goto/16 :goto_27

    .line 1263
    .line 1264
    :cond_36
    invoke-virtual {v2, v6}, Lij0;->F(I)V

    .line 1265
    .line 1266
    .line 1267
    invoke-virtual {v2}, Lij0;->l()I

    .line 1268
    .line 1269
    .line 1270
    move-result v2

    .line 1271
    iget v3, v0, Lzf0;->j:I

    .line 1272
    .line 1273
    int-to-long v3, v3

    .line 1274
    const v5, -0x1f400

    .line 1275
    .line 1276
    .line 1277
    and-int/2addr v5, v2

    .line 1278
    int-to-long v5, v5

    .line 1279
    const-wide/32 v9, -0x1f400

    .line 1280
    .line 1281
    .line 1282
    and-long/2addr v3, v9

    .line 1283
    cmp-long v3, v5, v3

    .line 1284
    .line 1285
    if-nez v3, :cond_3b

    .line 1286
    .line 1287
    invoke-static {v2}, Lsu1;->a(I)I

    .line 1288
    .line 1289
    .line 1290
    move-result v3

    .line 1291
    const/4 v15, -0x1

    .line 1292
    if-ne v3, v15, :cond_37

    .line 1293
    .line 1294
    const/4 v2, 0x1

    .line 1295
    const/4 v6, 0x0

    .line 1296
    goto :goto_24

    .line 1297
    :cond_37
    invoke-virtual {v14, v2}, Lig0;->a(I)Z

    .line 1298
    .line 1299
    .line 1300
    iget-wide v2, v0, Lzf0;->m:J

    .line 1301
    .line 1302
    cmp-long v2, v2, v21

    .line 1303
    .line 1304
    if-nez v2, :cond_38

    .line 1305
    .line 1306
    iget-object v2, v0, Lzf0;->r:Lyr0;

    .line 1307
    .line 1308
    iget-wide v3, v1, Lin;->d:J

    .line 1309
    .line 1310
    invoke-interface {v2, v3, v4}, Lyr0;->c(J)J

    .line 1311
    .line 1312
    .line 1313
    move-result-wide v2

    .line 1314
    iput-wide v2, v0, Lzf0;->m:J

    .line 1315
    .line 1316
    iget-wide v2, v0, Lzf0;->a:J

    .line 1317
    .line 1318
    cmp-long v4, v2, v21

    .line 1319
    .line 1320
    if-eqz v4, :cond_38

    .line 1321
    .line 1322
    iget-object v4, v0, Lzf0;->r:Lyr0;

    .line 1323
    .line 1324
    move-wide/from16 v5, v23

    .line 1325
    .line 1326
    invoke-interface {v4, v5, v6}, Lyr0;->c(J)J

    .line 1327
    .line 1328
    .line 1329
    move-result-wide v9

    .line 1330
    iget-wide v4, v0, Lzf0;->m:J

    .line 1331
    .line 1332
    sub-long/2addr v2, v9

    .line 1333
    add-long/2addr v2, v4

    .line 1334
    iput-wide v2, v0, Lzf0;->m:J

    .line 1335
    .line 1336
    :cond_38
    iget v2, v14, Lig0;->c:I

    .line 1337
    .line 1338
    iput v2, v0, Lzf0;->q:I

    .line 1339
    .line 1340
    iget-wide v3, v1, Lin;->d:J

    .line 1341
    .line 1342
    int-to-long v5, v2

    .line 1343
    add-long/2addr v3, v5

    .line 1344
    iput-wide v3, v0, Lzf0;->p:J

    .line 1345
    .line 1346
    iget-object v2, v0, Lzf0;->r:Lyr0;

    .line 1347
    .line 1348
    instance-of v3, v2, Lh50;

    .line 1349
    .line 1350
    if-eqz v3, :cond_39

    .line 1351
    .line 1352
    check-cast v2, Lh50;

    .line 1353
    .line 1354
    iget-wide v3, v0, Lzf0;->n:J

    .line 1355
    .line 1356
    iget v5, v14, Lig0;->g:I

    .line 1357
    .line 1358
    int-to-long v5, v5

    .line 1359
    add-long/2addr v3, v5

    .line 1360
    iget-wide v5, v0, Lzf0;->m:J

    .line 1361
    .line 1362
    mul-long v3, v3, v17

    .line 1363
    .line 1364
    iget v7, v14, Lig0;->d:I

    .line 1365
    .line 1366
    int-to-long v9, v7

    .line 1367
    div-long/2addr v3, v9

    .line 1368
    add-long/2addr v3, v5

    .line 1369
    invoke-virtual {v2, v3, v4}, Lh50;->f(J)Z

    .line 1370
    .line 1371
    .line 1372
    move-result v3

    .line 1373
    if-eqz v3, :cond_3a

    .line 1374
    .line 1375
    iget-boolean v3, v0, Lzf0;->s:Z

    .line 1376
    .line 1377
    if-eqz v3, :cond_39

    .line 1378
    .line 1379
    const-wide/16 v5, 0x0

    .line 1380
    .line 1381
    invoke-virtual {v2, v5, v6}, Lh50;->f(J)Z

    .line 1382
    .line 1383
    .line 1384
    move-result v2

    .line 1385
    if-eqz v2, :cond_39

    .line 1386
    .line 1387
    const/4 v6, 0x0

    .line 1388
    iput-boolean v6, v0, Lzf0;->s:Z

    .line 1389
    .line 1390
    iget-object v2, v0, Lzf0;->h:Lbz0;

    .line 1391
    .line 1392
    iput-object v2, v0, Lzf0;->i:Lbz0;

    .line 1393
    .line 1394
    :cond_39
    const/4 v2, 0x1

    .line 1395
    goto :goto_26

    .line 1396
    :cond_3a
    throw v16

    .line 1397
    :cond_3b
    const/4 v6, 0x0

    .line 1398
    const/4 v2, 0x1

    .line 1399
    :goto_24
    invoke-virtual {v1, v2, v6}, Lin;->h(IZ)V

    .line 1400
    .line 1401
    .line 1402
    iput v6, v0, Lzf0;->j:I

    .line 1403
    .line 1404
    :goto_25
    const/4 v1, -0x1

    .line 1405
    const/4 v15, 0x0

    .line 1406
    goto :goto_28

    .line 1407
    :goto_26
    iget-object v3, v0, Lzf0;->i:Lbz0;

    .line 1408
    .line 1409
    iget v4, v0, Lzf0;->q:I

    .line 1410
    .line 1411
    invoke-interface {v3, v1, v4, v2}, Lbz0;->c(Lin;IZ)I

    .line 1412
    .line 1413
    .line 1414
    move-result v1

    .line 1415
    const/4 v15, -0x1

    .line 1416
    if-ne v1, v15, :cond_3c

    .line 1417
    .line 1418
    :goto_27
    const/4 v1, -0x1

    .line 1419
    const/4 v15, -0x1

    .line 1420
    goto :goto_28

    .line 1421
    :cond_3c
    iget v2, v0, Lzf0;->q:I

    .line 1422
    .line 1423
    sub-int/2addr v2, v1

    .line 1424
    iput v2, v0, Lzf0;->q:I

    .line 1425
    .line 1426
    if-lez v2, :cond_3d

    .line 1427
    .line 1428
    goto :goto_25

    .line 1429
    :cond_3d
    iget-object v1, v0, Lzf0;->i:Lbz0;

    .line 1430
    .line 1431
    iget-wide v2, v0, Lzf0;->n:J

    .line 1432
    .line 1433
    iget-wide v4, v0, Lzf0;->m:J

    .line 1434
    .line 1435
    mul-long v2, v2, v17

    .line 1436
    .line 1437
    iget v6, v14, Lig0;->d:I

    .line 1438
    .line 1439
    int-to-long v6, v6

    .line 1440
    div-long/2addr v2, v6

    .line 1441
    add-long v26, v2, v4

    .line 1442
    .line 1443
    iget v2, v14, Lig0;->c:I

    .line 1444
    .line 1445
    const/16 v30, 0x0

    .line 1446
    .line 1447
    const/16 v31, 0x0

    .line 1448
    .line 1449
    const/16 v28, 0x1

    .line 1450
    .line 1451
    move-object/from16 v25, v1

    .line 1452
    .line 1453
    move/from16 v29, v2

    .line 1454
    .line 1455
    invoke-interface/range {v25 .. v31}, Lbz0;->a(JIIILaz0;)V

    .line 1456
    .line 1457
    .line 1458
    iget-wide v1, v0, Lzf0;->n:J

    .line 1459
    .line 1460
    iget v3, v14, Lig0;->g:I

    .line 1461
    .line 1462
    int-to-long v3, v3

    .line 1463
    add-long/2addr v1, v3

    .line 1464
    iput-wide v1, v0, Lzf0;->n:J

    .line 1465
    .line 1466
    const/4 v6, 0x0

    .line 1467
    iput v6, v0, Lzf0;->q:I

    .line 1468
    .line 1469
    move v15, v6

    .line 1470
    const/4 v1, -0x1

    .line 1471
    :goto_28
    if-ne v15, v1, :cond_41

    .line 1472
    .line 1473
    iget-object v2, v0, Lzf0;->r:Lyr0;

    .line 1474
    .line 1475
    instance-of v3, v2, Lh50;

    .line 1476
    .line 1477
    if-eqz v3, :cond_41

    .line 1478
    .line 1479
    iget-wide v3, v0, Lzf0;->n:J

    .line 1480
    .line 1481
    sub-long v3, v3, v19

    .line 1482
    .line 1483
    const-wide/16 v23, 0x0

    .line 1484
    .line 1485
    cmp-long v5, v3, v23

    .line 1486
    .line 1487
    if-ltz v5, :cond_3f

    .line 1488
    .line 1489
    iget v5, v8, Lex;->a:I

    .line 1490
    .line 1491
    if-eq v5, v1, :cond_3e

    .line 1492
    .line 1493
    iget v6, v8, Lex;->b:I

    .line 1494
    .line 1495
    if-eq v6, v1, :cond_3e

    .line 1496
    .line 1497
    int-to-long v7, v5

    .line 1498
    sub-long/2addr v3, v7

    .line 1499
    int-to-long v5, v6

    .line 1500
    sub-long/2addr v3, v5

    .line 1501
    :cond_3e
    const-wide/16 v23, 0x0

    .line 1502
    .line 1503
    cmp-long v1, v3, v23

    .line 1504
    .line 1505
    if-ltz v1, :cond_3f

    .line 1506
    .line 1507
    iget-wide v5, v0, Lzf0;->m:J

    .line 1508
    .line 1509
    mul-long v3, v3, v17

    .line 1510
    .line 1511
    iget v1, v14, Lig0;->d:I

    .line 1512
    .line 1513
    int-to-long v7, v1

    .line 1514
    div-long/2addr v3, v7

    .line 1515
    add-long v9, v3, v5

    .line 1516
    .line 1517
    goto :goto_29

    .line 1518
    :cond_3f
    move-wide/from16 v9, v21

    .line 1519
    .line 1520
    :goto_29
    invoke-interface {v2}, Lwr0;->e()J

    .line 1521
    .line 1522
    .line 1523
    move-result-wide v1

    .line 1524
    cmp-long v1, v1, v9

    .line 1525
    .line 1526
    if-nez v1, :cond_40

    .line 1527
    .line 1528
    goto :goto_2a

    .line 1529
    :cond_40
    iget-object v0, v0, Lzf0;->r:Lyr0;

    .line 1530
    .line 1531
    check-cast v0, Lh50;

    .line 1532
    .line 1533
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1534
    .line 1535
    .line 1536
    throw v16

    .line 1537
    :cond_41
    :goto_2a
    return v15
.end method

.method public final d(Ldv;)V
    .locals 2

    .line 1
    iput-object p1, p0, Lzf0;->g:Ldv;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    const/4 v1, 0x1

    .line 5
    invoke-interface {p1, v0, v1}, Ldv;->n(II)Lbz0;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    iput-object p1, p0, Lzf0;->h:Lbz0;

    .line 10
    .line 11
    iput-object p1, p0, Lzf0;->i:Lbz0;

    .line 12
    .line 13
    iget-object p0, p0, Lzf0;->g:Ldv;

    .line 14
    .line 15
    invoke-interface {p0}, Ldv;->b()V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public final e()V
    .locals 12

    .line 1
    iget-object v0, p0, Lzf0;->r:Lyr0;

    .line 2
    .line 3
    instance-of v1, v0, Lcj;

    .line 4
    .line 5
    if-eqz v1, :cond_0

    .line 6
    .line 7
    check-cast v0, Lcj;

    .line 8
    .line 9
    invoke-virtual {v0}, Lcj;->b()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    iget-wide v0, p0, Lzf0;->p:J

    .line 16
    .line 17
    const-wide/16 v2, -0x1

    .line 18
    .line 19
    cmp-long v2, v0, v2

    .line 20
    .line 21
    if-eqz v2, :cond_0

    .line 22
    .line 23
    iget-object v2, p0, Lzf0;->r:Lyr0;

    .line 24
    .line 25
    invoke-interface {v2}, Lyr0;->a()J

    .line 26
    .line 27
    .line 28
    move-result-wide v2

    .line 29
    cmp-long v0, v0, v2

    .line 30
    .line 31
    if-eqz v0, :cond_0

    .line 32
    .line 33
    iget-object v0, p0, Lzf0;->r:Lyr0;

    .line 34
    .line 35
    check-cast v0, Lcj;

    .line 36
    .line 37
    iget-wide v2, p0, Lzf0;->p:J

    .line 38
    .line 39
    new-instance v1, Lcj;

    .line 40
    .line 41
    iget-wide v4, v0, Lcj;->a:J

    .line 42
    .line 43
    iget v6, v0, Lcj;->d:I

    .line 44
    .line 45
    iget v7, v0, Lcj;->b:I

    .line 46
    .line 47
    iget-boolean v8, v0, Lcj;->f:Z

    .line 48
    .line 49
    iget-wide v9, v0, Lcj;->g:J

    .line 50
    .line 51
    const/4 v11, 0x0

    .line 52
    invoke-direct/range {v1 .. v11}, Lcj;-><init>(JJIIZJI)V

    .line 53
    .line 54
    .line 55
    iput-object v1, p0, Lzf0;->r:Lyr0;

    .line 56
    .line 57
    iget-object v0, p0, Lzf0;->g:Ldv;

    .line 58
    .line 59
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 60
    .line 61
    .line 62
    iget-object v1, p0, Lzf0;->r:Lyr0;

    .line 63
    .line 64
    invoke-interface {v0, v1}, Ldv;->s(Lwr0;)V

    .line 65
    .line 66
    .line 67
    iget-object v0, p0, Lzf0;->h:Lbz0;

    .line 68
    .line 69
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 70
    .line 71
    .line 72
    iget-object p0, p0, Lzf0;->r:Lyr0;

    .line 73
    .line 74
    invoke-interface {p0}, Lwr0;->e()J

    .line 75
    .line 76
    .line 77
    :cond_0
    return-void
.end method

.method public final f(Lin;)Z
    .locals 8

    .line 1
    iget-object v0, p0, Lzf0;->r:Lyr0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    invoke-interface {v0}, Lyr0;->a()J

    .line 7
    .line 8
    .line 9
    move-result-wide v2

    .line 10
    const-wide/16 v4, -0x1

    .line 11
    .line 12
    cmp-long v0, v2, v4

    .line 13
    .line 14
    if-eqz v0, :cond_0

    .line 15
    .line 16
    iget-wide v4, p1, Lin;->d:J

    .line 17
    .line 18
    iget v0, p1, Lin;->f:I

    .line 19
    .line 20
    int-to-long v6, v0

    .line 21
    add-long/2addr v4, v6

    .line 22
    const-wide/16 v6, 0x4

    .line 23
    .line 24
    sub-long/2addr v2, v6

    .line 25
    cmp-long v0, v4, v2

    .line 26
    .line 27
    if-lez v0, :cond_0

    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_0
    :try_start_0
    iget-object p0, p0, Lzf0;->b:Lij0;

    .line 31
    .line 32
    iget-object p0, p0, Lij0;->a:[B

    .line 33
    .line 34
    const/4 v0, 0x0

    .line 35
    const/4 v2, 0x4

    .line 36
    invoke-virtual {p1, p0, v0, v2, v1}, Lin;->e([BIIZ)Z

    .line 37
    .line 38
    .line 39
    move-result p0
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    .line 40
    xor-int/2addr p0, v1

    .line 41
    return p0

    .line 42
    :catch_0
    :goto_0
    return v1
.end method

.method public final g(Lin;Z)Z
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    iput v2, v1, Lin;->f:I

    .line 7
    .line 8
    iget-wide v3, v1, Lin;->d:J

    .line 9
    .line 10
    const-wide/16 v5, 0x0

    .line 11
    .line 12
    cmp-long v3, v3, v5

    .line 13
    .line 14
    const/4 v4, -0x1

    .line 15
    const/high16 v5, 0x20000

    .line 16
    .line 17
    if-nez v3, :cond_a

    .line 18
    .line 19
    iget-object v3, v0, Lzf0;->e:Ly71;

    .line 20
    .line 21
    iget-object v3, v3, Ly71;->j:Ljava/lang/Object;

    .line 22
    .line 23
    check-cast v3, Lij0;

    .line 24
    .line 25
    const/4 v7, 0x0

    .line 26
    move v8, v2

    .line 27
    move-object v9, v7

    .line 28
    :goto_0
    move v10, v2

    .line 29
    :cond_0
    rem-int/lit8 v11, v10, 0xa

    .line 30
    .line 31
    add-int/lit8 v12, v11, 0xa

    .line 32
    .line 33
    const/16 v13, 0xa

    .line 34
    .line 35
    if-nez v11, :cond_1

    .line 36
    .line 37
    if-eqz v10, :cond_1

    .line 38
    .line 39
    iget-object v14, v3, Lij0;->a:[B

    .line 40
    .line 41
    const/16 v15, 0x9

    .line 42
    .line 43
    invoke-static {v14, v13, v14, v2, v15}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 44
    .line 45
    .line 46
    :cond_1
    if-nez v10, :cond_2

    .line 47
    .line 48
    move v14, v13

    .line 49
    goto :goto_1

    .line 50
    :cond_2
    const/4 v14, 0x1

    .line 51
    :goto_1
    :try_start_0
    iget-object v15, v3, Lij0;->a:[B

    .line 52
    .line 53
    sub-int v6, v12, v14

    .line 54
    .line 55
    invoke-virtual {v1, v15, v6, v14, v2}, Lin;->e([BIIZ)Z
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    .line 56
    .line 57
    .line 58
    invoke-virtual {v3, v11}, Lij0;->F(I)V

    .line 59
    .line 60
    .line 61
    invoke-virtual {v3, v12}, Lij0;->E(I)V

    .line 62
    .line 63
    .line 64
    invoke-virtual {v3}, Lij0;->a()I

    .line 65
    .line 66
    .line 67
    move-result v6

    .line 68
    const/4 v11, 0x3

    .line 69
    if-lt v6, v11, :cond_7

    .line 70
    .line 71
    invoke-virtual {v3}, Lij0;->w()I

    .line 72
    .line 73
    .line 74
    move-result v6

    .line 75
    iget v12, v3, Lij0;->b:I

    .line 76
    .line 77
    sub-int/2addr v12, v11

    .line 78
    iput v12, v3, Lij0;->b:I

    .line 79
    .line 80
    const v11, 0x494433

    .line 81
    .line 82
    .line 83
    if-ne v6, v11, :cond_4

    .line 84
    .line 85
    const/4 v6, 0x6

    .line 86
    invoke-virtual {v3, v6}, Lij0;->G(I)V

    .line 87
    .line 88
    .line 89
    invoke-virtual {v3}, Lij0;->s()I

    .line 90
    .line 91
    .line 92
    move-result v6

    .line 93
    add-int/lit8 v10, v6, 0xa

    .line 94
    .line 95
    if-nez v9, :cond_3

    .line 96
    .line 97
    new-array v9, v10, [B

    .line 98
    .line 99
    iget-object v11, v3, Lij0;->a:[B

    .line 100
    .line 101
    invoke-static {v11, v12, v9, v2, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 102
    .line 103
    .line 104
    invoke-virtual {v1, v9, v13, v6, v2}, Lin;->e([BIIZ)Z

    .line 105
    .line 106
    .line 107
    new-instance v6, Lb40;

    .line 108
    .line 109
    invoke-direct {v6, v7}, Lb40;-><init>(La40;)V

    .line 110
    .line 111
    .line 112
    invoke-virtual {v6, v10, v9}, Lb40;->c(I[B)Ldf0;

    .line 113
    .line 114
    .line 115
    move-result-object v9

    .line 116
    goto :goto_2

    .line 117
    :cond_3
    invoke-virtual {v1, v6, v2}, Lin;->d(IZ)Z

    .line 118
    .line 119
    .line 120
    :goto_2
    add-int/2addr v8, v10

    .line 121
    goto :goto_0

    .line 122
    :cond_4
    invoke-virtual {v3}, Lij0;->h()I

    .line 123
    .line 124
    .line 125
    move-result v6

    .line 126
    invoke-static {v6}, Lsu1;->a(I)I

    .line 127
    .line 128
    .line 129
    move-result v6

    .line 130
    if-eq v6, v4, :cond_5

    .line 131
    .line 132
    goto :goto_3

    .line 133
    :cond_5
    if-nez v10, :cond_6

    .line 134
    .line 135
    iget-object v6, v3, Lij0;->a:[B

    .line 136
    .line 137
    array-length v11, v6

    .line 138
    const/16 v12, 0x14

    .line 139
    .line 140
    if-le v12, v11, :cond_6

    .line 141
    .line 142
    invoke-static {v6, v12}, Ljava/util/Arrays;->copyOf([BI)[B

    .line 143
    .line 144
    .line 145
    move-result-object v6

    .line 146
    iput-object v6, v3, Lij0;->a:[B

    .line 147
    .line 148
    :cond_6
    add-int/lit8 v10, v10, 0x1

    .line 149
    .line 150
    if-le v10, v5, :cond_0

    .line 151
    .line 152
    goto :goto_3

    .line 153
    :cond_7
    iget v0, v3, Lij0;->b:I

    .line 154
    .line 155
    iget v1, v3, Lij0;->c:I

    .line 156
    .line 157
    invoke-static {v0, v1}, Loy;->e(II)V

    .line 158
    .line 159
    .line 160
    return v2

    .line 161
    :catch_0
    :goto_3
    iput v2, v1, Lin;->f:I

    .line 162
    .line 163
    invoke-virtual {v1, v8, v2}, Lin;->d(IZ)Z

    .line 164
    .line 165
    .line 166
    iput-object v9, v0, Lzf0;->k:Ldf0;

    .line 167
    .line 168
    if-eqz v9, :cond_8

    .line 169
    .line 170
    iget-object v3, v0, Lzf0;->d:Lex;

    .line 171
    .line 172
    invoke-virtual {v3, v9}, Lex;->b(Ldf0;)V

    .line 173
    .line 174
    .line 175
    :cond_8
    iget-wide v6, v1, Lin;->d:J

    .line 176
    .line 177
    iget v3, v1, Lin;->f:I

    .line 178
    .line 179
    int-to-long v8, v3

    .line 180
    add-long/2addr v6, v8

    .line 181
    long-to-int v3, v6

    .line 182
    if-nez p2, :cond_9

    .line 183
    .line 184
    invoke-virtual {v1, v3, v2}, Lin;->h(IZ)V

    .line 185
    .line 186
    .line 187
    :cond_9
    move v6, v2

    .line 188
    :goto_4
    move v7, v6

    .line 189
    move v8, v7

    .line 190
    goto :goto_5

    .line 191
    :cond_a
    move v3, v2

    .line 192
    move v6, v3

    .line 193
    goto :goto_4

    .line 194
    :goto_5
    invoke-virtual/range {p0 .. p1}, Lzf0;->f(Lin;)Z

    .line 195
    .line 196
    .line 197
    move-result v9

    .line 198
    if-eqz v9, :cond_c

    .line 199
    .line 200
    if-lez v7, :cond_b

    .line 201
    .line 202
    goto :goto_7

    .line 203
    :cond_b
    invoke-virtual {v0}, Lzf0;->e()V

    .line 204
    .line 205
    .line 206
    invoke-static {}, Lw9;->a()V

    .line 207
    .line 208
    .line 209
    return v2

    .line 210
    :cond_c
    iget-object v9, v0, Lzf0;->b:Lij0;

    .line 211
    .line 212
    invoke-virtual {v9, v2}, Lij0;->F(I)V

    .line 213
    .line 214
    .line 215
    invoke-virtual {v9}, Lij0;->l()I

    .line 216
    .line 217
    .line 218
    move-result v9

    .line 219
    if-eqz v6, :cond_d

    .line 220
    .line 221
    int-to-long v10, v6

    .line 222
    const v12, -0x1f400

    .line 223
    .line 224
    .line 225
    and-int/2addr v12, v9

    .line 226
    int-to-long v12, v12

    .line 227
    const-wide/32 v14, -0x1f400

    .line 228
    .line 229
    .line 230
    and-long/2addr v10, v14

    .line 231
    cmp-long v10, v12, v10

    .line 232
    .line 233
    if-nez v10, :cond_e

    .line 234
    .line 235
    :cond_d
    invoke-static {v9}, Lsu1;->a(I)I

    .line 236
    .line 237
    .line 238
    move-result v10

    .line 239
    if-ne v10, v4, :cond_12

    .line 240
    .line 241
    :cond_e
    add-int/lit8 v6, v8, 0x1

    .line 242
    .line 243
    if-ne v8, v5, :cond_10

    .line 244
    .line 245
    if-eqz p2, :cond_f

    .line 246
    .line 247
    return v2

    .line 248
    :cond_f
    invoke-virtual {v0}, Lzf0;->e()V

    .line 249
    .line 250
    .line 251
    invoke-static {}, Lw9;->a()V

    .line 252
    .line 253
    .line 254
    return v2

    .line 255
    :cond_10
    if-eqz p2, :cond_11

    .line 256
    .line 257
    iput v2, v1, Lin;->f:I

    .line 258
    .line 259
    add-int v7, v3, v6

    .line 260
    .line 261
    invoke-virtual {v1, v7, v2}, Lin;->d(IZ)Z

    .line 262
    .line 263
    .line 264
    const/4 v11, 0x1

    .line 265
    goto :goto_6

    .line 266
    :cond_11
    const/4 v11, 0x1

    .line 267
    invoke-virtual {v1, v11, v2}, Lin;->h(IZ)V

    .line 268
    .line 269
    .line 270
    :goto_6
    move v7, v2

    .line 271
    move v8, v6

    .line 272
    move/from16 v16, v11

    .line 273
    .line 274
    move v6, v7

    .line 275
    goto :goto_5

    .line 276
    :cond_12
    const/4 v11, 0x1

    .line 277
    add-int/lit8 v7, v7, 0x1

    .line 278
    .line 279
    if-ne v7, v11, :cond_14

    .line 280
    .line 281
    iget-object v6, v0, Lzf0;->c:Lig0;

    .line 282
    .line 283
    invoke-virtual {v6, v9}, Lig0;->a(I)Z

    .line 284
    .line 285
    .line 286
    move v6, v9

    .line 287
    :cond_13
    const/16 v16, 0x1

    .line 288
    .line 289
    goto :goto_9

    .line 290
    :cond_14
    const/4 v9, 0x4

    .line 291
    if-ne v7, v9, :cond_13

    .line 292
    .line 293
    :goto_7
    if-eqz p2, :cond_15

    .line 294
    .line 295
    add-int/2addr v3, v8

    .line 296
    invoke-virtual {v1, v3, v2}, Lin;->h(IZ)V

    .line 297
    .line 298
    .line 299
    goto :goto_8

    .line 300
    :cond_15
    iput v2, v1, Lin;->f:I

    .line 301
    .line 302
    :goto_8
    iput v6, v0, Lzf0;->j:I

    .line 303
    .line 304
    const/16 v16, 0x1

    .line 305
    .line 306
    return v16

    .line 307
    :goto_9
    add-int/lit8 v10, v10, -0x4

    .line 308
    .line 309
    invoke-virtual {v1, v10, v2}, Lin;->d(IZ)Z

    .line 310
    .line 311
    .line 312
    goto :goto_5
.end method
