.class public synthetic Liw1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lio0;


# instance fields
.field public final synthetic c:I

.field public j:Ljava/lang/Object;

.field public k:Ljava/lang/Object;

.field public l:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    const/4 v0, 0x4

    .line 2
    iput v0, p0, Liw1;->c:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 11
    .line 12
    .line 13
    iput-object v0, p0, Liw1;->j:Ljava/lang/Object;

    .line 14
    .line 15
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 16
    .line 17
    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 18
    .line 19
    .line 20
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 21
    .line 22
    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 23
    .line 24
    .line 25
    iput-object v0, p0, Liw1;->k:Ljava/lang/Object;

    .line 26
    .line 27
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 28
    .line 29
    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 30
    .line 31
    .line 32
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 33
    .line 34
    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 35
    .line 36
    .line 37
    iput-object v0, p0, Liw1;->l:Ljava/lang/Object;

    .line 38
    .line 39
    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    .line 41
    iput p1, p0, Liw1;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lhy1;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x5

    iput v0, p0, Liw1;->c:I

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Liw1;->j:Ljava/lang/Object;

    iput-object p2, p0, Liw1;->k:Ljava/lang/Object;

    new-instance v0, Lqz0;

    const/16 v1, 0x12

    invoke-direct {v0, v1, p1, p2}, Lqz0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0}, Lfi2;->a(Lwp2;)Lwp2;

    move-result-object p1

    iput-object p1, p0, Liw1;->l:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    const/16 v0, 0x8

    iput v0, p0, Liw1;->c:I

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Liw1;

    const/4 v1, 0x7

    .line 49
    invoke-direct {v0, v1}, Liw1;-><init>(I)V

    .line 50
    iput-object v0, p0, Liw1;->j:Ljava/lang/Object;

    iput-object v0, p0, Liw1;->l:Ljava/lang/Object;

    .line 51
    iput-object p1, p0, Liw1;->k:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lmq1;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    iput v0, p0, Liw1;->c:I

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    sget-object v0, Lh03;->d:Lg03;

    .line 44
    iput-object v0, p0, Liw1;->j:Ljava/lang/Object;

    new-instance v0, Lqz0;

    const/16 v1, 0xf

    invoke-direct {v0, v1, p0, p1}, Lqz0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 45
    invoke-static {v0}, Lfi2;->a(Lwp2;)Lwp2;

    move-result-object p1

    iput-object p1, p0, Liw1;->k:Ljava/lang/Object;

    new-instance p1, Lqz0;

    const/16 v0, 0xe

    invoke-direct {p1, v0, p0, p2}, Lqz0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 46
    invoke-static {p1}, Lfi2;->a(Lwp2;)Lwp2;

    move-result-object p1

    iput-object p1, p0, Liw1;->l:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lnw1;Ljava/lang/String;Lpg0;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Liw1;->c:I

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Liw1;->j:Ljava/lang/Object;

    iput-object p2, p0, Liw1;->k:Ljava/lang/Object;

    iput-object p3, p0, Liw1;->l:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a()Lae;
    .locals 17

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    iget-object v0, v1, Liw1;->k:Ljava/lang/Object;

    .line 4
    .line 5
    move-object v2, v0

    .line 6
    check-cast v2, Ljava/lang/String;

    .line 7
    .line 8
    iget-object v0, v1, Liw1;->j:Ljava/lang/Object;

    .line 9
    .line 10
    move-object v3, v0

    .line 11
    check-cast v3, Lhy1;

    .line 12
    .line 13
    iget-object v0, v3, Lhy1;->b:Landroid/content/Context;

    .line 14
    .line 15
    invoke-static {v0}, Lmx1;->c(Landroid/content/Context;)Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    const/4 v4, 0x3

    .line 20
    const/4 v5, 0x0

    .line 21
    if-nez v0, :cond_0

    .line 22
    .line 23
    invoke-static {}, Lqa2;->A()Lqa2;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    new-instance v1, Lih;

    .line 28
    .line 29
    const/16 v2, 0x11

    .line 30
    .line 31
    invoke-direct {v1, v4, v2, v5}, Lih;-><init>(IIZ)V

    .line 32
    .line 33
    .line 34
    new-instance v2, Lae;

    .line 35
    .line 36
    invoke-direct {v2, v0, v1}, Lae;-><init>(Lqa2;Lih;)V

    .line 37
    .line 38
    .line 39
    return-object v2

    .line 40
    :cond_0
    invoke-static {}, Lby1;->a()Z

    .line 41
    .line 42
    .line 43
    move-result v0

    .line 44
    if-nez v0, :cond_e

    .line 45
    .line 46
    iget-object v0, v3, Lhy1;->g:Lpb2;

    .line 47
    .line 48
    invoke-virtual {v0}, Lpb2;->b()Lx92;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    iget-object v6, v0, Lx92;->c:Lmq1;

    .line 53
    .line 54
    sget-object v7, Lq23;->m:Lq23;

    .line 55
    .line 56
    const-string v8, "#"

    .line 57
    .line 58
    invoke-virtual {v2, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 59
    .line 60
    .line 61
    move-result v8

    .line 62
    const/4 v9, 0x0

    .line 63
    if-gez v8, :cond_2

    .line 64
    .line 65
    const-string v8, "@"

    .line 66
    .line 67
    invoke-virtual {v2, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 68
    .line 69
    .line 70
    move-result v8

    .line 71
    if-nez v8, :cond_1

    .line 72
    .line 73
    move-object v8, v2

    .line 74
    goto :goto_0

    .line 75
    :cond_1
    const-string v0, "Invalid package name: "

    .line 76
    .line 77
    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v0

    .line 81
    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    .line 82
    .line 83
    .line 84
    return-object v9

    .line 85
    :cond_2
    invoke-virtual {v2, v5, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object v8

    .line 89
    :goto_0
    iget-boolean v10, v0, Lx92;->h:Z

    .line 90
    .line 91
    const/4 v11, 0x4

    .line 92
    const/4 v12, 0x5

    .line 93
    if-eqz v10, :cond_7

    .line 94
    .line 95
    iget-boolean v10, v0, Lx92;->a:Z

    .line 96
    .line 97
    if-eqz v10, :cond_6

    .line 98
    .line 99
    iget-object v10, v0, Lx92;->b:Ljava/util/List;

    .line 100
    .line 101
    invoke-interface {v10, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 102
    .line 103
    .line 104
    move-result v7

    .line 105
    if-eqz v7, :cond_6

    .line 106
    .line 107
    invoke-virtual {v6}, Lmq1;->b()I

    .line 108
    .line 109
    .line 110
    move-result v7

    .line 111
    if-eqz v7, :cond_5

    .line 112
    .line 113
    iget-object v7, v0, Lx92;->f:Ljava/util/List;

    .line 114
    .line 115
    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    .line 116
    .line 117
    .line 118
    move-result v10

    .line 119
    if-nez v10, :cond_3

    .line 120
    .line 121
    invoke-interface {v7, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 122
    .line 123
    .line 124
    move-result v7

    .line 125
    if-nez v7, :cond_3

    .line 126
    .line 127
    move v7, v12

    .line 128
    goto :goto_1

    .line 129
    :cond_3
    iget-object v7, v0, Lx92;->g:Ljava/util/List;

    .line 130
    .line 131
    invoke-interface {v7, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 132
    .line 133
    .line 134
    move-result v7

    .line 135
    if-eqz v7, :cond_4

    .line 136
    .line 137
    const/4 v7, 0x6

    .line 138
    goto :goto_1

    .line 139
    :cond_4
    move v7, v5

    .line 140
    goto :goto_1

    .line 141
    :cond_5
    move v7, v11

    .line 142
    goto :goto_1

    .line 143
    :cond_6
    move v7, v4

    .line 144
    goto :goto_1

    .line 145
    :cond_7
    const/16 v7, 0xe

    .line 146
    .line 147
    :goto_1
    const/4 v8, 0x1

    .line 148
    if-eqz v7, :cond_8

    .line 149
    .line 150
    new-instance v0, Lih;

    .line 151
    .line 152
    invoke-direct {v0, v7, v8}, Lih;-><init>(IZ)V

    .line 153
    .line 154
    .line 155
    new-instance v6, Lq32;

    .line 156
    .line 157
    invoke-direct {v6, v9, v0}, Lq32;-><init>(Lu12;Lih;)V

    .line 158
    .line 159
    .line 160
    goto/16 :goto_8

    .line 161
    .line 162
    :cond_8
    :try_start_0
    iget-object v7, v0, Lx92;->e:Ljava/lang/String;

    .line 163
    .line 164
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    .line 165
    .line 166
    .line 167
    move-result v10

    .line 168
    if-eqz v10, :cond_a

    .line 169
    .line 170
    iget-object v7, v3, Lhy1;->h:Lwp2;

    .line 171
    .line 172
    invoke-interface {v7}, Lwp2;->g()Ljava/lang/Object;

    .line 173
    .line 174
    .line 175
    move-result-object v7

    .line 176
    check-cast v7, Lip2;

    .line 177
    .line 178
    invoke-virtual {v7}, Lip2;->a()Z

    .line 179
    .line 180
    .line 181
    move-result v10

    .line 182
    if-nez v10, :cond_9

    .line 183
    .line 184
    sget-object v0, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    .line 185
    .line 186
    invoke-virtual {v3}, Lhy1;->a()Lk23;

    .line 187
    .line 188
    .line 189
    move-result-object v6

    .line 190
    const-string v7, "Unable to get GMS application info, using defaults."

    .line 191
    .line 192
    new-array v10, v5, [Ljava/lang/Object;

    .line 193
    .line 194
    invoke-static {v0, v6, v9, v7, v10}, Ldh2;->a(Ljava/util/logging/Level;Lk23;Ljava/lang/Exception;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 195
    .line 196
    .line 197
    sget-object v0, Lu12;->c:Lu12;

    .line 198
    .line 199
    new-instance v6, Lih;

    .line 200
    .line 201
    const/4 v7, 0x7

    .line 202
    invoke-direct {v6, v4, v7, v5}, Lih;-><init>(IIZ)V

    .line 203
    .line 204
    .line 205
    new-instance v7, Lq32;

    .line 206
    .line 207
    invoke-direct {v7, v0, v6}, Lq32;-><init>(Lu12;Lih;)V

    .line 208
    .line 209
    .line 210
    :goto_2
    move-object v6, v7

    .line 211
    goto/16 :goto_8

    .line 212
    .line 213
    :catch_0
    move-exception v0

    .line 214
    goto/16 :goto_7

    .line 215
    .line 216
    :cond_9
    invoke-virtual {v7}, Lip2;->b()Ljava/lang/Object;

    .line 217
    .line 218
    .line 219
    move-result-object v7

    .line 220
    check-cast v7, Landroid/content/pm/ApplicationInfo;

    .line 221
    .line 222
    iget-object v7, v7, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    .line 223
    .line 224
    :cond_a
    new-instance v10, Liw1;

    .line 225
    .line 226
    invoke-direct {v10, v6, v2}, Liw1;-><init>(Lmq1;Ljava/lang/String;)V

    .line 227
    .line 228
    .line 229
    sget-object v6, Ljava/io/File;->separator:Ljava/lang/String;

    .line 230
    .line 231
    iget-object v13, v0, Lx92;->d:Ljava/lang/String;

    .line 232
    .line 233
    invoke-virtual {v10}, Liw1;->b()Ljava/io/File;

    .line 234
    .line 235
    .line 236
    move-result-object v10

    .line 237
    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 238
    .line 239
    .line 240
    move-result-object v10

    .line 241
    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 242
    .line 243
    .line 244
    move-result-object v14

    .line 245
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    .line 246
    .line 247
    .line 248
    move-result v14

    .line 249
    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 250
    .line 251
    .line 252
    move-result-object v15

    .line 253
    invoke-virtual {v15}, Ljava/lang/String;->length()I

    .line 254
    .line 255
    .line 256
    move-result v15

    .line 257
    add-int/2addr v14, v15

    .line 258
    invoke-static {v13}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 259
    .line 260
    .line 261
    move-result-object v15

    .line 262
    invoke-virtual {v15}, Ljava/lang/String;->length()I

    .line 263
    .line 264
    .line 265
    move-result v15

    .line 266
    add-int/2addr v14, v15

    .line 267
    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 268
    .line 269
    .line 270
    move-result-object v15

    .line 271
    invoke-virtual {v15}, Ljava/lang/String;->length()I

    .line 272
    .line 273
    .line 274
    move-result v15

    .line 275
    add-int/2addr v14, v15

    .line 276
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    .line 277
    .line 278
    .line 279
    move-result v15

    .line 280
    add-int/2addr v14, v15

    .line 281
    new-instance v15, Ljava/lang/StringBuilder;

    .line 282
    .line 283
    invoke-direct {v15, v14}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 284
    .line 285
    .line 286
    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 287
    .line 288
    .line 289
    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 290
    .line 291
    .line 292
    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 293
    .line 294
    .line 295
    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 296
    .line 297
    .line 298
    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 299
    .line 300
    .line 301
    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 302
    .line 303
    .line 304
    move-result-object v6

    .line 305
    new-instance v7, Ljava/io/File;

    .line 306
    .line 307
    invoke-direct {v7, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 308
    .line 309
    .line 310
    :try_start_1
    new-instance v6, Ljava/io/FileInputStream;

    .line 311
    .line 312
    invoke-direct {v6, v7}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Llr1; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 313
    .line 314
    .line 315
    :try_start_2
    iget-object v0, v0, Lx92;->k:Lb22;

    .line 316
    .line 317
    invoke-virtual {v0}, Lb22;->s()Z

    .line 318
    .line 319
    .line 320
    move-result v0

    .line 321
    if-eqz v0, :cond_b

    .line 322
    .line 323
    invoke-virtual {v7}, Ljava/io/File;->length()J

    .line 324
    .line 325
    .line 326
    move-result-wide v13

    .line 327
    const-wide/16 v15, 0x3000

    .line 328
    .line 329
    cmp-long v0, v13, v15

    .line 330
    .line 331
    if-lez v0, :cond_b

    .line 332
    .line 333
    invoke-static {v6}, Lpq1;->h(Ljava/io/InputStream;)Lpq1;

    .line 334
    .line 335
    .line 336
    move-result-object v0

    .line 337
    invoke-static {v0, v8}, Lu12;->a(Lpq1;Z)Lu12;

    .line 338
    .line 339
    .line 340
    move-result-object v0

    .line 341
    goto :goto_3

    .line 342
    :catchall_0
    move-exception v0

    .line 343
    move-object v7, v0

    .line 344
    goto :goto_4

    .line 345
    :cond_b
    invoke-static {v6}, Lpq1;->h(Ljava/io/InputStream;)Lpq1;

    .line 346
    .line 347
    .line 348
    move-result-object v0

    .line 349
    invoke-static {v0, v5}, Lu12;->a(Lpq1;Z)Lu12;

    .line 350
    .line 351
    .line 352
    move-result-object v0

    .line 353
    :goto_3
    new-instance v7, Lih;

    .line 354
    .line 355
    const/4 v10, 0x2

    .line 356
    invoke-direct {v7, v12, v10, v5}, Lih;-><init>(IIZ)V

    .line 357
    .line 358
    .line 359
    new-instance v10, Lq32;

    .line 360
    .line 361
    invoke-direct {v10, v0, v7}, Lq32;-><init>(Lu12;Lih;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 362
    .line 363
    .line 364
    :try_start_3
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Llr1; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 365
    .line 366
    .line 367
    move-object v6, v10

    .line 368
    goto :goto_8

    .line 369
    :catch_1
    move-exception v0

    .line 370
    goto :goto_6

    .line 371
    :goto_4
    :try_start_4
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 372
    .line 373
    .line 374
    goto :goto_5

    .line 375
    :catchall_1
    move-exception v0

    .line 376
    :try_start_5
    invoke-virtual {v7, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 377
    .line 378
    .line 379
    :goto_5
    throw v7
    :try_end_5
    .catch Ljava/io/FileNotFoundException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Llr1; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    .line 380
    :goto_6
    :try_start_6
    sget-object v6, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    .line 381
    .line 382
    invoke-virtual {v3}, Lhy1;->a()Lk23;

    .line 383
    .line 384
    .line 385
    move-result-object v7

    .line 386
    const-string v10, "Failed to parse snapshot from shared storage for %s"

    .line 387
    .line 388
    filled-new-array {v2}, [Ljava/lang/Object;

    .line 389
    .line 390
    .line 391
    move-result-object v12

    .line 392
    invoke-static {v6, v7, v0, v10, v12}, Ldh2;->a(Ljava/util/logging/Level;Lk23;Ljava/lang/Exception;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 393
    .line 394
    .line 395
    new-instance v0, Lih;

    .line 396
    .line 397
    const/16 v6, 0x9

    .line 398
    .line 399
    invoke-direct {v0, v6, v5}, Lih;-><init>(IZ)V

    .line 400
    .line 401
    .line 402
    new-instance v6, Lq32;

    .line 403
    .line 404
    invoke-direct {v6, v9, v0}, Lq32;-><init>(Lu12;Lih;)V

    .line 405
    .line 406
    .line 407
    goto :goto_8

    .line 408
    :catch_2
    sget-object v0, Ljava/util/logging/Level;->INFO:Ljava/util/logging/Level;

    .line 409
    .line 410
    invoke-virtual {v3}, Lhy1;->a()Lk23;

    .line 411
    .line 412
    .line 413
    move-result-object v6

    .line 414
    const-string v7, "Shared storage file not found for %s"

    .line 415
    .line 416
    filled-new-array {v2}, [Ljava/lang/Object;

    .line 417
    .line 418
    .line 419
    move-result-object v10

    .line 420
    invoke-static {v0, v6, v9, v7, v10}, Ldh2;->a(Ljava/util/logging/Level;Lk23;Ljava/lang/Exception;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 421
    .line 422
    .line 423
    new-instance v0, Lih;

    .line 424
    .line 425
    const/16 v6, 0x8

    .line 426
    .line 427
    invoke-direct {v0, v6, v5}, Lih;-><init>(IZ)V

    .line 428
    .line 429
    .line 430
    new-instance v6, Lq32;

    .line 431
    .line 432
    invoke-direct {v6, v9, v0}, Lq32;-><init>(Lu12;Lih;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    .line 433
    .line 434
    .line 435
    goto :goto_8

    .line 436
    :goto_7
    sget-object v6, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    .line 437
    .line 438
    invoke-virtual {v3}, Lhy1;->a()Lk23;

    .line 439
    .line 440
    .line 441
    move-result-object v7

    .line 442
    filled-new-array {v2}, [Ljava/lang/Object;

    .line 443
    .line 444
    .line 445
    move-result-object v10

    .line 446
    const-string v12, "Failed to read shared file for %s"

    .line 447
    .line 448
    invoke-static {v6, v7, v0, v12, v10}, Ldh2;->a(Ljava/util/logging/Level;Lk23;Ljava/lang/Exception;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 449
    .line 450
    .line 451
    sget-object v0, Lu12;->c:Lu12;

    .line 452
    .line 453
    new-instance v6, Lih;

    .line 454
    .line 455
    const/16 v7, 0xa

    .line 456
    .line 457
    invoke-direct {v6, v4, v7, v5}, Lih;-><init>(IIZ)V

    .line 458
    .line 459
    .line 460
    new-instance v7, Lq32;

    .line 461
    .line 462
    invoke-direct {v7, v0, v6}, Lq32;-><init>(Lu12;Lih;)V

    .line 463
    .line 464
    .line 465
    goto/16 :goto_2

    .line 466
    .line 467
    :goto_8
    iget-object v0, v6, Lq32;->b:Lih;

    .line 468
    .line 469
    iget-boolean v7, v0, Lih;->b:Z

    .line 470
    .line 471
    iget-object v6, v6, Lq32;->a:Lu12;

    .line 472
    .line 473
    if-eqz v6, :cond_c

    .line 474
    .line 475
    new-instance v1, Lae;

    .line 476
    .line 477
    invoke-direct {v1, v6, v0}, Lae;-><init>(Lu12;Lih;)V

    .line 478
    .line 479
    .line 480
    return-object v1

    .line 481
    :cond_c
    :try_start_7
    iget-object v1, v1, Liw1;->l:Ljava/lang/Object;

    .line 482
    .line 483
    check-cast v1, Lwp2;

    .line 484
    .line 485
    invoke-interface {v1}, Lwp2;->g()Ljava/lang/Object;

    .line 486
    .line 487
    .line 488
    move-result-object v1

    .line 489
    check-cast v1, Ljava/lang/String;

    .line 490
    .line 491
    new-instance v6, Ljava/io/FileInputStream;

    .line 492
    .line 493
    invoke-direct {v6, v1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_3

    .line 494
    .line 495
    .line 496
    :try_start_8
    sget-object v1, Ltq1;->b:Ltq1;

    .line 497
    .line 498
    sget v1, Lt23;->a:I

    .line 499
    .line 500
    sget-object v1, Ltq1;->c:Ltq1;

    .line 501
    .line 502
    invoke-static {v6, v1}, Lqa2;->y(Ljava/io/FileInputStream;Ltq1;)Lqa2;

    .line 503
    .line 504
    .line 505
    move-result-object v1

    .line 506
    new-instance v10, Lih;

    .line 507
    .line 508
    iget v0, v0, Lih;->c:I

    .line 509
    .line 510
    invoke-direct {v10, v11, v0, v7}, Lih;-><init>(IIZ)V

    .line 511
    .line 512
    .line 513
    new-instance v0, Lae;

    .line 514
    .line 515
    invoke-direct {v0, v1, v10}, Lae;-><init>(Lqa2;Lih;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 516
    .line 517
    .line 518
    :try_start_9
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_9} :catch_3

    .line 519
    .line 520
    .line 521
    goto :goto_d

    .line 522
    :goto_9
    move-object v1, v0

    .line 523
    goto :goto_a

    .line 524
    :catchall_2
    move-exception v0

    .line 525
    goto :goto_9

    .line 526
    :goto_a
    :try_start_a
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 527
    .line 528
    .line 529
    goto :goto_b

    .line 530
    :catchall_3
    move-exception v0

    .line 531
    :try_start_b
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 532
    .line 533
    .line 534
    :goto_b
    throw v1
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_b} :catch_3

    .line 535
    :catch_3
    sget-object v0, Ljava/util/logging/Level;->INFO:Ljava/util/logging/Level;

    .line 536
    .line 537
    invoke-virtual {v3}, Lhy1;->a()Lk23;

    .line 538
    .line 539
    .line 540
    move-result-object v1

    .line 541
    filled-new-array {v2}, [Ljava/lang/Object;

    .line 542
    .line 543
    .line 544
    move-result-object v2

    .line 545
    const-string v3, "Unable to retrieve flag snapshot for %s, using defaults."

    .line 546
    .line 547
    invoke-static {v0, v1, v9, v3, v2}, Ldh2;->a(Ljava/util/logging/Level;Lk23;Ljava/lang/Exception;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 548
    .line 549
    .line 550
    if-eqz v7, :cond_d

    .line 551
    .line 552
    invoke-static {}, Lqa2;->A()Lqa2;

    .line 553
    .line 554
    .line 555
    move-result-object v0

    .line 556
    new-instance v1, Lih;

    .line 557
    .line 558
    const/16 v2, 0xb

    .line 559
    .line 560
    invoke-direct {v1, v4, v2, v8}, Lih;-><init>(IIZ)V

    .line 561
    .line 562
    .line 563
    new-instance v2, Lae;

    .line 564
    .line 565
    invoke-direct {v2, v0, v1}, Lae;-><init>(Lqa2;Lih;)V

    .line 566
    .line 567
    .line 568
    :goto_c
    move-object v0, v2

    .line 569
    goto :goto_d

    .line 570
    :cond_d
    sget-object v0, Lu12;->c:Lu12;

    .line 571
    .line 572
    new-instance v1, Lih;

    .line 573
    .line 574
    const/16 v2, 0x10

    .line 575
    .line 576
    invoke-direct {v1, v4, v2, v5}, Lih;-><init>(IIZ)V

    .line 577
    .line 578
    .line 579
    new-instance v2, Lae;

    .line 580
    .line 581
    invoke-direct {v2, v0, v1}, Lae;-><init>(Lu12;Lih;)V

    .line 582
    .line 583
    .line 584
    goto :goto_c

    .line 585
    :goto_d
    return-object v0

    .line 586
    :cond_e
    invoke-static {}, Lqa2;->A()Lqa2;

    .line 587
    .line 588
    .line 589
    move-result-object v0

    .line 590
    new-instance v1, Lih;

    .line 591
    .line 592
    const/16 v2, 0x12

    .line 593
    .line 594
    invoke-direct {v1, v4, v2, v5}, Lih;-><init>(IIZ)V

    .line 595
    .line 596
    .line 597
    new-instance v2, Lae;

    .line 598
    .line 599
    invoke-direct {v2, v0, v1}, Lae;-><init>(Lqa2;Lih;)V

    .line 600
    .line 601
    .line 602
    return-object v2
.end method

.method public accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2

    .line 1
    check-cast p2, Lyw0;

    .line 2
    .line 3
    check-cast p1, Lbx1;

    .line 4
    .line 5
    invoke-virtual {p1}, Ltc;->h()Landroid/os/IInterface;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    check-cast p1, Lzw1;

    .line 10
    .line 11
    new-instance p2, Luv1;

    .line 12
    .line 13
    iget-object v0, p0, Liw1;->j:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast v0, Lnw1;

    .line 16
    .line 17
    iget-object v1, p0, Liw1;->l:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast v1, Lpg0;

    .line 20
    .line 21
    invoke-direct {p2, v0, v1}, Luv1;-><init>(Lnw1;Lpg0;)V

    .line 22
    .line 23
    .line 24
    iget-object p0, p0, Liw1;->k:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast p0, Ljava/lang/String;

    .line 27
    .line 28
    invoke-virtual {p1}, Ll61;->l()Landroid/os/Parcel;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    invoke-virtual {v0, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    sget-object p0, Lgx1;->a:Ljava/lang/ClassLoader;

    .line 36
    .line 37
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 38
    .line 39
    .line 40
    const/16 p0, 0x1c

    .line 41
    .line 42
    invoke-virtual {p1, v0, p0}, Ll61;->N(Landroid/os/Parcel;I)V

    .line 43
    .line 44
    .line 45
    return-void
.end method

.method public b()Ljava/io/File;
    .locals 5

    .line 1
    iget-object v0, p0, Liw1;->k:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lwp2;

    .line 4
    .line 5
    new-instance v1, Ljava/io/File;

    .line 6
    .line 7
    invoke-interface {v0}, Lwp2;->g()Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    check-cast v0, Ljava/lang/String;

    .line 12
    .line 13
    iget-object p0, p0, Liw1;->l:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast p0, Lwp2;

    .line 16
    .line 17
    invoke-interface {p0}, Lwp2;->g()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    check-cast p0, Ljava/lang/String;

    .line 22
    .line 23
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 28
    .line 29
    .line 30
    move-result v2

    .line 31
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v3

    .line 35
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 36
    .line 37
    .line 38
    move-result v3

    .line 39
    add-int/lit8 v2, v2, 0x1

    .line 40
    .line 41
    add-int/2addr v2, v3

    .line 42
    new-instance v3, Ljava/lang/StringBuilder;

    .line 43
    .line 44
    add-int/lit8 v2, v2, 0x3

    .line 45
    .line 46
    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 47
    .line 48
    .line 49
    const-string v2, "/"

    .line 50
    .line 51
    const-string v4, ".pb"

    .line 52
    .line 53
    invoke-static {v3, v0, v2, p0, v4}, Lyh;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    return-object v1
.end method

.method public c(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 2

    .line 1
    new-instance v0, Liw1;

    .line 2
    .line 3
    const/4 v1, 0x7

    .line 4
    invoke-direct {v0, v1}, Liw1;-><init>(I)V

    .line 5
    .line 6
    .line 7
    iget-object v1, p0, Liw1;->l:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v1, Liw1;

    .line 10
    .line 11
    iput-object v0, v1, Liw1;->l:Ljava/lang/Object;

    .line 12
    .line 13
    iput-object v0, p0, Liw1;->l:Ljava/lang/Object;

    .line 14
    .line 15
    iput-object p1, v0, Liw1;->j:Ljava/lang/Object;

    .line 16
    .line 17
    iput-object p2, v0, Liw1;->k:Ljava/lang/Object;

    .line 18
    .line 19
    return-void
.end method

.method public d(Lmq1;Ljava/util/Set;Ljava/lang/String;)V
    .locals 9

    .line 1
    invoke-interface {p2}, Ljava/util/Set;->isEmpty()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x1

    .line 6
    const/4 v2, 0x0

    .line 7
    if-nez v0, :cond_2

    .line 8
    .line 9
    iget-object v0, p0, Liw1;->j:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 12
    .line 13
    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-nez v0, :cond_2

    .line 18
    .line 19
    sget-object v0, La72;->b:La72;

    .line 20
    .line 21
    if-nez v0, :cond_1

    .line 22
    .line 23
    const-class v0, La72;

    .line 24
    .line 25
    monitor-enter v0

    .line 26
    :try_start_0
    sget-object v3, La72;->b:La72;

    .line 27
    .line 28
    if-nez v3, :cond_0

    .line 29
    .line 30
    new-instance v3, La72;

    .line 31
    .line 32
    invoke-direct {v3, v2}, La72;-><init>(I)V

    .line 33
    .line 34
    .line 35
    sput-object v3, La72;->b:La72;

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :catchall_0
    move-exception p0

    .line 39
    goto :goto_1

    .line 40
    :cond_0
    :goto_0
    monitor-exit v0

    .line 41
    goto :goto_2

    .line 42
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 43
    throw p0

    .line 44
    :cond_1
    :goto_2
    sget-object v0, La72;->b:La72;

    .line 45
    .line 46
    new-instance v3, Llg0;

    .line 47
    .line 48
    const/16 v4, 0x12

    .line 49
    .line 50
    invoke-direct {v3, v4}, Llg0;-><init>(I)V

    .line 51
    .line 52
    .line 53
    iget-object v0, v0, La72;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 54
    .line 55
    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(ILjava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    :cond_2
    invoke-virtual {p1}, Lmq1;->m()[B

    .line 59
    .line 60
    .line 61
    move-result-object p1

    .line 62
    iget-object v0, p0, Liw1;->k:Ljava/lang/Object;

    .line 63
    .line 64
    check-cast v0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 65
    .line 66
    new-instance v3, Lf42;

    .line 67
    .line 68
    invoke-direct {v3, p1}, Lf42;-><init>([B)V

    .line 69
    .line 70
    .line 71
    invoke-virtual {v0, p3, v3}, Ljava/util/concurrent/ConcurrentHashMap;->compute(Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 75
    .line 76
    .line 77
    move-result-object p2

    .line 78
    :cond_3
    :goto_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 79
    .line 80
    .line 81
    move-result v0

    .line 82
    if-eqz v0, :cond_b

    .line 83
    .line 84
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    move-result-object v0

    .line 88
    check-cast v0, Ljava/lang/String;

    .line 89
    .line 90
    iget-object v3, p0, Liw1;->l:Ljava/lang/Object;

    .line 91
    .line 92
    check-cast v3, Ljava/util/concurrent/ConcurrentHashMap;

    .line 93
    .line 94
    new-instance v4, Ljava/util/concurrent/atomic/AtomicReference;

    .line 95
    .line 96
    new-instance v5, Ln42;

    .line 97
    .line 98
    invoke-direct {v5, p3, p1}, Ln42;-><init>(Ljava/lang/String;[B)V

    .line 99
    .line 100
    .line 101
    invoke-direct {v4, v5}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    .line 102
    .line 103
    .line 104
    invoke-virtual {v3, v0, v4}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object v0

    .line 108
    check-cast v0, Ljava/util/concurrent/atomic/AtomicReference;

    .line 109
    .line 110
    if-eqz v0, :cond_3

    .line 111
    .line 112
    :goto_4
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 113
    .line 114
    .line 115
    move-result-object v3

    .line 116
    instance-of v4, v3, Ln42;

    .line 117
    .line 118
    if-eqz v4, :cond_6

    .line 119
    .line 120
    move-object v4, v3

    .line 121
    check-cast v4, Ln42;

    .line 122
    .line 123
    iget-object v5, v4, Ln42;->c:Ljava/lang/String;

    .line 124
    .line 125
    invoke-virtual {p3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 126
    .line 127
    .line 128
    move-result v5

    .line 129
    if-eqz v5, :cond_4

    .line 130
    .line 131
    invoke-virtual {v4, p1}, Ln42;->a([B)V

    .line 132
    .line 133
    .line 134
    goto :goto_3

    .line 135
    :cond_4
    new-instance v5, Ln42;

    .line 136
    .line 137
    invoke-direct {v5, p3, p1}, Ln42;-><init>(Ljava/lang/String;[B)V

    .line 138
    .line 139
    .line 140
    iget-object v6, v4, Ln42;->c:Ljava/lang/String;

    .line 141
    .line 142
    invoke-virtual {p3, v6}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    .line 143
    .line 144
    .line 145
    move-result v6

    .line 146
    const/4 v7, 0x2

    .line 147
    if-gez v6, :cond_5

    .line 148
    .line 149
    new-array v6, v7, [Ln42;

    .line 150
    .line 151
    aput-object v5, v6, v2

    .line 152
    .line 153
    aput-object v4, v6, v1

    .line 154
    .line 155
    goto :goto_6

    .line 156
    :cond_5
    new-array v6, v7, [Ln42;

    .line 157
    .line 158
    aput-object v4, v6, v2

    .line 159
    .line 160
    aput-object v5, v6, v1

    .line 161
    .line 162
    goto :goto_6

    .line 163
    :cond_6
    move-object v4, v3

    .line 164
    check-cast v4, [Ln42;

    .line 165
    .line 166
    invoke-static {v4, p3}, Ljava/util/Arrays;->binarySearch([Ljava/lang/Object;Ljava/lang/Object;)I

    .line 167
    .line 168
    .line 169
    move-result v5

    .line 170
    if-ltz v5, :cond_7

    .line 171
    .line 172
    aget-object v0, v4, v5

    .line 173
    .line 174
    invoke-virtual {v0, p1}, Ln42;->a([B)V

    .line 175
    .line 176
    .line 177
    goto :goto_3

    .line 178
    :cond_7
    not-int v5, v5

    .line 179
    array-length v6, v4

    .line 180
    add-int/lit8 v7, v6, 0x1

    .line 181
    .line 182
    sub-int/2addr v6, v5

    .line 183
    if-nez v6, :cond_8

    .line 184
    .line 185
    invoke-static {v4, v7}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 186
    .line 187
    .line 188
    move-result-object v4

    .line 189
    check-cast v4, [Ln42;

    .line 190
    .line 191
    move-object v6, v4

    .line 192
    goto :goto_5

    .line 193
    :cond_8
    new-array v7, v7, [Ln42;

    .line 194
    .line 195
    invoke-static {v4, v2, v7, v2, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 196
    .line 197
    .line 198
    add-int/lit8 v8, v5, 0x1

    .line 199
    .line 200
    invoke-static {v4, v5, v7, v8, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 201
    .line 202
    .line 203
    move-object v6, v7

    .line 204
    :goto_5
    new-instance v4, Ln42;

    .line 205
    .line 206
    invoke-direct {v4, p3, p1}, Ln42;-><init>(Ljava/lang/String;[B)V

    .line 207
    .line 208
    .line 209
    aput-object v4, v6, v5

    .line 210
    .line 211
    :cond_9
    :goto_6
    invoke-virtual {v0, v3, v6}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 212
    .line 213
    .line 214
    move-result v4

    .line 215
    if-eqz v4, :cond_a

    .line 216
    .line 217
    goto/16 :goto_3

    .line 218
    .line 219
    :cond_a
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 220
    .line 221
    .line 222
    move-result-object v4

    .line 223
    if-eq v4, v3, :cond_9

    .line 224
    .line 225
    goto :goto_4

    .line 226
    :cond_b
    return-void
.end method

.method public e()Z
    .locals 1

    .line 1
    iget-object p0, p0, Liw1;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lhy1;

    .line 4
    .line 5
    iget-object p0, p0, Lhy1;->g:Lpb2;

    .line 6
    .line 7
    invoke-virtual {p0}, Lpb2;->d()Lj22;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-virtual {p0}, Lj22;->u()Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-eqz v0, :cond_0

    .line 16
    .line 17
    invoke-virtual {p0}, Lj22;->z()Lgr1;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    sget-object v0, Lq23;->m:Lq23;

    .line 22
    .line 23
    invoke-virtual {p0, v0}, Ljava/util/AbstractCollection;->contains(Ljava/lang/Object;)Z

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

.method public toString()Ljava/lang/String;
    .locals 4

    .line 1
    iget v0, p0, Liw1;->c:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    return-object p0

    .line 11
    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    .line 12
    .line 13
    const/16 v1, 0x20

    .line 14
    .line 15
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 16
    .line 17
    .line 18
    iget-object v1, p0, Liw1;->k:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast v1, Ljava/lang/String;

    .line 21
    .line 22
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    const/16 v1, 0x7b

    .line 26
    .line 27
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    iget-object p0, p0, Liw1;->j:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast p0, Liw1;

    .line 33
    .line 34
    iget-object p0, p0, Liw1;->l:Ljava/lang/Object;

    .line 35
    .line 36
    check-cast p0, Liw1;

    .line 37
    .line 38
    const-string v1, ""

    .line 39
    .line 40
    :goto_0
    if-eqz p0, :cond_2

    .line 41
    .line 42
    iget-object v2, p0, Liw1;->j:Ljava/lang/Object;

    .line 43
    .line 44
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    .line 46
    .line 47
    iget-object v1, p0, Liw1;->k:Ljava/lang/Object;

    .line 48
    .line 49
    check-cast v1, Ljava/lang/String;

    .line 50
    .line 51
    if-eqz v1, :cond_0

    .line 52
    .line 53
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    .line 55
    .line 56
    const/16 v1, 0x3d

    .line 57
    .line 58
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    :cond_0
    if-eqz v2, :cond_1

    .line 62
    .line 63
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 64
    .line 65
    .line 66
    move-result-object v1

    .line 67
    invoke-virtual {v1}, Ljava/lang/Class;->isArray()Z

    .line 68
    .line 69
    .line 70
    move-result v1

    .line 71
    if-eqz v1, :cond_1

    .line 72
    .line 73
    filled-new-array {v2}, [Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    move-result-object v1

    .line 77
    invoke-static {v1}, Ljava/util/Arrays;->deepToString([Ljava/lang/Object;)Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v1

    .line 81
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 82
    .line 83
    .line 84
    move-result v2

    .line 85
    add-int/lit8 v2, v2, -0x1

    .line 86
    .line 87
    const/4 v3, 0x1

    .line 88
    invoke-virtual {v0, v1, v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 89
    .line 90
    .line 91
    goto :goto_1

    .line 92
    :cond_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 93
    .line 94
    .line 95
    :goto_1
    iget-object p0, p0, Liw1;->l:Ljava/lang/Object;

    .line 96
    .line 97
    check-cast p0, Liw1;

    .line 98
    .line 99
    const-string v1, ", "

    .line 100
    .line 101
    goto :goto_0

    .line 102
    :cond_2
    const/16 p0, 0x7d

    .line 103
    .line 104
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 105
    .line 106
    .line 107
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 108
    .line 109
    .line 110
    move-result-object p0

    .line 111
    return-object p0

    .line 112
    nop

    .line 113
    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_0
    .end packed-switch
.end method
