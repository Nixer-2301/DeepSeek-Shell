.class public final synthetic La52;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lq62;


# direct methods
.method public synthetic constructor <init>(Lq62;I)V
    .locals 0

    .line 1
    iput p2, p0, La52;->c:I

    .line 2
    .line 3
    iput-object p1, p0, La52;->j:Lq62;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method private final a()V
    .locals 7

    .line 1
    iget-object p0, p0, La52;->j:Lq62;

    .line 2
    .line 3
    iget-object v0, p0, Lq62;->b:Lhy1;

    .line 4
    .line 5
    iget-object v0, v0, Lhy1;->i:Lv82;

    .line 6
    .line 7
    iget-boolean p0, p0, Lq62;->e:Z

    .line 8
    .line 9
    sget-object v1, Ln52;->a:Ln52;

    .line 10
    .line 11
    iget-object v2, v0, Lv82;->c:Lwp2;

    .line 12
    .line 13
    invoke-interface {v2}, Lwp2;->g()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    check-cast v2, Lu92;

    .line 18
    .line 19
    if-nez v2, :cond_0

    .line 20
    .line 21
    if-nez p0, :cond_0

    .line 22
    .line 23
    sget-object p0, Lc23;->j:Lc23;

    .line 24
    .line 25
    return-void

    .line 26
    :cond_0
    iget p0, v0, Lv82;->e:I

    .line 27
    .line 28
    and-int/lit8 p0, p0, 0x40

    .line 29
    .line 30
    if-nez p0, :cond_2

    .line 31
    .line 32
    iget-object p0, v0, Lv82;->f:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 33
    .line 34
    monitor-enter p0

    .line 35
    :try_start_0
    iget v3, v0, Lv82;->e:I

    .line 36
    .line 37
    and-int/lit8 v4, v3, 0x40

    .line 38
    .line 39
    if-nez v4, :cond_1

    .line 40
    .line 41
    invoke-virtual {p0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 42
    .line 43
    .line 44
    or-int/lit8 v1, v3, 0x40

    .line 45
    .line 46
    iput v1, v0, Lv82;->e:I

    .line 47
    .line 48
    goto :goto_0

    .line 49
    :catchall_0
    move-exception v0

    .line 50
    goto :goto_1

    .line 51
    :cond_1
    :goto_0
    monitor-exit p0

    .line 52
    goto :goto_2

    .line 53
    :goto_1
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 54
    throw v0

    .line 55
    :cond_2
    :goto_2
    iget-object p0, v0, Lv82;->h:Lw13;

    .line 56
    .line 57
    if-nez p0, :cond_6

    .line 58
    .line 59
    iget-object p0, v0, Lv82;->g:Ljava/lang/Object;

    .line 60
    .line 61
    monitor-enter p0

    .line 62
    :try_start_1
    iget-object v1, v0, Lv82;->h:Lw13;

    .line 63
    .line 64
    if-nez v1, :cond_5

    .line 65
    .line 66
    if-nez v2, :cond_3

    .line 67
    .line 68
    sget-object v2, Lo82;->a:Lo82;

    .line 69
    .line 70
    goto :goto_3

    .line 71
    :catchall_1
    move-exception v0

    .line 72
    goto :goto_5

    .line 73
    :cond_3
    :goto_3
    iget-object v1, v0, Lv82;->a:Landroid/content/Context;

    .line 74
    .line 75
    invoke-static {v1}, Lmx1;->c(Landroid/content/Context;)Z

    .line 76
    .line 77
    .line 78
    move-result v3

    .line 79
    if-nez v3, :cond_4

    .line 80
    .line 81
    sget-object v3, Lj3;->l:Lj3;

    .line 82
    .line 83
    iget-object v4, v0, Lv82;->b:Lwp2;

    .line 84
    .line 85
    invoke-interface {v4}, Lwp2;->g()Ljava/lang/Object;

    .line 86
    .line 87
    .line 88
    move-result-object v5

    .line 89
    check-cast v5, Ljava/util/concurrent/Executor;

    .line 90
    .line 91
    const/4 v6, 0x0

    .line 92
    invoke-static {v3, v6}, Ljava/util/concurrent/Executors;->callable(Ljava/lang/Runnable;Ljava/lang/Object;)Ljava/util/concurrent/Callable;

    .line 93
    .line 94
    .line 95
    move-result-object v3

    .line 96
    invoke-static {v1, v3, v5}, Lmx1;->b(Landroid/content/Context;Ljava/util/concurrent/Callable;Ljava/util/concurrent/Executor;)Lx03;

    .line 97
    .line 98
    .line 99
    move-result-object v1

    .line 100
    new-instance v3, Lh52;

    .line 101
    .line 102
    const/4 v5, 0x1

    .line 103
    invoke-direct {v3, v5, v0, v2}, Lh52;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 104
    .line 105
    .line 106
    invoke-interface {v4}, Lwp2;->g()Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    move-result-object v2

    .line 110
    check-cast v2, Ljava/util/concurrent/Executor;

    .line 111
    .line 112
    invoke-static {v1, v3, v2}, Lnm2;->c(Lg23;Lo13;Ljava/util/concurrent/Executor;)Lh13;

    .line 113
    .line 114
    .line 115
    move-result-object v1

    .line 116
    iput-object v1, v0, Lv82;->h:Lw13;

    .line 117
    .line 118
    goto :goto_4

    .line 119
    :cond_4
    iget-object v1, v0, Lv82;->d:Lwp2;

    .line 120
    .line 121
    invoke-interface {v1}, Lwp2;->g()Ljava/lang/Object;

    .line 122
    .line 123
    .line 124
    move-result-object v1

    .line 125
    check-cast v1, Li02;

    .line 126
    .line 127
    new-instance v3, Lqz0;

    .line 128
    .line 129
    invoke-direct {v3, v0, v2}, Lqz0;-><init>(Lv82;Lu92;)V

    .line 130
    .line 131
    .line 132
    invoke-virtual {v1, v3}, Li02;->a(Lqz0;)Lm03;

    .line 133
    .line 134
    .line 135
    move-result-object v1

    .line 136
    iput-object v1, v0, Lv82;->h:Lw13;

    .line 137
    .line 138
    :goto_4
    new-instance v2, Lua;

    .line 139
    .line 140
    const/16 v3, 0x17

    .line 141
    .line 142
    invoke-direct {v2, v1, v3}, Lua;-><init>(Ljava/lang/Object;I)V

    .line 143
    .line 144
    .line 145
    iget-object v0, v0, Lv82;->b:Lwp2;

    .line 146
    .line 147
    invoke-interface {v0}, Lwp2;->g()Ljava/lang/Object;

    .line 148
    .line 149
    .line 150
    move-result-object v0

    .line 151
    check-cast v0, Ljava/util/concurrent/Executor;

    .line 152
    .line 153
    invoke-virtual {v1, v2, v0}, Lx03;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 154
    .line 155
    .line 156
    :cond_5
    monitor-exit p0

    .line 157
    return-void

    .line 158
    :goto_5
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 159
    throw v0

    .line 160
    :cond_6
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 21

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, La52;->c:I

    .line 4
    .line 5
    const/4 v2, 0x1

    .line 6
    const/4 v3, 0x0

    .line 7
    packed-switch v1, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    iget-object v0, v0, La52;->j:Lq62;

    .line 11
    .line 12
    invoke-virtual {v0}, Lq62;->a()Lae;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    iget-object v4, v1, Lae;->b:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast v4, Ljava/lang/String;

    .line 19
    .line 20
    iget-object v5, v0, Lq62;->b:Lhy1;

    .line 21
    .line 22
    iget-object v6, v5, Lhy1;->d:Lwp2;

    .line 23
    .line 24
    iget-object v7, v5, Lhy1;->g:Lpb2;

    .line 25
    .line 26
    invoke-virtual {v7}, Lpb2;->b()Lx92;

    .line 27
    .line 28
    .line 29
    move-result-object v7

    .line 30
    iget-boolean v8, v7, Lx92;->i:Z

    .line 31
    .line 32
    iget-boolean v7, v7, Lx92;->j:Z

    .line 33
    .line 34
    if-eqz v7, :cond_3

    .line 35
    .line 36
    invoke-static {v4}, Lxh2;->a(Ljava/lang/String;)Z

    .line 37
    .line 38
    .line 39
    move-result v7

    .line 40
    if-eqz v7, :cond_0

    .line 41
    .line 42
    if-nez v8, :cond_0

    .line 43
    .line 44
    sget-object v0, Lc23;->j:Lc23;

    .line 45
    .line 46
    goto/16 :goto_1

    .line 47
    .line 48
    :cond_0
    invoke-static {}, Llz1;->t()Lzy1;

    .line 49
    .line 50
    .line 51
    move-result-object v7

    .line 52
    iget-object v9, v1, Lae;->e:Ljava/lang/Object;

    .line 53
    .line 54
    check-cast v9, Lih;

    .line 55
    .line 56
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 57
    .line 58
    .line 59
    invoke-static {}, Ljz1;->s()Lcz1;

    .line 60
    .line 61
    .line 62
    move-result-object v10

    .line 63
    iget v11, v9, Lih;->a:I

    .line 64
    .line 65
    invoke-virtual {v10}, Lar1;->a()V

    .line 66
    .line 67
    .line 68
    iget-object v12, v10, Lar1;->j:Lcr1;

    .line 69
    .line 70
    check-cast v12, Ljz1;

    .line 71
    .line 72
    invoke-virtual {v12, v11}, Ljz1;->t(I)V

    .line 73
    .line 74
    .line 75
    iget v9, v9, Lih;->c:I

    .line 76
    .line 77
    invoke-virtual {v10}, Lar1;->a()V

    .line 78
    .line 79
    .line 80
    iget-object v11, v10, Lar1;->j:Lcr1;

    .line 81
    .line 82
    check-cast v11, Ljz1;

    .line 83
    .line 84
    invoke-virtual {v11, v9}, Ljz1;->u(I)V

    .line 85
    .line 86
    .line 87
    invoke-virtual {v10}, Lar1;->c()Lcr1;

    .line 88
    .line 89
    .line 90
    move-result-object v9

    .line 91
    check-cast v9, Ljz1;

    .line 92
    .line 93
    invoke-virtual {v7}, Lar1;->a()V

    .line 94
    .line 95
    .line 96
    iget-object v10, v7, Lar1;->j:Lcr1;

    .line 97
    .line 98
    check-cast v10, Llz1;

    .line 99
    .line 100
    invoke-virtual {v10, v9}, Llz1;->v(Ljz1;)V

    .line 101
    .line 102
    .line 103
    invoke-static {v4}, Lxh2;->a(Ljava/lang/String;)Z

    .line 104
    .line 105
    .line 106
    move-result v9

    .line 107
    if-nez v9, :cond_1

    .line 108
    .line 109
    invoke-virtual {v7}, Lar1;->a()V

    .line 110
    .line 111
    .line 112
    iget-object v9, v7, Lar1;->j:Lcr1;

    .line 113
    .line 114
    check-cast v9, Llz1;

    .line 115
    .line 116
    invoke-virtual {v9, v4}, Llz1;->u(Ljava/lang/String;)V

    .line 117
    .line 118
    .line 119
    :cond_1
    if-eqz v8, :cond_2

    .line 120
    .line 121
    iget-object v4, v0, Lq62;->c:Ljava/lang/String;

    .line 122
    .line 123
    invoke-virtual {v7}, Lar1;->a()V

    .line 124
    .line 125
    .line 126
    iget-object v8, v7, Lar1;->j:Lcr1;

    .line 127
    .line 128
    check-cast v8, Llz1;

    .line 129
    .line 130
    invoke-virtual {v8, v4}, Llz1;->w(Ljava/lang/String;)V

    .line 131
    .line 132
    .line 133
    :cond_2
    invoke-interface {v6}, Lwp2;->g()Ljava/lang/Object;

    .line 134
    .line 135
    .line 136
    move-result-object v4

    .line 137
    check-cast v4, Li02;

    .line 138
    .line 139
    invoke-virtual {v7}, Lar1;->c()Lcr1;

    .line 140
    .line 141
    .line 142
    move-result-object v6

    .line 143
    check-cast v6, Llz1;

    .line 144
    .line 145
    iget-object v4, v4, Li02;->a:Lnw1;

    .line 146
    .line 147
    invoke-static {}, Lbc;->b()Lbc;

    .line 148
    .line 149
    .line 150
    move-result-object v7

    .line 151
    new-instance v8, Lup0;

    .line 152
    .line 153
    const/16 v9, 0x1d

    .line 154
    .line 155
    invoke-direct {v8, v6, v9}, Lup0;-><init>(Ljava/lang/Object;I)V

    .line 156
    .line 157
    .line 158
    iput-object v8, v7, Lbc;->d:Ljava/lang/Object;

    .line 159
    .line 160
    sget-object v8, Ltv1;->a:Lhv;

    .line 161
    .line 162
    filled-new-array {v8}, [Lhv;

    .line 163
    .line 164
    .line 165
    move-result-object v8

    .line 166
    iput-object v8, v7, Lbc;->e:Ljava/lang/Object;

    .line 167
    .line 168
    iput-boolean v3, v7, Lbc;->b:Z

    .line 169
    .line 170
    invoke-virtual {v7}, Lbc;->a()Lbc;

    .line 171
    .line 172
    .line 173
    move-result-object v7

    .line 174
    invoke-virtual {v4, v3, v7}, Lb00;->b(ILbc;)Lwz2;

    .line 175
    .line 176
    .line 177
    move-result-object v7

    .line 178
    new-instance v8, Lqz0;

    .line 179
    .line 180
    const/16 v9, 0xd

    .line 181
    .line 182
    invoke-direct {v8, v9, v4, v6}, Lqz0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 183
    .line 184
    .line 185
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 186
    .line 187
    .line 188
    new-instance v4, Lwz2;

    .line 189
    .line 190
    invoke-direct {v4}, Lwz2;-><init>()V

    .line 191
    .line 192
    .line 193
    new-instance v6, Lfz1;

    .line 194
    .line 195
    invoke-direct {v6, v8, v4, v2}, Lfz1;-><init>(Lzj;Lwz2;I)V

    .line 196
    .line 197
    .line 198
    iget-object v2, v7, Lwz2;->b:Ln7;

    .line 199
    .line 200
    invoke-virtual {v2, v6}, Ln7;->c(Ltr2;)V

    .line 201
    .line 202
    .line 203
    invoke-virtual {v7}, Lwz2;->m()V

    .line 204
    .line 205
    .line 206
    invoke-static {v4}, Li02;->b(Lwz2;)Lm03;

    .line 207
    .line 208
    .line 209
    move-result-object v2

    .line 210
    goto :goto_0

    .line 211
    :cond_3
    invoke-static {v4}, Lxh2;->a(Ljava/lang/String;)Z

    .line 212
    .line 213
    .line 214
    move-result v2

    .line 215
    if-eqz v2, :cond_4

    .line 216
    .line 217
    sget-object v0, Lc23;->j:Lc23;

    .line 218
    .line 219
    goto :goto_1

    .line 220
    :cond_4
    invoke-interface {v6}, Lwp2;->g()Ljava/lang/Object;

    .line 221
    .line 222
    .line 223
    move-result-object v2

    .line 224
    check-cast v2, Li02;

    .line 225
    .line 226
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 227
    .line 228
    .line 229
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 230
    .line 231
    .line 232
    iget-object v2, v2, Li02;->a:Lnw1;

    .line 233
    .line 234
    invoke-virtual {v2, v4}, Lnw1;->c(Ljava/lang/String;)Lwz2;

    .line 235
    .line 236
    .line 237
    move-result-object v2

    .line 238
    invoke-static {v2}, Li02;->b(Lwz2;)Lm03;

    .line 239
    .line 240
    .line 241
    move-result-object v2

    .line 242
    :goto_0
    new-instance v4, Lh52;

    .line 243
    .line 244
    invoke-direct {v4, v3, v0, v1}, Lh52;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 245
    .line 246
    .line 247
    invoke-virtual {v5}, Lhy1;->a()Lk23;

    .line 248
    .line 249
    .line 250
    move-result-object v0

    .line 251
    const-class v1, La02;

    .line 252
    .line 253
    invoke-static {v2, v1, v4, v0}, Lnm2;->b(Lg23;Ljava/lang/Class;Lo13;Ljava/util/concurrent/Executor;)Lm03;

    .line 254
    .line 255
    .line 256
    :goto_1
    return-void

    .line 257
    :pswitch_0
    invoke-direct {v0}, La52;->a()V

    .line 258
    .line 259
    .line 260
    return-void

    .line 261
    :pswitch_1
    iget-object v0, v0, La52;->j:Lq62;

    .line 262
    .line 263
    iget-object v1, v0, Lq62;->b:Lhy1;

    .line 264
    .line 265
    iget-object v4, v0, Lq62;->c:Ljava/lang/String;

    .line 266
    .line 267
    sget-object v5, Lz72;->a:Lek2;

    .line 268
    .line 269
    sget-object v5, Lbh;->k:Lbh;

    .line 270
    .line 271
    iget-object v6, v1, Lhy1;->b:Landroid/content/Context;

    .line 272
    .line 273
    sget-object v7, Lod2;->b:Landroid/accounts/Account;

    .line 274
    .line 275
    sget-object v8, Lfr2;->j:Lzq2;

    .line 276
    .line 277
    const-string v8, "initialCapacity"

    .line 278
    .line 279
    const/4 v9, 0x4

    .line 280
    invoke-static {v9, v8}, Lii2;->b(ILjava/lang/String;)V

    .line 281
    .line 282
    .line 283
    new-array v8, v9, [Ljava/lang/Object;

    .line 284
    .line 285
    invoke-virtual {v6}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 286
    .line 287
    .line 288
    move-result-object v6

    .line 289
    const-string v9, "phenotype"

    .line 290
    .line 291
    sget-object v10, Lod2;->a:Ljava/util/regex/Pattern;

    .line 292
    .line 293
    invoke-virtual {v10, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 294
    .line 295
    .line 296
    move-result-object v10

    .line 297
    invoke-virtual {v10}, Ljava/util/regex/Matcher;->matches()Z

    .line 298
    .line 299
    .line 300
    move-result v10

    .line 301
    filled-new-array {v9}, [Ljava/lang/Object;

    .line 302
    .line 303
    .line 304
    move-result-object v11

    .line 305
    const-string v12, "Module must match [a-z]+(_[a-z]+)*: %s"

    .line 306
    .line 307
    invoke-static {v10, v12, v11}, Lnh2;->a(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 308
    .line 309
    .line 310
    sget-object v10, Lod2;->c:Ljava/util/Set;

    .line 311
    .line 312
    invoke-interface {v10, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 313
    .line 314
    .line 315
    move-result v10

    .line 316
    xor-int/2addr v10, v2

    .line 317
    filled-new-array {v9}, [Ljava/lang/Object;

    .line 318
    .line 319
    .line 320
    move-result-object v9

    .line 321
    const-string v11, "Module name is reserved and cannot be used: %s"

    .line 322
    .line 323
    invoke-static {v10, v11, v9}, Lnh2;->a(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 324
    .line 325
    .line 326
    sget-object v9, Ldd2;->a:Landroid/accounts/Account;

    .line 327
    .line 328
    iget-object v9, v7, Landroid/accounts/Account;->type:Ljava/lang/String;

    .line 329
    .line 330
    const/16 v10, 0x3a

    .line 331
    .line 332
    invoke-virtual {v9, v10}, Ljava/lang/String;->indexOf(I)I

    .line 333
    .line 334
    .line 335
    move-result v9

    .line 336
    const/4 v10, -0x1

    .line 337
    if-ne v9, v10, :cond_5

    .line 338
    .line 339
    move v9, v2

    .line 340
    goto :goto_2

    .line 341
    :cond_5
    move v9, v3

    .line 342
    :goto_2
    const-string v11, "Account type contains \':\'."

    .line 343
    .line 344
    new-array v12, v3, [Ljava/lang/Object;

    .line 345
    .line 346
    invoke-static {v9, v11, v12}, Lnh2;->a(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 347
    .line 348
    .line 349
    iget-object v9, v7, Landroid/accounts/Account;->type:Ljava/lang/String;

    .line 350
    .line 351
    const/16 v11, 0x2f

    .line 352
    .line 353
    invoke-virtual {v9, v11}, Ljava/lang/String;->indexOf(I)I

    .line 354
    .line 355
    .line 356
    move-result v9

    .line 357
    if-ne v9, v10, :cond_6

    .line 358
    .line 359
    move v9, v2

    .line 360
    goto :goto_3

    .line 361
    :cond_6
    move v9, v3

    .line 362
    :goto_3
    const-string v12, "Account type contains \'/\'."

    .line 363
    .line 364
    new-array v13, v3, [Ljava/lang/Object;

    .line 365
    .line 366
    invoke-static {v9, v12, v13}, Lnh2;->a(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 367
    .line 368
    .line 369
    iget-object v9, v7, Landroid/accounts/Account;->name:Ljava/lang/String;

    .line 370
    .line 371
    invoke-virtual {v9, v11}, Ljava/lang/String;->indexOf(I)I

    .line 372
    .line 373
    .line 374
    move-result v9

    .line 375
    if-ne v9, v10, :cond_7

    .line 376
    .line 377
    move v9, v2

    .line 378
    goto :goto_4

    .line 379
    :cond_7
    move v9, v3

    .line 380
    :goto_4
    const-string v11, "Account name contains \'/\'."

    .line 381
    .line 382
    new-array v12, v3, [Ljava/lang/Object;

    .line 383
    .line 384
    invoke-static {v9, v11, v12}, Lnh2;->a(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 385
    .line 386
    .line 387
    sget-object v9, Ldd2;->a:Landroid/accounts/Account;

    .line 388
    .line 389
    invoke-virtual {v9, v7}, Landroid/accounts/Account;->equals(Ljava/lang/Object;)Z

    .line 390
    .line 391
    .line 392
    move-result v9

    .line 393
    if-eqz v9, :cond_8

    .line 394
    .line 395
    const-string v7, "shared"

    .line 396
    .line 397
    goto :goto_5

    .line 398
    :cond_8
    iget-object v9, v7, Landroid/accounts/Account;->type:Ljava/lang/String;

    .line 399
    .line 400
    iget-object v7, v7, Landroid/accounts/Account;->name:Ljava/lang/String;

    .line 401
    .line 402
    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 403
    .line 404
    .line 405
    move-result-object v11

    .line 406
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    .line 407
    .line 408
    .line 409
    move-result v11

    .line 410
    add-int/2addr v11, v2

    .line 411
    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 412
    .line 413
    .line 414
    move-result-object v12

    .line 415
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    .line 416
    .line 417
    .line 418
    move-result v12

    .line 419
    new-instance v13, Ljava/lang/StringBuilder;

    .line 420
    .line 421
    add-int/2addr v11, v12

    .line 422
    invoke-direct {v13, v11}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 423
    .line 424
    .line 425
    const-string v11, ":"

    .line 426
    .line 427
    invoke-static {v13, v9, v11, v7}, Lqt0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 428
    .line 429
    .line 430
    move-result-object v7

    .line 431
    :goto_5
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    .line 432
    .line 433
    .line 434
    move-result v9

    .line 435
    new-instance v11, Ljava/lang/StringBuilder;

    .line 436
    .line 437
    add-int/lit8 v9, v9, 0x21

    .line 438
    .line 439
    invoke-direct {v11, v9}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 440
    .line 441
    .line 442
    const-string v9, "/files/phenotype/"

    .line 443
    .line 444
    const-string v12, "/all_accounts.pb"

    .line 445
    .line 446
    invoke-static {v11, v9, v7, v12}, Lqt0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 447
    .line 448
    .line 449
    move-result-object v7

    .line 450
    invoke-static {v3, v8}, Lfr2;->m(I[Ljava/lang/Object;)Lxs2;

    .line 451
    .line 452
    .line 453
    move-result-object v8

    .line 454
    invoke-static {v8}, Lbf2;->a(Lxs2;)Ljava/lang/String;

    .line 455
    .line 456
    .line 457
    move-result-object v8

    .line 458
    new-instance v9, Landroid/net/Uri$Builder;

    .line 459
    .line 460
    invoke-direct {v9}, Landroid/net/Uri$Builder;-><init>()V

    .line 461
    .line 462
    .line 463
    const-string v11, "android"

    .line 464
    .line 465
    invoke-virtual {v9, v11}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 466
    .line 467
    .line 468
    move-result-object v9

    .line 469
    invoke-virtual {v9, v6}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 470
    .line 471
    .line 472
    move-result-object v6

    .line 473
    invoke-virtual {v6, v7}, Landroid/net/Uri$Builder;->path(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 474
    .line 475
    .line 476
    move-result-object v6

    .line 477
    invoke-virtual {v6, v8}, Landroid/net/Uri$Builder;->encodedFragment(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 478
    .line 479
    .line 480
    move-result-object v6

    .line 481
    invoke-virtual {v6}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    .line 482
    .line 483
    .line 484
    move-result-object v6

    .line 485
    if-eqz v6, :cond_1c

    .line 486
    .line 487
    invoke-static {}, Lo32;->t()Lo32;

    .line 488
    .line 489
    .line 490
    move-result-object v7

    .line 491
    if-eqz v7, :cond_1b

    .line 492
    .line 493
    sget-object v8, Lz72;->a:Lek2;

    .line 494
    .line 495
    new-instance v9, Lmp2;

    .line 496
    .line 497
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 498
    .line 499
    .line 500
    invoke-direct {v9, v8}, Lmp2;-><init>(Ljava/lang/Object;)V

    .line 501
    .line 502
    .line 503
    sget-object v8, Lxs2;->m:Lxs2;

    .line 504
    .line 505
    new-instance v11, Lcg2;

    .line 506
    .line 507
    invoke-direct {v11, v6, v7, v9, v8}, Lcg2;-><init>(Landroid/net/Uri;Lo32;Lmp2;Lfr2;)V

    .line 508
    .line 509
    .line 510
    sget-object v12, Lz72;->c:Lbo;

    .line 511
    .line 512
    if-nez v12, :cond_a

    .line 513
    .line 514
    sget-object v13, Lz72;->b:Ljava/lang/Object;

    .line 515
    .line 516
    monitor-enter v13

    .line 517
    :try_start_0
    sget-object v12, Lz72;->c:Lbo;

    .line 518
    .line 519
    if-nez v12, :cond_9

    .line 520
    .line 521
    new-instance v12, Ljava/util/HashMap;

    .line 522
    .line 523
    invoke-direct {v12}, Ljava/util/HashMap;-><init>()V

    .line 524
    .line 525
    .line 526
    invoke-virtual {v1}, Lhy1;->a()Lk23;

    .line 527
    .line 528
    .line 529
    move-result-object v14

    .line 530
    iget-object v15, v1, Lhy1;->f:Lwp2;

    .line 531
    .line 532
    invoke-interface {v15}, Lwp2;->g()Ljava/lang/Object;

    .line 533
    .line 534
    .line 535
    move-result-object v15

    .line 536
    check-cast v15, Lbd2;

    .line 537
    .line 538
    move/from16 v19, v2

    .line 539
    .line 540
    sget-object v2, Lsh2;->a:Lsh2;

    .line 541
    .line 542
    const-string v3, "singleproc"

    .line 543
    .line 544
    invoke-virtual {v12, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 545
    .line 546
    .line 547
    move-result v16

    .line 548
    xor-int/lit8 v10, v16, 0x1

    .line 549
    .line 550
    move-object/from16 v20, v1

    .line 551
    .line 552
    const-string v1, "There is already a factory registered for the ID %s"

    .line 553
    .line 554
    invoke-static {v10, v1, v3}, Lai2;->b(ZLjava/lang/String;Ljava/lang/Object;)V

    .line 555
    .line 556
    .line 557
    invoke-virtual {v12, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 558
    .line 559
    .line 560
    new-instance v1, Lbo;

    .line 561
    .line 562
    invoke-direct {v1, v14, v15, v12}, Lbo;-><init>(Lk23;Lbd2;Ljava/util/HashMap;)V

    .line 563
    .line 564
    .line 565
    sput-object v1, Lz72;->c:Lbo;

    .line 566
    .line 567
    move-object v12, v1

    .line 568
    goto :goto_6

    .line 569
    :catchall_0
    move-exception v0

    .line 570
    goto :goto_7

    .line 571
    :cond_9
    move-object/from16 v20, v1

    .line 572
    .line 573
    move/from16 v19, v2

    .line 574
    .line 575
    :goto_6
    monitor-exit v13

    .line 576
    goto :goto_8

    .line 577
    :goto_7
    monitor-exit v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 578
    throw v0

    .line 579
    :cond_a
    move-object/from16 v20, v1

    .line 580
    .line 581
    move/from16 v19, v2

    .line 582
    .line 583
    :goto_8
    iget-object v1, v12, Lbo;->j:Ljava/lang/Object;

    .line 584
    .line 585
    check-cast v1, Ljava/util/concurrent/ConcurrentHashMap;

    .line 586
    .line 587
    invoke-virtual {v1, v6}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 588
    .line 589
    .line 590
    move-result-object v2

    .line 591
    check-cast v2, Landroid/util/Pair;

    .line 592
    .line 593
    if-nez v2, :cond_13

    .line 594
    .line 595
    invoke-virtual {v6}, Landroid/net/Uri;->isHierarchical()Z

    .line 596
    .line 597
    .line 598
    move-result v2

    .line 599
    const-string v10, "Uri must be hierarchical: %s"

    .line 600
    .line 601
    invoke-static {v2, v10, v6}, Lai2;->b(ZLjava/lang/String;Ljava/lang/Object;)V

    .line 602
    .line 603
    .line 604
    invoke-virtual {v6}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    .line 605
    .line 606
    .line 607
    move-result-object v2

    .line 608
    if-nez v2, :cond_b

    .line 609
    .line 610
    const-string v2, ""

    .line 611
    .line 612
    :cond_b
    const/16 v10, 0x2e

    .line 613
    .line 614
    invoke-virtual {v2, v10}, Ljava/lang/String;->lastIndexOf(I)I

    .line 615
    .line 616
    .line 617
    move-result v13

    .line 618
    const/4 v14, -0x1

    .line 619
    if-ne v13, v14, :cond_c

    .line 620
    .line 621
    const-string v2, ""

    .line 622
    .line 623
    goto :goto_9

    .line 624
    :cond_c
    add-int/lit8 v13, v13, 0x1

    .line 625
    .line 626
    invoke-virtual {v2, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 627
    .line 628
    .line 629
    move-result-object v2

    .line 630
    :goto_9
    const-string v13, "pb"

    .line 631
    .line 632
    invoke-virtual {v2, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 633
    .line 634
    .line 635
    move-result v2

    .line 636
    const-string v13, "Uri extension must be .pb: %s"

    .line 637
    .line 638
    invoke-static {v2, v13, v6}, Lai2;->b(ZLjava/lang/String;Ljava/lang/Object;)V

    .line 639
    .line 640
    .line 641
    iget-object v2, v12, Lbo;->n:Ljava/lang/Object;

    .line 642
    .line 643
    check-cast v2, Ljava/util/HashMap;

    .line 644
    .line 645
    const-string v13, "singleproc"

    .line 646
    .line 647
    invoke-virtual {v2, v13}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 648
    .line 649
    .line 650
    move-result-object v2

    .line 651
    check-cast v2, Lsh2;

    .line 652
    .line 653
    if-eqz v2, :cond_d

    .line 654
    .line 655
    move/from16 v14, v19

    .line 656
    .line 657
    goto :goto_a

    .line 658
    :cond_d
    const/4 v14, 0x0

    .line 659
    :goto_a
    const-string v15, "No XDataStoreVariantFactory registered for ID %s"

    .line 660
    .line 661
    invoke-static {v14, v15, v13}, Lai2;->b(ZLjava/lang/String;Ljava/lang/Object;)V

    .line 662
    .line 663
    .line 664
    invoke-virtual {v6}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    .line 665
    .line 666
    .line 667
    move-result-object v13

    .line 668
    if-nez v13, :cond_e

    .line 669
    .line 670
    const-string v13, ""

    .line 671
    .line 672
    :cond_e
    invoke-virtual {v13, v10}, Ljava/lang/String;->lastIndexOf(I)I

    .line 673
    .line 674
    .line 675
    move-result v10

    .line 676
    const/4 v14, -0x1

    .line 677
    if-eq v10, v14, :cond_f

    .line 678
    .line 679
    const/4 v14, 0x0

    .line 680
    invoke-virtual {v13, v14, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 681
    .line 682
    .line 683
    move-result-object v13

    .line 684
    :cond_f
    invoke-static {v6}, Lnm2;->a(Ljava/lang/Object;)Lc23;

    .line 685
    .line 686
    .line 687
    move-result-object v10

    .line 688
    iget-object v14, v12, Lbo;->m:Ljava/lang/Object;

    .line 689
    .line 690
    check-cast v14, Ld02;

    .line 691
    .line 692
    sget-object v15, Lr13;->c:Lr13;

    .line 693
    .line 694
    invoke-static {v10, v14, v15}, Lnm2;->c(Lg23;Lo13;Ljava/util/concurrent/Executor;)Lh13;

    .line 695
    .line 696
    .line 697
    move-result-object v10

    .line 698
    iget-object v14, v12, Lbo;->k:Ljava/lang/Object;

    .line 699
    .line 700
    move-object v15, v14

    .line 701
    check-cast v15, Ljava/util/concurrent/Executor;

    .line 702
    .line 703
    iget-object v12, v12, Lbo;->l:Ljava/lang/Object;

    .line 704
    .line 705
    move-object/from16 v16, v12

    .line 706
    .line 707
    check-cast v16, Lbd2;

    .line 708
    .line 709
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 710
    .line 711
    .line 712
    sget-object v2, Ltq1;->b:Ltq1;

    .line 713
    .line 714
    if-eqz v2, :cond_10

    .line 715
    .line 716
    goto :goto_b

    .line 717
    :cond_10
    const-class v12, Ltq1;

    .line 718
    .line 719
    monitor-enter v12

    .line 720
    :try_start_1
    sget-object v2, Ltq1;->b:Ltq1;

    .line 721
    .line 722
    if-eqz v2, :cond_11

    .line 723
    .line 724
    monitor-exit v12

    .line 725
    goto :goto_b

    .line 726
    :catchall_1
    move-exception v0

    .line 727
    goto :goto_d

    .line 728
    :cond_11
    sget v2, Lt23;->a:I

    .line 729
    .line 730
    invoke-static {}, Lzq1;->a()Ltq1;

    .line 731
    .line 732
    .line 733
    move-result-object v2

    .line 734
    sput-object v2, Ltq1;->b:Ltq1;

    .line 735
    .line 736
    monitor-exit v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 737
    :goto_b
    new-instance v14, Ljk2;

    .line 738
    .line 739
    invoke-direct {v14, v7, v2}, Ljk2;-><init>(Lo32;Ltq1;)V

    .line 740
    .line 741
    .line 742
    move-object v2, v11

    .line 743
    new-instance v11, Lav0;

    .line 744
    .line 745
    move-object v12, v13

    .line 746
    invoke-static {v6}, Lnm2;->a(Ljava/lang/Object;)Lc23;

    .line 747
    .line 748
    .line 749
    move-result-object v13

    .line 750
    new-instance v3, Ltm2;

    .line 751
    .line 752
    move-object/from16 v17, v2

    .line 753
    .line 754
    const/16 v2, 0x14

    .line 755
    .line 756
    invoke-direct {v3, v2}, Ltm2;-><init>(I)V

    .line 757
    .line 758
    .line 759
    move-object/from16 v18, v3

    .line 760
    .line 761
    move-object/from16 v3, v17

    .line 762
    .line 763
    move-object/from16 v17, v9

    .line 764
    .line 765
    invoke-direct/range {v11 .. v18}, Lav0;-><init>(Ljava/lang/String;Lc23;Ljk2;Ljava/util/concurrent/Executor;Lbd2;Lmp2;Ltm2;)V

    .line 766
    .line 767
    .line 768
    new-instance v2, Lbh2;

    .line 769
    .line 770
    invoke-direct {v2, v11, v10}, Lbh2;-><init>(Lav0;Lh13;)V

    .line 771
    .line 772
    .line 773
    invoke-virtual {v8}, Ljava/util/AbstractCollection;->isEmpty()Z

    .line 774
    .line 775
    .line 776
    move-result v10

    .line 777
    if-nez v10, :cond_12

    .line 778
    .line 779
    new-instance v10, Lh52;

    .line 780
    .line 781
    const/4 v11, 0x2

    .line 782
    invoke-direct {v10, v11, v8, v15}, Lh52;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 783
    .line 784
    .line 785
    iget-object v11, v2, Lbh2;->g:Ljava/lang/Object;

    .line 786
    .line 787
    monitor-enter v11

    .line 788
    :try_start_2
    iget-object v12, v2, Lbh2;->i:Ljava/util/List;

    .line 789
    .line 790
    invoke-interface {v12, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 791
    .line 792
    .line 793
    monitor-exit v11

    .line 794
    goto :goto_c

    .line 795
    :catchall_2
    move-exception v0

    .line 796
    monitor-exit v11
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 797
    throw v0

    .line 798
    :cond_12
    :goto_c
    invoke-static {v2, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 799
    .line 800
    .line 801
    move-result-object v2

    .line 802
    invoke-virtual {v1, v6, v2}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 803
    .line 804
    .line 805
    move-result-object v1

    .line 806
    check-cast v1, Landroid/util/Pair;

    .line 807
    .line 808
    if-eqz v1, :cond_14

    .line 809
    .line 810
    move-object v2, v1

    .line 811
    goto :goto_e

    .line 812
    :goto_d
    :try_start_3
    monitor-exit v12
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 813
    throw v0

    .line 814
    :cond_13
    move-object v3, v11

    .line 815
    :cond_14
    :goto_e
    iget-object v1, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 816
    .line 817
    move-object v12, v1

    .line 818
    check-cast v12, Lbh2;

    .line 819
    .line 820
    iget-object v1, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 821
    .line 822
    check-cast v1, Lcg2;

    .line 823
    .line 824
    invoke-virtual {v3, v1}, Lcg2;->equals(Ljava/lang/Object;)Z

    .line 825
    .line 826
    .line 827
    move-result v2

    .line 828
    if-eqz v2, :cond_1a

    .line 829
    .line 830
    new-instance v1, Ls52;

    .line 831
    .line 832
    move/from16 v2, v19

    .line 833
    .line 834
    invoke-direct {v1, v4, v2}, Ls52;-><init>(Ljava/lang/Object;I)V

    .line 835
    .line 836
    .line 837
    invoke-virtual/range {v20 .. v20}, Lhy1;->a()Lk23;

    .line 838
    .line 839
    .line 840
    move-result-object v15

    .line 841
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 842
    .line 843
    .line 844
    new-instance v2, Ln62;

    .line 845
    .line 846
    const/4 v11, 0x2

    .line 847
    invoke-direct {v2, v1, v11}, Ln62;-><init>(Ljava/lang/Object;I)V

    .line 848
    .line 849
    .line 850
    sget v1, Lco2;->a:I

    .line 851
    .line 852
    invoke-static {}, Lbm2;->a()Lsn2;

    .line 853
    .line 854
    .line 855
    move-result-object v1

    .line 856
    new-instance v14, Lh52;

    .line 857
    .line 858
    const/4 v3, 0x5

    .line 859
    invoke-direct {v14, v3, v1, v2}, Lh52;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 860
    .line 861
    .line 862
    sget-object v1, Ljo2;->a:Lho2;

    .line 863
    .line 864
    const-string v2, "ticker"

    .line 865
    .line 866
    if-eqz v1, :cond_19

    .line 867
    .line 868
    iget v1, v1, Lho2;->a:I

    .line 869
    .line 870
    packed-switch v1, :pswitch_data_1

    .line 871
    .line 872
    .line 873
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 874
    .line 875
    .line 876
    goto :goto_f

    .line 877
    :pswitch_2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    .line 878
    .line 879
    .line 880
    :goto_f
    iget-object v1, v12, Lbh2;->a:Ljava/lang/String;

    .line 881
    .line 882
    const-string v2, "Update "

    .line 883
    .line 884
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 885
    .line 886
    .line 887
    move-result-object v1

    .line 888
    iget-object v3, v12, Lbh2;->h:Ltm2;

    .line 889
    .line 890
    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 891
    .line 892
    .line 893
    move-result-object v1

    .line 894
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 895
    .line 896
    .line 897
    invoke-static {v1}, Ltm2;->m(Ljava/lang/String;)Lvm2;

    .line 898
    .line 899
    .line 900
    move-result-object v1

    .line 901
    :try_start_4
    iget-object v2, v12, Lbh2;->f:Lh5;

    .line 902
    .line 903
    invoke-virtual {v2}, Lh5;->l()Lx03;

    .line 904
    .line 905
    .line 906
    move-result-object v13

    .line 907
    iget-object v2, v12, Lbh2;->d:Lv13;

    .line 908
    .line 909
    new-instance v3, Lcv2;

    .line 910
    .line 911
    invoke-direct {v3, v13}, Lcv2;-><init>(Ljava/lang/Object;)V

    .line 912
    .line 913
    .line 914
    sget-object v4, Lr13;->c:Lr13;

    .line 915
    .line 916
    invoke-virtual {v2, v3, v4}, Lv13;->a(Ln13;Ljava/util/concurrent/Executor;)Lg23;

    .line 917
    .line 918
    .line 919
    new-instance v10, Lk9;

    .line 920
    .line 921
    const/16 v11, 0x11

    .line 922
    .line 923
    invoke-direct/range {v10 .. v15}, Lk9;-><init>(ILjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 924
    .line 925
    .line 926
    invoke-static {v10}, Lco2;->a(Ln13;)Lqz0;

    .line 927
    .line 928
    .line 929
    move-result-object v3

    .line 930
    invoke-virtual {v2, v3, v4}, Lv13;->a(Ln13;Ljava/util/concurrent/Executor;)Lg23;

    .line 931
    .line 932
    .line 933
    move-result-object v2

    .line 934
    invoke-interface {v13}, Ljava/util/concurrent/Future;->isDone()Z

    .line 935
    .line 936
    .line 937
    move-result v3

    .line 938
    if-eqz v3, :cond_15

    .line 939
    .line 940
    goto :goto_10

    .line 941
    :cond_15
    invoke-interface {v2}, Ljava/util/concurrent/Future;->isDone()Z

    .line 942
    .line 943
    .line 944
    move-result v3

    .line 945
    if-eqz v3, :cond_17

    .line 946
    .line 947
    instance-of v3, v2, Lx03;

    .line 948
    .line 949
    if-eqz v3, :cond_16

    .line 950
    .line 951
    move-object v3, v2

    .line 952
    check-cast v3, Lx03;

    .line 953
    .line 954
    invoke-virtual {v3, v13}, Lx03;->n(Ljava/util/concurrent/Future;)V

    .line 955
    .line 956
    .line 957
    goto :goto_10

    .line 958
    :cond_16
    invoke-interface {v2}, Ljava/util/concurrent/Future;->isCancelled()Z

    .line 959
    .line 960
    .line 961
    move-result v3

    .line 962
    if-eqz v3, :cond_18

    .line 963
    .line 964
    const/4 v14, 0x0

    .line 965
    invoke-interface {v13, v14}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 966
    .line 967
    .line 968
    goto :goto_10

    .line 969
    :cond_17
    new-instance v3, Ll2;

    .line 970
    .line 971
    const/16 v5, 0x1a

    .line 972
    .line 973
    invoke-direct {v3, v5}, Ll2;-><init>(I)V

    .line 974
    .line 975
    .line 976
    iput-object v2, v3, Ll2;->j:Ljava/lang/Object;

    .line 977
    .line 978
    iput-object v13, v3, Ll2;->k:Ljava/lang/Object;

    .line 979
    .line 980
    invoke-interface {v2, v3, v4}, Lg23;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 981
    .line 982
    .line 983
    invoke-interface {v13, v3, v4}, Lg23;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 984
    .line 985
    .line 986
    :cond_18
    :goto_10
    iget-object v3, v12, Lbh2;->b:Lh13;

    .line 987
    .line 988
    invoke-static {v3}, Lnm2;->d(Lg23;)Lg23;

    .line 989
    .line 990
    .line 991
    new-instance v3, Lap2;

    .line 992
    .line 993
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 994
    .line 995
    .line 996
    sget v5, Lj13;->s:I

    .line 997
    .line 998
    new-instance v5, Li13;

    .line 999
    .line 1000
    invoke-direct {v5, v2, v3}, Lj13;-><init>(Lg23;Ljava/lang/Object;)V

    .line 1001
    .line 1002
    .line 1003
    invoke-static {v4, v5}, Lpm2;->a(Ljava/util/concurrent/Executor;Lw13;)Ljava/util/concurrent/Executor;

    .line 1004
    .line 1005
    .line 1006
    move-result-object v3

    .line 1007
    invoke-interface {v2, v5, v3}, Lg23;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 1008
    .line 1009
    .line 1010
    invoke-virtual {v1, v5}, Lvm2;->b(Lx03;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 1011
    .line 1012
    .line 1013
    invoke-virtual {v1}, Lvm2;->close()V

    .line 1014
    .line 1015
    .line 1016
    new-instance v1, Lk52;

    .line 1017
    .line 1018
    const/4 v14, 0x0

    .line 1019
    invoke-direct {v1, v0, v5, v14}, Lk52;-><init>(Lq62;Li13;I)V

    .line 1020
    .line 1021
    .line 1022
    invoke-virtual/range {v20 .. v20}, Lhy1;->a()Lk23;

    .line 1023
    .line 1024
    .line 1025
    move-result-object v0

    .line 1026
    invoke-virtual {v5, v1, v0}, Lx03;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 1027
    .line 1028
    .line 1029
    goto :goto_12

    .line 1030
    :catchall_3
    move-exception v0

    .line 1031
    move-object v2, v0

    .line 1032
    :try_start_5
    invoke-virtual {v1}, Lvm2;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 1033
    .line 1034
    .line 1035
    goto :goto_11

    .line 1036
    :catchall_4
    move-exception v0

    .line 1037
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 1038
    .line 1039
    .line 1040
    :goto_11
    throw v2

    .line 1041
    :cond_19
    invoke-static {v2}, Ls31;->f(Ljava/lang/String;)V

    .line 1042
    .line 1043
    .line 1044
    goto :goto_12

    .line 1045
    :cond_1a
    const-class v0, Lo32;

    .line 1046
    .line 1047
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 1048
    .line 1049
    .line 1050
    move-result-object v0

    .line 1051
    filled-new-array {v0, v6}, [Ljava/lang/Object;

    .line 1052
    .line 1053
    .line 1054
    move-result-object v0

    .line 1055
    const-string v2, "ProtoDataStoreConfig<%s> doesn\'t match previous call [uri=%s] [%s]"

    .line 1056
    .line 1057
    invoke-static {v2, v0}, Lci2;->a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 1058
    .line 1059
    .line 1060
    move-result-object v0

    .line 1061
    iget-object v2, v1, Lcg2;->a:Landroid/net/Uri;

    .line 1062
    .line 1063
    invoke-virtual {v6, v2}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    .line 1064
    .line 1065
    .line 1066
    move-result v2

    .line 1067
    const-string v3, "uri"

    .line 1068
    .line 1069
    invoke-static {v2, v0, v3}, Lai2;->b(ZLjava/lang/String;Ljava/lang/Object;)V

    .line 1070
    .line 1071
    .line 1072
    iget-object v2, v1, Lcg2;->b:Lo32;

    .line 1073
    .line 1074
    invoke-virtual {v7, v2}, Lcr1;->equals(Ljava/lang/Object;)Z

    .line 1075
    .line 1076
    .line 1077
    move-result v2

    .line 1078
    const-string v3, "schema"

    .line 1079
    .line 1080
    invoke-static {v2, v0, v3}, Lai2;->b(ZLjava/lang/String;Ljava/lang/Object;)V

    .line 1081
    .line 1082
    .line 1083
    iget-object v2, v1, Lcg2;->c:Lmp2;

    .line 1084
    .line 1085
    invoke-virtual {v9, v2}, Lmp2;->equals(Ljava/lang/Object;)Z

    .line 1086
    .line 1087
    .line 1088
    move-result v2

    .line 1089
    const-string v3, "handler"

    .line 1090
    .line 1091
    invoke-static {v2, v0, v3}, Lai2;->b(ZLjava/lang/String;Ljava/lang/Object;)V

    .line 1092
    .line 1093
    .line 1094
    iget-object v1, v1, Lcg2;->d:Lfr2;

    .line 1095
    .line 1096
    invoke-virtual {v8, v1}, Lfr2;->equals(Ljava/lang/Object;)Z

    .line 1097
    .line 1098
    .line 1099
    move-result v1

    .line 1100
    const-string v2, "migrations"

    .line 1101
    .line 1102
    invoke-static {v1, v0, v2}, Lai2;->b(ZLjava/lang/String;Ljava/lang/Object;)V

    .line 1103
    .line 1104
    .line 1105
    invoke-virtual {v5, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1106
    .line 1107
    .line 1108
    move-result v1

    .line 1109
    const-string v2, "variantConfig"

    .line 1110
    .line 1111
    invoke-static {v1, v0, v2}, Lai2;->b(ZLjava/lang/String;Ljava/lang/Object;)V

    .line 1112
    .line 1113
    .line 1114
    const-string v1, "unknown"

    .line 1115
    .line 1116
    filled-new-array {v1}, [Ljava/lang/Object;

    .line 1117
    .line 1118
    .line 1119
    move-result-object v1

    .line 1120
    invoke-static {v0, v1}, Lci2;->a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 1121
    .line 1122
    .line 1123
    move-result-object v0

    .line 1124
    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    .line 1125
    .line 1126
    .line 1127
    goto :goto_12

    .line 1128
    :cond_1b
    const-string v0, "Null schema"

    .line 1129
    .line 1130
    invoke-static {v0}, Ls31;->f(Ljava/lang/String;)V

    .line 1131
    .line 1132
    .line 1133
    goto :goto_12

    .line 1134
    :cond_1c
    const-string v0, "Null uri"

    .line 1135
    .line 1136
    invoke-static {v0}, Ls31;->f(Ljava/lang/String;)V

    .line 1137
    .line 1138
    .line 1139
    :goto_12
    return-void

    .line 1140
    :pswitch_3
    iget-object v0, v0, La52;->j:Lq62;

    .line 1141
    .line 1142
    invoke-virtual {v0}, Lq62;->b()V

    .line 1143
    .line 1144
    .line 1145
    return-void

    .line 1146
    nop

    .line 1147
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_1
        :pswitch_0
    .end packed-switch

    .line 1148
    .line 1149
    .line 1150
    .line 1151
    .line 1152
    .line 1153
    .line 1154
    .line 1155
    .line 1156
    .line 1157
    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_2
    .end packed-switch
.end method
