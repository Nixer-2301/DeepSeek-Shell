.class public final synthetic Lzn;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public j:Ljava/lang/Object;

.field public k:Ljava/lang/Object;

.field public l:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>()V
    .locals 1

    .line 15
    const/4 v0, 0x1

    iput v0, p0, Lzn;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 14
    iput p4, p0, Lzn;->c:I

    iput-object p1, p0, Lzn;->j:Ljava/lang/Object;

    iput-object p2, p0, Lzn;->k:Ljava/lang/Object;

    iput-object p3, p0, Lzn;->l:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lvl2;Lqz0;Ljava/lang/String;)V
    .locals 1

    .line 1
    const/4 v0, 0x3

    .line 2
    iput v0, p0, Lzn;->c:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lzn;->j:Ljava/lang/Object;

    .line 8
    .line 9
    iput-object p2, p0, Lzn;->k:Ljava/lang/Object;

    .line 10
    .line 11
    iput-object p3, p0, Lzn;->l:Ljava/lang/Object;

    .line 12
    .line 13
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 13

    .line 1
    iget v0, p0, Lzn;->c:I

    .line 2
    .line 3
    const/16 v1, 0x9

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    packed-switch v0, :pswitch_data_0

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lzn;->j:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v0, Lvl2;

    .line 12
    .line 13
    iget-object v1, p0, Lzn;->k:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast v1, Lqz0;

    .line 16
    .line 17
    sget-object v3, Ltd2;->j:Ltd2;

    .line 18
    .line 19
    iget-object p0, p0, Lzn;->l:Ljava/lang/Object;

    .line 20
    .line 21
    check-cast p0, Ljava/lang/String;

    .line 22
    .line 23
    iget-object v4, v1, Lqz0;->j:Ljava/lang/Object;

    .line 24
    .line 25
    check-cast v4, Liw1;

    .line 26
    .line 27
    iput-object v3, v4, Liw1;->k:Ljava/lang/Object;

    .line 28
    .line 29
    iget-object v3, v4, Liw1;->j:Ljava/lang/Object;

    .line 30
    .line 31
    check-cast v3, Lxi2;

    .line 32
    .line 33
    if-eqz v3, :cond_0

    .line 34
    .line 35
    iget-object v3, v3, Lxi2;->d:Ljava/lang/String;

    .line 36
    .line 37
    sget v4, Lw12;->a:I

    .line 38
    .line 39
    if-eqz v3, :cond_0

    .line 40
    .line 41
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    .line 42
    .line 43
    .line 44
    move-result v4

    .line 45
    if-eqz v4, :cond_1

    .line 46
    .line 47
    :cond_0
    const-string v3, "NA"

    .line 48
    .line 49
    :cond_1
    new-instance v4, Lsi2;

    .line 50
    .line 51
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 52
    .line 53
    .line 54
    iget-object v5, v0, Lvl2;->a:Ljava/lang/String;

    .line 55
    .line 56
    iput-object v5, v4, Lsi2;->a:Ljava/lang/String;

    .line 57
    .line 58
    iget-object v5, v0, Lvl2;->b:Ljava/lang/String;

    .line 59
    .line 60
    iput-object v5, v4, Lsi2;->b:Ljava/lang/String;

    .line 61
    .line 62
    const-class v5, Lvl2;

    .line 63
    .line 64
    monitor-enter v5

    .line 65
    :try_start_0
    sget-object v6, Lvl2;->j:Lyx2;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 66
    .line 67
    if-eqz v6, :cond_2

    .line 68
    .line 69
    monitor-exit v5

    .line 70
    goto :goto_3

    .line 71
    :cond_2
    :try_start_1
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    .line 72
    .line 73
    .line 74
    move-result-object v6

    .line 75
    invoke-virtual {v6}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 76
    .line 77
    .line 78
    move-result-object v6

    .line 79
    invoke-virtual {v6}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    .line 80
    .line 81
    .line 82
    move-result-object v6

    .line 83
    new-instance v7, Lu80;

    .line 84
    .line 85
    new-instance v8, Lv80;

    .line 86
    .line 87
    invoke-direct {v8, v6}, Lv80;-><init>(Landroid/os/LocaleList;)V

    .line 88
    .line 89
    .line 90
    invoke-direct {v7, v8}, Lu80;-><init>(Lv80;)V

    .line 91
    .line 92
    .line 93
    const/4 v6, 0x4

    .line 94
    new-array v6, v6, [Ljava/lang/Object;

    .line 95
    .line 96
    move-object v8, v6

    .line 97
    move v6, v2

    .line 98
    :goto_0
    iget-object v9, v7, Lu80;->a:Lv80;

    .line 99
    .line 100
    iget-object v9, v9, Lv80;->a:Landroid/os/LocaleList;

    .line 101
    .line 102
    invoke-virtual {v9}, Landroid/os/LocaleList;->size()I

    .line 103
    .line 104
    .line 105
    move-result v9

    .line 106
    if-ge v2, v9, :cond_6

    .line 107
    .line 108
    iget-object v9, v7, Lu80;->a:Lv80;

    .line 109
    .line 110
    iget-object v9, v9, Lv80;->a:Landroid/os/LocaleList;

    .line 111
    .line 112
    invoke-virtual {v9, v2}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    .line 113
    .line 114
    .line 115
    move-result-object v9

    .line 116
    sget-object v10, Lzh;->a:Ley;

    .line 117
    .line 118
    invoke-virtual {v9}, Ljava/util/Locale;->toLanguageTag()Ljava/lang/String;

    .line 119
    .line 120
    .line 121
    move-result-object v9

    .line 122
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 123
    .line 124
    .line 125
    add-int/lit8 v10, v6, 0x1

    .line 126
    .line 127
    array-length v11, v8

    .line 128
    if-ge v11, v10, :cond_5

    .line 129
    .line 130
    shr-int/lit8 v12, v11, 0x1

    .line 131
    .line 132
    add-int/2addr v11, v12

    .line 133
    add-int/lit8 v11, v11, 0x1

    .line 134
    .line 135
    if-ge v11, v10, :cond_3

    .line 136
    .line 137
    invoke-static {v6}, Ljava/lang/Integer;->highestOneBit(I)I

    .line 138
    .line 139
    .line 140
    move-result v11

    .line 141
    add-int/2addr v11, v11

    .line 142
    :cond_3
    if-gez v11, :cond_4

    .line 143
    .line 144
    const v11, 0x7fffffff

    .line 145
    .line 146
    .line 147
    :cond_4
    invoke-static {v8, v11}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 148
    .line 149
    .line 150
    move-result-object v8

    .line 151
    :cond_5
    aput-object v9, v8, v6

    .line 152
    .line 153
    add-int/lit8 v2, v2, 0x1

    .line 154
    .line 155
    move v6, v10

    .line 156
    goto :goto_0

    .line 157
    :cond_6
    sget-object v2, Laq2;->j:Len2;

    .line 158
    .line 159
    if-nez v6, :cond_7

    .line 160
    .line 161
    sget-object v2, Lyx2;->m:Lyx2;

    .line 162
    .line 163
    :goto_1
    move-object v6, v2

    .line 164
    goto :goto_2

    .line 165
    :cond_7
    new-instance v2, Lyx2;

    .line 166
    .line 167
    invoke-direct {v2, v8, v6}, Lyx2;-><init>([Ljava/lang/Object;I)V

    .line 168
    .line 169
    .line 170
    goto :goto_1

    .line 171
    :goto_2
    sput-object v6, Lvl2;->j:Lyx2;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 172
    .line 173
    monitor-exit v5

    .line 174
    :goto_3
    iput-object v6, v4, Lsi2;->k:Ljava/util/AbstractCollection;

    .line 175
    .line 176
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 177
    .line 178
    iput-object v2, v4, Lsi2;->g:Ljava/lang/Boolean;

    .line 179
    .line 180
    iput-object v3, v4, Lsi2;->d:Ljava/lang/String;

    .line 181
    .line 182
    iput-object p0, v4, Lsi2;->c:Ljava/lang/String;

    .line 183
    .line 184
    iget-object p0, v0, Lvl2;->f:Lwz2;

    .line 185
    .line 186
    invoke-virtual {p0}, Lwz2;->g()Z

    .line 187
    .line 188
    .line 189
    move-result p0

    .line 190
    if-eqz p0, :cond_8

    .line 191
    .line 192
    iget-object p0, v0, Lvl2;->f:Lwz2;

    .line 193
    .line 194
    invoke-virtual {p0}, Lwz2;->e()Ljava/lang/Object;

    .line 195
    .line 196
    .line 197
    move-result-object p0

    .line 198
    check-cast p0, Ljava/lang/String;

    .line 199
    .line 200
    goto :goto_4

    .line 201
    :cond_8
    iget-object p0, v0, Lvl2;->d:Lps0;

    .line 202
    .line 203
    invoke-virtual {p0}, Lps0;->a()Ljava/lang/String;

    .line 204
    .line 205
    .line 206
    move-result-object p0

    .line 207
    :goto_4
    iput-object p0, v4, Lsi2;->e:Ljava/lang/String;

    .line 208
    .line 209
    const/16 p0, 0xa

    .line 210
    .line 211
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 212
    .line 213
    .line 214
    move-result-object p0

    .line 215
    iput-object p0, v4, Lsi2;->i:Ljava/lang/Integer;

    .line 216
    .line 217
    iget p0, v0, Lvl2;->h:I

    .line 218
    .line 219
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 220
    .line 221
    .line 222
    move-result-object p0

    .line 223
    iput-object p0, v4, Lsi2;->j:Ljava/lang/Integer;

    .line 224
    .line 225
    iput-object v4, v1, Lqz0;->k:Ljava/lang/Object;

    .line 226
    .line 227
    iget-object p0, v0, Lvl2;->c:Lml2;

    .line 228
    .line 229
    invoke-virtual {p0, v1}, Lml2;->a(Lqz0;)V

    .line 230
    .line 231
    .line 232
    return-void

    .line 233
    :catchall_0
    move-exception p0

    .line 234
    :try_start_2
    monitor-exit v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 235
    throw p0

    .line 236
    :pswitch_0
    iget-object v0, p0, Lzn;->j:Ljava/lang/Object;

    .line 237
    .line 238
    check-cast v0, Lh5;

    .line 239
    .line 240
    iget-object v1, p0, Lzn;->k:Ljava/lang/Object;

    .line 241
    .line 242
    check-cast v1, Lm23;

    .line 243
    .line 244
    iget-object p0, p0, Lzn;->l:Ljava/lang/Object;

    .line 245
    .line 246
    check-cast p0, Lxk2;

    .line 247
    .line 248
    :try_start_3
    invoke-static {v1}, Lnm2;->e(Ljava/util/concurrent/Future;)Ljava/lang/Object;

    .line 249
    .line 250
    .line 251
    move-result-object v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 252
    iget-object v0, v0, Lh5;->n:Ljava/lang/Object;

    .line 253
    .line 254
    check-cast v0, Lm23;

    .line 255
    .line 256
    invoke-virtual {v0, v1}, Lx03;->d(Ljava/lang/Object;)Z

    .line 257
    .line 258
    .line 259
    invoke-virtual {p0, v0}, Lx03;->h(Lg23;)Z

    .line 260
    .line 261
    .line 262
    goto :goto_5

    .line 263
    :catchall_1
    invoke-virtual {p0, v1}, Lx03;->h(Lg23;)Z

    .line 264
    .line 265
    .line 266
    :goto_5
    return-void

    .line 267
    :pswitch_1
    :try_start_4
    iget-object v0, p0, Lzn;->j:Ljava/lang/Object;

    .line 268
    .line 269
    check-cast v0, Lbw;

    .line 270
    .line 271
    invoke-virtual {v0}, Lbw;->call()Ljava/lang/Object;

    .line 272
    .line 273
    .line 274
    move-result-object v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 275
    goto :goto_6

    .line 276
    :catch_0
    const/4 v0, 0x0

    .line 277
    :goto_6
    iget-object v3, p0, Lzn;->k:Ljava/lang/Object;

    .line 278
    .line 279
    check-cast v3, Lcw;

    .line 280
    .line 281
    iget-object p0, p0, Lzn;->l:Ljava/lang/Object;

    .line 282
    .line 283
    check-cast p0, Landroid/os/Handler;

    .line 284
    .line 285
    new-instance v4, Ll2;

    .line 286
    .line 287
    invoke-direct {v4, v3, v0, v1, v2}, Ll2;-><init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 288
    .line 289
    .line 290
    invoke-virtual {p0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 291
    .line 292
    .line 293
    return-void

    .line 294
    :pswitch_2
    iget-object v0, p0, Lzn;->j:Ljava/lang/Object;

    .line 295
    .line 296
    check-cast v0, Lao;

    .line 297
    .line 298
    iget-object v2, p0, Lzn;->k:Ljava/lang/Object;

    .line 299
    .line 300
    check-cast v2, Lkb;

    .line 301
    .line 302
    iget-object v3, v2, Lkb;->a:Ljava/lang/String;

    .line 303
    .line 304
    iget-object p0, p0, Lzn;->l:Ljava/lang/Object;

    .line 305
    .line 306
    check-cast p0, Lbb;

    .line 307
    .line 308
    sget-object v4, Lao;->f:Ljava/util/logging/Logger;

    .line 309
    .line 310
    const-string v5, "Transport backend \'"

    .line 311
    .line 312
    :try_start_5
    iget-object v6, v0, Lao;->c:Lef0;

    .line 313
    .line 314
    invoke-virtual {v6, v3}, Lef0;->a(Ljava/lang/String;)Lmz0;

    .line 315
    .line 316
    .line 317
    move-result-object v6

    .line 318
    if-nez v6, :cond_9

    .line 319
    .line 320
    new-instance p0, Ljava/lang/StringBuilder;

    .line 321
    .line 322
    invoke-direct {p0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 323
    .line 324
    .line 325
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 326
    .line 327
    .line 328
    const-string v0, "\' is not registered"

    .line 329
    .line 330
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 331
    .line 332
    .line 333
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 334
    .line 335
    .line 336
    move-result-object p0

    .line 337
    invoke-virtual {v4, p0}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    .line 338
    .line 339
    .line 340
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 341
    .line 342
    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 343
    .line 344
    .line 345
    goto :goto_8

    .line 346
    :catch_1
    move-exception p0

    .line 347
    goto :goto_7

    .line 348
    :cond_9
    check-cast v6, Luf;

    .line 349
    .line 350
    invoke-virtual {v6, p0}, Luf;->a(Lbb;)Lbb;

    .line 351
    .line 352
    .line 353
    move-result-object p0

    .line 354
    iget-object v3, v0, Lao;->e:Lfq0;

    .line 355
    .line 356
    new-instance v5, Lv6;

    .line 357
    .line 358
    invoke-direct {v5, v0, v2, p0, v1}, Lv6;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 359
    .line 360
    .line 361
    invoke-virtual {v3, v5}, Lfq0;->g(Llw0;)Ljava/lang/Object;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    .line 362
    .line 363
    .line 364
    goto :goto_8

    .line 365
    :goto_7
    new-instance v0, Ljava/lang/StringBuilder;

    .line 366
    .line 367
    const-string v1, "Error scheduling event "

    .line 368
    .line 369
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 370
    .line 371
    .line 372
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 373
    .line 374
    .line 375
    move-result-object p0

    .line 376
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 377
    .line 378
    .line 379
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 380
    .line 381
    .line 382
    move-result-object p0

    .line 383
    invoke-virtual {v4, p0}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    .line 384
    .line 385
    .line 386
    :goto_8
    return-void

    .line 387
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
