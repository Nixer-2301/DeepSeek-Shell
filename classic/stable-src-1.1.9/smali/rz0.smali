.class public final Lrz0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcv;


# instance fields
.field public final a:I

.field public final b:Ljava/util/List;

.field public final c:Lij0;

.field public final d:Landroid/util/SparseIntArray;

.field public final e:Luo;

.field public final f:Lmv0;

.field public final g:Landroid/util/SparseArray;

.field public final h:Landroid/util/SparseBooleanArray;

.field public final i:Landroid/util/SparseBooleanArray;

.field public final j:Lcq0;

.field public k:La0;

.field public l:Ldv;

.field public m:Z

.field public n:Z

.field public o:Luz0;

.field public p:I

.field public q:I


# direct methods
.method public constructor <init>(ILmv0;Lby0;Luo;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p4, p0, Lrz0;->e:Luo;

    .line 5
    .line 6
    iput p1, p0, Lrz0;->a:I

    .line 7
    .line 8
    iput-object p2, p0, Lrz0;->f:Lmv0;

    .line 9
    .line 10
    invoke-static {p3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    iput-object p1, p0, Lrz0;->b:Ljava/util/List;

    .line 15
    .line 16
    new-instance p1, Lij0;

    .line 17
    .line 18
    const/16 p2, 0x24b8

    .line 19
    .line 20
    new-array p2, p2, [B

    .line 21
    .line 22
    const/4 p3, 0x0

    .line 23
    invoke-direct {p1, p2, p3}, Lij0;-><init>([BI)V

    .line 24
    .line 25
    .line 26
    iput-object p1, p0, Lrz0;->c:Lij0;

    .line 27
    .line 28
    new-instance p1, Landroid/util/SparseBooleanArray;

    .line 29
    .line 30
    invoke-direct {p1}, Landroid/util/SparseBooleanArray;-><init>()V

    .line 31
    .line 32
    .line 33
    iput-object p1, p0, Lrz0;->h:Landroid/util/SparseBooleanArray;

    .line 34
    .line 35
    new-instance p2, Landroid/util/SparseBooleanArray;

    .line 36
    .line 37
    invoke-direct {p2}, Landroid/util/SparseBooleanArray;-><init>()V

    .line 38
    .line 39
    .line 40
    iput-object p2, p0, Lrz0;->i:Landroid/util/SparseBooleanArray;

    .line 41
    .line 42
    new-instance p2, Landroid/util/SparseArray;

    .line 43
    .line 44
    invoke-direct {p2}, Landroid/util/SparseArray;-><init>()V

    .line 45
    .line 46
    .line 47
    iput-object p2, p0, Lrz0;->g:Landroid/util/SparseArray;

    .line 48
    .line 49
    new-instance p4, Landroid/util/SparseIntArray;

    .line 50
    .line 51
    invoke-direct {p4}, Landroid/util/SparseIntArray;-><init>()V

    .line 52
    .line 53
    .line 54
    iput-object p4, p0, Lrz0;->d:Landroid/util/SparseIntArray;

    .line 55
    .line 56
    new-instance p4, Lcq0;

    .line 57
    .line 58
    invoke-direct {p4}, Lcq0;-><init>()V

    .line 59
    .line 60
    .line 61
    iput-object p4, p0, Lrz0;->j:Lcq0;

    .line 62
    .line 63
    sget-object p4, Ldv;->f:Llg0;

    .line 64
    .line 65
    iput-object p4, p0, Lrz0;->l:Ldv;

    .line 66
    .line 67
    const/4 p4, -0x1

    .line 68
    iput p4, p0, Lrz0;->q:I

    .line 69
    .line 70
    invoke-virtual {p1}, Landroid/util/SparseBooleanArray;->clear()V

    .line 71
    .line 72
    .line 73
    invoke-virtual {p2}, Landroid/util/SparseArray;->clear()V

    .line 74
    .line 75
    .line 76
    new-instance p1, Landroid/util/SparseArray;

    .line 77
    .line 78
    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    .line 79
    .line 80
    .line 81
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    .line 82
    .line 83
    .line 84
    move-result p4

    .line 85
    move v0, p3

    .line 86
    :goto_0
    if-ge v0, p4, :cond_0

    .line 87
    .line 88
    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->keyAt(I)I

    .line 89
    .line 90
    .line 91
    move-result v1

    .line 92
    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    move-result-object v2

    .line 96
    check-cast v2, Luz0;

    .line 97
    .line 98
    invoke-virtual {p2, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 99
    .line 100
    .line 101
    add-int/lit8 v0, v0, 0x1

    .line 102
    .line 103
    goto :goto_0

    .line 104
    :cond_0
    new-instance p1, Lur0;

    .line 105
    .line 106
    new-instance p4, Lqz0;

    .line 107
    .line 108
    invoke-direct {p4, p0}, Lqz0;-><init>(Lrz0;)V

    .line 109
    .line 110
    .line 111
    invoke-direct {p1, p4}, Lur0;-><init>(Ltr0;)V

    .line 112
    .line 113
    .line 114
    invoke-virtual {p2, p3, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 115
    .line 116
    .line 117
    const/4 p1, 0x0

    .line 118
    iput-object p1, p0, Lrz0;->o:Luz0;

    .line 119
    .line 120
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lrz0;->g:Landroid/util/SparseArray;

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-static {v2}, Lza2;->p(Z)V

    .line 7
    .line 8
    .line 9
    iget-object v3, v0, Lrz0;->b:Ljava/util/List;

    .line 10
    .line 11
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 12
    .line 13
    .line 14
    move-result v4

    .line 15
    move v5, v2

    .line 16
    :goto_0
    if-ge v5, v4, :cond_6

    .line 17
    .line 18
    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v6

    .line 22
    check-cast v6, Lby0;

    .line 23
    .line 24
    monitor-enter v6

    .line 25
    :try_start_0
    iget-wide v7, v6, Lby0;->b:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 26
    .line 27
    monitor-exit v6

    .line 28
    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    cmp-long v7, v7, v9

    .line 34
    .line 35
    const/4 v8, 0x1

    .line 36
    if-nez v7, :cond_0

    .line 37
    .line 38
    move v7, v8

    .line 39
    goto :goto_1

    .line 40
    :cond_0
    move v7, v2

    .line 41
    :goto_1
    const-wide/16 v11, 0x0

    .line 42
    .line 43
    if-nez v7, :cond_4

    .line 44
    .line 45
    monitor-enter v6

    .line 46
    :try_start_1
    iget-wide v13, v6, Lby0;->a:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 47
    .line 48
    const-wide v15, 0x7fffffffffffffffL

    .line 49
    .line 50
    .line 51
    .line 52
    .line 53
    cmp-long v7, v13, v15

    .line 54
    .line 55
    if-eqz v7, :cond_1

    .line 56
    .line 57
    const-wide v15, 0x7ffffffffffffffeL

    .line 58
    .line 59
    .line 60
    .line 61
    .line 62
    cmp-long v7, v13, v15

    .line 63
    .line 64
    if-nez v7, :cond_2

    .line 65
    .line 66
    :cond_1
    move-wide v13, v9

    .line 67
    :cond_2
    monitor-exit v6

    .line 68
    cmp-long v7, v13, v9

    .line 69
    .line 70
    if-eqz v7, :cond_3

    .line 71
    .line 72
    cmp-long v7, v13, v11

    .line 73
    .line 74
    if-eqz v7, :cond_3

    .line 75
    .line 76
    if-eqz v7, :cond_3

    .line 77
    .line 78
    goto :goto_2

    .line 79
    :cond_3
    move v8, v2

    .line 80
    :goto_2
    move v7, v8

    .line 81
    goto :goto_3

    .line 82
    :catchall_0
    move-exception v0

    .line 83
    :try_start_2
    monitor-exit v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 84
    throw v0

    .line 85
    :cond_4
    :goto_3
    if-eqz v7, :cond_5

    .line 86
    .line 87
    invoke-virtual {v6, v11, v12}, Lby0;->d(J)V

    .line 88
    .line 89
    .line 90
    :cond_5
    add-int/lit8 v5, v5, 0x1

    .line 91
    .line 92
    goto :goto_0

    .line 93
    :catchall_1
    move-exception v0

    .line 94
    :try_start_3
    monitor-exit v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 95
    throw v0

    .line 96
    :cond_6
    iget-object v3, v0, Lrz0;->c:Lij0;

    .line 97
    .line 98
    invoke-virtual {v3, v2}, Lij0;->C(I)V

    .line 99
    .line 100
    .line 101
    iget-object v3, v0, Lrz0;->d:Landroid/util/SparseIntArray;

    .line 102
    .line 103
    invoke-virtual {v3}, Landroid/util/SparseIntArray;->clear()V

    .line 104
    .line 105
    .line 106
    move v3, v2

    .line 107
    :goto_4
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    .line 108
    .line 109
    .line 110
    move-result v4

    .line 111
    if-ge v3, v4, :cond_7

    .line 112
    .line 113
    invoke-virtual {v1, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 114
    .line 115
    .line 116
    move-result-object v4

    .line 117
    check-cast v4, Luz0;

    .line 118
    .line 119
    invoke-interface {v4}, Luz0;->a()V

    .line 120
    .line 121
    .line 122
    add-int/lit8 v3, v3, 0x1

    .line 123
    .line 124
    goto :goto_4

    .line 125
    :cond_7
    iput v2, v0, Lrz0;->p:I

    .line 126
    .line 127
    return-void
.end method

.method public final b(Lin;)Z
    .locals 5

    .line 1
    iget-object p0, p0, Lrz0;->c:Lij0;

    .line 2
    .line 3
    iget-object p0, p0, Lij0;->a:[B

    .line 4
    .line 5
    const/16 v0, 0x3ac

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    invoke-virtual {p1, p0, v1, v0, v1}, Lin;->e([BIIZ)Z

    .line 9
    .line 10
    .line 11
    move v0, v1

    .line 12
    :goto_0
    const/16 v2, 0xbc

    .line 13
    .line 14
    if-ge v0, v2, :cond_2

    .line 15
    .line 16
    move v2, v1

    .line 17
    :goto_1
    const/4 v3, 0x5

    .line 18
    if-ge v2, v3, :cond_1

    .line 19
    .line 20
    mul-int/lit16 v3, v2, 0xbc

    .line 21
    .line 22
    add-int/2addr v3, v0

    .line 23
    aget-byte v3, p0, v3

    .line 24
    .line 25
    const/16 v4, 0x47

    .line 26
    .line 27
    if-eq v3, v4, :cond_0

    .line 28
    .line 29
    add-int/lit8 v0, v0, 0x1

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_0
    add-int/lit8 v2, v2, 0x1

    .line 33
    .line 34
    goto :goto_1

    .line 35
    :cond_1
    invoke-virtual {p1, v0, v1}, Lin;->h(IZ)V

    .line 36
    .line 37
    .line 38
    const/4 p0, 0x1

    .line 39
    return p0

    .line 40
    :cond_2
    return v1
.end method

.method public final c(Lin;)I
    .locals 9

    .line 1
    iget-wide v0, p1, Lin;->c:J

    .line 2
    .line 3
    iget-boolean v0, p0, Lrz0;->m:Z

    .line 4
    .line 5
    const/4 v1, 0x1

    .line 6
    const/4 v2, 0x0

    .line 7
    if-eqz v0, :cond_1

    .line 8
    .line 9
    iget-boolean v0, p0, Lrz0;->n:Z

    .line 10
    .line 11
    if-nez v0, :cond_1

    .line 12
    .line 13
    iput-boolean v1, p0, Lrz0;->n:Z

    .line 14
    .line 15
    iget-object v0, p0, Lrz0;->j:Lcq0;

    .line 16
    .line 17
    iget-wide v3, v0, Lcq0;->c:J

    .line 18
    .line 19
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    cmp-long v5, v3, v5

    .line 25
    .line 26
    if-eqz v5, :cond_0

    .line 27
    .line 28
    new-instance v3, La0;

    .line 29
    .line 30
    iget-object v0, v0, Lcq0;->j:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast v0, Lby0;

    .line 33
    .line 34
    iget v4, p0, Lrz0;->q:I

    .line 35
    .line 36
    new-instance v5, Ly62;

    .line 37
    .line 38
    const/4 v6, 0x4

    .line 39
    invoke-direct {v5, v6}, Ly62;-><init>(I)V

    .line 40
    .line 41
    .line 42
    new-instance v5, La0;

    .line 43
    .line 44
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 45
    .line 46
    .line 47
    iput v4, v5, La0;->c:I

    .line 48
    .line 49
    iput-object v0, v5, La0;->j:Ljava/lang/Object;

    .line 50
    .line 51
    new-instance v0, Lij0;

    .line 52
    .line 53
    invoke-direct {v0}, Lij0;-><init>()V

    .line 54
    .line 55
    .line 56
    iput-object v0, v5, La0;->k:Ljava/lang/Object;

    .line 57
    .line 58
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 59
    .line 60
    .line 61
    iput-object v5, v3, La0;->k:Ljava/lang/Object;

    .line 62
    .line 63
    const/16 v0, 0x3ac

    .line 64
    .line 65
    iput v0, v3, La0;->c:I

    .line 66
    .line 67
    new-instance v0, Led;

    .line 68
    .line 69
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 70
    .line 71
    .line 72
    iput-object v0, v3, La0;->j:Ljava/lang/Object;

    .line 73
    .line 74
    iput-object v3, p0, Lrz0;->k:La0;

    .line 75
    .line 76
    iget-object v0, p0, Lrz0;->l:Ldv;

    .line 77
    .line 78
    iget-object v3, v3, La0;->j:Ljava/lang/Object;

    .line 79
    .line 80
    check-cast v3, Led;

    .line 81
    .line 82
    invoke-interface {v0, v3}, Ldv;->s(Lwr0;)V

    .line 83
    .line 84
    .line 85
    goto :goto_0

    .line 86
    :cond_0
    iget-object v0, p0, Lrz0;->l:Ldv;

    .line 87
    .line 88
    new-instance v5, Lvr0;

    .line 89
    .line 90
    invoke-direct {v5, v3, v4, v2}, Lvr0;-><init>(JI)V

    .line 91
    .line 92
    .line 93
    invoke-interface {v0, v5}, Ldv;->s(Lwr0;)V

    .line 94
    .line 95
    .line 96
    :cond_1
    :goto_0
    iget-object v0, p0, Lrz0;->c:Lij0;

    .line 97
    .line 98
    iget-object v3, v0, Lij0;->a:[B

    .line 99
    .line 100
    iget v4, v0, Lij0;->b:I

    .line 101
    .line 102
    rsub-int v4, v4, 0x24b8

    .line 103
    .line 104
    const/16 v5, 0xbc

    .line 105
    .line 106
    if-ge v4, v5, :cond_3

    .line 107
    .line 108
    invoke-virtual {v0}, Lij0;->a()I

    .line 109
    .line 110
    .line 111
    move-result v4

    .line 112
    if-lez v4, :cond_2

    .line 113
    .line 114
    iget v6, v0, Lij0;->b:I

    .line 115
    .line 116
    invoke-static {v3, v6, v3, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 117
    .line 118
    .line 119
    :cond_2
    invoke-virtual {v0, v4, v3}, Lij0;->D(I[B)V

    .line 120
    .line 121
    .line 122
    :cond_3
    :goto_1
    invoke-virtual {v0}, Lij0;->a()I

    .line 123
    .line 124
    .line 125
    move-result v4

    .line 126
    iget-object v6, p0, Lrz0;->g:Landroid/util/SparseArray;

    .line 127
    .line 128
    if-ge v4, v5, :cond_9

    .line 129
    .line 130
    iget v4, v0, Lij0;->c:I

    .line 131
    .line 132
    rsub-int v7, v4, 0x24b8

    .line 133
    .line 134
    invoke-virtual {p1, v3, v4, v7}, Lin;->read([BII)I

    .line 135
    .line 136
    .line 137
    move-result v7

    .line 138
    const/4 v8, -0x1

    .line 139
    if-ne v7, v8, :cond_8

    .line 140
    .line 141
    :goto_2
    invoke-virtual {v6}, Landroid/util/SparseArray;->size()I

    .line 142
    .line 143
    .line 144
    move-result p0

    .line 145
    if-ge v2, p0, :cond_7

    .line 146
    .line 147
    invoke-virtual {v6, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 148
    .line 149
    .line 150
    move-result-object p0

    .line 151
    check-cast p0, Luz0;

    .line 152
    .line 153
    instance-of p1, p0, Lyj0;

    .line 154
    .line 155
    if-eqz p1, :cond_6

    .line 156
    .line 157
    check-cast p0, Lyj0;

    .line 158
    .line 159
    invoke-virtual {p0}, Lyj0;->e()Z

    .line 160
    .line 161
    .line 162
    move-result p1

    .line 163
    iget v0, p0, Lyj0;->c:I

    .line 164
    .line 165
    const/4 v3, 0x3

    .line 166
    if-ne v0, v3, :cond_4

    .line 167
    .line 168
    iget v3, p0, Lyj0;->j:I

    .line 169
    .line 170
    if-eq v3, v8, :cond_5

    .line 171
    .line 172
    :cond_4
    if-ne v0, v1, :cond_6

    .line 173
    .line 174
    :cond_5
    iget-object v0, p0, Lyj0;->a:Lyr;

    .line 175
    .line 176
    instance-of v0, v0, Lo00;

    .line 177
    .line 178
    if-nez v0, :cond_6

    .line 179
    .line 180
    if-eqz p1, :cond_6

    .line 181
    .line 182
    new-instance p1, Lij0;

    .line 183
    .line 184
    invoke-direct {p1}, Lij0;-><init>()V

    .line 185
    .line 186
    .line 187
    invoke-virtual {p0, v1, p1}, Lyj0;->b(ILij0;)V

    .line 188
    .line 189
    .line 190
    :cond_6
    add-int/lit8 v2, v2, 0x1

    .line 191
    .line 192
    goto :goto_2

    .line 193
    :cond_7
    return v8

    .line 194
    :cond_8
    add-int/2addr v4, v7

    .line 195
    invoke-virtual {v0, v4}, Lij0;->E(I)V

    .line 196
    .line 197
    .line 198
    goto :goto_1

    .line 199
    :cond_9
    iget p1, v0, Lij0;->b:I

    .line 200
    .line 201
    iget v3, v0, Lij0;->c:I

    .line 202
    .line 203
    iget-object v4, v0, Lij0;->a:[B

    .line 204
    .line 205
    move v5, p1

    .line 206
    :goto_3
    if-ge v5, v3, :cond_a

    .line 207
    .line 208
    aget-byte v7, v4, v5

    .line 209
    .line 210
    const/16 v8, 0x47

    .line 211
    .line 212
    if-eq v7, v8, :cond_a

    .line 213
    .line 214
    add-int/lit8 v5, v5, 0x1

    .line 215
    .line 216
    goto :goto_3

    .line 217
    :cond_a
    invoke-virtual {v0, v5}, Lij0;->F(I)V

    .line 218
    .line 219
    .line 220
    add-int/lit16 v4, v5, 0xbc

    .line 221
    .line 222
    const/4 v7, 0x0

    .line 223
    if-le v4, v3, :cond_c

    .line 224
    .line 225
    iget v3, p0, Lrz0;->p:I

    .line 226
    .line 227
    sub-int/2addr v5, p1

    .line 228
    add-int/2addr v5, v3

    .line 229
    iput v5, p0, Lrz0;->p:I

    .line 230
    .line 231
    const/16 p0, 0x178

    .line 232
    .line 233
    if-gt v5, p0, :cond_b

    .line 234
    .line 235
    goto :goto_4

    .line 236
    :cond_b
    const-string p0, "Cannot find sync byte. Most likely not a Transport Stream."

    .line 237
    .line 238
    invoke-static {p0, v7}, Lkj0;->a(Ljava/lang/String;Ljava/lang/RuntimeException;)Lkj0;

    .line 239
    .line 240
    .line 241
    move-result-object p0

    .line 242
    throw p0

    .line 243
    :cond_c
    iput v2, p0, Lrz0;->p:I

    .line 244
    .line 245
    :goto_4
    iget p0, v0, Lij0;->c:I

    .line 246
    .line 247
    if-le v4, p0, :cond_d

    .line 248
    .line 249
    return v2

    .line 250
    :cond_d
    invoke-virtual {v0}, Lij0;->l()I

    .line 251
    .line 252
    .line 253
    move-result p1

    .line 254
    const/high16 v3, 0x800000

    .line 255
    .line 256
    and-int/2addr v3, p1

    .line 257
    if-eqz v3, :cond_e

    .line 258
    .line 259
    invoke-virtual {v0, v4}, Lij0;->F(I)V

    .line 260
    .line 261
    .line 262
    return v2

    .line 263
    :cond_e
    const/high16 v3, 0x400000

    .line 264
    .line 265
    and-int/2addr v3, p1

    .line 266
    if-eqz v3, :cond_f

    .line 267
    .line 268
    move v3, v1

    .line 269
    goto :goto_5

    .line 270
    :cond_f
    move v3, v2

    .line 271
    :goto_5
    const v5, 0x1fff00

    .line 272
    .line 273
    .line 274
    and-int/2addr v5, p1

    .line 275
    shr-int/lit8 v5, v5, 0x8

    .line 276
    .line 277
    and-int/lit8 v8, p1, 0x20

    .line 278
    .line 279
    if-eqz v8, :cond_10

    .line 280
    .line 281
    move v8, v1

    .line 282
    goto :goto_6

    .line 283
    :cond_10
    move v8, v2

    .line 284
    :goto_6
    and-int/lit8 p1, p1, 0x10

    .line 285
    .line 286
    if-eqz p1, :cond_11

    .line 287
    .line 288
    invoke-virtual {v6, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 289
    .line 290
    .line 291
    move-result-object p1

    .line 292
    move-object v7, p1

    .line 293
    check-cast v7, Luz0;

    .line 294
    .line 295
    :cond_11
    if-nez v7, :cond_12

    .line 296
    .line 297
    invoke-virtual {v0, v4}, Lij0;->F(I)V

    .line 298
    .line 299
    .line 300
    return v2

    .line 301
    :cond_12
    if-eqz v8, :cond_14

    .line 302
    .line 303
    invoke-virtual {v0}, Lij0;->t()I

    .line 304
    .line 305
    .line 306
    move-result p1

    .line 307
    invoke-virtual {v0}, Lij0;->t()I

    .line 308
    .line 309
    .line 310
    move-result v5

    .line 311
    and-int/lit8 v5, v5, 0x40

    .line 312
    .line 313
    if-eqz v5, :cond_13

    .line 314
    .line 315
    const/4 v5, 0x2

    .line 316
    goto :goto_7

    .line 317
    :cond_13
    move v5, v2

    .line 318
    :goto_7
    or-int/2addr v3, v5

    .line 319
    sub-int/2addr p1, v1

    .line 320
    invoke-virtual {v0, p1}, Lij0;->G(I)V

    .line 321
    .line 322
    .line 323
    :cond_14
    invoke-virtual {v0, v4}, Lij0;->E(I)V

    .line 324
    .line 325
    .line 326
    invoke-interface {v7, v3, v0}, Luz0;->b(ILij0;)V

    .line 327
    .line 328
    .line 329
    invoke-virtual {v0, p0}, Lij0;->E(I)V

    .line 330
    .line 331
    .line 332
    invoke-virtual {v0, v4}, Lij0;->F(I)V

    .line 333
    .line 334
    .line 335
    return v2
.end method

.method public final d(Ldv;)V
    .locals 2

    .line 1
    iget v0, p0, Lrz0;->a:I

    .line 2
    .line 3
    and-int/lit8 v0, v0, 0x1

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    new-instance v0, Lb8;

    .line 8
    .line 9
    iget-object v1, p0, Lrz0;->f:Lmv0;

    .line 10
    .line 11
    invoke-direct {v0, p1, v1}, Lb8;-><init>(Ldv;Lmv0;)V

    .line 12
    .line 13
    .line 14
    move-object p1, v0

    .line 15
    :cond_0
    iput-object p1, p0, Lrz0;->l:Ldv;

    .line 16
    .line 17
    return-void
.end method
