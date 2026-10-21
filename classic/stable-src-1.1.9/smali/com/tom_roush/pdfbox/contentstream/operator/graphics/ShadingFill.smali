.class public final Lcom/tom_roush/pdfbox/contentstream/operator/graphics/ShadingFill;
.super Lcom/tom_roush/pdfbox/contentstream/operator/graphics/GraphicsOperatorProcessor;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final b()Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "sh"

    .line 2
    .line 3
    return-object p0
.end method

.method public final c(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V
    .locals 5

    .line 1
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_9

    .line 6
    .line 7
    iget-object p0, p0, Lcom/tom_roush/pdfbox/contentstream/operator/graphics/GraphicsOperatorProcessor;->b:Lcom/tom_roush/pdfbox/contentstream/PDFGraphicsStreamEngine;

    .line 8
    .line 9
    const/4 p1, 0x0

    .line 10
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    check-cast p1, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 15
    .line 16
    check-cast p0, Lcom/tom_roush/pdfbox/rendering/PageDrawer;

    .line 17
    .line 18
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/rendering/PageDrawer;->E()Z

    .line 19
    .line 20
    .line 21
    move-result p2

    .line 22
    if-nez p2, :cond_0

    .line 23
    .line 24
    goto/16 :goto_2

    .line 25
    .line 26
    :cond_0
    iget-object p2, p0, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->e:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 27
    .line 28
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 29
    .line 30
    .line 31
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->w4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 32
    .line 33
    invoke-virtual {p2, v0, p1}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->i(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 34
    .line 35
    .line 36
    move-result-object v1

    .line 37
    iget-object v2, p2, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->j:Lcom/tom_roush/pdfbox/pdmodel/ResourceCache;

    .line 38
    .line 39
    const/4 v3, 0x0

    .line 40
    if-eqz v2, :cond_2

    .line 41
    .line 42
    if-eqz v1, :cond_2

    .line 43
    .line 44
    move-object v4, v2

    .line 45
    check-cast v4, Lcom/tom_roush/pdfbox/pdmodel/DefaultResourceCache;

    .line 46
    .line 47
    iget-object v4, v4, Lcom/tom_roush/pdfbox/pdmodel/DefaultResourceCache;->e:Ljava/util/HashMap;

    .line 48
    .line 49
    invoke-virtual {v4, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object v4

    .line 53
    check-cast v4, Ljava/lang/ref/SoftReference;

    .line 54
    .line 55
    if-eqz v4, :cond_1

    .line 56
    .line 57
    invoke-virtual {v4}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object v4

    .line 61
    check-cast v4, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShading;

    .line 62
    .line 63
    goto :goto_0

    .line 64
    :cond_1
    move-object v4, v3

    .line 65
    :goto_0
    if-eqz v4, :cond_2

    .line 66
    .line 67
    goto :goto_1

    .line 68
    :cond_2
    invoke-virtual {p2, v0, p1}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->c(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 69
    .line 70
    .line 71
    move-result-object p2

    .line 72
    instance-of v0, p2, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 73
    .line 74
    if-eqz v0, :cond_3

    .line 75
    .line 76
    check-cast p2, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 77
    .line 78
    invoke-static {p2}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShading;->a(Lcom/tom_roush/pdfbox/cos/COSDictionary;)Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShading;

    .line 79
    .line 80
    .line 81
    move-result-object v3

    .line 82
    :cond_3
    if-eqz v2, :cond_4

    .line 83
    .line 84
    if-eqz v1, :cond_4

    .line 85
    .line 86
    check-cast v2, Lcom/tom_roush/pdfbox/pdmodel/DefaultResourceCache;

    .line 87
    .line 88
    iget-object p2, v2, Lcom/tom_roush/pdfbox/pdmodel/DefaultResourceCache;->e:Ljava/util/HashMap;

    .line 89
    .line 90
    new-instance v0, Ljava/lang/ref/SoftReference;

    .line 91
    .line 92
    invoke-direct {v0, v3}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    .line 93
    .line 94
    .line 95
    invoke-virtual {p2, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    :cond_4
    move-object v4, v3

    .line 99
    :goto_1
    if-nez v4, :cond_5

    .line 100
    .line 101
    new-instance p0, Ljava/lang/StringBuilder;

    .line 102
    .line 103
    const-string p2, "shading "

    .line 104
    .line 105
    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 106
    .line 107
    .line 108
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 109
    .line 110
    .line 111
    const-string p1, " does not exist in resources dictionary"

    .line 112
    .line 113
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    .line 115
    .line 116
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 117
    .line 118
    .line 119
    move-result-object p0

    .line 120
    const-string p1, "PdfBox-Android"

    .line 121
    .line 122
    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    .line 124
    .line 125
    return-void

    .line 126
    :cond_5
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 127
    .line 128
    .line 129
    move-result-object p0

    .line 130
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->l:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 131
    .line 132
    iget-object p1, v4, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShading;->j:Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 133
    .line 134
    if-nez p1, :cond_6

    .line 135
    .line 136
    iget-object p1, v4, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShading;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 137
    .line 138
    sget-object p2, Lcom/tom_roush/pdfbox/cos/COSName;->P:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 139
    .line 140
    invoke-virtual {p1, p2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 141
    .line 142
    .line 143
    move-result-object p1

    .line 144
    check-cast p1, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 145
    .line 146
    if-eqz p1, :cond_6

    .line 147
    .line 148
    new-instance p2, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 149
    .line 150
    invoke-direct {p2, p1}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;-><init>(Lcom/tom_roush/pdfbox/cos/COSArray;)V

    .line 151
    .line 152
    .line 153
    iput-object p2, v4, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShading;->j:Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 154
    .line 155
    :cond_6
    iget-object p1, v4, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShading;->j:Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 156
    .line 157
    if-eqz p1, :cond_7

    .line 158
    .line 159
    goto :goto_2

    .line 160
    :cond_7
    new-instance p1, Li3;

    .line 161
    .line 162
    invoke-direct {p1}, Li3;-><init>()V

    .line 163
    .line 164
    .line 165
    invoke-virtual {v4, p1, p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShading;->c(Li3;Lcom/tom_roush/pdfbox/util/Matrix;)Landroid/graphics/RectF;

    .line 166
    .line 167
    .line 168
    move-result-object p0

    .line 169
    if-eqz p0, :cond_8

    .line 170
    .line 171
    iget p1, p0, Landroid/graphics/RectF;->left:F

    .line 172
    .line 173
    const/high16 p2, 0x3f800000    # 1.0f

    .line 174
    .line 175
    sub-float/2addr p1, p2

    .line 176
    float-to-double v0, p1

    .line 177
    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    .line 178
    .line 179
    .line 180
    move-result-wide v0

    .line 181
    double-to-float p1, v0

    .line 182
    iget v0, p0, Landroid/graphics/RectF;->top:F

    .line 183
    .line 184
    sub-float/2addr v0, p2

    .line 185
    float-to-double v0, v0

    .line 186
    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    .line 187
    .line 188
    .line 189
    move-result-wide v0

    .line 190
    double-to-float v0, v0

    .line 191
    invoke-virtual {p0, p1, v0}, Landroid/graphics/RectF;->union(FF)V

    .line 192
    .line 193
    .line 194
    iget p1, p0, Landroid/graphics/RectF;->right:F

    .line 195
    .line 196
    add-float/2addr p1, p2

    .line 197
    float-to-double v0, p1

    .line 198
    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    .line 199
    .line 200
    .line 201
    move-result-wide v0

    .line 202
    double-to-float p1, v0

    .line 203
    iget v0, p0, Landroid/graphics/RectF;->bottom:F

    .line 204
    .line 205
    add-float/2addr v0, p2

    .line 206
    float-to-double v0, v0

    .line 207
    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    .line 208
    .line 209
    .line 210
    move-result-wide v0

    .line 211
    double-to-float p2, v0

    .line 212
    invoke-virtual {p0, p1, p2}, Landroid/graphics/RectF;->union(FF)V

    .line 213
    .line 214
    .line 215
    :cond_8
    :goto_2
    return-void

    .line 216
    :cond_9
    invoke-static {p1, p2}, Lsm;->b(Lcom/tom_roush/pdfbox/contentstream/operator/Operator;Ljava/util/List;)V

    .line 217
    .line 218
    .line 219
    return-void
.end method
