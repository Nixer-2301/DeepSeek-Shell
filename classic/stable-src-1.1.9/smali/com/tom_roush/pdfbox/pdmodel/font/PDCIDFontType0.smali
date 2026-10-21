.class public Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;
.super Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0$FF3ByteSource;
    }
.end annotation


# instance fields
.field public final r:Lcom/tom_roush/fontbox/cff/CFFCIDFont;

.field public final s:Lcom/tom_roush/fontbox/FontBoxFont;

.field public final t:Z

.field public u:Ljava/lang/Float;

.field public v:Lcom/tom_roush/pdfbox/util/Matrix;

.field public final w:Li3;

.field public x:Lcom/tom_roush/fontbox/util/BoundingBox;

.field public final y:[I


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;)V
    .locals 5

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;)V

    .line 2
    .line 3
    .line 4
    new-instance p1, Ljava/util/HashMap;

    .line 5
    .line 6
    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 7
    .line 8
    .line 9
    const/4 p1, 0x0

    .line 10
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->u:Ljava/lang/Float;

    .line 11
    .line 12
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->y:[I

    .line 13
    .line 14
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;->z()Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    .line 15
    .line 16
    .line 17
    move-result-object p2

    .line 18
    if-eqz p2, :cond_0

    .line 19
    .line 20
    invoke-virtual {p2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->e()Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    if-eqz v0, :cond_0

    .line 25
    .line 26
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->e()[B

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    goto :goto_0

    .line 31
    :cond_0
    move-object v0, p1

    .line 32
    :goto_0
    const-string v1, "PdfBox-Android"

    .line 33
    .line 34
    const/4 v2, 0x0

    .line 35
    if-eqz v0, :cond_2

    .line 36
    .line 37
    array-length v3, v0

    .line 38
    if-lez v3, :cond_2

    .line 39
    .line 40
    aget-byte v3, v0, v2

    .line 41
    .line 42
    and-int/lit16 v3, v3, 0xff

    .line 43
    .line 44
    const/16 v4, 0x25

    .line 45
    .line 46
    if-ne v3, v4, :cond_2

    .line 47
    .line 48
    new-instance v0, Ljava/lang/StringBuilder;

    .line 49
    .line 50
    const-string v3, "Found PFB but expected embedded CFF font "

    .line 51
    .line 52
    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    invoke-virtual {p2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->f()Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object p2

    .line 59
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    .line 61
    .line 62
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object p2

    .line 66
    invoke-static {v1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    .line 68
    .line 69
    :cond_1
    :goto_1
    move-object v0, p1

    .line 70
    goto :goto_2

    .line 71
    :cond_2
    if-eqz v0, :cond_1

    .line 72
    .line 73
    new-instance v3, Lcom/tom_roush/fontbox/cff/CFFParser;

    .line 74
    .line 75
    invoke-direct {v3}, Lcom/tom_roush/fontbox/cff/CFFParser;-><init>()V

    .line 76
    .line 77
    .line 78
    :try_start_0
    new-instance v4, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0$FF3ByteSource;

    .line 79
    .line 80
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 81
    .line 82
    .line 83
    invoke-virtual {v3, v0, v4}, Lcom/tom_roush/fontbox/cff/CFFParser;->b([BLcom/tom_roush/fontbox/cff/CFFParser$ByteSource;)Ljava/util/ArrayList;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    move-result-object v0

    .line 91
    check-cast v0, Lcom/tom_roush/fontbox/cff/CFFFont;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 92
    .line 93
    goto :goto_2

    .line 94
    :catch_0
    move-exception v0

    .line 95
    new-instance v3, Ljava/lang/StringBuilder;

    .line 96
    .line 97
    const-string v4, "Can\'t read the embedded CFF font "

    .line 98
    .line 99
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 100
    .line 101
    .line 102
    invoke-virtual {p2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->f()Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object p2

    .line 106
    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 107
    .line 108
    .line 109
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object p2

    .line 113
    invoke-static {v1, p2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 114
    .line 115
    .line 116
    goto :goto_1

    .line 117
    :goto_2
    if-eqz v0, :cond_4

    .line 118
    .line 119
    instance-of p2, v0, Lcom/tom_roush/fontbox/cff/CFFCIDFont;

    .line 120
    .line 121
    if-eqz p2, :cond_3

    .line 122
    .line 123
    check-cast v0, Lcom/tom_roush/fontbox/cff/CFFCIDFont;

    .line 124
    .line 125
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->r:Lcom/tom_roush/fontbox/cff/CFFCIDFont;

    .line 126
    .line 127
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->s:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 128
    .line 129
    goto :goto_3

    .line 130
    :cond_3
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->r:Lcom/tom_roush/fontbox/cff/CFFCIDFont;

    .line 131
    .line 132
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->s:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 133
    .line 134
    :goto_3
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;->A()[I

    .line 135
    .line 136
    .line 137
    move-result-object p1

    .line 138
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->y:[I

    .line 139
    .line 140
    const/4 p1, 0x1

    .line 141
    iput-boolean p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->t:Z

    .line 142
    .line 143
    goto :goto_5

    .line 144
    :cond_4
    invoke-static {}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMappers;->a()Lcom/tom_roush/pdfbox/pdmodel/font/FontMapper;

    .line 145
    .line 146
    .line 147
    move-result-object p2

    .line 148
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;->q()Ljava/lang/String;

    .line 149
    .line 150
    .line 151
    move-result-object v0

    .line 152
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;->z()Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    .line 153
    .line 154
    .line 155
    move-result-object v3

    .line 156
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;->s()Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDSystemInfo;

    .line 157
    .line 158
    .line 159
    move-result-object v4

    .line 160
    check-cast p2, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;

    .line 161
    .line 162
    invoke-virtual {p2, v0, v3, v4}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->f(Ljava/lang/String;Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDSystemInfo;)Lcom/tom_roush/pdfbox/pdmodel/font/CIDFontMapping;

    .line 163
    .line 164
    .line 165
    move-result-object p2

    .line 166
    iget-object v0, p2, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapping;->a:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 167
    .line 168
    if-eqz v0, :cond_6

    .line 169
    .line 170
    check-cast v0, Lcom/tom_roush/fontbox/ttf/OpenTypeFont;

    .line 171
    .line 172
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/ttf/OpenTypeFont;->C()Lcom/tom_roush/fontbox/ttf/CFFTable;

    .line 173
    .line 174
    .line 175
    move-result-object v0

    .line 176
    iget-object v0, v0, Lcom/tom_roush/fontbox/ttf/CFFTable;->f:Lcom/tom_roush/fontbox/cff/CFFFont;

    .line 177
    .line 178
    instance-of v3, v0, Lcom/tom_roush/fontbox/cff/CFFCIDFont;

    .line 179
    .line 180
    if-eqz v3, :cond_5

    .line 181
    .line 182
    check-cast v0, Lcom/tom_roush/fontbox/cff/CFFCIDFont;

    .line 183
    .line 184
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->r:Lcom/tom_roush/fontbox/cff/CFFCIDFont;

    .line 185
    .line 186
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->s:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 187
    .line 188
    goto :goto_4

    .line 189
    :cond_5
    check-cast v0, Lcom/tom_roush/fontbox/cff/CFFType1Font;

    .line 190
    .line 191
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->r:Lcom/tom_roush/fontbox/cff/CFFCIDFont;

    .line 192
    .line 193
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->s:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 194
    .line 195
    goto :goto_4

    .line 196
    :cond_6
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->r:Lcom/tom_roush/fontbox/cff/CFFCIDFont;

    .line 197
    .line 198
    iget-object v0, p2, Lcom/tom_roush/pdfbox/pdmodel/font/CIDFontMapping;->c:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 199
    .line 200
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->s:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 201
    .line 202
    :goto_4
    iget-boolean p1, p2, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapping;->b:Z

    .line 203
    .line 204
    if-eqz p1, :cond_7

    .line 205
    .line 206
    new-instance p1, Ljava/lang/StringBuilder;

    .line 207
    .line 208
    const-string p2, "Using fallback "

    .line 209
    .line 210
    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 211
    .line 212
    .line 213
    invoke-interface {v0}, Lcom/tom_roush/fontbox/FontBoxFont;->getName()Ljava/lang/String;

    .line 214
    .line 215
    .line 216
    move-result-object p2

    .line 217
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 218
    .line 219
    .line 220
    const-string p2, " for CID-keyed font "

    .line 221
    .line 222
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 223
    .line 224
    .line 225
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;->q()Ljava/lang/String;

    .line 226
    .line 227
    .line 228
    move-result-object p2

    .line 229
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 230
    .line 231
    .line 232
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 233
    .line 234
    .line 235
    move-result-object p1

    .line 236
    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    .line 238
    .line 239
    :cond_7
    iput-boolean v2, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->t:Z

    .line 240
    .line 241
    :goto_5
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->c()Lcom/tom_roush/pdfbox/util/Matrix;

    .line 242
    .line 243
    .line 244
    move-result-object p1

    .line 245
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/util/Matrix;->c()Li3;

    .line 246
    .line 247
    .line 248
    move-result-object p1

    .line 249
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->w:Li3;

    .line 250
    .line 251
    const-wide v0, 0x408f400000000000L    # 1000.0

    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    invoke-virtual {p1, v0, v1, v0, v1}, Li3;->f(DD)V

    .line 257
    .line 258
    .line 259
    return-void
.end method


# virtual methods
.method public final B(I)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;->c:Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;->I(I)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_0

    .line 8
    .line 9
    const-string p0, ".notdef"

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_0
    const/4 p1, 0x0

    .line 13
    invoke-virtual {p0, p1}, Ljava/lang/String;->codePointAt(I)I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    invoke-static {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/UniUtil;->a(I)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    return-object p0
.end method

.method public final C(I)Lcom/tom_roush/fontbox/cff/Type2CharString;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->r:Lcom/tom_roush/fontbox/cff/CFFCIDFont;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Lcom/tom_roush/fontbox/cff/CFFCIDFont;->f(I)Lcom/tom_roush/fontbox/cff/CIDKeyedType2CharString;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0

    .line 10
    :cond_0
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->s:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 11
    .line 12
    instance-of v0, p0, Lcom/tom_roush/fontbox/cff/CFFType1Font;

    .line 13
    .line 14
    if-eqz v0, :cond_1

    .line 15
    .line 16
    check-cast p0, Lcom/tom_roush/fontbox/cff/CFFType1Font;

    .line 17
    .line 18
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/cff/CFFType1Font;->e(I)Lcom/tom_roush/fontbox/cff/Type2CharString;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    return-object p0

    .line 23
    :cond_1
    const/4 p0, 0x0

    .line 24
    return-object p0
.end method

.method public final c()Lcom/tom_roush/pdfbox/util/Matrix;
    .locals 12

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->v:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 2
    .line 3
    if-nez v0, :cond_2

    .line 4
    .line 5
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->r:Lcom/tom_roush/fontbox/cff/CFFCIDFont;

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/cff/CFFCIDFont;->c()Ljava/util/List;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    goto :goto_0

    .line 14
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->s:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 15
    .line 16
    invoke-interface {v0}, Lcom/tom_roush/fontbox/FontBoxFont;->c()Ljava/util/List;

    .line 17
    .line 18
    .line 19
    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 20
    :goto_0
    if-eqz v0, :cond_1

    .line 21
    .line 22
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    const/4 v2, 0x6

    .line 27
    if-ne v1, v2, :cond_1

    .line 28
    .line 29
    new-instance v3, Lcom/tom_roush/pdfbox/util/Matrix;

    .line 30
    .line 31
    const/4 v1, 0x0

    .line 32
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    check-cast v1, Ljava/lang/Number;

    .line 37
    .line 38
    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    .line 39
    .line 40
    .line 41
    move-result v4

    .line 42
    const/4 v1, 0x1

    .line 43
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v1

    .line 47
    check-cast v1, Ljava/lang/Number;

    .line 48
    .line 49
    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    .line 50
    .line 51
    .line 52
    move-result v5

    .line 53
    const/4 v1, 0x2

    .line 54
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object v1

    .line 58
    check-cast v1, Ljava/lang/Number;

    .line 59
    .line 60
    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    .line 61
    .line 62
    .line 63
    move-result v6

    .line 64
    const/4 v1, 0x3

    .line 65
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v1

    .line 69
    check-cast v1, Ljava/lang/Number;

    .line 70
    .line 71
    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    .line 72
    .line 73
    .line 74
    move-result v7

    .line 75
    const/4 v1, 0x4

    .line 76
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object v1

    .line 80
    check-cast v1, Ljava/lang/Number;

    .line 81
    .line 82
    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    .line 83
    .line 84
    .line 85
    move-result v8

    .line 86
    const/4 v1, 0x5

    .line 87
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    move-result-object v0

    .line 91
    check-cast v0, Ljava/lang/Number;

    .line 92
    .line 93
    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    .line 94
    .line 95
    .line 96
    move-result v9

    .line 97
    invoke-direct/range {v3 .. v9}, Lcom/tom_roush/pdfbox/util/Matrix;-><init>(FFFFFF)V

    .line 98
    .line 99
    .line 100
    iput-object v3, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->v:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 101
    .line 102
    goto :goto_1

    .line 103
    :cond_1
    new-instance v4, Lcom/tom_roush/pdfbox/util/Matrix;

    .line 104
    .line 105
    const/4 v9, 0x0

    .line 106
    const/4 v10, 0x0

    .line 107
    const v5, 0x3a83126f    # 0.001f

    .line 108
    .line 109
    .line 110
    const/4 v6, 0x0

    .line 111
    const/4 v7, 0x0

    .line 112
    const v8, 0x3a83126f    # 0.001f

    .line 113
    .line 114
    .line 115
    invoke-direct/range {v4 .. v10}, Lcom/tom_roush/pdfbox/util/Matrix;-><init>(FFFFFF)V

    .line 116
    .line 117
    .line 118
    iput-object v4, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->v:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 119
    .line 120
    goto :goto_1

    .line 121
    :catch_0
    new-instance v5, Lcom/tom_roush/pdfbox/util/Matrix;

    .line 122
    .line 123
    const/4 v10, 0x0

    .line 124
    const/4 v11, 0x0

    .line 125
    const v6, 0x3a83126f    # 0.001f

    .line 126
    .line 127
    .line 128
    const/4 v7, 0x0

    .line 129
    const/4 v8, 0x0

    .line 130
    const v9, 0x3a83126f    # 0.001f

    .line 131
    .line 132
    .line 133
    invoke-direct/range {v5 .. v11}, Lcom/tom_roush/pdfbox/util/Matrix;-><init>(FFFFFF)V

    .line 134
    .line 135
    .line 136
    return-object v5

    .line 137
    :cond_2
    :goto_1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->v:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 138
    .line 139
    return-object p0
.end method

.method public final e()Lcom/tom_roush/fontbox/util/BoundingBox;
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->x:Lcom/tom_roush/fontbox/util/BoundingBox;

    .line 2
    .line 3
    if-nez v0, :cond_3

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
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    const/4 v2, 0x0

    .line 24
    cmpl-float v1, v1, v2

    .line 25
    .line 26
    if-nez v1, :cond_0

    .line 27
    .line 28
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 29
    .line 30
    .line 31
    move-result v1

    .line 32
    cmpl-float v1, v1, v2

    .line 33
    .line 34
    if-nez v1, :cond_0

    .line 35
    .line 36
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->h()F

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    cmpl-float v1, v1, v2

    .line 41
    .line 42
    if-nez v1, :cond_0

    .line 43
    .line 44
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    .line 45
    .line 46
    .line 47
    move-result v1

    .line 48
    cmpl-float v1, v1, v2

    .line 49
    .line 50
    if-eqz v1, :cond_1

    .line 51
    .line 52
    :cond_0
    new-instance v1, Lcom/tom_roush/fontbox/util/BoundingBox;

    .line 53
    .line 54
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 55
    .line 56
    .line 57
    move-result v2

    .line 58
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 59
    .line 60
    .line 61
    move-result v3

    .line 62
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->h()F

    .line 63
    .line 64
    .line 65
    move-result v4

    .line 66
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    .line 67
    .line 68
    .line 69
    move-result v0

    .line 70
    invoke-direct {v1, v2, v3, v4, v0}, Lcom/tom_roush/fontbox/util/BoundingBox;-><init>(FFFF)V

    .line 71
    .line 72
    .line 73
    goto :goto_0

    .line 74
    :cond_1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->r:Lcom/tom_roush/fontbox/cff/CFFCIDFont;

    .line 75
    .line 76
    if-eqz v0, :cond_2

    .line 77
    .line 78
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/cff/CFFFont;->d()Lcom/tom_roush/fontbox/util/BoundingBox;

    .line 79
    .line 80
    .line 81
    move-result-object v1

    .line 82
    goto :goto_0

    .line 83
    :cond_2
    :try_start_0
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->s:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 84
    .line 85
    invoke-interface {v0}, Lcom/tom_roush/fontbox/FontBoxFont;->d()Lcom/tom_roush/fontbox/util/BoundingBox;

    .line 86
    .line 87
    .line 88
    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 89
    goto :goto_0

    .line 90
    :catch_0
    new-instance v1, Lcom/tom_roush/fontbox/util/BoundingBox;

    .line 91
    .line 92
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 93
    .line 94
    .line 95
    :goto_0
    iput-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->x:Lcom/tom_roush/fontbox/util/BoundingBox;

    .line 96
    .line 97
    :cond_3
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->x:Lcom/tom_roush/fontbox/util/BoundingBox;

    .line 98
    .line 99
    return-object p0
.end method

.method public final f(I)F
    .locals 3

    .line 1
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->j(I)I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->r:Lcom/tom_roush/fontbox/cff/CFFCIDFont;

    .line 6
    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->C(I)Lcom/tom_roush/fontbox/cff/Type2CharString;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-virtual {p1}, Lcom/tom_roush/fontbox/cff/Type1CharString;->b()I

    .line 14
    .line 15
    .line 16
    move-result p1

    .line 17
    :goto_0
    int-to-float p1, p1

    .line 18
    goto :goto_1

    .line 19
    :cond_0
    iget-boolean v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->t:Z

    .line 20
    .line 21
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->s:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 22
    .line 23
    if-eqz v1, :cond_1

    .line 24
    .line 25
    instance-of v1, v2, Lcom/tom_roush/fontbox/cff/CFFType1Font;

    .line 26
    .line 27
    if-eqz v1, :cond_1

    .line 28
    .line 29
    check-cast v2, Lcom/tom_roush/fontbox/cff/CFFType1Font;

    .line 30
    .line 31
    invoke-virtual {v2, v0}, Lcom/tom_roush/fontbox/cff/CFFType1Font;->e(I)Lcom/tom_roush/fontbox/cff/Type2CharString;

    .line 32
    .line 33
    .line 34
    move-result-object p1

    .line 35
    invoke-virtual {p1}, Lcom/tom_roush/fontbox/cff/Type1CharString;->b()I

    .line 36
    .line 37
    .line 38
    move-result p1

    .line 39
    goto :goto_0

    .line 40
    :cond_1
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->B(I)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    invoke-interface {v2, p1}, Lcom/tom_roush/fontbox/FontBoxFont;->m(Ljava/lang/String;)F

    .line 45
    .line 46
    .line 47
    move-result p1

    .line 48
    :goto_1
    new-instance v0, Landroid/graphics/PointF;

    .line 49
    .line 50
    const/4 v1, 0x0

    .line 51
    invoke-direct {v0, p1, v1}, Landroid/graphics/PointF;-><init>(FF)V

    .line 52
    .line 53
    .line 54
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->w:Li3;

    .line 55
    .line 56
    invoke-virtual {p0, v0, v0}, Li3;->h(Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    .line 57
    .line 58
    .line 59
    iget p0, v0, Landroid/graphics/PointF;->x:F

    .line 60
    .line 61
    return p0
.end method

.method public final h(I)Landroid/graphics/Path;
    .locals 3

    .line 1
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->j(I)I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    iget-boolean v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->t:Z

    .line 6
    .line 7
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->y:[I

    .line 8
    .line 9
    if-eqz v2, :cond_0

    .line 10
    .line 11
    if-eqz v1, :cond_0

    .line 12
    .line 13
    aget v0, v2, v0

    .line 14
    .line 15
    :cond_0
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->C(I)Lcom/tom_roush/fontbox/cff/Type2CharString;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    if-eqz v2, :cond_1

    .line 20
    .line 21
    invoke-virtual {v2}, Lcom/tom_roush/fontbox/cff/Type1CharString;->a()Landroid/graphics/Path;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    return-object p0

    .line 26
    :cond_1
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->s:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 27
    .line 28
    if-eqz v1, :cond_2

    .line 29
    .line 30
    instance-of v1, v2, Lcom/tom_roush/fontbox/cff/CFFType1Font;

    .line 31
    .line 32
    if-eqz v1, :cond_2

    .line 33
    .line 34
    check-cast v2, Lcom/tom_roush/fontbox/cff/CFFType1Font;

    .line 35
    .line 36
    invoke-virtual {v2, v0}, Lcom/tom_roush/fontbox/cff/CFFType1Font;->e(I)Lcom/tom_roush/fontbox/cff/Type2CharString;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/cff/Type1CharString;->a()Landroid/graphics/Path;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    return-object p0

    .line 45
    :cond_2
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->B(I)Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    invoke-interface {v2, p0}, Lcom/tom_roush/fontbox/FontBoxFont;->n(Ljava/lang/String;)Landroid/graphics/Path;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    return-object p0
.end method

.method public final i()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->t:Z

    .line 2
    .line 3
    return p0
.end method

.method public final j(I)I
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;->c:Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;->s:Lcom/tom_roush/fontbox/cmap/CMap;

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/cmap/CMap;->b(I)I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method

.method public final k(I)I
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->j(I)I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->r:Lcom/tom_roush/fontbox/cff/CFFCIDFont;

    .line 6
    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    iget-object p0, p0, Lcom/tom_roush/fontbox/cff/CFFFont;->k:Lcom/tom_roush/fontbox/cff/CFFCharset;

    .line 10
    .line 11
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/cff/CFFCharset;->c(I)I

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    return p0

    .line 16
    :cond_0
    return p1
.end method

.method public final l(I)[B
    .locals 0

    .line 1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    .line 4
    .line 5
    .line 6
    throw p0
.end method

.method public final o()F
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->u:Ljava/lang/Float;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const/high16 v0, 0x43fa0000    # 500.0f

    .line 6
    .line 7
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->u:Ljava/lang/Float;

    .line 12
    .line 13
    :cond_0
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType0;->u:Ljava/lang/Float;

    .line 14
    .line 15
    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    return p0
.end method
