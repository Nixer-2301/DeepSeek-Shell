.class public final synthetic Lur2;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcy2;


# instance fields
.field public final synthetic a:Lmx0;

.field public final synthetic b:J

.field public final synthetic c:Ltp2;

.field public final synthetic d:Lk50;


# direct methods
.method public synthetic constructor <init>(Lmx0;JLtp2;Lk50;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lur2;->a:Lmx0;

    .line 5
    .line 6
    iput-wide p2, p0, Lur2;->b:J

    .line 7
    .line 8
    iput-object p4, p0, Lur2;->c:Ltp2;

    .line 9
    .line 10
    iput-object p5, p0, Lur2;->d:Lk50;

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final zza()La0;
    .locals 10

    .line 1
    iget-object v0, p0, Lur2;->a:Lmx0;

    .line 2
    .line 3
    iget-wide v1, p0, Lur2;->b:J

    .line 4
    .line 5
    iget-object v3, p0, Lur2;->c:Ltp2;

    .line 6
    .line 7
    iget-object p0, p0, Lur2;->d:Lk50;

    .line 8
    .line 9
    new-instance v4, Liw1;

    .line 10
    .line 11
    const/16 v5, 0x9

    .line 12
    .line 13
    invoke-direct {v4, v5}, Liw1;-><init>(I)V

    .line 14
    .line 15
    .line 16
    new-instance v5, Lbo;

    .line 17
    .line 18
    const/4 v6, 0x5

    .line 19
    invoke-direct {v5, v6}, Lbo;-><init>(I)V

    .line 20
    .line 21
    .line 22
    const-wide v6, 0x7fffffffffffffffL

    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    and-long/2addr v1, v6

    .line 28
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    iput-object v1, v5, Lbo;->j:Ljava/lang/Object;

    .line 33
    .line 34
    iput-object v3, v5, Lbo;->k:Ljava/lang/Object;

    .line 35
    .line 36
    sget-boolean v1, Lmx0;->i:Z

    .line 37
    .line 38
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    iput-object v1, v5, Lbo;->l:Ljava/lang/Object;

    .line 43
    .line 44
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 45
    .line 46
    iput-object v1, v5, Lbo;->m:Ljava/lang/Object;

    .line 47
    .line 48
    iput-object v1, v5, Lbo;->n:Ljava/lang/Object;

    .line 49
    .line 50
    new-instance v1, Lep2;

    .line 51
    .line 52
    invoke-direct {v1, v5}, Lep2;-><init>(Lbo;)V

    .line 53
    .line 54
    .line 55
    iput-object v1, v4, Liw1;->j:Ljava/lang/Object;

    .line 56
    .line 57
    iget v1, p0, Lk50;->d:I

    .line 58
    .line 59
    const/4 v2, 0x0

    .line 60
    const/16 v3, 0x23

    .line 61
    .line 62
    const v5, 0x32315659

    .line 63
    .line 64
    .line 65
    const/16 v6, 0x11

    .line 66
    .line 67
    const/4 v7, -0x1

    .line 68
    if-ne v1, v7, :cond_0

    .line 69
    .line 70
    iget-object p0, p0, Lk50;->a:Landroid/graphics/Bitmap;

    .line 71
    .line 72
    invoke-static {p0}, Lxa2;->f(Ljava/lang/Object;)V

    .line 73
    .line 74
    .line 75
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getAllocationByteCount()I

    .line 76
    .line 77
    .line 78
    move-result p0

    .line 79
    goto :goto_0

    .line 80
    :cond_0
    const/4 p0, 0x0

    .line 81
    if-eq v1, v6, :cond_8

    .line 82
    .line 83
    if-eq v1, v5, :cond_8

    .line 84
    .line 85
    if-eq v1, v3, :cond_7

    .line 86
    .line 87
    move p0, v2

    .line 88
    :goto_0
    new-instance v8, Lqz0;

    .line 89
    .line 90
    const/16 v9, 0x18

    .line 91
    .line 92
    invoke-direct {v8, v9, v2}, Lqz0;-><init>(IZ)V

    .line 93
    .line 94
    .line 95
    if-eq v1, v7, :cond_5

    .line 96
    .line 97
    if-eq v1, v3, :cond_4

    .line 98
    .line 99
    if-eq v1, v5, :cond_3

    .line 100
    .line 101
    const/16 v3, 0x10

    .line 102
    .line 103
    if-eq v1, v3, :cond_2

    .line 104
    .line 105
    if-eq v1, v6, :cond_1

    .line 106
    .line 107
    sget-object v1, Lwo2;->j:Lwo2;

    .line 108
    .line 109
    goto :goto_1

    .line 110
    :cond_1
    sget-object v1, Lwo2;->l:Lwo2;

    .line 111
    .line 112
    goto :goto_1

    .line 113
    :cond_2
    sget-object v1, Lwo2;->k:Lwo2;

    .line 114
    .line 115
    goto :goto_1

    .line 116
    :cond_3
    sget-object v1, Lwo2;->m:Lwo2;

    .line 117
    .line 118
    goto :goto_1

    .line 119
    :cond_4
    sget-object v1, Lwo2;->n:Lwo2;

    .line 120
    .line 121
    goto :goto_1

    .line 122
    :cond_5
    sget-object v1, Lwo2;->o:Lwo2;

    .line 123
    .line 124
    :goto_1
    iput-object v1, v8, Lqz0;->j:Ljava/lang/Object;

    .line 125
    .line 126
    const v1, 0x7fffffff

    .line 127
    .line 128
    .line 129
    and-int/2addr p0, v1

    .line 130
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 131
    .line 132
    .line 133
    move-result-object p0

    .line 134
    iput-object p0, v8, Lqz0;->k:Ljava/lang/Object;

    .line 135
    .line 136
    new-instance p0, Lxo2;

    .line 137
    .line 138
    invoke-direct {p0, v8}, Lxo2;-><init>(Lqz0;)V

    .line 139
    .line 140
    .line 141
    iput-object p0, v4, Liw1;->k:Ljava/lang/Object;

    .line 142
    .line 143
    new-instance p0, Lrp2;

    .line 144
    .line 145
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 146
    .line 147
    .line 148
    iget-object v1, v0, Lmx0;->g:Lmg;

    .line 149
    .line 150
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 151
    .line 152
    .line 153
    sget-object v1, Lev2;->j:Lev2;

    .line 154
    .line 155
    iput-object v1, p0, Lrp2;->a:Ljava/lang/Object;

    .line 156
    .line 157
    new-instance v1, Lhv2;

    .line 158
    .line 159
    invoke-direct {v1, p0}, Lhv2;-><init>(Lrp2;)V

    .line 160
    .line 161
    .line 162
    iput-object v1, v4, Liw1;->l:Ljava/lang/Object;

    .line 163
    .line 164
    new-instance p0, Lyu2;

    .line 165
    .line 166
    invoke-direct {p0, v4}, Lyu2;-><init>(Liw1;)V

    .line 167
    .line 168
    .line 169
    new-instance v1, Lh5;

    .line 170
    .line 171
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 172
    .line 173
    .line 174
    iget-object v0, v0, Lmx0;->g:Lmg;

    .line 175
    .line 176
    invoke-virtual {v0}, Lmg;->a()Z

    .line 177
    .line 178
    .line 179
    move-result v0

    .line 180
    if-eqz v0, :cond_6

    .line 181
    .line 182
    sget-object v0, Lsp2;->k:Lsp2;

    .line 183
    .line 184
    goto :goto_2

    .line 185
    :cond_6
    sget-object v0, Lsp2;->j:Lsp2;

    .line 186
    .line 187
    :goto_2
    iput-object v0, v1, Lh5;->k:Ljava/lang/Object;

    .line 188
    .line 189
    iput-object p0, v1, Lh5;->l:Ljava/lang/Object;

    .line 190
    .line 191
    new-instance p0, La0;

    .line 192
    .line 193
    invoke-direct {p0, v1, v2}, La0;-><init>(Lh5;I)V

    .line 194
    .line 195
    .line 196
    return-object p0

    .line 197
    :cond_7
    invoke-static {p0}, Lxa2;->f(Ljava/lang/Object;)V

    .line 198
    .line 199
    .line 200
    throw p0

    .line 201
    :cond_8
    invoke-static {p0}, Lxa2;->f(Ljava/lang/Object;)V

    .line 202
    .line 203
    .line 204
    throw p0
.end method
