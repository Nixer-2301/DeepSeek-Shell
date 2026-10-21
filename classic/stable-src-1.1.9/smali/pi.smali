.class public final synthetic Lpi;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p2, p0, Lpi;->a:I

    .line 2
    .line 3
    iput-object p1, p0, Lpi;->b:Ljava/lang/Object;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final a(Lzx0;)V
    .locals 13

    .line 1
    iget v2, p0, Lpi;->a:I

    .line 2
    .line 3
    iget-object v0, p0, Lpi;->b:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v2, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    check-cast v0, Lae0;

    .line 9
    .line 10
    iget-object v0, v0, Lae0;->f:Lyu;

    .line 11
    .line 12
    iget-object v0, v0, Lyu;->o:Ltw0;

    .line 13
    .line 14
    const/4 v1, 0x2

    .line 15
    invoke-virtual {v0, v1}, Ltw0;->f(I)V

    .line 16
    .line 17
    .line 18
    const/16 v1, 0x16

    .line 19
    .line 20
    invoke-virtual {v0, v1}, Ltw0;->g(I)V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :pswitch_0
    move-object v6, v0

    .line 25
    check-cast v6, Lub0;

    .line 26
    .line 27
    iget-object v0, v6, Lub0;->n:Lxx0;

    .line 28
    .line 29
    iget-object v2, v6, Lub0;->m:Lyx0;

    .line 30
    .line 31
    iget-boolean v3, v6, Lub0;->r:Z

    .line 32
    .line 33
    if-eqz v3, :cond_0

    .line 34
    .line 35
    iget-object v0, v6, Lub0;->o:Lsb0;

    .line 36
    .line 37
    new-instance v2, Lsb0;

    .line 38
    .line 39
    iget-object v3, v0, Lsb0;->c:Ljava/lang/Object;

    .line 40
    .line 41
    iget-object v0, v0, Lsb0;->d:Ljava/lang/Object;

    .line 42
    .line 43
    invoke-direct {v2, p1, v3, v0}, Lsb0;-><init>(Lzx0;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 44
    .line 45
    .line 46
    iput-object v2, v6, Lub0;->o:Lsb0;

    .line 47
    .line 48
    iget-object v0, v6, Lub0;->p:Lrb0;

    .line 49
    .line 50
    if-eqz v0, :cond_6

    .line 51
    .line 52
    iget-wide v0, v0, Lrb0;->o:J

    .line 53
    .line 54
    invoke-virtual {v6, v0, v1}, Lub0;->u(J)Z

    .line 55
    .line 56
    .line 57
    goto/16 :goto_2

    .line 58
    .line 59
    :cond_0
    invoke-virtual {p1}, Lzx0;->p()Z

    .line 60
    .line 61
    .line 62
    move-result v3

    .line 63
    if-eqz v3, :cond_2

    .line 64
    .line 65
    iget-boolean v0, v6, Lub0;->s:Z

    .line 66
    .line 67
    if-eqz v0, :cond_1

    .line 68
    .line 69
    iget-object v0, v6, Lub0;->o:Lsb0;

    .line 70
    .line 71
    new-instance v2, Lsb0;

    .line 72
    .line 73
    iget-object v3, v0, Lsb0;->c:Ljava/lang/Object;

    .line 74
    .line 75
    iget-object v0, v0, Lsb0;->d:Ljava/lang/Object;

    .line 76
    .line 77
    invoke-direct {v2, p1, v3, v0}, Lsb0;-><init>(Lzx0;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 78
    .line 79
    .line 80
    goto :goto_0

    .line 81
    :cond_1
    sget-object v0, Lyx0;->p:Ljava/lang/Object;

    .line 82
    .line 83
    sget-object v2, Lsb0;->e:Ljava/lang/Object;

    .line 84
    .line 85
    new-instance v3, Lsb0;

    .line 86
    .line 87
    invoke-direct {v3, p1, v0, v2}, Lsb0;-><init>(Lzx0;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 88
    .line 89
    .line 90
    move-object v2, v3

    .line 91
    :goto_0
    iput-object v2, v6, Lub0;->o:Lsb0;

    .line 92
    .line 93
    goto/16 :goto_2

    .line 94
    .line 95
    :cond_2
    const/4 v3, 0x0

    .line 96
    invoke-virtual {p1, v3, v2}, Lzx0;->n(ILyx0;)V

    .line 97
    .line 98
    .line 99
    iget-wide v4, v2, Lyx0;->k:J

    .line 100
    .line 101
    iget-object v7, v2, Lyx0;->a:Ljava/lang/Object;

    .line 102
    .line 103
    iget-object v8, v6, Lub0;->p:Lrb0;

    .line 104
    .line 105
    if-eqz v8, :cond_3

    .line 106
    .line 107
    iget-wide v9, v8, Lrb0;->j:J

    .line 108
    .line 109
    iget-object v11, v6, Lub0;->o:Lsb0;

    .line 110
    .line 111
    iget-object v8, v8, Lrb0;->c:Lmd0;

    .line 112
    .line 113
    iget-object v8, v8, Lmd0;->a:Ljava/lang/Object;

    .line 114
    .line 115
    invoke-virtual {v11, v8, v0}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 116
    .line 117
    .line 118
    iget-wide v11, v0, Lxx0;->e:J

    .line 119
    .line 120
    add-long/2addr v11, v9

    .line 121
    iget-object v0, v6, Lub0;->o:Lsb0;

    .line 122
    .line 123
    const-wide/16 v8, 0x0

    .line 124
    .line 125
    invoke-virtual {v0, v3, v2, v8, v9}, Lsb0;->m(ILyx0;J)Lyx0;

    .line 126
    .line 127
    .line 128
    iget-wide v2, v2, Lyx0;->k:J

    .line 129
    .line 130
    cmp-long v0, v11, v2

    .line 131
    .line 132
    if-eqz v0, :cond_3

    .line 133
    .line 134
    move-wide v4, v11

    .line 135
    :cond_3
    iget-object v1, v6, Lub0;->m:Lyx0;

    .line 136
    .line 137
    iget-object v2, v6, Lub0;->n:Lxx0;

    .line 138
    .line 139
    const/4 v3, 0x0

    .line 140
    move-object v0, p1

    .line 141
    invoke-virtual/range {v0 .. v5}, Lzx0;->i(Lyx0;Lxx0;IJ)Landroid/util/Pair;

    .line 142
    .line 143
    .line 144
    move-result-object v1

    .line 145
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 146
    .line 147
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 148
    .line 149
    check-cast v1, Ljava/lang/Long;

    .line 150
    .line 151
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    .line 152
    .line 153
    .line 154
    move-result-wide v3

    .line 155
    iget-boolean v1, v6, Lub0;->s:Z

    .line 156
    .line 157
    if-eqz v1, :cond_4

    .line 158
    .line 159
    iget-object v1, v6, Lub0;->o:Lsb0;

    .line 160
    .line 161
    new-instance v2, Lsb0;

    .line 162
    .line 163
    iget-object v5, v1, Lsb0;->c:Ljava/lang/Object;

    .line 164
    .line 165
    iget-object v1, v1, Lsb0;->d:Ljava/lang/Object;

    .line 166
    .line 167
    invoke-direct {v2, p1, v5, v1}, Lsb0;-><init>(Lzx0;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 168
    .line 169
    .line 170
    goto :goto_1

    .line 171
    :cond_4
    new-instance v1, Lsb0;

    .line 172
    .line 173
    invoke-direct {v1, p1, v7, v2}, Lsb0;-><init>(Lzx0;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 174
    .line 175
    .line 176
    move-object v2, v1

    .line 177
    :goto_1
    iput-object v2, v6, Lub0;->o:Lsb0;

    .line 178
    .line 179
    iget-object v0, v6, Lub0;->p:Lrb0;

    .line 180
    .line 181
    if-eqz v0, :cond_6

    .line 182
    .line 183
    invoke-virtual {v6, v3, v4}, Lub0;->u(J)Z

    .line 184
    .line 185
    .line 186
    move-result v1

    .line 187
    if-eqz v1, :cond_6

    .line 188
    .line 189
    iget-object v0, v0, Lrb0;->c:Lmd0;

    .line 190
    .line 191
    iget-object v1, v0, Lmd0;->a:Ljava/lang/Object;

    .line 192
    .line 193
    iget-object v2, v6, Lub0;->o:Lsb0;

    .line 194
    .line 195
    iget-object v2, v2, Lsb0;->d:Ljava/lang/Object;

    .line 196
    .line 197
    if-eqz v2, :cond_5

    .line 198
    .line 199
    sget-object v2, Lsb0;->e:Ljava/lang/Object;

    .line 200
    .line 201
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 202
    .line 203
    .line 204
    move-result v2

    .line 205
    if-eqz v2, :cond_5

    .line 206
    .line 207
    iget-object v1, v6, Lub0;->o:Lsb0;

    .line 208
    .line 209
    iget-object v1, v1, Lsb0;->d:Ljava/lang/Object;

    .line 210
    .line 211
    :cond_5
    invoke-virtual {v0, v1}, Lmd0;->a(Ljava/lang/Object;)Lmd0;

    .line 212
    .line 213
    .line 214
    move-result-object v0

    .line 215
    goto :goto_3

    .line 216
    :cond_6
    :goto_2
    const/4 v0, 0x0

    .line 217
    :goto_3
    const/4 v1, 0x1

    .line 218
    iput-boolean v1, v6, Lub0;->s:Z

    .line 219
    .line 220
    iput-boolean v1, v6, Lub0;->r:Z

    .line 221
    .line 222
    iget-object v1, v6, Lub0;->o:Lsb0;

    .line 223
    .line 224
    invoke-virtual {v6, v1}, Lvc;->l(Lzx0;)V

    .line 225
    .line 226
    .line 227
    if-eqz v0, :cond_7

    .line 228
    .line 229
    iget-object v1, v6, Lub0;->p:Lrb0;

    .line 230
    .line 231
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 232
    .line 233
    .line 234
    invoke-virtual {v1, v0}, Lrb0;->b(Lmd0;)V

    .line 235
    .line 236
    .line 237
    :cond_7
    return-void

    .line 238
    nop

    .line 239
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
