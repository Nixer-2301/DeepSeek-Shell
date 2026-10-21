.class public final Lzs;
.super Lo;


# instance fields
.field public c:Ln;

.field public j:Lyi0;

.field public k:Lz;

.field public l:Lys;

.field public m:Lz;


# direct methods
.method public static i(Lv;)Lzs;
    .locals 10

    .line 1
    const/4 v0, 0x0

    .line 2
    if-eqz p0, :cond_c

    .line 3
    .line 4
    new-instance v1, Lzs;

    .line 5
    .line 6
    invoke-static {p0}, Ly;->v(Ljava/lang/Object;)Ly;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 11
    .line 12
    .line 13
    const/4 v2, 0x0

    .line 14
    invoke-virtual {p0, v2}, Ly;->w(I)Lh;

    .line 15
    .line 16
    .line 17
    move-result-object v3

    .line 18
    check-cast v3, Ln;

    .line 19
    .line 20
    iput-object v3, v1, Lzs;->c:Ln;

    .line 21
    .line 22
    const/4 v3, 0x1

    .line 23
    invoke-virtual {p0, v3}, Ly;->w(I)Lh;

    .line 24
    .line 25
    .line 26
    move-result-object v4

    .line 27
    instance-of v5, v4, Lc0;

    .line 28
    .line 29
    sget-object v6, Lz;->k:Lc;

    .line 30
    .line 31
    const/4 v7, 0x2

    .line 32
    if-eqz v5, :cond_6

    .line 33
    .line 34
    check-cast v4, Lc0;

    .line 35
    .line 36
    sget-object v5, Ly;->j:Lc;

    .line 37
    .line 38
    invoke-virtual {v5, v4, v2}, Le0;->g(Lc0;Z)Lv;

    .line 39
    .line 40
    .line 41
    move-result-object v4

    .line 42
    check-cast v4, Ly;

    .line 43
    .line 44
    if-eqz v4, :cond_4

    .line 45
    .line 46
    new-instance v5, Lyi0;

    .line 47
    .line 48
    invoke-static {v4}, Ly;->v(Ljava/lang/Object;)Ly;

    .line 49
    .line 50
    .line 51
    move-result-object v4

    .line 52
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 53
    .line 54
    .line 55
    invoke-virtual {v4}, Ly;->size()I

    .line 56
    .line 57
    .line 58
    move-result v8

    .line 59
    if-eqz v8, :cond_5

    .line 60
    .line 61
    if-eq v8, v3, :cond_1

    .line 62
    .line 63
    if-ne v8, v7, :cond_0

    .line 64
    .line 65
    invoke-virtual {v4, v2}, Ly;->w(I)Lh;

    .line 66
    .line 67
    .line 68
    move-result-object v8

    .line 69
    check-cast v8, Lc0;

    .line 70
    .line 71
    invoke-virtual {v6, v8, v2}, Le0;->g(Lc0;Z)Lv;

    .line 72
    .line 73
    .line 74
    move-result-object v8

    .line 75
    check-cast v8, Lz;

    .line 76
    .line 77
    iput-object v8, v5, Lyi0;->c:Lz;

    .line 78
    .line 79
    invoke-virtual {v4, v3}, Ly;->w(I)Lh;

    .line 80
    .line 81
    .line 82
    move-result-object v4

    .line 83
    check-cast v4, Lc0;

    .line 84
    .line 85
    invoke-virtual {v6, v4, v2}, Le0;->g(Lc0;Z)Lv;

    .line 86
    .line 87
    .line 88
    move-result-object v4

    .line 89
    check-cast v4, Lz;

    .line 90
    .line 91
    :goto_0
    iput-object v4, v5, Lyi0;->j:Lz;

    .line 92
    .line 93
    goto :goto_1

    .line 94
    :cond_0
    const-string p0, "OriginatorInfo too big"

    .line 95
    .line 96
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 97
    .line 98
    .line 99
    return-object v0

    .line 100
    :cond_1
    invoke-virtual {v4, v2}, Ly;->w(I)Lh;

    .line 101
    .line 102
    .line 103
    move-result-object v4

    .line 104
    check-cast v4, Lc0;

    .line 105
    .line 106
    iget v8, v4, Lc0;->k:I

    .line 107
    .line 108
    if-eqz v8, :cond_3

    .line 109
    .line 110
    if-ne v8, v3, :cond_2

    .line 111
    .line 112
    invoke-virtual {v6, v4, v2}, Le0;->g(Lc0;Z)Lv;

    .line 113
    .line 114
    .line 115
    move-result-object v4

    .line 116
    check-cast v4, Lz;

    .line 117
    .line 118
    goto :goto_0

    .line 119
    :cond_2
    const-string p0, "Bad tag in OriginatorInfo: "

    .line 120
    .line 121
    iget v1, v4, Lc0;->k:I

    .line 122
    .line 123
    invoke-static {v1, p0}, Lw9;->b(ILjava/lang/String;)V

    .line 124
    .line 125
    .line 126
    return-object v0

    .line 127
    :cond_3
    invoke-virtual {v6, v4, v2}, Le0;->g(Lc0;Z)Lv;

    .line 128
    .line 129
    .line 130
    move-result-object v4

    .line 131
    check-cast v4, Lz;

    .line 132
    .line 133
    iput-object v4, v5, Lyi0;->c:Lz;

    .line 134
    .line 135
    goto :goto_1

    .line 136
    :cond_4
    move-object v5, v0

    .line 137
    :cond_5
    :goto_1
    iput-object v5, v1, Lzs;->j:Lyi0;

    .line 138
    .line 139
    invoke-virtual {p0, v7}, Ly;->w(I)Lh;

    .line 140
    .line 141
    .line 142
    move-result-object v4

    .line 143
    const/4 v5, 0x3

    .line 144
    goto :goto_2

    .line 145
    :cond_6
    move v5, v7

    .line 146
    :goto_2
    invoke-static {v4}, Lz;->s(Ljava/lang/Object;)Lz;

    .line 147
    .line 148
    .line 149
    move-result-object v4

    .line 150
    iput-object v4, v1, Lzs;->k:Lz;

    .line 151
    .line 152
    add-int/lit8 v4, v5, 0x1

    .line 153
    .line 154
    invoke-virtual {p0, v5}, Ly;->w(I)Lh;

    .line 155
    .line 156
    .line 157
    move-result-object v5

    .line 158
    instance-of v8, v5, Lys;

    .line 159
    .line 160
    if-eqz v8, :cond_7

    .line 161
    .line 162
    move-object v0, v5

    .line 163
    check-cast v0, Lys;

    .line 164
    .line 165
    goto :goto_3

    .line 166
    :cond_7
    if-eqz v5, :cond_a

    .line 167
    .line 168
    new-instance v8, Lys;

    .line 169
    .line 170
    invoke-static {v5}, Ly;->v(Ljava/lang/Object;)Ly;

    .line 171
    .line 172
    .line 173
    move-result-object v5

    .line 174
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 175
    .line 176
    .line 177
    invoke-virtual {v5}, Ly;->size()I

    .line 178
    .line 179
    .line 180
    move-result v9

    .line 181
    if-lt v9, v7, :cond_9

    .line 182
    .line 183
    invoke-virtual {v5, v2}, Ly;->w(I)Lh;

    .line 184
    .line 185
    .line 186
    move-result-object v0

    .line 187
    check-cast v0, Lr;

    .line 188
    .line 189
    iput-object v0, v8, Lys;->c:Lr;

    .line 190
    .line 191
    invoke-virtual {v5, v3}, Ly;->w(I)Lh;

    .line 192
    .line 193
    .line 194
    move-result-object v0

    .line 195
    invoke-static {v0}, Ls3;->i(Ljava/lang/Object;)Ls3;

    .line 196
    .line 197
    .line 198
    move-result-object v0

    .line 199
    iput-object v0, v8, Lys;->j:Ls3;

    .line 200
    .line 201
    invoke-virtual {v5}, Ly;->size()I

    .line 202
    .line 203
    .line 204
    move-result v0

    .line 205
    if-le v0, v7, :cond_8

    .line 206
    .line 207
    invoke-virtual {v5, v7}, Ly;->w(I)Lh;

    .line 208
    .line 209
    .line 210
    move-result-object v0

    .line 211
    check-cast v0, Lc0;

    .line 212
    .line 213
    sget-object v3, Ls;->j:Lc;

    .line 214
    .line 215
    invoke-virtual {v3, v0, v2}, Le0;->g(Lc0;Z)Lv;

    .line 216
    .line 217
    .line 218
    move-result-object v0

    .line 219
    check-cast v0, Ls;

    .line 220
    .line 221
    iput-object v0, v8, Lys;->k:Ls;

    .line 222
    .line 223
    :cond_8
    move-object v0, v8

    .line 224
    goto :goto_3

    .line 225
    :cond_9
    const-string p0, "Truncated Sequence Found"

    .line 226
    .line 227
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 228
    .line 229
    .line 230
    return-object v0

    .line 231
    :cond_a
    :goto_3
    iput-object v0, v1, Lzs;->l:Lys;

    .line 232
    .line 233
    invoke-virtual {p0}, Ly;->size()I

    .line 234
    .line 235
    .line 236
    move-result v0

    .line 237
    if-le v0, v4, :cond_b

    .line 238
    .line 239
    invoke-virtual {p0, v4}, Ly;->w(I)Lh;

    .line 240
    .line 241
    .line 242
    move-result-object p0

    .line 243
    check-cast p0, Lc0;

    .line 244
    .line 245
    invoke-virtual {v6, p0, v2}, Le0;->g(Lc0;Z)Lv;

    .line 246
    .line 247
    .line 248
    move-result-object p0

    .line 249
    check-cast p0, Lz;

    .line 250
    .line 251
    iput-object p0, v1, Lzs;->m:Lz;

    .line 252
    .line 253
    :cond_b
    return-object v1

    .line 254
    :cond_c
    return-object v0
.end method


# virtual methods
.method public final b()Lv;
    .locals 5

    .line 1
    new-instance v0, Li;

    .line 2
    .line 3
    const/4 v1, 0x5

    .line 4
    invoke-direct {v0, v1}, Li;-><init>(I)V

    .line 5
    .line 6
    .line 7
    iget-object v1, p0, Lzs;->c:Ln;

    .line 8
    .line 9
    invoke-virtual {v0, v1}, Li;->d(Lh;)V

    .line 10
    .line 11
    .line 12
    iget-object v1, p0, Lzs;->j:Lyi0;

    .line 13
    .line 14
    const/4 v2, 0x0

    .line 15
    if-eqz v1, :cond_0

    .line 16
    .line 17
    new-instance v3, Lyb;

    .line 18
    .line 19
    const/4 v4, 0x1

    .line 20
    invoke-direct {v3, v2, v2, v1, v4}, Lyb;-><init>(ZILh;I)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {v0, v3}, Li;->d(Lh;)V

    .line 24
    .line 25
    .line 26
    :cond_0
    iget-object v1, p0, Lzs;->k:Lz;

    .line 27
    .line 28
    invoke-virtual {v0, v1}, Li;->d(Lh;)V

    .line 29
    .line 30
    .line 31
    iget-object v1, p0, Lzs;->l:Lys;

    .line 32
    .line 33
    invoke-virtual {v0, v1}, Li;->d(Lh;)V

    .line 34
    .line 35
    .line 36
    iget-object p0, p0, Lzs;->m:Lz;

    .line 37
    .line 38
    if-eqz p0, :cond_1

    .line 39
    .line 40
    new-instance v1, Lyb;

    .line 41
    .line 42
    const/4 v3, 0x1

    .line 43
    const/4 v4, 0x1

    .line 44
    invoke-direct {v1, v2, v3, p0, v4}, Lyb;-><init>(ZILh;I)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {v0, v1}, Li;->d(Lh;)V

    .line 48
    .line 49
    .line 50
    :cond_1
    new-instance p0, Lvb;

    .line 51
    .line 52
    invoke-direct {p0, v0}, Ly;-><init>(Li;)V

    .line 53
    .line 54
    .line 55
    return-object p0
.end method
