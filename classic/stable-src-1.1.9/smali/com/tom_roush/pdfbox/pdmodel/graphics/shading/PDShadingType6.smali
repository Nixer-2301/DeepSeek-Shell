.class public Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDShadingType6;
.super Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDMeshBasedShadingType;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final c(Li3;Lcom/tom_roush/pdfbox/util/Matrix;)Landroid/graphics/RectF;
    .locals 1

    .line 1
    const/16 v0, 0xc

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2, v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/PDMeshBasedShadingType;->o(Li3;Lcom/tom_roush/pdfbox/util/Matrix;I)Landroid/graphics/RectF;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final l([Landroid/graphics/PointF;[[F)Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;
    .locals 18

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/CoonsPatch;

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;-><init>([[F)V

    .line 6
    .line 7
    .line 8
    const/4 v1, 0x2

    .line 9
    new-array v2, v1, [I

    .line 10
    .line 11
    const/4 v3, 0x1

    .line 12
    const/4 v4, 0x4

    .line 13
    aput v4, v2, v3

    .line 14
    .line 15
    const/4 v5, 0x0

    .line 16
    aput v4, v2, v5

    .line 17
    .line 18
    const-class v6, Landroid/graphics/PointF;

    .line 19
    .line 20
    invoke-static {v6, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    check-cast v2, [[Landroid/graphics/PointF;

    .line 25
    .line 26
    aget-object v6, p1, v5

    .line 27
    .line 28
    aget-object v7, p1, v3

    .line 29
    .line 30
    aget-object v8, p1, v1

    .line 31
    .line 32
    const/4 v9, 0x3

    .line 33
    aget-object v10, p1, v9

    .line 34
    .line 35
    filled-new-array {v6, v7, v8, v10}, [Landroid/graphics/PointF;

    .line 36
    .line 37
    .line 38
    move-result-object v7

    .line 39
    aput-object v7, v2, v1

    .line 40
    .line 41
    aget-object v7, p1, v4

    .line 42
    .line 43
    const/4 v8, 0x5

    .line 44
    aget-object v8, p1, v8

    .line 45
    .line 46
    const/4 v11, 0x6

    .line 47
    aget-object v11, p1, v11

    .line 48
    .line 49
    filled-new-array {v10, v7, v8, v11}, [Landroid/graphics/PointF;

    .line 50
    .line 51
    .line 52
    move-result-object v7

    .line 53
    aput-object v7, v2, v3

    .line 54
    .line 55
    const/16 v7, 0x9

    .line 56
    .line 57
    aget-object v7, p1, v7

    .line 58
    .line 59
    const/16 v8, 0x8

    .line 60
    .line 61
    aget-object v8, p1, v8

    .line 62
    .line 63
    const/4 v10, 0x7

    .line 64
    aget-object v10, p1, v10

    .line 65
    .line 66
    filled-new-array {v7, v8, v10, v11}, [Landroid/graphics/PointF;

    .line 67
    .line 68
    .line 69
    move-result-object v8

    .line 70
    aput-object v8, v2, v9

    .line 71
    .line 72
    const/16 v8, 0xb

    .line 73
    .line 74
    aget-object v8, p1, v8

    .line 75
    .line 76
    const/16 v10, 0xa

    .line 77
    .line 78
    aget-object v10, p1, v10

    .line 79
    .line 80
    filled-new-array {v6, v8, v10, v7}, [Landroid/graphics/PointF;

    .line 81
    .line 82
    .line 83
    move-result-object v6

    .line 84
    aput-object v6, v2, v5

    .line 85
    .line 86
    iput-object v2, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a:[[Landroid/graphics/PointF;

    .line 87
    .line 88
    new-array v2, v1, [I

    .line 89
    .line 90
    aput v4, v2, v5

    .line 91
    .line 92
    aput v4, v2, v3

    .line 93
    .line 94
    invoke-static {v6}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->j([Landroid/graphics/PointF;)Z

    .line 95
    .line 96
    .line 97
    move-result v4

    .line 98
    const-wide/high16 v6, 0x4069000000000000L    # 200.0

    .line 99
    .line 100
    const-wide/high16 v10, 0x4079000000000000L    # 400.0

    .line 101
    .line 102
    const-wide/high16 v12, 0x4089000000000000L    # 800.0

    .line 103
    .line 104
    if-eqz v4, :cond_5

    .line 105
    .line 106
    iget-object v4, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a:[[Landroid/graphics/PointF;

    .line 107
    .line 108
    aget-object v4, v4, v3

    .line 109
    .line 110
    invoke-static {v4}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->j([Landroid/graphics/PointF;)Z

    .line 111
    .line 112
    .line 113
    move-result v4

    .line 114
    if-eqz v4, :cond_5

    .line 115
    .line 116
    iget-object v4, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a:[[Landroid/graphics/PointF;

    .line 117
    .line 118
    aget-object v4, v4, v5

    .line 119
    .line 120
    aget-object v8, v4, v5

    .line 121
    .line 122
    aget-object v4, v4, v9

    .line 123
    .line 124
    invoke-static {v8, v4}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->h(Landroid/graphics/PointF;Landroid/graphics/PointF;)D

    .line 125
    .line 126
    .line 127
    move-result-wide v14

    .line 128
    iget-object v4, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a:[[Landroid/graphics/PointF;

    .line 129
    .line 130
    aget-object v4, v4, v3

    .line 131
    .line 132
    aget-object v8, v4, v5

    .line 133
    .line 134
    aget-object v4, v4, v9

    .line 135
    .line 136
    invoke-static {v8, v4}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->h(Landroid/graphics/PointF;Landroid/graphics/PointF;)D

    .line 137
    .line 138
    .line 139
    move-result-wide v16

    .line 140
    cmpl-double v4, v14, v12

    .line 141
    .line 142
    if-gtz v4, :cond_5

    .line 143
    .line 144
    cmpl-double v4, v16, v12

    .line 145
    .line 146
    if-lez v4, :cond_0

    .line 147
    .line 148
    goto :goto_2

    .line 149
    :cond_0
    cmpl-double v4, v14, v10

    .line 150
    .line 151
    if-gtz v4, :cond_4

    .line 152
    .line 153
    cmpl-double v4, v16, v10

    .line 154
    .line 155
    if-lez v4, :cond_1

    .line 156
    .line 157
    goto :goto_1

    .line 158
    :cond_1
    cmpl-double v4, v14, v6

    .line 159
    .line 160
    if-gtz v4, :cond_3

    .line 161
    .line 162
    cmpl-double v4, v16, v6

    .line 163
    .line 164
    if-lez v4, :cond_2

    .line 165
    .line 166
    goto :goto_0

    .line 167
    :cond_2
    aput v3, v2, v5

    .line 168
    .line 169
    goto :goto_2

    .line 170
    :cond_3
    :goto_0
    aput v1, v2, v5

    .line 171
    .line 172
    goto :goto_2

    .line 173
    :cond_4
    :goto_1
    aput v9, v2, v5

    .line 174
    .line 175
    :cond_5
    :goto_2
    iget-object v4, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a:[[Landroid/graphics/PointF;

    .line 176
    .line 177
    aget-object v4, v4, v1

    .line 178
    .line 179
    invoke-static {v4}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->j([Landroid/graphics/PointF;)Z

    .line 180
    .line 181
    .line 182
    move-result v4

    .line 183
    if-eqz v4, :cond_b

    .line 184
    .line 185
    iget-object v4, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a:[[Landroid/graphics/PointF;

    .line 186
    .line 187
    aget-object v4, v4, v9

    .line 188
    .line 189
    invoke-static {v4}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->j([Landroid/graphics/PointF;)Z

    .line 190
    .line 191
    .line 192
    move-result v4

    .line 193
    if-eqz v4, :cond_b

    .line 194
    .line 195
    iget-object v4, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a:[[Landroid/graphics/PointF;

    .line 196
    .line 197
    aget-object v4, v4, v1

    .line 198
    .line 199
    aget-object v8, v4, v5

    .line 200
    .line 201
    aget-object v4, v4, v9

    .line 202
    .line 203
    invoke-static {v8, v4}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->h(Landroid/graphics/PointF;Landroid/graphics/PointF;)D

    .line 204
    .line 205
    .line 206
    move-result-wide v14

    .line 207
    iget-object v4, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->a:[[Landroid/graphics/PointF;

    .line 208
    .line 209
    aget-object v4, v4, v9

    .line 210
    .line 211
    aget-object v8, v4, v5

    .line 212
    .line 213
    aget-object v4, v4, v9

    .line 214
    .line 215
    invoke-static {v8, v4}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->h(Landroid/graphics/PointF;Landroid/graphics/PointF;)D

    .line 216
    .line 217
    .line 218
    move-result-wide v16

    .line 219
    cmpl-double v4, v14, v12

    .line 220
    .line 221
    if-gtz v4, :cond_b

    .line 222
    .line 223
    cmpl-double v4, v16, v12

    .line 224
    .line 225
    if-lez v4, :cond_6

    .line 226
    .line 227
    goto :goto_5

    .line 228
    :cond_6
    cmpl-double v4, v14, v10

    .line 229
    .line 230
    if-gtz v4, :cond_a

    .line 231
    .line 232
    cmpl-double v4, v16, v10

    .line 233
    .line 234
    if-lez v4, :cond_7

    .line 235
    .line 236
    goto :goto_4

    .line 237
    :cond_7
    cmpl-double v4, v14, v6

    .line 238
    .line 239
    if-gtz v4, :cond_9

    .line 240
    .line 241
    cmpl-double v4, v16, v6

    .line 242
    .line 243
    if-lez v4, :cond_8

    .line 244
    .line 245
    goto :goto_3

    .line 246
    :cond_8
    aput v3, v2, v3

    .line 247
    .line 248
    goto :goto_5

    .line 249
    :cond_9
    :goto_3
    aput v1, v2, v3

    .line 250
    .line 251
    goto :goto_5

    .line 252
    :cond_a
    :goto_4
    aput v9, v2, v3

    .line 253
    .line 254
    :cond_b
    :goto_5
    iput-object v2, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->c:[I

    .line 255
    .line 256
    new-array v1, v5, [[Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/CoordinateColorPair;

    .line 257
    .line 258
    invoke-static {v1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->i([[Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/CoordinateColorPair;)Ljava/util/ArrayList;

    .line 259
    .line 260
    .line 261
    move-result-object v1

    .line 262
    iput-object v1, v0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Patch;->d:Ljava/util/ArrayList;

    .line 263
    .line 264
    return-object v0
.end method
