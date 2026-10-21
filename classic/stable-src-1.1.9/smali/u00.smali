.class public final Lu00;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lyr;


# instance fields
.field public final a:Lzr0;

.field public final b:Z

.field public final c:Z

.field public final d:Lvu;

.field public final e:Lvu;

.field public final f:Lvu;

.field public g:J

.field public final h:[Z

.field public i:Ljava/lang/String;

.field public j:Lbz0;

.field public k:Lt00;

.field public l:Z

.field public m:J

.field public n:Z

.field public final o:Lij0;


# direct methods
.method public constructor <init>(Lzr0;ZZ)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lu00;->a:Lzr0;

    .line 5
    .line 6
    iput-boolean p2, p0, Lu00;->b:Z

    .line 7
    .line 8
    iput-boolean p3, p0, Lu00;->c:Z

    .line 9
    .line 10
    const/4 p1, 0x3

    .line 11
    new-array p1, p1, [Z

    .line 12
    .line 13
    iput-object p1, p0, Lu00;->h:[Z

    .line 14
    .line 15
    new-instance p1, Lvu;

    .line 16
    .line 17
    const/4 p2, 0x7

    .line 18
    invoke-direct {p1, p2}, Lvu;-><init>(I)V

    .line 19
    .line 20
    .line 21
    iput-object p1, p0, Lu00;->d:Lvu;

    .line 22
    .line 23
    new-instance p1, Lvu;

    .line 24
    .line 25
    const/16 p2, 0x8

    .line 26
    .line 27
    invoke-direct {p1, p2}, Lvu;-><init>(I)V

    .line 28
    .line 29
    .line 30
    iput-object p1, p0, Lu00;->e:Lvu;

    .line 31
    .line 32
    new-instance p1, Lvu;

    .line 33
    .line 34
    const/4 p2, 0x6

    .line 35
    invoke-direct {p1, p2}, Lvu;-><init>(I)V

    .line 36
    .line 37
    .line 38
    iput-object p1, p0, Lu00;->f:Lvu;

    .line 39
    .line 40
    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    .line 41
    .line 42
    .line 43
    .line 44
    .line 45
    iput-wide p1, p0, Lu00;->m:J

    .line 46
    .line 47
    new-instance p1, Lij0;

    .line 48
    .line 49
    invoke-direct {p1}, Lij0;-><init>()V

    .line 50
    .line 51
    .line 52
    iput-object p1, p0, Lu00;->o:Lij0;

    .line 53
    .line 54
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    .line 1
    const-wide/16 v0, 0x0

    .line 2
    .line 3
    iput-wide v0, p0, Lu00;->g:J

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    iput-boolean v0, p0, Lu00;->n:Z

    .line 7
    .line 8
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    .line 9
    .line 10
    .line 11
    .line 12
    .line 13
    iput-wide v1, p0, Lu00;->m:J

    .line 14
    .line 15
    iget-object v1, p0, Lu00;->h:[Z

    .line 16
    .line 17
    invoke-static {v1}, Luu1;->a([Z)V

    .line 18
    .line 19
    .line 20
    iget-object v1, p0, Lu00;->d:Lvu;

    .line 21
    .line 22
    invoke-virtual {v1}, Lvu;->d()V

    .line 23
    .line 24
    .line 25
    iget-object v1, p0, Lu00;->e:Lvu;

    .line 26
    .line 27
    invoke-virtual {v1}, Lvu;->d()V

    .line 28
    .line 29
    .line 30
    iget-object v1, p0, Lu00;->f:Lvu;

    .line 31
    .line 32
    invoke-virtual {v1}, Lvu;->d()V

    .line 33
    .line 34
    .line 35
    iget-object v1, p0, Lu00;->a:Lzr0;

    .line 36
    .line 37
    iget-object v1, v1, Lzr0;->d:Lq4;

    .line 38
    .line 39
    invoke-virtual {v1, v0}, Lq4;->c(I)V

    .line 40
    .line 41
    .line 42
    iget-object p0, p0, Lu00;->k:Lt00;

    .line 43
    .line 44
    if-eqz p0, :cond_0

    .line 45
    .line 46
    iput-boolean v0, p0, Lt00;->k:Z

    .line 47
    .line 48
    iput-boolean v0, p0, Lt00;->o:Z

    .line 49
    .line 50
    iget-object p0, p0, Lt00;->n:Ls00;

    .line 51
    .line 52
    iput-boolean v0, p0, Ls00;->b:Z

    .line 53
    .line 54
    iput-boolean v0, p0, Ls00;->a:Z

    .line 55
    .line 56
    :cond_0
    return-void
.end method

.method public final b(Lij0;)V
    .locals 13

    .line 1
    iget-object v2, p0, Lu00;->j:Lbz0;

    .line 2
    .line 3
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    sget-object v2, Lb11;->a:Ljava/lang/String;

    .line 7
    .line 8
    iget v2, p1, Lij0;->b:I

    .line 9
    .line 10
    iget v7, p1, Lij0;->c:I

    .line 11
    .line 12
    iget-object v8, p1, Lij0;->a:[B

    .line 13
    .line 14
    iget-wide v3, p0, Lu00;->g:J

    .line 15
    .line 16
    invoke-virtual {p1}, Lij0;->a()I

    .line 17
    .line 18
    .line 19
    move-result v5

    .line 20
    int-to-long v5, v5

    .line 21
    add-long/2addr v3, v5

    .line 22
    iput-wide v3, p0, Lu00;->g:J

    .line 23
    .line 24
    iget-object v3, p0, Lu00;->j:Lbz0;

    .line 25
    .line 26
    invoke-virtual {p1}, Lij0;->a()I

    .line 27
    .line 28
    .line 29
    move-result v4

    .line 30
    const/4 v9, 0x0

    .line 31
    invoke-interface {v3, p1, v4, v9}, Lbz0;->b(Lij0;II)V

    .line 32
    .line 33
    .line 34
    :goto_0
    iget-object v1, p0, Lu00;->h:[Z

    .line 35
    .line 36
    invoke-static {v8, v2, v7, v1}, Luu1;->b([BII[Z)I

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    if-ne v1, v7, :cond_0

    .line 41
    .line 42
    invoke-virtual {p0, v8, v2, v7}, Lu00;->h([BII)V

    .line 43
    .line 44
    .line 45
    return-void

    .line 46
    :cond_0
    add-int/lit8 v3, v1, 0x3

    .line 47
    .line 48
    aget-byte v3, v8, v3

    .line 49
    .line 50
    and-int/lit8 v10, v3, 0x1f

    .line 51
    .line 52
    if-lez v1, :cond_1

    .line 53
    .line 54
    add-int/lit8 v3, v1, -0x1

    .line 55
    .line 56
    aget-byte v3, v8, v3

    .line 57
    .line 58
    if-nez v3, :cond_1

    .line 59
    .line 60
    add-int/lit8 v1, v1, -0x1

    .line 61
    .line 62
    const/4 v3, 0x4

    .line 63
    :goto_1
    move v11, v1

    .line 64
    move v12, v3

    .line 65
    goto :goto_2

    .line 66
    :cond_1
    const/4 v3, 0x3

    .line 67
    goto :goto_1

    .line 68
    :goto_2
    sub-int v1, v11, v2

    .line 69
    .line 70
    if-lez v1, :cond_2

    .line 71
    .line 72
    invoke-virtual {p0, v8, v2, v11}, Lu00;->h([BII)V

    .line 73
    .line 74
    .line 75
    :cond_2
    sub-int v2, v7, v11

    .line 76
    .line 77
    iget-wide v3, p0, Lu00;->g:J

    .line 78
    .line 79
    int-to-long v5, v2

    .line 80
    sub-long/2addr v3, v5

    .line 81
    if-gez v1, :cond_3

    .line 82
    .line 83
    neg-int v1, v1

    .line 84
    goto :goto_3

    .line 85
    :cond_3
    move v1, v9

    .line 86
    :goto_3
    iget-wide v5, p0, Lu00;->m:J

    .line 87
    .line 88
    move v0, v2

    .line 89
    move v2, v1

    .line 90
    move v1, v0

    .line 91
    move-object v0, p0

    .line 92
    invoke-virtual/range {v0 .. v6}, Lu00;->g(IIJJ)V

    .line 93
    .line 94
    .line 95
    move-wide v2, v3

    .line 96
    iget-wide v4, p0, Lu00;->m:J

    .line 97
    .line 98
    move v1, v10

    .line 99
    invoke-virtual/range {v0 .. v5}, Lu00;->i(IJJ)V

    .line 100
    .line 101
    .line 102
    add-int v2, v11, v12

    .line 103
    .line 104
    goto :goto_0
.end method

.method public final c(IJ)V
    .locals 0

    .line 1
    iput-wide p2, p0, Lu00;->m:J

    .line 2
    .line 3
    iget-boolean p2, p0, Lu00;->n:Z

    .line 4
    .line 5
    and-int/lit8 p1, p1, 0x2

    .line 6
    .line 7
    if-eqz p1, :cond_0

    .line 8
    .line 9
    const/4 p1, 0x1

    .line 10
    goto :goto_0

    .line 11
    :cond_0
    const/4 p1, 0x0

    .line 12
    :goto_0
    or-int/2addr p1, p2

    .line 13
    iput-boolean p1, p0, Lu00;->n:Z

    .line 14
    .line 15
    return-void
.end method

.method public final e()V
    .locals 7

    .line 1
    iget-object v1, p0, Lu00;->j:Lbz0;

    .line 2
    .line 3
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    sget-object v1, Lb11;->a:Ljava/lang/String;

    .line 7
    .line 8
    iget-object v1, p0, Lu00;->a:Lzr0;

    .line 9
    .line 10
    iget-object v1, v1, Lzr0;->d:Lq4;

    .line 11
    .line 12
    const/4 v2, 0x0

    .line 13
    invoke-virtual {v1, v2}, Lq4;->c(I)V

    .line 14
    .line 15
    .line 16
    iget-wide v3, p0, Lu00;->g:J

    .line 17
    .line 18
    iget-wide v5, p0, Lu00;->m:J

    .line 19
    .line 20
    const/4 v1, 0x0

    .line 21
    move-object v0, p0

    .line 22
    invoke-virtual/range {v0 .. v6}, Lu00;->g(IIJJ)V

    .line 23
    .line 24
    .line 25
    iget-wide v2, p0, Lu00;->g:J

    .line 26
    .line 27
    const/16 v1, 0x9

    .line 28
    .line 29
    iget-wide v4, p0, Lu00;->m:J

    .line 30
    .line 31
    invoke-virtual/range {v0 .. v5}, Lu00;->i(IJJ)V

    .line 32
    .line 33
    .line 34
    iget-wide v3, p0, Lu00;->g:J

    .line 35
    .line 36
    const/4 v2, 0x0

    .line 37
    iget-wide v5, p0, Lu00;->m:J

    .line 38
    .line 39
    const/4 v1, 0x0

    .line 40
    invoke-virtual/range {v0 .. v6}, Lu00;->g(IIJJ)V

    .line 41
    .line 42
    .line 43
    return-void
.end method

.method public final f(Ldv;Ltz0;)V
    .locals 4

    .line 1
    invoke-virtual {p2}, Ltz0;->a()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p2}, Ltz0;->b()V

    .line 5
    .line 6
    .line 7
    iget-object v0, p2, Ltz0;->e:Ljava/lang/String;

    .line 8
    .line 9
    iput-object v0, p0, Lu00;->i:Ljava/lang/String;

    .line 10
    .line 11
    invoke-virtual {p2}, Ltz0;->b()V

    .line 12
    .line 13
    .line 14
    iget v0, p2, Ltz0;->d:I

    .line 15
    .line 16
    const/4 v1, 0x2

    .line 17
    invoke-interface {p1, v0, v1}, Ldv;->n(II)Lbz0;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    iput-object v0, p0, Lu00;->j:Lbz0;

    .line 22
    .line 23
    new-instance v1, Lt00;

    .line 24
    .line 25
    iget-boolean v2, p0, Lu00;->b:Z

    .line 26
    .line 27
    iget-boolean v3, p0, Lu00;->c:Z

    .line 28
    .line 29
    invoke-direct {v1, v0, v2, v3}, Lt00;-><init>(Lbz0;ZZ)V

    .line 30
    .line 31
    .line 32
    iput-object v1, p0, Lu00;->k:Lt00;

    .line 33
    .line 34
    iget-object p0, p0, Lu00;->a:Lzr0;

    .line 35
    .line 36
    invoke-virtual {p0, p1, p2}, Lzr0;->b(Ldv;Ltz0;)V

    .line 37
    .line 38
    .line 39
    return-void
.end method

.method public final g(IIJJ)V
    .locals 22

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move/from16 v1, p2

    .line 4
    .line 5
    iget-object v2, v0, Lu00;->a:Lzr0;

    .line 6
    .line 7
    iget-object v2, v2, Lzr0;->d:Lq4;

    .line 8
    .line 9
    iget-boolean v3, v0, Lu00;->l:Z

    .line 10
    .line 11
    const/4 v4, 0x4

    .line 12
    if-eqz v3, :cond_0

    .line 13
    .line 14
    iget-object v3, v0, Lu00;->k:Lt00;

    .line 15
    .line 16
    iget-boolean v3, v3, Lt00;->c:Z

    .line 17
    .line 18
    if-eqz v3, :cond_3

    .line 19
    .line 20
    :cond_0
    iget-object v3, v0, Lu00;->d:Lvu;

    .line 21
    .line 22
    invoke-virtual {v3, v1}, Lvu;->b(I)Z

    .line 23
    .line 24
    .line 25
    iget-object v6, v0, Lu00;->e:Lvu;

    .line 26
    .line 27
    invoke-virtual {v6, v1}, Lvu;->b(I)Z

    .line 28
    .line 29
    .line 30
    iget-boolean v7, v0, Lu00;->l:Z

    .line 31
    .line 32
    iget-boolean v8, v3, Lvu;->c:Z

    .line 33
    .line 34
    const/4 v9, 0x3

    .line 35
    if-nez v7, :cond_1

    .line 36
    .line 37
    if-eqz v8, :cond_3

    .line 38
    .line 39
    iget-boolean v7, v6, Lvu;->c:Z

    .line 40
    .line 41
    if-eqz v7, :cond_3

    .line 42
    .line 43
    new-instance v7, Ljava/util/ArrayList;

    .line 44
    .line 45
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 46
    .line 47
    .line 48
    iget-object v8, v3, Lvu;->e:Ljava/lang/Object;

    .line 49
    .line 50
    check-cast v8, [B

    .line 51
    .line 52
    iget v10, v3, Lvu;->d:I

    .line 53
    .line 54
    invoke-static {v8, v10}, Ljava/util/Arrays;->copyOf([BI)[B

    .line 55
    .line 56
    .line 57
    move-result-object v8

    .line 58
    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 59
    .line 60
    .line 61
    iget-object v8, v6, Lvu;->e:Ljava/lang/Object;

    .line 62
    .line 63
    check-cast v8, [B

    .line 64
    .line 65
    iget v10, v6, Lvu;->d:I

    .line 66
    .line 67
    invoke-static {v8, v10}, Ljava/util/Arrays;->copyOf([BI)[B

    .line 68
    .line 69
    .line 70
    move-result-object v8

    .line 71
    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 72
    .line 73
    .line 74
    iget-object v8, v3, Lvu;->e:Ljava/lang/Object;

    .line 75
    .line 76
    check-cast v8, [B

    .line 77
    .line 78
    iget v10, v3, Lvu;->d:I

    .line 79
    .line 80
    invoke-static {v8, v9, v10}, Luu1;->i([BII)Lah0;

    .line 81
    .line 82
    .line 83
    move-result-object v8

    .line 84
    iget v9, v8, Lah0;->s:I

    .line 85
    .line 86
    iget-object v10, v6, Lvu;->e:Ljava/lang/Object;

    .line 87
    .line 88
    check-cast v10, [B

    .line 89
    .line 90
    iget v11, v6, Lvu;->d:I

    .line 91
    .line 92
    new-instance v12, Lmb;

    .line 93
    .line 94
    invoke-direct {v12, v10, v4, v11}, Lmb;-><init>([BII)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {v12}, Lmb;->j()I

    .line 98
    .line 99
    .line 100
    move-result v10

    .line 101
    invoke-virtual {v12}, Lmb;->j()I

    .line 102
    .line 103
    .line 104
    move-result v11

    .line 105
    invoke-virtual {v12}, Lmb;->n()V

    .line 106
    .line 107
    .line 108
    invoke-virtual {v12}, Lmb;->h()Z

    .line 109
    .line 110
    .line 111
    move-result v12

    .line 112
    new-instance v13, Lzg0;

    .line 113
    .line 114
    invoke-direct {v13, v10, v11, v12}, Lzg0;-><init>(IIZ)V

    .line 115
    .line 116
    .line 117
    iget v11, v8, Lah0;->a:I

    .line 118
    .line 119
    iget v12, v8, Lah0;->b:I

    .line 120
    .line 121
    iget v14, v8, Lah0;->c:I

    .line 122
    .line 123
    sget-object v15, Ljh;->a:[B

    .line 124
    .line 125
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 126
    .line 127
    .line 128
    move-result-object v11

    .line 129
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 130
    .line 131
    .line 132
    move-result-object v12

    .line 133
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 134
    .line 135
    .line 136
    move-result-object v14

    .line 137
    filled-new-array {v11, v12, v14}, [Ljava/lang/Object;

    .line 138
    .line 139
    .line 140
    move-result-object v11

    .line 141
    const-string v12, "avc1.%02X%02X%02X"

    .line 142
    .line 143
    invoke-static {v12, v11}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 144
    .line 145
    .line 146
    move-result-object v11

    .line 147
    iget-object v12, v0, Lu00;->j:Lbz0;

    .line 148
    .line 149
    new-instance v14, Lkw;

    .line 150
    .line 151
    invoke-direct {v14}, Lkw;-><init>()V

    .line 152
    .line 153
    .line 154
    iget-object v15, v0, Lu00;->i:Ljava/lang/String;

    .line 155
    .line 156
    iput-object v15, v14, Lkw;->a:Ljava/lang/String;

    .line 157
    .line 158
    const-string v15, "video/mp2t"

    .line 159
    .line 160
    invoke-static {v15}, Lnf0;->m(Ljava/lang/String;)Ljava/lang/String;

    .line 161
    .line 162
    .line 163
    move-result-object v15

    .line 164
    iput-object v15, v14, Lkw;->m:Ljava/lang/String;

    .line 165
    .line 166
    const-string v15, "video/avc"

    .line 167
    .line 168
    invoke-static {v15}, Lnf0;->m(Ljava/lang/String;)Ljava/lang/String;

    .line 169
    .line 170
    .line 171
    move-result-object v15

    .line 172
    iput-object v15, v14, Lkw;->n:Ljava/lang/String;

    .line 173
    .line 174
    iput-object v11, v14, Lkw;->j:Ljava/lang/String;

    .line 175
    .line 176
    iget v11, v8, Lah0;->e:I

    .line 177
    .line 178
    iput v11, v14, Lkw;->u:I

    .line 179
    .line 180
    iget v11, v8, Lah0;->f:I

    .line 181
    .line 182
    iput v11, v14, Lkw;->v:I

    .line 183
    .line 184
    iget v11, v8, Lah0;->p:I

    .line 185
    .line 186
    iget v15, v8, Lah0;->q:I

    .line 187
    .line 188
    iget v4, v8, Lah0;->r:I

    .line 189
    .line 190
    iget v5, v8, Lah0;->h:I

    .line 191
    .line 192
    add-int/lit8 v20, v5, 0x8

    .line 193
    .line 194
    iget v5, v8, Lah0;->i:I

    .line 195
    .line 196
    add-int/lit8 v21, v5, 0x8

    .line 197
    .line 198
    move/from16 v17, v15

    .line 199
    .line 200
    new-instance v15, Lnh;

    .line 201
    .line 202
    const/16 v19, 0x0

    .line 203
    .line 204
    move/from16 v18, v4

    .line 205
    .line 206
    move/from16 v16, v11

    .line 207
    .line 208
    invoke-direct/range {v15 .. v21}, Lnh;-><init>(III[BII)V

    .line 209
    .line 210
    .line 211
    iput-object v15, v14, Lkw;->F:Lnh;

    .line 212
    .line 213
    iget v4, v8, Lah0;->g:F

    .line 214
    .line 215
    iput v4, v14, Lkw;->C:F

    .line 216
    .line 217
    iput-object v7, v14, Lkw;->q:Ljava/util/List;

    .line 218
    .line 219
    iput v9, v14, Lkw;->p:I

    .line 220
    .line 221
    new-instance v4, Llw;

    .line 222
    .line 223
    invoke-direct {v4, v14}, Llw;-><init>(Lkw;)V

    .line 224
    .line 225
    .line 226
    invoke-interface {v12, v4}, Lbz0;->d(Llw;)V

    .line 227
    .line 228
    .line 229
    const/4 v4, 0x1

    .line 230
    iput-boolean v4, v0, Lu00;->l:Z

    .line 231
    .line 232
    invoke-virtual {v2, v9}, Lq4;->k(I)V

    .line 233
    .line 234
    .line 235
    iget-object v4, v0, Lu00;->k:Lt00;

    .line 236
    .line 237
    iget-object v4, v4, Lt00;->d:Landroid/util/SparseArray;

    .line 238
    .line 239
    iget v5, v8, Lah0;->d:I

    .line 240
    .line 241
    invoke-virtual {v4, v5, v8}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 242
    .line 243
    .line 244
    iget-object v4, v0, Lu00;->k:Lt00;

    .line 245
    .line 246
    iget-object v4, v4, Lt00;->e:Landroid/util/SparseArray;

    .line 247
    .line 248
    invoke-virtual {v4, v10, v13}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 249
    .line 250
    .line 251
    invoke-virtual {v3}, Lvu;->d()V

    .line 252
    .line 253
    .line 254
    invoke-virtual {v6}, Lvu;->d()V

    .line 255
    .line 256
    .line 257
    goto :goto_0

    .line 258
    :cond_1
    if-eqz v8, :cond_2

    .line 259
    .line 260
    iget-object v4, v3, Lvu;->e:Ljava/lang/Object;

    .line 261
    .line 262
    check-cast v4, [B

    .line 263
    .line 264
    iget v5, v3, Lvu;->d:I

    .line 265
    .line 266
    invoke-static {v4, v9, v5}, Luu1;->i([BII)Lah0;

    .line 267
    .line 268
    .line 269
    move-result-object v4

    .line 270
    iget v5, v4, Lah0;->s:I

    .line 271
    .line 272
    invoke-virtual {v2, v5}, Lq4;->k(I)V

    .line 273
    .line 274
    .line 275
    iget-object v5, v0, Lu00;->k:Lt00;

    .line 276
    .line 277
    iget-object v5, v5, Lt00;->d:Landroid/util/SparseArray;

    .line 278
    .line 279
    iget v6, v4, Lah0;->d:I

    .line 280
    .line 281
    invoke-virtual {v5, v6, v4}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 282
    .line 283
    .line 284
    invoke-virtual {v3}, Lvu;->d()V

    .line 285
    .line 286
    .line 287
    goto :goto_0

    .line 288
    :cond_2
    iget-boolean v3, v6, Lvu;->c:Z

    .line 289
    .line 290
    if-eqz v3, :cond_3

    .line 291
    .line 292
    iget-object v3, v6, Lvu;->e:Ljava/lang/Object;

    .line 293
    .line 294
    check-cast v3, [B

    .line 295
    .line 296
    iget v4, v6, Lvu;->d:I

    .line 297
    .line 298
    new-instance v5, Lmb;

    .line 299
    .line 300
    const/4 v7, 0x4

    .line 301
    invoke-direct {v5, v3, v7, v4}, Lmb;-><init>([BII)V

    .line 302
    .line 303
    .line 304
    invoke-virtual {v5}, Lmb;->j()I

    .line 305
    .line 306
    .line 307
    move-result v3

    .line 308
    invoke-virtual {v5}, Lmb;->j()I

    .line 309
    .line 310
    .line 311
    move-result v4

    .line 312
    invoke-virtual {v5}, Lmb;->n()V

    .line 313
    .line 314
    .line 315
    invoke-virtual {v5}, Lmb;->h()Z

    .line 316
    .line 317
    .line 318
    move-result v5

    .line 319
    new-instance v7, Lzg0;

    .line 320
    .line 321
    invoke-direct {v7, v3, v4, v5}, Lzg0;-><init>(IIZ)V

    .line 322
    .line 323
    .line 324
    iget-object v4, v0, Lu00;->k:Lt00;

    .line 325
    .line 326
    iget-object v4, v4, Lt00;->e:Landroid/util/SparseArray;

    .line 327
    .line 328
    invoke-virtual {v4, v3, v7}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 329
    .line 330
    .line 331
    invoke-virtual {v6}, Lvu;->d()V

    .line 332
    .line 333
    .line 334
    :cond_3
    :goto_0
    iget-object v3, v0, Lu00;->f:Lvu;

    .line 335
    .line 336
    invoke-virtual {v3, v1}, Lvu;->b(I)Z

    .line 337
    .line 338
    .line 339
    move-result v1

    .line 340
    if-eqz v1, :cond_4

    .line 341
    .line 342
    iget-object v1, v3, Lvu;->e:Ljava/lang/Object;

    .line 343
    .line 344
    check-cast v1, [B

    .line 345
    .line 346
    iget v4, v3, Lvu;->d:I

    .line 347
    .line 348
    invoke-static {v4, v1}, Luu1;->k(I[B)I

    .line 349
    .line 350
    .line 351
    move-result v1

    .line 352
    iget-object v3, v3, Lvu;->e:Ljava/lang/Object;

    .line 353
    .line 354
    check-cast v3, [B

    .line 355
    .line 356
    iget-object v4, v0, Lu00;->o:Lij0;

    .line 357
    .line 358
    invoke-virtual {v4, v1, v3}, Lij0;->D(I[B)V

    .line 359
    .line 360
    .line 361
    const/4 v7, 0x4

    .line 362
    invoke-virtual {v4, v7}, Lij0;->F(I)V

    .line 363
    .line 364
    .line 365
    move-wide/from16 v5, p5

    .line 366
    .line 367
    invoke-virtual {v2, v5, v6, v4}, Lq4;->a(JLij0;)V

    .line 368
    .line 369
    .line 370
    :cond_4
    iget-object v1, v0, Lu00;->k:Lt00;

    .line 371
    .line 372
    iget-boolean v2, v0, Lu00;->l:Z

    .line 373
    .line 374
    iget v3, v1, Lt00;->i:I

    .line 375
    .line 376
    const/16 v4, 0x9

    .line 377
    .line 378
    const/4 v5, 0x0

    .line 379
    if-eq v3, v4, :cond_b

    .line 380
    .line 381
    iget-boolean v3, v1, Lt00;->c:Z

    .line 382
    .line 383
    if-eqz v3, :cond_e

    .line 384
    .line 385
    iget-object v3, v1, Lt00;->n:Ls00;

    .line 386
    .line 387
    iget-object v4, v1, Lt00;->m:Ls00;

    .line 388
    .line 389
    iget-boolean v6, v3, Ls00;->a:Z

    .line 390
    .line 391
    if-nez v6, :cond_5

    .line 392
    .line 393
    goto/16 :goto_3

    .line 394
    .line 395
    :cond_5
    iget-boolean v6, v4, Ls00;->a:Z

    .line 396
    .line 397
    if-nez v6, :cond_6

    .line 398
    .line 399
    goto :goto_1

    .line 400
    :cond_6
    iget-object v6, v3, Ls00;->c:Lah0;

    .line 401
    .line 402
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 403
    .line 404
    .line 405
    iget-object v7, v4, Ls00;->c:Lah0;

    .line 406
    .line 407
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 408
    .line 409
    .line 410
    iget v7, v7, Lah0;->m:I

    .line 411
    .line 412
    iget v8, v3, Ls00;->f:I

    .line 413
    .line 414
    iget v9, v4, Ls00;->f:I

    .line 415
    .line 416
    if-ne v8, v9, :cond_b

    .line 417
    .line 418
    iget v8, v3, Ls00;->g:I

    .line 419
    .line 420
    iget v9, v4, Ls00;->g:I

    .line 421
    .line 422
    if-ne v8, v9, :cond_b

    .line 423
    .line 424
    iget-boolean v8, v3, Ls00;->h:Z

    .line 425
    .line 426
    iget-boolean v9, v4, Ls00;->h:Z

    .line 427
    .line 428
    if-ne v8, v9, :cond_b

    .line 429
    .line 430
    iget-boolean v8, v3, Ls00;->i:Z

    .line 431
    .line 432
    if-eqz v8, :cond_7

    .line 433
    .line 434
    iget-boolean v8, v4, Ls00;->i:Z

    .line 435
    .line 436
    if-eqz v8, :cond_7

    .line 437
    .line 438
    iget-boolean v8, v3, Ls00;->j:Z

    .line 439
    .line 440
    iget-boolean v9, v4, Ls00;->j:Z

    .line 441
    .line 442
    if-ne v8, v9, :cond_b

    .line 443
    .line 444
    :cond_7
    iget v8, v3, Ls00;->d:I

    .line 445
    .line 446
    iget v9, v4, Ls00;->d:I

    .line 447
    .line 448
    if-eq v8, v9, :cond_8

    .line 449
    .line 450
    if-eqz v8, :cond_b

    .line 451
    .line 452
    if-eqz v9, :cond_b

    .line 453
    .line 454
    :cond_8
    iget v6, v6, Lah0;->m:I

    .line 455
    .line 456
    if-nez v6, :cond_9

    .line 457
    .line 458
    if-nez v7, :cond_9

    .line 459
    .line 460
    iget v8, v3, Ls00;->m:I

    .line 461
    .line 462
    iget v9, v4, Ls00;->m:I

    .line 463
    .line 464
    if-ne v8, v9, :cond_b

    .line 465
    .line 466
    iget v8, v3, Ls00;->n:I

    .line 467
    .line 468
    iget v9, v4, Ls00;->n:I

    .line 469
    .line 470
    if-ne v8, v9, :cond_b

    .line 471
    .line 472
    :cond_9
    const/4 v8, 0x1

    .line 473
    if-ne v6, v8, :cond_a

    .line 474
    .line 475
    if-ne v7, v8, :cond_a

    .line 476
    .line 477
    iget v6, v3, Ls00;->o:I

    .line 478
    .line 479
    iget v7, v4, Ls00;->o:I

    .line 480
    .line 481
    if-ne v6, v7, :cond_b

    .line 482
    .line 483
    iget v6, v3, Ls00;->p:I

    .line 484
    .line 485
    iget v7, v4, Ls00;->p:I

    .line 486
    .line 487
    if-ne v6, v7, :cond_b

    .line 488
    .line 489
    :cond_a
    iget-boolean v6, v3, Ls00;->k:Z

    .line 490
    .line 491
    iget-boolean v7, v4, Ls00;->k:Z

    .line 492
    .line 493
    if-ne v6, v7, :cond_b

    .line 494
    .line 495
    if-eqz v6, :cond_e

    .line 496
    .line 497
    iget v3, v3, Ls00;->l:I

    .line 498
    .line 499
    iget v4, v4, Ls00;->l:I

    .line 500
    .line 501
    if-eq v3, v4, :cond_e

    .line 502
    .line 503
    :cond_b
    :goto_1
    if-eqz v2, :cond_d

    .line 504
    .line 505
    iget-boolean v2, v1, Lt00;->o:Z

    .line 506
    .line 507
    if-eqz v2, :cond_d

    .line 508
    .line 509
    iget-wide v2, v1, Lt00;->j:J

    .line 510
    .line 511
    sub-long v6, p3, v2

    .line 512
    .line 513
    long-to-int v4, v6

    .line 514
    add-int v11, p1, v4

    .line 515
    .line 516
    iget-wide v7, v1, Lt00;->q:J

    .line 517
    .line 518
    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    .line 519
    .line 520
    .line 521
    .line 522
    .line 523
    cmp-long v4, v7, v9

    .line 524
    .line 525
    if-eqz v4, :cond_d

    .line 526
    .line 527
    iget-wide v9, v1, Lt00;->p:J

    .line 528
    .line 529
    cmp-long v4, v2, v9

    .line 530
    .line 531
    if-nez v4, :cond_c

    .line 532
    .line 533
    goto :goto_2

    .line 534
    :cond_c
    move-wide v12, v9

    .line 535
    iget-boolean v9, v1, Lt00;->r:Z

    .line 536
    .line 537
    sub-long/2addr v2, v12

    .line 538
    long-to-int v10, v2

    .line 539
    iget-object v6, v1, Lt00;->a:Lbz0;

    .line 540
    .line 541
    const/4 v12, 0x0

    .line 542
    invoke-interface/range {v6 .. v12}, Lbz0;->a(JIIILaz0;)V

    .line 543
    .line 544
    .line 545
    :cond_d
    :goto_2
    iget-wide v2, v1, Lt00;->j:J

    .line 546
    .line 547
    iput-wide v2, v1, Lt00;->p:J

    .line 548
    .line 549
    iget-wide v2, v1, Lt00;->l:J

    .line 550
    .line 551
    iput-wide v2, v1, Lt00;->q:J

    .line 552
    .line 553
    iput-boolean v5, v1, Lt00;->r:Z

    .line 554
    .line 555
    const/4 v4, 0x1

    .line 556
    iput-boolean v4, v1, Lt00;->o:Z

    .line 557
    .line 558
    :cond_e
    :goto_3
    iget-boolean v2, v1, Lt00;->b:Z

    .line 559
    .line 560
    if-eqz v2, :cond_11

    .line 561
    .line 562
    iget-object v2, v1, Lt00;->n:Ls00;

    .line 563
    .line 564
    iget-boolean v3, v2, Ls00;->b:Z

    .line 565
    .line 566
    if-eqz v3, :cond_10

    .line 567
    .line 568
    iget v2, v2, Ls00;->e:I

    .line 569
    .line 570
    const/4 v3, 0x7

    .line 571
    if-eq v2, v3, :cond_f

    .line 572
    .line 573
    const/4 v3, 0x2

    .line 574
    if-ne v2, v3, :cond_10

    .line 575
    .line 576
    :cond_f
    const/4 v4, 0x1

    .line 577
    goto :goto_4

    .line 578
    :cond_10
    move v4, v5

    .line 579
    goto :goto_4

    .line 580
    :cond_11
    iget-boolean v4, v1, Lt00;->s:Z

    .line 581
    .line 582
    :goto_4
    iget-boolean v2, v1, Lt00;->r:Z

    .line 583
    .line 584
    iget v3, v1, Lt00;->i:I

    .line 585
    .line 586
    const/4 v6, 0x5

    .line 587
    if-eq v3, v6, :cond_13

    .line 588
    .line 589
    if-eqz v4, :cond_12

    .line 590
    .line 591
    const/4 v4, 0x1

    .line 592
    if-ne v3, v4, :cond_12

    .line 593
    .line 594
    goto :goto_5

    .line 595
    :cond_12
    move v4, v5

    .line 596
    goto :goto_5

    .line 597
    :cond_13
    const/4 v4, 0x1

    .line 598
    :goto_5
    or-int/2addr v2, v4

    .line 599
    iput-boolean v2, v1, Lt00;->r:Z

    .line 600
    .line 601
    const/16 v3, 0x18

    .line 602
    .line 603
    iput v3, v1, Lt00;->i:I

    .line 604
    .line 605
    if-eqz v2, :cond_14

    .line 606
    .line 607
    iput-boolean v5, v0, Lu00;->n:Z

    .line 608
    .line 609
    :cond_14
    return-void
.end method

.method public final h([BII)V
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move/from16 v2, p2

    .line 6
    .line 7
    move/from16 v3, p3

    .line 8
    .line 9
    iget-boolean v4, v0, Lu00;->l:Z

    .line 10
    .line 11
    if-eqz v4, :cond_0

    .line 12
    .line 13
    iget-object v4, v0, Lu00;->k:Lt00;

    .line 14
    .line 15
    iget-boolean v4, v4, Lt00;->c:Z

    .line 16
    .line 17
    if-eqz v4, :cond_1

    .line 18
    .line 19
    :cond_0
    iget-object v4, v0, Lu00;->d:Lvu;

    .line 20
    .line 21
    invoke-virtual {v4, v1, v2, v3}, Lvu;->a([BII)V

    .line 22
    .line 23
    .line 24
    iget-object v4, v0, Lu00;->e:Lvu;

    .line 25
    .line 26
    invoke-virtual {v4, v1, v2, v3}, Lvu;->a([BII)V

    .line 27
    .line 28
    .line 29
    :cond_1
    iget-object v4, v0, Lu00;->f:Lvu;

    .line 30
    .line 31
    invoke-virtual {v4, v1, v2, v3}, Lvu;->a([BII)V

    .line 32
    .line 33
    .line 34
    iget-object v0, v0, Lu00;->k:Lt00;

    .line 35
    .line 36
    iget-object v4, v0, Lt00;->e:Landroid/util/SparseArray;

    .line 37
    .line 38
    iget-object v5, v0, Lt00;->f:Lmb;

    .line 39
    .line 40
    iget-boolean v6, v0, Lt00;->k:Z

    .line 41
    .line 42
    if-nez v6, :cond_2

    .line 43
    .line 44
    goto/16 :goto_7

    .line 45
    .line 46
    :cond_2
    sub-int/2addr v3, v2

    .line 47
    iget-object v6, v0, Lt00;->g:[B

    .line 48
    .line 49
    array-length v7, v6

    .line 50
    iget v8, v0, Lt00;->h:I

    .line 51
    .line 52
    add-int/2addr v8, v3

    .line 53
    const/4 v9, 0x2

    .line 54
    if-ge v7, v8, :cond_3

    .line 55
    .line 56
    mul-int/2addr v8, v9

    .line 57
    invoke-static {v6, v8}, Ljava/util/Arrays;->copyOf([BI)[B

    .line 58
    .line 59
    .line 60
    move-result-object v6

    .line 61
    iput-object v6, v0, Lt00;->g:[B

    .line 62
    .line 63
    :cond_3
    iget-object v6, v0, Lt00;->g:[B

    .line 64
    .line 65
    iget v7, v0, Lt00;->h:I

    .line 66
    .line 67
    invoke-static {v1, v2, v6, v7, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 68
    .line 69
    .line 70
    iget v1, v0, Lt00;->h:I

    .line 71
    .line 72
    add-int/2addr v1, v3

    .line 73
    iput v1, v0, Lt00;->h:I

    .line 74
    .line 75
    iget-object v2, v0, Lt00;->g:[B

    .line 76
    .line 77
    iput-object v2, v5, Lmb;->e:Ljava/lang/Object;

    .line 78
    .line 79
    const/4 v2, 0x0

    .line 80
    iput v2, v5, Lmb;->b:I

    .line 81
    .line 82
    iput v2, v5, Lmb;->c:I

    .line 83
    .line 84
    iput v1, v5, Lmb;->a:I

    .line 85
    .line 86
    iput v2, v5, Lmb;->d:I

    .line 87
    .line 88
    invoke-virtual {v5}, Lmb;->d()V

    .line 89
    .line 90
    .line 91
    const/16 v1, 0x8

    .line 92
    .line 93
    invoke-virtual {v5, v1}, Lmb;->f(I)Z

    .line 94
    .line 95
    .line 96
    move-result v1

    .line 97
    if-nez v1, :cond_4

    .line 98
    .line 99
    goto/16 :goto_7

    .line 100
    .line 101
    :cond_4
    invoke-virtual {v5}, Lmb;->n()V

    .line 102
    .line 103
    .line 104
    invoke-virtual {v5, v9}, Lmb;->i(I)I

    .line 105
    .line 106
    .line 107
    move-result v1

    .line 108
    const/4 v3, 0x5

    .line 109
    invoke-virtual {v5, v3}, Lmb;->o(I)V

    .line 110
    .line 111
    .line 112
    invoke-virtual {v5}, Lmb;->g()Z

    .line 113
    .line 114
    .line 115
    move-result v6

    .line 116
    if-nez v6, :cond_5

    .line 117
    .line 118
    goto/16 :goto_7

    .line 119
    .line 120
    :cond_5
    invoke-virtual {v5}, Lmb;->j()I

    .line 121
    .line 122
    .line 123
    invoke-virtual {v5}, Lmb;->g()Z

    .line 124
    .line 125
    .line 126
    move-result v6

    .line 127
    if-nez v6, :cond_6

    .line 128
    .line 129
    goto/16 :goto_7

    .line 130
    .line 131
    :cond_6
    invoke-virtual {v5}, Lmb;->j()I

    .line 132
    .line 133
    .line 134
    move-result v6

    .line 135
    iget-boolean v7, v0, Lt00;->c:Z

    .line 136
    .line 137
    const/4 v8, 0x1

    .line 138
    if-nez v7, :cond_7

    .line 139
    .line 140
    iput-boolean v2, v0, Lt00;->k:Z

    .line 141
    .line 142
    iget-object v0, v0, Lt00;->n:Ls00;

    .line 143
    .line 144
    iput v6, v0, Ls00;->e:I

    .line 145
    .line 146
    iput-boolean v8, v0, Ls00;->b:Z

    .line 147
    .line 148
    return-void

    .line 149
    :cond_7
    invoke-virtual {v5}, Lmb;->g()Z

    .line 150
    .line 151
    .line 152
    move-result v7

    .line 153
    if-nez v7, :cond_8

    .line 154
    .line 155
    goto/16 :goto_7

    .line 156
    .line 157
    :cond_8
    invoke-virtual {v5}, Lmb;->j()I

    .line 158
    .line 159
    .line 160
    move-result v7

    .line 161
    invoke-virtual {v4, v7}, Landroid/util/SparseArray;->indexOfKey(I)I

    .line 162
    .line 163
    .line 164
    move-result v10

    .line 165
    if-gez v10, :cond_9

    .line 166
    .line 167
    iput-boolean v2, v0, Lt00;->k:Z

    .line 168
    .line 169
    return-void

    .line 170
    :cond_9
    invoke-virtual {v4, v7}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 171
    .line 172
    .line 173
    move-result-object v4

    .line 174
    check-cast v4, Lzg0;

    .line 175
    .line 176
    iget-object v10, v0, Lt00;->d:Landroid/util/SparseArray;

    .line 177
    .line 178
    iget v11, v4, Lzg0;->a:I

    .line 179
    .line 180
    iget-boolean v4, v4, Lzg0;->b:Z

    .line 181
    .line 182
    invoke-virtual {v10, v11}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 183
    .line 184
    .line 185
    move-result-object v10

    .line 186
    check-cast v10, Lah0;

    .line 187
    .line 188
    iget-boolean v11, v10, Lah0;->j:Z

    .line 189
    .line 190
    iget v12, v10, Lah0;->n:I

    .line 191
    .line 192
    iget v13, v10, Lah0;->l:I

    .line 193
    .line 194
    if-eqz v11, :cond_b

    .line 195
    .line 196
    invoke-virtual {v5, v9}, Lmb;->f(I)Z

    .line 197
    .line 198
    .line 199
    move-result v11

    .line 200
    if-nez v11, :cond_a

    .line 201
    .line 202
    goto/16 :goto_7

    .line 203
    .line 204
    :cond_a
    invoke-virtual {v5, v9}, Lmb;->o(I)V

    .line 205
    .line 206
    .line 207
    :cond_b
    invoke-virtual {v5, v13}, Lmb;->f(I)Z

    .line 208
    .line 209
    .line 210
    move-result v9

    .line 211
    if-nez v9, :cond_c

    .line 212
    .line 213
    goto/16 :goto_7

    .line 214
    .line 215
    :cond_c
    invoke-virtual {v5, v13}, Lmb;->i(I)I

    .line 216
    .line 217
    .line 218
    move-result v9

    .line 219
    iget-boolean v11, v10, Lah0;->k:Z

    .line 220
    .line 221
    if-nez v11, :cond_10

    .line 222
    .line 223
    invoke-virtual {v5, v8}, Lmb;->f(I)Z

    .line 224
    .line 225
    .line 226
    move-result v11

    .line 227
    if-nez v11, :cond_d

    .line 228
    .line 229
    goto/16 :goto_7

    .line 230
    .line 231
    :cond_d
    invoke-virtual {v5}, Lmb;->h()Z

    .line 232
    .line 233
    .line 234
    move-result v11

    .line 235
    if-eqz v11, :cond_f

    .line 236
    .line 237
    invoke-virtual {v5, v8}, Lmb;->f(I)Z

    .line 238
    .line 239
    .line 240
    move-result v13

    .line 241
    if-nez v13, :cond_e

    .line 242
    .line 243
    goto/16 :goto_7

    .line 244
    .line 245
    :cond_e
    invoke-virtual {v5}, Lmb;->h()Z

    .line 246
    .line 247
    .line 248
    move-result v13

    .line 249
    move v14, v8

    .line 250
    goto :goto_1

    .line 251
    :cond_f
    move v13, v2

    .line 252
    :goto_0
    move v14, v13

    .line 253
    goto :goto_1

    .line 254
    :cond_10
    move v11, v2

    .line 255
    move v13, v11

    .line 256
    goto :goto_0

    .line 257
    :goto_1
    iget v15, v0, Lt00;->i:I

    .line 258
    .line 259
    if-ne v15, v3, :cond_11

    .line 260
    .line 261
    move v3, v8

    .line 262
    goto :goto_2

    .line 263
    :cond_11
    move v3, v2

    .line 264
    :goto_2
    if-eqz v3, :cond_13

    .line 265
    .line 266
    invoke-virtual {v5}, Lmb;->g()Z

    .line 267
    .line 268
    .line 269
    move-result v15

    .line 270
    if-nez v15, :cond_12

    .line 271
    .line 272
    goto :goto_7

    .line 273
    :cond_12
    invoke-virtual {v5}, Lmb;->j()I

    .line 274
    .line 275
    .line 276
    move-result v15

    .line 277
    goto :goto_3

    .line 278
    :cond_13
    move v15, v2

    .line 279
    :goto_3
    iget v2, v10, Lah0;->m:I

    .line 280
    .line 281
    if-nez v2, :cond_17

    .line 282
    .line 283
    invoke-virtual {v5, v12}, Lmb;->f(I)Z

    .line 284
    .line 285
    .line 286
    move-result v2

    .line 287
    if-nez v2, :cond_14

    .line 288
    .line 289
    goto :goto_7

    .line 290
    :cond_14
    invoke-virtual {v5, v12}, Lmb;->i(I)I

    .line 291
    .line 292
    .line 293
    move-result v2

    .line 294
    if-eqz v4, :cond_16

    .line 295
    .line 296
    if-nez v11, :cond_16

    .line 297
    .line 298
    invoke-virtual {v5}, Lmb;->g()Z

    .line 299
    .line 300
    .line 301
    move-result v4

    .line 302
    if-nez v4, :cond_15

    .line 303
    .line 304
    goto :goto_7

    .line 305
    :cond_15
    invoke-virtual {v5}, Lmb;->k()I

    .line 306
    .line 307
    .line 308
    move-result v4

    .line 309
    move v5, v4

    .line 310
    const/4 v4, 0x0

    .line 311
    :goto_4
    const/4 v12, 0x0

    .line 312
    goto :goto_8

    .line 313
    :cond_16
    :goto_5
    const/4 v4, 0x0

    .line 314
    :goto_6
    const/4 v5, 0x0

    .line 315
    goto :goto_4

    .line 316
    :cond_17
    if-ne v2, v8, :cond_1b

    .line 317
    .line 318
    iget-boolean v2, v10, Lah0;->o:Z

    .line 319
    .line 320
    if-nez v2, :cond_1b

    .line 321
    .line 322
    invoke-virtual {v5}, Lmb;->g()Z

    .line 323
    .line 324
    .line 325
    move-result v2

    .line 326
    if-nez v2, :cond_18

    .line 327
    .line 328
    goto :goto_7

    .line 329
    :cond_18
    invoke-virtual {v5}, Lmb;->k()I

    .line 330
    .line 331
    .line 332
    move-result v2

    .line 333
    if-eqz v4, :cond_1a

    .line 334
    .line 335
    if-nez v11, :cond_1a

    .line 336
    .line 337
    invoke-virtual {v5}, Lmb;->g()Z

    .line 338
    .line 339
    .line 340
    move-result v4

    .line 341
    if-nez v4, :cond_19

    .line 342
    .line 343
    :goto_7
    return-void

    .line 344
    :cond_19
    invoke-virtual {v5}, Lmb;->k()I

    .line 345
    .line 346
    .line 347
    move-result v4

    .line 348
    move v12, v4

    .line 349
    const/4 v5, 0x0

    .line 350
    move v4, v2

    .line 351
    const/4 v2, 0x0

    .line 352
    goto :goto_8

    .line 353
    :cond_1a
    move v4, v2

    .line 354
    const/4 v2, 0x0

    .line 355
    goto :goto_6

    .line 356
    :cond_1b
    const/4 v2, 0x0

    .line 357
    goto :goto_5

    .line 358
    :goto_8
    iget-object v8, v0, Lt00;->n:Ls00;

    .line 359
    .line 360
    iput-object v10, v8, Ls00;->c:Lah0;

    .line 361
    .line 362
    iput v1, v8, Ls00;->d:I

    .line 363
    .line 364
    iput v6, v8, Ls00;->e:I

    .line 365
    .line 366
    iput v9, v8, Ls00;->f:I

    .line 367
    .line 368
    iput v7, v8, Ls00;->g:I

    .line 369
    .line 370
    iput-boolean v11, v8, Ls00;->h:Z

    .line 371
    .line 372
    iput-boolean v14, v8, Ls00;->i:Z

    .line 373
    .line 374
    iput-boolean v13, v8, Ls00;->j:Z

    .line 375
    .line 376
    iput-boolean v3, v8, Ls00;->k:Z

    .line 377
    .line 378
    iput v15, v8, Ls00;->l:I

    .line 379
    .line 380
    iput v2, v8, Ls00;->m:I

    .line 381
    .line 382
    iput v5, v8, Ls00;->n:I

    .line 383
    .line 384
    iput v4, v8, Ls00;->o:I

    .line 385
    .line 386
    iput v12, v8, Ls00;->p:I

    .line 387
    .line 388
    const/4 v1, 0x1

    .line 389
    iput-boolean v1, v8, Ls00;->a:Z

    .line 390
    .line 391
    iput-boolean v1, v8, Ls00;->b:Z

    .line 392
    .line 393
    const/4 v1, 0x0

    .line 394
    iput-boolean v1, v0, Lt00;->k:Z

    .line 395
    .line 396
    return-void
.end method

.method public final i(IJJ)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lu00;->l:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, Lu00;->k:Lt00;

    .line 6
    .line 7
    iget-boolean v0, v0, Lt00;->c:Z

    .line 8
    .line 9
    if-eqz v0, :cond_1

    .line 10
    .line 11
    :cond_0
    iget-object v0, p0, Lu00;->d:Lvu;

    .line 12
    .line 13
    invoke-virtual {v0, p1}, Lvu;->e(I)V

    .line 14
    .line 15
    .line 16
    iget-object v0, p0, Lu00;->e:Lvu;

    .line 17
    .line 18
    invoke-virtual {v0, p1}, Lvu;->e(I)V

    .line 19
    .line 20
    .line 21
    :cond_1
    iget-object v0, p0, Lu00;->f:Lvu;

    .line 22
    .line 23
    invoke-virtual {v0, p1}, Lvu;->e(I)V

    .line 24
    .line 25
    .line 26
    iget-object v0, p0, Lu00;->k:Lt00;

    .line 27
    .line 28
    iget-boolean p0, p0, Lu00;->n:Z

    .line 29
    .line 30
    iput p1, v0, Lt00;->i:I

    .line 31
    .line 32
    iput-wide p4, v0, Lt00;->l:J

    .line 33
    .line 34
    iput-wide p2, v0, Lt00;->j:J

    .line 35
    .line 36
    iput-boolean p0, v0, Lt00;->s:Z

    .line 37
    .line 38
    iget-boolean p0, v0, Lt00;->b:Z

    .line 39
    .line 40
    const/4 p2, 0x1

    .line 41
    if-eqz p0, :cond_2

    .line 42
    .line 43
    if-eq p1, p2, :cond_3

    .line 44
    .line 45
    :cond_2
    iget-boolean p0, v0, Lt00;->c:Z

    .line 46
    .line 47
    if-eqz p0, :cond_4

    .line 48
    .line 49
    const/4 p0, 0x5

    .line 50
    if-eq p1, p0, :cond_3

    .line 51
    .line 52
    if-eq p1, p2, :cond_3

    .line 53
    .line 54
    const/4 p0, 0x2

    .line 55
    if-ne p1, p0, :cond_4

    .line 56
    .line 57
    :cond_3
    iget-object p0, v0, Lt00;->m:Ls00;

    .line 58
    .line 59
    iget-object p1, v0, Lt00;->n:Ls00;

    .line 60
    .line 61
    iput-object p1, v0, Lt00;->m:Ls00;

    .line 62
    .line 63
    iput-object p0, v0, Lt00;->n:Ls00;

    .line 64
    .line 65
    const/4 p1, 0x0

    .line 66
    iput-boolean p1, p0, Ls00;->b:Z

    .line 67
    .line 68
    iput-boolean p1, p0, Ls00;->a:Z

    .line 69
    .line 70
    iput p1, v0, Lt00;->h:I

    .line 71
    .line 72
    iput-boolean p2, v0, Lt00;->k:Z

    .line 73
    .line 74
    :cond_4
    return-void
.end method
