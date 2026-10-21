.class public abstract Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;
.implements Lcom/tom_roush/pdfbox/pdmodel/font/PDFontLike;


# static fields
.field public static final q:Lcom/tom_roush/pdfbox/util/Matrix;


# instance fields
.field public final c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

.field public final j:Lcom/tom_roush/fontbox/cmap/CMap;

.field public final k:Lcom/tom_roush/fontbox/afm/FontMetrics;

.field public final l:Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

.field public m:Ljava/util/List;

.field public n:F

.field public o:F

.field public final p:Ljava/util/AbstractMap;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/util/Matrix;

    .line 2
    .line 3
    const/4 v5, 0x0

    .line 4
    const/4 v6, 0x0

    .line 5
    const v1, 0x3a83126f    # 0.001f

    .line 6
    .line 7
    .line 8
    const/4 v2, 0x0

    .line 9
    const/4 v3, 0x0

    .line 10
    const v4, 0x3a83126f    # 0.001f

    .line 11
    .line 12
    .line 13
    invoke-direct/range {v0 .. v6}, Lcom/tom_roush/pdfbox/util/Matrix;-><init>(FFFFFF)V

    .line 14
    .line 15
    .line 16
    sput-object v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->q:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 17
    .line 18
    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 196
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, -0x40800000    # -1.0f

    .line 197
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->o:F

    .line 198
    new-instance v0, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    invoke-direct {v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;-><init>()V

    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 199
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->X4:Lcom/tom_roush/pdfbox/cos/COSName;

    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->K1:Lcom/tom_roush/pdfbox/cos/COSName;

    invoke-virtual {v0, v1, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    const/4 v0, 0x0

    .line 200
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->j:Lcom/tom_roush/fontbox/cmap/CMap;

    .line 201
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->l:Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    .line 202
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->k:Lcom/tom_roush/fontbox/afm/FontMetrics;

    .line 203
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->p:Ljava/util/AbstractMap;

    return-void
.end method

.method public constructor <init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V
    .locals 6

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/high16 v0, -0x40800000    # -1.0f

    .line 5
    .line 6
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->o:F

    .line 7
    .line 8
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 9
    .line 10
    new-instance v0, Ljava/util/HashMap;

    .line 11
    .line 12
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 13
    .line 14
    .line 15
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->p:Ljava/util/AbstractMap;

    .line 16
    .line 17
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontLike;->getName()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    invoke-static {v0}, Lcom/tom_roush/pdfbox/pdmodel/font/Standard14Fonts;->a(Ljava/lang/String;)Lcom/tom_roush/fontbox/afm/FontMetrics;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->k:Lcom/tom_roush/fontbox/afm/FontMetrics;

    .line 26
    .line 27
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->M1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 28
    .line 29
    invoke-virtual {p1, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->C(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    const/4 v2, 0x0

    .line 34
    if-eqz v1, :cond_0

    .line 35
    .line 36
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    .line 37
    .line 38
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 39
    .line 40
    .line 41
    goto :goto_0

    .line 42
    :cond_0
    if-eqz v0, :cond_1

    .line 43
    .line 44
    invoke-static {v0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1FontEmbedder;->a(Lcom/tom_roush/fontbox/afm/FontMetrics;)Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    .line 45
    .line 46
    .line 47
    move-result-object v0

    .line 48
    goto :goto_0

    .line 49
    :cond_1
    move-object v0, v2

    .line 50
    :goto_0
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->l:Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    .line 51
    .line 52
    const-string v0, "Identity"

    .line 53
    .line 54
    const-string v1, "PdfBox-Android"

    .line 55
    .line 56
    const-string v3, "Invalid ToUnicode CMap in font "

    .line 57
    .line 58
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->R4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 59
    .line 60
    invoke-virtual {p1, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 61
    .line 62
    .line 63
    move-result-object v4

    .line 64
    if-nez v4, :cond_2

    .line 65
    .line 66
    goto/16 :goto_4

    .line 67
    .line 68
    :cond_2
    :try_start_0
    invoke-static {v4}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->G(Lcom/tom_roush/pdfbox/cos/COSBase;)Lcom/tom_roush/fontbox/cmap/CMap;

    .line 69
    .line 70
    .line 71
    move-result-object v2

    .line 72
    iget-object v4, v2, Lcom/tom_roush/fontbox/cmap/CMap;->h:Ljava/util/HashMap;

    .line 73
    .line 74
    invoke-virtual {v4}, Ljava/util/HashMap;->isEmpty()Z

    .line 75
    .line 76
    .line 77
    move-result v4

    .line 78
    if-eqz v4, :cond_6

    .line 79
    .line 80
    new-instance v4, Ljava/lang/StringBuilder;

    .line 81
    .line 82
    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontLike;->getName()Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object v3

    .line 89
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    .line 91
    .line 92
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object v3

    .line 96
    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    .line 98
    .line 99
    iget-object v3, v2, Lcom/tom_roush/fontbox/cmap/CMap;->b:Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 100
    .line 101
    const-string v4, ""

    .line 102
    .line 103
    if-eqz v3, :cond_3

    .line 104
    .line 105
    goto :goto_1

    .line 106
    :cond_3
    move-object v3, v4

    .line 107
    :goto_1
    :try_start_1
    iget-object v5, v2, Lcom/tom_roush/fontbox/cmap/CMap;->d:Ljava/lang/String;

    .line 108
    .line 109
    if-eqz v5, :cond_4

    .line 110
    .line 111
    move-object v4, v5

    .line 112
    :cond_4
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->v1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 113
    .line 114
    invoke-virtual {p1, v5}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 115
    .line 116
    .line 117
    move-result-object p1

    .line 118
    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 119
    .line 120
    .line 121
    move-result v3

    .line 122
    if-nez v3, :cond_5

    .line 123
    .line 124
    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 125
    .line 126
    .line 127
    move-result v0

    .line 128
    if-nez v0, :cond_5

    .line 129
    .line 130
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->n2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 131
    .line 132
    invoke-virtual {v0, p1}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 133
    .line 134
    .line 135
    move-result v0

    .line 136
    if-nez v0, :cond_5

    .line 137
    .line 138
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->o2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 139
    .line 140
    invoke-virtual {v0, p1}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 141
    .line 142
    .line 143
    move-result p1

    .line 144
    if-eqz p1, :cond_6

    .line 145
    .line 146
    goto :goto_2

    .line 147
    :catch_0
    move-exception p1

    .line 148
    goto :goto_3

    .line 149
    :cond_5
    :goto_2
    sget-object p1, Lcom/tom_roush/pdfbox/cos/COSName;->n2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 150
    .line 151
    iget-object p1, p1, Lcom/tom_roush/pdfbox/cos/COSName;->c:Ljava/lang/String;

    .line 152
    .line 153
    invoke-static {p1}, Lcom/tom_roush/pdfbox/pdmodel/font/CMapManager;->a(Ljava/lang/String;)Lcom/tom_roush/fontbox/cmap/CMap;

    .line 154
    .line 155
    .line 156
    move-result-object v2

    .line 157
    const-string p1, "Using predefined identity CMap instead"

    .line 158
    .line 159
    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 160
    .line 161
    .line 162
    goto :goto_4

    .line 163
    :goto_3
    new-instance v0, Ljava/lang/StringBuilder;

    .line 164
    .line 165
    const-string v3, "Could not read ToUnicode CMap in font "

    .line 166
    .line 167
    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 168
    .line 169
    .line 170
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontLike;->getName()Ljava/lang/String;

    .line 171
    .line 172
    .line 173
    move-result-object v3

    .line 174
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 175
    .line 176
    .line 177
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 178
    .line 179
    .line 180
    move-result-object v0

    .line 181
    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 182
    .line 183
    .line 184
    :cond_6
    :goto_4
    iput-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->j:Lcom/tom_roush/fontbox/cmap/CMap;

    .line 185
    .line 186
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 3

    .line 187
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, -0x40800000    # -1.0f

    .line 188
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->o:F

    .line 189
    new-instance v0, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    invoke-direct {v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;-><init>()V

    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 190
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->X4:Lcom/tom_roush/pdfbox/cos/COSName;

    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->K1:Lcom/tom_roush/pdfbox/cos/COSName;

    invoke-virtual {v0, v1, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    const/4 v0, 0x0

    .line 191
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->j:Lcom/tom_roush/fontbox/cmap/CMap;

    .line 192
    invoke-static {p1}, Lcom/tom_roush/pdfbox/pdmodel/font/Standard14Fonts;->a(Ljava/lang/String;)Lcom/tom_roush/fontbox/afm/FontMetrics;

    move-result-object v1

    iput-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->k:Lcom/tom_roush/fontbox/afm/FontMetrics;

    if-eqz v1, :cond_0

    .line 193
    invoke-static {v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1FontEmbedder;->a(Lcom/tom_roush/fontbox/afm/FontMetrics;)Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    move-result-object p1

    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->l:Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    .line 194
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->p:Ljava/util/AbstractMap;

    return-void

    .line 195
    :cond_0
    const-string p0, "No AFM for font "

    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    throw v0
.end method

.method public static G(Lcom/tom_roush/pdfbox/cos/COSBase;)Lcom/tom_roush/fontbox/cmap/CMap;
    .locals 2

    .line 1
    instance-of v0, p0, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    check-cast p0, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 6
    .line 7
    iget-object p0, p0, Lcom/tom_roush/pdfbox/cos/COSName;->c:Ljava/lang/String;

    .line 8
    .line 9
    invoke-static {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/CMapManager;->a(Ljava/lang/String;)Lcom/tom_roush/fontbox/cmap/CMap;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    return-object p0

    .line 14
    :cond_0
    instance-of v0, p0, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 15
    .line 16
    const/4 v1, 0x0

    .line 17
    if-eqz v0, :cond_1

    .line 18
    .line 19
    :try_start_0
    check-cast p0, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 20
    .line 21
    sget-object v0, Lcom/tom_roush/pdfbox/filter/DecodeOptions;->b:Lcom/tom_roush/pdfbox/filter/DecodeOptions;

    .line 22
    .line 23
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/cos/COSStream;->Z(Lcom/tom_roush/pdfbox/filter/DecodeOptions;)Lcom/tom_roush/pdfbox/cos/COSInputStream;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    sget-object p0, Lcom/tom_roush/pdfbox/pdmodel/font/CMapManager;->a:Ljava/util/concurrent/ConcurrentHashMap;

    .line 28
    .line 29
    new-instance p0, Lcom/tom_roush/fontbox/cmap/CMapParser;

    .line 30
    .line 31
    const/4 v0, 0x0

    .line 32
    invoke-direct {p0, v0}, Lcom/tom_roush/fontbox/cmap/CMapParser;-><init>(I)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0, v1}, Lcom/tom_roush/fontbox/cmap/CMapParser;->h(Ljava/io/FilterInputStream;)Lcom/tom_roush/fontbox/cmap/CMap;

    .line 36
    .line 37
    .line 38
    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 39
    invoke-static {v1}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 40
    .line 41
    .line 42
    return-object p0

    .line 43
    :catchall_0
    move-exception p0

    .line 44
    invoke-static {v1}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 45
    .line 46
    .line 47
    throw p0

    .line 48
    :cond_1
    const-string p0, "Expected Name or Stream"

    .line 49
    .line 50
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    return-object v1
.end method


# virtual methods
.method public abstract A(I)F
.end method

.method public B(Ljava/lang/String;)F
    .locals 2

    .line 1
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->l(Ljava/lang/String;)[B

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    new-instance v0, Ljava/io/ByteArrayInputStream;

    .line 6
    .line 7
    invoke-direct {v0, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 8
    .line 9
    .line 10
    const/4 p1, 0x0

    .line 11
    :goto_0
    invoke-virtual {v0}, Ljava/io/ByteArrayInputStream;->available()I

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    if-lez v1, :cond_0

    .line 16
    .line 17
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->H(Ljava/io/ByteArrayInputStream;)I

    .line 18
    .line 19
    .line 20
    move-result v1

    .line 21
    invoke-virtual {p0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->C(I)F

    .line 22
    .line 23
    .line 24
    move-result v1

    .line 25
    add-float/2addr p1, v1

    .line 26
    goto :goto_0

    .line 27
    :cond_0
    return p1
.end method

.method public C(I)F
    .locals 6

    .line 1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->p:Ljava/util/AbstractMap;

    .line 6
    .line 7
    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    check-cast v0, Ljava/lang/Float;

    .line 12
    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    return p0

    .line 20
    :cond_0
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->l5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 21
    .line 22
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 23
    .line 24
    invoke-virtual {v2, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    if-nez v0, :cond_1

    .line 29
    .line 30
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->f3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 31
    .line 32
    iget-object v3, v2, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 33
    .line 34
    invoke-interface {v3, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    if-eqz v0, :cond_4

    .line 39
    .line 40
    :cond_1
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->F1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 41
    .line 42
    const/4 v3, 0x0

    .line 43
    const/4 v4, -0x1

    .line 44
    invoke-virtual {v2, v0, v3, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 45
    .line 46
    .line 47
    move-result v0

    .line 48
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->H2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 49
    .line 50
    invoke-virtual {v2, v5, v3, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 51
    .line 52
    .line 53
    move-result v2

    .line 54
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->D()Ljava/util/List;

    .line 55
    .line 56
    .line 57
    move-result-object v3

    .line 58
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 59
    .line 60
    .line 61
    move-result v3

    .line 62
    sub-int v4, p1, v0

    .line 63
    .line 64
    const/4 v5, 0x0

    .line 65
    if-lez v3, :cond_3

    .line 66
    .line 67
    if-lt p1, v0, :cond_3

    .line 68
    .line 69
    if-gt p1, v2, :cond_3

    .line 70
    .line 71
    if-ge v4, v3, :cond_3

    .line 72
    .line 73
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->D()Ljava/util/List;

    .line 74
    .line 75
    .line 76
    move-result-object p0

    .line 77
    invoke-interface {p0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object p0

    .line 81
    check-cast p0, Ljava/lang/Float;

    .line 82
    .line 83
    if-nez p0, :cond_2

    .line 84
    .line 85
    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 86
    .line 87
    .line 88
    move-result-object p0

    .line 89
    :cond_2
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 90
    .line 91
    .line 92
    move-result-object p1

    .line 93
    invoke-interface {v1, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    .line 95
    .line 96
    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    .line 97
    .line 98
    .line 99
    move-result p0

    .line 100
    return p0

    .line 101
    :cond_3
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->s()Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    .line 102
    .line 103
    .line 104
    move-result-object v0

    .line 105
    if-eqz v0, :cond_4

    .line 106
    .line 107
    iget-object p0, v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 108
    .line 109
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->f3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 110
    .line 111
    invoke-virtual {p0, v0, v5}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->K(Lcom/tom_roush/pdfbox/cos/COSName;F)F

    .line 112
    .line 113
    .line 114
    move-result p0

    .line 115
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 116
    .line 117
    .line 118
    move-result-object v0

    .line 119
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 120
    .line 121
    .line 122
    move-result-object p1

    .line 123
    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    .line 125
    .line 126
    return p0

    .line 127
    :cond_4
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->E()Z

    .line 128
    .line 129
    .line 130
    move-result v0

    .line 131
    if-eqz v0, :cond_5

    .line 132
    .line 133
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->A(I)F

    .line 134
    .line 135
    .line 136
    move-result p0

    .line 137
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 138
    .line 139
    .line 140
    move-result-object v0

    .line 141
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 142
    .line 143
    .line 144
    move-result-object p1

    .line 145
    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    .line 147
    .line 148
    return p0

    .line 149
    :cond_5
    invoke-interface {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontLike;->f(I)F

    .line 150
    .line 151
    .line 152
    move-result p0

    .line 153
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 154
    .line 155
    .line 156
    move-result-object v0

    .line 157
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 158
    .line 159
    .line 160
    move-result-object p1

    .line 161
    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 162
    .line 163
    .line 164
    return p0
.end method

.method public final D()Ljava/util/List;
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->m:Ljava/util/List;

    .line 2
    .line 3
    if-nez v0, :cond_3

    .line 4
    .line 5
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 6
    .line 7
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->l5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 8
    .line 9
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->B(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    if-eqz v0, :cond_2

    .line 14
    .line 15
    iget-object v1, v0, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 16
    .line 17
    new-instance v2, Ljava/util/ArrayList;

    .line 18
    .line 19
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 20
    .line 21
    .line 22
    move-result v3

    .line 23
    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 24
    .line 25
    .line 26
    const/4 v3, 0x0

    .line 27
    :goto_0
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 28
    .line 29
    .line 30
    move-result v4

    .line 31
    if-ge v3, v4, :cond_1

    .line 32
    .line 33
    invoke-virtual {v0, v3}, Lcom/tom_roush/pdfbox/cos/COSArray;->C(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 34
    .line 35
    .line 36
    move-result-object v4

    .line 37
    instance-of v5, v4, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 38
    .line 39
    if-eqz v5, :cond_0

    .line 40
    .line 41
    check-cast v4, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 42
    .line 43
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 44
    .line 45
    .line 46
    move-result v4

    .line 47
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 48
    .line 49
    .line 50
    move-result-object v4

    .line 51
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 52
    .line 53
    .line 54
    goto :goto_1

    .line 55
    :cond_0
    const/4 v4, 0x0

    .line 56
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 57
    .line 58
    .line 59
    :goto_1
    add-int/lit8 v3, v3, 0x1

    .line 60
    .line 61
    goto :goto_0

    .line 62
    :cond_1
    new-instance v1, Lcom/tom_roush/pdfbox/pdmodel/common/COSArrayList;

    .line 63
    .line 64
    invoke-direct {v1, v2, v0}, Lcom/tom_roush/pdfbox/pdmodel/common/COSArrayList;-><init>(Ljava/util/ArrayList;Lcom/tom_roush/pdfbox/cos/COSArray;)V

    .line 65
    .line 66
    .line 67
    iput-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->m:Ljava/util/List;

    .line 68
    .line 69
    goto :goto_2

    .line 70
    :cond_2
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 71
    .line 72
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->m:Ljava/util/List;

    .line 73
    .line 74
    :cond_3
    :goto_2
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->m:Ljava/util/List;

    .line 75
    .line 76
    return-object p0
.end method

.method public abstract E()Z
.end method

.method public abstract F()Z
.end method

.method public abstract H(Ljava/io/ByteArrayInputStream;)I
.end method

.method public I(I)Ljava/lang/String;
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->j:Lcom/tom_roush/fontbox/cmap/CMap;

    .line 2
    .line 3
    if-eqz v0, :cond_2

    .line 4
    .line 5
    iget-object v1, v0, Lcom/tom_roush/fontbox/cmap/CMap;->h:Ljava/util/HashMap;

    .line 6
    .line 7
    iget-object v0, v0, Lcom/tom_roush/fontbox/cmap/CMap;->b:Ljava/lang/String;

    .line 8
    .line 9
    if-eqz v0, :cond_1

    .line 10
    .line 11
    const-string v2, "Identity-"

    .line 12
    .line 13
    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-eqz v0, :cond_1

    .line 18
    .line 19
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 20
    .line 21
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->R4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 22
    .line 23
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    instance-of p0, p0, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 28
    .line 29
    if-nez p0, :cond_0

    .line 30
    .line 31
    invoke-virtual {v1}, Ljava/util/HashMap;->isEmpty()Z

    .line 32
    .line 33
    .line 34
    move-result p0

    .line 35
    if-eqz p0, :cond_1

    .line 36
    .line 37
    :cond_0
    new-instance p0, Ljava/lang/String;

    .line 38
    .line 39
    int-to-char p1, p1

    .line 40
    const/4 v0, 0x1

    .line 41
    new-array v0, v0, [C

    .line 42
    .line 43
    const/4 v1, 0x0

    .line 44
    aput-char p1, v0, v1

    .line 45
    .line 46
    invoke-direct {p0, v0}, Ljava/lang/String;-><init>([C)V

    .line 47
    .line 48
    .line 49
    return-object p0

    .line 50
    :cond_1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    invoke-virtual {v1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    check-cast p0, Ljava/lang/String;

    .line 59
    .line 60
    return-object p0

    .line 61
    :cond_2
    const/4 p0, 0x0

    .line 62
    return-object p0
.end method

.method public J(ILcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->I(I)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public abstract K()Z
.end method

.method public c()Lcom/tom_roush/pdfbox/util/Matrix;
    .locals 0

    .line 1
    sget-object p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->q:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 2
    .line 3
    return-object p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 1

    .line 1
    instance-of v0, p1, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    check-cast p1, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    .line 6
    .line 7
    iget-object p1, p1, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 8
    .line 9
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 10
    .line 11
    if-ne p1, p0, :cond_0

    .line 12
    .line 13
    const/4 p0, 0x1

    .line 14
    return p0

    .line 15
    :cond_0
    const/4 p0, 0x0

    .line 16
    return p0
.end method

.method public final g()Lcom/tom_roush/pdfbox/cos/COSBase;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 2
    .line 3
    return-object p0
.end method

.method public final hashCode()I
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public abstract j(I)V
.end method

.method public abstract k(I)[B
.end method

.method public final l(Ljava/lang/String;)[B
    .locals 4

    .line 1
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 8
    .line 9
    .line 10
    move-result v2

    .line 11
    if-ge v1, v2, :cond_0

    .line 12
    .line 13
    invoke-virtual {p1, v1}, Ljava/lang/String;->codePointAt(I)I

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    invoke-virtual {p0, v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->k(I)[B

    .line 18
    .line 19
    .line 20
    move-result-object v3

    .line 21
    invoke-virtual {v0, v3}, Ljava/io/OutputStream;->write([B)V

    .line 22
    .line 23
    .line 24
    invoke-static {v2}, Ljava/lang/Character;->charCount(I)I

    .line 25
    .line 26
    .line 27
    move-result v2

    .line 28
    add-int/2addr v1, v2

    .line 29
    goto :goto_0

    .line 30
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    return-object p0
.end method

.method public o()F
    .locals 7

    .line 1
    iget v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->n:F

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    cmpl-float v2, v0, v1

    .line 5
    .line 6
    if-eqz v2, :cond_0

    .line 7
    .line 8
    return v0

    .line 9
    :cond_0
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 10
    .line 11
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->l5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 12
    .line 13
    invoke-virtual {v0, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->B(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    if-eqz v0, :cond_2

    .line 18
    .line 19
    const/4 v2, 0x0

    .line 20
    move v3, v1

    .line 21
    move v4, v3

    .line 22
    :goto_0
    iget-object v5, v0, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 23
    .line 24
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 25
    .line 26
    .line 27
    move-result v5

    .line 28
    if-ge v2, v5, :cond_3

    .line 29
    .line 30
    invoke-virtual {v0, v2}, Lcom/tom_roush/pdfbox/cos/COSArray;->C(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 31
    .line 32
    .line 33
    move-result-object v5

    .line 34
    instance-of v6, v5, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 35
    .line 36
    if-eqz v6, :cond_1

    .line 37
    .line 38
    check-cast v5, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 39
    .line 40
    invoke-virtual {v5}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 41
    .line 42
    .line 43
    move-result v5

    .line 44
    cmpl-float v6, v5, v1

    .line 45
    .line 46
    if-lez v6, :cond_1

    .line 47
    .line 48
    add-float/2addr v3, v5

    .line 49
    const/high16 v5, 0x3f800000    # 1.0f

    .line 50
    .line 51
    add-float/2addr v4, v5

    .line 52
    :cond_1
    add-int/lit8 v2, v2, 0x1

    .line 53
    .line 54
    goto :goto_0

    .line 55
    :cond_2
    move v3, v1

    .line 56
    move v4, v3

    .line 57
    :cond_3
    cmpl-float v0, v3, v1

    .line 58
    .line 59
    if-lez v0, :cond_4

    .line 60
    .line 61
    div-float v1, v3, v4

    .line 62
    .line 63
    :cond_4
    iput v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->n:F

    .line 64
    .line 65
    return v1
.end method

.method public q(I)Lcom/tom_roush/pdfbox/util/Vector;
    .locals 1

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/util/Vector;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->C(I)F

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    const/high16 p1, 0x447a0000    # 1000.0f

    .line 8
    .line 9
    div-float/2addr p0, p1

    .line 10
    const/4 p1, 0x0

    .line 11
    invoke-direct {v0, p0, p1}, Lcom/tom_roush/pdfbox/util/Vector;-><init>(FF)V

    .line 12
    .line 13
    .line 14
    return-object v0
.end method

.method public s()Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->l:Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    .line 2
    .line 3
    return-object p0
.end method

.method public t(I)Lcom/tom_roush/pdfbox/util/Vector;
    .locals 0

    .line 1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 2
    .line 3
    const-string p1, "Horizontal fonts have no position vector"

    .line 4
    .line 5
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    throw p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    const-string v1, " "

    .line 18
    .line 19
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    invoke-interface {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontLike;->getName()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    return-object p0
.end method

.method public final z()F
    .locals 4

    .line 1
    iget v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->o:F

    .line 2
    .line 3
    const/high16 v1, -0x40800000    # -1.0f

    .line 4
    .line 5
    cmpl-float v0, v0, v1

    .line 6
    .line 7
    if-nez v0, :cond_2

    .line 8
    .line 9
    const/16 v0, 0x20

    .line 10
    .line 11
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->j:Lcom/tom_roush/fontbox/cmap/CMap;

    .line 12
    .line 13
    if-eqz v1, :cond_0

    .line 14
    .line 15
    :try_start_0
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 16
    .line 17
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->R4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 18
    .line 19
    iget-object v2, v2, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 20
    .line 21
    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v2

    .line 25
    if-eqz v2, :cond_0

    .line 26
    .line 27
    iget v1, v1, Lcom/tom_roush/fontbox/cmap/CMap;->l:I

    .line 28
    .line 29
    const/4 v2, -0x1

    .line 30
    if-le v1, v2, :cond_1

    .line 31
    .line 32
    invoke-virtual {p0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->C(I)F

    .line 33
    .line 34
    .line 35
    move-result v1

    .line 36
    iput v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->o:F

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :catch_0
    move-exception v0

    .line 40
    goto :goto_1

    .line 41
    :cond_0
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->C(I)F

    .line 42
    .line 43
    .line 44
    move-result v1

    .line 45
    iput v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->o:F

    .line 46
    .line 47
    :cond_1
    :goto_0
    iget v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->o:F

    .line 48
    .line 49
    const/4 v2, 0x0

    .line 50
    cmpg-float v1, v1, v2

    .line 51
    .line 52
    if-gtz v1, :cond_2

    .line 53
    .line 54
    invoke-interface {p0, v0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontLike;->f(I)F

    .line 55
    .line 56
    .line 57
    move-result v0

    .line 58
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->o:F

    .line 59
    .line 60
    cmpg-float v0, v0, v2

    .line 61
    .line 62
    if-gtz v0, :cond_2

    .line 63
    .line 64
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->o()F

    .line 65
    .line 66
    .line 67
    move-result v0

    .line 68
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->o:F
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 69
    .line 70
    goto :goto_2

    .line 71
    :goto_1
    const-string v1, "PdfBox-Android"

    .line 72
    .line 73
    const-string v2, "Can\'t determine the width of the space character, assuming 250"

    .line 74
    .line 75
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 76
    .line 77
    .line 78
    const/high16 v0, 0x437a0000    # 250.0f

    .line 79
    .line 80
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->o:F

    .line 81
    .line 82
    :cond_2
    :goto_2
    iget p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->o:F

    .line 83
    .line 84
    return p0
.end method
