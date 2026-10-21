.class public Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType3;
.super Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public o:Lcom/tom_roush/pdfbox/cos/COSArray;

.field public p:Lcom/tom_roush/pdfbox/cos/COSArray;

.field public q:Lcom/tom_roush/pdfbox/cos/COSArray;

.field public r:[Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;

.field public s:[F


# virtual methods
.method public final f([F)[F
    .locals 10

    .line 1
    const/4 v0, 0x0

    .line 2
    aget p1, p1, v0

    .line 3
    .line 4
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->k:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 5
    .line 6
    if-nez v1, :cond_0

    .line 7
    .line 8
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->h()Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->l1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 13
    .line 14
    invoke-virtual {v1, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    check-cast v1, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 19
    .line 20
    iput-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->k:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 21
    .line 22
    :cond_0
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->k:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 23
    .line 24
    new-instance v2, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;

    .line 25
    .line 26
    invoke-direct {v2, v1, v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;-><init>(Lcom/tom_roush/pdfbox/cos/COSArray;I)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->c()F

    .line 30
    .line 31
    .line 32
    move-result v1

    .line 33
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->a()F

    .line 34
    .line 35
    .line 36
    move-result v3

    .line 37
    invoke-static {p1, v1, v3}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->a(FFF)F

    .line 38
    .line 39
    .line 40
    move-result p1

    .line 41
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType3;->r:[Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;

    .line 42
    .line 43
    if-nez v1, :cond_2

    .line 44
    .line 45
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType3;->o:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 46
    .line 47
    if-nez v1, :cond_1

    .line 48
    .line 49
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->h()Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 50
    .line 51
    .line 52
    move-result-object v1

    .line 53
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->Z1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 54
    .line 55
    invoke-virtual {v1, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 56
    .line 57
    .line 58
    move-result-object v1

    .line 59
    check-cast v1, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 60
    .line 61
    iput-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType3;->o:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 62
    .line 63
    :cond_1
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType3;->o:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 64
    .line 65
    iget-object v3, v1, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 66
    .line 67
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 68
    .line 69
    .line 70
    move-result v3

    .line 71
    new-array v3, v3, [Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;

    .line 72
    .line 73
    iput-object v3, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType3;->r:[Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;

    .line 74
    .line 75
    move v3, v0

    .line 76
    :goto_0
    iget-object v4, v1, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 77
    .line 78
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 79
    .line 80
    .line 81
    move-result v4

    .line 82
    if-ge v3, v4, :cond_2

    .line 83
    .line 84
    iget-object v4, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType3;->r:[Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;

    .line 85
    .line 86
    invoke-virtual {v1, v3}, Lcom/tom_roush/pdfbox/cos/COSArray;->C(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 87
    .line 88
    .line 89
    move-result-object v5

    .line 90
    invoke-static {v5}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->e(Lcom/tom_roush/pdfbox/cos/COSBase;)Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;

    .line 91
    .line 92
    .line 93
    move-result-object v5

    .line 94
    aput-object v5, v4, v3

    .line 95
    .line 96
    add-int/lit8 v3, v3, 0x1

    .line 97
    .line 98
    goto :goto_0

    .line 99
    :cond_2
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType3;->r:[Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;

    .line 100
    .line 101
    array-length v3, v1

    .line 102
    const/4 v4, 0x1

    .line 103
    const/4 v5, 0x0

    .line 104
    if-ne v3, v4, :cond_4

    .line 105
    .line 106
    aget-object v1, v1, v0

    .line 107
    .line 108
    iget-object v3, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType3;->p:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 109
    .line 110
    if-nez v3, :cond_3

    .line 111
    .line 112
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->h()Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 113
    .line 114
    .line 115
    move-result-object v3

    .line 116
    sget-object v6, Lcom/tom_roush/pdfbox/cos/COSName;->t1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 117
    .line 118
    invoke-virtual {v3, v6}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 119
    .line 120
    .line 121
    move-result-object v3

    .line 122
    check-cast v3, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 123
    .line 124
    iput-object v3, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType3;->p:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 125
    .line 126
    :cond_3
    iget-object v3, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType3;->p:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 127
    .line 128
    new-instance v6, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;

    .line 129
    .line 130
    invoke-direct {v6, v3, v0}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;-><init>(Lcom/tom_roush/pdfbox/cos/COSArray;I)V

    .line 131
    .line 132
    .line 133
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->c()F

    .line 134
    .line 135
    .line 136
    move-result v3

    .line 137
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->a()F

    .line 138
    .line 139
    .line 140
    move-result v2

    .line 141
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->c()F

    .line 142
    .line 143
    .line 144
    move-result v7

    .line 145
    invoke-virtual {v6}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->a()F

    .line 146
    .line 147
    .line 148
    move-result v6

    .line 149
    invoke-static {p1, v3, v2, v7, v6}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->l(FFFFF)F

    .line 150
    .line 151
    .line 152
    move-result p1

    .line 153
    goto/16 :goto_2

    .line 154
    .line 155
    :cond_4
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType3;->s:[F

    .line 156
    .line 157
    if-nez v1, :cond_6

    .line 158
    .line 159
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType3;->q:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 160
    .line 161
    if-nez v1, :cond_5

    .line 162
    .line 163
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->h()Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 164
    .line 165
    .line 166
    move-result-object v1

    .line 167
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->a0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 168
    .line 169
    invoke-virtual {v1, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 170
    .line 171
    .line 172
    move-result-object v1

    .line 173
    check-cast v1, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 174
    .line 175
    iput-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType3;->q:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 176
    .line 177
    :cond_5
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType3;->q:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 178
    .line 179
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/cos/COSArray;->G()[F

    .line 180
    .line 181
    .line 182
    move-result-object v1

    .line 183
    iput-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType3;->s:[F

    .line 184
    .line 185
    :cond_6
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType3;->s:[F

    .line 186
    .line 187
    array-length v1, v1

    .line 188
    add-int/lit8 v3, v1, 0x2

    .line 189
    .line 190
    new-array v3, v3, [F

    .line 191
    .line 192
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->c()F

    .line 193
    .line 194
    .line 195
    move-result v6

    .line 196
    aput v6, v3, v0

    .line 197
    .line 198
    add-int/lit8 v6, v1, 0x1

    .line 199
    .line 200
    invoke-virtual {v2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->a()F

    .line 201
    .line 202
    .line 203
    move-result v2

    .line 204
    aput v2, v3, v6

    .line 205
    .line 206
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType3;->s:[F

    .line 207
    .line 208
    invoke-static {v2, v0, v3, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 209
    .line 210
    .line 211
    move v2, v0

    .line 212
    :goto_1
    if-ge v2, v6, :cond_a

    .line 213
    .line 214
    aget v7, v3, v2

    .line 215
    .line 216
    cmpl-float v7, p1, v7

    .line 217
    .line 218
    if-ltz v7, :cond_9

    .line 219
    .line 220
    add-int/lit8 v7, v2, 0x1

    .line 221
    .line 222
    aget v8, v3, v7

    .line 223
    .line 224
    cmpg-float v9, p1, v8

    .line 225
    .line 226
    if-ltz v9, :cond_7

    .line 227
    .line 228
    if-ne v2, v1, :cond_9

    .line 229
    .line 230
    cmpl-float v8, p1, v8

    .line 231
    .line 232
    if-nez v8, :cond_9

    .line 233
    .line 234
    :cond_7
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType3;->r:[Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;

    .line 235
    .line 236
    aget-object v1, v1, v2

    .line 237
    .line 238
    iget-object v6, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType3;->p:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 239
    .line 240
    if-nez v6, :cond_8

    .line 241
    .line 242
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->h()Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 243
    .line 244
    .line 245
    move-result-object v6

    .line 246
    sget-object v8, Lcom/tom_roush/pdfbox/cos/COSName;->t1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 247
    .line 248
    invoke-virtual {v6, v8}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 249
    .line 250
    .line 251
    move-result-object v6

    .line 252
    check-cast v6, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 253
    .line 254
    iput-object v6, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType3;->p:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 255
    .line 256
    :cond_8
    iget-object v6, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType3;->p:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 257
    .line 258
    new-instance v8, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;

    .line 259
    .line 260
    invoke-direct {v8, v6, v2}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;-><init>(Lcom/tom_roush/pdfbox/cos/COSArray;I)V

    .line 261
    .line 262
    .line 263
    aget v2, v3, v2

    .line 264
    .line 265
    aget v3, v3, v7

    .line 266
    .line 267
    invoke-virtual {v8}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->c()F

    .line 268
    .line 269
    .line 270
    move-result v6

    .line 271
    invoke-virtual {v8}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->a()F

    .line 272
    .line 273
    .line 274
    move-result v7

    .line 275
    invoke-static {p1, v2, v3, v6, v7}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->l(FFFFF)F

    .line 276
    .line 277
    .line 278
    move-result p1

    .line 279
    goto :goto_2

    .line 280
    :cond_9
    add-int/lit8 v2, v2, 0x1

    .line 281
    .line 282
    goto :goto_1

    .line 283
    :cond_a
    move-object v1, v5

    .line 284
    :goto_2
    if-eqz v1, :cond_b

    .line 285
    .line 286
    new-array v2, v4, [F

    .line 287
    .line 288
    aput p1, v2, v0

    .line 289
    .line 290
    invoke-virtual {v1, v2}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->f([F)[F

    .line 291
    .line 292
    .line 293
    move-result-object p1

    .line 294
    invoke-virtual {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->c([F)[F

    .line 295
    .line 296
    .line 297
    move-result-object p0

    .line 298
    return-object p0

    .line 299
    :cond_b
    const-string p0, "partition not found in type 3 function"

    .line 300
    .line 301
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 302
    .line 303
    .line 304
    return-object v5
.end method

.method public final i()I
    .locals 0

    .line 1
    const/4 p0, 0x3

    .line 2
    return p0
.end method
