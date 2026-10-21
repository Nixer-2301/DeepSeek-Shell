.class public Lcom/tom_roush/fontbox/ttf/TTFParser;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Z

.field public final b:Z


# direct methods
.method public constructor <init>(ZZ)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-boolean p1, p0, Lcom/tom_roush/fontbox/ttf/TTFParser;->a:Z

    .line 5
    .line 6
    iput-boolean p2, p0, Lcom/tom_roush/fontbox/ttf/TTFParser;->b:Z

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public a(Lcom/tom_roush/fontbox/ttf/TTFDataStream;)Lcom/tom_roush/fontbox/ttf/TrueTypeFont;
    .locals 0

    .line 1
    new-instance p0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 2
    .line 3
    invoke-direct {p0, p1}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;-><init>(Lcom/tom_roush/fontbox/ttf/TTFDataStream;)V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method

.method public b(Lcom/tom_roush/fontbox/ttf/TTFDataStream;)Lcom/tom_roush/fontbox/ttf/TrueTypeFont;
    .locals 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    invoke-virtual/range {p0 .. p1}, Lcom/tom_roush/fontbox/ttf/TTFParser;->a(Lcom/tom_roush/fontbox/ttf/TTFDataStream;)Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-virtual/range {p1 .. p1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->m()F

    .line 8
    .line 9
    .line 10
    move-result v2

    .line 11
    invoke-virtual {v1, v2}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->B(F)V

    .line 12
    .line 13
    .line 14
    invoke-virtual/range {p1 .. p1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    invoke-virtual/range {p1 .. p1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 19
    .line 20
    .line 21
    invoke-virtual/range {p1 .. p1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 22
    .line 23
    .line 24
    invoke-virtual/range {p1 .. p1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 25
    .line 26
    .line 27
    const/4 v3, 0x0

    .line 28
    move v4, v3

    .line 29
    :goto_0
    const-string v6, "post"

    .line 30
    .line 31
    const-string v7, "name"

    .line 32
    .line 33
    const-string v8, "maxp"

    .line 34
    .line 35
    const-string v9, "loca"

    .line 36
    .line 37
    const-string v10, "hmtx"

    .line 38
    .line 39
    const-string v11, "hhea"

    .line 40
    .line 41
    const-string v12, "cmap"

    .line 42
    .line 43
    if-ge v4, v2, :cond_13

    .line 44
    .line 45
    const/4 v13, 0x4

    .line 46
    sget-object v14, Lcom/tom_roush/fontbox/util/Charsets;->a:Ljava/nio/charset/Charset;

    .line 47
    .line 48
    move-object/from16 v15, p1

    .line 49
    .line 50
    invoke-virtual {v15, v13, v14}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->r(ILjava/nio/charset/Charset;)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v13

    .line 54
    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 55
    .line 56
    .line 57
    move-result v12

    .line 58
    move-object/from16 v16, v6

    .line 59
    .line 60
    const-wide/16 v5, 0x0

    .line 61
    .line 62
    const-string v14, "glyf"

    .line 63
    .line 64
    if-eqz v12, :cond_0

    .line 65
    .line 66
    new-instance v7, Lcom/tom_roush/fontbox/ttf/CmapTable;

    .line 67
    .line 68
    invoke-direct {v7, v1}, Lcom/tom_roush/fontbox/ttf/TTFTable;-><init>(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;)V

    .line 69
    .line 70
    .line 71
    goto/16 :goto_1

    .line 72
    .line 73
    :cond_0
    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 74
    .line 75
    .line 76
    move-result v12

    .line 77
    if-eqz v12, :cond_1

    .line 78
    .line 79
    new-instance v7, Lcom/tom_roush/fontbox/ttf/GlyphTable;

    .line 80
    .line 81
    invoke-direct {v7, v1}, Lcom/tom_roush/fontbox/ttf/TTFTable;-><init>(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;)V

    .line 82
    .line 83
    .line 84
    iput v3, v7, Lcom/tom_roush/fontbox/ttf/GlyphTable;->j:I

    .line 85
    .line 86
    const/4 v8, 0x0

    .line 87
    iput-object v8, v7, Lcom/tom_roush/fontbox/ttf/GlyphTable;->k:Lcom/tom_roush/fontbox/ttf/HorizontalMetricsTable;

    .line 88
    .line 89
    goto/16 :goto_1

    .line 90
    .line 91
    :cond_1
    const-string v12, "head"

    .line 92
    .line 93
    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 94
    .line 95
    .line 96
    move-result v12

    .line 97
    if-eqz v12, :cond_2

    .line 98
    .line 99
    new-instance v7, Lcom/tom_roush/fontbox/ttf/HeaderTable;

    .line 100
    .line 101
    invoke-direct {v7, v1}, Lcom/tom_roush/fontbox/ttf/TTFTable;-><init>(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;)V

    .line 102
    .line 103
    .line 104
    goto/16 :goto_1

    .line 105
    .line 106
    :cond_2
    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 107
    .line 108
    .line 109
    move-result v11

    .line 110
    if-eqz v11, :cond_3

    .line 111
    .line 112
    new-instance v7, Lcom/tom_roush/fontbox/ttf/HorizontalHeaderTable;

    .line 113
    .line 114
    invoke-direct {v7, v1}, Lcom/tom_roush/fontbox/ttf/TTFTable;-><init>(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;)V

    .line 115
    .line 116
    .line 117
    goto/16 :goto_1

    .line 118
    .line 119
    :cond_3
    invoke-virtual {v13, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 120
    .line 121
    .line 122
    move-result v10

    .line 123
    if-eqz v10, :cond_4

    .line 124
    .line 125
    new-instance v7, Lcom/tom_roush/fontbox/ttf/HorizontalMetricsTable;

    .line 126
    .line 127
    invoke-direct {v7, v1}, Lcom/tom_roush/fontbox/ttf/TTFTable;-><init>(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;)V

    .line 128
    .line 129
    .line 130
    goto/16 :goto_1

    .line 131
    .line 132
    :cond_4
    invoke-virtual {v13, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 133
    .line 134
    .line 135
    move-result v9

    .line 136
    if-eqz v9, :cond_5

    .line 137
    .line 138
    new-instance v7, Lcom/tom_roush/fontbox/ttf/IndexToLocationTable;

    .line 139
    .line 140
    invoke-direct {v7, v1}, Lcom/tom_roush/fontbox/ttf/TTFTable;-><init>(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;)V

    .line 141
    .line 142
    .line 143
    goto/16 :goto_1

    .line 144
    .line 145
    :cond_5
    invoke-virtual {v13, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 146
    .line 147
    .line 148
    move-result v8

    .line 149
    if-eqz v8, :cond_6

    .line 150
    .line 151
    new-instance v7, Lcom/tom_roush/fontbox/ttf/MaximumProfileTable;

    .line 152
    .line 153
    invoke-direct {v7, v1}, Lcom/tom_roush/fontbox/ttf/TTFTable;-><init>(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;)V

    .line 154
    .line 155
    .line 156
    goto/16 :goto_1

    .line 157
    .line 158
    :cond_6
    invoke-virtual {v13, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 159
    .line 160
    .line 161
    move-result v7

    .line 162
    if-eqz v7, :cond_7

    .line 163
    .line 164
    new-instance v7, Lcom/tom_roush/fontbox/ttf/NamingTable;

    .line 165
    .line 166
    invoke-direct {v7, v1}, Lcom/tom_roush/fontbox/ttf/TTFTable;-><init>(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;)V

    .line 167
    .line 168
    .line 169
    const/4 v8, 0x0

    .line 170
    iput-object v8, v7, Lcom/tom_roush/fontbox/ttf/NamingTable;->h:Ljava/lang/String;

    .line 171
    .line 172
    goto/16 :goto_1

    .line 173
    .line 174
    :cond_7
    const-string v7, "OS/2"

    .line 175
    .line 176
    invoke-virtual {v13, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 177
    .line 178
    .line 179
    move-result v7

    .line 180
    if-eqz v7, :cond_8

    .line 181
    .line 182
    new-instance v7, Lcom/tom_roush/fontbox/ttf/OS2WindowsMetricsTable;

    .line 183
    .line 184
    invoke-direct {v7, v1}, Lcom/tom_roush/fontbox/ttf/TTFTable;-><init>(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;)V

    .line 185
    .line 186
    .line 187
    const/16 v8, 0xa

    .line 188
    .line 189
    new-array v8, v8, [B

    .line 190
    .line 191
    iput-object v8, v7, Lcom/tom_roush/fontbox/ttf/OS2WindowsMetricsTable;->j:[B

    .line 192
    .line 193
    iput-wide v5, v7, Lcom/tom_roush/fontbox/ttf/OS2WindowsMetricsTable;->n:J

    .line 194
    .line 195
    iput-wide v5, v7, Lcom/tom_roush/fontbox/ttf/OS2WindowsMetricsTable;->o:J

    .line 196
    .line 197
    goto/16 :goto_1

    .line 198
    .line 199
    :cond_8
    move-object/from16 v7, v16

    .line 200
    .line 201
    invoke-virtual {v13, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 202
    .line 203
    .line 204
    move-result v7

    .line 205
    if-eqz v7, :cond_9

    .line 206
    .line 207
    new-instance v7, Lcom/tom_roush/fontbox/ttf/PostScriptTable;

    .line 208
    .line 209
    invoke-direct {v7, v1}, Lcom/tom_roush/fontbox/ttf/TTFTable;-><init>(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;)V

    .line 210
    .line 211
    .line 212
    const/4 v8, 0x0

    .line 213
    iput-object v8, v7, Lcom/tom_roush/fontbox/ttf/PostScriptTable;->i:[Ljava/lang/String;

    .line 214
    .line 215
    goto :goto_1

    .line 216
    :cond_9
    const-string v7, "DSIG"

    .line 217
    .line 218
    invoke-virtual {v13, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 219
    .line 220
    .line 221
    move-result v7

    .line 222
    if-eqz v7, :cond_a

    .line 223
    .line 224
    new-instance v7, Lcom/tom_roush/fontbox/ttf/DigitalSignatureTable;

    .line 225
    .line 226
    invoke-direct {v7, v1}, Lcom/tom_roush/fontbox/ttf/TTFTable;-><init>(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;)V

    .line 227
    .line 228
    .line 229
    goto :goto_1

    .line 230
    :cond_a
    const-string v7, "kern"

    .line 231
    .line 232
    invoke-virtual {v13, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 233
    .line 234
    .line 235
    move-result v7

    .line 236
    if-eqz v7, :cond_b

    .line 237
    .line 238
    new-instance v7, Lcom/tom_roush/fontbox/ttf/KerningTable;

    .line 239
    .line 240
    invoke-direct {v7, v1}, Lcom/tom_roush/fontbox/ttf/TTFTable;-><init>(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;)V

    .line 241
    .line 242
    .line 243
    goto :goto_1

    .line 244
    :cond_b
    const-string v7, "vhea"

    .line 245
    .line 246
    invoke-virtual {v13, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 247
    .line 248
    .line 249
    move-result v7

    .line 250
    if-eqz v7, :cond_c

    .line 251
    .line 252
    new-instance v7, Lcom/tom_roush/fontbox/ttf/VerticalHeaderTable;

    .line 253
    .line 254
    invoke-direct {v7, v1}, Lcom/tom_roush/fontbox/ttf/TTFTable;-><init>(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;)V

    .line 255
    .line 256
    .line 257
    goto :goto_1

    .line 258
    :cond_c
    const-string v7, "vmtx"

    .line 259
    .line 260
    invoke-virtual {v13, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 261
    .line 262
    .line 263
    move-result v7

    .line 264
    if-eqz v7, :cond_d

    .line 265
    .line 266
    new-instance v7, Lcom/tom_roush/fontbox/ttf/VerticalMetricsTable;

    .line 267
    .line 268
    invoke-direct {v7, v1}, Lcom/tom_roush/fontbox/ttf/TTFTable;-><init>(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;)V

    .line 269
    .line 270
    .line 271
    goto :goto_1

    .line 272
    :cond_d
    const-string v7, "VORG"

    .line 273
    .line 274
    invoke-virtual {v13, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 275
    .line 276
    .line 277
    move-result v7

    .line 278
    if-eqz v7, :cond_e

    .line 279
    .line 280
    new-instance v7, Lcom/tom_roush/fontbox/ttf/VerticalOriginTable;

    .line 281
    .line 282
    invoke-direct {v7, v1}, Lcom/tom_roush/fontbox/ttf/TTFTable;-><init>(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;)V

    .line 283
    .line 284
    .line 285
    goto :goto_1

    .line 286
    :cond_e
    const-string v7, "GSUB"

    .line 287
    .line 288
    invoke-virtual {v13, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 289
    .line 290
    .line 291
    move-result v7

    .line 292
    if-eqz v7, :cond_f

    .line 293
    .line 294
    new-instance v7, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;

    .line 295
    .line 296
    invoke-direct {v7, v1}, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;-><init>(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;)V

    .line 297
    .line 298
    .line 299
    goto :goto_1

    .line 300
    :cond_f
    invoke-virtual {v0, v1, v13}, Lcom/tom_roush/fontbox/ttf/TTFParser;->e(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 301
    .line 302
    .line 303
    move-result-object v7

    .line 304
    :goto_1
    iput-object v13, v7, Lcom/tom_roush/fontbox/ttf/TTFTable;->a:Ljava/lang/String;

    .line 305
    .line 306
    invoke-virtual {v15}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->v()J

    .line 307
    .line 308
    .line 309
    invoke-virtual {v15}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->v()J

    .line 310
    .line 311
    .line 312
    move-result-wide v8

    .line 313
    iput-wide v8, v7, Lcom/tom_roush/fontbox/ttf/TTFTable;->b:J

    .line 314
    .line 315
    invoke-virtual {v15}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->v()J

    .line 316
    .line 317
    .line 318
    move-result-wide v8

    .line 319
    iput-wide v8, v7, Lcom/tom_roush/fontbox/ttf/TTFTable;->c:J

    .line 320
    .line 321
    cmp-long v5, v8, v5

    .line 322
    .line 323
    if-nez v5, :cond_10

    .line 324
    .line 325
    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 326
    .line 327
    .line 328
    move-result v5

    .line 329
    if-nez v5, :cond_10

    .line 330
    .line 331
    const/4 v5, 0x0

    .line 332
    goto :goto_2

    .line 333
    :cond_10
    move-object v5, v7

    .line 334
    :goto_2
    if-eqz v5, :cond_12

    .line 335
    .line 336
    iget-wide v6, v5, Lcom/tom_roush/fontbox/ttf/TTFTable;->b:J

    .line 337
    .line 338
    iget-wide v8, v5, Lcom/tom_roush/fontbox/ttf/TTFTable;->c:J

    .line 339
    .line 340
    add-long/2addr v6, v8

    .line 341
    iget-object v8, v1, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->l:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    .line 342
    .line 343
    invoke-virtual {v8}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->d()J

    .line 344
    .line 345
    .line 346
    move-result-wide v8

    .line 347
    cmp-long v6, v6, v8

    .line 348
    .line 349
    if-lez v6, :cond_11

    .line 350
    .line 351
    new-instance v6, Ljava/lang/StringBuilder;

    .line 352
    .line 353
    const-string v7, "Skip table \'"

    .line 354
    .line 355
    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 356
    .line 357
    .line 358
    iget-object v7, v5, Lcom/tom_roush/fontbox/ttf/TTFTable;->a:Ljava/lang/String;

    .line 359
    .line 360
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 361
    .line 362
    .line 363
    const-string v7, "\' which goes past the file size; offset: "

    .line 364
    .line 365
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 366
    .line 367
    .line 368
    iget-wide v7, v5, Lcom/tom_roush/fontbox/ttf/TTFTable;->b:J

    .line 369
    .line 370
    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 371
    .line 372
    .line 373
    const-string v7, ", size: "

    .line 374
    .line 375
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 376
    .line 377
    .line 378
    iget-wide v7, v5, Lcom/tom_roush/fontbox/ttf/TTFTable;->c:J

    .line 379
    .line 380
    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 381
    .line 382
    .line 383
    const-string v5, ", font size: "

    .line 384
    .line 385
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 386
    .line 387
    .line 388
    iget-object v5, v1, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->l:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    .line 389
    .line 390
    invoke-virtual {v5}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->d()J

    .line 391
    .line 392
    .line 393
    move-result-wide v7

    .line 394
    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 395
    .line 396
    .line 397
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 398
    .line 399
    .line 400
    move-result-object v5

    .line 401
    const-string v6, "PdfBox-Android"

    .line 402
    .line 403
    invoke-static {v6, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 404
    .line 405
    .line 406
    goto :goto_3

    .line 407
    :cond_11
    iget-object v6, v1, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->k:Ljava/util/HashMap;

    .line 408
    .line 409
    iget-object v7, v5, Lcom/tom_roush/fontbox/ttf/TTFTable;->a:Ljava/lang/String;

    .line 410
    .line 411
    invoke-virtual {v6, v7, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 412
    .line 413
    .line 414
    :cond_12
    :goto_3
    add-int/lit8 v4, v4, 0x1

    .line 415
    .line 416
    goto/16 :goto_0

    .line 417
    .line 418
    :cond_13
    move-object v4, v6

    .line 419
    iget-boolean v2, v0, Lcom/tom_roush/fontbox/ttf/TTFParser;->b:Z

    .line 420
    .line 421
    if-nez v2, :cond_24

    .line 422
    .line 423
    iget-object v2, v1, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->k:Ljava/util/HashMap;

    .line 424
    .line 425
    invoke-virtual {v2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 426
    .line 427
    .line 428
    move-result-object v2

    .line 429
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 430
    .line 431
    .line 432
    move-result-object v2

    .line 433
    :cond_14
    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 434
    .line 435
    .line 436
    move-result v5

    .line 437
    if-eqz v5, :cond_15

    .line 438
    .line 439
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 440
    .line 441
    .line 442
    move-result-object v5

    .line 443
    check-cast v5, Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 444
    .line 445
    iget-boolean v6, v5, Lcom/tom_roush/fontbox/ttf/TTFTable;->d:Z

    .line 446
    .line 447
    if-nez v6, :cond_14

    .line 448
    .line 449
    invoke-virtual {v1, v5}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->A(Lcom/tom_roush/fontbox/ttf/TTFTable;)V

    .line 450
    .line 451
    .line 452
    goto :goto_4

    .line 453
    :cond_15
    iget-object v2, v1, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->k:Ljava/util/HashMap;

    .line 454
    .line 455
    const-string v5, "CFF "

    .line 456
    .line 457
    invoke-virtual {v2, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 458
    .line 459
    .line 460
    move-result v2

    .line 461
    instance-of v5, v0, Lcom/tom_roush/fontbox/ttf/OTFParser;

    .line 462
    .line 463
    if-eqz v5, :cond_16

    .line 464
    .line 465
    if-eqz v2, :cond_16

    .line 466
    .line 467
    const/4 v3, 0x1

    .line 468
    :cond_16
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->o()Lcom/tom_roush/fontbox/ttf/HeaderTable;

    .line 469
    .line 470
    .line 471
    move-result-object v5

    .line 472
    if-eqz v5, :cond_23

    .line 473
    .line 474
    invoke-virtual {v1, v11}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 475
    .line 476
    .line 477
    move-result-object v5

    .line 478
    check-cast v5, Lcom/tom_roush/fontbox/ttf/HorizontalHeaderTable;

    .line 479
    .line 480
    if-eqz v5, :cond_22

    .line 481
    .line 482
    invoke-virtual {v1, v8}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 483
    .line 484
    .line 485
    move-result-object v5

    .line 486
    check-cast v5, Lcom/tom_roush/fontbox/ttf/MaximumProfileTable;

    .line 487
    .line 488
    if-eqz v5, :cond_21

    .line 489
    .line 490
    invoke-virtual {v1, v4}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 491
    .line 492
    .line 493
    move-result-object v4

    .line 494
    check-cast v4, Lcom/tom_roush/fontbox/ttf/PostScriptTable;

    .line 495
    .line 496
    if-nez v4, :cond_18

    .line 497
    .line 498
    iget-boolean v4, v0, Lcom/tom_roush/fontbox/ttf/TTFParser;->a:Z

    .line 499
    .line 500
    if-eqz v4, :cond_17

    .line 501
    .line 502
    goto :goto_5

    .line 503
    :cond_17
    const-string v0, "\'post\' table is mandatory"

    .line 504
    .line 505
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 506
    .line 507
    .line 508
    const/16 v17, 0x0

    .line 509
    .line 510
    return-object v17

    .line 511
    :cond_18
    :goto_5
    if-nez v3, :cond_1a

    .line 512
    .line 513
    if-eqz v2, :cond_19

    .line 514
    .line 515
    const-string v2, "; this an OpenType CFF font, but we expected a TrueType font here"

    .line 516
    .line 517
    goto :goto_6

    .line 518
    :cond_19
    const-string v2, ""

    .line 519
    .line 520
    :goto_6
    invoke-virtual {v1, v9}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 521
    .line 522
    .line 523
    move-result-object v3

    .line 524
    check-cast v3, Lcom/tom_roush/fontbox/ttf/IndexToLocationTable;

    .line 525
    .line 526
    if-eqz v3, :cond_1c

    .line 527
    .line 528
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->b()Lcom/tom_roush/fontbox/ttf/GlyphTable;

    .line 529
    .line 530
    .line 531
    move-result-object v3

    .line 532
    if-eqz v3, :cond_1b

    .line 533
    .line 534
    :cond_1a
    const/16 v17, 0x0

    .line 535
    .line 536
    goto :goto_7

    .line 537
    :cond_1b
    const-string v0, "\'glyf\' table is mandatory"

    .line 538
    .line 539
    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 540
    .line 541
    .line 542
    move-result-object v0

    .line 543
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 544
    .line 545
    .line 546
    const/16 v17, 0x0

    .line 547
    .line 548
    return-object v17

    .line 549
    :cond_1c
    const/16 v17, 0x0

    .line 550
    .line 551
    const-string v0, "\'loca\' table is mandatory"

    .line 552
    .line 553
    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 554
    .line 555
    .line 556
    move-result-object v0

    .line 557
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 558
    .line 559
    .line 560
    return-object v17

    .line 561
    :goto_7
    invoke-virtual {v1, v7}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 562
    .line 563
    .line 564
    move-result-object v2

    .line 565
    check-cast v2, Lcom/tom_roush/fontbox/ttf/NamingTable;

    .line 566
    .line 567
    if-nez v2, :cond_1e

    .line 568
    .line 569
    iget-boolean v2, v0, Lcom/tom_roush/fontbox/ttf/TTFParser;->a:Z

    .line 570
    .line 571
    if-eqz v2, :cond_1d

    .line 572
    .line 573
    goto :goto_8

    .line 574
    :cond_1d
    const-string v0, "\'name\' table is mandatory"

    .line 575
    .line 576
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 577
    .line 578
    .line 579
    return-object v17

    .line 580
    :cond_1e
    :goto_8
    invoke-virtual {v1, v10}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 581
    .line 582
    .line 583
    move-result-object v2

    .line 584
    check-cast v2, Lcom/tom_roush/fontbox/ttf/HorizontalMetricsTable;

    .line 585
    .line 586
    if-eqz v2, :cond_20

    .line 587
    .line 588
    iget-boolean v0, v0, Lcom/tom_roush/fontbox/ttf/TTFParser;->a:Z

    .line 589
    .line 590
    if-nez v0, :cond_24

    .line 591
    .line 592
    invoke-virtual {v1, v12}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 593
    .line 594
    .line 595
    move-result-object v0

    .line 596
    check-cast v0, Lcom/tom_roush/fontbox/ttf/CmapTable;

    .line 597
    .line 598
    if-eqz v0, :cond_1f

    .line 599
    .line 600
    goto :goto_9

    .line 601
    :cond_1f
    const-string v0, "\'cmap\' table is mandatory"

    .line 602
    .line 603
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 604
    .line 605
    .line 606
    const/16 v17, 0x0

    .line 607
    .line 608
    return-object v17

    .line 609
    :cond_20
    const/16 v17, 0x0

    .line 610
    .line 611
    const-string v0, "\'hmtx\' table is mandatory"

    .line 612
    .line 613
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 614
    .line 615
    .line 616
    return-object v17

    .line 617
    :cond_21
    const/16 v17, 0x0

    .line 618
    .line 619
    const-string v0, "\'maxp\' table is mandatory"

    .line 620
    .line 621
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 622
    .line 623
    .line 624
    return-object v17

    .line 625
    :cond_22
    const/16 v17, 0x0

    .line 626
    .line 627
    const-string v0, "\'hhea\' table is mandatory"

    .line 628
    .line 629
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 630
    .line 631
    .line 632
    return-object v17

    .line 633
    :cond_23
    const/16 v17, 0x0

    .line 634
    .line 635
    const-string v0, "\'head\' table is mandatory"

    .line 636
    .line 637
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 638
    .line 639
    .line 640
    return-object v17

    .line 641
    :cond_24
    :goto_9
    return-object v1
.end method

.method public c(Ljava/io/File;)Lcom/tom_roush/fontbox/ttf/TrueTypeFont;
    .locals 1

    .line 1
    new-instance v0, Lcom/tom_roush/fontbox/ttf/RAFDataStream;

    .line 2
    .line 3
    invoke-direct {v0, p1}, Lcom/tom_roush/fontbox/ttf/RAFDataStream;-><init>(Ljava/io/File;)V

    .line 4
    .line 5
    .line 6
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/tom_roush/fontbox/ttf/TTFParser;->b(Lcom/tom_roush/fontbox/ttf/TTFDataStream;)Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 7
    .line 8
    .line 9
    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 10
    return-object p0

    .line 11
    :catch_0
    move-exception p0

    .line 12
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/ttf/RAFDataStream;->close()V

    .line 13
    .line 14
    .line 15
    throw p0
.end method

.method public d(Ljava/io/InputStream;)Lcom/tom_roush/fontbox/ttf/TrueTypeFont;
    .locals 6

    .line 1
    new-instance v0, Lcom/tom_roush/fontbox/ttf/MemoryTTFDataStream;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    iput-object v1, v0, Lcom/tom_roush/fontbox/ttf/MemoryTTFDataStream;->c:[B

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    iput v1, v0, Lcom/tom_roush/fontbox/ttf/MemoryTTFDataStream;->j:I

    .line 11
    .line 12
    :try_start_0
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    .line 13
    .line 14
    invoke-virtual {p1}, Ljava/io/InputStream;->available()I

    .line 15
    .line 16
    .line 17
    move-result v3

    .line 18
    invoke-direct {v2, v3}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 19
    .line 20
    .line 21
    const/16 v3, 0x400

    .line 22
    .line 23
    new-array v3, v3, [B

    .line 24
    .line 25
    :goto_0
    invoke-virtual {p1, v3}, Ljava/io/InputStream;->read([B)I

    .line 26
    .line 27
    .line 28
    move-result v4

    .line 29
    const/4 v5, -0x1

    .line 30
    if-eq v4, v5, :cond_0

    .line 31
    .line 32
    invoke-virtual {v2, v3, v1, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 33
    .line 34
    .line 35
    goto :goto_0

    .line 36
    :catchall_0
    move-exception p0

    .line 37
    goto :goto_1

    .line 38
    :cond_0
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    iput-object v1, v0, Lcom/tom_roush/fontbox/ttf/MemoryTTFDataStream;->c:[B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 43
    .line 44
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 45
    .line 46
    .line 47
    invoke-virtual {p0, v0}, Lcom/tom_roush/fontbox/ttf/TTFParser;->b(Lcom/tom_roush/fontbox/ttf/TTFDataStream;)Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    return-object p0

    .line 52
    :goto_1
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 53
    .line 54
    .line 55
    throw p0
.end method

.method public e(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;
    .locals 0

    .line 1
    new-instance p0, Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 2
    .line 3
    invoke-direct {p0, p1}, Lcom/tom_roush/fontbox/ttf/TTFTable;-><init>(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;)V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method
