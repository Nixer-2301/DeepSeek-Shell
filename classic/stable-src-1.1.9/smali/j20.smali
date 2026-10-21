.class public final Lj20;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lbz0;


# instance fields
.field public A:Z

.field public B:Z

.field public C:Z

.field public D:Llw;

.field public E:Llw;

.field public F:J

.field public G:Z

.field public H:Z

.field public I:J

.field public J:Z

.field public final K:Ljava/util/Map;

.field public L:Lgq;

.field public final a:Llq0;

.field public final b:Ltf;

.field public final c:La0;

.field public final d:Luf0;

.field public final e:Ljq;

.field public f:Lk20;

.field public g:Llw;

.field public h:Ly71;

.field public i:I

.field public j:[J

.field public k:[J

.field public l:[I

.field public m:[I

.field public n:[J

.field public o:[Laz0;

.field public p:I

.field public q:I

.field public r:I

.field public s:I

.field public t:J

.field public u:J

.field public v:J

.field public w:J

.field public x:I

.field public y:I

.field public z:Z


# direct methods
.method public constructor <init>(Lv6;Luf0;Ljq;Ljava/util/Map;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, Lj20;->d:Luf0;

    .line 5
    .line 6
    iput-object p3, p0, Lj20;->e:Ljq;

    .line 7
    .line 8
    new-instance p2, Llq0;

    .line 9
    .line 10
    invoke-direct {p2, p1}, Llq0;-><init>(Lv6;)V

    .line 11
    .line 12
    .line 13
    iput-object p2, p0, Lj20;->a:Llq0;

    .line 14
    .line 15
    new-instance p1, Ltf;

    .line 16
    .line 17
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 18
    .line 19
    .line 20
    iput-object p1, p0, Lj20;->b:Ltf;

    .line 21
    .line 22
    const/16 p1, 0x3e8

    .line 23
    .line 24
    iput p1, p0, Lj20;->i:I

    .line 25
    .line 26
    new-array p2, p1, [J

    .line 27
    .line 28
    iput-object p2, p0, Lj20;->j:[J

    .line 29
    .line 30
    new-array p2, p1, [J

    .line 31
    .line 32
    iput-object p2, p0, Lj20;->k:[J

    .line 33
    .line 34
    new-array p2, p1, [J

    .line 35
    .line 36
    iput-object p2, p0, Lj20;->n:[J

    .line 37
    .line 38
    new-array p2, p1, [I

    .line 39
    .line 40
    iput-object p2, p0, Lj20;->m:[I

    .line 41
    .line 42
    new-array p2, p1, [I

    .line 43
    .line 44
    iput-object p2, p0, Lj20;->l:[I

    .line 45
    .line 46
    new-array p1, p1, [Laz0;

    .line 47
    .line 48
    iput-object p1, p0, Lj20;->o:[Laz0;

    .line 49
    .line 50
    new-instance p1, La0;

    .line 51
    .line 52
    new-instance p2, Lyf0;

    .line 53
    .line 54
    const/16 p3, 0x12

    .line 55
    .line 56
    invoke-direct {p2, p3}, Lyf0;-><init>(I)V

    .line 57
    .line 58
    .line 59
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 60
    .line 61
    .line 62
    new-instance p3, Landroid/util/SparseArray;

    .line 63
    .line 64
    invoke-direct {p3}, Landroid/util/SparseArray;-><init>()V

    .line 65
    .line 66
    .line 67
    iput-object p3, p1, La0;->j:Ljava/lang/Object;

    .line 68
    .line 69
    iput-object p2, p1, La0;->k:Ljava/lang/Object;

    .line 70
    .line 71
    const/4 p2, -0x1

    .line 72
    iput p2, p1, La0;->c:I

    .line 73
    .line 74
    iput-object p1, p0, Lj20;->c:La0;

    .line 75
    .line 76
    const-wide/high16 v0, -0x8000000000000000L

    .line 77
    .line 78
    iput-wide v0, p0, Lj20;->t:J

    .line 79
    .line 80
    iput-wide v0, p0, Lj20;->v:J

    .line 81
    .line 82
    iput-wide v0, p0, Lj20;->w:J

    .line 83
    .line 84
    const/4 p1, 0x1

    .line 85
    iput-boolean p1, p0, Lj20;->B:Z

    .line 86
    .line 87
    iput-boolean p1, p0, Lj20;->A:Z

    .line 88
    .line 89
    iput-boolean p1, p0, Lj20;->G:Z

    .line 90
    .line 91
    iput-wide v0, p0, Lj20;->u:J

    .line 92
    .line 93
    iput p2, p0, Lj20;->x:I

    .line 94
    .line 95
    iput p2, p0, Lj20;->y:I

    .line 96
    .line 97
    iput-object p4, p0, Lj20;->K:Ljava/util/Map;

    .line 98
    .line 99
    return-void
.end method


# virtual methods
.method public final a(JIIILaz0;)V
    .locals 16

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move/from16 v0, p4

    .line 4
    .line 5
    iget-boolean v2, v1, Lj20;->C:Z

    .line 6
    .line 7
    if-eqz v2, :cond_0

    .line 8
    .line 9
    iget-object v2, v1, Lj20;->D:Llw;

    .line 10
    .line 11
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    invoke-virtual {v1, v2}, Lj20;->d(Llw;)V

    .line 15
    .line 16
    .line 17
    :cond_0
    and-int/lit8 v2, p3, 0x1

    .line 18
    .line 19
    const/4 v3, 0x0

    .line 20
    const/4 v4, 0x1

    .line 21
    if-eqz v2, :cond_1

    .line 22
    .line 23
    move v5, v4

    .line 24
    goto :goto_0

    .line 25
    :cond_1
    move v5, v3

    .line 26
    :goto_0
    iget-boolean v6, v1, Lj20;->A:Z

    .line 27
    .line 28
    if-eqz v6, :cond_3

    .line 29
    .line 30
    if-nez v5, :cond_2

    .line 31
    .line 32
    goto/16 :goto_6

    .line 33
    .line 34
    :cond_2
    iput-boolean v3, v1, Lj20;->A:Z

    .line 35
    .line 36
    :cond_3
    iget-wide v6, v1, Lj20;->I:J

    .line 37
    .line 38
    add-long v6, p1, v6

    .line 39
    .line 40
    iget-boolean v8, v1, Lj20;->G:Z

    .line 41
    .line 42
    if-eqz v8, :cond_6

    .line 43
    .line 44
    iget-wide v8, v1, Lj20;->t:J

    .line 45
    .line 46
    cmp-long v8, v6, v8

    .line 47
    .line 48
    if-gez v8, :cond_4

    .line 49
    .line 50
    goto/16 :goto_6

    .line 51
    .line 52
    :cond_4
    if-nez v2, :cond_6

    .line 53
    .line 54
    iget-boolean v2, v1, Lj20;->H:Z

    .line 55
    .line 56
    if-nez v2, :cond_5

    .line 57
    .line 58
    const-string v2, "SampleQueue"

    .line 59
    .line 60
    new-instance v8, Ljava/lang/StringBuilder;

    .line 61
    .line 62
    const-string v9, "Overriding unexpected non-sync sample for format: "

    .line 63
    .line 64
    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    iget-object v9, v1, Lj20;->E:Llw;

    .line 68
    .line 69
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v8

    .line 76
    invoke-static {v2, v8}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    iput-boolean v4, v1, Lj20;->H:Z

    .line 80
    .line 81
    :cond_5
    or-int/lit8 v2, p3, 0x1

    .line 82
    .line 83
    goto :goto_1

    .line 84
    :cond_6
    move/from16 v2, p3

    .line 85
    .line 86
    :goto_1
    iget-boolean v8, v1, Lj20;->J:Z

    .line 87
    .line 88
    const/4 v9, -0x1

    .line 89
    if-eqz v8, :cond_e

    .line 90
    .line 91
    if-eqz v5, :cond_d

    .line 92
    .line 93
    monitor-enter p0

    .line 94
    :try_start_0
    iget v5, v1, Lj20;->p:I

    .line 95
    .line 96
    if-nez v5, :cond_8

    .line 97
    .line 98
    iget-wide v10, v1, Lj20;->v:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 99
    .line 100
    cmp-long v5, v6, v10

    .line 101
    .line 102
    if-lez v5, :cond_7

    .line 103
    .line 104
    move v5, v4

    .line 105
    goto :goto_2

    .line 106
    :cond_7
    move v5, v3

    .line 107
    :goto_2
    monitor-exit p0

    .line 108
    goto :goto_4

    .line 109
    :catchall_0
    move-exception v0

    .line 110
    goto :goto_5

    .line 111
    :cond_8
    :try_start_1
    monitor-enter p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 112
    :try_start_2
    iget-wide v10, v1, Lj20;->v:J

    .line 113
    .line 114
    iget v5, v1, Lj20;->s:I

    .line 115
    .line 116
    invoke-virtual {v1, v5}, Lj20;->i(I)J

    .line 117
    .line 118
    .line 119
    move-result-wide v12

    .line 120
    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->max(JJ)J

    .line 121
    .line 122
    .line 123
    move-result-wide v10
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 124
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 125
    cmp-long v5, v10, v6

    .line 126
    .line 127
    if-ltz v5, :cond_9

    .line 128
    .line 129
    monitor-exit p0

    .line 130
    move v5, v3

    .line 131
    goto :goto_4

    .line 132
    :cond_9
    :try_start_4
    iget v5, v1, Lj20;->p:I

    .line 133
    .line 134
    add-int/lit8 v8, v5, -0x1

    .line 135
    .line 136
    invoke-virtual {v1, v8}, Lj20;->k(I)I

    .line 137
    .line 138
    .line 139
    move-result v8

    .line 140
    :cond_a
    :goto_3
    iget v10, v1, Lj20;->s:I

    .line 141
    .line 142
    if-le v5, v10, :cond_b

    .line 143
    .line 144
    iget-object v10, v1, Lj20;->n:[J

    .line 145
    .line 146
    aget-wide v11, v10, v8

    .line 147
    .line 148
    cmp-long v10, v11, v6

    .line 149
    .line 150
    if-ltz v10, :cond_b

    .line 151
    .line 152
    add-int/lit8 v5, v5, -0x1

    .line 153
    .line 154
    add-int/lit8 v8, v8, -0x1

    .line 155
    .line 156
    if-ne v8, v9, :cond_a

    .line 157
    .line 158
    iget v8, v1, Lj20;->i:I

    .line 159
    .line 160
    sub-int/2addr v8, v4

    .line 161
    goto :goto_3

    .line 162
    :cond_b
    iget v8, v1, Lj20;->q:I

    .line 163
    .line 164
    add-int/2addr v8, v5

    .line 165
    invoke-virtual {v1, v8}, Lj20;->g(I)J
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 166
    .line 167
    .line 168
    monitor-exit p0

    .line 169
    move v5, v4

    .line 170
    :goto_4
    if-nez v5, :cond_c

    .line 171
    .line 172
    goto :goto_6

    .line 173
    :cond_c
    iput-boolean v3, v1, Lj20;->J:Z

    .line 174
    .line 175
    goto :goto_7

    .line 176
    :catchall_1
    move-exception v0

    .line 177
    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 178
    :try_start_6
    throw v0

    .line 179
    :goto_5
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 180
    throw v0

    .line 181
    :cond_d
    :goto_6
    return-void

    .line 182
    :cond_e
    :goto_7
    iget-object v5, v1, Lj20;->a:Llq0;

    .line 183
    .line 184
    iget-wide v10, v5, Llq0;->g:J

    .line 185
    .line 186
    int-to-long v12, v0

    .line 187
    sub-long/2addr v10, v12

    .line 188
    move/from16 v5, p5

    .line 189
    .line 190
    int-to-long v12, v5

    .line 191
    sub-long/2addr v10, v12

    .line 192
    monitor-enter p0

    .line 193
    :try_start_7
    iget v5, v1, Lj20;->p:I

    .line 194
    .line 195
    if-lez v5, :cond_10

    .line 196
    .line 197
    sub-int/2addr v5, v4

    .line 198
    invoke-virtual {v1, v5}, Lj20;->k(I)I

    .line 199
    .line 200
    .line 201
    move-result v5

    .line 202
    iget-object v8, v1, Lj20;->k:[J

    .line 203
    .line 204
    aget-wide v12, v8, v5

    .line 205
    .line 206
    iget-object v8, v1, Lj20;->l:[I

    .line 207
    .line 208
    aget v5, v8, v5

    .line 209
    .line 210
    int-to-long v14, v5

    .line 211
    add-long/2addr v12, v14

    .line 212
    cmp-long v5, v12, v10

    .line 213
    .line 214
    if-gtz v5, :cond_f

    .line 215
    .line 216
    move v5, v4

    .line 217
    goto :goto_8

    .line 218
    :cond_f
    move v5, v3

    .line 219
    :goto_8
    invoke-static {v5}, Lza2;->f(Z)V

    .line 220
    .line 221
    .line 222
    goto :goto_9

    .line 223
    :catchall_2
    move-exception v0

    .line 224
    goto/16 :goto_f

    .line 225
    .line 226
    :cond_10
    :goto_9
    const/high16 v5, 0x20000000

    .line 227
    .line 228
    and-int/2addr v5, v2

    .line 229
    if-eqz v5, :cond_11

    .line 230
    .line 231
    move v5, v4

    .line 232
    goto :goto_a

    .line 233
    :cond_11
    move v5, v3

    .line 234
    :goto_a
    iput-boolean v5, v1, Lj20;->z:Z

    .line 235
    .line 236
    iget-wide v12, v1, Lj20;->w:J

    .line 237
    .line 238
    invoke-static {v12, v13, v6, v7}, Ljava/lang/Math;->max(JJ)J

    .line 239
    .line 240
    .line 241
    move-result-wide v12

    .line 242
    iput-wide v12, v1, Lj20;->w:J

    .line 243
    .line 244
    iget v5, v1, Lj20;->q:I

    .line 245
    .line 246
    iget v8, v1, Lj20;->p:I

    .line 247
    .line 248
    add-int/2addr v5, v8

    .line 249
    invoke-virtual {v1, v6, v7, v5, v2}, Lj20;->s(JII)V

    .line 250
    .line 251
    .line 252
    iget v5, v1, Lj20;->p:I

    .line 253
    .line 254
    invoke-virtual {v1, v5}, Lj20;->k(I)I

    .line 255
    .line 256
    .line 257
    move-result v5

    .line 258
    iget-object v8, v1, Lj20;->n:[J

    .line 259
    .line 260
    aput-wide v6, v8, v5

    .line 261
    .line 262
    iget-object v6, v1, Lj20;->k:[J

    .line 263
    .line 264
    aput-wide v10, v6, v5

    .line 265
    .line 266
    iget-object v6, v1, Lj20;->l:[I

    .line 267
    .line 268
    aput v0, v6, v5

    .line 269
    .line 270
    iget-object v0, v1, Lj20;->m:[I

    .line 271
    .line 272
    aput v2, v0, v5

    .line 273
    .line 274
    iget-object v0, v1, Lj20;->o:[Laz0;

    .line 275
    .line 276
    aput-object p6, v0, v5

    .line 277
    .line 278
    iget-object v0, v1, Lj20;->j:[J

    .line 279
    .line 280
    iget-wide v6, v1, Lj20;->F:J

    .line 281
    .line 282
    aput-wide v6, v0, v5

    .line 283
    .line 284
    iget-object v0, v1, Lj20;->c:La0;

    .line 285
    .line 286
    iget-object v0, v0, La0;->j:Ljava/lang/Object;

    .line 287
    .line 288
    check-cast v0, Landroid/util/SparseArray;

    .line 289
    .line 290
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    .line 291
    .line 292
    .line 293
    move-result v0

    .line 294
    if-nez v0, :cond_12

    .line 295
    .line 296
    move v0, v4

    .line 297
    goto :goto_b

    .line 298
    :cond_12
    move v0, v3

    .line 299
    :goto_b
    if-nez v0, :cond_13

    .line 300
    .line 301
    iget-object v0, v1, Lj20;->c:La0;

    .line 302
    .line 303
    iget-object v0, v0, La0;->j:Ljava/lang/Object;

    .line 304
    .line 305
    check-cast v0, Landroid/util/SparseArray;

    .line 306
    .line 307
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    .line 308
    .line 309
    .line 310
    move-result v2

    .line 311
    sub-int/2addr v2, v4

    .line 312
    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 313
    .line 314
    .line 315
    move-result-object v0

    .line 316
    check-cast v0, Lnq0;

    .line 317
    .line 318
    iget-object v0, v0, Lnq0;->a:Llw;

    .line 319
    .line 320
    iget-object v2, v1, Lj20;->E:Llw;

    .line 321
    .line 322
    invoke-virtual {v0, v2}, Llw;->equals(Ljava/lang/Object;)Z

    .line 323
    .line 324
    .line 325
    move-result v0

    .line 326
    if-nez v0, :cond_19

    .line 327
    .line 328
    :cond_13
    iget-object v0, v1, Lj20;->E:Llw;

    .line 329
    .line 330
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 331
    .line 332
    .line 333
    iget-object v2, v1, Lj20;->d:Luf0;

    .line 334
    .line 335
    if-eqz v2, :cond_14

    .line 336
    .line 337
    sget-object v2, Llq;->j:Llq;

    .line 338
    .line 339
    goto :goto_c

    .line 340
    :cond_14
    sget-object v2, Llq;->j:Llq;

    .line 341
    .line 342
    :goto_c
    iget-object v5, v1, Lj20;->c:La0;

    .line 343
    .line 344
    iget v6, v1, Lj20;->q:I

    .line 345
    .line 346
    iget v7, v1, Lj20;->p:I

    .line 347
    .line 348
    add-int/2addr v6, v7

    .line 349
    new-instance v7, Lnq0;

    .line 350
    .line 351
    invoke-direct {v7, v2, v0}, Lnq0;-><init>(Llq;Llw;)V

    .line 352
    .line 353
    .line 354
    iget-object v0, v5, La0;->j:Ljava/lang/Object;

    .line 355
    .line 356
    check-cast v0, Landroid/util/SparseArray;

    .line 357
    .line 358
    iget v2, v5, La0;->c:I

    .line 359
    .line 360
    if-ne v2, v9, :cond_16

    .line 361
    .line 362
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    .line 363
    .line 364
    .line 365
    move-result v2

    .line 366
    if-nez v2, :cond_15

    .line 367
    .line 368
    move v2, v4

    .line 369
    goto :goto_d

    .line 370
    :cond_15
    move v2, v3

    .line 371
    :goto_d
    invoke-static {v2}, Lza2;->p(Z)V

    .line 372
    .line 373
    .line 374
    iput v3, v5, La0;->c:I

    .line 375
    .line 376
    :cond_16
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    .line 377
    .line 378
    .line 379
    move-result v2

    .line 380
    if-lez v2, :cond_18

    .line 381
    .line 382
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    .line 383
    .line 384
    .line 385
    move-result v2

    .line 386
    sub-int/2addr v2, v4

    .line 387
    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->keyAt(I)I

    .line 388
    .line 389
    .line 390
    move-result v2

    .line 391
    if-lt v6, v2, :cond_17

    .line 392
    .line 393
    move v8, v4

    .line 394
    goto :goto_e

    .line 395
    :cond_17
    move v8, v3

    .line 396
    :goto_e
    invoke-static {v8}, Lza2;->f(Z)V

    .line 397
    .line 398
    .line 399
    if-ne v2, v6, :cond_18

    .line 400
    .line 401
    iget-object v2, v5, La0;->k:Ljava/lang/Object;

    .line 402
    .line 403
    check-cast v2, Lyf0;

    .line 404
    .line 405
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    .line 406
    .line 407
    .line 408
    move-result v5

    .line 409
    sub-int/2addr v5, v4

    .line 410
    invoke-virtual {v0, v5}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 411
    .line 412
    .line 413
    move-result-object v5

    .line 414
    invoke-virtual {v2, v5}, Lyf0;->accept(Ljava/lang/Object;)V

    .line 415
    .line 416
    .line 417
    :cond_18
    invoke-virtual {v0, v6, v7}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 418
    .line 419
    .line 420
    :cond_19
    iget v0, v1, Lj20;->p:I

    .line 421
    .line 422
    add-int/2addr v0, v4

    .line 423
    iput v0, v1, Lj20;->p:I

    .line 424
    .line 425
    iget v2, v1, Lj20;->i:I

    .line 426
    .line 427
    if-ne v0, v2, :cond_1a

    .line 428
    .line 429
    add-int/lit16 v0, v2, 0x3e8

    .line 430
    .line 431
    new-array v4, v0, [J

    .line 432
    .line 433
    new-array v5, v0, [J

    .line 434
    .line 435
    new-array v6, v0, [J

    .line 436
    .line 437
    new-array v7, v0, [I

    .line 438
    .line 439
    new-array v8, v0, [I

    .line 440
    .line 441
    new-array v9, v0, [Laz0;

    .line 442
    .line 443
    iget v10, v1, Lj20;->r:I

    .line 444
    .line 445
    sub-int/2addr v2, v10

    .line 446
    iget-object v11, v1, Lj20;->k:[J

    .line 447
    .line 448
    invoke-static {v11, v10, v5, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 449
    .line 450
    .line 451
    iget-object v10, v1, Lj20;->n:[J

    .line 452
    .line 453
    iget v11, v1, Lj20;->r:I

    .line 454
    .line 455
    invoke-static {v10, v11, v6, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 456
    .line 457
    .line 458
    iget-object v10, v1, Lj20;->m:[I

    .line 459
    .line 460
    iget v11, v1, Lj20;->r:I

    .line 461
    .line 462
    invoke-static {v10, v11, v7, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 463
    .line 464
    .line 465
    iget-object v10, v1, Lj20;->l:[I

    .line 466
    .line 467
    iget v11, v1, Lj20;->r:I

    .line 468
    .line 469
    invoke-static {v10, v11, v8, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 470
    .line 471
    .line 472
    iget-object v10, v1, Lj20;->o:[Laz0;

    .line 473
    .line 474
    iget v11, v1, Lj20;->r:I

    .line 475
    .line 476
    invoke-static {v10, v11, v9, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 477
    .line 478
    .line 479
    iget-object v10, v1, Lj20;->j:[J

    .line 480
    .line 481
    iget v11, v1, Lj20;->r:I

    .line 482
    .line 483
    invoke-static {v10, v11, v4, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 484
    .line 485
    .line 486
    iget v10, v1, Lj20;->r:I

    .line 487
    .line 488
    iget-object v11, v1, Lj20;->k:[J

    .line 489
    .line 490
    invoke-static {v11, v3, v5, v2, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 491
    .line 492
    .line 493
    iget-object v11, v1, Lj20;->n:[J

    .line 494
    .line 495
    invoke-static {v11, v3, v6, v2, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 496
    .line 497
    .line 498
    iget-object v11, v1, Lj20;->m:[I

    .line 499
    .line 500
    invoke-static {v11, v3, v7, v2, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 501
    .line 502
    .line 503
    iget-object v11, v1, Lj20;->l:[I

    .line 504
    .line 505
    invoke-static {v11, v3, v8, v2, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 506
    .line 507
    .line 508
    iget-object v11, v1, Lj20;->o:[Laz0;

    .line 509
    .line 510
    invoke-static {v11, v3, v9, v2, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 511
    .line 512
    .line 513
    iget-object v11, v1, Lj20;->j:[J

    .line 514
    .line 515
    invoke-static {v11, v3, v4, v2, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 516
    .line 517
    .line 518
    iput-object v5, v1, Lj20;->k:[J

    .line 519
    .line 520
    iput-object v6, v1, Lj20;->n:[J

    .line 521
    .line 522
    iput-object v7, v1, Lj20;->m:[I

    .line 523
    .line 524
    iput-object v8, v1, Lj20;->l:[I

    .line 525
    .line 526
    iput-object v9, v1, Lj20;->o:[Laz0;

    .line 527
    .line 528
    iput-object v4, v1, Lj20;->j:[J

    .line 529
    .line 530
    iput v3, v1, Lj20;->r:I

    .line 531
    .line 532
    iput v0, v1, Lj20;->i:I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 533
    .line 534
    :cond_1a
    monitor-exit p0

    .line 535
    return-void

    .line 536
    :goto_f
    :try_start_8
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 537
    throw v0
.end method

.method public final b(Lij0;II)V
    .locals 8

    .line 1
    :cond_0
    :goto_0
    iget-object p3, p0, Lj20;->a:Llq0;

    .line 2
    .line 3
    if-lez p2, :cond_1

    .line 4
    .line 5
    invoke-virtual {p3, p2}, Llq0;->b(I)I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    iget-object v1, p3, Llq0;->f:Lpd;

    .line 10
    .line 11
    iget-object v2, v1, Lpd;->c:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v2, Lw3;

    .line 14
    .line 15
    iget-object v3, v2, Lw3;->a:[B

    .line 16
    .line 17
    iget-wide v4, p3, Llq0;->g:J

    .line 18
    .line 19
    iget-wide v6, v1, Lpd;->a:J

    .line 20
    .line 21
    sub-long/2addr v4, v6

    .line 22
    long-to-int v1, v4

    .line 23
    iget v2, v2, Lw3;->b:I

    .line 24
    .line 25
    add-int/2addr v1, v2

    .line 26
    invoke-virtual {p1, v3, v1, v0}, Lij0;->j([BII)V

    .line 27
    .line 28
    .line 29
    sub-int/2addr p2, v0

    .line 30
    iget-wide v1, p3, Llq0;->g:J

    .line 31
    .line 32
    int-to-long v3, v0

    .line 33
    add-long/2addr v1, v3

    .line 34
    iput-wide v1, p3, Llq0;->g:J

    .line 35
    .line 36
    iget-object v0, p3, Llq0;->f:Lpd;

    .line 37
    .line 38
    iget-wide v3, v0, Lpd;->b:J

    .line 39
    .line 40
    cmp-long v1, v1, v3

    .line 41
    .line 42
    if-nez v1, :cond_0

    .line 43
    .line 44
    iget-object v0, v0, Lpd;->d:Ljava/lang/Object;

    .line 45
    .line 46
    check-cast v0, Lpd;

    .line 47
    .line 48
    iput-object v0, p3, Llq0;->f:Lpd;

    .line 49
    .line 50
    goto :goto_0

    .line 51
    :cond_1
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 52
    .line 53
    .line 54
    return-void
.end method

.method public final c(Lin;IZ)I
    .locals 7

    .line 1
    iget-object p0, p0, Lj20;->a:Llq0;

    .line 2
    .line 3
    invoke-virtual {p0, p2}, Llq0;->b(I)I

    .line 4
    .line 5
    .line 6
    move-result p2

    .line 7
    iget-object v0, p0, Llq0;->f:Lpd;

    .line 8
    .line 9
    iget-object v1, v0, Lpd;->c:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v1, Lw3;

    .line 12
    .line 13
    iget-object v2, v1, Lw3;->a:[B

    .line 14
    .line 15
    iget-wide v3, p0, Llq0;->g:J

    .line 16
    .line 17
    iget-wide v5, v0, Lpd;->a:J

    .line 18
    .line 19
    sub-long/2addr v3, v5

    .line 20
    long-to-int v0, v3

    .line 21
    iget v1, v1, Lw3;->b:I

    .line 22
    .line 23
    add-int/2addr v0, v1

    .line 24
    invoke-virtual {p1, v2, v0, p2}, Lin;->read([BII)I

    .line 25
    .line 26
    .line 27
    move-result p1

    .line 28
    const/4 p2, -0x1

    .line 29
    if-ne p1, p2, :cond_1

    .line 30
    .line 31
    if-eqz p3, :cond_0

    .line 32
    .line 33
    return p2

    .line 34
    :cond_0
    invoke-static {}, Lw9;->a()V

    .line 35
    .line 36
    .line 37
    const/4 p0, 0x0

    .line 38
    return p0

    .line 39
    :cond_1
    iget-wide p2, p0, Llq0;->g:J

    .line 40
    .line 41
    int-to-long v0, p1

    .line 42
    add-long/2addr p2, v0

    .line 43
    iput-wide p2, p0, Llq0;->g:J

    .line 44
    .line 45
    iget-object v0, p0, Llq0;->f:Lpd;

    .line 46
    .line 47
    iget-wide v1, v0, Lpd;->b:J

    .line 48
    .line 49
    cmp-long p2, p2, v1

    .line 50
    .line 51
    if-nez p2, :cond_2

    .line 52
    .line 53
    iget-object p2, v0, Lpd;->d:Ljava/lang/Object;

    .line 54
    .line 55
    check-cast p2, Lpd;

    .line 56
    .line 57
    iput-object p2, p0, Llq0;->f:Lpd;

    .line 58
    .line 59
    :cond_2
    return p1
.end method

.method public final d(Llw;)V
    .locals 11

    .line 1
    iget-object v0, p0, Lj20;->L:Lgq;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    iget-object v0, p1, Llw;->s:Lgq;

    .line 7
    .line 8
    :goto_0
    if-eqz v0, :cond_1

    .line 9
    .line 10
    iget-object v1, p0, Lj20;->K:Ljava/util/Map;

    .line 11
    .line 12
    iget-object v2, v0, Lgq;->k:Ljava/lang/String;

    .line 13
    .line 14
    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    check-cast v1, Lgq;

    .line 19
    .line 20
    if-eqz v1, :cond_1

    .line 21
    .line 22
    move-object v0, v1

    .line 23
    :cond_1
    iget-object v1, p1, Llw;->l:Ldf0;

    .line 24
    .line 25
    const/4 v2, -0x1

    .line 26
    const/4 v3, 0x1

    .line 27
    const/4 v4, 0x0

    .line 28
    const/4 v5, 0x0

    .line 29
    if-nez v1, :cond_2

    .line 30
    .line 31
    :goto_1
    move-object v1, v5

    .line 32
    goto :goto_6

    .line 33
    :cond_2
    iget-object v6, v1, Ldf0;->a:[Lcf0;

    .line 34
    .line 35
    array-length v7, v6

    .line 36
    move v8, v4

    .line 37
    :goto_2
    if-ge v8, v7, :cond_4

    .line 38
    .line 39
    aget-object v9, v6, v8

    .line 40
    .line 41
    instance-of v10, v9, Lhl0;

    .line 42
    .line 43
    if-eqz v10, :cond_3

    .line 44
    .line 45
    check-cast v9, Lhl0;

    .line 46
    .line 47
    const-string v10, "com.apple.streaming.transportStreamTimestamp"

    .line 48
    .line 49
    iget-object v9, v9, Lhl0;->b:Ljava/lang/String;

    .line 50
    .line 51
    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 52
    .line 53
    .line 54
    move-result v9

    .line 55
    if-eqz v9, :cond_3

    .line 56
    .line 57
    goto :goto_3

    .line 58
    :cond_3
    add-int/lit8 v8, v8, 0x1

    .line 59
    .line 60
    goto :goto_2

    .line 61
    :cond_4
    move v8, v2

    .line 62
    :goto_3
    if-ne v8, v2, :cond_5

    .line 63
    .line 64
    goto :goto_6

    .line 65
    :cond_5
    if-ne v7, v3, :cond_6

    .line 66
    .line 67
    goto :goto_1

    .line 68
    :cond_6
    add-int/lit8 v1, v7, -0x1

    .line 69
    .line 70
    new-array v1, v1, [Lcf0;

    .line 71
    .line 72
    move v5, v4

    .line 73
    :goto_4
    if-ge v5, v7, :cond_9

    .line 74
    .line 75
    if-eq v5, v8, :cond_8

    .line 76
    .line 77
    if-ge v5, v8, :cond_7

    .line 78
    .line 79
    move v9, v5

    .line 80
    goto :goto_5

    .line 81
    :cond_7
    add-int/lit8 v9, v5, -0x1

    .line 82
    .line 83
    :goto_5
    aget-object v10, v6, v5

    .line 84
    .line 85
    aput-object v10, v1, v9

    .line 86
    .line 87
    :cond_8
    add-int/lit8 v5, v5, 0x1

    .line 88
    .line 89
    goto :goto_4

    .line 90
    :cond_9
    new-instance v5, Ldf0;

    .line 91
    .line 92
    invoke-direct {v5, v1}, Ldf0;-><init>([Lcf0;)V

    .line 93
    .line 94
    .line 95
    goto :goto_1

    .line 96
    :goto_6
    iget-object v5, p1, Llw;->s:Lgq;

    .line 97
    .line 98
    if-ne v0, v5, :cond_b

    .line 99
    .line 100
    iget-object v5, p1, Llw;->l:Ldf0;

    .line 101
    .line 102
    if-eq v1, v5, :cond_a

    .line 103
    .line 104
    goto :goto_7

    .line 105
    :cond_a
    move-object v0, p1

    .line 106
    goto :goto_8

    .line 107
    :cond_b
    :goto_7
    invoke-virtual {p1}, Llw;->a()Lkw;

    .line 108
    .line 109
    .line 110
    move-result-object v5

    .line 111
    iput-object v0, v5, Lkw;->r:Lgq;

    .line 112
    .line 113
    iput-object v1, v5, Lkw;->k:Ldf0;

    .line 114
    .line 115
    new-instance v0, Llw;

    .line 116
    .line 117
    invoke-direct {v0, v5}, Llw;-><init>(Lkw;)V

    .line 118
    .line 119
    .line 120
    :goto_8
    iget-wide v5, v0, Llw;->t:J

    .line 121
    .line 122
    iget-wide v7, p0, Lj20;->I:J

    .line 123
    .line 124
    const-wide/16 v9, 0x0

    .line 125
    .line 126
    cmp-long v1, v7, v9

    .line 127
    .line 128
    if-eqz v1, :cond_c

    .line 129
    .line 130
    const-wide v7, 0x7fffffffffffffffL

    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    cmp-long v1, v5, v7

    .line 136
    .line 137
    if-eqz v1, :cond_c

    .line 138
    .line 139
    invoke-virtual {v0}, Llw;->a()Lkw;

    .line 140
    .line 141
    .line 142
    move-result-object v0

    .line 143
    iget-wide v7, p0, Lj20;->I:J

    .line 144
    .line 145
    add-long/2addr v5, v7

    .line 146
    iput-wide v5, v0, Lkw;->s:J

    .line 147
    .line 148
    new-instance v1, Llw;

    .line 149
    .line 150
    invoke-direct {v1, v0}, Llw;-><init>(Lkw;)V

    .line 151
    .line 152
    .line 153
    move-object v0, v1

    .line 154
    :cond_c
    iput-boolean v4, p0, Lj20;->C:Z

    .line 155
    .line 156
    iput-object p1, p0, Lj20;->D:Llw;

    .line 157
    .line 158
    monitor-enter p0

    .line 159
    :try_start_0
    iput-boolean v4, p0, Lj20;->B:Z

    .line 160
    .line 161
    iget-object p1, p0, Lj20;->E:Llw;

    .line 162
    .line 163
    invoke-virtual {v0, p1}, Llw;->equals(Ljava/lang/Object;)Z

    .line 164
    .line 165
    .line 166
    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 167
    if-eqz p1, :cond_d

    .line 168
    .line 169
    monitor-exit p0

    .line 170
    move v3, v4

    .line 171
    goto/16 :goto_f

    .line 172
    .line 173
    :cond_d
    :try_start_1
    iget-object p1, p0, Lj20;->c:La0;

    .line 174
    .line 175
    iget-object p1, p1, La0;->j:Ljava/lang/Object;

    .line 176
    .line 177
    check-cast p1, Landroid/util/SparseArray;

    .line 178
    .line 179
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    .line 180
    .line 181
    .line 182
    move-result p1

    .line 183
    if-nez p1, :cond_e

    .line 184
    .line 185
    move p1, v3

    .line 186
    goto :goto_9

    .line 187
    :cond_e
    move p1, v4

    .line 188
    :goto_9
    if-nez p1, :cond_f

    .line 189
    .line 190
    iget-object p1, p0, Lj20;->c:La0;

    .line 191
    .line 192
    iget-object p1, p1, La0;->j:Ljava/lang/Object;

    .line 193
    .line 194
    check-cast p1, Landroid/util/SparseArray;

    .line 195
    .line 196
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    .line 197
    .line 198
    .line 199
    move-result v1

    .line 200
    sub-int/2addr v1, v3

    .line 201
    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 202
    .line 203
    .line 204
    move-result-object p1

    .line 205
    check-cast p1, Lnq0;

    .line 206
    .line 207
    iget-object p1, p1, Lnq0;->a:Llw;

    .line 208
    .line 209
    invoke-virtual {p1, v0}, Llw;->equals(Ljava/lang/Object;)Z

    .line 210
    .line 211
    .line 212
    move-result p1

    .line 213
    if-eqz p1, :cond_f

    .line 214
    .line 215
    iget-object p1, p0, Lj20;->c:La0;

    .line 216
    .line 217
    iget-object p1, p1, La0;->j:Ljava/lang/Object;

    .line 218
    .line 219
    check-cast p1, Landroid/util/SparseArray;

    .line 220
    .line 221
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    .line 222
    .line 223
    .line 224
    move-result v0

    .line 225
    sub-int/2addr v0, v3

    .line 226
    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 227
    .line 228
    .line 229
    move-result-object p1

    .line 230
    check-cast p1, Lnq0;

    .line 231
    .line 232
    iget-object p1, p1, Lnq0;->a:Llw;

    .line 233
    .line 234
    iput-object p1, p0, Lj20;->E:Llw;

    .line 235
    .line 236
    goto :goto_a

    .line 237
    :catchall_0
    move-exception p1

    .line 238
    goto/16 :goto_10

    .line 239
    .line 240
    :cond_f
    iput-object v0, p0, Lj20;->E:Llw;

    .line 241
    .line 242
    :goto_a
    iget-boolean p1, p0, Lj20;->G:Z

    .line 243
    .line 244
    iget-object v0, p0, Lj20;->E:Llw;

    .line 245
    .line 246
    iget-object v1, v0, Llw;->o:Ljava/lang/String;

    .line 247
    .line 248
    iget-object v0, v0, Llw;->k:Ljava/lang/String;

    .line 249
    .line 250
    invoke-static {v1}, Lnf0;->g(Ljava/lang/String;)I

    .line 251
    .line 252
    .line 253
    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 254
    if-ne v5, v3, :cond_29

    .line 255
    .line 256
    if-nez v1, :cond_11

    .line 257
    .line 258
    :cond_10
    :goto_b
    move v0, v4

    .line 259
    goto/16 :goto_d

    .line 260
    .line 261
    :cond_11
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    .line 262
    .line 263
    .line 264
    move-result v5

    .line 265
    const/16 v6, 0x10

    .line 266
    .line 267
    sparse-switch v5, :sswitch_data_0

    .line 268
    .line 269
    .line 270
    goto/16 :goto_c

    .line 271
    .line 272
    :sswitch_0
    const-string v5, "audio/g711-mlaw"

    .line 273
    .line 274
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 275
    .line 276
    .line 277
    move-result v1

    .line 278
    if-nez v1, :cond_12

    .line 279
    .line 280
    goto/16 :goto_c

    .line 281
    .line 282
    :cond_12
    const/16 v2, 0x14

    .line 283
    .line 284
    goto/16 :goto_c

    .line 285
    .line 286
    :sswitch_1
    const-string v5, "audio/g711-alaw"

    .line 287
    .line 288
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 289
    .line 290
    .line 291
    move-result v1

    .line 292
    if-nez v1, :cond_13

    .line 293
    .line 294
    goto/16 :goto_c

    .line 295
    .line 296
    :cond_13
    const/16 v2, 0x13

    .line 297
    .line 298
    goto/16 :goto_c

    .line 299
    .line 300
    :sswitch_2
    const-string v5, "application/x-scte35"

    .line 301
    .line 302
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 303
    .line 304
    .line 305
    move-result v1

    .line 306
    if-nez v1, :cond_14

    .line 307
    .line 308
    goto/16 :goto_c

    .line 309
    .line 310
    :cond_14
    const/16 v2, 0x12

    .line 311
    .line 312
    goto/16 :goto_c

    .line 313
    .line 314
    :sswitch_3
    const-string v5, "audio/mpeg"

    .line 315
    .line 316
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 317
    .line 318
    .line 319
    move-result v1

    .line 320
    if-nez v1, :cond_15

    .line 321
    .line 322
    goto/16 :goto_c

    .line 323
    .line 324
    :cond_15
    const/16 v2, 0x11

    .line 325
    .line 326
    goto/16 :goto_c

    .line 327
    .line 328
    :sswitch_4
    const-string v5, "audio/flac"

    .line 329
    .line 330
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 331
    .line 332
    .line 333
    move-result v1

    .line 334
    if-nez v1, :cond_16

    .line 335
    .line 336
    goto/16 :goto_c

    .line 337
    .line 338
    :cond_16
    move v2, v6

    .line 339
    goto/16 :goto_c

    .line 340
    .line 341
    :sswitch_5
    const-string v5, "audio/eac3"

    .line 342
    .line 343
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 344
    .line 345
    .line 346
    move-result v1

    .line 347
    if-nez v1, :cond_17

    .line 348
    .line 349
    goto/16 :goto_c

    .line 350
    .line 351
    :cond_17
    const/16 v2, 0xf

    .line 352
    .line 353
    goto/16 :goto_c

    .line 354
    .line 355
    :sswitch_6
    const-string v5, "video/apv"

    .line 356
    .line 357
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 358
    .line 359
    .line 360
    move-result v1

    .line 361
    if-nez v1, :cond_18

    .line 362
    .line 363
    goto/16 :goto_c

    .line 364
    .line 365
    :cond_18
    const/16 v2, 0xe

    .line 366
    .line 367
    goto/16 :goto_c

    .line 368
    .line 369
    :sswitch_7
    const-string v5, "application/x-emsg"

    .line 370
    .line 371
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 372
    .line 373
    .line 374
    move-result v1

    .line 375
    if-nez v1, :cond_19

    .line 376
    .line 377
    goto/16 :goto_c

    .line 378
    .line 379
    :cond_19
    const/16 v2, 0xd

    .line 380
    .line 381
    goto/16 :goto_c

    .line 382
    .line 383
    :sswitch_8
    const-string v5, "application/x-itut-t35"

    .line 384
    .line 385
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 386
    .line 387
    .line 388
    move-result v1

    .line 389
    if-nez v1, :cond_1a

    .line 390
    .line 391
    goto/16 :goto_c

    .line 392
    .line 393
    :cond_1a
    const/16 v2, 0xc

    .line 394
    .line 395
    goto/16 :goto_c

    .line 396
    .line 397
    :sswitch_9
    const-string v5, "application/x-media3-cues"

    .line 398
    .line 399
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 400
    .line 401
    .line 402
    move-result v1

    .line 403
    if-nez v1, :cond_1b

    .line 404
    .line 405
    goto/16 :goto_c

    .line 406
    .line 407
    :cond_1b
    const/16 v2, 0xb

    .line 408
    .line 409
    goto/16 :goto_c

    .line 410
    .line 411
    :sswitch_a
    const-string v5, "audio/raw"

    .line 412
    .line 413
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 414
    .line 415
    .line 416
    move-result v1

    .line 417
    if-nez v1, :cond_1c

    .line 418
    .line 419
    goto/16 :goto_c

    .line 420
    .line 421
    :cond_1c
    const/16 v2, 0xa

    .line 422
    .line 423
    goto/16 :goto_c

    .line 424
    .line 425
    :sswitch_b
    const-string v5, "audio/ac3"

    .line 426
    .line 427
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 428
    .line 429
    .line 430
    move-result v1

    .line 431
    if-nez v1, :cond_1d

    .line 432
    .line 433
    goto/16 :goto_c

    .line 434
    .line 435
    :cond_1d
    const/16 v2, 0x9

    .line 436
    .line 437
    goto/16 :goto_c

    .line 438
    .line 439
    :sswitch_c
    const-string v5, "application/meta"

    .line 440
    .line 441
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 442
    .line 443
    .line 444
    move-result v1

    .line 445
    if-nez v1, :cond_1e

    .line 446
    .line 447
    goto/16 :goto_c

    .line 448
    .line 449
    :cond_1e
    const/16 v2, 0x8

    .line 450
    .line 451
    goto/16 :goto_c

    .line 452
    .line 453
    :sswitch_d
    const-string v5, "audio/mp4a-latm"

    .line 454
    .line 455
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 456
    .line 457
    .line 458
    move-result v1

    .line 459
    if-nez v1, :cond_1f

    .line 460
    .line 461
    goto :goto_c

    .line 462
    :cond_1f
    const/4 v2, 0x7

    .line 463
    goto :goto_c

    .line 464
    :sswitch_e
    const-string v5, "audio/mpeg-L2"

    .line 465
    .line 466
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 467
    .line 468
    .line 469
    move-result v1

    .line 470
    if-nez v1, :cond_20

    .line 471
    .line 472
    goto :goto_c

    .line 473
    :cond_20
    const/4 v2, 0x6

    .line 474
    goto :goto_c

    .line 475
    :sswitch_f
    const-string v5, "audio/mpeg-L1"

    .line 476
    .line 477
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 478
    .line 479
    .line 480
    move-result v1

    .line 481
    if-nez v1, :cond_21

    .line 482
    .line 483
    goto :goto_c

    .line 484
    :cond_21
    const/4 v2, 0x5

    .line 485
    goto :goto_c

    .line 486
    :sswitch_10
    const-string v5, "application/id3"

    .line 487
    .line 488
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 489
    .line 490
    .line 491
    move-result v1

    .line 492
    if-nez v1, :cond_22

    .line 493
    .line 494
    goto :goto_c

    .line 495
    :cond_22
    const/4 v2, 0x4

    .line 496
    goto :goto_c

    .line 497
    :sswitch_11
    const-string v5, "application/x-camera-motion"

    .line 498
    .line 499
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 500
    .line 501
    .line 502
    move-result v1

    .line 503
    if-nez v1, :cond_23

    .line 504
    .line 505
    goto :goto_c

    .line 506
    :cond_23
    const/4 v2, 0x3

    .line 507
    goto :goto_c

    .line 508
    :sswitch_12
    const-string v5, "application/x-icy"

    .line 509
    .line 510
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 511
    .line 512
    .line 513
    move-result v1

    .line 514
    if-nez v1, :cond_24

    .line 515
    .line 516
    goto :goto_c

    .line 517
    :cond_24
    const/4 v2, 0x2

    .line 518
    goto :goto_c

    .line 519
    :sswitch_13
    const-string v5, "application/vnd.dvb.ait"

    .line 520
    .line 521
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 522
    .line 523
    .line 524
    move-result v1

    .line 525
    if-nez v1, :cond_25

    .line 526
    .line 527
    goto :goto_c

    .line 528
    :cond_25
    move v2, v3

    .line 529
    goto :goto_c

    .line 530
    :sswitch_14
    const-string v5, "audio/eac3-joc"

    .line 531
    .line 532
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 533
    .line 534
    .line 535
    move-result v1

    .line 536
    if-nez v1, :cond_26

    .line 537
    .line 538
    goto :goto_c

    .line 539
    :cond_26
    move v2, v4

    .line 540
    :goto_c
    packed-switch v2, :pswitch_data_0

    .line 541
    .line 542
    .line 543
    goto/16 :goto_b

    .line 544
    .line 545
    :pswitch_0
    if-nez v0, :cond_27

    .line 546
    .line 547
    goto/16 :goto_b

    .line 548
    .line 549
    :cond_27
    :try_start_2
    invoke-static {v0}, Lnf0;->e(Ljava/lang/String;)Lfd0;

    .line 550
    .line 551
    .line 552
    move-result-object v0

    .line 553
    if-nez v0, :cond_28

    .line 554
    .line 555
    goto/16 :goto_b

    .line 556
    .line 557
    :cond_28
    invoke-virtual {v0}, Lfd0;->a()I

    .line 558
    .line 559
    .line 560
    move-result v0

    .line 561
    if-eqz v0, :cond_10

    .line 562
    .line 563
    if-eq v0, v6, :cond_10

    .line 564
    .line 565
    :pswitch_1
    move v0, v3

    .line 566
    :goto_d
    if-eqz v0, :cond_29

    .line 567
    .line 568
    move v0, v3

    .line 569
    goto :goto_e

    .line 570
    :cond_29
    move v0, v4

    .line 571
    :goto_e
    and-int/2addr p1, v0

    .line 572
    iput-boolean p1, p0, Lj20;->G:Z

    .line 573
    .line 574
    iput-boolean v4, p0, Lj20;->H:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 575
    .line 576
    monitor-exit p0

    .line 577
    :goto_f
    iget-object p0, p0, Lj20;->f:Lk20;

    .line 578
    .line 579
    if-eqz p0, :cond_2a

    .line 580
    .line 581
    if-eqz v3, :cond_2a

    .line 582
    .line 583
    iget-object p1, p0, Lk20;->z:Landroid/os/Handler;

    .line 584
    .line 585
    iget-object p0, p0, Lk20;->x:Lh20;

    .line 586
    .line 587
    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 588
    .line 589
    .line 590
    :cond_2a
    return-void

    .line 591
    :goto_10
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 592
    throw p1

    .line 593
    :sswitch_data_0
    .sparse-switch
        -0x7e929daa -> :sswitch_14
        -0x50bb4913 -> :sswitch_13
        -0x505c61b5 -> :sswitch_12
        -0x4b671bf6 -> :sswitch_11
        -0x4a682ec7 -> :sswitch_10
        -0x19cc928c -> :sswitch_f
        -0x19cc928b -> :sswitch_e
        -0x3313c2e -> :sswitch_d
        -0x29bcc9c -> :sswitch_c
        0xb269698 -> :sswitch_b
        0xb26d66f -> :sswitch_a
        0x1c029e8a -> :sswitch_9
        0x3ed9fa67 -> :sswitch_8
        0x44ce7ed0 -> :sswitch_7
        0x4f623693 -> :sswitch_6
        0x59ae0c65 -> :sswitch_5
        0x59aeaa01 -> :sswitch_4
        0x59b1e81e -> :sswitch_3
        0x62816bb7 -> :sswitch_2
        0x71710385 -> :sswitch_1
        0x717677f9 -> :sswitch_0
    .end sparse-switch

    .line 594
    .line 595
    .line 596
    .line 597
    .line 598
    .line 599
    .line 600
    .line 601
    .line 602
    .line 603
    .line 604
    .line 605
    .line 606
    .line 607
    .line 608
    .line 609
    .line 610
    .line 611
    .line 612
    .line 613
    .line 614
    .line 615
    .line 616
    .line 617
    .line 618
    .line 619
    .line 620
    .line 621
    .line 622
    .line 623
    .line 624
    .line 625
    .line 626
    .line 627
    .line 628
    .line 629
    .line 630
    .line 631
    .line 632
    .line 633
    .line 634
    .line 635
    .line 636
    .line 637
    .line 638
    .line 639
    .line 640
    .line 641
    .line 642
    .line 643
    .line 644
    .line 645
    .line 646
    .line 647
    .line 648
    .line 649
    .line 650
    .line 651
    .line 652
    .line 653
    .line 654
    .line 655
    .line 656
    .line 657
    .line 658
    .line 659
    .line 660
    .line 661
    .line 662
    .line 663
    .line 664
    .line 665
    .line 666
    .line 667
    .line 668
    .line 669
    .line 670
    .line 671
    .line 672
    .line 673
    .line 674
    .line 675
    .line 676
    .line 677
    .line 678
    .line 679
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method public final e(I)J
    .locals 6

    .line 1
    iget-wide v0, p0, Lj20;->v:J

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lj20;->i(I)J

    .line 4
    .line 5
    .line 6
    move-result-wide v2

    .line 7
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    .line 8
    .line 9
    .line 10
    move-result-wide v0

    .line 11
    iput-wide v0, p0, Lj20;->v:J

    .line 12
    .line 13
    iget v0, p0, Lj20;->p:I

    .line 14
    .line 15
    sub-int/2addr v0, p1

    .line 16
    iput v0, p0, Lj20;->p:I

    .line 17
    .line 18
    iget v0, p0, Lj20;->q:I

    .line 19
    .line 20
    add-int/2addr v0, p1

    .line 21
    iput v0, p0, Lj20;->q:I

    .line 22
    .line 23
    iget v1, p0, Lj20;->r:I

    .line 24
    .line 25
    add-int/2addr v1, p1

    .line 26
    iput v1, p0, Lj20;->r:I

    .line 27
    .line 28
    iget v2, p0, Lj20;->i:I

    .line 29
    .line 30
    if-lt v1, v2, :cond_0

    .line 31
    .line 32
    sub-int/2addr v1, v2

    .line 33
    iput v1, p0, Lj20;->r:I

    .line 34
    .line 35
    :cond_0
    iget v1, p0, Lj20;->s:I

    .line 36
    .line 37
    sub-int/2addr v1, p1

    .line 38
    iput v1, p0, Lj20;->s:I

    .line 39
    .line 40
    const/4 p1, 0x0

    .line 41
    if-gez v1, :cond_1

    .line 42
    .line 43
    iput p1, p0, Lj20;->s:I

    .line 44
    .line 45
    :cond_1
    iget-object v1, p0, Lj20;->c:La0;

    .line 46
    .line 47
    iget-object v2, v1, La0;->j:Ljava/lang/Object;

    .line 48
    .line 49
    check-cast v2, Landroid/util/SparseArray;

    .line 50
    .line 51
    :goto_0
    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    .line 52
    .line 53
    .line 54
    move-result v3

    .line 55
    add-int/lit8 v3, v3, -0x1

    .line 56
    .line 57
    if-ge p1, v3, :cond_3

    .line 58
    .line 59
    add-int/lit8 v3, p1, 0x1

    .line 60
    .line 61
    invoke-virtual {v2, v3}, Landroid/util/SparseArray;->keyAt(I)I

    .line 62
    .line 63
    .line 64
    move-result v4

    .line 65
    if-lt v0, v4, :cond_3

    .line 66
    .line 67
    iget-object v4, v1, La0;->k:Ljava/lang/Object;

    .line 68
    .line 69
    check-cast v4, Lyf0;

    .line 70
    .line 71
    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object v5

    .line 75
    invoke-virtual {v4, v5}, Lyf0;->accept(Ljava/lang/Object;)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->removeAt(I)V

    .line 79
    .line 80
    .line 81
    iget p1, v1, La0;->c:I

    .line 82
    .line 83
    if-lez p1, :cond_2

    .line 84
    .line 85
    add-int/lit8 p1, p1, -0x1

    .line 86
    .line 87
    iput p1, v1, La0;->c:I

    .line 88
    .line 89
    :cond_2
    move p1, v3

    .line 90
    goto :goto_0

    .line 91
    :cond_3
    iget p1, p0, Lj20;->p:I

    .line 92
    .line 93
    if-nez p1, :cond_5

    .line 94
    .line 95
    iget p1, p0, Lj20;->r:I

    .line 96
    .line 97
    if-nez p1, :cond_4

    .line 98
    .line 99
    iget p1, p0, Lj20;->i:I

    .line 100
    .line 101
    :cond_4
    add-int/lit8 p1, p1, -0x1

    .line 102
    .line 103
    iget-object v0, p0, Lj20;->k:[J

    .line 104
    .line 105
    aget-wide v1, v0, p1

    .line 106
    .line 107
    iget-object p0, p0, Lj20;->l:[I

    .line 108
    .line 109
    aget p0, p0, p1

    .line 110
    .line 111
    int-to-long p0, p0

    .line 112
    add-long/2addr v1, p0

    .line 113
    return-wide v1

    .line 114
    :cond_5
    iget-object p1, p0, Lj20;->k:[J

    .line 115
    .line 116
    iget p0, p0, Lj20;->r:I

    .line 117
    .line 118
    aget-wide p0, p1, p0

    .line 119
    .line 120
    return-wide p0
.end method

.method public final f()V
    .locals 3

    .line 1
    iget-object v0, p0, Lj20;->a:Llq0;

    .line 2
    .line 3
    monitor-enter p0

    .line 4
    :try_start_0
    iget v1, p0, Lj20;->p:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 5
    .line 6
    if-nez v1, :cond_0

    .line 7
    .line 8
    monitor-exit p0

    .line 9
    const-wide/16 v1, -0x1

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    :try_start_1
    invoke-virtual {p0, v1}, Lj20;->e(I)J

    .line 13
    .line 14
    .line 15
    move-result-wide v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 16
    monitor-exit p0

    .line 17
    :goto_0
    invoke-virtual {v0, v1, v2}, Llq0;->a(J)V

    .line 18
    .line 19
    .line 20
    return-void

    .line 21
    :catchall_0
    move-exception v0

    .line 22
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 23
    throw v0
.end method

.method public final g(I)J
    .locals 8

    .line 1
    iget v0, p0, Lj20;->q:I

    .line 2
    .line 3
    iget v1, p0, Lj20;->p:I

    .line 4
    .line 5
    add-int/2addr v0, v1

    .line 6
    sub-int/2addr v0, p1

    .line 7
    const/4 v2, 0x0

    .line 8
    const/4 v3, 0x1

    .line 9
    if-ltz v0, :cond_0

    .line 10
    .line 11
    iget v4, p0, Lj20;->s:I

    .line 12
    .line 13
    sub-int/2addr v1, v4

    .line 14
    if-gt v0, v1, :cond_0

    .line 15
    .line 16
    move v1, v3

    .line 17
    goto :goto_0

    .line 18
    :cond_0
    move v1, v2

    .line 19
    :goto_0
    invoke-static {v1}, Lza2;->f(Z)V

    .line 20
    .line 21
    .line 22
    iget v1, p0, Lj20;->p:I

    .line 23
    .line 24
    sub-int/2addr v1, v0

    .line 25
    iput v1, p0, Lj20;->p:I

    .line 26
    .line 27
    iget-wide v4, p0, Lj20;->v:J

    .line 28
    .line 29
    invoke-virtual {p0, v1}, Lj20;->i(I)J

    .line 30
    .line 31
    .line 32
    move-result-wide v6

    .line 33
    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    .line 34
    .line 35
    .line 36
    move-result-wide v4

    .line 37
    iput-wide v4, p0, Lj20;->w:J

    .line 38
    .line 39
    if-nez v0, :cond_1

    .line 40
    .line 41
    iget-boolean v0, p0, Lj20;->z:Z

    .line 42
    .line 43
    if-eqz v0, :cond_1

    .line 44
    .line 45
    move v2, v3

    .line 46
    :cond_1
    iput-boolean v2, p0, Lj20;->z:Z

    .line 47
    .line 48
    iget v0, p0, Lj20;->x:I

    .line 49
    .line 50
    const/4 v1, -0x1

    .line 51
    if-eq v0, v1, :cond_2

    .line 52
    .line 53
    if-ge p1, v0, :cond_2

    .line 54
    .line 55
    iput v1, p0, Lj20;->x:I

    .line 56
    .line 57
    :cond_2
    iget v0, p0, Lj20;->y:I

    .line 58
    .line 59
    if-eq v0, v1, :cond_3

    .line 60
    .line 61
    if-ge p1, v0, :cond_3

    .line 62
    .line 63
    iput v1, p0, Lj20;->y:I

    .line 64
    .line 65
    :cond_3
    iget-object v0, p0, Lj20;->c:La0;

    .line 66
    .line 67
    iget-object v2, v0, La0;->j:Ljava/lang/Object;

    .line 68
    .line 69
    check-cast v2, Landroid/util/SparseArray;

    .line 70
    .line 71
    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    .line 72
    .line 73
    .line 74
    move-result v4

    .line 75
    sub-int/2addr v4, v3

    .line 76
    :goto_1
    if-ltz v4, :cond_4

    .line 77
    .line 78
    invoke-virtual {v2, v4}, Landroid/util/SparseArray;->keyAt(I)I

    .line 79
    .line 80
    .line 81
    move-result v5

    .line 82
    if-ge p1, v5, :cond_4

    .line 83
    .line 84
    iget-object v5, v0, La0;->k:Ljava/lang/Object;

    .line 85
    .line 86
    check-cast v5, Lyf0;

    .line 87
    .line 88
    invoke-virtual {v2, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 89
    .line 90
    .line 91
    move-result-object v6

    .line 92
    invoke-virtual {v5, v6}, Lyf0;->accept(Ljava/lang/Object;)V

    .line 93
    .line 94
    .line 95
    invoke-virtual {v2, v4}, Landroid/util/SparseArray;->removeAt(I)V

    .line 96
    .line 97
    .line 98
    add-int/lit8 v4, v4, -0x1

    .line 99
    .line 100
    goto :goto_1

    .line 101
    :cond_4
    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    .line 102
    .line 103
    .line 104
    move-result p1

    .line 105
    if-lez p1, :cond_5

    .line 106
    .line 107
    iget p1, v0, La0;->c:I

    .line 108
    .line 109
    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    .line 110
    .line 111
    .line 112
    move-result v1

    .line 113
    sub-int/2addr v1, v3

    .line 114
    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    .line 115
    .line 116
    .line 117
    move-result v1

    .line 118
    :cond_5
    iput v1, v0, La0;->c:I

    .line 119
    .line 120
    iget p1, p0, Lj20;->p:I

    .line 121
    .line 122
    if-eqz p1, :cond_6

    .line 123
    .line 124
    sub-int/2addr p1, v3

    .line 125
    invoke-virtual {p0, p1}, Lj20;->k(I)I

    .line 126
    .line 127
    .line 128
    move-result p1

    .line 129
    iget-object v0, p0, Lj20;->k:[J

    .line 130
    .line 131
    aget-wide v1, v0, p1

    .line 132
    .line 133
    iget-object p0, p0, Lj20;->l:[I

    .line 134
    .line 135
    aget p0, p0, p1

    .line 136
    .line 137
    int-to-long p0, p0

    .line 138
    add-long/2addr v1, p0

    .line 139
    return-wide v1

    .line 140
    :cond_6
    const-wide/16 p0, 0x0

    .line 141
    .line 142
    return-wide p0
.end method

.method public final h(IIJZ)I
    .locals 6

    .line 1
    const/4 v0, -0x1

    .line 2
    const/4 v1, 0x0

    .line 3
    move v2, v1

    .line 4
    :goto_0
    if-ge v2, p2, :cond_4

    .line 5
    .line 6
    iget-object v3, p0, Lj20;->n:[J

    .line 7
    .line 8
    aget-wide v4, v3, p1

    .line 9
    .line 10
    cmp-long v3, v4, p3

    .line 11
    .line 12
    if-gtz v3, :cond_4

    .line 13
    .line 14
    if-eqz p5, :cond_0

    .line 15
    .line 16
    iget-object v4, p0, Lj20;->m:[I

    .line 17
    .line 18
    aget v4, v4, p1

    .line 19
    .line 20
    and-int/lit8 v4, v4, 0x1

    .line 21
    .line 22
    if-eqz v4, :cond_2

    .line 23
    .line 24
    :cond_0
    if-nez v3, :cond_1

    .line 25
    .line 26
    return v2

    .line 27
    :cond_1
    move v0, v2

    .line 28
    :cond_2
    add-int/lit8 p1, p1, 0x1

    .line 29
    .line 30
    iget v3, p0, Lj20;->i:I

    .line 31
    .line 32
    if-ne p1, v3, :cond_3

    .line 33
    .line 34
    move p1, v1

    .line 35
    :cond_3
    add-int/lit8 v2, v2, 0x1

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_4
    return v0
.end method

.method public final i(I)J
    .locals 7

    .line 1
    const-wide/high16 v0, -0x8000000000000000L

    .line 2
    .line 3
    if-nez p1, :cond_0

    .line 4
    .line 5
    return-wide v0

    .line 6
    :cond_0
    add-int/lit8 v2, p1, -0x1

    .line 7
    .line 8
    invoke-virtual {p0, v2}, Lj20;->k(I)I

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    const/4 v3, 0x0

    .line 13
    :goto_0
    if-ge v3, p1, :cond_3

    .line 14
    .line 15
    iget-object v4, p0, Lj20;->n:[J

    .line 16
    .line 17
    aget-wide v5, v4, v2

    .line 18
    .line 19
    invoke-static {v0, v1, v5, v6}, Ljava/lang/Math;->max(JJ)J

    .line 20
    .line 21
    .line 22
    move-result-wide v0

    .line 23
    iget-object v4, p0, Lj20;->m:[I

    .line 24
    .line 25
    aget v4, v4, v2

    .line 26
    .line 27
    and-int/lit8 v4, v4, 0x1

    .line 28
    .line 29
    if-eqz v4, :cond_1

    .line 30
    .line 31
    return-wide v0

    .line 32
    :cond_1
    add-int/lit8 v2, v2, -0x1

    .line 33
    .line 34
    const/4 v4, -0x1

    .line 35
    if-ne v2, v4, :cond_2

    .line 36
    .line 37
    iget v2, p0, Lj20;->i:I

    .line 38
    .line 39
    add-int/lit8 v2, v2, -0x1

    .line 40
    .line 41
    :cond_2
    add-int/lit8 v3, v3, 0x1

    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_3
    return-wide v0
.end method

.method public final j()I
    .locals 1

    .line 1
    iget v0, p0, Lj20;->q:I

    .line 2
    .line 3
    iget p0, p0, Lj20;->s:I

    .line 4
    .line 5
    add-int/2addr v0, p0

    .line 6
    return v0
.end method

.method public final k(I)I
    .locals 1

    .line 1
    iget v0, p0, Lj20;->r:I

    .line 2
    .line 3
    add-int/2addr v0, p1

    .line 4
    iget p0, p0, Lj20;->i:I

    .line 5
    .line 6
    if-ge v0, p0, :cond_0

    .line 7
    .line 8
    return v0

    .line 9
    :cond_0
    sub-int/2addr v0, p0

    .line 10
    return v0
.end method

.method public final declared-synchronized l()Llw;
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lj20;->B:Z

    .line 3
    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    const/4 v0, 0x0

    .line 7
    goto :goto_0

    .line 8
    :cond_0
    iget-object v0, p0, Lj20;->E:Llw;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 9
    .line 10
    :goto_0
    monitor-exit p0

    .line 11
    return-object v0

    .line 12
    :catchall_0
    move-exception v0

    .line 13
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 14
    throw v0
.end method

.method public final m(I)Z
    .locals 2

    .line 1
    iget-object v0, p0, Lj20;->h:Ly71;

    .line 2
    .line 3
    if-eqz v0, :cond_1

    .line 4
    .line 5
    invoke-virtual {v0}, Ly71;->v()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    const/4 v1, 0x4

    .line 10
    if-eq v0, v1, :cond_1

    .line 11
    .line 12
    iget-object v0, p0, Lj20;->m:[I

    .line 13
    .line 14
    aget p1, v0, p1

    .line 15
    .line 16
    const/high16 v0, 0x40000000    # 2.0f

    .line 17
    .line 18
    and-int/2addr p1, v0

    .line 19
    if-nez p1, :cond_0

    .line 20
    .line 21
    iget-object p0, p0, Lj20;->h:Ly71;

    .line 22
    .line 23
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 24
    .line 25
    .line 26
    :cond_0
    const/4 p0, 0x0

    .line 27
    return p0

    .line 28
    :cond_1
    const/4 p0, 0x1

    .line 29
    return p0
.end method

.method public final n(Llw;Lm5;)V
    .locals 7

    .line 1
    iget-object v0, p0, Lj20;->g:Llw;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const/4 v1, 0x1

    .line 6
    goto :goto_0

    .line 7
    :cond_0
    const/4 v1, 0x0

    .line 8
    :goto_0
    const/4 v2, 0x0

    .line 9
    if-nez v0, :cond_1

    .line 10
    .line 11
    move-object v0, v2

    .line 12
    goto :goto_1

    .line 13
    :cond_1
    iget-object v0, v0, Llw;->s:Lgq;

    .line 14
    .line 15
    :goto_1
    iput-object p1, p0, Lj20;->g:Llw;

    .line 16
    .line 17
    iget-object v3, p1, Llw;->s:Lgq;

    .line 18
    .line 19
    iget-object v4, p0, Lj20;->d:Luf0;

    .line 20
    .line 21
    if-eqz v4, :cond_2

    .line 22
    .line 23
    invoke-virtual {v4, p1}, Luf0;->h(Llw;)I

    .line 24
    .line 25
    .line 26
    move-result v5

    .line 27
    invoke-virtual {p1}, Llw;->a()Lkw;

    .line 28
    .line 29
    .line 30
    move-result-object v6

    .line 31
    iput v5, v6, Lkw;->R:I

    .line 32
    .line 33
    new-instance v5, Llw;

    .line 34
    .line 35
    invoke-direct {v5, v6}, Llw;-><init>(Lkw;)V

    .line 36
    .line 37
    .line 38
    goto :goto_2

    .line 39
    :cond_2
    move-object v5, p1

    .line 40
    :goto_2
    iput-object v5, p2, Lm5;->k:Ljava/lang/Object;

    .line 41
    .line 42
    iget-object v5, p0, Lj20;->h:Ly71;

    .line 43
    .line 44
    iput-object v5, p2, Lm5;->j:Ljava/lang/Object;

    .line 45
    .line 46
    if-nez v4, :cond_3

    .line 47
    .line 48
    goto :goto_3

    .line 49
    :cond_3
    if-nez v1, :cond_4

    .line 50
    .line 51
    invoke-static {v0, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 52
    .line 53
    .line 54
    move-result v0

    .line 55
    if-eqz v0, :cond_4

    .line 56
    .line 57
    :goto_3
    return-void

    .line 58
    :cond_4
    iget-object p1, p1, Llw;->s:Lgq;

    .line 59
    .line 60
    if-nez p1, :cond_5

    .line 61
    .line 62
    goto :goto_4

    .line 63
    :cond_5
    new-instance v2, Ly71;

    .line 64
    .line 65
    new-instance p1, Lhq;

    .line 66
    .line 67
    new-instance v0, Lu01;

    .line 68
    .line 69
    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    .line 70
    .line 71
    .line 72
    const/16 v1, 0x1771

    .line 73
    .line 74
    invoke-direct {p1, v0, v1}, Lhq;-><init>(Ljava/lang/Throwable;I)V

    .line 75
    .line 76
    .line 77
    const/16 v0, 0xa

    .line 78
    .line 79
    invoke-direct {v2, p1, v0}, Ly71;-><init>(Ljava/lang/Object;I)V

    .line 80
    .line 81
    .line 82
    :goto_4
    iput-object v2, p0, Lj20;->h:Ly71;

    .line 83
    .line 84
    iput-object v2, p2, Lm5;->j:Ljava/lang/Object;

    .line 85
    .line 86
    return-void
.end method

.method public final declared-synchronized o()J
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget v0, p0, Lj20;->s:I

    .line 3
    .line 4
    invoke-virtual {p0, v0}, Lj20;->k(I)I

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    iget v1, p0, Lj20;->s:I

    .line 9
    .line 10
    iget v2, p0, Lj20;->p:I

    .line 11
    .line 12
    if-eq v1, v2, :cond_0

    .line 13
    .line 14
    const/4 v1, 0x1

    .line 15
    goto :goto_0

    .line 16
    :cond_0
    const/4 v1, 0x0

    .line 17
    :goto_0
    if-eqz v1, :cond_1

    .line 18
    .line 19
    iget-object v1, p0, Lj20;->j:[J

    .line 20
    .line 21
    aget-wide v0, v1, v0

    .line 22
    .line 23
    goto :goto_1

    .line 24
    :catchall_0
    move-exception v0

    .line 25
    goto :goto_2

    .line 26
    :cond_1
    iget-wide v0, p0, Lj20;->F:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 27
    .line 28
    :goto_1
    monitor-exit p0

    .line 29
    return-wide v0

    .line 30
    :goto_2
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 31
    throw v0
.end method

.method public final p(Z)V
    .locals 11

    .line 1
    iget-object v0, p0, Lj20;->a:Llq0;

    .line 2
    .line 3
    iget-object v1, v0, Llq0;->d:Lpd;

    .line 4
    .line 5
    iget-object v2, v1, Lpd;->c:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v2, Lw3;

    .line 8
    .line 9
    const/4 v3, 0x0

    .line 10
    if-nez v2, :cond_0

    .line 11
    .line 12
    goto :goto_1

    .line 13
    :cond_0
    iget-object v2, v0, Llq0;->a:Lv6;

    .line 14
    .line 15
    monitor-enter v2

    .line 16
    :try_start_0
    iget-object v4, v2, Lv6;->l:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast v4, Lun;

    .line 19
    .line 20
    iget-object v4, v4, Lun;->c:Llm;

    .line 21
    .line 22
    invoke-virtual {v4, v1}, Llm;->b(Lpd;)V

    .line 23
    .line 24
    .line 25
    move-object v4, v1

    .line 26
    :cond_1
    :goto_0
    if-eqz v4, :cond_3

    .line 27
    .line 28
    iget-object v5, v4, Lpd;->c:Ljava/lang/Object;

    .line 29
    .line 30
    check-cast v5, Lw3;

    .line 31
    .line 32
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v2, v5}, Lv6;->F(Lw3;)V

    .line 36
    .line 37
    .line 38
    iget-object v4, v4, Lpd;->d:Ljava/lang/Object;

    .line 39
    .line 40
    check-cast v4, Lpd;

    .line 41
    .line 42
    if-eqz v4, :cond_2

    .line 43
    .line 44
    iget-object v5, v4, Lpd;->c:Ljava/lang/Object;

    .line 45
    .line 46
    check-cast v5, Lw3;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 47
    .line 48
    if-nez v5, :cond_1

    .line 49
    .line 50
    :cond_2
    move-object v4, v3

    .line 51
    goto :goto_0

    .line 52
    :catchall_0
    move-exception p0

    .line 53
    goto/16 :goto_4

    .line 54
    .line 55
    :cond_3
    monitor-exit v2

    .line 56
    iput-object v3, v1, Lpd;->c:Ljava/lang/Object;

    .line 57
    .line 58
    iput-object v3, v1, Lpd;->d:Ljava/lang/Object;

    .line 59
    .line 60
    :goto_1
    iget-object v1, v0, Llq0;->d:Lpd;

    .line 61
    .line 62
    iget v2, v0, Llq0;->b:I

    .line 63
    .line 64
    iget-object v4, v1, Lpd;->c:Ljava/lang/Object;

    .line 65
    .line 66
    check-cast v4, Lw3;

    .line 67
    .line 68
    const/4 v5, 0x0

    .line 69
    const/4 v6, 0x1

    .line 70
    if-nez v4, :cond_4

    .line 71
    .line 72
    move v4, v6

    .line 73
    goto :goto_2

    .line 74
    :cond_4
    move v4, v5

    .line 75
    :goto_2
    invoke-static {v4}, Lza2;->p(Z)V

    .line 76
    .line 77
    .line 78
    const-wide/16 v7, 0x0

    .line 79
    .line 80
    iput-wide v7, v1, Lpd;->a:J

    .line 81
    .line 82
    int-to-long v9, v2

    .line 83
    iput-wide v9, v1, Lpd;->b:J

    .line 84
    .line 85
    iget-object v1, v0, Llq0;->d:Lpd;

    .line 86
    .line 87
    iput-object v1, v0, Llq0;->e:Lpd;

    .line 88
    .line 89
    iput-object v1, v0, Llq0;->f:Lpd;

    .line 90
    .line 91
    iput-wide v7, v0, Llq0;->g:J

    .line 92
    .line 93
    iget-object v0, v0, Llq0;->a:Lv6;

    .line 94
    .line 95
    monitor-enter v0

    .line 96
    :try_start_1
    iget-object v1, v0, Lv6;->l:Ljava/lang/Object;

    .line 97
    .line 98
    check-cast v1, Lun;

    .line 99
    .line 100
    iget-object v1, v1, Lun;->c:Llm;

    .line 101
    .line 102
    invoke-virtual {v1}, Llm;->d()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 103
    .line 104
    .line 105
    monitor-exit v0

    .line 106
    iput v5, p0, Lj20;->p:I

    .line 107
    .line 108
    iput v5, p0, Lj20;->q:I

    .line 109
    .line 110
    iput v5, p0, Lj20;->r:I

    .line 111
    .line 112
    iput v5, p0, Lj20;->s:I

    .line 113
    .line 114
    const/4 v0, -0x1

    .line 115
    iput v0, p0, Lj20;->x:I

    .line 116
    .line 117
    iput v0, p0, Lj20;->y:I

    .line 118
    .line 119
    iput-boolean v6, p0, Lj20;->A:Z

    .line 120
    .line 121
    const-wide/high16 v1, -0x8000000000000000L

    .line 122
    .line 123
    iput-wide v1, p0, Lj20;->t:J

    .line 124
    .line 125
    iput-wide v1, p0, Lj20;->v:J

    .line 126
    .line 127
    iput-wide v1, p0, Lj20;->w:J

    .line 128
    .line 129
    iput-boolean v5, p0, Lj20;->z:Z

    .line 130
    .line 131
    iget-object v1, p0, Lj20;->c:La0;

    .line 132
    .line 133
    iget-object v2, v1, La0;->j:Ljava/lang/Object;

    .line 134
    .line 135
    check-cast v2, Landroid/util/SparseArray;

    .line 136
    .line 137
    :goto_3
    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    .line 138
    .line 139
    .line 140
    move-result v4

    .line 141
    if-ge v5, v4, :cond_5

    .line 142
    .line 143
    iget-object v4, v1, La0;->k:Ljava/lang/Object;

    .line 144
    .line 145
    check-cast v4, Lyf0;

    .line 146
    .line 147
    invoke-virtual {v2, v5}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 148
    .line 149
    .line 150
    move-result-object v7

    .line 151
    invoke-virtual {v4, v7}, Lyf0;->accept(Ljava/lang/Object;)V

    .line 152
    .line 153
    .line 154
    add-int/lit8 v5, v5, 0x1

    .line 155
    .line 156
    goto :goto_3

    .line 157
    :cond_5
    iput v0, v1, La0;->c:I

    .line 158
    .line 159
    invoke-virtual {v2}, Landroid/util/SparseArray;->clear()V

    .line 160
    .line 161
    .line 162
    if-eqz p1, :cond_6

    .line 163
    .line 164
    iput-object v3, p0, Lj20;->D:Llw;

    .line 165
    .line 166
    iput-object v3, p0, Lj20;->E:Llw;

    .line 167
    .line 168
    iput-boolean v6, p0, Lj20;->B:Z

    .line 169
    .line 170
    iput-boolean v6, p0, Lj20;->G:Z

    .line 171
    .line 172
    :cond_6
    return-void

    .line 173
    :catchall_1
    move-exception p0

    .line 174
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 175
    throw p0

    .line 176
    :goto_4
    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 177
    throw p0
.end method

.method public final declared-synchronized q(JZ)Z
    .locals 11

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    monitor-enter p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 3
    const/4 v0, 0x0

    .line 4
    :try_start_1
    iput v0, p0, Lj20;->s:I

    .line 5
    .line 6
    iget-object v1, p0, Lj20;->a:Llq0;

    .line 7
    .line 8
    iget-object v2, v1, Llq0;->d:Lpd;

    .line 9
    .line 10
    iput-object v2, v1, Llq0;->e:Lpd;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    .line 11
    .line 12
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    .line 13
    :try_start_3
    invoke-virtual {p0, v0}, Lj20;->k(I)I

    .line 14
    .line 15
    .line 16
    move-result v4

    .line 17
    iget-wide v1, p0, Lj20;->u:J
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 18
    .line 19
    const-wide/high16 v5, -0x8000000000000000L

    .line 20
    .line 21
    cmp-long v3, v1, v5

    .line 22
    .line 23
    iget-wide v5, p0, Lj20;->w:J

    .line 24
    .line 25
    if-eqz v3, :cond_0

    .line 26
    .line 27
    :try_start_4
    invoke-static {v5, v6, v1, v2}, Ljava/lang/Math;->min(JJ)J

    .line 28
    .line 29
    .line 30
    move-result-wide v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 31
    goto :goto_0

    .line 32
    :catchall_0
    move-exception v0

    .line 33
    move-object p1, v0

    .line 34
    move-object v3, p0

    .line 35
    goto/16 :goto_9

    .line 36
    .line 37
    :cond_0
    :goto_0
    :try_start_5
    iget v1, p0, Lj20;->s:I

    .line 38
    .line 39
    iget v2, p0, Lj20;->p:I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 40
    .line 41
    const/4 v9, 0x1

    .line 42
    if-eq v1, v2, :cond_1

    .line 43
    .line 44
    move v3, v9

    .line 45
    goto :goto_1

    .line 46
    :cond_1
    move v3, v0

    .line 47
    :goto_1
    if-eqz v3, :cond_2

    .line 48
    .line 49
    :try_start_6
    iget-object v3, p0, Lj20;->n:[J

    .line 50
    .line 51
    aget-wide v7, v3, v4

    .line 52
    .line 53
    cmp-long v3, p1, v7

    .line 54
    .line 55
    if-ltz v3, :cond_2

    .line 56
    .line 57
    cmp-long v3, p1, v5

    .line 58
    .line 59
    if-lez v3, :cond_3

    .line 60
    .line 61
    if-nez p3, :cond_3

    .line 62
    .line 63
    :cond_2
    move-object v3, p0

    .line 64
    goto :goto_6

    .line 65
    :cond_3
    iget-boolean v3, p0, Lj20;->G:Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 66
    .line 67
    const/4 v10, -0x1

    .line 68
    if-eqz v3, :cond_8

    .line 69
    .line 70
    sub-int/2addr v2, v1

    .line 71
    move v1, v0

    .line 72
    :goto_2
    if-ge v1, v2, :cond_6

    .line 73
    .line 74
    :try_start_7
    iget-object v3, p0, Lj20;->n:[J

    .line 75
    .line 76
    aget-wide v5, v3, v4

    .line 77
    .line 78
    cmp-long v3, v5, p1

    .line 79
    .line 80
    if-ltz v3, :cond_4

    .line 81
    .line 82
    move v2, v1

    .line 83
    goto :goto_3

    .line 84
    :cond_4
    add-int/lit8 v4, v4, 0x1

    .line 85
    .line 86
    iget v3, p0, Lj20;->i:I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 87
    .line 88
    if-ne v4, v3, :cond_5

    .line 89
    .line 90
    move v4, v0

    .line 91
    :cond_5
    add-int/lit8 v1, v1, 0x1

    .line 92
    .line 93
    goto :goto_2

    .line 94
    :cond_6
    if-eqz p3, :cond_7

    .line 95
    .line 96
    goto :goto_3

    .line 97
    :cond_7
    move v2, v10

    .line 98
    :goto_3
    move-object v3, p0

    .line 99
    move-wide v6, p1

    .line 100
    goto :goto_4

    .line 101
    :cond_8
    sub-int v5, v2, v1

    .line 102
    .line 103
    const/4 v8, 0x1

    .line 104
    move-object v3, p0

    .line 105
    move-wide v6, p1

    .line 106
    :try_start_8
    invoke-virtual/range {v3 .. v8}, Lj20;->h(IIJZ)I

    .line 107
    .line 108
    .line 109
    move-result v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 110
    :goto_4
    if-ne v2, v10, :cond_9

    .line 111
    .line 112
    monitor-exit v3

    .line 113
    return v0

    .line 114
    :cond_9
    :try_start_9
    iput-wide v6, v3, Lj20;->t:J

    .line 115
    .line 116
    iget p0, v3, Lj20;->s:I

    .line 117
    .line 118
    add-int/2addr p0, v2

    .line 119
    iput p0, v3, Lj20;->s:I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 120
    .line 121
    monitor-exit v3

    .line 122
    return v9

    .line 123
    :catchall_1
    move-exception v0

    .line 124
    :goto_5
    move-object p1, v0

    .line 125
    goto :goto_9

    .line 126
    :catchall_2
    move-exception v0

    .line 127
    move-object v3, p0

    .line 128
    goto :goto_5

    .line 129
    :goto_6
    monitor-exit v3

    .line 130
    return v0

    .line 131
    :catchall_3
    move-exception v0

    .line 132
    move-object v3, p0

    .line 133
    :goto_7
    move-object p0, v0

    .line 134
    move-object p1, p0

    .line 135
    goto :goto_9

    .line 136
    :catchall_4
    move-exception v0

    .line 137
    move-object v3, p0

    .line 138
    goto :goto_7

    .line 139
    :catchall_5
    move-exception v0

    .line 140
    move-object v3, p0

    .line 141
    :goto_8
    move-object p0, v0

    .line 142
    :try_start_a
    monitor-exit v3
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    .line 143
    :try_start_b
    throw p0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    .line 144
    :catchall_6
    move-exception v0

    .line 145
    goto :goto_7

    .line 146
    :catchall_7
    move-exception v0

    .line 147
    goto :goto_8

    .line 148
    :goto_9
    :try_start_c
    monitor-exit v3
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    .line 149
    throw p1
.end method

.method public final declared-synchronized r(J)V
    .locals 5

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-wide v0, p0, Lj20;->u:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3
    .line 4
    cmp-long v0, p1, v0

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    monitor-exit p0

    .line 9
    return-void

    .line 10
    :cond_0
    :try_start_1
    iput-wide p1, p0, Lj20;->u:J

    .line 11
    .line 12
    const/4 v0, -0x1

    .line 13
    iput v0, p0, Lj20;->x:I

    .line 14
    .line 15
    iput v0, p0, Lj20;->y:I

    .line 16
    .line 17
    const-wide/high16 v1, -0x8000000000000000L

    .line 18
    .line 19
    cmp-long v1, p1, v1

    .line 20
    .line 21
    if-eqz v1, :cond_3

    .line 22
    .line 23
    iget-wide v1, p0, Lj20;->w:J

    .line 24
    .line 25
    cmp-long p1, p1, v1

    .line 26
    .line 27
    if-lez p1, :cond_1

    .line 28
    .line 29
    goto :goto_1

    .line 30
    :cond_1
    const/4 p1, 0x0

    .line 31
    :goto_0
    iget p2, p0, Lj20;->p:I

    .line 32
    .line 33
    if-ge p1, p2, :cond_3

    .line 34
    .line 35
    invoke-virtual {p0, p1}, Lj20;->k(I)I

    .line 36
    .line 37
    .line 38
    move-result p2

    .line 39
    iget v1, p0, Lj20;->q:I

    .line 40
    .line 41
    add-int/2addr v1, p1

    .line 42
    iget-object v2, p0, Lj20;->n:[J

    .line 43
    .line 44
    aget-wide v3, v2, p2

    .line 45
    .line 46
    iget-object v2, p0, Lj20;->m:[I

    .line 47
    .line 48
    aget p2, v2, p2

    .line 49
    .line 50
    invoke-virtual {p0, v3, v4, v1, p2}, Lj20;->s(JII)V

    .line 51
    .line 52
    .line 53
    iget p2, p0, Lj20;->x:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 54
    .line 55
    if-eq p2, v0, :cond_2

    .line 56
    .line 57
    goto :goto_1

    .line 58
    :cond_2
    add-int/lit8 p1, p1, 0x1

    .line 59
    .line 60
    goto :goto_0

    .line 61
    :cond_3
    :goto_1
    monitor-exit p0

    .line 62
    return-void

    .line 63
    :catchall_0
    move-exception p1

    .line 64
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 65
    throw p1
.end method

.method public final s(JII)V
    .locals 4

    .line 1
    iget-wide v0, p0, Lj20;->u:J

    .line 2
    .line 3
    const-wide/high16 v2, -0x8000000000000000L

    .line 4
    .line 5
    cmp-long v2, v0, v2

    .line 6
    .line 7
    if-nez v2, :cond_0

    .line 8
    .line 9
    goto :goto_2

    .line 10
    :cond_0
    iget v2, p0, Lj20;->x:I

    .line 11
    .line 12
    const/4 v3, -0x1

    .line 13
    if-eq v2, v3, :cond_1

    .line 14
    .line 15
    goto :goto_2

    .line 16
    :cond_1
    cmp-long p1, p1, v0

    .line 17
    .line 18
    if-gez p1, :cond_2

    .line 19
    .line 20
    iput v3, p0, Lj20;->y:I

    .line 21
    .line 22
    return-void

    .line 23
    :cond_2
    iget p1, p0, Lj20;->y:I

    .line 24
    .line 25
    if-ne p1, v3, :cond_3

    .line 26
    .line 27
    iput p3, p0, Lj20;->y:I

    .line 28
    .line 29
    :cond_3
    iget p1, p0, Lj20;->y:I

    .line 30
    .line 31
    sub-int/2addr p3, p1

    .line 32
    const/4 p2, 0x1

    .line 33
    add-int/2addr p3, p2

    .line 34
    and-int/lit8 v0, p4, 0x1

    .line 35
    .line 36
    const/4 v1, 0x0

    .line 37
    if-eqz v0, :cond_4

    .line 38
    .line 39
    move v0, p2

    .line 40
    goto :goto_0

    .line 41
    :cond_4
    move v0, v1

    .line 42
    :goto_0
    const/high16 v2, 0x20000000

    .line 43
    .line 44
    and-int/2addr p4, v2

    .line 45
    if-eqz p4, :cond_5

    .line 46
    .line 47
    move v1, p2

    .line 48
    :cond_5
    iget-object p4, p0, Lj20;->E:Llw;

    .line 49
    .line 50
    if-eqz p4, :cond_6

    .line 51
    .line 52
    iget p4, p4, Llw;->q:I

    .line 53
    .line 54
    if-eq p4, v3, :cond_6

    .line 55
    .line 56
    goto :goto_1

    .line 57
    :cond_6
    const/16 p4, 0x10

    .line 58
    .line 59
    :goto_1
    add-int/2addr p4, p2

    .line 60
    if-ge p3, p4, :cond_8

    .line 61
    .line 62
    if-nez v0, :cond_8

    .line 63
    .line 64
    if-eqz v1, :cond_7

    .line 65
    .line 66
    goto :goto_3

    .line 67
    :cond_7
    :goto_2
    return-void

    .line 68
    :cond_8
    :goto_3
    iput p1, p0, Lj20;->x:I

    .line 69
    .line 70
    iput v3, p0, Lj20;->y:I

    .line 71
    .line 72
    return-void
.end method
