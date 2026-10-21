.class Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:[Landroid/graphics/PointF;

.field public final b:[[F


# direct methods
.method public constructor <init>([Landroid/graphics/PointF;[[F)V
    .locals 9

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, [Landroid/graphics/PointF;->clone()Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    check-cast v0, [Landroid/graphics/PointF;

    .line 9
    .line 10
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;->a:[Landroid/graphics/PointF;

    .line 11
    .line 12
    invoke-virtual {p2}, [[F->clone()Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object p2

    .line 16
    check-cast p2, [[F

    .line 17
    .line 18
    iput-object p2, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;->b:[[F

    .line 19
    .line 20
    const/4 p2, 0x0

    .line 21
    aget-object v0, p1, p2

    .line 22
    .line 23
    const/4 v1, 0x1

    .line 24
    aget-object v2, p1, v1

    .line 25
    .line 26
    const/4 v3, 0x2

    .line 27
    aget-object v4, p1, v3

    .line 28
    .line 29
    iget v5, v4, Landroid/graphics/PointF;->x:F

    .line 30
    .line 31
    iget v6, v2, Landroid/graphics/PointF;->x:F

    .line 32
    .line 33
    sub-float v6, v5, v6

    .line 34
    .line 35
    iget v4, v4, Landroid/graphics/PointF;->y:F

    .line 36
    .line 37
    iget v7, v0, Landroid/graphics/PointF;->y:F

    .line 38
    .line 39
    sub-float v7, v4, v7

    .line 40
    .line 41
    mul-float/2addr v7, v6

    .line 42
    iget v0, v0, Landroid/graphics/PointF;->x:F

    .line 43
    .line 44
    sub-float/2addr v5, v0

    .line 45
    iget v0, v2, Landroid/graphics/PointF;->y:F

    .line 46
    .line 47
    sub-float/2addr v4, v0

    .line 48
    mul-float/2addr v4, v5

    .line 49
    sub-float/2addr v7, v4

    .line 50
    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    .line 51
    .line 52
    .line 53
    new-instance v0, Ljava/util/HashSet;

    .line 54
    .line 55
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 56
    .line 57
    .line 58
    array-length v2, p1

    .line 59
    move v4, p2

    .line 60
    :goto_0
    if-ge v4, v2, :cond_0

    .line 61
    .line 62
    aget-object v5, p1, v4

    .line 63
    .line 64
    new-instance v6, Landroid/graphics/Point;

    .line 65
    .line 66
    iget v7, v5, Landroid/graphics/PointF;->x:F

    .line 67
    .line 68
    const/high16 v8, 0x447a0000    # 1000.0f

    .line 69
    .line 70
    mul-float/2addr v7, v8

    .line 71
    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    .line 72
    .line 73
    .line 74
    move-result v7

    .line 75
    iget v5, v5, Landroid/graphics/PointF;->y:F

    .line 76
    .line 77
    mul-float/2addr v5, v8

    .line 78
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    .line 79
    .line 80
    .line 81
    move-result v5

    .line 82
    invoke-direct {v6, v7, v5}, Landroid/graphics/Point;-><init>(II)V

    .line 83
    .line 84
    .line 85
    invoke-virtual {v0, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 86
    .line 87
    .line 88
    add-int/lit8 v4, v4, 0x1

    .line 89
    .line 90
    goto :goto_0

    .line 91
    :cond_0
    invoke-virtual {v0}, Ljava/util/HashSet;->size()I

    .line 92
    .line 93
    .line 94
    move-result v0

    .line 95
    if-ne v0, v3, :cond_2

    .line 96
    .line 97
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;->a:[Landroid/graphics/PointF;

    .line 98
    .line 99
    aget-object v2, v0, v1

    .line 100
    .line 101
    aget-object v0, v0, v3

    .line 102
    .line 103
    invoke-static {v2, v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;->b(Landroid/graphics/PointF;Landroid/graphics/PointF;)Z

    .line 104
    .line 105
    .line 106
    move-result v0

    .line 107
    if-eqz v0, :cond_1

    .line 108
    .line 109
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;->a:[Landroid/graphics/PointF;

    .line 110
    .line 111
    aget-object v2, v0, p2

    .line 112
    .line 113
    aget-object v0, v0, v3

    .line 114
    .line 115
    invoke-static {v2, v0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;->b(Landroid/graphics/PointF;Landroid/graphics/PointF;)Z

    .line 116
    .line 117
    .line 118
    move-result v0

    .line 119
    if-nez v0, :cond_1

    .line 120
    .line 121
    new-instance v0, Landroid/graphics/Point;

    .line 122
    .line 123
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;->a:[Landroid/graphics/PointF;

    .line 124
    .line 125
    aget-object v2, v2, p2

    .line 126
    .line 127
    iget v2, v2, Landroid/graphics/PointF;->x:F

    .line 128
    .line 129
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    .line 130
    .line 131
    .line 132
    move-result v2

    .line 133
    iget-object v4, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;->a:[Landroid/graphics/PointF;

    .line 134
    .line 135
    aget-object v4, v4, p2

    .line 136
    .line 137
    iget v4, v4, Landroid/graphics/PointF;->y:F

    .line 138
    .line 139
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    .line 140
    .line 141
    .line 142
    move-result v4

    .line 143
    invoke-direct {v0, v2, v4}, Landroid/graphics/Point;-><init>(II)V

    .line 144
    .line 145
    .line 146
    new-instance v2, Landroid/graphics/Point;

    .line 147
    .line 148
    iget-object v4, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;->a:[Landroid/graphics/PointF;

    .line 149
    .line 150
    aget-object v4, v4, v3

    .line 151
    .line 152
    iget v4, v4, Landroid/graphics/PointF;->x:F

    .line 153
    .line 154
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    .line 155
    .line 156
    .line 157
    move-result v4

    .line 158
    iget-object v5, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;->a:[Landroid/graphics/PointF;

    .line 159
    .line 160
    aget-object v5, v5, v3

    .line 161
    .line 162
    iget v5, v5, Landroid/graphics/PointF;->y:F

    .line 163
    .line 164
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    .line 165
    .line 166
    .line 167
    move-result v5

    .line 168
    invoke-direct {v2, v4, v5}, Landroid/graphics/Point;-><init>(II)V

    .line 169
    .line 170
    .line 171
    new-instance v4, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Line;

    .line 172
    .line 173
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;->b:[[F

    .line 174
    .line 175
    aget-object v5, p0, p2

    .line 176
    .line 177
    aget-object p0, p0, v3

    .line 178
    .line 179
    invoke-direct {v4, v0, v2, v5, p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Line;-><init>(Landroid/graphics/Point;Landroid/graphics/Point;[F[F)V

    .line 180
    .line 181
    .line 182
    goto :goto_1

    .line 183
    :cond_1
    new-instance v0, Landroid/graphics/Point;

    .line 184
    .line 185
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;->a:[Landroid/graphics/PointF;

    .line 186
    .line 187
    aget-object v2, v2, v1

    .line 188
    .line 189
    iget v2, v2, Landroid/graphics/PointF;->x:F

    .line 190
    .line 191
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    .line 192
    .line 193
    .line 194
    move-result v2

    .line 195
    iget-object v4, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;->a:[Landroid/graphics/PointF;

    .line 196
    .line 197
    aget-object v4, v4, v1

    .line 198
    .line 199
    iget v4, v4, Landroid/graphics/PointF;->y:F

    .line 200
    .line 201
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    .line 202
    .line 203
    .line 204
    move-result v4

    .line 205
    invoke-direct {v0, v2, v4}, Landroid/graphics/Point;-><init>(II)V

    .line 206
    .line 207
    .line 208
    new-instance v2, Landroid/graphics/Point;

    .line 209
    .line 210
    iget-object v4, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;->a:[Landroid/graphics/PointF;

    .line 211
    .line 212
    aget-object v4, v4, v3

    .line 213
    .line 214
    iget v4, v4, Landroid/graphics/PointF;->x:F

    .line 215
    .line 216
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    .line 217
    .line 218
    .line 219
    move-result v4

    .line 220
    iget-object v5, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;->a:[Landroid/graphics/PointF;

    .line 221
    .line 222
    aget-object v5, v5, v3

    .line 223
    .line 224
    iget v5, v5, Landroid/graphics/PointF;->y:F

    .line 225
    .line 226
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    .line 227
    .line 228
    .line 229
    move-result v5

    .line 230
    invoke-direct {v2, v4, v5}, Landroid/graphics/Point;-><init>(II)V

    .line 231
    .line 232
    .line 233
    new-instance v4, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Line;

    .line 234
    .line 235
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;->b:[[F

    .line 236
    .line 237
    aget-object v5, p0, v1

    .line 238
    .line 239
    aget-object p0, p0, v3

    .line 240
    .line 241
    invoke-direct {v4, v0, v2, v5, p0}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/Line;-><init>(Landroid/graphics/Point;Landroid/graphics/Point;[F[F)V

    .line 242
    .line 243
    .line 244
    :cond_2
    :goto_1
    aget-object p0, p1, p2

    .line 245
    .line 246
    aget-object v0, p1, v1

    .line 247
    .line 248
    aget-object v2, p1, v3

    .line 249
    .line 250
    invoke-static {p0, v0, v2}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;->a(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    .line 251
    .line 252
    .line 253
    aget-object p0, p1, v1

    .line 254
    .line 255
    aget-object v0, p1, v3

    .line 256
    .line 257
    aget-object v2, p1, p2

    .line 258
    .line 259
    invoke-static {p0, v0, v2}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;->a(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    .line 260
    .line 261
    .line 262
    aget-object p0, p1, v3

    .line 263
    .line 264
    aget-object p2, p1, p2

    .line 265
    .line 266
    aget-object p1, p1, v1

    .line 267
    .line 268
    invoke-static {p0, p2, p1}, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;->a(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    .line 269
    .line 270
    .line 271
    return-void
.end method

.method public static a(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)V
    .locals 0

    .line 1
    iget p2, p2, Landroid/graphics/PointF;->y:F

    .line 2
    .line 3
    iget p1, p1, Landroid/graphics/PointF;->y:F

    .line 4
    .line 5
    iget p0, p0, Landroid/graphics/PointF;->x:F

    .line 6
    .line 7
    return-void
.end method

.method public static b(Landroid/graphics/PointF;Landroid/graphics/PointF;)Z
    .locals 4

    .line 1
    iget v0, p0, Landroid/graphics/PointF;->x:F

    .line 2
    .line 3
    iget v1, p1, Landroid/graphics/PointF;->x:F

    .line 4
    .line 5
    sub-float/2addr v0, v1

    .line 6
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    float-to-double v0, v0

    .line 11
    const-wide v2, 0x3f50624dd2f1a9fcL    # 0.001

    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    cmpg-double v0, v0, v2

    .line 17
    .line 18
    if-gez v0, :cond_0

    .line 19
    .line 20
    iget p0, p0, Landroid/graphics/PointF;->y:F

    .line 21
    .line 22
    iget p1, p1, Landroid/graphics/PointF;->y:F

    .line 23
    .line 24
    sub-float/2addr p0, p1

    .line 25
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    .line 26
    .line 27
    .line 28
    move-result p0

    .line 29
    float-to-double p0, p0

    .line 30
    cmpg-double p0, p0, v2

    .line 31
    .line 32
    if-gez p0, :cond_0

    .line 33
    .line 34
    const/4 p0, 0x1

    .line 35
    return p0

    .line 36
    :cond_0
    const/4 p0, 0x0

    .line 37
    return p0
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .locals 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/graphics/shading/ShadedTriangle;->a:[Landroid/graphics/PointF;

    .line 8
    .line 9
    aget-object v1, p0, v1

    .line 10
    .line 11
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 12
    .line 13
    .line 14
    const-string v1, " "

    .line 15
    .line 16
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    const/4 v2, 0x1

    .line 20
    aget-object v2, p0, v2

    .line 21
    .line 22
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    const/4 v1, 0x2

    .line 29
    aget-object p0, p0, v1

    .line 30
    .line 31
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 32
    .line 33
    .line 34
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    return-object p0
.end method
