.class public Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;
.super Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final B:Ljava/util/HashMap;

.field public static final C:Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;

.field public static final D:Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;

.field public static final E:Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;

.field public static final F:Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;


# instance fields
.field public final A:Ljava/util/AbstractMap;

.field public final v:Lcom/tom_roush/fontbox/FontBoxFont;

.field public final w:Z

.field public x:Lcom/tom_roush/pdfbox/util/Matrix;

.field public final y:Li3;

.field public z:Lcom/tom_roush/fontbox/util/BoundingBox;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->B:Ljava/util/HashMap;

    .line 7
    .line 8
    const-string v1, "ff"

    .line 9
    .line 10
    const-string v2, "f_f"

    .line 11
    .line 12
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    const-string v1, "ffi"

    .line 16
    .line 17
    const-string v2, "f_f_i"

    .line 18
    .line 19
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    const-string v1, "ffl"

    .line 23
    .line 24
    const-string v2, "f_f_l"

    .line 25
    .line 26
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    const-string v1, "fi"

    .line 30
    .line 31
    const-string v2, "f_i"

    .line 32
    .line 33
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    const-string v1, "fl"

    .line 37
    .line 38
    const-string v2, "f_l"

    .line 39
    .line 40
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    const-string v1, "st"

    .line 44
    .line 45
    const-string v2, "s_t"

    .line 46
    .line 47
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    const-string v1, "IJ"

    .line 51
    .line 52
    const-string v2, "I_J"

    .line 53
    .line 54
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    const-string v1, "ij"

    .line 58
    .line 59
    const-string v2, "i_j"

    .line 60
    .line 61
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    const-string v1, "ellipsis"

    .line 65
    .line 66
    const-string v2, "elipsis"

    .line 67
    .line 68
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;

    .line 72
    .line 73
    const-string v1, "Times-Roman"

    .line 74
    .line 75
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;-><init>(Ljava/lang/String;)V

    .line 76
    .line 77
    .line 78
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;

    .line 79
    .line 80
    const-string v1, "Times-Bold"

    .line 81
    .line 82
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;-><init>(Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;

    .line 86
    .line 87
    const-string v1, "Times-Italic"

    .line 88
    .line 89
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;-><init>(Ljava/lang/String;)V

    .line 90
    .line 91
    .line 92
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;

    .line 93
    .line 94
    const-string v1, "Times-BoldItalic"

    .line 95
    .line 96
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;-><init>(Ljava/lang/String;)V

    .line 97
    .line 98
    .line 99
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;

    .line 100
    .line 101
    const-string v1, "Helvetica"

    .line 102
    .line 103
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;-><init>(Ljava/lang/String;)V

    .line 104
    .line 105
    .line 106
    sput-object v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->C:Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;

    .line 107
    .line 108
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;

    .line 109
    .line 110
    const-string v1, "Helvetica-Bold"

    .line 111
    .line 112
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;-><init>(Ljava/lang/String;)V

    .line 113
    .line 114
    .line 115
    sput-object v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->D:Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;

    .line 116
    .line 117
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;

    .line 118
    .line 119
    const-string v1, "Helvetica-Oblique"

    .line 120
    .line 121
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;-><init>(Ljava/lang/String;)V

    .line 122
    .line 123
    .line 124
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;

    .line 125
    .line 126
    const-string v1, "Helvetica-BoldOblique"

    .line 127
    .line 128
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;-><init>(Ljava/lang/String;)V

    .line 129
    .line 130
    .line 131
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;

    .line 132
    .line 133
    const-string v1, "Courier"

    .line 134
    .line 135
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;-><init>(Ljava/lang/String;)V

    .line 136
    .line 137
    .line 138
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;

    .line 139
    .line 140
    const-string v1, "Courier-Bold"

    .line 141
    .line 142
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;-><init>(Ljava/lang/String;)V

    .line 143
    .line 144
    .line 145
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;

    .line 146
    .line 147
    const-string v1, "Courier-Oblique"

    .line 148
    .line 149
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;-><init>(Ljava/lang/String;)V

    .line 150
    .line 151
    .line 152
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;

    .line 153
    .line 154
    const-string v1, "Courier-BoldOblique"

    .line 155
    .line 156
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;-><init>(Ljava/lang/String;)V

    .line 157
    .line 158
    .line 159
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;

    .line 160
    .line 161
    const-string v1, "Symbol"

    .line 162
    .line 163
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;-><init>(Ljava/lang/String;)V

    .line 164
    .line 165
    .line 166
    sput-object v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->E:Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;

    .line 167
    .line 168
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;

    .line 169
    .line 170
    const-string v1, "ZapfDingbats"

    .line 171
    .line 172
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;-><init>(Ljava/lang/String;)V

    .line 173
    .line 174
    .line 175
    sput-object v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->F:Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;

    .line 176
    .line 177
    return-void
.end method

.method public constructor <init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V
    .locals 9

    .line 1
    const-string v0, "Invalid length data, actual length: "

    .line 2
    .line 3
    invoke-direct {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 4
    .line 5
    .line 6
    new-instance p1, Ljava/util/HashMap;

    .line 7
    .line 8
    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 9
    .line 10
    .line 11
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->A:Ljava/util/AbstractMap;

    .line 12
    .line 13
    iget-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->l:Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    .line 14
    .line 15
    const/4 v1, 0x0

    .line 16
    const-string v2, "PdfBox-Android"

    .line 17
    .line 18
    const/4 v3, 0x0

    .line 19
    if-eqz p1, :cond_5

    .line 20
    .line 21
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->e()Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 22
    .line 23
    .line 24
    move-result-object v4

    .line 25
    if-eqz v4, :cond_0

    .line 26
    .line 27
    const-string v4, "/FontFile3 for Type1 font not supported"

    .line 28
    .line 29
    invoke-static {v2, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    .line 31
    .line 32
    :cond_0
    iget-object v4, p1, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 33
    .line 34
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->O1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 35
    .line 36
    invoke-virtual {v4, v5}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 37
    .line 38
    .line 39
    move-result-object v4

    .line 40
    instance-of v5, v4, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 41
    .line 42
    if-eqz v5, :cond_1

    .line 43
    .line 44
    new-instance v5, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 45
    .line 46
    check-cast v4, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 47
    .line 48
    invoke-direct {v5, v4}, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;-><init>(Lcom/tom_roush/pdfbox/cos/COSStream;)V

    .line 49
    .line 50
    .line 51
    goto :goto_0

    .line 52
    :cond_1
    move-object v5, v3

    .line 53
    :goto_0
    if-eqz v5, :cond_5

    .line 54
    .line 55
    :try_start_0
    iget-object v4, v5, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 56
    .line 57
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->L2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 58
    .line 59
    const/4 v7, -0x1

    .line 60
    invoke-virtual {v4, v6, v3, v7}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 61
    .line 62
    .line 63
    move-result v6

    .line 64
    sget-object v8, Lcom/tom_roush/pdfbox/cos/COSName;->M2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 65
    .line 66
    invoke-virtual {v4, v8, v3, v7}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 67
    .line 68
    .line 69
    move-result v4

    .line 70
    invoke-virtual {v5}, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->e()[B

    .line 71
    .line 72
    .line 73
    move-result-object v5

    .line 74
    array-length v7, v5

    .line 75
    if-eqz v7, :cond_4

    .line 76
    .line 77
    invoke-virtual {p0, v6, v5}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->T(I[B)I

    .line 78
    .line 79
    .line 80
    move-result v6

    .line 81
    invoke-virtual {p0, v5, v6, v4}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->U([BII)I

    .line 82
    .line 83
    .line 84
    move-result v4

    .line 85
    aget-byte v7, v5, v1

    .line 86
    .line 87
    and-int/lit16 v7, v7, 0xff

    .line 88
    .line 89
    const/16 v8, 0x80

    .line 90
    .line 91
    if-ne v7, v8, :cond_2

    .line 92
    .line 93
    invoke-static {v5}, Lcom/tom_roush/fontbox/type1/Type1Font;->f([B)Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 94
    .line 95
    .line 96
    move-result-object v3

    .line 97
    goto :goto_2

    .line 98
    :catch_0
    move-exception v0

    .line 99
    goto :goto_1

    .line 100
    :cond_2
    if-ltz v6, :cond_3

    .line 101
    .line 102
    add-int v7, v6, v4

    .line 103
    .line 104
    if-gt v6, v7, :cond_3

    .line 105
    .line 106
    invoke-static {v5, v1, v6}, Ljava/util/Arrays;->copyOfRange([BII)[B

    .line 107
    .line 108
    .line 109
    move-result-object v0

    .line 110
    invoke-static {v5, v6, v7}, Ljava/util/Arrays;->copyOfRange([BII)[B

    .line 111
    .line 112
    .line 113
    move-result-object v5

    .line 114
    if-lez v6, :cond_5

    .line 115
    .line 116
    if-lez v4, :cond_5

    .line 117
    .line 118
    invoke-static {v0, v5}, Lcom/tom_roush/fontbox/type1/Type1Font;->h([B[B)Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 119
    .line 120
    .line 121
    move-result-object v3

    .line 122
    goto :goto_2

    .line 123
    :cond_3
    new-instance v7, Ljava/io/IOException;

    .line 124
    .line 125
    new-instance v8, Ljava/lang/StringBuilder;

    .line 126
    .line 127
    invoke-direct {v8, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 128
    .line 129
    .line 130
    array-length v0, v5

    .line 131
    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 132
    .line 133
    .line 134
    const-string v0, ", /Length1: "

    .line 135
    .line 136
    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 137
    .line 138
    .line 139
    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 140
    .line 141
    .line 142
    const-string v0, ", /Length2: "

    .line 143
    .line 144
    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 145
    .line 146
    .line 147
    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 148
    .line 149
    .line 150
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 151
    .line 152
    .line 153
    move-result-object v0

    .line 154
    invoke-direct {v7, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 155
    .line 156
    .line 157
    throw v7

    .line 158
    :cond_4
    new-instance v0, Ljava/io/IOException;

    .line 159
    .line 160
    const-string v4, "Font data unavailable"

    .line 161
    .line 162
    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 163
    .line 164
    .line 165
    throw v0
    :try_end_0
    .catch Lcom/tom_roush/fontbox/type1/DamagedFontException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 166
    :goto_1
    new-instance v4, Ljava/lang/StringBuilder;

    .line 167
    .line 168
    const-string v5, "Can\'t read the embedded Type1 font "

    .line 169
    .line 170
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 171
    .line 172
    .line 173
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->f()Ljava/lang/String;

    .line 174
    .line 175
    .line 176
    move-result-object v5

    .line 177
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 178
    .line 179
    .line 180
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 181
    .line 182
    .line 183
    move-result-object v4

    .line 184
    invoke-static {v2, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 185
    .line 186
    .line 187
    goto :goto_2

    .line 188
    :catch_1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 189
    .line 190
    const-string v4, "Can\'t read damaged embedded Type1 font "

    .line 191
    .line 192
    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 193
    .line 194
    .line 195
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->f()Ljava/lang/String;

    .line 196
    .line 197
    .line 198
    move-result-object v4

    .line 199
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 200
    .line 201
    .line 202
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 203
    .line 204
    .line 205
    move-result-object v0

    .line 206
    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    .line 208
    .line 209
    :cond_5
    :goto_2
    if-eqz v3, :cond_6

    .line 210
    .line 211
    const/4 v1, 0x1

    .line 212
    :cond_6
    iput-boolean v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->w:Z

    .line 213
    .line 214
    if-eqz v3, :cond_7

    .line 215
    .line 216
    iput-object v3, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->v:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 217
    .line 218
    goto :goto_3

    .line 219
    :cond_7
    invoke-static {}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMappers;->a()Lcom/tom_roush/pdfbox/pdmodel/font/FontMapper;

    .line 220
    .line 221
    .line 222
    move-result-object v0

    .line 223
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->R()Ljava/lang/String;

    .line 224
    .line 225
    .line 226
    move-result-object v1

    .line 227
    check-cast v0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;

    .line 228
    .line 229
    invoke-virtual {v0, v1, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->i(Ljava/lang/String;Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;)Lcom/tom_roush/pdfbox/pdmodel/font/FontMapping;

    .line 230
    .line 231
    .line 232
    move-result-object p1

    .line 233
    iget-object v0, p1, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapping;->a:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 234
    .line 235
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->v:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 236
    .line 237
    iget-boolean p1, p1, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapping;->b:Z

    .line 238
    .line 239
    if-eqz p1, :cond_8

    .line 240
    .line 241
    new-instance p1, Ljava/lang/StringBuilder;

    .line 242
    .line 243
    const-string v1, "Using fallback font "

    .line 244
    .line 245
    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 246
    .line 247
    .line 248
    invoke-interface {v0}, Lcom/tom_roush/fontbox/FontBoxFont;->getName()Ljava/lang/String;

    .line 249
    .line 250
    .line 251
    move-result-object v0

    .line 252
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 253
    .line 254
    .line 255
    const-string v0, " for "

    .line 256
    .line 257
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 258
    .line 259
    .line 260
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->R()Ljava/lang/String;

    .line 261
    .line 262
    .line 263
    move-result-object v0

    .line 264
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 265
    .line 266
    .line 267
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 268
    .line 269
    .line 270
    move-result-object p1

    .line 271
    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 272
    .line 273
    .line 274
    :cond_8
    :goto_3
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->O()V

    .line 275
    .line 276
    .line 277
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->c()Lcom/tom_roush/pdfbox/util/Matrix;

    .line 278
    .line 279
    .line 280
    move-result-object p1

    .line 281
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/util/Matrix;->c()Li3;

    .line 282
    .line 283
    .line 284
    move-result-object p1

    .line 285
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->y:Li3;

    .line 286
    .line 287
    const-wide v0, 0x408f400000000000L    # 1000.0

    .line 288
    .line 289
    .line 290
    .line 291
    .line 292
    invoke-virtual {p1, v0, v1, v0, v1}, Li3;->f(DD)V

    .line 293
    .line 294
    .line 295
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 3

    .line 296
    invoke-direct {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;-><init>(Ljava/lang/String;)V

    .line 297
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->K4:Lcom/tom_roush/pdfbox/cos/COSName;

    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->Z4:Lcom/tom_roush/pdfbox/cos/COSName;

    invoke-virtual {v0, v1, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 298
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->N:Lcom/tom_roush/pdfbox/cos/COSName;

    invoke-virtual {v0, v1, p1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->V(Lcom/tom_roush/pdfbox/cos/COSName;Ljava/lang/String;)V

    .line 299
    const-string v0, "ZapfDingbats"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 300
    sget-object p1, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/ZapfDingbatsEncoding;->l:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/ZapfDingbatsEncoding;

    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->r:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;

    goto :goto_0

    .line 301
    :cond_0
    const-string v0, "Symbol"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 302
    sget-object p1, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/SymbolEncoding;->l:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/SymbolEncoding;

    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->r:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;

    goto :goto_0

    .line 303
    :cond_1
    sget-object p1, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/WinAnsiEncoding;->l:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/WinAnsiEncoding;

    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->r:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;

    .line 304
    iget-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->v1:Lcom/tom_roush/pdfbox/cos/COSName;

    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->m5:Lcom/tom_roush/pdfbox/cos/COSName;

    invoke-virtual {p1, v0, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 305
    :goto_0
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->A:Ljava/util/AbstractMap;

    .line 306
    invoke-static {}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMappers;->a()Lcom/tom_roush/pdfbox/pdmodel/font/FontMapper;

    move-result-object p1

    .line 307
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->R()Ljava/lang/String;

    move-result-object v0

    .line 308
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->l:Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    .line 309
    check-cast p1, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;

    invoke-virtual {p1, v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->i(Ljava/lang/String;Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;)Lcom/tom_roush/pdfbox/pdmodel/font/FontMapping;

    move-result-object p1

    .line 310
    iget-object v0, p1, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapping;->a:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 311
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->v:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 312
    iget-boolean p1, p1, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapping;->b:Z

    if-eqz p1, :cond_2

    .line 313
    :try_start_0
    invoke-interface {v0}, Lcom/tom_roush/fontbox/FontBoxFont;->getName()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 314
    :catch_0
    const-string p1, "?"

    .line 315
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Using fallback font "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " for base font "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->R()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "PdfBox-Android"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    const/4 p1, 0x0

    .line 316
    iput-boolean p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->w:Z

    .line 317
    new-instance p1, Li3;

    invoke-direct {p1}, Li3;-><init>()V

    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->y:Li3;

    return-void
.end method

.method public static Q(I[B)I
    .locals 3

    .line 1
    :goto_0
    if-lez p0, :cond_3

    .line 2
    .line 3
    aget-byte v0, p1, p0

    .line 4
    .line 5
    const/16 v1, 0x65

    .line 6
    .line 7
    if-ne v0, v1, :cond_2

    .line 8
    .line 9
    add-int/lit8 v0, p0, 0x1

    .line 10
    .line 11
    aget-byte v0, p1, v0

    .line 12
    .line 13
    const/16 v2, 0x78

    .line 14
    .line 15
    if-ne v0, v2, :cond_2

    .line 16
    .line 17
    add-int/lit8 v0, p0, 0x2

    .line 18
    .line 19
    aget-byte v0, p1, v0

    .line 20
    .line 21
    if-ne v0, v1, :cond_2

    .line 22
    .line 23
    add-int/lit8 v0, p0, 0x3

    .line 24
    .line 25
    aget-byte v0, p1, v0

    .line 26
    .line 27
    const/16 v1, 0x63

    .line 28
    .line 29
    if-ne v0, v1, :cond_2

    .line 30
    .line 31
    add-int/lit8 p0, p0, 0x4

    .line 32
    .line 33
    :goto_1
    array-length v0, p1

    .line 34
    if-ge p0, v0, :cond_1

    .line 35
    .line 36
    aget-byte v0, p1, p0

    .line 37
    .line 38
    const/16 v1, 0xd

    .line 39
    .line 40
    if-eq v0, v1, :cond_0

    .line 41
    .line 42
    const/16 v1, 0xa

    .line 43
    .line 44
    if-eq v0, v1, :cond_0

    .line 45
    .line 46
    const/16 v1, 0x20

    .line 47
    .line 48
    if-eq v0, v1, :cond_0

    .line 49
    .line 50
    const/16 v1, 0x9

    .line 51
    .line 52
    if-ne v0, v1, :cond_1

    .line 53
    .line 54
    :cond_0
    add-int/lit8 p0, p0, 0x1

    .line 55
    .line 56
    goto :goto_1

    .line 57
    :cond_1
    return p0

    .line 58
    :cond_2
    add-int/lit8 p0, p0, -0x1

    .line 59
    .line 60
    goto :goto_0

    .line 61
    :cond_3
    return p0
.end method


# virtual methods
.method public final H(Ljava/io/ByteArrayInputStream;)I
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public final L(Ljava/lang/String;)Landroid/graphics/Path;
    .locals 1

    .line 1
    const-string v0, ".notdef"

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    iget-boolean v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->w:Z

    .line 10
    .line 11
    if-nez v0, :cond_0

    .line 12
    .line 13
    new-instance p0, Landroid/graphics/Path;

    .line 14
    .line 15
    invoke-direct {p0}, Landroid/graphics/Path;-><init>()V

    .line 16
    .line 17
    .line 18
    return-object p0

    .line 19
    :cond_0
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->v:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 20
    .line 21
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->S(Ljava/lang/String;)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    invoke-interface {v0, p0}, Lcom/tom_roush/fontbox/FontBoxFont;->n(Ljava/lang/String;)Landroid/graphics/Path;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    return-object p0
.end method

.method public final N(Ljava/lang/String;)Z
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->v:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->S(Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-interface {v0, p0}, Lcom/tom_roush/fontbox/FontBoxFont;->g(Ljava/lang/String;)Z

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    return p0
.end method

.method public final P()Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->w:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->k:Lcom/tom_roush/fontbox/afm/FontMetrics;

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    new-instance p0, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Type1Encoding;

    .line 10
    .line 11
    invoke-direct {p0, v0}, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Type1Encoding;-><init>(Lcom/tom_roush/fontbox/afm/FontMetrics;)V

    .line 12
    .line 13
    .line 14
    return-object p0

    .line 15
    :cond_0
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->v:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 16
    .line 17
    instance-of v0, p0, Lcom/tom_roush/fontbox/EncodedFont;

    .line 18
    .line 19
    if-eqz v0, :cond_1

    .line 20
    .line 21
    check-cast p0, Lcom/tom_roush/fontbox/EncodedFont;

    .line 22
    .line 23
    invoke-interface {p0}, Lcom/tom_roush/fontbox/EncodedFont;->a()Lcom/tom_roush/fontbox/encoding/Encoding;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    invoke-static {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Type1Encoding;->h(Lcom/tom_roush/fontbox/encoding/Encoding;)Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Type1Encoding;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    return-object p0

    .line 32
    :cond_1
    sget-object p0, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/StandardEncoding;->l:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/StandardEncoding;

    .line 33
    .line 34
    return-object p0
.end method

.method public final R()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 2
    .line 3
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->N:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->O(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method

.method public final S(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 1
    iget-boolean v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->w:Z

    .line 2
    .line 3
    if-nez v0, :cond_4

    .line 4
    .line 5
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->v:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 6
    .line 7
    invoke-interface {v0, p1}, Lcom/tom_roush/fontbox/FontBoxFont;->g(Ljava/lang/String;)Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-eqz v1, :cond_0

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    sget-object v1, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->B:Ljava/util/HashMap;

    .line 15
    .line 16
    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    check-cast v1, Ljava/lang/String;

    .line 21
    .line 22
    const-string v2, ".notdef"

    .line 23
    .line 24
    if-eqz v1, :cond_1

    .line 25
    .line 26
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result v3

    .line 30
    if-nez v3, :cond_1

    .line 31
    .line 32
    invoke-interface {v0, v1}, Lcom/tom_roush/fontbox/FontBoxFont;->g(Ljava/lang/String;)Z

    .line 33
    .line 34
    .line 35
    move-result v3

    .line 36
    if-eqz v3, :cond_1

    .line 37
    .line 38
    return-object v1

    .line 39
    :cond_1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->s:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;

    .line 40
    .line 41
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;->d(Ljava/lang/String;)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    if-eqz p0, :cond_3

    .line 46
    .line 47
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 48
    .line 49
    .line 50
    move-result v1

    .line 51
    const/4 v3, 0x1

    .line 52
    if-ne v1, v3, :cond_3

    .line 53
    .line 54
    const/4 v1, 0x0

    .line 55
    invoke-virtual {p0, v1}, Ljava/lang/String;->codePointAt(I)I

    .line 56
    .line 57
    .line 58
    move-result p0

    .line 59
    invoke-static {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/UniUtil;->a(I)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    invoke-interface {v0, p0}, Lcom/tom_roush/fontbox/FontBoxFont;->g(Ljava/lang/String;)Z

    .line 64
    .line 65
    .line 66
    move-result v1

    .line 67
    if-eqz v1, :cond_2

    .line 68
    .line 69
    return-object p0

    .line 70
    :cond_2
    const-string p0, "SymbolMT"

    .line 71
    .line 72
    invoke-interface {v0}, Lcom/tom_roush/fontbox/FontBoxFont;->getName()Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v1

    .line 76
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 77
    .line 78
    .line 79
    move-result p0

    .line 80
    if-eqz p0, :cond_3

    .line 81
    .line 82
    sget-object p0, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/SymbolEncoding;->l:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/SymbolEncoding;

    .line 83
    .line 84
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;->j:Ljava/util/HashMap;

    .line 85
    .line 86
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 87
    .line 88
    .line 89
    move-result-object p0

    .line 90
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    .line 92
    .line 93
    move-result-object p0

    .line 94
    check-cast p0, Ljava/lang/Integer;

    .line 95
    .line 96
    if-eqz p0, :cond_3

    .line 97
    .line 98
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 99
    .line 100
    .line 101
    move-result p0

    .line 102
    const p1, 0xf000

    .line 103
    .line 104
    .line 105
    add-int/2addr p0, p1

    .line 106
    invoke-static {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/UniUtil;->a(I)Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object p0

    .line 110
    invoke-interface {v0, p0}, Lcom/tom_roush/fontbox/FontBoxFont;->g(Ljava/lang/String;)Z

    .line 111
    .line 112
    .line 113
    move-result p1

    .line 114
    if-eqz p1, :cond_3

    .line 115
    .line 116
    return-object p0

    .line 117
    :cond_3
    return-object v2

    .line 118
    :cond_4
    :goto_0
    return-object p1
.end method

.method public final T(I[B)I
    .locals 2

    .line 1
    add-int/lit8 v0, p1, -0x4

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-lez v0, :cond_0

    .line 9
    .line 10
    array-length v1, p2

    .line 11
    add-int/lit8 v1, v1, -0x4

    .line 12
    .line 13
    if-le v0, v1, :cond_1

    .line 14
    .line 15
    :cond_0
    array-length v0, p2

    .line 16
    add-int/lit8 v0, v0, -0x4

    .line 17
    .line 18
    :cond_1
    invoke-static {v0, p2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->Q(I[B)I

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    if-nez v0, :cond_2

    .line 23
    .line 24
    if-lez p1, :cond_2

    .line 25
    .line 26
    array-length v0, p2

    .line 27
    add-int/lit8 v0, v0, -0x4

    .line 28
    .line 29
    invoke-static {v0, p2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->Q(I[B)I

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    :cond_2
    sub-int p2, p1, v0

    .line 34
    .line 35
    if-eqz p2, :cond_3

    .line 36
    .line 37
    if-lez v0, :cond_3

    .line 38
    .line 39
    const-string p2, "Ignored invalid Length1 "

    .line 40
    .line 41
    const-string v1, " for Type 1 font "

    .line 42
    .line 43
    invoke-static {p1, p2, v1}, Lyh;->n(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 44
    .line 45
    .line 46
    move-result-object p1

    .line 47
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->R()Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    const-string p1, "PdfBox-Android"

    .line 59
    .line 60
    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    .line 62
    .line 63
    return v0

    .line 64
    :cond_3
    return p1
.end method

.method public final U([BII)I
    .locals 2

    .line 1
    if-ltz p3, :cond_1

    .line 2
    .line 3
    array-length v0, p1

    .line 4
    sub-int/2addr v0, p2

    .line 5
    if-le p3, v0, :cond_0

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    return p3

    .line 9
    :cond_1
    :goto_0
    const-string v0, "Ignored invalid Length2 "

    .line 10
    .line 11
    const-string v1, " for Type 1 font "

    .line 12
    .line 13
    invoke-static {p3, v0, v1}, Lyh;->n(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    move-result-object p3

    .line 17
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->R()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    const-string p3, "PdfBox-Android"

    .line 29
    .line 30
    invoke-static {p3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 31
    .line 32
    .line 33
    array-length p0, p1

    .line 34
    sub-int/2addr p0, p2

    .line 35
    return p0
.end method

.method public final c()Lcom/tom_roush/pdfbox/util/Matrix;
    .locals 11

    .line 1
    sget-object v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->q:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->x:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 4
    .line 5
    if-nez v1, :cond_1

    .line 6
    .line 7
    :try_start_0
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->v:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 8
    .line 9
    invoke-interface {v1}, Lcom/tom_roush/fontbox/FontBoxFont;->c()Ljava/util/List;

    .line 10
    .line 11
    .line 12
    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 13
    goto :goto_0

    .line 14
    :catch_0
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->x:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 15
    .line 16
    const/4 v1, 0x0

    .line 17
    :goto_0
    if-eqz v1, :cond_0

    .line 18
    .line 19
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 20
    .line 21
    .line 22
    move-result v2

    .line 23
    const/4 v3, 0x6

    .line 24
    if-ne v2, v3, :cond_0

    .line 25
    .line 26
    new-instance v4, Lcom/tom_roush/pdfbox/util/Matrix;

    .line 27
    .line 28
    const/4 v0, 0x0

    .line 29
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    check-cast v0, Ljava/lang/Number;

    .line 34
    .line 35
    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    .line 36
    .line 37
    .line 38
    move-result v5

    .line 39
    const/4 v0, 0x1

    .line 40
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    check-cast v0, Ljava/lang/Number;

    .line 45
    .line 46
    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    .line 47
    .line 48
    .line 49
    move-result v6

    .line 50
    const/4 v0, 0x2

    .line 51
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    check-cast v0, Ljava/lang/Number;

    .line 56
    .line 57
    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    .line 58
    .line 59
    .line 60
    move-result v7

    .line 61
    const/4 v0, 0x3

    .line 62
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    move-result-object v0

    .line 66
    check-cast v0, Ljava/lang/Number;

    .line 67
    .line 68
    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    .line 69
    .line 70
    .line 71
    move-result v8

    .line 72
    const/4 v0, 0x4

    .line 73
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    move-result-object v0

    .line 77
    check-cast v0, Ljava/lang/Number;

    .line 78
    .line 79
    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    .line 80
    .line 81
    .line 82
    move-result v9

    .line 83
    const/4 v0, 0x5

    .line 84
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    move-result-object v0

    .line 88
    check-cast v0, Ljava/lang/Number;

    .line 89
    .line 90
    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    .line 91
    .line 92
    .line 93
    move-result v10

    .line 94
    invoke-direct/range {v4 .. v10}, Lcom/tom_roush/pdfbox/util/Matrix;-><init>(FFFFFF)V

    .line 95
    .line 96
    .line 97
    iput-object v4, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->x:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 98
    .line 99
    goto :goto_1

    .line 100
    :cond_0
    return-object v0

    .line 101
    :cond_1
    :goto_1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->x:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 102
    .line 103
    return-object p0
.end method

.method public final e()Lcom/tom_roush/fontbox/util/BoundingBox;
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->z:Lcom/tom_roush/fontbox/util/BoundingBox;

    .line 2
    .line 3
    if-nez v0, :cond_2

    .line 4
    .line 5
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->l:Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    .line 6
    .line 7
    if-eqz v0, :cond_1

    .line 8
    .line 9
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->c()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    if-eqz v0, :cond_1

    .line 14
    .line 15
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    const/4 v2, 0x0

    .line 20
    cmpl-float v1, v1, v2

    .line 21
    .line 22
    if-nez v1, :cond_0

    .line 23
    .line 24
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    cmpl-float v1, v1, v2

    .line 29
    .line 30
    if-nez v1, :cond_0

    .line 31
    .line 32
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->h()F

    .line 33
    .line 34
    .line 35
    move-result v1

    .line 36
    cmpl-float v1, v1, v2

    .line 37
    .line 38
    if-nez v1, :cond_0

    .line 39
    .line 40
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    .line 41
    .line 42
    .line 43
    move-result v1

    .line 44
    cmpl-float v1, v1, v2

    .line 45
    .line 46
    if-eqz v1, :cond_1

    .line 47
    .line 48
    :cond_0
    new-instance v1, Lcom/tom_roush/fontbox/util/BoundingBox;

    .line 49
    .line 50
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 51
    .line 52
    .line 53
    move-result v2

    .line 54
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 55
    .line 56
    .line 57
    move-result v3

    .line 58
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->h()F

    .line 59
    .line 60
    .line 61
    move-result v4

    .line 62
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    .line 63
    .line 64
    .line 65
    move-result v0

    .line 66
    invoke-direct {v1, v2, v3, v4, v0}, Lcom/tom_roush/fontbox/util/BoundingBox;-><init>(FFFF)V

    .line 67
    .line 68
    .line 69
    goto :goto_0

    .line 70
    :cond_1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->v:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 71
    .line 72
    invoke-interface {v0}, Lcom/tom_roush/fontbox/FontBoxFont;->d()Lcom/tom_roush/fontbox/util/BoundingBox;

    .line 73
    .line 74
    .line 75
    move-result-object v1

    .line 76
    :goto_0
    iput-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->z:Lcom/tom_roush/fontbox/util/BoundingBox;

    .line 77
    .line 78
    :cond_2
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->z:Lcom/tom_roush/fontbox/util/BoundingBox;

    .line 79
    .line 80
    return-object p0
.end method

.method public final f(I)F
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->r:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;

    .line 2
    .line 3
    const-string v1, ".notdef"

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;->f(I)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    goto :goto_0

    .line 12
    :cond_0
    move-object p1, v1

    .line 13
    :goto_0
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->S(Ljava/lang/String;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    iget-boolean v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->w:Z

    .line 18
    .line 19
    if-nez v0, :cond_1

    .line 20
    .line 21
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    if-eqz v0, :cond_1

    .line 26
    .line 27
    const/high16 p0, 0x437a0000    # 250.0f

    .line 28
    .line 29
    return p0

    .line 30
    :cond_1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->v:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 31
    .line 32
    invoke-interface {v0, p1}, Lcom/tom_roush/fontbox/FontBoxFont;->m(Ljava/lang/String;)F

    .line 33
    .line 34
    .line 35
    move-result p1

    .line 36
    const/4 v0, 0x2

    .line 37
    new-array v0, v0, [F

    .line 38
    .line 39
    const/4 v1, 0x0

    .line 40
    aput p1, v0, v1

    .line 41
    .line 42
    const/4 p1, 0x0

    .line 43
    const/4 v2, 0x1

    .line 44
    aput p1, v0, v2

    .line 45
    .line 46
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->y:Li3;

    .line 47
    .line 48
    invoke-virtual {p0, v0, v0}, Li3;->i([F[F)V

    .line 49
    .line 50
    .line 51
    aget p0, v0, v1

    .line 52
    .line 53
    return p0
.end method

.method public final getName()Ljava/lang/String;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->R()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public final i()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->w:Z

    .line 2
    .line 3
    return p0
.end method

.method public final k(I)[B
    .locals 8

    .line 1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->A:Ljava/util/AbstractMap;

    .line 6
    .line 7
    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    check-cast v0, [B

    .line 12
    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    return-object v0

    .line 16
    :cond_0
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->s:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;

    .line 17
    .line 18
    invoke-virtual {v0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;->a(I)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->E()Z

    .line 23
    .line 24
    .line 25
    move-result v2

    .line 26
    iget-object v3, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->r:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;

    .line 27
    .line 28
    const/4 v4, 0x0

    .line 29
    const-string v5, "U+%04X (\'%s\') is not available in the font %s (generic: %s), encoding: %s"

    .line 30
    .line 31
    const-string v6, ".notdef"

    .line 32
    .line 33
    iget-object v7, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->v:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 34
    .line 35
    if-eqz v2, :cond_3

    .line 36
    .line 37
    iget-object v2, v3, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;->j:Ljava/util/HashMap;

    .line 38
    .line 39
    invoke-virtual {v2, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    move-result v2

    .line 43
    if-eqz v2, :cond_2

    .line 44
    .line 45
    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 46
    .line 47
    .line 48
    move-result v2

    .line 49
    if-nez v2, :cond_1

    .line 50
    .line 51
    goto :goto_0

    .line 52
    :cond_1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 53
    .line 54
    .line 55
    move-result-object p1

    .line 56
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->R()Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object p0

    .line 60
    filled-new-array {p1, p0}, [Ljava/lang/Object;

    .line 61
    .line 62
    .line 63
    move-result-object p0

    .line 64
    const-string p1, "No glyph for U+%04X in the font %s"

    .line 65
    .line 66
    invoke-static {p1, p0}, Ls31;->h(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 67
    .line 68
    .line 69
    return-object v4

    .line 70
    :cond_2
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 71
    .line 72
    .line 73
    move-result-object p1

    .line 74
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->R()Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object v1

    .line 78
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->r:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;

    .line 79
    .line 80
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;->c()Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object p0

    .line 84
    filled-new-array {p1, v0, v1, p0}, [Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    move-result-object p0

    .line 88
    const-string p1, "U+%04X (\'%s\') is not available in the font %s, encoding: %s"

    .line 89
    .line 90
    invoke-static {p1, p0}, Ls31;->h(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 91
    .line 92
    .line 93
    return-object v4

    .line 94
    :cond_3
    iget-object v2, v3, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;->j:Ljava/util/HashMap;

    .line 95
    .line 96
    invoke-virtual {v2, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 97
    .line 98
    .line 99
    move-result v2

    .line 100
    if-eqz v2, :cond_6

    .line 101
    .line 102
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->S(Ljava/lang/String;)Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object v2

    .line 106
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 107
    .line 108
    .line 109
    move-result v3

    .line 110
    if-nez v3, :cond_5

    .line 111
    .line 112
    invoke-interface {v7, v2}, Lcom/tom_roush/fontbox/FontBoxFont;->g(Ljava/lang/String;)Z

    .line 113
    .line 114
    .line 115
    move-result v2

    .line 116
    if-eqz v2, :cond_5

    .line 117
    .line 118
    :goto_0
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->r:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;

    .line 119
    .line 120
    iget-object v2, v2, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;->j:Ljava/util/HashMap;

    .line 121
    .line 122
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 123
    .line 124
    .line 125
    move-result-object v2

    .line 126
    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    .line 128
    .line 129
    move-result-object v2

    .line 130
    check-cast v2, Ljava/lang/Integer;

    .line 131
    .line 132
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 133
    .line 134
    .line 135
    move-result v2

    .line 136
    if-ltz v2, :cond_4

    .line 137
    .line 138
    int-to-byte p0, v2

    .line 139
    const/4 v0, 0x1

    .line 140
    new-array v0, v0, [B

    .line 141
    .line 142
    const/4 v2, 0x0

    .line 143
    aput-byte p0, v0, v2

    .line 144
    .line 145
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 146
    .line 147
    .line 148
    move-result-object p0

    .line 149
    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 150
    .line 151
    .line 152
    return-object v0

    .line 153
    :cond_4
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 154
    .line 155
    .line 156
    move-result-object p1

    .line 157
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->R()Ljava/lang/String;

    .line 158
    .line 159
    .line 160
    move-result-object v1

    .line 161
    invoke-interface {v7}, Lcom/tom_roush/fontbox/FontBoxFont;->getName()Ljava/lang/String;

    .line 162
    .line 163
    .line 164
    move-result-object v2

    .line 165
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->r:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;

    .line 166
    .line 167
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;->c()Ljava/lang/String;

    .line 168
    .line 169
    .line 170
    move-result-object p0

    .line 171
    filled-new-array {p1, v0, v1, v2, p0}, [Ljava/lang/Object;

    .line 172
    .line 173
    .line 174
    move-result-object p0

    .line 175
    invoke-static {v5, p0}, Ls31;->h(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 176
    .line 177
    .line 178
    return-object v4

    .line 179
    :cond_5
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 180
    .line 181
    .line 182
    move-result-object p1

    .line 183
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->R()Ljava/lang/String;

    .line 184
    .line 185
    .line 186
    move-result-object p0

    .line 187
    invoke-interface {v7}, Lcom/tom_roush/fontbox/FontBoxFont;->getName()Ljava/lang/String;

    .line 188
    .line 189
    .line 190
    move-result-object v0

    .line 191
    filled-new-array {p1, p0, v0}, [Ljava/lang/Object;

    .line 192
    .line 193
    .line 194
    move-result-object p0

    .line 195
    const-string p1, "No glyph for U+%04X in the font %s (generic: %s)"

    .line 196
    .line 197
    invoke-static {p1, p0}, Ls31;->h(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 198
    .line 199
    .line 200
    return-object v4

    .line 201
    :cond_6
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 202
    .line 203
    .line 204
    move-result-object p1

    .line 205
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->R()Ljava/lang/String;

    .line 206
    .line 207
    .line 208
    move-result-object v1

    .line 209
    invoke-interface {v7}, Lcom/tom_roush/fontbox/FontBoxFont;->getName()Ljava/lang/String;

    .line 210
    .line 211
    .line 212
    move-result-object v2

    .line 213
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->r:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;

    .line 214
    .line 215
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;->c()Ljava/lang/String;

    .line 216
    .line 217
    .line 218
    move-result-object p0

    .line 219
    filled-new-array {p1, v0, v1, v2, p0}, [Ljava/lang/Object;

    .line 220
    .line 221
    .line 222
    move-result-object p0

    .line 223
    invoke-static {v5, p0}, Ls31;->h(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 224
    .line 225
    .line 226
    return-object v4
.end method

.method public final o()F
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->k:Lcom/tom_roush/fontbox/afm/FontMetrics;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/afm/FontMetrics;->a()F

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0

    .line 10
    :cond_0
    invoke-super {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->o()F

    .line 11
    .line 12
    .line 13
    move-result p0

    .line 14
    return p0
.end method
