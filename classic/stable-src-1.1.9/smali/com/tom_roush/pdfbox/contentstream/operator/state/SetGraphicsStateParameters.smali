.class public Lcom/tom_roush/pdfbox/contentstream/operator/state/SetGraphicsStateParameters;
.super Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final b()Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "gs"

    .line 2
    .line 3
    return-object p0
.end method

.method public final c(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V
    .locals 11

    .line 1
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_2e

    .line 6
    .line 7
    const/4 p1, 0x0

    .line 8
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object p2

    .line 12
    check-cast p2, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 13
    .line 14
    instance-of v0, p2, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 15
    .line 16
    if-nez v0, :cond_0

    .line 17
    .line 18
    goto/16 :goto_a

    .line 19
    .line 20
    :cond_0
    check-cast p2, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 21
    .line 22
    iget-object v0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->a:Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;

    .line 23
    .line 24
    iget-object v0, v0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->e:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 25
    .line 26
    invoke-virtual {v0, p2}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->f(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDExtendedGraphicsState;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    const-string v1, "PdfBox-Android"

    .line 31
    .line 32
    if-nez v0, :cond_1

    .line 33
    .line 34
    new-instance p0, Ljava/lang/StringBuilder;

    .line 35
    .line 36
    const-string p1, "name for \'gs\' operator not found in resources: /"

    .line 37
    .line 38
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    iget-object p1, p2, Lcom/tom_roush/pdfbox/cos/COSName;->c:Ljava/lang/String;

    .line 42
    .line 43
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 44
    .line 45
    .line 46
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 51
    .line 52
    .line 53
    return-void

    .line 54
    :cond_1
    iget-object p2, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDExtendedGraphicsState;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 55
    .line 56
    iget-object p0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;->a:Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;

    .line 57
    .line 58
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    iget-object v2, p2, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 63
    .line 64
    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 65
    .line 66
    .line 67
    move-result-object v2

    .line 68
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 69
    .line 70
    .line 71
    move-result-object v2

    .line 72
    :cond_2
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 73
    .line 74
    .line 75
    move-result v3

    .line 76
    if-eqz v3, :cond_2d

    .line 77
    .line 78
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object v3

    .line 82
    check-cast v3, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 83
    .line 84
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->T2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 85
    .line 86
    invoke-virtual {v3, v4}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 87
    .line 88
    .line 89
    move-result v5

    .line 90
    const/high16 v6, 0x3f800000    # 1.0f

    .line 91
    .line 92
    if-eqz v5, :cond_4

    .line 93
    .line 94
    invoke-virtual {v0, v4}, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDExtendedGraphicsState;->c(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/Float;

    .line 95
    .line 96
    .line 97
    move-result-object v3

    .line 98
    if-eqz v3, :cond_3

    .line 99
    .line 100
    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    .line 101
    .line 102
    .line 103
    move-result v6

    .line 104
    :cond_3
    iput v6, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->r:F

    .line 105
    .line 106
    goto :goto_0

    .line 107
    :cond_4
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->I2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 108
    .line 109
    invoke-virtual {v3, v4}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 110
    .line 111
    .line 112
    move-result v5

    .line 113
    const/4 v7, 0x1

    .line 114
    const/4 v8, 0x0

    .line 115
    const/4 v9, -0x1

    .line 116
    const/4 v10, 0x2

    .line 117
    if-eqz v5, :cond_8

    .line 118
    .line 119
    invoke-virtual {p2, v4, v8, v9}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 120
    .line 121
    .line 122
    move-result v3

    .line 123
    if-eqz v3, :cond_7

    .line 124
    .line 125
    if-eq v3, v7, :cond_6

    .line 126
    .line 127
    if-eq v3, v10, :cond_5

    .line 128
    .line 129
    goto :goto_1

    .line 130
    :cond_5
    sget-object v8, Landroid/graphics/Paint$Cap;->SQUARE:Landroid/graphics/Paint$Cap;

    .line 131
    .line 132
    goto :goto_1

    .line 133
    :cond_6
    sget-object v8, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    .line 134
    .line 135
    goto :goto_1

    .line 136
    :cond_7
    sget-object v8, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    .line 137
    .line 138
    :goto_1
    iput-object v8, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->s:Landroid/graphics/Paint$Cap;

    .line 139
    .line 140
    goto :goto_0

    .line 141
    :cond_8
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->O2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 142
    .line 143
    invoke-virtual {v3, v4}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 144
    .line 145
    .line 146
    move-result v5

    .line 147
    if-eqz v5, :cond_c

    .line 148
    .line 149
    invoke-virtual {p2, v4, v8, v9}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 150
    .line 151
    .line 152
    move-result v3

    .line 153
    if-eqz v3, :cond_b

    .line 154
    .line 155
    if-eq v3, v7, :cond_a

    .line 156
    .line 157
    if-eq v3, v10, :cond_9

    .line 158
    .line 159
    goto :goto_2

    .line 160
    :cond_9
    sget-object v8, Landroid/graphics/Paint$Join;->BEVEL:Landroid/graphics/Paint$Join;

    .line 161
    .line 162
    goto :goto_2

    .line 163
    :cond_a
    sget-object v8, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    .line 164
    .line 165
    goto :goto_2

    .line 166
    :cond_b
    sget-object v8, Landroid/graphics/Paint$Join;->MITER:Landroid/graphics/Paint$Join;

    .line 167
    .line 168
    :goto_2
    iput-object v8, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->t:Landroid/graphics/Paint$Join;

    .line 169
    .line 170
    goto :goto_0

    .line 171
    :cond_c
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->h3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 172
    .line 173
    invoke-virtual {v3, v4}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 174
    .line 175
    .line 176
    move-result v5

    .line 177
    if-eqz v5, :cond_e

    .line 178
    .line 179
    invoke-virtual {v0, v4}, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDExtendedGraphicsState;->c(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/Float;

    .line 180
    .line 181
    .line 182
    move-result-object v3

    .line 183
    if-eqz v3, :cond_d

    .line 184
    .line 185
    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    .line 186
    .line 187
    .line 188
    move-result v3

    .line 189
    goto :goto_3

    .line 190
    :cond_d
    const/high16 v3, 0x41200000    # 10.0f

    .line 191
    .line 192
    :goto_3
    iput v3, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->u:F

    .line 193
    .line 194
    goto :goto_0

    .line 195
    :cond_e
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->Q0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 196
    .line 197
    invoke-virtual {v3, v4}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 198
    .line 199
    .line 200
    move-result v5

    .line 201
    if-eqz v5, :cond_10

    .line 202
    .line 203
    invoke-virtual {p2, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 204
    .line 205
    .line 206
    move-result-object v3

    .line 207
    instance-of v4, v3, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 208
    .line 209
    if-eqz v4, :cond_f

    .line 210
    .line 211
    check-cast v3, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 212
    .line 213
    iget-object v4, v3, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 214
    .line 215
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 216
    .line 217
    .line 218
    move-result v4

    .line 219
    if-ne v4, v10, :cond_f

    .line 220
    .line 221
    invoke-virtual {v3, p1}, Lcom/tom_roush/pdfbox/cos/COSArray;->C(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 222
    .line 223
    .line 224
    move-result-object v4

    .line 225
    invoke-virtual {v3, v7}, Lcom/tom_roush/pdfbox/cos/COSArray;->C(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 226
    .line 227
    .line 228
    move-result-object v3

    .line 229
    instance-of v5, v4, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 230
    .line 231
    if-eqz v5, :cond_f

    .line 232
    .line 233
    instance-of v5, v3, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 234
    .line 235
    if-eqz v5, :cond_f

    .line 236
    .line 237
    new-instance v8, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDLineDashPattern;

    .line 238
    .line 239
    check-cast v4, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 240
    .line 241
    check-cast v3, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 242
    .line 243
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/cos/COSNumber;->A()I

    .line 244
    .line 245
    .line 246
    move-result v3

    .line 247
    invoke-direct {v8, v4, v3}, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDLineDashPattern;-><init>(Lcom/tom_roush/pdfbox/cos/COSArray;I)V

    .line 248
    .line 249
    .line 250
    :cond_f
    iput-object v8, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->v:Lcom/tom_roush/pdfbox/pdmodel/graphics/PDLineDashPattern;

    .line 251
    .line 252
    goto/16 :goto_0

    .line 253
    .line 254
    :cond_10
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->k4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 255
    .line 256
    invoke-virtual {v3, v4}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 257
    .line 258
    .line 259
    move-result v4

    .line 260
    if-eqz v4, :cond_13

    .line 261
    .line 262
    const-string v3, "RI"

    .line 263
    .line 264
    invoke-static {v3}, Lcom/tom_roush/pdfbox/cos/COSName;->c(Ljava/lang/String;)Lcom/tom_roush/pdfbox/cos/COSName;

    .line 265
    .line 266
    .line 267
    move-result-object v3

    .line 268
    invoke-virtual {p2, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->O(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/String;

    .line 269
    .line 270
    .line 271
    move-result-object v3

    .line 272
    if-eqz v3, :cond_12

    .line 273
    .line 274
    invoke-static {}, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingIntent;->values()[Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingIntent;

    .line 275
    .line 276
    .line 277
    move-result-object v4

    .line 278
    array-length v5, v4

    .line 279
    move v6, p1

    .line 280
    :goto_4
    if-ge v6, v5, :cond_12

    .line 281
    .line 282
    aget-object v7, v4, v6

    .line 283
    .line 284
    iget-object v7, v7, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/RenderingIntent;->c:Ljava/lang/String;

    .line 285
    .line 286
    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 287
    .line 288
    .line 289
    move-result v7

    .line 290
    if-eqz v7, :cond_11

    .line 291
    .line 292
    goto :goto_5

    .line 293
    :cond_11
    add-int/lit8 v6, v6, 0x1

    .line 294
    .line 295
    goto :goto_4

    .line 296
    :cond_12
    :goto_5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 297
    .line 298
    .line 299
    goto/16 :goto_0

    .line 300
    .line 301
    :cond_13
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->E3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 302
    .line 303
    invoke-virtual {v3, v4}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 304
    .line 305
    .line 306
    move-result v5

    .line 307
    if-eqz v5, :cond_14

    .line 308
    .line 309
    invoke-virtual {v0, v4}, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDExtendedGraphicsState;->c(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/Float;

    .line 310
    .line 311
    .line 312
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 313
    .line 314
    .line 315
    goto/16 :goto_0

    .line 316
    .line 317
    :cond_14
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->C3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 318
    .line 319
    invoke-virtual {v3, v4}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 320
    .line 321
    .line 322
    move-result v5

    .line 323
    if-eqz v5, :cond_15

    .line 324
    .line 325
    invoke-virtual {p2, v4, v8, p1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->A(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;Z)Z

    .line 326
    .line 327
    .line 328
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 329
    .line 330
    .line 331
    goto/16 :goto_0

    .line 332
    .line 333
    :cond_15
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->D3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 334
    .line 335
    invoke-virtual {v3, v5}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 336
    .line 337
    .line 338
    move-result v9

    .line 339
    if-eqz v9, :cond_16

    .line 340
    .line 341
    invoke-virtual {p2, v4, v8, p1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->A(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;Z)Z

    .line 342
    .line 343
    .line 344
    move-result v3

    .line 345
    invoke-virtual {p2, v5, v8, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->A(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;Z)Z

    .line 346
    .line 347
    .line 348
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 349
    .line 350
    .line 351
    goto/16 :goto_0

    .line 352
    .line 353
    :cond_16
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->K1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 354
    .line 355
    invoke-virtual {v3, v4}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 356
    .line 357
    .line 358
    move-result v5

    .line 359
    if-eqz v5, :cond_19

    .line 360
    .line 361
    invoke-virtual {p2, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 362
    .line 363
    .line 364
    move-result-object v3

    .line 365
    instance-of v4, v3, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 366
    .line 367
    if-eqz v4, :cond_17

    .line 368
    .line 369
    check-cast v3, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 370
    .line 371
    new-instance v4, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDFontSetting;

    .line 372
    .line 373
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 374
    .line 375
    .line 376
    iput-object v3, v4, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDFontSetting;->c:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 377
    .line 378
    goto :goto_6

    .line 379
    :cond_17
    move-object v4, v8

    .line 380
    :goto_6
    if-eqz v4, :cond_2

    .line 381
    .line 382
    iget-object v3, v4, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDFontSetting;->c:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 383
    .line 384
    iget-object v4, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->q:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;

    .line 385
    .line 386
    invoke-virtual {v3, p1}, Lcom/tom_roush/pdfbox/cos/COSArray;->C(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 387
    .line 388
    .line 389
    move-result-object v5

    .line 390
    instance-of v6, v5, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 391
    .line 392
    if-eqz v6, :cond_18

    .line 393
    .line 394
    check-cast v5, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 395
    .line 396
    invoke-static {v5, v8}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontFactory;->a(Lcom/tom_roush/pdfbox/cos/COSDictionary;Lcom/tom_roush/pdfbox/pdmodel/ResourceCache;)Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    .line 397
    .line 398
    .line 399
    move-result-object v8

    .line 400
    :cond_18
    iput-object v8, v4, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;->m:Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    .line 401
    .line 402
    iget-object v4, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->q:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;

    .line 403
    .line 404
    invoke-virtual {v3, v7}, Lcom/tom_roush/pdfbox/cos/COSArray;->z(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 405
    .line 406
    .line 407
    move-result-object v3

    .line 408
    check-cast v3, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 409
    .line 410
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 411
    .line 412
    .line 413
    move-result v3

    .line 414
    iput v3, v4, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;->n:F

    .line 415
    .line 416
    goto/16 :goto_0

    .line 417
    .line 418
    :cond_19
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->G1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 419
    .line 420
    invoke-virtual {v3, v4}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 421
    .line 422
    .line 423
    move-result v5

    .line 424
    if-eqz v5, :cond_1a

    .line 425
    .line 426
    invoke-virtual {v0, v4}, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDExtendedGraphicsState;->c(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/Float;

    .line 427
    .line 428
    .line 429
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 430
    .line 431
    .line 432
    goto/16 :goto_0

    .line 433
    .line 434
    :cond_1a
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->A4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 435
    .line 436
    invoke-virtual {v3, v4}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 437
    .line 438
    .line 439
    move-result v5

    .line 440
    if-eqz v5, :cond_1b

    .line 441
    .line 442
    invoke-virtual {v0, v4}, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDExtendedGraphicsState;->c(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/Float;

    .line 443
    .line 444
    .line 445
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 446
    .line 447
    .line 448
    goto/16 :goto_0

    .line 449
    .line 450
    :cond_1b
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->s4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 451
    .line 452
    invoke-virtual {v3, v4}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 453
    .line 454
    .line 455
    move-result v5

    .line 456
    if-eqz v5, :cond_1c

    .line 457
    .line 458
    invoke-virtual {p2, v4, v8, p1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->A(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;Z)Z

    .line 459
    .line 460
    .line 461
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 462
    .line 463
    .line 464
    goto/16 :goto_0

    .line 465
    .line 466
    :cond_1c
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->h0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 467
    .line 468
    invoke-virtual {v3, v4}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 469
    .line 470
    .line 471
    move-result v5

    .line 472
    if-eqz v5, :cond_1e

    .line 473
    .line 474
    invoke-virtual {v0, v4}, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDExtendedGraphicsState;->c(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/Float;

    .line 475
    .line 476
    .line 477
    move-result-object v3

    .line 478
    if-eqz v3, :cond_1d

    .line 479
    .line 480
    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    .line 481
    .line 482
    .line 483
    move-result v6

    .line 484
    :cond_1d
    float-to-double v3, v6

    .line 485
    iput-wide v3, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->x:D

    .line 486
    .line 487
    goto/16 :goto_0

    .line 488
    .line 489
    :cond_1e
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->i0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 490
    .line 491
    invoke-virtual {v3, v4}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 492
    .line 493
    .line 494
    move-result v5

    .line 495
    if-eqz v5, :cond_1f

    .line 496
    .line 497
    invoke-virtual {v0, v4}, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDExtendedGraphicsState;->c(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/Float;

    .line 498
    .line 499
    .line 500
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 501
    .line 502
    .line 503
    goto/16 :goto_0

    .line 504
    .line 505
    :cond_1f
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->s:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 506
    .line 507
    invoke-virtual {v3, v4}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 508
    .line 509
    .line 510
    move-result v5

    .line 511
    if-eqz v5, :cond_20

    .line 512
    .line 513
    invoke-virtual {p2, v4, v8, p1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->A(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;Z)Z

    .line 514
    .line 515
    .line 516
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 517
    .line 518
    .line 519
    goto/16 :goto_0

    .line 520
    .line 521
    :cond_20
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->Q4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 522
    .line 523
    invoke-virtual {v3, v4}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 524
    .line 525
    .line 526
    move-result v5

    .line 527
    if-eqz v5, :cond_21

    .line 528
    .line 529
    iget-object v3, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->q:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;

    .line 530
    .line 531
    invoke-virtual {p2, v4, v8, v7}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->A(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;Z)Z

    .line 532
    .line 533
    .line 534
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 535
    .line 536
    .line 537
    goto/16 :goto_0

    .line 538
    .line 539
    :cond_21
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->B4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 540
    .line 541
    invoke-virtual {v3, v4}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 542
    .line 543
    .line 544
    move-result v5

    .line 545
    if-eqz v5, :cond_27

    .line 546
    .line 547
    iget-object v3, p2, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 548
    .line 549
    invoke-interface {v3, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 550
    .line 551
    .line 552
    move-result v3

    .line 553
    if-nez v3, :cond_22

    .line 554
    .line 555
    goto :goto_7

    .line 556
    :cond_22
    invoke-virtual {p2, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 557
    .line 558
    .line 559
    move-result-object v3

    .line 560
    instance-of v4, v3, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 561
    .line 562
    const-string v5, "Invalid SMask "

    .line 563
    .line 564
    if-eqz v4, :cond_24

    .line 565
    .line 566
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->o3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 567
    .line 568
    invoke-virtual {v4, v3}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 569
    .line 570
    .line 571
    move-result v4

    .line 572
    if-eqz v4, :cond_23

    .line 573
    .line 574
    goto :goto_7

    .line 575
    :cond_23
    new-instance v4, Ljava/lang/StringBuilder;

    .line 576
    .line 577
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 578
    .line 579
    .line 580
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 581
    .line 582
    .line 583
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 584
    .line 585
    .line 586
    move-result-object v3

    .line 587
    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 588
    .line 589
    .line 590
    goto :goto_7

    .line 591
    :cond_24
    instance-of v4, v3, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 592
    .line 593
    if-eqz v4, :cond_25

    .line 594
    .line 595
    new-instance v8, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDSoftMask;

    .line 596
    .line 597
    check-cast v3, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 598
    .line 599
    invoke-direct {v8, v3}, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDSoftMask;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 600
    .line 601
    .line 602
    goto :goto_7

    .line 603
    :cond_25
    new-instance v4, Ljava/lang/StringBuilder;

    .line 604
    .line 605
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 606
    .line 607
    .line 608
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 609
    .line 610
    .line 611
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 612
    .line 613
    .line 614
    move-result-object v3

    .line 615
    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 616
    .line 617
    .line 618
    :goto_7
    if-eqz v8, :cond_26

    .line 619
    .line 620
    iget-object v3, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->l:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 621
    .line 622
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/util/Matrix;->a()Lcom/tom_roush/pdfbox/util/Matrix;

    .line 623
    .line 624
    .line 625
    :cond_26
    iput-object v8, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->w:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDSoftMask;

    .line 626
    .line 627
    goto/16 :goto_0

    .line 628
    .line 629
    :cond_27
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->Y:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 630
    .line 631
    invoke-virtual {v3, v4}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 632
    .line 633
    .line 634
    move-result v4

    .line 635
    if-eqz v4, :cond_28

    .line 636
    .line 637
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDExtendedGraphicsState;->a()Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/BlendMode;

    .line 638
    .line 639
    .line 640
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 641
    .line 642
    .line 643
    goto/16 :goto_0

    .line 644
    .line 645
    :cond_28
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->S4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 646
    .line 647
    invoke-virtual {v3, v4}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 648
    .line 649
    .line 650
    move-result v5

    .line 651
    const/4 v6, 0x4

    .line 652
    if-eqz v5, :cond_2b

    .line 653
    .line 654
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->T4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 655
    .line 656
    iget-object v5, p2, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 657
    .line 658
    invoke-interface {v5, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 659
    .line 660
    .line 661
    move-result v3

    .line 662
    if-eqz v3, :cond_29

    .line 663
    .line 664
    goto/16 :goto_0

    .line 665
    .line 666
    :cond_29
    invoke-virtual {p2, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 667
    .line 668
    .line 669
    move-result-object v3

    .line 670
    instance-of v4, v3, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 671
    .line 672
    if-eqz v4, :cond_2a

    .line 673
    .line 674
    move-object v4, v3

    .line 675
    check-cast v4, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 676
    .line 677
    iget-object v4, v4, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 678
    .line 679
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 680
    .line 681
    .line 682
    move-result v4

    .line 683
    if-eq v4, v6, :cond_2a

    .line 684
    .line 685
    goto :goto_8

    .line 686
    :cond_2a
    move-object v8, v3

    .line 687
    :goto_8
    iput-object v8, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->y:Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 688
    .line 689
    goto/16 :goto_0

    .line 690
    .line 691
    :cond_2b
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->T4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 692
    .line 693
    invoke-virtual {v3, v4}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 694
    .line 695
    .line 696
    move-result v3

    .line 697
    if-eqz v3, :cond_2

    .line 698
    .line 699
    invoke-virtual {p2, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 700
    .line 701
    .line 702
    move-result-object v3

    .line 703
    instance-of v4, v3, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 704
    .line 705
    if-eqz v4, :cond_2c

    .line 706
    .line 707
    move-object v4, v3

    .line 708
    check-cast v4, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 709
    .line 710
    iget-object v4, v4, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 711
    .line 712
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 713
    .line 714
    .line 715
    move-result v4

    .line 716
    if-eq v4, v6, :cond_2c

    .line 717
    .line 718
    goto :goto_9

    .line 719
    :cond_2c
    move-object v8, v3

    .line 720
    :goto_9
    iput-object v8, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->y:Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 721
    .line 722
    goto/16 :goto_0

    .line 723
    .line 724
    :cond_2d
    :goto_a
    return-void

    .line 725
    :cond_2e
    invoke-static {p1, p2}, Lsm;->b(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V

    .line 726
    .line 727
    .line 728
    return-void
.end method
