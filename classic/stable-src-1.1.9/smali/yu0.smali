.class public final Lyu0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:I

.field public b:Ljava/lang/Object;

.field public c:I

.field public d:I

.field public e:Z

.field public f:J

.field public final synthetic g:Lav0;


# direct methods
.method public constructor <init>(Lav0;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lyu0;->g:Lav0;

    .line 5
    .line 6
    iput p2, p0, Lyu0;->a:I

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lyu0;->g:Lav0;

    .line 4
    .line 5
    iget-object v2, v1, Lav0;->e:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v2, Lxx0;

    .line 8
    .line 9
    iget-object v3, v1, Lav0;->f:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v3, Ltw0;

    .line 12
    .line 13
    iget-object v4, v1, Lav0;->a:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast v4, Lqu;

    .line 16
    .line 17
    invoke-virtual {v4}, Lqu;->k()Lzx0;

    .line 18
    .line 19
    .line 20
    move-result-object v5

    .line 21
    invoke-virtual {v5}, Lzx0;->p()Z

    .line 22
    .line 23
    .line 24
    move-result v6

    .line 25
    if-eqz v6, :cond_0

    .line 26
    .line 27
    const/4 v6, 0x0

    .line 28
    goto :goto_0

    .line 29
    :cond_0
    invoke-virtual {v4}, Lqu;->h()I

    .line 30
    .line 31
    .line 32
    move-result v6

    .line 33
    invoke-virtual {v5, v6}, Lzx0;->l(I)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v6

    .line 37
    :goto_0
    invoke-virtual {v4}, Lqu;->e()I

    .line 38
    .line 39
    .line 40
    move-result v7

    .line 41
    invoke-virtual {v4}, Lqu;->f()I

    .line 42
    .line 43
    .line 44
    move-result v8

    .line 45
    invoke-virtual {v4}, Lqu;->i()J

    .line 46
    .line 47
    .line 48
    move-result-wide v9

    .line 49
    const/4 v11, -0x1

    .line 50
    if-eqz v6, :cond_1

    .line 51
    .line 52
    if-ne v7, v11, :cond_1

    .line 53
    .line 54
    invoke-virtual {v5, v6, v2}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 55
    .line 56
    .line 57
    iget-wide v14, v2, Lxx0;->e:J

    .line 58
    .line 59
    invoke-static {v14, v15}, Lb11;->T(J)J

    .line 60
    .line 61
    .line 62
    move-result-wide v14

    .line 63
    sub-long/2addr v9, v14

    .line 64
    iget-wide v14, v2, Lxx0;->d:J

    .line 65
    .line 66
    invoke-static {v14, v15}, Lb11;->T(J)J

    .line 67
    .line 68
    .line 69
    move-result-wide v14

    .line 70
    goto :goto_1

    .line 71
    :cond_1
    if-eq v7, v11, :cond_2

    .line 72
    .line 73
    invoke-virtual {v4}, Lqu;->m()J

    .line 74
    .line 75
    .line 76
    move-result-wide v14

    .line 77
    goto :goto_1

    .line 78
    :cond_2
    const-wide v14, -0x7fffffffffffffffL    # -4.9E-324

    .line 79
    .line 80
    .line 81
    .line 82
    .line 83
    :goto_1
    invoke-virtual {v4}, Lqu;->o()I

    .line 84
    .line 85
    .line 86
    move-result v2

    .line 87
    const/4 v5, 0x0

    .line 88
    const/4 v11, 0x1

    .line 89
    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    .line 90
    .line 91
    .line 92
    .line 93
    .line 94
    const/4 v12, 0x3

    .line 95
    if-ne v2, v12, :cond_3

    .line 96
    .line 97
    invoke-virtual {v4}, Lqu;->n()Z

    .line 98
    .line 99
    .line 100
    move-result v2

    .line 101
    if-eqz v2, :cond_3

    .line 102
    .line 103
    invoke-virtual {v4}, Lqu;->C()V

    .line 104
    .line 105
    .line 106
    iget-object v2, v4, Lqu;->Y:Ldk0;

    .line 107
    .line 108
    iget v2, v2, Ldk0;->n:I

    .line 109
    .line 110
    if-nez v2, :cond_3

    .line 111
    .line 112
    move v2, v11

    .line 113
    goto :goto_2

    .line 114
    :cond_3
    move v2, v5

    .line 115
    :goto_2
    if-eqz v2, :cond_7

    .line 116
    .line 117
    cmp-long v13, v14, v16

    .line 118
    .line 119
    if-eqz v13, :cond_7

    .line 120
    .line 121
    cmp-long v13, v9, v14

    .line 122
    .line 123
    if-gez v13, :cond_4

    .line 124
    .line 125
    goto :goto_3

    .line 126
    :cond_4
    iget-object v2, v1, Lav0;->d:Ljava/lang/Object;

    .line 127
    .line 128
    check-cast v2, Lrw0;

    .line 129
    .line 130
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 131
    .line 132
    .line 133
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 134
    .line 135
    .line 136
    move-result-wide v4

    .line 137
    iget-boolean v2, v0, Lyu0;->e:Z

    .line 138
    .line 139
    iget v9, v0, Lyu0;->a:I

    .line 140
    .line 141
    if-eqz v2, :cond_6

    .line 142
    .line 143
    iget-object v2, v0, Lyu0;->b:Ljava/lang/Object;

    .line 144
    .line 145
    invoke-static {v6, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 146
    .line 147
    .line 148
    move-result v2

    .line 149
    if-eqz v2, :cond_6

    .line 150
    .line 151
    iget v2, v0, Lyu0;->c:I

    .line 152
    .line 153
    if-ne v7, v2, :cond_6

    .line 154
    .line 155
    iget v2, v0, Lyu0;->d:I

    .line 156
    .line 157
    if-ne v8, v2, :cond_6

    .line 158
    .line 159
    iget-wide v2, v0, Lyu0;->f:J

    .line 160
    .line 161
    sub-long/2addr v4, v2

    .line 162
    int-to-long v2, v9

    .line 163
    cmp-long v0, v4, v2

    .line 164
    .line 165
    if-ltz v0, :cond_5

    .line 166
    .line 167
    iget-object v0, v1, Lav0;->c:Ljava/lang/Object;

    .line 168
    .line 169
    check-cast v0, Llu;

    .line 170
    .line 171
    new-instance v1, Lbv0;

    .line 172
    .line 173
    invoke-direct {v1, v12, v9}, Lbv0;-><init>(II)V

    .line 174
    .line 175
    .line 176
    iget-object v0, v0, Llu;->c:Lqu;

    .line 177
    .line 178
    new-instance v2, Lzt;

    .line 179
    .line 180
    const/4 v3, 0x2

    .line 181
    const/16 v4, 0x3eb

    .line 182
    .line 183
    invoke-direct {v2, v3, v1, v4}, Lzt;-><init>(ILjava/lang/Exception;I)V

    .line 184
    .line 185
    .line 186
    invoke-virtual {v0, v2}, Lqu;->y(Lzt;)V

    .line 187
    .line 188
    .line 189
    :cond_5
    return-void

    .line 190
    :cond_6
    iput-boolean v11, v0, Lyu0;->e:Z

    .line 191
    .line 192
    iput-wide v4, v0, Lyu0;->f:J

    .line 193
    .line 194
    iput-object v6, v0, Lyu0;->b:Ljava/lang/Object;

    .line 195
    .line 196
    iput v7, v0, Lyu0;->c:I

    .line 197
    .line 198
    iput v8, v0, Lyu0;->d:I

    .line 199
    .line 200
    invoke-virtual {v3, v12}, Ltw0;->f(I)V

    .line 201
    .line 202
    .line 203
    iget-object v0, v3, Ltw0;->a:Landroid/os/Handler;

    .line 204
    .line 205
    int-to-long v1, v9

    .line 206
    invoke-virtual {v0, v12, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 207
    .line 208
    .line 209
    return-void

    .line 210
    :cond_7
    :goto_3
    invoke-virtual {v3, v12}, Ltw0;->f(I)V

    .line 211
    .line 212
    .line 213
    if-eqz v2, :cond_8

    .line 214
    .line 215
    cmp-long v1, v14, v16

    .line 216
    .line 217
    if-eqz v1, :cond_8

    .line 218
    .line 219
    sub-long/2addr v14, v9

    .line 220
    long-to-float v1, v14

    .line 221
    invoke-virtual {v4}, Lqu;->C()V

    .line 222
    .line 223
    .line 224
    iget-object v2, v4, Lqu;->Y:Ldk0;

    .line 225
    .line 226
    iget-object v2, v2, Ldk0;->o:Lfk0;

    .line 227
    .line 228
    iget v2, v2, Lfk0;->a:F

    .line 229
    .line 230
    div-float/2addr v1, v2

    .line 231
    float-to-double v1, v1

    .line 232
    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    .line 233
    .line 234
    .line 235
    move-result-wide v1

    .line 236
    double-to-int v1, v1

    .line 237
    iget-object v2, v3, Ltw0;->a:Landroid/os/Handler;

    .line 238
    .line 239
    int-to-long v3, v1

    .line 240
    invoke-virtual {v2, v12, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 241
    .line 242
    .line 243
    :cond_8
    iput-boolean v5, v0, Lyu0;->e:Z

    .line 244
    .line 245
    return-void
.end method
