.class public final Lq62;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final i:Ly31;

.field public static final j:Lu42;


# instance fields
.field public volatile a:Lae;

.field public final b:Lhy1;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/lang/String;

.field public final e:Z

.field public final f:Lor2;

.field public final g:Lor1;

.field public final h:Liw1;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    new-instance v0, Ly31;

    .line 2
    .line 3
    const/16 v1, 0x1c

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v0, v1, v2}, Ly31;-><init>(IB)V

    .line 7
    .line 8
    .line 9
    sput-object v0, Lq62;->i:Ly31;

    .line 10
    .line 11
    new-instance v0, Lu42;

    .line 12
    .line 13
    sget-object v1, Lgt1;->k:Lgt1;

    .line 14
    .line 15
    sget v3, Lor2;->k:I

    .line 16
    .line 17
    sget-object v3, Ljt2;->r:Ljt2;

    .line 18
    .line 19
    invoke-direct {v0, v1, v2, v3}, Lu42;-><init>(Lyo2;ZLor2;)V

    .line 20
    .line 21
    .line 22
    sput-object v0, Lq62;->j:Lu42;

    .line 23
    .line 24
    return-void
.end method

.method public constructor <init>(Lhy1;Lu42;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lq62;->b:Lhy1;

    .line 5
    .line 6
    iget-object v0, p1, Lhy1;->b:Landroid/content/Context;

    .line 7
    .line 8
    invoke-virtual {p2, v0}, Lu42;->a(Landroid/content/Context;)Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    iput-object v0, p0, Lq62;->c:Ljava/lang/String;

    .line 13
    .line 14
    const-string v1, ""

    .line 15
    .line 16
    iput-object v1, p0, Lq62;->d:Ljava/lang/String;

    .line 17
    .line 18
    iget-boolean v1, p2, Lu42;->b:Z

    .line 19
    .line 20
    iput-boolean v1, p0, Lq62;->e:Z

    .line 21
    .line 22
    iget-object p2, p2, Lu42;->c:Lor2;

    .line 23
    .line 24
    iput-object p2, p0, Lq62;->f:Lor2;

    .line 25
    .line 26
    const/4 p2, 0x0

    .line 27
    iput-object p2, p0, Lq62;->a:Lae;

    .line 28
    .line 29
    new-instance p2, Lor1;

    .line 30
    .line 31
    const/16 v1, 0x1c

    .line 32
    .line 33
    invoke-direct {p2, v1}, Lor1;-><init>(I)V

    .line 34
    .line 35
    .line 36
    iput-object p2, p0, Lq62;->g:Lor1;

    .line 37
    .line 38
    new-instance p2, Liw1;

    .line 39
    .line 40
    invoke-direct {p2, p1, v0}, Liw1;-><init>(Lhy1;Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    iput-object p2, p0, Lq62;->h:Liw1;

    .line 44
    .line 45
    return-void
.end method


# virtual methods
.method public final a()Lae;
    .locals 6

    .line 1
    iget-object v0, p0, Lq62;->a:Lae;

    .line 2
    .line 3
    if-nez v0, :cond_5

    .line 4
    .line 5
    monitor-enter p0

    .line 6
    :try_start_0
    iget-object v0, p0, Lq62;->a:Lae;

    .line 7
    .line 8
    if-nez v0, :cond_4

    .line 9
    .line 10
    invoke-static {}, Landroid/os/StrictMode;->allowThreadDiskWrites()Landroid/os/StrictMode$ThreadPolicy;

    .line 11
    .line 12
    .line 13
    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 14
    :try_start_1
    iget-object v1, p0, Lq62;->h:Liw1;

    .line 15
    .line 16
    invoke-virtual {v1}, Liw1;->a()Lae;

    .line 17
    .line 18
    .line 19
    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 20
    :try_start_2
    invoke-static {v0}, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V

    .line 21
    .line 22
    .line 23
    iget-object v0, v1, Lae;->e:Ljava/lang/Object;

    .line 24
    .line 25
    check-cast v0, Lih;

    .line 26
    .line 27
    iget v0, v0, Lih;->c:I

    .line 28
    .line 29
    add-int/lit8 v0, v0, -0x2

    .line 30
    .line 31
    const/16 v2, 0xf

    .line 32
    .line 33
    if-eq v0, v2, :cond_2

    .line 34
    .line 35
    const/16 v2, 0x10

    .line 36
    .line 37
    if-eq v0, v2, :cond_2

    .line 38
    .line 39
    iget-object v0, p0, Lq62;->b:Lhy1;

    .line 40
    .line 41
    iget-object v2, v0, Lhy1;->g:Lpb2;

    .line 42
    .line 43
    invoke-virtual {v2}, Lpb2;->a()V

    .line 44
    .line 45
    .line 46
    iget-object v2, v1, Lae;->e:Ljava/lang/Object;

    .line 47
    .line 48
    check-cast v2, Lih;

    .line 49
    .line 50
    iget-boolean v2, v2, Lih;->b:Z

    .line 51
    .line 52
    if-eqz v2, :cond_0

    .line 53
    .line 54
    iget-object v2, v1, Lae;->b:Ljava/lang/Object;

    .line 55
    .line 56
    check-cast v2, Ljava/lang/String;

    .line 57
    .line 58
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    .line 59
    .line 60
    .line 61
    move-result v2

    .line 62
    if-eqz v2, :cond_0

    .line 63
    .line 64
    invoke-virtual {v0}, Lhy1;->a()Lk23;

    .line 65
    .line 66
    .line 67
    move-result-object v0

    .line 68
    new-instance v2, La52;

    .line 69
    .line 70
    const/4 v3, 0x0

    .line 71
    invoke-direct {v2, p0, v3}, La52;-><init>(Lq62;I)V

    .line 72
    .line 73
    .line 74
    invoke-virtual {v0, v2}, Lk23;->execute(Ljava/lang/Runnable;)V

    .line 75
    .line 76
    .line 77
    invoke-static {}, Lqa2;->A()Lqa2;

    .line 78
    .line 79
    .line 80
    move-result-object v0

    .line 81
    iget-object v1, v1, Lae;->e:Ljava/lang/Object;

    .line 82
    .line 83
    check-cast v1, Lih;

    .line 84
    .line 85
    new-instance v2, Lae;

    .line 86
    .line 87
    invoke-direct {v2, v0, v1}, Lae;-><init>(Lqa2;Lih;)V

    .line 88
    .line 89
    .line 90
    move-object v0, v2

    .line 91
    goto :goto_0

    .line 92
    :catchall_0
    move-exception v0

    .line 93
    goto/16 :goto_2

    .line 94
    .line 95
    :cond_0
    invoke-virtual {v0}, Lhy1;->a()Lk23;

    .line 96
    .line 97
    .line 98
    move-result-object v2

    .line 99
    new-instance v3, La52;

    .line 100
    .line 101
    const/4 v4, 0x3

    .line 102
    invoke-direct {v3, p0, v4}, La52;-><init>(Lq62;I)V

    .line 103
    .line 104
    .line 105
    invoke-virtual {v2, v3}, Lk23;->execute(Ljava/lang/Runnable;)V

    .line 106
    .line 107
    .line 108
    iget-object v2, v0, Lhy1;->a:Liw1;

    .line 109
    .line 110
    iget-object v3, v1, Lae;->c:Ljava/lang/Object;

    .line 111
    .line 112
    check-cast v3, Lmq1;

    .line 113
    .line 114
    iget-object v4, p0, Lq62;->f:Lor2;

    .line 115
    .line 116
    iget-object v5, p0, Lq62;->c:Ljava/lang/String;

    .line 117
    .line 118
    invoke-virtual {v2, v3, v4, v5}, Liw1;->d(Lmq1;Ljava/util/Set;Ljava/lang/String;)V

    .line 119
    .line 120
    .line 121
    iget-object v2, p0, Lq62;->d:Ljava/lang/String;

    .line 122
    .line 123
    const-string v3, ""

    .line 124
    .line 125
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 126
    .line 127
    .line 128
    move-result v2

    .line 129
    if-nez v2, :cond_1

    .line 130
    .line 131
    invoke-virtual {v0}, Lhy1;->a()Lk23;

    .line 132
    .line 133
    .line 134
    move-result-object v2

    .line 135
    new-instance v3, La52;

    .line 136
    .line 137
    const/4 v4, 0x1

    .line 138
    invoke-direct {v3, p0, v4}, La52;-><init>(Lq62;I)V

    .line 139
    .line 140
    .line 141
    invoke-virtual {v2, v3}, Lk23;->execute(Ljava/lang/Runnable;)V

    .line 142
    .line 143
    .line 144
    :cond_1
    iget-object v2, p0, Lq62;->h:Liw1;

    .line 145
    .line 146
    iget-object v2, v2, Liw1;->j:Ljava/lang/Object;

    .line 147
    .line 148
    check-cast v2, Lhy1;

    .line 149
    .line 150
    iget-object v2, v2, Lhy1;->g:Lpb2;

    .line 151
    .line 152
    sget-object v3, Lq23;->m:Lq23;

    .line 153
    .line 154
    invoke-virtual {v2}, Lpb2;->d()Lj22;

    .line 155
    .line 156
    .line 157
    move-result-object v2

    .line 158
    invoke-virtual {v2}, Lj22;->u()Z

    .line 159
    .line 160
    .line 161
    move-result v4

    .line 162
    if-eqz v4, :cond_2

    .line 163
    .line 164
    invoke-virtual {v2}, Lj22;->z()Lgr1;

    .line 165
    .line 166
    .line 167
    move-result-object v4

    .line 168
    invoke-virtual {v4, v3}, Ljava/util/AbstractCollection;->contains(Ljava/lang/Object;)Z

    .line 169
    .line 170
    .line 171
    move-result v3

    .line 172
    if-eqz v3, :cond_2

    .line 173
    .line 174
    invoke-virtual {v2}, Lj22;->F()Z

    .line 175
    .line 176
    .line 177
    move-result v2

    .line 178
    if-nez v2, :cond_2

    .line 179
    .line 180
    invoke-virtual {v0}, Lhy1;->a()Lk23;

    .line 181
    .line 182
    .line 183
    move-result-object v0

    .line 184
    new-instance v2, La52;

    .line 185
    .line 186
    const/4 v3, 0x2

    .line 187
    invoke-direct {v2, p0, v3}, La52;-><init>(Lq62;I)V

    .line 188
    .line 189
    .line 190
    invoke-virtual {v0, v2}, Lk23;->execute(Ljava/lang/Runnable;)V

    .line 191
    .line 192
    .line 193
    :cond_2
    move-object v0, v1

    .line 194
    :goto_0
    iget-boolean v1, p0, Lq62;->e:Z

    .line 195
    .line 196
    if-eqz v1, :cond_3

    .line 197
    .line 198
    iget-object v1, v0, Lae;->e:Ljava/lang/Object;

    .line 199
    .line 200
    check-cast v1, Lih;

    .line 201
    .line 202
    iget v1, v1, Lih;->c:I

    .line 203
    .line 204
    const/16 v2, 0x11

    .line 205
    .line 206
    if-ne v1, v2, :cond_3

    .line 207
    .line 208
    goto :goto_1

    .line 209
    :cond_3
    iput-object v0, p0, Lq62;->a:Lae;

    .line 210
    .line 211
    goto :goto_1

    .line 212
    :catchall_1
    move-exception v1

    .line 213
    invoke-static {v0}, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V

    .line 214
    .line 215
    .line 216
    throw v1

    .line 217
    :cond_4
    :goto_1
    monitor-exit p0

    .line 218
    return-object v0

    .line 219
    :goto_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 220
    throw v0

    .line 221
    :cond_5
    return-object v0
.end method

.method public final b()V
    .locals 7

    .line 1
    iget-object v0, p0, Lq62;->h:Liw1;

    .line 2
    .line 3
    iget-object v1, v0, Liw1;->j:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v1, Lhy1;

    .line 6
    .line 7
    iget-object v2, v1, Lhy1;->d:Lwp2;

    .line 8
    .line 9
    invoke-interface {v2}, Lwp2;->g()Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v2

    .line 13
    check-cast v2, Li02;

    .line 14
    .line 15
    iget-object v3, v0, Liw1;->k:Ljava/lang/Object;

    .line 16
    .line 17
    check-cast v3, Ljava/lang/String;

    .line 18
    .line 19
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    .line 21
    .line 22
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    .line 24
    .line 25
    iget-object v2, v2, Li02;->a:Lnw1;

    .line 26
    .line 27
    invoke-static {}, Lbc;->b()Lbc;

    .line 28
    .line 29
    .line 30
    move-result-object v4

    .line 31
    new-instance v5, Ly31;

    .line 32
    .line 33
    const/16 v6, 0x1a

    .line 34
    .line 35
    invoke-direct {v5, v3, v6}, Ly31;-><init>(Ljava/lang/Object;I)V

    .line 36
    .line 37
    .line 38
    iput-object v5, v4, Lbc;->d:Ljava/lang/Object;

    .line 39
    .line 40
    invoke-virtual {v4}, Lbc;->a()Lbc;

    .line 41
    .line 42
    .line 43
    move-result-object v3

    .line 44
    const/4 v4, 0x0

    .line 45
    invoke-virtual {v2, v4, v3}, Lb00;->b(ILbc;)Lwz2;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    new-instance v3, Loy2;

    .line 50
    .line 51
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 52
    .line 53
    .line 54
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 55
    .line 56
    .line 57
    new-instance v5, Lwz2;

    .line 58
    .line 59
    invoke-direct {v5}, Lwz2;-><init>()V

    .line 60
    .line 61
    .line 62
    new-instance v6, Lfz1;

    .line 63
    .line 64
    invoke-direct {v6, v3, v5, v4}, Lfz1;-><init>(Lzj;Lwz2;I)V

    .line 65
    .line 66
    .line 67
    iget-object v3, v2, Lwz2;->b:Ln7;

    .line 68
    .line 69
    invoke-virtual {v3, v6}, Ln7;->c(Ltr2;)V

    .line 70
    .line 71
    .line 72
    invoke-virtual {v2}, Lwz2;->m()V

    .line 73
    .line 74
    .line 75
    invoke-static {v5}, Li02;->b(Lwz2;)Lm03;

    .line 76
    .line 77
    .line 78
    move-result-object v2

    .line 79
    sget-object v3, Lgt1;->l:Lgt1;

    .line 80
    .line 81
    invoke-virtual {v1}, Lhy1;->a()Lk23;

    .line 82
    .line 83
    .line 84
    move-result-object v1

    .line 85
    sget v5, Lj13;->s:I

    .line 86
    .line 87
    new-instance v5, Li13;

    .line 88
    .line 89
    invoke-direct {v5, v2, v3}, Lj13;-><init>(Lg23;Ljava/lang/Object;)V

    .line 90
    .line 91
    .line 92
    invoke-static {v1, v5}, Lpm2;->a(Ljava/util/concurrent/Executor;Lw13;)Ljava/util/concurrent/Executor;

    .line 93
    .line 94
    .line 95
    move-result-object v1

    .line 96
    invoke-virtual {v2, v5, v1}, Lx03;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 97
    .line 98
    .line 99
    new-instance v1, Ln62;

    .line 100
    .line 101
    invoke-direct {v1, v0, v4}, Ln62;-><init>(Ljava/lang/Object;I)V

    .line 102
    .line 103
    .line 104
    iget-object v0, p0, Lq62;->b:Lhy1;

    .line 105
    .line 106
    invoke-virtual {v0}, Lhy1;->a()Lk23;

    .line 107
    .line 108
    .line 109
    move-result-object v2

    .line 110
    invoke-static {v5, v1, v2}, Lnm2;->c(Lg23;Lo13;Ljava/util/concurrent/Executor;)Lh13;

    .line 111
    .line 112
    .line 113
    move-result-object v1

    .line 114
    new-instance v2, Lk52;

    .line 115
    .line 116
    const/4 v3, 0x1

    .line 117
    invoke-direct {v2, p0, v5, v3}, Lk52;-><init>(Lq62;Li13;I)V

    .line 118
    .line 119
    .line 120
    invoke-virtual {v0}, Lhy1;->a()Lk23;

    .line 121
    .line 122
    .line 123
    move-result-object p0

    .line 124
    invoke-virtual {v1, v2, p0}, Lx03;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 125
    .line 126
    .line 127
    return-void
.end method
