.class public final Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;
.super Lcom/tom_roush/pdfbox/pdmodel/graphics/PDXObject;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;


# instance fields
.field public j:Ljava/lang/ref/SoftReference;

.field public k:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

.field public l:I

.field public final m:Lcom/tom_roush/pdfbox/pdmodel/PDResources;


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;Lcom/tom_roush/pdfbox/pdmodel/PDResources;)V
    .locals 3

    .line 1
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->q2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 2
    .line 3
    invoke-direct {p0, p1, v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDXObject;-><init>(Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;Lcom/tom_roush/pdfbox/cos/COSName;)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p1, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 7
    .line 8
    const v1, 0x7fffffff

    .line 9
    .line 10
    .line 11
    iput v1, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;->l:I

    .line 12
    .line 13
    iput-object p2, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;->m:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 14
    .line 15
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c()Ljava/util/List;

    .line 16
    .line 17
    .line 18
    move-result-object p2

    .line 19
    if-eqz p2, :cond_2

    .line 20
    .line 21
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    .line 22
    .line 23
    .line 24
    move-result v1

    .line 25
    if-nez v1, :cond_2

    .line 26
    .line 27
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->A2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 28
    .line 29
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 30
    .line 31
    .line 32
    move-result v2

    .line 33
    add-int/lit8 v2, v2, -0x1

    .line 34
    .line 35
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object p2

    .line 39
    invoke-virtual {v1, p2}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    move-result p2

    .line 43
    if-eqz p2, :cond_2

    .line 44
    .line 45
    sget-object p2, Lcom/tom_roush/pdfbox/cos/COSName;->k5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 46
    .line 47
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->e2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 48
    .line 49
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->F0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 50
    .line 51
    filled-new-array {p2, v1, v2}, [Lcom/tom_roush/pdfbox/cos/COSName;

    .line 52
    .line 53
    .line 54
    move-result-object p2

    .line 55
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 56
    .line 57
    .line 58
    move-result-object p2

    .line 59
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 60
    .line 61
    .line 62
    move-result-object p2

    .line 63
    :cond_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 64
    .line 65
    .line 66
    move-result v1

    .line 67
    if-eqz v1, :cond_2

    .line 68
    .line 69
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object v1

    .line 73
    check-cast v1, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 74
    .line 75
    iget-object v2, v0, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 76
    .line 77
    invoke-interface {v2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 78
    .line 79
    .line 80
    move-result v1

    .line 81
    if-nez v1, :cond_0

    .line 82
    .line 83
    :try_start_0
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->a()Lcom/tom_roush/pdfbox/cos/COSInputStream;

    .line 84
    .line 85
    .line 86
    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 87
    :try_start_1
    iget-object p2, p1, Lcom/tom_roush/pdfbox/cos/COSInputStream;->c:Ljava/util/List;

    .line 88
    .line 89
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    .line 90
    .line 91
    .line 92
    move-result v1

    .line 93
    if-eqz v1, :cond_1

    .line 94
    .line 95
    sget-object p2, Lcom/tom_roush/pdfbox/filter/DecodeResult;->c:Lcom/tom_roush/pdfbox/filter/DecodeResult;

    .line 96
    .line 97
    goto :goto_0

    .line 98
    :cond_1
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 99
    .line 100
    .line 101
    move-result v1

    .line 102
    add-int/lit8 v1, v1, -0x1

    .line 103
    .line 104
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object p2

    .line 108
    check-cast p2, Lcom/tom_roush/pdfbox/filter/DecodeResult;

    .line 109
    .line 110
    :goto_0
    iget-object v1, p2, Lcom/tom_roush/pdfbox/filter/DecodeResult;->a:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 111
    .line 112
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 113
    .line 114
    .line 115
    iget-object p2, p2, Lcom/tom_roush/pdfbox/filter/DecodeResult;->b:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDJPXColorSpace;

    .line 116
    .line 117
    iput-object p2, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;->k:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 118
    .line 119
    invoke-static {p1}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 120
    .line 121
    .line 122
    return-void

    .line 123
    :catchall_0
    move-exception p0

    .line 124
    goto :goto_1

    .line 125
    :catchall_1
    move-exception p0

    .line 126
    const/4 p1, 0x0

    .line 127
    :goto_1
    invoke-static {p1}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 128
    .line 129
    .line 130
    throw p0

    .line 131
    :cond_2
    return-void
.end method


# virtual methods
.method public final b()I
    .locals 3

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDXObject;->c:Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 4
    .line 5
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->e2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 6
    .line 7
    const/4 v1, -0x1

    .line 8
    const/4 v2, 0x0

    .line 9
    invoke-virtual {p0, v0, v2, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public final d()I
    .locals 3

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDXObject;->c:Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 4
    .line 5
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->k5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 6
    .line 7
    const/4 v1, -0x1

    .line 8
    const/4 v2, 0x0

    .line 9
    invoke-virtual {p0, v0, v2, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public final i(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;ZZ[F)Landroid/graphics/Bitmap;
    .locals 22

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    if-nez v1, :cond_0

    .line 6
    .line 7
    return-object v0

    .line 8
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    .line 13
    .line 14
    .line 15
    move-result v3

    .line 16
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    .line 17
    .line 18
    .line 19
    move-result v7

    .line 20
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    .line 21
    .line 22
    .line 23
    move-result v2

    .line 24
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    .line 25
    .line 26
    .line 27
    move-result v3

    .line 28
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    .line 29
    .line 30
    .line 31
    move-result v2

    .line 32
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    .line 33
    .line 34
    .line 35
    move-result v3

    .line 36
    const/4 v12, 0x1

    .line 37
    if-lt v3, v7, :cond_1

    .line 38
    .line 39
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    .line 40
    .line 41
    .line 42
    move-result v3

    .line 43
    if-ge v3, v2, :cond_2

    .line 44
    .line 45
    :cond_1
    xor-int/lit8 v3, p3, 0x1

    .line 46
    .line 47
    invoke-static {v1, v7, v2, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    .line 48
    .line 49
    .line 50
    move-result-object v1

    .line 51
    :cond_2
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    .line 52
    .line 53
    .line 54
    move-result-object v3

    .line 55
    sget-object v4, Landroid/graphics/Bitmap$Config;->ALPHA_8:Landroid/graphics/Bitmap$Config;

    .line 56
    .line 57
    if-ne v3, v4, :cond_3

    .line 58
    .line 59
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isMutable()Z

    .line 60
    .line 61
    .line 62
    move-result v3

    .line 63
    if-nez v3, :cond_4

    .line 64
    .line 65
    :cond_3
    invoke-virtual {v1, v4, v12}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    .line 66
    .line 67
    .line 68
    move-result-object v1

    .line 69
    :cond_4
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    .line 70
    .line 71
    .line 72
    move-result v3

    .line 73
    if-lt v3, v7, :cond_5

    .line 74
    .line 75
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    .line 76
    .line 77
    .line 78
    move-result v3

    .line 79
    if-ge v3, v2, :cond_6

    .line 80
    .line 81
    :cond_5
    invoke-virtual/range {p0 .. p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;->v()Z

    .line 82
    .line 83
    .line 84
    move-result v3

    .line 85
    xor-int/2addr v3, v12

    .line 86
    invoke-static {v0, v7, v2, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    .line 87
    .line 88
    .line 89
    move-result-object v0

    .line 90
    :cond_6
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    .line 91
    .line 92
    .line 93
    move-result-object v3

    .line 94
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 95
    .line 96
    if-ne v3, v4, :cond_8

    .line 97
    .line 98
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isMutable()Z

    .line 99
    .line 100
    .line 101
    move-result v3

    .line 102
    if-nez v3, :cond_7

    .line 103
    .line 104
    goto :goto_1

    .line 105
    :cond_7
    :goto_0
    move-object v4, v0

    .line 106
    goto :goto_2

    .line 107
    :cond_8
    :goto_1
    invoke-virtual {v0, v4, v12}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    .line 108
    .line 109
    .line 110
    move-result-object v0

    .line 111
    goto :goto_0

    .line 112
    :goto_2
    new-array v5, v7, [I

    .line 113
    .line 114
    new-array v0, v7, [I

    .line 115
    .line 116
    const/high16 v3, -0x1000000

    .line 117
    .line 118
    const v13, 0xffffff

    .line 119
    .line 120
    .line 121
    const/4 v14, 0x0

    .line 122
    if-nez p4, :cond_a

    .line 123
    .line 124
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getByteCount()I

    .line 125
    .line 126
    .line 127
    move-result v6

    .line 128
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getByteCount()I

    .line 129
    .line 130
    .line 131
    move-result v8

    .line 132
    if-ne v6, v8, :cond_a

    .line 133
    .line 134
    move v9, v14

    .line 135
    :goto_3
    if-ge v9, v2, :cond_16

    .line 136
    .line 137
    const/4 v8, 0x0

    .line 138
    const/4 v11, 0x1

    .line 139
    const/4 v6, 0x0

    .line 140
    move v10, v7

    .line 141
    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 142
    .line 143
    .line 144
    move-object v15, v4

    .line 145
    move-object/from16 v16, v5

    .line 146
    .line 147
    move-object v5, v0

    .line 148
    move-object v4, v1

    .line 149
    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 150
    .line 151
    .line 152
    move v4, v7

    .line 153
    move v5, v14

    .line 154
    :goto_4
    if-lez v4, :cond_9

    .line 155
    .line 156
    aget v6, v16, v5

    .line 157
    .line 158
    and-int/2addr v6, v13

    .line 159
    aget v8, v0, v5

    .line 160
    .line 161
    not-int v8, v8

    .line 162
    and-int/2addr v8, v3

    .line 163
    or-int/2addr v6, v8

    .line 164
    aput v6, v16, v5

    .line 165
    .line 166
    add-int/2addr v5, v12

    .line 167
    add-int/lit8 v4, v4, -0x1

    .line 168
    .line 169
    goto :goto_4

    .line 170
    :cond_9
    const/4 v8, 0x0

    .line 171
    const/4 v11, 0x1

    .line 172
    const/4 v6, 0x0

    .line 173
    move v10, v7

    .line 174
    move-object v4, v15

    .line 175
    move-object/from16 v5, v16

    .line 176
    .line 177
    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 178
    .line 179
    .line 180
    add-int/lit8 v9, v9, 0x1

    .line 181
    .line 182
    goto :goto_3

    .line 183
    :cond_a
    if-nez p5, :cond_d

    .line 184
    .line 185
    move v9, v14

    .line 186
    :goto_5
    if-ge v9, v2, :cond_16

    .line 187
    .line 188
    const/4 v8, 0x0

    .line 189
    const/4 v11, 0x1

    .line 190
    const/4 v6, 0x0

    .line 191
    move v10, v7

    .line 192
    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 193
    .line 194
    .line 195
    move-object v15, v4

    .line 196
    move-object/from16 v16, v5

    .line 197
    .line 198
    move-object v5, v0

    .line 199
    move-object v4, v1

    .line 200
    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 201
    .line 202
    .line 203
    move v4, v14

    .line 204
    :goto_6
    if-ge v4, v7, :cond_c

    .line 205
    .line 206
    if-nez p4, :cond_b

    .line 207
    .line 208
    aget v5, v0, v4

    .line 209
    .line 210
    not-int v5, v5

    .line 211
    aput v5, v0, v4

    .line 212
    .line 213
    :cond_b
    aget v5, v16, v4

    .line 214
    .line 215
    and-int/2addr v5, v13

    .line 216
    aget v6, v0, v4

    .line 217
    .line 218
    and-int/2addr v6, v3

    .line 219
    or-int/2addr v5, v6

    .line 220
    aput v5, v16, v4

    .line 221
    .line 222
    add-int/lit8 v4, v4, 0x1

    .line 223
    .line 224
    goto :goto_6

    .line 225
    :cond_c
    const/4 v8, 0x0

    .line 226
    const/4 v11, 0x1

    .line 227
    const/4 v6, 0x0

    .line 228
    move v10, v7

    .line 229
    move-object v4, v15

    .line 230
    move-object/from16 v5, v16

    .line 231
    .line 232
    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 233
    .line 234
    .line 235
    add-int/lit8 v9, v9, 0x1

    .line 236
    .line 237
    goto :goto_5

    .line 238
    :cond_d
    aget v3, p5, v14

    .line 239
    .line 240
    const/high16 v6, 0x4aff0000    # 8355840.0f

    .line 241
    .line 242
    mul-float/2addr v3, v6

    .line 243
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    .line 244
    .line 245
    .line 246
    move-result v3

    .line 247
    const/16 v15, 0xff

    .line 248
    .line 249
    mul-int/2addr v3, v15

    .line 250
    aget v8, p5, v12

    .line 251
    .line 252
    mul-float/2addr v8, v6

    .line 253
    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    .line 254
    .line 255
    .line 256
    move-result v8

    .line 257
    mul-int/lit16 v12, v8, 0xff

    .line 258
    .line 259
    const/4 v8, 0x2

    .line 260
    aget v8, p5, v8

    .line 261
    .line 262
    mul-float/2addr v8, v6

    .line 263
    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    .line 264
    .line 265
    .line 266
    move-result v6

    .line 267
    mul-int/2addr v6, v15

    .line 268
    div-int/lit16 v8, v3, 0xff

    .line 269
    .line 270
    add-int/lit16 v8, v8, 0x4000

    .line 271
    .line 272
    div-int/lit16 v9, v12, 0xff

    .line 273
    .line 274
    add-int/lit16 v9, v9, 0x4000

    .line 275
    .line 276
    div-int/lit16 v10, v6, 0xff

    .line 277
    .line 278
    add-int/lit16 v10, v10, 0x4000

    .line 279
    .line 280
    move v11, v9

    .line 281
    move v9, v14

    .line 282
    :goto_7
    if-ge v9, v2, :cond_16

    .line 283
    .line 284
    move/from16 v16, v8

    .line 285
    .line 286
    const/4 v8, 0x0

    .line 287
    move/from16 v17, v11

    .line 288
    .line 289
    const/4 v11, 0x1

    .line 290
    move/from16 v18, v6

    .line 291
    .line 292
    const/4 v6, 0x0

    .line 293
    move/from16 v19, v10

    .line 294
    .line 295
    move v10, v7

    .line 296
    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 297
    .line 298
    .line 299
    move-object/from16 v20, v4

    .line 300
    .line 301
    move-object/from16 v21, v5

    .line 302
    .line 303
    move-object v5, v0

    .line 304
    move-object v4, v1

    .line 305
    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 306
    .line 307
    .line 308
    move v4, v14

    .line 309
    :goto_8
    if-ge v4, v7, :cond_15

    .line 310
    .line 311
    aget v5, v0, v4

    .line 312
    .line 313
    invoke-static {v5}, Landroid/graphics/Color;->alpha(I)I

    .line 314
    .line 315
    .line 316
    move-result v5

    .line 317
    if-nez v5, :cond_e

    .line 318
    .line 319
    aget v5, v21, v4

    .line 320
    .line 321
    and-int/2addr v5, v13

    .line 322
    aput v5, v21, v4

    .line 323
    .line 324
    goto :goto_c

    .line 325
    :cond_e
    aget v6, v21, v4

    .line 326
    .line 327
    invoke-static {v6}, Landroid/graphics/Color;->red(I)I

    .line 328
    .line 329
    .line 330
    move-result v8

    .line 331
    invoke-static {v6}, Landroid/graphics/Color;->green(I)I

    .line 332
    .line 333
    .line 334
    move-result v10

    .line 335
    invoke-static {v6}, Landroid/graphics/Color;->blue(I)I

    .line 336
    .line 337
    .line 338
    move-result v6

    .line 339
    const v11, 0x7f8000

    .line 340
    .line 341
    .line 342
    mul-int/2addr v8, v11

    .line 343
    sub-int/2addr v8, v3

    .line 344
    div-int/2addr v8, v5

    .line 345
    add-int v8, v8, v16

    .line 346
    .line 347
    shr-int/lit8 v8, v8, 0xf

    .line 348
    .line 349
    if-gez v8, :cond_f

    .line 350
    .line 351
    move v8, v14

    .line 352
    goto :goto_9

    .line 353
    :cond_f
    if-le v8, v15, :cond_10

    .line 354
    .line 355
    move v8, v15

    .line 356
    :cond_10
    :goto_9
    mul-int/2addr v10, v11

    .line 357
    sub-int/2addr v10, v12

    .line 358
    div-int/2addr v10, v5

    .line 359
    add-int v10, v10, v17

    .line 360
    .line 361
    shr-int/lit8 v10, v10, 0xf

    .line 362
    .line 363
    if-gez v10, :cond_11

    .line 364
    .line 365
    move v10, v14

    .line 366
    goto :goto_a

    .line 367
    :cond_11
    if-le v10, v15, :cond_12

    .line 368
    .line 369
    move v10, v15

    .line 370
    :cond_12
    :goto_a
    mul-int/2addr v6, v11

    .line 371
    sub-int v6, v6, v18

    .line 372
    .line 373
    div-int/2addr v6, v5

    .line 374
    add-int v6, v6, v19

    .line 375
    .line 376
    shr-int/lit8 v6, v6, 0xf

    .line 377
    .line 378
    if-gez v6, :cond_13

    .line 379
    .line 380
    move v6, v14

    .line 381
    goto :goto_b

    .line 382
    :cond_13
    if-le v6, v15, :cond_14

    .line 383
    .line 384
    move v6, v15

    .line 385
    :cond_14
    :goto_b
    invoke-static {v5, v8, v10, v6}, Landroid/graphics/Color;->argb(IIII)I

    .line 386
    .line 387
    .line 388
    move-result v5

    .line 389
    aput v5, v21, v4

    .line 390
    .line 391
    :goto_c
    add-int/lit8 v4, v4, 0x1

    .line 392
    .line 393
    goto :goto_8

    .line 394
    :cond_15
    const/4 v8, 0x0

    .line 395
    const/4 v11, 0x1

    .line 396
    const/4 v6, 0x0

    .line 397
    move v10, v7

    .line 398
    move-object/from16 v4, v20

    .line 399
    .line 400
    move-object/from16 v5, v21

    .line 401
    .line 402
    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 403
    .line 404
    .line 405
    add-int/lit8 v9, v9, 0x1

    .line 406
    .line 407
    move/from16 v8, v16

    .line 408
    .line 409
    move/from16 v11, v17

    .line 410
    .line 411
    move/from16 v6, v18

    .line 412
    .line 413
    move/from16 v10, v19

    .line 414
    .line 415
    goto/16 :goto_7

    .line 416
    .line 417
    :cond_16
    return-object v4
.end method

.method public final isEmpty()Z
    .locals 6

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDXObject;->c:Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 4
    .line 5
    iget-boolean v0, p0, Lcom/tom_roush/pdfbox/cos/COSStream;->l:Z

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    if-nez v0, :cond_1

    .line 9
    .line 10
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->K2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 11
    .line 12
    const/4 v2, 0x0

    .line 13
    invoke-virtual {p0, v0, v2, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    int-to-long v2, p0

    .line 18
    const-wide/16 v4, 0x0

    .line 19
    .line 20
    cmp-long p0, v2, v4

    .line 21
    .line 22
    if-nez p0, :cond_0

    .line 23
    .line 24
    const/4 p0, 0x1

    .line 25
    return p0

    .line 26
    :cond_0
    return v1

    .line 27
    :cond_1
    const-string p0, "There is an open OutputStream associated with this COSStream. It must be closed before querying the length of this COSStream."

    .line 28
    .line 29
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    return v1
.end method

.method public final j()Lcom/tom_roush/pdfbox/cos/COSArray;
    .locals 1

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDXObject;->c:Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 4
    .line 5
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->Y2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 6
    .line 7
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    instance-of v0, p0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 12
    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    check-cast p0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 16
    .line 17
    return-object p0

    .line 18
    :cond_0
    const/4 p0, 0x0

    .line 19
    return-object p0
.end method

.method public final m()Landroid/graphics/Bitmap;
    .locals 11

    .line 1
    iget v0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;->l:I

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    if-ne v1, v0, :cond_0

    .line 5
    .line 6
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;->j:Ljava/lang/ref/SoftReference;

    .line 7
    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    invoke-virtual {v0}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    check-cast v0, Landroid/graphics/Bitmap;

    .line 15
    .line 16
    if-eqz v0, :cond_0

    .line 17
    .line 18
    goto/16 :goto_6

    .line 19
    .line 20
    :cond_0
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDXObject;->c:Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 21
    .line 22
    iget-object v2, v0, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 23
    .line 24
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 25
    .line 26
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->B4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 27
    .line 28
    invoke-virtual {v2, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->E(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    const/4 v3, 0x0

    .line 33
    if-eqz v2, :cond_1

    .line 34
    .line 35
    new-instance v4, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;

    .line 36
    .line 37
    new-instance v5, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 38
    .line 39
    invoke-direct {v5, v2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;-><init>(Lcom/tom_roush/pdfbox/cos/COSStream;)V

    .line 40
    .line 41
    .line 42
    invoke-direct {v4, v5, v3}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;-><init>(Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;Lcom/tom_roush/pdfbox/pdmodel/PDResources;)V

    .line 43
    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_1
    move-object v4, v3

    .line 47
    :goto_0
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->Y2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 48
    .line 49
    invoke-virtual {v0, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 50
    .line 51
    .line 52
    move-result-object v5

    .line 53
    instance-of v5, v5, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 54
    .line 55
    if-eqz v5, :cond_3

    .line 56
    .line 57
    :cond_2
    move-object v2, v3

    .line 58
    goto :goto_1

    .line 59
    :cond_3
    invoke-virtual {v0, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->E(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 60
    .line 61
    .line 62
    move-result-object v0

    .line 63
    if-eqz v0, :cond_2

    .line 64
    .line 65
    new-instance v2, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;

    .line 66
    .line 67
    new-instance v5, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 68
    .line 69
    invoke-direct {v5, v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;-><init>(Lcom/tom_roush/pdfbox/cos/COSStream;)V

    .line 70
    .line 71
    .line 72
    invoke-direct {v2, v5, v3}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;-><init>(Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;Lcom/tom_roush/pdfbox/pdmodel/PDResources;)V

    .line 73
    .line 74
    .line 75
    :goto_1
    if-eqz v4, :cond_6

    .line 76
    .line 77
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;->j()Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 78
    .line 79
    .line 80
    move-result-object v0

    .line 81
    invoke-static {p0, v1, v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/SampledImageReader;->e(Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;ILcom/tom_roush/pdfbox/cos/COSArray;)Landroid/graphics/Bitmap;

    .line 82
    .line 83
    .line 84
    move-result-object v6

    .line 85
    invoke-static {v4, v1, v3}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/SampledImageReader;->e(Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;ILcom/tom_roush/pdfbox/cos/COSArray;)Landroid/graphics/Bitmap;

    .line 86
    .line 87
    .line 88
    move-result-object v7

    .line 89
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;->v()Z

    .line 90
    .line 91
    .line 92
    move-result v8

    .line 93
    iget-object v0, v4, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDXObject;->c:Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 94
    .line 95
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 96
    .line 97
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->a3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 98
    .line 99
    invoke-virtual {v0, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->M(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    instance-of v2, v0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 104
    .line 105
    if-eqz v2, :cond_4

    .line 106
    .line 107
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 108
    .line 109
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/cos/COSArray;->G()[F

    .line 110
    .line 111
    .line 112
    move-result-object v0

    .line 113
    array-length v2, v0

    .line 114
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;->w()Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 115
    .line 116
    .line 117
    move-result-object v4

    .line 118
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;->h()I

    .line 119
    .line 120
    .line 121
    move-result v4

    .line 122
    if-ge v2, v4, :cond_5

    .line 123
    .line 124
    const-string v0, "PdfBox-Android"

    .line 125
    .line 126
    const-string v2, "Image /Matte entry not long enough for colorspace, skipped"

    .line 127
    .line 128
    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    .line 130
    .line 131
    :cond_4
    :goto_2
    move-object v10, v3

    .line 132
    goto :goto_3

    .line 133
    :cond_5
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;->w()Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 134
    .line 135
    .line 136
    move-result-object v2

    .line 137
    invoke-virtual {v2, v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;->i([F)[F

    .line 138
    .line 139
    .line 140
    move-result-object v3

    .line 141
    goto :goto_2

    .line 142
    :goto_3
    const/4 v9, 0x1

    .line 143
    move-object v5, p0

    .line 144
    invoke-virtual/range {v5 .. v10}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;->i(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;ZZ[F)Landroid/graphics/Bitmap;

    .line 145
    .line 146
    .line 147
    move-result-object p0

    .line 148
    :goto_4
    move-object v0, p0

    .line 149
    goto :goto_5

    .line 150
    :cond_6
    move-object v5, p0

    .line 151
    if-eqz v2, :cond_7

    .line 152
    .line 153
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;->n()Z

    .line 154
    .line 155
    .line 156
    move-result p0

    .line 157
    if-eqz p0, :cond_7

    .line 158
    .line 159
    invoke-virtual {v5}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;->j()Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 160
    .line 161
    .line 162
    move-result-object p0

    .line 163
    invoke-static {v5, v1, p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/SampledImageReader;->e(Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;ILcom/tom_roush/pdfbox/cos/COSArray;)Landroid/graphics/Bitmap;

    .line 164
    .line 165
    .line 166
    move-result-object p0

    .line 167
    invoke-static {v2, v1, v3}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/SampledImageReader;->e(Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;ILcom/tom_roush/pdfbox/cos/COSArray;)Landroid/graphics/Bitmap;

    .line 168
    .line 169
    .line 170
    move-result-object v4

    .line 171
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;->v()Z

    .line 172
    .line 173
    .line 174
    move-result v0

    .line 175
    const/4 v6, 0x0

    .line 176
    const/4 v7, 0x0

    .line 177
    move-object v3, p0

    .line 178
    move-object v2, v5

    .line 179
    move v5, v0

    .line 180
    invoke-virtual/range {v2 .. v7}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;->i(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;ZZ[F)Landroid/graphics/Bitmap;

    .line 181
    .line 182
    .line 183
    move-result-object p0

    .line 184
    move-object v5, v2

    .line 185
    goto :goto_4

    .line 186
    :cond_7
    invoke-virtual {v5}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;->j()Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 187
    .line 188
    .line 189
    move-result-object p0

    .line 190
    invoke-static {v5, v1, p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/SampledImageReader;->e(Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;ILcom/tom_roush/pdfbox/cos/COSArray;)Landroid/graphics/Bitmap;

    .line 191
    .line 192
    .line 193
    move-result-object p0

    .line 194
    goto :goto_4

    .line 195
    :goto_5
    iget p0, v5, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;->l:I

    .line 196
    .line 197
    if-gt v1, p0, :cond_8

    .line 198
    .line 199
    iput v1, v5, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;->l:I

    .line 200
    .line 201
    new-instance p0, Ljava/lang/ref/SoftReference;

    .line 202
    .line 203
    invoke-direct {p0, v0}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    .line 204
    .line 205
    .line 206
    iput-object p0, v5, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;->j:Ljava/lang/ref/SoftReference;

    .line 207
    .line 208
    :cond_8
    :goto_6
    return-object v0
.end method

.method public final n()Z
    .locals 3

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDXObject;->c:Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 4
    .line 5
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->r2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    const/4 v2, 0x0

    .line 9
    invoke-virtual {p0, v0, v2, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->A(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;Z)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public final p()I
    .locals 3

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;->n()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_0
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDXObject;->c:Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 10
    .line 11
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 12
    .line 13
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->T:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 14
    .line 15
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->b0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 16
    .line 17
    const/4 v2, -0x1

    .line 18
    invoke-virtual {p0, v0, v1, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 19
    .line 20
    .line 21
    move-result p0

    .line 22
    return p0
.end method

.method public final r(Lcom/tom_roush/pdfbox/filter/DecodeOptions;)Ljava/io/InputStream;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDXObject;->c:Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/cos/COSStream;->Z(Lcom/tom_roush/pdfbox/filter/DecodeOptions;)Lcom/tom_roush/pdfbox/cos/COSInputStream;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method

.method public final u()Lcom/tom_roush/pdfbox/cos/COSArray;
    .locals 1

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDXObject;->c:Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 4
    .line 5
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->V0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 6
    .line 7
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    instance-of v0, p0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 12
    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    check-cast p0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 16
    .line 17
    return-object p0

    .line 18
    :cond_0
    const/4 p0, 0x0

    .line 19
    return-object p0
.end method

.method public final v()Z
    .locals 3

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDXObject;->c:Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 4
    .line 5
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->w2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    const/4 v2, 0x0

    .line 9
    invoke-virtual {p0, v0, v2, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->A(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;Z)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public final w()Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;->k:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 2
    .line 3
    if-nez v0, :cond_4

    .line 4
    .line 5
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDXObject;->c:Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 6
    .line 7
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 8
    .line 9
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->F0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 10
    .line 11
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->P0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 12
    .line 13
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->M(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    if-nez v1, :cond_0

    .line 18
    .line 19
    if-eqz v2, :cond_0

    .line 20
    .line 21
    invoke-virtual {v0, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->M(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    :cond_0
    const/4 v0, 0x0

    .line 26
    if-eqz v1, :cond_2

    .line 27
    .line 28
    instance-of v2, v1, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 29
    .line 30
    iget-object v3, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;->m:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 31
    .line 32
    if-eqz v2, :cond_1

    .line 33
    .line 34
    if-eqz v3, :cond_1

    .line 35
    .line 36
    iget-object v2, v3, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->j:Lcom/tom_roush/pdfbox/pdmodel/ResourceCache;

    .line 37
    .line 38
    if-eqz v2, :cond_1

    .line 39
    .line 40
    move-object v0, v1

    .line 41
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 42
    .line 43
    check-cast v2, Lcom/tom_roush/pdfbox/pdmodel/DefaultResourceCache;

    .line 44
    .line 45
    invoke-virtual {v2, v0}, Lcom/tom_roush/pdfbox/pdmodel/DefaultResourceCache;->a(Lcom/tom_roush/pdfbox/cos/COSObject;)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    iput-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;->k:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 50
    .line 51
    if-eqz v2, :cond_1

    .line 52
    .line 53
    return-object v2

    .line 54
    :cond_1
    const/4 v2, 0x0

    .line 55
    invoke-static {v1, v3, v2}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;->a(Lcom/tom_roush/pdfbox/cos/COSBase;Lcom/tom_roush/pdfbox/pdmodel/PDResources;Z)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 56
    .line 57
    .line 58
    move-result-object v1

    .line 59
    iput-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;->k:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 60
    .line 61
    if-eqz v0, :cond_4

    .line 62
    .line 63
    iget-object v2, v3, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->j:Lcom/tom_roush/pdfbox/pdmodel/ResourceCache;

    .line 64
    .line 65
    check-cast v2, Lcom/tom_roush/pdfbox/pdmodel/DefaultResourceCache;

    .line 66
    .line 67
    iget-object v2, v2, Lcom/tom_roush/pdfbox/pdmodel/DefaultResourceCache;->b:Ljava/util/HashMap;

    .line 68
    .line 69
    new-instance v3, Ljava/lang/ref/SoftReference;

    .line 70
    .line 71
    invoke-direct {v3, v1}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    .line 72
    .line 73
    .line 74
    invoke-virtual {v2, v0, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    goto :goto_0

    .line 78
    :cond_2
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;->n()Z

    .line 79
    .line 80
    .line 81
    move-result p0

    .line 82
    if-eqz p0, :cond_3

    .line 83
    .line 84
    sget-object p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceGray;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceGray;

    .line 85
    .line 86
    return-object p0

    .line 87
    :cond_3
    const-string p0, "could not determine color space"

    .line 88
    .line 89
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 90
    .line 91
    .line 92
    return-object v0

    .line 93
    :cond_4
    :goto_0
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImageXObject;->k:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 94
    .line 95
    return-object p0
.end method

.method public final x()Ljava/io/InputStream;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDXObject;->c:Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->a()Lcom/tom_roush/pdfbox/cos/COSInputStream;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final y()Ljava/lang/String;
    .locals 2

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDXObject;->c:Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c()Ljava/util/List;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    const-string v0, "png"

    .line 8
    .line 9
    if-nez p0, :cond_0

    .line 10
    .line 11
    return-object v0

    .line 12
    :cond_0
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->T0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 13
    .line 14
    invoke-interface {p0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    if-eqz v1, :cond_1

    .line 19
    .line 20
    const-string p0, "jpg"

    .line 21
    .line 22
    return-object p0

    .line 23
    :cond_1
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->A2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 24
    .line 25
    invoke-interface {p0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    move-result v1

    .line 29
    if-eqz v1, :cond_2

    .line 30
    .line 31
    const-string p0, "jpx"

    .line 32
    .line 33
    return-object p0

    .line 34
    :cond_2
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->o0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 35
    .line 36
    invoke-interface {p0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    if-eqz v1, :cond_3

    .line 41
    .line 42
    const-string p0, "tiff"

    .line 43
    .line 44
    return-object p0

    .line 45
    :cond_3
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->I1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 46
    .line 47
    invoke-interface {p0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    move-result v1

    .line 51
    if-nez v1, :cond_6

    .line 52
    .line 53
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->U2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 54
    .line 55
    invoke-interface {p0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 56
    .line 57
    .line 58
    move-result v1

    .line 59
    if-nez v1, :cond_6

    .line 60
    .line 61
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->p4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 62
    .line 63
    invoke-interface {p0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 64
    .line 65
    .line 66
    move-result v1

    .line 67
    if-eqz v1, :cond_4

    .line 68
    .line 69
    goto :goto_0

    .line 70
    :cond_4
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->z2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 71
    .line 72
    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 73
    .line 74
    .line 75
    move-result v0

    .line 76
    if-eqz v0, :cond_5

    .line 77
    .line 78
    const-string p0, "jb2"

    .line 79
    .line 80
    return-object p0

    .line 81
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    .line 82
    .line 83
    const-string v1, "getSuffix() returns null, filters: "

    .line 84
    .line 85
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 89
    .line 90
    .line 91
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object p0

    .line 95
    const-string v0, "PdfBox-Android"

    .line 96
    .line 97
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    .line 99
    .line 100
    const/4 p0, 0x0

    .line 101
    return-object p0

    .line 102
    :cond_6
    :goto_0
    return-object v0
.end method
