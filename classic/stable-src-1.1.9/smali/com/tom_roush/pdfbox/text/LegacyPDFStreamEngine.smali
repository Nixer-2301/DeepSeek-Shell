.class abstract Lcom/tom_roush/pdfbox/text/LegacyPDFStreamEngine;
.super Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final l:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;


# instance fields
.field public h:I

.field public i:Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

.field public j:Lcom/tom_roush/pdfbox/util/Matrix;

.field public final k:Ljava/util/WeakHashMap;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    const-string v0, "com/tom_roush/pdfbox/resources/glyphlist/additional.txt"

    .line 2
    .line 3
    :try_start_0
    invoke-static {}, Lcom/tom_roush/pdfbox/android/PDFBoxResourceLoader;->b()Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    invoke-static {v0}, Lcom/tom_roush/pdfbox/android/PDFBoxResourceLoader;->a(Ljava/lang/String;)Ljava/io/InputStream;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    goto :goto_0

    .line 14
    :cond_0
    const-class v0, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;

    .line 15
    .line 16
    const-string v1, "/com/tom_roush/pdfbox/resources/glyphlist/additional.txt"

    .line 17
    .line 18
    invoke-virtual {v0, v1}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    :goto_0
    new-instance v1, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;

    .line 23
    .line 24
    sget-object v2, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;->d:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;

    .line 25
    .line 26
    invoke-direct {v1, v2, v0}, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;-><init>(Lcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;Ljava/io/InputStream;)V

    .line 27
    .line 28
    .line 29
    sput-object v1, Lcom/tom_roush/pdfbox/text/LegacyPDFStreamEngine;->l:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;

    .line 30
    .line 31
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 32
    .line 33
    .line 34
    return-void

    .line 35
    :catch_0
    move-exception v0

    .line 36
    invoke-static {v0}, Lky0;->f(Ljava/lang/Throwable;)V

    .line 37
    .line 38
    .line 39
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/WeakHashMap;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/tom_roush/pdfbox/text/LegacyPDFStreamEngine;->k:Ljava/util/WeakHashMap;

    .line 10
    .line 11
    new-instance v0, Lcom/tom_roush/pdfbox/contentstream/operator/text/BeginText;

    .line 12
    .line 13
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->a(Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;)V

    .line 17
    .line 18
    .line 19
    new-instance v0, Lcom/tom_roush/pdfbox/contentstream/operator/state/Concatenate;

    .line 20
    .line 21
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->a(Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;)V

    .line 25
    .line 26
    .line 27
    new-instance v0, Lcom/tom_roush/pdfbox/contentstream/operator/DrawObject;

    .line 28
    .line 29
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 30
    .line 31
    .line 32
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->a(Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;)V

    .line 33
    .line 34
    .line 35
    new-instance v0, Lcom/tom_roush/pdfbox/contentstream/operator/text/EndText;

    .line 36
    .line 37
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 38
    .line 39
    .line 40
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->a(Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;)V

    .line 41
    .line 42
    .line 43
    new-instance v0, Lcom/tom_roush/pdfbox/contentstream/operator/state/SetGraphicsStateParameters;

    .line 44
    .line 45
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 46
    .line 47
    .line 48
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->a(Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;)V

    .line 49
    .line 50
    .line 51
    new-instance v0, Lcom/tom_roush/pdfbox/contentstream/operator/state/Save;

    .line 52
    .line 53
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 54
    .line 55
    .line 56
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->a(Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;)V

    .line 57
    .line 58
    .line 59
    new-instance v0, Lcom/tom_roush/pdfbox/contentstream/operator/state/Restore;

    .line 60
    .line 61
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 62
    .line 63
    .line 64
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->a(Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;)V

    .line 65
    .line 66
    .line 67
    new-instance v0, Lcom/tom_roush/pdfbox/contentstream/operator/text/NextLine;

    .line 68
    .line 69
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 70
    .line 71
    .line 72
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->a(Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;)V

    .line 73
    .line 74
    .line 75
    new-instance v0, Lcom/tom_roush/pdfbox/contentstream/operator/text/SetCharSpacing;

    .line 76
    .line 77
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 78
    .line 79
    .line 80
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->a(Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;)V

    .line 81
    .line 82
    .line 83
    new-instance v0, Lcom/tom_roush/pdfbox/contentstream/operator/text/MoveText;

    .line 84
    .line 85
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 86
    .line 87
    .line 88
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->a(Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;)V

    .line 89
    .line 90
    .line 91
    new-instance v0, Lcom/tom_roush/pdfbox/contentstream/operator/text/MoveTextSetLeading;

    .line 92
    .line 93
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 94
    .line 95
    .line 96
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->a(Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;)V

    .line 97
    .line 98
    .line 99
    new-instance v0, Lcom/tom_roush/pdfbox/contentstream/operator/text/SetFontAndSize;

    .line 100
    .line 101
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 102
    .line 103
    .line 104
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->a(Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;)V

    .line 105
    .line 106
    .line 107
    new-instance v0, Lcom/tom_roush/pdfbox/contentstream/operator/text/ShowText;

    .line 108
    .line 109
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 110
    .line 111
    .line 112
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->a(Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;)V

    .line 113
    .line 114
    .line 115
    new-instance v0, Lcom/tom_roush/pdfbox/contentstream/operator/text/ShowTextAdjusted;

    .line 116
    .line 117
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 118
    .line 119
    .line 120
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->a(Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;)V

    .line 121
    .line 122
    .line 123
    new-instance v0, Lcom/tom_roush/pdfbox/contentstream/operator/text/SetTextLeading;

    .line 124
    .line 125
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 126
    .line 127
    .line 128
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->a(Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;)V

    .line 129
    .line 130
    .line 131
    new-instance v0, Lcom/tom_roush/pdfbox/contentstream/operator/state/SetMatrix;

    .line 132
    .line 133
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 134
    .line 135
    .line 136
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->a(Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;)V

    .line 137
    .line 138
    .line 139
    new-instance v0, Lcom/tom_roush/pdfbox/contentstream/operator/text/SetTextRenderingMode;

    .line 140
    .line 141
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 142
    .line 143
    .line 144
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->a(Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;)V

    .line 145
    .line 146
    .line 147
    new-instance v0, Lcom/tom_roush/pdfbox/contentstream/operator/text/SetTextRise;

    .line 148
    .line 149
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 150
    .line 151
    .line 152
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->a(Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;)V

    .line 153
    .line 154
    .line 155
    new-instance v0, Lcom/tom_roush/pdfbox/contentstream/operator/text/SetWordSpacing;

    .line 156
    .line 157
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 158
    .line 159
    .line 160
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->a(Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;)V

    .line 161
    .line 162
    .line 163
    new-instance v0, Lcom/tom_roush/pdfbox/contentstream/operator/text/SetTextHorizontalScaling;

    .line 164
    .line 165
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 166
    .line 167
    .line 168
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->a(Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;)V

    .line 169
    .line 170
    .line 171
    new-instance v0, Lcom/tom_roush/pdfbox/contentstream/operator/text/ShowTextLine;

    .line 172
    .line 173
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 174
    .line 175
    .line 176
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->a(Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;)V

    .line 177
    .line 178
    .line 179
    new-instance v0, Lcom/tom_roush/pdfbox/contentstream/operator/text/ShowTextLineAndSpace;

    .line 180
    .line 181
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 182
    .line 183
    .line 184
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->a(Lcom/tom_roush/pdfbox/contentstream/operator/OperatorProcessor;)V

    .line 185
    .line 186
    .line 187
    return-void
.end method


# virtual methods
.method public i(Lcom/tom_roush/pdfbox/pdmodel/PDPage;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/PDPage;->k()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    iput v0, p0, Lcom/tom_roush/pdfbox/text/LegacyPDFStreamEngine;->h:I

    .line 6
    .line 7
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/PDPage;->i()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    iput-object v0, p0, Lcom/tom_roush/pdfbox/text/LegacyPDFStreamEngine;->i:Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 12
    .line 13
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    const/4 v1, 0x0

    .line 18
    cmpl-float v0, v0, v1

    .line 19
    .line 20
    if-nez v0, :cond_0

    .line 21
    .line 22
    iget-object v0, p0, Lcom/tom_roush/pdfbox/text/LegacyPDFStreamEngine;->i:Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 23
    .line 24
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 25
    .line 26
    .line 27
    move-result v0

    .line 28
    cmpl-float v0, v0, v1

    .line 29
    .line 30
    if-nez v0, :cond_0

    .line 31
    .line 32
    const/4 v0, 0x0

    .line 33
    iput-object v0, p0, Lcom/tom_roush/pdfbox/text/LegacyPDFStreamEngine;->j:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_0
    iget-object v0, p0, Lcom/tom_roush/pdfbox/text/LegacyPDFStreamEngine;->i:Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 37
    .line 38
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 39
    .line 40
    .line 41
    move-result v0

    .line 42
    neg-float v0, v0

    .line 43
    iget-object v1, p0, Lcom/tom_roush/pdfbox/text/LegacyPDFStreamEngine;->i:Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 44
    .line 45
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 46
    .line 47
    .line 48
    move-result v1

    .line 49
    neg-float v1, v1

    .line 50
    invoke-static {v0, v1}, Lcom/tom_roush/pdfbox/util/Matrix;->i(FF)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    iput-object v0, p0, Lcom/tom_roush/pdfbox/text/LegacyPDFStreamEngine;->j:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 55
    .line 56
    :goto_0
    invoke-super {p0, p1}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->i(Lcom/tom_roush/pdfbox/pdmodel/PDPage;)V

    .line 57
    .line 58
    .line 59
    return-void
.end method

.method public final r(Lcom/tom_roush/pdfbox/util/Matrix;Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;ILcom/tom_roush/pdfbox/util/Vector;)V
    .locals 19

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v14, p2

    .line 4
    .line 5
    move/from16 v2, p3

    .line 6
    .line 7
    move-object/from16 v0, p4

    .line 8
    .line 9
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->g()Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;

    .line 10
    .line 11
    .line 12
    move-result-object v3

    .line 13
    iget-object v4, v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->l:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 14
    .line 15
    iget-object v3, v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDGraphicsState;->q:Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;

    .line 16
    .line 17
    iget v15, v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;->n:F

    .line 18
    .line 19
    iget v3, v3, Lcom/tom_roush/pdfbox/pdmodel/graphics/state/PDTextState;->k:F

    .line 20
    .line 21
    const/high16 v5, 0x42c80000    # 100.0f

    .line 22
    .line 23
    div-float/2addr v3, v5

    .line 24
    iget-object v5, v1, Lcom/tom_roush/pdfbox/contentstream/PDFStreamEngine;->b:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 25
    .line 26
    iget v6, v0, Lcom/tom_roush/pdfbox/util/Vector;->a:F

    .line 27
    .line 28
    invoke-virtual {v14}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->F()Z

    .line 29
    .line 30
    .line 31
    move-result v7

    .line 32
    iget-object v8, v14, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 33
    .line 34
    const/high16 v9, 0x447a0000    # 1000.0f

    .line 35
    .line 36
    if-eqz v7, :cond_2

    .line 37
    .line 38
    invoke-virtual/range {p2 .. p3}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->C(I)F

    .line 39
    .line 40
    .line 41
    move-result v6

    .line 42
    div-float/2addr v6, v9

    .line 43
    instance-of v7, v14, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;

    .line 44
    .line 45
    if-eqz v7, :cond_0

    .line 46
    .line 47
    move-object v7, v14

    .line 48
    check-cast v7, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;

    .line 49
    .line 50
    iget-object v7, v7, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;->A:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 51
    .line 52
    goto :goto_0

    .line 53
    :cond_0
    instance-of v7, v14, Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;

    .line 54
    .line 55
    if-eqz v7, :cond_1

    .line 56
    .line 57
    move-object v7, v14

    .line 58
    check-cast v7, Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;

    .line 59
    .line 60
    iget-object v7, v7, Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;->r:Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFont;

    .line 61
    .line 62
    instance-of v10, v7, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;

    .line 63
    .line 64
    if-eqz v10, :cond_1

    .line 65
    .line 66
    check-cast v7, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;

    .line 67
    .line 68
    iget-object v7, v7, Lcom/tom_roush/pdfbox/pdmodel/font/PDCIDFontType2;->r:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 69
    .line 70
    goto :goto_0

    .line 71
    :cond_1
    const/4 v7, 0x0

    .line 72
    :goto_0
    if-eqz v7, :cond_2

    .line 73
    .line 74
    invoke-virtual {v7}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->y()I

    .line 75
    .line 76
    .line 77
    move-result v10

    .line 78
    const/16 v11, 0x3e8

    .line 79
    .line 80
    if-eq v10, v11, :cond_2

    .line 81
    .line 82
    invoke-virtual {v7}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->y()I

    .line 83
    .line 84
    .line 85
    move-result v7

    .line 86
    int-to-float v7, v7

    .line 87
    div-float v7, v9, v7

    .line 88
    .line 89
    mul-float/2addr v6, v7

    .line 90
    :cond_2
    mul-float/2addr v6, v15

    .line 91
    mul-float/2addr v6, v3

    .line 92
    iget v0, v0, Lcom/tom_roush/pdfbox/util/Vector;->b:F

    .line 93
    .line 94
    mul-float/2addr v0, v15

    .line 95
    invoke-static {v6, v0}, Lcom/tom_roush/pdfbox/util/Matrix;->i(FF)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 96
    .line 97
    .line 98
    move-result-object v0

    .line 99
    invoke-virtual {v0, v5}, Lcom/tom_roush/pdfbox/util/Matrix;->m(Lcom/tom_roush/pdfbox/util/Matrix;)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    invoke-virtual {v0, v4}, Lcom/tom_roush/pdfbox/util/Matrix;->m(Lcom/tom_roush/pdfbox/util/Matrix;)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 104
    .line 105
    .line 106
    move-result-object v0

    .line 107
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/util/Matrix;->j()F

    .line 108
    .line 109
    .line 110
    move-result v3

    .line 111
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/util/Matrix;->k()F

    .line 112
    .line 113
    .line 114
    move-result v4

    .line 115
    invoke-virtual/range {p1 .. p1}, Lcom/tom_roush/pdfbox/util/Matrix;->j()F

    .line 116
    .line 117
    .line 118
    move-result v0

    .line 119
    sub-float v10, v3, v0

    .line 120
    .line 121
    iget-object v0, v1, Lcom/tom_roush/pdfbox/text/LegacyPDFStreamEngine;->k:Ljava/util/WeakHashMap;

    .line 122
    .line 123
    invoke-virtual {v0, v8}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    .line 125
    .line 126
    move-result-object v6

    .line 127
    check-cast v6, Ljava/lang/Float;

    .line 128
    .line 129
    const/4 v7, 0x0

    .line 130
    if-nez v6, :cond_a

    .line 131
    .line 132
    invoke-interface {v14}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontLike;->e()Lcom/tom_roush/fontbox/util/BoundingBox;

    .line 133
    .line 134
    .line 135
    move-result-object v6

    .line 136
    iget v11, v6, Lcom/tom_roush/fontbox/util/BoundingBox;->b:F

    .line 137
    .line 138
    const/high16 v12, -0x39000000    # -32768.0f

    .line 139
    .line 140
    cmpg-float v12, v11, v12

    .line 141
    .line 142
    if-gez v12, :cond_3

    .line 143
    .line 144
    const/high16 v12, 0x47800000    # 65536.0f

    .line 145
    .line 146
    add-float/2addr v11, v12

    .line 147
    neg-float v11, v11

    .line 148
    iput v11, v6, Lcom/tom_roush/fontbox/util/BoundingBox;->b:F

    .line 149
    .line 150
    :cond_3
    invoke-virtual {v6}, Lcom/tom_roush/fontbox/util/BoundingBox;->a()F

    .line 151
    .line 152
    .line 153
    move-result v6

    .line 154
    const/high16 v11, 0x40000000    # 2.0f

    .line 155
    .line 156
    div-float/2addr v6, v11

    .line 157
    invoke-virtual {v14}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->s()Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    .line 158
    .line 159
    .line 160
    move-result-object v12

    .line 161
    if-eqz v12, :cond_7

    .line 162
    .line 163
    iget-object v13, v12, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 164
    .line 165
    invoke-virtual {v12}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->a()F

    .line 166
    .line 167
    .line 168
    move-result v12

    .line 169
    invoke-static {v12, v7}, Ljava/lang/Float;->compare(FF)I

    .line 170
    .line 171
    .line 172
    move-result v16

    .line 173
    if-eqz v16, :cond_5

    .line 174
    .line 175
    cmpg-float v16, v12, v6

    .line 176
    .line 177
    if-ltz v16, :cond_4

    .line 178
    .line 179
    invoke-static {v6, v7}, Ljava/lang/Float;->compare(FF)I

    .line 180
    .line 181
    .line 182
    move-result v16

    .line 183
    if-nez v16, :cond_5

    .line 184
    .line 185
    :cond_4
    move v6, v12

    .line 186
    :cond_5
    move/from16 v16, v9

    .line 187
    .line 188
    sget-object v9, Lcom/tom_roush/pdfbox/cos/COSName;->D:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 189
    .line 190
    invoke-virtual {v13, v9, v7}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->K(Lcom/tom_roush/pdfbox/cos/COSName;F)F

    .line 191
    .line 192
    .line 193
    move-result v9

    .line 194
    move/from16 p4, v11

    .line 195
    .line 196
    sget-object v11, Lcom/tom_roush/pdfbox/cos/COSName;->c1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 197
    .line 198
    invoke-virtual {v13, v11, v7}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->K(Lcom/tom_roush/pdfbox/cos/COSName;F)F

    .line 199
    .line 200
    .line 201
    move-result v11

    .line 202
    cmpl-float v12, v12, v9

    .line 203
    .line 204
    if-lez v12, :cond_8

    .line 205
    .line 206
    cmpl-float v12, v9, v7

    .line 207
    .line 208
    if-lez v12, :cond_8

    .line 209
    .line 210
    cmpg-float v12, v11, v7

    .line 211
    .line 212
    if-gez v12, :cond_8

    .line 213
    .line 214
    sub-float/2addr v9, v11

    .line 215
    div-float v9, v9, p4

    .line 216
    .line 217
    cmpg-float v11, v9, v6

    .line 218
    .line 219
    if-ltz v11, :cond_6

    .line 220
    .line 221
    invoke-static {v6, v7}, Ljava/lang/Float;->compare(FF)I

    .line 222
    .line 223
    .line 224
    move-result v11

    .line 225
    if-nez v11, :cond_8

    .line 226
    .line 227
    :cond_6
    move v6, v9

    .line 228
    goto :goto_1

    .line 229
    :cond_7
    move/from16 v16, v9

    .line 230
    .line 231
    :cond_8
    :goto_1
    instance-of v9, v14, Lcom/tom_roush/pdfbox/pdmodel/font/PDType3Font;

    .line 232
    .line 233
    if-eqz v9, :cond_9

    .line 234
    .line 235
    invoke-virtual {v14}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->c()Lcom/tom_roush/pdfbox/util/Matrix;

    .line 236
    .line 237
    .line 238
    move-result-object v9

    .line 239
    invoke-virtual {v9, v7, v6}, Lcom/tom_roush/pdfbox/util/Matrix;->o(FF)Landroid/graphics/PointF;

    .line 240
    .line 241
    .line 242
    move-result-object v6

    .line 243
    iget v6, v6, Landroid/graphics/PointF;->y:F

    .line 244
    .line 245
    goto :goto_2

    .line 246
    :cond_9
    div-float v6, v6, v16

    .line 247
    .line 248
    :goto_2
    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 249
    .line 250
    .line 251
    move-result-object v6

    .line 252
    invoke-virtual {v0, v8, v6}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 253
    .line 254
    .line 255
    :cond_a
    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    .line 256
    .line 257
    .line 258
    move-result v0

    .line 259
    invoke-virtual/range {p1 .. p1}, Lcom/tom_roush/pdfbox/util/Matrix;->h()F

    .line 260
    .line 261
    .line 262
    move-result v6

    .line 263
    mul-float/2addr v6, v0

    .line 264
    instance-of v0, v14, Lcom/tom_roush/pdfbox/pdmodel/font/PDType3Font;

    .line 265
    .line 266
    const/16 v17, 0x0

    .line 267
    .line 268
    if-eqz v0, :cond_b

    .line 269
    .line 270
    invoke-virtual {v14}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->c()Lcom/tom_roush/pdfbox/util/Matrix;

    .line 271
    .line 272
    .line 273
    move-result-object v0

    .line 274
    iget-object v0, v0, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 275
    .line 276
    aget v0, v0, v17

    .line 277
    .line 278
    :goto_3
    move v8, v0

    .line 279
    goto :goto_4

    .line 280
    :cond_b
    const v0, 0x3a83126f    # 0.001f

    .line 281
    .line 282
    .line 283
    goto :goto_3

    .line 284
    :goto_4
    :try_start_0
    invoke-virtual {v14}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->z()F

    .line 285
    .line 286
    .line 287
    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 288
    mul-float/2addr v0, v8

    .line 289
    goto :goto_5

    .line 290
    :catchall_0
    move-exception v0

    .line 291
    const-string v9, "PdfBox-Android"

    .line 292
    .line 293
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 294
    .line 295
    .line 296
    move-result-object v11

    .line 297
    invoke-static {v9, v11, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 298
    .line 299
    .line 300
    move v0, v7

    .line 301
    :goto_5
    cmpl-float v9, v0, v7

    .line 302
    .line 303
    if-nez v9, :cond_c

    .line 304
    .line 305
    invoke-virtual {v14}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->o()F

    .line 306
    .line 307
    .line 308
    move-result v0

    .line 309
    mul-float/2addr v0, v8

    .line 310
    const v8, 0x3f4ccccd    # 0.8f

    .line 311
    .line 312
    .line 313
    mul-float/2addr v0, v8

    .line 314
    :cond_c
    cmpl-float v7, v0, v7

    .line 315
    .line 316
    if-nez v7, :cond_d

    .line 317
    .line 318
    const/high16 v0, 0x3f800000    # 1.0f

    .line 319
    .line 320
    :cond_d
    invoke-virtual/range {p1 .. p1}, Lcom/tom_roush/pdfbox/util/Matrix;->g()F

    .line 321
    .line 322
    .line 323
    move-result v7

    .line 324
    mul-float/2addr v7, v0

    .line 325
    sget-object v0, Lcom/tom_roush/pdfbox/text/LegacyPDFStreamEngine;->l:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;

    .line 326
    .line 327
    invoke-virtual {v14, v2, v0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->J(ILcom/tom_roush/pdfbox/pdmodel/font/encoding/GlyphList;)Ljava/lang/String;

    .line 328
    .line 329
    .line 330
    move-result-object v0

    .line 331
    const/4 v8, 0x1

    .line 332
    if-nez v0, :cond_e

    .line 333
    .line 334
    instance-of v0, v14, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;

    .line 335
    .line 336
    if-eqz v0, :cond_24

    .line 337
    .line 338
    int-to-char v0, v2

    .line 339
    new-instance v9, Ljava/lang/String;

    .line 340
    .line 341
    new-array v11, v8, [C

    .line 342
    .line 343
    aput-char v0, v11, v17

    .line 344
    .line 345
    invoke-direct {v9, v11}, Ljava/lang/String;-><init>([C)V

    .line 346
    .line 347
    .line 348
    move-object v12, v9

    .line 349
    goto :goto_6

    .line 350
    :cond_e
    move-object v12, v0

    .line 351
    :goto_6
    iget-object v0, v1, Lcom/tom_roush/pdfbox/text/LegacyPDFStreamEngine;->j:Lcom/tom_roush/pdfbox/util/Matrix;

    .line 352
    .line 353
    if-nez v0, :cond_f

    .line 354
    .line 355
    move-object/from16 v0, p1

    .line 356
    .line 357
    goto :goto_7

    .line 358
    :cond_f
    move-object/from16 v9, p1

    .line 359
    .line 360
    invoke-virtual {v9, v0}, Lcom/tom_roush/pdfbox/util/Matrix;->m(Lcom/tom_roush/pdfbox/util/Matrix;)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 361
    .line 362
    .line 363
    move-result-object v0

    .line 364
    iget-object v9, v1, Lcom/tom_roush/pdfbox/text/LegacyPDFStreamEngine;->i:Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 365
    .line 366
    invoke-virtual {v9}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 367
    .line 368
    .line 369
    move-result v9

    .line 370
    sub-float/2addr v3, v9

    .line 371
    iget-object v9, v1, Lcom/tom_roush/pdfbox/text/LegacyPDFStreamEngine;->i:Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 372
    .line 373
    invoke-virtual {v9}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 374
    .line 375
    .line 376
    move-result v9

    .line 377
    sub-float/2addr v4, v9

    .line 378
    :goto_7
    new-instance v2, Lcom/tom_roush/pdfbox/text/TextPosition;

    .line 379
    .line 380
    move v9, v7

    .line 381
    move v7, v3

    .line 382
    iget v3, v1, Lcom/tom_roush/pdfbox/text/LegacyPDFStreamEngine;->h:I

    .line 383
    .line 384
    iget-object v11, v1, Lcom/tom_roush/pdfbox/text/LegacyPDFStreamEngine;->i:Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 385
    .line 386
    invoke-virtual {v11}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    .line 387
    .line 388
    .line 389
    move-result v11

    .line 390
    iget-object v13, v1, Lcom/tom_roush/pdfbox/text/LegacyPDFStreamEngine;->i:Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 391
    .line 392
    invoke-virtual {v13}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    .line 393
    .line 394
    .line 395
    move-result v13

    .line 396
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    .line 397
    .line 398
    .line 399
    move-result v6

    .line 400
    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    .line 401
    .line 402
    .line 403
    move-result v9

    .line 404
    filled-new-array/range {p3 .. p3}, [I

    .line 405
    .line 406
    .line 407
    move-result-object v16

    .line 408
    invoke-virtual {v5}, Lcom/tom_roush/pdfbox/util/Matrix;->g()F

    .line 409
    .line 410
    .line 411
    move-result v5

    .line 412
    mul-float/2addr v5, v15

    .line 413
    float-to-int v5, v5

    .line 414
    move/from16 v18, v6

    .line 415
    .line 416
    move-object v6, v0

    .line 417
    move v0, v8

    .line 418
    move v8, v4

    .line 419
    move v4, v11

    .line 420
    move v11, v9

    .line 421
    move/from16 v9, v18

    .line 422
    .line 423
    move-object/from16 v18, v16

    .line 424
    .line 425
    move/from16 v16, v5

    .line 426
    .line 427
    move v5, v13

    .line 428
    move-object/from16 v13, v18

    .line 429
    .line 430
    invoke-direct/range {v2 .. v16}, Lcom/tom_roush/pdfbox/text/TextPosition;-><init>(IFFLcom/tom_roush/pdfbox/util/Matrix;FFFFFLjava/lang/String;[ILcom/tom_roush/pdfbox/pdmodel/font/PDFont;FI)V

    .line 431
    .line 432
    .line 433
    check-cast v1, Lcom/tom_roush/pdfbox/text/PDFTextStripper;

    .line 434
    .line 435
    iget-boolean v4, v1, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->z:Z

    .line 436
    .line 437
    iget v5, v2, Lcom/tom_roush/pdfbox/text/TextPosition;->g:F

    .line 438
    .line 439
    iget v6, v2, Lcom/tom_roush/pdfbox/text/TextPosition;->f:F

    .line 440
    .line 441
    if-eqz v4, :cond_14

    .line 442
    .line 443
    iget-object v4, v2, Lcom/tom_roush/pdfbox/text/TextPosition;->p:Ljava/lang/String;

    .line 444
    .line 445
    iget-object v7, v1, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->I:Ljava/util/HashMap;

    .line 446
    .line 447
    invoke-virtual {v7, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 448
    .line 449
    .line 450
    move-result-object v8

    .line 451
    check-cast v8, Ljava/util/TreeMap;

    .line 452
    .line 453
    if-nez v8, :cond_10

    .line 454
    .line 455
    new-instance v8, Ljava/util/TreeMap;

    .line 456
    .line 457
    invoke-direct {v8}, Ljava/util/TreeMap;-><init>()V

    .line 458
    .line 459
    .line 460
    invoke-virtual {v7, v4, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 461
    .line 462
    .line 463
    :cond_10
    int-to-float v3, v3

    .line 464
    invoke-virtual {v2, v3}, Lcom/tom_roush/pdfbox/text/TextPosition;->c(F)F

    .line 465
    .line 466
    .line 467
    move-result v3

    .line 468
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 469
    .line 470
    .line 471
    move-result v4

    .line 472
    int-to-float v4, v4

    .line 473
    div-float/2addr v3, v4

    .line 474
    const/high16 v4, 0x40400000    # 3.0f

    .line 475
    .line 476
    div-float/2addr v3, v4

    .line 477
    sub-float v4, v6, v3

    .line 478
    .line 479
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 480
    .line 481
    .line 482
    move-result-object v4

    .line 483
    add-float v7, v6, v3

    .line 484
    .line 485
    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 486
    .line 487
    .line 488
    move-result-object v7

    .line 489
    invoke-virtual {v8, v4, v7}, Ljava/util/TreeMap;->subMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/SortedMap;

    .line 490
    .line 491
    .line 492
    move-result-object v4

    .line 493
    invoke-interface {v4}, Ljava/util/SortedMap;->values()Ljava/util/Collection;

    .line 494
    .line 495
    .line 496
    move-result-object v4

    .line 497
    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 498
    .line 499
    .line 500
    move-result-object v4

    .line 501
    :cond_11
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 502
    .line 503
    .line 504
    move-result v7

    .line 505
    if-eqz v7, :cond_12

    .line 506
    .line 507
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 508
    .line 509
    .line 510
    move-result-object v7

    .line 511
    check-cast v7, Ljava/util/TreeSet;

    .line 512
    .line 513
    sub-float v9, v5, v3

    .line 514
    .line 515
    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 516
    .line 517
    .line 518
    move-result-object v9

    .line 519
    add-float v10, v5, v3

    .line 520
    .line 521
    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 522
    .line 523
    .line 524
    move-result-object v10

    .line 525
    invoke-virtual {v7, v9, v10}, Ljava/util/TreeSet;->subSet(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/SortedSet;

    .line 526
    .line 527
    .line 528
    move-result-object v7

    .line 529
    invoke-interface {v7}, Ljava/util/Set;->isEmpty()Z

    .line 530
    .line 531
    .line 532
    move-result v7

    .line 533
    if-nez v7, :cond_11

    .line 534
    .line 535
    goto/16 :goto_b

    .line 536
    .line 537
    :cond_12
    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 538
    .line 539
    .line 540
    move-result-object v3

    .line 541
    invoke-virtual {v8, v3}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 542
    .line 543
    .line 544
    move-result-object v3

    .line 545
    check-cast v3, Ljava/util/TreeSet;

    .line 546
    .line 547
    if-nez v3, :cond_13

    .line 548
    .line 549
    new-instance v3, Ljava/util/TreeSet;

    .line 550
    .line 551
    invoke-direct {v3}, Ljava/util/TreeSet;-><init>()V

    .line 552
    .line 553
    .line 554
    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 555
    .line 556
    .line 557
    move-result-object v4

    .line 558
    invoke-virtual {v8, v4, v3}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 559
    .line 560
    .line 561
    :cond_13
    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 562
    .line 563
    .line 564
    move-result-object v4

    .line 565
    invoke-virtual {v3, v4}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 566
    .line 567
    .line 568
    :cond_14
    iget-boolean v3, v1, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->A:Z

    .line 569
    .line 570
    const/4 v4, -0x1

    .line 571
    if-eqz v3, :cond_1b

    .line 572
    .line 573
    move v7, v4

    .line 574
    move v8, v7

    .line 575
    move v9, v8

    .line 576
    move v10, v9

    .line 577
    move/from16 v3, v17

    .line 578
    .line 579
    :goto_8
    iget-object v11, v1, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->G:Ljava/util/ArrayList;

    .line 580
    .line 581
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    .line 582
    .line 583
    .line 584
    move-result v11

    .line 585
    if-ge v3, v11, :cond_1c

    .line 586
    .line 587
    if-ne v7, v4, :cond_1c

    .line 588
    .line 589
    iget-object v11, v1, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->G:Ljava/util/ArrayList;

    .line 590
    .line 591
    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 592
    .line 593
    .line 594
    move-result-object v11

    .line 595
    check-cast v11, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 596
    .line 597
    if-eqz v11, :cond_19

    .line 598
    .line 599
    invoke-virtual {v11, v6, v5}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->a(FF)Z

    .line 600
    .line 601
    .line 602
    move-result v12

    .line 603
    if-eqz v12, :cond_15

    .line 604
    .line 605
    mul-int/lit8 v7, v3, 0x2

    .line 606
    .line 607
    add-int/2addr v7, v0

    .line 608
    goto :goto_9

    .line 609
    :cond_15
    invoke-virtual {v11}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 610
    .line 611
    .line 612
    move-result v12

    .line 613
    cmpg-float v12, v6, v12

    .line 614
    .line 615
    if-ltz v12, :cond_16

    .line 616
    .line 617
    invoke-virtual {v11}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    .line 618
    .line 619
    .line 620
    move-result v12

    .line 621
    cmpg-float v12, v5, v12

    .line 622
    .line 623
    if-gez v12, :cond_17

    .line 624
    .line 625
    :cond_16
    if-ne v8, v4, :cond_17

    .line 626
    .line 627
    mul-int/lit8 v8, v3, 0x2

    .line 628
    .line 629
    goto :goto_9

    .line 630
    :cond_17
    invoke-virtual {v11}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 631
    .line 632
    .line 633
    move-result v12

    .line 634
    cmpg-float v12, v6, v12

    .line 635
    .line 636
    if-gez v12, :cond_18

    .line 637
    .line 638
    if-ne v9, v4, :cond_18

    .line 639
    .line 640
    mul-int/lit8 v9, v3, 0x2

    .line 641
    .line 642
    goto :goto_9

    .line 643
    :cond_18
    invoke-virtual {v11}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    .line 644
    .line 645
    .line 646
    move-result v11

    .line 647
    cmpg-float v11, v5, v11

    .line 648
    .line 649
    if-gez v11, :cond_1a

    .line 650
    .line 651
    if-ne v10, v4, :cond_1a

    .line 652
    .line 653
    mul-int/lit8 v10, v3, 0x2

    .line 654
    .line 655
    goto :goto_9

    .line 656
    :cond_19
    move/from16 v7, v17

    .line 657
    .line 658
    :cond_1a
    :goto_9
    add-int/lit8 v3, v3, 0x1

    .line 659
    .line 660
    goto :goto_8

    .line 661
    :cond_1b
    move v8, v4

    .line 662
    move v9, v8

    .line 663
    move v10, v9

    .line 664
    move/from16 v7, v17

    .line 665
    .line 666
    :cond_1c
    iget-object v1, v1, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->H:Ljava/util/ArrayList;

    .line 667
    .line 668
    if-eq v7, v4, :cond_1d

    .line 669
    .line 670
    move v8, v7

    .line 671
    goto :goto_a

    .line 672
    :cond_1d
    if-eq v8, v4, :cond_1e

    .line 673
    .line 674
    goto :goto_a

    .line 675
    :cond_1e
    if-eq v9, v4, :cond_1f

    .line 676
    .line 677
    move v8, v9

    .line 678
    goto :goto_a

    .line 679
    :cond_1f
    if-eq v10, v4, :cond_20

    .line 680
    .line 681
    move v8, v10

    .line 682
    goto :goto_a

    .line 683
    :cond_20
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 684
    .line 685
    .line 686
    move-result v3

    .line 687
    add-int/lit8 v8, v3, -0x1

    .line 688
    .line 689
    :goto_a
    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 690
    .line 691
    .line 692
    move-result-object v1

    .line 693
    check-cast v1, Ljava/util/List;

    .line 694
    .line 695
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 696
    .line 697
    .line 698
    move-result v3

    .line 699
    if-eqz v3, :cond_21

    .line 700
    .line 701
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 702
    .line 703
    .line 704
    goto :goto_b

    .line 705
    :cond_21
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 706
    .line 707
    .line 708
    move-result v3

    .line 709
    sub-int/2addr v3, v0

    .line 710
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 711
    .line 712
    .line 713
    move-result-object v3

    .line 714
    check-cast v3, Lcom/tom_roush/pdfbox/text/TextPosition;

    .line 715
    .line 716
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/text/TextPosition;->i()Z

    .line 717
    .line 718
    .line 719
    move-result v4

    .line 720
    if-eqz v4, :cond_22

    .line 721
    .line 722
    invoke-virtual {v3, v2}, Lcom/tom_roush/pdfbox/text/TextPosition;->a(Lcom/tom_roush/pdfbox/text/TextPosition;)Z

    .line 723
    .line 724
    .line 725
    move-result v4

    .line 726
    if-eqz v4, :cond_22

    .line 727
    .line 728
    invoke-virtual {v3, v2}, Lcom/tom_roush/pdfbox/text/TextPosition;->j(Lcom/tom_roush/pdfbox/text/TextPosition;)V

    .line 729
    .line 730
    .line 731
    goto :goto_b

    .line 732
    :cond_22
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/text/TextPosition;->i()Z

    .line 733
    .line 734
    .line 735
    move-result v4

    .line 736
    if-eqz v4, :cond_23

    .line 737
    .line 738
    invoke-virtual {v2, v3}, Lcom/tom_roush/pdfbox/text/TextPosition;->a(Lcom/tom_roush/pdfbox/text/TextPosition;)Z

    .line 739
    .line 740
    .line 741
    move-result v4

    .line 742
    if-eqz v4, :cond_23

    .line 743
    .line 744
    invoke-virtual {v2, v3}, Lcom/tom_roush/pdfbox/text/TextPosition;->j(Lcom/tom_roush/pdfbox/text/TextPosition;)V

    .line 745
    .line 746
    .line 747
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 748
    .line 749
    .line 750
    move-result v3

    .line 751
    sub-int/2addr v3, v0

    .line 752
    invoke-interface {v1, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 753
    .line 754
    .line 755
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 756
    .line 757
    .line 758
    goto :goto_b

    .line 759
    :cond_23
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 760
    .line 761
    .line 762
    :cond_24
    :goto_b
    return-void
.end method
