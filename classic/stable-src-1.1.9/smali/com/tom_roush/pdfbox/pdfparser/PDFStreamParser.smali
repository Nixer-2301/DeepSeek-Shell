.class public Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;
.super Lcom/tom_roush/pdfbox/pdfparser/BaseParser;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final e:Ljava/util/ArrayList;

.field public final f:[B


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/contentstream/PDContentStream;)V
    .locals 1

    .line 30
    new-instance v0, Lcom/tom_roush/pdfbox/pdfparser/InputStreamSource;

    invoke-interface {p1}, Lcom/tom_roush/pdfbox/contentstream/PDContentStream;->c()Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/tom_roush/pdfbox/pdfparser/InputStreamSource;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p0, v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;-><init>(Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;)V

    .line 31
    new-instance p1, Ljava/util/ArrayList;

    const/16 v0, 0x64

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;->e:Ljava/util/ArrayList;

    const/16 p1, 0xa

    .line 32
    new-array p1, p1, [B

    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;->f:[B

    return-void
.end method

.method public constructor <init>([B)V
    .locals 2

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/pdfparser/RandomAccessSource;

    .line 2
    .line 3
    new-instance v1, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;

    .line 4
    .line 5
    invoke-direct {v1, p1}, Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;-><init>([B)V

    .line 6
    .line 7
    .line 8
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/pdfparser/RandomAccessSource;-><init>(Lcom/tom_roush/pdfbox/io/RandomAccessBuffer;)V

    .line 9
    .line 10
    .line 11
    invoke-direct {p0, v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;-><init>(Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;)V

    .line 12
    .line 13
    .line 14
    new-instance p1, Ljava/util/ArrayList;

    .line 15
    .line 16
    const/16 v0, 0x64

    .line 17
    .line 18
    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 19
    .line 20
    .line 21
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;->e:Ljava/util/ArrayList;

    .line 22
    .line 23
    const/16 p1, 0xa

    .line 24
    .line 25
    new-array p1, p1, [B

    .line 26
    .line 27
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;->f:[B

    .line 28
    .line 29
    return-void
.end method


# virtual methods
.method public final w()Ljava/lang/Object;
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 4
    .line 5
    .line 6
    iget-object v1, v0, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->b:Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;

    .line 7
    .line 8
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->a()Z

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    if-eqz v2, :cond_0

    .line 13
    .line 14
    goto/16 :goto_2

    .line 15
    .line 16
    :cond_0
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->peek()I

    .line 17
    .line 18
    .line 19
    move-result v2

    .line 20
    int-to-char v2, v2

    .line 21
    const/16 v3, 0x28

    .line 22
    .line 23
    if-eq v2, v3, :cond_32

    .line 24
    .line 25
    const/16 v4, 0x2b

    .line 26
    .line 27
    const/4 v6, 0x0

    .line 28
    if-eq v2, v4, :cond_2a

    .line 29
    .line 30
    const/16 v4, 0x3c

    .line 31
    .line 32
    if-eq v2, v4, :cond_28

    .line 33
    .line 34
    const/16 v7, 0x42

    .line 35
    .line 36
    const-string v8, "PdfBox-Android"

    .line 37
    .line 38
    if-eq v2, v7, :cond_22

    .line 39
    .line 40
    const/4 v7, -0x1

    .line 41
    const/16 v9, 0x49

    .line 42
    .line 43
    if-eq v2, v9, :cond_e

    .line 44
    .line 45
    const/16 v8, 0x5b

    .line 46
    .line 47
    if-eq v2, v8, :cond_d

    .line 48
    .line 49
    sget-object v9, Lcom/tom_roush/pdfbox/cos/COSNull;->c:Lcom/tom_roush/pdfbox/cos/COSNull;

    .line 50
    .line 51
    const/16 v10, 0x5d

    .line 52
    .line 53
    if-eq v2, v10, :cond_c

    .line 54
    .line 55
    const/16 v11, 0x66

    .line 56
    .line 57
    if-eq v2, v11, :cond_9

    .line 58
    .line 59
    const/16 v11, 0x6e

    .line 60
    .line 61
    if-eq v2, v11, :cond_7

    .line 62
    .line 63
    const/16 v9, 0x74

    .line 64
    .line 65
    if-eq v2, v9, :cond_9

    .line 66
    .line 67
    packed-switch v2, :pswitch_data_0

    .line 68
    .line 69
    .line 70
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->u()V

    .line 71
    .line 72
    .line 73
    new-instance v0, Ljava/lang/StringBuilder;

    .line 74
    .line 75
    const/4 v2, 0x4

    .line 76
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 77
    .line 78
    .line 79
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->peek()I

    .line 80
    .line 81
    .line 82
    move-result v2

    .line 83
    :goto_0
    if-eq v2, v7, :cond_5

    .line 84
    .line 85
    invoke-static {v2}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->g(I)Z

    .line 86
    .line 87
    .line 88
    move-result v5

    .line 89
    if-nez v5, :cond_5

    .line 90
    .line 91
    if-ne v2, v10, :cond_1

    .line 92
    .line 93
    goto :goto_1

    .line 94
    :cond_1
    if-eq v2, v8, :cond_5

    .line 95
    .line 96
    if-eq v2, v4, :cond_5

    .line 97
    .line 98
    if-eq v2, v3, :cond_5

    .line 99
    .line 100
    const/16 v5, 0x2f

    .line 101
    .line 102
    if-eq v2, v5, :cond_5

    .line 103
    .line 104
    const/16 v5, 0x30

    .line 105
    .line 106
    if-lt v2, v5, :cond_2

    .line 107
    .line 108
    const/16 v6, 0x39

    .line 109
    .line 110
    if-le v2, v6, :cond_5

    .line 111
    .line 112
    :cond_2
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 113
    .line 114
    .line 115
    move-result v2

    .line 116
    int-to-char v2, v2

    .line 117
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->peek()I

    .line 118
    .line 119
    .line 120
    move-result v6

    .line 121
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 122
    .line 123
    .line 124
    const/16 v9, 0x64

    .line 125
    .line 126
    if-ne v2, v9, :cond_4

    .line 127
    .line 128
    if-eq v6, v5, :cond_3

    .line 129
    .line 130
    const/16 v2, 0x31

    .line 131
    .line 132
    if-ne v6, v2, :cond_4

    .line 133
    .line 134
    :cond_3
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 135
    .line 136
    .line 137
    move-result v2

    .line 138
    int-to-char v2, v2

    .line 139
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 140
    .line 141
    .line 142
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->peek()I

    .line 143
    .line 144
    .line 145
    move-result v2

    .line 146
    goto :goto_0

    .line 147
    :cond_4
    move v2, v6

    .line 148
    goto :goto_0

    .line 149
    :cond_5
    :goto_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 150
    .line 151
    .line 152
    move-result-object v0

    .line 153
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 154
    .line 155
    .line 156
    move-result-object v0

    .line 157
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 158
    .line 159
    .line 160
    move-result v1

    .line 161
    if-lez v1, :cond_6

    .line 162
    .line 163
    invoke-static {v0}, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;->a(Ljava/lang/String;)Lcom/tom_roush/pdfbox/contentstream/operator/Operator;

    .line 164
    .line 165
    .line 166
    move-result-object v0

    .line 167
    return-object v0

    .line 168
    :cond_6
    :goto_2
    const/4 v0, 0x0

    .line 169
    return-object v0

    .line 170
    :pswitch_0
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->j()Lcom/tom_roush/pdfbox/cos/COSName;

    .line 171
    .line 172
    .line 173
    move-result-object v0

    .line 174
    return-object v0

    .line 175
    :cond_7
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->s()Ljava/lang/String;

    .line 176
    .line 177
    .line 178
    move-result-object v0

    .line 179
    const-string v1, "null"

    .line 180
    .line 181
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 182
    .line 183
    .line 184
    move-result v1

    .line 185
    if-eqz v1, :cond_8

    .line 186
    .line 187
    return-object v9

    .line 188
    :cond_8
    invoke-static {v0}, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;->a(Ljava/lang/String;)Lcom/tom_roush/pdfbox/contentstream/operator/Operator;

    .line 189
    .line 190
    .line 191
    move-result-object v0

    .line 192
    return-object v0

    .line 193
    :cond_9
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->s()Ljava/lang/String;

    .line 194
    .line 195
    .line 196
    move-result-object v0

    .line 197
    const-string v1, "true"

    .line 198
    .line 199
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 200
    .line 201
    .line 202
    move-result v1

    .line 203
    if-eqz v1, :cond_a

    .line 204
    .line 205
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSBoolean;->l:Lcom/tom_roush/pdfbox/cos/COSBoolean;

    .line 206
    .line 207
    return-object v0

    .line 208
    :cond_a
    const-string v1, "false"

    .line 209
    .line 210
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 211
    .line 212
    .line 213
    move-result v1

    .line 214
    if-eqz v1, :cond_b

    .line 215
    .line 216
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSBoolean;->m:Lcom/tom_roush/pdfbox/cos/COSBoolean;

    .line 217
    .line 218
    return-object v0

    .line 219
    :cond_b
    invoke-static {v0}, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;->a(Ljava/lang/String;)Lcom/tom_roush/pdfbox/contentstream/operator/Operator;

    .line 220
    .line 221
    .line 222
    move-result-object v0

    .line 223
    return-object v0

    .line 224
    :cond_c
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 225
    .line 226
    .line 227
    return-object v9

    .line 228
    :cond_d
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->h()Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 229
    .line 230
    .line 231
    move-result-object v0

    .line 232
    return-object v0

    .line 233
    :cond_e
    new-instance v2, Ljava/lang/StringBuilder;

    .line 234
    .line 235
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 236
    .line 237
    .line 238
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 239
    .line 240
    .line 241
    move-result v3

    .line 242
    int-to-char v3, v3

    .line 243
    invoke-static {v3}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    .line 244
    .line 245
    .line 246
    move-result-object v3

    .line 247
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 248
    .line 249
    .line 250
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 251
    .line 252
    .line 253
    move-result v3

    .line 254
    int-to-char v3, v3

    .line 255
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 256
    .line 257
    .line 258
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 259
    .line 260
    .line 261
    move-result-object v2

    .line 262
    const-string v3, "ID"

    .line 263
    .line 264
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 265
    .line 266
    .line 267
    move-result v4

    .line 268
    if-eqz v4, :cond_21

    .line 269
    .line 270
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    .line 271
    .line 272
    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 273
    .line 274
    .line 275
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->peek()I

    .line 276
    .line 277
    .line 278
    move-result v4

    .line 279
    invoke-static {v4}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->g(I)Z

    .line 280
    .line 281
    .line 282
    move-result v4

    .line 283
    if-eqz v4, :cond_f

    .line 284
    .line 285
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 286
    .line 287
    .line 288
    :cond_f
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 289
    .line 290
    .line 291
    move-result v4

    .line 292
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 293
    .line 294
    .line 295
    move-result v10

    .line 296
    :goto_3
    const/16 v11, 0x45

    .line 297
    .line 298
    if-ne v4, v11, :cond_1f

    .line 299
    .line 300
    if-ne v10, v9, :cond_1f

    .line 301
    .line 302
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->peek()I

    .line 303
    .line 304
    .line 305
    move-result v11

    .line 306
    const/16 v12, 0x20

    .line 307
    .line 308
    const/16 v13, 0xd

    .line 309
    .line 310
    const/16 v14, 0xa

    .line 311
    .line 312
    if-eq v11, v14, :cond_10

    .line 313
    .line 314
    if-eq v11, v13, :cond_10

    .line 315
    .line 316
    if-ne v11, v12, :cond_1f

    .line 317
    .line 318
    :cond_10
    iget-object v11, v0, Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;->f:[B

    .line 319
    .line 320
    invoke-interface {v1, v11, v6, v14}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read([BII)I

    .line 321
    .line 322
    .line 323
    move-result v15

    .line 324
    if-lez v15, :cond_1d

    .line 325
    .line 326
    move v5, v6

    .line 327
    move v6, v7

    .line 328
    move v9, v6

    .line 329
    :goto_4
    if-ge v5, v15, :cond_19

    .line 330
    .line 331
    aget-byte v7, v11, v5

    .line 332
    .line 333
    const/16 v13, 0x9

    .line 334
    .line 335
    if-eqz v7, :cond_11

    .line 336
    .line 337
    if-lt v7, v13, :cond_12

    .line 338
    .line 339
    :cond_11
    if-le v7, v14, :cond_13

    .line 340
    .line 341
    if-ge v7, v12, :cond_13

    .line 342
    .line 343
    const/16 v14, 0xd

    .line 344
    .line 345
    if-eq v7, v14, :cond_13

    .line 346
    .line 347
    :cond_12
    const/4 v5, 0x0

    .line 348
    const/4 v14, -0x1

    .line 349
    goto :goto_7

    .line 350
    :cond_13
    const/4 v14, -0x1

    .line 351
    if-ne v6, v14, :cond_15

    .line 352
    .line 353
    if-eqz v7, :cond_14

    .line 354
    .line 355
    if-eq v7, v13, :cond_14

    .line 356
    .line 357
    if-eq v7, v12, :cond_14

    .line 358
    .line 359
    const/16 v14, 0xa

    .line 360
    .line 361
    if-eq v7, v14, :cond_14

    .line 362
    .line 363
    const/16 v14, 0xd

    .line 364
    .line 365
    if-eq v7, v14, :cond_14

    .line 366
    .line 367
    move v6, v5

    .line 368
    goto :goto_6

    .line 369
    :cond_14
    const/4 v14, -0x1

    .line 370
    :cond_15
    if-eq v6, v14, :cond_17

    .line 371
    .line 372
    if-ne v9, v14, :cond_17

    .line 373
    .line 374
    if-eqz v7, :cond_16

    .line 375
    .line 376
    if-eq v7, v13, :cond_16

    .line 377
    .line 378
    if-eq v7, v12, :cond_16

    .line 379
    .line 380
    const/16 v14, 0xa

    .line 381
    .line 382
    if-eq v7, v14, :cond_16

    .line 383
    .line 384
    const/16 v14, 0xd

    .line 385
    .line 386
    if-ne v7, v14, :cond_18

    .line 387
    .line 388
    goto :goto_5

    .line 389
    :cond_16
    const/16 v14, 0xd

    .line 390
    .line 391
    :goto_5
    move v9, v5

    .line 392
    goto :goto_6

    .line 393
    :cond_17
    const/16 v14, 0xd

    .line 394
    .line 395
    :cond_18
    :goto_6
    add-int/lit8 v5, v5, 0x1

    .line 396
    .line 397
    move v13, v14

    .line 398
    const/4 v7, -0x1

    .line 399
    const/16 v14, 0xa

    .line 400
    .line 401
    goto :goto_4

    .line 402
    :cond_19
    move v14, v7

    .line 403
    const/4 v5, 0x1

    .line 404
    :goto_7
    if-eq v9, v14, :cond_1a

    .line 405
    .line 406
    if-eq v6, v14, :cond_1a

    .line 407
    .line 408
    new-instance v7, Ljava/lang/String;

    .line 409
    .line 410
    sub-int v12, v9, v6

    .line 411
    .line 412
    invoke-direct {v7, v11, v6, v12}, Ljava/lang/String;-><init>([BII)V

    .line 413
    .line 414
    .line 415
    const-string v12, "Q"

    .line 416
    .line 417
    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 418
    .line 419
    .line 420
    move-result v12

    .line 421
    if-nez v12, :cond_1a

    .line 422
    .line 423
    const-string v12, "EMC"

    .line 424
    .line 425
    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 426
    .line 427
    .line 428
    move-result v12

    .line 429
    if-nez v12, :cond_1a

    .line 430
    .line 431
    const-string v12, "S"

    .line 432
    .line 433
    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 434
    .line 435
    .line 436
    move-result v7

    .line 437
    if-nez v7, :cond_1a

    .line 438
    .line 439
    const/4 v5, 0x0

    .line 440
    :cond_1a
    const/16 v14, 0xa

    .line 441
    .line 442
    const/4 v7, -0x1

    .line 443
    if-ne v15, v14, :cond_1c

    .line 444
    .line 445
    if-eq v6, v7, :cond_1b

    .line 446
    .line 447
    if-ne v9, v7, :cond_1b

    .line 448
    .line 449
    goto :goto_8

    .line 450
    :cond_1b
    move v14, v9

    .line 451
    :goto_8
    if-eq v14, v7, :cond_1c

    .line 452
    .line 453
    if-eq v6, v7, :cond_1c

    .line 454
    .line 455
    sub-int/2addr v14, v6

    .line 456
    const/4 v6, 0x3

    .line 457
    if-le v14, v6, :cond_1c

    .line 458
    .line 459
    const/4 v5, 0x0

    .line 460
    :cond_1c
    invoke-interface {v1, v15, v11}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->i(I[B)V

    .line 461
    .line 462
    .line 463
    goto :goto_9

    .line 464
    :cond_1d
    const/4 v5, 0x1

    .line 465
    :goto_9
    if-nez v5, :cond_1e

    .line 466
    .line 467
    new-instance v6, Ljava/lang/StringBuilder;

    .line 468
    .line 469
    const-string v9, "ignoring \'EI\' assumed to be in the middle of inline image at stream offset "

    .line 470
    .line 471
    invoke-direct {v6, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 472
    .line 473
    .line 474
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->getPosition()J

    .line 475
    .line 476
    .line 477
    move-result-wide v11

    .line 478
    invoke-virtual {v6, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 479
    .line 480
    .line 481
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 482
    .line 483
    .line 484
    move-result-object v6

    .line 485
    invoke-static {v8, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 486
    .line 487
    .line 488
    :cond_1e
    if-nez v5, :cond_20

    .line 489
    .line 490
    :cond_1f
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->a()Z

    .line 491
    .line 492
    .line 493
    move-result v5

    .line 494
    if-nez v5, :cond_20

    .line 495
    .line 496
    invoke-virtual {v2, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 497
    .line 498
    .line 499
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 500
    .line 501
    .line 502
    move-result v4

    .line 503
    move v6, v10

    .line 504
    move v10, v4

    .line 505
    move v4, v6

    .line 506
    const/4 v6, 0x0

    .line 507
    const/16 v9, 0x49

    .line 508
    .line 509
    goto/16 :goto_3

    .line 510
    .line 511
    :cond_20
    invoke-static {v3}, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;->a(Ljava/lang/String;)Lcom/tom_roush/pdfbox/contentstream/operator/Operator;

    .line 512
    .line 513
    .line 514
    move-result-object v0

    .line 515
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 516
    .line 517
    .line 518
    move-result-object v1

    .line 519
    iput-object v1, v0, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;->b:[B

    .line 520
    .line 521
    return-object v0

    .line 522
    :cond_21
    new-instance v0, Ljava/io/IOException;

    .line 523
    .line 524
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->getPosition()J

    .line 525
    .line 526
    .line 527
    move-result-wide v3

    .line 528
    new-instance v1, Ljava/lang/StringBuilder;

    .line 529
    .line 530
    const-string v5, "Error: Expected operator \'ID\' actual=\'"

    .line 531
    .line 532
    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 533
    .line 534
    .line 535
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 536
    .line 537
    .line 538
    const-string v2, "\' at stream offset "

    .line 539
    .line 540
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 541
    .line 542
    .line 543
    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 544
    .line 545
    .line 546
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 547
    .line 548
    .line 549
    move-result-object v1

    .line 550
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 551
    .line 552
    .line 553
    throw v0

    .line 554
    :cond_22
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->s()Ljava/lang/String;

    .line 555
    .line 556
    .line 557
    move-result-object v2

    .line 558
    invoke-static {v2}, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;->a(Ljava/lang/String;)Lcom/tom_roush/pdfbox/contentstream/operator/Operator;

    .line 559
    .line 560
    .line 561
    move-result-object v3

    .line 562
    const-string v4, "BI"

    .line 563
    .line 564
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 565
    .line 566
    .line 567
    move-result v2

    .line 568
    if-eqz v2, :cond_27

    .line 569
    .line 570
    new-instance v2, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 571
    .line 572
    invoke-direct {v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;-><init>()V

    .line 573
    .line 574
    .line 575
    iput-object v2, v3, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 576
    .line 577
    :goto_a
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;->w()Ljava/lang/Object;

    .line 578
    .line 579
    .line 580
    move-result-object v4

    .line 581
    instance-of v5, v4, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 582
    .line 583
    if-eqz v5, :cond_24

    .line 584
    .line 585
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;->w()Ljava/lang/Object;

    .line 586
    .line 587
    .line 588
    move-result-object v5

    .line 589
    instance-of v6, v5, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 590
    .line 591
    if-nez v6, :cond_23

    .line 592
    .line 593
    new-instance v0, Ljava/lang/StringBuilder;

    .line 594
    .line 595
    const-string v2, "Unexpected token in inline image dictionary at offset "

    .line 596
    .line 597
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 598
    .line 599
    .line 600
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->getPosition()J

    .line 601
    .line 602
    .line 603
    move-result-wide v5

    .line 604
    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 605
    .line 606
    .line 607
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 608
    .line 609
    .line 610
    move-result-object v0

    .line 611
    invoke-static {v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 612
    .line 613
    .line 614
    goto :goto_b

    .line 615
    :cond_23
    check-cast v4, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 616
    .line 617
    check-cast v5, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 618
    .line 619
    invoke-virtual {v2, v4, v5}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 620
    .line 621
    .line 622
    goto :goto_a

    .line 623
    :cond_24
    :goto_b
    instance-of v0, v4, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;

    .line 624
    .line 625
    if-eqz v0, :cond_27

    .line 626
    .line 627
    check-cast v4, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;

    .line 628
    .line 629
    iget-object v0, v4, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;->b:[B

    .line 630
    .line 631
    if-eqz v0, :cond_25

    .line 632
    .line 633
    array-length v0, v0

    .line 634
    if-nez v0, :cond_26

    .line 635
    .line 636
    :cond_25
    new-instance v0, Ljava/lang/StringBuilder;

    .line 637
    .line 638
    const-string v2, "empty inline image at stream offset "

    .line 639
    .line 640
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 641
    .line 642
    .line 643
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->getPosition()J

    .line 644
    .line 645
    .line 646
    move-result-wide v1

    .line 647
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 648
    .line 649
    .line 650
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 651
    .line 652
    .line 653
    move-result-object v0

    .line 654
    invoke-static {v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 655
    .line 656
    .line 657
    :cond_26
    iget-object v0, v4, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;->b:[B

    .line 658
    .line 659
    iput-object v0, v3, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;->b:[B

    .line 660
    .line 661
    :cond_27
    return-object v3

    .line 662
    :cond_28
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 663
    .line 664
    .line 665
    move-result v2

    .line 666
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->peek()I

    .line 667
    .line 668
    .line 669
    move-result v3

    .line 670
    int-to-char v3, v3

    .line 671
    invoke-interface {v1, v2}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->j(I)V

    .line 672
    .line 673
    .line 674
    if-ne v3, v4, :cond_29

    .line 675
    .line 676
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->i()Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 677
    .line 678
    .line 679
    move-result-object v0

    .line 680
    return-object v0

    .line 681
    :cond_29
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->k()Lcom/tom_roush/pdfbox/cos/COSString;

    .line 682
    .line 683
    .line 684
    move-result-object v0

    .line 685
    return-object v0

    .line 686
    :cond_2a
    :pswitch_1
    new-instance v3, Ljava/lang/StringBuilder;

    .line 687
    .line 688
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 689
    .line 690
    .line 691
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 692
    .line 693
    .line 694
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 695
    .line 696
    .line 697
    const/16 v4, 0x2d

    .line 698
    .line 699
    if-ne v2, v4, :cond_2b

    .line 700
    .line 701
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->peek()I

    .line 702
    .line 703
    .line 704
    move-result v0

    .line 705
    if-ne v0, v2, :cond_2b

    .line 706
    .line 707
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 708
    .line 709
    .line 710
    :cond_2b
    const/16 v5, 0x2e

    .line 711
    .line 712
    if-eq v2, v5, :cond_31

    .line 713
    .line 714
    const/16 v16, 0x1

    .line 715
    .line 716
    :cond_2c
    :goto_c
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->peek()I

    .line 717
    .line 718
    .line 719
    move-result v0

    .line 720
    int-to-char v0, v0

    .line 721
    invoke-static {v0}, Ljava/lang/Character;->isDigit(C)Z

    .line 722
    .line 723
    .line 724
    move-result v2

    .line 725
    if-nez v2, :cond_2f

    .line 726
    .line 727
    if-eqz v16, :cond_2d

    .line 728
    .line 729
    if-eq v0, v5, :cond_2f

    .line 730
    .line 731
    :cond_2d
    if-ne v0, v4, :cond_2e

    .line 732
    .line 733
    goto :goto_d

    .line 734
    :cond_2e
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 735
    .line 736
    .line 737
    move-result-object v0

    .line 738
    invoke-static {v0}, Lcom/tom_roush/pdfbox/cos/COSNumber;->z(Ljava/lang/String;)Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 739
    .line 740
    .line 741
    move-result-object v0

    .line 742
    return-object v0

    .line 743
    :cond_2f
    :goto_d
    if-eq v0, v4, :cond_30

    .line 744
    .line 745
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 746
    .line 747
    .line 748
    :cond_30
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdfparser/SequentialSource;->read()I

    .line 749
    .line 750
    .line 751
    if-eqz v16, :cond_2c

    .line 752
    .line 753
    if-ne v0, v5, :cond_2c

    .line 754
    .line 755
    :cond_31
    const/16 v16, 0x0

    .line 756
    .line 757
    goto :goto_c

    .line 758
    :cond_32
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/BaseParser;->k()Lcom/tom_roush/pdfbox/cos/COSString;

    .line 759
    .line 760
    .line 761
    move-result-object v0

    .line 762
    return-object v0

    .line 763
    :pswitch_data_0
    .packed-switch 0x2d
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
    .end packed-switch
.end method
