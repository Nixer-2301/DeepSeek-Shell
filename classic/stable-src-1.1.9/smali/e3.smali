.class public final Le3;
.super Lzc;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final h:Lic;

.field public final i:J

.field public final j:J

.field public final k:J

.field public final l:I

.field public final m:I

.field public final n:F

.field public final o:F

.field public final p:Lv40;

.field public final q:Lrw0;

.field public r:F

.field public s:I

.field public t:I

.field public u:J

.field public v:Li10;


# direct methods
.method public constructor <init>(Lyy0;[ILic;JJJLv40;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, v0, p1, p2}, Lzc;-><init>(ILyy0;[I)V

    .line 3
    .line 4
    .line 5
    cmp-long p1, p8, p4

    .line 6
    .line 7
    if-gez p1, :cond_0

    .line 8
    .line 9
    const-string p1, "AdaptiveTrackSelection"

    .line 10
    .line 11
    const-string p2, "Adjusting minDurationToRetainAfterDiscardMs to be at least minDurationForQualityIncreaseMs"

    .line 12
    .line 13
    invoke-static {p1, p2}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    move-wide p8, p4

    .line 17
    :cond_0
    iput-object p3, p0, Le3;->h:Lic;

    .line 18
    .line 19
    const-wide/16 p1, 0x3e8

    .line 20
    .line 21
    mul-long/2addr p4, p1

    .line 22
    iput-wide p4, p0, Le3;->i:J

    .line 23
    .line 24
    mul-long/2addr p6, p1

    .line 25
    iput-wide p6, p0, Le3;->j:J

    .line 26
    .line 27
    mul-long/2addr p8, p1

    .line 28
    iput-wide p8, p0, Le3;->k:J

    .line 29
    .line 30
    const/16 p1, 0x4ff

    .line 31
    .line 32
    iput p1, p0, Le3;->l:I

    .line 33
    .line 34
    const/16 p1, 0x2cf

    .line 35
    .line 36
    iput p1, p0, Le3;->m:I

    .line 37
    .line 38
    const p1, 0x3f333333    # 0.7f

    .line 39
    .line 40
    .line 41
    iput p1, p0, Le3;->n:F

    .line 42
    .line 43
    const/high16 p1, 0x3f400000    # 0.75f

    .line 44
    .line 45
    iput p1, p0, Le3;->o:F

    .line 46
    .line 47
    invoke-static {p10}, Lv40;->j(Ljava/util/Collection;)Lv40;

    .line 48
    .line 49
    .line 50
    move-result-object p1

    .line 51
    iput-object p1, p0, Le3;->p:Lv40;

    .line 52
    .line 53
    sget-object p1, Lrw0;->a:Lrw0;

    .line 54
    .line 55
    iput-object p1, p0, Le3;->q:Lrw0;

    .line 56
    .line 57
    const/high16 p1, 0x3f800000    # 1.0f

    .line 58
    .line 59
    iput p1, p0, Le3;->r:F

    .line 60
    .line 61
    iput v0, p0, Le3;->t:I

    .line 62
    .line 63
    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    iput-wide p1, p0, Le3;->u:J

    .line 69
    .line 70
    return-void
.end method

.method public static l(Ljava/util/ArrayList;[J)V
    .locals 7

    .line 1
    const-wide/16 v0, 0x0

    .line 2
    .line 3
    const/4 v2, 0x0

    .line 4
    move v3, v2

    .line 5
    :goto_0
    array-length v4, p1

    .line 6
    if-ge v3, v4, :cond_0

    .line 7
    .line 8
    aget-wide v4, p1, v3

    .line 9
    .line 10
    add-long/2addr v0, v4

    .line 11
    add-int/lit8 v3, v3, 0x1

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    :goto_1
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 15
    .line 16
    .line 17
    move-result v3

    .line 18
    if-ge v2, v3, :cond_2

    .line 19
    .line 20
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v3

    .line 24
    check-cast v3, Lr40;

    .line 25
    .line 26
    if-nez v3, :cond_1

    .line 27
    .line 28
    goto :goto_2

    .line 29
    :cond_1
    new-instance v4, Ld3;

    .line 30
    .line 31
    aget-wide v5, p1, v2

    .line 32
    .line 33
    invoke-direct {v4, v0, v1, v5, v6}, Ld3;-><init>(JJ)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {v3, v4}, Ln40;->b(Ljava/lang/Object;)V

    .line 37
    .line 38
    .line 39
    :goto_2
    add-int/lit8 v2, v2, 0x1

    .line 40
    .line 41
    goto :goto_1

    .line 42
    :cond_2
    return-void
.end method

.method public static o(Ljava/util/List;)J
    .locals 7

    .line 1
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    .line 6
    .line 7
    .line 8
    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_0
    invoke-static {p0}, Lf22;->b(Ljava/lang/Iterable;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    check-cast p0, Li10;

    .line 18
    .line 19
    iget-wide v3, p0, Lng;->g:J

    .line 20
    .line 21
    cmp-long v0, v3, v1

    .line 22
    .line 23
    if-eqz v0, :cond_1

    .line 24
    .line 25
    iget-wide v5, p0, Lng;->h:J

    .line 26
    .line 27
    cmp-long p0, v5, v1

    .line 28
    .line 29
    if-eqz p0, :cond_1

    .line 30
    .line 31
    sub-long/2addr v5, v3

    .line 32
    return-wide v5

    .line 33
    :cond_1
    :goto_0
    return-wide v1
.end method


# virtual methods
.method public final a()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Le3;->v:Li10;

    .line 3
    .line 4
    return-void
.end method

.method public final b()V
    .locals 2

    .line 1
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 2
    .line 3
    .line 4
    .line 5
    .line 6
    iput-wide v0, p0, Le3;->u:J

    .line 7
    .line 8
    const/4 v0, 0x0

    .line 9
    iput-object v0, p0, Le3;->v:Li10;

    .line 10
    .line 11
    return-void
.end method

.method public final c(JLjava/util/List;)I
    .locals 10

    .line 1
    iget-object v0, p0, Le3;->q:Lrw0;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 7
    .line 8
    .line 9
    move-result-wide v0

    .line 10
    iget-wide v2, p0, Le3;->u:J

    .line 11
    .line 12
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    .line 13
    .line 14
    .line 15
    .line 16
    .line 17
    cmp-long v4, v2, v4

    .line 18
    .line 19
    if-eqz v4, :cond_1

    .line 20
    .line 21
    sub-long v2, v0, v2

    .line 22
    .line 23
    const-wide/16 v4, 0x3e8

    .line 24
    .line 25
    cmp-long v2, v2, v4

    .line 26
    .line 27
    if-gez v2, :cond_1

    .line 28
    .line 29
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    .line 30
    .line 31
    .line 32
    move-result v2

    .line 33
    if-nez v2, :cond_0

    .line 34
    .line 35
    invoke-static {p3}, Lf22;->b(Ljava/lang/Iterable;)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object v2

    .line 39
    check-cast v2, Li10;

    .line 40
    .line 41
    iget-object v3, p0, Le3;->v:Li10;

    .line 42
    .line 43
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    move-result v2

    .line 47
    if-nez v2, :cond_0

    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_0
    invoke-interface {p3}, Ljava/util/List;->size()I

    .line 51
    .line 52
    .line 53
    move-result p0

    .line 54
    return p0

    .line 55
    :cond_1
    :goto_0
    iput-wide v0, p0, Le3;->u:J

    .line 56
    .line 57
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    .line 58
    .line 59
    .line 60
    move-result v2

    .line 61
    if-eqz v2, :cond_2

    .line 62
    .line 63
    const/4 v2, 0x0

    .line 64
    goto :goto_1

    .line 65
    :cond_2
    invoke-static {p3}, Lf22;->b(Ljava/lang/Iterable;)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v2

    .line 69
    check-cast v2, Li10;

    .line 70
    .line 71
    :goto_1
    iput-object v2, p0, Le3;->v:Li10;

    .line 72
    .line 73
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    .line 74
    .line 75
    .line 76
    move-result v2

    .line 77
    const/4 v3, 0x0

    .line 78
    if-eqz v2, :cond_3

    .line 79
    .line 80
    return v3

    .line 81
    :cond_3
    invoke-interface {p3}, Ljava/util/List;->size()I

    .line 82
    .line 83
    .line 84
    move-result v2

    .line 85
    add-int/lit8 v4, v2, -0x1

    .line 86
    .line 87
    invoke-interface {p3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    move-result-object v4

    .line 91
    check-cast v4, Li10;

    .line 92
    .line 93
    iget-wide v4, v4, Lng;->g:J

    .line 94
    .line 95
    sub-long/2addr v4, p1

    .line 96
    iget v6, p0, Le3;->r:F

    .line 97
    .line 98
    invoke-static {v4, v5, v6}, Lb11;->A(JF)J

    .line 99
    .line 100
    .line 101
    move-result-wide v4

    .line 102
    iget-wide v6, p0, Le3;->k:J

    .line 103
    .line 104
    cmp-long v4, v4, v6

    .line 105
    .line 106
    if-gez v4, :cond_4

    .line 107
    .line 108
    goto :goto_3

    .line 109
    :cond_4
    invoke-static {p3}, Le3;->o(Ljava/util/List;)J

    .line 110
    .line 111
    .line 112
    invoke-virtual {p0}, Le3;->n()J

    .line 113
    .line 114
    .line 115
    move-result-wide v4

    .line 116
    invoke-virtual {p0, v0, v1, v4, v5}, Le3;->m(JJ)I

    .line 117
    .line 118
    .line 119
    move-result v0

    .line 120
    iget-object v1, p0, Lzc;->d:[Llw;

    .line 121
    .line 122
    aget-object v0, v1, v0

    .line 123
    .line 124
    :goto_2
    if-ge v3, v2, :cond_6

    .line 125
    .line 126
    invoke-interface {p3, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 127
    .line 128
    .line 129
    move-result-object v1

    .line 130
    check-cast v1, Li10;

    .line 131
    .line 132
    iget-object v4, v1, Lng;->d:Llw;

    .line 133
    .line 134
    iget-wide v8, v1, Lng;->g:J

    .line 135
    .line 136
    sub-long/2addr v8, p1

    .line 137
    iget v1, p0, Le3;->r:F

    .line 138
    .line 139
    invoke-static {v8, v9, v1}, Lb11;->A(JF)J

    .line 140
    .line 141
    .line 142
    move-result-wide v8

    .line 143
    cmp-long v1, v8, v6

    .line 144
    .line 145
    if-ltz v1, :cond_5

    .line 146
    .line 147
    iget v1, v4, Llw;->j:I

    .line 148
    .line 149
    iget v5, v0, Llw;->j:I

    .line 150
    .line 151
    if-ge v1, v5, :cond_5

    .line 152
    .line 153
    iget v1, v4, Llw;->w:I

    .line 154
    .line 155
    const/4 v5, -0x1

    .line 156
    if-eq v1, v5, :cond_5

    .line 157
    .line 158
    iget v8, p0, Le3;->m:I

    .line 159
    .line 160
    if-gt v1, v8, :cond_5

    .line 161
    .line 162
    iget v4, v4, Llw;->v:I

    .line 163
    .line 164
    if-eq v4, v5, :cond_5

    .line 165
    .line 166
    iget v5, p0, Le3;->l:I

    .line 167
    .line 168
    if-gt v4, v5, :cond_5

    .line 169
    .line 170
    iget v4, v0, Llw;->w:I

    .line 171
    .line 172
    if-ge v1, v4, :cond_5

    .line 173
    .line 174
    return v3

    .line 175
    :cond_5
    add-int/lit8 v3, v3, 0x1

    .line 176
    .line 177
    goto :goto_2

    .line 178
    :cond_6
    :goto_3
    return v2
.end method

.method public final e()I
    .locals 0

    .line 1
    iget p0, p0, Le3;->s:I

    .line 2
    .line 3
    return p0
.end method

.method public final f()Ljava/lang/Object;
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return-object p0
.end method

.method public final g()I
    .locals 0

    .line 1
    iget p0, p0, Le3;->t:I

    .line 2
    .line 3
    return p0
.end method

.method public final j(F)V
    .locals 0

    .line 1
    iput p1, p0, Le3;->r:F

    .line 2
    .line 3
    return-void
.end method

.method public final k(JJLjava/util/List;[Lwb0;)V
    .locals 12

    .line 1
    move-object/from16 v0, p6

    .line 2
    .line 3
    iget-object v1, p0, Le3;->q:Lrw0;

    .line 4
    .line 5
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 9
    .line 10
    .line 11
    move-result-wide v1

    .line 12
    iget v3, p0, Le3;->s:I

    .line 13
    .line 14
    array-length v4, v0

    .line 15
    const/4 v5, 0x0

    .line 16
    if-ge v3, v4, :cond_0

    .line 17
    .line 18
    aget-object v3, v0, v3

    .line 19
    .line 20
    invoke-interface {v3}, Lwb0;->next()Z

    .line 21
    .line 22
    .line 23
    move-result v3

    .line 24
    if-eqz v3, :cond_0

    .line 25
    .line 26
    iget v3, p0, Le3;->s:I

    .line 27
    .line 28
    aget-object v0, v0, v3

    .line 29
    .line 30
    invoke-interface {v0}, Lwb0;->c()J

    .line 31
    .line 32
    .line 33
    move-result-wide v3

    .line 34
    invoke-interface {v0}, Lwb0;->d()J

    .line 35
    .line 36
    .line 37
    move-result-wide v6

    .line 38
    :goto_0
    sub-long/2addr v3, v6

    .line 39
    goto :goto_2

    .line 40
    :cond_0
    array-length v3, v0

    .line 41
    move v4, v5

    .line 42
    :goto_1
    if-ge v4, v3, :cond_2

    .line 43
    .line 44
    aget-object v6, v0, v4

    .line 45
    .line 46
    invoke-interface {v6}, Lwb0;->next()Z

    .line 47
    .line 48
    .line 49
    move-result v7

    .line 50
    if-eqz v7, :cond_1

    .line 51
    .line 52
    invoke-interface {v6}, Lwb0;->c()J

    .line 53
    .line 54
    .line 55
    move-result-wide v3

    .line 56
    invoke-interface {v6}, Lwb0;->d()J

    .line 57
    .line 58
    .line 59
    move-result-wide v6

    .line 60
    goto :goto_0

    .line 61
    :cond_1
    add-int/lit8 v4, v4, 0x1

    .line 62
    .line 63
    goto :goto_1

    .line 64
    :cond_2
    invoke-static/range {p5 .. p5}, Le3;->o(Ljava/util/List;)J

    .line 65
    .line 66
    .line 67
    move-result-wide v3

    .line 68
    :goto_2
    invoke-virtual {p0}, Le3;->n()J

    .line 69
    .line 70
    .line 71
    move-result-wide v6

    .line 72
    iget v0, p0, Le3;->t:I

    .line 73
    .line 74
    if-nez v0, :cond_3

    .line 75
    .line 76
    const/4 p1, 0x1

    .line 77
    iput p1, p0, Le3;->t:I

    .line 78
    .line 79
    invoke-virtual {p0, v1, v2, v6, v7}, Le3;->m(JJ)I

    .line 80
    .line 81
    .line 82
    move-result p1

    .line 83
    iput p1, p0, Le3;->s:I

    .line 84
    .line 85
    return-void

    .line 86
    :cond_3
    iget v8, p0, Le3;->s:I

    .line 87
    .line 88
    invoke-interface/range {p5 .. p5}, Ljava/util/List;->isEmpty()Z

    .line 89
    .line 90
    .line 91
    move-result v9

    .line 92
    const/4 v10, -0x1

    .line 93
    if-eqz v9, :cond_5

    .line 94
    .line 95
    :cond_4
    move v5, v10

    .line 96
    goto :goto_4

    .line 97
    :cond_5
    invoke-static/range {p5 .. p5}, Lf22;->b(Ljava/lang/Iterable;)Ljava/lang/Object;

    .line 98
    .line 99
    .line 100
    move-result-object v9

    .line 101
    check-cast v9, Li10;

    .line 102
    .line 103
    iget-object v9, v9, Lng;->d:Llw;

    .line 104
    .line 105
    :goto_3
    iget v11, p0, Lzc;->b:I

    .line 106
    .line 107
    if-ge v5, v11, :cond_4

    .line 108
    .line 109
    iget-object v11, p0, Lzc;->d:[Llw;

    .line 110
    .line 111
    aget-object v11, v11, v5

    .line 112
    .line 113
    if-ne v11, v9, :cond_6

    .line 114
    .line 115
    goto :goto_4

    .line 116
    :cond_6
    add-int/lit8 v5, v5, 0x1

    .line 117
    .line 118
    goto :goto_3

    .line 119
    :goto_4
    if-eq v5, v10, :cond_7

    .line 120
    .line 121
    invoke-static/range {p5 .. p5}, Lf22;->b(Ljava/lang/Iterable;)Ljava/lang/Object;

    .line 122
    .line 123
    .line 124
    move-result-object v0

    .line 125
    check-cast v0, Li10;

    .line 126
    .line 127
    iget v0, v0, Lng;->e:I

    .line 128
    .line 129
    move v8, v5

    .line 130
    :cond_7
    invoke-virtual {p0, v1, v2, v6, v7}, Le3;->m(JJ)I

    .line 131
    .line 132
    .line 133
    move-result v5

    .line 134
    if-eq v5, v8, :cond_b

    .line 135
    .line 136
    invoke-virtual {p0, v8, v1, v2}, Lzc;->i(IJ)Z

    .line 137
    .line 138
    .line 139
    move-result v1

    .line 140
    if-nez v1, :cond_b

    .line 141
    .line 142
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    .line 143
    .line 144
    .line 145
    .line 146
    .line 147
    cmp-long v6, p3, v1

    .line 148
    .line 149
    iget-wide v9, p0, Le3;->i:J

    .line 150
    .line 151
    if-nez v6, :cond_8

    .line 152
    .line 153
    goto :goto_6

    .line 154
    :cond_8
    cmp-long v1, v3, v1

    .line 155
    .line 156
    if-eqz v1, :cond_9

    .line 157
    .line 158
    sub-long v1, p3, v3

    .line 159
    .line 160
    goto :goto_5

    .line 161
    :cond_9
    move-wide v1, p3

    .line 162
    :goto_5
    long-to-float v1, v1

    .line 163
    iget v2, p0, Le3;->o:F

    .line 164
    .line 165
    mul-float/2addr v1, v2

    .line 166
    float-to-long v1, v1

    .line 167
    invoke-static {v1, v2, v9, v10}, Ljava/lang/Math;->min(JJ)J

    .line 168
    .line 169
    .line 170
    move-result-wide v9

    .line 171
    :goto_6
    if-ge v5, v8, :cond_a

    .line 172
    .line 173
    cmp-long v1, p1, v9

    .line 174
    .line 175
    if-gez v1, :cond_a

    .line 176
    .line 177
    goto :goto_7

    .line 178
    :cond_a
    if-le v5, v8, :cond_b

    .line 179
    .line 180
    iget-wide v1, p0, Le3;->j:J

    .line 181
    .line 182
    cmp-long p1, p1, v1

    .line 183
    .line 184
    if-ltz p1, :cond_b

    .line 185
    .line 186
    :goto_7
    move v5, v8

    .line 187
    :cond_b
    if-ne v5, v8, :cond_c

    .line 188
    .line 189
    goto :goto_8

    .line 190
    :cond_c
    const/4 v0, 0x3

    .line 191
    :goto_8
    iput v0, p0, Le3;->t:I

    .line 192
    .line 193
    iput v5, p0, Le3;->s:I

    .line 194
    .line 195
    return-void
.end method

.method public final m(JJ)I
    .locals 4

    .line 1
    const/4 v0, 0x0

    .line 2
    move v1, v0

    .line 3
    :goto_0
    iget v2, p0, Lzc;->b:I

    .line 4
    .line 5
    if-ge v0, v2, :cond_3

    .line 6
    .line 7
    const-wide/high16 v2, -0x8000000000000000L

    .line 8
    .line 9
    cmp-long v2, p1, v2

    .line 10
    .line 11
    if-eqz v2, :cond_0

    .line 12
    .line 13
    invoke-virtual {p0, v0, p1, p2}, Lzc;->i(IJ)Z

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    if-nez v2, :cond_2

    .line 18
    .line 19
    :cond_0
    iget-object v1, p0, Lzc;->d:[Llw;

    .line 20
    .line 21
    aget-object v1, v1, v0

    .line 22
    .line 23
    iget v1, v1, Llw;->j:I

    .line 24
    .line 25
    int-to-long v1, v1

    .line 26
    cmp-long v1, v1, p3

    .line 27
    .line 28
    if-gtz v1, :cond_1

    .line 29
    .line 30
    return v0

    .line 31
    :cond_1
    move v1, v0

    .line 32
    :cond_2
    add-int/lit8 v0, v0, 0x1

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_3
    return v1
.end method

.method public final n()J
    .locals 7

    .line 1
    iget-object v0, p0, Le3;->h:Lic;

    .line 2
    .line 3
    invoke-interface {v0}, Lic;->c()J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    long-to-float v0, v0

    .line 8
    iget v1, p0, Le3;->n:F

    .line 9
    .line 10
    mul-float/2addr v0, v1

    .line 11
    float-to-long v0, v0

    .line 12
    long-to-float v0, v0

    .line 13
    iget v1, p0, Le3;->r:F

    .line 14
    .line 15
    div-float/2addr v0, v1

    .line 16
    float-to-long v0, v0

    .line 17
    iget-object p0, p0, Le3;->p:Lv40;

    .line 18
    .line 19
    invoke-virtual {p0}, Ljava/util/AbstractCollection;->isEmpty()Z

    .line 20
    .line 21
    .line 22
    move-result v2

    .line 23
    if-eqz v2, :cond_0

    .line 24
    .line 25
    return-wide v0

    .line 26
    :cond_0
    const/4 v2, 0x1

    .line 27
    move v3, v2

    .line 28
    :goto_0
    invoke-virtual {p0}, Ljava/util/AbstractCollection;->size()I

    .line 29
    .line 30
    .line 31
    move-result v4

    .line 32
    sub-int/2addr v4, v2

    .line 33
    if-ge v3, v4, :cond_1

    .line 34
    .line 35
    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object v4

    .line 39
    check-cast v4, Ld3;

    .line 40
    .line 41
    iget-wide v4, v4, Ld3;->a:J

    .line 42
    .line 43
    cmp-long v4, v4, v0

    .line 44
    .line 45
    if-gez v4, :cond_1

    .line 46
    .line 47
    add-int/lit8 v3, v3, 0x1

    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_1
    add-int/lit8 v2, v3, -0x1

    .line 51
    .line 52
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    move-result-object v2

    .line 56
    check-cast v2, Ld3;

    .line 57
    .line 58
    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    check-cast p0, Ld3;

    .line 63
    .line 64
    iget-wide v3, v2, Ld3;->a:J

    .line 65
    .line 66
    sub-long/2addr v0, v3

    .line 67
    long-to-float v0, v0

    .line 68
    iget-wide v5, p0, Ld3;->a:J

    .line 69
    .line 70
    sub-long/2addr v5, v3

    .line 71
    long-to-float v1, v5

    .line 72
    div-float/2addr v0, v1

    .line 73
    iget-wide v1, v2, Ld3;->b:J

    .line 74
    .line 75
    iget-wide v3, p0, Ld3;->b:J

    .line 76
    .line 77
    sub-long/2addr v3, v1

    .line 78
    long-to-float p0, v3

    .line 79
    mul-float/2addr v0, p0

    .line 80
    float-to-long v3, v0

    .line 81
    add-long/2addr v1, v3

    .line 82
    return-wide v1
.end method
