.class Lcom/tom_roush/fontbox/cff/Type2CharString$1;
.super Lcom/tom_roush/fontbox/cff/CharStringHandler;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final synthetic a:Lcom/tom_roush/fontbox/cff/Type2CharString;


# direct methods
.method public constructor <init>(Lcom/tom_roush/fontbox/cff/Type2CharString;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/tom_roush/fontbox/cff/Type2CharString$1;->a:Lcom/tom_roush/fontbox/cff/Type2CharString;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final a(Ljava/util/ArrayList;Lcom/tom_roush/fontbox/cff/CharStringCommand;)Ljava/util/List;
    .locals 22

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 7
    .line 8
    .line 9
    move-result-object v3

    .line 10
    move-object/from16 v4, p0

    .line 11
    .line 12
    iget-object v4, v4, Lcom/tom_roush/fontbox/cff/Type2CharString$1;->a:Lcom/tom_roush/fontbox/cff/Type2CharString;

    .line 13
    .line 14
    iget v5, v4, Lcom/tom_roush/fontbox/cff/Type1CharString;->k:I

    .line 15
    .line 16
    const/4 v6, 0x1

    .line 17
    add-int/2addr v5, v6

    .line 18
    iput v5, v4, Lcom/tom_roush/fontbox/cff/Type1CharString;->k:I

    .line 19
    .line 20
    sget-object v5, Lcom/tom_roush/fontbox/cff/CharStringCommand;->c:Ljava/util/Map;

    .line 21
    .line 22
    iget-object v7, v1, Lcom/tom_roush/fontbox/cff/CharStringCommand;->a:Lcom/tom_roush/fontbox/cff/CharStringCommand$Key;

    .line 23
    .line 24
    invoke-interface {v5, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v5

    .line 28
    check-cast v5, Ljava/lang/String;

    .line 29
    .line 30
    const-string v7, "hstem"

    .line 31
    .line 32
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result v7

    .line 36
    const/4 v8, 0x2

    .line 37
    if-eqz v7, :cond_1

    .line 38
    .line 39
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 40
    .line 41
    .line 42
    move-result v1

    .line 43
    rem-int/2addr v1, v8

    .line 44
    if-eqz v1, :cond_0

    .line 45
    .line 46
    move v2, v6

    .line 47
    :cond_0
    invoke-virtual {v4, v0, v2}, Lcom/tom_roush/fontbox/cff/Type2CharString;->i(Ljava/util/ArrayList;Z)Ljava/util/List;

    .line 48
    .line 49
    .line 50
    goto/16 :goto_7

    .line 51
    .line 52
    :cond_1
    const-string v7, "vstem"

    .line 53
    .line 54
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 55
    .line 56
    .line 57
    move-result v7

    .line 58
    if-eqz v7, :cond_3

    .line 59
    .line 60
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 61
    .line 62
    .line 63
    move-result v1

    .line 64
    rem-int/2addr v1, v8

    .line 65
    if-eqz v1, :cond_2

    .line 66
    .line 67
    move v2, v6

    .line 68
    :cond_2
    invoke-virtual {v4, v0, v2}, Lcom/tom_roush/fontbox/cff/Type2CharString;->i(Ljava/util/ArrayList;Z)Ljava/util/List;

    .line 69
    .line 70
    .line 71
    goto/16 :goto_7

    .line 72
    .line 73
    :cond_3
    const-string v7, "vmoveto"

    .line 74
    .line 75
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 76
    .line 77
    .line 78
    move-result v7

    .line 79
    if-eqz v7, :cond_6

    .line 80
    .line 81
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 82
    .line 83
    .line 84
    move-result v3

    .line 85
    if-le v3, v6, :cond_4

    .line 86
    .line 87
    move v2, v6

    .line 88
    :cond_4
    invoke-virtual {v4, v0, v2}, Lcom/tom_roush/fontbox/cff/Type2CharString;->i(Ljava/util/ArrayList;Z)Ljava/util/List;

    .line 89
    .line 90
    .line 91
    move-result-object v0

    .line 92
    iget v2, v4, Lcom/tom_roush/fontbox/cff/Type2CharString;->n:I

    .line 93
    .line 94
    if-lez v2, :cond_5

    .line 95
    .line 96
    invoke-virtual {v4}, Lcom/tom_roush/fontbox/cff/Type2CharString;->j()V

    .line 97
    .line 98
    .line 99
    :cond_5
    iget v2, v4, Lcom/tom_roush/fontbox/cff/Type2CharString;->n:I

    .line 100
    .line 101
    add-int/2addr v2, v6

    .line 102
    iput v2, v4, Lcom/tom_roush/fontbox/cff/Type2CharString;->n:I

    .line 103
    .line 104
    invoke-virtual {v4, v0, v1}, Lcom/tom_roush/fontbox/cff/Type2CharString;->g(Ljava/util/List;Lcom/tom_roush/fontbox/cff/CharStringCommand;)V

    .line 105
    .line 106
    .line 107
    goto/16 :goto_7

    .line 108
    .line 109
    :cond_6
    const-string v7, "rlineto"

    .line 110
    .line 111
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 112
    .line 113
    .line 114
    move-result v7

    .line 115
    if-eqz v7, :cond_7

    .line 116
    .line 117
    invoke-static {v0, v8}, Lcom/tom_roush/fontbox/cff/Type2CharString;->n(Ljava/util/List;I)Ljava/util/ArrayList;

    .line 118
    .line 119
    .line 120
    move-result-object v0

    .line 121
    invoke-virtual {v4, v0, v1}, Lcom/tom_roush/fontbox/cff/Type2CharString;->h(Ljava/util/List;Lcom/tom_roush/fontbox/cff/CharStringCommand;)V

    .line 122
    .line 123
    .line 124
    goto/16 :goto_7

    .line 125
    .line 126
    :cond_7
    const-string v7, "hlineto"

    .line 127
    .line 128
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 129
    .line 130
    .line 131
    move-result v7

    .line 132
    if-eqz v7, :cond_8

    .line 133
    .line 134
    invoke-virtual {v4, v0, v6}, Lcom/tom_roush/fontbox/cff/Type2CharString;->l(Ljava/util/ArrayList;Z)V

    .line 135
    .line 136
    .line 137
    goto/16 :goto_7

    .line 138
    .line 139
    :cond_8
    const-string v7, "vlineto"

    .line 140
    .line 141
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 142
    .line 143
    .line 144
    move-result v7

    .line 145
    if-eqz v7, :cond_9

    .line 146
    .line 147
    invoke-virtual {v4, v0, v2}, Lcom/tom_roush/fontbox/cff/Type2CharString;->l(Ljava/util/ArrayList;Z)V

    .line 148
    .line 149
    .line 150
    goto/16 :goto_7

    .line 151
    .line 152
    :cond_9
    const-string v7, "rrcurveto"

    .line 153
    .line 154
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 155
    .line 156
    .line 157
    move-result v7

    .line 158
    const/4 v9, 0x6

    .line 159
    if-eqz v7, :cond_a

    .line 160
    .line 161
    invoke-static {v0, v9}, Lcom/tom_roush/fontbox/cff/Type2CharString;->n(Ljava/util/List;I)Ljava/util/ArrayList;

    .line 162
    .line 163
    .line 164
    move-result-object v0

    .line 165
    invoke-virtual {v4, v0, v1}, Lcom/tom_roush/fontbox/cff/Type2CharString;->h(Ljava/util/List;Lcom/tom_roush/fontbox/cff/CharStringCommand;)V

    .line 166
    .line 167
    .line 168
    goto/16 :goto_7

    .line 169
    .line 170
    :cond_a
    const-string v7, "endchar"

    .line 171
    .line 172
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 173
    .line 174
    .line 175
    move-result v7

    .line 176
    const/16 v10, 0xc

    .line 177
    .line 178
    const/4 v11, 0x4

    .line 179
    const/4 v12, 0x5

    .line 180
    if-eqz v7, :cond_e

    .line 181
    .line 182
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 183
    .line 184
    .line 185
    move-result v5

    .line 186
    if-eq v5, v12, :cond_c

    .line 187
    .line 188
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 189
    .line 190
    .line 191
    move-result v5

    .line 192
    if-ne v5, v6, :cond_b

    .line 193
    .line 194
    goto :goto_0

    .line 195
    :cond_b
    move v6, v2

    .line 196
    :cond_c
    :goto_0
    invoke-virtual {v4, v0, v6}, Lcom/tom_roush/fontbox/cff/Type2CharString;->i(Ljava/util/ArrayList;Z)Ljava/util/List;

    .line 197
    .line 198
    .line 199
    move-result-object v0

    .line 200
    invoke-virtual {v4}, Lcom/tom_roush/fontbox/cff/Type2CharString;->j()V

    .line 201
    .line 202
    .line 203
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 204
    .line 205
    .line 206
    move-result v5

    .line 207
    if-ne v5, v11, :cond_d

    .line 208
    .line 209
    invoke-interface {v0, v2, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 210
    .line 211
    .line 212
    new-instance v1, Lcom/tom_roush/fontbox/cff/CharStringCommand;

    .line 213
    .line 214
    invoke-direct {v1, v10, v9}, Lcom/tom_roush/fontbox/cff/CharStringCommand;-><init>(II)V

    .line 215
    .line 216
    .line 217
    invoke-virtual {v4, v0, v1}, Lcom/tom_roush/fontbox/cff/Type2CharString;->g(Ljava/util/List;Lcom/tom_roush/fontbox/cff/CharStringCommand;)V

    .line 218
    .line 219
    .line 220
    goto/16 :goto_7

    .line 221
    .line 222
    :cond_d
    invoke-virtual {v4, v0, v1}, Lcom/tom_roush/fontbox/cff/Type2CharString;->g(Ljava/util/List;Lcom/tom_roush/fontbox/cff/CharStringCommand;)V

    .line 223
    .line 224
    .line 225
    goto/16 :goto_7

    .line 226
    .line 227
    :cond_e
    const-string v7, "rmoveto"

    .line 228
    .line 229
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 230
    .line 231
    .line 232
    move-result v7

    .line 233
    if-eqz v7, :cond_11

    .line 234
    .line 235
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 236
    .line 237
    .line 238
    move-result v3

    .line 239
    if-le v3, v8, :cond_f

    .line 240
    .line 241
    move v2, v6

    .line 242
    :cond_f
    invoke-virtual {v4, v0, v2}, Lcom/tom_roush/fontbox/cff/Type2CharString;->i(Ljava/util/ArrayList;Z)Ljava/util/List;

    .line 243
    .line 244
    .line 245
    move-result-object v0

    .line 246
    iget v2, v4, Lcom/tom_roush/fontbox/cff/Type2CharString;->n:I

    .line 247
    .line 248
    if-lez v2, :cond_10

    .line 249
    .line 250
    invoke-virtual {v4}, Lcom/tom_roush/fontbox/cff/Type2CharString;->j()V

    .line 251
    .line 252
    .line 253
    :cond_10
    iget v2, v4, Lcom/tom_roush/fontbox/cff/Type2CharString;->n:I

    .line 254
    .line 255
    add-int/2addr v2, v6

    .line 256
    iput v2, v4, Lcom/tom_roush/fontbox/cff/Type2CharString;->n:I

    .line 257
    .line 258
    invoke-virtual {v4, v0, v1}, Lcom/tom_roush/fontbox/cff/Type2CharString;->g(Ljava/util/List;Lcom/tom_roush/fontbox/cff/CharStringCommand;)V

    .line 259
    .line 260
    .line 261
    goto/16 :goto_7

    .line 262
    .line 263
    :cond_11
    const-string v7, "hmoveto"

    .line 264
    .line 265
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 266
    .line 267
    .line 268
    move-result v7

    .line 269
    if-eqz v7, :cond_14

    .line 270
    .line 271
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 272
    .line 273
    .line 274
    move-result v3

    .line 275
    if-le v3, v6, :cond_12

    .line 276
    .line 277
    move v2, v6

    .line 278
    :cond_12
    invoke-virtual {v4, v0, v2}, Lcom/tom_roush/fontbox/cff/Type2CharString;->i(Ljava/util/ArrayList;Z)Ljava/util/List;

    .line 279
    .line 280
    .line 281
    move-result-object v0

    .line 282
    iget v2, v4, Lcom/tom_roush/fontbox/cff/Type2CharString;->n:I

    .line 283
    .line 284
    if-lez v2, :cond_13

    .line 285
    .line 286
    invoke-virtual {v4}, Lcom/tom_roush/fontbox/cff/Type2CharString;->j()V

    .line 287
    .line 288
    .line 289
    :cond_13
    iget v2, v4, Lcom/tom_roush/fontbox/cff/Type2CharString;->n:I

    .line 290
    .line 291
    add-int/2addr v2, v6

    .line 292
    iput v2, v4, Lcom/tom_roush/fontbox/cff/Type2CharString;->n:I

    .line 293
    .line 294
    invoke-virtual {v4, v0, v1}, Lcom/tom_roush/fontbox/cff/Type2CharString;->g(Ljava/util/List;Lcom/tom_roush/fontbox/cff/CharStringCommand;)V

    .line 295
    .line 296
    .line 297
    goto/16 :goto_7

    .line 298
    .line 299
    :cond_14
    const-string v7, "vhcurveto"

    .line 300
    .line 301
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 302
    .line 303
    .line 304
    move-result v7

    .line 305
    if-eqz v7, :cond_15

    .line 306
    .line 307
    invoke-virtual {v4, v0, v2}, Lcom/tom_roush/fontbox/cff/Type2CharString;->k(Ljava/util/ArrayList;Z)V

    .line 308
    .line 309
    .line 310
    goto/16 :goto_7

    .line 311
    .line 312
    :cond_15
    const-string v7, "hvcurveto"

    .line 313
    .line 314
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 315
    .line 316
    .line 317
    move-result v7

    .line 318
    if-eqz v7, :cond_16

    .line 319
    .line 320
    invoke-virtual {v4, v0, v6}, Lcom/tom_roush/fontbox/cff/Type2CharString;->k(Ljava/util/ArrayList;Z)V

    .line 321
    .line 322
    .line 323
    goto/16 :goto_7

    .line 324
    .line 325
    :cond_16
    const-string v7, "hflex"

    .line 326
    .line 327
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 328
    .line 329
    .line 330
    move-result v7

    .line 331
    const/4 v13, 0x3

    .line 332
    const/4 v14, 0x7

    .line 333
    const/16 v15, 0x8

    .line 334
    .line 335
    if-eqz v7, :cond_17

    .line 336
    .line 337
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 338
    .line 339
    .line 340
    move-result v1

    .line 341
    if-lt v1, v14, :cond_29

    .line 342
    .line 343
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 344
    .line 345
    .line 346
    move-result-object v1

    .line 347
    check-cast v1, Ljava/lang/Number;

    .line 348
    .line 349
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 350
    .line 351
    .line 352
    move-result-object v5

    .line 353
    check-cast v5, Ljava/lang/Number;

    .line 354
    .line 355
    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 356
    .line 357
    .line 358
    move-result-object v7

    .line 359
    check-cast v7, Ljava/lang/Number;

    .line 360
    .line 361
    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 362
    .line 363
    .line 364
    move-result-object v10

    .line 365
    check-cast v10, Ljava/lang/Number;

    .line 366
    .line 367
    new-array v14, v9, [Ljava/lang/Number;

    .line 368
    .line 369
    aput-object v1, v14, v2

    .line 370
    .line 371
    aput-object v3, v14, v6

    .line 372
    .line 373
    aput-object v5, v14, v8

    .line 374
    .line 375
    aput-object v7, v14, v13

    .line 376
    .line 377
    aput-object v10, v14, v11

    .line 378
    .line 379
    aput-object v3, v14, v12

    .line 380
    .line 381
    invoke-static {v14}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 382
    .line 383
    .line 384
    move-result-object v1

    .line 385
    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 386
    .line 387
    .line 388
    move-result-object v5

    .line 389
    check-cast v5, Ljava/lang/Number;

    .line 390
    .line 391
    invoke-virtual {v0, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 392
    .line 393
    .line 394
    move-result-object v7

    .line 395
    check-cast v7, Ljava/lang/Number;

    .line 396
    .line 397
    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 398
    .line 399
    .line 400
    move-result-object v10

    .line 401
    check-cast v10, Ljava/lang/Number;

    .line 402
    .line 403
    invoke-virtual {v10}, Ljava/lang/Number;->floatValue()F

    .line 404
    .line 405
    .line 406
    move-result v10

    .line 407
    neg-float v10, v10

    .line 408
    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 409
    .line 410
    .line 411
    move-result-object v10

    .line 412
    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 413
    .line 414
    .line 415
    move-result-object v0

    .line 416
    check-cast v0, Ljava/lang/Number;

    .line 417
    .line 418
    new-array v9, v9, [Ljava/lang/Number;

    .line 419
    .line 420
    aput-object v5, v9, v2

    .line 421
    .line 422
    aput-object v3, v9, v6

    .line 423
    .line 424
    aput-object v7, v9, v8

    .line 425
    .line 426
    aput-object v10, v9, v13

    .line 427
    .line 428
    aput-object v0, v9, v11

    .line 429
    .line 430
    aput-object v3, v9, v12

    .line 431
    .line 432
    invoke-static {v9}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 433
    .line 434
    .line 435
    move-result-object v0

    .line 436
    new-array v3, v8, [Ljava/util/List;

    .line 437
    .line 438
    aput-object v1, v3, v2

    .line 439
    .line 440
    aput-object v0, v3, v6

    .line 441
    .line 442
    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 443
    .line 444
    .line 445
    move-result-object v0

    .line 446
    new-instance v1, Lcom/tom_roush/fontbox/cff/CharStringCommand;

    .line 447
    .line 448
    invoke-direct {v1, v15}, Lcom/tom_roush/fontbox/cff/CharStringCommand;-><init>(I)V

    .line 449
    .line 450
    .line 451
    invoke-virtual {v4, v0, v1}, Lcom/tom_roush/fontbox/cff/Type2CharString;->h(Ljava/util/List;Lcom/tom_roush/fontbox/cff/CharStringCommand;)V

    .line 452
    .line 453
    .line 454
    goto/16 :goto_7

    .line 455
    .line 456
    :cond_17
    const-string v7, "flex"

    .line 457
    .line 458
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 459
    .line 460
    .line 461
    move-result v7

    .line 462
    if-eqz v7, :cond_18

    .line 463
    .line 464
    invoke-virtual {v0, v2, v9}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    .line 465
    .line 466
    .line 467
    move-result-object v1

    .line 468
    invoke-virtual {v0, v9, v10}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    .line 469
    .line 470
    .line 471
    move-result-object v0

    .line 472
    new-array v3, v8, [Ljava/util/List;

    .line 473
    .line 474
    aput-object v1, v3, v2

    .line 475
    .line 476
    aput-object v0, v3, v6

    .line 477
    .line 478
    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 479
    .line 480
    .line 481
    move-result-object v0

    .line 482
    new-instance v1, Lcom/tom_roush/fontbox/cff/CharStringCommand;

    .line 483
    .line 484
    invoke-direct {v1, v15}, Lcom/tom_roush/fontbox/cff/CharStringCommand;-><init>(I)V

    .line 485
    .line 486
    .line 487
    invoke-virtual {v4, v0, v1}, Lcom/tom_roush/fontbox/cff/Type2CharString;->h(Ljava/util/List;Lcom/tom_roush/fontbox/cff/CharStringCommand;)V

    .line 488
    .line 489
    .line 490
    goto/16 :goto_7

    .line 491
    .line 492
    :cond_18
    const-string v7, "hflex1"

    .line 493
    .line 494
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 495
    .line 496
    .line 497
    move-result v7

    .line 498
    const/16 v10, 0x9

    .line 499
    .line 500
    if-eqz v7, :cond_19

    .line 501
    .line 502
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 503
    .line 504
    .line 505
    move-result v1

    .line 506
    if-lt v1, v10, :cond_29

    .line 507
    .line 508
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 509
    .line 510
    .line 511
    move-result-object v1

    .line 512
    check-cast v1, Ljava/lang/Number;

    .line 513
    .line 514
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 515
    .line 516
    .line 517
    move-result-object v5

    .line 518
    check-cast v5, Ljava/lang/Number;

    .line 519
    .line 520
    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 521
    .line 522
    .line 523
    move-result-object v7

    .line 524
    check-cast v7, Ljava/lang/Number;

    .line 525
    .line 526
    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 527
    .line 528
    .line 529
    move-result-object v10

    .line 530
    check-cast v10, Ljava/lang/Number;

    .line 531
    .line 532
    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 533
    .line 534
    .line 535
    move-result-object v16

    .line 536
    check-cast v16, Ljava/lang/Number;

    .line 537
    .line 538
    move/from16 p0, v11

    .line 539
    .line 540
    new-array v11, v9, [Ljava/lang/Number;

    .line 541
    .line 542
    aput-object v1, v11, v2

    .line 543
    .line 544
    aput-object v5, v11, v6

    .line 545
    .line 546
    aput-object v7, v11, v8

    .line 547
    .line 548
    aput-object v10, v11, v13

    .line 549
    .line 550
    aput-object v16, v11, p0

    .line 551
    .line 552
    aput-object v3, v11, v12

    .line 553
    .line 554
    invoke-static {v11}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 555
    .line 556
    .line 557
    move-result-object v1

    .line 558
    invoke-virtual {v0, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 559
    .line 560
    .line 561
    move-result-object v5

    .line 562
    check-cast v5, Ljava/lang/Number;

    .line 563
    .line 564
    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 565
    .line 566
    .line 567
    move-result-object v7

    .line 568
    check-cast v7, Ljava/lang/Number;

    .line 569
    .line 570
    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 571
    .line 572
    .line 573
    move-result-object v10

    .line 574
    check-cast v10, Ljava/lang/Number;

    .line 575
    .line 576
    invoke-virtual {v0, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 577
    .line 578
    .line 579
    move-result-object v0

    .line 580
    check-cast v0, Ljava/lang/Number;

    .line 581
    .line 582
    new-array v9, v9, [Ljava/lang/Number;

    .line 583
    .line 584
    aput-object v5, v9, v2

    .line 585
    .line 586
    aput-object v3, v9, v6

    .line 587
    .line 588
    aput-object v7, v9, v8

    .line 589
    .line 590
    aput-object v10, v9, v13

    .line 591
    .line 592
    aput-object v0, v9, p0

    .line 593
    .line 594
    aput-object v3, v9, v12

    .line 595
    .line 596
    invoke-static {v9}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 597
    .line 598
    .line 599
    move-result-object v0

    .line 600
    new-array v3, v8, [Ljava/util/List;

    .line 601
    .line 602
    aput-object v1, v3, v2

    .line 603
    .line 604
    aput-object v0, v3, v6

    .line 605
    .line 606
    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 607
    .line 608
    .line 609
    move-result-object v0

    .line 610
    new-instance v1, Lcom/tom_roush/fontbox/cff/CharStringCommand;

    .line 611
    .line 612
    invoke-direct {v1, v15}, Lcom/tom_roush/fontbox/cff/CharStringCommand;-><init>(I)V

    .line 613
    .line 614
    .line 615
    invoke-virtual {v4, v0, v1}, Lcom/tom_roush/fontbox/cff/Type2CharString;->h(Ljava/util/List;Lcom/tom_roush/fontbox/cff/CharStringCommand;)V

    .line 616
    .line 617
    .line 618
    goto/16 :goto_7

    .line 619
    .line 620
    :cond_19
    const-string v3, "flex1"

    .line 621
    .line 622
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 623
    .line 624
    .line 625
    move-result v3

    .line 626
    if-eqz v3, :cond_1d

    .line 627
    .line 628
    move v1, v2

    .line 629
    move v3, v1

    .line 630
    move v5, v3

    .line 631
    :goto_1
    if-ge v1, v12, :cond_1a

    .line 632
    .line 633
    mul-int/lit8 v7, v1, 0x2

    .line 634
    .line 635
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 636
    .line 637
    .line 638
    move-result-object v11

    .line 639
    check-cast v11, Ljava/lang/Number;

    .line 640
    .line 641
    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    .line 642
    .line 643
    .line 644
    move-result v11

    .line 645
    add-int/2addr v3, v11

    .line 646
    add-int/2addr v7, v6

    .line 647
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 648
    .line 649
    .line 650
    move-result-object v7

    .line 651
    check-cast v7, Ljava/lang/Number;

    .line 652
    .line 653
    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    .line 654
    .line 655
    .line 656
    move-result v7

    .line 657
    add-int/2addr v5, v7

    .line 658
    add-int/lit8 v1, v1, 0x1

    .line 659
    .line 660
    goto :goto_1

    .line 661
    :cond_1a
    invoke-virtual {v0, v2, v9}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    .line 662
    .line 663
    .line 664
    move-result-object v1

    .line 665
    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 666
    .line 667
    .line 668
    move-result-object v7

    .line 669
    move-object/from16 v16, v7

    .line 670
    .line 671
    check-cast v16, Ljava/lang/Number;

    .line 672
    .line 673
    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 674
    .line 675
    .line 676
    move-result-object v7

    .line 677
    move-object/from16 v17, v7

    .line 678
    .line 679
    check-cast v17, Ljava/lang/Number;

    .line 680
    .line 681
    invoke-virtual {v0, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 682
    .line 683
    .line 684
    move-result-object v7

    .line 685
    move-object/from16 v18, v7

    .line 686
    .line 687
    check-cast v18, Ljava/lang/Number;

    .line 688
    .line 689
    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 690
    .line 691
    .line 692
    move-result-object v7

    .line 693
    move-object/from16 v19, v7

    .line 694
    .line 695
    check-cast v19, Ljava/lang/Number;

    .line 696
    .line 697
    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    .line 698
    .line 699
    .line 700
    move-result v7

    .line 701
    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    .line 702
    .line 703
    .line 704
    move-result v9

    .line 705
    const/16 v10, 0xa

    .line 706
    .line 707
    if-le v7, v9, :cond_1b

    .line 708
    .line 709
    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 710
    .line 711
    .line 712
    move-result-object v7

    .line 713
    check-cast v7, Ljava/lang/Number;

    .line 714
    .line 715
    :goto_2
    move-object/from16 v20, v7

    .line 716
    .line 717
    goto :goto_3

    .line 718
    :cond_1b
    neg-int v7, v3

    .line 719
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 720
    .line 721
    .line 722
    move-result-object v7

    .line 723
    goto :goto_2

    .line 724
    :goto_3
    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    .line 725
    .line 726
    .line 727
    move-result v3

    .line 728
    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    .line 729
    .line 730
    .line 731
    move-result v7

    .line 732
    if-le v3, v7, :cond_1c

    .line 733
    .line 734
    neg-int v0, v5

    .line 735
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 736
    .line 737
    .line 738
    move-result-object v0

    .line 739
    :goto_4
    move-object/from16 v21, v0

    .line 740
    .line 741
    goto :goto_5

    .line 742
    :cond_1c
    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 743
    .line 744
    .line 745
    move-result-object v0

    .line 746
    check-cast v0, Ljava/lang/Number;

    .line 747
    .line 748
    goto :goto_4

    .line 749
    :goto_5
    filled-new-array/range {v16 .. v21}, [Ljava/lang/Number;

    .line 750
    .line 751
    .line 752
    move-result-object v0

    .line 753
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 754
    .line 755
    .line 756
    move-result-object v0

    .line 757
    new-array v3, v8, [Ljava/util/List;

    .line 758
    .line 759
    aput-object v1, v3, v2

    .line 760
    .line 761
    aput-object v0, v3, v6

    .line 762
    .line 763
    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 764
    .line 765
    .line 766
    move-result-object v0

    .line 767
    new-instance v1, Lcom/tom_roush/fontbox/cff/CharStringCommand;

    .line 768
    .line 769
    invoke-direct {v1, v15}, Lcom/tom_roush/fontbox/cff/CharStringCommand;-><init>(I)V

    .line 770
    .line 771
    .line 772
    invoke-virtual {v4, v0, v1}, Lcom/tom_roush/fontbox/cff/Type2CharString;->h(Ljava/util/List;Lcom/tom_roush/fontbox/cff/CharStringCommand;)V

    .line 773
    .line 774
    .line 775
    goto/16 :goto_7

    .line 776
    .line 777
    :cond_1d
    const-string v3, "hstemhm"

    .line 778
    .line 779
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 780
    .line 781
    .line 782
    move-result v3

    .line 783
    if-eqz v3, :cond_1f

    .line 784
    .line 785
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 786
    .line 787
    .line 788
    move-result v1

    .line 789
    rem-int/2addr v1, v8

    .line 790
    if-eqz v1, :cond_1e

    .line 791
    .line 792
    move v2, v6

    .line 793
    :cond_1e
    invoke-virtual {v4, v0, v2}, Lcom/tom_roush/fontbox/cff/Type2CharString;->i(Ljava/util/ArrayList;Z)Ljava/util/List;

    .line 794
    .line 795
    .line 796
    goto/16 :goto_7

    .line 797
    .line 798
    :cond_1f
    const-string v3, "hintmask"

    .line 799
    .line 800
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 801
    .line 802
    .line 803
    move-result v3

    .line 804
    if-nez v3, :cond_27

    .line 805
    .line 806
    const-string v3, "cntrmask"

    .line 807
    .line 808
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 809
    .line 810
    .line 811
    move-result v3

    .line 812
    if-eqz v3, :cond_20

    .line 813
    .line 814
    goto/16 :goto_6

    .line 815
    .line 816
    :cond_20
    const-string v3, "vstemhm"

    .line 817
    .line 818
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 819
    .line 820
    .line 821
    move-result v3

    .line 822
    if-eqz v3, :cond_22

    .line 823
    .line 824
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 825
    .line 826
    .line 827
    move-result v1

    .line 828
    rem-int/2addr v1, v8

    .line 829
    if-eqz v1, :cond_21

    .line 830
    .line 831
    move v2, v6

    .line 832
    :cond_21
    invoke-virtual {v4, v0, v2}, Lcom/tom_roush/fontbox/cff/Type2CharString;->i(Ljava/util/ArrayList;Z)Ljava/util/List;

    .line 833
    .line 834
    .line 835
    goto/16 :goto_7

    .line 836
    .line 837
    :cond_22
    const-string v3, "rcurveline"

    .line 838
    .line 839
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 840
    .line 841
    .line 842
    move-result v3

    .line 843
    if-eqz v3, :cond_23

    .line 844
    .line 845
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 846
    .line 847
    .line 848
    move-result v1

    .line 849
    if-lt v1, v8, :cond_29

    .line 850
    .line 851
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 852
    .line 853
    .line 854
    move-result v1

    .line 855
    sub-int/2addr v1, v8

    .line 856
    invoke-virtual {v0, v2, v1}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    .line 857
    .line 858
    .line 859
    move-result-object v1

    .line 860
    invoke-static {v1, v9}, Lcom/tom_roush/fontbox/cff/Type2CharString;->n(Ljava/util/List;I)Ljava/util/ArrayList;

    .line 861
    .line 862
    .line 863
    move-result-object v1

    .line 864
    new-instance v2, Lcom/tom_roush/fontbox/cff/CharStringCommand;

    .line 865
    .line 866
    invoke-direct {v2, v15}, Lcom/tom_roush/fontbox/cff/CharStringCommand;-><init>(I)V

    .line 867
    .line 868
    .line 869
    invoke-virtual {v4, v1, v2}, Lcom/tom_roush/fontbox/cff/Type2CharString;->h(Ljava/util/List;Lcom/tom_roush/fontbox/cff/CharStringCommand;)V

    .line 870
    .line 871
    .line 872
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 873
    .line 874
    .line 875
    move-result v1

    .line 876
    sub-int/2addr v1, v8

    .line 877
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 878
    .line 879
    .line 880
    move-result v2

    .line 881
    invoke-virtual {v0, v1, v2}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    .line 882
    .line 883
    .line 884
    move-result-object v0

    .line 885
    new-instance v1, Lcom/tom_roush/fontbox/cff/CharStringCommand;

    .line 886
    .line 887
    invoke-direct {v1, v12}, Lcom/tom_roush/fontbox/cff/CharStringCommand;-><init>(I)V

    .line 888
    .line 889
    .line 890
    invoke-virtual {v4, v0, v1}, Lcom/tom_roush/fontbox/cff/Type2CharString;->g(Ljava/util/List;Lcom/tom_roush/fontbox/cff/CharStringCommand;)V

    .line 891
    .line 892
    .line 893
    goto :goto_7

    .line 894
    :cond_23
    const-string v3, "rlinecurve"

    .line 895
    .line 896
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 897
    .line 898
    .line 899
    move-result v3

    .line 900
    if-eqz v3, :cond_24

    .line 901
    .line 902
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 903
    .line 904
    .line 905
    move-result v1

    .line 906
    if-lt v1, v9, :cond_29

    .line 907
    .line 908
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 909
    .line 910
    .line 911
    move-result v1

    .line 912
    sub-int/2addr v1, v9

    .line 913
    invoke-virtual {v0, v2, v1}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    .line 914
    .line 915
    .line 916
    move-result-object v1

    .line 917
    invoke-static {v1, v8}, Lcom/tom_roush/fontbox/cff/Type2CharString;->n(Ljava/util/List;I)Ljava/util/ArrayList;

    .line 918
    .line 919
    .line 920
    move-result-object v1

    .line 921
    new-instance v2, Lcom/tom_roush/fontbox/cff/CharStringCommand;

    .line 922
    .line 923
    invoke-direct {v2, v12}, Lcom/tom_roush/fontbox/cff/CharStringCommand;-><init>(I)V

    .line 924
    .line 925
    .line 926
    invoke-virtual {v4, v1, v2}, Lcom/tom_roush/fontbox/cff/Type2CharString;->h(Ljava/util/List;Lcom/tom_roush/fontbox/cff/CharStringCommand;)V

    .line 927
    .line 928
    .line 929
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 930
    .line 931
    .line 932
    move-result v1

    .line 933
    sub-int/2addr v1, v9

    .line 934
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 935
    .line 936
    .line 937
    move-result v2

    .line 938
    invoke-virtual {v0, v1, v2}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    .line 939
    .line 940
    .line 941
    move-result-object v0

    .line 942
    new-instance v1, Lcom/tom_roush/fontbox/cff/CharStringCommand;

    .line 943
    .line 944
    invoke-direct {v1, v15}, Lcom/tom_roush/fontbox/cff/CharStringCommand;-><init>(I)V

    .line 945
    .line 946
    .line 947
    invoke-virtual {v4, v0, v1}, Lcom/tom_roush/fontbox/cff/Type2CharString;->g(Ljava/util/List;Lcom/tom_roush/fontbox/cff/CharStringCommand;)V

    .line 948
    .line 949
    .line 950
    goto :goto_7

    .line 951
    :cond_24
    const-string v3, "vvcurveto"

    .line 952
    .line 953
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 954
    .line 955
    .line 956
    move-result v3

    .line 957
    if-eqz v3, :cond_25

    .line 958
    .line 959
    invoke-virtual {v4, v0, v2}, Lcom/tom_roush/fontbox/cff/Type2CharString;->m(Ljava/util/ArrayList;Z)V

    .line 960
    .line 961
    .line 962
    goto :goto_7

    .line 963
    :cond_25
    const-string v2, "hhcurveto"

    .line 964
    .line 965
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 966
    .line 967
    .line 968
    move-result v2

    .line 969
    if-eqz v2, :cond_26

    .line 970
    .line 971
    invoke-virtual {v4, v0, v6}, Lcom/tom_roush/fontbox/cff/Type2CharString;->m(Ljava/util/ArrayList;Z)V

    .line 972
    .line 973
    .line 974
    goto :goto_7

    .line 975
    :cond_26
    invoke-virtual {v4, v0, v1}, Lcom/tom_roush/fontbox/cff/Type2CharString;->g(Ljava/util/List;Lcom/tom_roush/fontbox/cff/CharStringCommand;)V

    .line 976
    .line 977
    .line 978
    goto :goto_7

    .line 979
    :cond_27
    :goto_6
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 980
    .line 981
    .line 982
    move-result v1

    .line 983
    rem-int/2addr v1, v8

    .line 984
    if-eqz v1, :cond_28

    .line 985
    .line 986
    move v2, v6

    .line 987
    :cond_28
    invoke-virtual {v4, v0, v2}, Lcom/tom_roush/fontbox/cff/Type2CharString;->i(Ljava/util/ArrayList;Z)Ljava/util/List;

    .line 988
    .line 989
    .line 990
    move-result-object v0

    .line 991
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 992
    .line 993
    .line 994
    :cond_29
    :goto_7
    const/4 v0, 0x0

    .line 995
    return-object v0
.end method
