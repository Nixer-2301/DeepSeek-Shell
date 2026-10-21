.class public Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDCircleAppearanceHandler;
.super Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final a()V
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->a:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;

    .line 4
    .line 5
    move-object v2, v1

    .line 6
    check-cast v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;

    .line 7
    .line 8
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->s()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;

    .line 9
    .line 10
    .line 11
    move-result-object v3

    .line 12
    if-eqz v3, :cond_0

    .line 13
    .line 14
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;->c()F

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    goto :goto_0

    .line 19
    :cond_0
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->f()Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 20
    .line 21
    .line 22
    move-result-object v2

    .line 23
    iget-object v3, v2, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 24
    .line 25
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 26
    .line 27
    .line 28
    move-result v3

    .line 29
    const/4 v4, 0x3

    .line 30
    if-lt v3, v4, :cond_1

    .line 31
    .line 32
    const/4 v3, 0x2

    .line 33
    invoke-virtual {v2, v3}, Lcom/tom_roush/pdfbox/cos/COSArray;->C(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    instance-of v3, v2, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 38
    .line 39
    if-eqz v3, :cond_1

    .line 40
    .line 41
    check-cast v2, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 42
    .line 43
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 44
    .line 45
    .line 46
    move-result v2

    .line 47
    goto :goto_0

    .line 48
    :cond_1
    const/high16 v2, 0x3f800000    # 1.0f

    .line 49
    .line 50
    :goto_0
    move-object v3, v1

    .line 51
    check-cast v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationSquareCircle;

    .line 52
    .line 53
    const/4 v4, 0x0

    .line 54
    const/4 v5, 0x0

    .line 55
    :try_start_0
    invoke-virtual {v0, v4}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->i(Z)Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;

    .line 56
    .line 57
    .line 58
    move-result-object v6
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 59
    :try_start_1
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->h()Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 60
    .line 61
    .line 62
    move-result-object v4

    .line 63
    invoke-virtual {v6, v4}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->S(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;)Z

    .line 64
    .line 65
    .line 66
    move-result v4

    .line 67
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 68
    .line 69
    .line 70
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->i2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 71
    .line 72
    invoke-virtual {v3, v5}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->h(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 73
    .line 74
    .line 75
    move-result-object v5

    .line 76
    invoke-virtual {v6, v5}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->Q(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;)Z

    .line 77
    .line 78
    .line 79
    move-result v5

    .line 80
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->t()F

    .line 81
    .line 82
    .line 83
    move-result v7

    .line 84
    invoke-static {v6, v7}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->l(Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;F)V

    .line 85
    .line 86
    .line 87
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationSquareCircle;->s()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;

    .line 88
    .line 89
    .line 90
    move-result-object v7

    .line 91
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->f()Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 92
    .line 93
    .line 94
    move-result-object v8

    .line 95
    invoke-virtual {v6, v2, v7, v8}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->G(FLcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;Lcom/tom_roush/pdfbox/cos/COSArray;)V

    .line 96
    .line 97
    .line 98
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationSquareCircle;->q()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderEffectDictionary;

    .line 99
    .line 100
    .line 101
    move-result-object v7

    .line 102
    if-eqz v7, :cond_3

    .line 103
    .line 104
    iget-object v7, v7, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderEffectDictionary;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 105
    .line 106
    const-string v8, "S"

    .line 107
    .line 108
    invoke-static {v8}, Lcom/tom_roush/pdfbox/cos/COSName;->c(Ljava/lang/String;)Lcom/tom_roush/pdfbox/cos/COSName;

    .line 109
    .line 110
    .line 111
    move-result-object v9

    .line 112
    invoke-virtual {v7, v9}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->O(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/String;

    .line 113
    .line 114
    .line 115
    move-result-object v9

    .line 116
    if-nez v9, :cond_2

    .line 117
    .line 118
    goto :goto_1

    .line 119
    :cond_2
    move-object v8, v9

    .line 120
    :goto_1
    const-string v9, "C"

    .line 121
    .line 122
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 123
    .line 124
    .line 125
    move-result v8
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 126
    if-eqz v8, :cond_3

    .line 127
    .line 128
    move-object v8, v6

    .line 129
    :try_start_2
    new-instance v6, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/CloudyBorder;

    .line 130
    .line 131
    const-string v0, "I"

    .line 132
    .line 133
    invoke-static {v0}, Lcom/tom_roush/pdfbox/cos/COSName;->c(Ljava/lang/String;)Lcom/tom_roush/pdfbox/cos/COSName;

    .line 134
    .line 135
    .line 136
    move-result-object v0

    .line 137
    const/4 v9, 0x0

    .line 138
    invoke-virtual {v7, v0, v9}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->K(Lcom/tom_roush/pdfbox/cos/COSName;F)F

    .line 139
    .line 140
    .line 141
    move-result v0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 142
    float-to-double v9, v0

    .line 143
    move-object v7, v8

    .line 144
    move-wide v8, v9

    .line 145
    float-to-double v10, v2

    .line 146
    :try_start_3
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->k()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 147
    .line 148
    .line 149
    move-result-object v12

    .line 150
    invoke-direct/range {v6 .. v12}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/CloudyBorder;-><init>(Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;DDLcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 151
    .line 152
    .line 153
    move-object v0, v6

    .line 154
    move-object v6, v7

    .line 155
    :try_start_4
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationSquareCircle;->C()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 156
    .line 157
    .line 158
    move-result-object v1

    .line 159
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/CloudyBorder;->e(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V

    .line 160
    .line 161
    .line 162
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/CloudyBorder;->m()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 163
    .line 164
    .line 165
    move-result-object v1

    .line 166
    invoke-virtual {v3, v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->o(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V

    .line 167
    .line 168
    .line 169
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/CloudyBorder;->l()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 170
    .line 171
    .line 172
    move-result-object v1

    .line 173
    invoke-virtual {v3, v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationSquareCircle;->F(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V

    .line 174
    .line 175
    .line 176
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->j()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceStream;

    .line 177
    .line 178
    .line 179
    move-result-object v1

    .line 180
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/CloudyBorder;->m()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 181
    .line 182
    .line 183
    move-result-object v3

    .line 184
    invoke-virtual {v1, v3}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->i(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V

    .line 185
    .line 186
    .line 187
    iget-wide v7, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/CloudyBorder;->g:D

    .line 188
    .line 189
    neg-double v7, v7

    .line 190
    iget-wide v9, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/CloudyBorder;->h:D

    .line 191
    .line 192
    neg-double v9, v9

    .line 193
    invoke-static {v7, v8, v9, v10}, Li3;->e(DD)Li3;

    .line 194
    .line 195
    .line 196
    move-result-object v0

    .line 197
    invoke-virtual {v1, v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->j(Li3;)V

    .line 198
    .line 199
    .line 200
    goto/16 :goto_4

    .line 201
    .line 202
    :catchall_0
    move-exception v0

    .line 203
    :goto_2
    move-object v5, v6

    .line 204
    goto/16 :goto_6

    .line 205
    .line 206
    :catch_0
    move-exception v0

    .line 207
    :goto_3
    move-object v5, v6

    .line 208
    goto/16 :goto_5

    .line 209
    .line 210
    :catchall_1
    move-exception v0

    .line 211
    move-object v6, v7

    .line 212
    goto :goto_2

    .line 213
    :catch_1
    move-exception v0

    .line 214
    move-object v6, v7

    .line 215
    goto :goto_3

    .line 216
    :catchall_2
    move-exception v0

    .line 217
    move-object v6, v8

    .line 218
    goto :goto_2

    .line 219
    :catch_2
    move-exception v0

    .line 220
    move-object v6, v8

    .line 221
    goto :goto_3

    .line 222
    :cond_3
    invoke-virtual {v0, v3, v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->k(Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationSquareCircle;F)Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 223
    .line 224
    .line 225
    move-result-object v0

    .line 226
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 227
    .line 228
    .line 229
    move-result v1

    .line 230
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 231
    .line 232
    .line 233
    move-result v3

    .line 234
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->h()F

    .line 235
    .line 236
    .line 237
    move-result v7

    .line 238
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    .line 239
    .line 240
    .line 241
    move-result v8

    .line 242
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    .line 243
    .line 244
    .line 245
    move-result v9

    .line 246
    const/high16 v10, 0x40000000    # 2.0f

    .line 247
    .line 248
    div-float/2addr v9, v10

    .line 249
    add-float v13, v9, v1

    .line 250
    .line 251
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    .line 252
    .line 253
    .line 254
    move-result v9

    .line 255
    div-float/2addr v9, v10

    .line 256
    add-float v12, v9, v3

    .line 257
    .line 258
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    .line 259
    .line 260
    .line 261
    move-result v9

    .line 262
    div-float/2addr v9, v10

    .line 263
    const v11, 0x3f0e38cc

    .line 264
    .line 265
    .line 266
    mul-float v14, v9, v11

    .line 267
    .line 268
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    .line 269
    .line 270
    .line 271
    move-result v0

    .line 272
    div-float/2addr v0, v10

    .line 273
    mul-float/2addr v0, v11

    .line 274
    invoke-virtual {v6, v13, v8}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->n(FF)V

    .line 275
    .line 276
    .line 277
    add-float v9, v13, v0

    .line 278
    .line 279
    add-float v10, v12, v14

    .line 280
    .line 281
    move v11, v7

    .line 282
    move/from16 v18, v9

    .line 283
    .line 284
    move v9, v7

    .line 285
    move/from16 v7, v18

    .line 286
    .line 287
    invoke-virtual/range {v6 .. v12}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->c(FFFFFF)V

    .line 288
    .line 289
    .line 290
    move v15, v9

    .line 291
    move v9, v7

    .line 292
    move v7, v15

    .line 293
    move v15, v8

    .line 294
    move/from16 v17, v10

    .line 295
    .line 296
    move/from16 v16, v12

    .line 297
    .line 298
    sub-float v8, v16, v14

    .line 299
    .line 300
    move v12, v3

    .line 301
    move v10, v3

    .line 302
    move v11, v13

    .line 303
    invoke-virtual/range {v6 .. v12}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->c(FFFFFF)V

    .line 304
    .line 305
    .line 306
    move v10, v8

    .line 307
    move v8, v3

    .line 308
    move v3, v11

    .line 309
    sub-float v7, v3, v0

    .line 310
    .line 311
    move v11, v1

    .line 312
    move v9, v1

    .line 313
    move/from16 v12, v16

    .line 314
    .line 315
    invoke-virtual/range {v6 .. v12}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->c(FFFFFF)V

    .line 316
    .line 317
    .line 318
    move/from16 v18, v9

    .line 319
    .line 320
    move v9, v7

    .line 321
    move/from16 v7, v18

    .line 322
    .line 323
    move v12, v15

    .line 324
    move v11, v3

    .line 325
    move v10, v15

    .line 326
    move/from16 v8, v17

    .line 327
    .line 328
    invoke-virtual/range {v6 .. v12}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->c(FFFFFF)V

    .line 329
    .line 330
    .line 331
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->z()V

    .line 332
    .line 333
    .line 334
    :goto_4
    invoke-virtual {v6, v2, v4, v5}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->A(FZZ)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 335
    .line 336
    .line 337
    invoke-static {v6}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 338
    .line 339
    .line 340
    return-void

    .line 341
    :catchall_3
    move-exception v0

    .line 342
    goto :goto_6

    .line 343
    :catch_3
    move-exception v0

    .line 344
    :goto_5
    :try_start_5
    const-string v1, "PdfBox-Android"

    .line 345
    .line 346
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 347
    .line 348
    .line 349
    move-result-object v2

    .line 350
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 351
    .line 352
    .line 353
    invoke-static {v5}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 354
    .line 355
    .line 356
    return-void

    .line 357
    :goto_6
    invoke-static {v5}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 358
    .line 359
    .line 360
    throw v0
.end method
