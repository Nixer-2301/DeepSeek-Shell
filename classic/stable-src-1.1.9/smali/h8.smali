.class public final synthetic Lh8;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic c:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, Lh8;->c:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 4

    .line 1
    iget p0, p0, Lh8;->c:I

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    packed-switch p0, :pswitch_data_0

    .line 5
    .line 6
    .line 7
    check-cast p1, Li41;

    .line 8
    .line 9
    check-cast p2, Li41;

    .line 10
    .line 11
    iget-wide p0, p1, Li41;->b:J

    .line 12
    .line 13
    iget-wide v0, p2, Li41;->b:J

    .line 14
    .line 15
    invoke-static {p0, p1, v0, v1}, Ljava/lang/Long;->compare(JJ)I

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    return p0

    .line 20
    :pswitch_0
    check-cast p1, Lj41;

    .line 21
    .line 22
    check-cast p2, Lj41;

    .line 23
    .line 24
    iget-object p0, p1, Lj41;->a:Lk41;

    .line 25
    .line 26
    iget p0, p0, Lk41;->b:I

    .line 27
    .line 28
    iget-object p1, p2, Lj41;->a:Lk41;

    .line 29
    .line 30
    iget p1, p1, Lk41;->b:I

    .line 31
    .line 32
    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    .line 33
    .line 34
    .line 35
    move-result p0

    .line 36
    return p0

    .line 37
    :pswitch_1
    check-cast p1, Lct0;

    .line 38
    .line 39
    check-cast p2, Lct0;

    .line 40
    .line 41
    iget p0, p1, Lct0;->c:F

    .line 42
    .line 43
    iget p1, p2, Lct0;->c:F

    .line 44
    .line 45
    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    .line 46
    .line 47
    .line 48
    move-result p0

    .line 49
    return p0

    .line 50
    :pswitch_2
    check-cast p1, Lct0;

    .line 51
    .line 52
    check-cast p2, Lct0;

    .line 53
    .line 54
    iget p0, p1, Lct0;->a:I

    .line 55
    .line 56
    iget p1, p2, Lct0;->a:I

    .line 57
    .line 58
    sub-int/2addr p0, p1

    .line 59
    return p0

    .line 60
    :pswitch_3
    check-cast p1, Lj40;

    .line 61
    .line 62
    check-cast p2, Lj40;

    .line 63
    .line 64
    iget p0, p1, Lj40;->a:I

    .line 65
    .line 66
    iget p1, p2, Lj40;->a:I

    .line 67
    .line 68
    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    .line 69
    .line 70
    .line 71
    move-result p0

    .line 72
    return p0

    .line 73
    :pswitch_4
    check-cast p1, Lk10;

    .line 74
    .line 75
    check-cast p2, Lk10;

    .line 76
    .line 77
    iget-object p0, p1, Lk10;->a:Ljava/lang/String;

    .line 78
    .line 79
    iget-object p1, p2, Lk10;->a:Ljava/lang/String;

    .line 80
    .line 81
    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    .line 82
    .line 83
    .line 84
    move-result p0

    .line 85
    return p0

    .line 86
    :pswitch_5
    check-cast p1, [B

    .line 87
    .line 88
    check-cast p2, [B

    .line 89
    .line 90
    array-length p0, p1

    .line 91
    array-length v1, p2

    .line 92
    if-eq p0, v1, :cond_0

    .line 93
    .line 94
    array-length p0, p1

    .line 95
    array-length p1, p2

    .line 96
    sub-int v0, p0, p1

    .line 97
    .line 98
    goto :goto_1

    .line 99
    :cond_0
    move p0, v0

    .line 100
    :goto_0
    array-length v1, p1

    .line 101
    if-ge p0, v1, :cond_2

    .line 102
    .line 103
    aget-byte v1, p1, p0

    .line 104
    .line 105
    aget-byte v2, p2, p0

    .line 106
    .line 107
    if-eq v1, v2, :cond_1

    .line 108
    .line 109
    sub-int v0, v1, v2

    .line 110
    .line 111
    goto :goto_1

    .line 112
    :cond_1
    add-int/lit8 p0, p0, 0x1

    .line 113
    .line 114
    goto :goto_0

    .line 115
    :cond_2
    :goto_1
    return v0

    .line 116
    :pswitch_6
    check-cast p1, Lso;

    .line 117
    .line 118
    check-cast p2, Lso;

    .line 119
    .line 120
    iget-boolean p0, p1, Lso;->m:Z

    .line 121
    .line 122
    iget v0, p1, Lso;->r:I

    .line 123
    .line 124
    if-eqz p0, :cond_3

    .line 125
    .line 126
    iget-boolean p0, p1, Lso;->p:Z

    .line 127
    .line 128
    if-eqz p0, :cond_3

    .line 129
    .line 130
    sget-object p0, Lto;->l:Lui0;

    .line 131
    .line 132
    goto :goto_2

    .line 133
    :cond_3
    sget-object p0, Lto;->l:Lui0;

    .line 134
    .line 135
    invoke-virtual {p0}, Lui0;->a()Lui0;

    .line 136
    .line 137
    .line 138
    move-result-object p0

    .line 139
    :goto_2
    iget-object v1, p1, Lso;->n:Loo;

    .line 140
    .line 141
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 142
    .line 143
    .line 144
    iget-boolean v1, p1, Lso;->G:Z

    .line 145
    .line 146
    iget-boolean v2, p2, Lso;->G:Z

    .line 147
    .line 148
    sget-object v3, Ldi;->a:Lbi;

    .line 149
    .line 150
    invoke-virtual {v3, v1, v2}, Ldi;->c(ZZ)Ldi;

    .line 151
    .line 152
    .line 153
    move-result-object v1

    .line 154
    iget v2, p1, Lso;->s:I

    .line 155
    .line 156
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 157
    .line 158
    .line 159
    move-result-object v2

    .line 160
    iget v3, p2, Lso;->s:I

    .line 161
    .line 162
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 163
    .line 164
    .line 165
    move-result-object v3

    .line 166
    invoke-virtual {v1, v2, v3, p0}, Ldi;->b(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/Comparator;)Ldi;

    .line 167
    .line 168
    .line 169
    move-result-object v1

    .line 170
    iget-boolean v2, p1, Lso;->C:Z

    .line 171
    .line 172
    if-eqz v2, :cond_4

    .line 173
    .line 174
    iget-boolean v2, p1, Lso;->E:Z

    .line 175
    .line 176
    if-eqz v2, :cond_4

    .line 177
    .line 178
    iget v2, p1, Lso;->F:I

    .line 179
    .line 180
    iget v3, p2, Lso;->F:I

    .line 181
    .line 182
    invoke-virtual {v1, v2, v3}, Ldi;->a(II)Ldi;

    .line 183
    .line 184
    .line 185
    move-result-object v1

    .line 186
    :cond_4
    iget-boolean p1, p1, Lso;->D:Z

    .line 187
    .line 188
    iget-boolean v2, p2, Lso;->D:Z

    .line 189
    .line 190
    invoke-virtual {v1, p1, v2}, Ldi;->c(ZZ)Ldi;

    .line 191
    .line 192
    .line 193
    move-result-object p1

    .line 194
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 195
    .line 196
    .line 197
    move-result-object v0

    .line 198
    iget p2, p2, Lso;->r:I

    .line 199
    .line 200
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 201
    .line 202
    .line 203
    move-result-object p2

    .line 204
    invoke-virtual {p1, v0, p2, p0}, Ldi;->b(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/Comparator;)Ldi;

    .line 205
    .line 206
    .line 207
    move-result-object p0

    .line 208
    invoke-virtual {p0}, Ldi;->e()I

    .line 209
    .line 210
    .line 211
    move-result p0

    .line 212
    return p0

    .line 213
    :pswitch_7
    check-cast p1, Lso;

    .line 214
    .line 215
    check-cast p2, Lso;

    .line 216
    .line 217
    invoke-static {p1, p2}, Lso;->c(Lso;Lso;)I

    .line 218
    .line 219
    .line 220
    move-result p0

    .line 221
    return p0

    .line 222
    :pswitch_8
    check-cast p1, Ljava/util/List;

    .line 223
    .line 224
    check-cast p2, Ljava/util/List;

    .line 225
    .line 226
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 227
    .line 228
    .line 229
    move-result-object p0

    .line 230
    check-cast p0, Lpo;

    .line 231
    .line 232
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 233
    .line 234
    .line 235
    move-result-object p1

    .line 236
    check-cast p1, Lpo;

    .line 237
    .line 238
    invoke-virtual {p0, p1}, Lpo;->c(Lpo;)I

    .line 239
    .line 240
    .line 241
    move-result p0

    .line 242
    return p0

    .line 243
    :pswitch_9
    check-cast p1, Ljava/util/List;

    .line 244
    .line 245
    check-cast p2, Ljava/util/List;

    .line 246
    .line 247
    invoke-static {p1}, Ljava/util/Collections;->max(Ljava/util/Collection;)Ljava/lang/Object;

    .line 248
    .line 249
    .line 250
    move-result-object p0

    .line 251
    check-cast p0, Lko;

    .line 252
    .line 253
    invoke-static {p2}, Ljava/util/Collections;->max(Ljava/util/Collection;)Ljava/lang/Object;

    .line 254
    .line 255
    .line 256
    move-result-object p1

    .line 257
    check-cast p1, Lko;

    .line 258
    .line 259
    invoke-virtual {p0, p1}, Lko;->c(Lko;)I

    .line 260
    .line 261
    .line 262
    move-result p0

    .line 263
    return p0

    .line 264
    :pswitch_a
    check-cast p1, Ljava/util/List;

    .line 265
    .line 266
    check-cast p2, Ljava/util/List;

    .line 267
    .line 268
    new-instance p0, Lh8;

    .line 269
    .line 270
    const/16 v0, 0x8

    .line 271
    .line 272
    invoke-direct {p0, v0}, Lh8;-><init>(I)V

    .line 273
    .line 274
    .line 275
    invoke-static {p1, p0}, Ljava/util/Collections;->max(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/lang/Object;

    .line 276
    .line 277
    .line 278
    move-result-object p0

    .line 279
    check-cast p0, Lso;

    .line 280
    .line 281
    new-instance v1, Lh8;

    .line 282
    .line 283
    invoke-direct {v1, v0}, Lh8;-><init>(I)V

    .line 284
    .line 285
    .line 286
    invoke-static {p2, v1}, Ljava/util/Collections;->max(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/lang/Object;

    .line 287
    .line 288
    .line 289
    move-result-object v0

    .line 290
    check-cast v0, Lso;

    .line 291
    .line 292
    invoke-static {p0, v0}, Lso;->c(Lso;Lso;)I

    .line 293
    .line 294
    .line 295
    move-result p0

    .line 296
    invoke-static {p0}, Lbi;->f(I)Ldi;

    .line 297
    .line 298
    .line 299
    move-result-object p0

    .line 300
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 301
    .line 302
    .line 303
    move-result v0

    .line 304
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 305
    .line 306
    .line 307
    move-result v1

    .line 308
    invoke-virtual {p0, v0, v1}, Ldi;->a(II)Ldi;

    .line 309
    .line 310
    .line 311
    move-result-object p0

    .line 312
    new-instance v0, Lh8;

    .line 313
    .line 314
    const/16 v1, 0x9

    .line 315
    .line 316
    invoke-direct {v0, v1}, Lh8;-><init>(I)V

    .line 317
    .line 318
    .line 319
    invoke-static {p1, v0}, Ljava/util/Collections;->max(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/lang/Object;

    .line 320
    .line 321
    .line 322
    move-result-object p1

    .line 323
    check-cast p1, Lso;

    .line 324
    .line 325
    new-instance v0, Lh8;

    .line 326
    .line 327
    invoke-direct {v0, v1}, Lh8;-><init>(I)V

    .line 328
    .line 329
    .line 330
    invoke-static {p2, v0}, Ljava/util/Collections;->max(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/lang/Object;

    .line 331
    .line 332
    .line 333
    move-result-object p2

    .line 334
    check-cast p2, Lso;

    .line 335
    .line 336
    new-instance v0, Lh8;

    .line 337
    .line 338
    invoke-direct {v0, v1}, Lh8;-><init>(I)V

    .line 339
    .line 340
    .line 341
    invoke-virtual {p0, p1, p2, v0}, Ldi;->b(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/Comparator;)Ldi;

    .line 342
    .line 343
    .line 344
    move-result-object p0

    .line 345
    invoke-virtual {p0}, Ldi;->e()I

    .line 346
    .line 347
    .line 348
    move-result p0

    .line 349
    return p0

    .line 350
    :pswitch_b
    check-cast p1, Ljava/util/List;

    .line 351
    .line 352
    check-cast p2, Ljava/util/List;

    .line 353
    .line 354
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 355
    .line 356
    .line 357
    move-result-object p0

    .line 358
    check-cast p0, Llo;

    .line 359
    .line 360
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 361
    .line 362
    .line 363
    move-result-object p1

    .line 364
    check-cast p1, Llo;

    .line 365
    .line 366
    iget p0, p0, Llo;->n:I

    .line 367
    .line 368
    iget p1, p1, Llo;->n:I

    .line 369
    .line 370
    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    .line 371
    .line 372
    .line 373
    move-result p0

    .line 374
    return p0

    .line 375
    :pswitch_c
    check-cast p1, Ljava/lang/Integer;

    .line 376
    .line 377
    check-cast p2, Ljava/lang/Integer;

    .line 378
    .line 379
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 380
    .line 381
    .line 382
    move-result p0

    .line 383
    const/4 v1, -0x1

    .line 384
    if-ne p0, v1, :cond_6

    .line 385
    .line 386
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 387
    .line 388
    .line 389
    move-result p0

    .line 390
    if-ne p0, v1, :cond_5

    .line 391
    .line 392
    goto :goto_3

    .line 393
    :cond_5
    move v0, v1

    .line 394
    goto :goto_3

    .line 395
    :cond_6
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 396
    .line 397
    .line 398
    move-result p0

    .line 399
    if-ne p0, v1, :cond_7

    .line 400
    .line 401
    const/4 v0, 0x1

    .line 402
    goto :goto_3

    .line 403
    :cond_7
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 404
    .line 405
    .line 406
    move-result p0

    .line 407
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 408
    .line 409
    .line 410
    move-result p1

    .line 411
    sub-int v0, p0, p1

    .line 412
    .line 413
    :goto_3
    return v0

    .line 414
    :pswitch_d
    check-cast p1, Lyf;

    .line 415
    .line 416
    check-cast p2, Lyf;

    .line 417
    .line 418
    iget p0, p2, Lyf;->b:I

    .line 419
    .line 420
    iget p1, p1, Lyf;->b:I

    .line 421
    .line 422
    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    .line 423
    .line 424
    .line 425
    move-result p0

    .line 426
    return p0

    .line 427
    :pswitch_e
    check-cast p1, Llw;

    .line 428
    .line 429
    check-cast p2, Llw;

    .line 430
    .line 431
    iget p0, p2, Llw;->j:I

    .line 432
    .line 433
    iget p1, p1, Llw;->j:I

    .line 434
    .line 435
    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    .line 436
    .line 437
    .line 438
    move-result p0

    .line 439
    return p0

    .line 440
    :pswitch_f
    check-cast p1, Ljava/lang/Integer;

    .line 441
    .line 442
    check-cast p2, Ljava/lang/Integer;

    .line 443
    .line 444
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 445
    .line 446
    .line 447
    move-result p0

    .line 448
    invoke-static {p0}, Ljava/lang/Integer;->bitCount(I)I

    .line 449
    .line 450
    .line 451
    move-result p0

    .line 452
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 453
    .line 454
    .line 455
    move-result p1

    .line 456
    invoke-static {p1}, Ljava/lang/Integer;->bitCount(I)I

    .line 457
    .line 458
    .line 459
    move-result p1

    .line 460
    sub-int/2addr p0, p1

    .line 461
    return p0

    .line 462
    nop

    .line 463
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
