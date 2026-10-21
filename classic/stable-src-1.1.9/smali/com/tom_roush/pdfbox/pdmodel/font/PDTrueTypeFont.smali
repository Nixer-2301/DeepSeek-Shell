.class public Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;
.super Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcom/tom_roush/pdfbox/pdmodel/font/PDVectorFont;


# static fields
.field public static final D:Ljava/util/HashMap;


# instance fields
.field public final A:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

.field public final B:Z

.field public C:Lcom/tom_roush/fontbox/util/BoundingBox;

.field public v:Lcom/tom_roush/fontbox/ttf/CmapSubtable;

.field public w:Lcom/tom_roush/fontbox/ttf/CmapSubtable;

.field public x:Lcom/tom_roush/fontbox/ttf/CmapSubtable;

.field public y:Z

.field public z:Ljava/util/HashMap;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    new-instance v0, Ljava/util/HashMap;

    .line 2
    .line 3
    const/16 v1, 0xfa

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->D:Ljava/util/HashMap;

    .line 9
    .line 10
    sget-object v0, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/MacOSRomanEncoding;->n:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/MacOSRomanEncoding;

    .line 11
    .line 12
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;->c:Ljava/util/HashMap;

    .line 13
    .line 14
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    if-eqz v1, :cond_1

    .line 31
    .line 32
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    check-cast v1, Ljava/util/Map$Entry;

    .line 37
    .line 38
    sget-object v2, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->D:Ljava/util/HashMap;

    .line 39
    .line 40
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v3

    .line 44
    invoke-virtual {v2, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 45
    .line 46
    .line 47
    move-result v3

    .line 48
    if-nez v3, :cond_0

    .line 49
    .line 50
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object v3

    .line 54
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object v1

    .line 58
    invoke-virtual {v2, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    goto :goto_0

    .line 62
    :cond_1
    return-void
.end method

.method public constructor <init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V
    .locals 7

    .line 1
    invoke-direct {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 2
    .line 3
    .line 4
    const/4 p1, 0x0

    .line 5
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->v:Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 6
    .line 7
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->w:Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 8
    .line 9
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->x:Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 10
    .line 11
    const/4 v0, 0x0

    .line 12
    iput-boolean v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->y:Z

    .line 13
    .line 14
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->l:Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    .line 15
    .line 16
    const-string v2, "PdfBox-Android"

    .line 17
    .line 18
    const/4 v3, 0x1

    .line 19
    if-eqz v1, :cond_1

    .line 20
    .line 21
    iget-object v1, v1, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 22
    .line 23
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->P1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 24
    .line 25
    invoke-virtual {v1, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    instance-of v4, v1, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 30
    .line 31
    if-eqz v4, :cond_0

    .line 32
    .line 33
    new-instance v4, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 34
    .line 35
    check-cast v1, Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 36
    .line 37
    invoke-direct {v4, v1}, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;-><init>(Lcom/tom_roush/pdfbox/cos/COSStream;)V

    .line 38
    .line 39
    .line 40
    goto :goto_0

    .line 41
    :cond_0
    move-object v4, p1

    .line 42
    :goto_0
    if-eqz v4, :cond_1

    .line 43
    .line 44
    :try_start_0
    new-instance v1, Lcom/tom_roush/fontbox/ttf/TTFParser;

    .line 45
    .line 46
    invoke-direct {v1, v3, v0}, Lcom/tom_roush/fontbox/ttf/TTFParser;-><init>(ZZ)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->a()Lcom/tom_roush/pdfbox/cos/COSInputStream;

    .line 50
    .line 51
    .line 52
    move-result-object v4
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 53
    :try_start_1
    invoke-virtual {v1, v4}, Lcom/tom_roush/fontbox/ttf/TTFParser;->d(Ljava/io/InputStream;)Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 54
    .line 55
    .line 56
    move-result-object p1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 57
    goto :goto_2

    .line 58
    :catch_0
    move-exception v1

    .line 59
    goto :goto_1

    .line 60
    :catch_1
    move-exception v1

    .line 61
    move-object v4, p1

    .line 62
    :goto_1
    new-instance v5, Ljava/lang/StringBuilder;

    .line 63
    .line 64
    const-string v6, "Could not read embedded TTF for font "

    .line 65
    .line 66
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->R()Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object v6

    .line 73
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    .line 75
    .line 76
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object v5

    .line 80
    invoke-static {v2, v5, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 81
    .line 82
    .line 83
    invoke-static {v4}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 84
    .line 85
    .line 86
    :cond_1
    :goto_2
    if-eqz p1, :cond_2

    .line 87
    .line 88
    move v0, v3

    .line 89
    :cond_2
    iput-boolean v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->B:Z

    .line 90
    .line 91
    if-nez p1, :cond_4

    .line 92
    .line 93
    invoke-static {}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMappers;->a()Lcom/tom_roush/pdfbox/pdmodel/font/FontMapper;

    .line 94
    .line 95
    .line 96
    move-result-object p1

    .line 97
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->R()Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object v0

    .line 101
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->l:Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    .line 102
    .line 103
    check-cast p1, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;

    .line 104
    .line 105
    invoke-virtual {p1, v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->a(Ljava/lang/String;Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;)Lcom/tom_roush/pdfbox/pdmodel/font/FontMapping;

    .line 106
    .line 107
    .line 108
    move-result-object p1

    .line 109
    iget-object v0, p1, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapping;->a:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 110
    .line 111
    check-cast v0, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 112
    .line 113
    iget-boolean p1, p1, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapping;->b:Z

    .line 114
    .line 115
    if-eqz p1, :cond_3

    .line 116
    .line 117
    new-instance p1, Ljava/lang/StringBuilder;

    .line 118
    .line 119
    const-string v1, "Using fallback font \'"

    .line 120
    .line 121
    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 122
    .line 123
    .line 124
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 125
    .line 126
    .line 127
    const-string v1, "\' for \'"

    .line 128
    .line 129
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 130
    .line 131
    .line 132
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->R()Ljava/lang/String;

    .line 133
    .line 134
    .line 135
    move-result-object v1

    .line 136
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 137
    .line 138
    .line 139
    const-string v1, "\'"

    .line 140
    .line 141
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 142
    .line 143
    .line 144
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 145
    .line 146
    .line 147
    move-result-object p1

    .line 148
    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 149
    .line 150
    .line 151
    :cond_3
    move-object p1, v0

    .line 152
    :cond_4
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->A:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 153
    .line 154
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->O()V

    .line 155
    .line 156
    .line 157
    return-void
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
    .locals 2

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->A:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->z(Ljava/lang/String;)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_1

    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 11
    .line 12
    .line 13
    move-result p1

    .line 14
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->p()I

    .line 15
    .line 16
    .line 17
    move-result v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 18
    if-le p1, v1, :cond_0

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    move v0, p1

    .line 22
    :catch_0
    :cond_1
    :goto_0
    if-nez v0, :cond_2

    .line 23
    .line 24
    new-instance p0, Landroid/graphics/Path;

    .line 25
    .line 26
    invoke-direct {p0}, Landroid/graphics/Path;-><init>()V

    .line 27
    .line 28
    .line 29
    return-object p0

    .line 30
    :cond_2
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->b()Lcom/tom_roush/fontbox/ttf/GlyphTable;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    invoke-virtual {p0, v0}, Lcom/tom_roush/fontbox/ttf/GlyphTable;->b(I)Lcom/tom_roush/fontbox/ttf/GlyphData;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    if-eqz p0, :cond_3

    .line 39
    .line 40
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/GlyphData;->a()Landroid/graphics/Path;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    return-object p0

    .line 45
    :cond_3
    new-instance p0, Landroid/graphics/Path;

    .line 46
    .line 47
    invoke-direct {p0}, Landroid/graphics/Path;-><init>()V

    .line 48
    .line 49
    .line 50
    return-object p0
.end method

.method public final N(Ljava/lang/String;)Z
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->A:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->z(Ljava/lang/String;)I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    const/4 p0, 0x1

    .line 10
    return p0

    .line 11
    :cond_0
    const/4 p0, 0x0

    .line 12
    return p0
.end method

.method public final P()Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;
    .locals 7

    .line 1
    iget-boolean v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->B:Z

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
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->M()Ljava/lang/Boolean;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    if-eqz v0, :cond_1

    .line 20
    .line 21
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->M()Ljava/lang/Boolean;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    if-nez v0, :cond_1

    .line 30
    .line 31
    sget-object p0, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/StandardEncoding;->l:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/StandardEncoding;

    .line 32
    .line 33
    return-object p0

    .line 34
    :cond_1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->R()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    sget-object v1, Lcom/tom_roush/pdfbox/pdmodel/font/Standard14Fonts;->a:Ljava/util/HashMap;

    .line 39
    .line 40
    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    check-cast v0, Ljava/lang/String;

    .line 45
    .line 46
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->E()Z

    .line 47
    .line 48
    .line 49
    move-result v1

    .line 50
    if-eqz v1, :cond_2

    .line 51
    .line 52
    const-string v1, "Symbol"

    .line 53
    .line 54
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 55
    .line 56
    .line 57
    move-result v1

    .line 58
    if-nez v1, :cond_2

    .line 59
    .line 60
    const-string v1, "ZapfDingbats"

    .line 61
    .line 62
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 63
    .line 64
    .line 65
    move-result v0

    .line 66
    if-nez v0, :cond_2

    .line 67
    .line 68
    sget-object p0, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/StandardEncoding;->l:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/StandardEncoding;

    .line 69
    .line 70
    return-object p0

    .line 71
    :cond_2
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->A:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 72
    .line 73
    const-string v1, "post"

    .line 74
    .line 75
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    check-cast v0, Lcom/tom_roush/fontbox/ttf/PostScriptTable;

    .line 80
    .line 81
    new-instance v1, Ljava/util/HashMap;

    .line 82
    .line 83
    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 84
    .line 85
    .line 86
    const/4 v2, 0x0

    .line 87
    :goto_0
    const/16 v3, 0x100

    .line 88
    .line 89
    if-gt v2, v3, :cond_7

    .line 90
    .line 91
    invoke-virtual {p0, v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->Q(I)I

    .line 92
    .line 93
    .line 94
    move-result v3

    .line 95
    if-lez v3, :cond_6

    .line 96
    .line 97
    const/4 v4, 0x0

    .line 98
    if-eqz v0, :cond_4

    .line 99
    .line 100
    if-ltz v3, :cond_4

    .line 101
    .line 102
    iget-object v5, v0, Lcom/tom_roush/fontbox/ttf/PostScriptTable;->i:[Ljava/lang/String;

    .line 103
    .line 104
    if-eqz v5, :cond_4

    .line 105
    .line 106
    array-length v6, v5

    .line 107
    if-lt v3, v6, :cond_3

    .line 108
    .line 109
    goto :goto_1

    .line 110
    :cond_3
    aget-object v4, v5, v3

    .line 111
    .line 112
    :cond_4
    :goto_1
    if-nez v4, :cond_5

    .line 113
    .line 114
    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    .line 115
    .line 116
    .line 117
    move-result-object v4

    .line 118
    :cond_5
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 119
    .line 120
    .line 121
    move-result-object v3

    .line 122
    invoke-virtual {v1, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    .line 124
    .line 125
    :cond_6
    add-int/lit8 v2, v2, 0x1

    .line 126
    .line 127
    goto :goto_0

    .line 128
    :cond_7
    new-instance p0, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/BuiltInEncoding;

    .line 129
    .line 130
    invoke-direct {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;-><init>()V

    .line 131
    .line 132
    .line 133
    invoke-virtual {v1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 134
    .line 135
    .line 136
    move-result-object v0

    .line 137
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 138
    .line 139
    .line 140
    move-result-object v0

    .line 141
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 142
    .line 143
    .line 144
    move-result v1

    .line 145
    if-eqz v1, :cond_8

    .line 146
    .line 147
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 148
    .line 149
    .line 150
    move-result-object v1

    .line 151
    check-cast v1, Ljava/util/Map$Entry;

    .line 152
    .line 153
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 154
    .line 155
    .line 156
    move-result-object v2

    .line 157
    check-cast v2, Ljava/lang/Integer;

    .line 158
    .line 159
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 160
    .line 161
    .line 162
    move-result v2

    .line 163
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 164
    .line 165
    .line 166
    move-result-object v1

    .line 167
    check-cast v1, Ljava/lang/String;

    .line 168
    .line 169
    invoke-virtual {p0, v2, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;->a(ILjava/lang/String;)V

    .line 170
    .line 171
    .line 172
    goto :goto_2

    .line 173
    :cond_8
    return-object p0
.end method

.method public final Q(I)I
    .locals 10

    .line 1
    iget-boolean v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->y:Z

    .line 2
    .line 3
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->A:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    const/4 v3, 0x1

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    goto :goto_2

    .line 10
    :cond_0
    const-string v0, "cmap"

    .line 11
    .line 12
    invoke-virtual {v1, v0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->u(Ljava/lang/String;)Lcom/tom_roush/fontbox/ttf/TTFTable;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    check-cast v0, Lcom/tom_roush/fontbox/ttf/CmapTable;

    .line 17
    .line 18
    if-eqz v0, :cond_6

    .line 19
    .line 20
    iget-object v0, v0, Lcom/tom_roush/fontbox/ttf/CmapTable;->f:[Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 21
    .line 22
    array-length v4, v0

    .line 23
    move v5, v2

    .line 24
    :goto_0
    if-ge v5, v4, :cond_6

    .line 25
    .line 26
    aget-object v6, v0, v5

    .line 27
    .line 28
    iget v7, v6, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->a:I

    .line 29
    .line 30
    const/4 v8, 0x3

    .line 31
    if-ne v8, v7, :cond_2

    .line 32
    .line 33
    iget v7, v6, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->b:I

    .line 34
    .line 35
    if-ne v3, v7, :cond_1

    .line 36
    .line 37
    iput-object v6, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->v:Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 38
    .line 39
    goto :goto_1

    .line 40
    :cond_1
    if-nez v7, :cond_5

    .line 41
    .line 42
    iput-object v6, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->w:Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 43
    .line 44
    goto :goto_1

    .line 45
    :cond_2
    if-ne v3, v7, :cond_3

    .line 46
    .line 47
    iget v9, v6, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->b:I

    .line 48
    .line 49
    if-nez v9, :cond_3

    .line 50
    .line 51
    iput-object v6, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->x:Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 52
    .line 53
    goto :goto_1

    .line 54
    :cond_3
    if-nez v7, :cond_4

    .line 55
    .line 56
    iget v9, v6, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->b:I

    .line 57
    .line 58
    if-nez v9, :cond_4

    .line 59
    .line 60
    iput-object v6, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->v:Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 61
    .line 62
    goto :goto_1

    .line 63
    :cond_4
    if-nez v7, :cond_5

    .line 64
    .line 65
    iget v7, v6, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->b:I

    .line 66
    .line 67
    if-ne v8, v7, :cond_5

    .line 68
    .line 69
    iput-object v6, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->v:Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 70
    .line 71
    :cond_5
    :goto_1
    add-int/lit8 v5, v5, 0x1

    .line 72
    .line 73
    goto :goto_0

    .line 74
    :cond_6
    iput-boolean v3, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->y:Z

    .line 75
    .line 76
    :goto_2
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->t:Ljava/lang/Boolean;

    .line 77
    .line 78
    const-string v4, ".notdef"

    .line 79
    .line 80
    if-nez v0, :cond_14

    .line 81
    .line 82
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->M()Ljava/lang/Boolean;

    .line 83
    .line 84
    .line 85
    move-result-object v0

    .line 86
    if-eqz v0, :cond_7

    .line 87
    .line 88
    goto/16 :goto_6

    .line 89
    .line 90
    :cond_7
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->E()Z

    .line 91
    .line 92
    .line 93
    move-result v0

    .line 94
    if-eqz v0, :cond_a

    .line 95
    .line 96
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->getName()Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object v0

    .line 100
    sget-object v5, Lcom/tom_roush/pdfbox/pdmodel/font/Standard14Fonts;->a:Ljava/util/HashMap;

    .line 101
    .line 102
    invoke-virtual {v5, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    .line 104
    .line 105
    move-result-object v0

    .line 106
    check-cast v0, Ljava/lang/String;

    .line 107
    .line 108
    const-string v5, "Symbol"

    .line 109
    .line 110
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 111
    .line 112
    .line 113
    move-result v5

    .line 114
    if-nez v5, :cond_9

    .line 115
    .line 116
    const-string v5, "ZapfDingbats"

    .line 117
    .line 118
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 119
    .line 120
    .line 121
    move-result v0

    .line 122
    if-eqz v0, :cond_8

    .line 123
    .line 124
    goto :goto_3

    .line 125
    :cond_8
    move v3, v2

    .line 126
    :cond_9
    :goto_3
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 127
    .line 128
    .line 129
    move-result-object v0

    .line 130
    goto :goto_6

    .line 131
    :cond_a
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->r:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;

    .line 132
    .line 133
    if-nez v0, :cond_b

    .line 134
    .line 135
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 136
    .line 137
    goto :goto_6

    .line 138
    :cond_b
    instance-of v3, v0, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/WinAnsiEncoding;

    .line 139
    .line 140
    if-nez v3, :cond_12

    .line 141
    .line 142
    instance-of v3, v0, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/MacRomanEncoding;

    .line 143
    .line 144
    if-nez v3, :cond_12

    .line 145
    .line 146
    instance-of v3, v0, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/StandardEncoding;

    .line 147
    .line 148
    if-eqz v3, :cond_c

    .line 149
    .line 150
    goto :goto_5

    .line 151
    :cond_c
    instance-of v3, v0, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/DictionaryEncoding;

    .line 152
    .line 153
    if-eqz v3, :cond_11

    .line 154
    .line 155
    check-cast v0, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/DictionaryEncoding;

    .line 156
    .line 157
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/DictionaryEncoding;->m:Ljava/util/HashMap;

    .line 158
    .line 159
    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 160
    .line 161
    .line 162
    move-result-object v0

    .line 163
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 164
    .line 165
    .line 166
    move-result-object v0

    .line 167
    :cond_d
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 168
    .line 169
    .line 170
    move-result v3

    .line 171
    if-eqz v3, :cond_10

    .line 172
    .line 173
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 174
    .line 175
    .line 176
    move-result-object v3

    .line 177
    check-cast v3, Ljava/lang/String;

    .line 178
    .line 179
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 180
    .line 181
    .line 182
    move-result v5

    .line 183
    if-eqz v5, :cond_e

    .line 184
    .line 185
    goto :goto_4

    .line 186
    :cond_e
    sget-object v5, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/WinAnsiEncoding;->l:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/WinAnsiEncoding;

    .line 187
    .line 188
    iget-object v5, v5, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;->j:Ljava/util/HashMap;

    .line 189
    .line 190
    invoke-virtual {v5, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 191
    .line 192
    .line 193
    move-result v5

    .line 194
    if-eqz v5, :cond_f

    .line 195
    .line 196
    sget-object v5, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/MacRomanEncoding;->l:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/MacRomanEncoding;

    .line 197
    .line 198
    iget-object v5, v5, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;->j:Ljava/util/HashMap;

    .line 199
    .line 200
    invoke-virtual {v5, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 201
    .line 202
    .line 203
    move-result v5

    .line 204
    if-eqz v5, :cond_f

    .line 205
    .line 206
    sget-object v5, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/StandardEncoding;->l:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/StandardEncoding;

    .line 207
    .line 208
    iget-object v5, v5, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;->j:Ljava/util/HashMap;

    .line 209
    .line 210
    invoke-virtual {v5, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 211
    .line 212
    .line 213
    move-result v3

    .line 214
    if-nez v3, :cond_d

    .line 215
    .line 216
    :cond_f
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 217
    .line 218
    goto :goto_6

    .line 219
    :cond_10
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 220
    .line 221
    goto :goto_6

    .line 222
    :cond_11
    const/4 v0, 0x0

    .line 223
    goto :goto_6

    .line 224
    :cond_12
    :goto_5
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 225
    .line 226
    :goto_6
    if-eqz v0, :cond_13

    .line 227
    .line 228
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->t:Ljava/lang/Boolean;

    .line 229
    .line 230
    goto :goto_7

    .line 231
    :cond_13
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 232
    .line 233
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->t:Ljava/lang/Boolean;

    .line 234
    .line 235
    :cond_14
    :goto_7
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->t:Ljava/lang/Boolean;

    .line 236
    .line 237
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 238
    .line 239
    .line 240
    move-result v0

    .line 241
    if-nez v0, :cond_19

    .line 242
    .line 243
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->r:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;

    .line 244
    .line 245
    invoke-virtual {v0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;->f(I)Ljava/lang/String;

    .line 246
    .line 247
    .line 248
    move-result-object p1

    .line 249
    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 250
    .line 251
    .line 252
    move-result v0

    .line 253
    if-eqz v0, :cond_15

    .line 254
    .line 255
    goto :goto_9

    .line 256
    :cond_15
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->v:Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 257
    .line 258
    if-eqz v0, :cond_16

    .line 259
    .line 260
    sget-object v0, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;->d:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;

    .line 261
    .line 262
    invoke-virtual {v0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;->d(Ljava/lang/String;)Ljava/lang/String;

    .line 263
    .line 264
    .line 265
    move-result-object v0

    .line 266
    if-eqz v0, :cond_16

    .line 267
    .line 268
    invoke-virtual {v0, v2}, Ljava/lang/String;->codePointAt(I)I

    .line 269
    .line 270
    .line 271
    move-result v0

    .line 272
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->v:Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 273
    .line 274
    invoke-virtual {v2, v0}, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->a(I)I

    .line 275
    .line 276
    .line 277
    move-result v2

    .line 278
    :cond_16
    if-nez v2, :cond_17

    .line 279
    .line 280
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->x:Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 281
    .line 282
    if-eqz v0, :cond_17

    .line 283
    .line 284
    sget-object v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->D:Ljava/util/HashMap;

    .line 285
    .line 286
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 287
    .line 288
    .line 289
    move-result-object v0

    .line 290
    check-cast v0, Ljava/lang/Integer;

    .line 291
    .line 292
    if-eqz v0, :cond_17

    .line 293
    .line 294
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->x:Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 295
    .line 296
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 297
    .line 298
    .line 299
    move-result v0

    .line 300
    invoke-virtual {p0, v0}, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->a(I)I

    .line 301
    .line 302
    .line 303
    move-result v2

    .line 304
    :cond_17
    if-nez v2, :cond_18

    .line 305
    .line 306
    invoke-virtual {v1, p1}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->z(Ljava/lang/String;)I

    .line 307
    .line 308
    .line 309
    move-result p0

    .line 310
    return p0

    .line 311
    :cond_18
    return v2

    .line 312
    :cond_19
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->v:Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 313
    .line 314
    if-eqz v0, :cond_1d

    .line 315
    .line 316
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->r:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;

    .line 317
    .line 318
    instance-of v3, v1, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/WinAnsiEncoding;

    .line 319
    .line 320
    if-nez v3, :cond_1b

    .line 321
    .line 322
    instance-of v3, v1, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/MacRomanEncoding;

    .line 323
    .line 324
    if-eqz v3, :cond_1a

    .line 325
    .line 326
    goto :goto_8

    .line 327
    :cond_1a
    invoke-virtual {v0, p1}, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->a(I)I

    .line 328
    .line 329
    .line 330
    move-result v2

    .line 331
    goto :goto_a

    .line 332
    :cond_1b
    :goto_8
    invoke-virtual {v1, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;->f(I)Ljava/lang/String;

    .line 333
    .line 334
    .line 335
    move-result-object v0

    .line 336
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 337
    .line 338
    .line 339
    move-result v1

    .line 340
    if-eqz v1, :cond_1c

    .line 341
    .line 342
    :goto_9
    return v2

    .line 343
    :cond_1c
    sget-object v1, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;->d:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;

    .line 344
    .line 345
    invoke-virtual {v1, v0}, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;->d(Ljava/lang/String;)Ljava/lang/String;

    .line 346
    .line 347
    .line 348
    move-result-object v0

    .line 349
    if-eqz v0, :cond_1d

    .line 350
    .line 351
    invoke-virtual {v0, v2}, Ljava/lang/String;->codePointAt(I)I

    .line 352
    .line 353
    .line 354
    move-result v0

    .line 355
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->v:Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 356
    .line 357
    invoke-virtual {v1, v0}, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->a(I)I

    .line 358
    .line 359
    .line 360
    move-result v2

    .line 361
    :cond_1d
    :goto_a
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->w:Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 362
    .line 363
    if-eqz v0, :cond_20

    .line 364
    .line 365
    invoke-virtual {v0, p1}, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->a(I)I

    .line 366
    .line 367
    .line 368
    move-result v2

    .line 369
    if-ltz p1, :cond_20

    .line 370
    .line 371
    const/16 v0, 0xff

    .line 372
    .line 373
    if-gt p1, v0, :cond_20

    .line 374
    .line 375
    if-nez v2, :cond_1e

    .line 376
    .line 377
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->w:Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 378
    .line 379
    const v1, 0xf000

    .line 380
    .line 381
    .line 382
    add-int/2addr v1, p1

    .line 383
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->a(I)I

    .line 384
    .line 385
    .line 386
    move-result v2

    .line 387
    :cond_1e
    if-nez v2, :cond_1f

    .line 388
    .line 389
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->w:Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 390
    .line 391
    const v1, 0xf100

    .line 392
    .line 393
    .line 394
    add-int/2addr v1, p1

    .line 395
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->a(I)I

    .line 396
    .line 397
    .line 398
    move-result v0

    .line 399
    move v2, v0

    .line 400
    :cond_1f
    if-nez v2, :cond_20

    .line 401
    .line 402
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->w:Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 403
    .line 404
    const v1, 0xf200

    .line 405
    .line 406
    .line 407
    add-int/2addr v1, p1

    .line 408
    invoke-virtual {v0, v1}, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->a(I)I

    .line 409
    .line 410
    .line 411
    move-result v2

    .line 412
    :cond_20
    if-nez v2, :cond_21

    .line 413
    .line 414
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->x:Lcom/tom_roush/fontbox/ttf/CmapSubtable;

    .line 415
    .line 416
    if-eqz p0, :cond_21

    .line 417
    .line 418
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/ttf/CmapSubtable;->a(I)I

    .line 419
    .line 420
    .line 421
    move-result p0

    .line 422
    return p0

    .line 423
    :cond_21
    return v2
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

.method public final e()Lcom/tom_roush/fontbox/util/BoundingBox;
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->C:Lcom/tom_roush/fontbox/util/BoundingBox;

    .line 2
    .line 3
    if-nez v0, :cond_1

    .line 4
    .line 5
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->l:Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->c()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    new-instance v1, Lcom/tom_roush/fontbox/util/BoundingBox;

    .line 16
    .line 17
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 18
    .line 19
    .line 20
    move-result v2

    .line 21
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 22
    .line 23
    .line 24
    move-result v3

    .line 25
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->h()F

    .line 26
    .line 27
    .line 28
    move-result v4

    .line 29
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    invoke-direct {v1, v2, v3, v4, v0}, Lcom/tom_roush/fontbox/util/BoundingBox;-><init>(FFFF)V

    .line 34
    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_0
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->A:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 38
    .line 39
    invoke-virtual {v0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->d()Lcom/tom_roush/fontbox/util/BoundingBox;

    .line 40
    .line 41
    .line 42
    move-result-object v1

    .line 43
    :goto_0
    iput-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->C:Lcom/tom_roush/fontbox/util/BoundingBox;

    .line 44
    .line 45
    :cond_1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->C:Lcom/tom_roush/fontbox/util/BoundingBox;

    .line 46
    .line 47
    return-object p0
.end method

.method public final f(I)F
    .locals 2

    .line 1
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->Q(I)I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    const-string v0, "hmtx"

    .line 6
    .line 7
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->A:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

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
    int-to-float p0, p0

    .line 30
    const/high16 v0, 0x447a0000    # 1000.0f

    .line 31
    .line 32
    cmpl-float v1, p0, v0

    .line 33
    .line 34
    if-eqz v1, :cond_1

    .line 35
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

.method public final getName()Ljava/lang/String;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->R()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public final h(I)Landroid/graphics/Path;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->Q(I)I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->A:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 6
    .line 7
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->b()Lcom/tom_roush/fontbox/ttf/GlyphTable;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/ttf/GlyphTable;->b(I)Lcom/tom_roush/fontbox/ttf/GlyphData;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    if-nez p0, :cond_0

    .line 16
    .line 17
    new-instance p0, Landroid/graphics/Path;

    .line 18
    .line 19
    invoke-direct {p0}, Landroid/graphics/Path;-><init>()V

    .line 20
    .line 21
    .line 22
    return-object p0

    .line 23
    :cond_0
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/GlyphData;->a()Landroid/graphics/Path;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    return-object p0
.end method

.method public final i()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->B:Z

    .line 2
    .line 3
    return p0
.end method

.method public final k(I)[B
    .locals 8

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->r:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->s:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    const/4 v3, 0x1

    .line 7
    const/4 v4, 0x0

    .line 8
    const-string v5, "No glyph for U+%04X in font %s"

    .line 9
    .line 10
    iget-object v6, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->A:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 11
    .line 12
    if-eqz v0, :cond_3

    .line 13
    .line 14
    invoke-virtual {v1, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;->a(I)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;->j:Ljava/util/HashMap;

    .line 19
    .line 20
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    if-eqz v0, :cond_2

    .line 25
    .line 26
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->s:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;

    .line 27
    .line 28
    invoke-virtual {v0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;->a(I)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->r:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;

    .line 33
    .line 34
    iget-object v1, v1, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;->j:Ljava/util/HashMap;

    .line 35
    .line 36
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    invoke-virtual {v6, v0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->g(Ljava/lang/String;)Z

    .line 41
    .line 42
    .line 43
    move-result v7

    .line 44
    if-nez v7, :cond_1

    .line 45
    .line 46
    invoke-static {p1}, Lcom/tom_roush/pdfbox/pdmodel/font/UniUtil;->a(I)Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v7

    .line 50
    invoke-virtual {v6, v7}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->g(Ljava/lang/String;)Z

    .line 51
    .line 52
    .line 53
    move-result v6

    .line 54
    if-eqz v6, :cond_0

    .line 55
    .line 56
    goto :goto_0

    .line 57
    :cond_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 58
    .line 59
    .line 60
    move-result-object p1

    .line 61
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->R()Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    filled-new-array {p1, p0}, [Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object p0

    .line 69
    invoke-static {v5, p0}, Ls31;->h(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 70
    .line 71
    .line 72
    return-object v4

    .line 73
    :cond_1
    :goto_0
    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    move-result-object p0

    .line 77
    check-cast p0, Ljava/lang/Integer;

    .line 78
    .line 79
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 80
    .line 81
    .line 82
    move-result p0

    .line 83
    int-to-byte p0, p0

    .line 84
    new-array p1, v3, [B

    .line 85
    .line 86
    aput-byte p0, p1, v2

    .line 87
    .line 88
    return-object p1

    .line 89
    :cond_2
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 90
    .line 91
    .line 92
    move-result-object p1

    .line 93
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->r:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;

    .line 94
    .line 95
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;->c()Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object p0

    .line 99
    filled-new-array {p1, p0}, [Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    move-result-object p0

    .line 103
    const-string p1, "U+%04X is not available in this font\'s encoding: %s"

    .line 104
    .line 105
    invoke-static {p1, p0}, Ls31;->h(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 106
    .line 107
    .line 108
    return-object v4

    .line 109
    :cond_3
    invoke-virtual {v1, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;->a(I)Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object v0

    .line 113
    invoke-virtual {v6, v0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->g(Ljava/lang/String;)Z

    .line 114
    .line 115
    .line 116
    move-result v1

    .line 117
    if-eqz v1, :cond_8

    .line 118
    .line 119
    invoke-virtual {v6, v0}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->z(Ljava/lang/String;)I

    .line 120
    .line 121
    .line 122
    move-result v0

    .line 123
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->z:Ljava/util/HashMap;

    .line 124
    .line 125
    if-eqz v1, :cond_4

    .line 126
    .line 127
    goto :goto_2

    .line 128
    :cond_4
    new-instance v1, Ljava/util/HashMap;

    .line 129
    .line 130
    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 131
    .line 132
    .line 133
    iput-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->z:Ljava/util/HashMap;

    .line 134
    .line 135
    move v1, v2

    .line 136
    :goto_1
    const/16 v5, 0xff

    .line 137
    .line 138
    if-gt v1, v5, :cond_6

    .line 139
    .line 140
    invoke-virtual {p0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->Q(I)I

    .line 141
    .line 142
    .line 143
    move-result v5

    .line 144
    iget-object v6, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->z:Ljava/util/HashMap;

    .line 145
    .line 146
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 147
    .line 148
    .line 149
    move-result-object v7

    .line 150
    invoke-virtual {v6, v7}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 151
    .line 152
    .line 153
    move-result v6

    .line 154
    if-nez v6, :cond_5

    .line 155
    .line 156
    iget-object v6, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->z:Ljava/util/HashMap;

    .line 157
    .line 158
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 159
    .line 160
    .line 161
    move-result-object v5

    .line 162
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 163
    .line 164
    .line 165
    move-result-object v7

    .line 166
    invoke-virtual {v6, v5, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 167
    .line 168
    .line 169
    :cond_5
    add-int/lit8 v1, v1, 0x1

    .line 170
    .line 171
    goto :goto_1

    .line 172
    :cond_6
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->z:Ljava/util/HashMap;

    .line 173
    .line 174
    :goto_2
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 175
    .line 176
    .line 177
    move-result-object p0

    .line 178
    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    .line 180
    .line 181
    move-result-object p0

    .line 182
    check-cast p0, Ljava/lang/Integer;

    .line 183
    .line 184
    if-eqz p0, :cond_7

    .line 185
    .line 186
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 187
    .line 188
    .line 189
    move-result p0

    .line 190
    int-to-byte p0, p0

    .line 191
    new-array p1, v3, [B

    .line 192
    .line 193
    aput-byte p0, p1, v2

    .line 194
    .line 195
    return-object p1

    .line 196
    :cond_7
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 197
    .line 198
    .line 199
    move-result-object p0

    .line 200
    filled-new-array {p0}, [Ljava/lang/Object;

    .line 201
    .line 202
    .line 203
    move-result-object p0

    .line 204
    const-string p1, "U+%04X is not available in this font\'s Encoding"

    .line 205
    .line 206
    invoke-static {p1, p0}, Ls31;->h(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 207
    .line 208
    .line 209
    return-object v4

    .line 210
    :cond_8
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 211
    .line 212
    .line 213
    move-result-object p1

    .line 214
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->R()Ljava/lang/String;

    .line 215
    .line 216
    .line 217
    move-result-object p0

    .line 218
    filled-new-array {p1, p0}, [Ljava/lang/Object;

    .line 219
    .line 220
    .line 221
    move-result-object p0

    .line 222
    invoke-static {v5, p0}, Ls31;->h(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 223
    .line 224
    .line 225
    return-object v4
.end method
