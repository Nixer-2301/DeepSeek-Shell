.class public Lcom/tom_roush/pdfbox/pdmodel/fixup/processor/AcroFormOrphanWidgetsProcessor;
.super Lcom/tom_roush/pdfbox/pdmodel/fixup/processor/AbstractProcessor;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# direct methods
.method public static a(Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;Lcom/tom_roush/pdfbox/pdmodel/PDResources;Ljava/util/ArrayList;Lcom/tom_roush/pdfbox/pdmodel/common/COSArrayList;Ljava/util/HashMap;)V
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    move-object/from16 v3, p3

    .line 8
    .line 9
    move-object/from16 v4, p4

    .line 10
    .line 11
    iget-object v3, v3, Lcom/tom_roush/pdfbox/pdmodel/common/COSArrayList;->j:Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 14
    .line 15
    .line 16
    move-result v5

    .line 17
    const/4 v6, 0x0

    .line 18
    :goto_0
    if-ge v6, v5, :cond_b

    .line 19
    .line 20
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v7

    .line 24
    add-int/lit8 v6, v6, 0x1

    .line 25
    .line 26
    check-cast v7, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;

    .line 27
    .line 28
    instance-of v8, v7, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotationWidget;

    .line 29
    .line 30
    if-eqz v8, :cond_a

    .line 31
    .line 32
    iget-object v8, v7, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 33
    .line 34
    invoke-virtual {v7}, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAnnotation;->j()Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/PDAppearanceStream;

    .line 35
    .line 36
    .line 37
    move-result-object v7

    .line 38
    if-nez v7, :cond_0

    .line 39
    .line 40
    goto/16 :goto_4

    .line 41
    .line 42
    :cond_0
    invoke-virtual {v7}, Lcom/tom_roush/pdfbox/pdmodel/graphics/form/PDFormXObject;->e()Lcom/tom_roush/pdfbox/pdmodel/PDResources;

    .line 43
    .line 44
    .line 45
    move-result-object v7

    .line 46
    if-nez v7, :cond_1

    .line 47
    .line 48
    goto/16 :goto_4

    .line 49
    .line 50
    :cond_1
    sget-object v9, Lcom/tom_roush/pdfbox/cos/COSName;->K1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 51
    .line 52
    invoke-virtual {v7, v9}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->j(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/util/Set;

    .line 53
    .line 54
    .line 55
    move-result-object v9

    .line 56
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 57
    .line 58
    .line 59
    move-result-object v9

    .line 60
    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    .line 61
    .line 62
    .line 63
    move-result v10

    .line 64
    if-eqz v10, :cond_5

    .line 65
    .line 66
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object v10

    .line 70
    check-cast v10, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 71
    .line 72
    iget-object v11, v10, Lcom/tom_roush/pdfbox/cos/COSName;->c:Ljava/lang/String;

    .line 73
    .line 74
    const-string v12, "+"

    .line 75
    .line 76
    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 77
    .line 78
    .line 79
    move-result v12

    .line 80
    const-string v13, "PdfBox-Android"

    .line 81
    .line 82
    if-nez v12, :cond_3

    .line 83
    .line 84
    :try_start_0
    invoke-virtual {v1, v10}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->h(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    .line 85
    .line 86
    .line 87
    move-result-object v12

    .line 88
    if-nez v12, :cond_4

    .line 89
    .line 90
    invoke-virtual {v7, v10}, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->h(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;

    .line 91
    .line 92
    .line 93
    move-result-object v12

    .line 94
    sget-object v14, Lcom/tom_roush/pdfbox/cos/COSName;->K1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 95
    .line 96
    iget-object v15, v1, Lcom/tom_roush/pdfbox/pdmodel/PDResources;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 97
    .line 98
    invoke-virtual {v15, v14}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->C(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 99
    .line 100
    .line 101
    move-result-object v16

    .line 102
    if-nez v16, :cond_2

    .line 103
    .line 104
    new-instance v1, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 105
    .line 106
    invoke-direct {v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;-><init>()V

    .line 107
    .line 108
    .line 109
    invoke-virtual {v15, v14, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->T(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSBase;)V

    .line 110
    .line 111
    .line 112
    goto :goto_2

    .line 113
    :cond_2
    move-object/from16 v1, v16

    .line 114
    .line 115
    :goto_2
    invoke-virtual {v1, v10, v12}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->U(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/pdmodel/common/COSObjectable;)V

    .line 116
    .line 117
    .line 118
    new-instance v1, Ljava/lang/StringBuilder;

    .line 119
    .line 120
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 121
    .line 122
    .line 123
    const-string v10, "added font resource to AcroForm from widget for font name "

    .line 124
    .line 125
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 126
    .line 127
    .line 128
    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    .line 130
    .line 131
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    move-result-object v1

    .line 135
    invoke-static {v13, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 136
    .line 137
    .line 138
    goto :goto_3

    .line 139
    :catch_0
    const-string v1, "unable to add font to AcroForm for font name "

    .line 140
    .line 141
    invoke-virtual {v1, v11}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 142
    .line 143
    .line 144
    move-result-object v1

    .line 145
    invoke-static {v13, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    .line 147
    .line 148
    goto :goto_3

    .line 149
    :cond_3
    const-string v1, "font resource for widget was a subsetted font - ignored: "

    .line 150
    .line 151
    invoke-virtual {v1, v11}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object v1

    .line 155
    invoke-static {v13, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    .line 157
    .line 158
    :cond_4
    :goto_3
    move-object/from16 v1, p1

    .line 159
    .line 160
    goto :goto_1

    .line 161
    :cond_5
    :goto_4
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->N3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 162
    .line 163
    invoke-virtual {v8, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->C(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 164
    .line 165
    .line 166
    move-result-object v1

    .line 167
    const/4 v7, 0x0

    .line 168
    if-eqz v1, :cond_9

    .line 169
    .line 170
    :cond_6
    sget-object v8, Lcom/tom_roush/pdfbox/cos/COSName;->N3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 171
    .line 172
    iget-object v9, v1, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 173
    .line 174
    invoke-interface {v9, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 175
    .line 176
    .line 177
    move-result v9

    .line 178
    if-eqz v9, :cond_7

    .line 179
    .line 180
    invoke-virtual {v1, v8}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->C(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 181
    .line 182
    .line 183
    move-result-object v1

    .line 184
    if-nez v1, :cond_6

    .line 185
    .line 186
    goto :goto_5

    .line 187
    :cond_7
    sget-object v8, Lcom/tom_roush/pdfbox/cos/COSName;->M4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 188
    .line 189
    invoke-virtual {v1, v8}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->P(Lcom/tom_roush/pdfbox/cos/COSName;)Ljava/lang/String;

    .line 190
    .line 191
    .line 192
    move-result-object v8

    .line 193
    invoke-virtual {v4, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 194
    .line 195
    .line 196
    move-result-object v8

    .line 197
    if-nez v8, :cond_8

    .line 198
    .line 199
    invoke-static {v0, v1, v7}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDFieldFactory;->a(Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;Lcom/tom_roush/pdfbox/cos/COSDictionary;Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDNonTerminalField;)Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDField;

    .line 200
    .line 201
    .line 202
    move-result-object v7

    .line 203
    if-eqz v7, :cond_8

    .line 204
    .line 205
    invoke-virtual {v7}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDField;->a()Ljava/lang/String;

    .line 206
    .line 207
    .line 208
    move-result-object v1

    .line 209
    invoke-virtual {v4, v1, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 210
    .line 211
    .line 212
    :cond_8
    :goto_5
    if-eqz v7, :cond_a

    .line 213
    .line 214
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 215
    .line 216
    .line 217
    goto :goto_6

    .line 218
    :cond_9
    invoke-static {v0, v8, v7}, Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDFieldFactory;->a(Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDAcroForm;Lcom/tom_roush/pdfbox/cos/COSDictionary;Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDNonTerminalField;)Lcom/tom_roush/pdfbox/pdmodel/interactive/form/PDField;

    .line 219
    .line 220
    .line 221
    move-result-object v1

    .line 222
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 223
    .line 224
    .line 225
    :cond_a
    :goto_6
    move-object/from16 v1, p1

    .line 226
    .line 227
    goto/16 :goto_0

    .line 228
    .line 229
    :cond_b
    return-void
.end method
