.class public final Ld61;
.super Ljava/lang/Object;

# interfaces
.implements Las0;


# instance fields
.field public final c:[B

.field public final j:Lb61;

.field public final k:Ljava/math/BigInteger;


# direct methods
.method public constructor <init>(Lb61;Ljava/math/BigInteger;[B)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ld61;->j:Lb61;

    .line 5
    .line 6
    iput-object p2, p0, Ld61;->k:Ljava/math/BigInteger;

    .line 7
    .line 8
    iput-object p3, p0, Ld61;->c:[B

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;)Z
    .locals 11

    .line 1
    instance-of v0, p1, Lc61;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    iget-object v2, p0, Ld61;->c:[B

    .line 5
    .line 6
    if-eqz v0, :cond_8

    .line 7
    .line 8
    check-cast p1, Lc61;

    .line 9
    .line 10
    const/4 v0, 0x1

    .line 11
    iget-object v3, p0, Ld61;->k:Ljava/math/BigInteger;

    .line 12
    .line 13
    if-eqz v3, :cond_0

    .line 14
    .line 15
    iget-object p1, p1, Lc61;->c:Lgg;

    .line 16
    .line 17
    iget-object p1, p1, Lgg;->j:Luw0;

    .line 18
    .line 19
    iget-object v2, p1, Luw0;->m:Lb61;

    .line 20
    .line 21
    iget-object p1, p1, Luw0;->k:Ln;

    .line 22
    .line 23
    iget-object p0, p0, Ld61;->j:Lb61;

    .line 24
    .line 25
    invoke-virtual {v2, p0}, Lb61;->equals(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    move-result p0

    .line 29
    if-eqz p0, :cond_9

    .line 30
    .line 31
    iget-object p0, p1, Ln;->c:[B

    .line 32
    .line 33
    iget v2, p1, Ln;->j:I

    .line 34
    .line 35
    invoke-static {v2, p0}, Ln;->s(I[B)I

    .line 36
    .line 37
    .line 38
    move-result p0

    .line 39
    invoke-virtual {v3}, Ljava/math/BigInteger;->intValue()I

    .line 40
    .line 41
    .line 42
    move-result v2

    .line 43
    if-ne p0, v2, :cond_9

    .line 44
    .line 45
    new-instance p0, Ljava/math/BigInteger;

    .line 46
    .line 47
    iget-object p1, p1, Ln;->c:[B

    .line 48
    .line 49
    invoke-direct {p0, p1}, Ljava/math/BigInteger;-><init>([B)V

    .line 50
    .line 51
    .line 52
    invoke-virtual {p0, v3}, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z

    .line 53
    .line 54
    .line 55
    move-result p0

    .line 56
    if-eqz p0, :cond_9

    .line 57
    .line 58
    return v0

    .line 59
    :cond_0
    if-eqz v2, :cond_9

    .line 60
    .line 61
    sget-object p0, Lav;->l:Lr;

    .line 62
    .line 63
    iget-object v3, p1, Lc61;->j:Lbv;

    .line 64
    .line 65
    if-eqz v3, :cond_1

    .line 66
    .line 67
    iget-object v3, v3, Lbv;->c:Ljava/util/Hashtable;

    .line 68
    .line 69
    invoke-virtual {v3, p0}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object p0

    .line 73
    check-cast p0, Lav;

    .line 74
    .line 75
    goto :goto_0

    .line 76
    :cond_1
    const/4 p0, 0x0

    .line 77
    :goto_0
    if-nez p0, :cond_7

    .line 78
    .line 79
    iget-object p0, p1, Lc61;->c:Lgg;

    .line 80
    .line 81
    iget-object p0, p0, Lgg;->j:Luw0;

    .line 82
    .line 83
    iget-object p0, p0, Luw0;->q:Lev0;

    .line 84
    .line 85
    new-instance p1, Lg90;

    .line 86
    .line 87
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 88
    .line 89
    .line 90
    const/4 v3, 0x4

    .line 91
    new-array v4, v3, [B

    .line 92
    .line 93
    iput-object v4, p1, Lg90;->a:[B

    .line 94
    .line 95
    iput v1, p1, Lg90;->b:I

    .line 96
    .line 97
    const/16 v4, 0x50

    .line 98
    .line 99
    new-array v4, v4, [I

    .line 100
    .line 101
    iput-object v4, p1, Lg90;->i:[I

    .line 102
    .line 103
    invoke-virtual {p1}, Lg90;->c()V

    .line 104
    .line 105
    .line 106
    const/16 v4, 0x14

    .line 107
    .line 108
    new-array v4, v4, [B

    .line 109
    .line 110
    :try_start_0
    invoke-virtual {p0}, Lo;->h()[B

    .line 111
    .line 112
    .line 113
    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 114
    array-length v5, p0

    .line 115
    move v6, v1

    .line 116
    :goto_1
    iget v7, p1, Lg90;->b:I

    .line 117
    .line 118
    if-eqz v7, :cond_2

    .line 119
    .line 120
    if-lez v5, :cond_2

    .line 121
    .line 122
    aget-byte v7, p0, v6

    .line 123
    .line 124
    invoke-virtual {p1, v7}, Lg90;->d(B)V

    .line 125
    .line 126
    .line 127
    add-int/lit8 v6, v6, 0x1

    .line 128
    .line 129
    add-int/lit8 v5, v5, -0x1

    .line 130
    .line 131
    goto :goto_1

    .line 132
    :cond_2
    :goto_2
    if-le v5, v3, :cond_3

    .line 133
    .line 134
    invoke-virtual {p1, v6, p0}, Lg90;->b(I[B)V

    .line 135
    .line 136
    .line 137
    add-int/lit8 v6, v6, 0x4

    .line 138
    .line 139
    add-int/lit8 v5, v5, -0x4

    .line 140
    .line 141
    iget-wide v7, p1, Lg90;->c:J

    .line 142
    .line 143
    const-wide/16 v9, 0x4

    .line 144
    .line 145
    add-long/2addr v7, v9

    .line 146
    iput-wide v7, p1, Lg90;->c:J

    .line 147
    .line 148
    goto :goto_2

    .line 149
    :cond_3
    :goto_3
    if-lez v5, :cond_4

    .line 150
    .line 151
    aget-byte v7, p0, v6

    .line 152
    .line 153
    invoke-virtual {p1, v7}, Lg90;->d(B)V

    .line 154
    .line 155
    .line 156
    add-int/2addr v6, v0

    .line 157
    add-int/lit8 v5, v5, -0x1

    .line 158
    .line 159
    goto :goto_3

    .line 160
    :cond_4
    iget-wide v5, p1, Lg90;->c:J

    .line 161
    .line 162
    const/4 p0, 0x3

    .line 163
    shl-long/2addr v5, p0

    .line 164
    const/16 p0, -0x80

    .line 165
    .line 166
    invoke-virtual {p1, p0}, Lg90;->d(B)V

    .line 167
    .line 168
    .line 169
    :goto_4
    iget p0, p1, Lg90;->b:I

    .line 170
    .line 171
    if-eqz p0, :cond_5

    .line 172
    .line 173
    invoke-virtual {p1, v1}, Lg90;->d(B)V

    .line 174
    .line 175
    .line 176
    goto :goto_4

    .line 177
    :cond_5
    iget p0, p1, Lg90;->j:I

    .line 178
    .line 179
    const/16 v0, 0xe

    .line 180
    .line 181
    if-le p0, v0, :cond_6

    .line 182
    .line 183
    invoke-virtual {p1}, Lg90;->a()V

    .line 184
    .line 185
    .line 186
    :cond_6
    iget-object p0, p1, Lg90;->i:[I

    .line 187
    .line 188
    const/16 v7, 0x20

    .line 189
    .line 190
    ushr-long v7, v5, v7

    .line 191
    .line 192
    long-to-int v7, v7

    .line 193
    aput v7, p0, v0

    .line 194
    .line 195
    const/16 v0, 0xf

    .line 196
    .line 197
    long-to-int v5, v5

    .line 198
    aput v5, p0, v0

    .line 199
    .line 200
    invoke-virtual {p1}, Lg90;->a()V

    .line 201
    .line 202
    .line 203
    iget p0, p1, Lg90;->d:I

    .line 204
    .line 205
    invoke-static {v4, p0, v1}, Lra2;->a([BII)V

    .line 206
    .line 207
    .line 208
    iget p0, p1, Lg90;->e:I

    .line 209
    .line 210
    invoke-static {v4, p0, v3}, Lra2;->a([BII)V

    .line 211
    .line 212
    .line 213
    iget p0, p1, Lg90;->f:I

    .line 214
    .line 215
    const/16 v0, 0x8

    .line 216
    .line 217
    invoke-static {v4, p0, v0}, Lra2;->a([BII)V

    .line 218
    .line 219
    .line 220
    iget p0, p1, Lg90;->g:I

    .line 221
    .line 222
    const/16 v0, 0xc

    .line 223
    .line 224
    invoke-static {v4, p0, v0}, Lra2;->a([BII)V

    .line 225
    .line 226
    .line 227
    iget p0, p1, Lg90;->h:I

    .line 228
    .line 229
    const/16 v0, 0x10

    .line 230
    .line 231
    invoke-static {v4, p0, v0}, Lra2;->a([BII)V

    .line 232
    .line 233
    .line 234
    invoke-virtual {p1}, Lg90;->c()V

    .line 235
    .line 236
    .line 237
    goto :goto_5

    .line 238
    :catch_0
    new-array v4, v1, [B

    .line 239
    .line 240
    :goto_5
    invoke-static {v2, v4}, Ljava/util/Arrays;->equals([B[B)Z

    .line 241
    .line 242
    .line 243
    move-result p0

    .line 244
    return p0

    .line 245
    :cond_7
    :try_start_1
    iget-object p0, p0, Lav;->k:Ls;

    .line 246
    .line 247
    iget-object p0, p0, Ls;->c:[B

    .line 248
    .line 249
    invoke-static {p0}, Lv;->n([B)Lv;

    .line 250
    .line 251
    .line 252
    move-result-object p0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 253
    invoke-static {p0}, Ls;->r(Ljava/lang/Object;)Ls;

    .line 254
    .line 255
    .line 256
    move-result-object p0

    .line 257
    iget-object p0, p0, Ls;->c:[B

    .line 258
    .line 259
    invoke-static {v2, p0}, Ljava/util/Arrays;->equals([B[B)Z

    .line 260
    .line 261
    .line 262
    move-result p0

    .line 263
    return p0

    .line 264
    :catch_1
    move-exception p0

    .line 265
    const-string p1, "can\'t convert extension: "

    .line 266
    .line 267
    invoke-static {p0, p1}, Lyf0;->o(Ljava/lang/Object;Ljava/lang/String;)V

    .line 268
    .line 269
    .line 270
    return v1

    .line 271
    :cond_8
    instance-of p0, p1, [B

    .line 272
    .line 273
    if-eqz p0, :cond_9

    .line 274
    .line 275
    check-cast p1, [B

    .line 276
    .line 277
    invoke-static {v2, p1}, Ljava/util/Arrays;->equals([B[B)Z

    .line 278
    .line 279
    .line 280
    move-result p0

    .line 281
    return p0

    .line 282
    :cond_9
    return v1
.end method

.method public final clone()Ljava/lang/Object;
    .locals 3

    .line 1
    new-instance v0, Ld61;

    .line 2
    .line 3
    iget-object v1, p0, Ld61;->k:Ljava/math/BigInteger;

    .line 4
    .line 5
    iget-object v2, p0, Ld61;->c:[B

    .line 6
    .line 7
    iget-object p0, p0, Ld61;->j:Lb61;

    .line 8
    .line 9
    invoke-direct {v0, p0, v1, v2}, Ld61;-><init>(Lb61;Ljava/math/BigInteger;[B)V

    .line 10
    .line 11
    .line 12
    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    .line 1
    instance-of v0, p1, Ld61;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    goto :goto_2

    .line 7
    :cond_0
    check-cast p1, Ld61;

    .line 8
    .line 9
    iget-object v0, p0, Ld61;->c:[B

    .line 10
    .line 11
    iget-object v2, p1, Ld61;->c:[B

    .line 12
    .line 13
    invoke-static {v0, v2}, Ljava/util/Arrays;->equals([B[B)Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-eqz v0, :cond_5

    .line 18
    .line 19
    iget-object v0, p1, Ld61;->k:Ljava/math/BigInteger;

    .line 20
    .line 21
    const/4 v2, 0x1

    .line 22
    iget-object v3, p0, Ld61;->k:Ljava/math/BigInteger;

    .line 23
    .line 24
    if-eqz v3, :cond_1

    .line 25
    .line 26
    invoke-virtual {v3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result v0

    .line 30
    goto :goto_0

    .line 31
    :cond_1
    if-nez v0, :cond_2

    .line 32
    .line 33
    move v0, v2

    .line 34
    goto :goto_0

    .line 35
    :cond_2
    move v0, v1

    .line 36
    :goto_0
    if-eqz v0, :cond_5

    .line 37
    .line 38
    iget-object p1, p1, Ld61;->j:Lb61;

    .line 39
    .line 40
    iget-object p0, p0, Ld61;->j:Lb61;

    .line 41
    .line 42
    if-eqz p0, :cond_3

    .line 43
    .line 44
    invoke-virtual {p0, p1}, Lb61;->equals(Ljava/lang/Object;)Z

    .line 45
    .line 46
    .line 47
    move-result p0

    .line 48
    goto :goto_1

    .line 49
    :cond_3
    if-nez p1, :cond_4

    .line 50
    .line 51
    move p0, v2

    .line 52
    goto :goto_1

    .line 53
    :cond_4
    move p0, v1

    .line 54
    :goto_1
    if-eqz p0, :cond_5

    .line 55
    .line 56
    return v2

    .line 57
    :cond_5
    :goto_2
    return v1
.end method

.method public final hashCode()I
    .locals 2

    .line 1
    iget-object v0, p0, Ld61;->c:[B

    .line 2
    .line 3
    invoke-static {v0}, Low1;->b([B)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    iget-object v1, p0, Ld61;->k:Ljava/math/BigInteger;

    .line 8
    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    invoke-virtual {v1}, Ljava/math/BigInteger;->hashCode()I

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    xor-int/2addr v0, v1

    .line 16
    :cond_0
    iget-object p0, p0, Ld61;->j:Lb61;

    .line 17
    .line 18
    if-eqz p0, :cond_1

    .line 19
    .line 20
    invoke-virtual {p0}, Lb61;->hashCode()I

    .line 21
    .line 22
    .line 23
    move-result p0

    .line 24
    xor-int/2addr p0, v0

    .line 25
    return p0

    .line 26
    :cond_1
    return v0
.end method
