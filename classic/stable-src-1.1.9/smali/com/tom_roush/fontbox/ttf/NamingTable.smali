.class public Lcom/tom_roush/fontbox/ttf/NamingTable;
.super Lcom/tom_roush/fontbox/ttf/TTFTable;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public f:Ljava/util/ArrayList;

.field public g:Ljava/util/HashMap;

.field public h:Ljava/lang/String;


# virtual methods
.method public final a(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;Lcom/tom_roush/fontbox/ttf/TTFDataStream;)V
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 6
    .line 7
    .line 8
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 13
    .line 14
    .line 15
    new-instance v3, Ljava/util/ArrayList;

    .line 16
    .line 17
    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 18
    .line 19
    .line 20
    iput-object v3, v0, Lcom/tom_roush/fontbox/ttf/NamingTable;->f:Ljava/util/ArrayList;

    .line 21
    .line 22
    const/4 v4, 0x0

    .line 23
    :goto_0
    if-ge v4, v2, :cond_0

    .line 24
    .line 25
    new-instance v5, Lcom/tom_roush/fontbox/ttf/NameRecord;

    .line 26
    .line 27
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 31
    .line 32
    .line 33
    move-result v6

    .line 34
    iput v6, v5, Lcom/tom_roush/fontbox/ttf/NameRecord;->a:I

    .line 35
    .line 36
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 37
    .line 38
    .line 39
    move-result v6

    .line 40
    iput v6, v5, Lcom/tom_roush/fontbox/ttf/NameRecord;->b:I

    .line 41
    .line 42
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 43
    .line 44
    .line 45
    move-result v6

    .line 46
    iput v6, v5, Lcom/tom_roush/fontbox/ttf/NameRecord;->c:I

    .line 47
    .line 48
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 49
    .line 50
    .line 51
    move-result v6

    .line 52
    iput v6, v5, Lcom/tom_roush/fontbox/ttf/NameRecord;->d:I

    .line 53
    .line 54
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 55
    .line 56
    .line 57
    move-result v6

    .line 58
    iput v6, v5, Lcom/tom_roush/fontbox/ttf/NameRecord;->e:I

    .line 59
    .line 60
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 61
    .line 62
    .line 63
    move-result v6

    .line 64
    iput v6, v5, Lcom/tom_roush/fontbox/ttf/NameRecord;->f:I

    .line 65
    .line 66
    iget-object v6, v0, Lcom/tom_roush/fontbox/ttf/NamingTable;->f:Ljava/util/ArrayList;

    .line 67
    .line 68
    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 69
    .line 70
    .line 71
    add-int/lit8 v4, v4, 0x1

    .line 72
    .line 73
    goto :goto_0

    .line 74
    :cond_0
    iget-object v4, v0, Lcom/tom_roush/fontbox/ttf/NamingTable;->f:Ljava/util/ArrayList;

    .line 75
    .line 76
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 77
    .line 78
    .line 79
    move-result v5

    .line 80
    const/4 v6, 0x0

    .line 81
    :goto_1
    const/4 v7, 0x3

    .line 82
    const/4 v8, 0x2

    .line 83
    const/4 v9, 0x1

    .line 84
    if-ge v6, v5, :cond_8

    .line 85
    .line 86
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    move-result-object v10

    .line 90
    add-int/lit8 v6, v6, 0x1

    .line 91
    .line 92
    check-cast v10, Lcom/tom_roush/fontbox/ttf/NameRecord;

    .line 93
    .line 94
    iget v11, v10, Lcom/tom_roush/fontbox/ttf/NameRecord;->f:I

    .line 95
    .line 96
    int-to-long v11, v11

    .line 97
    iget-wide v13, v0, Lcom/tom_roush/fontbox/ttf/TTFTable;->c:J

    .line 98
    .line 99
    cmp-long v13, v11, v13

    .line 100
    .line 101
    if-lez v13, :cond_1

    .line 102
    .line 103
    const/4 v7, 0x0

    .line 104
    iput-object v7, v10, Lcom/tom_roush/fontbox/ttf/NameRecord;->g:Ljava/lang/String;

    .line 105
    .line 106
    goto :goto_1

    .line 107
    :cond_1
    iget-wide v13, v0, Lcom/tom_roush/fontbox/ttf/TTFTable;->b:J

    .line 108
    .line 109
    const-wide/16 v15, 0x6

    .line 110
    .line 111
    add-long/2addr v13, v15

    .line 112
    mul-int/lit8 v15, v2, 0xc

    .line 113
    .line 114
    move-object/from16 v16, v4

    .line 115
    .line 116
    int-to-long v3, v15

    .line 117
    add-long/2addr v13, v3

    .line 118
    add-long/2addr v13, v11

    .line 119
    invoke-virtual {v1, v13, v14}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->seek(J)V

    .line 120
    .line 121
    .line 122
    iget v3, v10, Lcom/tom_roush/fontbox/ttf/NameRecord;->a:I

    .line 123
    .line 124
    iget v4, v10, Lcom/tom_roush/fontbox/ttf/NameRecord;->b:I

    .line 125
    .line 126
    sget-object v11, Lcom/tom_roush/fontbox/util/Charsets;->a:Ljava/nio/charset/Charset;

    .line 127
    .line 128
    if-ne v3, v7, :cond_3

    .line 129
    .line 130
    if-eqz v4, :cond_2

    .line 131
    .line 132
    if-ne v4, v9, :cond_3

    .line 133
    .line 134
    :cond_2
    sget-object v11, Lcom/tom_roush/fontbox/util/Charsets;->b:Ljava/nio/charset/Charset;

    .line 135
    .line 136
    goto :goto_2

    .line 137
    :cond_3
    if-nez v3, :cond_4

    .line 138
    .line 139
    sget-object v11, Lcom/tom_roush/fontbox/util/Charsets;->b:Ljava/nio/charset/Charset;

    .line 140
    .line 141
    goto :goto_2

    .line 142
    :cond_4
    if-ne v3, v8, :cond_7

    .line 143
    .line 144
    if-eqz v4, :cond_6

    .line 145
    .line 146
    if-eq v4, v9, :cond_5

    .line 147
    .line 148
    goto :goto_2

    .line 149
    :cond_5
    sget-object v11, Lcom/tom_roush/fontbox/util/Charsets;->e:Ljava/nio/charset/Charset;

    .line 150
    .line 151
    goto :goto_2

    .line 152
    :cond_6
    sget-object v11, Lcom/tom_roush/fontbox/util/Charsets;->d:Ljava/nio/charset/Charset;

    .line 153
    .line 154
    :cond_7
    :goto_2
    iget v3, v10, Lcom/tom_roush/fontbox/ttf/NameRecord;->e:I

    .line 155
    .line 156
    invoke-virtual {v1, v3, v11}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->r(ILjava/nio/charset/Charset;)Ljava/lang/String;

    .line 157
    .line 158
    .line 159
    move-result-object v3

    .line 160
    iput-object v3, v10, Lcom/tom_roush/fontbox/ttf/NameRecord;->g:Ljava/lang/String;

    .line 161
    .line 162
    move-object/from16 v4, v16

    .line 163
    .line 164
    goto :goto_1

    .line 165
    :cond_8
    new-instance v1, Ljava/util/HashMap;

    .line 166
    .line 167
    iget-object v2, v0, Lcom/tom_roush/fontbox/ttf/NamingTable;->f:Ljava/util/ArrayList;

    .line 168
    .line 169
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 170
    .line 171
    .line 172
    move-result v2

    .line 173
    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(I)V

    .line 174
    .line 175
    .line 176
    iput-object v1, v0, Lcom/tom_roush/fontbox/ttf/NamingTable;->g:Ljava/util/HashMap;

    .line 177
    .line 178
    iget-object v1, v0, Lcom/tom_roush/fontbox/ttf/NamingTable;->f:Ljava/util/ArrayList;

    .line 179
    .line 180
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 181
    .line 182
    .line 183
    move-result v2

    .line 184
    const/4 v3, 0x0

    .line 185
    :goto_3
    if-ge v3, v2, :cond_c

    .line 186
    .line 187
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 188
    .line 189
    .line 190
    move-result-object v4

    .line 191
    add-int/lit8 v3, v3, 0x1

    .line 192
    .line 193
    check-cast v4, Lcom/tom_roush/fontbox/ttf/NameRecord;

    .line 194
    .line 195
    iget-object v5, v0, Lcom/tom_roush/fontbox/ttf/NamingTable;->g:Ljava/util/HashMap;

    .line 196
    .line 197
    iget v6, v4, Lcom/tom_roush/fontbox/ttf/NameRecord;->d:I

    .line 198
    .line 199
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 200
    .line 201
    .line 202
    move-result-object v6

    .line 203
    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 204
    .line 205
    .line 206
    move-result-object v5

    .line 207
    check-cast v5, Ljava/util/Map;

    .line 208
    .line 209
    if-nez v5, :cond_9

    .line 210
    .line 211
    new-instance v5, Ljava/util/HashMap;

    .line 212
    .line 213
    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 214
    .line 215
    .line 216
    iget-object v6, v0, Lcom/tom_roush/fontbox/ttf/NamingTable;->g:Ljava/util/HashMap;

    .line 217
    .line 218
    iget v10, v4, Lcom/tom_roush/fontbox/ttf/NameRecord;->d:I

    .line 219
    .line 220
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 221
    .line 222
    .line 223
    move-result-object v10

    .line 224
    invoke-virtual {v6, v10, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 225
    .line 226
    .line 227
    :cond_9
    iget v6, v4, Lcom/tom_roush/fontbox/ttf/NameRecord;->a:I

    .line 228
    .line 229
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 230
    .line 231
    .line 232
    move-result-object v6

    .line 233
    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 234
    .line 235
    .line 236
    move-result-object v6

    .line 237
    check-cast v6, Ljava/util/Map;

    .line 238
    .line 239
    if-nez v6, :cond_a

    .line 240
    .line 241
    new-instance v6, Ljava/util/HashMap;

    .line 242
    .line 243
    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 244
    .line 245
    .line 246
    iget v10, v4, Lcom/tom_roush/fontbox/ttf/NameRecord;->a:I

    .line 247
    .line 248
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 249
    .line 250
    .line 251
    move-result-object v10

    .line 252
    invoke-interface {v5, v10, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 253
    .line 254
    .line 255
    :cond_a
    iget v5, v4, Lcom/tom_roush/fontbox/ttf/NameRecord;->b:I

    .line 256
    .line 257
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 258
    .line 259
    .line 260
    move-result-object v5

    .line 261
    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 262
    .line 263
    .line 264
    move-result-object v5

    .line 265
    check-cast v5, Ljava/util/Map;

    .line 266
    .line 267
    if-nez v5, :cond_b

    .line 268
    .line 269
    new-instance v5, Ljava/util/HashMap;

    .line 270
    .line 271
    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 272
    .line 273
    .line 274
    iget v10, v4, Lcom/tom_roush/fontbox/ttf/NameRecord;->b:I

    .line 275
    .line 276
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 277
    .line 278
    .line 279
    move-result-object v10

    .line 280
    invoke-interface {v6, v10, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 281
    .line 282
    .line 283
    :cond_b
    iget v6, v4, Lcom/tom_roush/fontbox/ttf/NameRecord;->c:I

    .line 284
    .line 285
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 286
    .line 287
    .line 288
    move-result-object v6

    .line 289
    iget-object v4, v4, Lcom/tom_roush/fontbox/ttf/NameRecord;->g:Ljava/lang/String;

    .line 290
    .line 291
    invoke-interface {v5, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 292
    .line 293
    .line 294
    goto :goto_3

    .line 295
    :cond_c
    const/4 v1, 0x4

    .line 296
    move v2, v1

    .line 297
    :goto_4
    const/16 v3, 0x409

    .line 298
    .line 299
    if-ltz v2, :cond_e

    .line 300
    .line 301
    const/4 v4, 0x0

    .line 302
    invoke-virtual {v0, v9, v4, v2, v4}, Lcom/tom_roush/fontbox/ttf/NamingTable;->b(IIII)Ljava/lang/String;

    .line 303
    .line 304
    .line 305
    move-result-object v5

    .line 306
    if-eqz v5, :cond_d

    .line 307
    .line 308
    goto :goto_5

    .line 309
    :cond_d
    add-int/lit8 v2, v2, -0x1

    .line 310
    .line 311
    goto :goto_4

    .line 312
    :cond_e
    const/4 v4, 0x0

    .line 313
    invoke-virtual {v0, v9, v7, v9, v3}, Lcom/tom_roush/fontbox/ttf/NamingTable;->b(IIII)Ljava/lang/String;

    .line 314
    .line 315
    .line 316
    move-result-object v2

    .line 317
    if-eqz v2, :cond_f

    .line 318
    .line 319
    goto :goto_5

    .line 320
    :cond_f
    invoke-virtual {v0, v9, v9, v4, v4}, Lcom/tom_roush/fontbox/ttf/NamingTable;->b(IIII)Ljava/lang/String;

    .line 321
    .line 322
    .line 323
    :goto_5
    if-ltz v1, :cond_11

    .line 324
    .line 325
    invoke-virtual {v0, v8, v4, v1, v4}, Lcom/tom_roush/fontbox/ttf/NamingTable;->b(IIII)Ljava/lang/String;

    .line 326
    .line 327
    .line 328
    move-result-object v2

    .line 329
    if-eqz v2, :cond_10

    .line 330
    .line 331
    goto :goto_6

    .line 332
    :cond_10
    add-int/lit8 v1, v1, -0x1

    .line 333
    .line 334
    goto :goto_5

    .line 335
    :cond_11
    invoke-virtual {v0, v8, v7, v9, v3}, Lcom/tom_roush/fontbox/ttf/NamingTable;->b(IIII)Ljava/lang/String;

    .line 336
    .line 337
    .line 338
    move-result-object v1

    .line 339
    if-eqz v1, :cond_12

    .line 340
    .line 341
    goto :goto_6

    .line 342
    :cond_12
    invoke-virtual {v0, v8, v9, v4, v4}, Lcom/tom_roush/fontbox/ttf/NamingTable;->b(IIII)Ljava/lang/String;

    .line 343
    .line 344
    .line 345
    :goto_6
    const/4 v1, 0x6

    .line 346
    invoke-virtual {v0, v1, v9, v4, v4}, Lcom/tom_roush/fontbox/ttf/NamingTable;->b(IIII)Ljava/lang/String;

    .line 347
    .line 348
    .line 349
    move-result-object v2

    .line 350
    iput-object v2, v0, Lcom/tom_roush/fontbox/ttf/NamingTable;->h:Ljava/lang/String;

    .line 351
    .line 352
    if-nez v2, :cond_13

    .line 353
    .line 354
    invoke-virtual {v0, v1, v7, v9, v3}, Lcom/tom_roush/fontbox/ttf/NamingTable;->b(IIII)Ljava/lang/String;

    .line 355
    .line 356
    .line 357
    move-result-object v1

    .line 358
    iput-object v1, v0, Lcom/tom_roush/fontbox/ttf/NamingTable;->h:Ljava/lang/String;

    .line 359
    .line 360
    :cond_13
    iget-object v1, v0, Lcom/tom_roush/fontbox/ttf/NamingTable;->h:Ljava/lang/String;

    .line 361
    .line 362
    if-eqz v1, :cond_14

    .line 363
    .line 364
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 365
    .line 366
    .line 367
    move-result-object v1

    .line 368
    iput-object v1, v0, Lcom/tom_roush/fontbox/ttf/NamingTable;->h:Ljava/lang/String;

    .line 369
    .line 370
    :cond_14
    iput-boolean v9, v0, Lcom/tom_roush/fontbox/ttf/TTFTable;->d:Z

    .line 371
    .line 372
    return-void
.end method

.method public final b(IIII)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/NamingTable;->g:Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    check-cast p0, Ljava/util/Map;

    .line 12
    .line 13
    if-nez p0, :cond_0

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    check-cast p0, Ljava/util/Map;

    .line 25
    .line 26
    if-nez p0, :cond_1

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_1
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 30
    .line 31
    .line 32
    move-result-object p1

    .line 33
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    check-cast p0, Ljava/util/Map;

    .line 38
    .line 39
    if-nez p0, :cond_2

    .line 40
    .line 41
    :goto_0
    const/4 p0, 0x0

    .line 42
    return-object p0

    .line 43
    :cond_2
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 44
    .line 45
    .line 46
    move-result-object p1

    .line 47
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    check-cast p0, Ljava/lang/String;

    .line 52
    .line 53
    return-object p0
.end method
