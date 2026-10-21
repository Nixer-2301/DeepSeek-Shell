.class final Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2Embedder;
.super Lcom/tom_roush/pdfbox/pdmodel/font/TrueTypeEmbedder;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2Embedder$State;
    }
.end annotation


# instance fields
.field public final d:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

.field public final e:Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;

.field public final f:Lcom/tom_roush/pdfbox/cos/COSDictionary;

.field public final g:Lcom/tom_roush/pdfbox/cos/COSDictionary;


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/pdmodel/PDDocument;Lcom/tom_roush/pdfbox/cos/COSDictionary;Lcom/tom_roush/fontbox/ttf/TrueTypeFont;Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;)V
    .locals 27

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    invoke-direct/range {p0 .. p3}, Lcom/tom_roush/pdfbox/pdmodel/font/TrueTypeEmbedder;-><init>(Lcom/tom_roush/pdfbox/pdmodel/PDDocument;Lcom/tom_roush/pdfbox/cos/COSDictionary;Lcom/tom_roush/fontbox/ttf/TrueTypeFont;)V

    .line 6
    .line 7
    .line 8
    move-object/from16 v2, p1

    .line 9
    .line 10
    iput-object v2, v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2Embedder;->d:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

    .line 11
    .line 12
    iput-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2Embedder;->f:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 13
    .line 14
    move-object/from16 v2, p4

    .line 15
    .line 16
    iput-object v2, v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2Embedder;->e:Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;

    .line 17
    .line 18
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->K4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 19
    .line 20
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->Y4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 21
    .line 22
    invoke-virtual {v1, v2, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 23
    .line 24
    .line 25
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->N:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 26
    .line 27
    iget-object v4, v0, Lcom/tom_roush/pdfbox/pdmodel/font/TrueTypeEmbedder;->b:Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    .line 28
    .line 29
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->f()Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v4

    .line 33
    invoke-virtual {v1, v3, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->V(Lcom/tom_roush/pdfbox/cos/COSName;Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->v1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 37
    .line 38
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->n2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 39
    .line 40
    invoke-virtual {v1, v4, v5}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 41
    .line 42
    .line 43
    new-instance v4, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 44
    .line 45
    invoke-direct {v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;-><init>()V

    .line 46
    .line 47
    .line 48
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->X4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 49
    .line 50
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->K1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 51
    .line 52
    invoke-virtual {v4, v5, v6}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 53
    .line 54
    .line 55
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->v0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 56
    .line 57
    invoke-virtual {v4, v2, v5}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 58
    .line 59
    .line 60
    iget-object v2, v0, Lcom/tom_roush/pdfbox/pdmodel/font/TrueTypeEmbedder;->b:Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    .line 61
    .line 62
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->f()Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v5

    .line 66
    invoke-virtual {v4, v3, v5}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->V(Lcom/tom_roush/pdfbox/cos/COSName;Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    new-instance v3, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 70
    .line 71
    invoke-direct {v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;-><init>()V

    .line 72
    .line 73
    .line 74
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->h4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 75
    .line 76
    const-string v6, "Adobe"

    .line 77
    .line 78
    invoke-virtual {v3, v5, v6}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->X(Lcom/tom_roush/pdfbox/cos/COSName;Ljava/lang/String;)V

    .line 79
    .line 80
    .line 81
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->G3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 82
    .line 83
    const-string v6, "Identity"

    .line 84
    .line 85
    invoke-virtual {v3, v5, v6}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->X(Lcom/tom_roush/pdfbox/cos/COSName;Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->L4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 89
    .line 90
    const/4 v6, 0x0

    .line 91
    invoke-virtual {v3, v5, v6}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->S(Lcom/tom_roush/pdfbox/cos/COSName;I)V

    .line 92
    .line 93
    .line 94
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->x0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 95
    .line 96
    invoke-virtual {v4, v5, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 97
    .line 98
    .line 99
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->M1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 100
    .line 101
    iget-object v2, v2, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 102
    .line 103
    invoke-virtual {v4, v3, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 104
    .line 105
    .line 106
    iget-object v2, v0, Lcom/tom_roush/pdfbox/pdmodel/font/TrueTypeEmbedder;->a:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 107
    .line 108
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->p()I

    .line 109
    .line 110
    .line 111
    move-result v3

    .line 112
    mul-int/lit8 v5, v3, 0x2

    .line 113
    .line 114
    new-array v7, v5, [I

    .line 115
    .line 116
    const-string v8, "hmtx"

    .line 117
    .line 118
    invoke-virtual {v2, v8}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 119
    .line 120
    .line 121
    move-result-object v8

    .line 122
    check-cast v8, Lcom/tom_roush/fontbox/ttf/HorizontalMetricsTable;

    .line 123
    .line 124
    move v9, v6

    .line 125
    :goto_0
    const/4 v10, 0x1

    .line 126
    if-ge v9, v3, :cond_0

    .line 127
    .line 128
    mul-int/lit8 v11, v9, 0x2

    .line 129
    .line 130
    aput v9, v7, v11

    .line 131
    .line 132
    add-int/2addr v11, v10

    .line 133
    invoke-virtual {v8, v9}, Lcom/tom_roush/fontbox/ttf/HorizontalMetricsTable;->b(I)I

    .line 134
    .line 135
    .line 136
    move-result v10

    .line 137
    aput v10, v7, v11

    .line 138
    .line 139
    add-int/lit8 v9, v9, 0x1

    .line 140
    .line 141
    goto :goto_0

    .line 142
    :cond_0
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->i5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 143
    .line 144
    const/4 v9, 0x2

    .line 145
    if-lt v5, v9, :cond_21

    .line 146
    .line 147
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->o()Lcom/tom_roush/fontbox/ttf/HeaderTable;

    .line 148
    .line 149
    .line 150
    move-result-object v2

    .line 151
    iget v2, v2, Lcom/tom_roush/fontbox/ttf/HeaderTable;->f:I

    .line 152
    .line 153
    int-to-float v2, v2

    .line 154
    const/high16 v11, 0x447a0000    # 1000.0f

    .line 155
    .line 156
    div-float/2addr v11, v2

    .line 157
    aget v2, v7, v6

    .line 158
    .line 159
    int-to-long v12, v2

    .line 160
    aget v2, v7, v10

    .line 161
    .line 162
    int-to-float v2, v2

    .line 163
    mul-float/2addr v2, v11

    .line 164
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    .line 165
    .line 166
    .line 167
    move-result v2

    .line 168
    int-to-long v14, v2

    .line 169
    new-instance v2, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 170
    .line 171
    invoke-direct {v2}, Lcom/tom_roush/pdfbox/cos/COSArray;-><init>()V

    .line 172
    .line 173
    .line 174
    const/16 p1, 0x0

    .line 175
    .line 176
    new-instance v8, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 177
    .line 178
    invoke-direct {v8}, Lcom/tom_roush/pdfbox/cos/COSArray;-><init>()V

    .line 179
    .line 180
    .line 181
    invoke-static {v12, v13}, Lcom/tom_roush/pdfbox/cos/COSInteger;->C(J)Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 182
    .line 183
    .line 184
    move-result-object v6

    .line 185
    invoke-virtual {v8, v6}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 186
    .line 187
    .line 188
    sget-object v6, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2Embedder$State;->c:Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2Embedder$State;

    .line 189
    .line 190
    move-object/from16 v16, v6

    .line 191
    .line 192
    move/from16 v17, v10

    .line 193
    .line 194
    :goto_1
    add-int/lit8 v10, v5, -0x1

    .line 195
    .line 196
    if-ge v9, v10, :cond_a

    .line 197
    .line 198
    aget v10, v7, v9

    .line 199
    .line 200
    move/from16 v18, v5

    .line 201
    .line 202
    move-object/from16 v19, v6

    .line 203
    .line 204
    int-to-long v5, v10

    .line 205
    add-int/lit8 v10, v9, 0x1

    .line 206
    .line 207
    aget v10, v7, v10

    .line 208
    .line 209
    int-to-float v10, v10

    .line 210
    mul-float/2addr v10, v11

    .line 211
    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    .line 212
    .line 213
    .line 214
    move-result v10

    .line 215
    move-wide/from16 v20, v5

    .line 216
    .line 217
    int-to-long v5, v10

    .line 218
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Enum;->ordinal()I

    .line 219
    .line 220
    .line 221
    move-result v10

    .line 222
    const-wide/16 v22, 0x1

    .line 223
    .line 224
    sget-object v24, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2Embedder$State;->k:Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2Embedder$State;

    .line 225
    .line 226
    if-eqz v10, :cond_6

    .line 227
    .line 228
    move-wide/from16 v25, v5

    .line 229
    .line 230
    move/from16 v5, v17

    .line 231
    .line 232
    if-eq v10, v5, :cond_3

    .line 233
    .line 234
    const/4 v5, 0x2

    .line 235
    if-eq v10, v5, :cond_1

    .line 236
    .line 237
    goto/16 :goto_4

    .line 238
    .line 239
    :cond_1
    add-long v22, v12, v22

    .line 240
    .line 241
    cmp-long v5, v20, v22

    .line 242
    .line 243
    if-nez v5, :cond_2

    .line 244
    .line 245
    cmp-long v5, v25, v14

    .line 246
    .line 247
    if-eqz v5, :cond_9

    .line 248
    .line 249
    :cond_2
    invoke-static {v12, v13}, Lcom/tom_roush/pdfbox/cos/COSInteger;->C(J)Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 250
    .line 251
    .line 252
    move-result-object v5

    .line 253
    invoke-virtual {v8, v5}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 254
    .line 255
    .line 256
    invoke-static {v14, v15}, Lcom/tom_roush/pdfbox/cos/COSInteger;->C(J)Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 257
    .line 258
    .line 259
    move-result-object v5

    .line 260
    invoke-virtual {v8, v5}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 261
    .line 262
    .line 263
    invoke-static/range {v20 .. v21}, Lcom/tom_roush/pdfbox/cos/COSInteger;->C(J)Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 264
    .line 265
    .line 266
    move-result-object v5

    .line 267
    invoke-virtual {v8, v5}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 268
    .line 269
    .line 270
    :goto_2
    move-object/from16 v16, v19

    .line 271
    .line 272
    goto :goto_4

    .line 273
    :cond_3
    add-long v22, v12, v22

    .line 274
    .line 275
    cmp-long v5, v20, v22

    .line 276
    .line 277
    if-nez v5, :cond_4

    .line 278
    .line 279
    cmp-long v6, v25, v14

    .line 280
    .line 281
    if-nez v6, :cond_4

    .line 282
    .line 283
    invoke-virtual {v8, v2}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 284
    .line 285
    .line 286
    invoke-static {v12, v13}, Lcom/tom_roush/pdfbox/cos/COSInteger;->C(J)Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 287
    .line 288
    .line 289
    move-result-object v5

    .line 290
    invoke-virtual {v8, v5}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 291
    .line 292
    .line 293
    :goto_3
    move-object/from16 v16, v24

    .line 294
    .line 295
    goto :goto_4

    .line 296
    :cond_4
    if-nez v5, :cond_5

    .line 297
    .line 298
    invoke-static {v14, v15}, Lcom/tom_roush/pdfbox/cos/COSInteger;->C(J)Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 299
    .line 300
    .line 301
    move-result-object v5

    .line 302
    invoke-virtual {v2, v5}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 303
    .line 304
    .line 305
    goto :goto_4

    .line 306
    :cond_5
    invoke-static {v14, v15}, Lcom/tom_roush/pdfbox/cos/COSInteger;->C(J)Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 307
    .line 308
    .line 309
    move-result-object v5

    .line 310
    invoke-virtual {v2, v5}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 311
    .line 312
    .line 313
    invoke-virtual {v8, v2}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 314
    .line 315
    .line 316
    invoke-static/range {v20 .. v21}, Lcom/tom_roush/pdfbox/cos/COSInteger;->C(J)Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 317
    .line 318
    .line 319
    move-result-object v5

    .line 320
    invoke-virtual {v8, v5}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 321
    .line 322
    .line 323
    goto :goto_2

    .line 324
    :cond_6
    move-wide/from16 v25, v5

    .line 325
    .line 326
    add-long v12, v12, v22

    .line 327
    .line 328
    cmp-long v5, v20, v12

    .line 329
    .line 330
    if-nez v5, :cond_7

    .line 331
    .line 332
    cmp-long v6, v25, v14

    .line 333
    .line 334
    if-nez v6, :cond_7

    .line 335
    .line 336
    goto :goto_3

    .line 337
    :cond_7
    if-nez v5, :cond_8

    .line 338
    .line 339
    new-instance v2, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 340
    .line 341
    invoke-direct {v2}, Lcom/tom_roush/pdfbox/cos/COSArray;-><init>()V

    .line 342
    .line 343
    .line 344
    invoke-static {v14, v15}, Lcom/tom_roush/pdfbox/cos/COSInteger;->C(J)Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 345
    .line 346
    .line 347
    move-result-object v5

    .line 348
    invoke-virtual {v2, v5}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 349
    .line 350
    .line 351
    sget-object v16, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2Embedder$State;->j:Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2Embedder$State;

    .line 352
    .line 353
    goto :goto_4

    .line 354
    :cond_8
    new-instance v2, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 355
    .line 356
    invoke-direct {v2}, Lcom/tom_roush/pdfbox/cos/COSArray;-><init>()V

    .line 357
    .line 358
    .line 359
    invoke-static {v14, v15}, Lcom/tom_roush/pdfbox/cos/COSInteger;->C(J)Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 360
    .line 361
    .line 362
    move-result-object v5

    .line 363
    invoke-virtual {v2, v5}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 364
    .line 365
    .line 366
    invoke-virtual {v8, v2}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 367
    .line 368
    .line 369
    invoke-static/range {v20 .. v21}, Lcom/tom_roush/pdfbox/cos/COSInteger;->C(J)Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 370
    .line 371
    .line 372
    move-result-object v5

    .line 373
    invoke-virtual {v8, v5}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 374
    .line 375
    .line 376
    :cond_9
    :goto_4
    add-int/lit8 v9, v9, 0x2

    .line 377
    .line 378
    move/from16 v5, v18

    .line 379
    .line 380
    move-object/from16 v6, v19

    .line 381
    .line 382
    move-wide/from16 v12, v20

    .line 383
    .line 384
    move-wide/from16 v14, v25

    .line 385
    .line 386
    const/16 v17, 0x1

    .line 387
    .line 388
    goto/16 :goto_1

    .line 389
    .line 390
    :cond_a
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Enum;->ordinal()I

    .line 391
    .line 392
    .line 393
    move-result v5

    .line 394
    if-eqz v5, :cond_d

    .line 395
    .line 396
    const/4 v6, 0x1

    .line 397
    if-eq v5, v6, :cond_c

    .line 398
    .line 399
    const/4 v6, 0x2

    .line 400
    if-eq v5, v6, :cond_b

    .line 401
    .line 402
    goto :goto_5

    .line 403
    :cond_b
    invoke-static {v12, v13}, Lcom/tom_roush/pdfbox/cos/COSInteger;->C(J)Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 404
    .line 405
    .line 406
    move-result-object v2

    .line 407
    invoke-virtual {v8, v2}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 408
    .line 409
    .line 410
    invoke-static {v14, v15}, Lcom/tom_roush/pdfbox/cos/COSInteger;->C(J)Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 411
    .line 412
    .line 413
    move-result-object v2

    .line 414
    invoke-virtual {v8, v2}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 415
    .line 416
    .line 417
    goto :goto_5

    .line 418
    :cond_c
    invoke-static {v14, v15}, Lcom/tom_roush/pdfbox/cos/COSInteger;->C(J)Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 419
    .line 420
    .line 421
    move-result-object v5

    .line 422
    invoke-virtual {v2, v5}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 423
    .line 424
    .line 425
    invoke-virtual {v8, v2}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 426
    .line 427
    .line 428
    goto :goto_5

    .line 429
    :cond_d
    new-instance v2, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 430
    .line 431
    invoke-direct {v2}, Lcom/tom_roush/pdfbox/cos/COSArray;-><init>()V

    .line 432
    .line 433
    .line 434
    invoke-static {v14, v15}, Lcom/tom_roush/pdfbox/cos/COSInteger;->C(J)Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 435
    .line 436
    .line 437
    move-result-object v5

    .line 438
    invoke-virtual {v2, v5}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 439
    .line 440
    .line 441
    invoke-virtual {v8, v2}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 442
    .line 443
    .line 444
    :goto_5
    invoke-virtual {v4, v3, v8}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 445
    .line 446
    .line 447
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->w0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 448
    .line 449
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->m2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 450
    .line 451
    invoke-virtual {v4, v2, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 452
    .line 453
    .line 454
    iput-object v4, v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2Embedder;->g:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 455
    .line 456
    new-instance v2, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 457
    .line 458
    invoke-direct {v2}, Lcom/tom_roush/pdfbox/cos/COSArray;-><init>()V

    .line 459
    .line 460
    .line 461
    invoke-virtual {v2, v4}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 462
    .line 463
    .line 464
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->b1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 465
    .line 466
    invoke-virtual {v1, v3, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 467
    .line 468
    .line 469
    iget-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2Embedder;->d:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

    .line 470
    .line 471
    new-instance v2, Lcom/tom_roush/pdfbox/pdmodel/font/ToUnicodeWriter;

    .line 472
    .line 473
    invoke-direct {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/ToUnicodeWriter;-><init>()V

    .line 474
    .line 475
    .line 476
    iget-object v3, v0, Lcom/tom_roush/pdfbox/pdmodel/font/TrueTypeEmbedder;->a:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 477
    .line 478
    const-string v4, "maxp"

    .line 479
    .line 480
    invoke-virtual {v3, v4}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 481
    .line 482
    .line 483
    move-result-object v3

    .line 484
    check-cast v3, Lcom/tom_roush/fontbox/ttf/MaximumProfileTable;

    .line 485
    .line 486
    iget v3, v3, Lcom/tom_roush/fontbox/ttf/MaximumProfileTable;->f:I

    .line 487
    .line 488
    const/4 v4, 0x0

    .line 489
    const/4 v5, 0x1

    .line 490
    :goto_6
    iget-object v6, v2, Lcom/tom_roush/pdfbox/pdmodel/font/ToUnicodeWriter;->a:Ljava/util/TreeMap;

    .line 491
    .line 492
    if-gt v5, v3, :cond_12

    .line 493
    .line 494
    iget-object v7, v0, Lcom/tom_roush/pdfbox/pdmodel/font/TrueTypeEmbedder;->c:Lcom/tom_roush/fontbox/ttf/CmapLookup;

    .line 495
    .line 496
    invoke-interface {v7, v5}, Lcom/tom_roush/fontbox/ttf/CmapLookup;->b(I)Ljava/util/ArrayList;

    .line 497
    .line 498
    .line 499
    move-result-object v7

    .line 500
    if-eqz v7, :cond_11

    .line 501
    .line 502
    const/4 v8, 0x0

    .line 503
    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 504
    .line 505
    .line 506
    move-result-object v7

    .line 507
    check-cast v7, Ljava/lang/Integer;

    .line 508
    .line 509
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    .line 510
    .line 511
    .line 512
    move-result v7

    .line 513
    const v9, 0xffff

    .line 514
    .line 515
    .line 516
    if-le v7, v9, :cond_e

    .line 517
    .line 518
    const/4 v4, 0x1

    .line 519
    :cond_e
    new-instance v10, Ljava/lang/String;

    .line 520
    .line 521
    filled-new-array {v7}, [I

    .line 522
    .line 523
    .line 524
    move-result-object v7

    .line 525
    const/4 v11, 0x1

    .line 526
    invoke-direct {v10, v7, v8, v11}, Ljava/lang/String;-><init>([III)V

    .line 527
    .line 528
    .line 529
    if-ltz v5, :cond_10

    .line 530
    .line 531
    if-gt v5, v9, :cond_10

    .line 532
    .line 533
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    .line 534
    .line 535
    .line 536
    move-result v7

    .line 537
    if-nez v7, :cond_f

    .line 538
    .line 539
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 540
    .line 541
    .line 542
    move-result-object v7

    .line 543
    invoke-virtual {v6, v7, v10}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 544
    .line 545
    .line 546
    goto :goto_7

    .line 547
    :cond_f
    const-string v0, "Text is null or empty"

    .line 548
    .line 549
    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    .line 550
    .line 551
    .line 552
    throw p1

    .line 553
    :cond_10
    const-string v0, "CID is not valid"

    .line 554
    .line 555
    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    .line 556
    .line 557
    .line 558
    throw p1

    .line 559
    :cond_11
    :goto_7
    add-int/lit8 v5, v5, 0x1

    .line 560
    .line 561
    goto :goto_6

    .line 562
    :cond_12
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    .line 563
    .line 564
    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 565
    .line 566
    .line 567
    new-instance v3, Ljava/io/BufferedWriter;

    .line 568
    .line 569
    new-instance v5, Ljava/io/OutputStreamWriter;

    .line 570
    .line 571
    sget-object v7, Lcom/tom_roush/pdfbox/util/Charsets;->a:Ljava/nio/charset/Charset;

    .line 572
    .line 573
    invoke-direct {v5, v2, v7}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    .line 574
    .line 575
    .line 576
    invoke-direct {v3, v5}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    .line 577
    .line 578
    .line 579
    const-string v5, "/CIDInit /ProcSet findresource begin"

    .line 580
    .line 581
    invoke-virtual {v3, v5}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 582
    .line 583
    .line 584
    const/16 v5, 0xa

    .line 585
    .line 586
    invoke-virtual {v3, v5}, Ljava/io/BufferedWriter;->write(I)V

    .line 587
    .line 588
    .line 589
    const-string v7, "12 dict begin\n"

    .line 590
    .line 591
    invoke-virtual {v3, v7}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 592
    .line 593
    .line 594
    invoke-virtual {v3, v5}, Ljava/io/BufferedWriter;->write(I)V

    .line 595
    .line 596
    .line 597
    const-string v7, "begincmap"

    .line 598
    .line 599
    invoke-virtual {v3, v7}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 600
    .line 601
    .line 602
    invoke-virtual {v3, v5}, Ljava/io/BufferedWriter;->write(I)V

    .line 603
    .line 604
    .line 605
    const-string v7, "/CIDSystemInfo"

    .line 606
    .line 607
    invoke-virtual {v3, v7}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 608
    .line 609
    .line 610
    invoke-virtual {v3, v5}, Ljava/io/BufferedWriter;->write(I)V

    .line 611
    .line 612
    .line 613
    const-string v7, "<< /Registry (Adobe)"

    .line 614
    .line 615
    invoke-virtual {v3, v7}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 616
    .line 617
    .line 618
    invoke-virtual {v3, v5}, Ljava/io/BufferedWriter;->write(I)V

    .line 619
    .line 620
    .line 621
    const-string v7, "/Ordering (UCS)"

    .line 622
    .line 623
    invoke-virtual {v3, v7}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 624
    .line 625
    .line 626
    invoke-virtual {v3, v5}, Ljava/io/BufferedWriter;->write(I)V

    .line 627
    .line 628
    .line 629
    const-string v7, "/Supplement 0"

    .line 630
    .line 631
    invoke-virtual {v3, v7}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 632
    .line 633
    .line 634
    invoke-virtual {v3, v5}, Ljava/io/BufferedWriter;->write(I)V

    .line 635
    .line 636
    .line 637
    const-string v7, ">> def\n"

    .line 638
    .line 639
    invoke-virtual {v3, v7}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 640
    .line 641
    .line 642
    invoke-virtual {v3, v5}, Ljava/io/BufferedWriter;->write(I)V

    .line 643
    .line 644
    .line 645
    const-string v7, "/CMapName /Adobe-Identity-UCS def"

    .line 646
    .line 647
    invoke-virtual {v3, v7}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 648
    .line 649
    .line 650
    invoke-virtual {v3, v5}, Ljava/io/BufferedWriter;->write(I)V

    .line 651
    .line 652
    .line 653
    const-string v7, "/CMapType 2 def\n"

    .line 654
    .line 655
    invoke-virtual {v3, v7}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 656
    .line 657
    .line 658
    invoke-virtual {v3, v5}, Ljava/io/BufferedWriter;->write(I)V

    .line 659
    .line 660
    .line 661
    const-string v7, "1 begincodespacerange"

    .line 662
    .line 663
    invoke-virtual {v3, v7}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 664
    .line 665
    .line 666
    invoke-virtual {v3, v5}, Ljava/io/BufferedWriter;->write(I)V

    .line 667
    .line 668
    .line 669
    const-string v7, "<0000> <FFFF>"

    .line 670
    .line 671
    invoke-virtual {v3, v7}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 672
    .line 673
    .line 674
    invoke-virtual {v3, v5}, Ljava/io/BufferedWriter;->write(I)V

    .line 675
    .line 676
    .line 677
    const-string v7, "endcodespacerange\n"

    .line 678
    .line 679
    invoke-virtual {v3, v7}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 680
    .line 681
    .line 682
    invoke-virtual {v3, v5}, Ljava/io/BufferedWriter;->write(I)V

    .line 683
    .line 684
    .line 685
    new-instance v7, Ljava/util/ArrayList;

    .line 686
    .line 687
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 688
    .line 689
    .line 690
    new-instance v8, Ljava/util/ArrayList;

    .line 691
    .line 692
    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 693
    .line 694
    .line 695
    new-instance v9, Ljava/util/ArrayList;

    .line 696
    .line 697
    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 698
    .line 699
    .line 700
    invoke-virtual {v6}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    .line 701
    .line 702
    .line 703
    move-result-object v6

    .line 704
    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 705
    .line 706
    .line 707
    move-result-object v6

    .line 708
    move-object/from16 v10, p1

    .line 709
    .line 710
    :goto_8
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 711
    .line 712
    .line 713
    move-result v11

    .line 714
    if-eqz v11, :cond_18

    .line 715
    .line 716
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 717
    .line 718
    .line 719
    move-result-object v11

    .line 720
    check-cast v11, Ljava/util/Map$Entry;

    .line 721
    .line 722
    if-eqz v10, :cond_14

    .line 723
    .line 724
    if-nez v11, :cond_13

    .line 725
    .line 726
    goto :goto_9

    .line 727
    :cond_13
    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 728
    .line 729
    .line 730
    move-result-object v12

    .line 731
    check-cast v12, Ljava/lang/Integer;

    .line 732
    .line 733
    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    .line 734
    .line 735
    .line 736
    move-result v12

    .line 737
    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 738
    .line 739
    .line 740
    move-result-object v13

    .line 741
    check-cast v13, Ljava/lang/Integer;

    .line 742
    .line 743
    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    .line 744
    .line 745
    .line 746
    move-result v13

    .line 747
    invoke-static {v12, v13}, Lcom/tom_roush/pdfbox/pdmodel/font/ToUnicodeWriter;->a(II)Z

    .line 748
    .line 749
    .line 750
    move-result v12

    .line 751
    if-eqz v12, :cond_14

    .line 752
    .line 753
    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 754
    .line 755
    .line 756
    move-result-object v10

    .line 757
    check-cast v10, Ljava/lang/String;

    .line 758
    .line 759
    invoke-interface {v11}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 760
    .line 761
    .line 762
    move-result-object v12

    .line 763
    check-cast v12, Ljava/lang/String;

    .line 764
    .line 765
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    .line 766
    .line 767
    .line 768
    move-result v13

    .line 769
    if-nez v13, :cond_14

    .line 770
    .line 771
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    .line 772
    .line 773
    .line 774
    move-result v13

    .line 775
    if-eqz v13, :cond_15

    .line 776
    .line 777
    :cond_14
    :goto_9
    const/4 v12, 0x1

    .line 778
    const/4 v13, 0x0

    .line 779
    goto :goto_a

    .line 780
    :cond_15
    const/4 v13, 0x0

    .line 781
    invoke-virtual {v10, v13}, Ljava/lang/String;->codePointAt(I)I

    .line 782
    .line 783
    .line 784
    move-result v14

    .line 785
    invoke-virtual {v12, v13}, Ljava/lang/String;->codePointAt(I)I

    .line 786
    .line 787
    .line 788
    move-result v12

    .line 789
    invoke-static {v14, v12}, Lcom/tom_roush/pdfbox/pdmodel/font/ToUnicodeWriter;->a(II)Z

    .line 790
    .line 791
    .line 792
    move-result v12

    .line 793
    if-eqz v12, :cond_16

    .line 794
    .line 795
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    .line 796
    .line 797
    .line 798
    move-result v12

    .line 799
    invoke-virtual {v10, v13, v12}, Ljava/lang/String;->codePointCount(II)I

    .line 800
    .line 801
    .line 802
    move-result v10

    .line 803
    const/4 v12, 0x1

    .line 804
    if-ne v10, v12, :cond_17

    .line 805
    .line 806
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 807
    .line 808
    .line 809
    move-result v10

    .line 810
    sub-int/2addr v10, v12

    .line 811
    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 812
    .line 813
    .line 814
    move-result-object v14

    .line 815
    invoke-virtual {v8, v10, v14}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 816
    .line 817
    .line 818
    goto :goto_b

    .line 819
    :cond_16
    const/4 v12, 0x1

    .line 820
    :cond_17
    :goto_a
    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 821
    .line 822
    .line 823
    move-result-object v10

    .line 824
    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 825
    .line 826
    .line 827
    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 828
    .line 829
    .line 830
    move-result-object v10

    .line 831
    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 832
    .line 833
    .line 834
    invoke-interface {v11}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 835
    .line 836
    .line 837
    move-result-object v10

    .line 838
    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 839
    .line 840
    .line 841
    :goto_b
    move-object v10, v11

    .line 842
    goto/16 :goto_8

    .line 843
    .line 844
    :cond_18
    const/4 v13, 0x0

    .line 845
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    .line 846
    .line 847
    .line 848
    move-result v6

    .line 849
    int-to-double v10, v6

    .line 850
    const-wide/high16 v14, 0x4059000000000000L    # 100.0

    .line 851
    .line 852
    div-double/2addr v10, v14

    .line 853
    invoke-static {v10, v11}, Ljava/lang/Math;->ceil(D)D

    .line 854
    .line 855
    .line 856
    move-result-wide v10

    .line 857
    double-to-int v6, v10

    .line 858
    move v10, v13

    .line 859
    :goto_c
    if-ge v10, v6, :cond_1c

    .line 860
    .line 861
    add-int/lit8 v11, v6, -0x1

    .line 862
    .line 863
    if-ne v10, v11, :cond_19

    .line 864
    .line 865
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    .line 866
    .line 867
    .line 868
    move-result v11

    .line 869
    mul-int/lit8 v12, v10, 0x64

    .line 870
    .line 871
    sub-int/2addr v11, v12

    .line 872
    goto :goto_d

    .line 873
    :cond_19
    const/16 v11, 0x64

    .line 874
    .line 875
    :goto_d
    new-instance v12, Ljava/lang/StringBuilder;

    .line 876
    .line 877
    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    .line 878
    .line 879
    .line 880
    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 881
    .line 882
    .line 883
    const-string v14, " beginbfrange\n"

    .line 884
    .line 885
    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 886
    .line 887
    .line 888
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 889
    .line 890
    .line 891
    move-result-object v12

    .line 892
    invoke-virtual {v3, v12}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 893
    .line 894
    .line 895
    move v12, v13

    .line 896
    :goto_e
    if-ge v12, v11, :cond_1b

    .line 897
    .line 898
    mul-int/lit8 v14, v10, 0x64

    .line 899
    .line 900
    add-int/2addr v14, v12

    .line 901
    const/16 v15, 0x3c

    .line 902
    .line 903
    invoke-virtual {v3, v15}, Ljava/io/BufferedWriter;->write(I)V

    .line 904
    .line 905
    .line 906
    invoke-virtual {v7, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 907
    .line 908
    .line 909
    move-result-object v16

    .line 910
    check-cast v16, Ljava/lang/Integer;

    .line 911
    .line 912
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->shortValue()S

    .line 913
    .line 914
    .line 915
    move-result v16

    .line 916
    invoke-static/range {v16 .. v16}, Lcom/tom_roush/pdfbox/util/Hex;->a(S)[C

    .line 917
    .line 918
    .line 919
    move-result-object v13

    .line 920
    invoke-virtual {v3, v13}, Ljava/io/Writer;->write([C)V

    .line 921
    .line 922
    .line 923
    const-string v13, "> "

    .line 924
    .line 925
    invoke-virtual {v3, v13}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 926
    .line 927
    .line 928
    invoke-virtual {v3, v15}, Ljava/io/BufferedWriter;->write(I)V

    .line 929
    .line 930
    .line 931
    invoke-virtual {v8, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 932
    .line 933
    .line 934
    move-result-object v16

    .line 935
    check-cast v16, Ljava/lang/Integer;

    .line 936
    .line 937
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->shortValue()S

    .line 938
    .line 939
    .line 940
    move-result v16

    .line 941
    invoke-static/range {v16 .. v16}, Lcom/tom_roush/pdfbox/util/Hex;->a(S)[C

    .line 942
    .line 943
    .line 944
    move-result-object v5

    .line 945
    invoke-virtual {v3, v5}, Ljava/io/Writer;->write([C)V

    .line 946
    .line 947
    .line 948
    invoke-virtual {v3, v13}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 949
    .line 950
    .line 951
    invoke-virtual {v3, v15}, Ljava/io/BufferedWriter;->write(I)V

    .line 952
    .line 953
    .line 954
    invoke-virtual {v9, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 955
    .line 956
    .line 957
    move-result-object v5

    .line 958
    check-cast v5, Ljava/lang/String;

    .line 959
    .line 960
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    .line 961
    .line 962
    .line 963
    move-result v13

    .line 964
    mul-int/lit8 v13, v13, 0x4

    .line 965
    .line 966
    new-array v13, v13, [C

    .line 967
    .line 968
    move-object/from16 p4, v2

    .line 969
    .line 970
    const/4 v14, 0x0

    .line 971
    const/4 v15, 0x0

    .line 972
    :goto_f
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    .line 973
    .line 974
    .line 975
    move-result v2

    .line 976
    if-ge v14, v2, :cond_1a

    .line 977
    .line 978
    invoke-virtual {v5, v14}, Ljava/lang/String;->charAt(I)C

    .line 979
    .line 980
    .line 981
    move-result v2

    .line 982
    add-int/lit8 v16, v15, 0x1

    .line 983
    .line 984
    shr-int/lit8 v17, v2, 0xc

    .line 985
    .line 986
    and-int/lit8 v17, v17, 0xf

    .line 987
    .line 988
    sget-object v18, Lcom/tom_roush/pdfbox/util/Hex;->b:[C

    .line 989
    .line 990
    aget-char v17, v18, v17

    .line 991
    .line 992
    aput-char v17, v13, v15

    .line 993
    .line 994
    add-int/lit8 v17, v15, 0x2

    .line 995
    .line 996
    shr-int/lit8 v19, v2, 0x8

    .line 997
    .line 998
    and-int/lit8 v19, v19, 0xf

    .line 999
    .line 1000
    aget-char v19, v18, v19

    .line 1001
    .line 1002
    aput-char v19, v13, v16

    .line 1003
    .line 1004
    add-int/lit8 v16, v15, 0x3

    .line 1005
    .line 1006
    shr-int/lit8 v19, v2, 0x4

    .line 1007
    .line 1008
    and-int/lit8 v19, v19, 0xf

    .line 1009
    .line 1010
    aget-char v19, v18, v19

    .line 1011
    .line 1012
    aput-char v19, v13, v17

    .line 1013
    .line 1014
    add-int/lit8 v15, v15, 0x4

    .line 1015
    .line 1016
    and-int/lit8 v2, v2, 0xf

    .line 1017
    .line 1018
    aget-char v2, v18, v2

    .line 1019
    .line 1020
    aput-char v2, v13, v16

    .line 1021
    .line 1022
    add-int/lit8 v14, v14, 0x1

    .line 1023
    .line 1024
    goto :goto_f

    .line 1025
    :cond_1a
    invoke-virtual {v3, v13}, Ljava/io/Writer;->write([C)V

    .line 1026
    .line 1027
    .line 1028
    const-string v2, ">\n"

    .line 1029
    .line 1030
    invoke-virtual {v3, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 1031
    .line 1032
    .line 1033
    add-int/lit8 v12, v12, 0x1

    .line 1034
    .line 1035
    move-object/from16 v2, p4

    .line 1036
    .line 1037
    const/16 v5, 0xa

    .line 1038
    .line 1039
    const/4 v13, 0x0

    .line 1040
    goto/16 :goto_e

    .line 1041
    .line 1042
    :cond_1b
    move-object/from16 p4, v2

    .line 1043
    .line 1044
    const-string v2, "endbfrange\n"

    .line 1045
    .line 1046
    invoke-virtual {v3, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 1047
    .line 1048
    .line 1049
    const/16 v2, 0xa

    .line 1050
    .line 1051
    invoke-virtual {v3, v2}, Ljava/io/BufferedWriter;->write(I)V

    .line 1052
    .line 1053
    .line 1054
    add-int/lit8 v10, v10, 0x1

    .line 1055
    .line 1056
    move v5, v2

    .line 1057
    const/4 v13, 0x0

    .line 1058
    move-object/from16 v2, p4

    .line 1059
    .line 1060
    goto/16 :goto_c

    .line 1061
    .line 1062
    :cond_1c
    move-object/from16 p4, v2

    .line 1063
    .line 1064
    move v2, v5

    .line 1065
    const-string v5, "endcmap"

    .line 1066
    .line 1067
    invoke-virtual {v3, v5}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 1068
    .line 1069
    .line 1070
    invoke-virtual {v3, v2}, Ljava/io/BufferedWriter;->write(I)V

    .line 1071
    .line 1072
    .line 1073
    const-string v5, "CMapName currentdict /CMap defineresource pop"

    .line 1074
    .line 1075
    invoke-virtual {v3, v5}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 1076
    .line 1077
    .line 1078
    invoke-virtual {v3, v2}, Ljava/io/BufferedWriter;->write(I)V

    .line 1079
    .line 1080
    .line 1081
    const-string v5, "end"

    .line 1082
    .line 1083
    invoke-virtual {v3, v5}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 1084
    .line 1085
    .line 1086
    invoke-virtual {v3, v2}, Ljava/io/BufferedWriter;->write(I)V

    .line 1087
    .line 1088
    .line 1089
    invoke-virtual {v3, v5}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 1090
    .line 1091
    .line 1092
    invoke-virtual {v3, v2}, Ljava/io/BufferedWriter;->write(I)V

    .line 1093
    .line 1094
    .line 1095
    invoke-virtual {v3}, Ljava/io/BufferedWriter;->flush()V

    .line 1096
    .line 1097
    .line 1098
    new-instance v2, Ljava/io/ByteArrayInputStream;

    .line 1099
    .line 1100
    invoke-virtual/range {p4 .. p4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 1101
    .line 1102
    .line 1103
    move-result-object v3

    .line 1104
    invoke-direct {v2, v3}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 1105
    .line 1106
    .line 1107
    new-instance v3, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 1108
    .line 1109
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->I1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 1110
    .line 1111
    invoke-direct {v3, v1, v2, v5}, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;-><init>(Lcom/tom_roush/pdfbox/pdmodel/PDDocument;Ljava/io/InputStream;Lcom/tom_roush/pdfbox/cos/COSName;)V

    .line 1112
    .line 1113
    .line 1114
    if-eqz v4, :cond_20

    .line 1115
    .line 1116
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->c()F

    .line 1117
    .line 1118
    .line 1119
    move-result v2

    .line 1120
    float-to-double v4, v2

    .line 1121
    const-wide/high16 v6, 0x3ff8000000000000L    # 1.5

    .line 1122
    .line 1123
    cmpg-double v2, v4, v6

    .line 1124
    .line 1125
    if-gez v2, :cond_20

    .line 1126
    .line 1127
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->c()F

    .line 1128
    .line 1129
    .line 1130
    move-result v2

    .line 1131
    const/high16 v4, 0x3fc00000    # 1.5f

    .line 1132
    .line 1133
    cmpl-float v5, v4, v2

    .line 1134
    .line 1135
    if-nez v5, :cond_1d

    .line 1136
    .line 1137
    goto :goto_10

    .line 1138
    :cond_1d
    cmpg-float v2, v4, v2

    .line 1139
    .line 1140
    if-gez v2, :cond_1e

    .line 1141
    .line 1142
    const-string v1, "It\'s not allowed to downgrade the version of a pdf."

    .line 1143
    .line 1144
    const-string v2, "PdfBox-Android"

    .line 1145
    .line 1146
    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1147
    .line 1148
    .line 1149
    goto :goto_10

    .line 1150
    :cond_1e
    iget-object v2, v1, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 1151
    .line 1152
    iget v5, v2, Lcom/tom_roush/pdfbox/cos/COSDocument;->c:F

    .line 1153
    .line 1154
    const v6, 0x3fb33333    # 1.4f

    .line 1155
    .line 1156
    .line 1157
    cmpl-float v5, v5, v6

    .line 1158
    .line 1159
    if-ltz v5, :cond_1f

    .line 1160
    .line 1161
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->b()Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;

    .line 1162
    .line 1163
    .line 1164
    move-result-object v1

    .line 1165
    invoke-static {v4}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    .line 1166
    .line 1167
    .line 1168
    move-result-object v2

    .line 1169
    iget-object v1, v1, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 1170
    .line 1171
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->f5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 1172
    .line 1173
    invoke-virtual {v1, v4, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->V(Lcom/tom_roush/pdfbox/cos/COSName;Ljava/lang/String;)V

    .line 1174
    .line 1175
    .line 1176
    goto :goto_10

    .line 1177
    :cond_1f
    iput v4, v2, Lcom/tom_roush/pdfbox/cos/COSDocument;->c:F

    .line 1178
    .line 1179
    :cond_20
    :goto_10
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2Embedder;->f:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 1180
    .line 1181
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->R4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 1182
    .line 1183
    invoke-virtual {v0, v1, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->U(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;)V

    .line 1184
    .line 1185
    .line 1186
    return-void

    .line 1187
    :cond_21
    const/16 p1, 0x0

    .line 1188
    .line 1189
    const-string v0, "length of widths must be >= 2"

    .line 1190
    .line 1191
    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    .line 1192
    .line 1193
    .line 1194
    throw p1
.end method
