.class final Lcom/tom_roush/pdfbox/rendering/TTFGlyph2D;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcom/tom_roush/pdfbox/rendering/Glyph2D;


# instance fields
.field public final a:Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

.field public final b:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

.field public c:Lcom/tom_roush/pdfbox/pdmodel/font/PDVectorFont;

.field public final d:F

.field public final e:Z

.field public final f:Ljava/util/HashMap;

.field public final g:Z


# direct methods
.method public constructor <init>(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;Z)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/high16 v0, 0x3f800000    # 1.0f

    .line 5
    .line 6
    iput v0, p0, Lcom/tom_roush/pdfbox/rendering/TTFGlyph2D;->d:F

    .line 7
    .line 8
    new-instance v0, Ljava/util/HashMap;

    .line 9
    .line 10
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object v0, p0, Lcom/tom_roush/pdfbox/rendering/TTFGlyph2D;->f:Ljava/util/HashMap;

    .line 14
    .line 15
    iput-object p2, p0, Lcom/tom_roush/pdfbox/rendering/TTFGlyph2D;->a:Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    .line 16
    .line 17
    iput-object p1, p0, Lcom/tom_roush/pdfbox/rendering/TTFGlyph2D;->b:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 18
    .line 19
    iput-boolean p3, p0, Lcom/tom_roush/pdfbox/rendering/TTFGlyph2D;->g:Z

    .line 20
    .line 21
    invoke-virtual {p1}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->o()Lcom/tom_roush/fontbox/ttf/HeaderTable;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    if-eqz p1, :cond_0

    .line 26
    .line 27
    iget p1, p1, Lcom/tom_roush/fontbox/ttf/HeaderTable;->f:I

    .line 28
    .line 29
    const/16 p2, 0x3e8

    .line 30
    .line 31
    if-eq p1, p2, :cond_0

    .line 32
    .line 33
    const/high16 p2, 0x447a0000    # 1000.0f

    .line 34
    .line 35
    int-to-float p1, p1

    .line 36
    div-float/2addr p2, p1

    .line 37
    iput p2, p0, Lcom/tom_roush/pdfbox/rendering/TTFGlyph2D;->d:F

    .line 38
    .line 39
    const/4 p1, 0x1

    .line 40
    iput-boolean p1, p0, Lcom/tom_roush/pdfbox/rendering/TTFGlyph2D;->e:Z

    .line 41
    .line 42
    :cond_0
    return-void
.end method


# virtual methods
.method public final a(I)Landroid/graphics/Path;
    .locals 8

    .line 1
    iget-boolean v0, p0, Lcom/tom_roush/pdfbox/rendering/TTFGlyph2D;->g:Z

    .line 2
    .line 3
    iget-object v1, p0, Lcom/tom_roush/pdfbox/rendering/TTFGlyph2D;->a:Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    move-object v2, v1

    .line 8
    check-cast v2, Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;

    .line 9
    .line 10
    iget-object v2, v2, Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;->r:Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;

    .line 11
    .line 12
    invoke-virtual {v2, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;->k(I)I

    .line 13
    .line 14
    .line 15
    move-result v2

    .line 16
    goto :goto_0

    .line 17
    :cond_0
    move-object v2, v1

    .line 18
    check-cast v2, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;

    .line 19
    .line 20
    invoke-virtual {v2, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->Q(I)I

    .line 21
    .line 22
    .line 23
    move-result v2

    .line 24
    :goto_0
    const-string v3, " in font "

    .line 25
    .line 26
    const-string v4, "No glyph for code "

    .line 27
    .line 28
    const-string v5, "PdfBox-Android"

    .line 29
    .line 30
    if-nez v2, :cond_1

    .line 31
    .line 32
    if-nez v0, :cond_1

    .line 33
    .line 34
    const/16 v6, 0xa

    .line 35
    .line 36
    if-ne p1, v6, :cond_1

    .line 37
    .line 38
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->E()Z

    .line 39
    .line 40
    .line 41
    move-result v6

    .line 42
    if-eqz v6, :cond_1

    .line 43
    .line 44
    invoke-static {p1, v4, v3}, Lyh;->n(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontLike;->getName()Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 53
    .line 54
    .line 55
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    invoke-static {v5, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    .line 61
    .line 62
    new-instance p0, Landroid/graphics/Path;

    .line 63
    .line 64
    invoke-direct {p0}, Landroid/graphics/Path;-><init>()V

    .line 65
    .line 66
    .line 67
    return-object p0

    .line 68
    :cond_1
    iget-object v6, p0, Lcom/tom_roush/pdfbox/rendering/TTFGlyph2D;->f:Ljava/util/HashMap;

    .line 69
    .line 70
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 71
    .line 72
    .line 73
    move-result-object v7

    .line 74
    invoke-virtual {v6, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object v6

    .line 78
    check-cast v6, Landroid/graphics/Path;

    .line 79
    .line 80
    if-nez v6, :cond_7

    .line 81
    .line 82
    if-eqz v2, :cond_2

    .line 83
    .line 84
    iget-object v6, p0, Lcom/tom_roush/pdfbox/rendering/TTFGlyph2D;->b:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 85
    .line 86
    const-string v7, "maxp"

    .line 87
    .line 88
    invoke-virtual {v6, v7}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 89
    .line 90
    .line 91
    move-result-object v6

    .line 92
    check-cast v6, Lcom/tom_roush/fontbox/ttf/MaximumProfileTable;

    .line 93
    .line 94
    iget v6, v6, Lcom/tom_roush/fontbox/ttf/MaximumProfileTable;->f:I

    .line 95
    .line 96
    if-lt v2, v6, :cond_4

    .line 97
    .line 98
    :cond_2
    if-eqz v0, :cond_3

    .line 99
    .line 100
    move-object v0, v1

    .line 101
    check-cast v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;

    .line 102
    .line 103
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;->r:Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;

    .line 104
    .line 105
    invoke-virtual {v0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;->j(I)I

    .line 106
    .line 107
    .line 108
    move-result v0

    .line 109
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 110
    .line 111
    .line 112
    move-result-object v0

    .line 113
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 114
    .line 115
    .line 116
    move-result-object v0

    .line 117
    const-string v3, "%04x"

    .line 118
    .line 119
    invoke-static {v3, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object v0

    .line 123
    new-instance v3, Ljava/lang/StringBuilder;

    .line 124
    .line 125
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 126
    .line 127
    .line 128
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 129
    .line 130
    .line 131
    const-string v4, " (CID "

    .line 132
    .line 133
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    .line 135
    .line 136
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 137
    .line 138
    .line 139
    const-string v0, ") in font "

    .line 140
    .line 141
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 142
    .line 143
    .line 144
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontLike;->getName()Ljava/lang/String;

    .line 145
    .line 146
    .line 147
    move-result-object v0

    .line 148
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 149
    .line 150
    .line 151
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object v0

    .line 155
    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    .line 157
    .line 158
    goto :goto_1

    .line 159
    :cond_3
    const-string v0, "No glyph for "

    .line 160
    .line 161
    invoke-static {p1, v0, v3}, Lyh;->n(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 162
    .line 163
    .line 164
    move-result-object v0

    .line 165
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontLike;->getName()Ljava/lang/String;

    .line 166
    .line 167
    .line 168
    move-result-object v3

    .line 169
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 170
    .line 171
    .line 172
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 173
    .line 174
    .line 175
    move-result-object v0

    .line 176
    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 177
    .line 178
    .line 179
    :cond_4
    :goto_1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/rendering/TTFGlyph2D;->c:Lcom/tom_roush/pdfbox/pdmodel/font/PDVectorFont;

    .line 180
    .line 181
    invoke-interface {v0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDVectorFont;->h(I)Landroid/graphics/Path;

    .line 182
    .line 183
    .line 184
    move-result-object p1

    .line 185
    if-nez v2, :cond_5

    .line 186
    .line 187
    invoke-interface {v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontLike;->i()Z

    .line 188
    .line 189
    .line 190
    move-result v0

    .line 191
    if-nez v0, :cond_5

    .line 192
    .line 193
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->E()Z

    .line 194
    .line 195
    .line 196
    move-result v0

    .line 197
    if-nez v0, :cond_5

    .line 198
    .line 199
    const/4 p1, 0x0

    .line 200
    :cond_5
    move-object v6, p1

    .line 201
    if-nez v6, :cond_6

    .line 202
    .line 203
    new-instance v6, Landroid/graphics/Path;

    .line 204
    .line 205
    invoke-direct {v6}, Landroid/graphics/Path;-><init>()V

    .line 206
    .line 207
    .line 208
    goto :goto_2

    .line 209
    :cond_6
    iget-boolean p1, p0, Lcom/tom_roush/pdfbox/rendering/TTFGlyph2D;->e:Z

    .line 210
    .line 211
    if-eqz p1, :cond_7

    .line 212
    .line 213
    iget p0, p0, Lcom/tom_roush/pdfbox/rendering/TTFGlyph2D;->d:F

    .line 214
    .line 215
    float-to-double p0, p0

    .line 216
    invoke-static {p0, p1, p0, p1}, Li3;->d(DD)Li3;

    .line 217
    .line 218
    .line 219
    move-result-object p0

    .line 220
    invoke-virtual {p0}, Li3;->g()Landroid/graphics/Matrix;

    .line 221
    .line 222
    .line 223
    move-result-object p0

    .line 224
    invoke-virtual {v6, p0}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    .line 225
    .line 226
    .line 227
    :cond_7
    :goto_2
    new-instance p0, Landroid/graphics/Path;

    .line 228
    .line 229
    invoke-direct {p0, v6}, Landroid/graphics/Path;-><init>(Landroid/graphics/Path;)V

    .line 230
    .line 231
    .line 232
    return-object p0
.end method
