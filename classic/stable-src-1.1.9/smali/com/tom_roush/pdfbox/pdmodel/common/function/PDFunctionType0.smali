.class public Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;
.super Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0$Rinterpol;
    }
.end annotation


# instance fields
.field public o:Lcom/tom_roush/pdfbox/cos/COSArray;

.field public p:Lcom/tom_roush/pdfbox/cos/COSArray;

.field public q:Lcom/tom_roush/pdfbox/cos/COSArray;

.field public r:[[I


# virtual methods
.method public final f([F)[F
    .locals 20

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;->o()Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/cos/COSArray;->G()[F

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->h()Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->W:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 16
    .line 17
    const/4 v4, 0x0

    .line 18
    const/4 v5, -0x1

    .line 19
    invoke-virtual {v2, v3, v4, v5}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 20
    .line 21
    .line 22
    move-result v2

    .line 23
    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    .line 24
    .line 25
    int-to-double v2, v2

    .line 26
    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->pow(DD)D

    .line 27
    .line 28
    .line 29
    move-result-wide v2

    .line 30
    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    .line 31
    .line 32
    sub-double/2addr v2, v6

    .line 33
    double-to-float v2, v2

    .line 34
    move-object/from16 v3, p1

    .line 35
    .line 36
    array-length v6, v3

    .line 37
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->j()I

    .line 38
    .line 39
    .line 40
    move-result v7

    .line 41
    new-array v8, v6, [I

    .line 42
    .line 43
    new-array v9, v6, [I

    .line 44
    .line 45
    invoke-virtual {v3}, [F->clone()Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v3

    .line 49
    check-cast v3, [F

    .line 50
    .line 51
    const/4 v11, 0x0

    .line 52
    :goto_0
    if-ge v11, v6, :cond_4

    .line 53
    .line 54
    iget-object v13, v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->k:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 55
    .line 56
    if-nez v13, :cond_0

    .line 57
    .line 58
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->h()Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 59
    .line 60
    .line 61
    move-result-object v13

    .line 62
    sget-object v14, Lcom/tom_roush/pdfbox/cos/COSName;->l1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 63
    .line 64
    invoke-virtual {v13, v14}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 65
    .line 66
    .line 67
    move-result-object v13

    .line 68
    check-cast v13, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 69
    .line 70
    iput-object v13, v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->k:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 71
    .line 72
    :cond_0
    iget-object v13, v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->k:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 73
    .line 74
    new-instance v14, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;

    .line 75
    .line 76
    invoke-direct {v14, v13, v11}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;-><init>(Lcom/tom_roush/pdfbox/cos/COSArray;I)V

    .line 77
    .line 78
    .line 79
    iget-object v13, v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;->o:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 80
    .line 81
    if-nez v13, :cond_2

    .line 82
    .line 83
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->h()Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 84
    .line 85
    .line 86
    move-result-object v13

    .line 87
    sget-object v15, Lcom/tom_roush/pdfbox/cos/COSName;->t1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 88
    .line 89
    invoke-virtual {v13, v15}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 90
    .line 91
    .line 92
    move-result-object v13

    .line 93
    check-cast v13, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 94
    .line 95
    iput-object v13, v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;->o:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 96
    .line 97
    if-nez v13, :cond_2

    .line 98
    .line 99
    new-instance v13, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 100
    .line 101
    invoke-direct {v13}, Lcom/tom_roush/pdfbox/cos/COSArray;-><init>()V

    .line 102
    .line 103
    .line 104
    iput-object v13, v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;->o:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 105
    .line 106
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;->o()Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 107
    .line 108
    .line 109
    move-result-object v13

    .line 110
    iget-object v15, v13, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 111
    .line 112
    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    .line 113
    .line 114
    .line 115
    move-result v15

    .line 116
    move-object/from16 v16, v4

    .line 117
    .line 118
    const/4 v4, 0x0

    .line 119
    :goto_1
    if-ge v4, v15, :cond_1

    .line 120
    .line 121
    iget-object v10, v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;->o:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 122
    .line 123
    sget-object v12, Lcom/tom_roush/pdfbox/cos/COSInteger;->l:Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 124
    .line 125
    invoke-virtual {v10, v12}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 126
    .line 127
    .line 128
    iget-object v10, v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;->o:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 129
    .line 130
    invoke-virtual {v13, v4, v5}, Lcom/tom_roush/pdfbox/cos/COSArray;->A(II)I

    .line 131
    .line 132
    .line 133
    move-result v12

    .line 134
    move/from16 v17, v6

    .line 135
    .line 136
    int-to-long v5, v12

    .line 137
    const-wide/16 v18, 0x1

    .line 138
    .line 139
    sub-long v5, v5, v18

    .line 140
    .line 141
    invoke-static {v5, v6}, Lcom/tom_roush/pdfbox/cos/COSInteger;->C(J)Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 142
    .line 143
    .line 144
    move-result-object v5

    .line 145
    invoke-virtual {v10, v5}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 146
    .line 147
    .line 148
    add-int/lit8 v4, v4, 0x1

    .line 149
    .line 150
    move/from16 v6, v17

    .line 151
    .line 152
    const/4 v5, -0x1

    .line 153
    goto :goto_1

    .line 154
    :cond_1
    :goto_2
    move/from16 v17, v6

    .line 155
    .line 156
    goto :goto_3

    .line 157
    :cond_2
    move-object/from16 v16, v4

    .line 158
    .line 159
    goto :goto_2

    .line 160
    :goto_3
    iget-object v4, v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;->o:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 161
    .line 162
    if-eqz v4, :cond_3

    .line 163
    .line 164
    iget-object v5, v4, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 165
    .line 166
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 167
    .line 168
    .line 169
    move-result v5

    .line 170
    mul-int/lit8 v6, v11, 0x2

    .line 171
    .line 172
    add-int/lit8 v6, v6, 0x1

    .line 173
    .line 174
    if-lt v5, v6, :cond_3

    .line 175
    .line 176
    new-instance v5, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;

    .line 177
    .line 178
    invoke-direct {v5, v4, v11}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;-><init>(Lcom/tom_roush/pdfbox/cos/COSArray;I)V

    .line 179
    .line 180
    .line 181
    goto :goto_4

    .line 182
    :cond_3
    move-object/from16 v5, v16

    .line 183
    .line 184
    :goto_4
    aget v4, v3, v11

    .line 185
    .line 186
    invoke-virtual {v14}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->c()F

    .line 187
    .line 188
    .line 189
    move-result v6

    .line 190
    invoke-virtual {v14}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->a()F

    .line 191
    .line 192
    .line 193
    move-result v10

    .line 194
    invoke-static {v4, v6, v10}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->a(FFF)F

    .line 195
    .line 196
    .line 197
    move-result v4

    .line 198
    aput v4, v3, v11

    .line 199
    .line 200
    invoke-virtual {v14}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->c()F

    .line 201
    .line 202
    .line 203
    move-result v6

    .line 204
    invoke-virtual {v14}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->a()F

    .line 205
    .line 206
    .line 207
    move-result v10

    .line 208
    invoke-virtual {v5}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->c()F

    .line 209
    .line 210
    .line 211
    move-result v12

    .line 212
    invoke-virtual {v5}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->a()F

    .line 213
    .line 214
    .line 215
    move-result v5

    .line 216
    invoke-static {v4, v6, v10, v12, v5}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->l(FFFFF)F

    .line 217
    .line 218
    .line 219
    move-result v4

    .line 220
    aput v4, v3, v11

    .line 221
    .line 222
    aget v5, v1, v11

    .line 223
    .line 224
    const/high16 v6, 0x3f800000    # 1.0f

    .line 225
    .line 226
    sub-float/2addr v5, v6

    .line 227
    const/4 v6, 0x0

    .line 228
    invoke-static {v4, v6, v5}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->a(FFF)F

    .line 229
    .line 230
    .line 231
    move-result v4

    .line 232
    aput v4, v3, v11

    .line 233
    .line 234
    float-to-double v4, v4

    .line 235
    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    .line 236
    .line 237
    .line 238
    move-result-wide v4

    .line 239
    double-to-int v4, v4

    .line 240
    aput v4, v8, v11

    .line 241
    .line 242
    aget v4, v3, v11

    .line 243
    .line 244
    float-to-double v4, v4

    .line 245
    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    .line 246
    .line 247
    .line 248
    move-result-wide v4

    .line 249
    double-to-int v4, v4

    .line 250
    aput v4, v9, v11

    .line 251
    .line 252
    add-int/lit8 v11, v11, 0x1

    .line 253
    .line 254
    move-object/from16 v4, v16

    .line 255
    .line 256
    move/from16 v6, v17

    .line 257
    .line 258
    const/4 v5, -0x1

    .line 259
    goto/16 :goto_0

    .line 260
    .line 261
    :cond_4
    move-object/from16 v16, v4

    .line 262
    .line 263
    new-instance v1, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0$Rinterpol;

    .line 264
    .line 265
    invoke-direct {v1, v0, v3, v8, v9}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0$Rinterpol;-><init>(Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;[F[I[I)V

    .line 266
    .line 267
    .line 268
    iget v3, v1, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0$Rinterpol;->d:I

    .line 269
    .line 270
    new-array v3, v3, [I

    .line 271
    .line 272
    const/4 v4, 0x0

    .line 273
    invoke-virtual {v1, v4, v3}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0$Rinterpol;->c(I[I)[F

    .line 274
    .line 275
    .line 276
    move-result-object v1

    .line 277
    move v10, v4

    .line 278
    :goto_5
    if-ge v10, v7, :cond_8

    .line 279
    .line 280
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->k()Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 281
    .line 282
    .line 283
    move-result-object v3

    .line 284
    new-instance v4, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;

    .line 285
    .line 286
    invoke-direct {v4, v3, v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;-><init>(Lcom/tom_roush/pdfbox/cos/COSArray;I)V

    .line 287
    .line 288
    .line 289
    iget-object v3, v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;->p:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 290
    .line 291
    if-nez v3, :cond_5

    .line 292
    .line 293
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->h()Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 294
    .line 295
    .line 296
    move-result-object v3

    .line 297
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->V0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 298
    .line 299
    invoke-virtual {v3, v5}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 300
    .line 301
    .line 302
    move-result-object v3

    .line 303
    check-cast v3, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 304
    .line 305
    iput-object v3, v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;->p:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 306
    .line 307
    if-nez v3, :cond_5

    .line 308
    .line 309
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->k()Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 310
    .line 311
    .line 312
    move-result-object v3

    .line 313
    iput-object v3, v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;->p:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 314
    .line 315
    :cond_5
    iget-object v3, v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;->p:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 316
    .line 317
    if-eqz v3, :cond_6

    .line 318
    .line 319
    iget-object v5, v3, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 320
    .line 321
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 322
    .line 323
    .line 324
    move-result v5

    .line 325
    mul-int/lit8 v6, v10, 0x2

    .line 326
    .line 327
    add-int/lit8 v6, v6, 0x1

    .line 328
    .line 329
    if-lt v5, v6, :cond_6

    .line 330
    .line 331
    new-instance v5, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;

    .line 332
    .line 333
    invoke-direct {v5, v3, v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;-><init>(Lcom/tom_roush/pdfbox/cos/COSArray;I)V

    .line 334
    .line 335
    .line 336
    goto :goto_6

    .line 337
    :cond_6
    move-object/from16 v5, v16

    .line 338
    .line 339
    :goto_6
    if-eqz v5, :cond_7

    .line 340
    .line 341
    aget v3, v1, v10

    .line 342
    .line 343
    invoke-virtual {v5}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->c()F

    .line 344
    .line 345
    .line 346
    move-result v6

    .line 347
    invoke-virtual {v5}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->a()F

    .line 348
    .line 349
    .line 350
    move-result v5

    .line 351
    const/4 v8, 0x0

    .line 352
    invoke-static {v3, v8, v2, v6, v5}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->l(FFFFF)F

    .line 353
    .line 354
    .line 355
    move-result v3

    .line 356
    aput v3, v1, v10

    .line 357
    .line 358
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->c()F

    .line 359
    .line 360
    .line 361
    move-result v5

    .line 362
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->a()F

    .line 363
    .line 364
    .line 365
    move-result v4

    .line 366
    invoke-static {v3, v5, v4}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->a(FFF)F

    .line 367
    .line 368
    .line 369
    move-result v3

    .line 370
    aput v3, v1, v10

    .line 371
    .line 372
    add-int/lit8 v10, v10, 0x1

    .line 373
    .line 374
    goto :goto_5

    .line 375
    :cond_7
    const-string v0, "Range missing in function /Decode entry"

    .line 376
    .line 377
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 378
    .line 379
    .line 380
    return-object v16

    .line 381
    :cond_8
    return-object v1
.end method

.method public final i()I
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public final o()Lcom/tom_roush/pdfbox/cos/COSArray;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;->q:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->h()Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->z4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 10
    .line 11
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 16
    .line 17
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;->q:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 18
    .line 19
    :cond_0
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType0;->q:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 20
    .line 21
    return-object p0
.end method
