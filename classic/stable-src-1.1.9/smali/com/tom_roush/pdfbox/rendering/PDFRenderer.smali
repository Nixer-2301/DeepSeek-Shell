.class public Lcom/tom_roush/pdfbox/rendering/PDFRenderer;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

.field public final b:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/AnnotationFilter;

.field public c:Landroid/graphics/Bitmap;

.field public final d:Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/pdmodel/PDDocument;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lcom/tom_roush/pdfbox/rendering/PDFRenderer$1;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PDFRenderer;->b:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/AnnotationFilter;

    .line 10
    .line 11
    iput-object p1, p0, Lcom/tom_roush/pdfbox/rendering/PDFRenderer;->a:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

    .line 12
    .line 13
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->b()Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->c()Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    iput-object p1, p0, Lcom/tom_roush/pdfbox/rendering/PDFRenderer;->d:Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;

    .line 22
    .line 23
    return-void
.end method


# virtual methods
.method public final a(FI)Landroid/graphics/Bitmap;
    .locals 13

    .line 1
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 2
    .line 3
    const/high16 v1, 0x42900000    # 72.0f

    .line 4
    .line 5
    div-float/2addr p1, v1

    .line 6
    add-int/lit8 p2, p2, 0x1

    .line 7
    .line 8
    iget-object v1, p0, Lcom/tom_roush/pdfbox/rendering/PDFRenderer;->d:Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;

    .line 9
    .line 10
    iget-object v2, v1, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 11
    .line 12
    const/4 v3, 0x0

    .line 13
    invoke-virtual {v1, p2, v2, v3}, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;->a(ILcom/tom_roush/pdfbox/cos/COSDictionary;I)Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 14
    .line 15
    .line 16
    move-result-object p2

    .line 17
    invoke-static {p2}, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;->h(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 18
    .line 19
    .line 20
    iget-object v1, v1, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;->j:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

    .line 21
    .line 22
    if-eqz v1, :cond_0

    .line 23
    .line 24
    iget-object v1, v1, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->o:Lcom/tom_roush/pdfbox/pdmodel/DefaultResourceCache;

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    const/4 v1, 0x0

    .line 28
    :goto_0
    new-instance v2, Lcom/tom_roush/pdfbox/pdmodel/PDPage;

    .line 29
    .line 30
    invoke-direct {v2, p2, v1}, Lcom/tom_roush/pdfbox/pdmodel/PDPage;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;Lcom/tom_roush/pdfbox/pdmodel/DefaultResourceCache;)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/PDPage;->i()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 34
    .line 35
    .line 36
    move-result-object p2

    .line 37
    invoke-virtual {p2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    .line 38
    .line 39
    .line 40
    move-result v1

    .line 41
    invoke-virtual {p2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    .line 42
    .line 43
    .line 44
    move-result v3

    .line 45
    mul-float v4, v1, p1

    .line 46
    .line 47
    float-to-double v4, v4

    .line 48
    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    .line 49
    .line 50
    .line 51
    move-result-wide v4

    .line 52
    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    .line 53
    .line 54
    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(DD)D

    .line 55
    .line 56
    .line 57
    move-result-wide v4

    .line 58
    double-to-int v4, v4

    .line 59
    mul-float v5, v3, p1

    .line 60
    .line 61
    float-to-double v8, v5

    .line 62
    invoke-static {v8, v9}, Ljava/lang/Math;->floor(D)D

    .line 63
    .line 64
    .line 65
    move-result-wide v8

    .line 66
    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->max(DD)D

    .line 67
    .line 68
    .line 69
    move-result-wide v5

    .line 70
    double-to-int v5, v5

    .line 71
    int-to-long v6, v4

    .line 72
    int-to-long v8, v5

    .line 73
    mul-long/2addr v6, v8

    .line 74
    const-wide/32 v8, 0x7fffffff

    .line 75
    .line 76
    .line 77
    cmp-long v6, v6, v8

    .line 78
    .line 79
    if-gtz v6, :cond_b

    .line 80
    .line 81
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/PDPage;->k()I

    .line 82
    .line 83
    .line 84
    move-result v1

    .line 85
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/PDPage;->e()Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 86
    .line 87
    .line 88
    move-result-object v3

    .line 89
    if-nez v3, :cond_1

    .line 90
    .line 91
    goto :goto_1

    .line 92
    :cond_1
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->z1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 93
    .line 94
    invoke-virtual {v3, v6}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->j(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/util/Set;

    .line 95
    .line 96
    .line 97
    move-result-object v6

    .line 98
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 99
    .line 100
    .line 101
    move-result-object v6

    .line 102
    :cond_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 103
    .line 104
    .line 105
    move-result v7

    .line 106
    if-eqz v7, :cond_3

    .line 107
    .line 108
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 109
    .line 110
    .line 111
    move-result-object v7

    .line 112
    check-cast v7, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 113
    .line 114
    invoke-virtual {v3, v7}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->f(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDExtendedGraphicsState;

    .line 115
    .line 116
    .line 117
    move-result-object v7

    .line 118
    if-eqz v7, :cond_2

    .line 119
    .line 120
    invoke-virtual {v7}, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDExtendedGraphicsState;->a()Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/BlendMode;

    .line 121
    .line 122
    .line 123
    move-result-object v7

    .line 124
    sget-object v8, Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/BlendMode;->a:Lcom/tom_roush/pdfbox/pdmodel/graphics/blend/SeparableBlendMode;

    .line 125
    .line 126
    if-eq v7, v8, :cond_2

    .line 127
    .line 128
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 129
    .line 130
    goto :goto_2

    .line 131
    :cond_3
    :goto_1
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 132
    .line 133
    :goto_2
    const/16 v3, 0x10e

    .line 134
    .line 135
    const/16 v6, 0x5a

    .line 136
    .line 137
    if-eq v1, v6, :cond_5

    .line 138
    .line 139
    if-ne v1, v3, :cond_4

    .line 140
    .line 141
    goto :goto_3

    .line 142
    :cond_4
    invoke-static {v4, v5, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    .line 143
    .line 144
    .line 145
    move-result-object v0

    .line 146
    goto :goto_4

    .line 147
    :cond_5
    :goto_3
    invoke-static {v5, v4, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    .line 148
    .line 149
    .line 150
    move-result-object v0

    .line 151
    :goto_4
    iput-object v0, p0, Lcom/tom_roush/pdfbox/rendering/PDFRenderer;->c:Landroid/graphics/Bitmap;

    .line 152
    .line 153
    new-instance v12, Landroid/graphics/Paint;

    .line 154
    .line 155
    invoke-direct {v12}, Landroid/graphics/Paint;-><init>()V

    .line 156
    .line 157
    .line 158
    new-instance v7, Landroid/graphics/Canvas;

    .line 159
    .line 160
    invoke-direct {v7, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 161
    .line 162
    .line 163
    const/4 v1, -0x1

    .line 164
    invoke-virtual {v12, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 165
    .line 166
    .line 167
    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    .line 168
    .line 169
    invoke-virtual {v12, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 170
    .line 171
    .line 172
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    .line 173
    .line 174
    .line 175
    move-result v5

    .line 176
    int-to-float v10, v5

    .line 177
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    .line 178
    .line 179
    .line 180
    move-result v5

    .line 181
    int-to-float v11, v5

    .line 182
    const/4 v8, 0x0

    .line 183
    const/4 v9, 0x0

    .line 184
    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 185
    .line 186
    .line 187
    invoke-virtual {v12}, Landroid/graphics/Paint;->reset()V

    .line 188
    .line 189
    .line 190
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/PDPage;->k()I

    .line 191
    .line 192
    .line 193
    move-result v5

    .line 194
    invoke-virtual {v7, p1, p1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 195
    .line 196
    .line 197
    const/4 p1, 0x0

    .line 198
    if-eqz v5, :cond_9

    .line 199
    .line 200
    if-eq v5, v6, :cond_8

    .line 201
    .line 202
    const/16 v6, 0xb4

    .line 203
    .line 204
    if-eq v5, v6, :cond_7

    .line 205
    .line 206
    if-eq v5, v3, :cond_6

    .line 207
    .line 208
    move v3, p1

    .line 209
    move v6, v3

    .line 210
    goto :goto_5

    .line 211
    :cond_6
    invoke-virtual {p2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    .line 212
    .line 213
    .line 214
    move-result v3

    .line 215
    move v6, v3

    .line 216
    move v3, p1

    .line 217
    goto :goto_5

    .line 218
    :cond_7
    invoke-virtual {p2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    .line 219
    .line 220
    .line 221
    move-result v3

    .line 222
    invoke-virtual {p2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    .line 223
    .line 224
    .line 225
    move-result v6

    .line 226
    goto :goto_5

    .line 227
    :cond_8
    invoke-virtual {p2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    .line 228
    .line 229
    .line 230
    move-result v3

    .line 231
    move v6, p1

    .line 232
    :goto_5
    invoke-virtual {v7, v3, v6}, Landroid/graphics/Canvas;->translate(FF)V

    .line 233
    .line 234
    .line 235
    int-to-float v3, v5

    .line 236
    invoke-virtual {v7, v3}, Landroid/graphics/Canvas;->rotate(F)V

    .line 237
    .line 238
    .line 239
    :cond_9
    new-instance v3, Lcom/tom_roush/pdfbox/rendering/PageDrawerParameters;

    .line 240
    .line 241
    invoke-direct {v3, p0, v2}, Lcom/tom_roush/pdfbox/rendering/PageDrawerParameters;-><init>(Lcom/tom_roush/pdfbox/rendering/PDFRenderer;Lcom/tom_roush/pdfbox/pdmodel/PDPage;)V

    .line 242
    .line 243
    .line 244
    new-instance v2, Lcom/tom_roush/pdfbox/rendering/PageDrawer;

    .line 245
    .line 246
    invoke-direct {v2, v3}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;-><init>(Lcom/tom_roush/pdfbox/rendering/PageDrawerParameters;)V

    .line 247
    .line 248
    .line 249
    iget-object p0, p0, Lcom/tom_roush/pdfbox/rendering/PDFRenderer;->b:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/AnnotationFilter;

    .line 250
    .line 251
    iput-object p0, v2, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->x:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/AnnotationFilter;

    .line 252
    .line 253
    invoke-virtual {v2, v12, v7, p2}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->B(Landroid/graphics/Paint;Landroid/graphics/Canvas;Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V

    .line 254
    .line 255
    .line 256
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    .line 257
    .line 258
    .line 259
    move-result-object p0

    .line 260
    sget-object p2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 261
    .line 262
    if-eq p0, p2, :cond_a

    .line 263
    .line 264
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    .line 265
    .line 266
    .line 267
    move-result p0

    .line 268
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    .line 269
    .line 270
    .line 271
    move-result v2

    .line 272
    invoke-static {p0, v2, p2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    .line 273
    .line 274
    .line 275
    move-result-object p0

    .line 276
    new-instance v7, Landroid/graphics/Canvas;

    .line 277
    .line 278
    invoke-direct {v7, p0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 279
    .line 280
    .line 281
    invoke-virtual {v12, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 282
    .line 283
    .line 284
    invoke-virtual {v12, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 285
    .line 286
    .line 287
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    .line 288
    .line 289
    .line 290
    move-result p2

    .line 291
    int-to-float v10, p2

    .line 292
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    .line 293
    .line 294
    .line 295
    move-result p2

    .line 296
    int-to-float v11, p2

    .line 297
    const/4 v8, 0x0

    .line 298
    const/4 v9, 0x0

    .line 299
    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 300
    .line 301
    .line 302
    invoke-virtual {v7, v0, p1, p1, v12}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 303
    .line 304
    .line 305
    return-object p0

    .line 306
    :cond_a
    return-object v0

    .line 307
    :cond_b
    new-instance p0, Ljava/io/IOException;

    .line 308
    .line 309
    new-instance p2, Ljava/lang/StringBuilder;

    .line 310
    .line 311
    const-string v0, "Maximum size of image exceeded (w * h * scale ^ 2) = "

    .line 312
    .line 313
    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 314
    .line 315
    .line 316
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 317
    .line 318
    .line 319
    const-string v0, " * "

    .line 320
    .line 321
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 322
    .line 323
    .line 324
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 325
    .line 326
    .line 327
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 328
    .line 329
    .line 330
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 331
    .line 332
    .line 333
    const-string p1, " ^ 2 > 2147483647"

    .line 334
    .line 335
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 336
    .line 337
    .line 338
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 339
    .line 340
    .line 341
    move-result-object p1

    .line 342
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 343
    .line 344
    .line 345
    throw p0
.end method
