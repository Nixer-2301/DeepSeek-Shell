.class public Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDFreeTextAppearanceHandler;
.super Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final i:Ljava/util/regex/Pattern;


# instance fields
.field public g:F

.field public h:Lcom/tom_roush/pdfbox/cos/COSName;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    const-string v0, ".*color\\:\\s*\\#([0-9a-fA-F][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F]).*"

    .line 2
    .line 3
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    sput-object v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDFreeTextAppearanceHandler;->i:Ljava/util/regex/Pattern;

    .line 8
    .line 9
    return-void
.end method

.method public static n(Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;
    .locals 9

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    new-array v1, v1, [F

    .line 5
    .line 6
    const/4 v2, 0x0

    .line 7
    const/4 v3, 0x0

    .line 8
    aput v2, v1, v3

    .line 9
    .line 10
    sget-object v2, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceGray;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceGray;

    .line 11
    .line 12
    invoke-direct {v0, v1, v2}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;-><init>([FLcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;)V

    .line 13
    .line 14
    .line 15
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 16
    .line 17
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->R0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 18
    .line 19
    invoke-virtual {p0, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->P(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    if-nez p0, :cond_0

    .line 24
    .line 25
    goto/16 :goto_4

    .line 26
    .line 27
    :cond_0
    :try_start_0
    new-instance v1, Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;

    .line 28
    .line 29
    sget-object v2, Lcom/tom_roush/fontbox/util/Charsets;->d:Ljava/nio/charset/Charset;

    .line 30
    .line 31
    invoke-virtual {p0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    invoke-direct {v1, p0}, Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;-><init>([B)V

    .line 36
    .line 37
    .line 38
    new-instance p0, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 39
    .line 40
    invoke-direct {p0}, Lcom/tom_roush/pdfbox/cos/COSArray;-><init>()V

    .line 41
    .line 42
    .line 43
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;->w()Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 47
    const/4 v3, 0x0

    .line 48
    move-object v4, v3

    .line 49
    :goto_0
    const-string v5, "k"

    .line 50
    .line 51
    const-string v6, "rg"

    .line 52
    .line 53
    const-string v7, "g"

    .line 54
    .line 55
    if-eqz v2, :cond_4

    .line 56
    .line 57
    :try_start_1
    instance-of v8, v2, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;

    .line 58
    .line 59
    if-eqz v8, :cond_3

    .line 60
    .line 61
    check-cast v2, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;

    .line 62
    .line 63
    iget-object v8, v2, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;->a:Ljava/lang/String;

    .line 64
    .line 65
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 66
    .line 67
    .line 68
    move-result v7

    .line 69
    if-nez v7, :cond_2

    .line 70
    .line 71
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 72
    .line 73
    .line 74
    move-result v6

    .line 75
    if-nez v6, :cond_2

    .line 76
    .line 77
    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 78
    .line 79
    .line 80
    move-result v5

    .line 81
    if-eqz v5, :cond_1

    .line 82
    .line 83
    goto :goto_1

    .line 84
    :cond_1
    move-object p0, v4

    .line 85
    goto :goto_2

    .line 86
    :catch_0
    move-exception p0

    .line 87
    goto :goto_5

    .line 88
    :cond_2
    :goto_1
    move-object v3, v2

    .line 89
    :goto_2
    new-instance v2, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 90
    .line 91
    invoke-direct {v2}, Lcom/tom_roush/pdfbox/cos/COSArray;-><init>()V

    .line 92
    .line 93
    .line 94
    move-object v4, p0

    .line 95
    move-object p0, v2

    .line 96
    goto :goto_3

    .line 97
    :cond_3
    check-cast v2, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 98
    .line 99
    invoke-virtual {p0, v2}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 100
    .line 101
    .line 102
    :goto_3
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;->w()Ljava/lang/Object;

    .line 103
    .line 104
    .line 105
    move-result-object v2

    .line 106
    goto :goto_0

    .line 107
    :cond_4
    if-eqz v3, :cond_7

    .line 108
    .line 109
    iget-object p0, v3, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;->a:Ljava/lang/String;

    .line 110
    .line 111
    invoke-virtual {v7, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 112
    .line 113
    .line 114
    move-result v1

    .line 115
    if-eqz v1, :cond_5

    .line 116
    .line 117
    new-instance p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 118
    .line 119
    sget-object v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceGray;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceGray;

    .line 120
    .line 121
    invoke-direct {p0, v4, v1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;-><init>(Lcom/tom_roush/pdfbox/cos/COSArray;Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;)V

    .line 122
    .line 123
    .line 124
    return-object p0

    .line 125
    :cond_5
    invoke-virtual {v6, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 126
    .line 127
    .line 128
    move-result v1

    .line 129
    if-eqz v1, :cond_6

    .line 130
    .line 131
    new-instance p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 132
    .line 133
    sget-object v1, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;

    .line 134
    .line 135
    invoke-direct {p0, v4, v1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;-><init>(Lcom/tom_roush/pdfbox/cos/COSArray;Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;)V

    .line 136
    .line 137
    .line 138
    return-object p0

    .line 139
    :cond_6
    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 140
    .line 141
    .line 142
    :cond_7
    :goto_4
    return-object v0

    .line 143
    :goto_5
    const-string v1, "PdfBox-Android"

    .line 144
    .line 145
    const-string v2, "Problem parsing /DA, will use default black"

    .line 146
    .line 147
    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 148
    .line 149
    .line 150
    return-object v0
.end method


# virtual methods
.method public final a()V
    .locals 28

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->a:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;

    .line 4
    .line 5
    move-object v2, v1

    .line 6
    check-cast v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;

    .line 7
    .line 8
    iget-object v3, v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 9
    .line 10
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->x2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 11
    .line 12
    invoke-virtual {v3, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->O(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v3

    .line 16
    iget-object v4, v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 17
    .line 18
    const-string v5, "FreeTextCallout"

    .line 19
    .line 20
    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    move-result v3

    .line 24
    const/4 v6, 0x4

    .line 25
    const/4 v8, 0x0

    .line 26
    if-eqz v3, :cond_2

    .line 27
    .line 28
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->y0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 29
    .line 30
    invoke-virtual {v4, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 31
    .line 32
    .line 33
    move-result-object v3

    .line 34
    instance-of v9, v3, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 35
    .line 36
    if-eqz v9, :cond_0

    .line 37
    .line 38
    check-cast v3, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 39
    .line 40
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/cos/COSArray;->G()[F

    .line 41
    .line 42
    .line 43
    move-result-object v3

    .line 44
    goto :goto_0

    .line 45
    :cond_0
    const/4 v3, 0x0

    .line 46
    :goto_0
    if-eqz v3, :cond_1

    .line 47
    .line 48
    array-length v9, v3

    .line 49
    if-eq v9, v6, :cond_3

    .line 50
    .line 51
    array-length v9, v3

    .line 52
    const/4 v10, 0x6

    .line 53
    if-eq v9, v10, :cond_3

    .line 54
    .line 55
    :cond_1
    new-array v3, v8, [F

    .line 56
    .line 57
    goto :goto_1

    .line 58
    :cond_2
    new-array v3, v8, [F

    .line 59
    .line 60
    :cond_3
    :goto_1
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->s()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;

    .line 61
    .line 62
    .line 63
    move-result-object v9

    .line 64
    invoke-static {v2, v9}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->a(Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderStyleDictionary;)Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;

    .line 65
    .line 66
    .line 67
    move-result-object v9

    .line 68
    const/4 v10, 0x1

    .line 69
    :try_start_0
    invoke-virtual {v0, v10}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->i(Z)Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;

    .line 70
    .line 71
    .line 72
    move-result-object v12
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 73
    :try_start_1
    sget-object v11, Lcom/tom_roush/pdfbox/cos/COSName;->e0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 74
    .line 75
    invoke-virtual {v2, v11}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->h(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 76
    .line 77
    .line 78
    move-result-object v11

    .line 79
    invoke-virtual {v12, v11}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->Q(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;)Z

    .line 80
    .line 81
    .line 82
    move-result v17

    .line 83
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->t()F

    .line 84
    .line 85
    .line 86
    move-result v11

    .line 87
    invoke-static {v12, v11}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->l(Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;F)V

    .line 88
    .line 89
    .line 90
    invoke-static {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDFreeTextAppearanceHandler;->n(Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;)Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 91
    .line 92
    .line 93
    move-result-object v11

    .line 94
    invoke-virtual {v12, v11}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->S(Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;)Z

    .line 95
    .line 96
    .line 97
    move-result v16

    .line 98
    sget-object v13, Lcom/tom_roush/pdfbox/cos/COSName;->o1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 99
    .line 100
    invoke-virtual {v4, v13}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->P(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/String;

    .line 101
    .line 102
    .line 103
    move-result-object v13

    .line 104
    const/4 v14, 0x3

    .line 105
    const/16 v19, 0x2

    .line 106
    .line 107
    if-eqz v13, :cond_4

    .line 108
    .line 109
    sget-object v15, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDFreeTextAppearanceHandler;->i:Ljava/util/regex/Pattern;

    .line 110
    .line 111
    invoke-virtual {v15, v13}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 112
    .line 113
    .line 114
    move-result-object v13

    .line 115
    invoke-virtual {v13}, Ljava/util/regex/Matcher;->find()Z

    .line 116
    .line 117
    .line 118
    move-result v15

    .line 119
    if-eqz v15, :cond_4

    .line 120
    .line 121
    invoke-virtual {v13, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object v11

    .line 125
    const/16 v13, 0x10

    .line 126
    .line 127
    invoke-static {v11, v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    .line 128
    .line 129
    .line 130
    move-result v11

    .line 131
    shr-int/lit8 v13, v11, 0x10

    .line 132
    .line 133
    and-int/lit16 v13, v13, 0xff

    .line 134
    .line 135
    int-to-float v13, v13

    .line 136
    const/high16 v15, 0x437f0000    # 255.0f

    .line 137
    .line 138
    div-float/2addr v13, v15

    .line 139
    move/from16 v18, v15

    .line 140
    .line 141
    shr-int/lit8 v15, v11, 0x8

    .line 142
    .line 143
    and-int/lit16 v15, v15, 0xff

    .line 144
    .line 145
    int-to-float v15, v15

    .line 146
    div-float v15, v15, v18

    .line 147
    .line 148
    and-int/lit16 v11, v11, 0xff

    .line 149
    .line 150
    int-to-float v11, v11

    .line 151
    div-float v11, v11, v18

    .line 152
    .line 153
    move/from16 v20, v10

    .line 154
    .line 155
    new-instance v10, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;

    .line 156
    .line 157
    new-array v7, v14, [F

    .line 158
    .line 159
    aput v13, v7, v8

    .line 160
    .line 161
    aput v15, v7, v20

    .line 162
    .line 163
    aput v11, v7, v19

    .line 164
    .line 165
    sget-object v11, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;->j:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDDeviceRGB;

    .line 166
    .line 167
    invoke-direct {v10, v7, v11}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;-><init>([FLcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColorSpace;)V

    .line 168
    .line 169
    .line 170
    goto :goto_2

    .line 171
    :catchall_0
    move-exception v0

    .line 172
    move-object v7, v12

    .line 173
    goto/16 :goto_19

    .line 174
    .line 175
    :catch_0
    move-exception v0

    .line 176
    move-object v7, v12

    .line 177
    goto/16 :goto_18

    .line 178
    .line 179
    :cond_4
    move/from16 v20, v10

    .line 180
    .line 181
    move-object v10, v11

    .line 182
    :goto_2
    iget-object v7, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->a:[F

    .line 183
    .line 184
    if-eqz v7, :cond_5

    .line 185
    .line 186
    invoke-virtual {v12, v7}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->K([F)V

    .line 187
    .line 188
    .line 189
    :cond_5
    iget v7, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 190
    .line 191
    invoke-virtual {v12, v7}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->M(F)V

    .line 192
    .line 193
    .line 194
    move v7, v8

    .line 195
    :goto_3
    array-length v11, v3

    .line 196
    div-int/lit8 v11, v11, 0x2
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 197
    .line 198
    const-string v13, "None"

    .line 199
    .line 200
    const/4 v15, 0x0

    .line 201
    if-ge v7, v11, :cond_a

    .line 202
    .line 203
    mul-int/lit8 v11, v7, 0x2

    .line 204
    .line 205
    move/from16 v18, v14

    .line 206
    .line 207
    :try_start_2
    aget v14, v3, v11

    .line 208
    .line 209
    add-int/lit8 v11, v11, 0x1

    .line 210
    .line 211
    aget v11, v3, v11

    .line 212
    .line 213
    if-nez v7, :cond_9

    .line 214
    .line 215
    move/from16 v21, v8

    .line 216
    .line 217
    sget-object v8, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->c:Ljava/util/Set;

    .line 218
    .line 219
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->J2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 220
    .line 221
    invoke-virtual {v4, v6}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->O(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/String;

    .line 222
    .line 223
    .line 224
    move-result-object v6

    .line 225
    if-nez v6, :cond_6

    .line 226
    .line 227
    goto :goto_4

    .line 228
    :cond_6
    move-object v13, v6

    .line 229
    :goto_4
    invoke-interface {v8, v13}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 230
    .line 231
    .line 232
    move-result v6

    .line 233
    if-eqz v6, :cond_7

    .line 234
    .line 235
    aget v6, v3, v19

    .line 236
    .line 237
    aget v8, v3, v18

    .line 238
    .line 239
    sub-float v13, v14, v6

    .line 240
    .line 241
    move/from16 v24, v6

    .line 242
    .line 243
    move/from16 v23, v7

    .line 244
    .line 245
    float-to-double v6, v13

    .line 246
    move-object/from16 v25, v1

    .line 247
    .line 248
    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    .line 249
    .line 250
    invoke-static {v6, v7, v0, v1}, Ljava/lang/Math;->pow(DD)D

    .line 251
    .line 252
    .line 253
    move-result-wide v6

    .line 254
    sub-float v13, v11, v8

    .line 255
    .line 256
    move-wide/from16 v26, v6

    .line 257
    .line 258
    float-to-double v6, v13

    .line 259
    invoke-static {v6, v7, v0, v1}, Ljava/lang/Math;->pow(DD)D

    .line 260
    .line 261
    .line 262
    move-result-wide v0

    .line 263
    add-double v6, v26, v0

    .line 264
    .line 265
    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    .line 266
    .line 267
    .line 268
    move-result-wide v0

    .line 269
    double-to-float v0, v0

    .line 270
    invoke-static {v0, v15}, Ljava/lang/Float;->compare(FF)I

    .line 271
    .line 272
    .line 273
    move-result v1

    .line 274
    if-eqz v1, :cond_8

    .line 275
    .line 276
    sub-float v6, v24, v14

    .line 277
    .line 278
    div-float/2addr v6, v0

    .line 279
    iget v1, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 280
    .line 281
    mul-float/2addr v6, v1

    .line 282
    add-float/2addr v14, v6

    .line 283
    sub-float/2addr v8, v11

    .line 284
    div-float/2addr v8, v0

    .line 285
    mul-float/2addr v8, v1

    .line 286
    add-float/2addr v11, v8

    .line 287
    goto :goto_5

    .line 288
    :cond_7
    move-object/from16 v25, v1

    .line 289
    .line 290
    move/from16 v23, v7

    .line 291
    .line 292
    :cond_8
    :goto_5
    invoke-virtual {v12, v14, v11}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->n(FF)V

    .line 293
    .line 294
    .line 295
    goto :goto_6

    .line 296
    :cond_9
    move-object/from16 v25, v1

    .line 297
    .line 298
    move/from16 v23, v7

    .line 299
    .line 300
    move/from16 v21, v8

    .line 301
    .line 302
    invoke-virtual {v12, v14, v11}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->m(FF)V

    .line 303
    .line 304
    .line 305
    :goto_6
    add-int/lit8 v7, v23, 0x1

    .line 306
    .line 307
    move-object/from16 v0, p0

    .line 308
    .line 309
    move/from16 v14, v18

    .line 310
    .line 311
    move/from16 v8, v21

    .line 312
    .line 313
    move-object/from16 v1, v25

    .line 314
    .line 315
    const/4 v6, 0x4

    .line 316
    goto :goto_3

    .line 317
    :cond_a
    move-object/from16 v25, v1

    .line 318
    .line 319
    move/from16 v21, v8

    .line 320
    .line 321
    move/from16 v18, v14

    .line 322
    .line 323
    array-length v0, v3

    .line 324
    if-lez v0, :cond_b

    .line 325
    .line 326
    invoke-virtual {v12}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->p()V

    .line 327
    .line 328
    .line 329
    :cond_b
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->x2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 330
    .line 331
    invoke-virtual {v4, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->O(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/String;

    .line 332
    .line 333
    .line 334
    move-result-object v0

    .line 335
    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 336
    .line 337
    .line 338
    move-result v0

    .line 339
    if-eqz v0, :cond_10

    .line 340
    .line 341
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->J2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 342
    .line 343
    invoke-virtual {v4, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->O(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/String;

    .line 344
    .line 345
    .line 346
    move-result-object v1

    .line 347
    if-nez v1, :cond_c

    .line 348
    .line 349
    move-object v1, v13

    .line 350
    :cond_c
    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 351
    .line 352
    .line 353
    move-result v1

    .line 354
    if-nez v1, :cond_10

    .line 355
    .line 356
    array-length v1, v3

    .line 357
    const/4 v5, 0x4

    .line 358
    if-lt v1, v5, :cond_10

    .line 359
    .line 360
    aget v1, v3, v19

    .line 361
    .line 362
    aget v5, v3, v18

    .line 363
    .line 364
    aget v6, v3, v21

    .line 365
    .line 366
    aget v7, v3, v20

    .line 367
    .line 368
    invoke-virtual {v12}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->F()V

    .line 369
    .line 370
    .line 371
    sget-object v8, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->f:Ljava/util/Set;

    .line 372
    .line 373
    invoke-virtual {v4, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->O(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/String;

    .line 374
    .line 375
    .line 376
    move-result-object v11

    .line 377
    if-nez v11, :cond_d

    .line 378
    .line 379
    move-object v11, v13

    .line 380
    :cond_d
    invoke-interface {v8, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 381
    .line 382
    .line 383
    move-result v8

    .line 384
    if-eqz v8, :cond_e

    .line 385
    .line 386
    sub-float/2addr v5, v7

    .line 387
    move-object v8, v10

    .line 388
    float-to-double v10, v5

    .line 389
    sub-float/2addr v1, v6

    .line 390
    move-object v5, v13

    .line 391
    float-to-double v13, v1

    .line 392
    invoke-static {v10, v11, v13, v14}, Ljava/lang/Math;->atan2(DD)D

    .line 393
    .line 394
    .line 395
    move-result-wide v10

    .line 396
    invoke-static {v10, v11, v6, v7}, Lcom/tom_roush/pdfbox/util/Matrix;->e(DFF)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 397
    .line 398
    .line 399
    move-result-object v1

    .line 400
    invoke-virtual {v12, v1}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->U(Lcom/tom_roush/pdfbox/util/Matrix;)V

    .line 401
    .line 402
    .line 403
    goto :goto_7

    .line 404
    :cond_e
    move-object v8, v10

    .line 405
    move-object v5, v13

    .line 406
    invoke-static {v6, v7}, Lcom/tom_roush/pdfbox/util/Matrix;->i(FF)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 407
    .line 408
    .line 409
    move-result-object v1

    .line 410
    invoke-virtual {v12, v1}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->U(Lcom/tom_roush/pdfbox/util/Matrix;)V

    .line 411
    .line 412
    .line 413
    :goto_7
    invoke-virtual {v4, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->O(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/String;

    .line 414
    .line 415
    .line 416
    move-result-object v0

    .line 417
    if-nez v0, :cond_f

    .line 418
    .line 419
    move-object v11, v5

    .line 420
    :goto_8
    move v0, v15

    .line 421
    goto :goto_9

    .line 422
    :cond_f
    move-object v11, v0

    .line 423
    goto :goto_8

    .line 424
    :goto_9
    iget v15, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 425
    .line 426
    const/16 v18, 0x0

    .line 427
    .line 428
    const/4 v13, 0x0

    .line 429
    const/4 v14, 0x0

    .line 430
    invoke-static/range {v11 .. v18}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->g(Ljava/lang/String;Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;FFFZZZ)V

    .line 431
    .line 432
    .line 433
    move/from16 v5, v16

    .line 434
    .line 435
    move/from16 v1, v17

    .line 436
    .line 437
    invoke-virtual {v12}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->E()V

    .line 438
    .line 439
    .line 440
    goto :goto_a

    .line 441
    :cond_10
    move-object v8, v10

    .line 442
    move v0, v15

    .line 443
    move/from16 v5, v16

    .line 444
    .line 445
    move/from16 v1, v17

    .line 446
    .line 447
    :goto_a
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->q()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderEffectDictionary;

    .line 448
    .line 449
    .line 450
    move-result-object v6

    .line 451
    if-eqz v6, :cond_12

    .line 452
    .line 453
    iget-object v6, v6, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDBorderEffectDictionary;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 454
    .line 455
    const-string v10, "S"

    .line 456
    .line 457
    invoke-static {v10}, Lcom/tom_roush/pdfbox/cos/COSName;->c(Ljava/lang/String;)Lcom/tom_roush/pdfbox/cos/COSName;

    .line 458
    .line 459
    .line 460
    move-result-object v11

    .line 461
    invoke-virtual {v6, v11}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->O(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/String;

    .line 462
    .line 463
    .line 464
    move-result-object v11

    .line 465
    if-nez v11, :cond_11

    .line 466
    .line 467
    goto :goto_b

    .line 468
    :cond_11
    move-object v10, v11

    .line 469
    :goto_b
    const-string v11, "C"

    .line 470
    .line 471
    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 472
    .line 473
    .line 474
    move-result v10

    .line 475
    if-eqz v10, :cond_12

    .line 476
    .line 477
    invoke-virtual/range {v25 .. v25}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->k()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 478
    .line 479
    .line 480
    move-result-object v10

    .line 481
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->D()[F

    .line 482
    .line 483
    .line 484
    move-result-object v11

    .line 485
    invoke-static {v10, v11}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->b(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;[F)Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 486
    .line 487
    .line 488
    move-result-object v10

    .line 489
    new-instance v11, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/CloudyBorder;

    .line 490
    .line 491
    const-string v13, "I"

    .line 492
    .line 493
    invoke-static {v13}, Lcom/tom_roush/pdfbox/cos/COSName;->c(Ljava/lang/String;)Lcom/tom_roush/pdfbox/cos/COSName;

    .line 494
    .line 495
    .line 496
    move-result-object v13

    .line 497
    invoke-virtual {v6, v13, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->K(Lcom/tom_roush/pdfbox/cos/COSName;F)F

    .line 498
    .line 499
    .line 500
    move-result v6

    .line 501
    float-to-double v13, v6

    .line 502
    iget v6, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 503
    .line 504
    move-object/from16 v18, v8

    .line 505
    .line 506
    const/high16 v22, 0x40000000    # 2.0f

    .line 507
    .line 508
    float-to-double v7, v6

    .line 509
    invoke-virtual/range {v25 .. v25}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->k()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 510
    .line 511
    .line 512
    move-result-object v17

    .line 513
    move-wide v15, v7

    .line 514
    invoke-direct/range {v11 .. v17}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/CloudyBorder;-><init>(Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;DDLcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V

    .line 515
    .line 516
    .line 517
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->C()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 518
    .line 519
    .line 520
    move-result-object v6

    .line 521
    invoke-virtual {v11, v6}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/CloudyBorder;->g(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V

    .line 522
    .line 523
    .line 524
    invoke-virtual {v11}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/CloudyBorder;->m()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 525
    .line 526
    .line 527
    move-result-object v6

    .line 528
    invoke-virtual {v2, v6}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->o(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V

    .line 529
    .line 530
    .line 531
    invoke-virtual {v11}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/CloudyBorder;->l()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 532
    .line 533
    .line 534
    move-result-object v6

    .line 535
    invoke-virtual {v2, v6}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->F(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V

    .line 536
    .line 537
    .line 538
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->j()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceStream;

    .line 539
    .line 540
    .line 541
    move-result-object v6

    .line 542
    invoke-virtual {v11}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/CloudyBorder;->m()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 543
    .line 544
    .line 545
    move-result-object v7

    .line 546
    invoke-virtual {v6, v7}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->i(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V

    .line 547
    .line 548
    .line 549
    iget-wide v7, v11, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/CloudyBorder;->g:D

    .line 550
    .line 551
    neg-double v7, v7

    .line 552
    iget-wide v13, v11, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/CloudyBorder;->h:D

    .line 553
    .line 554
    neg-double v13, v13

    .line 555
    invoke-static {v7, v8, v13, v14}, Li3;->e(DD)Li3;

    .line 556
    .line 557
    .line 558
    move-result-object v7

    .line 559
    invoke-virtual {v6, v7}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->j(Li3;)V

    .line 560
    .line 561
    .line 562
    goto :goto_c

    .line 563
    :cond_12
    move-object/from16 v18, v8

    .line 564
    .line 565
    const/high16 v22, 0x40000000    # 2.0f

    .line 566
    .line 567
    invoke-virtual/range {v25 .. v25}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->k()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 568
    .line 569
    .line 570
    move-result-object v6

    .line 571
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;->D()[F

    .line 572
    .line 573
    .line 574
    move-result-object v7

    .line 575
    invoke-static {v6, v7}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->b(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;[F)Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 576
    .line 577
    .line 578
    move-result-object v10

    .line 579
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->j()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceStream;

    .line 580
    .line 581
    .line 582
    move-result-object v6

    .line 583
    invoke-virtual {v6, v10}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->i(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V

    .line 584
    .line 585
    .line 586
    iget v6, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 587
    .line 588
    div-float v6, v6, v22

    .line 589
    .line 590
    invoke-static {v10, v6}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->j(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;F)Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 591
    .line 592
    .line 593
    move-result-object v6

    .line 594
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 595
    .line 596
    .line 597
    move-result v7

    .line 598
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 599
    .line 600
    .line 601
    move-result v8

    .line 602
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    .line 603
    .line 604
    .line 605
    move-result v11

    .line 606
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    .line 607
    .line 608
    .line 609
    move-result v6

    .line 610
    invoke-virtual {v12, v7, v8, v11, v6}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->b(FFFF)V

    .line 611
    .line 612
    .line 613
    :goto_c
    iget v6, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 614
    .line 615
    invoke-virtual {v12, v6, v5, v1}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->A(FZZ)V

    .line 616
    .line 617
    .line 618
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->n4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 619
    .line 620
    move/from16 v6, v21

    .line 621
    .line 622
    const/4 v5, 0x0

    .line 623
    invoke-virtual {v4, v1, v5, v6}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 624
    .line 625
    .line 626
    move-result v1

    .line 627
    int-to-double v4, v1

    .line 628
    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    .line 629
    .line 630
    .line 631
    move-result-wide v4

    .line 632
    invoke-static {v4, v5, v0, v0}, Lcom/tom_roush/pdfbox/util/Matrix;->e(DFF)Lcom/tom_roush/pdfbox/util/Matrix;

    .line 633
    .line 634
    .line 635
    move-result-object v4

    .line 636
    invoke-virtual {v12, v4}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->U(Lcom/tom_roush/pdfbox/util/Matrix;)V

    .line 637
    .line 638
    .line 639
    const/16 v4, 0x10e

    .line 640
    .line 641
    const/16 v5, 0x5a

    .line 642
    .line 643
    if-eq v1, v5, :cond_14

    .line 644
    .line 645
    if-ne v1, v4, :cond_13

    .line 646
    .line 647
    goto :goto_d

    .line 648
    :cond_13
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    .line 649
    .line 650
    .line 651
    move-result v6

    .line 652
    goto :goto_e

    .line 653
    :cond_14
    :goto_d
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    .line 654
    .line 655
    .line 656
    move-result v6

    .line 657
    :goto_e
    sget-object v7, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->C:Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;

    .line 658
    .line 659
    iget v8, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 660
    .line 661
    const/high16 v11, 0x40800000    # 4.0f

    .line 662
    .line 663
    mul-float/2addr v8, v11

    .line 664
    sub-float v8, v6, v8

    .line 665
    .line 666
    if-eq v1, v5, :cond_16

    .line 667
    .line 668
    if-ne v1, v4, :cond_15

    .line 669
    .line 670
    goto :goto_10

    .line 671
    :cond_15
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    .line 672
    .line 673
    .line 674
    move-result v13

    .line 675
    :goto_f
    iget v14, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 676
    .line 677
    mul-float/2addr v14, v11

    .line 678
    sub-float/2addr v13, v14

    .line 679
    move-object/from16 v14, p0

    .line 680
    .line 681
    goto :goto_11

    .line 682
    :cond_16
    :goto_10
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    .line 683
    .line 684
    .line 685
    move-result v13

    .line 686
    goto :goto_f

    .line 687
    :goto_11
    invoke-virtual {v14, v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDFreeTextAppearanceHandler;->m(Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;)V

    .line 688
    .line 689
    .line 690
    iget-object v15, v14, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->b:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

    .line 691
    .line 692
    if-eqz v15, :cond_17

    .line 693
    .line 694
    invoke-virtual {v15}, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->b()Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;

    .line 695
    .line 696
    .line 697
    move-result-object v15

    .line 698
    move/from16 v16, v11

    .line 699
    .line 700
    new-instance v11, Lcom/tom_roush/pdfbox/pdmodel/fixup/AcroFormDefaultFixup;

    .line 701
    .line 702
    iget-object v0, v15, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->j:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

    .line 703
    .line 704
    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    .line 705
    .line 706
    .line 707
    iput-object v0, v11, Lcom/tom_roush/pdfbox/pdmodel/fixup/AbstractFixup;->a:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

    .line 708
    .line 709
    invoke-virtual {v15, v11}, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->a(Lcom/tom_roush/pdfbox/pdmodel/fixup/AcroFormDefaultFixup;)Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;

    .line 710
    .line 711
    .line 712
    move-result-object v0

    .line 713
    if-eqz v0, :cond_18

    .line 714
    .line 715
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;->a()Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 716
    .line 717
    .line 718
    move-result-object v0

    .line 719
    if-eqz v0, :cond_18

    .line 720
    .line 721
    iget-object v11, v14, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDFreeTextAppearanceHandler;->h:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 722
    .line 723
    invoke-virtual {v0, v11}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->h(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    .line 724
    .line 725
    .line 726
    move-result-object v0

    .line 727
    if-eqz v0, :cond_18

    .line 728
    .line 729
    move-object v7, v0

    .line 730
    goto :goto_12

    .line 731
    :cond_17
    move/from16 v16, v11

    .line 732
    .line 733
    :cond_18
    :goto_12
    const v0, 0x3f4a233a    # 0.7896f

    .line 734
    .line 735
    .line 736
    if-eq v1, v5, :cond_1b

    .line 737
    .line 738
    const/16 v5, 0xb4

    .line 739
    .line 740
    if-eq v1, v5, :cond_1a

    .line 741
    .line 742
    if-eq v1, v4, :cond_19

    .line 743
    .line 744
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 745
    .line 746
    .line 747
    move-result v1

    .line 748
    iget v4, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 749
    .line 750
    mul-float v4, v4, v22

    .line 751
    .line 752
    add-float/2addr v4, v1

    .line 753
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    .line 754
    .line 755
    .line 756
    move-result v1

    .line 757
    iget v5, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 758
    .line 759
    mul-float v5, v5, v22

    .line 760
    .line 761
    sub-float/2addr v1, v5

    .line 762
    iget v5, v14, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDFreeTextAppearanceHandler;->g:F

    .line 763
    .line 764
    mul-float/2addr v5, v0

    .line 765
    sub-float/2addr v1, v5

    .line 766
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 767
    .line 768
    .line 769
    move-result v0

    .line 770
    iget v5, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 771
    .line 772
    :goto_13
    mul-float v5, v5, v22

    .line 773
    .line 774
    add-float/2addr v5, v0

    .line 775
    goto :goto_14

    .line 776
    :cond_19
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    .line 777
    .line 778
    .line 779
    move-result v1

    .line 780
    neg-float v1, v1

    .line 781
    iget v4, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 782
    .line 783
    mul-float v4, v4, v22

    .line 784
    .line 785
    add-float/2addr v4, v1

    .line 786
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->h()F

    .line 787
    .line 788
    .line 789
    move-result v1

    .line 790
    iget v5, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 791
    .line 792
    mul-float v5, v5, v22

    .line 793
    .line 794
    sub-float/2addr v1, v5

    .line 795
    iget v5, v14, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDFreeTextAppearanceHandler;->g:F

    .line 796
    .line 797
    mul-float/2addr v5, v0

    .line 798
    sub-float/2addr v1, v5

    .line 799
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 800
    .line 801
    .line 802
    move-result v0

    .line 803
    iget v5, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 804
    .line 805
    goto :goto_13

    .line 806
    :cond_1a
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->h()F

    .line 807
    .line 808
    .line 809
    move-result v1

    .line 810
    neg-float v1, v1

    .line 811
    iget v4, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 812
    .line 813
    mul-float v4, v4, v22

    .line 814
    .line 815
    add-float/2addr v4, v1

    .line 816
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 817
    .line 818
    .line 819
    move-result v1

    .line 820
    neg-float v1, v1

    .line 821
    iget v5, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 822
    .line 823
    mul-float v5, v5, v22

    .line 824
    .line 825
    sub-float/2addr v1, v5

    .line 826
    iget v5, v14, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDFreeTextAppearanceHandler;->g:F

    .line 827
    .line 828
    mul-float/2addr v5, v0

    .line 829
    sub-float/2addr v1, v5

    .line 830
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    .line 831
    .line 832
    .line 833
    move-result v0

    .line 834
    neg-float v0, v0

    .line 835
    iget v5, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 836
    .line 837
    goto :goto_13

    .line 838
    :cond_1b
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 839
    .line 840
    .line 841
    move-result v1

    .line 842
    iget v4, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 843
    .line 844
    mul-float v4, v4, v22

    .line 845
    .line 846
    add-float/2addr v4, v1

    .line 847
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 848
    .line 849
    .line 850
    move-result v1

    .line 851
    neg-float v1, v1

    .line 852
    iget v5, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 853
    .line 854
    mul-float v5, v5, v22

    .line 855
    .line 856
    sub-float/2addr v1, v5

    .line 857
    iget v5, v14, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDFreeTextAppearanceHandler;->g:F

    .line 858
    .line 859
    mul-float/2addr v5, v0

    .line 860
    sub-float/2addr v1, v5

    .line 861
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->h()F

    .line 862
    .line 863
    .line 864
    move-result v0

    .line 865
    neg-float v0, v0

    .line 866
    iget v5, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 867
    .line 868
    goto :goto_13

    .line 869
    :goto_14
    invoke-virtual {v12, v4, v5, v8, v13}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->b(FFFF)V

    .line 870
    .line 871
    .line 872
    invoke-virtual {v12}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->x()V

    .line 873
    .line 874
    .line 875
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->i()Ljava/lang/String;

    .line 876
    .line 877
    .line 878
    move-result-object v0

    .line 879
    if-eqz v0, :cond_1c

    .line 880
    .line 881
    invoke-virtual {v12}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->w()V

    .line 882
    .line 883
    .line 884
    iget v0, v14, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDFreeTextAppearanceHandler;->g:F

    .line 885
    .line 886
    invoke-virtual {v12, v7, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->H(Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;F)V

    .line 887
    .line 888
    .line 889
    invoke-virtual/range {v18 .. v18}, Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDColor;->a()[F

    .line 890
    .line 891
    .line 892
    move-result-object v0

    .line 893
    invoke-virtual {v12, v0}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->P([F)V

    .line 894
    .line 895
    .line 896
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/AppearanceStyle;

    .line 897
    .line 898
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 899
    .line 900
    .line 901
    iput-object v7, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/AppearanceStyle;->a:Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    .line 902
    .line 903
    iget v5, v14, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDFreeTextAppearanceHandler;->g:F

    .line 904
    .line 905
    iput v5, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/AppearanceStyle;->b:F

    .line 906
    .line 907
    const v7, 0x3f99999a    # 1.2f

    .line 908
    .line 909
    .line 910
    mul-float/2addr v5, v7

    .line 911
    iput v5, v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/AppearanceStyle;->c:F

    .line 912
    .line 913
    new-instance v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter$Builder;

    .line 914
    .line 915
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 916
    .line 917
    .line 918
    const/4 v7, 0x0

    .line 919
    iput-boolean v7, v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter$Builder;->c:Z

    .line 920
    .line 921
    const/4 v8, 0x0

    .line 922
    iput v8, v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter$Builder;->d:F

    .line 923
    .line 924
    iput v8, v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter$Builder;->f:F

    .line 925
    .line 926
    iput v8, v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter$Builder;->g:F

    .line 927
    .line 928
    iput-object v12, v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter$Builder;->a:Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;

    .line 929
    .line 930
    iput-object v0, v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter$Builder;->b:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/AppearanceStyle;

    .line 931
    .line 932
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText;

    .line 933
    .line 934
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->i()Ljava/lang/String;

    .line 935
    .line 936
    .line 937
    move-result-object v8

    .line 938
    invoke-direct {v0, v8}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText;-><init>(Ljava/lang/String;)V

    .line 939
    .line 940
    .line 941
    iput-object v0, v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter$Builder;->e:Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText;

    .line 942
    .line 943
    iget v0, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 944
    .line 945
    mul-float v0, v0, v16

    .line 946
    .line 947
    sub-float/2addr v6, v0

    .line 948
    iput v6, v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter$Builder;->d:F

    .line 949
    .line 950
    move/from16 v0, v20

    .line 951
    .line 952
    iput-boolean v0, v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter$Builder;->c:Z

    .line 953
    .line 954
    iput v4, v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter$Builder;->f:F

    .line 955
    .line 956
    iput v1, v5, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter$Builder;->g:F

    .line 957
    .line 958
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter;

    .line 959
    .line 960
    invoke-direct {v0, v5}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter;-><init>(Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter$Builder;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 961
    .line 962
    .line 963
    :try_start_3
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainTextFormatter;->a()V
    :try_end_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 964
    .line 965
    .line 966
    :try_start_4
    invoke-virtual {v12}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->B()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 967
    .line 968
    .line 969
    goto :goto_16

    .line 970
    :catchall_1
    move-exception v0

    .line 971
    goto :goto_15

    .line 972
    :catch_1
    move-exception v0

    .line 973
    :try_start_5
    new-instance v1, Ljava/io/IOException;

    .line 974
    .line 975
    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    .line 976
    .line 977
    .line 978
    throw v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 979
    :goto_15
    :try_start_6
    invoke-virtual {v12}, Lcom/tom_roush/pdfbox/pdmodel/PDAppearanceContentStream;->B()V

    .line 980
    .line 981
    .line 982
    throw v0

    .line 983
    :cond_1c
    const/4 v7, 0x0

    .line 984
    :goto_16
    array-length v0, v3

    .line 985
    if-lez v0, :cond_1e

    .line 986
    .line 987
    invoke-virtual/range {v25 .. v25}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->k()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 988
    .line 989
    .line 990
    move-result-object v0

    .line 991
    const/4 v1, 0x1

    .line 992
    const v4, 0x7f7fffff    # Float.MAX_VALUE

    .line 993
    .line 994
    .line 995
    move v5, v4

    .line 996
    move v6, v5

    .line 997
    move v8, v7

    .line 998
    move v4, v1

    .line 999
    :goto_17
    array-length v7, v3

    .line 1000
    div-int/lit8 v7, v7, 0x2

    .line 1001
    .line 1002
    if-ge v8, v7, :cond_1d

    .line 1003
    .line 1004
    mul-int/lit8 v7, v8, 0x2

    .line 1005
    .line 1006
    aget v10, v3, v7

    .line 1007
    .line 1008
    add-int/lit8 v7, v7, 0x1

    .line 1009
    .line 1010
    aget v7, v3, v7

    .line 1011
    .line 1012
    invoke-static {v5, v10}, Ljava/lang/Math;->min(FF)F

    .line 1013
    .line 1014
    .line 1015
    move-result v5

    .line 1016
    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    .line 1017
    .line 1018
    .line 1019
    move-result v6

    .line 1020
    invoke-static {v1, v10}, Ljava/lang/Math;->max(FF)F

    .line 1021
    .line 1022
    .line 1023
    move-result v1

    .line 1024
    invoke-static {v4, v7}, Ljava/lang/Math;->max(FF)F

    .line 1025
    .line 1026
    .line 1027
    move-result v4

    .line 1028
    add-int/lit8 v8, v8, 0x1

    .line 1029
    .line 1030
    goto :goto_17

    .line 1031
    :cond_1d
    iget v3, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 1032
    .line 1033
    const/high16 v7, 0x41200000    # 10.0f

    .line 1034
    .line 1035
    mul-float/2addr v3, v7

    .line 1036
    sub-float/2addr v5, v3

    .line 1037
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->e()F

    .line 1038
    .line 1039
    .line 1040
    move-result v3

    .line 1041
    invoke-static {v5, v3}, Ljava/lang/Math;->min(FF)F

    .line 1042
    .line 1043
    .line 1044
    move-result v3

    .line 1045
    invoke-virtual {v0, v3}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->k(F)V

    .line 1046
    .line 1047
    .line 1048
    iget v3, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 1049
    .line 1050
    mul-float/2addr v3, v7

    .line 1051
    sub-float/2addr v6, v3

    .line 1052
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->f()F

    .line 1053
    .line 1054
    .line 1055
    move-result v3

    .line 1056
    invoke-static {v6, v3}, Ljava/lang/Math;->min(FF)F

    .line 1057
    .line 1058
    .line 1059
    move-result v3

    .line 1060
    invoke-virtual {v0, v3}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->l(F)V

    .line 1061
    .line 1062
    .line 1063
    iget v3, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 1064
    .line 1065
    mul-float/2addr v3, v7

    .line 1066
    add-float/2addr v3, v1

    .line 1067
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->h()F

    .line 1068
    .line 1069
    .line 1070
    move-result v1

    .line 1071
    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    .line 1072
    .line 1073
    .line 1074
    move-result v1

    .line 1075
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->o(F)V

    .line 1076
    .line 1077
    .line 1078
    iget v1, v9, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/AnnotationBorder;->b:F

    .line 1079
    .line 1080
    mul-float/2addr v1, v7

    .line 1081
    add-float/2addr v1, v4

    .line 1082
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->i()F

    .line 1083
    .line 1084
    .line 1085
    move-result v3

    .line 1086
    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    .line 1087
    .line 1088
    .line 1089
    move-result v1

    .line 1090
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->q(F)V

    .line 1091
    .line 1092
    .line 1093
    invoke-virtual {v2, v0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->o(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V

    .line 1094
    .line 1095
    .line 1096
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->j()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceStream;

    .line 1097
    .line 1098
    .line 1099
    move-result-object v0

    .line 1100
    invoke-virtual/range {v25 .. v25}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->k()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 1101
    .line 1102
    .line 1103
    move-result-object v1

    .line 1104
    invoke-virtual {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->i(Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;)V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 1105
    .line 1106
    .line 1107
    :cond_1e
    invoke-static {v12}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 1108
    .line 1109
    .line 1110
    return-void

    .line 1111
    :catchall_2
    move-exception v0

    .line 1112
    const/4 v5, 0x0

    .line 1113
    move-object v7, v5

    .line 1114
    goto :goto_19

    .line 1115
    :catch_2
    move-exception v0

    .line 1116
    const/4 v5, 0x0

    .line 1117
    move-object v7, v5

    .line 1118
    :goto_18
    :try_start_7
    const-string v1, "PdfBox-Android"

    .line 1119
    .line 1120
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 1121
    .line 1122
    .line 1123
    move-result-object v2

    .line 1124
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 1125
    .line 1126
    .line 1127
    invoke-static {v7}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 1128
    .line 1129
    .line 1130
    return-void

    .line 1131
    :catchall_3
    move-exception v0

    .line 1132
    :goto_19
    invoke-static {v7}, Lcom/tom_roush/pdfbox/io/IOUtils;->b(Ljava/io/Closeable;)V

    .line 1133
    .line 1134
    .line 1135
    throw v0
.end method

.method public final m(Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationMarkup;)V
    .locals 5

    .line 1
    iget-object p1, p1, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 2
    .line 3
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->R0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 4
    .line 5
    invoke-virtual {p1, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->P(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    if-nez p1, :cond_0

    .line 10
    .line 11
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDAbstractAppearanceHandler;->b:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

    .line 12
    .line 13
    if-eqz v1, :cond_0

    .line 14
    .line 15
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->b()Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    new-instance v2, Lcom/tom_roush/pdfbox/pdmodel/fixup/AcroFormDefaultFixup;

    .line 20
    .line 21
    iget-object v3, v1, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->j:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

    .line 22
    .line 23
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 24
    .line 25
    .line 26
    iput-object v3, v2, Lcom/tom_roush/pdfbox/pdmodel/fixup/AbstractFixup;->a:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

    .line 27
    .line 28
    invoke-virtual {v1, v2}, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->a(Lcom/tom_roush/pdfbox/pdmodel/fixup/AcroFormDefaultFixup;)Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    if-eqz v1, :cond_0

    .line 33
    .line 34
    iget-object p1, v1, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;->j:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 35
    .line 36
    invoke-virtual {p1, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->P(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object p1

    .line 40
    if-nez p1, :cond_0

    .line 41
    .line 42
    const-string p1, ""

    .line 43
    .line 44
    :cond_0
    if-nez p1, :cond_1

    .line 45
    .line 46
    goto :goto_2

    .line 47
    :cond_1
    :try_start_0
    new-instance v0, Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;

    .line 48
    .line 49
    sget-object v1, Lcom/tom_roush/fontbox/util/Charsets;->d:Ljava/nio/charset/Charset;

    .line 50
    .line 51
    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 52
    .line 53
    .line 54
    move-result-object p1

    .line 55
    invoke-direct {v0, p1}, Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;-><init>([B)V

    .line 56
    .line 57
    .line 58
    new-instance p1, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 59
    .line 60
    invoke-direct {p1}, Lcom/tom_roush/pdfbox/cos/COSArray;-><init>()V

    .line 61
    .line 62
    .line 63
    new-instance v1, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 64
    .line 65
    invoke-direct {v1}, Lcom/tom_roush/pdfbox/cos/COSArray;-><init>()V

    .line 66
    .line 67
    .line 68
    :goto_0
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdfparser/PDFStreamParser;->w()Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object v2

    .line 72
    if-eqz v2, :cond_4

    .line 73
    .line 74
    instance-of v3, v2, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;

    .line 75
    .line 76
    if-eqz v3, :cond_3

    .line 77
    .line 78
    check-cast v2, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;

    .line 79
    .line 80
    iget-object v2, v2, Lcom/tom_roush/pdfbox/contentstream/operator/Operator;->a:Ljava/lang/String;

    .line 81
    .line 82
    const-string v3, "Tf"

    .line 83
    .line 84
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 85
    .line 86
    .line 87
    move-result v2

    .line 88
    if-eqz v2, :cond_2

    .line 89
    .line 90
    goto :goto_1

    .line 91
    :cond_2
    move-object p1, v1

    .line 92
    :goto_1
    new-instance v1, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 93
    .line 94
    invoke-direct {v1}, Lcom/tom_roush/pdfbox/cos/COSArray;-><init>()V

    .line 95
    .line 96
    .line 97
    move-object v4, v1

    .line 98
    move-object v1, p1

    .line 99
    move-object p1, v4

    .line 100
    goto :goto_0

    .line 101
    :cond_3
    check-cast v2, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 102
    .line 103
    invoke-virtual {p1, v2}, Lcom/tom_roush/pdfbox/cos/COSArray;->c(Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 104
    .line 105
    .line 106
    goto :goto_0

    .line 107
    :cond_4
    iget-object p1, v1, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 108
    .line 109
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 110
    .line 111
    .line 112
    move-result p1

    .line 113
    const/4 v0, 0x2

    .line 114
    if-lt p1, v0, :cond_6

    .line 115
    .line 116
    const/4 p1, 0x0

    .line 117
    invoke-virtual {v1, p1}, Lcom/tom_roush/pdfbox/cos/COSArray;->z(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 118
    .line 119
    .line 120
    move-result-object p1

    .line 121
    instance-of v0, p1, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 122
    .line 123
    if-eqz v0, :cond_5

    .line 124
    .line 125
    check-cast p1, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 126
    .line 127
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDFreeTextAppearanceHandler;->h:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 128
    .line 129
    :cond_5
    const/4 p1, 0x1

    .line 130
    invoke-virtual {v1, p1}, Lcom/tom_roush/pdfbox/cos/COSArray;->z(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 131
    .line 132
    .line 133
    move-result-object p1

    .line 134
    instance-of v0, p1, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 135
    .line 136
    if-eqz v0, :cond_6

    .line 137
    .line 138
    check-cast p1, Lcom/tom_roush/pdfbox/cos/COSNumber;

    .line 139
    .line 140
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/cos/COSNumber;->c()F

    .line 141
    .line 142
    .line 143
    move-result p1

    .line 144
    iput p1, p0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/handlers/PDFreeTextAppearanceHandler;->g:F
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 145
    .line 146
    :cond_6
    :goto_2
    return-void

    .line 147
    :catch_0
    move-exception p0

    .line 148
    const-string p1, "PdfBox-Android"

    .line 149
    .line 150
    const-string v0, "Problem parsing /DA, will use default \'Helv 10\'"

    .line 151
    .line 152
    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 153
    .line 154
    .line 155
    return-void
.end method
