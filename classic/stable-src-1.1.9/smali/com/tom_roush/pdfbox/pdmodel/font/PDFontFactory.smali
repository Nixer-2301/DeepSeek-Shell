.class public abstract Lcom/tom_roush/pdfbox/pdmodel/font/PDFontFactory;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# direct methods
.method public static a(Lcom/tom_roush/pdfbox/cos/COSDictionary;Lcom/tom_roush/pdfbox/pdmodel/ResourceCache;)Lcom/tom_roush/pdfbox/pdmodel/font/PDFont;
    .locals 5

    .line 1
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->X4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 2
    .line 3
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->K1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    instance-of v2, v0, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 10
    .line 11
    if-eqz v2, :cond_0

    .line 12
    .line 13
    check-cast v0, Lcom/tom_roush/pdfbox/cos/COSName;

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    move-object v0, v1

    .line 17
    :goto_0
    invoke-virtual {v1, v0}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    move-result v1

    .line 21
    const-string v2, "\'"

    .line 22
    .line 23
    const-string v3, "PdfBox-Android"

    .line 24
    .line 25
    if-nez v1, :cond_1

    .line 26
    .line 27
    new-instance v1, Ljava/lang/StringBuilder;

    .line 28
    .line 29
    const-string v4, "Expected \'Font\' dictionary but found \'"

    .line 30
    .line 31
    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    iget-object v0, v0, Lcom/tom_roush/pdfbox/cos/COSName;->c:Ljava/lang/String;

    .line 35
    .line 36
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 40
    .line 41
    .line 42
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    .line 48
    .line 49
    :cond_1
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->K4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 50
    .line 51
    invoke-virtual {p0, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->D(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSName;

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->Z4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 56
    .line 57
    invoke-virtual {v1, v0}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    move-result v1

    .line 61
    if-eqz v1, :cond_3

    .line 62
    .line 63
    sget-object p1, Lcom/tom_roush/pdfbox/cos/COSName;->M1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 64
    .line 65
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 66
    .line 67
    .line 68
    move-result-object p1

    .line 69
    instance-of v0, p1, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 70
    .line 71
    if-eqz v0, :cond_2

    .line 72
    .line 73
    check-cast p1, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 74
    .line 75
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->Q1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 76
    .line 77
    iget-object p1, p1, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 78
    .line 79
    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 80
    .line 81
    .line 82
    move-result p1

    .line 83
    if-eqz p1, :cond_2

    .line 84
    .line 85
    new-instance p1, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1CFont;

    .line 86
    .line 87
    invoke-direct {p1, p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1CFont;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 88
    .line 89
    .line 90
    return-object p1

    .line 91
    :cond_2
    new-instance p1, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;

    .line 92
    .line 93
    invoke-direct {p1, p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 94
    .line 95
    .line 96
    return-object p1

    .line 97
    :cond_3
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->i3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 98
    .line 99
    invoke-virtual {v1, v0}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 100
    .line 101
    .line 102
    move-result v1

    .line 103
    if-eqz v1, :cond_5

    .line 104
    .line 105
    sget-object p1, Lcom/tom_roush/pdfbox/cos/COSName;->M1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 106
    .line 107
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 108
    .line 109
    .line 110
    move-result-object p1

    .line 111
    instance-of v0, p1, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 112
    .line 113
    if-eqz v0, :cond_4

    .line 114
    .line 115
    check-cast p1, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 116
    .line 117
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->Q1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 118
    .line 119
    iget-object p1, p1, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c:Ljava/util/Map;

    .line 120
    .line 121
    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 122
    .line 123
    .line 124
    move-result p1

    .line 125
    if-eqz p1, :cond_4

    .line 126
    .line 127
    new-instance p1, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1CFont;

    .line 128
    .line 129
    invoke-direct {p1, p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1CFont;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 130
    .line 131
    .line 132
    return-object p1

    .line 133
    :cond_4
    new-instance p1, Lcom/tom_roush/pdfbox/pdmodel/font/PDMMType1Font;

    .line 134
    .line 135
    invoke-direct {p1, p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 136
    .line 137
    .line 138
    return-object p1

    .line 139
    :cond_5
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->V4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 140
    .line 141
    invoke-virtual {v1, v0}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 142
    .line 143
    .line 144
    move-result v1

    .line 145
    if-eqz v1, :cond_6

    .line 146
    .line 147
    new-instance p1, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;

    .line 148
    .line 149
    invoke-direct {p1, p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDTrueTypeFont;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 150
    .line 151
    .line 152
    return-object p1

    .line 153
    :cond_6
    sget-object v1, Lcom/tom_roush/pdfbox/cos/COSName;->a5:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 154
    .line 155
    invoke-virtual {v1, v0}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 156
    .line 157
    .line 158
    move-result v1

    .line 159
    if-eqz v1, :cond_7

    .line 160
    .line 161
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/font/PDType3Font;

    .line 162
    .line 163
    invoke-direct {v0, p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType3Font;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;Lcom/tom_roush/pdfbox/pdmodel/ResourceCache;)V

    .line 164
    .line 165
    .line 166
    return-object v0

    .line 167
    :cond_7
    sget-object p1, Lcom/tom_roush/pdfbox/cos/COSName;->Y4:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 168
    .line 169
    invoke-virtual {p1, v0}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 170
    .line 171
    .line 172
    move-result p1

    .line 173
    if-eqz p1, :cond_8

    .line 174
    .line 175
    new-instance p1, Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;

    .line 176
    .line 177
    invoke-direct {p1, p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType0Font;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 178
    .line 179
    .line 180
    return-object p1

    .line 181
    :cond_8
    sget-object p1, Lcom/tom_roush/pdfbox/cos/COSName;->u0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 182
    .line 183
    invoke-virtual {p1, v0}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 184
    .line 185
    .line 186
    move-result p1

    .line 187
    const/4 v1, 0x0

    .line 188
    if-nez p1, :cond_a

    .line 189
    .line 190
    sget-object p1, Lcom/tom_roush/pdfbox/cos/COSName;->v0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 191
    .line 192
    invoke-virtual {p1, v0}, Lcom/tom_roush/pdfbox/cos/COSName;->equals(Ljava/lang/Object;)Z

    .line 193
    .line 194
    .line 195
    move-result p1

    .line 196
    if-nez p1, :cond_9

    .line 197
    .line 198
    new-instance p1, Ljava/lang/StringBuilder;

    .line 199
    .line 200
    const-string v1, "Invalid font subtype \'"

    .line 201
    .line 202
    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 203
    .line 204
    .line 205
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 206
    .line 207
    .line 208
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 209
    .line 210
    .line 211
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 212
    .line 213
    .line 214
    move-result-object p1

    .line 215
    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 216
    .line 217
    .line 218
    new-instance p1, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;

    .line 219
    .line 220
    invoke-direct {p1, p0}, Lcom/tom_roush/pdfbox/pdmodel/font/PDType1Font;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 221
    .line 222
    .line 223
    return-object p1

    .line 224
    :cond_9
    const-string p0, "Type 2 descendant font not allowed"

    .line 225
    .line 226
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 227
    .line 228
    .line 229
    return-object v1

    .line 230
    :cond_a
    const-string p0, "Type 0 descendant font not allowed"

    .line 231
    .line 232
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 233
    .line 234
    .line 235
    return-object v1
.end method
