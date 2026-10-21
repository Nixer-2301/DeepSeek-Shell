.class public final Lwu0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:I

.field public b:Ljava/lang/Object;

.field public c:I

.field public d:I

.field public e:J

.field public f:J

.field public g:Z

.field public h:J

.field public final synthetic i:Lav0;


# direct methods
.method public constructor <init>(Lav0;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lwu0;->i:Lav0;

    .line 5
    .line 6
    iput p2, p0, Lwu0;->a:I

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lwu0;->a:I

    .line 4
    .line 5
    iget-object v2, v0, Lwu0;->i:Lav0;

    .line 6
    .line 7
    iget-object v3, v2, Lav0;->a:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v3, Lqu;

    .line 10
    .line 11
    invoke-virtual {v3}, Lqu;->o()I

    .line 12
    .line 13
    .line 14
    move-result v3

    .line 15
    const/4 v5, 0x2

    .line 16
    if-ne v3, v5, :cond_0

    .line 17
    .line 18
    iget-object v3, v2, Lav0;->a:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast v3, Lqu;

    .line 21
    .line 22
    invoke-virtual {v3}, Lqu;->n()Z

    .line 23
    .line 24
    .line 25
    move-result v3

    .line 26
    if-eqz v3, :cond_0

    .line 27
    .line 28
    iget-object v3, v2, Lav0;->a:Ljava/lang/Object;

    .line 29
    .line 30
    check-cast v3, Lqu;

    .line 31
    .line 32
    invoke-virtual {v3}, Lqu;->C()V

    .line 33
    .line 34
    .line 35
    iget-object v3, v3, Lqu;->Y:Ldk0;

    .line 36
    .line 37
    iget v3, v3, Ldk0;->n:I

    .line 38
    .line 39
    if-eqz v3, :cond_1

    .line 40
    .line 41
    :cond_0
    const/4 v3, 0x1

    .line 42
    goto/16 :goto_1

    .line 43
    .line 44
    :cond_1
    iget-object v3, v2, Lav0;->a:Ljava/lang/Object;

    .line 45
    .line 46
    check-cast v3, Lqu;

    .line 47
    .line 48
    invoke-virtual {v3}, Lqu;->k()Lzx0;

    .line 49
    .line 50
    .line 51
    move-result-object v3

    .line 52
    invoke-virtual {v3}, Lzx0;->p()Z

    .line 53
    .line 54
    .line 55
    move-result v6

    .line 56
    if-eqz v6, :cond_2

    .line 57
    .line 58
    const/4 v6, 0x0

    .line 59
    goto :goto_0

    .line 60
    :cond_2
    iget-object v6, v2, Lav0;->a:Ljava/lang/Object;

    .line 61
    .line 62
    check-cast v6, Lqu;

    .line 63
    .line 64
    invoke-virtual {v6}, Lqu;->h()I

    .line 65
    .line 66
    .line 67
    move-result v6

    .line 68
    invoke-virtual {v3, v6}, Lzx0;->l(I)Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object v6

    .line 72
    :goto_0
    iget-object v7, v2, Lav0;->a:Ljava/lang/Object;

    .line 73
    .line 74
    check-cast v7, Lqu;

    .line 75
    .line 76
    invoke-virtual {v7}, Lqu;->e()I

    .line 77
    .line 78
    .line 79
    move-result v7

    .line 80
    iget-object v8, v2, Lav0;->a:Ljava/lang/Object;

    .line 81
    .line 82
    check-cast v8, Lqu;

    .line 83
    .line 84
    invoke-virtual {v8}, Lqu;->f()I

    .line 85
    .line 86
    .line 87
    move-result v8

    .line 88
    iget-object v9, v2, Lav0;->a:Ljava/lang/Object;

    .line 89
    .line 90
    check-cast v9, Lqu;

    .line 91
    .line 92
    invoke-virtual {v9}, Lqu;->c()J

    .line 93
    .line 94
    .line 95
    move-result-wide v9

    .line 96
    iget-object v11, v2, Lav0;->a:Ljava/lang/Object;

    .line 97
    .line 98
    check-cast v11, Lqu;

    .line 99
    .line 100
    invoke-virtual {v11}, Lqu;->i()J

    .line 101
    .line 102
    .line 103
    move-result-wide v11

    .line 104
    sub-long v11, v9, v11

    .line 105
    .line 106
    const-wide/16 v13, 0x0

    .line 107
    .line 108
    invoke-static {v13, v14, v11, v12}, Ljava/lang/Math;->max(JJ)J

    .line 109
    .line 110
    .line 111
    move-result-wide v11

    .line 112
    iget-object v15, v2, Lav0;->a:Ljava/lang/Object;

    .line 113
    .line 114
    check-cast v15, Lqu;

    .line 115
    .line 116
    invoke-virtual {v15}, Lqu;->C()V

    .line 117
    .line 118
    .line 119
    iget-object v15, v15, Lqu;->Y:Ldk0;

    .line 120
    .line 121
    iget-wide v4, v15, Ldk0;->r:J

    .line 122
    .line 123
    invoke-static {v4, v5}, Lb11;->T(J)J

    .line 124
    .line 125
    .line 126
    move-result-wide v4

    .line 127
    sub-long/2addr v4, v11

    .line 128
    invoke-static {v13, v14, v4, v5}, Ljava/lang/Math;->max(JJ)J

    .line 129
    .line 130
    .line 131
    move-result-wide v4

    .line 132
    if-eqz v6, :cond_3

    .line 133
    .line 134
    const/4 v11, -0x1

    .line 135
    if-ne v7, v11, :cond_3

    .line 136
    .line 137
    iget-object v11, v2, Lav0;->e:Ljava/lang/Object;

    .line 138
    .line 139
    check-cast v11, Lxx0;

    .line 140
    .line 141
    invoke-virtual {v3, v6, v11}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 142
    .line 143
    .line 144
    move-result-object v3

    .line 145
    iget-wide v11, v3, Lxx0;->e:J

    .line 146
    .line 147
    invoke-static {v11, v12}, Lb11;->T(J)J

    .line 148
    .line 149
    .line 150
    move-result-wide v11

    .line 151
    sub-long/2addr v9, v11

    .line 152
    :cond_3
    iget-object v3, v2, Lav0;->d:Ljava/lang/Object;

    .line 153
    .line 154
    check-cast v3, Lrw0;

    .line 155
    .line 156
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 157
    .line 158
    .line 159
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 160
    .line 161
    .line 162
    move-result-wide v11

    .line 163
    iget-boolean v3, v0, Lwu0;->g:Z

    .line 164
    .line 165
    if-eqz v3, :cond_5

    .line 166
    .line 167
    iget-object v3, v0, Lwu0;->b:Ljava/lang/Object;

    .line 168
    .line 169
    invoke-static {v6, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 170
    .line 171
    .line 172
    move-result v3

    .line 173
    if-eqz v3, :cond_5

    .line 174
    .line 175
    iget v3, v0, Lwu0;->c:I

    .line 176
    .line 177
    if-ne v7, v3, :cond_5

    .line 178
    .line 179
    iget v3, v0, Lwu0;->d:I

    .line 180
    .line 181
    if-ne v8, v3, :cond_5

    .line 182
    .line 183
    iget-wide v13, v0, Lwu0;->e:J

    .line 184
    .line 185
    cmp-long v3, v9, v13

    .line 186
    .line 187
    if-nez v3, :cond_5

    .line 188
    .line 189
    iget-wide v13, v0, Lwu0;->f:J

    .line 190
    .line 191
    cmp-long v3, v4, v13

    .line 192
    .line 193
    if-nez v3, :cond_5

    .line 194
    .line 195
    iget-wide v3, v0, Lwu0;->h:J

    .line 196
    .line 197
    sub-long/2addr v11, v3

    .line 198
    int-to-long v3, v1

    .line 199
    cmp-long v0, v11, v3

    .line 200
    .line 201
    if-ltz v0, :cond_4

    .line 202
    .line 203
    iget-object v0, v2, Lav0;->c:Ljava/lang/Object;

    .line 204
    .line 205
    check-cast v0, Llu;

    .line 206
    .line 207
    new-instance v2, Lbv0;

    .line 208
    .line 209
    const/4 v3, 0x1

    .line 210
    invoke-direct {v2, v3, v1}, Lbv0;-><init>(II)V

    .line 211
    .line 212
    .line 213
    iget-object v0, v0, Llu;->c:Lqu;

    .line 214
    .line 215
    new-instance v1, Lzt;

    .line 216
    .line 217
    const/16 v3, 0x3eb

    .line 218
    .line 219
    const/4 v4, 0x2

    .line 220
    invoke-direct {v1, v4, v2, v3}, Lzt;-><init>(ILjava/lang/Exception;I)V

    .line 221
    .line 222
    .line 223
    invoke-virtual {v0, v1}, Lqu;->y(Lzt;)V

    .line 224
    .line 225
    .line 226
    :cond_4
    return-void

    .line 227
    :cond_5
    const/4 v3, 0x1

    .line 228
    iput-boolean v3, v0, Lwu0;->g:Z

    .line 229
    .line 230
    iput-wide v11, v0, Lwu0;->h:J

    .line 231
    .line 232
    iput-object v6, v0, Lwu0;->b:Ljava/lang/Object;

    .line 233
    .line 234
    iput v7, v0, Lwu0;->c:I

    .line 235
    .line 236
    iput v8, v0, Lwu0;->d:I

    .line 237
    .line 238
    iput-wide v9, v0, Lwu0;->e:J

    .line 239
    .line 240
    iput-wide v4, v0, Lwu0;->f:J

    .line 241
    .line 242
    iget-object v0, v2, Lav0;->f:Ljava/lang/Object;

    .line 243
    .line 244
    check-cast v0, Ltw0;

    .line 245
    .line 246
    invoke-virtual {v0, v3}, Ltw0;->f(I)V

    .line 247
    .line 248
    .line 249
    iget-object v0, v2, Lav0;->f:Ljava/lang/Object;

    .line 250
    .line 251
    check-cast v0, Ltw0;

    .line 252
    .line 253
    iget-object v0, v0, Ltw0;->a:Landroid/os/Handler;

    .line 254
    .line 255
    int-to-long v1, v1

    .line 256
    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 257
    .line 258
    .line 259
    return-void

    .line 260
    :goto_1
    iget-boolean v1, v0, Lwu0;->g:Z

    .line 261
    .line 262
    if-eqz v1, :cond_6

    .line 263
    .line 264
    iget-object v1, v2, Lav0;->f:Ljava/lang/Object;

    .line 265
    .line 266
    check-cast v1, Ltw0;

    .line 267
    .line 268
    invoke-virtual {v1, v3}, Ltw0;->f(I)V

    .line 269
    .line 270
    .line 271
    :cond_6
    const/4 v1, 0x0

    .line 272
    iput-boolean v1, v0, Lwu0;->g:Z

    .line 273
    .line 274
    return-void
.end method
