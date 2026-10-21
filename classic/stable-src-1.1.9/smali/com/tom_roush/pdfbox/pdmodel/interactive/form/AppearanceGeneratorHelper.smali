.class Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final d:Lcom/tom_roush/pdfbox/contentstream/operator/Operator;

.field public static final e:Lcom/tom_roush/pdfbox/contentstream/operator/Operator;

.field public static final f:[F


# instance fields
.field public final a:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDVariableText;

.field public b:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;

.field public c:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    const-string v0, "BMC"

    .line 2
    .line 3
    invoke-static {v0}, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;->a(Ljava/lang/String;)Lcom/tom_roush/pdfbox/contentstream/operator/Operator;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    sput-object v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->d:Lcom/tom_roush/pdfbox/contentstream/operator/Operator;

    .line 8
    .line 9
    const-string v0, "EMC"

    .line 10
    .line 11
    invoke-static {v0}, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;->a(Ljava/lang/String;)Lcom/tom_roush/pdfbox/contentstream/operator/Operator;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    sput-object v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->e:Lcom/tom_roush/pdfbox/contentstream/operator/Operator;

    .line 16
    .line 17
    const/4 v0, 0x3

    .line 18
    new-array v0, v0, [F

    .line 19
    .line 20
    fill-array-data v0, :array_0

    .line 21
    .line 22
    .line 23
    sput-object v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->f:[F

    .line 24
    .line 25
    return-void

    .line 26
    nop

    .line 27
    :array_0
    .array-data 4
        0x3f19999a    # 0.6f
        0x3f41c1c2
        0x3f57d7d8
    .end array-data
.end method

.method public constructor <init>(Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDVariableText;)V
    .locals 12

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->a:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDVariableText;

    .line 5
    .line 6
    const-string v0, "PdfBox-Android"

    .line 7
    .line 8
    iget-object v1, p1, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDField;->c:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;

    .line 9
    .line 10
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;->a()Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 11
    .line 12
    .line 13
    move-result-object v2

    .line 14
    if-nez v2, :cond_0

    .line 15
    .line 16
    goto/16 :goto_2

    .line 17
    .line 18
    :cond_0
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;->a()Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 19
    .line 20
    .line 21
    move-result-object v2

    .line 22
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDTerminalField;->f()Ljava/util/ArrayList;

    .line 23
    .line 24
    .line 25
    move-result-object v3

    .line 26
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 27
    .line 28
    .line 29
    move-result v4

    .line 30
    const/4 v5, 0x0

    .line 31
    :cond_1
    :goto_0
    if-ge v5, v4, :cond_5

    .line 32
    .line 33
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v6

    .line 37
    add-int/lit8 v5, v5, 0x1

    .line 38
    .line 39
    check-cast v6, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationWidget;

    .line 40
    .line 41
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->j()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceStream;

    .line 42
    .line 43
    .line 44
    move-result-object v6

    .line 45
    if-nez v6, :cond_2

    .line 46
    .line 47
    goto :goto_0

    .line 48
    :cond_2
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->e()Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 49
    .line 50
    .line 51
    move-result-object v6

    .line 52
    if-nez v6, :cond_3

    .line 53
    .line 54
    goto :goto_0

    .line 55
    :cond_3
    iget-object v7, v6, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 56
    .line 57
    sget-object v8, Lcom/tom_roush/pdfbox/cos/COSName;->K1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 58
    .line 59
    invoke-virtual {v7, v8}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->C(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 60
    .line 61
    .line 62
    move-result-object v7

    .line 63
    iget-object v9, v2, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 64
    .line 65
    invoke-virtual {v9, v8}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->C(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 66
    .line 67
    .line 68
    move-result-object v9

    .line 69
    invoke-virtual {v6, v8}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->j(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/util/Set;

    .line 70
    .line 71
    .line 72
    move-result-object v6

    .line 73
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 74
    .line 75
    .line 76
    move-result-object v6

    .line 77
    :cond_4
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 78
    .line 79
    .line 80
    move-result v8

    .line 81
    if-eqz v8, :cond_1

    .line 82
    .line 83
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object v8

    .line 87
    check-cast v8, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 88
    .line 89
    :try_start_0
    invoke-virtual {v2, v8}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->h(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    .line 90
    .line 91
    .line 92
    move-result-object v10

    .line 93
    if-nez v10, :cond_4

    .line 94
    .line 95
    new-instance v10, Ljava/lang/StringBuilder;

    .line 96
    .line 97
    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    .line 98
    .line 99
    .line 100
    const-string v11, "Adding font resource "

    .line 101
    .line 102
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    .line 104
    .line 105
    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 106
    .line 107
    .line 108
    const-string v11, " from widget to AcroForm"

    .line 109
    .line 110
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    .line 112
    .line 113
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object v10

    .line 117
    invoke-static {v0, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    .line 119
    .line 120
    invoke-virtual {v7, v8}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->M(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 121
    .line 122
    .line 123
    move-result-object v10

    .line 124
    invoke-virtual {v9, v8, v10}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 125
    .line 126
    .line 127
    goto :goto_1

    .line 128
    :catch_0
    const-string v8, "Unable to match field level font with AcroForm font"

    .line 129
    .line 130
    invoke-static {v0, v8}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    .line 132
    .line 133
    goto :goto_1

    .line 134
    :cond_5
    :goto_2
    const/4 v0, 0x0

    .line 135
    :try_start_1
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->R0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 136
    .line 137
    invoke-virtual {p1, v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDField;->c(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 138
    .line 139
    .line 140
    move-result-object v2

    .line 141
    instance-of v3, v2, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 142
    .line 143
    if-eqz v3, :cond_6

    .line 144
    .line 145
    check-cast v2, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 146
    .line 147
    goto :goto_3

    .line 148
    :cond_6
    move-object v2, v0

    .line 149
    :goto_3
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;->a()Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 150
    .line 151
    .line 152
    move-result-object v1

    .line 153
    new-instance v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;

    .line 154
    .line 155
    invoke-direct {v3, v2, v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;-><init>(Lcom/tom_roush/pdfbox/cos/COSString;Lcom/tom_roush/pdfbox/pdmodel/PDResources;)V

    .line 156
    .line 157
    .line 158
    iput-object v3, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->b:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 159
    .line 160
    return-void

    .line 161
    :catch_1
    move-exception p0

    .line 162
    new-instance v1, Ljava/io/IOException;

    .line 163
    .line 164
    new-instance v2, Ljava/lang/StringBuilder;

    .line 165
    .line 166
    const-string v3, "Could not process default appearance string \'"

    .line 167
    .line 168
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 169
    .line 170
    .line 171
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->R0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 172
    .line 173
    invoke-virtual {p1, v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDField;->c(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 174
    .line 175
    .line 176
    move-result-object v3

    .line 177
    instance-of v4, v3, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 178
    .line 179
    if-nez v4, :cond_7

    .line 180
    .line 181
    goto :goto_4

    .line 182
    :cond_7
    check-cast v3, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 183
    .line 184
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/cos/COSString;->c()Ljava/lang/String;

    .line 185
    .line 186
    .line 187
    move-result-object v0

    .line 188
    :goto_4
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 189
    .line 190
    .line 191
    const-string v0, "\' for field \'"

    .line 192
    .line 193
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 194
    .line 195
    .line 196
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDField;->a()Ljava/lang/String;

    .line 197
    .line 198
    .line 199
    move-result-object p1

    .line 200
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 201
    .line 202
    .line 203
    const-string p1, "\'"

    .line 204
    .line 205
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 206
    .line 207
    .line 208
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 209
    .line 210
    .line 211
    move-result-object p1

    .line 212
    invoke-direct {v1, p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 213
    .line 214
    .line 215
    throw v1
.end method

.method public static a(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;F)Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;
    .locals 5

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    add-float/2addr v1, p1

    .line 8
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    add-float/2addr v2, p1

    .line 13
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    .line 14
    .line 15
    .line 16
    move-result v3

    .line 17
    const/high16 v4, 0x40000000    # 2.0f

    .line 18
    .line 19
    mul-float/2addr p1, v4

    .line 20
    sub-float/2addr v3, p1

    .line 21
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    .line 22
    .line 23
    .line 24
    move-result p0

    .line 25
    sub-float/2addr p0, p1

    .line 26
    invoke-direct {v0, v1, v2, v3, p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;-><init>(FFFF)V

    .line 27
    .line 28
    .line 29
    return-object v0
.end method

.method public static b(Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationWidget;Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceStream;)Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;
    .locals 1

    .line 1
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->f()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    if-nez p1, :cond_0

    .line 6
    .line 7
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->k()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    new-instance p1, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 15
    .line 16
    invoke-direct {p1}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;-><init>()V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    invoke-virtual {p1, v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->o(F)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    .line 27
    .line 28
    .line 29
    move-result p0

    .line 30
    invoke-virtual {p1, p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->q(F)V

    .line 31
    .line 32
    .line 33
    :cond_0
    return-object p1
.end method

.method public static c(Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;I)F
    .locals 2

    .line 1
    instance-of v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType3Font;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    check-cast p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType3Font;

    .line 7
    .line 8
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType3Font;->Q(I)Lcom/tom_roush/pdfbox/pdmodel/font/PDType3CharProc;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    if-eqz p1, :cond_3

    .line 13
    .line 14
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType3Font;->e()Lcom/tom_roush/fontbox/util/BoundingBox;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType3CharProc;->h()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    if-eqz p1, :cond_3

    .line 23
    .line 24
    iget v0, p0, Lcom/tom_roush/fontbox/util/BoundingBox;->a:F

    .line 25
    .line 26
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    invoke-virtual {p1, v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->k(F)V

    .line 35
    .line 36
    .line 37
    iget v0, p0, Lcom/tom_roush/fontbox/util/BoundingBox;->b:F

    .line 38
    .line 39
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 40
    .line 41
    .line 42
    move-result v1

    .line 43
    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    .line 44
    .line 45
    .line 46
    move-result v0

    .line 47
    invoke-virtual {p1, v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->l(F)V

    .line 48
    .line 49
    .line 50
    iget v0, p0, Lcom/tom_roush/fontbox/util/BoundingBox;->c:F

    .line 51
    .line 52
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->h()F

    .line 53
    .line 54
    .line 55
    move-result v1

    .line 56
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    .line 57
    .line 58
    .line 59
    move-result v0

    .line 60
    invoke-virtual {p1, v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->o(F)V

    .line 61
    .line 62
    .line 63
    iget p0, p0, Lcom/tom_roush/fontbox/util/BoundingBox;->d:F

    .line 64
    .line 65
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    .line 66
    .line 67
    .line 68
    move-result v0

    .line 69
    invoke-static {p0, v0}, Ljava/lang/Math;->min(FF)F

    .line 70
    .line 71
    .line 72
    move-result p0

    .line 73
    invoke-virtual {p1, p0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->q(F)V

    .line 74
    .line 75
    .line 76
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->s()Landroid/graphics/Path;

    .line 77
    .line 78
    .line 79
    move-result-object v1

    .line 80
    goto :goto_0

    .line 81
    :cond_0
    instance-of v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDVectorFont;

    .line 82
    .line 83
    if-eqz v0, :cond_1

    .line 84
    .line 85
    check-cast p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDVectorFont;

    .line 86
    .line 87
    invoke-interface {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDVectorFont;->h(I)Landroid/graphics/Path;

    .line 88
    .line 89
    .line 90
    move-result-object v1

    .line 91
    goto :goto_0

    .line 92
    :cond_1
    instance-of v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;

    .line 93
    .line 94
    if-eqz v0, :cond_2

    .line 95
    .line 96
    check-cast p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;

    .line 97
    .line 98
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->r:Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;

    .line 99
    .line 100
    invoke-virtual {v0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/encoding/Encoding;->f(I)Ljava/lang/String;

    .line 101
    .line 102
    .line 103
    move-result-object p1

    .line 104
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDSimpleFont;->L(Ljava/lang/String;)Landroid/graphics/Path;

    .line 105
    .line 106
    .line 107
    move-result-object v1

    .line 108
    goto :goto_0

    .line 109
    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    .line 110
    .line 111
    const-string v0, "Unknown font class: "

    .line 112
    .line 113
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 114
    .line 115
    .line 116
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 117
    .line 118
    .line 119
    move-result-object p0

    .line 120
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 121
    .line 122
    .line 123
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 124
    .line 125
    .line 126
    move-result-object p0

    .line 127
    const-string p1, "PdfBox-Android"

    .line 128
    .line 129
    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    .line 131
    .line 132
    :cond_3
    :goto_0
    if-nez v1, :cond_4

    .line 133
    .line 134
    const/high16 p0, -0x40800000    # -1.0f

    .line 135
    .line 136
    return p0

    .line 137
    :cond_4
    new-instance p0, Landroid/graphics/RectF;

    .line 138
    .line 139
    invoke-direct {p0}, Landroid/graphics/RectF;-><init>()V

    .line 140
    .line 141
    .line 142
    const/4 p1, 0x1

    .line 143
    invoke-virtual {v1, p0, p1}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    .line 144
    .line 145
    .line 146
    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    .line 147
    .line 148
    .line 149
    move-result p0

    .line 150
    return p0
.end method


# virtual methods
.method public final d(Ljava/lang/String;)V
    .locals 50

    move-object/from16 v0, p0

    .line 1
    iget-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->a:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDVariableText;

    iget-object v2, v1, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDField;->c:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;

    .line 2
    iget-object v3, v1, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDField;->k:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 3
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->n:Lcom/tom_roush/pdfbox/cos/COSName;

    invoke-virtual {v3, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    move-result-object v3

    check-cast v3, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    if-eqz v3, :cond_0

    .line 4
    new-instance v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDFormFieldAdditionalActions;

    invoke-direct {v5, v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDFormFieldAdditionalActions;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    .line 5
    :goto_0
    const-string v3, "PdfBox-Android"

    if-nez v5, :cond_1

    goto/16 :goto_2

    .line 6
    :cond_1
    iget-object v5, v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDFormFieldAdditionalActions;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->A1:Lcom/tom_roush/pdfbox/cos/COSName;

    invoke-virtual {v5, v6}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    move-result-object v5

    check-cast v5, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    if-eqz v5, :cond_f

    .line 7
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->r4:Lcom/tom_roush/pdfbox/cos/COSName;

    invoke-virtual {v5, v6}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->O(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/String;

    move-result-object v6

    .line 8
    const-string v7, "JavaScript"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 9
    new-instance v6, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDActionJavaScript;

    .line 10
    invoke-direct {v6, v5}, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDAction;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    goto/16 :goto_1

    .line 11
    :cond_2
    const-string v7, "GoTo"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 12
    new-instance v6, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDActionGoTo;

    .line 13
    invoke-direct {v6, v5}, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDAction;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    goto/16 :goto_1

    .line 14
    :cond_3
    const-string v7, "Launch"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 15
    new-instance v6, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDActionLaunch;

    .line 16
    invoke-direct {v6, v5}, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDAction;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    goto/16 :goto_1

    .line 17
    :cond_4
    const-string v7, "GoToR"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 18
    new-instance v6, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDActionRemoteGoTo;

    .line 19
    invoke-direct {v6, v5}, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDAction;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    goto/16 :goto_1

    .line 20
    :cond_5
    const-string v7, "URI"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 21
    new-instance v6, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDActionURI;

    .line 22
    invoke-direct {v6, v5}, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDAction;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    goto/16 :goto_1

    .line 23
    :cond_6
    const-string v7, "Named"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7

    .line 24
    new-instance v6, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDActionNamed;

    .line 25
    invoke-direct {v6, v5}, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDAction;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    goto/16 :goto_1

    .line 26
    :cond_7
    const-string v7, "Sound"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8

    .line 27
    new-instance v6, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDActionSound;

    .line 28
    invoke-direct {v6, v5}, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDAction;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    goto :goto_1

    .line 29
    :cond_8
    const-string v7, "Movie"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9

    .line 30
    new-instance v6, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDActionMovie;

    .line 31
    invoke-direct {v6, v5}, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDAction;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    goto :goto_1

    .line 32
    :cond_9
    const-string v7, "ImportData"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a

    .line 33
    new-instance v6, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDActionImportData;

    .line 34
    invoke-direct {v6, v5}, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDAction;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    goto :goto_1

    .line 35
    :cond_a
    const-string v7, "ResetForm"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b

    .line 36
    new-instance v6, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDActionResetForm;

    .line 37
    invoke-direct {v6, v5}, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDAction;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    goto :goto_1

    .line 38
    :cond_b
    const-string v7, "Hide"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c

    .line 39
    new-instance v6, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDActionHide;

    .line 40
    invoke-direct {v6, v5}, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDAction;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    goto :goto_1

    .line 41
    :cond_c
    const-string v7, "SubmitForm"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_d

    .line 42
    new-instance v6, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDActionSubmitForm;

    .line 43
    invoke-direct {v6, v5}, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDAction;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    goto :goto_1

    .line 44
    :cond_d
    const-string v7, "Thread"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_e

    .line 45
    new-instance v6, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDActionThread;

    .line 46
    invoke-direct {v6, v5}, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDAction;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    goto :goto_1

    .line 47
    :cond_e
    const-string v7, "GoToE"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_f

    .line 48
    new-instance v6, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDActionEmbeddedGoTo;

    .line 49
    invoke-direct {v6, v5}, Lcom/tom_roush/pdfbox/pdmodel/interactive/action/PDAction;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    goto :goto_1

    :cond_f
    const/4 v6, 0x0

    :goto_1
    if-eqz v6, :cond_10

    .line 50
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 51
    const-string v5, "Field contains a formatting action but no ScriptingHandler has been supplied - formatted value might be incorrect"

    invoke-static {v3, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_10
    :goto_2
    move-object/from16 v5, p1

    .line 52
    iput-object v5, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->c:Ljava/lang/String;

    .line 53
    instance-of v5, v1, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDTextField;

    const/16 v6, 0x1000

    if-eqz v5, :cond_11

    move-object v7, v1

    check-cast v7, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDTextField;

    .line 54
    iget-object v7, v7, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDField;->k:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 55
    sget-object v8, Lcom/tom_roush/pdfbox/cos/COSName;->B1:Lcom/tom_roush/pdfbox/cos/COSName;

    invoke-virtual {v7, v8, v6}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->J(Lcom/tom_roush/pdfbox/cos/COSName;I)Z

    move-result v7

    if-nez v7, :cond_11

    .line 56
    iget-object v7, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->c:Ljava/lang/String;

    const-string v8, "\\u000D\\u000A|[\\u000A\\u000B\\u000C\\u000D\\u0085\\u2028\\u2029]"

    const-string v9, " "

    invoke-virtual {v7, v8, v9}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->c:Ljava/lang/String;

    .line 57
    :cond_11
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDTerminalField;->f()Ljava/util/ArrayList;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v10, 0x0

    :goto_3
    if-ge v10, v8, :cond_93

    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v10, v10, 0x1

    check-cast v11, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationWidget;

    .line 58
    iget-object v12, v11, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    iget-object v13, v11, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 59
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 60
    const-string v14, "PMD"

    invoke-static {v14}, Lcom/tom_roush/pdfbox/cos/COSName;->c(Ljava/lang/String;)Lcom/tom_roush/pdfbox/cos/COSName;

    move-result-object v14

    .line 61
    iget-object v15, v12, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    invoke-interface {v15, v14}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v14

    .line 62
    const-string v15, "widget of field "

    if-eqz v14, :cond_12

    .line 63
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDField;->a()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " is a PaperMetaData widget, no appearance stream created"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v3, v11}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 64
    :cond_12
    iget-object v14, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->b:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;

    .line 65
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->R0:Lcom/tom_roush/pdfbox/cos/COSName;

    invoke-virtual {v12, v6}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    move-result-object v16

    if-eqz v16, :cond_13

    .line 66
    invoke-virtual {v12, v6}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    move-result-object v6

    check-cast v6, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 67
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;->a()Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    move-result-object v4

    .line 68
    new-instance v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;

    invoke-direct {v9, v6, v4}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;-><init>(Lcom/tom_roush/pdfbox/cos/COSString;Lcom/tom_roush/pdfbox/pdmodel/PDResources;)V

    .line 69
    iput-object v9, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->b:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;

    .line 70
    :cond_13
    invoke-virtual {v11}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->k()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    move-result-object v4

    if-nez v4, :cond_14

    .line 71
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->A:Lcom/tom_roush/pdfbox/cos/COSName;

    invoke-virtual {v12, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->Q(Lcom/tom_roush/pdfbox/cos/COSName;)V

    .line 72
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDField;->a()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " has no rectangle, no appearance stream created"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_4
    const/16 v6, 0x1000

    goto :goto_3

    .line 73
    :cond_14
    invoke-virtual {v11}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->e()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceDictionary;

    move-result-object v4

    if-nez v4, :cond_15

    .line 74
    new-instance v4, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceDictionary;

    invoke-direct {v4}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceDictionary;-><init>()V

    .line 75
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->A:Lcom/tom_roush/pdfbox/cos/COSName;

    invoke-virtual {v13, v6, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->U(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;)V

    .line 76
    :cond_15
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceDictionary;->a()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceEntry;

    move-result-object v6

    const/4 v9, 0x0

    if-nez v6, :cond_16

    goto :goto_5

    .line 77
    :cond_16
    iget-object v15, v6, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceEntry;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    instance-of v15, v15, Lcom/tom_roush/pdfbox/cos/COSStream;

    if-nez v15, :cond_17

    goto :goto_5

    .line 78
    :cond_17
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceEntry;->a()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceStream;

    move-result-object v15

    invoke-virtual {v15}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->f()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    move-result-object v15

    if-nez v15, :cond_18

    goto :goto_5

    .line 79
    :cond_18
    invoke-virtual {v15}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    move-result v20

    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->abs(F)F

    move-result v20

    cmpl-float v20, v20, v9

    if-lez v20, :cond_19

    invoke-virtual {v15}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    move-result v15

    invoke-static {v15}, Ljava/lang/Math;->abs(F)F

    move-result v15

    cmpl-float v15, v15, v9

    if-lez v15, :cond_19

    .line 80
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceEntry;->a()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceStream;

    move-result-object v4

    move/from16 v21, v5

    move-object/from16 v22, v7

    move v15, v8

    goto/16 :goto_10

    .line 81
    :cond_19
    :goto_5
    new-instance v6, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceStream;

    .line 82
    iget-object v15, v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;->c:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

    .line 83
    invoke-direct {v6, v15}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;-><init>(Lcom/tom_roush/pdfbox/pdmodel/PDDocument;)V

    .line 84
    sget-object v15, Lcom/tom_roush/pdfbox/cos/COSName;->g3:Lcom/tom_roush/pdfbox/cos/COSName;

    invoke-virtual {v13, v15}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    move-result-object v15

    .line 85
    instance-of v9, v15, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    if-eqz v9, :cond_1a

    .line 86
    new-instance v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceCharacteristicsDictionary;

    check-cast v15, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    invoke-direct {v9, v15}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceCharacteristicsDictionary;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    goto :goto_6

    :cond_1a
    const/4 v9, 0x0

    :goto_6
    if-eqz v9, :cond_1b

    .line 87
    iget-object v9, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceCharacteristicsDictionary;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 88
    sget-object v15, Lcom/tom_roush/pdfbox/cos/COSName;->c4:Lcom/tom_roush/pdfbox/cos/COSName;

    move/from16 v21, v5

    move-object/from16 v22, v7

    const/4 v5, 0x0

    const/4 v7, 0x0

    .line 89
    invoke-virtual {v9, v15, v7, v5}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    move-result v9

    goto :goto_7

    :cond_1b
    move/from16 v21, v5

    move-object/from16 v22, v7

    const/4 v9, 0x0

    .line 90
    :goto_7
    invoke-virtual {v11}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->k()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    move-result-object v5

    move v15, v8

    int-to-double v7, v9

    move-wide/from16 v23, v7

    .line 91
    invoke-static/range {v23 .. v24}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v7

    move-object/from16 v25, v5

    const/4 v5, 0x0

    invoke-static {v7, v8, v5, v5}, Lcom/tom_roush/pdfbox/util/Matrix;->e(DFF)Lcom/tom_roush/pdfbox/util/Matrix;

    move-result-object v7

    .line 92
    invoke-virtual/range {v25 .. v25}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    move-result v5

    invoke-virtual/range {v25 .. v25}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    move-result v8

    invoke-virtual {v7, v5, v8}, Lcom/tom_roush/pdfbox/util/Matrix;->o(FF)Landroid/graphics/PointF;

    move-result-object v5

    .line 93
    new-instance v7, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    iget v8, v5, Landroid/graphics/PointF;->x:F

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    iget v5, v5, Landroid/graphics/PointF;->y:F

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    invoke-direct {v7, v8, v5}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;-><init>(FF)V

    .line 94
    invoke-virtual {v6, v7}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->i(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V

    if-nez v9, :cond_1c

    .line 95
    new-instance v5, Li3;

    invoke-direct {v5}, Li3;-><init>()V

    goto :goto_a

    :cond_1c
    const/16 v5, 0x5a

    if-eq v9, v5, :cond_1f

    const/16 v5, 0xb4

    if-eq v9, v5, :cond_1e

    const/16 v5, 0x10e

    if-eq v9, v5, :cond_1d

    const/4 v5, 0x0

    :goto_8
    const/4 v7, 0x0

    goto :goto_9

    .line 96
    :cond_1d
    invoke-virtual {v7}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->h()F

    move-result v5

    move v7, v5

    const/4 v5, 0x0

    goto :goto_9

    .line 97
    :cond_1e
    invoke-virtual {v7}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    move-result v5

    .line 98
    invoke-virtual {v7}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->h()F

    move-result v7

    goto :goto_9

    .line 99
    :cond_1f
    invoke-virtual {v7}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    move-result v5

    goto :goto_8

    .line 100
    :goto_9
    invoke-static/range {v23 .. v24}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v8

    invoke-static {v8, v9, v5, v7}, Lcom/tom_roush/pdfbox/util/Matrix;->e(DFF)Lcom/tom_roush/pdfbox/util/Matrix;

    move-result-object v5

    .line 101
    invoke-virtual {v5}, Lcom/tom_roush/pdfbox/util/Matrix;->c()Li3;

    move-result-object v5

    .line 102
    :goto_a
    iget v7, v5, Li3;->o:I

    const/4 v8, -0x1

    if-eq v7, v8, :cond_20

    goto/16 :goto_e

    .line 103
    :cond_20
    iget-wide v7, v5, Li3;->c:D

    move-wide/from16 v23, v7

    iget-wide v7, v5, Li3;->k:D

    mul-double v25, v23, v7

    move-wide/from16 v27, v7

    iget-wide v7, v5, Li3;->j:D

    move-wide/from16 v29, v7

    iget-wide v7, v5, Li3;->l:D

    mul-double v31, v29, v7

    add-double v31, v31, v25

    const-wide/16 v25, 0x0

    cmpl-double v9, v31, v25

    if-eqz v9, :cond_21

    const/16 v7, 0x20

    goto/16 :goto_e

    :cond_21
    move-wide/from16 v31, v7

    .line 104
    iget-wide v7, v5, Li3;->m:D

    cmpl-double v7, v7, v25

    const-wide/high16 v33, 0x3ff0000000000000L    # 1.0

    if-nez v7, :cond_24

    iget-wide v8, v5, Li3;->n:D

    cmpl-double v7, v8, v25

    if-eqz v7, :cond_22

    goto :goto_b

    :cond_22
    cmpl-double v7, v23, v33

    if-nez v7, :cond_23

    cmpl-double v7, v31, v33

    if-nez v7, :cond_23

    cmpl-double v7, v27, v25

    if-nez v7, :cond_23

    cmpl-double v7, v29, v25

    if-nez v7, :cond_23

    const/4 v7, 0x0

    goto :goto_e

    :cond_23
    const/4 v7, 0x0

    goto :goto_c

    :cond_24
    :goto_b
    const/4 v7, 0x1

    :goto_c
    mul-double v8, v23, v31

    mul-double v35, v27, v29

    sub-double v8, v8, v35

    cmpg-double v8, v8, v25

    if-gez v8, :cond_25

    or-int/lit8 v7, v7, 0x40

    :cond_25
    mul-double v8, v23, v23

    mul-double v35, v29, v29

    add-double v35, v35, v8

    mul-double v8, v27, v27

    mul-double v37, v31, v31

    add-double v37, v37, v8

    cmpl-double v8, v35, v37

    if-eqz v8, :cond_26

    or-int/lit8 v7, v7, 0x4

    goto :goto_d

    :cond_26
    cmpl-double v8, v35, v33

    if-eqz v8, :cond_27

    or-int/lit8 v7, v7, 0x2

    :cond_27
    :goto_d
    cmpl-double v8, v23, v25

    if-nez v8, :cond_28

    cmpl-double v8, v31, v25

    if-eqz v8, :cond_29

    :cond_28
    cmpl-double v8, v29, v25

    if-nez v8, :cond_2a

    cmpl-double v9, v27, v25

    if-nez v9, :cond_2a

    cmpg-double v9, v23, v25

    if-ltz v9, :cond_29

    cmpg-double v9, v31, v25

    if-gez v9, :cond_2a

    :cond_29
    or-int/lit8 v7, v7, 0x8

    goto :goto_e

    :cond_2a
    cmpl-double v9, v27, v25

    if-nez v9, :cond_2b

    if-eqz v8, :cond_2c

    :cond_2b
    or-int/lit8 v7, v7, 0x10

    :cond_2c
    :goto_e
    if-nez v7, :cond_2d

    const/4 v7, 0x1

    goto :goto_f

    :cond_2d
    const/4 v7, 0x0

    :goto_f
    if-nez v7, :cond_2e

    .line 105
    invoke-virtual {v6, v5}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->j(Li3;)V

    .line 106
    :cond_2e
    iget-object v5, v6, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDXObject;->c:Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    iget-object v7, v5, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 107
    sget-object v8, Lcom/tom_roush/pdfbox/cos/COSName;->V1:Lcom/tom_roush/pdfbox/cos/COSName;

    const/4 v9, 0x1

    invoke-virtual {v7, v8, v9}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->S(Lcom/tom_roush/pdfbox/cos/COSName;I)V

    .line 108
    new-instance v7, Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    invoke-direct {v7}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;-><init>()V

    .line 109
    iget-object v5, v5, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 110
    sget-object v8, Lcom/tom_roush/pdfbox/cos/COSName;->i4:Lcom/tom_roush/pdfbox/cos/COSName;

    invoke-virtual {v5, v8, v7}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->U(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;)V

    .line 111
    iget-object v4, v4, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceDictionary;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->l3:Lcom/tom_roush/pdfbox/cos/COSName;

    invoke-virtual {v4, v5, v6}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->U(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;)V

    move-object v4, v6

    .line 112
    :goto_10
    iget-object v5, v4, Lcom/tom_roush/pdfbox/pdmodel/graphics/PDXObject;->c:Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->g3:Lcom/tom_roush/pdfbox/cos/COSName;

    invoke-virtual {v13, v6}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    move-result-object v6

    .line 113
    instance-of v7, v6, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    if-eqz v7, :cond_2f

    .line 114
    new-instance v7, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceCharacteristicsDictionary;

    check-cast v6, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    invoke-direct {v7, v6}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceCharacteristicsDictionary;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    goto :goto_11

    :cond_2f
    const/4 v7, 0x0

    .line 115
    :goto_11
    const-string v6, "Error: fill is not allowed within a text block."

    const-string v8, "f"

    if-nez v7, :cond_31

    const/high16 v23, 0x40000000    # 2.0f

    .line 116
    iget-object v9, v5, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    const/high16 v24, 0x3f800000    # 1.0f

    .line 117
    sget-object v13, Lcom/tom_roush/pdfbox/cos/COSName;->K2:Lcom/tom_roush/pdfbox/cos/COSName;

    move-object/from16 v25, v6

    move/from16 v26, v10

    const/4 v6, 0x0

    const/4 v10, 0x0

    .line 118
    invoke-virtual {v9, v13, v10, v6}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    move-result v9

    if-nez v9, :cond_30

    goto :goto_12

    :cond_30
    move/from16 v29, v15

    goto/16 :goto_1c

    :cond_31
    move-object/from16 v25, v6

    move/from16 v26, v10

    const/high16 v23, 0x40000000    # 2.0f

    const/high16 v24, 0x3f800000    # 1.0f

    .line 119
    :goto_12
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v6}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 120
    new-instance v9, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;

    .line 121
    iget-object v10, v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;->c:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

    .line 122
    invoke-direct {v9, v10, v4, v6}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;-><init>(Lcom/tom_roush/pdfbox/pdmodel/PDDocument;Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceStream;Ljava/io/ByteArrayOutputStream;)V

    if-eqz v7, :cond_3f

    .line 123
    sget-object v10, Lcom/tom_roush/pdfbox/cos/COSName;->S:Lcom/tom_roush/pdfbox/cos/COSName;

    invoke-virtual {v7, v10}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceCharacteristicsDictionary;->a(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    move-result-object v10

    if-eqz v10, :cond_33

    .line 124
    invoke-virtual {v9, v10}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->g(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;)V

    .line 125
    invoke-static {v11, v4}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->b(Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationWidget;Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceStream;)Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    move-result-object v10

    .line 126
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    move-result v13

    move-object/from16 v27, v6

    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    move-result v6

    move-object/from16 v28, v10

    invoke-virtual/range {v28 .. v28}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    move-result v10

    move/from16 v29, v15

    invoke-virtual/range {v28 .. v28}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    move-result v15

    invoke-virtual {v9, v13, v6, v10, v15}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->b(FFFF)V

    .line 127
    iget-boolean v6, v9, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->l:Z

    if-nez v6, :cond_32

    .line 128
    invoke-virtual {v9, v8}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->r(Ljava/lang/String;)V

    goto :goto_13

    .line 129
    :cond_32
    invoke-static/range {v25 .. v25}, Loy;->i(Ljava/lang/String;)V

    return-void

    :cond_33
    move-object/from16 v27, v6

    move/from16 v29, v15

    .line 130
    :goto_13
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->Q:Lcom/tom_roush/pdfbox/cos/COSName;

    invoke-virtual {v7, v6}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceCharacteristicsDictionary;->a(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    move-result-object v6

    if-eqz v6, :cond_3a

    .line 131
    iget-object v7, v6, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;->c:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;

    .line 132
    iget-object v10, v9, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->o:Ljava/util/Stack;

    invoke-virtual {v10}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_35

    .line 133
    invoke-virtual {v10}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v13

    if-eq v13, v7, :cond_34

    goto :goto_14

    :cond_34
    move-object/from16 v28, v6

    goto :goto_17

    .line 134
    :cond_35
    :goto_14
    instance-of v13, v7, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceGray;

    if-nez v13, :cond_36

    instance-of v13, v7, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;

    if-eqz v13, :cond_37

    :cond_36
    move-object/from16 v28, v6

    goto :goto_15

    .line 135
    :cond_37
    iget-object v13, v9, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->k:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 136
    sget-object v15, Lcom/tom_roush/pdfbox/cos/COSName;->F0:Lcom/tom_roush/pdfbox/cos/COSName;

    move-object/from16 v28, v6

    const-string v6, "cs"

    invoke-virtual {v13, v15, v6, v7}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->a(Lcom/tom_roush/pdfbox/cos/COSName;Ljava/lang/String;Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;)Lcom/tom_roush/pdfbox/cos/COSName;

    move-result-object v6

    goto :goto_16

    .line 137
    :goto_15
    invoke-virtual {v7}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;->f()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/tom_roush/pdfbox/cos/COSName;->c(Ljava/lang/String;)Lcom/tom_roush/pdfbox/cos/COSName;

    move-result-object v6

    .line 138
    :goto_16
    iget-object v13, v9, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->j:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v6, v13}, Lcom/tom_roush/pdfbox/cos/COSName;->z(Ljava/io/OutputStream;)V

    .line 139
    iget-object v6, v9, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->j:Ljava/io/ByteArrayOutputStream;

    const/16 v13, 0x20

    invoke-virtual {v6, v13}, Ljava/io/OutputStream;->write(I)V

    .line 140
    const-string v6, "CS"

    invoke-virtual {v9, v6}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->r(Ljava/lang/String;)V

    .line 141
    invoke-virtual {v10}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_38

    .line 142
    invoke-virtual {v10, v7}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    goto :goto_17

    .line 143
    :cond_38
    invoke-virtual {v10}, Ljava/util/AbstractCollection;->size()I

    move-result v6

    const/16 v19, 0x1

    add-int/lit8 v6, v6, -0x1

    invoke-virtual {v10, v7, v6}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    .line 144
    :goto_17
    invoke-virtual/range {v28 .. v28}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;->a()[F

    move-result-object v6

    array-length v7, v6

    const/4 v10, 0x0

    :goto_18
    if-ge v10, v7, :cond_39

    aget v13, v6, v10

    .line 145
    invoke-virtual {v9, v13}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->p(F)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_18

    .line 146
    :cond_39
    const-string v6, "SC"

    invoke-virtual {v9, v6}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->r(Ljava/lang/String;)V

    move/from16 v6, v24

    goto :goto_19

    :cond_3a
    move-object/from16 v28, v6

    const/4 v6, 0x0

    .line 147
    :goto_19
    invoke-virtual {v11}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationWidget;->q()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;

    move-result-object v7

    if-eqz v7, :cond_3b

    .line 148
    invoke-virtual {v7}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;->c()F

    move-result v10

    const/16 v20, 0x0

    cmpl-float v10, v10, v20

    if-lez v10, :cond_3c

    .line 149
    invoke-virtual {v7}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;->c()F

    move-result v6

    goto :goto_1a

    :cond_3b
    const/16 v20, 0x0

    :cond_3c
    :goto_1a
    cmpl-float v7, v6, v20

    if-lez v7, :cond_40

    if-eqz v28, :cond_40

    cmpl-float v7, v6, v24

    if-eqz v7, :cond_3d

    .line 150
    invoke-virtual {v9, v6}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->p(F)V

    .line 151
    const-string v7, "w"

    invoke-virtual {v9, v7}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->r(Ljava/lang/String;)V

    .line 152
    :cond_3d
    invoke-static {v11, v4}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->b(Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationWidget;Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceStream;)Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    move-result-object v7

    const/high16 v10, 0x3f000000    # 0.5f

    div-float v6, v6, v23

    .line 153
    invoke-static {v10, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    invoke-static {v7, v6}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->a(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;F)Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    move-result-object v6

    .line 154
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    move-result v7

    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    move-result v10

    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    move-result v13

    .line 155
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    move-result v6

    .line 156
    invoke-virtual {v9, v7, v10, v13, v6}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->b(FFFF)V

    .line 157
    iget-boolean v6, v9, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->l:Z

    if-nez v6, :cond_3e

    .line 158
    const-string v6, "s"

    invoke-virtual {v9, v6}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->r(Ljava/lang/String;)V

    goto :goto_1b

    .line 159
    :cond_3e
    const-string v0, "Error: closeAndStroke is not allowed within a text block."

    invoke-static {v0}, Loy;->i(Ljava/lang/String;)V

    return-void

    :cond_3f
    move-object/from16 v27, v6

    move/from16 v29, v15

    .line 160
    :cond_40
    :goto_1b
    invoke-virtual {v9}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->close()V

    .line 161
    invoke-virtual/range {v27 .. v27}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 162
    invoke-virtual/range {v27 .. v27}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v6

    .line 163
    iget-object v7, v5, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    const/4 v10, 0x0

    .line 164
    invoke-virtual {v7, v10}, Lcom/tom_roush/pdfbox/cos/COSStream;->a0(Lcom/tom_roush/pdfbox/cos/COSBase;)Ljava/io/OutputStream;

    move-result-object v7

    .line 165
    invoke-virtual {v7, v6}, Ljava/io/OutputStream;->write([B)V

    .line 166
    invoke-virtual {v7}, Ljava/io/OutputStream;->close()V

    .line 167
    :goto_1c
    iget-object v6, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->b:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 168
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->e()Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    move-result-object v7

    if-nez v7, :cond_41

    .line 169
    new-instance v7, Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    invoke-direct {v7}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;-><init>()V

    .line 170
    iget-object v9, v5, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    .line 171
    sget-object v10, Lcom/tom_roush/pdfbox/cos/COSName;->i4:Lcom/tom_roush/pdfbox/cos/COSName;

    invoke-virtual {v9, v10, v7}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->U(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;)V

    .line 172
    :cond_41
    iget-object v9, v6, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;->b:Lcom/tom_roush/pdfbox/cos/COSName;

    invoke-virtual {v7, v9}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->h(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    move-result-object v9

    if-nez v9, :cond_43

    .line 173
    iget-object v9, v6, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;->b:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 174
    iget-object v6, v6, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;->c:Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    .line 175
    sget-object v10, Lcom/tom_roush/pdfbox/cos/COSName;->K1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 176
    iget-object v7, v7, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    invoke-virtual {v7, v10}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->C(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSDictionary;

    move-result-object v13

    if-nez v13, :cond_42

    .line 177
    new-instance v13, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    invoke-direct {v13}, Lcom/tom_roush/pdfbox/cos/COSDictionary;-><init>()V

    .line 178
    invoke-virtual {v7, v10, v13}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 179
    :cond_42
    invoke-virtual {v13, v9, v6}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->U(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;)V

    .line 180
    :cond_43
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v6}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 181
    new-instance v7, Lcom/tom_roush/pdfbox/pdfwriter/ContentStreamWriter;

    invoke-direct {v7, v6}, Lcom/tom_roush/pdfbox/pdfwriter/ContentStreamWriter;-><init>(Ljava/io/ByteArrayOutputStream;)V

    .line 182
    new-instance v9, Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;

    invoke-direct {v9, v4}, Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;-><init>(Lcom/tom_roush/pdfbox/contentstream/PDContentStream;)V

    .line 183
    :goto_1d
    invoke-virtual {v9}, Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;->w()Ljava/lang/Object;

    move-result-object v10

    iget-object v13, v9, Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;->e:Ljava/util/ArrayList;

    if-eqz v10, :cond_44

    .line 184
    invoke-virtual {v13, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1d

    .line 185
    :cond_44
    sget-object v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->d:Lcom/tom_roush/pdfbox/contentstream/operator/Operator;

    invoke-virtual {v13, v9}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v10

    .line 186
    const-string v15, "\n"

    move-object/from16 v27, v14

    iget-object v14, v7, Lcom/tom_roush/pdfbox/pdfwriter/ContentStreamWriter;->a:Ljava/io/ByteArrayOutputStream;

    move-object/from16 v30, v5

    const/4 v5, -0x1

    if-ne v10, v5, :cond_47

    .line 187
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v10, 0x0

    :goto_1e
    if-ge v10, v5, :cond_45

    move/from16 v31, v5

    invoke-virtual {v13, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v10, v10, 0x1

    .line 188
    invoke-virtual {v7, v5}, Lcom/tom_roush/pdfbox/pdfwriter/ContentStreamWriter;->a(Ljava/lang/Object;)V

    move/from16 v5, v31

    goto :goto_1e

    .line 189
    :cond_45
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->W4:Lcom/tom_roush/pdfbox/cos/COSName;

    filled-new-array {v5, v9}, [Ljava/lang/Object;

    move-result-object v5

    const/4 v9, 0x0

    :goto_1f
    const/4 v10, 0x2

    if-ge v9, v10, :cond_46

    .line 190
    aget-object v10, v5, v9

    .line 191
    invoke-virtual {v7, v10}, Lcom/tom_roush/pdfbox/pdfwriter/ContentStreamWriter;->a(Ljava/lang/Object;)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_1f

    .line 192
    :cond_46
    sget-object v5, Lcom/tom_roush/pdfbox/util/Charsets;->a:Ljava/nio/charset/Charset;

    invoke-virtual {v15, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    invoke-virtual {v14, v5}, Ljava/io/OutputStream;->write([B)V

    goto :goto_21

    :cond_47
    add-int/lit8 v10, v10, 0x1

    const/4 v5, 0x0

    .line 193
    invoke-virtual {v13, v5, v10}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object v9

    .line 194
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_20
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_48

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 195
    invoke-virtual {v7, v9}, Lcom/tom_roush/pdfbox/pdfwriter/ContentStreamWriter;->a(Ljava/lang/Object;)V

    goto :goto_20

    .line 196
    :cond_48
    :goto_21
    new-instance v5, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;

    .line 197
    iget-object v9, v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;->c:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

    .line 198
    invoke-direct {v5, v9, v4, v6}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;-><init>(Lcom/tom_roush/pdfbox/pdmodel/PDDocument;Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceStream;Ljava/io/ByteArrayOutputStream;)V

    .line 199
    invoke-static {v11, v4}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->b(Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationWidget;Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceStream;)Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    move-result-object v9

    .line 200
    invoke-virtual {v11}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationWidget;->q()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;

    move-result-object v10

    if-eqz v10, :cond_49

    .line 201
    invoke-virtual {v11}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationWidget;->q()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;

    move-result-object v10

    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;->c()F

    move-result v10

    :goto_22
    move-object/from16 v31, v2

    move/from16 v11, v24

    goto :goto_23

    :cond_49
    const/4 v10, 0x0

    goto :goto_22

    .line 202
    :goto_23
    invoke-static {v11, v10}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {v9, v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->a(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;F)Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    move-result-object v2

    .line 203
    invoke-static {v11, v10}, Ljava/lang/Math;->max(FF)F

    move-result v9

    invoke-static {v2, v9}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->a(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;F)Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    move-result-object v9

    .line 204
    iget-boolean v10, v5, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->l:Z

    if-eqz v10, :cond_4a

    .line 205
    const-string v10, "Saving the graphics state is not allowed within text objects."

    invoke-static {v3, v10}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 206
    :cond_4a
    iget-object v10, v5, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->m:Ljava/util/Stack;

    invoke-virtual {v10}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_4b

    .line 207
    invoke-virtual {v10}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 208
    :cond_4b
    iget-object v11, v5, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->o:Ljava/util/Stack;

    invoke-virtual {v11}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v32

    if-nez v32, :cond_4c

    move-object/from16 v32, v2

    .line 209
    invoke-virtual {v11}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v11, v2}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_24

    :cond_4c
    move-object/from16 v32, v2

    .line 210
    :goto_24
    iget-object v2, v5, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->n:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v33

    if-nez v33, :cond_4d

    move-object/from16 v33, v4

    .line 211
    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_25

    :cond_4d
    move-object/from16 v33, v4

    .line 212
    :goto_25
    const-string v4, "q"

    invoke-virtual {v5, v4}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->r(Ljava/lang/String;)V

    .line 213
    invoke-virtual/range {v32 .. v32}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    move-result v4

    move-object/from16 v34, v2

    invoke-virtual/range {v32 .. v32}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    move-result v2

    move-object/from16 v35, v6

    invoke-virtual/range {v32 .. v32}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    move-result v6

    move-object/from16 v36, v9

    invoke-virtual/range {v32 .. v32}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    move-result v9

    invoke-virtual {v5, v4, v2, v6, v9}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->b(FFFF)V

    .line 214
    iget-boolean v2, v5, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->l:Z

    if-nez v2, :cond_92

    .line 215
    const-string v2, "W"

    invoke-virtual {v5, v2}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->r(Ljava/lang/String;)V

    .line 216
    const-string v2, "n"

    invoke-virtual {v5, v2}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->r(Ljava/lang/String;)V

    .line 217
    iget-object v2, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->b:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;

    .line 218
    iget-object v2, v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;->c:Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    if-eqz v2, :cond_91

    .line 219
    invoke-interface {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontLike;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v6, "+"

    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_4e

    .line 220
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "Font \'"

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->b:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;

    .line 221
    iget-object v6, v6, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;->b:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 222
    iget-object v6, v6, Lcom/tom_roush/pdfbox/cos/COSName;->c:Ljava/lang/String;

    .line 223
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\' of field \'"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 224
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDField;->a()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\' contains subsetted font \'"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontLike;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\'"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 225
    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 226
    const-string v4, "This may bring trouble with PDField.setValue(), PDAcroForm.flatten() or PDAcroForm.refreshAppearances()"

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    const-string v4, "You should replace this font with a non-subsetted font:"

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    const-string v4, "PDFont font = PDType0Font.load(doc, new FileInputStream(fontfile), false);"

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 229
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "acroForm.getDefaultResources().put(COSName.getPDFName(\""

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->b:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;

    .line 230
    iget-object v6, v6, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;->b:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 231
    iget-object v6, v6, Lcom/tom_roush/pdfbox/cos/COSName;->c:Ljava/lang/String;

    .line 232
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\", font);"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 233
    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 234
    :cond_4e
    iget-object v4, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->b:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;

    .line 235
    iget v4, v4, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;->d:F

    const/16 v20, 0x0

    cmpl-float v6, v4, v20

    const/high16 v37, 0x447a0000    # 1000.0f

    if-nez v6, :cond_56

    if-nez v6, :cond_56

    .line 236
    instance-of v4, v1, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDTextField;

    if-eqz v4, :cond_4f

    move-object v4, v1

    check-cast v4, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDTextField;

    .line 237
    iget-object v4, v4, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDField;->k:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 238
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->B1:Lcom/tom_roush/pdfbox/cos/COSName;

    const/16 v9, 0x1000

    invoke-virtual {v4, v6, v9}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->J(Lcom/tom_roush/pdfbox/cos/COSName;I)Z

    move-result v4

    if-eqz v4, :cond_4f

    const/4 v4, 0x1

    goto :goto_26

    :cond_4f
    const/4 v4, 0x0

    :goto_26
    if-eqz v4, :cond_54

    .line 239
    new-instance v4, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText;

    iget-object v6, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->c:Ljava/lang/String;

    invoke-direct {v4, v6}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText;-><init>(Ljava/lang/String;)V

    .line 240
    iget-object v4, v4, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText;->a:Ljava/util/ArrayList;

    if-eqz v4, :cond_53

    .line 241
    invoke-virtual/range {v36 .. v36}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    move-result v9

    invoke-virtual/range {v36 .. v36}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    move-result v39

    sub-float v9, v9, v39

    const/high16 v6, 0x40800000    # 4.0f

    const/high16 v39, 0x41400000    # 12.0f

    :goto_27
    cmpg-float v40, v6, v39

    if-gtz v40, :cond_52

    move-object/from16 v40, v11

    .line 242
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v11

    move-object/from16 v41, v14

    move-object/from16 v42, v15

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_28
    if-ge v15, v11, :cond_50

    invoke-virtual {v4, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v43

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v44, v4

    move-object/from16 v4, v43

    check-cast v4, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Paragraph;

    .line 243
    invoke-virtual {v4, v2, v6, v9}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Paragraph;->a(Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;FF)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/2addr v14, v4

    move-object/from16 v4, v44

    goto :goto_28

    :cond_50
    move-object/from16 v44, v4

    div-float v4, v6, v37

    .line 244
    invoke-interface {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontLike;->e()Lcom/tom_roush/fontbox/util/BoundingBox;

    move-result-object v11

    invoke-virtual {v11}, Lcom/tom_roush/fontbox/util/BoundingBox;->a()F

    move-result v11

    mul-float/2addr v11, v4

    int-to-float v4, v14

    mul-float/2addr v11, v4

    .line 245
    invoke-virtual/range {v36 .. v36}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    move-result v4

    cmpl-float v4, v11, v4

    if-lez v4, :cond_51

    const/high16 v24, 0x3f800000    # 1.0f

    sub-float v6, v6, v24

    const/high16 v4, 0x40800000    # 4.0f

    .line 246
    invoke-static {v6, v4}, Ljava/lang/Math;->max(FF)F

    move-result v6

    move v4, v6

    goto/16 :goto_29

    :cond_51
    const/high16 v24, 0x3f800000    # 1.0f

    add-float v6, v6, v24

    move-object/from16 v11, v40

    move-object/from16 v14, v41

    move-object/from16 v15, v42

    move-object/from16 v4, v44

    goto :goto_27

    :cond_52
    move-object/from16 v40, v11

    move-object/from16 v41, v14

    move-object/from16 v42, v15

    move/from16 v4, v39

    .line 247
    invoke-static {v6, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    goto/16 :goto_29

    :cond_53
    move-object/from16 v40, v11

    move-object/from16 v41, v14

    move-object/from16 v42, v15

    const/high16 v4, 0x41400000    # 12.0f

    goto/16 :goto_29

    :cond_54
    move-object/from16 v40, v11

    move-object/from16 v41, v14

    move-object/from16 v42, v15

    .line 248
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->c()Lcom/tom_roush/pdfbox/util/Matrix;

    move-result-object v4

    .line 249
    iget-object v4, v4, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    const/4 v6, 0x4

    .line 250
    aget v4, v4, v6

    mul-float v4, v4, v37

    .line 251
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->c()Lcom/tom_roush/pdfbox/util/Matrix;

    move-result-object v9

    .line 252
    iget-object v9, v9, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    const/16 v17, 0x0

    .line 253
    aget v9, v9, v17

    mul-float v9, v9, v37

    .line 254
    iget-object v11, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->c:Ljava/lang/String;

    invoke-virtual {v2, v11}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->B(Ljava/lang/String;)F

    move-result v11

    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->c()Lcom/tom_roush/pdfbox/util/Matrix;

    move-result-object v14

    .line 255
    iget-object v14, v14, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 256
    aget v14, v14, v17

    mul-float/2addr v11, v14

    .line 257
    invoke-virtual/range {v36 .. v36}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    move-result v14

    div-float/2addr v14, v11

    mul-float/2addr v14, v9

    .line 258
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->s()Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    move-result-object v9

    invoke-virtual {v9}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->a()F

    move-result v9

    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->s()Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    move-result-object v11

    .line 259
    iget-object v11, v11, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 260
    sget-object v15, Lcom/tom_roush/pdfbox/cos/COSName;->c1:Lcom/tom_roush/pdfbox/cos/COSName;

    move/from16 v39, v6

    const/4 v6, 0x0

    invoke-virtual {v11, v15, v6}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->K(Lcom/tom_roush/pdfbox/cos/COSName;F)F

    move-result v11

    neg-float v11, v11

    add-float/2addr v9, v11

    .line 261
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->c()Lcom/tom_roush/pdfbox/util/Matrix;

    move-result-object v11

    .line 262
    iget-object v11, v11, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 263
    aget v11, v11, v39

    mul-float/2addr v9, v11

    cmpg-float v11, v9, v6

    if-gtz v11, :cond_55

    .line 264
    invoke-interface {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontLike;->e()Lcom/tom_roush/fontbox/util/BoundingBox;

    move-result-object v6

    invoke-virtual {v6}, Lcom/tom_roush/fontbox/util/BoundingBox;->a()F

    move-result v6

    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->c()Lcom/tom_roush/pdfbox/util/Matrix;

    move-result-object v9

    .line 265
    iget-object v9, v9, Lcom/tom_roush/pdfbox/util/Matrix;->c:[F

    .line 266
    aget v9, v9, v39

    mul-float/2addr v9, v6

    .line 267
    :cond_55
    invoke-virtual/range {v36 .. v36}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    move-result v6

    div-float/2addr v6, v9

    mul-float/2addr v6, v4

    .line 268
    invoke-static {v6, v14}, Ljava/lang/Math;->min(FF)F

    move-result v4

    goto :goto_29

    :cond_56
    move-object/from16 v40, v11

    move-object/from16 v41, v14

    move-object/from16 v42, v15

    .line 269
    :goto_29
    instance-of v6, v1, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDListBox;

    if-eqz v6, :cond_5e

    .line 270
    move-object v9, v1

    check-cast v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDListBox;

    iget-object v11, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDField;->k:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 271
    sget-object v14, Lcom/tom_roush/pdfbox/cos/COSName;->h2:Lcom/tom_roush/pdfbox/cos/COSName;

    invoke-virtual {v11, v14}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    move-result-object v14

    if-eqz v14, :cond_59

    .line 272
    check-cast v14, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 273
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    move/from16 v39, v6

    move-object/from16 v43, v9

    const/4 v6, 0x0

    .line 274
    :goto_2a
    iget-object v9, v14, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-ge v6, v9, :cond_58

    .line 275
    invoke-virtual {v14, v6}, Lcom/tom_roush/pdfbox/cos/COSArray;->z(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    move-result-object v9

    instance-of v9, v9, Lcom/tom_roush/pdfbox/cos/COSObject;

    if-eqz v9, :cond_57

    .line 276
    invoke-virtual {v14, v6}, Lcom/tom_roush/pdfbox/cos/COSArray;->z(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    move-result-object v9

    check-cast v9, Lcom/tom_roush/pdfbox/cos/COSObject;

    .line 277
    iget-object v9, v9, Lcom/tom_roush/pdfbox/cos/COSObject;->c:Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 278
    check-cast v9, Lcom/tom_roush/pdfbox/cos/COSNumber;

    goto :goto_2b

    .line 279
    :cond_57
    invoke-virtual {v14, v6}, Lcom/tom_roush/pdfbox/cos/COSArray;->z(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    move-result-object v9

    check-cast v9, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 280
    :goto_2b
    invoke-virtual {v9}, Lcom/tom_roush/pdfbox/cos/COSNumber;->A()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v15, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_2a

    .line 281
    :cond_58
    new-instance v6, Lcom/tom_roush/pdfbox/pdmodel/common/COSArrayList;

    invoke-direct {v6, v15, v14}, Lcom/tom_roush/pdfbox/pdmodel/common/COSArrayList;-><init>(Ljava/util/ArrayList;Lcom/tom_roush/pdfbox/cos/COSArray;)V

    goto :goto_2c

    :cond_59
    move/from16 v39, v6

    move-object/from16 v43, v9

    .line 282
    sget-object v6, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 283
    :goto_2c
    invoke-virtual/range {v43 .. v43}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDChoice;->h()Ljava/util/List;

    move-result-object v9

    .line 284
    sget-object v14, Lcom/tom_roush/pdfbox/cos/COSName;->F3:Lcom/tom_roush/pdfbox/cos/COSName;

    invoke-virtual {v11, v14}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    move-result-object v14

    const/4 v15, 0x0

    .line 285
    invoke-static {v15, v14}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/FieldUtils;->a(ILcom/tom_roush/pdfbox/cos/COSBase;)Ljava/util/List;

    move-result-object v14

    .line 286
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_5a

    invoke-interface {v14}, Ljava/util/List;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_5a

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_5a

    .line 287
    new-instance v6, Ljava/util/ArrayList;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v15

    invoke-direct {v6, v15}, Ljava/util/ArrayList;-><init>(I)V

    .line 288
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_2d
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_5a

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    .line 289
    invoke-interface {v14, v15}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v15

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v6, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2d

    .line 290
    :cond_5a
    sget-object v9, Lcom/tom_roush/pdfbox/cos/COSName;->N4:Lcom/tom_roush/pdfbox/cos/COSName;

    const/4 v14, 0x0

    const/4 v15, 0x0

    .line 291
    invoke-virtual {v11, v9, v14, v15}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    move-result v9

    .line 292
    invoke-interface {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontLike;->e()Lcom/tom_roush/fontbox/util/BoundingBox;

    move-result-object v11

    invoke-virtual {v11}, Lcom/tom_roush/fontbox/util/BoundingBox;->a()F

    move-result v11

    mul-float/2addr v11, v4

    div-float v11, v11, v37

    .line 293
    invoke-virtual/range {v33 .. v33}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->f()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    move-result-object v14

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-static {v14, v15}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->a(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;F)Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    move-result-object v14

    .line 294
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_2e
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_5d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Integer;

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    .line 295
    sget-object v43, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->f:[F

    move-object/from16 v44, v6

    const/16 v17, 0x0

    aget v6, v43, v17

    move/from16 v45, v9

    const/16 v19, 0x1

    aget v9, v43, v19

    move-object/from16 v46, v14

    const/16 v28, 0x2

    aget v14, v43, v28

    move-object/from16 v43, v12

    move-object/from16 v47, v13

    float-to-double v12, v6

    .line 296
    invoke-static {v12, v13}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->c(D)Z

    move-result v12

    if-nez v12, :cond_5c

    float-to-double v12, v9

    .line 297
    invoke-static {v12, v13}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->c(D)Z

    move-result v12

    if-nez v12, :cond_5c

    float-to-double v12, v14

    invoke-static {v12, v13}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->c(D)Z

    move-result v12

    if-nez v12, :cond_5c

    .line 298
    invoke-virtual {v5, v6}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->p(F)V

    .line 299
    invoke-virtual {v5, v9}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->p(F)V

    .line 300
    invoke-virtual {v5, v14}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->p(F)V

    .line 301
    const-string v6, "rg"

    invoke-virtual {v5, v6}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->r(Ljava/lang/String;)V

    .line 302
    sget-object v6, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;

    invoke-virtual {v5, v6}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->n(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;)V

    .line 303
    invoke-virtual/range {v46 .. v46}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    move-result v6

    .line 304
    invoke-virtual/range {v46 .. v46}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    move-result v9

    sub-int v15, v15, v45

    const/16 v19, 0x1

    add-int/lit8 v15, v15, 0x1

    int-to-float v12, v15

    mul-float/2addr v12, v11

    sub-float/2addr v9, v12

    add-float v9, v9, v23

    .line 305
    invoke-virtual/range {v46 .. v46}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    move-result v12

    .line 306
    invoke-virtual {v5, v6, v9, v12, v11}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->b(FFFF)V

    .line 307
    iget-boolean v6, v5, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->l:Z

    if-nez v6, :cond_5b

    .line 308
    invoke-virtual {v5, v8}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->r(Ljava/lang/String;)V

    move-object/from16 v12, v43

    move-object/from16 v6, v44

    move/from16 v9, v45

    move-object/from16 v14, v46

    move-object/from16 v13, v47

    goto :goto_2e

    .line 309
    :cond_5b
    invoke-static/range {v25 .. v25}, Loy;->i(Ljava/lang/String;)V

    return-void

    .line 310
    :cond_5c
    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {v14}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "(%.2f,%.2f,%.2f)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Parameters must be within 0..1, but are "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    return-void

    :cond_5d
    move-object/from16 v43, v12

    move-object/from16 v47, v13

    .line 311
    invoke-virtual {v5}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->m()V

    goto :goto_2f

    :cond_5e
    move/from16 v39, v6

    move-object/from16 v43, v12

    move-object/from16 v47, v13

    .line 312
    :goto_2f
    iget-boolean v6, v5, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->l:Z

    const-string v8, "Error: Nested beginText() calls are not allowed."

    if-nez v6, :cond_90

    .line 313
    const-string v6, "BT"

    invoke-virtual {v5, v6}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->r(Ljava/lang/String;)V

    const/4 v9, 0x1

    .line 314
    iput-boolean v9, v5, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->l:Z

    .line 315
    iget-object v9, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->b:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;

    .line 316
    iget v11, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;->d:F

    const/16 v20, 0x0

    cmpl-float v12, v11, v20

    if-nez v12, :cond_5f

    move v11, v4

    .line 317
    :cond_5f
    iget-object v12, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;->c:Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    .line 318
    invoke-virtual {v10}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_60

    .line 319
    invoke-virtual {v10, v12}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    goto :goto_30

    .line 320
    :cond_60
    invoke-virtual {v10}, Ljava/util/AbstractCollection;->size()I

    move-result v13

    const/16 v19, 0x1

    add-int/lit8 v13, v13, -0x1

    invoke-virtual {v10, v12, v13}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    .line 321
    :goto_30
    invoke-virtual {v12}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->K()Z

    move-result v13

    if-eqz v13, :cond_61

    .line 322
    iget-object v13, v5, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->c:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

    .line 323
    iget-object v13, v13, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->m:Ljava/util/HashSet;

    .line 324
    invoke-virtual {v13, v12}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 325
    :cond_61
    iget-object v13, v5, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->k:Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 326
    sget-object v14, Lcom/tom_roush/pdfbox/cos/COSName;->K1:Lcom/tom_roush/pdfbox/cos/COSName;

    const-string v15, "F"

    invoke-virtual {v13, v14, v15, v12}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->a(Lcom/tom_roush/pdfbox/cos/COSName;Ljava/lang/String;Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;)Lcom/tom_roush/pdfbox/cos/COSName;

    move-result-object v12

    .line 327
    iget-object v13, v5, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->j:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v12, v13}, Lcom/tom_roush/pdfbox/cos/COSName;->z(Ljava/io/OutputStream;)V

    .line 328
    iget-object v12, v5, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->j:Ljava/io/ByteArrayOutputStream;

    const/16 v13, 0x20

    invoke-virtual {v12, v13}, Ljava/io/OutputStream;->write(I)V

    .line 329
    invoke-virtual {v5, v11}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->p(F)V

    .line 330
    const-string v11, "Tf"

    invoke-virtual {v5, v11}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->r(Ljava/lang/String;)V

    .line 331
    iget-object v9, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;->e:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    if-eqz v9, :cond_62

    .line 332
    invoke-virtual {v5, v9}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->g(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;)V

    :cond_62
    div-float v9, v4, v37

    .line 333
    invoke-interface {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontLike;->e()Lcom/tom_roush/fontbox/util/BoundingBox;

    move-result-object v11

    invoke-virtual {v11}, Lcom/tom_roush/fontbox/util/BoundingBox;->a()F

    move-result v11

    mul-float/2addr v11, v9

    .line 334
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->s()Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    move-result-object v12

    if-eqz v12, :cond_63

    .line 335
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->s()Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    move-result-object v12

    invoke-virtual {v12}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->a()F

    move-result v12

    mul-float/2addr v12, v9

    .line 336
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->s()Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    move-result-object v13

    .line 337
    iget-object v13, v13, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 338
    sget-object v14, Lcom/tom_roush/pdfbox/cos/COSName;->c1:Lcom/tom_roush/pdfbox/cos/COSName;

    const/4 v15, 0x0

    invoke-virtual {v13, v14, v15}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->K(Lcom/tom_roush/pdfbox/cos/COSName;F)F

    move-result v13

    :goto_31
    mul-float/2addr v13, v9

    goto :goto_32

    .line 339
    :cond_63
    const-string v12, "H"

    const/4 v15, 0x0

    invoke-virtual {v12, v15}, Ljava/lang/String;->codePointAt(I)I

    move-result v12

    invoke-static {v2, v12}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->c(Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;I)F

    move-result v12

    .line 340
    const-string v13, "y"

    invoke-virtual {v13, v15}, Ljava/lang/String;->codePointAt(I)I

    move-result v13

    invoke-static {v2, v13}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->c(Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;I)F

    move-result v13

    const-string v14, "a"

    invoke-virtual {v14, v15}, Ljava/lang/String;->codePointAt(I)I

    move-result v14

    invoke-static {v2, v14}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->c(Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;I)F

    move-result v14

    sub-float/2addr v13, v14

    .line 341
    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "missing font descriptor - resolved Cap/Descent to "

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v15, "/"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v3, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    mul-float/2addr v12, v9

    goto :goto_31

    :goto_32
    if-eqz v21, :cond_64

    .line 342
    move-object v14, v1

    check-cast v14, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDTextField;

    .line 343
    iget-object v14, v14, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDField;->k:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 344
    sget-object v15, Lcom/tom_roush/pdfbox/cos/COSName;->B1:Lcom/tom_roush/pdfbox/cos/COSName;

    move-object/from16 v18, v3

    const/16 v3, 0x1000

    invoke-virtual {v14, v15, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->J(Lcom/tom_roush/pdfbox/cos/COSName;I)Z

    move-result v14

    if-eqz v14, :cond_65

    .line 345
    invoke-virtual/range {v36 .. v36}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    move-result v3

    sub-float/2addr v3, v11

    goto :goto_33

    :cond_64
    move-object/from16 v18, v3

    .line 346
    :cond_65
    invoke-virtual/range {v32 .. v32}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    move-result v3

    cmpl-float v3, v12, v3

    if-lez v3, :cond_66

    .line 347
    invoke-virtual/range {v32 .. v32}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    move-result v3

    neg-float v11, v13

    add-float/2addr v3, v11

    goto :goto_33

    .line 348
    :cond_66
    invoke-virtual/range {v32 .. v32}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    move-result v3

    invoke-virtual/range {v32 .. v32}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    move-result v11

    sub-float/2addr v11, v12

    div-float v11, v11, v23

    add-float/2addr v3, v11

    .line 349
    invoke-virtual/range {v32 .. v32}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    move-result v11

    sub-float v11, v3, v11

    neg-float v13, v13

    cmpg-float v11, v11, v13

    if-gez v11, :cond_67

    .line 350
    invoke-virtual/range {v36 .. v36}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    move-result v11

    add-float/2addr v11, v13

    .line 351
    invoke-virtual/range {v36 .. v36}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    move-result v13

    invoke-virtual/range {v36 .. v36}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    move-result v14

    sub-float/2addr v13, v14

    sub-float/2addr v13, v12

    .line 352
    invoke-static {v3, v13}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-static {v11, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 353
    :cond_67
    :goto_33
    invoke-virtual/range {v36 .. v36}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    move-result v11

    .line 354
    const-string v12, "Error: You must call beginText() before calling endText."

    const-string v13, "ET"

    if-eqz v21, :cond_6c

    move-object v14, v1

    check-cast v14, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDTextField;

    iget-object v14, v14, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDField;->k:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 355
    sget-object v15, Lcom/tom_roush/pdfbox/cos/COSName;->B1:Lcom/tom_roush/pdfbox/cos/COSName;

    move-object/from16 v25, v8

    const/high16 v8, 0x1000000

    invoke-virtual {v14, v15, v8}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->J(Lcom/tom_roush/pdfbox/cos/COSName;I)Z

    move-result v8

    if-eqz v8, :cond_6d

    const/16 v8, 0x1000

    .line 356
    invoke-virtual {v14, v15, v8}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->J(Lcom/tom_roush/pdfbox/cos/COSName;I)Z

    move-result v32

    if-nez v32, :cond_6d

    const/16 v8, 0x2000

    .line 357
    invoke-virtual {v14, v15, v8}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->J(Lcom/tom_roush/pdfbox/cos/COSName;I)Z

    move-result v8

    if-nez v8, :cond_6d

    const/high16 v8, 0x100000

    .line 358
    invoke-virtual {v14, v15, v8}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->J(Lcom/tom_roush/pdfbox/cos/COSName;I)Z

    move-result v8

    if-nez v8, :cond_6d

    .line 359
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->b3:Lcom/tom_roush/pdfbox/cos/COSName;

    const/4 v6, 0x0

    const/4 v8, -0x1

    .line 360
    invoke-virtual {v14, v3, v6, v8}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    move-result v3

    .line 361
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->a4:Lcom/tom_roush/pdfbox/cos/COSName;

    invoke-virtual {v1, v6}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDField;->c(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    move-result-object v6

    check-cast v6, Lcom/tom_roush/pdfbox/cos/COSNumber;

    if-eqz v6, :cond_68

    .line 362
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/cos/COSNumber;->A()I

    move-result v6

    goto :goto_34

    :cond_68
    const/4 v6, 0x0

    .line 363
    :goto_34
    iget-object v8, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->c:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    invoke-static {v8, v3}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 364
    invoke-virtual/range {v33 .. v33}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->f()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    move-result-object v9

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-static {v9, v15}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->a(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;F)Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    move-result-object v9

    .line 365
    invoke-virtual/range {v33 .. v33}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->f()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    move-result-object v11

    invoke-virtual {v11}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    move-result v11

    int-to-float v14, v3

    div-float/2addr v11, v14

    .line 366
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->s()Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    move-result-object v14

    .line 367
    iget-object v14, v14, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 368
    sget-object v15, Lcom/tom_roush/pdfbox/cos/COSName;->D:Lcom/tom_roush/pdfbox/cos/COSName;

    move/from16 v24, v3

    const/4 v3, 0x0

    invoke-virtual {v14, v15, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->K(Lcom/tom_roush/pdfbox/cos/COSName;F)F

    move-result v14

    div-float v14, v14, v37

    mul-float/2addr v14, v4

    .line 369
    invoke-virtual {v9}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    move-result v3

    .line 370
    invoke-virtual/range {v33 .. v33}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->f()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    move-result-object v9

    invoke-virtual {v9}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    move-result v9

    sub-float/2addr v9, v14

    div-float v9, v9, v23

    add-float/2addr v3, v9

    div-float v9, v11, v23

    const/4 v14, 0x2

    if-ne v6, v14, :cond_69

    sub-int v6, v24, v8

    :goto_35
    int-to-float v6, v6

    mul-float/2addr v6, v11

    add-float/2addr v9, v6

    goto :goto_36

    :cond_69
    const/4 v15, 0x1

    if-ne v6, v15, :cond_6a

    sub-int v6, v24, v8

    .line 371
    div-int/2addr v6, v14

    goto :goto_35

    :cond_6a
    :goto_36
    move v14, v3

    const/4 v3, 0x0

    const/4 v6, 0x0

    :goto_37
    if-ge v3, v8, :cond_6b

    .line 372
    iget-object v15, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->c:Ljava/lang/String;

    move/from16 v19, v6

    add-int/lit8 v6, v3, 0x1

    invoke-virtual {v15, v3, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 373
    invoke-virtual {v2, v3}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->B(Ljava/lang/String;)F

    move-result v15

    div-float v15, v15, v37

    mul-float/2addr v15, v4

    div-float v15, v15, v23

    div-float v19, v19, v23

    add-float v19, v19, v9

    div-float v9, v15, v23

    sub-float v9, v19, v9

    .line 374
    invoke-virtual {v5, v9, v14}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->d(FF)V

    .line 375
    invoke-virtual {v5, v3}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->o(Ljava/lang/String;)V

    move v3, v6

    move v9, v11

    move v6, v15

    const/4 v14, 0x0

    goto :goto_37

    :cond_6b
    move-object/from16 v32, v1

    move-object/from16 v24, v10

    goto/16 :goto_4e

    :cond_6c
    move-object/from16 v25, v8

    :cond_6d
    if-eqz v39, :cond_78

    .line 376
    invoke-virtual {v5}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->m()V

    .line 377
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->a4:Lcom/tom_roush/pdfbox/cos/COSName;

    invoke-virtual {v1, v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDField;->c(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    move-result-object v3

    check-cast v3, Lcom/tom_roush/pdfbox/cos/COSNumber;

    if-eqz v3, :cond_6e

    .line 378
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/cos/COSNumber;->A()I

    move-result v3

    :goto_38
    const/4 v9, 0x1

    goto :goto_39

    :cond_6e
    const/4 v3, 0x0

    goto :goto_38

    :goto_39
    if-eq v3, v9, :cond_71

    const/4 v14, 0x2

    if-ne v3, v14, :cond_6f

    goto :goto_3a

    :cond_6f
    if-nez v3, :cond_70

    const/4 v9, 0x1

    goto :goto_3b

    .line 379
    :cond_70
    const-string v0, "Error: Unknown justification value:"

    .line 380
    invoke-static {v3, v0}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 381
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    return-void

    .line 382
    :cond_71
    :goto_3a
    invoke-virtual/range {v33 .. v33}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->f()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    move-result-object v8

    invoke-virtual {v8}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    move-result v8

    .line 383
    iget-object v9, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->c:Ljava/lang/String;

    invoke-virtual {v2, v9}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->B(Ljava/lang/String;)F

    move-result v9

    div-float v9, v9, v37

    mul-float/2addr v9, v4

    sub-float/2addr v8, v9

    const/high16 v38, 0x40800000    # 4.0f

    sub-float v8, v8, v38

    const/4 v9, 0x1

    if-ne v3, v9, :cond_72

    div-float v8, v8, v23

    :cond_72
    const/4 v15, 0x0

    .line 384
    invoke-virtual {v5, v8, v15}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->d(FF)V

    .line 385
    :goto_3b
    move-object v3, v1

    check-cast v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDListBox;

    iget-object v3, v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDField;->k:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 386
    sget-object v8, Lcom/tom_roush/pdfbox/cos/COSName;->F3:Lcom/tom_roush/pdfbox/cos/COSName;

    invoke-virtual {v3, v8}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    move-result-object v8

    .line 387
    invoke-static {v9, v8}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/FieldUtils;->a(ILcom/tom_roush/pdfbox/cos/COSBase;)Ljava/util/List;

    move-result-object v8

    .line 388
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v9

    .line 389
    invoke-virtual/range {v36 .. v36}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    move-result v11

    .line 390
    sget-object v14, Lcom/tom_roush/pdfbox/cos/COSName;->N4:Lcom/tom_roush/pdfbox/cos/COSName;

    move-object/from16 v24, v10

    const/4 v10, 0x0

    const/4 v15, 0x0

    .line 391
    invoke-virtual {v3, v14, v10, v15}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    move-result v3

    .line 392
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->s()Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;

    move-result-object v10

    .line 393
    iget-object v10, v10, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 394
    sget-object v14, Lcom/tom_roush/pdfbox/cos/COSName;->D:Lcom/tom_roush/pdfbox/cos/COSName;

    const/4 v15, 0x0

    invoke-virtual {v10, v14, v15}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->K(Lcom/tom_roush/pdfbox/cos/COSName;F)F

    move-result v10

    .line 395
    invoke-interface {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontLike;->e()Lcom/tom_roush/fontbox/util/BoundingBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/tom_roush/fontbox/util/BoundingBox;->a()F

    move-result v2

    move v14, v3

    :goto_3c
    if-ge v14, v9, :cond_77

    if-ne v14, v3, :cond_73

    div-float v15, v10, v37

    mul-float/2addr v15, v4

    sub-float/2addr v11, v15

    goto :goto_3d

    :cond_73
    div-float v15, v2, v37

    mul-float/2addr v15, v4

    sub-float/2addr v11, v15

    .line 396
    iget-boolean v15, v5, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->l:Z

    if-nez v15, :cond_76

    .line 397
    invoke-virtual {v5, v6}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->r(Ljava/lang/String;)V

    const/4 v15, 0x1

    .line 398
    iput-boolean v15, v5, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->l:Z

    .line 399
    :goto_3d
    invoke-virtual/range {v36 .. v36}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    move-result v15

    invoke-virtual {v5, v15, v11}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->d(FF)V

    .line 400
    invoke-interface {v8, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    invoke-virtual {v5, v15}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->o(Ljava/lang/String;)V

    add-int/lit8 v15, v9, -0x1

    if-eq v14, v15, :cond_75

    .line 401
    iget-boolean v15, v5, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->l:Z

    if-eqz v15, :cond_74

    .line 402
    invoke-virtual {v5, v13}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->r(Ljava/lang/String;)V

    const/4 v15, 0x0

    .line 403
    iput-boolean v15, v5, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->l:Z

    goto :goto_3e

    .line 404
    :cond_74
    invoke-static {v12}, Loy;->i(Ljava/lang/String;)V

    return-void

    :cond_75
    :goto_3e
    add-int/lit8 v14, v14, 0x1

    goto :goto_3c

    .line 405
    :cond_76
    invoke-static/range {v25 .. v25}, Loy;->i(Ljava/lang/String;)V

    return-void

    :cond_77
    move-object/from16 v32, v1

    goto/16 :goto_4e

    :cond_78
    move-object/from16 v24, v10

    .line 406
    new-instance v6, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText;

    iget-object v8, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->c:Ljava/lang/String;

    invoke-direct {v6, v8}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText;-><init>(Ljava/lang/String;)V

    .line 407
    new-instance v8, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceStyle;

    .line 408
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 409
    iput-object v2, v8, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceStyle;->a:Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    .line 410
    iput v4, v8, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceStyle;->b:F

    const v10, 0x3f99999a    # 1.2f

    mul-float/2addr v4, v10

    .line 411
    iput v4, v8, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceStyle;->c:F

    .line 412
    invoke-interface {v2}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFontLike;->e()Lcom/tom_roush/fontbox/util/BoundingBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/tom_roush/fontbox/util/BoundingBox;->a()F

    move-result v2

    mul-float/2addr v2, v9

    .line 413
    iput v2, v8, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceStyle;->c:F

    .line 414
    new-instance v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$Builder;

    .line 415
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    const/4 v15, 0x0

    .line 416
    iput-boolean v15, v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$Builder;->c:Z

    const/4 v15, 0x0

    .line 417
    iput v15, v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$Builder;->d:F

    .line 418
    sget-object v4, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$TextAlign;->j:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$TextAlign;

    iput-object v4, v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$Builder;->f:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$TextAlign;

    .line 419
    iput v15, v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$Builder;->g:F

    .line 420
    iput v15, v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$Builder;->h:F

    .line 421
    iput-object v5, v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$Builder;->a:Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;

    .line 422
    iput-object v8, v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$Builder;->b:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceStyle;

    .line 423
    iput-object v6, v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$Builder;->e:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText;

    .line 424
    invoke-virtual/range {v36 .. v36}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    move-result v6

    .line 425
    iput v6, v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$Builder;->d:F

    .line 426
    instance-of v6, v1, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDTextField;

    if-eqz v6, :cond_79

    move-object v6, v1

    check-cast v6, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDTextField;

    .line 427
    iget-object v6, v6, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDField;->k:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 428
    sget-object v8, Lcom/tom_roush/pdfbox/cos/COSName;->B1:Lcom/tom_roush/pdfbox/cos/COSName;

    const/16 v9, 0x1000

    invoke-virtual {v6, v8, v9}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->J(Lcom/tom_roush/pdfbox/cos/COSName;I)Z

    move-result v6

    if-eqz v6, :cond_7a

    const/4 v6, 0x1

    goto :goto_3f

    :cond_79
    const/16 v9, 0x1000

    :cond_7a
    const/4 v6, 0x0

    .line 429
    :goto_3f
    iput-boolean v6, v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$Builder;->c:Z

    .line 430
    iput v11, v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$Builder;->g:F

    .line 431
    iput v3, v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$Builder;->h:F

    .line 432
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->a4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 433
    invoke-virtual {v1, v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDField;->c(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    move-result-object v6

    check-cast v6, Lcom/tom_roush/pdfbox/cos/COSNumber;

    if-eqz v6, :cond_7b

    .line 434
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/cos/COSNumber;->A()I

    move-result v6

    :goto_40
    move-object/from16 v8, v43

    const/4 v10, 0x0

    goto :goto_41

    :cond_7b
    const/4 v6, 0x0

    goto :goto_40

    .line 435
    :goto_41
    invoke-virtual {v8, v3, v10, v6}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    move-result v3

    .line 436
    invoke-static {}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$TextAlign;->values()[Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$TextAlign;

    move-result-object v6

    array-length v8, v6

    const/4 v10, 0x0

    :goto_42
    if-ge v10, v8, :cond_7d

    aget-object v11, v6, v10

    .line 437
    iget v14, v11, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$TextAlign;->c:I

    if-ne v14, v3, :cond_7c

    move-object v4, v11

    goto :goto_43

    :cond_7c
    add-int/lit8 v10, v10, 0x1

    goto :goto_42

    .line 438
    :cond_7d
    :goto_43
    iput-object v4, v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$Builder;->f:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$TextAlign;

    .line 439
    new-instance v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter;

    invoke-direct {v3, v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter;-><init>(Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$Builder;)V

    .line 440
    iget-object v2, v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter;->e:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText;

    if-eqz v2, :cond_77

    iget-object v2, v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText;->a:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_77

    .line 441
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v6, 0x1

    const/4 v8, 0x0

    :goto_44
    if-ge v8, v4, :cond_77

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v8, v8, 0x1

    check-cast v10, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Paragraph;

    .line 442
    iget-boolean v11, v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter;->b:Z

    iget-object v14, v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter;->f:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter$TextAlign;

    iget-object v15, v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter;->d:Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;

    iget-object v9, v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter;->a:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceStyle;

    move-object/from16 v32, v1

    iget v1, v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter;->c:F

    if-eqz v11, :cond_86

    .line 443
    iget-object v11, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceStyle;->a:Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    move-object/from16 v25, v2

    .line 444
    iget v2, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceStyle;->b:F

    .line 445
    invoke-virtual {v10, v11, v2, v1}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Paragraph;->a(Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;FF)Ljava/util/ArrayList;

    move-result-object v2

    .line 446
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v10

    move/from16 v38, v1

    const/4 v1, 0x0

    const/4 v11, 0x0

    const/16 v33, 0x0

    const/16 v36, 0x0

    :goto_45
    if-ge v1, v10, :cond_85

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v39

    add-int/lit8 v1, v1, 0x1

    move/from16 v43, v1

    move-object/from16 v1, v39

    check-cast v1, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Line;

    move/from16 v39, v4

    .line 447
    invoke-virtual {v14}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    move/from16 v44, v6

    const/4 v6, 0x1

    if-eq v4, v6, :cond_80

    move/from16 v19, v6

    const/4 v6, 0x2

    if-eq v4, v6, :cond_7f

    const/4 v6, 0x3

    if-eq v4, v6, :cond_7e

    const/16 v33, 0x0

    goto :goto_47

    .line 448
    :cond_7e
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v4

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    if-eq v4, v6, :cond_81

    .line 449
    iget v4, v1, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Line;->b:F

    sub-float v4, v38, v4

    .line 450
    iget-object v6, v1, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Line;->a:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    int-to-float v6, v6

    div-float/2addr v4, v6

    move/from16 v36, v4

    goto :goto_47

    .line 451
    :cond_7f
    iget v4, v1, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Line;->b:F

    sub-float v4, v38, v4

    :goto_46
    move/from16 v33, v4

    goto :goto_47

    .line 452
    :cond_80
    iget v4, v1, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Line;->b:F

    sub-float v4, v38, v4

    div-float v4, v4, v23

    goto :goto_46

    :cond_81
    :goto_47
    neg-float v4, v11

    add-float v4, v4, v33

    .line 453
    iget v6, v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter;->g:F

    add-float/2addr v4, v6

    .line 454
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v6

    if-nez v6, :cond_82

    if-eqz v44, :cond_82

    .line 455
    iget v6, v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter;->h:F

    invoke-virtual {v15, v4, v6}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->d(FF)V

    move-object/from16 v45, v2

    goto :goto_48

    .line 456
    :cond_82
    iget v6, v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter;->h:F

    move-object/from16 v45, v2

    .line 457
    iget v2, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceStyle;->c:F

    sub-float/2addr v6, v2

    .line 458
    iput v6, v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter;->h:F

    neg-float v2, v2

    .line 459
    invoke-virtual {v15, v4, v2}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->d(FF)V

    :goto_48
    add-float/2addr v11, v4

    .line 460
    iget-object v1, v1, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Line;->a:Ljava/util/ArrayList;

    .line 461
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v4, 0x0

    const/4 v6, 0x0

    :goto_49
    if-ge v6, v2, :cond_84

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v46

    add-int/lit8 v6, v6, 0x1

    move-object/from16 v48, v1

    move-object/from16 v1, v46

    check-cast v1, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Word;

    move/from16 v46, v2

    .line 462
    iget-object v2, v1, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Word;->b:Ljava/lang/String;

    .line 463
    invoke-virtual {v15, v2}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->o(Ljava/lang/String;)V

    .line 464
    iget-object v1, v1, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Word;->a:Ljava/text/AttributedString;

    .line 465
    invoke-virtual {v1}, Ljava/text/AttributedString;->getIterator()Ljava/text/AttributedCharacterIterator;

    move-result-object v1

    sget-object v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$TextAttribute;->c:Ljava/text/AttributedCharacterIterator$Attribute;

    invoke-interface {v1, v2}, Ljava/text/AttributedCharacterIterator;->getAttribute(Ljava/text/AttributedCharacterIterator$Attribute;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    .line 466
    invoke-virtual/range {v48 .. v48}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/16 v19, 0x1

    add-int/lit8 v2, v2, -0x1

    if-eq v4, v2, :cond_83

    add-float v2, v1, v36

    move/from16 v49, v1

    const/4 v1, 0x0

    .line 467
    invoke-virtual {v15, v2, v1}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->d(FF)V

    add-float v11, v11, v49

    add-float v11, v11, v36

    goto :goto_4a

    :cond_83
    const/4 v1, 0x0

    :goto_4a
    add-int/lit8 v4, v4, 0x1

    move/from16 v2, v46

    move-object/from16 v1, v48

    goto :goto_49

    :cond_84
    move/from16 v4, v39

    move/from16 v1, v43

    move/from16 v6, v44

    move-object/from16 v2, v45

    goto/16 :goto_45

    :cond_85
    move/from16 v39, v4

    const/4 v1, 0x0

    .line 468
    iget v2, v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter;->g:F

    sub-float/2addr v2, v11

    iput v2, v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter;->g:F

    const/4 v6, 0x0

    const/4 v9, 0x1

    const/4 v14, 0x2

    goto :goto_4d

    :cond_86
    move/from16 v38, v1

    move-object/from16 v25, v2

    move/from16 v39, v4

    move/from16 v44, v6

    const/4 v1, 0x0

    .line 469
    iget-object v2, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceStyle;->a:Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    .line 470
    iget-object v4, v10, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Paragraph;->a:Ljava/lang/String;

    .line 471
    invoke-virtual {v2, v4}, Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;->B(Ljava/lang/String;)F

    move-result v2

    .line 472
    iget v4, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceStyle;->b:F

    mul-float/2addr v2, v4

    div-float v2, v2, v37

    cmpg-float v4, v2, v38

    if-gez v4, :cond_89

    .line 473
    invoke-virtual {v14}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    const/4 v9, 0x1

    if-eq v4, v9, :cond_88

    const/4 v14, 0x2

    if-eq v4, v14, :cond_87

    :goto_4b
    move v2, v1

    goto :goto_4c

    :cond_87
    sub-float v2, v38, v2

    goto :goto_4c

    :cond_88
    const/4 v14, 0x2

    sub-float v2, v38, v2

    div-float v2, v2, v23

    goto :goto_4c

    :cond_89
    const/4 v9, 0x1

    const/4 v14, 0x2

    goto :goto_4b

    .line 474
    :goto_4c
    iget v4, v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter;->g:F

    add-float/2addr v4, v2

    iget v2, v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainTextFormatter;->h:F

    invoke-virtual {v15, v4, v2}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->d(FF)V

    .line 475
    iget-object v2, v10, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PlainText$Paragraph;->a:Ljava/lang/String;

    .line 476
    invoke-virtual {v15, v2}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->o(Ljava/lang/String;)V

    move/from16 v6, v44

    :goto_4d
    move-object/from16 v2, v25

    move-object/from16 v1, v32

    move/from16 v4, v39

    const/16 v9, 0x1000

    goto/16 :goto_44

    .line 477
    :goto_4e
    iget-boolean v1, v5, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->l:Z

    if-eqz v1, :cond_8f

    .line 478
    invoke-virtual {v5, v13}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->r(Ljava/lang/String;)V

    const/4 v15, 0x0

    .line 479
    iput-boolean v15, v5, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->l:Z

    .line 480
    invoke-virtual/range {v24 .. v24}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8a

    .line 481
    invoke-virtual/range {v24 .. v24}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    .line 482
    :cond_8a
    invoke-virtual/range {v40 .. v40}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8b

    .line 483
    invoke-virtual/range {v40 .. v40}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    .line 484
    :cond_8b
    invoke-virtual/range {v34 .. v34}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8c

    .line 485
    invoke-virtual/range {v34 .. v34}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    .line 486
    :cond_8c
    const-string v1, "Q"

    invoke-virtual {v5, v1}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->r(Ljava/lang/String;)V

    .line 487
    invoke-virtual {v5}, Lcom/tom_roush/pdfbox/pdmodel/PDPageContentStream;->close()V

    .line 488
    sget-object v1, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->e:Lcom/tom_roush/pdfbox/contentstream/operator/Operator;

    move-object/from16 v2, v47

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v3

    const/4 v8, -0x1

    if-ne v3, v8, :cond_8d

    .line 489
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/16 v17, 0x0

    .line 490
    aget-object v1, v1, v17

    .line 491
    invoke-virtual {v7, v1}, Lcom/tom_roush/pdfbox/pdfwriter/ContentStreamWriter;->a(Ljava/lang/Object;)V

    .line 492
    sget-object v1, Lcom/tom_roush/pdfbox/util/Charsets;->a:Ljava/nio/charset/Charset;

    move-object/from16 v2, v42

    invoke-virtual {v2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    move-object/from16 v2, v41

    invoke-virtual {v2, v1}, Ljava/io/OutputStream;->write([B)V

    goto :goto_50

    :cond_8d
    const/16 v17, 0x0

    .line 493
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v2, v3, v1}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object v1

    .line 494
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 495
    invoke-virtual {v7, v2}, Lcom/tom_roush/pdfbox/pdfwriter/ContentStreamWriter;->a(Ljava/lang/Object;)V

    goto :goto_4f

    .line 496
    :cond_8e
    :goto_50
    invoke-virtual/range {v35 .. v35}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 497
    invoke-virtual/range {v35 .. v35}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    move-object/from16 v2, v30

    .line 498
    iget-object v2, v2, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->c:Lcom/tom_roush/pdfbox/cos/COSStream;

    const/4 v10, 0x0

    .line 499
    invoke-virtual {v2, v10}, Lcom/tom_roush/pdfbox/cos/COSStream;->a0(Lcom/tom_roush/pdfbox/cos/COSBase;)Ljava/io/OutputStream;

    move-result-object v2

    .line 500
    invoke-virtual {v2, v1}, Ljava/io/OutputStream;->write([B)V

    .line 501
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    move-object/from16 v1, v27

    .line 502
    iput-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/AppearanceGeneratorHelper;->b:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDDefaultAppearanceString;

    move-object/from16 v3, v18

    move/from16 v5, v21

    move-object/from16 v7, v22

    move/from16 v10, v26

    move/from16 v8, v29

    move-object/from16 v2, v31

    move-object/from16 v1, v32

    goto/16 :goto_4

    .line 503
    :cond_8f
    invoke-static {v12}, Loy;->i(Ljava/lang/String;)V

    return-void

    :cond_90
    move-object/from16 v25, v8

    .line 504
    invoke-static/range {v25 .. v25}, Loy;->i(Ljava/lang/String;)V

    return-void

    .line 505
    :cond_91
    const-string v0, "font is null, check whether /DA entry is incomplete or incorrect"

    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    return-void

    .line 506
    :cond_92
    const-string v0, "Error: clip is not allowed within a text block."

    invoke-static {v0}, Loy;->i(Ljava/lang/String;)V

    :cond_93
    return-void
.end method
