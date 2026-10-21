.class public final Lc03;
.super Lzj2;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Ljava/nio/ByteBuffer;

.field public b:J

.field public c:J

.field public d:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/16 v0, 0x17

    .line 5
    .line 6
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 11
    .line 12
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    iput-object v0, p0, Lc03;->a:Ljava/nio/ByteBuffer;

    .line 17
    .line 18
    const-wide/16 v0, 0x0

    .line 19
    .line 20
    iput-wide v0, p0, Lc03;->b:J

    .line 21
    .line 22
    iput-wide v0, p0, Lc03;->c:J

    .line 23
    .line 24
    const/4 v0, 0x0

    .line 25
    iput v0, p0, Lc03;->d:I

    .line 26
    .line 27
    return-void
.end method


# virtual methods
.method public final b(I[B)Lzj2;
    .locals 4

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-static {p2, v0, p1}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    .line 3
    .line 4
    .line 5
    move-result-object p1

    .line 6
    sget-object p2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 7
    .line 8
    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    .line 13
    .line 14
    .line 15
    move-result p2

    .line 16
    iget-object v1, p0, Lc03;->a:Ljava/nio/ByteBuffer;

    .line 17
    .line 18
    invoke-virtual {v1}, Ljava/nio/Buffer;->remaining()I

    .line 19
    .line 20
    .line 21
    move-result v2

    .line 22
    if-gt p2, v2, :cond_1

    .line 23
    .line 24
    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 25
    .line 26
    .line 27
    invoke-virtual {v1}, Ljava/nio/Buffer;->remaining()I

    .line 28
    .line 29
    .line 30
    move-result p1

    .line 31
    const/16 p2, 0x8

    .line 32
    .line 33
    if-ge p1, p2, :cond_0

    .line 34
    .line 35
    invoke-virtual {p0}, Lc03;->e()V

    .line 36
    .line 37
    .line 38
    :cond_0
    return-object p0

    .line 39
    :cond_1
    invoke-virtual {v1}, Ljava/nio/Buffer;->position()I

    .line 40
    .line 41
    .line 42
    move-result p2

    .line 43
    const/16 v2, 0x10

    .line 44
    .line 45
    rsub-int/lit8 p2, p2, 0x10

    .line 46
    .line 47
    :goto_0
    if-ge v0, p2, :cond_2

    .line 48
    .line 49
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    .line 50
    .line 51
    .line 52
    move-result v3

    .line 53
    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 54
    .line 55
    .line 56
    add-int/lit8 v0, v0, 0x1

    .line 57
    .line 58
    goto :goto_0

    .line 59
    :cond_2
    invoke-virtual {p0}, Lc03;->e()V

    .line 60
    .line 61
    .line 62
    :goto_1
    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    .line 63
    .line 64
    .line 65
    move-result p2

    .line 66
    if-lt p2, v2, :cond_3

    .line 67
    .line 68
    invoke-virtual {p0, p1}, Lc03;->d(Ljava/nio/ByteBuffer;)V

    .line 69
    .line 70
    .line 71
    goto :goto_1

    .line 72
    :cond_3
    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 73
    .line 74
    .line 75
    return-object p0
.end method

.method public final c()Luz2;
    .locals 15

    .line 1
    invoke-virtual {p0}, Lc03;->e()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lc03;->a:Ljava/nio/ByteBuffer;

    .line 5
    .line 6
    invoke-virtual {v0}, Ljava/nio/Buffer;->flip()Ljava/nio/Buffer;

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/nio/Buffer;->remaining()I

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    const/16 v2, 0x21

    .line 14
    .line 15
    const/16 v3, 0x10

    .line 16
    .line 17
    if-lez v1, :cond_0

    .line 18
    .line 19
    iget v1, p0, Lc03;->d:I

    .line 20
    .line 21
    invoke-virtual {v0}, Ljava/nio/Buffer;->remaining()I

    .line 22
    .line 23
    .line 24
    move-result v4

    .line 25
    add-int/2addr v4, v1

    .line 26
    iput v4, p0, Lc03;->d:I

    .line 27
    .line 28
    invoke-virtual {v0}, Ljava/nio/Buffer;->remaining()I

    .line 29
    .line 30
    .line 31
    move-result v1

    .line 32
    const/16 v4, 0x18

    .line 33
    .line 34
    const/16 v5, 0x20

    .line 35
    .line 36
    const/16 v6, 0x28

    .line 37
    .line 38
    const/16 v7, 0x30

    .line 39
    .line 40
    const/16 v8, 0x8

    .line 41
    .line 42
    const-wide/16 v9, 0x0

    .line 43
    .line 44
    packed-switch v1, :pswitch_data_0

    .line 45
    .line 46
    .line 47
    const-string p0, "Should never get here."

    .line 48
    .line 49
    invoke-static {p0}, Loy;->f(Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    const/4 p0, 0x0

    .line 53
    return-object p0

    .line 54
    :pswitch_0
    const/16 v1, 0xe

    .line 55
    .line 56
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->get(I)B

    .line 57
    .line 58
    .line 59
    move-result v1

    .line 60
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    .line 61
    .line 62
    .line 63
    move-result v1

    .line 64
    int-to-long v9, v1

    .line 65
    shl-long/2addr v9, v7

    .line 66
    :pswitch_1
    const/16 v1, 0xd

    .line 67
    .line 68
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->get(I)B

    .line 69
    .line 70
    .line 71
    move-result v1

    .line 72
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    .line 73
    .line 74
    .line 75
    move-result v1

    .line 76
    int-to-long v11, v1

    .line 77
    shl-long v6, v11, v6

    .line 78
    .line 79
    xor-long/2addr v9, v6

    .line 80
    :pswitch_2
    const/16 v1, 0xc

    .line 81
    .line 82
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->get(I)B

    .line 83
    .line 84
    .line 85
    move-result v1

    .line 86
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    .line 87
    .line 88
    .line 89
    move-result v1

    .line 90
    int-to-long v6, v1

    .line 91
    shl-long v5, v6, v5

    .line 92
    .line 93
    xor-long/2addr v9, v5

    .line 94
    :pswitch_3
    const/16 v1, 0xb

    .line 95
    .line 96
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->get(I)B

    .line 97
    .line 98
    .line 99
    move-result v1

    .line 100
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    .line 101
    .line 102
    .line 103
    move-result v1

    .line 104
    int-to-long v5, v1

    .line 105
    shl-long v4, v5, v4

    .line 106
    .line 107
    xor-long/2addr v9, v4

    .line 108
    :pswitch_4
    const/16 v1, 0xa

    .line 109
    .line 110
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->get(I)B

    .line 111
    .line 112
    .line 113
    move-result v1

    .line 114
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    .line 115
    .line 116
    .line 117
    move-result v1

    .line 118
    int-to-long v4, v1

    .line 119
    shl-long/2addr v4, v3

    .line 120
    xor-long/2addr v9, v4

    .line 121
    :pswitch_5
    const/16 v1, 0x9

    .line 122
    .line 123
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->get(I)B

    .line 124
    .line 125
    .line 126
    move-result v1

    .line 127
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    .line 128
    .line 129
    .line 130
    move-result v1

    .line 131
    int-to-long v4, v1

    .line 132
    shl-long/2addr v4, v8

    .line 133
    xor-long/2addr v9, v4

    .line 134
    :pswitch_6
    invoke-virtual {v0, v8}, Ljava/nio/ByteBuffer;->get(I)B

    .line 135
    .line 136
    .line 137
    move-result v1

    .line 138
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    .line 139
    .line 140
    .line 141
    move-result v1

    .line 142
    int-to-long v4, v1

    .line 143
    xor-long/2addr v9, v4

    .line 144
    :pswitch_7
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getLong()J

    .line 145
    .line 146
    .line 147
    move-result-wide v4

    .line 148
    goto :goto_6

    .line 149
    :pswitch_8
    const/4 v1, 0x6

    .line 150
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->get(I)B

    .line 151
    .line 152
    .line 153
    move-result v1

    .line 154
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    .line 155
    .line 156
    .line 157
    move-result v1

    .line 158
    int-to-long v11, v1

    .line 159
    shl-long/2addr v11, v7

    .line 160
    goto :goto_0

    .line 161
    :pswitch_9
    move-wide v11, v9

    .line 162
    :goto_0
    const/4 v1, 0x5

    .line 163
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->get(I)B

    .line 164
    .line 165
    .line 166
    move-result v1

    .line 167
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    .line 168
    .line 169
    .line 170
    move-result v1

    .line 171
    int-to-long v13, v1

    .line 172
    shl-long v6, v13, v6

    .line 173
    .line 174
    xor-long/2addr v6, v11

    .line 175
    goto :goto_1

    .line 176
    :pswitch_a
    move-wide v6, v9

    .line 177
    :goto_1
    const/4 v1, 0x4

    .line 178
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->get(I)B

    .line 179
    .line 180
    .line 181
    move-result v1

    .line 182
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    .line 183
    .line 184
    .line 185
    move-result v1

    .line 186
    int-to-long v11, v1

    .line 187
    shl-long/2addr v11, v5

    .line 188
    xor-long v5, v6, v11

    .line 189
    .line 190
    goto :goto_2

    .line 191
    :pswitch_b
    move-wide v5, v9

    .line 192
    :goto_2
    const/4 v1, 0x3

    .line 193
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->get(I)B

    .line 194
    .line 195
    .line 196
    move-result v1

    .line 197
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    .line 198
    .line 199
    .line 200
    move-result v1

    .line 201
    int-to-long v11, v1

    .line 202
    shl-long/2addr v11, v4

    .line 203
    xor-long v4, v5, v11

    .line 204
    .line 205
    goto :goto_3

    .line 206
    :pswitch_c
    move-wide v4, v9

    .line 207
    :goto_3
    const/4 v1, 0x2

    .line 208
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->get(I)B

    .line 209
    .line 210
    .line 211
    move-result v1

    .line 212
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    .line 213
    .line 214
    .line 215
    move-result v1

    .line 216
    int-to-long v6, v1

    .line 217
    shl-long/2addr v6, v3

    .line 218
    xor-long/2addr v4, v6

    .line 219
    goto :goto_4

    .line 220
    :pswitch_d
    move-wide v4, v9

    .line 221
    :goto_4
    const/4 v1, 0x1

    .line 222
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->get(I)B

    .line 223
    .line 224
    .line 225
    move-result v1

    .line 226
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    .line 227
    .line 228
    .line 229
    move-result v1

    .line 230
    int-to-long v6, v1

    .line 231
    shl-long/2addr v6, v8

    .line 232
    xor-long/2addr v4, v6

    .line 233
    goto :goto_5

    .line 234
    :pswitch_e
    move-wide v4, v9

    .line 235
    :goto_5
    const/4 v1, 0x0

    .line 236
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->get(I)B

    .line 237
    .line 238
    .line 239
    move-result v1

    .line 240
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    .line 241
    .line 242
    .line 243
    move-result v1

    .line 244
    int-to-long v6, v1

    .line 245
    xor-long/2addr v4, v6

    .line 246
    :goto_6
    iget-wide v6, p0, Lc03;->b:J

    .line 247
    .line 248
    const-wide v11, -0x783c846eeebdac2bL

    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    mul-long/2addr v4, v11

    .line 254
    const/16 v1, 0x1f

    .line 255
    .line 256
    invoke-static {v4, v5, v1}, Ljava/lang/Long;->rotateLeft(JI)J

    .line 257
    .line 258
    .line 259
    move-result-wide v4

    .line 260
    const-wide v13, 0x4cf5ad432745937fL    # 5.573325460219186E62

    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    mul-long/2addr v4, v13

    .line 266
    xor-long/2addr v4, v6

    .line 267
    iput-wide v4, p0, Lc03;->b:J

    .line 268
    .line 269
    iget-wide v4, p0, Lc03;->c:J

    .line 270
    .line 271
    mul-long/2addr v9, v13

    .line 272
    invoke-static {v9, v10, v2}, Ljava/lang/Long;->rotateLeft(JI)J

    .line 273
    .line 274
    .line 275
    move-result-wide v6

    .line 276
    mul-long/2addr v6, v11

    .line 277
    xor-long/2addr v4, v6

    .line 278
    iput-wide v4, p0, Lc03;->c:J

    .line 279
    .line 280
    invoke-virtual {v0}, Ljava/nio/Buffer;->limit()I

    .line 281
    .line 282
    .line 283
    move-result v1

    .line 284
    invoke-virtual {v0, v1}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;

    .line 285
    .line 286
    .line 287
    :cond_0
    iget-wide v0, p0, Lc03;->b:J

    .line 288
    .line 289
    iget v4, p0, Lc03;->d:I

    .line 290
    .line 291
    int-to-long v4, v4

    .line 292
    xor-long/2addr v0, v4

    .line 293
    iget-wide v6, p0, Lc03;->c:J

    .line 294
    .line 295
    xor-long/2addr v4, v6

    .line 296
    add-long/2addr v0, v4

    .line 297
    add-long/2addr v4, v0

    .line 298
    ushr-long v6, v0, v2

    .line 299
    .line 300
    xor-long/2addr v0, v6

    .line 301
    const-wide v6, -0xae502812aa7333L

    .line 302
    .line 303
    .line 304
    .line 305
    .line 306
    mul-long/2addr v0, v6

    .line 307
    ushr-long v8, v0, v2

    .line 308
    .line 309
    xor-long/2addr v0, v8

    .line 310
    const-wide v8, -0x3b314601e57a13adL    # -2.902039044684214E23

    .line 311
    .line 312
    .line 313
    .line 314
    .line 315
    mul-long/2addr v0, v8

    .line 316
    ushr-long v10, v0, v2

    .line 317
    .line 318
    xor-long/2addr v0, v10

    .line 319
    ushr-long v10, v4, v2

    .line 320
    .line 321
    xor-long/2addr v4, v10

    .line 322
    mul-long/2addr v4, v6

    .line 323
    ushr-long v6, v4, v2

    .line 324
    .line 325
    xor-long/2addr v4, v6

    .line 326
    mul-long/2addr v4, v8

    .line 327
    ushr-long v6, v4, v2

    .line 328
    .line 329
    xor-long/2addr v4, v6

    .line 330
    add-long/2addr v0, v4

    .line 331
    iput-wide v0, p0, Lc03;->b:J

    .line 332
    .line 333
    add-long/2addr v4, v0

    .line 334
    iput-wide v4, p0, Lc03;->c:J

    .line 335
    .line 336
    new-array v0, v3, [B

    .line 337
    .line 338
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 339
    .line 340
    .line 341
    move-result-object v0

    .line 342
    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 343
    .line 344
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 345
    .line 346
    .line 347
    move-result-object v0

    .line 348
    iget-wide v1, p0, Lc03;->b:J

    .line 349
    .line 350
    invoke-virtual {v0, v1, v2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 351
    .line 352
    .line 353
    move-result-object v0

    .line 354
    iget-wide v1, p0, Lc03;->c:J

    .line 355
    .line 356
    invoke-virtual {v0, v1, v2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 357
    .line 358
    .line 359
    move-result-object p0

    .line 360
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    .line 361
    .line 362
    .line 363
    move-result-object p0

    .line 364
    sget-object v0, Lxz2;->c:[C

    .line 365
    .line 366
    new-instance v0, Luz2;

    .line 367
    .line 368
    invoke-direct {v0, p0}, Luz2;-><init>([B)V

    .line 369
    .line 370
    .line 371
    return-object v0

    .line 372
    nop

    .line 373
    :pswitch_data_0
    .packed-switch 0x1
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

.method public final d(Ljava/nio/ByteBuffer;)V
    .locals 14

    .line 1
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getLong()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getLong()J

    .line 6
    .line 7
    .line 8
    move-result-wide v2

    .line 9
    iget-wide v4, p0, Lc03;->b:J

    .line 10
    .line 11
    const-wide v6, -0x783c846eeebdac2bL

    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    mul-long/2addr v0, v6

    .line 17
    const/16 p1, 0x1f

    .line 18
    .line 19
    invoke-static {v0, v1, p1}, Ljava/lang/Long;->rotateLeft(JI)J

    .line 20
    .line 21
    .line 22
    move-result-wide v0

    .line 23
    const-wide v8, 0x4cf5ad432745937fL    # 5.573325460219186E62

    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    mul-long/2addr v0, v8

    .line 29
    xor-long/2addr v0, v4

    .line 30
    iput-wide v0, p0, Lc03;->b:J

    .line 31
    .line 32
    const/16 v4, 0x1b

    .line 33
    .line 34
    invoke-static {v0, v1, v4}, Ljava/lang/Long;->rotateLeft(JI)J

    .line 35
    .line 36
    .line 37
    move-result-wide v0

    .line 38
    iget-wide v4, p0, Lc03;->c:J

    .line 39
    .line 40
    add-long/2addr v0, v4

    .line 41
    const-wide/16 v10, 0x5

    .line 42
    .line 43
    mul-long/2addr v0, v10

    .line 44
    const-wide/32 v12, 0x52dce729

    .line 45
    .line 46
    .line 47
    add-long/2addr v0, v12

    .line 48
    iput-wide v0, p0, Lc03;->b:J

    .line 49
    .line 50
    mul-long/2addr v2, v8

    .line 51
    const/16 v0, 0x21

    .line 52
    .line 53
    invoke-static {v2, v3, v0}, Ljava/lang/Long;->rotateLeft(JI)J

    .line 54
    .line 55
    .line 56
    move-result-wide v0

    .line 57
    mul-long/2addr v0, v6

    .line 58
    xor-long/2addr v0, v4

    .line 59
    iput-wide v0, p0, Lc03;->c:J

    .line 60
    .line 61
    invoke-static {v0, v1, p1}, Ljava/lang/Long;->rotateLeft(JI)J

    .line 62
    .line 63
    .line 64
    move-result-wide v0

    .line 65
    iget-wide v2, p0, Lc03;->b:J

    .line 66
    .line 67
    add-long/2addr v0, v2

    .line 68
    mul-long/2addr v0, v10

    .line 69
    const-wide/32 v2, 0x38495ab5

    .line 70
    .line 71
    .line 72
    add-long/2addr v0, v2

    .line 73
    iput-wide v0, p0, Lc03;->c:J

    .line 74
    .line 75
    iget p1, p0, Lc03;->d:I

    .line 76
    .line 77
    add-int/lit8 p1, p1, 0x10

    .line 78
    .line 79
    iput p1, p0, Lc03;->d:I

    .line 80
    .line 81
    return-void
.end method

.method public final e()V
    .locals 3

    .line 1
    iget-object v0, p0, Lc03;->a:Ljava/nio/ByteBuffer;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/nio/Buffer;->flip()Ljava/nio/Buffer;

    .line 4
    .line 5
    .line 6
    :goto_0
    invoke-virtual {v0}, Ljava/nio/Buffer;->remaining()I

    .line 7
    .line 8
    .line 9
    move-result v1

    .line 10
    const/16 v2, 0x10

    .line 11
    .line 12
    if-lt v1, v2, :cond_0

    .line 13
    .line 14
    invoke-virtual {p0, v0}, Lc03;->d(Ljava/nio/ByteBuffer;)V

    .line 15
    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_0
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->compact()Ljava/nio/ByteBuffer;

    .line 19
    .line 20
    .line 21
    return-void
.end method
