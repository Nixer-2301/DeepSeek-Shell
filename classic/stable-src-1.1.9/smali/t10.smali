.class public final Lt10;
.super Lvc;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final i:Li;

.field public final j:Ly31;

.field public final k:Lbh;

.field public final l:Luf0;

.field public final m:Ltm2;

.field public final n:Z

.field public final o:I

.field public final p:Lon;

.field public final q:J

.field public r:Lvc0;

.field public s:Len;

.field public t:Lzc0;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    const-string v0, "media3.exoplayer.hls"

    .line 2
    .line 3
    invoke-static {v0}, Lad0;->a(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public constructor <init>(Lzc0;Ly31;Li;Lbh;Ltm2;Lon;JZI)V
    .locals 1

    .line 1
    sget-object v0, Luf0;->j:Luf0;

    .line 2
    .line 3
    invoke-direct {p0}, Lvc;-><init>()V

    .line 4
    .line 5
    .line 6
    iput-object p1, p0, Lt10;->t:Lzc0;

    .line 7
    .line 8
    iget-object p1, p1, Lzc0;->c:Lvc0;

    .line 9
    .line 10
    iput-object p1, p0, Lt10;->r:Lvc0;

    .line 11
    .line 12
    iput-object p2, p0, Lt10;->j:Ly31;

    .line 13
    .line 14
    iput-object p3, p0, Lt10;->i:Li;

    .line 15
    .line 16
    iput-object p4, p0, Lt10;->k:Lbh;

    .line 17
    .line 18
    iput-object v0, p0, Lt10;->l:Luf0;

    .line 19
    .line 20
    iput-object p5, p0, Lt10;->m:Ltm2;

    .line 21
    .line 22
    iput-object p6, p0, Lt10;->p:Lon;

    .line 23
    .line 24
    iput-wide p7, p0, Lt10;->q:J

    .line 25
    .line 26
    iput-boolean p9, p0, Lt10;->n:Z

    .line 27
    .line 28
    iput p10, p0, Lt10;->o:I

    .line 29
    .line 30
    return-void
.end method

.method public static s(JLjava/util/List;)Ln10;
    .locals 6

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x0

    .line 3
    :goto_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result v2

    .line 7
    if-ge v1, v2, :cond_2

    .line 8
    .line 9
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v2

    .line 13
    check-cast v2, Ln10;

    .line 14
    .line 15
    iget-wide v3, v2, Lq10;->m:J

    .line 16
    .line 17
    cmp-long v5, v3, p0

    .line 18
    .line 19
    if-gtz v5, :cond_0

    .line 20
    .line 21
    iget-boolean v5, v2, Ln10;->t:Z

    .line 22
    .line 23
    if-eqz v5, :cond_0

    .line 24
    .line 25
    move-object v0, v2

    .line 26
    goto :goto_1

    .line 27
    :cond_0
    cmp-long v2, v3, p0

    .line 28
    .line 29
    if-lez v2, :cond_1

    .line 30
    .line 31
    goto :goto_2

    .line 32
    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_2
    :goto_2
    return-object v0
.end method


# virtual methods
.method public final a(Lmd0;Lv6;J)Lid0;
    .locals 14

    .line 1
    new-instance v8, Ljq;

    .line 2
    .line 3
    iget-object v0, p0, Lvc;->c:Ljq;

    .line 4
    .line 5
    iget-object v0, v0, Ljq;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    invoke-direct {v8, v0, v1, p1}, Ljq;-><init>(Ljava/util/concurrent/CopyOnWriteArrayList;ILmd0;)V

    .line 9
    .line 10
    .line 11
    new-instance v6, Ljq;

    .line 12
    .line 13
    iget-object v0, p0, Lvc;->d:Ljq;

    .line 14
    .line 15
    iget-object v0, v0, Ljq;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 16
    .line 17
    invoke-direct {v6, v0, v1, p1}, Ljq;-><init>(Ljava/util/concurrent/CopyOnWriteArrayList;ILmd0;)V

    .line 18
    .line 19
    .line 20
    new-instance v0, Lj10;

    .line 21
    .line 22
    iget-object v4, p0, Lt10;->s:Len;

    .line 23
    .line 24
    iget-object v13, p0, Lvc;->g:Lsk0;

    .line 25
    .line 26
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 27
    .line 28
    .line 29
    iget-object v1, p0, Lt10;->i:Li;

    .line 30
    .line 31
    iget-object v2, p0, Lt10;->p:Lon;

    .line 32
    .line 33
    iget-object v3, p0, Lt10;->j:Ly31;

    .line 34
    .line 35
    iget-object v5, p0, Lt10;->l:Luf0;

    .line 36
    .line 37
    iget-object v7, p0, Lt10;->m:Ltm2;

    .line 38
    .line 39
    iget-object v10, p0, Lt10;->k:Lbh;

    .line 40
    .line 41
    iget-boolean v11, p0, Lt10;->n:Z

    .line 42
    .line 43
    iget v12, p0, Lt10;->o:I

    .line 44
    .line 45
    move-object/from16 v9, p2

    .line 46
    .line 47
    invoke-direct/range {v0 .. v13}, Lj10;-><init>(Li;Lon;Ly31;Len;Luf0;Ljq;Ltm2;Ljq;Lv6;Lbh;ZILsk0;)V

    .line 48
    .line 49
    .line 50
    return-object v0
.end method

.method public final declared-synchronized g()Lzc0;
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lt10;->t:Lzc0;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3
    .line 4
    monitor-exit p0

    .line 5
    return-object v0

    .line 6
    :catchall_0
    move-exception v0

    .line 7
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 8
    throw v0
.end method

.method public final i()V
    .locals 1

    .line 1
    iget-object p0, p0, Lt10;->p:Lon;

    .line 2
    .line 3
    iget-object v0, p0, Lon;->o:Lv6;

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    invoke-virtual {v0}, Lv6;->w()V

    .line 8
    .line 9
    .line 10
    :cond_0
    iget-object v0, p0, Lon;->t:Lkj0;

    .line 11
    .line 12
    if-nez v0, :cond_2

    .line 13
    .line 14
    iget-object v0, p0, Lon;->z:Landroid/net/Uri;

    .line 15
    .line 16
    if-eqz v0, :cond_1

    .line 17
    .line 18
    invoke-virtual {p0, v0}, Lon;->k(Landroid/net/Uri;)V

    .line 19
    .line 20
    .line 21
    :cond_1
    return-void

    .line 22
    :cond_2
    throw v0
.end method

.method public final k(Len;)V
    .locals 14

    .line 1
    iput-object p1, p0, Lt10;->s:Len;

    .line 2
    .line 3
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    iget-object p1, p0, Lvc;->g:Lsk0;

    .line 11
    .line 12
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 13
    .line 14
    .line 15
    iget-object p1, p0, Lt10;->l:Luf0;

    .line 16
    .line 17
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    new-instance p1, Ljq;

    .line 21
    .line 22
    iget-object v0, p0, Lvc;->c:Ljq;

    .line 23
    .line 24
    iget-object v0, v0, Ljq;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 25
    .line 26
    const/4 v1, 0x0

    .line 27
    const/4 v2, 0x0

    .line 28
    invoke-direct {p1, v0, v1, v2}, Ljq;-><init>(Ljava/util/concurrent/CopyOnWriteArrayList;ILmd0;)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {p0}, Lt10;->g()Lzc0;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    iget-object v0, v0, Lzc0;->b:Lwc0;

    .line 36
    .line 37
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 38
    .line 39
    .line 40
    iget-object v4, v0, Lwc0;->a:Landroid/net/Uri;

    .line 41
    .line 42
    iget-object v0, p0, Lvc;->h:Lic;

    .line 43
    .line 44
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 45
    .line 46
    .line 47
    iget-object v13, p0, Lt10;->p:Lon;

    .line 48
    .line 49
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 50
    .line 51
    .line 52
    invoke-static {v2}, Lb11;->n(Lqc0;)Landroid/os/Handler;

    .line 53
    .line 54
    .line 55
    move-result-object v2

    .line 56
    iput-object v2, v13, Lon;->p:Landroid/os/Handler;

    .line 57
    .line 58
    iput-object p1, v13, Lon;->n:Ljq;

    .line 59
    .line 60
    iput-object p0, v13, Lon;->q:Lt10;

    .line 61
    .line 62
    iput-object v0, v13, Lon;->r:Lic;

    .line 63
    .line 64
    sget-object v7, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 65
    .line 66
    new-instance v3, Lam;

    .line 67
    .line 68
    const/4 v5, 0x1

    .line 69
    const/4 v6, 0x0

    .line 70
    const-wide/16 v8, 0x0

    .line 71
    .line 72
    const-wide/16 v10, -0x1

    .line 73
    .line 74
    const/4 v12, 0x1

    .line 75
    invoke-direct/range {v3 .. v12}, Lam;-><init>(Landroid/net/Uri;I[BLjava/util/Map;JJI)V

    .line 76
    .line 77
    .line 78
    new-instance p0, Lrj0;

    .line 79
    .line 80
    iget-object p1, v13, Lon;->c:Ly31;

    .line 81
    .line 82
    iget-object p1, p1, Ly31;->j:Ljava/lang/Object;

    .line 83
    .line 84
    check-cast p1, Lwl;

    .line 85
    .line 86
    invoke-interface {p1}, Lwl;->f()Lxl;

    .line 87
    .line 88
    .line 89
    move-result-object p1

    .line 90
    iget-object v0, v13, Lon;->j:La20;

    .line 91
    .line 92
    invoke-interface {v0}, La20;->h()Lqj0;

    .line 93
    .line 94
    .line 95
    move-result-object v0

    .line 96
    const/4 v2, 0x4

    .line 97
    invoke-direct {p0, p1, v3, v2, v0}, Lrj0;-><init>(Lxl;Lam;ILqj0;)V

    .line 98
    .line 99
    .line 100
    iget-object p1, v13, Lon;->o:Lv6;

    .line 101
    .line 102
    const/4 v0, 0x1

    .line 103
    if-nez p1, :cond_0

    .line 104
    .line 105
    move v1, v0

    .line 106
    :cond_0
    invoke-static {v1}, Lza2;->p(Z)V

    .line 107
    .line 108
    .line 109
    new-instance p1, Lv6;

    .line 110
    .line 111
    const-string v1, "DefaultHlsPlaylistTracker:MultivariantPlaylist"

    .line 112
    .line 113
    invoke-direct {p1, v1, v0}, Lv6;-><init>(Ljava/lang/String;I)V

    .line 114
    .line 115
    .line 116
    iput-object p1, v13, Lon;->o:Lv6;

    .line 117
    .line 118
    iget-object v0, v13, Lon;->k:Ltm2;

    .line 119
    .line 120
    iget v1, p0, Lrj0;->c:I

    .line 121
    .line 122
    invoke-virtual {v0, v1}, Ltm2;->j(I)I

    .line 123
    .line 124
    .line 125
    move-result v0

    .line 126
    invoke-virtual {p1, p0, v13, v0}, Lv6;->H(Lq80;Lo80;I)V

    .line 127
    .line 128
    .line 129
    return-void
.end method

.method public final m(Lid0;)V
    .locals 11

    .line 1
    check-cast p1, Lj10;

    .line 2
    .line 3
    iget-object p0, p1, Lj10;->j:Lon;

    .line 4
    .line 5
    iget-object p0, p0, Lon;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 6
    .line 7
    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    iget-object p0, p1, Lj10;->B:[Lk20;

    .line 11
    .line 12
    array-length v0, p0

    .line 13
    const/4 v1, 0x0

    .line 14
    move v2, v1

    .line 15
    :goto_0
    const/4 v3, 0x0

    .line 16
    if-ge v2, v0, :cond_3

    .line 17
    .line 18
    aget-object v4, p0, v2

    .line 19
    .line 20
    iget-boolean v5, v4, Lk20;->L:Z

    .line 21
    .line 22
    if-eqz v5, :cond_1

    .line 23
    .line 24
    iget-object v5, v4, Lk20;->D:[Lj20;

    .line 25
    .line 26
    array-length v6, v5

    .line 27
    move v7, v1

    .line 28
    :goto_1
    if-ge v7, v6, :cond_1

    .line 29
    .line 30
    aget-object v8, v5, v7

    .line 31
    .line 32
    invoke-virtual {v8}, Lj20;->f()V

    .line 33
    .line 34
    .line 35
    iget-object v9, v8, Lj20;->h:Ly71;

    .line 36
    .line 37
    if-eqz v9, :cond_0

    .line 38
    .line 39
    iget-object v10, v8, Lj20;->e:Ljq;

    .line 40
    .line 41
    invoke-virtual {v9, v10}, Ly71;->C(Ljq;)V

    .line 42
    .line 43
    .line 44
    iput-object v3, v8, Lj20;->h:Ly71;

    .line 45
    .line 46
    iput-object v3, v8, Lj20;->g:Llw;

    .line 47
    .line 48
    :cond_0
    add-int/lit8 v7, v7, 0x1

    .line 49
    .line 50
    goto :goto_1

    .line 51
    :cond_1
    iget-object v5, v4, Lk20;->l:Lg10;

    .line 52
    .line 53
    iget-object v6, v5, Lg10;->s:Lzc;

    .line 54
    .line 55
    iget-object v7, v6, Lzc;->c:[I

    .line 56
    .line 57
    invoke-virtual {v6}, Lzc;->e()I

    .line 58
    .line 59
    .line 60
    move-result v6

    .line 61
    aget v6, v7, v6

    .line 62
    .line 63
    iget-object v7, v5, Lg10;->g:Lon;

    .line 64
    .line 65
    iget-object v8, v5, Lg10;->e:[Lf20;

    .line 66
    .line 67
    aget-object v6, v8, v6

    .line 68
    .line 69
    invoke-virtual {v6}, Lf20;->b()Landroid/net/Uri;

    .line 70
    .line 71
    .line 72
    move-result-object v6

    .line 73
    iget-object v7, v7, Lon;->l:Ljava/util/HashMap;

    .line 74
    .line 75
    invoke-virtual {v7, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object v7

    .line 79
    check-cast v7, Lnn;

    .line 80
    .line 81
    if-eqz v7, :cond_2

    .line 82
    .line 83
    iget-object v7, v7, Lnn;->b:Ljava/util/HashMap;

    .line 84
    .line 85
    invoke-virtual {v7, v6}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 86
    .line 87
    .line 88
    move-result v8

    .line 89
    invoke-static {v8}, Lza2;->p(Z)V

    .line 90
    .line 91
    .line 92
    invoke-virtual {v7, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    move-result-object v6

    .line 96
    check-cast v6, Lmn;

    .line 97
    .line 98
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 99
    .line 100
    .line 101
    iput-boolean v1, v6, Lmn;->t:Z

    .line 102
    .line 103
    :cond_2
    iput-object v3, v5, Lg10;->o:Lcd;

    .line 104
    .line 105
    iget-object v5, v4, Lk20;->r:Lv6;

    .line 106
    .line 107
    invoke-virtual {v5, v4}, Lv6;->E(Lk20;)V

    .line 108
    .line 109
    .line 110
    iget-object v5, v4, Lk20;->z:Landroid/os/Handler;

    .line 111
    .line 112
    invoke-virtual {v5, v3}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 113
    .line 114
    .line 115
    const/4 v3, 0x1

    .line 116
    iput-boolean v3, v4, Lk20;->P:Z

    .line 117
    .line 118
    iget-object v3, v4, Lk20;->A:Ljava/util/ArrayList;

    .line 119
    .line 120
    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    .line 121
    .line 122
    .line 123
    add-int/lit8 v2, v2, 0x1

    .line 124
    .line 125
    goto :goto_0

    .line 126
    :cond_3
    iput-object v3, p1, Lj10;->y:Lrb0;

    .line 127
    .line 128
    return-void
.end method

.method public final o()V
    .locals 6

    .line 1
    iget-object v0, p0, Lt10;->p:Lon;

    .line 2
    .line 3
    iget-object v1, v0, Lon;->l:Ljava/util/HashMap;

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    iput-object v2, v0, Lon;->z:Landroid/net/Uri;

    .line 7
    .line 8
    iput-object v2, v0, Lon;->A:Ls10;

    .line 9
    .line 10
    iput-object v2, v0, Lon;->s:Lw10;

    .line 11
    .line 12
    iget-object v3, v0, Lon;->u:Lh10;

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    invoke-virtual {v3}, Lh10;->f()V

    .line 17
    .line 18
    .line 19
    :cond_0
    iput-object v2, v0, Lon;->v:Lv40;

    .line 20
    .line 21
    iput-object v2, v0, Lon;->w:Lv40;

    .line 22
    .line 23
    iput-object v2, v0, Lon;->x:Lv40;

    .line 24
    .line 25
    iput-object v2, v0, Lon;->y:Lv40;

    .line 26
    .line 27
    iput-object v2, v0, Lon;->t:Lkj0;

    .line 28
    .line 29
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    iput-wide v3, v0, Lon;->D:J

    .line 35
    .line 36
    iget-object v3, v0, Lon;->o:Lv6;

    .line 37
    .line 38
    invoke-virtual {v3, v2}, Lv6;->E(Lk20;)V

    .line 39
    .line 40
    .line 41
    iput-object v2, v0, Lon;->o:Lv6;

    .line 42
    .line 43
    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 44
    .line 45
    .line 46
    move-result-object v3

    .line 47
    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 48
    .line 49
    .line 50
    move-result-object v3

    .line 51
    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 52
    .line 53
    .line 54
    move-result v4

    .line 55
    if-eqz v4, :cond_2

    .line 56
    .line 57
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object v4

    .line 61
    check-cast v4, Lnn;

    .line 62
    .line 63
    iget-object v4, v4, Lnn;->b:Ljava/util/HashMap;

    .line 64
    .line 65
    invoke-virtual {v4}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 66
    .line 67
    .line 68
    move-result-object v4

    .line 69
    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 70
    .line 71
    .line 72
    move-result-object v4

    .line 73
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 74
    .line 75
    .line 76
    move-result v5

    .line 77
    if-eqz v5, :cond_1

    .line 78
    .line 79
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object v5

    .line 83
    check-cast v5, Lmn;

    .line 84
    .line 85
    iget-object v5, v5, Lmn;->k:Lv6;

    .line 86
    .line 87
    invoke-virtual {v5, v2}, Lv6;->E(Lk20;)V

    .line 88
    .line 89
    .line 90
    goto :goto_0

    .line 91
    :cond_2
    iget-object v3, v0, Lon;->p:Landroid/os/Handler;

    .line 92
    .line 93
    invoke-virtual {v3, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 94
    .line 95
    .line 96
    iput-object v2, v0, Lon;->p:Landroid/os/Handler;

    .line 97
    .line 98
    iput-object v2, v0, Lon;->r:Lic;

    .line 99
    .line 100
    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 101
    .line 102
    .line 103
    iget-object p0, p0, Lt10;->l:Luf0;

    .line 104
    .line 105
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 106
    .line 107
    .line 108
    return-void
.end method

.method public final declared-synchronized r(Lzc0;)V
    .locals 0

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iput-object p1, p0, Lt10;->t:Lzc0;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3
    .line 4
    monitor-exit p0

    .line 5
    return-void

    .line 6
    :catchall_0
    move-exception p1

    .line 7
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 8
    throw p1
.end method

.method public final t(Ls10;)V
    .locals 34

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-boolean v2, v1, Ls10;->p:Z

    .line 6
    .line 7
    iget-boolean v3, v1, Ls10;->g:Z

    .line 8
    .line 9
    iget-object v4, v1, Ls10;->r:Lv40;

    .line 10
    .line 11
    iget-wide v5, v1, Ls10;->u:J

    .line 12
    .line 13
    iget-wide v7, v1, Ls10;->e:J

    .line 14
    .line 15
    iget v9, v1, Ls10;->d:I

    .line 16
    .line 17
    iget-wide v10, v1, Ls10;->h:J

    .line 18
    .line 19
    if-eqz v2, :cond_0

    .line 20
    .line 21
    invoke-static {v10, v11}, Lb11;->T(J)J

    .line 22
    .line 23
    .line 24
    move-result-wide v14

    .line 25
    move-wide/from16 v19, v14

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    const-wide v19, -0x7fffffffffffffffL    # -4.9E-324

    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    :goto_0
    const/4 v2, 0x1

    .line 34
    const/4 v14, 0x2

    .line 35
    if-eq v9, v14, :cond_2

    .line 36
    .line 37
    if-ne v9, v2, :cond_1

    .line 38
    .line 39
    goto :goto_1

    .line 40
    :cond_1
    const-wide v17, -0x7fffffffffffffffL    # -4.9E-324

    .line 41
    .line 42
    .line 43
    .line 44
    .line 45
    goto :goto_2

    .line 46
    :cond_2
    :goto_1
    move-wide/from16 v17, v19

    .line 47
    .line 48
    :goto_2
    new-instance v15, Ly62;

    .line 49
    .line 50
    const-wide v21, -0x7fffffffffffffffL    # -4.9E-324

    .line 51
    .line 52
    .line 53
    .line 54
    .line 55
    iget-object v12, v0, Lt10;->p:Lon;

    .line 56
    .line 57
    iget-object v13, v12, Lon;->s:Lw10;

    .line 58
    .line 59
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 60
    .line 61
    .line 62
    const/16 v13, 0x8

    .line 63
    .line 64
    invoke-direct {v15, v13}, Ly62;-><init>(I)V

    .line 65
    .line 66
    .line 67
    iget-boolean v13, v12, Lon;->C:Z

    .line 68
    .line 69
    const-wide/16 v23, 0x0

    .line 70
    .line 71
    if-eqz v13, :cond_14

    .line 72
    .line 73
    iget-object v13, v1, Ls10;->v:Lr10;

    .line 74
    .line 75
    move-object/from16 v31, v15

    .line 76
    .line 77
    iget-wide v14, v12, Lon;->D:J

    .line 78
    .line 79
    sub-long v25, v10, v14

    .line 80
    .line 81
    iget-boolean v12, v1, Ls10;->o:Z

    .line 82
    .line 83
    if-eqz v12, :cond_3

    .line 84
    .line 85
    add-long v14, v25, v5

    .line 86
    .line 87
    goto :goto_3

    .line 88
    :cond_3
    move-wide/from16 v14, v21

    .line 89
    .line 90
    :goto_3
    iget-boolean v2, v1, Ls10;->p:Z

    .line 91
    .line 92
    if-eqz v2, :cond_5

    .line 93
    .line 94
    sget-object v2, Lb11;->a:Ljava/lang/String;

    .line 95
    .line 96
    move/from16 v28, v3

    .line 97
    .line 98
    iget-wide v2, v0, Lt10;->q:J

    .line 99
    .line 100
    cmp-long v29, v2, v21

    .line 101
    .line 102
    if-nez v29, :cond_4

    .line 103
    .line 104
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 105
    .line 106
    .line 107
    move-result-wide v2

    .line 108
    goto :goto_4

    .line 109
    :cond_4
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 110
    .line 111
    .line 112
    move-result-wide v29

    .line 113
    add-long v2, v29, v2

    .line 114
    .line 115
    :goto_4
    invoke-static {v2, v3}, Lb11;->I(J)J

    .line 116
    .line 117
    .line 118
    move-result-wide v2

    .line 119
    add-long/2addr v10, v5

    .line 120
    sub-long/2addr v2, v10

    .line 121
    goto :goto_5

    .line 122
    :cond_5
    move/from16 v28, v3

    .line 123
    .line 124
    move-wide/from16 v2, v23

    .line 125
    .line 126
    :goto_5
    iget-object v10, v0, Lt10;->r:Lvc0;

    .line 127
    .line 128
    iget-wide v10, v10, Lvc0;->a:J

    .line 129
    .line 130
    cmp-long v29, v10, v21

    .line 131
    .line 132
    if-eqz v29, :cond_6

    .line 133
    .line 134
    invoke-static {v10, v11}, Lb11;->I(J)J

    .line 135
    .line 136
    .line 137
    move-result-wide v10

    .line 138
    move-wide/from16 v29, v5

    .line 139
    .line 140
    goto :goto_7

    .line 141
    :cond_6
    cmp-long v10, v7, v21

    .line 142
    .line 143
    if-eqz v10, :cond_7

    .line 144
    .line 145
    sub-long v10, v5, v7

    .line 146
    .line 147
    move-wide/from16 v29, v5

    .line 148
    .line 149
    goto :goto_6

    .line 150
    :cond_7
    iget-wide v10, v13, Lr10;->d:J

    .line 151
    .line 152
    cmp-long v29, v10, v21

    .line 153
    .line 154
    if-eqz v29, :cond_8

    .line 155
    .line 156
    move-wide/from16 v29, v5

    .line 157
    .line 158
    iget-wide v5, v1, Ls10;->n:J

    .line 159
    .line 160
    cmp-long v5, v5, v21

    .line 161
    .line 162
    if-eqz v5, :cond_9

    .line 163
    .line 164
    goto :goto_6

    .line 165
    :cond_8
    move-wide/from16 v29, v5

    .line 166
    .line 167
    :cond_9
    iget-wide v10, v13, Lr10;->c:J

    .line 168
    .line 169
    cmp-long v5, v10, v21

    .line 170
    .line 171
    if-eqz v5, :cond_a

    .line 172
    .line 173
    goto :goto_6

    .line 174
    :cond_a
    const-wide/16 v5, 0x3

    .line 175
    .line 176
    iget-wide v10, v1, Ls10;->m:J

    .line 177
    .line 178
    mul-long/2addr v10, v5

    .line 179
    :goto_6
    add-long/2addr v10, v2

    .line 180
    :goto_7
    add-long v5, v29, v2

    .line 181
    .line 182
    invoke-static {v10, v11, v5, v6}, Ljava/lang/Math;->min(JJ)J

    .line 183
    .line 184
    .line 185
    move-result-wide v10

    .line 186
    invoke-static {v2, v3, v10, v11}, Ljava/lang/Math;->max(JJ)J

    .line 187
    .line 188
    .line 189
    move-result-wide v2

    .line 190
    invoke-virtual {v0}, Lt10;->g()Lzc0;

    .line 191
    .line 192
    .line 193
    move-result-object v10

    .line 194
    iget-object v10, v10, Lzc0;->c:Lvc0;

    .line 195
    .line 196
    iget v11, v10, Lvc0;->d:F

    .line 197
    .line 198
    const v29, -0x800001

    .line 199
    .line 200
    .line 201
    cmpl-float v11, v11, v29

    .line 202
    .line 203
    const/16 v30, 0x0

    .line 204
    .line 205
    if-nez v11, :cond_b

    .line 206
    .line 207
    iget v10, v10, Lvc0;->e:F

    .line 208
    .line 209
    cmpl-float v10, v10, v29

    .line 210
    .line 211
    if-nez v10, :cond_b

    .line 212
    .line 213
    iget-wide v10, v13, Lr10;->c:J

    .line 214
    .line 215
    cmp-long v10, v10, v21

    .line 216
    .line 217
    if-nez v10, :cond_b

    .line 218
    .line 219
    iget-wide v10, v13, Lr10;->d:J

    .line 220
    .line 221
    cmp-long v10, v10, v21

    .line 222
    .line 223
    if-nez v10, :cond_b

    .line 224
    .line 225
    const/4 v10, 0x1

    .line 226
    goto :goto_8

    .line 227
    :cond_b
    move/from16 v10, v30

    .line 228
    .line 229
    :goto_8
    iget-object v11, v0, Lt10;->r:Lvc0;

    .line 230
    .line 231
    new-instance v13, Luc0;

    .line 232
    .line 233
    invoke-direct {v13}, Ljava/lang/Object;-><init>()V

    .line 234
    .line 235
    .line 236
    move-wide/from16 v32, v2

    .line 237
    .line 238
    iget-wide v2, v11, Lvc0;->a:J

    .line 239
    .line 240
    iput-wide v2, v13, Luc0;->a:J

    .line 241
    .line 242
    iget-wide v2, v11, Lvc0;->b:J

    .line 243
    .line 244
    iput-wide v2, v13, Luc0;->b:J

    .line 245
    .line 246
    iget-wide v2, v11, Lvc0;->c:J

    .line 247
    .line 248
    iput-wide v2, v13, Luc0;->c:J

    .line 249
    .line 250
    iget v2, v11, Lvc0;->d:F

    .line 251
    .line 252
    iput v2, v13, Luc0;->d:F

    .line 253
    .line 254
    iget v2, v11, Lvc0;->e:F

    .line 255
    .line 256
    iput v2, v13, Luc0;->e:F

    .line 257
    .line 258
    invoke-static/range {v32 .. v33}, Lb11;->T(J)J

    .line 259
    .line 260
    .line 261
    move-result-wide v2

    .line 262
    iput-wide v2, v13, Luc0;->a:J

    .line 263
    .line 264
    const/high16 v2, 0x3f800000    # 1.0f

    .line 265
    .line 266
    if-eqz v10, :cond_c

    .line 267
    .line 268
    move v3, v2

    .line 269
    goto :goto_9

    .line 270
    :cond_c
    iget-object v3, v0, Lt10;->r:Lvc0;

    .line 271
    .line 272
    iget v3, v3, Lvc0;->d:F

    .line 273
    .line 274
    :goto_9
    iput v3, v13, Luc0;->d:F

    .line 275
    .line 276
    if-eqz v10, :cond_d

    .line 277
    .line 278
    goto :goto_a

    .line 279
    :cond_d
    iget-object v2, v0, Lt10;->r:Lvc0;

    .line 280
    .line 281
    iget v2, v2, Lvc0;->e:F

    .line 282
    .line 283
    :goto_a
    iput v2, v13, Luc0;->e:F

    .line 284
    .line 285
    new-instance v2, Lvc0;

    .line 286
    .line 287
    invoke-direct {v2, v13}, Lvc0;-><init>(Luc0;)V

    .line 288
    .line 289
    .line 290
    iput-object v2, v0, Lt10;->r:Lvc0;

    .line 291
    .line 292
    cmp-long v3, v7, v21

    .line 293
    .line 294
    if-eqz v3, :cond_e

    .line 295
    .line 296
    goto :goto_b

    .line 297
    :cond_e
    iget-wide v2, v2, Lvc0;->a:J

    .line 298
    .line 299
    invoke-static {v2, v3}, Lb11;->I(J)J

    .line 300
    .line 301
    .line 302
    move-result-wide v2

    .line 303
    sub-long v7, v5, v2

    .line 304
    .line 305
    :goto_b
    if-eqz v28, :cond_f

    .line 306
    .line 307
    move-wide/from16 v23, v7

    .line 308
    .line 309
    :goto_c
    const/4 v2, 0x2

    .line 310
    goto :goto_e

    .line 311
    :cond_f
    iget-object v2, v1, Ls10;->s:Lv40;

    .line 312
    .line 313
    invoke-static {v7, v8, v2}, Lt10;->s(JLjava/util/List;)Ln10;

    .line 314
    .line 315
    .line 316
    move-result-object v2

    .line 317
    if-eqz v2, :cond_10

    .line 318
    .line 319
    iget-wide v2, v2, Lq10;->m:J

    .line 320
    .line 321
    :goto_d
    move-wide/from16 v23, v2

    .line 322
    .line 323
    goto :goto_c

    .line 324
    :cond_10
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    .line 325
    .line 326
    .line 327
    move-result v2

    .line 328
    if-eqz v2, :cond_11

    .line 329
    .line 330
    goto :goto_c

    .line 331
    :cond_11
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 332
    .line 333
    .line 334
    move-result-object v2

    .line 335
    const/4 v3, 0x1

    .line 336
    invoke-static {v4, v2, v3}, Lb11;->d(Ljava/util/List;Ljava/lang/Long;Z)I

    .line 337
    .line 338
    .line 339
    move-result v2

    .line 340
    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 341
    .line 342
    .line 343
    move-result-object v2

    .line 344
    check-cast v2, Lp10;

    .line 345
    .line 346
    iget-object v3, v2, Lp10;->u:Lv40;

    .line 347
    .line 348
    invoke-static {v7, v8, v3}, Lt10;->s(JLjava/util/List;)Ln10;

    .line 349
    .line 350
    .line 351
    move-result-object v3

    .line 352
    if-eqz v3, :cond_12

    .line 353
    .line 354
    iget-wide v2, v3, Lq10;->m:J

    .line 355
    .line 356
    goto :goto_d

    .line 357
    :cond_12
    iget-wide v2, v2, Lq10;->m:J

    .line 358
    .line 359
    goto :goto_d

    .line 360
    :goto_e
    if-ne v9, v2, :cond_13

    .line 361
    .line 362
    iget-boolean v2, v1, Ls10;->f:Z

    .line 363
    .line 364
    if-eqz v2, :cond_13

    .line 365
    .line 366
    const/16 v30, 0x1

    .line 367
    .line 368
    :cond_13
    new-instance v16, Lys0;

    .line 369
    .line 370
    iget-wide v1, v1, Ls10;->u:J

    .line 371
    .line 372
    const/16 v27, 0x1

    .line 373
    .line 374
    xor-int/lit8 v29, v12, 0x1

    .line 375
    .line 376
    invoke-virtual {v0}, Lt10;->g()Lzc0;

    .line 377
    .line 378
    .line 379
    move-result-object v32

    .line 380
    iget-object v3, v0, Lt10;->r:Lvc0;

    .line 381
    .line 382
    move-object/from16 v33, v3

    .line 383
    .line 384
    move-wide/from16 v21, v14

    .line 385
    .line 386
    move-wide/from16 v27, v23

    .line 387
    .line 388
    move-wide/from16 v23, v1

    .line 389
    .line 390
    invoke-direct/range {v16 .. v33}, Lys0;-><init>(JJJJJJZZLy62;Lzc0;Lvc0;)V

    .line 391
    .line 392
    .line 393
    :goto_f
    move-object/from16 v1, v16

    .line 394
    .line 395
    goto :goto_13

    .line 396
    :cond_14
    move/from16 v28, v3

    .line 397
    .line 398
    move-wide/from16 v29, v5

    .line 399
    .line 400
    move-object/from16 v31, v15

    .line 401
    .line 402
    cmp-long v2, v7, v21

    .line 403
    .line 404
    if-eqz v2, :cond_18

    .line 405
    .line 406
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    .line 407
    .line 408
    .line 409
    move-result v2

    .line 410
    if-eqz v2, :cond_15

    .line 411
    .line 412
    goto :goto_11

    .line 413
    :cond_15
    if-nez v28, :cond_17

    .line 414
    .line 415
    cmp-long v2, v7, v29

    .line 416
    .line 417
    if-nez v2, :cond_16

    .line 418
    .line 419
    goto :goto_10

    .line 420
    :cond_16
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 421
    .line 422
    .line 423
    move-result-object v2

    .line 424
    const/4 v3, 0x1

    .line 425
    invoke-static {v4, v2, v3}, Lb11;->d(Ljava/util/List;Ljava/lang/Long;Z)I

    .line 426
    .line 427
    .line 428
    move-result v2

    .line 429
    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 430
    .line 431
    .line 432
    move-result-object v2

    .line 433
    check-cast v2, Lp10;

    .line 434
    .line 435
    iget-wide v7, v2, Lq10;->m:J

    .line 436
    .line 437
    :cond_17
    :goto_10
    move-wide/from16 v27, v7

    .line 438
    .line 439
    goto :goto_12

    .line 440
    :cond_18
    :goto_11
    move-wide/from16 v27, v23

    .line 441
    .line 442
    :goto_12
    new-instance v16, Lys0;

    .line 443
    .line 444
    iget-wide v1, v1, Ls10;->u:J

    .line 445
    .line 446
    invoke-virtual {v0}, Lt10;->g()Lzc0;

    .line 447
    .line 448
    .line 449
    move-result-object v32

    .line 450
    const/16 v33, 0x0

    .line 451
    .line 452
    const-wide/16 v25, 0x0

    .line 453
    .line 454
    const/16 v29, 0x0

    .line 455
    .line 456
    const/16 v30, 0x1

    .line 457
    .line 458
    move-wide/from16 v23, v1

    .line 459
    .line 460
    move-wide/from16 v21, v1

    .line 461
    .line 462
    invoke-direct/range {v16 .. v33}, Lys0;-><init>(JJJJJJZZLy62;Lzc0;Lvc0;)V

    .line 463
    .line 464
    .line 465
    goto :goto_f

    .line 466
    :goto_13
    invoke-virtual {v0, v1}, Lvc;->l(Lzx0;)V

    .line 467
    .line 468
    .line 469
    return-void
.end method
