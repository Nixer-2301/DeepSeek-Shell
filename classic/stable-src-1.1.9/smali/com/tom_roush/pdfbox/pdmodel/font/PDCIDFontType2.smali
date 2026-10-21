.class public Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;
.super Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final r:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

.field public final s:[I

.field public final t:Z

.field public final u:Z

.field public final v:Lcom/tom_roush/fontbox/ttf/CmapLookup;

.field public w:Lcom/tom_roush/pdfbox/util/Matrix;

.field public x:Lcom/tom_roush/fontbox/util/BoundingBox;

.field public final y:Ljava/util/HashSet;


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;Lcom/tom_roush/fontbox/ttf/TrueTypeFont;)V
    .locals 5

    .line 1
    const-string v0, "Found CFF/OTF but expected embedded TTF font "

    .line 2
    .line 3
    invoke-direct {p0, p1, p2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;)V

    .line 4
    .line 5
    .line 6
    new-instance p1, Ljava/util/HashSet;

    .line 7
    .line 8
    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    .line 9
    .line 10
    .line 11
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->y:Ljava/util/HashSet;

    .line 12
    .line 13
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;->z()Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    const/4 p2, 0x0

    .line 18
    const/4 v1, 0x1

    .line 19
    if-eqz p3, :cond_0

    .line 20
    .line 21
    iput-object p3, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->r:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 22
    .line 23
    iput-boolean v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->t:Z

    .line 24
    .line 25
    iput-boolean p2, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->u:Z

    .line 26
    .line 27
    goto/16 :goto_6

    .line 28
    .line 29
    :cond_0
    const/4 p3, 0x0

    .line 30
    if-eqz p1, :cond_3

    .line 31
    .line 32
    iget-object v2, p1, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 33
    .line 34
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->P1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 35
    .line 36
    invoke-virtual {v2, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 37
    .line 38
    .line 39
    move-result-object v3

    .line 40
    instance-of v4, v3, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 41
    .line 42
    if-eqz v4, :cond_1

    .line 43
    .line 44
    new-instance v4, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 45
    .line 46
    check-cast v3, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 47
    .line 48
    invoke-direct {v4, v3}, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;-><init>(Lcom/tom_roush/pdfbox/cos/COSStream;)V

    .line 49
    .line 50
    .line 51
    goto :goto_0

    .line 52
    :cond_1
    move-object v4, p3

    .line 53
    :goto_0
    if-nez v4, :cond_2

    .line 54
    .line 55
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->e()Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 56
    .line 57
    .line 58
    move-result-object v4

    .line 59
    :cond_2
    if-nez v4, :cond_4

    .line 60
    .line 61
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->O1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 62
    .line 63
    invoke-virtual {v2, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 64
    .line 65
    .line 66
    move-result-object v2

    .line 67
    instance-of v3, v2, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 68
    .line 69
    if-eqz v3, :cond_3

    .line 70
    .line 71
    new-instance v3, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 72
    .line 73
    check-cast v2, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 74
    .line 75
    invoke-direct {v3, v2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;-><init>(Lcom/tom_roush/pdfbox/cos/COSStream;)V

    .line 76
    .line 77
    .line 78
    move-object v4, v3

    .line 79
    goto :goto_1

    .line 80
    :cond_3
    move-object v4, p3

    .line 81
    :cond_4
    :goto_1
    const-string v2, "PdfBox-Android"

    .line 82
    .line 83
    if-eqz v4, :cond_5

    .line 84
    .line 85
    :try_start_0
    new-instance v3, Lcom/tom_roush/fontbox/ttf/OTFParser;

    .line 86
    .line 87
    invoke-direct {v3, v1, p2}, Lcom/tom_roush/fontbox/ttf/TTFParser;-><init>(ZZ)V

    .line 88
    .line 89
    .line 90
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->a()Lcom/tom_roush/pdfbox/cos/COSInputStream;

    .line 91
    .line 92
    .line 93
    move-result-object v4

    .line 94
    invoke-virtual {v3, v4}, Lcom/tom_roush/fontbox/ttf/OTFParser;->f(Lcom/tom_roush/pdfbox/cos/COSInputStream;)Lcom/tom_roush/fontbox/ttf/OpenTypeFont;

    .line 95
    .line 96
    .line 97
    move-result-object p3

    .line 98
    iget-object v3, p3, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->k:Ljava/util/HashMap;

    .line 99
    .line 100
    const-string v4, "CFF "

    .line 101
    .line 102
    invoke-virtual {v3, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 103
    .line 104
    .line 105
    move-result v3

    .line 106
    if-eqz v3, :cond_5

    .line 107
    .line 108
    new-instance v3, Ljava/lang/StringBuilder;

    .line 109
    .line 110
    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 111
    .line 112
    .line 113
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->f()Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object p1

    .line 117
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    .line 119
    .line 120
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    move-result-object p1

    .line 124
    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 125
    .line 126
    .line 127
    goto :goto_2

    .line 128
    :catch_0
    move-exception p1

    .line 129
    new-instance v0, Ljava/lang/StringBuilder;

    .line 130
    .line 131
    const-string v3, "Could not read embedded OTF for font "

    .line 132
    .line 133
    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 134
    .line 135
    .line 136
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;->q()Ljava/lang/String;

    .line 137
    .line 138
    .line 139
    move-result-object v3

    .line 140
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 141
    .line 142
    .line 143
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 144
    .line 145
    .line 146
    move-result-object v0

    .line 147
    invoke-static {v2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 148
    .line 149
    .line 150
    :goto_2
    move p1, v1

    .line 151
    goto :goto_3

    .line 152
    :cond_5
    move p1, p2

    .line 153
    :goto_3
    if-eqz p3, :cond_6

    .line 154
    .line 155
    goto :goto_4

    .line 156
    :cond_6
    move v1, p2

    .line 157
    :goto_4
    iput-boolean v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->t:Z

    .line 158
    .line 159
    iput-boolean p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->u:Z

    .line 160
    .line 161
    if-nez p3, :cond_8

    .line 162
    .line 163
    invoke-static {}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMappers;->a()Lcom/tom_roush/pdfbox/pdmodel/font/FontMapper;

    .line 164
    .line 165
    .line 166
    move-result-object p1

    .line 167
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;->q()Ljava/lang/String;

    .line 168
    .line 169
    .line 170
    move-result-object p3

    .line 171
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;->z()Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    .line 172
    .line 173
    .line 174
    move-result-object v0

    .line 175
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;->s()Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDSystemInfo;

    .line 176
    .line 177
    .line 178
    move-result-object v1

    .line 179
    check-cast p1, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;

    .line 180
    .line 181
    invoke-virtual {p1, p3, v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->f(Ljava/lang/String;Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDSystemInfo;)Lcom/tom_roush/pdfbox/pdmodel/font/CIDFontMapping;

    .line 182
    .line 183
    .line 184
    move-result-object p1

    .line 185
    iget-object p3, p1, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapping;->a:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 186
    .line 187
    if-eqz p3, :cond_7

    .line 188
    .line 189
    check-cast p3, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 190
    .line 191
    goto :goto_5

    .line 192
    :cond_7
    iget-object p3, p1, Lcom/tom_roush/pdfbox/pdmodel/font/CIDFontMapping;->c:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 193
    .line 194
    check-cast p3, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 195
    .line 196
    :goto_5
    iget-boolean p1, p1, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapping;->b:Z

    .line 197
    .line 198
    if-eqz p1, :cond_8

    .line 199
    .line 200
    new-instance p1, Ljava/lang/StringBuilder;

    .line 201
    .line 202
    const-string v0, "Using fallback font "

    .line 203
    .line 204
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 205
    .line 206
    .line 207
    invoke-virtual {p3}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->getName()Ljava/lang/String;

    .line 208
    .line 209
    .line 210
    move-result-object v0

    .line 211
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 212
    .line 213
    .line 214
    const-string v0, " for CID-keyed TrueType font "

    .line 215
    .line 216
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 217
    .line 218
    .line 219
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;->q()Ljava/lang/String;

    .line 220
    .line 221
    .line 222
    move-result-object v0

    .line 223
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 224
    .line 225
    .line 226
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 227
    .line 228
    .line 229
    move-result-object p1

    .line 230
    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    .line 232
    .line 233
    :cond_8
    iput-object p3, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->r:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 234
    .line 235
    :goto_6
    iget-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->r:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 236
    .line 237
    invoke-virtual {p1, p2}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->x(Z)Lcom/tom_roush/fontbox/ttf/CmapLookup;

    .line 238
    .line 239
    .line 240
    move-result-object p1

    .line 241
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->v:Lcom/tom_roush/fontbox/ttf/CmapLookup;

    .line 242
    .line 243
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;->A()[I

    .line 244
    .line 245
    .line 246
    move-result-object p1

    .line 247
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->s:[I

    .line 248
    .line 249
    return-void
.end method


# virtual methods
.method public final c()Lcom/tom_roush/pdfbox/util/Matrix;
    .locals 8

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->w:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v1, Lcom/tom_roush/pdfbox/util/Matrix;

    .line 6
    .line 7
    const/4 v6, 0x0

    .line 8
    const/4 v7, 0x0

    .line 9
    const v2, 0x3a83126f    # 0.001f

    .line 10
    .line 11
    .line 12
    const/4 v3, 0x0

    .line 13
    const/4 v4, 0x0

    .line 14
    const v5, 0x3a83126f    # 0.001f

    .line 15
    .line 16
    .line 17
    invoke-direct/range {v1 .. v7}, Lcom/tom_roush/pdfbox/util/Matrix;-><init>(FFFFFF)V

    .line 18
    .line 19
    .line 20
    iput-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->w:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 21
    .line 22
    :cond_0
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->w:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 23
    .line 24
    return-object p0
.end method

.method public final e()Lcom/tom_roush/fontbox/util/BoundingBox;
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->x:Lcom/tom_roush/fontbox/util/BoundingBox;

    .line 2
    .line 3
    if-nez v0, :cond_2

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;->z()Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    if-eqz v0, :cond_1

    .line 10
    .line 11
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;->z()Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->c()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    if-eqz v0, :cond_1

    .line 20
    .line 21
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 22
    .line 23
    .line 24
    move-result v1

    .line 25
    const/4 v2, 0x0

    .line 26
    invoke-static {v1, v2}, Ljava/lang/Float;->compare(FF)I

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    if-nez v1, :cond_0

    .line 31
    .line 32
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 33
    .line 34
    .line 35
    move-result v1

    .line 36
    invoke-static {v1, v2}, Ljava/lang/Float;->compare(FF)I

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    if-nez v1, :cond_0

    .line 41
    .line 42
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->h()F

    .line 43
    .line 44
    .line 45
    move-result v1

    .line 46
    invoke-static {v1, v2}, Ljava/lang/Float;->compare(FF)I

    .line 47
    .line 48
    .line 49
    move-result v1

    .line 50
    if-nez v1, :cond_0

    .line 51
    .line 52
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    .line 53
    .line 54
    .line 55
    move-result v1

    .line 56
    invoke-static {v1, v2}, Ljava/lang/Float;->compare(FF)I

    .line 57
    .line 58
    .line 59
    move-result v1

    .line 60
    if-eqz v1, :cond_1

    .line 61
    .line 62
    :cond_0
    new-instance v1, Lcom/tom_roush/fontbox/util/BoundingBox;

    .line 63
    .line 64
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 65
    .line 66
    .line 67
    move-result v2

    .line 68
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 69
    .line 70
    .line 71
    move-result v3

    .line 72
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->h()F

    .line 73
    .line 74
    .line 75
    move-result v4

    .line 76
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    .line 77
    .line 78
    .line 79
    move-result v0

    .line 80
    invoke-direct {v1, v2, v3, v4, v0}, Lcom/tom_roush/fontbox/util/BoundingBox;-><init>(FFFF)V

    .line 81
    .line 82
    .line 83
    goto :goto_0

    .line 84
    :cond_1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->r:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 85
    .line 86
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->d()Lcom/tom_roush/fontbox/util/BoundingBox;

    .line 87
    .line 88
    .line 89
    move-result-object v1

    .line 90
    :goto_0
    iput-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->x:Lcom/tom_roush/fontbox/util/BoundingBox;

    .line 91
    .line 92
    :cond_2
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->x:Lcom/tom_roush/fontbox/util/BoundingBox;

    .line 93
    .line 94
    return-object p0
.end method

.method public final f(I)F
    .locals 1

    .line 1
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->k(I)I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    const-string v0, "hmtx"

    .line 6
    .line 7
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->r:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 8
    .line 9
    invoke-virtual {p0, v0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    check-cast v0, Lcom/tom_roush/fontbox/ttf/HorizontalMetricsTable;

    .line 14
    .line 15
    if-eqz v0, :cond_0

    .line 16
    .line 17
    invoke-virtual {v0, p1}, Lcom/tom_roush/fontbox/ttf/HorizontalMetricsTable;->b(I)I

    .line 18
    .line 19
    .line 20
    move-result p1

    .line 21
    goto :goto_0

    .line 22
    :cond_0
    const/16 p1, 0xfa

    .line 23
    .line 24
    :goto_0
    int-to-float p1, p1

    .line 25
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->y()I

    .line 26
    .line 27
    .line 28
    move-result p0

    .line 29
    const/16 v0, 0x3e8

    .line 30
    .line 31
    if-eq p0, v0, :cond_1

    .line 32
    .line 33
    const/high16 v0, 0x447a0000    # 1000.0f

    .line 34
    .line 35
    int-to-float p0, p0

    .line 36
    div-float/2addr v0, p0

    .line 37
    mul-float/2addr v0, p1

    .line 38
    return v0

    .line 39
    :cond_1
    return p1
.end method

.method public final h(I)Landroid/graphics/Path;
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->r:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 2
    .line 3
    instance-of v1, v0, Lcom/tom_roush/fontbox/ttf/OpenTypeFont;

    .line 4
    .line 5
    if-eqz v1, :cond_0

    .line 6
    .line 7
    move-object v1, v0

    .line 8
    check-cast v1, Lcom/tom_roush/fontbox/ttf/OpenTypeFont;

    .line 9
    .line 10
    iget-object v2, v1, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->k:Ljava/util/HashMap;

    .line 11
    .line 12
    const-string v3, "CFF "

    .line 13
    .line 14
    invoke-virtual {v2, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    if-eqz v2, :cond_0

    .line 19
    .line 20
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->k(I)I

    .line 21
    .line 22
    .line 23
    move-result p0

    .line 24
    invoke-virtual {v1}, Lcom/tom_roush/fontbox/ttf/OpenTypeFont;->C()Lcom/tom_roush/fontbox/ttf/CFFTable;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    iget-object p1, p1, Lcom/tom_roush/fontbox/ttf/CFFTable;->f:Lcom/tom_roush/fontbox/cff/CFFFont;

    .line 29
    .line 30
    invoke-virtual {p1, p0}, Lcom/tom_roush/fontbox/cff/CFFFont;->e(I)Lcom/tom_roush/fontbox/cff/Type2CharString;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/cff/Type1CharString;->a()Landroid/graphics/Path;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    return-object p0

    .line 39
    :cond_0
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->k(I)I

    .line 40
    .line 41
    .line 42
    move-result p0

    .line 43
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->b()Lcom/tom_roush/fontbox/ttf/GlyphTable;

    .line 44
    .line 45
    .line 46
    move-result-object p1

    .line 47
    invoke-virtual {p1, p0}, Lcom/tom_roush/fontbox/ttf/GlyphTable;->b(I)Lcom/tom_roush/fontbox/ttf/GlyphData;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    if-eqz p0, :cond_1

    .line 52
    .line 53
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/GlyphData;->a()Landroid/graphics/Path;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    return-object p0

    .line 58
    :cond_1
    new-instance p0, Landroid/graphics/Path;

    .line 59
    .line 60
    invoke-direct {p0}, Landroid/graphics/Path;-><init>()V

    .line 61
    .line 62
    .line 63
    return-object p0
.end method

.method public final i()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->t:Z

    .line 2
    .line 3
    return p0
.end method

.method public final j(I)I
    .locals 2

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;->c:Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;->s:Lcom/tom_roush/fontbox/cmap/CMap;

    .line 4
    .line 5
    iget-object v0, p0, Lcom/tom_roush/fontbox/cmap/CMap;->j:Ljava/util/HashMap;

    .line 6
    .line 7
    iget-object v1, p0, Lcom/tom_roush/fontbox/cmap/CMap;->h:Ljava/util/HashMap;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_1

    .line 14
    .line 15
    iget-object v0, p0, Lcom/tom_roush/fontbox/cmap/CMap;->k:Ljava/util/ArrayList;

    .line 16
    .line 17
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    if-nez v0, :cond_0

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    invoke-virtual {v1}, Ljava/util/HashMap;->isEmpty()Z

    .line 25
    .line 26
    .line 27
    move-result v0

    .line 28
    if-nez v0, :cond_1

    .line 29
    .line 30
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    check-cast v0, Ljava/lang/String;

    .line 39
    .line 40
    if-eqz v0, :cond_1

    .line 41
    .line 42
    const/4 p0, 0x0

    .line 43
    invoke-virtual {v0, p0}, Ljava/lang/String;->codePointAt(I)I

    .line 44
    .line 45
    .line 46
    move-result p0

    .line 47
    return p0

    .line 48
    :cond_1
    :goto_0
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/cmap/CMap;->b(I)I

    .line 49
    .line 50
    .line 51
    move-result p0

    .line 52
    return p0
.end method

.method public final k(I)I
    .locals 5

    .line 1
    iget-boolean v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->t:Z

    .line 2
    .line 3
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->s:[I

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    if-nez v0, :cond_4

    .line 7
    .line 8
    const-string v0, "PdfBox-Android"

    .line 9
    .line 10
    if-eqz v1, :cond_0

    .line 11
    .line 12
    iget-boolean v3, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->u:Z

    .line 13
    .line 14
    if-nez v3, :cond_0

    .line 15
    .line 16
    new-instance v3, Ljava/lang/StringBuilder;

    .line 17
    .line 18
    const-string v4, "Using non-embedded GIDs in font "

    .line 19
    .line 20
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;->q()Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v4

    .line 27
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v3

    .line 34
    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 35
    .line 36
    .line 37
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->j(I)I

    .line 38
    .line 39
    .line 40
    move-result p0

    .line 41
    array-length p1, v1

    .line 42
    if-ge p0, p1, :cond_6

    .line 43
    .line 44
    aget p0, v1, p0

    .line 45
    .line 46
    return p0

    .line 47
    :cond_0
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;->c:Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;

    .line 48
    .line 49
    invoke-virtual {v1, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;->I(I)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v1

    .line 53
    if-nez v1, :cond_2

    .line 54
    .line 55
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 56
    .line 57
    .line 58
    move-result-object v1

    .line 59
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->y:Ljava/util/HashSet;

    .line 60
    .line 61
    invoke-virtual {v2, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 62
    .line 63
    .line 64
    move-result v1

    .line 65
    if-nez v1, :cond_1

    .line 66
    .line 67
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 68
    .line 69
    .line 70
    move-result-object v1

    .line 71
    invoke-virtual {v2, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 72
    .line 73
    .line 74
    new-instance v1, Ljava/lang/StringBuilder;

    .line 75
    .line 76
    const-string v2, "Failed to find a character mapping for "

    .line 77
    .line 78
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 79
    .line 80
    .line 81
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 82
    .line 83
    .line 84
    const-string v2, " in "

    .line 85
    .line 86
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    .line 88
    .line 89
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;->q()Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v2

    .line 93
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    .line 95
    .line 96
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object v1

    .line 100
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    .line 102
    .line 103
    :cond_1
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->j(I)I

    .line 104
    .line 105
    .line 106
    move-result p0

    .line 107
    return p0

    .line 108
    :cond_2
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 109
    .line 110
    .line 111
    move-result p1

    .line 112
    const/4 v3, 0x1

    .line 113
    if-le p1, v3, :cond_3

    .line 114
    .line 115
    const-string p1, "Trying to map multi-byte character using \'cmap\', result will be poor"

    .line 116
    .line 117
    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    .line 119
    .line 120
    :cond_3
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->v:Lcom/tom_roush/fontbox/ttf/CmapLookup;

    .line 121
    .line 122
    invoke-virtual {v1, v2}, Ljava/lang/String;->codePointAt(I)I

    .line 123
    .line 124
    .line 125
    move-result p1

    .line 126
    invoke-interface {p0, p1}, Lcom/tom_roush/fontbox/ttf/CmapLookup;->a(I)I

    .line 127
    .line 128
    .line 129
    move-result p0

    .line 130
    return p0

    .line 131
    :cond_4
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->j(I)I

    .line 132
    .line 133
    .line 134
    move-result p1

    .line 135
    if-eqz v1, :cond_5

    .line 136
    .line 137
    array-length p0, v1

    .line 138
    if-ge p1, p0, :cond_6

    .line 139
    .line 140
    aget p0, v1, p1

    .line 141
    .line 142
    return p0

    .line 143
    :cond_5
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->r:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 144
    .line 145
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->p()I

    .line 146
    .line 147
    .line 148
    move-result p0

    .line 149
    if-ge p1, p0, :cond_6

    .line 150
    .line 151
    return p1

    .line 152
    :cond_6
    return v2
.end method

.method public final l(I)[B
    .locals 5

    .line 1
    iget-boolean v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->t:Z

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->v:Lcom/tom_roush/fontbox/ttf/CmapLookup;

    .line 5
    .line 6
    if-eqz v0, :cond_3

    .line 7
    .line 8
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;->c:Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;

    .line 9
    .line 10
    iget-object v3, v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;->s:Lcom/tom_roush/fontbox/cmap/CMap;

    .line 11
    .line 12
    iget-object v3, v3, Lcom/tom_roush/fontbox/cmap/CMap;->b:Ljava/lang/String;

    .line 13
    .line 14
    const-string v4, "Identity-"

    .line 15
    .line 16
    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 17
    .line 18
    .line 19
    move-result v3

    .line 20
    const/4 v4, -0x1

    .line 21
    if-eqz v3, :cond_0

    .line 22
    .line 23
    if-eqz v2, :cond_1

    .line 24
    .line 25
    invoke-interface {v2, p1}, Lcom/tom_roush/fontbox/ttf/CmapLookup;->a(I)I

    .line 26
    .line 27
    .line 28
    move-result v2

    .line 29
    goto :goto_0

    .line 30
    :cond_0
    iget-object v2, v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;->t:Lcom/tom_roush/fontbox/cmap/CMap;

    .line 31
    .line 32
    if-eqz v2, :cond_1

    .line 33
    .line 34
    invoke-virtual {v2, p1}, Lcom/tom_roush/fontbox/cmap/CMap;->b(I)I

    .line 35
    .line 36
    .line 37
    move-result v2

    .line 38
    goto :goto_0

    .line 39
    :cond_1
    move v2, v4

    .line 40
    :goto_0
    if-ne v2, v4, :cond_4

    .line 41
    .line 42
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->j:Lcom/tom_roush/fontbox/cmap/CMap;

    .line 43
    .line 44
    if-eqz v0, :cond_2

    .line 45
    .line 46
    int-to-char v2, p1

    .line 47
    invoke-static {v2}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v2

    .line 51
    iget-object v0, v0, Lcom/tom_roush/fontbox/cmap/CMap;->i:Ljava/util/HashMap;

    .line 52
    .line 53
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    check-cast v0, [B

    .line 58
    .line 59
    if-eqz v0, :cond_2

    .line 60
    .line 61
    return-object v0

    .line 62
    :cond_2
    move v2, v1

    .line 63
    goto :goto_1

    .line 64
    :cond_3
    invoke-interface {v2, p1}, Lcom/tom_roush/fontbox/ttf/CmapLookup;->a(I)I

    .line 65
    .line 66
    .line 67
    move-result v2

    .line 68
    :cond_4
    :goto_1
    if-eqz v2, :cond_5

    .line 69
    .line 70
    shr-int/lit8 p0, v2, 0x8

    .line 71
    .line 72
    and-int/lit16 p0, p0, 0xff

    .line 73
    .line 74
    int-to-byte p0, p0

    .line 75
    and-int/lit16 p1, v2, 0xff

    .line 76
    .line 77
    int-to-byte p1, p1

    .line 78
    const/4 v0, 0x2

    .line 79
    new-array v0, v0, [B

    .line 80
    .line 81
    aput-byte p0, v0, v1

    .line 82
    .line 83
    const/4 p0, 0x1

    .line 84
    aput-byte p1, v0, p0

    .line 85
    .line 86
    return-object v0

    .line 87
    :cond_5
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 88
    .line 89
    .line 90
    move-result-object v0

    .line 91
    int-to-char p1, p1

    .line 92
    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 93
    .line 94
    .line 95
    move-result-object p1

    .line 96
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;->q()Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object p0

    .line 100
    filled-new-array {v0, p1, p0}, [Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    move-result-object p0

    .line 104
    const-string p1, "No glyph for U+%04X (%c) in font %s"

    .line 105
    .line 106
    invoke-static {p1, p0}, Ls31;->h(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 107
    .line 108
    .line 109
    const/4 p0, 0x0

    .line 110
    return-object p0
.end method
