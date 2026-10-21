.class public final Ltm;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lpk0;
.implements Lrd0;
.implements Lkq;


# instance fields
.field public final a:Lrw0;

.field public final b:Lxx0;

.field public final c:Lyx0;

.field public final d:Lh5;

.field public final e:Landroid/util/SparseArray;

.field public f:Lf80;

.field public g:Lrk0;

.field public h:Ltw0;

.field public i:Z


# direct methods
.method public constructor <init>(Lrw0;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Ltm;->a:Lrw0;

    .line 8
    .line 9
    new-instance p1, Lf80;

    .line 10
    .line 11
    invoke-static {}, Lb11;->u()Landroid/os/Looper;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    invoke-direct {p1, v0}, Lf80;-><init>(Ljava/lang/Thread;)V

    .line 20
    .line 21
    .line 22
    iput-object p1, p0, Ltm;->f:Lf80;

    .line 23
    .line 24
    new-instance p1, Lxx0;

    .line 25
    .line 26
    invoke-direct {p1}, Lxx0;-><init>()V

    .line 27
    .line 28
    .line 29
    iput-object p1, p0, Ltm;->b:Lxx0;

    .line 30
    .line 31
    new-instance v0, Lyx0;

    .line 32
    .line 33
    invoke-direct {v0}, Lyx0;-><init>()V

    .line 34
    .line 35
    .line 36
    iput-object v0, p0, Ltm;->c:Lyx0;

    .line 37
    .line 38
    new-instance v0, Lh5;

    .line 39
    .line 40
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 41
    .line 42
    .line 43
    iput-object p1, v0, Lh5;->c:Ljava/lang/Object;

    .line 44
    .line 45
    sget-object p1, Lv40;->j:Ls40;

    .line 46
    .line 47
    sget-object p1, Lzn0;->m:Lzn0;

    .line 48
    .line 49
    iput-object p1, v0, Lh5;->j:Ljava/lang/Object;

    .line 50
    .line 51
    sget-object p1, Leo0;->o:Leo0;

    .line 52
    .line 53
    iput-object p1, v0, Lh5;->k:Ljava/lang/Object;

    .line 54
    .line 55
    iput-object v0, p0, Ltm;->d:Lh5;

    .line 56
    .line 57
    new-instance p1, Landroid/util/SparseArray;

    .line 58
    .line 59
    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    .line 60
    .line 61
    .line 62
    iput-object p1, p0, Ltm;->e:Landroid/util/SparseArray;

    .line 63
    .line 64
    return-void
.end method


# virtual methods
.method public final a(ILmd0;Lbd0;)V
    .locals 1

    .line 1
    invoke-virtual {p0, p1, p2}, Ltm;->j(ILmd0;)Lx3;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    new-instance p2, Lqm;

    .line 6
    .line 7
    const/4 v0, 0x0

    .line 8
    invoke-direct {p2, v0, p1, p3}, Lqm;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 9
    .line 10
    .line 11
    const/16 p3, 0x3ec

    .line 12
    .line 13
    invoke-virtual {p0, p1, p3, p2}, Ltm;->l(Lx3;ILc80;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public final b(ILmd0;Lbd0;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2}, Ltm;->j(ILmd0;)Lx3;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    new-instance p2, Lnm;

    .line 6
    .line 7
    const/16 p3, 0x14

    .line 8
    .line 9
    invoke-direct {p2, p3}, Lnm;-><init>(I)V

    .line 10
    .line 11
    .line 12
    const/16 p3, 0x3ed

    .line 13
    .line 14
    invoke-virtual {p0, p1, p3, p2}, Ltm;->l(Lx3;ILc80;)V

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public final c(ILmd0;Ln80;Lbd0;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2}, Ltm;->j(ILmd0;)Lx3;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    new-instance p2, Lnm;

    .line 6
    .line 7
    const/16 p3, 0x1c

    .line 8
    .line 9
    invoke-direct {p2, p3}, Lnm;-><init>(I)V

    .line 10
    .line 11
    .line 12
    const/16 p3, 0x3ea

    .line 13
    .line 14
    invoke-virtual {p0, p1, p3, p2}, Ltm;->l(Lx3;ILc80;)V

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public final d(ILmd0;Ln80;Lbd0;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2}, Ltm;->j(ILmd0;)Lx3;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    new-instance p2, Lnm;

    .line 6
    .line 7
    const/16 p3, 0x1d

    .line 8
    .line 9
    invoke-direct {p2, p3}, Lnm;-><init>(I)V

    .line 10
    .line 11
    .line 12
    const/16 p3, 0x3e9

    .line 13
    .line 14
    invoke-virtual {p0, p1, p3, p2}, Ltm;->l(Lx3;ILc80;)V

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public final e(ILmd0;Ln80;Lbd0;Ljava/io/IOException;Z)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2}, Ltm;->j(ILmd0;)Lx3;

    .line 2
    .line 3
    .line 4
    move-result-object p2

    .line 5
    new-instance p1, Laa;

    .line 6
    .line 7
    invoke-direct/range {p1 .. p6}, Laa;-><init>(Lx3;Ln80;Lbd0;Ljava/io/IOException;Z)V

    .line 8
    .line 9
    .line 10
    const/16 p3, 0x3eb

    .line 11
    .line 12
    invoke-virtual {p0, p2, p3, p1}, Ltm;->l(Lx3;ILc80;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method public final f(ILmd0;Ln80;Lbd0;I)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2}, Ltm;->j(ILmd0;)Lx3;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    new-instance p2, Lnm;

    .line 6
    .line 7
    const/16 p3, 0x17

    .line 8
    .line 9
    invoke-direct {p2, p3}, Lnm;-><init>(I)V

    .line 10
    .line 11
    .line 12
    const/16 p3, 0x3e8

    .line 13
    .line 14
    invoke-virtual {p0, p1, p3, p2}, Ltm;->l(Lx3;ILc80;)V

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public final g()Lx3;
    .locals 1

    .line 1
    iget-object v0, p0, Ltm;->d:Lh5;

    .line 2
    .line 3
    iget-object v0, v0, Lh5;->l:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v0, Lmd0;

    .line 6
    .line 7
    invoke-virtual {p0, v0}, Ltm;->h(Lmd0;)Lx3;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method

.method public final h(Lmd0;)Lx3;
    .locals 3

    .line 1
    iget-object v0, p0, Ltm;->g:Lrk0;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    const/4 v0, 0x0

    .line 7
    if-nez p1, :cond_0

    .line 8
    .line 9
    move-object v1, v0

    .line 10
    goto :goto_0

    .line 11
    :cond_0
    iget-object v1, p0, Ltm;->d:Lh5;

    .line 12
    .line 13
    iget-object v1, v1, Lh5;->k:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast v1, Leo0;

    .line 16
    .line 17
    invoke-virtual {v1, p1}, Leo0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    check-cast v1, Lzx0;

    .line 22
    .line 23
    :goto_0
    if-eqz p1, :cond_2

    .line 24
    .line 25
    if-nez v1, :cond_1

    .line 26
    .line 27
    goto :goto_1

    .line 28
    :cond_1
    iget-object v0, p1, Lmd0;->a:Ljava/lang/Object;

    .line 29
    .line 30
    iget-object v2, p0, Ltm;->b:Lxx0;

    .line 31
    .line 32
    invoke-virtual {v1, v0, v2}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    iget v0, v0, Lxx0;->c:I

    .line 37
    .line 38
    invoke-virtual {p0, v1, v0, p1}, Ltm;->i(Lzx0;ILmd0;)Lx3;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    return-object p0

    .line 43
    :cond_2
    :goto_1
    iget-object p1, p0, Ltm;->g:Lrk0;

    .line 44
    .line 45
    check-cast p1, Lqu;

    .line 46
    .line 47
    invoke-virtual {p1}, Lqu;->g()I

    .line 48
    .line 49
    .line 50
    move-result p1

    .line 51
    iget-object v1, p0, Ltm;->g:Lrk0;

    .line 52
    .line 53
    check-cast v1, Lqu;

    .line 54
    .line 55
    invoke-virtual {v1}, Lqu;->k()Lzx0;

    .line 56
    .line 57
    .line 58
    move-result-object v1

    .line 59
    invoke-virtual {v1}, Lzx0;->o()I

    .line 60
    .line 61
    .line 62
    move-result v2

    .line 63
    if-ge p1, v2, :cond_3

    .line 64
    .line 65
    goto :goto_2

    .line 66
    :cond_3
    sget-object v1, Lzx0;->a:Lwx0;

    .line 67
    .line 68
    :goto_2
    invoke-virtual {p0, v1, p1, v0}, Ltm;->i(Lzx0;ILmd0;)Lx3;

    .line 69
    .line 70
    .line 71
    move-result-object p0

    .line 72
    return-object p0
.end method

.method public final i(Lzx0;ILmd0;)Lx3;
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v3, p1

    .line 4
    .line 5
    move/from16 v4, p2

    .line 6
    .line 7
    invoke-virtual {v3}, Lzx0;->p()Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-eqz v1, :cond_0

    .line 12
    .line 13
    const/4 v1, 0x0

    .line 14
    move-object v5, v1

    .line 15
    goto :goto_0

    .line 16
    :cond_0
    move-object/from16 v5, p3

    .line 17
    .line 18
    :goto_0
    iget-object v1, v0, Ltm;->a:Lrw0;

    .line 19
    .line 20
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 24
    .line 25
    .line 26
    move-result-wide v1

    .line 27
    iget-object v6, v0, Ltm;->g:Lrk0;

    .line 28
    .line 29
    check-cast v6, Lqu;

    .line 30
    .line 31
    invoke-virtual {v6}, Lqu;->k()Lzx0;

    .line 32
    .line 33
    .line 34
    move-result-object v6

    .line 35
    invoke-virtual {v3, v6}, Lzx0;->equals(Ljava/lang/Object;)Z

    .line 36
    .line 37
    .line 38
    move-result v6

    .line 39
    if-eqz v6, :cond_1

    .line 40
    .line 41
    iget-object v6, v0, Ltm;->g:Lrk0;

    .line 42
    .line 43
    check-cast v6, Lqu;

    .line 44
    .line 45
    invoke-virtual {v6}, Lqu;->g()I

    .line 46
    .line 47
    .line 48
    move-result v6

    .line 49
    if-ne v4, v6, :cond_1

    .line 50
    .line 51
    const/4 v6, 0x1

    .line 52
    goto :goto_1

    .line 53
    :cond_1
    const/4 v6, 0x0

    .line 54
    :goto_1
    const-wide/16 v7, 0x0

    .line 55
    .line 56
    if-eqz v5, :cond_3

    .line 57
    .line 58
    invoke-virtual {v5}, Lmd0;->c()Z

    .line 59
    .line 60
    .line 61
    move-result v9

    .line 62
    if-eqz v9, :cond_3

    .line 63
    .line 64
    if-eqz v6, :cond_2

    .line 65
    .line 66
    iget-object v6, v0, Ltm;->g:Lrk0;

    .line 67
    .line 68
    check-cast v6, Lqu;

    .line 69
    .line 70
    invoke-virtual {v6}, Lqu;->e()I

    .line 71
    .line 72
    .line 73
    move-result v6

    .line 74
    iget v9, v5, Lmd0;->b:I

    .line 75
    .line 76
    if-ne v6, v9, :cond_2

    .line 77
    .line 78
    iget-object v6, v0, Ltm;->g:Lrk0;

    .line 79
    .line 80
    check-cast v6, Lqu;

    .line 81
    .line 82
    invoke-virtual {v6}, Lqu;->f()I

    .line 83
    .line 84
    .line 85
    move-result v6

    .line 86
    iget v9, v5, Lmd0;->c:I

    .line 87
    .line 88
    if-ne v6, v9, :cond_2

    .line 89
    .line 90
    iget-object v6, v0, Ltm;->g:Lrk0;

    .line 91
    .line 92
    check-cast v6, Lqu;

    .line 93
    .line 94
    invoke-virtual {v6}, Lqu;->i()J

    .line 95
    .line 96
    .line 97
    move-result-wide v7

    .line 98
    :cond_2
    :goto_2
    move-wide v6, v7

    .line 99
    goto :goto_3

    .line 100
    :cond_3
    if-eqz v6, :cond_4

    .line 101
    .line 102
    iget-object v6, v0, Ltm;->g:Lrk0;

    .line 103
    .line 104
    check-cast v6, Lqu;

    .line 105
    .line 106
    invoke-virtual {v6}, Lqu;->C()V

    .line 107
    .line 108
    .line 109
    iget-object v7, v6, Lqu;->Y:Ldk0;

    .line 110
    .line 111
    invoke-virtual {v6, v7}, Lqu;->d(Ldk0;)J

    .line 112
    .line 113
    .line 114
    move-result-wide v7

    .line 115
    goto :goto_2

    .line 116
    :cond_4
    invoke-virtual {v3}, Lzx0;->p()Z

    .line 117
    .line 118
    .line 119
    move-result v6

    .line 120
    if-eqz v6, :cond_5

    .line 121
    .line 122
    goto :goto_2

    .line 123
    :cond_5
    iget-object v6, v0, Ltm;->c:Lyx0;

    .line 124
    .line 125
    invoke-virtual {v3, v4, v6, v7, v8}, Lzx0;->m(ILyx0;J)Lyx0;

    .line 126
    .line 127
    .line 128
    move-result-object v6

    .line 129
    iget-wide v6, v6, Lyx0;->k:J

    .line 130
    .line 131
    invoke-static {v6, v7}, Lb11;->T(J)J

    .line 132
    .line 133
    .line 134
    move-result-wide v7

    .line 135
    goto :goto_2

    .line 136
    :goto_3
    iget-object v8, v0, Ltm;->d:Lh5;

    .line 137
    .line 138
    iget-object v8, v8, Lh5;->l:Ljava/lang/Object;

    .line 139
    .line 140
    move-object v10, v8

    .line 141
    check-cast v10, Lmd0;

    .line 142
    .line 143
    new-instance v8, Lx3;

    .line 144
    .line 145
    iget-object v9, v0, Ltm;->g:Lrk0;

    .line 146
    .line 147
    check-cast v9, Lqu;

    .line 148
    .line 149
    invoke-virtual {v9}, Lqu;->k()Lzx0;

    .line 150
    .line 151
    .line 152
    move-result-object v9

    .line 153
    iget-object v11, v0, Ltm;->g:Lrk0;

    .line 154
    .line 155
    check-cast v11, Lqu;

    .line 156
    .line 157
    invoke-virtual {v11}, Lqu;->g()I

    .line 158
    .line 159
    .line 160
    move-result v11

    .line 161
    iget-object v12, v0, Ltm;->g:Lrk0;

    .line 162
    .line 163
    check-cast v12, Lqu;

    .line 164
    .line 165
    invoke-virtual {v12}, Lqu;->i()J

    .line 166
    .line 167
    .line 168
    move-result-wide v12

    .line 169
    iget-object v0, v0, Ltm;->g:Lrk0;

    .line 170
    .line 171
    check-cast v0, Lqu;

    .line 172
    .line 173
    invoke-virtual {v0}, Lqu;->C()V

    .line 174
    .line 175
    .line 176
    iget-object v0, v0, Lqu;->Y:Ldk0;

    .line 177
    .line 178
    iget-wide v14, v0, Ldk0;->r:J

    .line 179
    .line 180
    invoke-static {v14, v15}, Lb11;->T(J)J

    .line 181
    .line 182
    .line 183
    move-result-wide v14

    .line 184
    move-object v0, v8

    .line 185
    move-object v8, v9

    .line 186
    move v9, v11

    .line 187
    move-wide v11, v12

    .line 188
    move-wide v13, v14

    .line 189
    invoke-direct/range {v0 .. v14}, Lx3;-><init>(JLzx0;ILmd0;JLzx0;ILmd0;JJ)V

    .line 190
    .line 191
    .line 192
    return-object v0
.end method

.method public final j(ILmd0;)Lx3;
    .locals 1

    .line 1
    iget-object v0, p0, Ltm;->g:Lrk0;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    if-eqz p2, :cond_1

    .line 7
    .line 8
    iget-object v0, p0, Ltm;->d:Lh5;

    .line 9
    .line 10
    iget-object v0, v0, Lh5;->k:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast v0, Leo0;

    .line 13
    .line 14
    invoke-virtual {v0, p2}, Leo0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    check-cast v0, Lzx0;

    .line 19
    .line 20
    if-eqz v0, :cond_0

    .line 21
    .line 22
    invoke-virtual {p0, p2}, Ltm;->h(Lmd0;)Lx3;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    return-object p0

    .line 27
    :cond_0
    sget-object v0, Lzx0;->a:Lwx0;

    .line 28
    .line 29
    invoke-virtual {p0, v0, p1, p2}, Ltm;->i(Lzx0;ILmd0;)Lx3;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    return-object p0

    .line 34
    :cond_1
    iget-object p2, p0, Ltm;->g:Lrk0;

    .line 35
    .line 36
    check-cast p2, Lqu;

    .line 37
    .line 38
    invoke-virtual {p2}, Lqu;->k()Lzx0;

    .line 39
    .line 40
    .line 41
    move-result-object p2

    .line 42
    invoke-virtual {p2}, Lzx0;->o()I

    .line 43
    .line 44
    .line 45
    move-result v0

    .line 46
    if-ge p1, v0, :cond_2

    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_2
    sget-object p2, Lzx0;->a:Lwx0;

    .line 50
    .line 51
    :goto_0
    const/4 v0, 0x0

    .line 52
    invoke-virtual {p0, p2, p1, v0}, Ltm;->i(Lzx0;ILmd0;)Lx3;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    return-object p0
.end method

.method public final k()Lx3;
    .locals 1

    .line 1
    iget-object v0, p0, Ltm;->d:Lh5;

    .line 2
    .line 3
    iget-object v0, v0, Lh5;->n:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v0, Lmd0;

    .line 6
    .line 7
    invoke-virtual {p0, v0}, Ltm;->h(Lmd0;)Lx3;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method

.method public final l(Lx3;ILc80;)V
    .locals 1

    .line 1
    iget-object v0, p0, Ltm;->e:Landroid/util/SparseArray;

    .line 2
    .line 3
    invoke-virtual {v0, p2, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Ltm;->f:Lf80;

    .line 7
    .line 8
    invoke-virtual {p0, p2, p3}, Lf80;->e(ILc80;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final m(Lqu;Landroid/os/Looper;)V
    .locals 10

    .line 1
    iget-object v0, p0, Ltm;->g:Lrk0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    const/4 v2, 0x0

    .line 5
    if-eqz v0, :cond_1

    .line 6
    .line 7
    iget-object v0, p0, Ltm;->d:Lh5;

    .line 8
    .line 9
    iget-object v0, v0, Lh5;->j:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v0, Lv40;

    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/util/AbstractCollection;->isEmpty()Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-eqz v0, :cond_0

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    move v0, v2

    .line 21
    goto :goto_1

    .line 22
    :cond_1
    :goto_0
    move v0, v1

    .line 23
    :goto_1
    invoke-static {v0}, Lza2;->p(Z)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 27
    .line 28
    .line 29
    iput-object p1, p0, Ltm;->g:Lrk0;

    .line 30
    .line 31
    const/4 v0, 0x0

    .line 32
    iget-object v3, p0, Ltm;->a:Lrw0;

    .line 33
    .line 34
    invoke-virtual {v3, p2, v0}, Lrw0;->a(Landroid/os/Looper;Landroid/os/Handler$Callback;)Ltw0;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    iput-object v0, p0, Ltm;->h:Ltw0;

    .line 39
    .line 40
    iget-object v0, p0, Ltm;->f:Lf80;

    .line 41
    .line 42
    new-instance v8, Lqm;

    .line 43
    .line 44
    invoke-direct {v8, v1, p0, p1}, Lqm;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 48
    .line 49
    .line 50
    iget-object v7, p0, Ltm;->a:Lrw0;

    .line 51
    .line 52
    if-nez v7, :cond_2

    .line 53
    .line 54
    move v1, v2

    .line 55
    :cond_2
    invoke-static {v1}, Lza2;->p(Z)V

    .line 56
    .line 57
    .line 58
    new-instance v3, Lf80;

    .line 59
    .line 60
    iget-object v4, v0, Lf80;->d:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 61
    .line 62
    invoke-virtual {p2}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    .line 63
    .line 64
    .line 65
    move-result-object v6

    .line 66
    iget-boolean v9, v0, Lf80;->i:Z

    .line 67
    .line 68
    move-object v5, p2

    .line 69
    invoke-direct/range {v3 .. v9}, Lf80;-><init>(Ljava/util/concurrent/CopyOnWriteArraySet;Landroid/os/Looper;Ljava/lang/Thread;Lrw0;Ld80;Z)V

    .line 70
    .line 71
    .line 72
    iput-object v3, p0, Ltm;->f:Lf80;

    .line 73
    .line 74
    return-void
.end method

.method public final onAudioSessionIdChanged(I)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Ltm;->k()Lx3;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    new-instance v0, Lnm;

    .line 6
    .line 7
    const/16 v1, 0x10

    .line 8
    .line 9
    invoke-direct {v0, v1}, Lnm;-><init>(I)V

    .line 10
    .line 11
    .line 12
    const/16 v1, 0x15

    .line 13
    .line 14
    invoke-virtual {p0, p1, v1, v0}, Ltm;->l(Lx3;ILc80;)V

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public final onAvailableCommandsChanged(Lnk0;)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Ltm;->g()Lx3;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    new-instance v0, Lsm;

    .line 6
    .line 7
    const/4 v1, 0x2

    .line 8
    invoke-direct {v0, v1}, Lsm;-><init>(I)V

    .line 9
    .line 10
    .line 11
    const/16 v1, 0xd

    .line 12
    .line 13
    invoke-virtual {p0, p1, v1, v0}, Ltm;->l(Lx3;ILc80;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public final onCues(Lhk;)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Ltm;->g()Lx3;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    new-instance v0, Lnm;

    .line 6
    .line 7
    const/4 v1, 0x7

    .line 8
    invoke-direct {v0, v1}, Lnm;-><init>(I)V

    .line 9
    .line 10
    .line 11
    const/16 v1, 0x1b

    .line 12
    .line 13
    invoke-virtual {p0, p1, v1, v0}, Ltm;->l(Lx3;ILc80;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public final onCues(Ljava/util/List;)V
    .locals 2

    .line 17
    invoke-virtual {p0}, Ltm;->g()Lx3;

    move-result-object v0

    .line 18
    new-instance v1, Lmm;

    invoke-direct {v1, v0, p1}, Lmm;-><init>(Lx3;Ljava/util/List;)V

    const/16 p1, 0x1b

    invoke-virtual {p0, v0, p1, v1}, Ltm;->l(Lx3;ILc80;)V

    return-void
.end method

.method public final onEvents(Lrk0;Lok0;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final onIsLoadingChanged(Z)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Ltm;->g()Lx3;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    new-instance v0, Lnm;

    .line 6
    .line 7
    const/16 v1, 0x1b

    .line 8
    .line 9
    invoke-direct {v0, v1}, Lnm;-><init>(I)V

    .line 10
    .line 11
    .line 12
    const/4 v1, 0x3

    .line 13
    invoke-virtual {p0, p1, v1, v0}, Ltm;->l(Lx3;ILc80;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public final onIsPlayingChanged(Z)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Ltm;->g()Lx3;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    new-instance v0, Lw9;

    .line 6
    .line 7
    const/16 v1, 0x18

    .line 8
    .line 9
    invoke-direct {v0, v1}, Lw9;-><init>(I)V

    .line 10
    .line 11
    .line 12
    const/4 v1, 0x7

    .line 13
    invoke-virtual {p0, p1, v1, v0}, Ltm;->l(Lx3;ILc80;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public final onLoadingChanged(Z)V
    .locals 0

    .line 1
    return-void
.end method

.method public final onMediaItemTransition(Lzc0;I)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Ltm;->g()Lx3;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    new-instance p2, Lsm;

    .line 6
    .line 7
    const/4 v0, 0x4

    .line 8
    invoke-direct {p2, v0}, Lsm;-><init>(I)V

    .line 9
    .line 10
    .line 11
    const/4 v0, 0x1

    .line 12
    invoke-virtual {p0, p1, v0, p2}, Ltm;->l(Lx3;ILc80;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method public final onMediaMetadataChanged(Led0;)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Ltm;->g()Lx3;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    new-instance v0, Lnm;

    .line 6
    .line 7
    const/16 v1, 0x12

    .line 8
    .line 9
    invoke-direct {v0, v1}, Lnm;-><init>(I)V

    .line 10
    .line 11
    .line 12
    const/16 v1, 0xe

    .line 13
    .line 14
    invoke-virtual {p0, p1, v1, v0}, Ltm;->l(Lx3;ILc80;)V

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public final onMetadata(Ldf0;)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Ltm;->g()Lx3;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    new-instance v0, Lw9;

    .line 6
    .line 7
    const/16 v1, 0x17

    .line 8
    .line 9
    invoke-direct {v0, v1}, Lw9;-><init>(I)V

    .line 10
    .line 11
    .line 12
    const/16 v1, 0x1c

    .line 13
    .line 14
    invoke-virtual {p0, p1, v1, v0}, Ltm;->l(Lx3;ILc80;)V

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public final onPlayWhenReadyChanged(ZI)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Ltm;->g()Lx3;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    new-instance p2, Lw9;

    .line 6
    .line 7
    const/16 v0, 0x1c

    .line 8
    .line 9
    invoke-direct {p2, v0}, Lw9;-><init>(I)V

    .line 10
    .line 11
    .line 12
    const/4 v0, 0x5

    .line 13
    invoke-virtual {p0, p1, v0, p2}, Ltm;->l(Lx3;ILc80;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public final onPlaybackParametersChanged(Lfk0;)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Ltm;->g()Lx3;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    new-instance v0, Lw9;

    .line 6
    .line 7
    const/16 v1, 0x15

    .line 8
    .line 9
    invoke-direct {v0, v1}, Lw9;-><init>(I)V

    .line 10
    .line 11
    .line 12
    const/16 v1, 0xc

    .line 13
    .line 14
    invoke-virtual {p0, p1, v1, v0}, Ltm;->l(Lx3;ILc80;)V

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public final onPlaybackStateChanged(I)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Ltm;->g()Lx3;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    new-instance v0, Lnm;

    .line 6
    .line 7
    const/4 v1, 0x2

    .line 8
    invoke-direct {v0, v1}, Lnm;-><init>(I)V

    .line 9
    .line 10
    .line 11
    const/4 v1, 0x4

    .line 12
    invoke-virtual {p0, p1, v1, v0}, Ltm;->l(Lx3;ILc80;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method public final onPlaybackSuppressionReasonChanged(I)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Ltm;->g()Lx3;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    new-instance v0, Lw9;

    .line 6
    .line 7
    const/16 v1, 0x1a

    .line 8
    .line 9
    invoke-direct {v0, v1}, Lw9;-><init>(I)V

    .line 10
    .line 11
    .line 12
    const/4 v1, 0x6

    .line 13
    invoke-virtual {p0, p1, v1, v0}, Ltm;->l(Lx3;ILc80;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public final onPlayerError(Lck0;)V
    .locals 3

    .line 1
    instance-of v0, p1, Lzt;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p1

    .line 6
    check-cast v0, Lzt;

    .line 7
    .line 8
    iget-object v0, v0, Lzt;->p:Lmd0;

    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    invoke-virtual {p0, v0}, Ltm;->h(Lmd0;)Lx3;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    goto :goto_0

    .line 17
    :cond_0
    invoke-virtual {p0}, Ltm;->g()Lx3;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    :goto_0
    new-instance v1, Laa;

    .line 22
    .line 23
    const/4 v2, 0x4

    .line 24
    invoke-direct {v1, v0, p1, v2}, Laa;-><init>(Lx3;Ljava/lang/Object;I)V

    .line 25
    .line 26
    .line 27
    const/16 p1, 0xa

    .line 28
    .line 29
    invoke-virtual {p0, v0, p1, v1}, Ltm;->l(Lx3;ILc80;)V

    .line 30
    .line 31
    .line 32
    return-void
.end method

.method public final onPlayerErrorChanged(Lck0;)V
    .locals 2

    .line 1
    instance-of v0, p1, Lzt;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    check-cast p1, Lzt;

    .line 6
    .line 7
    iget-object p1, p1, Lzt;->p:Lmd0;

    .line 8
    .line 9
    if-eqz p1, :cond_0

    .line 10
    .line 11
    invoke-virtual {p0, p1}, Ltm;->h(Lmd0;)Lx3;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    goto :goto_0

    .line 16
    :cond_0
    invoke-virtual {p0}, Ltm;->g()Lx3;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    :goto_0
    new-instance v0, Lw9;

    .line 21
    .line 22
    const/16 v1, 0x1b

    .line 23
    .line 24
    invoke-direct {v0, v1}, Lw9;-><init>(I)V

    .line 25
    .line 26
    .line 27
    const/16 v1, 0xa

    .line 28
    .line 29
    invoke-virtual {p0, p1, v1, v0}, Ltm;->l(Lx3;ILc80;)V

    .line 30
    .line 31
    .line 32
    return-void
.end method

.method public final onPlayerStateChanged(ZI)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Ltm;->g()Lx3;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    new-instance p2, Lw9;

    .line 6
    .line 7
    const/16 v0, 0x16

    .line 8
    .line 9
    invoke-direct {p2, v0}, Lw9;-><init>(I)V

    .line 10
    .line 11
    .line 12
    const/4 v0, -0x1

    .line 13
    invoke-virtual {p0, p1, v0, p2}, Ltm;->l(Lx3;ILc80;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public final onPositionDiscontinuity(I)V
    .locals 0

    .line 47
    return-void
.end method

.method public final onPositionDiscontinuity(Lqk0;Lqk0;I)V
    .locals 5

    .line 1
    const/4 v0, 0x1

    .line 2
    if-ne p3, v0, :cond_0

    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, Ltm;->i:Z

    .line 6
    .line 7
    :cond_0
    iget-object v0, p0, Ltm;->g:Lrk0;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    iget-object v1, p0, Ltm;->d:Lh5;

    .line 13
    .line 14
    iget-object v2, v1, Lh5;->j:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast v2, Lv40;

    .line 17
    .line 18
    iget-object v3, v1, Lh5;->m:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast v3, Lmd0;

    .line 21
    .line 22
    iget-object v4, v1, Lh5;->c:Ljava/lang/Object;

    .line 23
    .line 24
    check-cast v4, Lxx0;

    .line 25
    .line 26
    invoke-static {v0, v2, v3, v4}, Lh5;->f(Lrk0;Lv40;Lmd0;Lxx0;)Lmd0;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    iput-object v0, v1, Lh5;->l:Ljava/lang/Object;

    .line 31
    .line 32
    invoke-virtual {p0}, Ltm;->g()Lx3;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    new-instance v1, Lom;

    .line 37
    .line 38
    invoke-direct {v1, v0, p3, p1, p2}, Lom;-><init>(Lx3;ILqk0;Lqk0;)V

    .line 39
    .line 40
    .line 41
    const/16 p1, 0xb

    .line 42
    .line 43
    invoke-virtual {p0, v0, p1, v1}, Ltm;->l(Lx3;ILc80;)V

    .line 44
    .line 45
    .line 46
    return-void
.end method

.method public final onRenderedFirstFrame()V
    .locals 0

    .line 1
    return-void
.end method

.method public final onSkipSilenceEnabledChanged(Z)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Ltm;->k()Lx3;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    new-instance v0, Lnm;

    .line 6
    .line 7
    const/16 v1, 0x18

    .line 8
    .line 9
    invoke-direct {v0, v1}, Lnm;-><init>(I)V

    .line 10
    .line 11
    .line 12
    const/16 v1, 0x17

    .line 13
    .line 14
    invoke-virtual {p0, p1, v1, v0}, Ltm;->l(Lx3;ILc80;)V

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public final onSurfaceSizeChanged(II)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Ltm;->k()Lx3;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    new-instance p2, Lnm;

    .line 6
    .line 7
    const/4 v0, 0x5

    .line 8
    invoke-direct {p2, v0}, Lnm;-><init>(I)V

    .line 9
    .line 10
    .line 11
    const/16 v0, 0x18

    .line 12
    .line 13
    invoke-virtual {p0, p1, v0, p2}, Ltm;->l(Lx3;ILc80;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public final onTimelineChanged(Lzx0;I)V
    .locals 3

    .line 1
    iget-object p1, p0, Ltm;->g:Lrk0;

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    iget-object p2, p0, Ltm;->d:Lh5;

    .line 7
    .line 8
    iget-object v0, p2, Lh5;->j:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v0, Lv40;

    .line 11
    .line 12
    iget-object v1, p2, Lh5;->m:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast v1, Lmd0;

    .line 15
    .line 16
    iget-object v2, p2, Lh5;->c:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast v2, Lxx0;

    .line 19
    .line 20
    invoke-static {p1, v0, v1, v2}, Lh5;->f(Lrk0;Lv40;Lmd0;Lxx0;)Lmd0;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    iput-object v0, p2, Lh5;->l:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast p1, Lqu;

    .line 27
    .line 28
    invoke-virtual {p1}, Lqu;->k()Lzx0;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    invoke-virtual {p2, p1}, Lh5;->k(Lzx0;)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0}, Ltm;->g()Lx3;

    .line 36
    .line 37
    .line 38
    move-result-object p1

    .line 39
    new-instance p2, Lsm;

    .line 40
    .line 41
    const/4 v0, 0x3

    .line 42
    invoke-direct {p2, v0}, Lsm;-><init>(I)V

    .line 43
    .line 44
    .line 45
    const/4 v0, 0x0

    .line 46
    invoke-virtual {p0, p1, v0, p2}, Ltm;->l(Lx3;ILc80;)V

    .line 47
    .line 48
    .line 49
    return-void
.end method

.method public final onTracksChanged(Liz0;)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Ltm;->g()Lx3;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    new-instance v0, Lnm;

    .line 6
    .line 7
    const/4 v1, 0x1

    .line 8
    invoke-direct {v0, v1}, Lnm;-><init>(I)V

    .line 9
    .line 10
    .line 11
    const/4 v1, 0x2

    .line 12
    invoke-virtual {p0, p1, v1, v0}, Ltm;->l(Lx3;ILc80;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method public final onVideoSizeChanged(Lg21;)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Ltm;->k()Lx3;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    new-instance v1, Lrm;

    .line 6
    .line 7
    invoke-direct {v1, v0, p1}, Lrm;-><init>(Lx3;Lg21;)V

    .line 8
    .line 9
    .line 10
    const/16 p1, 0x19

    .line 11
    .line 12
    invoke-virtual {p0, v0, p1, v1}, Ltm;->l(Lx3;ILc80;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method
