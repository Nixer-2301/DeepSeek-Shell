.class abstract Lcom/tom_roush/pdfbox/pdmodel/graphics/image/SampledImageReader;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# direct methods
.method public static a(Ljava/io/InputStream;III)Landroid/graphics/Bitmap;
    .locals 7

    .line 1
    invoke-static {p0}, Lcom/tom_roush/pdfbox/io/IOUtils;->e(Ljava/io/InputStream;)[B

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    array-length v0, p0

    .line 6
    div-int/2addr v0, p2

    .line 7
    div-int/2addr v0, p1

    .line 8
    const/4 v1, 0x1

    .line 9
    if-ne p2, v1, :cond_1

    .line 10
    .line 11
    mul-int p2, p1, v0

    .line 12
    .line 13
    mul-int/lit8 v2, p2, 0x4

    .line 14
    .line 15
    new-array v2, v2, [B

    .line 16
    .line 17
    sub-int/2addr p2, v1

    .line 18
    :goto_0
    if-ltz p2, :cond_0

    .line 19
    .line 20
    mul-int/lit8 v3, p2, 0x4

    .line 21
    .line 22
    add-int/lit8 v4, v3, 0x3

    .line 23
    .line 24
    aget-byte v5, p0, p2

    .line 25
    .line 26
    aput-byte v5, v2, v4

    .line 27
    .line 28
    aget-byte v4, p0, p2

    .line 29
    .line 30
    aput-byte v4, v2, v3

    .line 31
    .line 32
    add-int/lit8 v4, v3, 0x1

    .line 33
    .line 34
    aget-byte v5, p0, p2

    .line 35
    .line 36
    aput-byte v5, v2, v4

    .line 37
    .line 38
    add-int/lit8 v3, v3, 0x2

    .line 39
    .line 40
    aget-byte v4, p0, p2

    .line 41
    .line 42
    aput-byte v4, v2, v3

    .line 43
    .line 44
    add-int/lit8 p2, p2, -0x1

    .line 45
    .line 46
    goto :goto_0

    .line 47
    :cond_0
    move-object p0, v2

    .line 48
    goto :goto_2

    .line 49
    :cond_1
    const/4 v2, 0x3

    .line 50
    if-ne p2, v2, :cond_2

    .line 51
    .line 52
    mul-int p2, p1, v0

    .line 53
    .line 54
    mul-int/lit8 v2, p2, 0x4

    .line 55
    .line 56
    new-array v2, v2, [B

    .line 57
    .line 58
    sub-int/2addr p2, v1

    .line 59
    :goto_1
    if-ltz p2, :cond_0

    .line 60
    .line 61
    mul-int/lit8 v3, p2, 0x4

    .line 62
    .line 63
    mul-int/lit8 v4, p2, 0x3

    .line 64
    .line 65
    add-int/lit8 v5, v3, 0x3

    .line 66
    .line 67
    const/4 v6, -0x1

    .line 68
    aput-byte v6, v2, v5

    .line 69
    .line 70
    aget-byte v5, p0, v4

    .line 71
    .line 72
    aput-byte v5, v2, v3

    .line 73
    .line 74
    add-int/lit8 v5, v3, 0x1

    .line 75
    .line 76
    add-int/lit8 v6, v4, 0x1

    .line 77
    .line 78
    aget-byte v6, p0, v6

    .line 79
    .line 80
    aput-byte v6, v2, v5

    .line 81
    .line 82
    add-int/lit8 v3, v3, 0x2

    .line 83
    .line 84
    add-int/lit8 v4, v4, 0x2

    .line 85
    .line 86
    aget-byte v4, p0, v4

    .line 87
    .line 88
    aput-byte v4, v2, v3

    .line 89
    .line 90
    add-int/lit8 p2, p2, -0x1

    .line 91
    .line 92
    goto :goto_1

    .line 93
    :cond_2
    :goto_2
    sget-object p2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 94
    .line 95
    invoke-static {p1, v0, p2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    .line 96
    .line 97
    .line 98
    move-result-object p2

    .line 99
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 100
    .line 101
    .line 102
    move-result-object p0

    .line 103
    invoke-virtual {p2, p0}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    .line 104
    .line 105
    .line 106
    if-le p3, v1, :cond_3

    .line 107
    .line 108
    div-int/2addr p1, p3

    .line 109
    div-int/2addr v0, p3

    .line 110
    invoke-static {p2, p1, v0, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    .line 111
    .line 112
    .line 113
    move-result-object p0

    .line 114
    return-object p0

    .line 115
    :cond_3
    return-object p2
.end method

.method public static b(Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;Landroid/graphics/Rect;III)Landroid/graphics/Bitmap;
    .locals 20

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    move/from16 v1, p4

    .line 4
    .line 5
    invoke-interface/range {p0 .. p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;->w()Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 6
    .line 7
    .line 8
    move-result-object v2

    .line 9
    invoke-static/range {p0 .. p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/SampledImageReader;->d(Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;)[F

    .line 10
    .line 11
    .line 12
    move-result-object v3

    .line 13
    sget-object v4, Landroid/graphics/Bitmap$Config;->ALPHA_8:Landroid/graphics/Bitmap$Config;

    .line 14
    .line 15
    move/from16 v5, p3

    .line 16
    .line 17
    invoke-static {v5, v1, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    .line 18
    .line 19
    .line 20
    move-result-object v4

    .line 21
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getRowBytes()I

    .line 22
    .line 23
    .line 24
    move-result v6

    .line 25
    mul-int/2addr v6, v1

    .line 26
    invoke-static {v6}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    .line 27
    .line 28
    .line 29
    move-result-object v6

    .line 30
    invoke-virtual {v4, v6}, Landroid/graphics/Bitmap;->copyPixelsToBuffer(Ljava/nio/Buffer;)V

    .line 31
    .line 32
    .line 33
    new-instance v7, Lcom/tom_roush/pdfbox/filter/DecodeOptions;

    .line 34
    .line 35
    invoke-direct {v7}, Lcom/tom_roush/pdfbox/filter/DecodeOptions;-><init>()V

    .line 36
    .line 37
    .line 38
    move-object/from16 v8, p0

    .line 39
    .line 40
    :try_start_0
    invoke-interface {v8, v7}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;->r(Lcom/tom_roush/pdfbox/filter/DecodeOptions;)Ljava/io/InputStream;

    .line 41
    .line 42
    .line 43
    move-result-object v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 44
    :try_start_1
    iget-boolean v7, v7, Lcom/tom_roush/pdfbox/filter/DecodeOptions;->a:Z

    .line 45
    .line 46
    const/4 v10, 0x0

    .line 47
    const/4 v11, 0x1

    .line 48
    if-eqz v7, :cond_0

    .line 49
    .line 50
    move v7, v1

    .line 51
    move v1, v5

    .line 52
    move v8, v10

    .line 53
    move v12, v8

    .line 54
    move v0, v11

    .line 55
    goto :goto_0

    .line 56
    :cond_0
    invoke-interface {v8}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;->d()I

    .line 57
    .line 58
    .line 59
    move-result v1

    .line 60
    iget v5, v0, Landroid/graphics/Rect;->left:I

    .line 61
    .line 62
    iget v7, v0, Landroid/graphics/Rect;->top:I

    .line 63
    .line 64
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    .line 65
    .line 66
    .line 67
    move-result v8

    .line 68
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    .line 69
    .line 70
    .line 71
    move-result v0

    .line 72
    move v12, v8

    .line 73
    move v8, v5

    .line 74
    move v5, v12

    .line 75
    move v12, v7

    .line 76
    move v7, v0

    .line 77
    move/from16 v0, p2

    .line 78
    .line 79
    :goto_0
    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->array()[B

    .line 80
    .line 81
    .line 82
    move-result-object v13

    .line 83
    if-ne v0, v11, :cond_1

    .line 84
    .line 85
    move v14, v11

    .line 86
    goto :goto_1

    .line 87
    :cond_1
    move v14, v10

    .line 88
    :goto_1
    add-int/lit8 v1, v1, 0x7

    .line 89
    .line 90
    div-int/lit8 v1, v1, 0x8

    .line 91
    .line 92
    aget v15, v3, v10

    .line 93
    .line 94
    aget v3, v3, v11

    .line 95
    .line 96
    cmpg-float v3, v15, v3

    .line 97
    .line 98
    if-gez v3, :cond_2

    .line 99
    .line 100
    move v3, v10

    .line 101
    goto :goto_2

    .line 102
    :cond_2
    const/4 v3, -0x1

    .line 103
    :goto_2
    add-int/2addr v5, v8

    .line 104
    new-array v15, v1, [B

    .line 105
    .line 106
    move/from16 v16, v10

    .line 107
    .line 108
    const/16 p0, -0x1

    .line 109
    .line 110
    :goto_3
    add-int v11, v12, v7

    .line 111
    .line 112
    if-ge v10, v11, :cond_9

    .line 113
    .line 114
    move/from16 p1, v7

    .line 115
    .line 116
    move/from16 p2, v8

    .line 117
    .line 118
    invoke-static {v9, v15}, Lcom/tom_roush/pdfbox/io/IOUtils;->d(Ljava/io/InputStream;[B)J

    .line 119
    .line 120
    .line 121
    move-result-wide v7

    .line 122
    long-to-int v7, v7

    .line 123
    if-lt v10, v12, :cond_7

    .line 124
    .line 125
    rem-int v8, v10, v0

    .line 126
    .line 127
    if-nez v8, :cond_7

    .line 128
    .line 129
    div-int/lit8 v8, p2, 0x8

    .line 130
    .line 131
    move/from16 v11, p2

    .line 132
    .line 133
    :goto_4
    if-ge v8, v1, :cond_7

    .line 134
    .line 135
    if-ge v8, v7, :cond_7

    .line 136
    .line 137
    aget-byte v17, v15, v8

    .line 138
    .line 139
    xor-int v17, v17, v3

    .line 140
    .line 141
    and-int/lit8 v18, v11, 0x7

    .line 142
    .line 143
    add-int/lit8 v19, v18, 0x18

    .line 144
    .line 145
    shl-int v17, v17, v19

    .line 146
    .line 147
    move/from16 v19, v0

    .line 148
    .line 149
    rsub-int/lit8 v0, v18, 0x8

    .line 150
    .line 151
    move/from16 p3, v3

    .line 152
    .line 153
    sub-int v3, v5, v11

    .line 154
    .line 155
    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    .line 156
    .line 157
    .line 158
    move-result v0

    .line 159
    :goto_5
    if-lez v0, :cond_6

    .line 160
    .line 161
    if-nez v14, :cond_3

    .line 162
    .line 163
    rem-int v3, v11, v19

    .line 164
    .line 165
    if-nez v3, :cond_5

    .line 166
    .line 167
    goto :goto_6

    .line 168
    :catchall_0
    move-exception v0

    .line 169
    goto :goto_8

    .line 170
    :cond_3
    :goto_6
    if-gez v17, :cond_4

    .line 171
    .line 172
    aput-byte p0, v13, v16

    .line 173
    .line 174
    :cond_4
    add-int/lit8 v16, v16, 0x1

    .line 175
    .line 176
    :cond_5
    shl-int/lit8 v17, v17, 0x1

    .line 177
    .line 178
    add-int/lit8 v11, v11, 0x1

    .line 179
    .line 180
    add-int/lit8 v0, v0, -0x1

    .line 181
    .line 182
    goto :goto_5

    .line 183
    :cond_6
    add-int/lit8 v8, v8, 0x1

    .line 184
    .line 185
    move/from16 v3, p3

    .line 186
    .line 187
    move/from16 v0, v19

    .line 188
    .line 189
    goto :goto_4

    .line 190
    :cond_7
    move/from16 v19, v0

    .line 191
    .line 192
    move/from16 p3, v3

    .line 193
    .line 194
    if-eq v7, v1, :cond_8

    .line 195
    .line 196
    const-string v0, "PdfBox-Android"

    .line 197
    .line 198
    const-string v1, "premature EOF, image will be incomplete"

    .line 199
    .line 200
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 201
    .line 202
    .line 203
    goto :goto_7

    .line 204
    :cond_8
    add-int/lit8 v10, v10, 0x1

    .line 205
    .line 206
    move/from16 v7, p1

    .line 207
    .line 208
    move/from16 v8, p2

    .line 209
    .line 210
    move/from16 v3, p3

    .line 211
    .line 212
    move/from16 v0, v19

    .line 213
    .line 214
    goto :goto_3

    .line 215
    :cond_9
    :goto_7
    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 216
    .line 217
    .line 218
    invoke-virtual {v4, v6}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    .line 219
    .line 220
    .line 221
    invoke-virtual {v2, v4}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;->j(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 222
    .line 223
    .line 224
    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 225
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V

    .line 226
    .line 227
    .line 228
    return-object v0

    .line 229
    :catchall_1
    move-exception v0

    .line 230
    const/4 v9, 0x0

    .line 231
    :goto_8
    if-eqz v9, :cond_a

    .line 232
    .line 233
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V

    .line 234
    .line 235
    .line 236
    :cond_a
    throw v0
.end method

.method public static c(Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;Landroid/graphics/Rect;III)Landroid/graphics/Bitmap;
    .locals 7

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/filter/DecodeOptions;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/tom_roush/pdfbox/filter/DecodeOptions;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-interface {p0, v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;->r(Lcom/tom_roush/pdfbox/filter/DecodeOptions;)Ljava/io/InputStream;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    :try_start_0
    iget-boolean v0, v0, Lcom/tom_roush/pdfbox/filter/DecodeOptions;->a:Z

    .line 11
    .line 12
    const/4 v2, 0x1

    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    const/4 p1, 0x0

    .line 16
    move v4, p1

    .line 17
    move v3, p3

    .line 18
    move v5, v3

    .line 19
    move p2, p4

    .line 20
    move v0, v2

    .line 21
    goto :goto_0

    .line 22
    :cond_0
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;->d()I

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    iget v3, p1, Landroid/graphics/Rect;->left:I

    .line 27
    .line 28
    iget v4, p1, Landroid/graphics/Rect;->top:I

    .line 29
    .line 30
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    .line 31
    .line 32
    .line 33
    move-result v5

    .line 34
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    .line 35
    .line 36
    .line 37
    move-result p1

    .line 38
    move v6, p2

    .line 39
    move p2, p1

    .line 40
    move p1, v3

    .line 41
    move v3, v0

    .line 42
    move v0, v6

    .line 43
    :goto_0
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;->w()Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;->h()I

    .line 48
    .line 49
    .line 50
    move-result p0

    .line 51
    if-nez p1, :cond_1

    .line 52
    .line 53
    if-nez v4, :cond_1

    .line 54
    .line 55
    if-ne v5, p3, :cond_1

    .line 56
    .line 57
    if-ne p2, p4, :cond_1

    .line 58
    .line 59
    invoke-static {v1, v3, p0, v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/SampledImageReader;->a(Ljava/io/InputStream;III)Landroid/graphics/Bitmap;

    .line 60
    .line 61
    .line 62
    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 63
    invoke-static {v1}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 64
    .line 65
    .line 66
    return-object p0

    .line 67
    :catchall_0
    move-exception p0

    .line 68
    goto :goto_1

    .line 69
    :cond_1
    :try_start_1
    invoke-static {v1, v3, p0, v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/SampledImageReader;->a(Ljava/io/InputStream;III)Landroid/graphics/Bitmap;

    .line 70
    .line 71
    .line 72
    move-result-object p0

    .line 73
    if-le v0, v2, :cond_2

    .line 74
    .line 75
    div-int/2addr p1, v0

    .line 76
    div-int/2addr v4, v0

    .line 77
    :cond_2
    invoke-static {p0, p1, v4, p3, p4}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    .line 78
    .line 79
    .line 80
    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 81
    invoke-static {v1}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 82
    .line 83
    .line 84
    return-object p0

    .line 85
    :goto_1
    invoke-static {v1}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 86
    .line 87
    .line 88
    throw p0
.end method

.method public static d(Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;)[F
    .locals 11

    .line 1
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;->u()Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz v0, :cond_2

    .line 6
    .line 7
    iget-object v1, v0, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 8
    .line 9
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;->w()Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 10
    .line 11
    .line 12
    move-result-object v2

    .line 13
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;->h()I

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 18
    .line 19
    .line 20
    move-result v3

    .line 21
    const/4 v4, 0x2

    .line 22
    mul-int/2addr v2, v4

    .line 23
    if-eq v3, v2, :cond_1

    .line 24
    .line 25
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;->n()Z

    .line 26
    .line 27
    .line 28
    move-result v2

    .line 29
    const-string v3, "decode array "

    .line 30
    .line 31
    const-string v5, "PdfBox-Android"

    .line 32
    .line 33
    if-eqz v2, :cond_0

    .line 34
    .line 35
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 36
    .line 37
    .line 38
    move-result v1

    .line 39
    if-lt v1, v4, :cond_0

    .line 40
    .line 41
    const/4 v1, 0x0

    .line 42
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/cos/COSArray;->z(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 43
    .line 44
    .line 45
    move-result-object v2

    .line 46
    instance-of v2, v2, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 47
    .line 48
    if-eqz v2, :cond_0

    .line 49
    .line 50
    const/4 v2, 0x1

    .line 51
    invoke-virtual {v0, v2}, Lcom/tom_roush/pdfbox/cos/COSArray;->z(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 52
    .line 53
    .line 54
    move-result-object v6

    .line 55
    instance-of v6, v6, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 56
    .line 57
    if-eqz v6, :cond_0

    .line 58
    .line 59
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/cos/COSArray;->z(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 60
    .line 61
    .line 62
    move-result-object v6

    .line 63
    check-cast v6, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 64
    .line 65
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 66
    .line 67
    .line 68
    move-result v6

    .line 69
    invoke-virtual {v0, v2}, Lcom/tom_roush/pdfbox/cos/COSArray;->z(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 70
    .line 71
    .line 72
    move-result-object v7

    .line 73
    check-cast v7, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 74
    .line 75
    invoke-virtual {v7}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 76
    .line 77
    .line 78
    move-result v7

    .line 79
    const/4 v8, 0x0

    .line 80
    cmpl-float v9, v6, v8

    .line 81
    .line 82
    if-ltz v9, :cond_0

    .line 83
    .line 84
    const/high16 v9, 0x3f800000    # 1.0f

    .line 85
    .line 86
    cmpg-float v10, v6, v9

    .line 87
    .line 88
    if-gtz v10, :cond_0

    .line 89
    .line 90
    cmpl-float v8, v7, v8

    .line 91
    .line 92
    if-ltz v8, :cond_0

    .line 93
    .line 94
    cmpg-float v8, v7, v9

    .line 95
    .line 96
    if-gtz v8, :cond_0

    .line 97
    .line 98
    new-instance p0, Ljava/lang/StringBuilder;

    .line 99
    .line 100
    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 101
    .line 102
    .line 103
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 104
    .line 105
    .line 106
    const-string v0, " not compatible with color space, using the first two entries"

    .line 107
    .line 108
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 109
    .line 110
    .line 111
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 112
    .line 113
    .line 114
    move-result-object p0

    .line 115
    invoke-static {v5, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    .line 117
    .line 118
    new-array p0, v4, [F

    .line 119
    .line 120
    aput v6, p0, v1

    .line 121
    .line 122
    aput v7, p0, v2

    .line 123
    .line 124
    return-object p0

    .line 125
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    .line 126
    .line 127
    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 128
    .line 129
    .line 130
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 131
    .line 132
    .line 133
    const-string v0, " not compatible with color space, using default"

    .line 134
    .line 135
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 136
    .line 137
    .line 138
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 139
    .line 140
    .line 141
    move-result-object v0

    .line 142
    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    .line 144
    .line 145
    goto :goto_0

    .line 146
    :cond_1
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/cos/COSArray;->G()[F

    .line 147
    .line 148
    .line 149
    move-result-object v0

    .line 150
    goto :goto_1

    .line 151
    :cond_2
    :goto_0
    const/4 v0, 0x0

    .line 152
    :goto_1
    if-nez v0, :cond_3

    .line 153
    .line 154
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;->w()Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 155
    .line 156
    .line 157
    move-result-object v0

    .line 158
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;->p()I

    .line 159
    .line 160
    .line 161
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;->c()[F

    .line 162
    .line 163
    .line 164
    move-result-object p0

    .line 165
    return-object p0

    .line 166
    :cond_3
    return-object v0
.end method

.method public static e(Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;ILcom/tom_roush/pdfbox/cos/COSArray;)Landroid/graphics/Bitmap;
    .locals 9

    .line 1
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;->isEmpty()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-nez v0, :cond_4

    .line 7
    .line 8
    new-instance v0, Landroid/graphics/Rect;

    .line 9
    .line 10
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;->d()I

    .line 11
    .line 12
    .line 13
    move-result v2

    .line 14
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;->b()I

    .line 15
    .line 16
    .line 17
    move-result v3

    .line 18
    const/4 v4, 0x0

    .line 19
    invoke-direct {v0, v4, v4, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 20
    .line 21
    .line 22
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;->w()Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;->h()I

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    .line 31
    .line 32
    .line 33
    move-result v3

    .line 34
    div-int/2addr v3, p1

    .line 35
    int-to-double v3, v3

    .line 36
    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    .line 37
    .line 38
    .line 39
    move-result-wide v3

    .line 40
    double-to-int v3, v3

    .line 41
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    .line 42
    .line 43
    .line 44
    move-result v4

    .line 45
    div-int/2addr v4, p1

    .line 46
    int-to-double v4, v4

    .line 47
    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    .line 48
    .line 49
    .line 50
    move-result-wide v4

    .line 51
    double-to-int v4, v4

    .line 52
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;->p()I

    .line 53
    .line 54
    .line 55
    move-result v5

    .line 56
    if-lez v3, :cond_3

    .line 57
    .line 58
    if-lez v4, :cond_3

    .line 59
    .line 60
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;->d()I

    .line 61
    .line 62
    .line 63
    move-result v6

    .line 64
    if-lez v6, :cond_3

    .line 65
    .line 66
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;->b()I

    .line 67
    .line 68
    .line 69
    move-result v6

    .line 70
    if-lez v6, :cond_3

    .line 71
    .line 72
    const/4 v1, 0x1

    .line 73
    if-ne v5, v1, :cond_0

    .line 74
    .line 75
    if-nez p2, :cond_0

    .line 76
    .line 77
    if-ne v2, v1, :cond_0

    .line 78
    .line 79
    :try_start_0
    invoke-static {p0, v0, p1, v3, v4}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/SampledImageReader;->b(Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;Landroid/graphics/Rect;III)Landroid/graphics/Bitmap;

    .line 80
    .line 81
    .line 82
    move-result-object p0

    .line 83
    return-object p0

    .line 84
    :cond_0
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;->w()Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 85
    .line 86
    .line 87
    move-result-object v2

    .line 88
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;->c()[F

    .line 89
    .line 90
    .line 91
    move-result-object v2

    .line 92
    invoke-static {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/SampledImageReader;->d(Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;)[F

    .line 93
    .line 94
    .line 95
    move-result-object v6

    .line 96
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;->y()Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object v7

    .line 100
    if-eqz v7, :cond_1

    .line 101
    .line 102
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;->y()Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object v7

    .line 106
    const-string v8, "jpg"

    .line 107
    .line 108
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 109
    .line 110
    .line 111
    move-result v7

    .line 112
    if-eqz v7, :cond_1

    .line 113
    .line 114
    if-ne p1, v1, :cond_1

    .line 115
    .line 116
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;->x()Ljava/io/InputStream;

    .line 117
    .line 118
    .line 119
    move-result-object p0

    .line 120
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    .line 121
    .line 122
    .line 123
    move-result-object p0

    .line 124
    return-object p0

    .line 125
    :cond_1
    const/16 v1, 0x8

    .line 126
    .line 127
    if-ne v5, v1, :cond_2

    .line 128
    .line 129
    if-nez p2, :cond_2

    .line 130
    .line 131
    invoke-static {v6, v2}, Ljava/util/Arrays;->equals([F[F)Z

    .line 132
    .line 133
    .line 134
    move-result p2

    .line 135
    if-eqz p2, :cond_2

    .line 136
    .line 137
    invoke-static {p0, v0, p1, v3, v4}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/SampledImageReader;->c(Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;Landroid/graphics/Rect;III)Landroid/graphics/Bitmap;

    .line 138
    .line 139
    .line 140
    move-result-object p0

    .line 141
    return-object p0

    .line 142
    :cond_2
    const-string p2, "PdfBox-Android"

    .line 143
    .line 144
    const-string v1, "Trying to create other-bit image not supported"

    .line 145
    .line 146
    invoke-static {p2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    .line 148
    .line 149
    invoke-static {p0, v0, p1, v3, v4}, Lcom/tom_roush/pdfbox/pdmodel/graphics/image/SampledImageReader;->c(Lcom/tom_roush/pdfbox/pdmodel/graphics/image/PDImage;Landroid/graphics/Rect;III)Landroid/graphics/Bitmap;

    .line 150
    .line 151
    .line 152
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NegativeArraySizeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 153
    return-object p0

    .line 154
    :catch_0
    move-exception p0

    .line 155
    new-instance p1, Ljava/io/IOException;

    .line 156
    .line 157
    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    .line 158
    .line 159
    .line 160
    throw p1

    .line 161
    :cond_3
    const-string p0, "image width and height must be positive"

    .line 162
    .line 163
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 164
    .line 165
    .line 166
    return-object v1

    .line 167
    :cond_4
    const-string p0, "Image stream is empty"

    .line 168
    .line 169
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 170
    .line 171
    .line 172
    return-object v1
.end method
