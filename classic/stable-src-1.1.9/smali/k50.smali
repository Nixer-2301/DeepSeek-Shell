.class public final Lk50;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public volatile a:Landroid/graphics/Bitmap;

.field public final b:I

.field public final c:I

.field public final d:I


# direct methods
.method public constructor <init>(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Lxa2;->f(Ljava/lang/Object;)V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lk50;->a:Landroid/graphics/Bitmap;

    .line 8
    .line 9
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    iput v0, p0, Lk50;->b:I

    .line 14
    .line 15
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    .line 16
    .line 17
    .line 18
    move-result p1

    .line 19
    iput p1, p0, Lk50;->c:I

    .line 20
    .line 21
    const/4 p1, -0x1

    .line 22
    iput p1, p0, Lk50;->d:I

    .line 23
    .line 24
    return-void
.end method

.method public static a(Landroid/graphics/Bitmap;)Lk50;
    .locals 17

    .line 1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    new-instance v2, Lk50;

    .line 6
    .line 7
    move-object/from16 v3, p0

    .line 8
    .line 9
    invoke-direct {v2, v3}, Lk50;-><init>(Landroid/graphics/Bitmap;)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    .line 13
    .line 14
    .line 15
    move-result v4

    .line 16
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    .line 17
    .line 18
    .line 19
    move-result v5

    .line 20
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getAllocationByteCount()I

    .line 21
    .line 22
    .line 23
    move-result v3

    .line 24
    const-class v6, Llm2;

    .line 25
    .line 26
    monitor-enter v6

    .line 27
    :try_start_0
    new-instance v7, Ldl2;

    .line 28
    .line 29
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 30
    .line 31
    .line 32
    const-class v8, Llm2;

    .line 33
    .line 34
    monitor-enter v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 35
    :try_start_1
    sget-object v9, Llm2;->a:Lim2;

    .line 36
    .line 37
    const/4 v10, 0x0

    .line 38
    if-nez v9, :cond_0

    .line 39
    .line 40
    new-instance v9, Lim2;

    .line 41
    .line 42
    invoke-direct {v9, v10}, Lim2;-><init>(I)V

    .line 43
    .line 44
    .line 45
    sput-object v9, Llm2;->a:Lim2;

    .line 46
    .line 47
    goto :goto_0

    .line 48
    :catchall_0
    move-exception v0

    .line 49
    goto/16 :goto_3

    .line 50
    .line 51
    :cond_0
    :goto_0
    sget-object v9, Llm2;->a:Lim2;

    .line 52
    .line 53
    invoke-virtual {v9, v7}, Le0;->f(Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v7

    .line 57
    check-cast v7, Lvl2;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 58
    .line 59
    :try_start_2
    monitor-exit v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 60
    monitor-exit v6

    .line 61
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 62
    .line 63
    .line 64
    move-result-wide v8

    .line 65
    sub-long/2addr v8, v0

    .line 66
    sget-object v0, Ltd2;->j:Ltd2;

    .line 67
    .line 68
    iget-object v1, v7, Lvl2;->e:Lwz2;

    .line 69
    .line 70
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 71
    .line 72
    .line 73
    move-result-wide v11

    .line 74
    iget-object v6, v7, Lvl2;->i:Ljava/util/HashMap;

    .line 75
    .line 76
    invoke-virtual {v6, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object v13

    .line 80
    if-nez v13, :cond_1

    .line 81
    .line 82
    goto :goto_1

    .line 83
    :cond_1
    invoke-virtual {v6, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object v13

    .line 87
    check-cast v13, Ljava/lang/Long;

    .line 88
    .line 89
    invoke-virtual {v13}, Ljava/lang/Long;->longValue()J

    .line 90
    .line 91
    .line 92
    move-result-wide v13

    .line 93
    sub-long v13, v11, v13

    .line 94
    .line 95
    const-wide/16 v15, 0x7530

    .line 96
    .line 97
    cmp-long v13, v13, v15

    .line 98
    .line 99
    if-gtz v13, :cond_2

    .line 100
    .line 101
    return-object v2

    .line 102
    :cond_2
    :goto_1
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 103
    .line 104
    .line 105
    move-result-object v11

    .line 106
    invoke-virtual {v6, v0, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    new-instance v0, Lgr;

    .line 110
    .line 111
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 112
    .line 113
    .line 114
    sget-object v6, Lpc2;->j:Lpc2;

    .line 115
    .line 116
    iput-object v6, v0, Lgr;->k:Ljava/lang/Object;

    .line 117
    .line 118
    sget-object v6, Led2;->j:Led2;

    .line 119
    .line 120
    iput-object v6, v0, Lgr;->j:Ljava/lang/Object;

    .line 121
    .line 122
    const v6, 0x7fffffff

    .line 123
    .line 124
    .line 125
    and-int/2addr v3, v6

    .line 126
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 127
    .line 128
    .line 129
    move-result-object v3

    .line 130
    iput-object v3, v0, Lgr;->l:Ljava/lang/Object;

    .line 131
    .line 132
    and-int v3, v4, v6

    .line 133
    .line 134
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 135
    .line 136
    .line 137
    move-result-object v3

    .line 138
    iput-object v3, v0, Lgr;->n:Ljava/lang/Object;

    .line 139
    .line 140
    and-int v3, v5, v6

    .line 141
    .line 142
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 143
    .line 144
    .line 145
    move-result-object v3

    .line 146
    iput-object v3, v0, Lgr;->m:Ljava/lang/Object;

    .line 147
    .line 148
    const-wide v3, 0x7fffffffffffffffL

    .line 149
    .line 150
    .line 151
    .line 152
    .line 153
    and-long/2addr v3, v8

    .line 154
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 155
    .line 156
    .line 157
    move-result-object v3

    .line 158
    iput-object v3, v0, Lgr;->c:Ljava/lang/Object;

    .line 159
    .line 160
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 161
    .line 162
    .line 163
    move-result-object v3

    .line 164
    iput-object v3, v0, Lgr;->o:Ljava/lang/Object;

    .line 165
    .line 166
    new-instance v3, Lid2;

    .line 167
    .line 168
    invoke-direct {v3, v0}, Lid2;-><init>(Lgr;)V

    .line 169
    .line 170
    .line 171
    new-instance v0, Liw1;

    .line 172
    .line 173
    const/4 v4, 0x6

    .line 174
    invoke-direct {v0, v4}, Liw1;-><init>(I)V

    .line 175
    .line 176
    .line 177
    iput-object v3, v0, Liw1;->l:Ljava/lang/Object;

    .line 178
    .line 179
    new-instance v3, Lqz0;

    .line 180
    .line 181
    invoke-direct {v3, v0}, Lqz0;-><init>(Liw1;)V

    .line 182
    .line 183
    .line 184
    invoke-virtual {v1}, Lwz2;->g()Z

    .line 185
    .line 186
    .line 187
    move-result v0

    .line 188
    if-eqz v0, :cond_3

    .line 189
    .line 190
    invoke-virtual {v1}, Lwz2;->e()Ljava/lang/Object;

    .line 191
    .line 192
    .line 193
    move-result-object v0

    .line 194
    check-cast v0, Ljava/lang/String;

    .line 195
    .line 196
    goto :goto_2

    .line 197
    :cond_3
    sget-object v0, Lb70;->c:Lb70;

    .line 198
    .line 199
    iget-object v1, v7, Lvl2;->g:Ljava/lang/String;

    .line 200
    .line 201
    invoke-virtual {v0, v1}, Lb70;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 202
    .line 203
    .line 204
    move-result-object v0

    .line 205
    :goto_2
    sget-object v1, Lm92;->c:Lm92;

    .line 206
    .line 207
    new-instance v4, Lzn;

    .line 208
    .line 209
    invoke-direct {v4, v7, v3, v0}, Lzn;-><init>(Lvl2;Lqz0;Ljava/lang/String;)V

    .line 210
    .line 211
    .line 212
    invoke-virtual {v1, v4}, Lm92;->execute(Ljava/lang/Runnable;)V

    .line 213
    .line 214
    .line 215
    return-object v2

    .line 216
    :goto_3
    :try_start_3
    monitor-exit v8
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 217
    :try_start_4
    throw v0

    .line 218
    :goto_4
    monitor-exit v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 219
    throw v0

    .line 220
    :catchall_1
    move-exception v0

    .line 221
    goto :goto_4
.end method
