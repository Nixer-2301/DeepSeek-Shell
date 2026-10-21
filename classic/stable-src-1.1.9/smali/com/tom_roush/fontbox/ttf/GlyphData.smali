.class public Lcom/tom_roush/fontbox/ttf/GlyphData;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public a:S

.field public b:S

.field public c:Lcom/tom_roush/fontbox/ttf/GlyfDescript;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-object v0, p0, Lcom/tom_roush/fontbox/ttf/GlyphData;->c:Lcom/tom_roush/fontbox/ttf/GlyfDescript;

    .line 6
    .line 7
    return-void
.end method


# virtual methods
.method public final a()Landroid/graphics/Path;
    .locals 13

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/GlyphData;->c:Lcom/tom_roush/fontbox/ttf/GlyfDescript;

    .line 2
    .line 3
    invoke-interface {p0}, Lcom/tom_roush/fontbox/ttf/GlyphDescription;->b()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    new-array v1, v0, [Lcom/tom_roush/fontbox/ttf/GlyphRenderer$Point;

    .line 8
    .line 9
    const/4 v2, 0x0

    .line 10
    const/4 v3, -0x1

    .line 11
    move v4, v2

    .line 12
    move v6, v4

    .line 13
    move v5, v3

    .line 14
    :goto_0
    const/4 v7, 0x1

    .line 15
    if-ge v4, v0, :cond_4

    .line 16
    .line 17
    if-ne v5, v3, :cond_0

    .line 18
    .line 19
    invoke-interface {p0, v6}, Lcom/tom_roush/fontbox/ttf/GlyphDescription;->g(I)I

    .line 20
    .line 21
    .line 22
    move-result v5

    .line 23
    :cond_0
    if-ne v5, v4, :cond_1

    .line 24
    .line 25
    move v8, v7

    .line 26
    goto :goto_1

    .line 27
    :cond_1
    move v8, v2

    .line 28
    :goto_1
    if-eqz v8, :cond_2

    .line 29
    .line 30
    add-int/lit8 v6, v6, 0x1

    .line 31
    .line 32
    move v5, v3

    .line 33
    :cond_2
    new-instance v9, Lcom/tom_roush/fontbox/ttf/GlyphRenderer$Point;

    .line 34
    .line 35
    invoke-interface {p0, v4}, Lcom/tom_roush/fontbox/ttf/GlyphDescription;->d(I)S

    .line 36
    .line 37
    .line 38
    move-result v10

    .line 39
    invoke-interface {p0, v4}, Lcom/tom_roush/fontbox/ttf/GlyphDescription;->f(I)S

    .line 40
    .line 41
    .line 42
    move-result v11

    .line 43
    invoke-interface {p0, v4}, Lcom/tom_roush/fontbox/ttf/GlyphDescription;->h(I)B

    .line 44
    .line 45
    .line 46
    move-result v12

    .line 47
    and-int/2addr v12, v7

    .line 48
    if-eqz v12, :cond_3

    .line 49
    .line 50
    goto :goto_2

    .line 51
    :cond_3
    move v7, v2

    .line 52
    :goto_2
    invoke-direct {v9, v10, v11, v7, v8}, Lcom/tom_roush/fontbox/ttf/GlyphRenderer$Point;-><init>(IIZZ)V

    .line 53
    .line 54
    .line 55
    aput-object v9, v1, v4

    .line 56
    .line 57
    add-int/lit8 v4, v4, 0x1

    .line 58
    .line 59
    goto :goto_0

    .line 60
    :cond_4
    new-instance p0, Landroid/graphics/Path;

    .line 61
    .line 62
    invoke-direct {p0}, Landroid/graphics/Path;-><init>()V

    .line 63
    .line 64
    .line 65
    move v3, v2

    .line 66
    move v4, v3

    .line 67
    :goto_3
    if-ge v3, v0, :cond_c

    .line 68
    .line 69
    aget-object v5, v1, v3

    .line 70
    .line 71
    iget-boolean v6, v5, Lcom/tom_roush/fontbox/ttf/GlyphRenderer$Point;->d:Z

    .line 72
    .line 73
    if-eqz v6, :cond_b

    .line 74
    .line 75
    aget-object v6, v1, v4

    .line 76
    .line 77
    new-instance v8, Ljava/util/ArrayList;

    .line 78
    .line 79
    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 80
    .line 81
    .line 82
    move v9, v4

    .line 83
    :goto_4
    if-gt v9, v3, :cond_5

    .line 84
    .line 85
    aget-object v10, v1, v9

    .line 86
    .line 87
    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 88
    .line 89
    .line 90
    add-int/lit8 v9, v9, 0x1

    .line 91
    .line 92
    goto :goto_4

    .line 93
    :cond_5
    aget-object v4, v1, v4

    .line 94
    .line 95
    iget-boolean v4, v4, Lcom/tom_roush/fontbox/ttf/GlyphRenderer$Point;->c:Z

    .line 96
    .line 97
    if-eqz v4, :cond_6

    .line 98
    .line 99
    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 100
    .line 101
    .line 102
    goto :goto_5

    .line 103
    :cond_6
    aget-object v4, v1, v3

    .line 104
    .line 105
    iget-boolean v4, v4, Lcom/tom_roush/fontbox/ttf/GlyphRenderer$Point;->c:Z

    .line 106
    .line 107
    if-eqz v4, :cond_7

    .line 108
    .line 109
    invoke-virtual {v8, v2, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 110
    .line 111
    .line 112
    goto :goto_5

    .line 113
    :cond_7
    new-instance v4, Lcom/tom_roush/fontbox/ttf/GlyphRenderer$Point;

    .line 114
    .line 115
    iget v9, v6, Lcom/tom_roush/fontbox/ttf/GlyphRenderer$Point;->a:I

    .line 116
    .line 117
    iget v10, v5, Lcom/tom_roush/fontbox/ttf/GlyphRenderer$Point;->a:I

    .line 118
    .line 119
    sub-int/2addr v10, v9

    .line 120
    div-int/lit8 v10, v10, 0x2

    .line 121
    .line 122
    add-int/2addr v10, v9

    .line 123
    iget v6, v6, Lcom/tom_roush/fontbox/ttf/GlyphRenderer$Point;->b:I

    .line 124
    .line 125
    iget v5, v5, Lcom/tom_roush/fontbox/ttf/GlyphRenderer$Point;->b:I

    .line 126
    .line 127
    sub-int/2addr v5, v6

    .line 128
    div-int/lit8 v5, v5, 0x2

    .line 129
    .line 130
    add-int/2addr v5, v6

    .line 131
    invoke-direct {v4, v10, v5, v7, v2}, Lcom/tom_roush/fontbox/ttf/GlyphRenderer$Point;-><init>(IIZZ)V

    .line 132
    .line 133
    .line 134
    invoke-virtual {v8, v2, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 135
    .line 136
    .line 137
    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 138
    .line 139
    .line 140
    :goto_5
    invoke-virtual {v8, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 141
    .line 142
    .line 143
    move-result-object v4

    .line 144
    check-cast v4, Lcom/tom_roush/fontbox/ttf/GlyphRenderer$Point;

    .line 145
    .line 146
    iget v5, v4, Lcom/tom_roush/fontbox/ttf/GlyphRenderer$Point;->a:I

    .line 147
    .line 148
    int-to-float v5, v5

    .line 149
    iget v4, v4, Lcom/tom_roush/fontbox/ttf/GlyphRenderer$Point;->b:I

    .line 150
    .line 151
    int-to-float v4, v4

    .line 152
    invoke-virtual {p0, v5, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 153
    .line 154
    .line 155
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 156
    .line 157
    .line 158
    move-result v4

    .line 159
    move v5, v7

    .line 160
    :goto_6
    if-ge v5, v4, :cond_a

    .line 161
    .line 162
    invoke-virtual {v8, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 163
    .line 164
    .line 165
    move-result-object v6

    .line 166
    check-cast v6, Lcom/tom_roush/fontbox/ttf/GlyphRenderer$Point;

    .line 167
    .line 168
    iget-boolean v9, v6, Lcom/tom_roush/fontbox/ttf/GlyphRenderer$Point;->c:Z

    .line 169
    .line 170
    iget v10, v6, Lcom/tom_roush/fontbox/ttf/GlyphRenderer$Point;->b:I

    .line 171
    .line 172
    iget v6, v6, Lcom/tom_roush/fontbox/ttf/GlyphRenderer$Point;->a:I

    .line 173
    .line 174
    if-eqz v9, :cond_8

    .line 175
    .line 176
    int-to-float v6, v6

    .line 177
    int-to-float v9, v10

    .line 178
    invoke-virtual {p0, v6, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 179
    .line 180
    .line 181
    goto :goto_7

    .line 182
    :cond_8
    add-int/lit8 v9, v5, 0x1

    .line 183
    .line 184
    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 185
    .line 186
    .line 187
    move-result-object v11

    .line 188
    check-cast v11, Lcom/tom_roush/fontbox/ttf/GlyphRenderer$Point;

    .line 189
    .line 190
    iget-boolean v11, v11, Lcom/tom_roush/fontbox/ttf/GlyphRenderer$Point;->c:Z

    .line 191
    .line 192
    if-eqz v11, :cond_9

    .line 193
    .line 194
    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 195
    .line 196
    .line 197
    move-result-object v5

    .line 198
    check-cast v5, Lcom/tom_roush/fontbox/ttf/GlyphRenderer$Point;

    .line 199
    .line 200
    int-to-float v6, v6

    .line 201
    int-to-float v10, v10

    .line 202
    iget v11, v5, Lcom/tom_roush/fontbox/ttf/GlyphRenderer$Point;->a:I

    .line 203
    .line 204
    int-to-float v11, v11

    .line 205
    iget v5, v5, Lcom/tom_roush/fontbox/ttf/GlyphRenderer$Point;->b:I

    .line 206
    .line 207
    int-to-float v5, v5

    .line 208
    invoke-virtual {p0, v6, v10, v11, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 209
    .line 210
    .line 211
    move v5, v9

    .line 212
    goto :goto_7

    .line 213
    :cond_9
    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 214
    .line 215
    .line 216
    move-result-object v9

    .line 217
    check-cast v9, Lcom/tom_roush/fontbox/ttf/GlyphRenderer$Point;

    .line 218
    .line 219
    iget v11, v9, Lcom/tom_roush/fontbox/ttf/GlyphRenderer$Point;->a:I

    .line 220
    .line 221
    sub-int/2addr v11, v6

    .line 222
    div-int/lit8 v11, v11, 0x2

    .line 223
    .line 224
    add-int/2addr v11, v6

    .line 225
    iget v9, v9, Lcom/tom_roush/fontbox/ttf/GlyphRenderer$Point;->b:I

    .line 226
    .line 227
    sub-int/2addr v9, v10

    .line 228
    div-int/lit8 v9, v9, 0x2

    .line 229
    .line 230
    add-int/2addr v9, v10

    .line 231
    int-to-float v6, v6

    .line 232
    int-to-float v10, v10

    .line 233
    int-to-float v11, v11

    .line 234
    int-to-float v9, v9

    .line 235
    invoke-virtual {p0, v6, v10, v11, v9}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 236
    .line 237
    .line 238
    :goto_7
    add-int/2addr v5, v7

    .line 239
    goto :goto_6

    .line 240
    :cond_a
    invoke-virtual {p0}, Landroid/graphics/Path;->close()V

    .line 241
    .line 242
    .line 243
    add-int/lit8 v4, v3, 0x1

    .line 244
    .line 245
    :cond_b
    add-int/lit8 v3, v3, 0x1

    .line 246
    .line 247
    goto/16 :goto_3

    .line 248
    .line 249
    :cond_c
    return-object p0
.end method
