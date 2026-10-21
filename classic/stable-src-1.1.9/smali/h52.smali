.class public final synthetic Lh52;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lo13;


# instance fields
.field public final synthetic a:I

.field public final b:Ljava/lang/Object;

.field public final c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Lh52;->a:I

    .line 2
    .line 3
    iput-object p2, p0, Lh52;->b:Ljava/lang/Object;

    .line 4
    .line 5
    iput-object p3, p0, Lh52;->c:Ljava/lang/Object;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)Lg23;
    .locals 8

    .line 1
    iget v0, p0, Lh52;->a:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lh52;->b:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, Lsn2;

    .line 9
    .line 10
    invoke-static {}, Lbm2;->c()Lpn2;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    invoke-static {v1, v0}, Lbm2;->b(Lpn2;Lsn2;)Lsn2;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    iget-object p0, p0, Lh52;->c:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast p0, Lo13;

    .line 21
    .line 22
    :try_start_0
    invoke-interface {p0, p1}, Lo13;->a(Ljava/lang/Object;)Lg23;

    .line 23
    .line 24
    .line 25
    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 26
    if-eqz p0, :cond_0

    .line 27
    .line 28
    invoke-static {v1, v0}, Lbm2;->b(Lpn2;Lsn2;)Lsn2;

    .line 29
    .line 30
    .line 31
    return-object p0

    .line 32
    :cond_0
    :try_start_1
    const-string p0, "AsyncFunction should return a ListenableFuture instead of null."

    .line 33
    .line 34
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 35
    .line 36
    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 40
    :catchall_0
    move-exception p0

    .line 41
    :try_start_2
    invoke-static {p0}, Lul2;->a(Ljava/lang/Throwable;)V

    .line 42
    .line 43
    .line 44
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 45
    :catchall_1
    move-exception p0

    .line 46
    invoke-static {v1, v0}, Lbm2;->b(Lpn2;Lsn2;)Lsn2;

    .line 47
    .line 48
    .line 49
    throw p0

    .line 50
    :pswitch_0
    check-cast p1, Ljava/lang/Void;

    .line 51
    .line 52
    iget-object p1, p0, Lh52;->b:Ljava/lang/Object;

    .line 53
    .line 54
    check-cast p1, Llj2;

    .line 55
    .line 56
    iget-object p1, p1, Llj2;->a:Lbh2;

    .line 57
    .line 58
    iget-object p1, p1, Lbh2;->c:Lav0;

    .line 59
    .line 60
    iget-object p0, p0, Lh52;->c:Ljava/lang/Object;

    .line 61
    .line 62
    check-cast p0, Lh52;

    .line 63
    .line 64
    sget-object v0, Lr13;->c:Lr13;

    .line 65
    .line 66
    invoke-virtual {p1, p0, v0}, Lav0;->a(Lh52;Ljava/util/concurrent/Executor;)Lg23;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    return-object p0

    .line 71
    :pswitch_1
    iget-object v0, p0, Lh52;->b:Ljava/lang/Object;

    .line 72
    .line 73
    check-cast v0, Lav0;

    .line 74
    .line 75
    iget-object p0, p0, Lh52;->c:Ljava/lang/Object;

    .line 76
    .line 77
    check-cast p0, Lh13;

    .line 78
    .line 79
    iget-object v1, v0, Lav0;->b:Ljava/lang/Object;

    .line 80
    .line 81
    check-cast v1, Lg23;

    .line 82
    .line 83
    invoke-static {v1}, Lnm2;->e(Ljava/util/concurrent/Future;)Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object v1

    .line 87
    check-cast v1, Landroid/net/Uri;

    .line 88
    .line 89
    invoke-virtual {v0, v1, p1}, Lav0;->c(Landroid/net/Uri;Ljava/lang/Object;)V

    .line 90
    .line 91
    .line 92
    iget-object v1, v0, Lav0;->h:Ljava/lang/Object;

    .line 93
    .line 94
    monitor-enter v1

    .line 95
    :try_start_3
    iput-object p0, v0, Lav0;->j:Ljava/lang/Object;

    .line 96
    .line 97
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 98
    invoke-static {p1}, Lnm2;->a(Ljava/lang/Object;)Lc23;

    .line 99
    .line 100
    .line 101
    move-result-object p0

    .line 102
    return-object p0

    .line 103
    :catchall_2
    move-exception p0

    .line 104
    :try_start_4
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 105
    throw p0

    .line 106
    :pswitch_2
    check-cast p1, Llj2;

    .line 107
    .line 108
    iget-object v0, p0, Lh52;->b:Ljava/lang/Object;

    .line 109
    .line 110
    check-cast v0, Ljava/util/List;

    .line 111
    .line 112
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 113
    .line 114
    .line 115
    move-result v1

    .line 116
    new-instance v2, Ljava/util/ArrayList;

    .line 117
    .line 118
    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 119
    .line 120
    .line 121
    check-cast v0, Lfr2;

    .line 122
    .line 123
    const/4 v3, 0x0

    .line 124
    invoke-virtual {v0, v3}, Lfr2;->n(I)Lzq2;

    .line 125
    .line 126
    .line 127
    move-result-object v0

    .line 128
    invoke-virtual {v0}, Lzq2;->hasNext()Z

    .line 129
    .line 130
    .line 131
    move-result v3

    .line 132
    if-nez v3, :cond_1

    .line 133
    .line 134
    new-instance v0, Lng2;

    .line 135
    .line 136
    invoke-direct {v0, p0, v2, v1}, Lng2;-><init>(Lh52;Ljava/util/ArrayList;I)V

    .line 137
    .line 138
    .line 139
    sget v3, Lco2;->a:I

    .line 140
    .line 141
    invoke-static {}, Lbm2;->a()Lsn2;

    .line 142
    .line 143
    .line 144
    move-result-object v3

    .line 145
    new-instance v4, Lh52;

    .line 146
    .line 147
    const/4 v5, 0x5

    .line 148
    invoke-direct {v4, v5, v3, v0}, Lh52;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 149
    .line 150
    .line 151
    sget-object v0, Lr13;->c:Lr13;

    .line 152
    .line 153
    iget-object v3, p1, Llj2;->a:Lbh2;

    .line 154
    .line 155
    iget-object v3, v3, Lbh2;->e:Lh5;

    .line 156
    .line 157
    invoke-virtual {v3}, Lh5;->l()Lx03;

    .line 158
    .line 159
    .line 160
    move-result-object v3

    .line 161
    invoke-static {v3}, Lnm2;->d(Lg23;)Lg23;

    .line 162
    .line 163
    .line 164
    move-result-object v3

    .line 165
    new-instance v6, Lh52;

    .line 166
    .line 167
    const/4 v7, 0x4

    .line 168
    invoke-direct {v6, v7, p1, v4}, Lh52;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 169
    .line 170
    .line 171
    invoke-static {}, Lbm2;->a()Lsn2;

    .line 172
    .line 173
    .line 174
    move-result-object p1

    .line 175
    new-instance v4, Lh52;

    .line 176
    .line 177
    invoke-direct {v4, v5, p1, v6}, Lh52;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 178
    .line 179
    .line 180
    invoke-static {v3, v4, v0}, Lnm2;->c(Lg23;Lo13;Ljava/util/concurrent/Executor;)Lh13;

    .line 181
    .line 182
    .line 183
    move-result-object p1

    .line 184
    new-instance v3, Lap2;

    .line 185
    .line 186
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 187
    .line 188
    .line 189
    sget v4, Lj13;->s:I

    .line 190
    .line 191
    new-instance v4, Li13;

    .line 192
    .line 193
    invoke-direct {v4, p1, v3}, Lj13;-><init>(Lg23;Ljava/lang/Object;)V

    .line 194
    .line 195
    .line 196
    invoke-static {v0, v4}, Lpm2;->a(Ljava/util/concurrent/Executor;Lw13;)Ljava/util/concurrent/Executor;

    .line 197
    .line 198
    .line 199
    move-result-object v3

    .line 200
    invoke-virtual {p1, v4, v3}, Lx03;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 201
    .line 202
    .line 203
    new-instance p1, Lng2;

    .line 204
    .line 205
    invoke-direct {p1, p0, v1, v2}, Lng2;-><init>(Lh52;ILjava/util/ArrayList;)V

    .line 206
    .line 207
    .line 208
    invoke-static {}, Lbm2;->a()Lsn2;

    .line 209
    .line 210
    .line 211
    move-result-object p0

    .line 212
    new-instance v1, Lh52;

    .line 213
    .line 214
    invoke-direct {v1, v5, p0, p1}, Lh52;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 215
    .line 216
    .line 217
    invoke-static {v4, v1, v0}, Lnm2;->c(Lg23;Lo13;Ljava/util/concurrent/Executor;)Lh13;

    .line 218
    .line 219
    .line 220
    move-result-object p0

    .line 221
    goto :goto_0

    .line 222
    :cond_1
    invoke-virtual {v0}, Lzq2;->next()Ljava/lang/Object;

    .line 223
    .line 224
    .line 225
    move-result-object p0

    .line 226
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 227
    .line 228
    .line 229
    invoke-static {}, Lky0;->a()V

    .line 230
    .line 231
    .line 232
    const/4 p0, 0x0

    .line 233
    :goto_0
    return-object p0

    .line 234
    :pswitch_3
    iget-object v0, p0, Lh52;->b:Ljava/lang/Object;

    .line 235
    .line 236
    check-cast v0, Lv82;

    .line 237
    .line 238
    iget-object p0, p0, Lh52;->c:Ljava/lang/Object;

    .line 239
    .line 240
    check-cast p0, Lu92;

    .line 241
    .line 242
    check-cast p1, Ljava/lang/Void;

    .line 243
    .line 244
    iget-object p1, v0, Lv82;->d:Lwp2;

    .line 245
    .line 246
    invoke-interface {p1}, Lwp2;->g()Ljava/lang/Object;

    .line 247
    .line 248
    .line 249
    move-result-object p1

    .line 250
    check-cast p1, Li02;

    .line 251
    .line 252
    new-instance v1, Lqz0;

    .line 253
    .line 254
    invoke-direct {v1, v0, p0}, Lqz0;-><init>(Lv82;Lu92;)V

    .line 255
    .line 256
    .line 257
    invoke-virtual {p1, v1}, Li02;->a(Lqz0;)Lm03;

    .line 258
    .line 259
    .line 260
    move-result-object p0

    .line 261
    return-object p0

    .line 262
    :pswitch_4
    iget-object v0, p0, Lh52;->b:Ljava/lang/Object;

    .line 263
    .line 264
    check-cast v0, Lq62;

    .line 265
    .line 266
    iget-object p0, p0, Lh52;->c:Ljava/lang/Object;

    .line 267
    .line 268
    check-cast p0, Lae;

    .line 269
    .line 270
    check-cast p1, La02;

    .line 271
    .line 272
    iget p1, p1, La02;->c:I

    .line 273
    .line 274
    const/16 v1, 0x733d

    .line 275
    .line 276
    if-eq p1, v1, :cond_2

    .line 277
    .line 278
    const/16 v1, 0x7361

    .line 279
    .line 280
    if-eq p1, v1, :cond_2

    .line 281
    .line 282
    const/16 v1, 0x7362

    .line 283
    .line 284
    if-eq p1, v1, :cond_2

    .line 285
    .line 286
    const/16 v1, 0x7363

    .line 287
    .line 288
    if-eq p1, v1, :cond_2

    .line 289
    .line 290
    const/16 v1, 0x7364

    .line 291
    .line 292
    if-eq p1, v1, :cond_2

    .line 293
    .line 294
    const/16 v1, 0x7365

    .line 295
    .line 296
    if-eq p1, v1, :cond_2

    .line 297
    .line 298
    const/16 v1, 0x7366

    .line 299
    .line 300
    if-eq p1, v1, :cond_2

    .line 301
    .line 302
    const/16 v1, 0x7367

    .line 303
    .line 304
    if-eq p1, v1, :cond_2

    .line 305
    .line 306
    const/16 v1, 0x7368

    .line 307
    .line 308
    if-eq p1, v1, :cond_2

    .line 309
    .line 310
    const/16 v1, 0x736b

    .line 311
    .line 312
    if-ne p1, v1, :cond_3

    .line 313
    .line 314
    :cond_2
    iget-object p0, p0, Lae;->e:Ljava/lang/Object;

    .line 315
    .line 316
    check-cast p0, Lih;

    .line 317
    .line 318
    iget-boolean p0, p0, Lih;->b:Z

    .line 319
    .line 320
    if-eqz p0, :cond_3

    .line 321
    .line 322
    invoke-virtual {v0}, Lq62;->b()V

    .line 323
    .line 324
    .line 325
    :cond_3
    sget-object p0, Lc23;->j:Lc23;

    .line 326
    .line 327
    return-object p0

    .line 328
    nop

    .line 329
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1
    iget v0, p0, Lh52;->a:I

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
    iget-object p0, p0, Lh52;->c:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast p0, Lo13;

    .line 14
    .line 15
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    new-instance v1, Ljava/lang/StringBuilder;

    .line 24
    .line 25
    add-int/lit8 v0, v0, 0xe

    .line 26
    .line 27
    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 28
    .line 29
    .line 30
    const-string v0, "propagating=["

    .line 31
    .line 32
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    const-string p0, "]"

    .line 39
    .line 40
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    return-object p0

    .line 48
    nop

    .line 49
    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_0
    .end packed-switch
.end method
