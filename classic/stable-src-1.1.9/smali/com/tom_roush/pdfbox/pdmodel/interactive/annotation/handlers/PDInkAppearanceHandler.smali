.class public Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDInkAppearanceHandler;
.super Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final a()V
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->a:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;

    .line 4
    .line 5
    check-cast v1, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;

    .line 6
    .line 7
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->e0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 11
    .line 12
    invoke-virtual {v1, v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->h(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 13
    .line 14
    .line 15
    move-result-object v2

    .line 16
    if-eqz v2, :cond_9

    .line 17
    .line 18
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;->a()[F

    .line 19
    .line 20
    .line 21
    move-result-object v3

    .line 22
    array-length v3, v3

    .line 23
    if-nez v3, :cond_0

    .line 24
    .line 25
    goto/16 :goto_8

    .line 26
    .line 27
    :cond_0
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->s()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;

    .line 28
    .line 29
    .line 30
    move-result-object v3

    .line 31
    invoke-static {v1, v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->a(Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;)Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;

    .line 32
    .line 33
    .line 34
    move-result-object v3

    .line 35
    iget v4, v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 36
    .line 37
    const/4 v5, 0x0

    .line 38
    invoke-static {v4, v5}, Ljava/lang/Float;->compare(FF)I

    .line 39
    .line 40
    .line 41
    move-result v4

    .line 42
    if-nez v4, :cond_1

    .line 43
    .line 44
    goto/16 :goto_8

    .line 45
    .line 46
    :cond_1
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->A()[[F

    .line 47
    .line 48
    .line 49
    move-result-object v4

    .line 50
    array-length v5, v4

    .line 51
    const/4 v6, 0x1

    .line 52
    const v7, 0x7f7fffff    # Float.MAX_VALUE

    .line 53
    .line 54
    .line 55
    move v9, v7

    .line 56
    move v10, v9

    .line 57
    const/4 v11, 0x0

    .line 58
    move v7, v6

    .line 59
    :goto_0
    if-ge v11, v5, :cond_3

    .line 60
    .line 61
    aget-object v12, v4, v11

    .line 62
    .line 63
    array-length v13, v12

    .line 64
    div-int/lit8 v13, v13, 0x2

    .line 65
    .line 66
    const/4 v14, 0x0

    .line 67
    :goto_1
    if-ge v14, v13, :cond_2

    .line 68
    .line 69
    mul-int/lit8 v15, v14, 0x2

    .line 70
    .line 71
    aget v8, v12, v15

    .line 72
    .line 73
    add-int/lit8 v15, v15, 0x1

    .line 74
    .line 75
    aget v15, v12, v15

    .line 76
    .line 77
    invoke-static {v9, v8}, Ljava/lang/Math;->min(FF)F

    .line 78
    .line 79
    .line 80
    move-result v9

    .line 81
    invoke-static {v10, v15}, Ljava/lang/Math;->min(FF)F

    .line 82
    .line 83
    .line 84
    move-result v10

    .line 85
    invoke-static {v6, v8}, Ljava/lang/Math;->max(FF)F

    .line 86
    .line 87
    .line 88
    move-result v6

    .line 89
    invoke-static {v7, v15}, Ljava/lang/Math;->max(FF)F

    .line 90
    .line 91
    .line 92
    move-result v7

    .line 93
    add-int/lit8 v14, v14, 0x1

    .line 94
    .line 95
    goto :goto_1

    .line 96
    :cond_2
    add-int/lit8 v11, v11, 0x1

    .line 97
    .line 98
    goto :goto_0

    .line 99
    :cond_3
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->k()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 100
    .line 101
    .line 102
    move-result-object v4

    .line 103
    if-nez v4, :cond_4

    .line 104
    .line 105
    goto/16 :goto_8

    .line 106
    .line 107
    :cond_4
    iget v5, v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 108
    .line 109
    const/high16 v8, 0x40000000    # 2.0f

    .line 110
    .line 111
    mul-float/2addr v5, v8

    .line 112
    sub-float/2addr v9, v5

    .line 113
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 114
    .line 115
    .line 116
    move-result v5

    .line 117
    invoke-static {v9, v5}, Ljava/lang/Math;->min(FF)F

    .line 118
    .line 119
    .line 120
    move-result v5

    .line 121
    invoke-virtual {v4, v5}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->k(F)V

    .line 122
    .line 123
    .line 124
    iget v5, v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 125
    .line 126
    mul-float/2addr v5, v8

    .line 127
    sub-float/2addr v10, v5

    .line 128
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 129
    .line 130
    .line 131
    move-result v5

    .line 132
    invoke-static {v10, v5}, Ljava/lang/Math;->min(FF)F

    .line 133
    .line 134
    .line 135
    move-result v5

    .line 136
    invoke-virtual {v4, v5}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->l(F)V

    .line 137
    .line 138
    .line 139
    iget v5, v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 140
    .line 141
    mul-float/2addr v5, v8

    .line 142
    add-float/2addr v5, v6

    .line 143
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->h()F

    .line 144
    .line 145
    .line 146
    move-result v6

    .line 147
    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    .line 148
    .line 149
    .line 150
    move-result v5

    .line 151
    invoke-virtual {v4, v5}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->o(F)V

    .line 152
    .line 153
    .line 154
    iget v5, v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 155
    .line 156
    mul-float/2addr v5, v8

    .line 157
    add-float/2addr v5, v7

    .line 158
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    .line 159
    .line 160
    .line 161
    move-result v6

    .line 162
    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    .line 163
    .line 164
    .line 165
    move-result v5

    .line 166
    invoke-virtual {v4, v5}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->q(F)V

    .line 167
    .line 168
    .line 169
    invoke-virtual {v1, v4}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->o(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V

    .line 170
    .line 171
    .line 172
    const/4 v4, 0x0

    .line 173
    const/4 v5, 0x0

    .line 174
    :try_start_0
    invoke-virtual {v0, v5}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->i(Z)Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;

    .line 175
    .line 176
    .line 177
    move-result-object v4

    .line 178
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->t()F

    .line 179
    .line 180
    .line 181
    move-result v0

    .line 182
    invoke-static {v4, v0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->l(Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;F)V

    .line 183
    .line 184
    .line 185
    invoke-virtual {v4, v2}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->R(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;)V

    .line 186
    .line 187
    .line 188
    iget-object v0, v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->a:[F

    .line 189
    .line 190
    if-eqz v0, :cond_5

    .line 191
    .line 192
    invoke-virtual {v4, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->K([F)V

    .line 193
    .line 194
    .line 195
    goto :goto_2

    .line 196
    :catchall_0
    move-exception v0

    .line 197
    goto :goto_7

    .line 198
    :catch_0
    move-exception v0

    .line 199
    goto :goto_6

    .line 200
    :cond_5
    :goto_2
    iget v0, v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 201
    .line 202
    invoke-virtual {v4, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->M(F)V

    .line 203
    .line 204
    .line 205
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->A()[[F

    .line 206
    .line 207
    .line 208
    move-result-object v0

    .line 209
    array-length v1, v0

    .line 210
    move v2, v5

    .line 211
    :goto_3
    if-ge v2, v1, :cond_8

    .line 212
    .line 213
    aget-object v3, v0, v2

    .line 214
    .line 215
    array-length v6, v3

    .line 216
    div-int/lit8 v6, v6, 0x2

    .line 217
    .line 218
    move v7, v5

    .line 219
    :goto_4
    if-ge v7, v6, :cond_7

    .line 220
    .line 221
    mul-int/lit8 v8, v7, 0x2

    .line 222
    .line 223
    aget v9, v3, v8

    .line 224
    .line 225
    add-int/lit8 v8, v8, 0x1

    .line 226
    .line 227
    aget v8, v3, v8

    .line 228
    .line 229
    if-nez v7, :cond_6

    .line 230
    .line 231
    invoke-virtual {v4, v9, v8}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->n(FF)V

    .line 232
    .line 233
    .line 234
    goto :goto_5

    .line 235
    :cond_6
    invoke-virtual {v4, v9, v8}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->m(FF)V

    .line 236
    .line 237
    .line 238
    :goto_5
    add-int/lit8 v7, v7, 0x1

    .line 239
    .line 240
    goto :goto_4

    .line 241
    :cond_7
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->p()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 242
    .line 243
    .line 244
    add-int/lit8 v2, v2, 0x1

    .line 245
    .line 246
    goto :goto_3

    .line 247
    :cond_8
    invoke-static {v4}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 248
    .line 249
    .line 250
    return-void

    .line 251
    :goto_6
    :try_start_1
    const-string v1, "PdfBox-Android"

    .line 252
    .line 253
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 254
    .line 255
    .line 256
    move-result-object v2

    .line 257
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 258
    .line 259
    .line 260
    invoke-static {v4}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 261
    .line 262
    .line 263
    return-void

    .line 264
    :goto_7
    invoke-static {v4}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 265
    .line 266
    .line 267
    throw v0

    .line 268
    :cond_9
    :goto_8
    return-void
.end method
