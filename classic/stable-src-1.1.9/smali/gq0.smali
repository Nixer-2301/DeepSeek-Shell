.class public final Lgq0;
.super Lj0;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lgq0;->a:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public synthetic constructor <init>(Lij;I)V
    .locals 0

    .line 8
    iput p2, p0, Lgq0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lph0;)Ljava/lang/Object;
    .locals 12

    .line 1
    iget p0, p0, Lgq0;->a:I

    .line 2
    .line 3
    const-string v0, ""

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    const/4 v2, 0x0

    .line 7
    packed-switch p0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    check-cast p1, Lrq0;

    .line 11
    .line 12
    iget-object p0, p1, Lrq0;->k:Ljava/lang/String;

    .line 13
    .line 14
    return-object p0

    .line 15
    :pswitch_0
    if-eqz p1, :cond_0

    .line 16
    .line 17
    check-cast p1, Lrq0;

    .line 18
    .line 19
    :cond_0
    return-object v2

    .line 20
    :pswitch_1
    move-object p0, p1

    .line 21
    check-cast p0, Lrq0;

    .line 22
    .line 23
    iget-object p0, p0, Lrq0;->k:Ljava/lang/String;

    .line 24
    .line 25
    const-string v2, "_"

    .line 26
    .line 27
    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    .line 32
    .line 33
    .line 34
    move-result v0

    .line 35
    if-nez v0, :cond_8

    .line 36
    .line 37
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    .line 38
    .line 39
    .line 40
    move-result p1

    .line 41
    const/16 v0, 0x2d

    .line 42
    .line 43
    const/4 v2, 0x1

    .line 44
    const/4 v3, -0x1

    .line 45
    if-ne p1, v0, :cond_1

    .line 46
    .line 47
    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    move p1, v3

    .line 52
    goto :goto_0

    .line 53
    :cond_1
    const/16 v0, 0x2b

    .line 54
    .line 55
    if-ne p1, v0, :cond_2

    .line 56
    .line 57
    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    :cond_2
    move p1, v2

    .line 62
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v0

    .line 66
    const-string v4, ".inf"

    .line 67
    .line 68
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 69
    .line 70
    .line 71
    move-result v4

    .line 72
    if-eqz v4, :cond_4

    .line 73
    .line 74
    if-ne p1, v3, :cond_3

    .line 75
    .line 76
    const-wide/high16 p0, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    .line 77
    .line 78
    goto :goto_1

    .line 79
    :cond_3
    const-wide/high16 p0, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    .line 80
    .line 81
    :goto_1
    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 82
    .line 83
    .line 84
    move-result-object p0

    .line 85
    goto :goto_3

    .line 86
    :cond_4
    const-string v4, ".nan"

    .line 87
    .line 88
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 89
    .line 90
    .line 91
    move-result v0

    .line 92
    if-eqz v0, :cond_5

    .line 93
    .line 94
    const-wide/high16 p0, 0x7ff8000000000000L    # Double.NaN

    .line 95
    .line 96
    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 97
    .line 98
    .line 99
    move-result-object p0

    .line 100
    goto :goto_3

    .line 101
    :cond_5
    const/16 v0, 0x3a

    .line 102
    .line 103
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    .line 104
    .line 105
    .line 106
    move-result v0

    .line 107
    if-eq v0, v3, :cond_7

    .line 108
    .line 109
    const-string v0, ":"

    .line 110
    .line 111
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 112
    .line 113
    .line 114
    move-result-object p0

    .line 115
    array-length v0, p0

    .line 116
    const-wide/16 v3, 0x0

    .line 117
    .line 118
    move v5, v2

    .line 119
    :goto_2
    if-ge v1, v0, :cond_6

    .line 120
    .line 121
    sub-int v6, v0, v1

    .line 122
    .line 123
    sub-int/2addr v6, v2

    .line 124
    aget-object v6, p0, v6

    .line 125
    .line 126
    invoke-static {v6}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    .line 127
    .line 128
    .line 129
    move-result-wide v6

    .line 130
    int-to-double v8, v5

    .line 131
    mul-double/2addr v6, v8

    .line 132
    add-double/2addr v3, v6

    .line 133
    mul-int/lit8 v5, v5, 0x3c

    .line 134
    .line 135
    add-int/lit8 v1, v1, 0x1

    .line 136
    .line 137
    goto :goto_2

    .line 138
    :cond_6
    int-to-double p0, p1

    .line 139
    mul-double/2addr p0, v3

    .line 140
    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 141
    .line 142
    .line 143
    move-result-object p0

    .line 144
    goto :goto_3

    .line 145
    :cond_7
    invoke-static {p0}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    .line 146
    .line 147
    .line 148
    move-result-object p0

    .line 149
    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    .line 150
    .line 151
    .line 152
    move-result-wide v0

    .line 153
    int-to-double p0, p1

    .line 154
    mul-double/2addr v0, p0

    .line 155
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 156
    .line 157
    .line 158
    move-result-object p0

    .line 159
    :goto_3
    return-object p0

    .line 160
    :cond_8
    new-instance v0, Ljj;

    .line 161
    .line 162
    iget-object v2, p1, Lph0;->b:Lpb0;

    .line 163
    .line 164
    const-string v3, "found empty value"

    .line 165
    .line 166
    const/4 v5, 0x0

    .line 167
    const-string v1, "while constructing a float"

    .line 168
    .line 169
    move-object v4, v2

    .line 170
    invoke-direct/range {v0 .. v5}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 171
    .line 172
    .line 173
    throw v0

    .line 174
    :pswitch_2
    check-cast p1, Lrq0;

    .line 175
    .line 176
    iget-object p0, p1, Lrq0;->k:Ljava/lang/String;

    .line 177
    .line 178
    sget-object p1, Lij;->q:Ljava/util/HashMap;

    .line 179
    .line 180
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    .line 181
    .line 182
    .line 183
    move-result-object p0

    .line 184
    invoke-virtual {p1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 185
    .line 186
    .line 187
    move-result-object p0

    .line 188
    return-object p0

    .line 189
    :pswitch_3
    check-cast p1, Lrq0;

    .line 190
    .line 191
    iget-object p0, p1, Lrq0;->k:Ljava/lang/String;

    .line 192
    .line 193
    const-string p1, "\\s"

    .line 194
    .line 195
    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 196
    .line 197
    .line 198
    move-result-object p0

    .line 199
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    .line 200
    .line 201
    .line 202
    move-result-object p0

    .line 203
    sget-object p1, Ljc;->a:[C

    .line 204
    .line 205
    array-length p1, p0

    .line 206
    rem-int/lit8 v0, p1, 0x4

    .line 207
    .line 208
    if-nez v0, :cond_11

    .line 209
    .line 210
    :goto_4
    if-lez p1, :cond_9

    .line 211
    .line 212
    add-int/lit8 v0, p1, -0x1

    .line 213
    .line 214
    aget-char v0, p0, v0

    .line 215
    .line 216
    const/16 v3, 0x3d

    .line 217
    .line 218
    if-ne v0, v3, :cond_9

    .line 219
    .line 220
    add-int/lit8 p1, p1, -0x1

    .line 221
    .line 222
    goto :goto_4

    .line 223
    :cond_9
    mul-int/lit8 v0, p1, 0x3

    .line 224
    .line 225
    div-int/lit8 v0, v0, 0x4

    .line 226
    .line 227
    new-array v3, v0, [B

    .line 228
    .line 229
    move v4, v1

    .line 230
    :goto_5
    if-ge v1, p1, :cond_10

    .line 231
    .line 232
    add-int/lit8 v5, v1, 0x1

    .line 233
    .line 234
    aget-char v6, p0, v1

    .line 235
    .line 236
    add-int/lit8 v7, v1, 0x2

    .line 237
    .line 238
    aget-char v5, p0, v5

    .line 239
    .line 240
    const/16 v8, 0x41

    .line 241
    .line 242
    if-ge v7, p1, :cond_a

    .line 243
    .line 244
    add-int/lit8 v1, v1, 0x3

    .line 245
    .line 246
    aget-char v7, p0, v7

    .line 247
    .line 248
    goto :goto_6

    .line 249
    :cond_a
    move v1, v7

    .line 250
    move v7, v8

    .line 251
    :goto_6
    if-ge v1, p1, :cond_b

    .line 252
    .line 253
    add-int/lit8 v8, v1, 0x1

    .line 254
    .line 255
    aget-char v1, p0, v1

    .line 256
    .line 257
    move v11, v8

    .line 258
    move v8, v1

    .line 259
    move v1, v11

    .line 260
    :cond_b
    const-string v9, "Illegal character in Base64 encoded data."

    .line 261
    .line 262
    const/16 v10, 0x7f

    .line 263
    .line 264
    if-gt v6, v10, :cond_f

    .line 265
    .line 266
    if-gt v5, v10, :cond_f

    .line 267
    .line 268
    if-gt v7, v10, :cond_f

    .line 269
    .line 270
    if-gt v8, v10, :cond_f

    .line 271
    .line 272
    sget-object v10, Ljc;->b:[B

    .line 273
    .line 274
    aget-byte v6, v10, v6

    .line 275
    .line 276
    aget-byte v5, v10, v5

    .line 277
    .line 278
    aget-byte v7, v10, v7

    .line 279
    .line 280
    aget-byte v8, v10, v8

    .line 281
    .line 282
    if-ltz v6, :cond_e

    .line 283
    .line 284
    if-ltz v5, :cond_e

    .line 285
    .line 286
    if-ltz v7, :cond_e

    .line 287
    .line 288
    if-ltz v8, :cond_e

    .line 289
    .line 290
    shl-int/lit8 v6, v6, 0x2

    .line 291
    .line 292
    ushr-int/lit8 v9, v5, 0x4

    .line 293
    .line 294
    or-int/2addr v6, v9

    .line 295
    and-int/lit8 v5, v5, 0xf

    .line 296
    .line 297
    shl-int/lit8 v5, v5, 0x4

    .line 298
    .line 299
    ushr-int/lit8 v9, v7, 0x2

    .line 300
    .line 301
    or-int/2addr v5, v9

    .line 302
    and-int/lit8 v7, v7, 0x3

    .line 303
    .line 304
    shl-int/lit8 v7, v7, 0x6

    .line 305
    .line 306
    or-int/2addr v7, v8

    .line 307
    add-int/lit8 v8, v4, 0x1

    .line 308
    .line 309
    int-to-byte v6, v6

    .line 310
    aput-byte v6, v3, v4

    .line 311
    .line 312
    if-ge v8, v0, :cond_c

    .line 313
    .line 314
    add-int/lit8 v4, v4, 0x2

    .line 315
    .line 316
    int-to-byte v5, v5

    .line 317
    aput-byte v5, v3, v8

    .line 318
    .line 319
    move v8, v4

    .line 320
    :cond_c
    if-ge v8, v0, :cond_d

    .line 321
    .line 322
    add-int/lit8 v4, v8, 0x1

    .line 323
    .line 324
    int-to-byte v5, v7

    .line 325
    aput-byte v5, v3, v8

    .line 326
    .line 327
    goto :goto_5

    .line 328
    :cond_d
    move v4, v8

    .line 329
    goto :goto_5

    .line 330
    :cond_e
    invoke-static {v9}, Lw9;->i(Ljava/lang/String;)V

    .line 331
    .line 332
    .line 333
    goto :goto_7

    .line 334
    :cond_f
    invoke-static {v9}, Lw9;->i(Ljava/lang/String;)V

    .line 335
    .line 336
    .line 337
    goto :goto_7

    .line 338
    :cond_10
    move-object v2, v3

    .line 339
    goto :goto_7

    .line 340
    :cond_11
    const-string p0, "Length of Base64 encoded input string is not a multiple of 4."

    .line 341
    .line 342
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 343
    .line 344
    .line 345
    :goto_7
    return-object v2

    .line 346
    :pswitch_4
    new-instance v3, Ljj;

    .line 347
    .line 348
    new-instance p0, Ljava/lang/StringBuilder;

    .line 349
    .line 350
    const-string v0, "could not determine a constructor for the tag "

    .line 351
    .line 352
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 353
    .line 354
    .line 355
    iget-object v0, p1, Lph0;->a:Lww0;

    .line 356
    .line 357
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 358
    .line 359
    .line 360
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 361
    .line 362
    .line 363
    move-result-object v6

    .line 364
    iget-object v7, p1, Lph0;->b:Lpb0;

    .line 365
    .line 366
    const/4 v8, 0x0

    .line 367
    const/4 v4, 0x0

    .line 368
    move-object v5, v4

    .line 369
    invoke-direct/range {v3 .. v8}, Lqb0;-><init>(Ljava/lang/String;Lpb0;Ljava/lang/String;Lpb0;Ljava/lang/Exception;)V

    .line 370
    .line 371
    .line 372
    throw v3

    .line 373
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
