.class public Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;


# instance fields
.field public final c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

.field public final j:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

.field public k:Lcom/tom_roush/pdfbox/pdmodel/fixup/PDDocumentFixup;

.field public l:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;Lcom/tom_roush/pdfbox/pdmodel/PDDocument;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p2, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->j:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

    .line 32
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    return-void
.end method

.method public constructor <init>(Lcom/tom_roush/pdfbox/pdmodel/PDDocument;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->j:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

    .line 5
    .line 6
    new-instance v0, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 7
    .line 8
    invoke-direct {v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;-><init>()V

    .line 9
    .line 10
    .line 11
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 12
    .line 13
    sget-object p0, Lcom/tom_roush/pdfbox/cos/COSName;->X4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 14
    .line 15
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->n0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 16
    .line 17
    invoke-virtual {v0, p0, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 18
    .line 19
    .line 20
    iget-object p0, p1, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 21
    .line 22
    iget-object p0, p0, Lcom/tom_roush/pdfbox/cos/COSDocument;->m:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 23
    .line 24
    sget-object p1, Lcom/tom_roush/pdfbox/cos/COSName;->m4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 25
    .line 26
    invoke-virtual {p0, p1, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 27
    .line 28
    .line 29
    return-void
.end method


# virtual methods
.method public final a(Lcom/tom_roush/pdfbox/pdmodel/fixup/AcroFormDefaultFixup;)Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;
    .locals 14

    .line 1
    const-string v0, "PdfBox-Android"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz p1, :cond_f

    .line 5
    .line 6
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->k:Lcom/tom_roush/pdfbox/pdmodel/fixup/PDDocumentFixup;

    .line 7
    .line 8
    if-eq p1, v2, :cond_f

    .line 9
    .line 10
    iget-object v2, p1, Lcom/tom_roush/pdfbox/pdmodel/fixup/AbstractFixup;->a:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

    .line 11
    .line 12
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->b()Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;

    .line 13
    .line 14
    .line 15
    move-result-object v3

    .line 16
    invoke-virtual {v3, v1}, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->a(Lcom/tom_roush/pdfbox/pdmodel/fixup/AcroFormDefaultFixup;)Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;

    .line 17
    .line 18
    .line 19
    move-result-object v3

    .line 20
    if-eqz v3, :cond_7

    .line 21
    .line 22
    iget-object v4, v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;->j:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 23
    .line 24
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->R0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 25
    .line 26
    invoke-virtual {v4, v5}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->P(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v6

    .line 30
    if-nez v6, :cond_0

    .line 31
    .line 32
    const-string v6, ""

    .line 33
    .line 34
    :cond_0
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    .line 35
    .line 36
    .line 37
    move-result v6

    .line 38
    if-nez v6, :cond_1

    .line 39
    .line 40
    const-string v6, "/Helv 0 Tf 0 g "

    .line 41
    .line 42
    invoke-virtual {v4, v5, v6}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->X(Lcom/tom_roush/pdfbox/cos/COSName;Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->W()V

    .line 46
    .line 47
    .line 48
    :cond_1
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;->a()Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 49
    .line 50
    .line 51
    move-result-object v3

    .line 52
    if-nez v3, :cond_2

    .line 53
    .line 54
    new-instance v3, Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 55
    .line 56
    invoke-direct {v3}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;-><init>()V

    .line 57
    .line 58
    .line 59
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->n1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 60
    .line 61
    invoke-virtual {v4, v5, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->U(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;)V

    .line 62
    .line 63
    .line 64
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->W()V

    .line 65
    .line 66
    .line 67
    :cond_2
    iget-object v3, v3, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 68
    .line 69
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->K1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 70
    .line 71
    invoke-virtual {v3, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->C(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 72
    .line 73
    .line 74
    move-result-object v5

    .line 75
    if-nez v5, :cond_3

    .line 76
    .line 77
    new-instance v5, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 78
    .line 79
    invoke-direct {v5}, Lcom/tom_roush/pdfbox/cos/COSDictionary;-><init>()V

    .line 80
    .line 81
    .line 82
    invoke-virtual {v3, v4, v5}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 83
    .line 84
    .line 85
    :cond_3
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->f2:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 86
    .line 87
    iget-object v7, v5, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 88
    .line 89
    invoke-interface {v7, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 90
    .line 91
    .line 92
    move-result v7

    .line 93
    if-nez v7, :cond_5

    .line 94
    .line 95
    sget-object v7, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->C:Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;

    .line 96
    .line 97
    invoke-virtual {v3, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->C(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 98
    .line 99
    .line 100
    move-result-object v8

    .line 101
    if-nez v8, :cond_4

    .line 102
    .line 103
    new-instance v8, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 104
    .line 105
    invoke-direct {v8}, Lcom/tom_roush/pdfbox/cos/COSDictionary;-><init>()V

    .line 106
    .line 107
    .line 108
    invoke-virtual {v3, v4, v8}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 109
    .line 110
    .line 111
    :cond_4
    invoke-virtual {v8, v6, v7}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->U(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;)V

    .line 112
    .line 113
    .line 114
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->W()V

    .line 115
    .line 116
    .line 117
    invoke-virtual {v5}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->W()V

    .line 118
    .line 119
    .line 120
    :cond_5
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->t5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 121
    .line 122
    iget-object v7, v5, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 123
    .line 124
    invoke-interface {v7, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 125
    .line 126
    .line 127
    move-result v7

    .line 128
    if-nez v7, :cond_7

    .line 129
    .line 130
    sget-object v7, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;->F:Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;

    .line 131
    .line 132
    invoke-virtual {v3, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->C(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 133
    .line 134
    .line 135
    move-result-object v8

    .line 136
    if-nez v8, :cond_6

    .line 137
    .line 138
    new-instance v8, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 139
    .line 140
    invoke-direct {v8}, Lcom/tom_roush/pdfbox/cos/COSDictionary;-><init>()V

    .line 141
    .line 142
    .line 143
    invoke-virtual {v3, v4, v8}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 144
    .line 145
    .line 146
    :cond_6
    invoke-virtual {v8, v6, v7}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->U(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;)V

    .line 147
    .line 148
    .line 149
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->W()V

    .line 150
    .line 151
    .line 152
    invoke-virtual {v5}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->W()V

    .line 153
    .line 154
    .line 155
    :cond_7
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->b()Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;

    .line 156
    .line 157
    .line 158
    move-result-object v3

    .line 159
    invoke-virtual {v3, v1}, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->a(Lcom/tom_roush/pdfbox/pdmodel/fixup/AcroFormDefaultFixup;)Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;

    .line 160
    .line 161
    .line 162
    move-result-object v3

    .line 163
    if-eqz v3, :cond_e

    .line 164
    .line 165
    iget-object v4, v3, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;->j:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 166
    .line 167
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->n3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 168
    .line 169
    const/4 v6, 0x0

    .line 170
    invoke-virtual {v4, v5, v1, v6}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->A(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;Z)Z

    .line 171
    .line 172
    .line 173
    move-result v4

    .line 174
    if-eqz v4, :cond_e

    .line 175
    .line 176
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;->c()Ljava/util/List;

    .line 177
    .line 178
    .line 179
    move-result-object v3

    .line 180
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    .line 181
    .line 182
    .line 183
    move-result v3

    .line 184
    if-eqz v3, :cond_d

    .line 185
    .line 186
    new-instance v3, Lcom/tom_roush/pdfbox/pdmodel/fixup/processor/AcroFormOrphanWidgetsProcessor;

    .line 187
    .line 188
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 189
    .line 190
    .line 191
    iput-object v2, v3, Lcom/tom_roush/pdfbox/pdmodel/fixup/processor/AbstractProcessor;->a:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

    .line 192
    .line 193
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->b()Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;

    .line 194
    .line 195
    .line 196
    move-result-object v4

    .line 197
    invoke-virtual {v4, v1}, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->a(Lcom/tom_roush/pdfbox/pdmodel/fixup/AcroFormDefaultFixup;)Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;

    .line 198
    .line 199
    .line 200
    move-result-object v4

    .line 201
    if-eqz v4, :cond_d

    .line 202
    .line 203
    const-string v5, "rebuilding fields from widgets"

    .line 204
    .line 205
    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 206
    .line 207
    .line 208
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;->a()Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 209
    .line 210
    .line 211
    move-result-object v5

    .line 212
    if-nez v5, :cond_8

    .line 213
    .line 214
    const-string v3, "AcroForm default resources is null"

    .line 215
    .line 216
    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 217
    .line 218
    .line 219
    goto/16 :goto_3

    .line 220
    .line 221
    :cond_8
    new-instance v7, Ljava/util/ArrayList;

    .line 222
    .line 223
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 224
    .line 225
    .line 226
    new-instance v8, Ljava/util/HashMap;

    .line 227
    .line 228
    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    .line 229
    .line 230
    .line 231
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->b()Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;

    .line 232
    .line 233
    .line 234
    move-result-object v9

    .line 235
    invoke-virtual {v9}, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->c()Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;

    .line 236
    .line 237
    .line 238
    move-result-object v9

    .line 239
    invoke-virtual {v9}, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;->iterator()Ljava/util/Iterator;

    .line 240
    .line 241
    .line 242
    move-result-object v9

    .line 243
    :goto_0
    move-object v10, v9

    .line 244
    check-cast v10, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree$PageIterator;

    .line 245
    .line 246
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree$PageIterator;->hasNext()Z

    .line 247
    .line 248
    .line 249
    move-result v11

    .line 250
    if-eqz v11, :cond_9

    .line 251
    .line 252
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree$PageIterator;->next()Ljava/lang/Object;

    .line 253
    .line 254
    .line 255
    move-result-object v10

    .line 256
    check-cast v10, Lcom/tom_roush/pdfbox/pdmodel/PDPage;

    .line 257
    .line 258
    :try_start_0
    new-instance v11, Lcom/tom_roush/pdfbox/pdmodel/PDPage$1;

    .line 259
    .line 260
    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    .line 261
    .line 262
    .line 263
    invoke-virtual {v10, v11}, Lcom/tom_roush/pdfbox/pdmodel/PDPage;->h(Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/AnnotationFilter;)Lcom/tom_roush/pdfbox/pdmodel/common/COSArrayList;

    .line 264
    .line 265
    .line 266
    move-result-object v10

    .line 267
    invoke-static {v4, v5, v7, v10, v8}, Lcom/tom_roush/pdfbox/pdmodel/fixup/processor/AcroFormOrphanWidgetsProcessor;->a(Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;Lcom/tom_roush/pdfbox/pdmodel/PDResources;Ljava/util/ArrayList;Lcom/tom_roush/pdfbox/pdmodel/common/COSArrayList;Ljava/util/HashMap;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 268
    .line 269
    .line 270
    goto :goto_0

    .line 271
    :catch_0
    move-exception v10

    .line 272
    new-instance v11, Ljava/lang/StringBuilder;

    .line 273
    .line 274
    const-string v12, "couldn\'t read annotations for page "

    .line 275
    .line 276
    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 277
    .line 278
    .line 279
    invoke-virtual {v10}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 280
    .line 281
    .line 282
    move-result-object v10

    .line 283
    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 284
    .line 285
    .line 286
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 287
    .line 288
    .line 289
    move-result-object v10

    .line 290
    invoke-static {v0, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 291
    .line 292
    .line 293
    goto :goto_0

    .line 294
    :cond_9
    iget-object v8, v4, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;->j:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 295
    .line 296
    sget-object v9, Lcom/tom_roush/pdfbox/cos/COSName;->C1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 297
    .line 298
    invoke-static {v7}, Lcom/tom_roush/pdfbox/pdmodel/common/COSArrayList;->b(Ljava/util/List;)Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 299
    .line 300
    .line 301
    move-result-object v7

    .line 302
    invoke-virtual {v8, v9, v7}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 303
    .line 304
    .line 305
    new-instance v7, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDFieldTree;

    .line 306
    .line 307
    invoke-direct {v7, v4}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDFieldTree;-><init>(Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;)V

    .line 308
    .line 309
    .line 310
    invoke-virtual {v7}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDFieldTree;->iterator()Ljava/util/Iterator;

    .line 311
    .line 312
    .line 313
    move-result-object v4

    .line 314
    :cond_a
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 315
    .line 316
    .line 317
    move-result v7

    .line 318
    if-eqz v7, :cond_d

    .line 319
    .line 320
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 321
    .line 322
    .line 323
    move-result-object v7

    .line 324
    check-cast v7, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDField;

    .line 325
    .line 326
    instance-of v8, v7, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDVariableText;

    .line 327
    .line 328
    if-eqz v8, :cond_a

    .line 329
    .line 330
    check-cast v7, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDVariableText;

    .line 331
    .line 332
    const-string v8, "looked up font for "

    .line 333
    .line 334
    const-string v9, "trying to add missing font resource for field "

    .line 335
    .line 336
    sget-object v10, Lcom/tom_roush/pdfbox/cos/COSName;->R0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 337
    .line 338
    invoke-virtual {v7, v10}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDField;->c(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 339
    .line 340
    .line 341
    move-result-object v10

    .line 342
    instance-of v11, v10, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 343
    .line 344
    if-nez v11, :cond_b

    .line 345
    .line 346
    move-object v10, v1

    .line 347
    goto :goto_2

    .line 348
    :cond_b
    check-cast v10, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 349
    .line 350
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/cos/COSString;->c()Ljava/lang/String;

    .line 351
    .line 352
    .line 353
    move-result-object v10

    .line 354
    :goto_2
    const-string v11, "/"

    .line 355
    .line 356
    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 357
    .line 358
    .line 359
    move-result v11

    .line 360
    if-eqz v11, :cond_a

    .line 361
    .line 362
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    .line 363
    .line 364
    .line 365
    move-result v11

    .line 366
    const/4 v12, 0x1

    .line 367
    if-le v11, v12, :cond_a

    .line 368
    .line 369
    const-string v11, " "

    .line 370
    .line 371
    invoke-virtual {v10, v11}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 372
    .line 373
    .line 374
    move-result v11

    .line 375
    invoke-virtual {v10, v12, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 376
    .line 377
    .line 378
    move-result-object v10

    .line 379
    invoke-static {v10}, Lcom/tom_roush/pdfbox/cos/COSName;->c(Ljava/lang/String;)Lcom/tom_roush/pdfbox/cos/COSName;

    .line 380
    .line 381
    .line 382
    move-result-object v10

    .line 383
    :try_start_1
    invoke-virtual {v5, v10}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->h(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    .line 384
    .line 385
    .line 386
    move-result-object v11

    .line 387
    if-nez v11, :cond_a

    .line 388
    .line 389
    new-instance v11, Ljava/lang/StringBuilder;

    .line 390
    .line 391
    invoke-direct {v11, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 392
    .line 393
    .line 394
    invoke-virtual {v7}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDField;->a()Ljava/lang/String;

    .line 395
    .line 396
    .line 397
    move-result-object v9

    .line 398
    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 399
    .line 400
    .line 401
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 402
    .line 403
    .line 404
    move-result-object v9

    .line 405
    invoke-static {v0, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 406
    .line 407
    .line 408
    invoke-static {}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMappers;->a()Lcom/tom_roush/pdfbox/pdmodel/font/FontMapper;

    .line 409
    .line 410
    .line 411
    move-result-object v9

    .line 412
    iget-object v11, v10, Lcom/tom_roush/pdfbox/cos/COSName;->c:Ljava/lang/String;

    .line 413
    .line 414
    invoke-interface {v9, v11, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapper;->a(Ljava/lang/String;Lcom/tom_roush/pdfbox/pdmodel/font/PDFontDescriptor;)Lcom/tom_roush/pdfbox/pdmodel/font/FontMapping;

    .line 415
    .line 416
    .line 417
    move-result-object v9

    .line 418
    iget-object v9, v9, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapping;->a:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 419
    .line 420
    iget-object v11, v3, Lcom/tom_roush/pdfbox/pdmodel/fixup/processor/AbstractProcessor;->a:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

    .line 421
    .line 422
    move-object v12, v9

    .line 423
    check-cast v12, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 424
    .line 425
    new-instance v13, Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;

    .line 426
    .line 427
    invoke-direct {v13, v11, v12}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;-><init>(Lcom/tom_roush/pdfbox/pdmodel/PDDocument;Lcom/tom_roush/fontbox/ttf/TrueTypeFont;)V

    .line 428
    .line 429
    .line 430
    new-instance v11, Ljava/lang/StringBuilder;

    .line 431
    .line 432
    invoke-direct {v11, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 433
    .line 434
    .line 435
    iget-object v8, v10, Lcom/tom_roush/pdfbox/cos/COSName;->c:Ljava/lang/String;

    .line 436
    .line 437
    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 438
    .line 439
    .line 440
    const-string v8, " - found "

    .line 441
    .line 442
    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 443
    .line 444
    .line 445
    check-cast v9, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 446
    .line 447
    invoke-virtual {v9}, Lcom/tom_roush/fontbox/ttf/TrueTypeFont;->getName()Ljava/lang/String;

    .line 448
    .line 449
    .line 450
    move-result-object v8

    .line 451
    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 452
    .line 453
    .line 454
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 455
    .line 456
    .line 457
    move-result-object v8

    .line 458
    invoke-static {v0, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 459
    .line 460
    .line 461
    sget-object v8, Lcom/tom_roush/pdfbox/cos/COSName;->K1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 462
    .line 463
    iget-object v9, v5, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 464
    .line 465
    invoke-virtual {v9, v8}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->C(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 466
    .line 467
    .line 468
    move-result-object v11

    .line 469
    if-nez v11, :cond_c

    .line 470
    .line 471
    new-instance v11, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 472
    .line 473
    invoke-direct {v11}, Lcom/tom_roush/pdfbox/cos/COSDictionary;-><init>()V

    .line 474
    .line 475
    .line 476
    invoke-virtual {v9, v8, v11}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 477
    .line 478
    .line 479
    :cond_c
    invoke-virtual {v11, v10, v13}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->U(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 480
    .line 481
    .line 482
    goto/16 :goto_1

    .line 483
    .line 484
    :catch_1
    move-exception v8

    .line 485
    new-instance v9, Ljava/lang/StringBuilder;

    .line 486
    .line 487
    const-string v10, "Unable to handle font resources for field "

    .line 488
    .line 489
    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 490
    .line 491
    .line 492
    invoke-virtual {v7}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDField;->a()Ljava/lang/String;

    .line 493
    .line 494
    .line 495
    move-result-object v7

    .line 496
    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 497
    .line 498
    .line 499
    const-string v7, ": "

    .line 500
    .line 501
    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 502
    .line 503
    .line 504
    invoke-virtual {v8}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 505
    .line 506
    .line 507
    move-result-object v7

    .line 508
    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 509
    .line 510
    .line 511
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 512
    .line 513
    .line 514
    move-result-object v7

    .line 515
    invoke-static {v0, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 516
    .line 517
    .line 518
    goto/16 :goto_1

    .line 519
    .line 520
    :cond_d
    :goto_3
    const-string v3, "couldn\'t generate appearance stream for some fields - check output"

    .line 521
    .line 522
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->b()Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;

    .line 523
    .line 524
    .line 525
    move-result-object v2

    .line 526
    invoke-virtual {v2, v1}, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->a(Lcom/tom_roush/pdfbox/pdmodel/fixup/AcroFormDefaultFixup;)Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;

    .line 527
    .line 528
    .line 529
    move-result-object v2

    .line 530
    if-eqz v2, :cond_e

    .line 531
    .line 532
    iget-object v4, v2, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;->j:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 533
    .line 534
    sget-object v5, Lcom/tom_roush/pdfbox/cos/COSName;->n3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 535
    .line 536
    invoke-virtual {v4, v5, v1, v6}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->A(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;Z)Z

    .line 537
    .line 538
    .line 539
    move-result v6

    .line 540
    if-eqz v6, :cond_e

    .line 541
    .line 542
    :try_start_2
    const-string v6, "trying to generate appearance streams for fields as NeedAppearances is true()"

    .line 543
    .line 544
    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 545
    .line 546
    .line 547
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;->e()V

    .line 548
    .line 549
    .line 550
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSBoolean;->m:Lcom/tom_roush/pdfbox/cos/COSBoolean;

    .line 551
    .line 552
    invoke-virtual {v4, v5, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_2

    .line 553
    .line 554
    .line 555
    goto :goto_6

    .line 556
    :catch_2
    move-exception v2

    .line 557
    goto :goto_4

    .line 558
    :catch_3
    move-exception v2

    .line 559
    goto :goto_5

    .line 560
    :goto_4
    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 561
    .line 562
    .line 563
    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 564
    .line 565
    .line 566
    move-result-object v2

    .line 567
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 568
    .line 569
    .line 570
    goto :goto_6

    .line 571
    :goto_5
    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 572
    .line 573
    .line 574
    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 575
    .line 576
    .line 577
    move-result-object v2

    .line 578
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 579
    .line 580
    .line 581
    :cond_e
    :goto_6
    iput-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->l:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;

    .line 582
    .line 583
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->k:Lcom/tom_roush/pdfbox/pdmodel/fixup/PDDocumentFixup;

    .line 584
    .line 585
    goto :goto_7

    .line 586
    :cond_f
    iget-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->k:Lcom/tom_roush/pdfbox/pdmodel/fixup/PDDocumentFixup;

    .line 587
    .line 588
    if-eqz p1, :cond_10

    .line 589
    .line 590
    const-string p1, "AcroForm content has already been retrieved with fixes applied - original content changed because of that"

    .line 591
    .line 592
    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 593
    .line 594
    .line 595
    :cond_10
    :goto_7
    iget-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->l:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;

    .line 596
    .line 597
    if-nez p1, :cond_12

    .line 598
    .line 599
    iget-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 600
    .line 601
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->o:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 602
    .line 603
    invoke-virtual {p1, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->C(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 604
    .line 605
    .line 606
    move-result-object p1

    .line 607
    if-nez p1, :cond_11

    .line 608
    .line 609
    goto :goto_8

    .line 610
    :cond_11
    new-instance v1, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;

    .line 611
    .line 612
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->j:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

    .line 613
    .line 614
    invoke-direct {v1, p1, v0}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;Lcom/tom_roush/pdfbox/pdmodel/PDDocument;)V

    .line 615
    .line 616
    .line 617
    :goto_8
    iput-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->l:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;

    .line 618
    .line 619
    :cond_12
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->l:Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;

    .line 620
    .line 621
    return-object p0
.end method

.method public final c()Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;
    .locals 3

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 4
    .line 5
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->K3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 6
    .line 7
    invoke-virtual {v1, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    check-cast v1, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 12
    .line 13
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->j:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

    .line 14
    .line 15
    invoke-direct {v0, v1, p0}, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;Lcom/tom_roush/pdfbox/pdmodel/PDDocument;)V

    .line 16
    .line 17
    .line 18
    return-object v0
.end method

.method public final g()Lcom/tom_roush/pdfbox/cos/COSBase;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 2
    .line 3
    return-object p0
.end method
