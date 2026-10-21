.class public Lcom/tom_roush/fontbox/ttf/GlyfSimpleDescript;
.super Lcom/tom_roush/fontbox/ttf/GlyfDescript;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final b:[I

.field public final c:[B

.field public final d:[S

.field public final e:[S

.field public final f:I


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 206
    invoke-direct {p0, v0}, Lcom/tom_roush/fontbox/ttf/GlyfDescript;-><init>(S)V

    .line 207
    iput v0, p0, Lcom/tom_roush/fontbox/ttf/GlyfSimpleDescript;->f:I

    return-void
.end method

.method public constructor <init>(SLcom/tom_roush/fontbox/ttf/TTFDataStream;S)V
    .locals 8

    .line 1
    invoke-direct {p0, p1}, Lcom/tom_roush/fontbox/ttf/GlyfDescript;-><init>(S)V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    if-nez p1, :cond_0

    .line 6
    .line 7
    iput v0, p0, Lcom/tom_roush/fontbox/ttf/GlyfSimpleDescript;->f:I

    .line 8
    .line 9
    return-void

    .line 10
    :cond_0
    invoke-virtual {p2, p1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->x(I)[I

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    iput-object v1, p0, Lcom/tom_roush/fontbox/ttf/GlyfSimpleDescript;->b:[I

    .line 15
    .line 16
    add-int/lit8 v2, p1, -0x1

    .line 17
    .line 18
    aget v1, v1, v2

    .line 19
    .line 20
    const/4 v2, 0x1

    .line 21
    if-ne p1, v2, :cond_1

    .line 22
    .line 23
    const p1, 0xffff

    .line 24
    .line 25
    .line 26
    if-ne v1, p1, :cond_1

    .line 27
    .line 28
    iput v0, p0, Lcom/tom_roush/fontbox/ttf/GlyfSimpleDescript;->f:I

    .line 29
    .line 30
    return-void

    .line 31
    :cond_1
    add-int/2addr v1, v2

    .line 32
    iput v1, p0, Lcom/tom_roush/fontbox/ttf/GlyfSimpleDescript;->f:I

    .line 33
    .line 34
    new-array p1, v1, [B

    .line 35
    .line 36
    iput-object p1, p0, Lcom/tom_roush/fontbox/ttf/GlyfSimpleDescript;->c:[B

    .line 37
    .line 38
    new-array v3, v1, [S

    .line 39
    .line 40
    iput-object v3, p0, Lcom/tom_roush/fontbox/ttf/GlyfSimpleDescript;->d:[S

    .line 41
    .line 42
    new-array v3, v1, [S

    .line 43
    .line 44
    iput-object v3, p0, Lcom/tom_roush/fontbox/ttf/GlyfSimpleDescript;->e:[S

    .line 45
    .line 46
    invoke-virtual {p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 47
    .line 48
    .line 49
    move-result v3

    .line 50
    invoke-virtual {p2, v3}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->u(I)[I

    .line 51
    .line 52
    .line 53
    move v3, v0

    .line 54
    :goto_0
    if-ge v3, v1, :cond_5

    .line 55
    .line 56
    invoke-virtual {p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->t()I

    .line 57
    .line 58
    .line 59
    move-result v4

    .line 60
    int-to-byte v4, v4

    .line 61
    aput-byte v4, p1, v3

    .line 62
    .line 63
    and-int/lit8 v4, v4, 0x8

    .line 64
    .line 65
    if-eqz v4, :cond_4

    .line 66
    .line 67
    invoke-virtual {p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->t()I

    .line 68
    .line 69
    .line 70
    move-result v4

    .line 71
    move v5, v2

    .line 72
    :goto_1
    if-gt v5, v4, :cond_3

    .line 73
    .line 74
    add-int v6, v3, v5

    .line 75
    .line 76
    if-lt v6, v1, :cond_2

    .line 77
    .line 78
    new-instance p1, Ljava/lang/StringBuilder;

    .line 79
    .line 80
    const-string v1, "repeat count ("

    .line 81
    .line 82
    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 86
    .line 87
    .line 88
    const-string v1, ") higher than remaining space"

    .line 89
    .line 90
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 91
    .line 92
    .line 93
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object p1

    .line 97
    const-string v1, "PdfBox-Android"

    .line 98
    .line 99
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    .line 101
    .line 102
    goto :goto_2

    .line 103
    :cond_2
    aget-byte v7, p1, v3

    .line 104
    .line 105
    aput-byte v7, p1, v6

    .line 106
    .line 107
    add-int/lit8 v5, v5, 0x1

    .line 108
    .line 109
    goto :goto_1

    .line 110
    :cond_3
    add-int/2addr v3, v4

    .line 111
    :cond_4
    add-int/2addr v3, v2

    .line 112
    goto :goto_0

    .line 113
    :cond_5
    :goto_2
    iget p1, p0, Lcom/tom_roush/fontbox/ttf/GlyfSimpleDescript;->f:I

    .line 114
    .line 115
    iget-object v1, p0, Lcom/tom_roush/fontbox/ttf/GlyfSimpleDescript;->c:[B

    .line 116
    .line 117
    move v2, v0

    .line 118
    :goto_3
    if-ge v2, p1, :cond_9

    .line 119
    .line 120
    aget-byte v3, v1, v2

    .line 121
    .line 122
    and-int/lit8 v4, v3, 0x10

    .line 123
    .line 124
    if-eqz v4, :cond_6

    .line 125
    .line 126
    and-int/lit8 v3, v3, 0x2

    .line 127
    .line 128
    if-eqz v3, :cond_8

    .line 129
    .line 130
    invoke-virtual {p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->t()I

    .line 131
    .line 132
    .line 133
    move-result v3

    .line 134
    int-to-short v3, v3

    .line 135
    :goto_4
    add-int/2addr p3, v3

    .line 136
    :goto_5
    int-to-short p3, p3

    .line 137
    goto :goto_6

    .line 138
    :cond_6
    and-int/lit8 v3, v3, 0x2

    .line 139
    .line 140
    if-eqz v3, :cond_7

    .line 141
    .line 142
    invoke-virtual {p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->t()I

    .line 143
    .line 144
    .line 145
    move-result v3

    .line 146
    int-to-short v3, v3

    .line 147
    sub-int/2addr p3, v3

    .line 148
    goto :goto_5

    .line 149
    :cond_7
    invoke-virtual {p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->p()S

    .line 150
    .line 151
    .line 152
    move-result v3

    .line 153
    goto :goto_4

    .line 154
    :cond_8
    :goto_6
    iget-object v3, p0, Lcom/tom_roush/fontbox/ttf/GlyfSimpleDescript;->d:[S

    .line 155
    .line 156
    aput-short p3, v3, v2

    .line 157
    .line 158
    add-int/lit8 v2, v2, 0x1

    .line 159
    .line 160
    goto :goto_3

    .line 161
    :cond_9
    move p3, v0

    .line 162
    :goto_7
    if-ge v0, p1, :cond_d

    .line 163
    .line 164
    aget-byte v2, v1, v0

    .line 165
    .line 166
    and-int/lit8 v3, v2, 0x20

    .line 167
    .line 168
    if-eqz v3, :cond_a

    .line 169
    .line 170
    and-int/lit8 v2, v2, 0x4

    .line 171
    .line 172
    if-eqz v2, :cond_c

    .line 173
    .line 174
    invoke-virtual {p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->t()I

    .line 175
    .line 176
    .line 177
    move-result v2

    .line 178
    int-to-short v2, v2

    .line 179
    :goto_8
    add-int/2addr p3, v2

    .line 180
    :goto_9
    int-to-short p3, p3

    .line 181
    goto :goto_a

    .line 182
    :cond_a
    and-int/lit8 v2, v2, 0x4

    .line 183
    .line 184
    if-eqz v2, :cond_b

    .line 185
    .line 186
    invoke-virtual {p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->t()I

    .line 187
    .line 188
    .line 189
    move-result v2

    .line 190
    int-to-short v2, v2

    .line 191
    sub-int/2addr p3, v2

    .line 192
    goto :goto_9

    .line 193
    :cond_b
    invoke-virtual {p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->p()S

    .line 194
    .line 195
    .line 196
    move-result v2

    .line 197
    goto :goto_8

    .line 198
    :cond_c
    :goto_a
    iget-object v2, p0, Lcom/tom_roush/fontbox/ttf/GlyfSimpleDescript;->e:[S

    .line 199
    .line 200
    aput-short p3, v2, v0

    .line 201
    .line 202
    add-int/lit8 v0, v0, 0x1

    .line 203
    .line 204
    goto :goto_7

    .line 205
    :cond_d
    return-void
.end method


# virtual methods
.method public final b()I
    .locals 0

    .line 1
    iget p0, p0, Lcom/tom_roush/fontbox/ttf/GlyfSimpleDescript;->f:I

    .line 2
    .line 3
    return p0
.end method

.method public final d(I)S
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/GlyfSimpleDescript;->d:[S

    .line 2
    .line 3
    aget-short p0, p0, p1

    .line 4
    .line 5
    return p0
.end method

.method public final e()Z
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public final f(I)S
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/GlyfSimpleDescript;->e:[S

    .line 2
    .line 3
    aget-short p0, p0, p1

    .line 4
    .line 5
    return p0
.end method

.method public final g(I)I
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/GlyfSimpleDescript;->b:[I

    .line 2
    .line 3
    aget p0, p0, p1

    .line 4
    .line 5
    return p0
.end method

.method public final h(I)B
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/GlyfSimpleDescript;->c:[B

    .line 2
    .line 3
    aget-byte p0, p0, p1

    .line 4
    .line 5
    return p0
.end method
