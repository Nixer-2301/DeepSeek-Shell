.class abstract Lcom/tom_roush/pdfbox/pdmodel/font/TrueTypeEmbedder;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

.field public final b:Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

.field public final c:Lcom/tom_roush/fontbox/ttf/CmapLookup;


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/pdmodel/PDDocument;Lcom/tom_roush/pdfbox/cos/COSDictionary;Lcom/tom_roush/fontbox/ttf/TrueTypeFont;)V
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p3

    .line 4
    .line 5
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    new-instance v2, Ljava/util/HashSet;

    .line 9
    .line 10
    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/font/TrueTypeEmbedder;->a:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 14
    .line 15
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->getName()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    const-string v3, "OS/2"

    .line 20
    .line 21
    invoke-virtual {v1, v3}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 22
    .line 23
    .line 24
    move-result-object v4

    .line 25
    check-cast v4, Lcom/tom_roush/fontbox/ttf/OS2WindowsMetricsTable;

    .line 26
    .line 27
    if-eqz v4, :cond_f

    .line 28
    .line 29
    const-string v6, "post"

    .line 30
    .line 31
    invoke-virtual {v1, v6}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 32
    .line 33
    .line 34
    move-result-object v6

    .line 35
    check-cast v6, Lcom/tom_roush/fontbox/ttf/PostScriptTable;

    .line 36
    .line 37
    if-eqz v6, :cond_e

    .line 38
    .line 39
    new-instance v7, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    .line 40
    .line 41
    invoke-direct {v7}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;-><init>()V

    .line 42
    .line 43
    .line 44
    if-eqz v2, :cond_0

    .line 45
    .line 46
    invoke-static {v2}, Lcom/tom_roush/pdfbox/cos/COSName;->c(Ljava/lang/String;)Lcom/tom_roush/pdfbox/cos/COSName;

    .line 47
    .line 48
    .line 49
    move-result-object v2

    .line 50
    goto :goto_0

    .line 51
    :cond_0
    const/4 v2, 0x0

    .line 52
    :goto_0
    sget-object v8, Lcom/tom_roush/pdfbox/cos/COSName;->S1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 53
    .line 54
    iget-object v9, v7, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 55
    .line 56
    invoke-virtual {v9, v8, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 57
    .line 58
    .line 59
    const-string v2, "hhea"

    .line 60
    .line 61
    invoke-virtual {v1, v2}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 62
    .line 63
    .line 64
    move-result-object v2

    .line 65
    check-cast v2, Lcom/tom_roush/fontbox/ttf/HorizontalHeaderTable;

    .line 66
    .line 67
    iget-wide v10, v6, Lcom/tom_roush/fontbox/ttf/PostScriptTable;->h:J

    .line 68
    .line 69
    const-wide/16 v12, 0x0

    .line 70
    .line 71
    cmp-long v8, v10, v12

    .line 72
    .line 73
    const/4 v10, 0x0

    .line 74
    const/4 v11, 0x1

    .line 75
    if-gtz v8, :cond_2

    .line 76
    .line 77
    iget v8, v2, Lcom/tom_roush/fontbox/ttf/HorizontalHeaderTable;->h:I

    .line 78
    .line 79
    if-ne v8, v11, :cond_1

    .line 80
    .line 81
    goto :goto_1

    .line 82
    :cond_1
    move v8, v10

    .line 83
    goto :goto_2

    .line 84
    :cond_2
    :goto_1
    move v8, v11

    .line 85
    :goto_2
    invoke-virtual {v7, v11, v8}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->j(IZ)V

    .line 86
    .line 87
    .line 88
    iget v8, v4, Lcom/tom_roush/fontbox/ttf/OS2WindowsMetricsTable;->k:I

    .line 89
    .line 90
    and-int/lit16 v8, v8, 0x201

    .line 91
    .line 92
    if-eqz v8, :cond_3

    .line 93
    .line 94
    move v8, v11

    .line 95
    goto :goto_3

    .line 96
    :cond_3
    move v8, v10

    .line 97
    :goto_3
    const/16 v12, 0x40

    .line 98
    .line 99
    invoke-virtual {v7, v12, v8}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->j(IZ)V

    .line 100
    .line 101
    .line 102
    iget v8, v4, Lcom/tom_roush/fontbox/ttf/OS2WindowsMetricsTable;->i:I

    .line 103
    .line 104
    const/4 v12, 0x2

    .line 105
    const/4 v13, 0x4

    .line 106
    if-eq v8, v11, :cond_5

    .line 107
    .line 108
    const/4 v14, 0x7

    .line 109
    if-eq v8, v14, :cond_5

    .line 110
    .line 111
    const/16 v14, 0xa

    .line 112
    .line 113
    if-eq v8, v14, :cond_4

    .line 114
    .line 115
    const/4 v14, 0x3

    .line 116
    if-eq v8, v14, :cond_5

    .line 117
    .line 118
    if-eq v8, v13, :cond_5

    .line 119
    .line 120
    const/4 v14, 0x5

    .line 121
    if-eq v8, v14, :cond_5

    .line 122
    .line 123
    goto :goto_4

    .line 124
    :cond_4
    const/16 v8, 0x8

    .line 125
    .line 126
    invoke-virtual {v7, v8, v11}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->j(IZ)V

    .line 127
    .line 128
    .line 129
    goto :goto_4

    .line 130
    :cond_5
    invoke-virtual {v7, v12, v11}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->j(IZ)V

    .line 131
    .line 132
    .line 133
    :goto_4
    iget v8, v4, Lcom/tom_roush/fontbox/ttf/OS2WindowsMetricsTable;->g:I

    .line 134
    .line 135
    int-to-float v8, v8

    .line 136
    sget-object v14, Lcom/tom_roush/pdfbox/cos/COSName;->T1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 137
    .line 138
    invoke-virtual {v9, v14, v8}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->R(Lcom/tom_roush/pdfbox/cos/COSName;F)V

    .line 139
    .line 140
    .line 141
    invoke-virtual {v7, v13, v11}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->j(IZ)V

    .line 142
    .line 143
    .line 144
    const/16 v8, 0x20

    .line 145
    .line 146
    invoke-virtual {v7, v8, v10}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->j(IZ)V

    .line 147
    .line 148
    .line 149
    iget v6, v6, Lcom/tom_roush/fontbox/ttf/PostScriptTable;->g:F

    .line 150
    .line 151
    sget-object v8, Lcom/tom_roush/pdfbox/cos/COSName;->y2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 152
    .line 153
    invoke-virtual {v9, v8, v6}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->R(Lcom/tom_roush/pdfbox/cos/COSName;F)V

    .line 154
    .line 155
    .line 156
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->o()Lcom/tom_roush/fontbox/ttf/HeaderTable;

    .line 157
    .line 158
    .line 159
    move-result-object v6

    .line 160
    new-instance v8, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 161
    .line 162
    invoke-direct {v8}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;-><init>()V

    .line 163
    .line 164
    .line 165
    iget v10, v6, Lcom/tom_roush/fontbox/ttf/HeaderTable;->f:I

    .line 166
    .line 167
    int-to-float v10, v10

    .line 168
    const/high16 v14, 0x447a0000    # 1000.0f

    .line 169
    .line 170
    div-float/2addr v14, v10

    .line 171
    iget-short v10, v6, Lcom/tom_roush/fontbox/ttf/HeaderTable;->g:S

    .line 172
    .line 173
    int-to-float v10, v10

    .line 174
    mul-float/2addr v10, v14

    .line 175
    invoke-virtual {v8, v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->k(F)V

    .line 176
    .line 177
    .line 178
    iget-short v10, v6, Lcom/tom_roush/fontbox/ttf/HeaderTable;->h:S

    .line 179
    .line 180
    int-to-float v10, v10

    .line 181
    mul-float/2addr v10, v14

    .line 182
    invoke-virtual {v8, v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->l(F)V

    .line 183
    .line 184
    .line 185
    iget-short v10, v6, Lcom/tom_roush/fontbox/ttf/HeaderTable;->i:S

    .line 186
    .line 187
    int-to-float v10, v10

    .line 188
    mul-float/2addr v10, v14

    .line 189
    invoke-virtual {v8, v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->o(F)V

    .line 190
    .line 191
    .line 192
    iget-short v6, v6, Lcom/tom_roush/fontbox/ttf/HeaderTable;->j:S

    .line 193
    .line 194
    int-to-float v6, v6

    .line 195
    mul-float/2addr v6, v14

    .line 196
    invoke-virtual {v8, v6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->q(F)V

    .line 197
    .line 198
    .line 199
    iget-object v6, v8, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 200
    .line 201
    sget-object v8, Lcom/tom_roush/pdfbox/cos/COSName;->L1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 202
    .line 203
    invoke-virtual {v9, v8, v6}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 204
    .line 205
    .line 206
    iget-short v6, v2, Lcom/tom_roush/fontbox/ttf/HorizontalHeaderTable;->f:S

    .line 207
    .line 208
    int-to-float v6, v6

    .line 209
    mul-float/2addr v6, v14

    .line 210
    sget-object v8, Lcom/tom_roush/pdfbox/cos/COSName;->D:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 211
    .line 212
    invoke-virtual {v9, v8, v6}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->R(Lcom/tom_roush/pdfbox/cos/COSName;F)V

    .line 213
    .line 214
    .line 215
    iget-short v2, v2, Lcom/tom_roush/fontbox/ttf/HorizontalHeaderTable;->g:S

    .line 216
    .line 217
    int-to-float v2, v2

    .line 218
    mul-float/2addr v2, v14

    .line 219
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->c1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 220
    .line 221
    invoke-virtual {v9, v6, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->R(Lcom/tom_roush/pdfbox/cos/COSName;F)V

    .line 222
    .line 223
    .line 224
    iget v2, v4, Lcom/tom_roush/fontbox/ttf/OS2WindowsMetricsTable;->f:I

    .line 225
    .line 226
    const/4 v8, 0x0

    .line 227
    int-to-double v5, v2

    .line 228
    const-wide v15, 0x3ff3333333333333L    # 1.2

    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    cmpl-double v2, v5, v15

    .line 234
    .line 235
    if-ltz v2, :cond_6

    .line 236
    .line 237
    iget v2, v4, Lcom/tom_roush/fontbox/ttf/OS2WindowsMetricsTable;->q:I

    .line 238
    .line 239
    int-to-float v2, v2

    .line 240
    mul-float/2addr v2, v14

    .line 241
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->m0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 242
    .line 243
    invoke-virtual {v9, v5, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->R(Lcom/tom_roush/pdfbox/cos/COSName;F)V

    .line 244
    .line 245
    .line 246
    iput v2, v7, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->j:F

    .line 247
    .line 248
    iget v2, v4, Lcom/tom_roush/fontbox/ttf/OS2WindowsMetricsTable;->p:I

    .line 249
    .line 250
    int-to-float v2, v2

    .line 251
    mul-float/2addr v2, v14

    .line 252
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->o5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 253
    .line 254
    invoke-virtual {v9, v4, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->R(Lcom/tom_roush/pdfbox/cos/COSName;F)V

    .line 255
    .line 256
    .line 257
    goto :goto_6

    .line 258
    :cond_6
    const-string v2, "H"

    .line 259
    .line 260
    invoke-virtual {v1, v2}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->n(Ljava/lang/String;)Landroid/graphics/Path;

    .line 261
    .line 262
    .line 263
    move-result-object v2

    .line 264
    if-eqz v2, :cond_7

    .line 265
    .line 266
    new-instance v5, Landroid/graphics/RectF;

    .line 267
    .line 268
    invoke-direct {v5}, Landroid/graphics/RectF;-><init>()V

    .line 269
    .line 270
    .line 271
    invoke-virtual {v2, v5, v11}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    .line 272
    .line 273
    .line 274
    iget v2, v5, Landroid/graphics/RectF;->bottom:F

    .line 275
    .line 276
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    .line 277
    .line 278
    .line 279
    move-result v2

    .line 280
    int-to-float v2, v2

    .line 281
    mul-float/2addr v2, v14

    .line 282
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->m0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 283
    .line 284
    invoke-virtual {v9, v5, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->R(Lcom/tom_roush/pdfbox/cos/COSName;F)V

    .line 285
    .line 286
    .line 287
    iput v2, v7, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->j:F

    .line 288
    .line 289
    goto :goto_5

    .line 290
    :cond_7
    iget v2, v4, Lcom/tom_roush/fontbox/ttf/OS2WindowsMetricsTable;->l:I

    .line 291
    .line 292
    iget v5, v4, Lcom/tom_roush/fontbox/ttf/OS2WindowsMetricsTable;->m:I

    .line 293
    .line 294
    add-int/2addr v2, v5

    .line 295
    int-to-float v2, v2

    .line 296
    mul-float/2addr v2, v14

    .line 297
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->m0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 298
    .line 299
    invoke-virtual {v9, v5, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->R(Lcom/tom_roush/pdfbox/cos/COSName;F)V

    .line 300
    .line 301
    .line 302
    iput v2, v7, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->j:F

    .line 303
    .line 304
    :goto_5
    const-string v2, "x"

    .line 305
    .line 306
    invoke-virtual {v1, v2}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->n(Ljava/lang/String;)Landroid/graphics/Path;

    .line 307
    .line 308
    .line 309
    move-result-object v2

    .line 310
    if-eqz v2, :cond_8

    .line 311
    .line 312
    new-instance v4, Landroid/graphics/RectF;

    .line 313
    .line 314
    invoke-direct {v4}, Landroid/graphics/RectF;-><init>()V

    .line 315
    .line 316
    .line 317
    invoke-virtual {v2, v4, v11}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    .line 318
    .line 319
    .line 320
    iget v2, v4, Landroid/graphics/RectF;->bottom:F

    .line 321
    .line 322
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    .line 323
    .line 324
    .line 325
    move-result v2

    .line 326
    int-to-float v2, v2

    .line 327
    mul-float/2addr v2, v14

    .line 328
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->o5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 329
    .line 330
    invoke-virtual {v9, v4, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->R(Lcom/tom_roush/pdfbox/cos/COSName;F)V

    .line 331
    .line 332
    .line 333
    goto :goto_6

    .line 334
    :cond_8
    iget v2, v4, Lcom/tom_roush/fontbox/ttf/OS2WindowsMetricsTable;->l:I

    .line 335
    .line 336
    int-to-float v2, v2

    .line 337
    const/high16 v4, 0x40000000    # 2.0f

    .line 338
    .line 339
    div-float/2addr v2, v4

    .line 340
    mul-float/2addr v2, v14

    .line 341
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->o5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 342
    .line 343
    invoke-virtual {v9, v4, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->R(Lcom/tom_roush/pdfbox/cos/COSName;F)V

    .line 344
    .line 345
    .line 346
    :goto_6
    invoke-virtual {v7}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->c()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 347
    .line 348
    .line 349
    move-result-object v2

    .line 350
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    .line 351
    .line 352
    .line 353
    move-result v2

    .line 354
    const v4, 0x3e051eb8    # 0.13f

    .line 355
    .line 356
    .line 357
    mul-float/2addr v2, v4

    .line 358
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->F4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 359
    .line 360
    invoke-virtual {v9, v4, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->R(Lcom/tom_roush/pdfbox/cos/COSName;F)V

    .line 361
    .line 362
    .line 363
    iput-object v7, v0, Lcom/tom_roush/pdfbox/pdmodel/font/TrueTypeEmbedder;->b:Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    .line 364
    .line 365
    invoke-virtual {v1, v3}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 366
    .line 367
    .line 368
    move-result-object v2

    .line 369
    check-cast v2, Lcom/tom_roush/fontbox/ttf/OS2WindowsMetricsTable;

    .line 370
    .line 371
    if-eqz v2, :cond_a

    .line 372
    .line 373
    invoke-virtual {v1, v3}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 374
    .line 375
    .line 376
    move-result-object v2

    .line 377
    check-cast v2, Lcom/tom_roush/fontbox/ttf/OS2WindowsMetricsTable;

    .line 378
    .line 379
    iget-short v2, v2, Lcom/tom_roush/fontbox/ttf/OS2WindowsMetricsTable;->h:S

    .line 380
    .line 381
    and-int/lit8 v3, v2, 0xf

    .line 382
    .line 383
    if-eq v3, v12, :cond_9

    .line 384
    .line 385
    const/16 v3, 0x200

    .line 386
    .line 387
    and-int/2addr v2, v3

    .line 388
    if-eq v2, v3, :cond_9

    .line 389
    .line 390
    goto :goto_7

    .line 391
    :cond_9
    const-string v0, "This font does not permit embedding"

    .line 392
    .line 393
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 394
    .line 395
    .line 396
    throw v8

    .line 397
    :cond_a
    :goto_7
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->r()Ljava/io/InputStream;

    .line 398
    .line 399
    .line 400
    move-result-object v2

    .line 401
    new-array v3, v13, [B

    .line 402
    .line 403
    invoke-virtual {v2, v13}, Ljava/io/InputStream;->mark(I)V

    .line 404
    .line 405
    .line 406
    invoke-virtual {v2, v3}, Ljava/io/InputStream;->read([B)I

    .line 407
    .line 408
    .line 409
    move-result v4

    .line 410
    if-ne v4, v13, :cond_c

    .line 411
    .line 412
    new-instance v4, Ljava/lang/String;

    .line 413
    .line 414
    invoke-direct {v4, v3}, Ljava/lang/String;-><init>([B)V

    .line 415
    .line 416
    .line 417
    const-string v3, "ttcf"

    .line 418
    .line 419
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 420
    .line 421
    .line 422
    move-result v3

    .line 423
    if-nez v3, :cond_b

    .line 424
    .line 425
    goto :goto_8

    .line 426
    :cond_b
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 427
    .line 428
    .line 429
    const-string v0, "Full embedding of TrueType font collections not supported"

    .line 430
    .line 431
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 432
    .line 433
    .line 434
    throw v8

    .line 435
    :cond_c
    :goto_8
    invoke-virtual {v2}, Ljava/io/InputStream;->markSupported()Z

    .line 436
    .line 437
    .line 438
    move-result v3

    .line 439
    if-eqz v3, :cond_d

    .line 440
    .line 441
    invoke-virtual {v2}, Ljava/io/InputStream;->reset()V

    .line 442
    .line 443
    .line 444
    goto :goto_9

    .line 445
    :cond_d
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 446
    .line 447
    .line 448
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->r()Ljava/io/InputStream;

    .line 449
    .line 450
    .line 451
    move-result-object v2

    .line 452
    :goto_9
    new-instance v3, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 453
    .line 454
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->I1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 455
    .line 456
    move-object/from16 v5, p1

    .line 457
    .line 458
    invoke-direct {v3, v5, v2, v4}, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;-><init>(Lcom/tom_roush/pdfbox/pdmodel/PDDocument;Ljava/io/InputStream;Lcom/tom_roush/pdfbox/cos/COSName;)V

    .line 459
    .line 460
    .line 461
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->L2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 462
    .line 463
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->t()J

    .line 464
    .line 465
    .line 466
    move-result-wide v4

    .line 467
    iget-object v6, v3, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 468
    .line 469
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 470
    .line 471
    .line 472
    invoke-static {v4, v5}, Lcom/tom_roush/pdfbox/cos/COSInteger;->C(J)Lcom/tom_roush/pdfbox/cos/COSInteger;

    .line 473
    .line 474
    .line 475
    move-result-object v4

    .line 476
    invoke-virtual {v6, v2, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 477
    .line 478
    .line 479
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->P1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 480
    .line 481
    invoke-virtual {v9, v2, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->U(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;)V

    .line 482
    .line 483
    .line 484
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->N:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 485
    .line 486
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->getName()Ljava/lang/String;

    .line 487
    .line 488
    .line 489
    move-result-object v3

    .line 490
    move-object/from16 v4, p2

    .line 491
    .line 492
    invoke-virtual {v4, v2, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->V(Lcom/tom_roush/pdfbox/cos/COSName;Ljava/lang/String;)V

    .line 493
    .line 494
    .line 495
    invoke-virtual {v1, v11}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->w(Z)Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 496
    .line 497
    .line 498
    invoke-virtual {v1, v11}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->x(Z)Lcom/tom_roush/fontbox/ttf/CmapLookup;

    .line 499
    .line 500
    .line 501
    move-result-object v1

    .line 502
    iput-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/font/TrueTypeEmbedder;->c:Lcom/tom_roush/fontbox/ttf/CmapLookup;

    .line 503
    .line 504
    return-void

    .line 505
    :cond_e
    const/4 v8, 0x0

    .line 506
    const-string v0, "post table is missing in font "

    .line 507
    .line 508
    invoke-static {v0, v2}, Lqt0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 509
    .line 510
    .line 511
    move-result-object v0

    .line 512
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 513
    .line 514
    .line 515
    throw v8

    .line 516
    :cond_f
    const/4 v8, 0x0

    .line 517
    const-string v0, "os2 table is missing in font "

    .line 518
    .line 519
    invoke-static {v0, v2}, Lqt0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 520
    .line 521
    .line 522
    move-result-object v0

    .line 523
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 524
    .line 525
    .line 526
    throw v8
.end method
