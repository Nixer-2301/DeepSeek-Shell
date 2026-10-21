.class public Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter$Builder;
    }
.end annotation


# instance fields
.field public final a:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/AppearanceStyle;

.field public final b:Z

.field public final c:F

.field public final d:Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;

.field public final e:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText;

.field public f:F

.field public g:F


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter$Builder;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p1, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter$Builder;->b:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/AppearanceStyle;

    .line 5
    .line 6
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter;->a:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/AppearanceStyle;

    .line 7
    .line 8
    iget-boolean v0, p1, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter$Builder;->c:Z

    .line 9
    .line 10
    iput-boolean v0, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter;->b:Z

    .line 11
    .line 12
    iget v0, p1, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter$Builder;->d:F

    .line 13
    .line 14
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter;->c:F

    .line 15
    .line 16
    iget-object v0, p1, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter$Builder;->a:Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;

    .line 17
    .line 18
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter;->d:Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;

    .line 19
    .line 20
    iget-object v0, p1, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter$Builder;->e:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText;

    .line 21
    .line 22
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter;->e:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText;

    .line 23
    .line 24
    iget v0, p1, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter$Builder;->f:F

    .line 25
    .line 26
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter;->f:F

    .line 27
    .line 28
    iget p1, p1, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter$Builder;->g:F

    .line 29
    .line 30
    iput p1, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter;->g:F

    .line 31
    .line 32
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 23

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter;->e:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText;

    .line 4
    .line 5
    if-eqz v1, :cond_9

    .line 6
    .line 7
    iget-object v1, v1, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText;->a:Ljava/util/ArrayList;

    .line 8
    .line 9
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 10
    .line 11
    .line 12
    move-result v2

    .line 13
    if-nez v2, :cond_9

    .line 14
    .line 15
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 16
    .line 17
    .line 18
    move-result v2

    .line 19
    const/4 v5, 0x1

    .line 20
    const/4 v6, 0x0

    .line 21
    :goto_0
    if-ge v6, v2, :cond_9

    .line 22
    .line 23
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v7

    .line 27
    add-int/lit8 v6, v6, 0x1

    .line 28
    .line 29
    check-cast v7, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText$Paragraph;

    .line 30
    .line 31
    iget-boolean v8, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter;->b:Z

    .line 32
    .line 33
    iget-object v9, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter;->d:Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;

    .line 34
    .line 35
    iget-object v11, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter;->a:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/AppearanceStyle;

    .line 36
    .line 37
    if-eqz v8, :cond_8

    .line 38
    .line 39
    iget-object v8, v11, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/AppearanceStyle;->a:Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    .line 40
    .line 41
    iget v12, v11, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/AppearanceStyle;->b:F

    .line 42
    .line 43
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 44
    .line 45
    .line 46
    invoke-static {}, Ljava/text/BreakIterator;->getLineInstance()Ljava/text/BreakIterator;

    .line 47
    .line 48
    .line 49
    move-result-object v13

    .line 50
    iget-object v7, v7, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText$Paragraph;->a:Ljava/lang/String;

    .line 51
    .line 52
    invoke-virtual {v13, v7}, Ljava/text/BreakIterator;->setText(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    const/high16 v14, 0x447a0000    # 1000.0f

    .line 56
    .line 57
    div-float v14, v12, v14

    .line 58
    .line 59
    invoke-virtual {v13}, Ljava/text/BreakIterator;->first()I

    .line 60
    .line 61
    .line 62
    move-result v15

    .line 63
    invoke-virtual {v13}, Ljava/text/BreakIterator;->next()I

    .line 64
    .line 65
    .line 66
    move-result v16

    .line 67
    new-instance v3, Ljava/util/ArrayList;

    .line 68
    .line 69
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 70
    .line 71
    .line 72
    new-instance v17, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText$Line;

    .line 73
    .line 74
    invoke-direct/range {v17 .. v17}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText$Line;-><init>()V

    .line 75
    .line 76
    .line 77
    move-object/from16 v19, v1

    .line 78
    .line 79
    move v4, v15

    .line 80
    move/from16 v15, v16

    .line 81
    .line 82
    move-object/from16 v10, v17

    .line 83
    .line 84
    const/16 v16, 0x1

    .line 85
    .line 86
    const/16 v17, 0x0

    .line 87
    .line 88
    const/16 v18, 0x0

    .line 89
    .line 90
    :goto_1
    const/4 v1, -0x1

    .line 91
    if-eq v15, v1, :cond_3

    .line 92
    .line 93
    invoke-virtual {v7, v4, v15}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object v1

    .line 97
    invoke-virtual {v8, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->B(Ljava/lang/String;)F

    .line 98
    .line 99
    .line 100
    move-result v4

    .line 101
    mul-float/2addr v4, v14

    .line 102
    add-float v18, v18, v4

    .line 103
    .line 104
    move/from16 v20, v2

    .line 105
    .line 106
    iget v2, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter;->c:F

    .line 107
    .line 108
    cmpl-float v21, v18, v2

    .line 109
    .line 110
    if-ltz v21, :cond_0

    .line 111
    .line 112
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 113
    .line 114
    .line 115
    move-result v21

    .line 116
    move/from16 v22, v2

    .line 117
    .line 118
    add-int/lit8 v2, v21, -0x1

    .line 119
    .line 120
    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    .line 121
    .line 122
    .line 123
    move-result v2

    .line 124
    invoke-static {v2}, Ljava/lang/Character;->isWhitespace(C)Z

    .line 125
    .line 126
    .line 127
    move-result v2

    .line 128
    if-eqz v2, :cond_1

    .line 129
    .line 130
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 131
    .line 132
    .line 133
    move-result v2

    .line 134
    add-int/lit8 v2, v2, -0x1

    .line 135
    .line 136
    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 137
    .line 138
    .line 139
    move-result-object v2

    .line 140
    invoke-virtual {v8, v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->B(Ljava/lang/String;)F

    .line 141
    .line 142
    .line 143
    move-result v2

    .line 144
    mul-float/2addr v2, v14

    .line 145
    sub-float v18, v18, v2

    .line 146
    .line 147
    goto :goto_2

    .line 148
    :cond_0
    move/from16 v22, v2

    .line 149
    .line 150
    :cond_1
    :goto_2
    cmpl-float v2, v18, v22

    .line 151
    .line 152
    if-ltz v2, :cond_2

    .line 153
    .line 154
    invoke-virtual {v10, v8, v12}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText$Line;->a(Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;F)F

    .line 155
    .line 156
    .line 157
    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 158
    .line 159
    .line 160
    new-instance v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText$Line;

    .line 161
    .line 162
    invoke-direct {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText$Line;-><init>()V

    .line 163
    .line 164
    .line 165
    invoke-virtual {v8, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->B(Ljava/lang/String;)F

    .line 166
    .line 167
    .line 168
    move-result v10

    .line 169
    mul-float/2addr v10, v14

    .line 170
    move/from16 v18, v10

    .line 171
    .line 172
    move-object v10, v2

    .line 173
    :cond_2
    new-instance v2, Ljava/text/AttributedString;

    .line 174
    .line 175
    invoke-direct {v2, v1}, Ljava/text/AttributedString;-><init>(Ljava/lang/String;)V

    .line 176
    .line 177
    .line 178
    move/from16 v21, v4

    .line 179
    .line 180
    sget-object v4, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText$TextAttribute;->c:Ljava/text/AttributedCharacterIterator$Attribute;

    .line 181
    .line 182
    move/from16 v22, v5

    .line 183
    .line 184
    invoke-static/range {v21 .. v21}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 185
    .line 186
    .line 187
    move-result-object v5

    .line 188
    invoke-virtual {v2, v4, v5}, Ljava/text/AttributedString;->addAttribute(Ljava/text/AttributedCharacterIterator$Attribute;Ljava/lang/Object;)V

    .line 189
    .line 190
    .line 191
    new-instance v4, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText$Word;

    .line 192
    .line 193
    invoke-direct {v4, v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText$Word;-><init>(Ljava/lang/String;)V

    .line 194
    .line 195
    .line 196
    iput-object v2, v4, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText$Word;->a:Ljava/text/AttributedString;

    .line 197
    .line 198
    iget-object v1, v10, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText$Line;->a:Ljava/util/ArrayList;

    .line 199
    .line 200
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 201
    .line 202
    .line 203
    invoke-virtual {v13}, Ljava/text/BreakIterator;->next()I

    .line 204
    .line 205
    .line 206
    move-result v1

    .line 207
    move v4, v15

    .line 208
    move/from16 v2, v20

    .line 209
    .line 210
    move/from16 v5, v22

    .line 211
    .line 212
    move v15, v1

    .line 213
    goto :goto_1

    .line 214
    :cond_3
    move/from16 v20, v2

    .line 215
    .line 216
    move/from16 v22, v5

    .line 217
    .line 218
    invoke-virtual {v10, v8, v12}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText$Line;->a(Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;F)F

    .line 219
    .line 220
    .line 221
    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 222
    .line 223
    .line 224
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 225
    .line 226
    .line 227
    move-result v1

    .line 228
    move/from16 v2, v17

    .line 229
    .line 230
    const/4 v4, 0x0

    .line 231
    :goto_3
    if-ge v4, v1, :cond_7

    .line 232
    .line 233
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 234
    .line 235
    .line 236
    move-result-object v5

    .line 237
    add-int/lit8 v4, v4, 0x1

    .line 238
    .line 239
    check-cast v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText$Line;

    .line 240
    .line 241
    neg-float v7, v2

    .line 242
    add-float v7, v7, v17

    .line 243
    .line 244
    iget v8, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter;->f:F

    .line 245
    .line 246
    add-float/2addr v7, v8

    .line 247
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    .line 248
    .line 249
    .line 250
    move-result v8

    .line 251
    if-nez v8, :cond_4

    .line 252
    .line 253
    if-eqz v22, :cond_4

    .line 254
    .line 255
    iget v8, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter;->g:F

    .line 256
    .line 257
    invoke-virtual {v9, v7, v8}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->D(FF)V

    .line 258
    .line 259
    .line 260
    goto :goto_4

    .line 261
    :cond_4
    iget v8, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter;->g:F

    .line 262
    .line 263
    iget v10, v11, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/AppearanceStyle;->c:F

    .line 264
    .line 265
    sub-float/2addr v8, v10

    .line 266
    iput v8, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter;->g:F

    .line 267
    .line 268
    neg-float v8, v10

    .line 269
    invoke-virtual {v9, v7, v8}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->D(FF)V

    .line 270
    .line 271
    .line 272
    :goto_4
    add-float/2addr v2, v7

    .line 273
    iget-object v5, v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText$Line;->a:Ljava/util/ArrayList;

    .line 274
    .line 275
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 276
    .line 277
    .line 278
    move-result v7

    .line 279
    const/4 v8, 0x0

    .line 280
    const/4 v10, 0x0

    .line 281
    :goto_5
    if-ge v10, v7, :cond_6

    .line 282
    .line 283
    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 284
    .line 285
    .line 286
    move-result-object v12

    .line 287
    add-int/lit8 v10, v10, 0x1

    .line 288
    .line 289
    check-cast v12, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText$Word;

    .line 290
    .line 291
    iget-object v13, v12, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText$Word;->b:Ljava/lang/String;

    .line 292
    .line 293
    invoke-virtual {v9, v13}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->T(Ljava/lang/String;)V

    .line 294
    .line 295
    .line 296
    iget-object v12, v12, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText$Word;->a:Ljava/text/AttributedString;

    .line 297
    .line 298
    invoke-virtual {v12}, Ljava/text/AttributedString;->getIterator()Ljava/text/AttributedCharacterIterator;

    .line 299
    .line 300
    .line 301
    move-result-object v12

    .line 302
    sget-object v13, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText$TextAttribute;->c:Ljava/text/AttributedCharacterIterator$Attribute;

    .line 303
    .line 304
    invoke-interface {v12, v13}, Ljava/text/AttributedCharacterIterator;->getAttribute(Ljava/text/AttributedCharacterIterator$Attribute;)Ljava/lang/Object;

    .line 305
    .line 306
    .line 307
    move-result-object v12

    .line 308
    check-cast v12, Ljava/lang/Float;

    .line 309
    .line 310
    invoke-virtual {v12}, Ljava/lang/Float;->floatValue()F

    .line 311
    .line 312
    .line 313
    move-result v12

    .line 314
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 315
    .line 316
    .line 317
    move-result v13

    .line 318
    add-int/lit8 v13, v13, -0x1

    .line 319
    .line 320
    if-eq v8, v13, :cond_5

    .line 321
    .line 322
    add-float v13, v12, v17

    .line 323
    .line 324
    move/from16 v14, v17

    .line 325
    .line 326
    invoke-virtual {v9, v13, v14}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->D(FF)V

    .line 327
    .line 328
    .line 329
    add-float/2addr v2, v12

    .line 330
    add-float/2addr v2, v14

    .line 331
    :cond_5
    add-int/lit8 v8, v8, 0x1

    .line 332
    .line 333
    const/16 v17, 0x0

    .line 334
    .line 335
    goto :goto_5

    .line 336
    :cond_6
    const/16 v17, 0x0

    .line 337
    .line 338
    goto :goto_3

    .line 339
    :cond_7
    iget v1, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter;->f:F

    .line 340
    .line 341
    sub-float/2addr v1, v2

    .line 342
    iput v1, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter;->f:F

    .line 343
    .line 344
    const/4 v5, 0x0

    .line 345
    goto :goto_6

    .line 346
    :cond_8
    move-object/from16 v19, v1

    .line 347
    .line 348
    move/from16 v20, v2

    .line 349
    .line 350
    move/from16 v22, v5

    .line 351
    .line 352
    const/16 v16, 0x1

    .line 353
    .line 354
    iget-object v1, v11, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/AppearanceStyle;->a:Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    .line 355
    .line 356
    iget-object v2, v7, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText$Paragraph;->a:Ljava/lang/String;

    .line 357
    .line 358
    invoke-virtual {v1, v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->B(Ljava/lang/String;)F

    .line 359
    .line 360
    .line 361
    iget v1, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter;->f:F

    .line 362
    .line 363
    const/16 v17, 0x0

    .line 364
    .line 365
    add-float v1, v1, v17

    .line 366
    .line 367
    iget v2, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter;->g:F

    .line 368
    .line 369
    invoke-virtual {v9, v1, v2}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->D(FF)V

    .line 370
    .line 371
    .line 372
    iget-object v1, v7, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText$Paragraph;->a:Ljava/lang/String;

    .line 373
    .line 374
    invoke-virtual {v9, v1}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->T(Ljava/lang/String;)V

    .line 375
    .line 376
    .line 377
    :goto_6
    move-object/from16 v1, v19

    .line 378
    .line 379
    move/from16 v2, v20

    .line 380
    .line 381
    goto/16 :goto_0

    .line 382
    .line 383
    :cond_9
    return-void
.end method
