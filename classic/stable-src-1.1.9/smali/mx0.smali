.class public final Lmx0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final h:Lb8;

.field public static i:Z = true


# instance fields
.field public final a:Lb8;

.field public final b:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final c:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final d:Lcl2;

.field public final e:Ldy2;

.field public final f:Lqz0;

.field public final g:Lmg;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lb8;

    .line 2
    .line 3
    const/4 v1, 0x3

    .line 4
    invoke-direct {v0, v1}, Lb8;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Lmx0;->h:Lb8;

    .line 8
    .line 9
    return-void
.end method

.method public constructor <init>(Ldy2;Lcl2;Lmg;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Lmx0;->b:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 11
    .line 12
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 13
    .line 14
    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 15
    .line 16
    .line 17
    iput-object v0, p0, Lmx0;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 18
    .line 19
    sget-object v0, Lmx0;->h:Lb8;

    .line 20
    .line 21
    iput-object v0, p0, Lmx0;->a:Lb8;

    .line 22
    .line 23
    iput-object p1, p0, Lmx0;->e:Ldy2;

    .line 24
    .line 25
    iput-object p2, p0, Lmx0;->d:Lcl2;

    .line 26
    .line 27
    invoke-static {}, Lof0;->c()Lof0;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    invoke-virtual {p1}, Lof0;->b()Landroid/content/Context;

    .line 32
    .line 33
    .line 34
    move-result-object p1

    .line 35
    new-instance p2, Lqz0;

    .line 36
    .line 37
    const/16 v0, 0x1b

    .line 38
    .line 39
    invoke-direct {p2, p1, v0}, Lqz0;-><init>(Landroid/content/Context;I)V

    .line 40
    .line 41
    .line 42
    iput-object p2, p0, Lmx0;->f:Lqz0;

    .line 43
    .line 44
    iput-object p3, p0, Lmx0;->g:Lmg;

    .line 45
    .line 46
    return-void
.end method


# virtual methods
.method public final a(Ljava/util/concurrent/Executor;Ljava/util/concurrent/Callable;Ly71;)Lwz2;
    .locals 8

    .line 1
    iget-object v0, p0, Lmx0;->b:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-lez v0, :cond_1

    .line 8
    .line 9
    iget-object v0, p3, Ly71;->j:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v0, Lwz2;

    .line 12
    .line 13
    invoke-virtual {v0}, Lwz2;->f()Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-eqz v0, :cond_0

    .line 18
    .line 19
    new-instance p0, Lwz2;

    .line 20
    .line 21
    invoke-direct {p0}, Lwz2;-><init>()V

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0}, Lwz2;->k()V

    .line 25
    .line 26
    .line 27
    return-object p0

    .line 28
    :cond_0
    new-instance v3, Ly31;

    .line 29
    .line 30
    const/4 v0, 0x7

    .line 31
    const/4 v1, 0x0

    .line 32
    invoke-direct {v3, v0, v1}, Ly31;-><init>(IB)V

    .line 33
    .line 34
    .line 35
    new-instance v5, Lyw0;

    .line 36
    .line 37
    iget-object v0, v3, Ly31;->j:Ljava/lang/Object;

    .line 38
    .line 39
    check-cast v0, Ly71;

    .line 40
    .line 41
    invoke-direct {v5, v0}, Lyw0;-><init>(Ly71;)V

    .line 42
    .line 43
    .line 44
    new-instance v7, Lbl2;

    .line 45
    .line 46
    invoke-direct {v7, p1, p3, v3, v5}, Lbl2;-><init>(Ljava/util/concurrent/Executor;Ly71;Ly31;Lyw0;)V

    .line 47
    .line 48
    .line 49
    new-instance v0, Lkt;

    .line 50
    .line 51
    const/4 v6, 0x1

    .line 52
    move-object v1, p0

    .line 53
    move-object v4, p2

    .line 54
    move-object v2, p3

    .line 55
    invoke-direct/range {v0 .. v6}, Lkt;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 56
    .line 57
    .line 58
    iget-object p0, v1, Lmx0;->a:Lb8;

    .line 59
    .line 60
    invoke-virtual {p0, v0, v7}, Lb8;->f(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 61
    .line 62
    .line 63
    iget-object p0, v5, Lyw0;->a:Lwz2;

    .line 64
    .line 65
    return-object p0

    .line 66
    :cond_1
    invoke-static {}, Lyf0;->n()V

    .line 67
    .line 68
    .line 69
    const/4 p0, 0x0

    .line 70
    return-object p0
.end method

.method public final b(Lk50;)Lgx0;
    .locals 5

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 3
    .line 4
    .line 5
    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 6
    :try_start_1
    iget-object v2, p0, Lmx0;->d:Lcl2;

    .line 7
    .line 8
    invoke-interface {v2, p1}, Lcl2;->c(Lk50;)Lgx0;

    .line 9
    .line 10
    .line 11
    move-result-object v2

    .line 12
    sget-object v3, Ltp2;->j:Ltp2;

    .line 13
    .line 14
    invoke-virtual {p0, v3, v0, v1, p1}, Lmx0;->c(Ltp2;JLk50;)V

    .line 15
    .line 16
    .line 17
    const/4 v3, 0x0

    .line 18
    sput-boolean v3, Lmx0;->i:Z
    :try_end_1
    .catch Lpf0; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 19
    .line 20
    monitor-exit p0

    .line 21
    return-object v2

    .line 22
    :catchall_0
    move-exception p1

    .line 23
    goto :goto_1

    .line 24
    :catch_0
    move-exception v2

    .line 25
    :try_start_2
    iget v3, v2, Lpf0;->c:I

    .line 26
    .line 27
    const/16 v4, 0xe

    .line 28
    .line 29
    if-ne v3, v4, :cond_0

    .line 30
    .line 31
    sget-object v3, Ltp2;->k:Ltp2;

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_0
    sget-object v3, Ltp2;->n:Ltp2;

    .line 35
    .line 36
    :goto_0
    invoke-virtual {p0, v3, v0, v1, p1}, Lmx0;->c(Ltp2;JLk50;)V

    .line 37
    .line 38
    .line 39
    throw v2

    .line 40
    :goto_1
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 41
    throw p1
.end method

.method public final c(Ltp2;JLk50;)V
    .locals 22

    .line 1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    sub-long v2, v0, p2

    .line 6
    .line 7
    new-instance v0, Lur2;

    .line 8
    .line 9
    move-object/from16 v1, p0

    .line 10
    .line 11
    move-object/from16 v4, p1

    .line 12
    .line 13
    move-object/from16 v5, p4

    .line 14
    .line 15
    invoke-direct/range {v0 .. v5}, Lur2;-><init>(Lmx0;JLtp2;Lk50;)V

    .line 16
    .line 17
    .line 18
    move-object/from16 v21, v4

    .line 19
    .line 20
    move-object v4, v0

    .line 21
    move-object/from16 v0, v21

    .line 22
    .line 23
    iget-object v5, v1, Lmx0;->e:Ldy2;

    .line 24
    .line 25
    sget-object v6, Lup2;->o:Lup2;

    .line 26
    .line 27
    invoke-virtual {v5, v4, v6}, Ldy2;->b(Lcy2;Lup2;)V

    .line 28
    .line 29
    .line 30
    new-instance v4, Liw1;

    .line 31
    .line 32
    const/4 v5, 0x3

    .line 33
    invoke-direct {v4, v5}, Liw1;-><init>(I)V

    .line 34
    .line 35
    .line 36
    iput-object v0, v4, Liw1;->j:Ljava/lang/Object;

    .line 37
    .line 38
    sget-boolean v5, Lmx0;->i:Z

    .line 39
    .line 40
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 41
    .line 42
    .line 43
    move-result-object v5

    .line 44
    iput-object v5, v4, Liw1;->k:Ljava/lang/Object;

    .line 45
    .line 46
    new-instance v5, Lrp2;

    .line 47
    .line 48
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 49
    .line 50
    .line 51
    iget-object v6, v1, Lmx0;->g:Lmg;

    .line 52
    .line 53
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 54
    .line 55
    .line 56
    sget-object v6, Lev2;->j:Lev2;

    .line 57
    .line 58
    iput-object v6, v5, Lrp2;->a:Ljava/lang/Object;

    .line 59
    .line 60
    new-instance v6, Lhv2;

    .line 61
    .line 62
    invoke-direct {v6, v5}, Lhv2;-><init>(Lrp2;)V

    .line 63
    .line 64
    .line 65
    iput-object v6, v4, Liw1;->l:Ljava/lang/Object;

    .line 66
    .line 67
    new-instance v5, Lr32;

    .line 68
    .line 69
    invoke-direct {v5, v4}, Lr32;-><init>(Liw1;)V

    .line 70
    .line 71
    .line 72
    new-instance v7, Lkx1;

    .line 73
    .line 74
    const/4 v4, 0x4

    .line 75
    invoke-direct {v7, v1, v4}, Lkx1;-><init>(Ljava/lang/Object;I)V

    .line 76
    .line 77
    .line 78
    sget-object v4, Lup2;->j:Lup2;

    .line 79
    .line 80
    sget-object v8, Lm92;->c:Lm92;

    .line 81
    .line 82
    move-object v4, v5

    .line 83
    move-wide v5, v2

    .line 84
    new-instance v2, Lay2;

    .line 85
    .line 86
    iget-object v3, v1, Lmx0;->e:Ldy2;

    .line 87
    .line 88
    invoke-direct/range {v2 .. v7}, Lay2;-><init>(Ldy2;Lr32;JLkx1;)V

    .line 89
    .line 90
    .line 91
    move-object v4, v2

    .line 92
    move-wide v2, v5

    .line 93
    invoke-virtual {v8, v4}, Lm92;->execute(Ljava/lang/Runnable;)V

    .line 94
    .line 95
    .line 96
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 97
    .line 98
    .line 99
    move-result-wide v15

    .line 100
    sub-long v13, v15, v2

    .line 101
    .line 102
    iget-object v2, v1, Lmx0;->f:Lqz0;

    .line 103
    .line 104
    iget-object v1, v1, Lmx0;->g:Lmg;

    .line 105
    .line 106
    invoke-virtual {v1}, Lmg;->a()Z

    .line 107
    .line 108
    .line 109
    move-result v1

    .line 110
    if-eqz v1, :cond_0

    .line 111
    .line 112
    const/16 v1, 0x5efc

    .line 113
    .line 114
    :goto_0
    move v10, v1

    .line 115
    goto :goto_1

    .line 116
    :cond_0
    const/16 v1, 0x5f0a

    .line 117
    .line 118
    goto :goto_0

    .line 119
    :goto_1
    iget v11, v0, Ltp2;->c:I

    .line 120
    .line 121
    monitor-enter v2

    .line 122
    :try_start_0
    iget-object v0, v2, Lqz0;->k:Ljava/lang/Object;

    .line 123
    .line 124
    check-cast v0, Ljava/util/concurrent/atomic/AtomicLong;

    .line 125
    .line 126
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 127
    .line 128
    .line 129
    move-result-wide v3

    .line 130
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    .line 131
    .line 132
    .line 133
    move-result-wide v0

    .line 134
    const-wide/16 v5, -0x1

    .line 135
    .line 136
    cmp-long v0, v0, v5

    .line 137
    .line 138
    if-nez v0, :cond_1

    .line 139
    .line 140
    goto :goto_2

    .line 141
    :cond_1
    iget-object v0, v2, Lqz0;->k:Ljava/lang/Object;

    .line 142
    .line 143
    check-cast v0, Ljava/util/concurrent/atomic/AtomicLong;

    .line 144
    .line 145
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    .line 146
    .line 147
    .line 148
    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 149
    sub-long v0, v3, v0

    .line 150
    .line 151
    const-wide/32 v5, 0x1b7740

    .line 152
    .line 153
    .line 154
    cmp-long v0, v0, v5

    .line 155
    .line 156
    if-gtz v0, :cond_2

    .line 157
    .line 158
    monitor-exit v2

    .line 159
    return-void

    .line 160
    :cond_2
    :goto_2
    :try_start_1
    iget-object v0, v2, Lqz0;->j:Ljava/lang/Object;

    .line 161
    .line 162
    check-cast v0, Ljv;

    .line 163
    .line 164
    new-instance v1, Lbx0;

    .line 165
    .line 166
    new-instance v9, Llf0;

    .line 167
    .line 168
    const/16 v19, 0x0

    .line 169
    .line 170
    const/16 v20, -0x1

    .line 171
    .line 172
    const/4 v12, 0x0

    .line 173
    const/16 v17, 0x0

    .line 174
    .line 175
    const/16 v18, 0x0

    .line 176
    .line 177
    invoke-direct/range {v9 .. v20}, Llf0;-><init>(IIIJJLjava/lang/String;Ljava/lang/String;II)V

    .line 178
    .line 179
    .line 180
    filled-new-array {v9}, [Llf0;

    .line 181
    .line 182
    .line 183
    move-result-object v5

    .line 184
    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 185
    .line 186
    .line 187
    move-result-object v5

    .line 188
    const/4 v6, 0x0

    .line 189
    invoke-direct {v1, v5, v6}, Lbx0;-><init>(Ljava/util/List;I)V

    .line 190
    .line 191
    .line 192
    invoke-virtual {v0, v1}, Ljv;->c(Lbx0;)Lwz2;

    .line 193
    .line 194
    .line 195
    move-result-object v0

    .line 196
    new-instance v1, Lcq0;

    .line 197
    .line 198
    invoke-direct {v1, v2, v3, v4}, Lcq0;-><init>(Lqz0;J)V

    .line 199
    .line 200
    .line 201
    invoke-virtual {v0, v1}, Lwz2;->a(Lji0;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 202
    .line 203
    .line 204
    monitor-exit v2

    .line 205
    return-void

    .line 206
    :catchall_0
    move-exception v0

    .line 207
    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 208
    throw v0
.end method
