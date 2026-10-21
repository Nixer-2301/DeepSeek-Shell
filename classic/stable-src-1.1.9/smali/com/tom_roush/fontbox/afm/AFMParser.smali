.class public Lcom/tom_roush/fontbox/afm/AFMParser;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Ljava/io/BufferedInputStream;


# direct methods
.method public constructor <init>(Ljava/io/BufferedInputStream;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/tom_roush/fontbox/afm/AFMParser;->a:Ljava/io/BufferedInputStream;

    .line 5
    .line 6
    return-void
.end method

.method public static a(I)Z
    .locals 1

    .line 1
    const/16 v0, 0x20

    .line 2
    .line 3
    if-eq p0, v0, :cond_1

    .line 4
    .line 5
    const/16 v0, 0x9

    .line 6
    .line 7
    if-eq p0, v0, :cond_1

    .line 8
    .line 9
    const/16 v0, 0xd

    .line 10
    .line 11
    if-eq p0, v0, :cond_1

    .line 12
    .line 13
    const/16 v0, 0xa

    .line 14
    .line 15
    if-ne p0, v0, :cond_0

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_0
    const/4 p0, 0x0

    .line 19
    return p0

    .line 20
    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 21
    return p0
.end method

.method public static g(Ljava/util/StringTokenizer;)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_1

    .line 6
    .line 7
    invoke-virtual {p0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    const-string v0, ";"

    .line 12
    .line 13
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-eqz v0, :cond_0

    .line 18
    .line 19
    return-void

    .line 20
    :cond_0
    const-string v0, "Error: Expected semicolon in stream actual=\'"

    .line 21
    .line 22
    const-string v1, "\'"

    .line 23
    .line 24
    invoke-static {v0, p0, v1}, Lyh;->j(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    :cond_1
    const-string p0, "CharMetrics is missing a semicolon after a command"

    .line 33
    .line 34
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    return-void
.end method


# virtual methods
.method public final b()Lcom/tom_roush/fontbox/afm/FontMetrics;
    .locals 11

    .line 1
    new-instance v0, Lcom/tom_roush/fontbox/afm/FontMetrics;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/tom_roush/fontbox/afm/FontMetrics;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->f()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    const-string v2, "StartFontMetrics"

    .line 11
    .line 12
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 13
    .line 14
    .line 15
    move-result v2

    .line 16
    const/4 v3, 0x0

    .line 17
    const-string v4, "\'"

    .line 18
    .line 19
    if-eqz v2, :cond_31

    .line 20
    .line 21
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->c()F

    .line 22
    .line 23
    .line 24
    const/4 v1, 0x0

    .line 25
    move v2, v1

    .line 26
    :goto_0
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->f()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v5

    .line 30
    const-string v6, "EndFontMetrics"

    .line 31
    .line 32
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result v6

    .line 36
    if-nez v6, :cond_30

    .line 37
    .line 38
    const-string v6, "FontName"

    .line 39
    .line 40
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 41
    .line 42
    .line 43
    move-result v6

    .line 44
    if-eqz v6, :cond_0

    .line 45
    .line 46
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->e()Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v5

    .line 50
    iput-object v5, v0, Lcom/tom_roush/fontbox/afm/FontMetrics;->a:Ljava/lang/String;

    .line 51
    .line 52
    goto :goto_0

    .line 53
    :cond_0
    const-string v6, "FullName"

    .line 54
    .line 55
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 56
    .line 57
    .line 58
    move-result v6

    .line 59
    if-eqz v6, :cond_1

    .line 60
    .line 61
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->e()Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    goto :goto_0

    .line 65
    :cond_1
    const-string v6, "FamilyName"

    .line 66
    .line 67
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 68
    .line 69
    .line 70
    move-result v6

    .line 71
    if-eqz v6, :cond_2

    .line 72
    .line 73
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->e()Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object v5

    .line 77
    iput-object v5, v0, Lcom/tom_roush/fontbox/afm/FontMetrics;->b:Ljava/lang/String;

    .line 78
    .line 79
    goto :goto_0

    .line 80
    :cond_2
    const-string v6, "Weight"

    .line 81
    .line 82
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 83
    .line 84
    .line 85
    move-result v6

    .line 86
    if-eqz v6, :cond_3

    .line 87
    .line 88
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->e()Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    goto :goto_0

    .line 92
    :cond_3
    const-string v6, "FontBBox"

    .line 93
    .line 94
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 95
    .line 96
    .line 97
    move-result v6

    .line 98
    if-eqz v6, :cond_4

    .line 99
    .line 100
    new-instance v5, Lcom/tom_roush/fontbox/util/BoundingBox;

    .line 101
    .line 102
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 103
    .line 104
    .line 105
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->c()F

    .line 106
    .line 107
    .line 108
    move-result v6

    .line 109
    iput v6, v5, Lcom/tom_roush/fontbox/util/BoundingBox;->a:F

    .line 110
    .line 111
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->c()F

    .line 112
    .line 113
    .line 114
    move-result v6

    .line 115
    iput v6, v5, Lcom/tom_roush/fontbox/util/BoundingBox;->b:F

    .line 116
    .line 117
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->c()F

    .line 118
    .line 119
    .line 120
    move-result v6

    .line 121
    iput v6, v5, Lcom/tom_roush/fontbox/util/BoundingBox;->c:F

    .line 122
    .line 123
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->c()F

    .line 124
    .line 125
    .line 126
    move-result v6

    .line 127
    iput v6, v5, Lcom/tom_roush/fontbox/util/BoundingBox;->d:F

    .line 128
    .line 129
    iput-object v5, v0, Lcom/tom_roush/fontbox/afm/FontMetrics;->c:Lcom/tom_roush/fontbox/util/BoundingBox;

    .line 130
    .line 131
    goto :goto_0

    .line 132
    :cond_4
    const-string v6, "Version"

    .line 133
    .line 134
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 135
    .line 136
    .line 137
    move-result v6

    .line 138
    if-eqz v6, :cond_5

    .line 139
    .line 140
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->e()Ljava/lang/String;

    .line 141
    .line 142
    .line 143
    goto :goto_0

    .line 144
    :cond_5
    const-string v6, "Notice"

    .line 145
    .line 146
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 147
    .line 148
    .line 149
    move-result v6

    .line 150
    if-eqz v6, :cond_6

    .line 151
    .line 152
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->e()Ljava/lang/String;

    .line 153
    .line 154
    .line 155
    goto/16 :goto_0

    .line 156
    .line 157
    :cond_6
    const-string v6, "EncodingScheme"

    .line 158
    .line 159
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 160
    .line 161
    .line 162
    move-result v6

    .line 163
    if-eqz v6, :cond_7

    .line 164
    .line 165
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->e()Ljava/lang/String;

    .line 166
    .line 167
    .line 168
    move-result-object v5

    .line 169
    iput-object v5, v0, Lcom/tom_roush/fontbox/afm/FontMetrics;->d:Ljava/lang/String;

    .line 170
    .line 171
    goto/16 :goto_0

    .line 172
    .line 173
    :cond_7
    const-string v6, "MappingScheme"

    .line 174
    .line 175
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 176
    .line 177
    .line 178
    move-result v6

    .line 179
    if-eqz v6, :cond_8

    .line 180
    .line 181
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->d()I

    .line 182
    .line 183
    .line 184
    goto/16 :goto_0

    .line 185
    .line 186
    :cond_8
    const-string v6, "EscChar"

    .line 187
    .line 188
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 189
    .line 190
    .line 191
    move-result v6

    .line 192
    if-eqz v6, :cond_9

    .line 193
    .line 194
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->d()I

    .line 195
    .line 196
    .line 197
    goto/16 :goto_0

    .line 198
    .line 199
    :cond_9
    const-string v6, "CharacterSet"

    .line 200
    .line 201
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 202
    .line 203
    .line 204
    move-result v6

    .line 205
    if-eqz v6, :cond_a

    .line 206
    .line 207
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->e()Ljava/lang/String;

    .line 208
    .line 209
    .line 210
    move-result-object v5

    .line 211
    iput-object v5, v0, Lcom/tom_roush/fontbox/afm/FontMetrics;->e:Ljava/lang/String;

    .line 212
    .line 213
    goto/16 :goto_0

    .line 214
    .line 215
    :cond_a
    const-string v6, "Characters"

    .line 216
    .line 217
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 218
    .line 219
    .line 220
    move-result v6

    .line 221
    if-eqz v6, :cond_b

    .line 222
    .line 223
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->d()I

    .line 224
    .line 225
    .line 226
    goto/16 :goto_0

    .line 227
    .line 228
    :cond_b
    const-string v6, "IsBaseFont"

    .line 229
    .line 230
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 231
    .line 232
    .line 233
    move-result v6

    .line 234
    if-eqz v6, :cond_c

    .line 235
    .line 236
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->f()Ljava/lang/String;

    .line 237
    .line 238
    .line 239
    move-result-object v5

    .line 240
    invoke-static {v5}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    .line 241
    .line 242
    .line 243
    goto/16 :goto_0

    .line 244
    .line 245
    :cond_c
    const-string v6, "VVector"

    .line 246
    .line 247
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 248
    .line 249
    .line 250
    move-result v6

    .line 251
    if-eqz v6, :cond_d

    .line 252
    .line 253
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->c()F

    .line 254
    .line 255
    .line 256
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->c()F

    .line 257
    .line 258
    .line 259
    goto/16 :goto_0

    .line 260
    .line 261
    :cond_d
    const-string v6, "IsFixedV"

    .line 262
    .line 263
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 264
    .line 265
    .line 266
    move-result v6

    .line 267
    if-eqz v6, :cond_e

    .line 268
    .line 269
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->f()Ljava/lang/String;

    .line 270
    .line 271
    .line 272
    move-result-object v5

    .line 273
    invoke-static {v5}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    .line 274
    .line 275
    .line 276
    goto/16 :goto_0

    .line 277
    .line 278
    :cond_e
    const-string v6, "CapHeight"

    .line 279
    .line 280
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 281
    .line 282
    .line 283
    move-result v6

    .line 284
    if-eqz v6, :cond_f

    .line 285
    .line 286
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->c()F

    .line 287
    .line 288
    .line 289
    move-result v5

    .line 290
    iput v5, v0, Lcom/tom_roush/fontbox/afm/FontMetrics;->f:F

    .line 291
    .line 292
    goto/16 :goto_0

    .line 293
    .line 294
    :cond_f
    const-string v6, "XHeight"

    .line 295
    .line 296
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 297
    .line 298
    .line 299
    move-result v6

    .line 300
    if-eqz v6, :cond_10

    .line 301
    .line 302
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->c()F

    .line 303
    .line 304
    .line 305
    move-result v5

    .line 306
    iput v5, v0, Lcom/tom_roush/fontbox/afm/FontMetrics;->g:F

    .line 307
    .line 308
    goto/16 :goto_0

    .line 309
    .line 310
    :cond_10
    const-string v6, "Ascender"

    .line 311
    .line 312
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 313
    .line 314
    .line 315
    move-result v6

    .line 316
    if-eqz v6, :cond_11

    .line 317
    .line 318
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->c()F

    .line 319
    .line 320
    .line 321
    move-result v5

    .line 322
    iput v5, v0, Lcom/tom_roush/fontbox/afm/FontMetrics;->h:F

    .line 323
    .line 324
    goto/16 :goto_0

    .line 325
    .line 326
    :cond_11
    const-string v6, "Descender"

    .line 327
    .line 328
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 329
    .line 330
    .line 331
    move-result v6

    .line 332
    if-eqz v6, :cond_12

    .line 333
    .line 334
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->c()F

    .line 335
    .line 336
    .line 337
    move-result v5

    .line 338
    iput v5, v0, Lcom/tom_roush/fontbox/afm/FontMetrics;->i:F

    .line 339
    .line 340
    goto/16 :goto_0

    .line 341
    .line 342
    :cond_12
    const-string v6, "StdHW"

    .line 343
    .line 344
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 345
    .line 346
    .line 347
    move-result v6

    .line 348
    if-eqz v6, :cond_13

    .line 349
    .line 350
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->c()F

    .line 351
    .line 352
    .line 353
    goto/16 :goto_0

    .line 354
    .line 355
    :cond_13
    const-string v6, "StdVW"

    .line 356
    .line 357
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 358
    .line 359
    .line 360
    move-result v6

    .line 361
    if-eqz v6, :cond_14

    .line 362
    .line 363
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->c()F

    .line 364
    .line 365
    .line 366
    goto/16 :goto_0

    .line 367
    .line 368
    :cond_14
    const-string v6, "Comment"

    .line 369
    .line 370
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 371
    .line 372
    .line 373
    move-result v6

    .line 374
    if-eqz v6, :cond_15

    .line 375
    .line 376
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->e()Ljava/lang/String;

    .line 377
    .line 378
    .line 379
    move-result-object v5

    .line 380
    iget-object v6, v0, Lcom/tom_roush/fontbox/afm/FontMetrics;->j:Ljava/util/ArrayList;

    .line 381
    .line 382
    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 383
    .line 384
    .line 385
    goto/16 :goto_0

    .line 386
    .line 387
    :cond_15
    const-string v6, "UnderlinePosition"

    .line 388
    .line 389
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 390
    .line 391
    .line 392
    move-result v6

    .line 393
    if-eqz v6, :cond_16

    .line 394
    .line 395
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->c()F

    .line 396
    .line 397
    .line 398
    goto/16 :goto_0

    .line 399
    .line 400
    :cond_16
    const-string v6, "UnderlineThickness"

    .line 401
    .line 402
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 403
    .line 404
    .line 405
    move-result v6

    .line 406
    if-eqz v6, :cond_17

    .line 407
    .line 408
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->c()F

    .line 409
    .line 410
    .line 411
    goto/16 :goto_0

    .line 412
    .line 413
    :cond_17
    const-string v6, "ItalicAngle"

    .line 414
    .line 415
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 416
    .line 417
    .line 418
    move-result v6

    .line 419
    if-eqz v6, :cond_18

    .line 420
    .line 421
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->c()F

    .line 422
    .line 423
    .line 424
    move-result v5

    .line 425
    iput v5, v0, Lcom/tom_roush/fontbox/afm/FontMetrics;->k:F

    .line 426
    .line 427
    goto/16 :goto_0

    .line 428
    .line 429
    :cond_18
    const-string v6, "CharWidth"

    .line 430
    .line 431
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 432
    .line 433
    .line 434
    move-result v6

    .line 435
    if-eqz v6, :cond_19

    .line 436
    .line 437
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->c()F

    .line 438
    .line 439
    .line 440
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->c()F

    .line 441
    .line 442
    .line 443
    goto/16 :goto_0

    .line 444
    .line 445
    :cond_19
    const-string v6, "IsFixedPitch"

    .line 446
    .line 447
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 448
    .line 449
    .line 450
    move-result v6

    .line 451
    if-eqz v6, :cond_1a

    .line 452
    .line 453
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->f()Ljava/lang/String;

    .line 454
    .line 455
    .line 456
    move-result-object v5

    .line 457
    invoke-static {v5}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    .line 458
    .line 459
    .line 460
    goto/16 :goto_0

    .line 461
    .line 462
    :cond_1a
    const-string v6, "StartCharMetrics"

    .line 463
    .line 464
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 465
    .line 466
    .line 467
    move-result v6

    .line 468
    if-eqz v6, :cond_2e

    .line 469
    .line 470
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->d()I

    .line 471
    .line 472
    .line 473
    move-result v2

    .line 474
    new-instance v5, Ljava/util/ArrayList;

    .line 475
    .line 476
    invoke-direct {v5, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 477
    .line 478
    .line 479
    move v6, v1

    .line 480
    :goto_1
    if-ge v6, v2, :cond_2b

    .line 481
    .line 482
    new-instance v7, Lcom/tom_roush/fontbox/afm/CharMetric;

    .line 483
    .line 484
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 485
    .line 486
    .line 487
    new-instance v8, Ljava/util/ArrayList;

    .line 488
    .line 489
    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 490
    .line 491
    .line 492
    iput-object v8, v7, Lcom/tom_roush/fontbox/afm/CharMetric;->d:Ljava/util/ArrayList;

    .line 493
    .line 494
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->e()Ljava/lang/String;

    .line 495
    .line 496
    .line 497
    move-result-object v8

    .line 498
    new-instance v9, Ljava/util/StringTokenizer;

    .line 499
    .line 500
    invoke-direct {v9, v8}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;)V

    .line 501
    .line 502
    .line 503
    :goto_2
    :try_start_0
    invoke-virtual {v9}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    .line 504
    .line 505
    .line 506
    move-result v8

    .line 507
    if-eqz v8, :cond_2a

    .line 508
    .line 509
    invoke-virtual {v9}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    .line 510
    .line 511
    .line 512
    move-result-object v8

    .line 513
    const-string v10, "C"

    .line 514
    .line 515
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 516
    .line 517
    .line 518
    move-result v10

    .line 519
    if-eqz v10, :cond_1b

    .line 520
    .line 521
    invoke-virtual {v9}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    .line 522
    .line 523
    .line 524
    move-result-object v8

    .line 525
    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 526
    .line 527
    .line 528
    move-result v8

    .line 529
    iput v8, v7, Lcom/tom_roush/fontbox/afm/CharMetric;->a:I

    .line 530
    .line 531
    invoke-static {v9}, Lcom/tom_roush/fontbox/afm/AFMParser;->g(Ljava/util/StringTokenizer;)V

    .line 532
    .line 533
    .line 534
    goto :goto_2

    .line 535
    :catch_0
    move-exception p0

    .line 536
    goto/16 :goto_3

    .line 537
    .line 538
    :cond_1b
    const-string v10, "CH"

    .line 539
    .line 540
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 541
    .line 542
    .line 543
    move-result v10

    .line 544
    if-eqz v10, :cond_1c

    .line 545
    .line 546
    invoke-virtual {v9}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    .line 547
    .line 548
    .line 549
    move-result-object v8

    .line 550
    const/16 v10, 0x10

    .line 551
    .line 552
    invoke-static {v8, v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    .line 553
    .line 554
    .line 555
    move-result v8

    .line 556
    iput v8, v7, Lcom/tom_roush/fontbox/afm/CharMetric;->a:I

    .line 557
    .line 558
    invoke-static {v9}, Lcom/tom_roush/fontbox/afm/AFMParser;->g(Ljava/util/StringTokenizer;)V

    .line 559
    .line 560
    .line 561
    goto :goto_2

    .line 562
    :cond_1c
    const-string v10, "WX"

    .line 563
    .line 564
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 565
    .line 566
    .line 567
    move-result v10

    .line 568
    if-eqz v10, :cond_1d

    .line 569
    .line 570
    invoke-virtual {v9}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    .line 571
    .line 572
    .line 573
    move-result-object v8

    .line 574
    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 575
    .line 576
    .line 577
    move-result v8

    .line 578
    iput v8, v7, Lcom/tom_roush/fontbox/afm/CharMetric;->b:F

    .line 579
    .line 580
    invoke-static {v9}, Lcom/tom_roush/fontbox/afm/AFMParser;->g(Ljava/util/StringTokenizer;)V

    .line 581
    .line 582
    .line 583
    goto :goto_2

    .line 584
    :cond_1d
    const-string v10, "W0X"

    .line 585
    .line 586
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 587
    .line 588
    .line 589
    move-result v10

    .line 590
    if-eqz v10, :cond_1e

    .line 591
    .line 592
    invoke-virtual {v9}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    .line 593
    .line 594
    .line 595
    move-result-object v8

    .line 596
    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 597
    .line 598
    .line 599
    invoke-static {v9}, Lcom/tom_roush/fontbox/afm/AFMParser;->g(Ljava/util/StringTokenizer;)V

    .line 600
    .line 601
    .line 602
    goto :goto_2

    .line 603
    :cond_1e
    const-string v10, "W1X"

    .line 604
    .line 605
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 606
    .line 607
    .line 608
    move-result v10

    .line 609
    if-eqz v10, :cond_1f

    .line 610
    .line 611
    invoke-virtual {v9}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    .line 612
    .line 613
    .line 614
    move-result-object v8

    .line 615
    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 616
    .line 617
    .line 618
    invoke-static {v9}, Lcom/tom_roush/fontbox/afm/AFMParser;->g(Ljava/util/StringTokenizer;)V

    .line 619
    .line 620
    .line 621
    goto :goto_2

    .line 622
    :cond_1f
    const-string v10, "WY"

    .line 623
    .line 624
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 625
    .line 626
    .line 627
    move-result v10

    .line 628
    if-eqz v10, :cond_20

    .line 629
    .line 630
    invoke-virtual {v9}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    .line 631
    .line 632
    .line 633
    move-result-object v8

    .line 634
    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 635
    .line 636
    .line 637
    invoke-static {v9}, Lcom/tom_roush/fontbox/afm/AFMParser;->g(Ljava/util/StringTokenizer;)V

    .line 638
    .line 639
    .line 640
    goto/16 :goto_2

    .line 641
    .line 642
    :cond_20
    const-string v10, "W0Y"

    .line 643
    .line 644
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 645
    .line 646
    .line 647
    move-result v10

    .line 648
    if-eqz v10, :cond_21

    .line 649
    .line 650
    invoke-virtual {v9}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    .line 651
    .line 652
    .line 653
    move-result-object v8

    .line 654
    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 655
    .line 656
    .line 657
    invoke-static {v9}, Lcom/tom_roush/fontbox/afm/AFMParser;->g(Ljava/util/StringTokenizer;)V

    .line 658
    .line 659
    .line 660
    goto/16 :goto_2

    .line 661
    .line 662
    :cond_21
    const-string v10, "W1Y"

    .line 663
    .line 664
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 665
    .line 666
    .line 667
    move-result v10

    .line 668
    if-eqz v10, :cond_22

    .line 669
    .line 670
    invoke-virtual {v9}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    .line 671
    .line 672
    .line 673
    move-result-object v8

    .line 674
    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 675
    .line 676
    .line 677
    invoke-static {v9}, Lcom/tom_roush/fontbox/afm/AFMParser;->g(Ljava/util/StringTokenizer;)V

    .line 678
    .line 679
    .line 680
    goto/16 :goto_2

    .line 681
    .line 682
    :cond_22
    const-string v10, "W"

    .line 683
    .line 684
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 685
    .line 686
    .line 687
    move-result v10

    .line 688
    if-eqz v10, :cond_23

    .line 689
    .line 690
    invoke-virtual {v9}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    .line 691
    .line 692
    .line 693
    move-result-object v8

    .line 694
    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 695
    .line 696
    .line 697
    invoke-virtual {v9}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    .line 698
    .line 699
    .line 700
    move-result-object v8

    .line 701
    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 702
    .line 703
    .line 704
    invoke-static {v9}, Lcom/tom_roush/fontbox/afm/AFMParser;->g(Ljava/util/StringTokenizer;)V

    .line 705
    .line 706
    .line 707
    goto/16 :goto_2

    .line 708
    .line 709
    :cond_23
    const-string v10, "W0"

    .line 710
    .line 711
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 712
    .line 713
    .line 714
    move-result v10

    .line 715
    if-eqz v10, :cond_24

    .line 716
    .line 717
    invoke-virtual {v9}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    .line 718
    .line 719
    .line 720
    move-result-object v8

    .line 721
    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 722
    .line 723
    .line 724
    invoke-virtual {v9}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    .line 725
    .line 726
    .line 727
    move-result-object v8

    .line 728
    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 729
    .line 730
    .line 731
    invoke-static {v9}, Lcom/tom_roush/fontbox/afm/AFMParser;->g(Ljava/util/StringTokenizer;)V

    .line 732
    .line 733
    .line 734
    goto/16 :goto_2

    .line 735
    .line 736
    :cond_24
    const-string v10, "W1"

    .line 737
    .line 738
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 739
    .line 740
    .line 741
    move-result v10

    .line 742
    if-eqz v10, :cond_25

    .line 743
    .line 744
    invoke-virtual {v9}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    .line 745
    .line 746
    .line 747
    move-result-object v8

    .line 748
    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 749
    .line 750
    .line 751
    invoke-virtual {v9}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    .line 752
    .line 753
    .line 754
    move-result-object v8

    .line 755
    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 756
    .line 757
    .line 758
    invoke-static {v9}, Lcom/tom_roush/fontbox/afm/AFMParser;->g(Ljava/util/StringTokenizer;)V

    .line 759
    .line 760
    .line 761
    goto/16 :goto_2

    .line 762
    .line 763
    :cond_25
    const-string v10, "VV"

    .line 764
    .line 765
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 766
    .line 767
    .line 768
    move-result v10

    .line 769
    if-eqz v10, :cond_26

    .line 770
    .line 771
    invoke-virtual {v9}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    .line 772
    .line 773
    .line 774
    move-result-object v8

    .line 775
    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 776
    .line 777
    .line 778
    invoke-virtual {v9}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    .line 779
    .line 780
    .line 781
    move-result-object v8

    .line 782
    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 783
    .line 784
    .line 785
    invoke-static {v9}, Lcom/tom_roush/fontbox/afm/AFMParser;->g(Ljava/util/StringTokenizer;)V

    .line 786
    .line 787
    .line 788
    goto/16 :goto_2

    .line 789
    .line 790
    :cond_26
    const-string v10, "N"

    .line 791
    .line 792
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 793
    .line 794
    .line 795
    move-result v10

    .line 796
    if-eqz v10, :cond_27

    .line 797
    .line 798
    invoke-virtual {v9}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    .line 799
    .line 800
    .line 801
    move-result-object v8

    .line 802
    iput-object v8, v7, Lcom/tom_roush/fontbox/afm/CharMetric;->c:Ljava/lang/String;

    .line 803
    .line 804
    invoke-static {v9}, Lcom/tom_roush/fontbox/afm/AFMParser;->g(Ljava/util/StringTokenizer;)V

    .line 805
    .line 806
    .line 807
    goto/16 :goto_2

    .line 808
    .line 809
    :cond_27
    const-string v10, "B"

    .line 810
    .line 811
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 812
    .line 813
    .line 814
    move-result v10

    .line 815
    if-eqz v10, :cond_28

    .line 816
    .line 817
    invoke-virtual {v9}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    .line 818
    .line 819
    .line 820
    move-result-object v8

    .line 821
    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 822
    .line 823
    .line 824
    invoke-virtual {v9}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    .line 825
    .line 826
    .line 827
    move-result-object v8

    .line 828
    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 829
    .line 830
    .line 831
    invoke-virtual {v9}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    .line 832
    .line 833
    .line 834
    move-result-object v8

    .line 835
    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 836
    .line 837
    .line 838
    invoke-virtual {v9}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    .line 839
    .line 840
    .line 841
    move-result-object v8

    .line 842
    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 843
    .line 844
    .line 845
    invoke-static {v9}, Lcom/tom_roush/fontbox/afm/AFMParser;->g(Ljava/util/StringTokenizer;)V

    .line 846
    .line 847
    .line 848
    goto/16 :goto_2

    .line 849
    .line 850
    :cond_28
    const-string v10, "L"

    .line 851
    .line 852
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 853
    .line 854
    .line 855
    move-result v10

    .line 856
    if-eqz v10, :cond_29

    .line 857
    .line 858
    new-instance v8, Lcom/tom_roush/fontbox/afm/Ligature;

    .line 859
    .line 860
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 861
    .line 862
    .line 863
    invoke-virtual {v9}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    .line 864
    .line 865
    .line 866
    invoke-virtual {v9}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    .line 867
    .line 868
    .line 869
    iget-object v10, v7, Lcom/tom_roush/fontbox/afm/CharMetric;->d:Ljava/util/ArrayList;

    .line 870
    .line 871
    invoke-virtual {v10, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 872
    .line 873
    .line 874
    invoke-static {v9}, Lcom/tom_roush/fontbox/afm/AFMParser;->g(Ljava/util/StringTokenizer;)V

    .line 875
    .line 876
    .line 877
    goto/16 :goto_2

    .line 878
    .line 879
    :cond_29
    new-instance p0, Ljava/io/IOException;

    .line 880
    .line 881
    new-instance v0, Ljava/lang/StringBuilder;

    .line 882
    .line 883
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 884
    .line 885
    .line 886
    const-string v1, "Unknown CharMetrics command \'"

    .line 887
    .line 888
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 889
    .line 890
    .line 891
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 892
    .line 893
    .line 894
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 895
    .line 896
    .line 897
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 898
    .line 899
    .line 900
    move-result-object v0

    .line 901
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 902
    .line 903
    .line 904
    throw p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 905
    :cond_2a
    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 906
    .line 907
    .line 908
    add-int/lit8 v6, v6, 0x1

    .line 909
    .line 910
    goto/16 :goto_1

    .line 911
    .line 912
    :goto_3
    const-string v0, "Error: Corrupt AFM document:"

    .line 913
    .line 914
    invoke-static {p0, v0}, Llq;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 915
    .line 916
    .line 917
    return-object v3

    .line 918
    :cond_2b
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->f()Ljava/lang/String;

    .line 919
    .line 920
    .line 921
    move-result-object v2

    .line 922
    const-string v6, "EndCharMetrics"

    .line 923
    .line 924
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 925
    .line 926
    .line 927
    move-result v6

    .line 928
    if-eqz v6, :cond_2d

    .line 929
    .line 930
    iput-object v5, v0, Lcom/tom_roush/fontbox/afm/FontMetrics;->l:Ljava/util/ArrayList;

    .line 931
    .line 932
    new-instance v2, Ljava/util/HashMap;

    .line 933
    .line 934
    iget-object v6, v0, Lcom/tom_roush/fontbox/afm/FontMetrics;->l:Ljava/util/ArrayList;

    .line 935
    .line 936
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 937
    .line 938
    .line 939
    move-result v6

    .line 940
    invoke-direct {v2, v6}, Ljava/util/HashMap;-><init>(I)V

    .line 941
    .line 942
    .line 943
    iput-object v2, v0, Lcom/tom_roush/fontbox/afm/FontMetrics;->m:Ljava/util/HashMap;

    .line 944
    .line 945
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 946
    .line 947
    .line 948
    move-result v2

    .line 949
    move v6, v1

    .line 950
    :goto_4
    if-ge v6, v2, :cond_2c

    .line 951
    .line 952
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 953
    .line 954
    .line 955
    move-result-object v7

    .line 956
    add-int/lit8 v6, v6, 0x1

    .line 957
    .line 958
    check-cast v7, Lcom/tom_roush/fontbox/afm/CharMetric;

    .line 959
    .line 960
    iget-object v8, v0, Lcom/tom_roush/fontbox/afm/FontMetrics;->m:Ljava/util/HashMap;

    .line 961
    .line 962
    iget-object v9, v7, Lcom/tom_roush/fontbox/afm/CharMetric;->c:Ljava/lang/String;

    .line 963
    .line 964
    invoke-virtual {v8, v9, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 965
    .line 966
    .line 967
    goto :goto_4

    .line 968
    :cond_2c
    const/4 v2, 0x1

    .line 969
    goto/16 :goto_0

    .line 970
    .line 971
    :cond_2d
    const-string p0, "Error: Expected \'EndCharMetrics\' actual \'"

    .line 972
    .line 973
    invoke-static {p0, v2, v4}, Lyh;->j(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 974
    .line 975
    .line 976
    move-result-object p0

    .line 977
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 978
    .line 979
    .line 980
    return-object v3

    .line 981
    :cond_2e
    if-eqz v2, :cond_2f

    .line 982
    .line 983
    goto :goto_5

    .line 984
    :cond_2f
    const-string p0, "Unknown AFM key \'"

    .line 985
    .line 986
    invoke-static {p0, v5, v4}, Lyh;->j(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 987
    .line 988
    .line 989
    move-result-object p0

    .line 990
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 991
    .line 992
    .line 993
    return-object v3

    .line 994
    :cond_30
    :goto_5
    return-object v0

    .line 995
    :cond_31
    const-string p0, "Error: The AFM file should start with StartFontMetrics and not \'"

    .line 996
    .line 997
    invoke-static {p0, v1, v4}, Lyh;->j(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 998
    .line 999
    .line 1000
    move-result-object p0

    .line 1001
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 1002
    .line 1003
    .line 1004
    return-object v3
.end method

.method public final c()F
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->f()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method

.method public final d()I
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/afm/AFMParser;->f()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 6
    .line 7
    .line 8
    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 9
    return p0

    .line 10
    :catch_0
    move-exception p0

    .line 11
    const-string v0, "Error parsing AFM document:"

    .line 12
    .line 13
    invoke-static {p0, v0}, Llq;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    const/4 p0, 0x0

    .line 17
    return p0
.end method

.method public final e()Ljava/lang/String;
    .locals 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const/16 v1, 0x3c

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lcom/tom_roush/fontbox/afm/AFMParser;->a:Ljava/io/BufferedInputStream;

    .line 9
    .line 10
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    :goto_0
    invoke-static {v1}, Lcom/tom_roush/fontbox/afm/AFMParser;->a(I)Z

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    if-eqz v2, :cond_0

    .line 19
    .line 20
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    .line 21
    .line 22
    .line 23
    move-result v1

    .line 24
    goto :goto_0

    .line 25
    :cond_0
    int-to-char v1, v1

    .line 26
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    .line 30
    .line 31
    .line 32
    move-result v1

    .line 33
    :goto_1
    const/4 v2, -0x1

    .line 34
    if-eq v1, v2, :cond_2

    .line 35
    .line 36
    const/16 v2, 0xd

    .line 37
    .line 38
    if-eq v1, v2, :cond_2

    .line 39
    .line 40
    const/16 v2, 0xa

    .line 41
    .line 42
    if-ne v1, v2, :cond_1

    .line 43
    .line 44
    goto :goto_2

    .line 45
    :cond_1
    int-to-char v1, v1

    .line 46
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    .line 50
    .line 51
    .line 52
    move-result v1

    .line 53
    goto :goto_1

    .line 54
    :cond_2
    :goto_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    return-object p0
.end method

.method public final f()Ljava/lang/String;
    .locals 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const/16 v1, 0x18

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lcom/tom_roush/fontbox/afm/AFMParser;->a:Ljava/io/BufferedInputStream;

    .line 9
    .line 10
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    :goto_0
    invoke-static {v1}, Lcom/tom_roush/fontbox/afm/AFMParser;->a(I)Z

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    if-eqz v2, :cond_0

    .line 19
    .line 20
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    .line 21
    .line 22
    .line 23
    move-result v1

    .line 24
    goto :goto_0

    .line 25
    :cond_0
    int-to-char v1, v1

    .line 26
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    .line 30
    .line 31
    .line 32
    move-result v1

    .line 33
    :goto_1
    const/4 v2, -0x1

    .line 34
    if-eq v1, v2, :cond_1

    .line 35
    .line 36
    invoke-static {v1}, Lcom/tom_roush/fontbox/afm/AFMParser;->a(I)Z

    .line 37
    .line 38
    .line 39
    move-result v2

    .line 40
    if-nez v2, :cond_1

    .line 41
    .line 42
    int-to-char v1, v1

    .line 43
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 44
    .line 45
    .line 46
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    .line 47
    .line 48
    .line 49
    move-result v1

    .line 50
    goto :goto_1

    .line 51
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    return-object p0
.end method
