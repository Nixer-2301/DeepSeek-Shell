.class public Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDCaretAppearanceHandler;
.super Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final a()V
    .locals 11

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->a:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;

    .line 2
    .line 3
    move-object v1, v0

    .line 4
    check-cast v1, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;

    .line 5
    .line 6
    const/4 v2, 0x0

    .line 7
    const/4 v3, 0x0

    .line 8
    :try_start_0
    invoke-virtual {p0, v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->i(Z)Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;

    .line 9
    .line 10
    .line 11
    move-result-object v4
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 12
    :try_start_1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->h()Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 13
    .line 14
    .line 15
    move-result-object v2

    .line 16
    invoke-virtual {v4, v2}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->R(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->h()Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    invoke-virtual {v4, p0}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->o(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->t()F

    .line 27
    .line 28
    .line 29
    move-result p0

    .line 30
    invoke-static {v4, p0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->l(Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;F)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->k()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 38
    .line 39
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    .line 40
    .line 41
    .line 42
    move-result v2

    .line 43
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    .line 44
    .line 45
    .line 46
    move-result v3

    .line 47
    invoke-direct {v0, v2, v3}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;-><init>(FF)V

    .line 48
    .line 49
    .line 50
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->j()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceStream;

    .line 51
    .line 52
    .line 53
    move-result-object v2

    .line 54
    iget-object v3, v1, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 55
    .line 56
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->e4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 57
    .line 58
    iget-object v3, v3, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 59
    .line 60
    invoke-interface {v3, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 61
    .line 62
    .line 63
    move-result v3

    .line 64
    const/high16 v5, 0x40000000    # 2.0f

    .line 65
    .line 66
    if-nez v3, :cond_0

    .line 67
    .line 68
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    .line 69
    .line 70
    .line 71
    move-result v0

    .line 72
    const/high16 v3, 0x41200000    # 10.0f

    .line 73
    .line 74
    div-float/2addr v0, v3

    .line 75
    const/high16 v3, 0x40a00000    # 5.0f

    .line 76
    .line 77
    invoke-static {v0, v3}, Ljava/lang/Math;->min(FF)F

    .line 78
    .line 79
    .line 80
    move-result v0

    .line 81
    invoke-virtual {v1, v0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->G(F)V

    .line 82
    .line 83
    .line 84
    new-instance v3, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 85
    .line 86
    neg-float v6, v0

    .line 87
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    .line 88
    .line 89
    .line 90
    move-result v7

    .line 91
    mul-float v8, v0, v5

    .line 92
    .line 93
    add-float/2addr v7, v8

    .line 94
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    .line 95
    .line 96
    .line 97
    move-result v9

    .line 98
    add-float/2addr v9, v8

    .line 99
    invoke-direct {v3, v6, v6, v7, v9}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;-><init>(FFFF)V

    .line 100
    .line 101
    .line 102
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->a()Lcom/tom_roush/pdfbox/util/Matrix;

    .line 103
    .line 104
    .line 105
    move-result-object v6

    .line 106
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/util/Matrix;->c()Li3;

    .line 107
    .line 108
    .line 109
    move-result-object v6

    .line 110
    invoke-virtual {v2, v6}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->j(Li3;)V

    .line 111
    .line 112
    .line 113
    new-instance v6, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 114
    .line 115
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 116
    .line 117
    .line 118
    move-result v7

    .line 119
    sub-float/2addr v7, v0

    .line 120
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 121
    .line 122
    .line 123
    move-result v9

    .line 124
    sub-float/2addr v9, v0

    .line 125
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    .line 126
    .line 127
    .line 128
    move-result v0

    .line 129
    add-float/2addr v0, v8

    .line 130
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    .line 131
    .line 132
    .line 133
    move-result v10

    .line 134
    add-float/2addr v10, v8

    .line 135
    invoke-direct {v6, v7, v9, v0, v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;-><init>(FFFF)V

    .line 136
    .line 137
    .line 138
    invoke-virtual {v1, v6}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->o(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V

    .line 139
    .line 140
    .line 141
    move-object v0, v3

    .line 142
    goto :goto_0

    .line 143
    :catchall_0
    move-exception v0

    .line 144
    move-object p0, v0

    .line 145
    move-object v3, v4

    .line 146
    goto :goto_2

    .line 147
    :catch_0
    move-exception v0

    .line 148
    move-object p0, v0

    .line 149
    move-object v3, v4

    .line 150
    goto :goto_1

    .line 151
    :cond_0
    :goto_0
    invoke-virtual {v2, v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->i(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V

    .line 152
    .line 153
    .line 154
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    .line 155
    .line 156
    .line 157
    move-result v0

    .line 158
    div-float/2addr v0, v5

    .line 159
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    .line 160
    .line 161
    .line 162
    move-result v1

    .line 163
    div-float v6, v1, v5

    .line 164
    .line 165
    const/4 v1, 0x0

    .line 166
    invoke-virtual {v4, v1, v1}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->n(FF)V

    .line 167
    .line 168
    .line 169
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    .line 170
    .line 171
    .line 172
    move-result v10

    .line 173
    move v8, v6

    .line 174
    const/4 v6, 0x0

    .line 175
    move v7, v0

    .line 176
    move v9, v0

    .line 177
    move v5, v0

    .line 178
    invoke-virtual/range {v4 .. v10}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->c(FFFFFF)V

    .line 179
    .line 180
    .line 181
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    .line 182
    .line 183
    .line 184
    move-result v9

    .line 185
    const/4 v10, 0x0

    .line 186
    move v6, v8

    .line 187
    const/4 v8, 0x0

    .line 188
    move v7, v5

    .line 189
    invoke-virtual/range {v4 .. v10}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->c(FFFFFF)V

    .line 190
    .line 191
    .line 192
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->z()V

    .line 193
    .line 194
    .line 195
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->g()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 196
    .line 197
    .line 198
    invoke-static {v4}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 199
    .line 200
    .line 201
    return-void

    .line 202
    :catchall_1
    move-exception v0

    .line 203
    move-object p0, v0

    .line 204
    goto :goto_2

    .line 205
    :catch_1
    move-exception v0

    .line 206
    move-object p0, v0

    .line 207
    :goto_1
    :try_start_2
    const-string v0, "PdfBox-Android"

    .line 208
    .line 209
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 210
    .line 211
    .line 212
    move-result-object v1

    .line 213
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 214
    .line 215
    .line 216
    invoke-static {v3}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 217
    .line 218
    .line 219
    return-void

    .line 220
    :goto_2
    invoke-static {v3}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 221
    .line 222
    .line 223
    throw p0
.end method
