.class public final Lyu;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/os/Handler$Callback;
.implements Lhd0;
.implements Lq11;


# static fields
.field public static final o0:J


# instance fields
.field public final A:Lsn;

.field public final B:J

.field public final C:Lsk0;

.field public final D:Z

.field public final E:Ltm;

.field public final F:Ltw0;

.field public final G:Z

.field public final H:Lm8;

.field public I:Z

.field public J:Lxr0;

.field public K:Lir0;

.field public L:Z

.field public M:Z

.field public N:Lxu;

.field public O:I

.field public P:Ldk0;

.field public Q:Lvu;

.field public R:Z

.field public S:Z

.field public T:Z

.field public U:Z

.field public V:J

.field public W:Z

.field public X:I

.field public Y:Z

.field public Z:Z

.field public a0:Z

.field public b0:Z

.field public final c:[Luo0;

.field public c0:I

.field public d0:Lxu;

.field public e0:J

.field public f0:J

.field public g0:I

.field public h0:Z

.field public i0:Lzt;

.field public final j:[Lxc;

.field public j0:J

.field public final k:[Z

.field public k0:Lcu;

.field public final l:Lto;

.field public l0:J

.field public final m:Lgz0;

.field public m0:Z

.field public final n:Lun;

.field public n0:F

.field public final o:Ltw0;

.field public final p:Lek0;

.field public final q:Landroid/os/Looper;

.field public final r:Lyx0;

.field public final s:Lxx0;

.field public final t:J

.field public final u:Ldh;

.field public final v:Ljava/util/ArrayList;

.field public final w:Lrw0;

.field public final x:Lgu;

.field public final y:Lld0;

.field public final z:Lae0;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    const-wide/16 v0, 0x2710

    .line 2
    .line 3
    invoke-static {v0, v1}, Lb11;->T(J)J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    sput-wide v0, Lyu;->o0:J

    .line 8
    .line 9
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;[Lqo0;[Lqo0;Lto;Lgz0;Lun;Lic;Ltm;Lxr0;Lsn;JZLandroid/os/Looper;Lrw0;Lgu;Lsk0;Lq11;Z)V
    .locals 13

    move-object/from16 v1, p4

    move-object/from16 v2, p6

    move-object/from16 v3, p8

    move-object/from16 v4, p15

    move-object/from16 v5, p17

    sget-object v6, Lcu;->a:Lcu;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    .line 2
    iput-wide v7, p0, Lyu;->l0:J

    move-object/from16 v9, p16

    .line 3
    iput-object v9, p0, Lyu;->x:Lgu;

    .line 4
    iput-object v1, p0, Lyu;->l:Lto;

    move-object/from16 v9, p5

    .line 5
    iput-object v9, p0, Lyu;->m:Lgz0;

    .line 6
    iput-object v2, p0, Lyu;->n:Lun;

    const/4 v10, 0x0

    .line 7
    iput v10, p0, Lyu;->X:I

    .line 8
    iput-boolean v10, p0, Lyu;->Y:Z

    move-object/from16 v11, p9

    .line 9
    iput-object v11, p0, Lyu;->J:Lxr0;

    move-object/from16 v11, p10

    .line 10
    iput-object v11, p0, Lyu;->A:Lsn;

    move-wide/from16 v11, p11

    .line 11
    iput-wide v11, p0, Lyu;->B:J

    .line 12
    iput-boolean v10, p0, Lyu;->S:Z

    move/from16 v11, p13

    .line 13
    iput-boolean v11, p0, Lyu;->D:Z

    .line 14
    iput-object v4, p0, Lyu;->w:Lrw0;

    .line 15
    iput-object v5, p0, Lyu;->C:Lsk0;

    .line 16
    iput-object v6, p0, Lyu;->k0:Lcu;

    .line 17
    iput-object v3, p0, Lyu;->E:Ltm;

    const/high16 v6, 0x3f800000    # 1.0f

    .line 18
    iput v6, p0, Lyu;->n0:F

    .line 19
    sget-object v6, Lir0;->b:Lir0;

    iput-object v6, p0, Lyu;->K:Lir0;

    move/from16 v6, p19

    .line 20
    iput-boolean v6, p0, Lyu;->I:Z

    .line 21
    iput-wide v7, p0, Lyu;->j0:J

    .line 22
    iput-wide v7, p0, Lyu;->V:J

    .line 23
    iget-wide v6, v2, Lun;->n:J

    .line 24
    iput-wide v6, p0, Lyu;->t:J

    .line 25
    sget-object v2, Lzx0;->a:Lwx0;

    .line 26
    invoke-static {v9}, Ldk0;->j(Lgz0;)Ldk0;

    move-result-object v2

    iput-object v2, p0, Lyu;->P:Ldk0;

    .line 27
    new-instance v6, Lvu;

    invoke-direct {v6, v2}, Lvu;-><init>(Ldk0;)V

    iput-object v6, p0, Lyu;->Q:Lvu;

    .line 28
    array-length v2, p2

    new-array v2, v2, [Lxc;

    iput-object v2, p0, Lyu;->j:[Lxc;

    .line 29
    array-length v2, p2

    new-array v2, v2, [Z

    iput-object v2, p0, Lyu;->k:[Z

    .line 30
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 31
    array-length v2, p2

    new-array v2, v2, [Luo0;

    iput-object v2, p0, Lyu;->c:[Luo0;

    move v2, v10

    move v6, v2

    .line 32
    :goto_0
    array-length v7, p2

    const/4 v8, 0x1

    if-ge v2, v7, :cond_1

    .line 33
    aget-object v7, p2, v2

    move-object v9, v7

    check-cast v9, Lxc;

    .line 34
    iput v2, v9, Lxc;->m:I

    .line 35
    iput-object v5, v9, Lxc;->n:Lsk0;

    .line 36
    iput-object v4, v9, Lxc;->o:Lrw0;

    .line 37
    iget-object v9, p0, Lyu;->j:[Lxc;

    check-cast v7, Lxc;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aput-object v7, v9, v2

    .line 38
    iget-object v7, p0, Lyu;->j:[Lxc;

    aget-object v7, v7, v2

    .line 39
    iget-object v9, v7, Lxc;->c:Ljava/lang/Object;

    monitor-enter v9

    .line 40
    :try_start_0
    iput-object v1, v7, Lxc;->A:Lto;

    .line 41
    monitor-exit v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 42
    aget-object v7, p3, v2

    if-eqz v7, :cond_0

    .line 43
    move-object v6, v7

    check-cast v6, Lxc;

    .line 44
    iput v2, v6, Lxc;->m:I

    .line 45
    iput-object v5, v6, Lxc;->n:Lsk0;

    .line 46
    iput-object v4, v6, Lxc;->o:Lrw0;

    move v6, v8

    .line 47
    :cond_0
    iget-object v8, p0, Lyu;->c:[Luo0;

    new-instance v9, Luo0;

    aget-object v11, p2, v2

    invoke-direct {v9, v11, v7, v2}, Luo0;-><init>(Lqo0;Lqo0;I)V

    aput-object v9, v8, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 48
    :try_start_1
    monitor-exit v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 49
    :cond_1
    iput-boolean v6, p0, Lyu;->G:Z

    .line 50
    new-instance v2, Ldh;

    invoke-direct {v2, p0, v4}, Ldh;-><init>(Lyu;Lrw0;)V

    iput-object v2, p0, Lyu;->u:Ldh;

    .line 51
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lyu;->v:Ljava/util/ArrayList;

    .line 52
    new-instance v2, Lyx0;

    invoke-direct {v2}, Lyx0;-><init>()V

    iput-object v2, p0, Lyu;->r:Lyx0;

    .line 53
    new-instance v2, Lxx0;

    invoke-direct {v2}, Lxx0;-><init>()V

    iput-object v2, p0, Lyu;->s:Lxx0;

    .line 54
    iget-object v2, v1, Lto;->a:Lyu;

    if-nez v2, :cond_2

    move v2, v8

    goto :goto_1

    :cond_2
    move v2, v10

    :goto_1
    invoke-static {v2}, Lza2;->p(Z)V

    .line 55
    iput-object p0, v1, Lto;->a:Lyu;

    move-object/from16 v2, p7

    .line 56
    iput-object v2, v1, Lto;->b:Lic;

    .line 57
    iget-object v6, v1, Lto;->f:Loo;

    .line 58
    iput-object v6, v1, Lto;->g:Loo;

    .line 59
    iput-boolean v8, p0, Lyu;->h0:Z

    const/4 v1, 0x0

    move-object/from16 v6, p14

    .line 60
    invoke-virtual {v4, v6, v1}, Lrw0;->a(Landroid/os/Looper;Landroid/os/Handler$Callback;)Ltw0;

    move-result-object v1

    iput-object v1, p0, Lyu;->F:Ltw0;

    .line 61
    new-instance v6, Lld0;

    new-instance v7, Laa;

    const/16 v9, 0xe

    invoke-direct {v7, p0, v9}, Laa;-><init>(Ljava/lang/Object;I)V

    array-length v0, p2

    invoke-direct {v6, v3, v1, v7, v0}, Lld0;-><init>(Ltm;Ltw0;Laa;I)V

    iput-object v6, p0, Lyu;->y:Lld0;

    .line 62
    new-instance v0, Lae0;

    move-object/from16 p10, p0

    move-object/from16 p9, v0

    move-object/from16 p12, v1

    move-object/from16 p14, v2

    move-object/from16 p11, v3

    move-object/from16 p13, v5

    invoke-direct/range {p9 .. p14}, Lae0;-><init>(Lyu;Ltm;Ltw0;Lsk0;Lic;)V

    move-object/from16 v1, p9

    iput-object v1, p0, Lyu;->z:Lae0;

    .line 63
    new-instance v1, Lek0;

    invoke-direct {v1}, Lek0;-><init>()V

    iput-object v1, p0, Lyu;->p:Lek0;

    .line 64
    iget-object v2, v1, Lek0;->j:Ljava/lang/Object;

    monitor-enter v2

    .line 65
    :try_start_2
    iget-object v3, v1, Lek0;->k:Ljava/lang/Object;

    check-cast v3, Landroid/os/Looper;

    if-nez v3, :cond_4

    .line 66
    iget v3, v1, Lek0;->c:I

    if-nez v3, :cond_3

    iget-object v3, v1, Lek0;->l:Ljava/lang/Object;

    check-cast v3, Landroid/os/HandlerThread;

    if-nez v3, :cond_3

    move v10, v8

    :cond_3
    invoke-static {v10}, Lza2;->p(Z)V

    .line 67
    new-instance v3, Landroid/os/HandlerThread;

    const-string v5, "ExoPlayer:Playback"

    const/16 v6, -0x10

    invoke-direct {v3, v5, v6}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    iput-object v3, v1, Lek0;->l:Ljava/lang/Object;

    .line 68
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 69
    iget-object v3, v1, Lek0;->l:Ljava/lang/Object;

    check-cast v3, Landroid/os/HandlerThread;

    invoke-virtual {v3}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    iput-object v3, v1, Lek0;->k:Ljava/lang/Object;

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object p0, v0

    goto :goto_3

    .line 70
    :cond_4
    :goto_2
    iget v3, v1, Lek0;->c:I

    add-int/2addr v3, v8

    iput v3, v1, Lek0;->c:I

    .line 71
    iget-object v1, v1, Lek0;->k:Ljava/lang/Object;

    check-cast v1, Landroid/os/Looper;

    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 72
    iput-object v1, p0, Lyu;->q:Landroid/os/Looper;

    .line 73
    invoke-virtual {v4, v1, p0}, Lrw0;->a(Landroid/os/Looper;Landroid/os/Handler$Callback;)Ltw0;

    move-result-object v2

    iput-object v2, p0, Lyu;->o:Ltw0;

    .line 74
    new-instance v3, Lm8;

    invoke-direct {v3, p1, v1, p0}, Lm8;-><init>(Landroid/content/Context;Landroid/os/Looper;Lyu;)V

    iput-object v3, p0, Lyu;->H:Lm8;

    .line 75
    new-instance p1, Lru;

    move-object/from16 v1, p18

    invoke-direct {p1, p0, v1}, Lru;-><init>(Lyu;Lq11;)V

    const/16 v1, 0x23

    .line 76
    invoke-virtual {v2, v1, p1}, Ltw0;->b(ILjava/lang/Object;)Lsw0;

    move-result-object p1

    .line 77
    invoke-virtual {p1}, Lsw0;->b()V

    .line 78
    new-instance p1, Lsu;

    invoke-direct {p1, p0}, Lsu;-><init>(Lyu;)V

    const/16 p0, 0x27

    .line 79
    invoke-virtual {v2, p0, p1}, Ltw0;->b(ILjava/lang/Object;)Lsw0;

    move-result-object p0

    .line 80
    invoke-virtual {p0}, Lsw0;->b()V

    return-void

    .line 81
    :goto_3
    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0
.end method

.method public static T(Lzx0;Lxu;ZIZLyx0;Lxx0;)Landroid/util/Pair;
    .locals 9

    .line 1
    iget-object v0, p1, Lxu;->a:Lzx0;

    .line 2
    .line 3
    invoke-virtual {p0}, Lzx0;->p()Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    goto/16 :goto_2

    .line 10
    .line 11
    :cond_0
    invoke-virtual {v0}, Lzx0;->p()Z

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    if-eqz v1, :cond_1

    .line 16
    .line 17
    move-object v2, p0

    .line 18
    goto :goto_0

    .line 19
    :cond_1
    move-object v2, v0

    .line 20
    :goto_0
    :try_start_0
    iget v5, p1, Lxu;->b:I

    .line 21
    .line 22
    iget-wide v6, p1, Lxu;->c:J

    .line 23
    .line 24
    move-object v3, p5

    .line 25
    move-object v4, p6

    .line 26
    invoke-virtual/range {v2 .. v7}, Lzx0;->i(Lyx0;Lxx0;IJ)Landroid/util/Pair;

    .line 27
    .line 28
    .line 29
    move-result-object p5
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 30
    move-object v5, v4

    .line 31
    move-object v4, v3

    .line 32
    invoke-virtual {p0, v2}, Lzx0;->equals(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result p6

    .line 36
    if-eqz p6, :cond_2

    .line 37
    .line 38
    goto :goto_1

    .line 39
    :cond_2
    iget-object p6, p5, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 40
    .line 41
    invoke-virtual {p0, p6}, Lzx0;->b(Ljava/lang/Object;)I

    .line 42
    .line 43
    .line 44
    move-result p6

    .line 45
    const/4 v0, -0x1

    .line 46
    if-eq p6, v0, :cond_4

    .line 47
    .line 48
    iget-object p2, p5, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 49
    .line 50
    invoke-virtual {v2, p2, v5}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 51
    .line 52
    .line 53
    move-result-object p2

    .line 54
    iget-boolean p2, p2, Lxx0;->f:Z

    .line 55
    .line 56
    if-eqz p2, :cond_3

    .line 57
    .line 58
    iget p2, v5, Lxx0;->c:I

    .line 59
    .line 60
    const-wide/16 p3, 0x0

    .line 61
    .line 62
    invoke-virtual {v2, p2, v4, p3, p4}, Lzx0;->m(ILyx0;J)Lyx0;

    .line 63
    .line 64
    .line 65
    move-result-object p2

    .line 66
    iget p2, p2, Lyx0;->m:I

    .line 67
    .line 68
    iget-object p3, p5, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 69
    .line 70
    invoke-virtual {v2, p3}, Lzx0;->b(Ljava/lang/Object;)I

    .line 71
    .line 72
    .line 73
    move-result p3

    .line 74
    if-ne p2, p3, :cond_3

    .line 75
    .line 76
    iget-object p2, p5, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 77
    .line 78
    invoke-virtual {p0, p2, v5}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 79
    .line 80
    .line 81
    move-result-object p2

    .line 82
    iget v6, p2, Lxx0;->c:I

    .line 83
    .line 84
    iget-wide v7, p1, Lxu;->c:J

    .line 85
    .line 86
    move-object v3, p0

    .line 87
    invoke-virtual/range {v3 .. v8}, Lzx0;->i(Lyx0;Lxx0;IJ)Landroid/util/Pair;

    .line 88
    .line 89
    .line 90
    move-result-object p0

    .line 91
    return-object p0

    .line 92
    :cond_3
    :goto_1
    return-object p5

    .line 93
    :cond_4
    move-object v3, p0

    .line 94
    if-eqz p2, :cond_5

    .line 95
    .line 96
    iget-object p0, p5, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 97
    .line 98
    move p2, p3

    .line 99
    move p3, p4

    .line 100
    move-object p5, v2

    .line 101
    move-object p6, v3

    .line 102
    move-object p1, v5

    .line 103
    move-object p4, p0

    .line 104
    move-object p0, v4

    .line 105
    invoke-static/range {p0 .. p6}, Lyu;->U(Lyx0;Lxx0;IZLjava/lang/Object;Lzx0;Lzx0;)I

    .line 106
    .line 107
    .line 108
    move-result v6

    .line 109
    if-eq v6, v0, :cond_5

    .line 110
    .line 111
    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    .line 112
    .line 113
    .line 114
    .line 115
    .line 116
    invoke-virtual/range {v3 .. v8}, Lzx0;->i(Lyx0;Lxx0;IJ)Landroid/util/Pair;

    .line 117
    .line 118
    .line 119
    move-result-object p0

    .line 120
    return-object p0

    .line 121
    :catch_0
    :cond_5
    :goto_2
    const/4 p0, 0x0

    .line 122
    return-object p0
.end method

.method public static U(Lyx0;Lxx0;IZLjava/lang/Object;Lzx0;Lzx0;)I
    .locals 12

    .line 1
    move-object v3, p0

    .line 2
    move-object v2, p1

    .line 3
    move-object/from16 v0, p4

    .line 4
    .line 5
    move-object/from16 v1, p5

    .line 6
    .line 7
    move-object/from16 v6, p6

    .line 8
    .line 9
    invoke-virtual {v1, v0, p1}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 10
    .line 11
    .line 12
    move-result-object v4

    .line 13
    iget v4, v4, Lxx0;->c:I

    .line 14
    .line 15
    const-wide/16 v7, 0x0

    .line 16
    .line 17
    invoke-virtual {v1, v4, p0, v7, v8}, Lzx0;->m(ILyx0;J)Lyx0;

    .line 18
    .line 19
    .line 20
    move-result-object v4

    .line 21
    iget-object v4, v4, Lyx0;->a:Ljava/lang/Object;

    .line 22
    .line 23
    const/4 v9, 0x0

    .line 24
    move v5, v9

    .line 25
    :goto_0
    invoke-virtual {v6}, Lzx0;->o()I

    .line 26
    .line 27
    .line 28
    move-result v10

    .line 29
    if-ge v5, v10, :cond_1

    .line 30
    .line 31
    invoke-virtual {v6, v5, p0, v7, v8}, Lzx0;->m(ILyx0;J)Lyx0;

    .line 32
    .line 33
    .line 34
    move-result-object v10

    .line 35
    iget-object v10, v10, Lyx0;->a:Ljava/lang/Object;

    .line 36
    .line 37
    invoke-virtual {v10, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    move-result v10

    .line 41
    if-eqz v10, :cond_0

    .line 42
    .line 43
    return v5

    .line 44
    :cond_0
    add-int/lit8 v5, v5, 0x1

    .line 45
    .line 46
    goto :goto_0

    .line 47
    :cond_1
    invoke-virtual {v1, v0}, Lzx0;->b(Ljava/lang/Object;)I

    .line 48
    .line 49
    .line 50
    move-result v0

    .line 51
    invoke-virtual {v1}, Lzx0;->h()I

    .line 52
    .line 53
    .line 54
    move-result v7

    .line 55
    const/4 v8, -0x1

    .line 56
    move v11, v8

    .line 57
    move v10, v9

    .line 58
    :goto_1
    if-ge v10, v7, :cond_3

    .line 59
    .line 60
    if-ne v11, v8, :cond_3

    .line 61
    .line 62
    move-object v4, v1

    .line 63
    move v1, v0

    .line 64
    move-object v0, v4

    .line 65
    move v4, p2

    .line 66
    move v5, p3

    .line 67
    invoke-virtual/range {v0 .. v5}, Lzx0;->d(ILxx0;Lyx0;IZ)I

    .line 68
    .line 69
    .line 70
    move-result v1

    .line 71
    if-ne v1, v8, :cond_2

    .line 72
    .line 73
    goto :goto_2

    .line 74
    :cond_2
    invoke-virtual {v0, v1}, Lzx0;->l(I)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object v3

    .line 78
    invoke-virtual {v6, v3}, Lzx0;->b(Ljava/lang/Object;)I

    .line 79
    .line 80
    .line 81
    move-result v11

    .line 82
    add-int/lit8 v10, v10, 0x1

    .line 83
    .line 84
    move v3, v1

    .line 85
    move-object v1, v0

    .line 86
    move v0, v3

    .line 87
    move-object v3, p0

    .line 88
    goto :goto_1

    .line 89
    :cond_3
    :goto_2
    if-ne v11, v8, :cond_4

    .line 90
    .line 91
    return v8

    .line 92
    :cond_4
    invoke-virtual {v6, v11, p1, v9}, Lzx0;->f(ILxx0;Z)Lxx0;

    .line 93
    .line 94
    .line 95
    move-result-object v0

    .line 96
    iget v0, v0, Lxx0;->c:I

    .line 97
    .line 98
    return v0
.end method

.method public static z(Ljd0;)Z
    .locals 6

    .line 1
    const/4 v0, 0x0

    .line 2
    if-eqz p0, :cond_4

    .line 3
    .line 4
    :try_start_0
    iget-object v1, p0, Ljd0;->a:Lrb0;

    .line 5
    .line 6
    iget-boolean v2, p0, Ljd0;->e:Z

    .line 7
    .line 8
    if-nez v2, :cond_0

    .line 9
    .line 10
    invoke-virtual {v1}, Lrb0;->r()V

    .line 11
    .line 12
    .line 13
    goto :goto_1

    .line 14
    :cond_0
    iget-object v2, p0, Ljd0;->c:[Loq0;

    .line 15
    .line 16
    array-length v3, v2

    .line 17
    move v4, v0

    .line 18
    :goto_0
    if-ge v4, v3, :cond_2

    .line 19
    .line 20
    aget-object v5, v2, v4

    .line 21
    .line 22
    if-eqz v5, :cond_1

    .line 23
    .line 24
    invoke-interface {v5}, Loq0;->g()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 25
    .line 26
    .line 27
    :cond_1
    add-int/lit8 v4, v4, 0x1

    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_2
    :goto_1
    iget-boolean p0, p0, Ljd0;->e:Z

    .line 31
    .line 32
    if-nez p0, :cond_3

    .line 33
    .line 34
    const-wide/16 v1, 0x0

    .line 35
    .line 36
    goto :goto_2

    .line 37
    :cond_3
    invoke-virtual {v1}, Lrb0;->h()J

    .line 38
    .line 39
    .line 40
    move-result-wide v1

    .line 41
    :goto_2
    const-wide/high16 v3, -0x8000000000000000L

    .line 42
    .line 43
    cmp-long p0, v1, v3

    .line 44
    .line 45
    if-eqz p0, :cond_4

    .line 46
    .line 47
    const/4 p0, 0x1

    .line 48
    return p0

    .line 49
    :catch_0
    :cond_4
    return v0
.end method


# virtual methods
.method public final A()Z
    .locals 4

    .line 1
    const/4 v0, 0x0

    .line 2
    move v1, v0

    .line 3
    :goto_0
    iget-object v2, p0, Lyu;->c:[Luo0;

    .line 4
    .line 5
    array-length v2, v2

    .line 6
    if-ge v1, v2, :cond_1

    .line 7
    .line 8
    iget-object v2, p0, Lyu;->y:Lld0;

    .line 9
    .line 10
    iget-object v3, v2, Lld0;->i:Ljd0;

    .line 11
    .line 12
    iget-object v2, v2, Lld0;->j:[Ljd0;

    .line 13
    .line 14
    aget-object v2, v2, v1

    .line 15
    .line 16
    invoke-static {v3, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 17
    .line 18
    .line 19
    move-result v2

    .line 20
    if-nez v2, :cond_0

    .line 21
    .line 22
    const/4 p0, 0x1

    .line 23
    return p0

    .line 24
    :cond_0
    add-int/lit8 v1, v1, 0x1

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_1
    return v0
.end method

.method public final A0()V
    .locals 3

    .line 1
    iget-object v0, p0, Lyu;->y:Lld0;

    .line 2
    .line 3
    iget-object v0, v0, Lld0;->l:Ljd0;

    .line 4
    .line 5
    iget-boolean v1, p0, Lyu;->W:Z

    .line 6
    .line 7
    if-nez v1, :cond_1

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    iget-object v0, v0, Ljd0;->a:Lrb0;

    .line 12
    .line 13
    invoke-virtual {v0}, Lrb0;->a()Z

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
    const/4 v0, 0x0

    .line 21
    goto :goto_1

    .line 22
    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 23
    :goto_1
    iget-object v1, p0, Lyu;->P:Ldk0;

    .line 24
    .line 25
    iget-boolean v2, v1, Ldk0;->g:Z

    .line 26
    .line 27
    if-eq v0, v2, :cond_2

    .line 28
    .line 29
    invoke-virtual {v1, v0}, Ldk0;->b(Z)Ldk0;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    iput-object v0, p0, Lyu;->P:Ldk0;

    .line 34
    .line 35
    :cond_2
    return-void
.end method

.method public final B(ILmd0;)Z
    .locals 2

    .line 1
    iget-object v0, p0, Lyu;->y:Lld0;

    .line 2
    .line 3
    iget-object v1, v0, Lld0;->k:[Ljd0;

    .line 4
    .line 5
    aget-object v1, v1, p1

    .line 6
    .line 7
    if-eqz v1, :cond_1

    .line 8
    .line 9
    iget-object v1, v1, Ljd0;->g:Lkd0;

    .line 10
    .line 11
    iget-object v1, v1, Lkd0;->a:Lmd0;

    .line 12
    .line 13
    invoke-virtual {v1, p2}, Lmd0;->equals(Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    move-result p2

    .line 17
    if-nez p2, :cond_0

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    iget-object p0, p0, Lyu;->c:[Luo0;

    .line 21
    .line 22
    aget-object p0, p0, p1

    .line 23
    .line 24
    iget-object p2, v0, Lld0;->k:[Ljd0;

    .line 25
    .line 26
    aget-object p1, p2, p1

    .line 27
    .line 28
    invoke-virtual {p0, p1}, Luo0;->i(Ljd0;)Z

    .line 29
    .line 30
    .line 31
    move-result p0

    .line 32
    return p0

    .line 33
    :cond_1
    :goto_0
    const/4 p0, 0x0

    .line 34
    return p0
.end method

.method public final B0(Lmd0;Lgz0;)V
    .locals 8

    .line 1
    iget-object v0, p0, Lyu;->y:Lld0;

    .line 2
    .line 3
    iget-object v0, v0, Lld0;->l:Ljd0;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0}, Ljd0;->d()J

    .line 9
    .line 10
    .line 11
    move-result-wide v1

    .line 12
    invoke-virtual {p0, v1, v2}, Lyu;->p(J)J

    .line 13
    .line 14
    .line 15
    iget-object v1, p0, Lyu;->P:Ldk0;

    .line 16
    .line 17
    iget-object v1, v1, Ldk0;->a:Lzx0;

    .line 18
    .line 19
    iget-object v0, v0, Ljd0;->g:Lkd0;

    .line 20
    .line 21
    iget-object v0, v0, Lkd0;->a:Lmd0;

    .line 22
    .line 23
    invoke-virtual {p0, v1, v0}, Lyu;->w0(Lzx0;Lmd0;)Z

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    if-eqz v0, :cond_0

    .line 28
    .line 29
    iget-object v0, p0, Lyu;->A:Lsn;

    .line 30
    .line 31
    iget-wide v0, v0, Lsn;->h:J

    .line 32
    .line 33
    :cond_0
    iget-object v0, p0, Lyu;->P:Ldk0;

    .line 34
    .line 35
    iget-object v0, v0, Ldk0;->a:Lzx0;

    .line 36
    .line 37
    iget-object v1, p0, Lyu;->u:Ldh;

    .line 38
    .line 39
    invoke-virtual {v1}, Ldh;->i()Lfk0;

    .line 40
    .line 41
    .line 42
    move-result-object v1

    .line 43
    iget v1, v1, Lfk0;->a:F

    .line 44
    .line 45
    iget-object v1, p0, Lyu;->P:Ldk0;

    .line 46
    .line 47
    iget-boolean v1, v1, Ldk0;->l:Z

    .line 48
    .line 49
    iget-object p2, p2, Lgz0;->k:Ljava/lang/Object;

    .line 50
    .line 51
    check-cast p2, [Lzc;

    .line 52
    .line 53
    iget-object v1, p0, Lyu;->n:Lun;

    .line 54
    .line 55
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 56
    .line 57
    .line 58
    iget-object v2, v1, Lun;->o:Lz40;

    .line 59
    .line 60
    iget-object p0, p0, Lyu;->C:Lsk0;

    .line 61
    .line 62
    iget-object v3, p0, Lsk0;->a:Ljava/lang/String;

    .line 63
    .line 64
    invoke-virtual {v2, v3}, Lz40;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    move-result-object v2

    .line 68
    check-cast v2, Ljava/lang/Integer;

    .line 69
    .line 70
    const/4 v3, -0x1

    .line 71
    if-eqz v2, :cond_1

    .line 72
    .line 73
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 74
    .line 75
    .line 76
    move-result v4

    .line 77
    if-eq v4, v3, :cond_1

    .line 78
    .line 79
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 80
    .line 81
    .line 82
    move-result v2

    .line 83
    goto :goto_0

    .line 84
    :cond_1
    iget v2, v1, Lun;->l:I

    .line 85
    .line 86
    :goto_0
    iget-object v4, v1, Lun;->p:Ljava/util/concurrent/ConcurrentHashMap;

    .line 87
    .line 88
    invoke-virtual {v4, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    check-cast p0, Ltn;

    .line 93
    .line 94
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 95
    .line 96
    .line 97
    if-ne v2, v3, :cond_8

    .line 98
    .line 99
    iget-object p1, p1, Lmd0;->a:Ljava/lang/Object;

    .line 100
    .line 101
    iget-object v2, v1, Lun;->b:Lxx0;

    .line 102
    .line 103
    invoke-virtual {v0, p1, v2}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 104
    .line 105
    .line 106
    move-result-object p1

    .line 107
    iget p1, p1, Lxx0;->c:I

    .line 108
    .line 109
    iget-object v2, v1, Lun;->a:Lyx0;

    .line 110
    .line 111
    const-wide/16 v3, 0x0

    .line 112
    .line 113
    invoke-virtual {v0, p1, v2, v3, v4}, Lzx0;->m(ILyx0;J)Lyx0;

    .line 114
    .line 115
    .line 116
    move-result-object p1

    .line 117
    iget-object p1, p1, Lyx0;->b:Lzc0;

    .line 118
    .line 119
    iget-object p1, p1, Lzc0;->b:Lwc0;

    .line 120
    .line 121
    const/4 v0, 0x0

    .line 122
    if-nez p1, :cond_3

    .line 123
    .line 124
    :cond_2
    move p1, v0

    .line 125
    goto :goto_1

    .line 126
    :cond_3
    iget-object p1, p1, Lwc0;->a:Landroid/net/Uri;

    .line 127
    .line 128
    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    .line 129
    .line 130
    .line 131
    move-result-object p1

    .line 132
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 133
    .line 134
    .line 135
    move-result v2

    .line 136
    if-nez v2, :cond_4

    .line 137
    .line 138
    sget-object v2, Lun;->r:Lzn0;

    .line 139
    .line 140
    invoke-virtual {v2, p1}, Lv40;->contains(Ljava/lang/Object;)Z

    .line 141
    .line 142
    .line 143
    move-result p1

    .line 144
    if-eqz p1, :cond_2

    .line 145
    .line 146
    :cond_4
    const/4 p1, 0x1

    .line 147
    :goto_1
    array-length v2, p2

    .line 148
    move v3, v0

    .line 149
    move v4, v3

    .line 150
    :goto_2
    const/high16 v5, 0xc80000

    .line 151
    .line 152
    if-ge v3, v2, :cond_7

    .line 153
    .line 154
    aget-object v6, p2, v3

    .line 155
    .line 156
    if-eqz v6, :cond_6

    .line 157
    .line 158
    iget-object v6, v6, Lzc;->a:Lyy0;

    .line 159
    .line 160
    iget v6, v6, Lyy0;->c:I

    .line 161
    .line 162
    const/high16 v7, 0x20000

    .line 163
    .line 164
    packed-switch v6, :pswitch_data_0

    .line 165
    .line 166
    .line 167
    invoke-static {}, Lyf0;->d()V

    .line 168
    .line 169
    .line 170
    return-void

    .line 171
    :pswitch_0
    move v5, v7

    .line 172
    goto :goto_3

    .line 173
    :pswitch_1
    const/high16 v5, 0x1900000

    .line 174
    .line 175
    goto :goto_3

    .line 176
    :pswitch_2
    if-eqz p1, :cond_5

    .line 177
    .line 178
    const/high16 v5, 0x12c0000

    .line 179
    .line 180
    goto :goto_3

    .line 181
    :cond_5
    const/high16 v5, 0x7d00000

    .line 182
    .line 183
    goto :goto_3

    .line 184
    :pswitch_3
    const/high16 v5, 0x89a0000

    .line 185
    .line 186
    goto :goto_3

    .line 187
    :pswitch_4
    move v5, v0

    .line 188
    :goto_3
    :pswitch_5
    add-int/2addr v4, v5

    .line 189
    :cond_6
    add-int/lit8 v3, v3, 0x1

    .line 190
    .line 191
    goto :goto_2

    .line 192
    :cond_7
    const/high16 p1, 0xc880000

    .line 193
    .line 194
    invoke-static {v4, v5, p1}, Lb11;->h(III)I

    .line 195
    .line 196
    .line 197
    move-result v2

    .line 198
    :cond_8
    iput v2, p0, Ltn;->c:I

    .line 199
    .line 200
    invoke-virtual {v1}, Lun;->c()V

    .line 201
    .line 202
    .line 203
    return-void

    .line 204
    nop

    .line 205
    :pswitch_data_0
    .packed-switch -0x2
        :pswitch_4
        :pswitch_5
        :pswitch_3
        :pswitch_5
        :pswitch_2
        :pswitch_0
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public final C()Z
    .locals 5

    .line 1
    iget-object v0, p0, Lyu;->y:Lld0;

    .line 2
    .line 3
    iget-object v0, v0, Lld0;->i:Ljd0;

    .line 4
    .line 5
    iget-object v1, v0, Ljd0;->g:Lkd0;

    .line 6
    .line 7
    iget-wide v1, v1, Lkd0;->e:J

    .line 8
    .line 9
    iget-boolean v0, v0, Ljd0;->e:Z

    .line 10
    .line 11
    if-eqz v0, :cond_1

    .line 12
    .line 13
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    cmp-long v0, v1, v3

    .line 19
    .line 20
    if-eqz v0, :cond_0

    .line 21
    .line 22
    iget-object v0, p0, Lyu;->P:Ldk0;

    .line 23
    .line 24
    iget-wide v3, v0, Ldk0;->s:J

    .line 25
    .line 26
    cmp-long v0, v3, v1

    .line 27
    .line 28
    if-ltz v0, :cond_0

    .line 29
    .line 30
    invoke-virtual {p0}, Lyu;->v0()Z

    .line 31
    .line 32
    .line 33
    move-result p0

    .line 34
    if-nez p0, :cond_1

    .line 35
    .line 36
    :cond_0
    const/4 p0, 0x1

    .line 37
    return p0

    .line 38
    :cond_1
    const/4 p0, 0x0

    .line 39
    return p0
.end method

.method public final C0(IILjava/util/List;)V
    .locals 6

    .line 1
    iget-object v0, p0, Lyu;->Q:Lvu;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, v1}, Lvu;->c(I)V

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Lyu;->z:Lae0;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    iget-object v2, v0, Lae0;->c:Ljava/util/ArrayList;

    .line 13
    .line 14
    const/4 v3, 0x0

    .line 15
    if-ltz p1, :cond_0

    .line 16
    .line 17
    if-gt p1, p2, :cond_0

    .line 18
    .line 19
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 20
    .line 21
    .line 22
    move-result v4

    .line 23
    if-gt p2, v4, :cond_0

    .line 24
    .line 25
    move v4, v1

    .line 26
    goto :goto_0

    .line 27
    :cond_0
    move v4, v3

    .line 28
    :goto_0
    invoke-static {v4}, Lza2;->f(Z)V

    .line 29
    .line 30
    .line 31
    invoke-interface {p3}, Ljava/util/List;->size()I

    .line 32
    .line 33
    .line 34
    move-result v4

    .line 35
    sub-int v5, p2, p1

    .line 36
    .line 37
    if-ne v4, v5, :cond_1

    .line 38
    .line 39
    goto :goto_1

    .line 40
    :cond_1
    move v1, v3

    .line 41
    :goto_1
    invoke-static {v1}, Lza2;->f(Z)V

    .line 42
    .line 43
    .line 44
    move v1, p1

    .line 45
    :goto_2
    if-ge v1, p2, :cond_2

    .line 46
    .line 47
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object v4

    .line 51
    check-cast v4, Lzd0;

    .line 52
    .line 53
    iget-object v4, v4, Lzd0;->a:Lub0;

    .line 54
    .line 55
    sub-int v5, v1, p1

    .line 56
    .line 57
    invoke-interface {p3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object v5

    .line 61
    check-cast v5, Lzc0;

    .line 62
    .line 63
    invoke-virtual {v4, v5}, Lub0;->r(Lzc0;)V

    .line 64
    .line 65
    .line 66
    add-int/lit8 v1, v1, 0x1

    .line 67
    .line 68
    goto :goto_2

    .line 69
    :cond_2
    invoke-virtual {v0}, Lae0;->b()Lzx0;

    .line 70
    .line 71
    .line 72
    move-result-object p1

    .line 73
    invoke-virtual {p0, p1, v3}, Lyu;->v(Lzx0;Z)V

    .line 74
    .line 75
    .line 76
    return-void
.end method

.method public final D()V
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lyu;->y:Lld0;

    .line 4
    .line 5
    iget-object v1, v1, Lld0;->l:Ljd0;

    .line 6
    .line 7
    invoke-static {v1}, Lyu;->z(Ljd0;)Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    const-wide/16 v4, 0x0

    .line 17
    .line 18
    const/4 v6, 0x0

    .line 19
    if-nez v1, :cond_0

    .line 20
    .line 21
    move v1, v6

    .line 22
    goto/16 :goto_2

    .line 23
    .line 24
    :cond_0
    iget-object v1, v0, Lyu;->y:Lld0;

    .line 25
    .line 26
    iget-object v1, v1, Lld0;->l:Ljd0;

    .line 27
    .line 28
    iget-boolean v7, v1, Ljd0;->e:Z

    .line 29
    .line 30
    if-nez v7, :cond_1

    .line 31
    .line 32
    move-wide v7, v4

    .line 33
    goto :goto_0

    .line 34
    :cond_1
    iget-object v7, v1, Ljd0;->a:Lrb0;

    .line 35
    .line 36
    invoke-virtual {v7}, Lrb0;->h()J

    .line 37
    .line 38
    .line 39
    move-result-wide v7

    .line 40
    :goto_0
    invoke-virtual {v0, v7, v8}, Lyu;->p(J)J

    .line 41
    .line 42
    .line 43
    move-result-wide v13

    .line 44
    iget-object v7, v0, Lyu;->y:Lld0;

    .line 45
    .line 46
    iget-object v7, v7, Lld0;->i:Ljd0;

    .line 47
    .line 48
    iget-object v7, v0, Lyu;->P:Ldk0;

    .line 49
    .line 50
    iget-object v7, v7, Ldk0;->a:Lzx0;

    .line 51
    .line 52
    iget-object v8, v1, Ljd0;->g:Lkd0;

    .line 53
    .line 54
    iget-object v8, v8, Lkd0;->a:Lmd0;

    .line 55
    .line 56
    invoke-virtual {v0, v7, v8}, Lyu;->w0(Lzx0;Lmd0;)Z

    .line 57
    .line 58
    .line 59
    move-result v7

    .line 60
    if-eqz v7, :cond_2

    .line 61
    .line 62
    iget-object v7, v0, Lyu;->A:Lsn;

    .line 63
    .line 64
    iget-wide v7, v7, Lsn;->h:J

    .line 65
    .line 66
    move-wide/from16 v17, v7

    .line 67
    .line 68
    goto :goto_1

    .line 69
    :cond_2
    move-wide/from16 v17, v2

    .line 70
    .line 71
    :goto_1
    new-instance v9, Lj80;

    .line 72
    .line 73
    iget-object v10, v0, Lyu;->C:Lsk0;

    .line 74
    .line 75
    iget-object v7, v0, Lyu;->P:Ldk0;

    .line 76
    .line 77
    iget-object v11, v7, Ldk0;->a:Lzx0;

    .line 78
    .line 79
    iget-object v1, v1, Ljd0;->g:Lkd0;

    .line 80
    .line 81
    iget-object v12, v1, Lkd0;->a:Lmd0;

    .line 82
    .line 83
    iget-object v1, v0, Lyu;->u:Ldh;

    .line 84
    .line 85
    invoke-virtual {v1}, Ldh;->i()Lfk0;

    .line 86
    .line 87
    .line 88
    move-result-object v1

    .line 89
    iget v15, v1, Lfk0;->a:F

    .line 90
    .line 91
    iget-object v1, v0, Lyu;->P:Ldk0;

    .line 92
    .line 93
    iget-boolean v1, v1, Ldk0;->l:Z

    .line 94
    .line 95
    iget-boolean v1, v0, Lyu;->U:Z

    .line 96
    .line 97
    move/from16 v16, v1

    .line 98
    .line 99
    invoke-direct/range {v9 .. v18}, Lj80;-><init>(Lsk0;Lzx0;Lmd0;JFZJ)V

    .line 100
    .line 101
    .line 102
    iget-object v1, v0, Lyu;->n:Lun;

    .line 103
    .line 104
    invoke-virtual {v1, v9}, Lun;->b(Lj80;)Z

    .line 105
    .line 106
    .line 107
    move-result v1

    .line 108
    iget-object v7, v0, Lyu;->y:Lld0;

    .line 109
    .line 110
    iget-object v7, v7, Lld0;->i:Ljd0;

    .line 111
    .line 112
    if-nez v1, :cond_4

    .line 113
    .line 114
    iget-boolean v8, v7, Ljd0;->e:Z

    .line 115
    .line 116
    if-eqz v8, :cond_4

    .line 117
    .line 118
    const-wide/32 v10, 0x7a120

    .line 119
    .line 120
    .line 121
    cmp-long v8, v13, v10

    .line 122
    .line 123
    if-gez v8, :cond_4

    .line 124
    .line 125
    iget-wide v10, v0, Lyu;->t:J

    .line 126
    .line 127
    cmp-long v8, v10, v4

    .line 128
    .line 129
    if-gtz v8, :cond_3

    .line 130
    .line 131
    goto :goto_2

    .line 132
    :cond_3
    iget-object v1, v7, Ljd0;->a:Lrb0;

    .line 133
    .line 134
    iget-object v7, v0, Lyu;->P:Ldk0;

    .line 135
    .line 136
    iget-wide v7, v7, Ldk0;->s:J

    .line 137
    .line 138
    invoke-virtual {v1, v7, v8}, Lrb0;->u(J)V

    .line 139
    .line 140
    .line 141
    iget-object v1, v0, Lyu;->n:Lun;

    .line 142
    .line 143
    invoke-virtual {v1, v9}, Lun;->b(Lj80;)Z

    .line 144
    .line 145
    .line 146
    move-result v1

    .line 147
    :cond_4
    :goto_2
    iput-boolean v1, v0, Lyu;->W:Z

    .line 148
    .line 149
    if-eqz v1, :cond_a

    .line 150
    .line 151
    iget-object v1, v0, Lyu;->y:Lld0;

    .line 152
    .line 153
    iget-object v1, v1, Lld0;->l:Ljd0;

    .line 154
    .line 155
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 156
    .line 157
    .line 158
    new-instance v7, Ls80;

    .line 159
    .line 160
    invoke-direct {v7}, Ls80;-><init>()V

    .line 161
    .line 162
    .line 163
    iget-wide v8, v0, Lyu;->e0:J

    .line 164
    .line 165
    iget-wide v10, v1, Ljd0;->p:J

    .line 166
    .line 167
    sub-long/2addr v8, v10

    .line 168
    iput-wide v8, v7, Ls80;->a:J

    .line 169
    .line 170
    iget-object v8, v0, Lyu;->u:Ldh;

    .line 171
    .line 172
    invoke-virtual {v8}, Ldh;->i()Lfk0;

    .line 173
    .line 174
    .line 175
    move-result-object v8

    .line 176
    iget v8, v8, Lfk0;->a:F

    .line 177
    .line 178
    const/4 v9, 0x0

    .line 179
    cmpl-float v9, v8, v9

    .line 180
    .line 181
    const/4 v10, 0x1

    .line 182
    if-gtz v9, :cond_6

    .line 183
    .line 184
    const v9, -0x800001

    .line 185
    .line 186
    .line 187
    cmpl-float v9, v8, v9

    .line 188
    .line 189
    if-nez v9, :cond_5

    .line 190
    .line 191
    goto :goto_3

    .line 192
    :cond_5
    move v9, v6

    .line 193
    goto :goto_4

    .line 194
    :cond_6
    :goto_3
    move v9, v10

    .line 195
    :goto_4
    invoke-static {v9}, Lza2;->f(Z)V

    .line 196
    .line 197
    .line 198
    iput v8, v7, Ls80;->b:F

    .line 199
    .line 200
    iget-wide v8, v0, Lyu;->V:J

    .line 201
    .line 202
    cmp-long v4, v8, v4

    .line 203
    .line 204
    if-gez v4, :cond_8

    .line 205
    .line 206
    cmp-long v2, v8, v2

    .line 207
    .line 208
    if-nez v2, :cond_7

    .line 209
    .line 210
    goto :goto_5

    .line 211
    :cond_7
    move v2, v6

    .line 212
    goto :goto_6

    .line 213
    :cond_8
    :goto_5
    move v2, v10

    .line 214
    :goto_6
    invoke-static {v2}, Lza2;->f(Z)V

    .line 215
    .line 216
    .line 217
    iput-wide v8, v7, Ls80;->c:J

    .line 218
    .line 219
    new-instance v2, Lt80;

    .line 220
    .line 221
    invoke-direct {v2, v7}, Lt80;-><init>(Ls80;)V

    .line 222
    .line 223
    .line 224
    iget-object v3, v1, Ljd0;->m:Ljd0;

    .line 225
    .line 226
    if-nez v3, :cond_9

    .line 227
    .line 228
    move v6, v10

    .line 229
    :cond_9
    invoke-static {v6}, Lza2;->p(Z)V

    .line 230
    .line 231
    .line 232
    iget-object v1, v1, Ljd0;->a:Lrb0;

    .line 233
    .line 234
    invoke-virtual {v1, v2}, Lrb0;->o(Lt80;)Z

    .line 235
    .line 236
    .line 237
    :cond_a
    invoke-virtual {v0}, Lyu;->A0()V

    .line 238
    .line 239
    .line 240
    return-void
.end method

.method public final D0(IIIZ)V
    .locals 5

    .line 1
    const/4 v0, -0x1

    .line 2
    const/4 v1, 0x1

    .line 3
    const/4 v2, 0x0

    .line 4
    if-eqz p4, :cond_0

    .line 5
    .line 6
    if-eq p1, v0, :cond_0

    .line 7
    .line 8
    move p4, v1

    .line 9
    goto :goto_0

    .line 10
    :cond_0
    move p4, v2

    .line 11
    :goto_0
    const/4 v3, 0x2

    .line 12
    if-ne p1, v0, :cond_1

    .line 13
    .line 14
    move p3, v3

    .line 15
    goto :goto_1

    .line 16
    :cond_1
    if-ne p3, v3, :cond_2

    .line 17
    .line 18
    move p3, v1

    .line 19
    :cond_2
    :goto_1
    iget-boolean v0, p0, Lyu;->L:Z

    .line 20
    .line 21
    if-nez p1, :cond_3

    .line 22
    .line 23
    move p2, v1

    .line 24
    goto :goto_2

    .line 25
    :cond_3
    if-ne p2, v1, :cond_5

    .line 26
    .line 27
    if-eqz v0, :cond_4

    .line 28
    .line 29
    const/4 p2, 0x4

    .line 30
    goto :goto_2

    .line 31
    :cond_4
    move p2, v2

    .line 32
    :cond_5
    :goto_2
    iget-object p1, p0, Lyu;->P:Ldk0;

    .line 33
    .line 34
    iget-boolean v0, p1, Ldk0;->l:Z

    .line 35
    .line 36
    if-ne v0, p4, :cond_6

    .line 37
    .line 38
    iget v0, p1, Ldk0;->n:I

    .line 39
    .line 40
    if-ne v0, p2, :cond_6

    .line 41
    .line 42
    iget v0, p1, Ldk0;->m:I

    .line 43
    .line 44
    if-ne v0, p3, :cond_6

    .line 45
    .line 46
    goto :goto_5

    .line 47
    :cond_6
    invoke-virtual {p1, p3, p2, p4}, Ldk0;->e(IIZ)Ldk0;

    .line 48
    .line 49
    .line 50
    move-result-object p1

    .line 51
    iput-object p1, p0, Lyu;->P:Ldk0;

    .line 52
    .line 53
    invoke-virtual {p0, v2, v2}, Lyu;->G0(ZZ)V

    .line 54
    .line 55
    .line 56
    iget-object p1, p0, Lyu;->y:Lld0;

    .line 57
    .line 58
    iget-object p2, p1, Lld0;->i:Ljd0;

    .line 59
    .line 60
    :goto_3
    if-eqz p2, :cond_8

    .line 61
    .line 62
    iget-object p3, p2, Ljd0;->o:Lgz0;

    .line 63
    .line 64
    iget-object p3, p3, Lgz0;->k:Ljava/lang/Object;

    .line 65
    .line 66
    check-cast p3, [Lzc;

    .line 67
    .line 68
    array-length p4, p3

    .line 69
    move v0, v2

    .line 70
    :goto_4
    if-ge v0, p4, :cond_7

    .line 71
    .line 72
    aget-object v4, p3, v0

    .line 73
    .line 74
    add-int/lit8 v0, v0, 0x1

    .line 75
    .line 76
    goto :goto_4

    .line 77
    :cond_7
    iget-object p2, p2, Ljd0;->m:Ljd0;

    .line 78
    .line 79
    goto :goto_3

    .line 80
    :cond_8
    invoke-virtual {p0}, Lyu;->v0()Z

    .line 81
    .line 82
    .line 83
    move-result p2

    .line 84
    if-nez p2, :cond_a

    .line 85
    .line 86
    invoke-virtual {p0}, Lyu;->z0()V

    .line 87
    .line 88
    .line 89
    invoke-virtual {p0}, Lyu;->E0()V

    .line 90
    .line 91
    .line 92
    iget-object p2, p0, Lyu;->P:Ldk0;

    .line 93
    .line 94
    iget-boolean p3, p2, Ldk0;->p:Z

    .line 95
    .line 96
    if-eqz p3, :cond_9

    .line 97
    .line 98
    invoke-virtual {p2, v2}, Ldk0;->h(Z)Ldk0;

    .line 99
    .line 100
    .line 101
    move-result-object p2

    .line 102
    iput-object p2, p0, Lyu;->P:Ldk0;

    .line 103
    .line 104
    :cond_9
    iget-wide p2, p0, Lyu;->e0:J

    .line 105
    .line 106
    invoke-virtual {p1, p2, p3}, Lld0;->s(J)V

    .line 107
    .line 108
    .line 109
    return-void

    .line 110
    :cond_a
    iget-object p1, p0, Lyu;->P:Ldk0;

    .line 111
    .line 112
    iget p1, p1, Ldk0;->e:I

    .line 113
    .line 114
    const/4 p2, 0x3

    .line 115
    iget-object p3, p0, Lyu;->o:Ltw0;

    .line 116
    .line 117
    if-ne p1, p2, :cond_b

    .line 118
    .line 119
    iget-object p1, p0, Lyu;->u:Ldh;

    .line 120
    .line 121
    iput-boolean v1, p1, Ldh;->j:Z

    .line 122
    .line 123
    iget-object p1, p1, Ldh;->k:Ljava/lang/Object;

    .line 124
    .line 125
    check-cast p1, Leu0;

    .line 126
    .line 127
    invoke-virtual {p1}, Leu0;->b()V

    .line 128
    .line 129
    .line 130
    invoke-virtual {p0}, Lyu;->x0()V

    .line 131
    .line 132
    .line 133
    invoke-virtual {p3, v3}, Ltw0;->g(I)V

    .line 134
    .line 135
    .line 136
    return-void

    .line 137
    :cond_b
    if-ne p1, v3, :cond_c

    .line 138
    .line 139
    invoke-virtual {p3, v3}, Ltw0;->g(I)V

    .line 140
    .line 141
    .line 142
    :cond_c
    :goto_5
    return-void
.end method

.method public final E()V
    .locals 9

    .line 1
    iget-object v0, p0, Lyu;->y:Lld0;

    .line 2
    .line 3
    invoke-virtual {v0}, Lld0;->q()V

    .line 4
    .line 5
    .line 6
    iget-object v0, v0, Lld0;->m:Ljd0;

    .line 7
    .line 8
    if-eqz v0, :cond_a

    .line 9
    .line 10
    iget-object v1, v0, Ljd0;->a:Lrb0;

    .line 11
    .line 12
    iget-boolean v2, v0, Ljd0;->d:Z

    .line 13
    .line 14
    if-eqz v2, :cond_0

    .line 15
    .line 16
    iget-boolean v2, v0, Ljd0;->e:Z

    .line 17
    .line 18
    if-eqz v2, :cond_a

    .line 19
    .line 20
    :cond_0
    invoke-virtual {v1}, Lrb0;->a()Z

    .line 21
    .line 22
    .line 23
    move-result v2

    .line 24
    if-nez v2, :cond_a

    .line 25
    .line 26
    iget-object v2, p0, Lyu;->P:Ldk0;

    .line 27
    .line 28
    iget-object v2, v2, Ldk0;->a:Lzx0;

    .line 29
    .line 30
    iget-boolean v2, v0, Ljd0;->e:Z

    .line 31
    .line 32
    if-eqz v2, :cond_1

    .line 33
    .line 34
    invoke-virtual {v1}, Lrb0;->p()J

    .line 35
    .line 36
    .line 37
    :cond_1
    iget-object v2, p0, Lyu;->n:Lun;

    .line 38
    .line 39
    iget-object v2, v2, Lun;->p:Ljava/util/concurrent/ConcurrentHashMap;

    .line 40
    .line 41
    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    .line 42
    .line 43
    .line 44
    move-result-object v2

    .line 45
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 50
    .line 51
    .line 52
    move-result v3

    .line 53
    if-eqz v3, :cond_3

    .line 54
    .line 55
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 56
    .line 57
    .line 58
    move-result-object v3

    .line 59
    check-cast v3, Ltn;

    .line 60
    .line 61
    iget-boolean v3, v3, Ltn;->b:Z

    .line 62
    .line 63
    if-eqz v3, :cond_2

    .line 64
    .line 65
    goto/16 :goto_5

    .line 66
    .line 67
    :cond_3
    iget-boolean v2, v0, Ljd0;->d:Z

    .line 68
    .line 69
    const/4 v3, 0x1

    .line 70
    if-nez v2, :cond_4

    .line 71
    .line 72
    iget-object v2, v0, Ljd0;->g:Lkd0;

    .line 73
    .line 74
    iget-wide v4, v2, Lkd0;->b:J

    .line 75
    .line 76
    iput-boolean v3, v0, Ljd0;->d:Z

    .line 77
    .line 78
    invoke-virtual {v1, p0, v4, v5}, Lrb0;->k(Lhd0;J)V

    .line 79
    .line 80
    .line 81
    return-void

    .line 82
    :cond_4
    new-instance v2, Ls80;

    .line 83
    .line 84
    invoke-direct {v2}, Ls80;-><init>()V

    .line 85
    .line 86
    .line 87
    iget-wide v4, p0, Lyu;->e0:J

    .line 88
    .line 89
    iget-wide v6, v0, Ljd0;->p:J

    .line 90
    .line 91
    sub-long/2addr v4, v6

    .line 92
    iput-wide v4, v2, Ls80;->a:J

    .line 93
    .line 94
    iget-object v4, p0, Lyu;->u:Ldh;

    .line 95
    .line 96
    invoke-virtual {v4}, Ldh;->i()Lfk0;

    .line 97
    .line 98
    .line 99
    move-result-object v4

    .line 100
    iget v4, v4, Lfk0;->a:F

    .line 101
    .line 102
    const/4 v5, 0x0

    .line 103
    cmpl-float v5, v4, v5

    .line 104
    .line 105
    const/4 v6, 0x0

    .line 106
    if-gtz v5, :cond_6

    .line 107
    .line 108
    const v5, -0x800001

    .line 109
    .line 110
    .line 111
    cmpl-float v5, v4, v5

    .line 112
    .line 113
    if-nez v5, :cond_5

    .line 114
    .line 115
    goto :goto_0

    .line 116
    :cond_5
    move v5, v6

    .line 117
    goto :goto_1

    .line 118
    :cond_6
    :goto_0
    move v5, v3

    .line 119
    :goto_1
    invoke-static {v5}, Lza2;->f(Z)V

    .line 120
    .line 121
    .line 122
    iput v4, v2, Ls80;->b:F

    .line 123
    .line 124
    iget-wide v4, p0, Lyu;->V:J

    .line 125
    .line 126
    const-wide/16 v7, 0x0

    .line 127
    .line 128
    cmp-long p0, v4, v7

    .line 129
    .line 130
    if-gez p0, :cond_8

    .line 131
    .line 132
    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    .line 133
    .line 134
    .line 135
    .line 136
    .line 137
    cmp-long p0, v4, v7

    .line 138
    .line 139
    if-nez p0, :cond_7

    .line 140
    .line 141
    goto :goto_2

    .line 142
    :cond_7
    move p0, v6

    .line 143
    goto :goto_3

    .line 144
    :cond_8
    :goto_2
    move p0, v3

    .line 145
    :goto_3
    invoke-static {p0}, Lza2;->f(Z)V

    .line 146
    .line 147
    .line 148
    iput-wide v4, v2, Ls80;->c:J

    .line 149
    .line 150
    new-instance p0, Lt80;

    .line 151
    .line 152
    invoke-direct {p0, v2}, Lt80;-><init>(Ls80;)V

    .line 153
    .line 154
    .line 155
    iget-object v0, v0, Ljd0;->m:Ljd0;

    .line 156
    .line 157
    if-nez v0, :cond_9

    .line 158
    .line 159
    goto :goto_4

    .line 160
    :cond_9
    move v3, v6

    .line 161
    :goto_4
    invoke-static {v3}, Lza2;->p(Z)V

    .line 162
    .line 163
    .line 164
    invoke-virtual {v1, p0}, Lrb0;->o(Lt80;)Z

    .line 165
    .line 166
    .line 167
    :cond_a
    :goto_5
    return-void
.end method

.method public final E0()V
    .locals 22

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lyu;->y:Lld0;

    .line 4
    .line 5
    iget-object v1, v1, Lld0;->i:Ljd0;

    .line 6
    .line 7
    if-nez v1, :cond_0

    .line 8
    .line 9
    goto/16 :goto_d

    .line 10
    .line 11
    :cond_0
    iget-boolean v2, v1, Ljd0;->e:Z

    .line 12
    .line 13
    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    if-eqz v2, :cond_1

    .line 19
    .line 20
    iget-object v2, v1, Ljd0;->a:Lrb0;

    .line 21
    .line 22
    invoke-virtual {v2}, Lrb0;->i()J

    .line 23
    .line 24
    .line 25
    move-result-wide v2

    .line 26
    goto :goto_0

    .line 27
    :cond_1
    move-wide v2, v10

    .line 28
    :goto_0
    cmp-long v4, v2, v10

    .line 29
    .line 30
    const/4 v12, 0x2

    .line 31
    const/16 v13, 0x10

    .line 32
    .line 33
    const/4 v14, 0x1

    .line 34
    const/4 v15, 0x0

    .line 35
    if-eqz v4, :cond_3

    .line 36
    .line 37
    invoke-virtual {v1}, Ljd0;->g()Z

    .line 38
    .line 39
    .line 40
    move-result v4

    .line 41
    if-nez v4, :cond_2

    .line 42
    .line 43
    iget-object v4, v0, Lyu;->y:Lld0;

    .line 44
    .line 45
    invoke-virtual {v4, v1}, Lld0;->t(Ljd0;)I

    .line 46
    .line 47
    .line 48
    invoke-virtual {v0}, Lyu;->g()V

    .line 49
    .line 50
    .line 51
    invoke-virtual {v0, v15}, Lyu;->u(Z)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {v0}, Lyu;->D()V

    .line 55
    .line 56
    .line 57
    :cond_2
    invoke-virtual {v0, v2, v3, v14}, Lyu;->R(JZ)V

    .line 58
    .line 59
    .line 60
    iget-object v1, v0, Lyu;->P:Ldk0;

    .line 61
    .line 62
    iget-wide v4, v1, Ldk0;->s:J

    .line 63
    .line 64
    cmp-long v1, v2, v4

    .line 65
    .line 66
    if-eqz v1, :cond_12

    .line 67
    .line 68
    iget-object v1, v0, Lyu;->P:Ldk0;

    .line 69
    .line 70
    iget-object v4, v1, Ldk0;->b:Lmd0;

    .line 71
    .line 72
    iget-wide v5, v1, Ldk0;->c:J

    .line 73
    .line 74
    const/4 v8, 0x1

    .line 75
    const/4 v9, 0x5

    .line 76
    move-object v1, v4

    .line 77
    move-wide v4, v5

    .line 78
    move-wide v6, v2

    .line 79
    invoke-virtual/range {v0 .. v9}, Lyu;->y(Lmd0;JJJZI)Ldk0;

    .line 80
    .line 81
    .line 82
    move-result-object v1

    .line 83
    iput-object v1, v0, Lyu;->P:Ldk0;

    .line 84
    .line 85
    goto/16 :goto_6

    .line 86
    .line 87
    :cond_3
    iget-object v2, v0, Lyu;->u:Ldh;

    .line 88
    .line 89
    invoke-virtual {v0}, Lyu;->A()Z

    .line 90
    .line 91
    .line 92
    move-result v3

    .line 93
    iget-object v4, v2, Ldh;->k:Ljava/lang/Object;

    .line 94
    .line 95
    check-cast v4, Leu0;

    .line 96
    .line 97
    iget-object v5, v2, Ldh;->m:Ljava/lang/Object;

    .line 98
    .line 99
    check-cast v5, Lqo0;

    .line 100
    .line 101
    if-eqz v5, :cond_8

    .line 102
    .line 103
    invoke-interface {v5}, Lqo0;->b()Z

    .line 104
    .line 105
    .line 106
    move-result v5

    .line 107
    if-nez v5, :cond_8

    .line 108
    .line 109
    if-eqz v3, :cond_4

    .line 110
    .line 111
    iget-object v5, v2, Ldh;->m:Ljava/lang/Object;

    .line 112
    .line 113
    check-cast v5, Lqo0;

    .line 114
    .line 115
    check-cast v5, Lxc;

    .line 116
    .line 117
    iget v5, v5, Lxc;->p:I

    .line 118
    .line 119
    if-ne v5, v12, :cond_8

    .line 120
    .line 121
    :cond_4
    iget-object v5, v2, Ldh;->m:Ljava/lang/Object;

    .line 122
    .line 123
    check-cast v5, Lqo0;

    .line 124
    .line 125
    invoke-interface {v5}, Lqo0;->d()Z

    .line 126
    .line 127
    .line 128
    move-result v5

    .line 129
    if-nez v5, :cond_5

    .line 130
    .line 131
    if-nez v3, :cond_8

    .line 132
    .line 133
    iget-object v3, v2, Ldh;->m:Ljava/lang/Object;

    .line 134
    .line 135
    check-cast v3, Lqo0;

    .line 136
    .line 137
    check-cast v3, Lxc;

    .line 138
    .line 139
    invoke-virtual {v3}, Lxc;->p()Z

    .line 140
    .line 141
    .line 142
    move-result v3

    .line 143
    if-eqz v3, :cond_5

    .line 144
    .line 145
    goto :goto_1

    .line 146
    :cond_5
    iget-object v3, v2, Ldh;->n:Ljava/lang/Object;

    .line 147
    .line 148
    check-cast v3, Lxb0;

    .line 149
    .line 150
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 151
    .line 152
    .line 153
    invoke-interface {v3}, Lxb0;->m()J

    .line 154
    .line 155
    .line 156
    move-result-wide v5

    .line 157
    iget-boolean v7, v2, Ldh;->c:Z

    .line 158
    .line 159
    if-eqz v7, :cond_7

    .line 160
    .line 161
    invoke-virtual {v4}, Leu0;->m()J

    .line 162
    .line 163
    .line 164
    move-result-wide v7

    .line 165
    cmp-long v7, v5, v7

    .line 166
    .line 167
    if-gez v7, :cond_6

    .line 168
    .line 169
    iget-boolean v3, v4, Leu0;->j:Z

    .line 170
    .line 171
    if-eqz v3, :cond_9

    .line 172
    .line 173
    invoke-virtual {v4}, Leu0;->m()J

    .line 174
    .line 175
    .line 176
    move-result-wide v5

    .line 177
    invoke-virtual {v4, v5, v6}, Leu0;->a(J)V

    .line 178
    .line 179
    .line 180
    iput-boolean v15, v4, Leu0;->j:Z

    .line 181
    .line 182
    goto :goto_2

    .line 183
    :cond_6
    iput-boolean v15, v2, Ldh;->c:Z

    .line 184
    .line 185
    iget-boolean v7, v2, Ldh;->j:Z

    .line 186
    .line 187
    if-eqz v7, :cond_7

    .line 188
    .line 189
    invoke-virtual {v4}, Leu0;->b()V

    .line 190
    .line 191
    .line 192
    :cond_7
    invoke-virtual {v4, v5, v6}, Leu0;->a(J)V

    .line 193
    .line 194
    .line 195
    invoke-interface {v3}, Lxb0;->i()Lfk0;

    .line 196
    .line 197
    .line 198
    move-result-object v3

    .line 199
    iget-object v5, v4, Leu0;->m:Lfk0;

    .line 200
    .line 201
    invoke-virtual {v3, v5}, Lfk0;->equals(Ljava/lang/Object;)Z

    .line 202
    .line 203
    .line 204
    move-result v5

    .line 205
    if-nez v5, :cond_9

    .line 206
    .line 207
    invoke-virtual {v4, v3}, Leu0;->l(Lfk0;)V

    .line 208
    .line 209
    .line 210
    iget-object v4, v2, Ldh;->l:Ljava/lang/Object;

    .line 211
    .line 212
    check-cast v4, Lyu;

    .line 213
    .line 214
    iget-object v4, v4, Lyu;->o:Ltw0;

    .line 215
    .line 216
    invoke-virtual {v4, v13, v3}, Ltw0;->b(ILjava/lang/Object;)Lsw0;

    .line 217
    .line 218
    .line 219
    move-result-object v3

    .line 220
    invoke-virtual {v3}, Lsw0;->b()V

    .line 221
    .line 222
    .line 223
    goto :goto_2

    .line 224
    :cond_8
    :goto_1
    iput-boolean v14, v2, Ldh;->c:Z

    .line 225
    .line 226
    iget-boolean v3, v2, Ldh;->j:Z

    .line 227
    .line 228
    if-eqz v3, :cond_9

    .line 229
    .line 230
    invoke-virtual {v4}, Leu0;->b()V

    .line 231
    .line 232
    .line 233
    :cond_9
    :goto_2
    invoke-virtual {v2}, Ldh;->m()J

    .line 234
    .line 235
    .line 236
    move-result-wide v2

    .line 237
    iput-wide v2, v0, Lyu;->e0:J

    .line 238
    .line 239
    iget-wide v4, v1, Ljd0;->p:J

    .line 240
    .line 241
    sub-long/2addr v2, v4

    .line 242
    iget-object v1, v0, Lyu;->P:Ldk0;

    .line 243
    .line 244
    iget-wide v4, v1, Ldk0;->s:J

    .line 245
    .line 246
    iget-object v1, v0, Lyu;->v:Ljava/util/ArrayList;

    .line 247
    .line 248
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 249
    .line 250
    .line 251
    move-result v1

    .line 252
    if-nez v1, :cond_10

    .line 253
    .line 254
    iget-object v1, v0, Lyu;->P:Ldk0;

    .line 255
    .line 256
    iget-object v1, v1, Ldk0;->b:Lmd0;

    .line 257
    .line 258
    invoke-virtual {v1}, Lmd0;->c()Z

    .line 259
    .line 260
    .line 261
    move-result v1

    .line 262
    if-eqz v1, :cond_a

    .line 263
    .line 264
    goto :goto_5

    .line 265
    :cond_a
    iget-boolean v1, v0, Lyu;->h0:Z

    .line 266
    .line 267
    if-eqz v1, :cond_b

    .line 268
    .line 269
    iput-boolean v15, v0, Lyu;->h0:Z

    .line 270
    .line 271
    :cond_b
    iget-object v1, v0, Lyu;->P:Ldk0;

    .line 272
    .line 273
    iget-object v4, v1, Ldk0;->a:Lzx0;

    .line 274
    .line 275
    iget-object v1, v1, Ldk0;->b:Lmd0;

    .line 276
    .line 277
    iget-object v1, v1, Lmd0;->a:Ljava/lang/Object;

    .line 278
    .line 279
    invoke-virtual {v4, v1}, Lzx0;->b(Ljava/lang/Object;)I

    .line 280
    .line 281
    .line 282
    iget v1, v0, Lyu;->g0:I

    .line 283
    .line 284
    iget-object v4, v0, Lyu;->v:Ljava/util/ArrayList;

    .line 285
    .line 286
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 287
    .line 288
    .line 289
    move-result v4

    .line 290
    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    .line 291
    .line 292
    .line 293
    move-result v1

    .line 294
    if-lez v1, :cond_d

    .line 295
    .line 296
    iget-object v4, v0, Lyu;->v:Ljava/util/ArrayList;

    .line 297
    .line 298
    add-int/lit8 v5, v1, -0x1

    .line 299
    .line 300
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 301
    .line 302
    .line 303
    move-result-object v4

    .line 304
    if-nez v4, :cond_c

    .line 305
    .line 306
    goto :goto_3

    .line 307
    :cond_c
    invoke-static {}, Lky0;->a()V

    .line 308
    .line 309
    .line 310
    return-void

    .line 311
    :cond_d
    :goto_3
    iget-object v4, v0, Lyu;->v:Ljava/util/ArrayList;

    .line 312
    .line 313
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 314
    .line 315
    .line 316
    move-result v4

    .line 317
    if-ge v1, v4, :cond_f

    .line 318
    .line 319
    iget-object v4, v0, Lyu;->v:Ljava/util/ArrayList;

    .line 320
    .line 321
    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 322
    .line 323
    .line 324
    move-result-object v4

    .line 325
    if-nez v4, :cond_e

    .line 326
    .line 327
    goto :goto_4

    .line 328
    :cond_e
    invoke-static {}, Lky0;->a()V

    .line 329
    .line 330
    .line 331
    return-void

    .line 332
    :cond_f
    :goto_4
    iput v1, v0, Lyu;->g0:I

    .line 333
    .line 334
    :cond_10
    :goto_5
    iget-object v1, v0, Lyu;->u:Ldh;

    .line 335
    .line 336
    invoke-virtual {v1}, Ldh;->f()Z

    .line 337
    .line 338
    .line 339
    move-result v1

    .line 340
    if-eqz v1, :cond_11

    .line 341
    .line 342
    iget-object v1, v0, Lyu;->Q:Lvu;

    .line 343
    .line 344
    iget-boolean v1, v1, Lvu;->c:Z

    .line 345
    .line 346
    xor-int/lit8 v8, v1, 0x1

    .line 347
    .line 348
    iget-object v1, v0, Lyu;->P:Ldk0;

    .line 349
    .line 350
    iget-object v4, v1, Ldk0;->b:Lmd0;

    .line 351
    .line 352
    iget-wide v5, v1, Ldk0;->c:J

    .line 353
    .line 354
    const/4 v9, 0x6

    .line 355
    move-object v1, v4

    .line 356
    move-wide v4, v5

    .line 357
    move-wide v6, v2

    .line 358
    invoke-virtual/range {v0 .. v9}, Lyu;->y(Lmd0;JJJZI)Ldk0;

    .line 359
    .line 360
    .line 361
    move-result-object v1

    .line 362
    iput-object v1, v0, Lyu;->P:Ldk0;

    .line 363
    .line 364
    goto :goto_6

    .line 365
    :cond_11
    iget-object v1, v0, Lyu;->P:Ldk0;

    .line 366
    .line 367
    iput-wide v2, v1, Ldk0;->s:J

    .line 368
    .line 369
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 370
    .line 371
    .line 372
    move-result-wide v2

    .line 373
    iput-wide v2, v1, Ldk0;->t:J

    .line 374
    .line 375
    :cond_12
    :goto_6
    iget-object v1, v0, Lyu;->y:Lld0;

    .line 376
    .line 377
    iget-object v1, v1, Lld0;->l:Ljd0;

    .line 378
    .line 379
    iget-object v2, v0, Lyu;->P:Ldk0;

    .line 380
    .line 381
    invoke-virtual {v1}, Ljd0;->d()J

    .line 382
    .line 383
    .line 384
    move-result-wide v3

    .line 385
    iput-wide v3, v2, Ldk0;->q:J

    .line 386
    .line 387
    iget-object v1, v0, Lyu;->P:Ldk0;

    .line 388
    .line 389
    iget-wide v2, v1, Ldk0;->q:J

    .line 390
    .line 391
    invoke-virtual {v0, v2, v3}, Lyu;->p(J)J

    .line 392
    .line 393
    .line 394
    move-result-wide v2

    .line 395
    iput-wide v2, v1, Ldk0;->r:J

    .line 396
    .line 397
    iget-object v1, v0, Lyu;->P:Ldk0;

    .line 398
    .line 399
    iget-boolean v2, v1, Ldk0;->l:Z

    .line 400
    .line 401
    if-eqz v2, :cond_1c

    .line 402
    .line 403
    iget v2, v1, Ldk0;->e:I

    .line 404
    .line 405
    const/4 v3, 0x3

    .line 406
    if-ne v2, v3, :cond_1c

    .line 407
    .line 408
    iget-object v2, v1, Ldk0;->a:Lzx0;

    .line 409
    .line 410
    iget-object v1, v1, Ldk0;->b:Lmd0;

    .line 411
    .line 412
    invoke-virtual {v0, v2, v1}, Lyu;->w0(Lzx0;Lmd0;)Z

    .line 413
    .line 414
    .line 415
    move-result v1

    .line 416
    if-eqz v1, :cond_1c

    .line 417
    .line 418
    iget-object v1, v0, Lyu;->P:Ldk0;

    .line 419
    .line 420
    iget-object v2, v1, Ldk0;->o:Lfk0;

    .line 421
    .line 422
    iget v2, v2, Lfk0;->a:F

    .line 423
    .line 424
    const/high16 v4, 0x3f800000    # 1.0f

    .line 425
    .line 426
    cmpl-float v2, v2, v4

    .line 427
    .line 428
    if-nez v2, :cond_1c

    .line 429
    .line 430
    iget-object v2, v0, Lyu;->A:Lsn;

    .line 431
    .line 432
    iget-object v5, v1, Ldk0;->a:Lzx0;

    .line 433
    .line 434
    iget-object v6, v1, Ldk0;->b:Lmd0;

    .line 435
    .line 436
    iget-object v6, v6, Lmd0;->a:Ljava/lang/Object;

    .line 437
    .line 438
    iget-wide v7, v1, Ldk0;->s:J

    .line 439
    .line 440
    invoke-virtual {v0, v5, v6, v7, v8}, Lyu;->m(Lzx0;Ljava/lang/Object;J)J

    .line 441
    .line 442
    .line 443
    move-result-wide v5

    .line 444
    iget-object v1, v0, Lyu;->P:Ldk0;

    .line 445
    .line 446
    iget-wide v7, v1, Ldk0;->r:J

    .line 447
    .line 448
    move-wide/from16 v16, v10

    .line 449
    .line 450
    iget-wide v10, v2, Lsn;->c:J

    .line 451
    .line 452
    cmp-long v1, v10, v16

    .line 453
    .line 454
    if-nez v1, :cond_13

    .line 455
    .line 456
    :goto_7
    move v13, v15

    .line 457
    goto/16 :goto_c

    .line 458
    .line 459
    :cond_13
    sub-long v7, v5, v7

    .line 460
    .line 461
    iget-wide v9, v2, Lsn;->m:J

    .line 462
    .line 463
    cmp-long v1, v9, v16

    .line 464
    .line 465
    if-nez v1, :cond_14

    .line 466
    .line 467
    iput-wide v7, v2, Lsn;->m:J

    .line 468
    .line 469
    const-wide/16 v7, 0x0

    .line 470
    .line 471
    iput-wide v7, v2, Lsn;->n:J

    .line 472
    .line 473
    goto :goto_8

    .line 474
    :cond_14
    long-to-float v1, v9

    .line 475
    const v9, 0x3f7fbe77    # 0.999f

    .line 476
    .line 477
    .line 478
    mul-float/2addr v1, v9

    .line 479
    long-to-float v10, v7

    .line 480
    const v11, 0x3a831200    # 9.999871E-4f

    .line 481
    .line 482
    .line 483
    mul-float/2addr v10, v11

    .line 484
    add-float/2addr v10, v1

    .line 485
    move v1, v9

    .line 486
    float-to-long v9, v10

    .line 487
    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->max(JJ)J

    .line 488
    .line 489
    .line 490
    move-result-wide v9

    .line 491
    iput-wide v9, v2, Lsn;->m:J

    .line 492
    .line 493
    sub-long/2addr v7, v9

    .line 494
    invoke-static {v7, v8}, Ljava/lang/Math;->abs(J)J

    .line 495
    .line 496
    .line 497
    move-result-wide v7

    .line 498
    iget-wide v9, v2, Lsn;->n:J

    .line 499
    .line 500
    long-to-float v9, v9

    .line 501
    mul-float/2addr v9, v1

    .line 502
    long-to-float v1, v7

    .line 503
    mul-float/2addr v11, v1

    .line 504
    add-float/2addr v11, v9

    .line 505
    float-to-long v7, v11

    .line 506
    iput-wide v7, v2, Lsn;->n:J

    .line 507
    .line 508
    :goto_8
    iget-wide v7, v2, Lsn;->l:J

    .line 509
    .line 510
    cmp-long v1, v7, v16

    .line 511
    .line 512
    if-eqz v1, :cond_15

    .line 513
    .line 514
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 515
    .line 516
    .line 517
    move-result-wide v9

    .line 518
    const-wide/16 v18, 0x3e8

    .line 519
    .line 520
    iget-wide v7, v2, Lsn;->l:J

    .line 521
    .line 522
    sub-long/2addr v9, v7

    .line 523
    cmp-long v1, v9, v18

    .line 524
    .line 525
    if-gez v1, :cond_16

    .line 526
    .line 527
    iget v4, v2, Lsn;->k:F

    .line 528
    .line 529
    goto :goto_7

    .line 530
    :cond_15
    const-wide/16 v18, 0x3e8

    .line 531
    .line 532
    :cond_16
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 533
    .line 534
    .line 535
    move-result-wide v7

    .line 536
    iput-wide v7, v2, Lsn;->l:J

    .line 537
    .line 538
    iget-wide v7, v2, Lsn;->m:J

    .line 539
    .line 540
    const-wide/16 v20, 0x3

    .line 541
    .line 542
    iget-wide v9, v2, Lsn;->n:J

    .line 543
    .line 544
    mul-long v9, v9, v20

    .line 545
    .line 546
    add-long/2addr v9, v7

    .line 547
    iget-wide v7, v2, Lsn;->h:J

    .line 548
    .line 549
    cmp-long v1, v7, v9

    .line 550
    .line 551
    if-lez v1, :cond_19

    .line 552
    .line 553
    const v1, 0x33d6bf95    # 1.0E-7f

    .line 554
    .line 555
    .line 556
    invoke-static/range {v18 .. v19}, Lb11;->I(J)J

    .line 557
    .line 558
    .line 559
    move-result-wide v7

    .line 560
    iget v11, v2, Lsn;->k:F

    .line 561
    .line 562
    sub-float/2addr v11, v4

    .line 563
    long-to-float v7, v7

    .line 564
    mul-float/2addr v11, v7

    .line 565
    move/from16 v18, v14

    .line 566
    .line 567
    move v8, v15

    .line 568
    float-to-long v14, v11

    .line 569
    iget v11, v2, Lsn;->i:F

    .line 570
    .line 571
    sub-float/2addr v11, v4

    .line 572
    mul-float/2addr v11, v7

    .line 573
    move/from16 v19, v12

    .line 574
    .line 575
    float-to-long v12, v11

    .line 576
    add-long/2addr v14, v12

    .line 577
    iget-wide v11, v2, Lsn;->e:J

    .line 578
    .line 579
    move v13, v8

    .line 580
    iget-wide v7, v2, Lsn;->h:J

    .line 581
    .line 582
    sub-long/2addr v7, v14

    .line 583
    new-array v14, v3, [J

    .line 584
    .line 585
    aput-wide v9, v14, v13

    .line 586
    .line 587
    aput-wide v11, v14, v18

    .line 588
    .line 589
    aput-wide v7, v14, v19

    .line 590
    .line 591
    aget-wide v7, v14, v13

    .line 592
    .line 593
    move/from16 v9, v18

    .line 594
    .line 595
    :goto_9
    if-ge v9, v3, :cond_18

    .line 596
    .line 597
    aget-wide v10, v14, v9

    .line 598
    .line 599
    cmp-long v12, v10, v7

    .line 600
    .line 601
    if-lez v12, :cond_17

    .line 602
    .line 603
    move-wide v7, v10

    .line 604
    :cond_17
    add-int/lit8 v9, v9, 0x1

    .line 605
    .line 606
    goto :goto_9

    .line 607
    :cond_18
    iput-wide v7, v2, Lsn;->h:J

    .line 608
    .line 609
    goto :goto_a

    .line 610
    :cond_19
    move v13, v15

    .line 611
    const v1, 0x33d6bf95    # 1.0E-7f

    .line 612
    .line 613
    .line 614
    iget v3, v2, Lsn;->k:F

    .line 615
    .line 616
    sub-float/2addr v3, v4

    .line 617
    const/4 v7, 0x0

    .line 618
    invoke-static {v7, v3}, Ljava/lang/Math;->max(FF)F

    .line 619
    .line 620
    .line 621
    move-result v3

    .line 622
    div-float/2addr v3, v1

    .line 623
    float-to-long v7, v3

    .line 624
    sub-long v7, v5, v7

    .line 625
    .line 626
    iget-wide v11, v2, Lsn;->h:J

    .line 627
    .line 628
    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->min(JJ)J

    .line 629
    .line 630
    .line 631
    move-result-wide v7

    .line 632
    invoke-static {v11, v12, v7, v8}, Ljava/lang/Math;->max(JJ)J

    .line 633
    .line 634
    .line 635
    move-result-wide v7

    .line 636
    iput-wide v7, v2, Lsn;->h:J

    .line 637
    .line 638
    iget-wide v9, v2, Lsn;->g:J

    .line 639
    .line 640
    cmp-long v3, v9, v16

    .line 641
    .line 642
    if-eqz v3, :cond_1a

    .line 643
    .line 644
    cmp-long v3, v7, v9

    .line 645
    .line 646
    if-lez v3, :cond_1a

    .line 647
    .line 648
    iput-wide v9, v2, Lsn;->h:J

    .line 649
    .line 650
    :cond_1a
    :goto_a
    iget-wide v7, v2, Lsn;->h:J

    .line 651
    .line 652
    sub-long/2addr v5, v7

    .line 653
    invoke-static {v5, v6}, Ljava/lang/Math;->abs(J)J

    .line 654
    .line 655
    .line 656
    move-result-wide v7

    .line 657
    iget-wide v9, v2, Lsn;->a:J

    .line 658
    .line 659
    cmp-long v3, v7, v9

    .line 660
    .line 661
    if-gez v3, :cond_1b

    .line 662
    .line 663
    iput v4, v2, Lsn;->k:F

    .line 664
    .line 665
    goto :goto_b

    .line 666
    :cond_1b
    long-to-float v3, v5

    .line 667
    mul-float v7, v1, v3

    .line 668
    .line 669
    add-float/2addr v7, v4

    .line 670
    iget v1, v2, Lsn;->j:F

    .line 671
    .line 672
    iget v3, v2, Lsn;->i:F

    .line 673
    .line 674
    invoke-static {v7, v1, v3}, Lb11;->g(FFF)F

    .line 675
    .line 676
    .line 677
    move-result v1

    .line 678
    iput v1, v2, Lsn;->k:F

    .line 679
    .line 680
    :goto_b
    iget v4, v2, Lsn;->k:F

    .line 681
    .line 682
    :goto_c
    iget-object v1, v0, Lyu;->u:Ldh;

    .line 683
    .line 684
    invoke-virtual {v1}, Ldh;->i()Lfk0;

    .line 685
    .line 686
    .line 687
    move-result-object v1

    .line 688
    iget v1, v1, Lfk0;->a:F

    .line 689
    .line 690
    cmpl-float v1, v1, v4

    .line 691
    .line 692
    if-eqz v1, :cond_1c

    .line 693
    .line 694
    iget-object v1, v0, Lyu;->P:Ldk0;

    .line 695
    .line 696
    iget-object v1, v1, Ldk0;->o:Lfk0;

    .line 697
    .line 698
    new-instance v2, Lfk0;

    .line 699
    .line 700
    iget v1, v1, Lfk0;->b:F

    .line 701
    .line 702
    invoke-direct {v2, v4, v1}, Lfk0;-><init>(FF)V

    .line 703
    .line 704
    .line 705
    iget-object v1, v0, Lyu;->o:Ltw0;

    .line 706
    .line 707
    const/16 v7, 0x10

    .line 708
    .line 709
    invoke-virtual {v1, v7}, Ltw0;->f(I)V

    .line 710
    .line 711
    .line 712
    iget-object v1, v0, Lyu;->u:Ldh;

    .line 713
    .line 714
    invoke-virtual {v1, v2}, Ldh;->l(Lfk0;)V

    .line 715
    .line 716
    .line 717
    iget-object v1, v0, Lyu;->P:Ldk0;

    .line 718
    .line 719
    iget-object v1, v1, Ldk0;->o:Lfk0;

    .line 720
    .line 721
    iget-object v2, v0, Lyu;->u:Ldh;

    .line 722
    .line 723
    invoke-virtual {v2}, Ldh;->i()Lfk0;

    .line 724
    .line 725
    .line 726
    move-result-object v2

    .line 727
    iget v2, v2, Lfk0;->a:F

    .line 728
    .line 729
    move v8, v13

    .line 730
    invoke-virtual {v0, v1, v2, v8, v8}, Lyu;->x(Lfk0;FZZ)V

    .line 731
    .line 732
    .line 733
    :cond_1c
    :goto_d
    return-void
.end method

.method public final F(I)V
    .locals 6

    .line 1
    iget-object v0, p0, Lyu;->Q:Lvu;

    .line 2
    .line 3
    iget-object v1, p0, Lyu;->P:Ldk0;

    .line 4
    .line 5
    iget-boolean v2, v0, Lvu;->b:Z

    .line 6
    .line 7
    iget-object v3, v0, Lvu;->e:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v3, Ldk0;

    .line 10
    .line 11
    const/4 v4, 0x0

    .line 12
    const/4 v5, 0x1

    .line 13
    if-eq v3, v1, :cond_0

    .line 14
    .line 15
    move v3, v5

    .line 16
    goto :goto_0

    .line 17
    :cond_0
    move v3, v4

    .line 18
    :goto_0
    or-int/2addr v2, v3

    .line 19
    iput-boolean v2, v0, Lvu;->b:Z

    .line 20
    .line 21
    iput-object v1, v0, Lvu;->e:Ljava/lang/Object;

    .line 22
    .line 23
    if-eqz v2, :cond_3

    .line 24
    .line 25
    iget-object v0, v1, Ldk0;->a:Lzx0;

    .line 26
    .line 27
    invoke-virtual {v0}, Lzx0;->p()Z

    .line 28
    .line 29
    .line 30
    move-result v0

    .line 31
    if-nez v0, :cond_2

    .line 32
    .line 33
    iget-object v0, p0, Lyu;->P:Ldk0;

    .line 34
    .line 35
    iget-object v1, v0, Ldk0;->a:Lzx0;

    .line 36
    .line 37
    iget-object v0, v0, Ldk0;->b:Lmd0;

    .line 38
    .line 39
    iget-object v0, v0, Lmd0;->a:Ljava/lang/Object;

    .line 40
    .line 41
    invoke-virtual {v1, v0}, Lzx0;->b(Ljava/lang/Object;)I

    .line 42
    .line 43
    .line 44
    move-result v0

    .line 45
    const/4 v1, -0x1

    .line 46
    if-eq v0, v1, :cond_1

    .line 47
    .line 48
    move v4, v5

    .line 49
    :cond_1
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 50
    .line 51
    iget-object v1, p0, Lyu;->P:Ldk0;

    .line 52
    .line 53
    iget-object v2, v1, Ldk0;->b:Lmd0;

    .line 54
    .line 55
    iget-object v2, v2, Lmd0;->a:Ljava/lang/Object;

    .line 56
    .line 57
    iget-object v1, v1, Ldk0;->a:Lzx0;

    .line 58
    .line 59
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 60
    .line 61
    .line 62
    move-result-object v1

    .line 63
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v1

    .line 67
    iget-object v3, p0, Lyu;->P:Ldk0;

    .line 68
    .line 69
    iget-object v3, v3, Ldk0;->a:Lzx0;

    .line 70
    .line 71
    invoke-virtual {v3}, Lzx0;->o()I

    .line 72
    .line 73
    .line 74
    move-result v3

    .line 75
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 76
    .line 77
    .line 78
    move-result-object v3

    .line 79
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 80
    .line 81
    .line 82
    move-result-object p1

    .line 83
    filled-new-array {v2, v1, v3, p1}, [Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object p1

    .line 87
    const-string v1, "periodUid %s not found in timeline %s with size %d triggered by msg %d"

    .line 88
    .line 89
    invoke-static {v0, v1, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object p1

    .line 93
    invoke-static {p1, v4}, Lza2;->o(Ljava/lang/String;Z)V

    .line 94
    .line 95
    .line 96
    :cond_2
    iget-object p1, p0, Lyu;->Q:Lvu;

    .line 97
    .line 98
    iget-object v0, p0, Lyu;->x:Lgu;

    .line 99
    .line 100
    iget-object v0, v0, Lgu;->c:Lqu;

    .line 101
    .line 102
    iget-object v1, v0, Lqu;->j:Ltw0;

    .line 103
    .line 104
    new-instance v2, Ll7;

    .line 105
    .line 106
    const/16 v3, 0x9

    .line 107
    .line 108
    invoke-direct {v2, v3, v0, p1}, Ll7;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 109
    .line 110
    .line 111
    invoke-virtual {v1, v2}, Ltw0;->d(Ljava/lang/Runnable;)V

    .line 112
    .line 113
    .line 114
    new-instance p1, Lvu;

    .line 115
    .line 116
    iget-object v0, p0, Lyu;->P:Ldk0;

    .line 117
    .line 118
    invoke-direct {p1, v0}, Lvu;-><init>(Ldk0;)V

    .line 119
    .line 120
    .line 121
    iput-object p1, p0, Lyu;->Q:Lvu;

    .line 122
    .line 123
    :cond_3
    return-void
.end method

.method public final F0(Lzx0;Lmd0;Lzx0;Lmd0;JZ)V
    .locals 8

    .line 1
    invoke-virtual {p0, p1, p2}, Lyu;->w0(Lzx0;Lmd0;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    iget-object v1, p2, Lmd0;->a:Ljava/lang/Object;

    .line 6
    .line 7
    if-nez v0, :cond_1

    .line 8
    .line 9
    invoke-virtual {p2}, Lmd0;->c()Z

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    if-eqz p1, :cond_0

    .line 14
    .line 15
    sget-object p1, Lfk0;->d:Lfk0;

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_0
    iget-object p1, p0, Lyu;->P:Ldk0;

    .line 19
    .line 20
    iget-object p1, p1, Ldk0;->o:Lfk0;

    .line 21
    .line 22
    :goto_0
    iget-object p2, p0, Lyu;->u:Ldh;

    .line 23
    .line 24
    invoke-virtual {p2}, Ldh;->i()Lfk0;

    .line 25
    .line 26
    .line 27
    move-result-object p3

    .line 28
    invoke-virtual {p3, p1}, Lfk0;->equals(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    move-result p3

    .line 32
    if-nez p3, :cond_7

    .line 33
    .line 34
    iget-object p3, p0, Lyu;->o:Ltw0;

    .line 35
    .line 36
    const/16 p4, 0x10

    .line 37
    .line 38
    invoke-virtual {p3, p4}, Ltw0;->f(I)V

    .line 39
    .line 40
    .line 41
    invoke-virtual {p2, p1}, Ldh;->l(Lfk0;)V

    .line 42
    .line 43
    .line 44
    iget-object p2, p0, Lyu;->P:Ldk0;

    .line 45
    .line 46
    iget-object p2, p2, Ldk0;->o:Lfk0;

    .line 47
    .line 48
    iget p1, p1, Lfk0;->a:F

    .line 49
    .line 50
    const/4 p3, 0x0

    .line 51
    invoke-virtual {p0, p2, p1, p3, p3}, Lyu;->x(Lfk0;FZZ)V

    .line 52
    .line 53
    .line 54
    return-void

    .line 55
    :cond_1
    iget-object p2, p0, Lyu;->s:Lxx0;

    .line 56
    .line 57
    invoke-virtual {p1, v1, p2}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    iget v0, v0, Lxx0;->c:I

    .line 62
    .line 63
    iget-object v2, p0, Lyu;->r:Lyx0;

    .line 64
    .line 65
    invoke-virtual {p1, v0, v2}, Lzx0;->n(ILyx0;)V

    .line 66
    .line 67
    .line 68
    iget-object v0, v2, Lyx0;->i:Lvc0;

    .line 69
    .line 70
    iget-object v3, p0, Lyu;->A:Lsn;

    .line 71
    .line 72
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 73
    .line 74
    .line 75
    iget-wide v4, v0, Lvc0;->a:J

    .line 76
    .line 77
    invoke-static {v4, v5}, Lb11;->I(J)J

    .line 78
    .line 79
    .line 80
    move-result-wide v4

    .line 81
    iput-wide v4, v3, Lsn;->c:J

    .line 82
    .line 83
    iget-wide v4, v0, Lvc0;->b:J

    .line 84
    .line 85
    invoke-static {v4, v5}, Lb11;->I(J)J

    .line 86
    .line 87
    .line 88
    move-result-wide v4

    .line 89
    iput-wide v4, v3, Lsn;->f:J

    .line 90
    .line 91
    iget-wide v4, v0, Lvc0;->c:J

    .line 92
    .line 93
    invoke-static {v4, v5}, Lb11;->I(J)J

    .line 94
    .line 95
    .line 96
    move-result-wide v4

    .line 97
    iput-wide v4, v3, Lsn;->g:J

    .line 98
    .line 99
    iget v4, v0, Lvc0;->d:F

    .line 100
    .line 101
    const v5, -0x800001

    .line 102
    .line 103
    .line 104
    cmpl-float v6, v4, v5

    .line 105
    .line 106
    if-eqz v6, :cond_2

    .line 107
    .line 108
    goto :goto_1

    .line 109
    :cond_2
    const v4, 0x3f7851ec    # 0.97f

    .line 110
    .line 111
    .line 112
    :goto_1
    iput v4, v3, Lsn;->j:F

    .line 113
    .line 114
    iget v0, v0, Lvc0;->e:F

    .line 115
    .line 116
    cmpl-float v5, v0, v5

    .line 117
    .line 118
    if-eqz v5, :cond_3

    .line 119
    .line 120
    goto :goto_2

    .line 121
    :cond_3
    const v0, 0x3f83d70a    # 1.03f

    .line 122
    .line 123
    .line 124
    :goto_2
    iput v0, v3, Lsn;->i:F

    .line 125
    .line 126
    const/high16 v5, 0x3f800000    # 1.0f

    .line 127
    .line 128
    cmpl-float v4, v4, v5

    .line 129
    .line 130
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    if-nez v4, :cond_4

    .line 136
    .line 137
    cmpl-float v0, v0, v5

    .line 138
    .line 139
    if-nez v0, :cond_4

    .line 140
    .line 141
    iput-wide v6, v3, Lsn;->c:J

    .line 142
    .line 143
    :cond_4
    invoke-virtual {v3}, Lsn;->a()V

    .line 144
    .line 145
    .line 146
    cmp-long v0, p5, v6

    .line 147
    .line 148
    if-eqz v0, :cond_5

    .line 149
    .line 150
    invoke-virtual {p0, p1, v1, p5, p6}, Lyu;->m(Lzx0;Ljava/lang/Object;J)J

    .line 151
    .line 152
    .line 153
    move-result-wide p0

    .line 154
    iput-wide p0, v3, Lsn;->d:J

    .line 155
    .line 156
    invoke-virtual {v3}, Lsn;->a()V

    .line 157
    .line 158
    .line 159
    return-void

    .line 160
    :cond_5
    iget-object p0, v2, Lyx0;->a:Ljava/lang/Object;

    .line 161
    .line 162
    invoke-virtual {p3}, Lzx0;->p()Z

    .line 163
    .line 164
    .line 165
    move-result p1

    .line 166
    if-nez p1, :cond_6

    .line 167
    .line 168
    iget-object p1, p4, Lmd0;->a:Ljava/lang/Object;

    .line 169
    .line 170
    invoke-virtual {p3, p1, p2}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 171
    .line 172
    .line 173
    move-result-object p1

    .line 174
    iget p1, p1, Lxx0;->c:I

    .line 175
    .line 176
    const-wide/16 p4, 0x0

    .line 177
    .line 178
    invoke-virtual {p3, p1, v2, p4, p5}, Lzx0;->m(ILyx0;J)Lyx0;

    .line 179
    .line 180
    .line 181
    move-result-object p1

    .line 182
    iget-object p1, p1, Lyx0;->a:Ljava/lang/Object;

    .line 183
    .line 184
    goto :goto_3

    .line 185
    :cond_6
    const/4 p1, 0x0

    .line 186
    :goto_3
    invoke-static {p1, p0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 187
    .line 188
    .line 189
    move-result p0

    .line 190
    if-eqz p0, :cond_8

    .line 191
    .line 192
    if-eqz p7, :cond_7

    .line 193
    .line 194
    goto :goto_4

    .line 195
    :cond_7
    return-void

    .line 196
    :cond_8
    :goto_4
    iput-wide v6, v3, Lsn;->d:J

    .line 197
    .line 198
    invoke-virtual {v3}, Lsn;->a()V

    .line 199
    .line 200
    .line 201
    return-void
.end method

.method public final G(I)V
    .locals 10

    .line 1
    iget-object v0, p0, Lyu;->c:[Luo0;

    .line 2
    .line 3
    aget-object v1, v0, p1

    .line 4
    .line 5
    :try_start_0
    iget-object v0, p0, Lyu;->y:Lld0;

    .line 6
    .line 7
    iget-object v0, v0, Lld0;->i:Ljd0;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    invoke-virtual {v1, v0}, Luo0;->d(Ljd0;)Lqo0;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 17
    .line 18
    .line 19
    check-cast v0, Lxc;

    .line 20
    .line 21
    iget-object v0, v0, Lxc;->q:Loq0;

    .line 22
    .line 23
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 24
    .line 25
    .line 26
    invoke-interface {v0}, Loq0;->g()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 27
    .line 28
    .line 29
    return-void

    .line 30
    :catch_0
    move-exception v0

    .line 31
    goto :goto_0

    .line 32
    :catch_1
    move-exception v0

    .line 33
    :goto_0
    invoke-virtual {v1}, Luo0;->e()I

    .line 34
    .line 35
    .line 36
    move-result v1

    .line 37
    const/4 v2, 0x3

    .line 38
    if-eq v1, v2, :cond_1

    .line 39
    .line 40
    const/4 v2, 0x5

    .line 41
    if-ne v1, v2, :cond_0

    .line 42
    .line 43
    goto :goto_1

    .line 44
    :cond_0
    throw v0

    .line 45
    :cond_1
    :goto_1
    iget-object v1, p0, Lyu;->y:Lld0;

    .line 46
    .line 47
    iget-object v1, v1, Lld0;->i:Ljd0;

    .line 48
    .line 49
    iget-object v1, v1, Ljd0;->o:Lgz0;

    .line 50
    .line 51
    iget-object v2, v1, Lgz0;->k:Ljava/lang/Object;

    .line 52
    .line 53
    check-cast v2, [Lzc;

    .line 54
    .line 55
    aget-object v2, v2, p1

    .line 56
    .line 57
    iget-object v3, v2, Lzc;->d:[Llw;

    .line 58
    .line 59
    invoke-virtual {v2}, Lzc;->e()I

    .line 60
    .line 61
    .line 62
    move-result v2

    .line 63
    aget-object v2, v3, v2

    .line 64
    .line 65
    invoke-static {v2}, Llw;->c(Llw;)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v2

    .line 69
    const-string v3, "Disabling track due to error: "

    .line 70
    .line 71
    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object v2

    .line 75
    const-string v3, "ExoPlayerImplInternal"

    .line 76
    .line 77
    invoke-static {v3, v2, v0}, Lou1;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 78
    .line 79
    .line 80
    new-instance v5, Lgz0;

    .line 81
    .line 82
    iget-object v0, v1, Lgz0;->j:Ljava/lang/Object;

    .line 83
    .line 84
    check-cast v0, [Lto0;

    .line 85
    .line 86
    invoke-virtual {v0}, [Lto0;->clone()Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    move-result-object v0

    .line 90
    check-cast v0, [Lto0;

    .line 91
    .line 92
    iget-object v2, v1, Lgz0;->k:Ljava/lang/Object;

    .line 93
    .line 94
    check-cast v2, [Lzc;

    .line 95
    .line 96
    invoke-virtual {v2}, [Lzc;->clone()Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object v2

    .line 100
    check-cast v2, [Lzc;

    .line 101
    .line 102
    iget-object v3, v1, Lgz0;->l:Ljava/lang/Object;

    .line 103
    .line 104
    check-cast v3, Liz0;

    .line 105
    .line 106
    iget-object v1, v1, Lgz0;->m:Ljava/lang/Object;

    .line 107
    .line 108
    invoke-direct {v5, v0, v2, v3, v1}, Lgz0;-><init>([Lto0;[Lzc;Liz0;Ljava/lang/Object;)V

    .line 109
    .line 110
    .line 111
    iget-object v0, v5, Lgz0;->j:Ljava/lang/Object;

    .line 112
    .line 113
    check-cast v0, [Lto0;

    .line 114
    .line 115
    const/4 v1, 0x0

    .line 116
    aput-object v1, v0, p1

    .line 117
    .line 118
    iget-object v0, v5, Lgz0;->k:Ljava/lang/Object;

    .line 119
    .line 120
    check-cast v0, [Lzc;

    .line 121
    .line 122
    aput-object v1, v0, p1

    .line 123
    .line 124
    invoke-virtual {p0, p1}, Lyu;->h(I)V

    .line 125
    .line 126
    .line 127
    iget-object p1, p0, Lyu;->y:Lld0;

    .line 128
    .line 129
    iget-object v4, p1, Lld0;->i:Ljd0;

    .line 130
    .line 131
    iget-object p0, p0, Lyu;->P:Ldk0;

    .line 132
    .line 133
    iget-wide v6, p0, Ldk0;->s:J

    .line 134
    .line 135
    iget-object p0, v4, Ljd0;->j:[Lxc;

    .line 136
    .line 137
    array-length p0, p0

    .line 138
    new-array v9, p0, [Z

    .line 139
    .line 140
    const/4 v8, 0x0

    .line 141
    invoke-virtual/range {v4 .. v9}, Ljd0;->a(Lgz0;JZ[Z)J

    .line 142
    .line 143
    .line 144
    return-void
.end method

.method public final G0(ZZ)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lyu;->U:Z

    .line 2
    .line 3
    if-eqz p1, :cond_0

    .line 4
    .line 5
    if-nez p2, :cond_0

    .line 6
    .line 7
    iget-object p1, p0, Lyu;->w:Lrw0;

    .line 8
    .line 9
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 13
    .line 14
    .line 15
    move-result-wide p1

    .line 16
    goto :goto_0

    .line 17
    :cond_0
    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    :goto_0
    iput-wide p1, p0, Lyu;->V:J

    .line 23
    .line 24
    return-void
.end method

.method public final H(IZ)V
    .locals 2

    .line 1
    iget-object v0, p0, Lyu;->k:[Z

    .line 2
    .line 3
    aget-boolean v1, v0, p1

    .line 4
    .line 5
    if-eq v1, p2, :cond_0

    .line 6
    .line 7
    aput-boolean p2, v0, p1

    .line 8
    .line 9
    new-instance v0, Li9;

    .line 10
    .line 11
    invoke-direct {v0, p0, p1, p2}, Li9;-><init>(Lyu;IZ)V

    .line 12
    .line 13
    .line 14
    iget-object p0, p0, Lyu;->F:Ltw0;

    .line 15
    .line 16
    invoke-virtual {p0, v0}, Ltw0;->d(Ljava/lang/Runnable;)V

    .line 17
    .line 18
    .line 19
    :cond_0
    return-void
.end method

.method public final I()V
    .locals 2

    .line 1
    iget-object v0, p0, Lyu;->z:Lae0;

    .line 2
    .line 3
    invoke-virtual {v0}, Lae0;->b()Lzx0;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const/4 v1, 0x1

    .line 8
    invoke-virtual {p0, v0, v1}, Lyu;->v(Lzx0;Z)V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final J()V
    .locals 1

    .line 1
    iget-object p0, p0, Lyu;->Q:Lvu;

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    invoke-virtual {p0, v0}, Lvu;->c(I)V

    .line 5
    .line 6
    .line 7
    const/4 p0, 0x0

    .line 8
    throw p0
.end method

.method public final K()V
    .locals 10

    .line 1
    iget-object v0, p0, Lyu;->Q:Lvu;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, v1}, Lvu;->c(I)V

    .line 5
    .line 6
    .line 7
    const/4 v0, 0x0

    .line 8
    invoke-virtual {p0, v0, v0, v0, v1}, Lyu;->P(ZZZZ)V

    .line 9
    .line 10
    .line 11
    iget-object v2, p0, Lyu;->n:Lun;

    .line 12
    .line 13
    iget-object v3, v2, Lun;->p:Ljava/util/concurrent/ConcurrentHashMap;

    .line 14
    .line 15
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 16
    .line 17
    .line 18
    move-result-object v4

    .line 19
    invoke-virtual {v4}, Ljava/lang/Thread;->getId()J

    .line 20
    .line 21
    .line 22
    move-result-wide v4

    .line 23
    iget-wide v6, v2, Lun;->q:J

    .line 24
    .line 25
    const-wide/16 v8, -0x1

    .line 26
    .line 27
    cmp-long v8, v6, v8

    .line 28
    .line 29
    if-eqz v8, :cond_1

    .line 30
    .line 31
    cmp-long v6, v6, v4

    .line 32
    .line 33
    if-nez v6, :cond_0

    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_0
    move v6, v0

    .line 37
    goto :goto_1

    .line 38
    :cond_1
    :goto_0
    move v6, v1

    .line 39
    :goto_1
    const-string v7, "Players that share the same LoadControl must share the same playback thread. See ExoPlayer.Builder.setPlaybackLooper(Looper)."

    .line 40
    .line 41
    invoke-static {v7, v6}, Lza2;->o(Ljava/lang/String;Z)V

    .line 42
    .line 43
    .line 44
    iput-wide v4, v2, Lun;->q:J

    .line 45
    .line 46
    iget-object v4, p0, Lyu;->C:Lsk0;

    .line 47
    .line 48
    invoke-virtual {v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object v5

    .line 52
    check-cast v5, Ltn;

    .line 53
    .line 54
    if-nez v5, :cond_2

    .line 55
    .line 56
    new-instance v5, Ltn;

    .line 57
    .line 58
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 59
    .line 60
    .line 61
    iput v1, v5, Ltn;->a:I

    .line 62
    .line 63
    invoke-virtual {v3, v4, v5}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    goto :goto_2

    .line 67
    :cond_2
    iget v6, v5, Ltn;->a:I

    .line 68
    .line 69
    add-int/2addr v6, v1

    .line 70
    iput v6, v5, Ltn;->a:I

    .line 71
    .line 72
    :goto_2
    invoke-virtual {v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    move-result-object v3

    .line 76
    check-cast v3, Ltn;

    .line 77
    .line 78
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 79
    .line 80
    .line 81
    iget-object v5, v2, Lun;->o:Lz40;

    .line 82
    .line 83
    iget-object v4, v4, Lsk0;->a:Ljava/lang/String;

    .line 84
    .line 85
    invoke-virtual {v5, v4}, Lz40;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    .line 87
    .line 88
    move-result-object v4

    .line 89
    check-cast v4, Ljava/lang/Integer;

    .line 90
    .line 91
    const/4 v5, -0x1

    .line 92
    if-eqz v4, :cond_3

    .line 93
    .line 94
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 95
    .line 96
    .line 97
    move-result v6

    .line 98
    if-eq v6, v5, :cond_3

    .line 99
    .line 100
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 101
    .line 102
    .line 103
    move-result v2

    .line 104
    goto :goto_3

    .line 105
    :cond_3
    iget v2, v2, Lun;->l:I

    .line 106
    .line 107
    :goto_3
    if-eq v2, v5, :cond_4

    .line 108
    .line 109
    goto :goto_4

    .line 110
    :cond_4
    const/high16 v2, 0xc80000

    .line 111
    .line 112
    :goto_4
    iput v2, v3, Ltn;->c:I

    .line 113
    .line 114
    iput-boolean v0, v3, Ltn;->b:Z

    .line 115
    .line 116
    iget-object v2, p0, Lyu;->P:Ldk0;

    .line 117
    .line 118
    iget-object v2, v2, Ldk0;->a:Lzx0;

    .line 119
    .line 120
    invoke-virtual {v2}, Lzx0;->p()Z

    .line 121
    .line 122
    .line 123
    move-result v2

    .line 124
    const/4 v3, 0x2

    .line 125
    if-eqz v2, :cond_5

    .line 126
    .line 127
    const/4 v2, 0x4

    .line 128
    goto :goto_5

    .line 129
    :cond_5
    move v2, v3

    .line 130
    :goto_5
    invoke-virtual {p0, v2}, Lyu;->r0(I)V

    .line 131
    .line 132
    .line 133
    iget-object v2, p0, Lyu;->P:Ldk0;

    .line 134
    .line 135
    iget-boolean v4, v2, Ldk0;->l:Z

    .line 136
    .line 137
    iget v5, v2, Ldk0;->n:I

    .line 138
    .line 139
    iget v6, v2, Ldk0;->m:I

    .line 140
    .line 141
    iget-object v7, p0, Lyu;->H:Lm8;

    .line 142
    .line 143
    iget v2, v2, Ldk0;->e:I

    .line 144
    .line 145
    invoke-virtual {v7, v2, v4}, Lm8;->c(IZ)I

    .line 146
    .line 147
    .line 148
    move-result v2

    .line 149
    invoke-virtual {p0, v2, v5, v6, v4}, Lyu;->D0(IIIZ)V

    .line 150
    .line 151
    .line 152
    iget-object v2, p0, Lyu;->z:Lae0;

    .line 153
    .line 154
    iget-object v4, v2, Lae0;->c:Ljava/util/ArrayList;

    .line 155
    .line 156
    iget-boolean v5, v2, Lae0;->l:Z

    .line 157
    .line 158
    xor-int/2addr v5, v1

    .line 159
    invoke-static {v5}, Lza2;->p(Z)V

    .line 160
    .line 161
    .line 162
    :goto_6
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 163
    .line 164
    .line 165
    move-result v5

    .line 166
    if-ge v0, v5, :cond_6

    .line 167
    .line 168
    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 169
    .line 170
    .line 171
    move-result-object v5

    .line 172
    check-cast v5, Lzd0;

    .line 173
    .line 174
    invoke-virtual {v2, v5}, Lae0;->e(Lzd0;)V

    .line 175
    .line 176
    .line 177
    iget-object v6, v2, Lae0;->h:Ljava/util/HashSet;

    .line 178
    .line 179
    invoke-virtual {v6, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 180
    .line 181
    .line 182
    add-int/lit8 v0, v0, 0x1

    .line 183
    .line 184
    goto :goto_6

    .line 185
    :cond_6
    iput-boolean v1, v2, Lae0;->l:Z

    .line 186
    .line 187
    iget-object p0, p0, Lyu;->o:Ltw0;

    .line 188
    .line 189
    invoke-virtual {p0, v3}, Ltw0;->g(I)V

    .line 190
    .line 191
    .line 192
    return-void
.end method

.method public final L(Lxi;)V
    .locals 7

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x1

    .line 3
    :try_start_0
    invoke-virtual {p0, v1, v0, v1, v0}, Lyu;->P(ZZZZ)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Lyu;->M()V

    .line 7
    .line 8
    .line 9
    iget-object v2, p0, Lyu;->n:Lun;

    .line 10
    .line 11
    iget-object v3, p0, Lyu;->C:Lsk0;

    .line 12
    .line 13
    iget-object v4, v2, Lun;->p:Ljava/util/concurrent/ConcurrentHashMap;

    .line 14
    .line 15
    invoke-virtual {v4, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v5

    .line 19
    check-cast v5, Ltn;

    .line 20
    .line 21
    if-eqz v5, :cond_0

    .line 22
    .line 23
    iget v6, v5, Ltn;->a:I

    .line 24
    .line 25
    sub-int/2addr v6, v1

    .line 26
    iput v6, v5, Ltn;->a:I

    .line 27
    .line 28
    if-nez v6, :cond_0

    .line 29
    .line 30
    invoke-virtual {v4, v3}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    invoke-virtual {v2}, Lun;->c()V

    .line 34
    .line 35
    .line 36
    :cond_0
    iget-object v3, v2, Lun;->p:Ljava/util/concurrent/ConcurrentHashMap;

    .line 37
    .line 38
    invoke-virtual {v3}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    .line 39
    .line 40
    .line 41
    move-result v3

    .line 42
    if-eqz v3, :cond_1

    .line 43
    .line 44
    const-wide/16 v3, -0x1

    .line 45
    .line 46
    iput-wide v3, v2, Lun;->q:J

    .line 47
    .line 48
    :cond_1
    iget-object v2, p0, Lyu;->H:Lm8;

    .line 49
    .line 50
    const/4 v3, 0x0

    .line 51
    iput-object v3, v2, Lm8;->c:Lyu;

    .line 52
    .line 53
    invoke-virtual {v2}, Lm8;->a()V

    .line 54
    .line 55
    .line 56
    invoke-virtual {v2, v0}, Lm8;->b(I)V

    .line 57
    .line 58
    .line 59
    iget-object v0, p0, Lyu;->l:Lto;

    .line 60
    .line 61
    iget-object v2, v0, Lto;->h:Ljava/lang/Thread;

    .line 62
    .line 63
    if-eqz v2, :cond_2

    .line 64
    .line 65
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 66
    .line 67
    .line 68
    move-result-object v2

    .line 69
    iget-object v4, v0, Lto;->h:Ljava/lang/Thread;

    .line 70
    .line 71
    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 72
    .line 73
    .line 74
    move-result v2

    .line 75
    const-string v4, "DefaultTrackSelector is accessed on the wrong thread."

    .line 76
    .line 77
    invoke-static {v4, v2}, Lza2;->o(Ljava/lang/String;Z)V

    .line 78
    .line 79
    .line 80
    :cond_2
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 81
    .line 82
    const/16 v4, 0x20

    .line 83
    .line 84
    if-lt v2, v4, :cond_3

    .line 85
    .line 86
    iget-object v2, v0, Lto;->i:Lot0;

    .line 87
    .line 88
    if-eqz v2, :cond_3

    .line 89
    .line 90
    invoke-virtual {v2}, Lot0;->e()V

    .line 91
    .line 92
    .line 93
    iput-object v3, v0, Lto;->i:Lot0;

    .line 94
    .line 95
    :cond_3
    iput-object v3, v0, Lto;->a:Lyu;

    .line 96
    .line 97
    iput-object v3, v0, Lto;->b:Lic;

    .line 98
    .line 99
    invoke-virtual {p0, v1}, Lyu;->r0(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 100
    .line 101
    .line 102
    iget-object v0, p0, Lyu;->o:Ltw0;

    .line 103
    .line 104
    invoke-virtual {v0}, Ltw0;->e()V

    .line 105
    .line 106
    .line 107
    iget-object p0, p0, Lyu;->p:Lek0;

    .line 108
    .line 109
    invoke-virtual {p0}, Lek0;->b()V

    .line 110
    .line 111
    .line 112
    invoke-virtual {p1}, Lxi;->c()V

    .line 113
    .line 114
    .line 115
    return-void

    .line 116
    :catchall_0
    move-exception v0

    .line 117
    iget-object v1, p0, Lyu;->o:Ltw0;

    .line 118
    .line 119
    invoke-virtual {v1}, Ltw0;->e()V

    .line 120
    .line 121
    .line 122
    iget-object p0, p0, Lyu;->p:Lek0;

    .line 123
    .line 124
    invoke-virtual {p0}, Lek0;->b()V

    .line 125
    .line 126
    .line 127
    invoke-virtual {p1}, Lxi;->c()V

    .line 128
    .line 129
    .line 130
    throw v0
.end method

.method public final M()V
    .locals 6

    .line 1
    const/4 v0, 0x0

    .line 2
    move v1, v0

    .line 3
    :goto_0
    iget-object v2, p0, Lyu;->c:[Luo0;

    .line 4
    .line 5
    array-length v2, v2

    .line 6
    if-ge v1, v2, :cond_3

    .line 7
    .line 8
    iget-object v2, p0, Lyu;->j:[Lxc;

    .line 9
    .line 10
    aget-object v2, v2, v1

    .line 11
    .line 12
    iget-object v3, v2, Lxc;->c:Ljava/lang/Object;

    .line 13
    .line 14
    monitor-enter v3

    .line 15
    const/4 v4, 0x0

    .line 16
    :try_start_0
    iput-object v4, v2, Lxc;->A:Lto;

    .line 17
    .line 18
    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 19
    iget-object v2, p0, Lyu;->c:[Luo0;

    .line 20
    .line 21
    aget-object v2, v2, v1

    .line 22
    .line 23
    iget-object v3, v2, Luo0;->a:Lqo0;

    .line 24
    .line 25
    check-cast v3, Lxc;

    .line 26
    .line 27
    iget v4, v3, Lxc;->p:I

    .line 28
    .line 29
    const/4 v5, 0x1

    .line 30
    if-nez v4, :cond_0

    .line 31
    .line 32
    move v4, v5

    .line 33
    goto :goto_1

    .line 34
    :cond_0
    move v4, v0

    .line 35
    :goto_1
    invoke-static {v4}, Lza2;->p(Z)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v3}, Lxc;->u()V

    .line 39
    .line 40
    .line 41
    iput-boolean v0, v2, Luo0;->e:Z

    .line 42
    .line 43
    iget-object v3, v2, Luo0;->c:Lqo0;

    .line 44
    .line 45
    if-eqz v3, :cond_2

    .line 46
    .line 47
    check-cast v3, Lxc;

    .line 48
    .line 49
    iget v4, v3, Lxc;->p:I

    .line 50
    .line 51
    if-nez v4, :cond_1

    .line 52
    .line 53
    goto :goto_2

    .line 54
    :cond_1
    move v5, v0

    .line 55
    :goto_2
    invoke-static {v5}, Lza2;->p(Z)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {v3}, Lxc;->u()V

    .line 59
    .line 60
    .line 61
    iput-boolean v0, v2, Luo0;->f:Z

    .line 62
    .line 63
    :cond_2
    add-int/lit8 v1, v1, 0x1

    .line 64
    .line 65
    goto :goto_0

    .line 66
    :catchall_0
    move-exception p0

    .line 67
    :try_start_1
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 68
    throw p0

    .line 69
    :cond_3
    return-void
.end method

.method public final N(IILrs0;)V
    .locals 4

    .line 1
    iget-object v0, p0, Lyu;->Q:Lvu;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, v1}, Lvu;->c(I)V

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Lyu;->z:Lae0;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    const/4 v2, 0x0

    .line 13
    if-ltz p1, :cond_0

    .line 14
    .line 15
    if-gt p1, p2, :cond_0

    .line 16
    .line 17
    iget-object v3, v0, Lae0;->c:Ljava/util/ArrayList;

    .line 18
    .line 19
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 20
    .line 21
    .line 22
    move-result v3

    .line 23
    if-gt p2, v3, :cond_0

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    move v1, v2

    .line 27
    :goto_0
    invoke-static {v1}, Lza2;->f(Z)V

    .line 28
    .line 29
    .line 30
    iput-object p3, v0, Lae0;->k:Lrs0;

    .line 31
    .line 32
    invoke-virtual {v0, p1, p2}, Lae0;->f(II)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0}, Lae0;->b()Lzx0;

    .line 36
    .line 37
    .line 38
    move-result-object p1

    .line 39
    invoke-virtual {p0, p1, v2}, Lyu;->v(Lzx0;Z)V

    .line 40
    .line 41
    .line 42
    return-void
.end method

.method public final O()V
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lyu;->u:Ldh;

    .line 4
    .line 5
    invoke-virtual {v1}, Ldh;->i()Lfk0;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    iget v1, v1, Lfk0;->a:F

    .line 10
    .line 11
    iget-object v2, v0, Lyu;->y:Lld0;

    .line 12
    .line 13
    iget-object v3, v2, Lld0;->i:Ljd0;

    .line 14
    .line 15
    invoke-virtual {v2}, Lld0;->f()Ljd0;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    const/4 v10, 0x1

    .line 20
    const/4 v4, 0x0

    .line 21
    move-object v11, v3

    .line 22
    move v3, v10

    .line 23
    :goto_0
    if-eqz v11, :cond_14

    .line 24
    .line 25
    iget-boolean v5, v11, Ljd0;->e:Z

    .line 26
    .line 27
    if-nez v5, :cond_0

    .line 28
    .line 29
    goto/16 :goto_c

    .line 30
    .line 31
    :cond_0
    iget-object v5, v0, Lyu;->P:Ldk0;

    .line 32
    .line 33
    iget-object v5, v5, Ldk0;->a:Lzx0;

    .line 34
    .line 35
    invoke-virtual {v11, v1, v5}, Ljd0;->j(FLzx0;)Lgz0;

    .line 36
    .line 37
    .line 38
    move-result-object v12

    .line 39
    iget-object v5, v0, Lyu;->y:Lld0;

    .line 40
    .line 41
    iget-object v5, v5, Lld0;->i:Ljd0;

    .line 42
    .line 43
    if-ne v11, v5, :cond_1

    .line 44
    .line 45
    move-object v14, v12

    .line 46
    goto :goto_1

    .line 47
    :cond_1
    move-object v14, v4

    .line 48
    :goto_1
    iget-object v4, v11, Ljd0;->o:Lgz0;

    .line 49
    .line 50
    iget-object v5, v12, Lgz0;->k:Ljava/lang/Object;

    .line 51
    .line 52
    check-cast v5, [Lzc;

    .line 53
    .line 54
    const/4 v6, 0x0

    .line 55
    if-eqz v4, :cond_6

    .line 56
    .line 57
    iget-object v7, v4, Lgz0;->k:Ljava/lang/Object;

    .line 58
    .line 59
    check-cast v7, [Lzc;

    .line 60
    .line 61
    array-length v7, v7

    .line 62
    array-length v8, v5

    .line 63
    if-eq v7, v8, :cond_2

    .line 64
    .line 65
    goto :goto_3

    .line 66
    :cond_2
    move v7, v6

    .line 67
    :goto_2
    array-length v8, v5

    .line 68
    if-ge v7, v8, :cond_4

    .line 69
    .line 70
    invoke-virtual {v12, v4, v7}, Lgz0;->e(Lgz0;I)Z

    .line 71
    .line 72
    .line 73
    move-result v8

    .line 74
    if-nez v8, :cond_3

    .line 75
    .line 76
    goto :goto_3

    .line 77
    :cond_3
    add-int/lit8 v7, v7, 0x1

    .line 78
    .line 79
    goto :goto_2

    .line 80
    :cond_4
    if-ne v11, v2, :cond_5

    .line 81
    .line 82
    move v3, v6

    .line 83
    :cond_5
    iget-object v11, v11, Ljd0;->m:Ljd0;

    .line 84
    .line 85
    move-object v4, v14

    .line 86
    goto :goto_0

    .line 87
    :cond_6
    :goto_3
    iget-object v1, v0, Lyu;->y:Lld0;

    .line 88
    .line 89
    const/4 v2, 0x4

    .line 90
    if-eqz v3, :cond_11

    .line 91
    .line 92
    iget-object v13, v1, Lld0;->i:Ljd0;

    .line 93
    .line 94
    invoke-virtual {v1, v13}, Lld0;->t(Ljd0;)I

    .line 95
    .line 96
    .line 97
    move-result v1

    .line 98
    and-int/2addr v1, v10

    .line 99
    if-eqz v1, :cond_7

    .line 100
    .line 101
    move/from16 v17, v10

    .line 102
    .line 103
    goto :goto_4

    .line 104
    :cond_7
    move/from16 v17, v6

    .line 105
    .line 106
    :goto_4
    iget-object v1, v0, Lyu;->c:[Luo0;

    .line 107
    .line 108
    array-length v1, v1

    .line 109
    new-array v1, v1, [Z

    .line 110
    .line 111
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 112
    .line 113
    .line 114
    iget-object v3, v0, Lyu;->P:Ldk0;

    .line 115
    .line 116
    iget-wide v3, v3, Ldk0;->s:J

    .line 117
    .line 118
    move-object/from16 v18, v1

    .line 119
    .line 120
    move-wide v15, v3

    .line 121
    invoke-virtual/range {v13 .. v18}, Ljd0;->a(Lgz0;JZ[Z)J

    .line 122
    .line 123
    .line 124
    move-result-wide v3

    .line 125
    iget-object v1, v0, Lyu;->P:Ldk0;

    .line 126
    .line 127
    iget v5, v1, Ldk0;->e:I

    .line 128
    .line 129
    if-eq v5, v2, :cond_8

    .line 130
    .line 131
    iget-wide v7, v1, Ldk0;->s:J

    .line 132
    .line 133
    cmp-long v1, v3, v7

    .line 134
    .line 135
    if-eqz v1, :cond_8

    .line 136
    .line 137
    move v8, v10

    .line 138
    goto :goto_5

    .line 139
    :cond_8
    move v8, v6

    .line 140
    :goto_5
    iget-object v1, v0, Lyu;->P:Ldk0;

    .line 141
    .line 142
    iget-object v5, v1, Ldk0;->b:Lmd0;

    .line 143
    .line 144
    move v9, v2

    .line 145
    move-wide v2, v3

    .line 146
    move-object v7, v5

    .line 147
    iget-wide v4, v1, Ldk0;->c:J

    .line 148
    .line 149
    iget-wide v11, v1, Ldk0;->d:J

    .line 150
    .line 151
    move v1, v9

    .line 152
    const/4 v9, 0x5

    .line 153
    move v15, v1

    .line 154
    move v14, v6

    .line 155
    move-object v1, v7

    .line 156
    move-wide v6, v11

    .line 157
    invoke-virtual/range {v0 .. v9}, Lyu;->y(Lmd0;JJJZI)Ldk0;

    .line 158
    .line 159
    .line 160
    move-result-object v1

    .line 161
    iput-object v1, v0, Lyu;->P:Ldk0;

    .line 162
    .line 163
    if-eqz v8, :cond_9

    .line 164
    .line 165
    invoke-virtual {v0, v2, v3, v10}, Lyu;->R(JZ)V

    .line 166
    .line 167
    .line 168
    :cond_9
    invoke-virtual {v0}, Lyu;->g()V

    .line 169
    .line 170
    .line 171
    iget-object v1, v0, Lyu;->c:[Luo0;

    .line 172
    .line 173
    array-length v1, v1

    .line 174
    new-array v1, v1, [Z

    .line 175
    .line 176
    move v6, v14

    .line 177
    :goto_6
    iget-object v2, v0, Lyu;->c:[Luo0;

    .line 178
    .line 179
    array-length v3, v2

    .line 180
    if-ge v6, v3, :cond_f

    .line 181
    .line 182
    aget-object v2, v2, v6

    .line 183
    .line 184
    invoke-virtual {v2}, Luo0;->c()I

    .line 185
    .line 186
    .line 187
    move-result v2

    .line 188
    iget-object v3, v0, Lyu;->c:[Luo0;

    .line 189
    .line 190
    aget-object v3, v3, v6

    .line 191
    .line 192
    invoke-virtual {v3}, Luo0;->k()Z

    .line 193
    .line 194
    .line 195
    move-result v3

    .line 196
    aput-boolean v3, v1, v6

    .line 197
    .line 198
    iget-object v3, v0, Lyu;->c:[Luo0;

    .line 199
    .line 200
    aget-object v3, v3, v6

    .line 201
    .line 202
    iget-object v4, v13, Ljd0;->c:[Loq0;

    .line 203
    .line 204
    aget-object v4, v4, v6

    .line 205
    .line 206
    iget-object v5, v0, Lyu;->u:Ldh;

    .line 207
    .line 208
    iget-wide v7, v0, Lyu;->e0:J

    .line 209
    .line 210
    aget-boolean v9, v18, v6

    .line 211
    .line 212
    iget-object v11, v3, Luo0;->a:Lqo0;

    .line 213
    .line 214
    invoke-static {v11}, Luo0;->l(Lqo0;)Z

    .line 215
    .line 216
    .line 217
    move-result v12

    .line 218
    if-eqz v12, :cond_b

    .line 219
    .line 220
    move-object v12, v11

    .line 221
    check-cast v12, Lxc;

    .line 222
    .line 223
    iget-object v12, v12, Lxc;->q:Loq0;

    .line 224
    .line 225
    if-eq v4, v12, :cond_a

    .line 226
    .line 227
    invoke-virtual {v3, v11, v5}, Luo0;->a(Lqo0;Ldh;)V

    .line 228
    .line 229
    .line 230
    goto :goto_7

    .line 231
    :cond_a
    if-eqz v9, :cond_b

    .line 232
    .line 233
    check-cast v11, Lxc;

    .line 234
    .line 235
    invoke-virtual {v11, v7, v8, v14, v10}, Lxc;->C(JZZ)V

    .line 236
    .line 237
    .line 238
    :cond_b
    :goto_7
    iget-object v11, v3, Luo0;->c:Lqo0;

    .line 239
    .line 240
    if-eqz v11, :cond_d

    .line 241
    .line 242
    invoke-static {v11}, Luo0;->l(Lqo0;)Z

    .line 243
    .line 244
    .line 245
    move-result v12

    .line 246
    if-eqz v12, :cond_d

    .line 247
    .line 248
    move-object v12, v11

    .line 249
    check-cast v12, Lxc;

    .line 250
    .line 251
    iget-object v15, v12, Lxc;->q:Loq0;

    .line 252
    .line 253
    if-eq v4, v15, :cond_c

    .line 254
    .line 255
    invoke-virtual {v3, v11, v5}, Luo0;->a(Lqo0;Ldh;)V

    .line 256
    .line 257
    .line 258
    goto :goto_8

    .line 259
    :cond_c
    if-eqz v9, :cond_d

    .line 260
    .line 261
    invoke-virtual {v12, v7, v8, v14, v10}, Lxc;->C(JZZ)V

    .line 262
    .line 263
    .line 264
    :cond_d
    :goto_8
    iget-object v3, v0, Lyu;->c:[Luo0;

    .line 265
    .line 266
    aget-object v3, v3, v6

    .line 267
    .line 268
    invoke-virtual {v3}, Luo0;->c()I

    .line 269
    .line 270
    .line 271
    move-result v3

    .line 272
    sub-int v3, v2, v3

    .line 273
    .line 274
    if-lez v3, :cond_e

    .line 275
    .line 276
    invoke-virtual {v0, v6, v14}, Lyu;->H(IZ)V

    .line 277
    .line 278
    .line 279
    :cond_e
    iget v3, v0, Lyu;->c0:I

    .line 280
    .line 281
    iget-object v4, v0, Lyu;->c:[Luo0;

    .line 282
    .line 283
    aget-object v4, v4, v6

    .line 284
    .line 285
    invoke-virtual {v4}, Luo0;->c()I

    .line 286
    .line 287
    .line 288
    move-result v4

    .line 289
    sub-int/2addr v2, v4

    .line 290
    sub-int/2addr v3, v2

    .line 291
    iput v3, v0, Lyu;->c0:I

    .line 292
    .line 293
    add-int/lit8 v6, v6, 0x1

    .line 294
    .line 295
    const/4 v15, 0x4

    .line 296
    goto :goto_6

    .line 297
    :cond_f
    iget-wide v2, v0, Lyu;->e0:J

    .line 298
    .line 299
    invoke-virtual {v0, v1, v2, v3}, Lyu;->l([ZJ)V

    .line 300
    .line 301
    .line 302
    invoke-virtual {v0, v13}, Lyu;->b0(Ljd0;)V

    .line 303
    .line 304
    .line 305
    :cond_10
    const/4 v1, 0x4

    .line 306
    goto :goto_b

    .line 307
    :cond_11
    move v14, v6

    .line 308
    invoke-virtual {v1, v11}, Lld0;->t(Ljd0;)I

    .line 309
    .line 310
    .line 311
    iget-boolean v1, v11, Ljd0;->e:Z

    .line 312
    .line 313
    if-eqz v1, :cond_10

    .line 314
    .line 315
    iget-object v1, v11, Ljd0;->g:Lkd0;

    .line 316
    .line 317
    iget-wide v1, v1, Lkd0;->b:J

    .line 318
    .line 319
    iget-wide v3, v0, Lyu;->e0:J

    .line 320
    .line 321
    iget-wide v5, v11, Ljd0;->p:J

    .line 322
    .line 323
    sub-long/2addr v3, v5

    .line 324
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    .line 325
    .line 326
    .line 327
    move-result-wide v1

    .line 328
    iget-boolean v3, v0, Lyu;->G:Z

    .line 329
    .line 330
    if-eqz v3, :cond_13

    .line 331
    .line 332
    move v6, v14

    .line 333
    :goto_9
    iget-object v3, v0, Lyu;->c:[Luo0;

    .line 334
    .line 335
    array-length v3, v3

    .line 336
    if-ge v6, v3, :cond_13

    .line 337
    .line 338
    iget-object v3, v0, Lyu;->y:Lld0;

    .line 339
    .line 340
    iget-object v3, v3, Lld0;->k:[Ljd0;

    .line 341
    .line 342
    aget-object v3, v3, v6

    .line 343
    .line 344
    invoke-static {v3, v11}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 345
    .line 346
    .line 347
    move-result v3

    .line 348
    if-eqz v3, :cond_12

    .line 349
    .line 350
    iget-object v3, v0, Lyu;->c:[Luo0;

    .line 351
    .line 352
    aget-object v3, v3, v6

    .line 353
    .line 354
    invoke-virtual {v3, v11}, Luo0;->i(Ljd0;)Z

    .line 355
    .line 356
    .line 357
    move-result v3

    .line 358
    if-eqz v3, :cond_12

    .line 359
    .line 360
    invoke-virtual {v0}, Lyu;->g()V

    .line 361
    .line 362
    .line 363
    goto :goto_a

    .line 364
    :cond_12
    add-int/lit8 v6, v6, 0x1

    .line 365
    .line 366
    goto :goto_9

    .line 367
    :cond_13
    :goto_a
    iget-object v3, v11, Ljd0;->j:[Lxc;

    .line 368
    .line 369
    array-length v3, v3

    .line 370
    new-array v3, v3, [Z

    .line 371
    .line 372
    const/4 v15, 0x0

    .line 373
    move-wide v13, v1

    .line 374
    move-object/from16 v16, v3

    .line 375
    .line 376
    const/4 v1, 0x4

    .line 377
    invoke-virtual/range {v11 .. v16}, Ljd0;->a(Lgz0;JZ[Z)J

    .line 378
    .line 379
    .line 380
    :goto_b
    invoke-virtual {v0, v10}, Lyu;->u(Z)V

    .line 381
    .line 382
    .line 383
    iget-object v2, v0, Lyu;->P:Ldk0;

    .line 384
    .line 385
    iget v2, v2, Ldk0;->e:I

    .line 386
    .line 387
    if-eq v2, v1, :cond_14

    .line 388
    .line 389
    invoke-virtual {v0}, Lyu;->D()V

    .line 390
    .line 391
    .line 392
    invoke-virtual {v0}, Lyu;->E0()V

    .line 393
    .line 394
    .line 395
    iget-object v0, v0, Lyu;->o:Ltw0;

    .line 396
    .line 397
    const/4 v1, 0x2

    .line 398
    invoke-virtual {v0, v1}, Ltw0;->g(I)V

    .line 399
    .line 400
    .line 401
    :cond_14
    :goto_c
    return-void
.end method

.method public final P(ZZZZ)V
    .locals 35

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    const-string v2, "ExoPlayerImplInternal"

    .line 4
    .line 5
    iget-object v0, v1, Lyu;->o:Ltw0;

    .line 6
    .line 7
    const/4 v3, 0x2

    .line 8
    invoke-virtual {v0, v3}, Ltw0;->f(I)V

    .line 9
    .line 10
    .line 11
    const/4 v3, 0x0

    .line 12
    iput-boolean v3, v1, Lyu;->M:Z

    .line 13
    .line 14
    iget-object v0, v1, Lyu;->N:Lxu;

    .line 15
    .line 16
    const/4 v4, 0x0

    .line 17
    const/4 v5, 0x1

    .line 18
    if-eqz v0, :cond_0

    .line 19
    .line 20
    iget-object v0, v1, Lyu;->Q:Lvu;

    .line 21
    .line 22
    invoke-virtual {v0, v5}, Lvu;->c(I)V

    .line 23
    .line 24
    .line 25
    iput-object v4, v1, Lyu;->N:Lxu;

    .line 26
    .line 27
    :cond_0
    iput-object v4, v1, Lyu;->i0:Lzt;

    .line 28
    .line 29
    invoke-virtual {v1, v3, v5}, Lyu;->G0(ZZ)V

    .line 30
    .line 31
    .line 32
    iget-object v0, v1, Lyu;->u:Ldh;

    .line 33
    .line 34
    iput-boolean v3, v0, Ldh;->j:Z

    .line 35
    .line 36
    iget-object v0, v0, Ldh;->k:Ljava/lang/Object;

    .line 37
    .line 38
    check-cast v0, Leu0;

    .line 39
    .line 40
    iget-boolean v6, v0, Leu0;->j:Z

    .line 41
    .line 42
    if-eqz v6, :cond_1

    .line 43
    .line 44
    invoke-virtual {v0}, Leu0;->m()J

    .line 45
    .line 46
    .line 47
    move-result-wide v6

    .line 48
    invoke-virtual {v0, v6, v7}, Leu0;->a(J)V

    .line 49
    .line 50
    .line 51
    iput-boolean v3, v0, Leu0;->j:Z

    .line 52
    .line 53
    :cond_1
    const-wide v6, 0xe8d4a51000L

    .line 54
    .line 55
    .line 56
    .line 57
    .line 58
    iput-wide v6, v1, Lyu;->e0:J

    .line 59
    .line 60
    move v0, v3

    .line 61
    :goto_0
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    .line 62
    .line 63
    .line 64
    .line 65
    .line 66
    :try_start_0
    iget-object v8, v1, Lyu;->c:[Luo0;

    .line 67
    .line 68
    array-length v8, v8

    .line 69
    if-ge v0, v8, :cond_2

    .line 70
    .line 71
    invoke-virtual {v1, v0}, Lyu;->h(I)V

    .line 72
    .line 73
    .line 74
    add-int/lit8 v0, v0, 0x1

    .line 75
    .line 76
    goto :goto_0

    .line 77
    :catch_0
    move-exception v0

    .line 78
    goto :goto_1

    .line 79
    :catch_1
    move-exception v0

    .line 80
    goto :goto_1

    .line 81
    :cond_2
    iput-wide v6, v1, Lyu;->l0:J
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lzt; {:try_start_0 .. :try_end_0} :catch_0

    .line 82
    .line 83
    goto :goto_2

    .line 84
    :goto_1
    const-string v8, "Disable failed."

    .line 85
    .line 86
    invoke-static {v2, v8, v0}, Lou1;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 87
    .line 88
    .line 89
    :goto_2
    if-eqz p1, :cond_3

    .line 90
    .line 91
    iget-object v8, v1, Lyu;->c:[Luo0;

    .line 92
    .line 93
    array-length v9, v8

    .line 94
    move v10, v3

    .line 95
    :goto_3
    if-ge v10, v9, :cond_3

    .line 96
    .line 97
    aget-object v0, v8, v10

    .line 98
    .line 99
    :try_start_1
    invoke-virtual {v0}, Luo0;->o()V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_2

    .line 100
    .line 101
    .line 102
    goto :goto_4

    .line 103
    :catch_2
    move-exception v0

    .line 104
    const-string v11, "Reset failed."

    .line 105
    .line 106
    invoke-static {v2, v11, v0}, Lou1;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 107
    .line 108
    .line 109
    :goto_4
    add-int/lit8 v10, v10, 0x1

    .line 110
    .line 111
    goto :goto_3

    .line 112
    :cond_3
    iput v3, v1, Lyu;->c0:I

    .line 113
    .line 114
    iget-object v0, v1, Lyu;->P:Ldk0;

    .line 115
    .line 116
    iget-object v2, v0, Ldk0;->b:Lmd0;

    .line 117
    .line 118
    iget-wide v8, v0, Ldk0;->s:J

    .line 119
    .line 120
    iget-object v0, v1, Lyu;->P:Ldk0;

    .line 121
    .line 122
    iget-object v0, v0, Ldk0;->b:Lmd0;

    .line 123
    .line 124
    invoke-virtual {v0}, Lmd0;->c()Z

    .line 125
    .line 126
    .line 127
    move-result v0

    .line 128
    if-nez v0, :cond_5

    .line 129
    .line 130
    iget-object v0, v1, Lyu;->P:Ldk0;

    .line 131
    .line 132
    iget-object v10, v1, Lyu;->s:Lxx0;

    .line 133
    .line 134
    iget-object v11, v0, Ldk0;->b:Lmd0;

    .line 135
    .line 136
    iget-object v0, v0, Ldk0;->a:Lzx0;

    .line 137
    .line 138
    invoke-virtual {v0}, Lzx0;->p()Z

    .line 139
    .line 140
    .line 141
    move-result v12

    .line 142
    if-nez v12, :cond_5

    .line 143
    .line 144
    iget-object v11, v11, Lmd0;->a:Ljava/lang/Object;

    .line 145
    .line 146
    invoke-virtual {v0, v11, v10}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 147
    .line 148
    .line 149
    move-result-object v0

    .line 150
    iget-boolean v0, v0, Lxx0;->f:Z

    .line 151
    .line 152
    if-eqz v0, :cond_4

    .line 153
    .line 154
    goto :goto_5

    .line 155
    :cond_4
    iget-object v0, v1, Lyu;->P:Ldk0;

    .line 156
    .line 157
    iget-wide v10, v0, Ldk0;->s:J

    .line 158
    .line 159
    goto :goto_6

    .line 160
    :cond_5
    :goto_5
    iget-object v0, v1, Lyu;->P:Ldk0;

    .line 161
    .line 162
    iget-wide v10, v0, Ldk0;->c:J

    .line 163
    .line 164
    :goto_6
    if-eqz p2, :cond_7

    .line 165
    .line 166
    iput-object v4, v1, Lyu;->d0:Lxu;

    .line 167
    .line 168
    iget-object v0, v1, Lyu;->P:Ldk0;

    .line 169
    .line 170
    iget-object v0, v0, Ldk0;->a:Lzx0;

    .line 171
    .line 172
    invoke-virtual {v1, v0}, Lyu;->n(Lzx0;)Landroid/util/Pair;

    .line 173
    .line 174
    .line 175
    move-result-object v0

    .line 176
    iget-object v2, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 177
    .line 178
    check-cast v2, Lmd0;

    .line 179
    .line 180
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 181
    .line 182
    check-cast v0, Ljava/lang/Long;

    .line 183
    .line 184
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    .line 185
    .line 186
    .line 187
    move-result-wide v8

    .line 188
    iget-object v0, v1, Lyu;->P:Ldk0;

    .line 189
    .line 190
    iget-object v0, v0, Ldk0;->b:Lmd0;

    .line 191
    .line 192
    invoke-virtual {v2, v0}, Lmd0;->equals(Ljava/lang/Object;)Z

    .line 193
    .line 194
    .line 195
    move-result v0

    .line 196
    if-nez v0, :cond_6

    .line 197
    .line 198
    :goto_7
    move-wide v11, v8

    .line 199
    move-wide v9, v6

    .line 200
    goto :goto_8

    .line 201
    :cond_6
    move v5, v3

    .line 202
    goto :goto_7

    .line 203
    :cond_7
    move-wide/from16 v33, v10

    .line 204
    .line 205
    move-wide v11, v8

    .line 206
    move-wide/from16 v9, v33

    .line 207
    .line 208
    move v5, v3

    .line 209
    :goto_8
    iget-object v0, v1, Lyu;->y:Lld0;

    .line 210
    .line 211
    invoke-virtual {v0}, Lld0;->b()V

    .line 212
    .line 213
    .line 214
    iput-boolean v3, v1, Lyu;->W:Z

    .line 215
    .line 216
    iget-object v0, v1, Lyu;->P:Ldk0;

    .line 217
    .line 218
    iget-object v0, v0, Ldk0;->a:Lzx0;

    .line 219
    .line 220
    if-eqz p3, :cond_a

    .line 221
    .line 222
    instance-of v6, v0, Lwk0;

    .line 223
    .line 224
    if-eqz v6, :cond_a

    .line 225
    .line 226
    check-cast v0, Lwk0;

    .line 227
    .line 228
    iget-object v6, v1, Lyu;->z:Lae0;

    .line 229
    .line 230
    iget-object v6, v6, Lae0;->k:Lrs0;

    .line 231
    .line 232
    iget-object v7, v0, Lwk0;->h:[Lzx0;

    .line 233
    .line 234
    array-length v8, v7

    .line 235
    new-array v8, v8, [Lzx0;

    .line 236
    .line 237
    move v13, v3

    .line 238
    :goto_9
    array-length v14, v7

    .line 239
    if-ge v13, v14, :cond_8

    .line 240
    .line 241
    new-instance v14, Lvk0;

    .line 242
    .line 243
    aget-object v15, v7, v13

    .line 244
    .line 245
    invoke-direct {v14, v15}, Lvk0;-><init>(Lzx0;)V

    .line 246
    .line 247
    .line 248
    aput-object v14, v8, v13

    .line 249
    .line 250
    add-int/lit8 v13, v13, 0x1

    .line 251
    .line 252
    goto :goto_9

    .line 253
    :cond_8
    new-instance v7, Lwk0;

    .line 254
    .line 255
    iget-object v0, v0, Lwk0;->i:[Ljava/lang/Object;

    .line 256
    .line 257
    invoke-direct {v7, v8, v0, v6}, Lwk0;-><init>([Lzx0;[Ljava/lang/Object;Lrs0;)V

    .line 258
    .line 259
    .line 260
    iget v0, v2, Lmd0;->b:I

    .line 261
    .line 262
    const/4 v6, -0x1

    .line 263
    if-eq v0, v6, :cond_9

    .line 264
    .line 265
    iget-object v0, v2, Lmd0;->a:Ljava/lang/Object;

    .line 266
    .line 267
    iget-object v6, v1, Lyu;->s:Lxx0;

    .line 268
    .line 269
    invoke-virtual {v7, v0, v6}, Lwk0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 270
    .line 271
    .line 272
    iget-object v0, v1, Lyu;->s:Lxx0;

    .line 273
    .line 274
    iget v0, v0, Lxx0;->c:I

    .line 275
    .line 276
    iget-object v6, v1, Lyu;->r:Lyx0;

    .line 277
    .line 278
    const-wide/16 v13, 0x0

    .line 279
    .line 280
    invoke-virtual {v7, v0, v6, v13, v14}, Lwk0;->m(ILyx0;J)Lyx0;

    .line 281
    .line 282
    .line 283
    invoke-virtual {v6}, Lyx0;->a()Z

    .line 284
    .line 285
    .line 286
    move-result v0

    .line 287
    if-eqz v0, :cond_9

    .line 288
    .line 289
    new-instance v0, Lmd0;

    .line 290
    .line 291
    iget-object v6, v2, Lmd0;->a:Ljava/lang/Object;

    .line 292
    .line 293
    iget-wide v13, v2, Lmd0;->d:J

    .line 294
    .line 295
    invoke-direct {v0, v6, v13, v14}, Lmd0;-><init>(Ljava/lang/Object;J)V

    .line 296
    .line 297
    .line 298
    move-object v8, v0

    .line 299
    goto :goto_b

    .line 300
    :cond_9
    :goto_a
    move-object v8, v2

    .line 301
    goto :goto_b

    .line 302
    :cond_a
    move-object v7, v0

    .line 303
    goto :goto_a

    .line 304
    :goto_b
    new-instance v6, Ldk0;

    .line 305
    .line 306
    iget-object v0, v1, Lyu;->P:Ldk0;

    .line 307
    .line 308
    iget v13, v0, Ldk0;->e:I

    .line 309
    .line 310
    if-eqz p4, :cond_b

    .line 311
    .line 312
    move-object v14, v4

    .line 313
    goto :goto_c

    .line 314
    :cond_b
    iget-object v2, v0, Ldk0;->f:Lzt;

    .line 315
    .line 316
    move-object v14, v2

    .line 317
    :goto_c
    if-eqz v5, :cond_c

    .line 318
    .line 319
    sget-object v2, Lzy0;->d:Lzy0;

    .line 320
    .line 321
    :goto_d
    move-object/from16 v16, v2

    .line 322
    .line 323
    goto :goto_e

    .line 324
    :cond_c
    iget-object v2, v0, Ldk0;->h:Lzy0;

    .line 325
    .line 326
    goto :goto_d

    .line 327
    :goto_e
    if-eqz v5, :cond_d

    .line 328
    .line 329
    iget-object v2, v1, Lyu;->m:Lgz0;

    .line 330
    .line 331
    :goto_f
    move-object/from16 v17, v2

    .line 332
    .line 333
    goto :goto_10

    .line 334
    :cond_d
    iget-object v2, v0, Ldk0;->i:Lgz0;

    .line 335
    .line 336
    goto :goto_f

    .line 337
    :goto_10
    if-eqz v5, :cond_e

    .line 338
    .line 339
    sget-object v2, Lv40;->j:Ls40;

    .line 340
    .line 341
    sget-object v2, Lzn0;->m:Lzn0;

    .line 342
    .line 343
    :goto_11
    move-object/from16 v18, v2

    .line 344
    .line 345
    goto :goto_12

    .line 346
    :cond_e
    iget-object v2, v0, Ldk0;->j:Ljava/util/List;

    .line 347
    .line 348
    goto :goto_11

    .line 349
    :goto_12
    iget-boolean v2, v0, Ldk0;->l:Z

    .line 350
    .line 351
    iget v5, v0, Ldk0;->m:I

    .line 352
    .line 353
    iget v15, v0, Ldk0;->n:I

    .line 354
    .line 355
    iget-object v0, v0, Ldk0;->o:Lfk0;

    .line 356
    .line 357
    const-wide/16 v30, 0x0

    .line 358
    .line 359
    const/16 v32, 0x0

    .line 360
    .line 361
    move/from16 v22, v15

    .line 362
    .line 363
    const/4 v15, 0x0

    .line 364
    const-wide/16 v26, 0x0

    .line 365
    .line 366
    move-object/from16 v19, v8

    .line 367
    .line 368
    move-wide/from16 v24, v11

    .line 369
    .line 370
    move-wide/from16 v28, v11

    .line 371
    .line 372
    move-object/from16 v23, v0

    .line 373
    .line 374
    move/from16 v20, v2

    .line 375
    .line 376
    move/from16 v21, v5

    .line 377
    .line 378
    invoke-direct/range {v6 .. v32}, Ldk0;-><init>(Lzx0;Lmd0;JJILzt;ZLzy0;Lgz0;Ljava/util/List;Lmd0;ZIILfk0;JJJJZ)V

    .line 379
    .line 380
    .line 381
    iput-object v6, v1, Lyu;->P:Ldk0;

    .line 382
    .line 383
    if-eqz p3, :cond_12

    .line 384
    .line 385
    iget-object v0, v1, Lyu;->y:Lld0;

    .line 386
    .line 387
    iget-object v2, v0, Lld0;->q:Ljava/util/ArrayList;

    .line 388
    .line 389
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    .line 390
    .line 391
    .line 392
    move-result v2

    .line 393
    if-nez v2, :cond_10

    .line 394
    .line 395
    new-instance v2, Ljava/util/ArrayList;

    .line 396
    .line 397
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 398
    .line 399
    .line 400
    move v5, v3

    .line 401
    :goto_13
    iget-object v6, v0, Lld0;->q:Ljava/util/ArrayList;

    .line 402
    .line 403
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 404
    .line 405
    .line 406
    move-result v6

    .line 407
    if-ge v5, v6, :cond_f

    .line 408
    .line 409
    iget-object v6, v0, Lld0;->q:Ljava/util/ArrayList;

    .line 410
    .line 411
    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 412
    .line 413
    .line 414
    move-result-object v6

    .line 415
    check-cast v6, Ljd0;

    .line 416
    .line 417
    invoke-virtual {v6}, Ljd0;->i()V

    .line 418
    .line 419
    .line 420
    add-int/lit8 v5, v5, 0x1

    .line 421
    .line 422
    goto :goto_13

    .line 423
    :cond_f
    iput-object v2, v0, Lld0;->q:Ljava/util/ArrayList;

    .line 424
    .line 425
    iput-object v4, v0, Lld0;->m:Ljd0;

    .line 426
    .line 427
    invoke-virtual {v0}, Lld0;->q()V

    .line 428
    .line 429
    .line 430
    :cond_10
    iget-object v1, v1, Lyu;->z:Lae0;

    .line 431
    .line 432
    iget-object v2, v1, Lae0;->g:Ljava/util/HashMap;

    .line 433
    .line 434
    invoke-virtual {v2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 435
    .line 436
    .line 437
    move-result-object v0

    .line 438
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 439
    .line 440
    .line 441
    move-result-object v4

    .line 442
    :goto_14
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 443
    .line 444
    .line 445
    move-result v0

    .line 446
    if-eqz v0, :cond_11

    .line 447
    .line 448
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 449
    .line 450
    .line 451
    move-result-object v0

    .line 452
    move-object v5, v0

    .line 453
    check-cast v5, Lyd0;

    .line 454
    .line 455
    :try_start_2
    iget-object v0, v5, Lyd0;->a:Lvc;

    .line 456
    .line 457
    iget-object v6, v5, Lyd0;->b:Lpi;

    .line 458
    .line 459
    invoke-virtual {v0, v6}, Lvc;->n(Lpi;)V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_3

    .line 460
    .line 461
    .line 462
    goto :goto_15

    .line 463
    :catch_3
    move-exception v0

    .line 464
    const-string v6, "MediaSourceList"

    .line 465
    .line 466
    const-string v7, "Failed to release child source."

    .line 467
    .line 468
    invoke-static {v6, v7, v0}, Lou1;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 469
    .line 470
    .line 471
    :goto_15
    iget-object v0, v5, Lyd0;->a:Lvc;

    .line 472
    .line 473
    iget-object v6, v5, Lyd0;->c:Lxd0;

    .line 474
    .line 475
    invoke-virtual {v0, v6}, Lvc;->q(Lrd0;)V

    .line 476
    .line 477
    .line 478
    iget-object v0, v5, Lyd0;->a:Lvc;

    .line 479
    .line 480
    invoke-virtual {v0, v6}, Lvc;->p(Lkq;)V

    .line 481
    .line 482
    .line 483
    goto :goto_14

    .line 484
    :cond_11
    invoke-virtual {v2}, Ljava/util/HashMap;->clear()V

    .line 485
    .line 486
    .line 487
    iget-object v0, v1, Lae0;->h:Ljava/util/HashSet;

    .line 488
    .line 489
    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    .line 490
    .line 491
    .line 492
    iput-boolean v3, v1, Lae0;->l:Z

    .line 493
    .line 494
    :cond_12
    return-void
.end method

.method public final Q()V
    .locals 1

    .line 1
    iget-object v0, p0, Lyu;->y:Lld0;

    .line 2
    .line 3
    iget-object v0, v0, Lld0;->i:Ljd0;

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    iget-object v0, v0, Ljd0;->g:Lkd0;

    .line 8
    .line 9
    iget-boolean v0, v0, Lkd0;->h:Z

    .line 10
    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    iget-boolean v0, p0, Lyu;->S:Z

    .line 14
    .line 15
    if-eqz v0, :cond_0

    .line 16
    .line 17
    const/4 v0, 0x1

    .line 18
    goto :goto_0

    .line 19
    :cond_0
    const/4 v0, 0x0

    .line 20
    :goto_0
    iput-boolean v0, p0, Lyu;->T:Z

    .line 21
    .line 22
    return-void
.end method

.method public final R(JZ)V
    .locals 7

    .line 1
    iget-object v0, p0, Lyu;->y:Lld0;

    .line 2
    .line 3
    iget-object v1, v0, Lld0;->i:Ljd0;

    .line 4
    .line 5
    if-nez v1, :cond_0

    .line 6
    .line 7
    const-wide v2, 0xe8d4a51000L

    .line 8
    .line 9
    .line 10
    .line 11
    .line 12
    :goto_0
    add-long/2addr p1, v2

    .line 13
    goto :goto_1

    .line 14
    :cond_0
    iget-wide v2, v1, Ljd0;->p:J

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :goto_1
    iput-wide p1, p0, Lyu;->e0:J

    .line 18
    .line 19
    iget-object v2, p0, Lyu;->u:Ldh;

    .line 20
    .line 21
    iget-object v2, v2, Ldh;->k:Ljava/lang/Object;

    .line 22
    .line 23
    check-cast v2, Leu0;

    .line 24
    .line 25
    invoke-virtual {v2, p1, p2}, Leu0;->a(J)V

    .line 26
    .line 27
    .line 28
    iget-object p1, p0, Lyu;->c:[Luo0;

    .line 29
    .line 30
    array-length p2, p1

    .line 31
    const/4 v2, 0x0

    .line 32
    move v3, v2

    .line 33
    :goto_2
    if-ge v3, p2, :cond_2

    .line 34
    .line 35
    aget-object v4, p1, v3

    .line 36
    .line 37
    iget-wide v5, p0, Lyu;->e0:J

    .line 38
    .line 39
    invoke-virtual {v4, v1}, Luo0;->d(Ljd0;)Lqo0;

    .line 40
    .line 41
    .line 42
    move-result-object v4

    .line 43
    if-eqz v4, :cond_1

    .line 44
    .line 45
    check-cast v4, Lxc;

    .line 46
    .line 47
    invoke-virtual {v4, v5, v6, v2, p3}, Lxc;->C(JZZ)V

    .line 48
    .line 49
    .line 50
    :cond_1
    add-int/lit8 v3, v3, 0x1

    .line 51
    .line 52
    goto :goto_2

    .line 53
    :cond_2
    iget-object p0, v0, Lld0;->i:Ljd0;

    .line 54
    .line 55
    :goto_3
    if-eqz p0, :cond_4

    .line 56
    .line 57
    iget-object p1, p0, Ljd0;->o:Lgz0;

    .line 58
    .line 59
    iget-object p1, p1, Lgz0;->k:Ljava/lang/Object;

    .line 60
    .line 61
    check-cast p1, [Lzc;

    .line 62
    .line 63
    array-length p2, p1

    .line 64
    move p3, v2

    .line 65
    :goto_4
    if-ge p3, p2, :cond_3

    .line 66
    .line 67
    aget-object v0, p1, p3

    .line 68
    .line 69
    add-int/lit8 p3, p3, 0x1

    .line 70
    .line 71
    goto :goto_4

    .line 72
    :cond_3
    iget-object p0, p0, Ljd0;->m:Ljd0;

    .line 73
    .line 74
    goto :goto_3

    .line 75
    :cond_4
    return-void
.end method

.method public final S(Lzx0;Lzx0;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Lzx0;->p()Z

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    invoke-virtual {p2}, Lzx0;->p()Z

    .line 8
    .line 9
    .line 10
    move-result p1

    .line 11
    if-eqz p1, :cond_0

    .line 12
    .line 13
    return-void

    .line 14
    :cond_0
    iget-object p0, p0, Lyu;->v:Ljava/util/ArrayList;

    .line 15
    .line 16
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 17
    .line 18
    .line 19
    move-result p1

    .line 20
    add-int/lit8 p1, p1, -0x1

    .line 21
    .line 22
    if-gez p1, :cond_1

    .line 23
    .line 24
    invoke-static {p0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 25
    .line 26
    .line 27
    return-void

    .line 28
    :cond_1
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    invoke-static {p0}, Lyh;->q(Ljava/lang/Object;)V

    .line 33
    .line 34
    .line 35
    const/4 p0, 0x0

    .line 36
    throw p0
.end method

.method public final V(J)V
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-boolean v1, v0, Lyu;->D:Z

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    if-nez v1, :cond_1

    .line 7
    .line 8
    iget-boolean v1, v0, Lyu;->L:Z

    .line 9
    .line 10
    if-eqz v1, :cond_0

    .line 11
    .line 12
    iget-object v1, v0, Lyu;->K:Lir0;

    .line 13
    .line 14
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 15
    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_0
    move v1, v2

    .line 19
    goto :goto_1

    .line 20
    :cond_1
    :goto_0
    const/4 v1, 0x1

    .line 21
    :goto_1
    iget-object v3, v0, Lyu;->P:Ldk0;

    .line 22
    .line 23
    const-wide/16 v4, 0x3e8

    .line 24
    .line 25
    const/4 v6, 0x3

    .line 26
    sget-wide v7, Lyu;->o0:J

    .line 27
    .line 28
    if-eqz v1, :cond_7

    .line 29
    .line 30
    iget v1, v3, Ldk0;->e:I

    .line 31
    .line 32
    if-ne v1, v6, :cond_2

    .line 33
    .line 34
    goto :goto_2

    .line 35
    :cond_2
    move-wide v4, v7

    .line 36
    :goto_2
    iget-object v1, v0, Lyu;->c:[Luo0;

    .line 37
    .line 38
    array-length v3, v1

    .line 39
    :goto_3
    if-ge v2, v3, :cond_5

    .line 40
    .line 41
    aget-object v6, v1, v2

    .line 42
    .line 43
    iget-wide v9, v0, Lyu;->e0:J

    .line 44
    .line 45
    iget-wide v11, v0, Lyu;->f0:J

    .line 46
    .line 47
    iget-object v13, v6, Luo0;->c:Lqo0;

    .line 48
    .line 49
    iget-object v6, v6, Luo0;->a:Lqo0;

    .line 50
    .line 51
    invoke-static {v6}, Luo0;->l(Lqo0;)Z

    .line 52
    .line 53
    .line 54
    move-result v14

    .line 55
    if-eqz v14, :cond_3

    .line 56
    .line 57
    invoke-interface {v6, v9, v10, v11, v12}, Lqo0;->e(JJ)J

    .line 58
    .line 59
    .line 60
    move-result-wide v14

    .line 61
    goto :goto_4

    .line 62
    :cond_3
    const-wide v14, 0x7fffffffffffffffL

    .line 63
    .line 64
    .line 65
    .line 66
    .line 67
    :goto_4
    if-eqz v13, :cond_4

    .line 68
    .line 69
    invoke-static {v13}, Luo0;->l(Lqo0;)Z

    .line 70
    .line 71
    .line 72
    move-result v6

    .line 73
    if-eqz v6, :cond_4

    .line 74
    .line 75
    invoke-interface {v13, v9, v10, v11, v12}, Lqo0;->e(JJ)J

    .line 76
    .line 77
    .line 78
    move-result-wide v9

    .line 79
    invoke-static {v14, v15, v9, v10}, Ljava/lang/Math;->min(JJ)J

    .line 80
    .line 81
    .line 82
    move-result-wide v14

    .line 83
    :cond_4
    invoke-static {v14, v15}, Lb11;->T(J)J

    .line 84
    .line 85
    .line 86
    move-result-wide v9

    .line 87
    invoke-static {v4, v5, v9, v10}, Ljava/lang/Math;->min(JJ)J

    .line 88
    .line 89
    .line 90
    move-result-wide v4

    .line 91
    add-int/lit8 v2, v2, 0x1

    .line 92
    .line 93
    goto :goto_3

    .line 94
    :cond_5
    iget-object v1, v0, Lyu;->P:Ldk0;

    .line 95
    .line 96
    invoke-virtual {v1}, Ldk0;->l()Z

    .line 97
    .line 98
    .line 99
    move-result v1

    .line 100
    if-eqz v1, :cond_9

    .line 101
    .line 102
    iget-object v1, v0, Lyu;->y:Lld0;

    .line 103
    .line 104
    iget-object v1, v1, Lld0;->i:Ljd0;

    .line 105
    .line 106
    if-eqz v1, :cond_6

    .line 107
    .line 108
    iget-object v1, v1, Ljd0;->m:Ljd0;

    .line 109
    .line 110
    goto :goto_5

    .line 111
    :cond_6
    const/4 v1, 0x0

    .line 112
    :goto_5
    if-eqz v1, :cond_9

    .line 113
    .line 114
    iget-wide v2, v0, Lyu;->e0:J

    .line 115
    .line 116
    long-to-float v2, v2

    .line 117
    invoke-static {v4, v5}, Lb11;->I(J)J

    .line 118
    .line 119
    .line 120
    move-result-wide v9

    .line 121
    long-to-float v3, v9

    .line 122
    iget-object v6, v0, Lyu;->P:Ldk0;

    .line 123
    .line 124
    iget-object v6, v6, Ldk0;->o:Lfk0;

    .line 125
    .line 126
    iget v6, v6, Lfk0;->a:F

    .line 127
    .line 128
    mul-float/2addr v3, v6

    .line 129
    add-float/2addr v3, v2

    .line 130
    invoke-virtual {v1}, Ljd0;->e()J

    .line 131
    .line 132
    .line 133
    move-result-wide v1

    .line 134
    long-to-float v1, v1

    .line 135
    cmpl-float v1, v3, v1

    .line 136
    .line 137
    if-ltz v1, :cond_9

    .line 138
    .line 139
    invoke-static {v4, v5, v7, v8}, Ljava/lang/Math;->min(JJ)J

    .line 140
    .line 141
    .line 142
    move-result-wide v4

    .line 143
    goto :goto_6

    .line 144
    :cond_7
    iget v1, v3, Ldk0;->e:I

    .line 145
    .line 146
    if-ne v1, v6, :cond_8

    .line 147
    .line 148
    invoke-virtual {v0}, Lyu;->v0()Z

    .line 149
    .line 150
    .line 151
    move-result v1

    .line 152
    if-nez v1, :cond_8

    .line 153
    .line 154
    goto :goto_6

    .line 155
    :cond_8
    move-wide v4, v7

    .line 156
    :cond_9
    :goto_6
    add-long v1, p1, v4

    .line 157
    .line 158
    iget-object v0, v0, Lyu;->o:Ltw0;

    .line 159
    .line 160
    iget-object v0, v0, Ltw0;->a:Landroid/os/Handler;

    .line 161
    .line 162
    const/4 v3, 0x2

    .line 163
    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->sendEmptyMessageAtTime(IJ)Z

    .line 164
    .line 165
    .line 166
    return-void
.end method

.method public final W(Z)V
    .locals 11

    .line 1
    iget-object v0, p0, Lyu;->y:Lld0;

    .line 2
    .line 3
    iget-object v0, v0, Lld0;->i:Ljd0;

    .line 4
    .line 5
    iget-object v0, v0, Ljd0;->g:Lkd0;

    .line 6
    .line 7
    iget-object v2, v0, Lkd0;->a:Lmd0;

    .line 8
    .line 9
    iget-object v0, p0, Lyu;->P:Ldk0;

    .line 10
    .line 11
    iget-wide v3, v0, Ldk0;->s:J

    .line 12
    .line 13
    const/4 v5, 0x1

    .line 14
    const/4 v6, 0x0

    .line 15
    move-object v1, p0

    .line 16
    invoke-virtual/range {v1 .. v6}, Lyu;->Y(Lmd0;JZZ)J

    .line 17
    .line 18
    .line 19
    move-result-wide v3

    .line 20
    iget-object p0, v1, Lyu;->P:Ldk0;

    .line 21
    .line 22
    iget-wide v5, p0, Ldk0;->s:J

    .line 23
    .line 24
    cmp-long p0, v3, v5

    .line 25
    .line 26
    if-eqz p0, :cond_0

    .line 27
    .line 28
    iget-object p0, v1, Lyu;->P:Ldk0;

    .line 29
    .line 30
    iget-wide v5, p0, Ldk0;->c:J

    .line 31
    .line 32
    iget-wide v7, p0, Ldk0;->d:J

    .line 33
    .line 34
    const/4 v10, 0x5

    .line 35
    move v9, p1

    .line 36
    invoke-virtual/range {v1 .. v10}, Lyu;->y(Lmd0;JJJZI)Ldk0;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    iput-object p0, v1, Lyu;->P:Ldk0;

    .line 41
    .line 42
    :cond_0
    return-void
.end method

.method public final X(Lxu;)V
    .locals 22

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v3, p1

    .line 4
    .line 5
    iget-boolean v0, v1, Lyu;->M:Z

    .line 6
    .line 7
    const/4 v9, 0x1

    .line 8
    if-eqz v0, :cond_1

    .line 9
    .line 10
    iget-object v0, v1, Lyu;->N:Lxu;

    .line 11
    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    iget v0, v1, Lyu;->O:I

    .line 15
    .line 16
    add-int/2addr v0, v9

    .line 17
    iput v0, v1, Lyu;->O:I

    .line 18
    .line 19
    iget-object v0, v1, Lyu;->Q:Lvu;

    .line 20
    .line 21
    invoke-virtual {v0, v9}, Lvu;->c(I)V

    .line 22
    .line 23
    .line 24
    :cond_0
    iput-object v3, v1, Lyu;->N:Lxu;

    .line 25
    .line 26
    return-void

    .line 27
    :cond_1
    iget-object v0, v1, Lyu;->Q:Lvu;

    .line 28
    .line 29
    invoke-virtual {v0, v9}, Lvu;->c(I)V

    .line 30
    .line 31
    .line 32
    iget-object v0, v1, Lyu;->P:Ldk0;

    .line 33
    .line 34
    iget-object v2, v0, Ldk0;->a:Lzx0;

    .line 35
    .line 36
    iget v5, v1, Lyu;->X:I

    .line 37
    .line 38
    iget-boolean v6, v1, Lyu;->Y:Z

    .line 39
    .line 40
    iget-object v7, v1, Lyu;->r:Lyx0;

    .line 41
    .line 42
    iget-object v8, v1, Lyu;->s:Lxx0;

    .line 43
    .line 44
    const/4 v4, 0x1

    .line 45
    invoke-static/range {v2 .. v8}, Lyu;->T(Lzx0;Lxu;ZIZLyx0;Lxx0;)Landroid/util/Pair;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    const-wide/16 v4, 0x0

    .line 50
    .line 51
    const/4 v7, 0x0

    .line 52
    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    .line 53
    .line 54
    .line 55
    .line 56
    .line 57
    if-nez v0, :cond_2

    .line 58
    .line 59
    iget-object v2, v1, Lyu;->P:Ldk0;

    .line 60
    .line 61
    iget-object v2, v2, Ldk0;->a:Lzx0;

    .line 62
    .line 63
    invoke-virtual {v1, v2}, Lyu;->n(Lzx0;)Landroid/util/Pair;

    .line 64
    .line 65
    .line 66
    move-result-object v2

    .line 67
    iget-object v6, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 68
    .line 69
    check-cast v6, Lmd0;

    .line 70
    .line 71
    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 72
    .line 73
    check-cast v2, Ljava/lang/Long;

    .line 74
    .line 75
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    .line 76
    .line 77
    .line 78
    move-result-wide v12

    .line 79
    iget-object v2, v1, Lyu;->P:Ldk0;

    .line 80
    .line 81
    iget-object v2, v2, Ldk0;->a:Lzx0;

    .line 82
    .line 83
    invoke-virtual {v2}, Lzx0;->p()Z

    .line 84
    .line 85
    .line 86
    move-result v2

    .line 87
    xor-int/2addr v2, v9

    .line 88
    move-wide v14, v10

    .line 89
    goto/16 :goto_2

    .line 90
    .line 91
    :cond_2
    iget-object v2, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 92
    .line 93
    iget-object v6, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 94
    .line 95
    check-cast v6, Ljava/lang/Long;

    .line 96
    .line 97
    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    .line 98
    .line 99
    .line 100
    move-result-wide v18

    .line 101
    iget-wide v12, v3, Lxu;->c:J

    .line 102
    .line 103
    cmp-long v6, v12, v10

    .line 104
    .line 105
    if-nez v6, :cond_3

    .line 106
    .line 107
    move-wide v12, v10

    .line 108
    goto :goto_0

    .line 109
    :cond_3
    move-wide/from16 v12, v18

    .line 110
    .line 111
    :goto_0
    iget-object v14, v1, Lyu;->y:Lld0;

    .line 112
    .line 113
    iget-object v15, v1, Lyu;->P:Ldk0;

    .line 114
    .line 115
    iget-object v6, v15, Ldk0;->a:Lzx0;

    .line 116
    .line 117
    const/16 v20, 0x1

    .line 118
    .line 119
    const/16 v21, 0x0

    .line 120
    .line 121
    move-object/from16 v17, v2

    .line 122
    .line 123
    move-object/from16 v16, v6

    .line 124
    .line 125
    invoke-virtual/range {v14 .. v21}, Lld0;->v(Ldk0;Lzx0;Ljava/lang/Object;JZZ)Lmd0;

    .line 126
    .line 127
    .line 128
    move-result-object v6

    .line 129
    invoke-virtual {v6}, Lmd0;->c()Z

    .line 130
    .line 131
    .line 132
    move-result v2

    .line 133
    if-eqz v2, :cond_5

    .line 134
    .line 135
    iget-object v2, v1, Lyu;->P:Ldk0;

    .line 136
    .line 137
    iget-object v2, v2, Ldk0;->a:Lzx0;

    .line 138
    .line 139
    iget-object v8, v6, Lmd0;->a:Ljava/lang/Object;

    .line 140
    .line 141
    iget-object v14, v1, Lyu;->s:Lxx0;

    .line 142
    .line 143
    invoke-virtual {v2, v8, v14}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 144
    .line 145
    .line 146
    iget-object v2, v1, Lyu;->s:Lxx0;

    .line 147
    .line 148
    iget v8, v6, Lmd0;->b:I

    .line 149
    .line 150
    invoke-virtual {v2, v8}, Lxx0;->e(I)I

    .line 151
    .line 152
    .line 153
    move-result v2

    .line 154
    iget v8, v6, Lmd0;->c:I

    .line 155
    .line 156
    if-ne v2, v8, :cond_4

    .line 157
    .line 158
    iget-object v2, v1, Lyu;->s:Lxx0;

    .line 159
    .line 160
    iget-object v2, v2, Lxx0;->g:Lc3;

    .line 161
    .line 162
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 163
    .line 164
    .line 165
    :cond_4
    iget-object v2, v1, Lyu;->s:Lxx0;

    .line 166
    .line 167
    iget-object v2, v2, Lxx0;->g:Lc3;

    .line 168
    .line 169
    iget v8, v6, Lmd0;->b:I

    .line 170
    .line 171
    invoke-virtual {v2, v8}, Lc3;->a(I)La3;

    .line 172
    .line 173
    .line 174
    move-result-object v2

    .line 175
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 176
    .line 177
    .line 178
    invoke-static {v12, v13, v4, v5}, Ljava/lang/Math;->max(JJ)J

    .line 179
    .line 180
    .line 181
    move-result-wide v12

    .line 182
    move v2, v9

    .line 183
    move-wide v14, v12

    .line 184
    move-wide v12, v4

    .line 185
    goto :goto_2

    .line 186
    :cond_5
    iget-wide v14, v3, Lxu;->c:J

    .line 187
    .line 188
    cmp-long v2, v14, v10

    .line 189
    .line 190
    if-nez v2, :cond_6

    .line 191
    .line 192
    move v2, v9

    .line 193
    goto :goto_1

    .line 194
    :cond_6
    move v2, v7

    .line 195
    :goto_1
    move-wide v14, v12

    .line 196
    move-wide/from16 v12, v18

    .line 197
    .line 198
    :goto_2
    :try_start_0
    iget-object v8, v1, Lyu;->P:Ldk0;

    .line 199
    .line 200
    iget-object v8, v8, Ldk0;->a:Lzx0;

    .line 201
    .line 202
    invoke-virtual {v8}, Lzx0;->p()Z

    .line 203
    .line 204
    .line 205
    move-result v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    .line 206
    if-eqz v8, :cond_7

    .line 207
    .line 208
    :try_start_1
    iput-object v3, v1, Lyu;->d0:Lxu;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 209
    .line 210
    goto :goto_3

    .line 211
    :catchall_0
    move-exception v0

    .line 212
    move v9, v2

    .line 213
    move-object v2, v6

    .line 214
    move-wide v3, v12

    .line 215
    move-wide v5, v14

    .line 216
    goto/16 :goto_f

    .line 217
    .line 218
    :cond_7
    iget-object v3, v1, Lyu;->P:Ldk0;

    .line 219
    .line 220
    const/4 v8, 0x4

    .line 221
    if-nez v0, :cond_9

    .line 222
    .line 223
    :try_start_2
    iget v0, v3, Ldk0;->e:I

    .line 224
    .line 225
    if-eq v0, v9, :cond_8

    .line 226
    .line 227
    invoke-virtual {v1, v8}, Lyu;->r0(I)V

    .line 228
    .line 229
    .line 230
    :cond_8
    invoke-virtual {v1, v7, v9, v7, v9}, Lyu;->P(ZZZZ)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 231
    .line 232
    .line 233
    :goto_3
    move v9, v2

    .line 234
    move-object v2, v6

    .line 235
    move-wide v3, v12

    .line 236
    move-wide v5, v14

    .line 237
    goto/16 :goto_c

    .line 238
    .line 239
    :cond_9
    :try_start_3
    iget-object v0, v3, Ldk0;->b:Lmd0;

    .line 240
    .line 241
    invoke-virtual {v6, v0}, Lmd0;->equals(Ljava/lang/Object;)Z

    .line 242
    .line 243
    .line 244
    move-result v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_7

    .line 245
    if-eqz v0, :cond_e

    .line 246
    .line 247
    :try_start_4
    iget-object v0, v1, Lyu;->y:Lld0;

    .line 248
    .line 249
    iget-object v0, v0, Lld0;->i:Ljd0;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 250
    .line 251
    if-eqz v0, :cond_b

    .line 252
    .line 253
    :try_start_5
    iget-boolean v3, v0, Ljd0;->e:Z

    .line 254
    .line 255
    if-eqz v3, :cond_b

    .line 256
    .line 257
    cmp-long v3, v12, v4

    .line 258
    .line 259
    if-eqz v3, :cond_b

    .line 260
    .line 261
    iget-object v0, v0, Ljd0;->a:Lrb0;

    .line 262
    .line 263
    iget-object v3, v1, Lyu;->r:Lyx0;

    .line 264
    .line 265
    iget-wide v3, v3, Lyx0;->l:J

    .line 266
    .line 267
    iget-boolean v5, v1, Lyu;->L:Z

    .line 268
    .line 269
    if-eqz v5, :cond_a

    .line 270
    .line 271
    cmp-long v3, v3, v10

    .line 272
    .line 273
    if-eqz v3, :cond_a

    .line 274
    .line 275
    iget-object v3, v1, Lyu;->K:Lir0;

    .line 276
    .line 277
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 278
    .line 279
    .line 280
    :cond_a
    iget-object v3, v1, Lyu;->J:Lxr0;

    .line 281
    .line 282
    invoke-virtual {v0, v12, v13, v3}, Lrb0;->j(JLxr0;)J

    .line 283
    .line 284
    .line 285
    move-result-wide v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 286
    goto :goto_4

    .line 287
    :cond_b
    move-wide v3, v12

    .line 288
    :goto_4
    :try_start_6
    invoke-static {v3, v4}, Lb11;->T(J)J

    .line 289
    .line 290
    .line 291
    move-result-wide v10

    .line 292
    iget-object v0, v1, Lyu;->P:Ldk0;

    .line 293
    .line 294
    move-wide/from16 v17, v10

    .line 295
    .line 296
    iget-wide v9, v0, Ldk0;->s:J

    .line 297
    .line 298
    invoke-static {v9, v10}, Lb11;->T(J)J

    .line 299
    .line 300
    .line 301
    move-result-wide v9

    .line 302
    cmp-long v0, v17, v9

    .line 303
    .line 304
    if-nez v0, :cond_c

    .line 305
    .line 306
    iget-object v0, v1, Lyu;->P:Ldk0;

    .line 307
    .line 308
    iget v5, v0, Ldk0;->e:I

    .line 309
    .line 310
    const/4 v9, 0x2

    .line 311
    if-eq v5, v9, :cond_d

    .line 312
    .line 313
    const/4 v9, 0x3

    .line 314
    if-ne v5, v9, :cond_c

    .line 315
    .line 316
    goto :goto_5

    .line 317
    :cond_c
    move v9, v2

    .line 318
    move-object v2, v6

    .line 319
    move-wide v10, v14

    .line 320
    goto :goto_9

    .line 321
    :cond_d
    :goto_5
    iget-wide v3, v0, Ldk0;->s:J
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 322
    .line 323
    const/4 v10, 0x2

    .line 324
    move-wide v7, v3

    .line 325
    move v9, v2

    .line 326
    move-object v2, v6

    .line 327
    move-wide v5, v14

    .line 328
    :goto_6
    invoke-virtual/range {v1 .. v10}, Lyu;->y(Lmd0;JJJZI)Ldk0;

    .line 329
    .line 330
    .line 331
    move-result-object v0

    .line 332
    iput-object v0, v1, Lyu;->P:Ldk0;

    .line 333
    .line 334
    return-void

    .line 335
    :catchall_1
    move-exception v0

    .line 336
    move v9, v2

    .line 337
    move-object v2, v6

    .line 338
    move-wide v10, v14

    .line 339
    :goto_7
    move-wide v5, v10

    .line 340
    :goto_8
    move-wide v3, v12

    .line 341
    goto/16 :goto_f

    .line 342
    .line 343
    :cond_e
    move v9, v2

    .line 344
    move-object v2, v6

    .line 345
    move-wide v10, v14

    .line 346
    move-wide v3, v12

    .line 347
    :goto_9
    :try_start_7
    iget-object v0, v1, Lyu;->P:Ldk0;

    .line 348
    .line 349
    iget v0, v0, Ldk0;->e:I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 350
    .line 351
    if-ne v0, v8, :cond_f

    .line 352
    .line 353
    const/4 v6, 0x1

    .line 354
    goto :goto_a

    .line 355
    :cond_f
    move v6, v7

    .line 356
    :goto_a
    :try_start_8
    invoke-virtual {v1}, Lyu;->A()Z

    .line 357
    .line 358
    .line 359
    move-result v5

    .line 360
    invoke-virtual/range {v1 .. v6}, Lyu;->Y(Lmd0;JZZ)J

    .line 361
    .line 362
    .line 363
    move-result-wide v14
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 364
    cmp-long v0, v12, v14

    .line 365
    .line 366
    if-eqz v0, :cond_10

    .line 367
    .line 368
    const/16 v16, 0x1

    .line 369
    .line 370
    goto :goto_b

    .line 371
    :cond_10
    move/from16 v16, v7

    .line 372
    .line 373
    :goto_b
    or-int v9, v9, v16

    .line 374
    .line 375
    :try_start_9
    iget-object v0, v1, Lyu;->P:Ldk0;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 376
    .line 377
    move-object v3, v2

    .line 378
    :try_start_a
    iget-object v2, v0, Ldk0;->a:Lzx0;

    .line 379
    .line 380
    iget-object v5, v0, Ldk0;->b:Lmd0;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 381
    .line 382
    const/4 v8, 0x1

    .line 383
    move-object v4, v2

    .line 384
    move-wide v6, v10

    .line 385
    :try_start_b
    invoke-virtual/range {v1 .. v8}, Lyu;->F0(Lzx0;Lmd0;Lzx0;Lmd0;JZ)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    .line 386
    .line 387
    .line 388
    move-object v2, v3

    .line 389
    move-wide v5, v6

    .line 390
    move-wide v3, v14

    .line 391
    :goto_c
    const/4 v10, 0x2

    .line 392
    move-wide v7, v3

    .line 393
    move-object/from16 v1, p0

    .line 394
    .line 395
    goto :goto_6

    .line 396
    :catchall_2
    move-exception v0

    .line 397
    move-object v2, v3

    .line 398
    move-wide v5, v6

    .line 399
    :goto_d
    move-wide v3, v14

    .line 400
    goto :goto_f

    .line 401
    :catchall_3
    move-exception v0

    .line 402
    move-object v2, v3

    .line 403
    :goto_e
    move-wide v5, v10

    .line 404
    goto :goto_d

    .line 405
    :catchall_4
    move-exception v0

    .line 406
    goto :goto_e

    .line 407
    :catchall_5
    move-exception v0

    .line 408
    goto :goto_7

    .line 409
    :catchall_6
    move-exception v0

    .line 410
    goto :goto_7

    .line 411
    :catchall_7
    move-exception v0

    .line 412
    move v9, v2

    .line 413
    move-object v2, v6

    .line 414
    move-wide v5, v14

    .line 415
    goto :goto_8

    .line 416
    :goto_f
    const/4 v10, 0x2

    .line 417
    move-wide v7, v3

    .line 418
    invoke-virtual/range {v1 .. v10}, Lyu;->y(Lmd0;JJJZI)Ldk0;

    .line 419
    .line 420
    .line 421
    move-result-object v2

    .line 422
    iput-object v2, v1, Lyu;->P:Ldk0;

    .line 423
    .line 424
    throw v0
.end method

.method public final Y(Lmd0;JZZ)J
    .locals 9

    .line 1
    invoke-virtual {p0}, Lyu;->z0()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    const/4 v1, 0x1

    .line 6
    invoke-virtual {p0, v0, v1}, Lyu;->G0(ZZ)V

    .line 7
    .line 8
    .line 9
    const/4 v2, 0x2

    .line 10
    if-nez p5, :cond_0

    .line 11
    .line 12
    iget-object p5, p0, Lyu;->P:Ldk0;

    .line 13
    .line 14
    iget p5, p5, Ldk0;->e:I

    .line 15
    .line 16
    const/4 v3, 0x3

    .line 17
    if-ne p5, v3, :cond_1

    .line 18
    .line 19
    :cond_0
    invoke-virtual {p0, v2}, Lyu;->r0(I)V

    .line 20
    .line 21
    .line 22
    :cond_1
    iget-object p5, p0, Lyu;->y:Lld0;

    .line 23
    .line 24
    iget-object p5, p5, Lld0;->i:Ljd0;

    .line 25
    .line 26
    move-object v3, p5

    .line 27
    :goto_0
    if-eqz v3, :cond_3

    .line 28
    .line 29
    iget-object v4, v3, Ljd0;->g:Lkd0;

    .line 30
    .line 31
    iget-object v4, v4, Lkd0;->a:Lmd0;

    .line 32
    .line 33
    invoke-virtual {p1, v4}, Lmd0;->equals(Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    move-result v4

    .line 37
    if-eqz v4, :cond_2

    .line 38
    .line 39
    goto :goto_1

    .line 40
    :cond_2
    iget-object v3, v3, Ljd0;->m:Ljd0;

    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_3
    :goto_1
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    .line 44
    .line 45
    .line 46
    .line 47
    .line 48
    if-nez p4, :cond_4

    .line 49
    .line 50
    if-ne p5, v3, :cond_4

    .line 51
    .line 52
    if-eqz v3, :cond_7

    .line 53
    .line 54
    iget-wide p4, v3, Ljd0;->p:J

    .line 55
    .line 56
    add-long/2addr p4, p2

    .line 57
    const-wide/16 v6, 0x0

    .line 58
    .line 59
    cmp-long p1, p4, v6

    .line 60
    .line 61
    if-gez p1, :cond_7

    .line 62
    .line 63
    :cond_4
    move p1, v0

    .line 64
    :goto_2
    iget-object p4, p0, Lyu;->c:[Luo0;

    .line 65
    .line 66
    array-length p4, p4

    .line 67
    if-ge p1, p4, :cond_5

    .line 68
    .line 69
    invoke-virtual {p0, p1}, Lyu;->h(I)V

    .line 70
    .line 71
    .line 72
    add-int/lit8 p1, p1, 0x1

    .line 73
    .line 74
    goto :goto_2

    .line 75
    :cond_5
    iput-wide v4, p0, Lyu;->l0:J

    .line 76
    .line 77
    if-eqz v3, :cond_7

    .line 78
    .line 79
    :goto_3
    iget-object p1, p0, Lyu;->y:Lld0;

    .line 80
    .line 81
    iget-object p4, p1, Lld0;->i:Ljd0;

    .line 82
    .line 83
    if-eq p4, v3, :cond_6

    .line 84
    .line 85
    invoke-virtual {p1}, Lld0;->a()Ljd0;

    .line 86
    .line 87
    .line 88
    goto :goto_3

    .line 89
    :cond_6
    invoke-virtual {p1, v3}, Lld0;->t(Ljd0;)I

    .line 90
    .line 91
    .line 92
    const-wide p4, 0xe8d4a51000L

    .line 93
    .line 94
    .line 95
    .line 96
    .line 97
    iput-wide p4, v3, Ljd0;->p:J

    .line 98
    .line 99
    invoke-virtual {p0}, Lyu;->A()Z

    .line 100
    .line 101
    .line 102
    move-result p1

    .line 103
    xor-int/2addr p1, v1

    .line 104
    invoke-static {p1}, Lza2;->p(Z)V

    .line 105
    .line 106
    .line 107
    iget-object p1, p0, Lyu;->c:[Luo0;

    .line 108
    .line 109
    array-length p1, p1

    .line 110
    new-array p1, p1, [Z

    .line 111
    .line 112
    iget-object p4, p0, Lyu;->y:Lld0;

    .line 113
    .line 114
    invoke-virtual {p4}, Lld0;->d()Ljd0;

    .line 115
    .line 116
    .line 117
    move-result-object p4

    .line 118
    invoke-virtual {p4}, Ljd0;->e()J

    .line 119
    .line 120
    .line 121
    move-result-wide p4

    .line 122
    invoke-virtual {p0, p1, p4, p5}, Lyu;->l([ZJ)V

    .line 123
    .line 124
    .line 125
    invoke-virtual {p0, v3}, Lyu;->b0(Ljd0;)V

    .line 126
    .line 127
    .line 128
    :cond_7
    invoke-virtual {p0}, Lyu;->g()V

    .line 129
    .line 130
    .line 131
    iget-boolean p1, p0, Lyu;->L:Z

    .line 132
    .line 133
    if-eqz p1, :cond_a

    .line 134
    .line 135
    iget-object p1, p0, Lyu;->c:[Luo0;

    .line 136
    .line 137
    array-length p4, p1

    .line 138
    move p5, v0

    .line 139
    :goto_4
    if-ge p5, p4, :cond_a

    .line 140
    .line 141
    aget-object v6, p1, p5

    .line 142
    .line 143
    invoke-virtual {v6}, Luo0;->k()Z

    .line 144
    .line 145
    .line 146
    move-result v7

    .line 147
    if-eqz v7, :cond_9

    .line 148
    .line 149
    invoke-virtual {v6}, Luo0;->e()I

    .line 150
    .line 151
    .line 152
    move-result v7

    .line 153
    if-eq v7, v2, :cond_8

    .line 154
    .line 155
    invoke-virtual {v6}, Luo0;->e()I

    .line 156
    .line 157
    .line 158
    move-result v6

    .line 159
    const/4 v7, 0x4

    .line 160
    if-ne v6, v7, :cond_9

    .line 161
    .line 162
    :cond_8
    iput-boolean v1, p0, Lyu;->M:Z

    .line 163
    .line 164
    goto :goto_5

    .line 165
    :cond_9
    add-int/lit8 p5, p5, 0x1

    .line 166
    .line 167
    goto :goto_4

    .line 168
    :cond_a
    :goto_5
    iget-object p1, p0, Lyu;->y:Lld0;

    .line 169
    .line 170
    if-eqz v3, :cond_13

    .line 171
    .line 172
    invoke-virtual {p1, v3}, Lld0;->t(Ljd0;)I

    .line 173
    .line 174
    .line 175
    iget-boolean p1, v3, Ljd0;->e:Z

    .line 176
    .line 177
    if-nez p1, :cond_b

    .line 178
    .line 179
    iget-object p1, v3, Ljd0;->g:Lkd0;

    .line 180
    .line 181
    invoke-virtual {p1, p2, p3, v4, v5}, Lkd0;->b(JJ)Lkd0;

    .line 182
    .line 183
    .line 184
    move-result-object p1

    .line 185
    iput-object p1, v3, Ljd0;->g:Lkd0;

    .line 186
    .line 187
    goto/16 :goto_9

    .line 188
    .line 189
    :cond_b
    iget-boolean p1, v3, Ljd0;->f:Z

    .line 190
    .line 191
    if-eqz p1, :cond_12

    .line 192
    .line 193
    iget-boolean p1, p0, Lyu;->L:Z

    .line 194
    .line 195
    if-eqz p1, :cond_11

    .line 196
    .line 197
    iget-object p1, p0, Lyu;->K:Lir0;

    .line 198
    .line 199
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 200
    .line 201
    .line 202
    iget-object p1, p0, Lyu;->P:Ldk0;

    .line 203
    .line 204
    iget-object p1, p1, Ldk0;->a:Lzx0;

    .line 205
    .line 206
    invoke-virtual {p1}, Lzx0;->p()Z

    .line 207
    .line 208
    .line 209
    move-result p1

    .line 210
    if-nez p1, :cond_11

    .line 211
    .line 212
    iget-object p1, v3, Ljd0;->g:Lkd0;

    .line 213
    .line 214
    iget-object p1, p1, Lkd0;->a:Lmd0;

    .line 215
    .line 216
    iget-object p4, p0, Lyu;->P:Ldk0;

    .line 217
    .line 218
    iget-object p4, p4, Ldk0;->b:Lmd0;

    .line 219
    .line 220
    invoke-virtual {p1, p4}, Lmd0;->equals(Ljava/lang/Object;)Z

    .line 221
    .line 222
    .line 223
    move-result p1

    .line 224
    if-nez p1, :cond_c

    .line 225
    .line 226
    goto :goto_8

    .line 227
    :cond_c
    iget-wide p4, v3, Ljd0;->p:J

    .line 228
    .line 229
    add-long/2addr p4, p2

    .line 230
    iget-object p1, p0, Lyu;->c:[Luo0;

    .line 231
    .line 232
    array-length v4, p1

    .line 233
    move v5, v0

    .line 234
    move v6, v1

    .line 235
    :goto_6
    if-ge v5, v4, :cond_f

    .line 236
    .line 237
    aget-object v7, p1, v5

    .line 238
    .line 239
    invoke-virtual {v7}, Luo0;->k()Z

    .line 240
    .line 241
    .line 242
    move-result v8

    .line 243
    if-eqz v8, :cond_e

    .line 244
    .line 245
    invoke-virtual {v7, v3}, Luo0;->d(Ljd0;)Lqo0;

    .line 246
    .line 247
    .line 248
    move-result-object v7

    .line 249
    if-eqz v7, :cond_d

    .line 250
    .line 251
    invoke-interface {v7, p4, p5}, Lqo0;->j(J)Z

    .line 252
    .line 253
    .line 254
    move-result v7

    .line 255
    if-eqz v7, :cond_d

    .line 256
    .line 257
    move v7, v1

    .line 258
    goto :goto_7

    .line 259
    :cond_d
    move v7, v0

    .line 260
    :goto_7
    and-int/2addr v6, v7

    .line 261
    :cond_e
    add-int/lit8 v5, v5, 0x1

    .line 262
    .line 263
    goto :goto_6

    .line 264
    :cond_f
    if-nez v6, :cond_10

    .line 265
    .line 266
    goto :goto_8

    .line 267
    :cond_10
    iget-object p1, v3, Ljd0;->a:Lrb0;

    .line 268
    .line 269
    iget-object p4, p0, Lyu;->P:Ldk0;

    .line 270
    .line 271
    iget-wide p4, p4, Ldk0;->s:J

    .line 272
    .line 273
    sget-object v4, Lxr0;->c:Lxr0;

    .line 274
    .line 275
    invoke-virtual {p1, p4, p5, v4}, Lrb0;->j(JLxr0;)J

    .line 276
    .line 277
    .line 278
    move-result-wide p4

    .line 279
    iget-object p1, v3, Ljd0;->a:Lrb0;

    .line 280
    .line 281
    invoke-virtual {p1, p2, p3, v4}, Lrb0;->j(JLxr0;)J

    .line 282
    .line 283
    .line 284
    move-result-wide v4

    .line 285
    cmp-long p1, p4, v4

    .line 286
    .line 287
    if-nez p1, :cond_11

    .line 288
    .line 289
    move v1, v0

    .line 290
    goto :goto_9

    .line 291
    :cond_11
    :goto_8
    iget-object p1, v3, Ljd0;->a:Lrb0;

    .line 292
    .line 293
    invoke-virtual {p1, p2, p3}, Lrb0;->t(J)J

    .line 294
    .line 295
    .line 296
    move-result-wide p2

    .line 297
    iget-object p1, v3, Ljd0;->a:Lrb0;

    .line 298
    .line 299
    iget-wide p4, p0, Lyu;->t:J

    .line 300
    .line 301
    sub-long p4, p2, p4

    .line 302
    .line 303
    invoke-virtual {p1, p4, p5}, Lrb0;->u(J)V

    .line 304
    .line 305
    .line 306
    :cond_12
    :goto_9
    invoke-virtual {p0, p2, p3, v1}, Lyu;->R(JZ)V

    .line 307
    .line 308
    .line 309
    invoke-virtual {p0}, Lyu;->D()V

    .line 310
    .line 311
    .line 312
    goto :goto_a

    .line 313
    :cond_13
    invoke-virtual {p1}, Lld0;->b()V

    .line 314
    .line 315
    .line 316
    invoke-virtual {p0, p2, p3, v1}, Lyu;->R(JZ)V

    .line 317
    .line 318
    .line 319
    :goto_a
    invoke-virtual {p0, v0}, Lyu;->u(Z)V

    .line 320
    .line 321
    .line 322
    iget-object p0, p0, Lyu;->o:Ltw0;

    .line 323
    .line 324
    invoke-virtual {p0, v2}, Ltw0;->g(I)V

    .line 325
    .line 326
    .line 327
    return-wide p2
.end method

.method public final Z(Luk0;)V
    .locals 5

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lyu;->o:Ltw0;

    .line 5
    .line 6
    iget-object v1, p1, Luk0;->e:Landroid/os/Looper;

    .line 7
    .line 8
    iget-object v2, p0, Lyu;->q:Landroid/os/Looper;

    .line 9
    .line 10
    if-ne v1, v2, :cond_2

    .line 11
    .line 12
    monitor-enter p1

    .line 13
    monitor-exit p1

    .line 14
    const/4 v1, 0x1

    .line 15
    :try_start_0
    iget-object v2, p1, Luk0;->a:Ltk0;

    .line 16
    .line 17
    iget v3, p1, Luk0;->c:I

    .line 18
    .line 19
    iget-object v4, p1, Luk0;->d:Ljava/lang/Object;

    .line 20
    .line 21
    invoke-interface {v2, v3, v4}, Ltk0;->g(ILjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 22
    .line 23
    .line 24
    invoke-virtual {p1, v1}, Luk0;->a(Z)V

    .line 25
    .line 26
    .line 27
    iget-object p0, p0, Lyu;->P:Ldk0;

    .line 28
    .line 29
    iget p0, p0, Ldk0;->e:I

    .line 30
    .line 31
    const/4 p1, 0x3

    .line 32
    const/4 v1, 0x2

    .line 33
    if-eq p0, p1, :cond_1

    .line 34
    .line 35
    if-ne p0, v1, :cond_0

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_0
    return-void

    .line 39
    :cond_1
    :goto_0
    invoke-virtual {v0, v1}, Ltw0;->g(I)V

    .line 40
    .line 41
    .line 42
    return-void

    .line 43
    :catchall_0
    move-exception p0

    .line 44
    invoke-virtual {p1, v1}, Luk0;->a(Z)V

    .line 45
    .line 46
    .line 47
    throw p0

    .line 48
    :cond_2
    const/16 p0, 0xf

    .line 49
    .line 50
    invoke-virtual {v0, p0, p1}, Ltw0;->b(ILjava/lang/Object;)Lsw0;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    invoke-virtual {p0}, Lsw0;->b()V

    .line 55
    .line 56
    .line 57
    return-void
.end method

.method public final a(Luu;I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lyu;->Q:Lvu;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, v1}, Lvu;->c(I)V

    .line 5
    .line 6
    .line 7
    const/4 v0, -0x1

    .line 8
    iget-object v1, p0, Lyu;->z:Lae0;

    .line 9
    .line 10
    if-ne p2, v0, :cond_0

    .line 11
    .line 12
    iget-object p2, v1, Lae0;->c:Ljava/util/ArrayList;

    .line 13
    .line 14
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    .line 15
    .line 16
    .line 17
    move-result p2

    .line 18
    :cond_0
    iget-object v0, p1, Luu;->a:Ljava/util/ArrayList;

    .line 19
    .line 20
    iget-object p1, p1, Luu;->b:Lrs0;

    .line 21
    .line 22
    invoke-virtual {v1, p2, v0, p1}, Lae0;->a(ILjava/util/ArrayList;Lrs0;)Lzx0;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    const/4 p2, 0x0

    .line 27
    invoke-virtual {p0, p1, p2}, Lyu;->v(Lzx0;Z)V

    .line 28
    .line 29
    .line 30
    return-void
.end method

.method public final a0(Luk0;)V
    .locals 3

    .line 1
    iget-object v0, p1, Luk0;->e:Landroid/os/Looper;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-virtual {v1}, Ljava/lang/Thread;->isAlive()Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-nez v1, :cond_0

    .line 12
    .line 13
    const-string p0, "TAG"

    .line 14
    .line 15
    const-string v0, "Trying to send message on a dead thread."

    .line 16
    .line 17
    invoke-static {p0, v0}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    const/4 p0, 0x0

    .line 21
    invoke-virtual {p1, p0}, Luk0;->a(Z)V

    .line 22
    .line 23
    .line 24
    return-void

    .line 25
    :cond_0
    const/4 v1, 0x0

    .line 26
    iget-object v2, p0, Lyu;->w:Lrw0;

    .line 27
    .line 28
    invoke-virtual {v2, v0, v1}, Lrw0;->a(Landroid/os/Looper;Landroid/os/Handler$Callback;)Ltw0;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    new-instance v1, Lx2;

    .line 33
    .line 34
    invoke-direct {v1, p0, p1}, Lx2;-><init>(Lyu;Luk0;)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {v0, v1}, Ltw0;->d(Ljava/lang/Runnable;)V

    .line 38
    .line 39
    .line 40
    return-void
.end method

.method public final b()V
    .locals 7

    .line 1
    iget-object v0, p0, Lyu;->c:[Luo0;

    .line 2
    .line 3
    array-length v1, v0

    .line 4
    const/4 v2, 0x0

    .line 5
    :goto_0
    if-ge v2, v1, :cond_2

    .line 6
    .line 7
    aget-object v3, v0, v2

    .line 8
    .line 9
    iget-boolean v4, p0, Lyu;->L:Z

    .line 10
    .line 11
    if-eqz v4, :cond_0

    .line 12
    .line 13
    iget-object v4, p0, Lyu;->K:Lir0;

    .line 14
    .line 15
    goto :goto_1

    .line 16
    :cond_0
    const/4 v4, 0x0

    .line 17
    :goto_1
    iget-object v5, v3, Luo0;->a:Lqo0;

    .line 18
    .line 19
    const/16 v6, 0x12

    .line 20
    .line 21
    invoke-interface {v5, v6, v4}, Ltk0;->g(ILjava/lang/Object;)V

    .line 22
    .line 23
    .line 24
    iget-object v3, v3, Luo0;->c:Lqo0;

    .line 25
    .line 26
    if-eqz v3, :cond_1

    .line 27
    .line 28
    invoke-interface {v3, v6, v4}, Ltk0;->g(ILjava/lang/Object;)V

    .line 29
    .line 30
    .line 31
    :cond_1
    add-int/lit8 v2, v2, 0x1

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_2
    return-void
.end method

.method public final b0(Ljd0;)V
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    :goto_0
    iget-object v1, p0, Lyu;->c:[Luo0;

    .line 3
    .line 4
    array-length v1, v1

    .line 5
    if-ge v0, v1, :cond_0

    .line 6
    .line 7
    iget-object v1, p1, Ljd0;->h:[Z

    .line 8
    .line 9
    const/4 v2, 0x1

    .line 10
    aput-boolean v2, v1, v0

    .line 11
    .line 12
    add-int/lit8 v0, v0, 0x1

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_0
    return-void
.end method

.method public final c(Les0;)V
    .locals 1

    .line 1
    check-cast p1, Lid0;

    .line 2
    .line 3
    iget-object p0, p0, Lyu;->o:Ltw0;

    .line 4
    .line 5
    const/16 v0, 0x9

    .line 6
    .line 7
    invoke-virtual {p0, v0, p1}, Ltw0;->b(ILjava/lang/Object;)Lsw0;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-virtual {p0}, Lsw0;->b()V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public final c0(Lz7;Z)V
    .locals 3

    .line 1
    iget-object v0, p0, Lyu;->l:Lto;

    .line 2
    .line 3
    iget-object v1, v0, Lto;->j:Lz7;

    .line 4
    .line 5
    invoke-virtual {v1, p1}, Lz7;->equals(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    iput-object p1, v0, Lto;->j:Lz7;

    .line 13
    .line 14
    invoke-virtual {v0}, Lto;->g()V

    .line 15
    .line 16
    .line 17
    :goto_0
    if-eqz p2, :cond_1

    .line 18
    .line 19
    goto :goto_1

    .line 20
    :cond_1
    const/4 p1, 0x0

    .line 21
    :goto_1
    iget-object p2, p0, Lyu;->H:Lm8;

    .line 22
    .line 23
    iget-object v0, p2, Lm8;->d:Lz7;

    .line 24
    .line 25
    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    if-nez v0, :cond_5

    .line 30
    .line 31
    iput-object p1, p2, Lm8;->d:Lz7;

    .line 32
    .line 33
    const/4 v0, 0x0

    .line 34
    const/4 v1, 0x1

    .line 35
    if-nez p1, :cond_2

    .line 36
    .line 37
    move p1, v0

    .line 38
    goto :goto_2

    .line 39
    :cond_2
    move p1, v1

    .line 40
    :goto_2
    iput p1, p2, Lm8;->f:I

    .line 41
    .line 42
    if-eq p1, v1, :cond_3

    .line 43
    .line 44
    if-nez p1, :cond_4

    .line 45
    .line 46
    :cond_3
    move v0, v1

    .line 47
    :cond_4
    const-string p1, "Automatic handling of audio focus is only available for USAGE_MEDIA and USAGE_GAME."

    .line 48
    .line 49
    invoke-static {p1, v0}, Lza2;->e(Ljava/lang/String;Z)V

    .line 50
    .line 51
    .line 52
    :cond_5
    iget-object p1, p0, Lyu;->P:Ldk0;

    .line 53
    .line 54
    iget-boolean v0, p1, Ldk0;->l:Z

    .line 55
    .line 56
    iget v1, p1, Ldk0;->n:I

    .line 57
    .line 58
    iget v2, p1, Ldk0;->m:I

    .line 59
    .line 60
    iget p1, p1, Ldk0;->e:I

    .line 61
    .line 62
    invoke-virtual {p2, p1, v0}, Lm8;->c(IZ)I

    .line 63
    .line 64
    .line 65
    move-result p1

    .line 66
    invoke-virtual {p0, p1, v1, v2, v0}, Lyu;->D0(IIIZ)V

    .line 67
    .line 68
    .line 69
    return-void
.end method

.method public final d()Z
    .locals 4

    .line 1
    iget-boolean v0, p0, Lyu;->G:Z

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    return v1

    .line 7
    :cond_0
    iget-object p0, p0, Lyu;->c:[Luo0;

    .line 8
    .line 9
    array-length v0, p0

    .line 10
    move v2, v1

    .line 11
    :goto_0
    if-ge v2, v0, :cond_2

    .line 12
    .line 13
    aget-object v3, p0, v2

    .line 14
    .line 15
    invoke-virtual {v3}, Luo0;->h()Z

    .line 16
    .line 17
    .line 18
    move-result v3

    .line 19
    if-eqz v3, :cond_1

    .line 20
    .line 21
    const/4 p0, 0x1

    .line 22
    return p0

    .line 23
    :cond_1
    add-int/lit8 v2, v2, 0x1

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_2
    return v1
.end method

.method public final d0(I)V
    .locals 6

    .line 1
    iget-object p0, p0, Lyu;->c:[Luo0;

    .line 2
    .line 3
    array-length v0, p0

    .line 4
    const/4 v1, 0x0

    .line 5
    :goto_0
    if-ge v1, v0, :cond_2

    .line 6
    .line 7
    aget-object v2, p0, v1

    .line 8
    .line 9
    invoke-virtual {v2}, Luo0;->e()I

    .line 10
    .line 11
    .line 12
    move-result v3

    .line 13
    const/4 v4, 0x1

    .line 14
    if-eq v3, v4, :cond_0

    .line 15
    .line 16
    invoke-virtual {v2}, Luo0;->e()I

    .line 17
    .line 18
    .line 19
    move-result v3

    .line 20
    const/4 v4, 0x2

    .line 21
    if-eq v3, v4, :cond_0

    .line 22
    .line 23
    goto :goto_1

    .line 24
    :cond_0
    iget-object v3, v2, Luo0;->a:Lqo0;

    .line 25
    .line 26
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 27
    .line 28
    .line 29
    move-result-object v4

    .line 30
    const/16 v5, 0xa

    .line 31
    .line 32
    invoke-interface {v3, v5, v4}, Ltk0;->g(ILjava/lang/Object;)V

    .line 33
    .line 34
    .line 35
    iget-object v2, v2, Luo0;->c:Lqo0;

    .line 36
    .line 37
    if-eqz v2, :cond_1

    .line 38
    .line 39
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 40
    .line 41
    .line 42
    move-result-object v3

    .line 43
    invoke-interface {v2, v5, v3}, Ltk0;->g(ILjava/lang/Object;)V

    .line 44
    .line 45
    .line 46
    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_2
    return-void
.end method

.method public final e(Lid0;)V
    .locals 1

    .line 1
    iget-object p0, p0, Lyu;->o:Ltw0;

    .line 2
    .line 3
    const/16 v0, 0x8

    .line 4
    .line 5
    invoke-virtual {p0, v0, p1}, Ltw0;->b(ILjava/lang/Object;)Lsw0;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    invoke-virtual {p0}, Lsw0;->b()V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public final e0(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lyu;->I:Z

    .line 2
    .line 3
    return-void
.end method

.method public final f()V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lyu;->O()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x1

    .line 5
    invoke-virtual {p0, v0}, Lyu;->W(Z)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public final f0(ZLxi;)V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lyu;->Z:Z

    .line 2
    .line 3
    if-eq v0, p1, :cond_0

    .line 4
    .line 5
    iput-boolean p1, p0, Lyu;->Z:Z

    .line 6
    .line 7
    if-nez p1, :cond_0

    .line 8
    .line 9
    iget-object p0, p0, Lyu;->c:[Luo0;

    .line 10
    .line 11
    array-length p1, p0

    .line 12
    const/4 v0, 0x0

    .line 13
    :goto_0
    if-ge v0, p1, :cond_0

    .line 14
    .line 15
    aget-object v1, p0, v0

    .line 16
    .line 17
    invoke-virtual {v1}, Luo0;->o()V

    .line 18
    .line 19
    .line 20
    add-int/lit8 v0, v0, 0x1

    .line 21
    .line 22
    goto :goto_0

    .line 23
    :cond_0
    if-eqz p2, :cond_1

    .line 24
    .line 25
    invoke-virtual {p2}, Lxi;->c()V

    .line 26
    .line 27
    .line 28
    :cond_1
    return-void
.end method

.method public final g()V
    .locals 11

    .line 1
    iget-boolean v0, p0, Lyu;->G:Z

    .line 2
    .line 3
    if-eqz v0, :cond_7

    .line 4
    .line 5
    invoke-virtual {p0}, Lyu;->d()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    goto/16 :goto_9

    .line 12
    .line 13
    :cond_0
    iget-object v0, p0, Lyu;->c:[Luo0;

    .line 14
    .line 15
    array-length v1, v0

    .line 16
    const/4 v2, 0x0

    .line 17
    move v3, v2

    .line 18
    :goto_0
    if-ge v3, v1, :cond_6

    .line 19
    .line 20
    aget-object v4, v0, v3

    .line 21
    .line 22
    invoke-virtual {v4}, Luo0;->c()I

    .line 23
    .line 24
    .line 25
    move-result v5

    .line 26
    iget-object v6, p0, Lyu;->u:Ldh;

    .line 27
    .line 28
    invoke-virtual {v4}, Luo0;->h()Z

    .line 29
    .line 30
    .line 31
    move-result v7

    .line 32
    if-nez v7, :cond_1

    .line 33
    .line 34
    goto :goto_8

    .line 35
    :cond_1
    iget v7, v4, Luo0;->d:I

    .line 36
    .line 37
    const/4 v8, 0x1

    .line 38
    const/4 v9, 0x4

    .line 39
    if-eq v7, v9, :cond_3

    .line 40
    .line 41
    const/4 v10, 0x2

    .line 42
    if-ne v7, v10, :cond_2

    .line 43
    .line 44
    goto :goto_1

    .line 45
    :cond_2
    move v10, v2

    .line 46
    goto :goto_2

    .line 47
    :cond_3
    :goto_1
    move v10, v8

    .line 48
    :goto_2
    if-ne v7, v9, :cond_4

    .line 49
    .line 50
    goto :goto_3

    .line 51
    :cond_4
    move v8, v2

    .line 52
    :goto_3
    const-string v7, "RendererHolder"

    .line 53
    .line 54
    if-eqz v10, :cond_5

    .line 55
    .line 56
    :try_start_0
    iget-object v9, v4, Luo0;->a:Lqo0;

    .line 57
    .line 58
    goto :goto_4

    .line 59
    :catch_0
    move-exception v6

    .line 60
    goto :goto_5

    .line 61
    :cond_5
    iget-object v9, v4, Luo0;->c:Lqo0;

    .line 62
    .line 63
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 64
    .line 65
    .line 66
    :goto_4
    invoke-virtual {v4, v9, v6}, Luo0;->a(Lqo0;Ldh;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 67
    .line 68
    .line 69
    goto :goto_6

    .line 70
    :goto_5
    const-string v9, "Disable prewarming failed."

    .line 71
    .line 72
    invoke-static {v7, v9, v6}, Lou1;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 73
    .line 74
    .line 75
    :goto_6
    :try_start_1
    invoke-virtual {v4, v10}, Luo0;->m(Z)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    .line 76
    .line 77
    .line 78
    goto :goto_7

    .line 79
    :catch_1
    move-exception v6

    .line 80
    const-string v9, "Reset prewarming failed."

    .line 81
    .line 82
    invoke-static {v7, v9, v6}, Lou1;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 83
    .line 84
    .line 85
    :goto_7
    iput v8, v4, Luo0;->d:I

    .line 86
    .line 87
    :goto_8
    iget v6, p0, Lyu;->c0:I

    .line 88
    .line 89
    invoke-virtual {v4}, Luo0;->c()I

    .line 90
    .line 91
    .line 92
    move-result v4

    .line 93
    sub-int/2addr v5, v4

    .line 94
    sub-int/2addr v6, v5

    .line 95
    iput v6, p0, Lyu;->c0:I

    .line 96
    .line 97
    add-int/lit8 v3, v3, 0x1

    .line 98
    .line 99
    goto :goto_0

    .line 100
    :cond_6
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 101
    .line 102
    .line 103
    .line 104
    .line 105
    iput-wide v0, p0, Lyu;->l0:J

    .line 106
    .line 107
    :cond_7
    :goto_9
    return-void
.end method

.method public final g0(Lsu;)V
    .locals 5

    .line 1
    iget-object p0, p0, Lyu;->c:[Luo0;

    .line 2
    .line 3
    array-length v0, p0

    .line 4
    const/4 v1, 0x0

    .line 5
    :goto_0
    if-ge v1, v0, :cond_2

    .line 6
    .line 7
    aget-object v2, p0, v1

    .line 8
    .line 9
    invoke-virtual {v2}, Luo0;->e()I

    .line 10
    .line 11
    .line 12
    move-result v3

    .line 13
    const/4 v4, 0x4

    .line 14
    if-eq v3, v4, :cond_0

    .line 15
    .line 16
    goto :goto_1

    .line 17
    :cond_0
    iget-object v3, v2, Luo0;->a:Lqo0;

    .line 18
    .line 19
    const/16 v4, 0x17

    .line 20
    .line 21
    invoke-interface {v3, v4, p1}, Ltk0;->g(ILjava/lang/Object;)V

    .line 22
    .line 23
    .line 24
    iget-object v2, v2, Luo0;->c:Lqo0;

    .line 25
    .line 26
    if-eqz v2, :cond_1

    .line 27
    .line 28
    invoke-interface {v2, v4, p1}, Ltk0;->g(ILjava/lang/Object;)V

    .line 29
    .line 30
    .line 31
    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_2
    return-void
.end method

.method public final h(I)V
    .locals 7

    .line 1
    iget-object v0, p0, Lyu;->c:[Luo0;

    .line 2
    .line 3
    aget-object v1, v0, p1

    .line 4
    .line 5
    invoke-virtual {v1}, Luo0;->c()I

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    aget-object v0, v0, p1

    .line 10
    .line 11
    iget-object v2, v0, Luo0;->a:Lqo0;

    .line 12
    .line 13
    iget-object v3, p0, Lyu;->u:Ldh;

    .line 14
    .line 15
    invoke-virtual {v0, v2, v3}, Luo0;->a(Lqo0;Ldh;)V

    .line 16
    .line 17
    .line 18
    iget-object v2, v0, Luo0;->c:Lqo0;

    .line 19
    .line 20
    const/4 v4, 0x0

    .line 21
    if-eqz v2, :cond_1

    .line 22
    .line 23
    invoke-static {v2}, Luo0;->l(Lqo0;)Z

    .line 24
    .line 25
    .line 26
    move-result v5

    .line 27
    if-eqz v5, :cond_0

    .line 28
    .line 29
    iget v5, v0, Luo0;->d:I

    .line 30
    .line 31
    const/4 v6, 0x3

    .line 32
    if-eq v5, v6, :cond_0

    .line 33
    .line 34
    const/4 v5, 0x1

    .line 35
    goto :goto_0

    .line 36
    :cond_0
    move v5, v4

    .line 37
    :goto_0
    invoke-virtual {v0, v2, v3}, Luo0;->a(Lqo0;Ldh;)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {v0, v4}, Luo0;->m(Z)V

    .line 41
    .line 42
    .line 43
    if-eqz v5, :cond_1

    .line 44
    .line 45
    iget-object v3, v0, Luo0;->a:Lqo0;

    .line 46
    .line 47
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 48
    .line 49
    .line 50
    const/16 v5, 0x11

    .line 51
    .line 52
    invoke-interface {v2, v5, v3}, Ltk0;->g(ILjava/lang/Object;)V

    .line 53
    .line 54
    .line 55
    :cond_1
    iput v4, v0, Luo0;->d:I

    .line 56
    .line 57
    invoke-virtual {p0, p1, v4}, Lyu;->H(IZ)V

    .line 58
    .line 59
    .line 60
    iget p1, p0, Lyu;->c0:I

    .line 61
    .line 62
    sub-int/2addr p1, v1

    .line 63
    iput p1, p0, Lyu;->c0:I

    .line 64
    .line 65
    return-void
.end method

.method public final h0(Luu;)V
    .locals 7

    .line 1
    iget-object v0, p0, Lyu;->Q:Lvu;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, v1}, Lvu;->c(I)V

    .line 5
    .line 6
    .line 7
    iget v0, p1, Luu;->c:I

    .line 8
    .line 9
    iget-object v1, p1, Luu;->b:Lrs0;

    .line 10
    .line 11
    iget-object v2, p1, Luu;->a:Ljava/util/ArrayList;

    .line 12
    .line 13
    const/4 v3, -0x1

    .line 14
    if-eq v0, v3, :cond_0

    .line 15
    .line 16
    new-instance v0, Lxu;

    .line 17
    .line 18
    new-instance v3, Lwk0;

    .line 19
    .line 20
    invoke-direct {v3, v2, v1}, Lwk0;-><init>(Ljava/util/ArrayList;Lrs0;)V

    .line 21
    .line 22
    .line 23
    iget v4, p1, Luu;->c:I

    .line 24
    .line 25
    iget-wide v5, p1, Luu;->d:J

    .line 26
    .line 27
    invoke-direct {v0, v3, v4, v5, v6}, Lxu;-><init>(Lzx0;IJ)V

    .line 28
    .line 29
    .line 30
    iput-object v0, p0, Lyu;->d0:Lxu;

    .line 31
    .line 32
    :cond_0
    iget-object p1, p0, Lyu;->z:Lae0;

    .line 33
    .line 34
    iget-object v0, p1, Lae0;->c:Ljava/util/ArrayList;

    .line 35
    .line 36
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 37
    .line 38
    .line 39
    move-result v3

    .line 40
    const/4 v4, 0x0

    .line 41
    invoke-virtual {p1, v4, v3}, Lae0;->f(II)V

    .line 42
    .line 43
    .line 44
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 45
    .line 46
    .line 47
    move-result v0

    .line 48
    invoke-virtual {p1, v0, v2, v1}, Lae0;->a(ILjava/util/ArrayList;Lrs0;)Lzx0;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    invoke-virtual {p0, p1, v4}, Lyu;->v(Lzx0;Z)V

    .line 53
    .line 54
    .line 55
    return-void
.end method

.method public final handleMessage(Landroid/os/Message;)Z
    .locals 17

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v11, p1

    .line 4
    .line 5
    const-string v12, "Playback error"

    .line 6
    .line 7
    const-string v13, "ExoPlayerImplInternal"

    .line 8
    .line 9
    const/4 v2, 0x2

    .line 10
    const/16 v3, 0x3e8

    .line 11
    .line 12
    const/4 v4, 0x4

    .line 13
    const/4 v14, 0x0

    .line 14
    const/4 v15, 0x1

    .line 15
    :try_start_0
    iget v0, v11, Landroid/os/Message;->what:I

    .line 16
    .line 17
    const/4 v5, 0x0

    .line 18
    packed-switch v0, :pswitch_data_0

    .line 19
    .line 20
    .line 21
    return v14

    .line 22
    :pswitch_0
    iget v0, v11, Landroid/os/Message;->arg1:I

    .line 23
    .line 24
    invoke-virtual {v1, v0}, Lyu;->d0(I)V

    .line 25
    .line 26
    .line 27
    goto/16 :goto_14

    .line 28
    .line 29
    :catch_0
    move-exception v0

    .line 30
    goto/16 :goto_6

    .line 31
    .line 32
    :catch_1
    move-exception v0

    .line 33
    goto/16 :goto_7

    .line 34
    .line 35
    :catch_2
    move-exception v0

    .line 36
    goto/16 :goto_8

    .line 37
    .line 38
    :catch_3
    move-exception v0

    .line 39
    goto/16 :goto_9

    .line 40
    .line 41
    :catch_4
    move-exception v0

    .line 42
    goto/16 :goto_a

    .line 43
    .line 44
    :catch_5
    move-exception v0

    .line 45
    goto/16 :goto_d

    .line 46
    .line 47
    :catch_6
    move-exception v0

    .line 48
    goto/16 :goto_e

    .line 49
    .line 50
    :pswitch_1
    iget-object v0, v11, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 51
    .line 52
    check-cast v0, Lsu;

    .line 53
    .line 54
    invoke-virtual {v1, v0}, Lyu;->g0(Lsu;)V

    .line 55
    .line 56
    .line 57
    goto/16 :goto_14

    .line 58
    .line 59
    :pswitch_2
    iget-object v0, v11, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 60
    .line 61
    check-cast v0, Lir0;

    .line 62
    .line 63
    invoke-virtual {v1, v0}, Lyu;->n0(Lir0;)V

    .line 64
    .line 65
    .line 66
    goto/16 :goto_14

    .line 67
    .line 68
    :pswitch_3
    iput-boolean v14, v1, Lyu;->M:Z

    .line 69
    .line 70
    iget-object v0, v1, Lyu;->N:Lxu;

    .line 71
    .line 72
    if-eqz v0, :cond_19

    .line 73
    .line 74
    invoke-virtual {v1, v0}, Lyu;->X(Lxu;)V

    .line 75
    .line 76
    .line 77
    iput-object v5, v1, Lyu;->N:Lxu;

    .line 78
    .line 79
    goto/16 :goto_14

    .line 80
    .line 81
    :pswitch_4
    iget-object v0, v11, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 82
    .line 83
    check-cast v0, Ljava/lang/Boolean;

    .line 84
    .line 85
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 86
    .line 87
    .line 88
    move-result v0

    .line 89
    invoke-virtual {v1, v0}, Lyu;->m0(Z)V

    .line 90
    .line 91
    .line 92
    goto/16 :goto_14

    .line 93
    .line 94
    :pswitch_5
    iget-object v0, v11, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 95
    .line 96
    check-cast v0, Lq11;

    .line 97
    .line 98
    invoke-virtual {v1, v0}, Lyu;->s0(Lq11;)V

    .line 99
    .line 100
    .line 101
    goto/16 :goto_14

    .line 102
    .line 103
    :pswitch_6
    invoke-virtual {v1}, Lyu;->r()V

    .line 104
    .line 105
    .line 106
    goto/16 :goto_14

    .line 107
    .line 108
    :pswitch_7
    iget v0, v11, Landroid/os/Message;->arg1:I

    .line 109
    .line 110
    invoke-virtual {v1, v0}, Lyu;->q(I)V

    .line 111
    .line 112
    .line 113
    goto/16 :goto_14

    .line 114
    .line 115
    :pswitch_8
    iget-object v0, v11, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 116
    .line 117
    check-cast v0, Ljava/lang/Float;

    .line 118
    .line 119
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    .line 120
    .line 121
    .line 122
    move-result v0

    .line 123
    invoke-virtual {v1, v0}, Lyu;->u0(F)V

    .line 124
    .line 125
    .line 126
    goto/16 :goto_14

    .line 127
    .line 128
    :pswitch_9
    iget-object v0, v11, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 129
    .line 130
    check-cast v0, Lz7;

    .line 131
    .line 132
    iget v5, v11, Landroid/os/Message;->arg1:I

    .line 133
    .line 134
    if-eqz v5, :cond_0

    .line 135
    .line 136
    move v5, v15

    .line 137
    goto :goto_0

    .line 138
    :cond_0
    move v5, v14

    .line 139
    :goto_0
    invoke-virtual {v1, v0, v5}, Lyu;->c0(Lz7;Z)V

    .line 140
    .line 141
    .line 142
    goto/16 :goto_14

    .line 143
    .line 144
    :pswitch_a
    iget-object v0, v11, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 145
    .line 146
    check-cast v0, Landroid/util/Pair;

    .line 147
    .line 148
    iget-object v5, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 149
    .line 150
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 151
    .line 152
    check-cast v0, Lxi;

    .line 153
    .line 154
    invoke-virtual {v1, v5, v0}, Lyu;->t0(Ljava/lang/Object;Lxi;)V

    .line 155
    .line 156
    .line 157
    goto/16 :goto_14

    .line 158
    .line 159
    :pswitch_b
    invoke-virtual {v1}, Lyu;->K()V

    .line 160
    .line 161
    .line 162
    goto/16 :goto_14

    .line 163
    .line 164
    :pswitch_c
    iget-object v0, v11, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 165
    .line 166
    check-cast v0, Lcu;

    .line 167
    .line 168
    invoke-virtual {v1, v0}, Lyu;->k0(Lcu;)V

    .line 169
    .line 170
    .line 171
    goto/16 :goto_14

    .line 172
    .line 173
    :pswitch_d
    iget v0, v11, Landroid/os/Message;->arg1:I

    .line 174
    .line 175
    iget v5, v11, Landroid/os/Message;->arg2:I

    .line 176
    .line 177
    iget-object v6, v11, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 178
    .line 179
    check-cast v6, Ljava/util/List;

    .line 180
    .line 181
    invoke-virtual {v1, v0, v5, v6}, Lyu;->C0(IILjava/util/List;)V

    .line 182
    .line 183
    .line 184
    goto/16 :goto_14

    .line 185
    .line 186
    :pswitch_e
    invoke-virtual {v1}, Lyu;->O()V

    .line 187
    .line 188
    .line 189
    invoke-virtual {v1, v15}, Lyu;->W(Z)V

    .line 190
    .line 191
    .line 192
    goto/16 :goto_14

    .line 193
    .line 194
    :pswitch_f
    invoke-virtual {v1}, Lyu;->f()V

    .line 195
    .line 196
    .line 197
    goto/16 :goto_14

    .line 198
    .line 199
    :pswitch_10
    iget v0, v11, Landroid/os/Message;->arg1:I

    .line 200
    .line 201
    if-eqz v0, :cond_1

    .line 202
    .line 203
    move v0, v15

    .line 204
    goto :goto_1

    .line 205
    :cond_1
    move v0, v14

    .line 206
    :goto_1
    invoke-virtual {v1, v0}, Lyu;->e0(Z)V

    .line 207
    .line 208
    .line 209
    goto/16 :goto_14

    .line 210
    .line 211
    :pswitch_11
    iget v0, v11, Landroid/os/Message;->arg1:I

    .line 212
    .line 213
    if-eqz v0, :cond_2

    .line 214
    .line 215
    move v0, v15

    .line 216
    goto :goto_2

    .line 217
    :cond_2
    move v0, v14

    .line 218
    :goto_2
    invoke-virtual {v1, v0}, Lyu;->i0(Z)V

    .line 219
    .line 220
    .line 221
    goto/16 :goto_14

    .line 222
    .line 223
    :pswitch_12
    invoke-virtual {v1}, Lyu;->I()V

    .line 224
    .line 225
    .line 226
    goto/16 :goto_14

    .line 227
    .line 228
    :pswitch_13
    iget-object v0, v11, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 229
    .line 230
    check-cast v0, Lrs0;

    .line 231
    .line 232
    invoke-virtual {v1, v0}, Lyu;->q0(Lrs0;)V

    .line 233
    .line 234
    .line 235
    goto/16 :goto_14

    .line 236
    .line 237
    :pswitch_14
    iget v0, v11, Landroid/os/Message;->arg1:I

    .line 238
    .line 239
    iget v5, v11, Landroid/os/Message;->arg2:I

    .line 240
    .line 241
    iget-object v6, v11, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 242
    .line 243
    check-cast v6, Lrs0;

    .line 244
    .line 245
    invoke-virtual {v1, v0, v5, v6}, Lyu;->N(IILrs0;)V

    .line 246
    .line 247
    .line 248
    goto/16 :goto_14

    .line 249
    .line 250
    :pswitch_15
    iget-object v0, v11, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 251
    .line 252
    invoke-static {v0}, Lyh;->q(Ljava/lang/Object;)V

    .line 253
    .line 254
    .line 255
    invoke-virtual {v1}, Lyu;->J()V

    .line 256
    .line 257
    .line 258
    throw v5

    .line 259
    :pswitch_16
    iget-object v0, v11, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 260
    .line 261
    check-cast v0, Luu;

    .line 262
    .line 263
    iget v5, v11, Landroid/os/Message;->arg1:I

    .line 264
    .line 265
    invoke-virtual {v1, v0, v5}, Lyu;->a(Luu;I)V

    .line 266
    .line 267
    .line 268
    goto/16 :goto_14

    .line 269
    .line 270
    :pswitch_17
    iget-object v0, v11, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 271
    .line 272
    check-cast v0, Luu;

    .line 273
    .line 274
    invoke-virtual {v1, v0}, Lyu;->h0(Luu;)V

    .line 275
    .line 276
    .line 277
    goto/16 :goto_14

    .line 278
    .line 279
    :pswitch_18
    iget-object v0, v11, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 280
    .line 281
    check-cast v0, Lfk0;

    .line 282
    .line 283
    iget v5, v0, Lfk0;->a:F

    .line 284
    .line 285
    invoke-virtual {v1, v0, v5, v15, v14}, Lyu;->x(Lfk0;FZZ)V

    .line 286
    .line 287
    .line 288
    goto/16 :goto_14

    .line 289
    .line 290
    :pswitch_19
    iget-object v0, v11, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 291
    .line 292
    check-cast v0, Luk0;

    .line 293
    .line 294
    invoke-virtual {v1, v0}, Lyu;->a0(Luk0;)V

    .line 295
    .line 296
    .line 297
    goto/16 :goto_14

    .line 298
    .line 299
    :pswitch_1a
    iget-object v0, v11, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 300
    .line 301
    check-cast v0, Luk0;

    .line 302
    .line 303
    invoke-virtual {v1, v0}, Lyu;->Z(Luk0;)V

    .line 304
    .line 305
    .line 306
    goto/16 :goto_14

    .line 307
    .line 308
    :pswitch_1b
    iget v0, v11, Landroid/os/Message;->arg1:I

    .line 309
    .line 310
    if-eqz v0, :cond_3

    .line 311
    .line 312
    move v0, v15

    .line 313
    goto :goto_3

    .line 314
    :cond_3
    move v0, v14

    .line 315
    :goto_3
    iget-object v5, v11, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 316
    .line 317
    check-cast v5, Lxi;

    .line 318
    .line 319
    invoke-virtual {v1, v0, v5}, Lyu;->f0(ZLxi;)V

    .line 320
    .line 321
    .line 322
    goto/16 :goto_14

    .line 323
    .line 324
    :pswitch_1c
    iget v0, v11, Landroid/os/Message;->arg1:I

    .line 325
    .line 326
    if-eqz v0, :cond_4

    .line 327
    .line 328
    move v0, v15

    .line 329
    goto :goto_4

    .line 330
    :cond_4
    move v0, v14

    .line 331
    :goto_4
    invoke-virtual {v1, v0}, Lyu;->p0(Z)V

    .line 332
    .line 333
    .line 334
    goto/16 :goto_14

    .line 335
    .line 336
    :pswitch_1d
    iget v0, v11, Landroid/os/Message;->arg1:I

    .line 337
    .line 338
    invoke-virtual {v1, v0}, Lyu;->l0(I)V

    .line 339
    .line 340
    .line 341
    goto/16 :goto_14

    .line 342
    .line 343
    :pswitch_1e
    iget-object v0, v11, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 344
    .line 345
    check-cast v0, Lfz0;

    .line 346
    .line 347
    iget-object v5, v1, Lyu;->l:Lto;

    .line 348
    .line 349
    invoke-virtual {v5, v0}, Lto;->i(Lfz0;)V

    .line 350
    .line 351
    .line 352
    invoke-virtual {v1}, Lyu;->O()V

    .line 353
    .line 354
    .line 355
    goto/16 :goto_14

    .line 356
    .line 357
    :pswitch_1f
    iget-object v0, v11, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 358
    .line 359
    check-cast v0, Lid0;

    .line 360
    .line 361
    invoke-virtual {v1, v0}, Lyu;->s(Lid0;)V

    .line 362
    .line 363
    .line 364
    goto/16 :goto_14

    .line 365
    .line 366
    :pswitch_20
    iget-object v0, v11, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 367
    .line 368
    check-cast v0, Lid0;

    .line 369
    .line 370
    invoke-virtual {v1, v0}, Lyu;->w(Lid0;)V

    .line 371
    .line 372
    .line 373
    goto/16 :goto_14

    .line 374
    .line 375
    :pswitch_21
    iget-object v0, v11, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 376
    .line 377
    check-cast v0, Lxi;

    .line 378
    .line 379
    invoke-virtual {v1, v0}, Lyu;->L(Lxi;)V

    .line 380
    .line 381
    .line 382
    return v15

    .line 383
    :pswitch_22
    invoke-virtual {v1, v14, v15}, Lyu;->y0(ZZ)V

    .line 384
    .line 385
    .line 386
    goto/16 :goto_14

    .line 387
    .line 388
    :pswitch_23
    iget-object v0, v11, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 389
    .line 390
    check-cast v0, Lxr0;

    .line 391
    .line 392
    invoke-virtual {v1, v0}, Lyu;->o0(Lxr0;)V

    .line 393
    .line 394
    .line 395
    goto/16 :goto_14

    .line 396
    .line 397
    :pswitch_24
    iget-object v0, v11, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 398
    .line 399
    check-cast v0, Lfk0;

    .line 400
    .line 401
    invoke-virtual {v1, v0}, Lyu;->j0(Lfk0;)V

    .line 402
    .line 403
    .line 404
    goto/16 :goto_14

    .line 405
    .line 406
    :pswitch_25
    iget-object v0, v11, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 407
    .line 408
    check-cast v0, Lxu;

    .line 409
    .line 410
    invoke-virtual {v1, v0}, Lyu;->X(Lxu;)V

    .line 411
    .line 412
    .line 413
    goto/16 :goto_14

    .line 414
    .line 415
    :pswitch_26
    invoke-virtual {v1}, Lyu;->j()V

    .line 416
    .line 417
    .line 418
    goto/16 :goto_14

    .line 419
    .line 420
    :pswitch_27
    iget v0, v11, Landroid/os/Message;->arg1:I

    .line 421
    .line 422
    if-eqz v0, :cond_5

    .line 423
    .line 424
    move v0, v15

    .line 425
    goto :goto_5

    .line 426
    :cond_5
    move v0, v14

    .line 427
    :goto_5
    iget v5, v11, Landroid/os/Message;->arg2:I

    .line 428
    .line 429
    shr-int/lit8 v6, v5, 0x4

    .line 430
    .line 431
    and-int/lit8 v5, v5, 0xf

    .line 432
    .line 433
    iget-object v7, v1, Lyu;->Q:Lvu;

    .line 434
    .line 435
    invoke-virtual {v7, v15}, Lvu;->c(I)V

    .line 436
    .line 437
    .line 438
    iget-object v7, v1, Lyu;->H:Lm8;

    .line 439
    .line 440
    iget-object v8, v1, Lyu;->P:Ldk0;

    .line 441
    .line 442
    iget v8, v8, Ldk0;->e:I

    .line 443
    .line 444
    invoke-virtual {v7, v8, v0}, Lm8;->c(IZ)I

    .line 445
    .line 446
    .line 447
    move-result v7

    .line 448
    invoke-virtual {v1, v7, v6, v5, v0}, Lyu;->D0(IIIZ)V
    :try_end_0
    .catch Lzt; {:try_start_0 .. :try_end_0} :catch_6
    .catch Lhq; {:try_start_0 .. :try_end_0} :catch_5
    .catch Lkj0; {:try_start_0 .. :try_end_0} :catch_4
    .catch Lyl; {:try_start_0 .. :try_end_0} :catch_3
    .catch Lcd; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 449
    .line 450
    .line 451
    goto/16 :goto_14

    .line 452
    .line 453
    :goto_6
    instance-of v4, v0, Ljava/lang/IllegalStateException;

    .line 454
    .line 455
    if-nez v4, :cond_6

    .line 456
    .line 457
    instance-of v4, v0, Ljava/lang/IllegalArgumentException;

    .line 458
    .line 459
    if-eqz v4, :cond_7

    .line 460
    .line 461
    :cond_6
    const/16 v3, 0x3ec

    .line 462
    .line 463
    :cond_7
    new-instance v4, Lzt;

    .line 464
    .line 465
    invoke-direct {v4, v2, v0, v3}, Lzt;-><init>(ILjava/lang/Exception;I)V

    .line 466
    .line 467
    .line 468
    invoke-static {v13, v12, v4}, Lou1;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 469
    .line 470
    .line 471
    invoke-virtual {v1, v15, v14}, Lyu;->y0(ZZ)V

    .line 472
    .line 473
    .line 474
    iget-object v0, v1, Lyu;->P:Ldk0;

    .line 475
    .line 476
    invoke-virtual {v0, v4}, Ldk0;->f(Lzt;)Ldk0;

    .line 477
    .line 478
    .line 479
    move-result-object v0

    .line 480
    iput-object v0, v1, Lyu;->P:Ldk0;

    .line 481
    .line 482
    goto/16 :goto_14

    .line 483
    .line 484
    :goto_7
    const/16 v2, 0x7d0

    .line 485
    .line 486
    invoke-virtual {v1, v0, v2}, Lyu;->t(Ljava/io/IOException;I)V

    .line 487
    .line 488
    .line 489
    goto/16 :goto_14

    .line 490
    .line 491
    :goto_8
    const/16 v2, 0x3ea

    .line 492
    .line 493
    invoke-virtual {v1, v0, v2}, Lyu;->t(Ljava/io/IOException;I)V

    .line 494
    .line 495
    .line 496
    goto/16 :goto_14

    .line 497
    .line 498
    :goto_9
    iget v2, v0, Lyl;->c:I

    .line 499
    .line 500
    invoke-virtual {v1, v0, v2}, Lyu;->t(Ljava/io/IOException;I)V

    .line 501
    .line 502
    .line 503
    goto/16 :goto_14

    .line 504
    .line 505
    :goto_a
    iget-boolean v2, v0, Lkj0;->c:Z

    .line 506
    .line 507
    iget v5, v0, Lkj0;->j:I

    .line 508
    .line 509
    if-ne v5, v15, :cond_9

    .line 510
    .line 511
    if-eqz v2, :cond_8

    .line 512
    .line 513
    const/16 v2, 0xbb9

    .line 514
    .line 515
    :goto_b
    move v3, v2

    .line 516
    goto :goto_c

    .line 517
    :cond_8
    const/16 v2, 0xbbb

    .line 518
    .line 519
    goto :goto_b

    .line 520
    :cond_9
    if-ne v5, v4, :cond_b

    .line 521
    .line 522
    if-eqz v2, :cond_a

    .line 523
    .line 524
    const/16 v2, 0xbba

    .line 525
    .line 526
    goto :goto_b

    .line 527
    :cond_a
    const/16 v2, 0xbbc

    .line 528
    .line 529
    goto :goto_b

    .line 530
    :cond_b
    :goto_c
    invoke-virtual {v1, v0, v3}, Lyu;->t(Ljava/io/IOException;I)V

    .line 531
    .line 532
    .line 533
    goto/16 :goto_14

    .line 534
    .line 535
    :goto_d
    iget v2, v0, Lhq;->c:I

    .line 536
    .line 537
    invoke-virtual {v1, v0, v2}, Lyu;->t(Ljava/io/IOException;I)V

    .line 538
    .line 539
    .line 540
    goto/16 :goto_14

    .line 541
    .line 542
    :goto_e
    iget v3, v0, Lzt;->k:I

    .line 543
    .line 544
    iget-object v5, v1, Lyu;->y:Lld0;

    .line 545
    .line 546
    if-ne v3, v15, :cond_e

    .line 547
    .line 548
    iget-object v3, v0, Lzt;->p:Lmd0;

    .line 549
    .line 550
    if-nez v3, :cond_e

    .line 551
    .line 552
    iget-object v3, v1, Lyu;->c:[Luo0;

    .line 553
    .line 554
    iget v6, v0, Lzt;->m:I

    .line 555
    .line 556
    aget-object v3, v3, v6

    .line 557
    .line 558
    invoke-virtual {v5}, Lld0;->k()Ljd0;

    .line 559
    .line 560
    .line 561
    move-result-object v6

    .line 562
    :goto_f
    if-eqz v6, :cond_c

    .line 563
    .line 564
    invoke-virtual {v3, v6}, Luo0;->j(Ljd0;)Z

    .line 565
    .line 566
    .line 567
    move-result v7

    .line 568
    if-nez v7, :cond_c

    .line 569
    .line 570
    iget-object v6, v6, Ljd0;->m:Ljd0;

    .line 571
    .line 572
    goto :goto_f

    .line 573
    :cond_c
    if-nez v6, :cond_d

    .line 574
    .line 575
    invoke-virtual {v5}, Lld0;->d()Ljd0;

    .line 576
    .line 577
    .line 578
    move-result-object v6

    .line 579
    :cond_d
    if-eqz v6, :cond_e

    .line 580
    .line 581
    iget-object v3, v6, Ljd0;->g:Lkd0;

    .line 582
    .line 583
    iget-object v3, v3, Lkd0;->a:Lmd0;

    .line 584
    .line 585
    invoke-virtual {v0, v3}, Lzt;->a(Lmd0;)Lzt;

    .line 586
    .line 587
    .line 588
    move-result-object v0

    .line 589
    :cond_e
    iget v3, v0, Lzt;->m:I

    .line 590
    .line 591
    iget v6, v0, Lzt;->k:I

    .line 592
    .line 593
    iget-object v7, v1, Lyu;->o:Ltw0;

    .line 594
    .line 595
    if-ne v6, v15, :cond_10

    .line 596
    .line 597
    iget-object v6, v0, Lzt;->p:Lmd0;

    .line 598
    .line 599
    if-eqz v6, :cond_10

    .line 600
    .line 601
    invoke-virtual {v1, v3, v6}, Lyu;->B(ILmd0;)Z

    .line 602
    .line 603
    .line 604
    move-result v6

    .line 605
    if-eqz v6, :cond_10

    .line 606
    .line 607
    iput-boolean v15, v1, Lyu;->m0:Z

    .line 608
    .line 609
    invoke-virtual {v1}, Lyu;->g()V

    .line 610
    .line 611
    .line 612
    invoke-virtual {v5, v3}, Lld0;->l(I)Ljd0;

    .line 613
    .line 614
    .line 615
    move-result-object v0

    .line 616
    invoke-virtual {v5}, Lld0;->k()Ljd0;

    .line 617
    .line 618
    .line 619
    move-result-object v3

    .line 620
    invoke-virtual {v5}, Lld0;->k()Ljd0;

    .line 621
    .line 622
    .line 623
    move-result-object v6

    .line 624
    if-eq v6, v0, :cond_f

    .line 625
    .line 626
    :goto_10
    if-eqz v3, :cond_f

    .line 627
    .line 628
    iget-object v6, v3, Ljd0;->m:Ljd0;

    .line 629
    .line 630
    if-eq v6, v0, :cond_f

    .line 631
    .line 632
    move-object v3, v6

    .line 633
    goto :goto_10

    .line 634
    :cond_f
    invoke-virtual {v5, v3}, Lld0;->t(Ljd0;)I

    .line 635
    .line 636
    .line 637
    iget-object v0, v1, Lyu;->P:Ldk0;

    .line 638
    .line 639
    iget v0, v0, Ldk0;->e:I

    .line 640
    .line 641
    if-eq v0, v4, :cond_19

    .line 642
    .line 643
    invoke-virtual {v1}, Lyu;->D()V

    .line 644
    .line 645
    .line 646
    invoke-virtual {v7, v2}, Ltw0;->g(I)V

    .line 647
    .line 648
    .line 649
    goto/16 :goto_14

    .line 650
    .line 651
    :cond_10
    iget-object v2, v1, Lyu;->i0:Lzt;

    .line 652
    .line 653
    if-eqz v2, :cond_11

    .line 654
    .line 655
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 656
    .line 657
    .line 658
    iget-object v0, v1, Lyu;->i0:Lzt;

    .line 659
    .line 660
    :cond_11
    iget v2, v0, Lzt;->k:I

    .line 661
    .line 662
    if-ne v2, v15, :cond_15

    .line 663
    .line 664
    invoke-virtual {v5}, Lld0;->k()Ljd0;

    .line 665
    .line 666
    .line 667
    move-result-object v2

    .line 668
    invoke-virtual {v5}, Lld0;->f()Ljd0;

    .line 669
    .line 670
    .line 671
    move-result-object v3

    .line 672
    if-eq v2, v3, :cond_15

    .line 673
    .line 674
    invoke-virtual {v5}, Lld0;->k()Ljd0;

    .line 675
    .line 676
    .line 677
    move-result-object v2

    .line 678
    :goto_11
    if-eqz v2, :cond_12

    .line 679
    .line 680
    iget-object v3, v2, Ljd0;->g:Lkd0;

    .line 681
    .line 682
    iget-object v3, v3, Lkd0;->a:Lmd0;

    .line 683
    .line 684
    iget-object v4, v0, Lzt;->p:Lmd0;

    .line 685
    .line 686
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 687
    .line 688
    .line 689
    move-result v3

    .line 690
    if-nez v3, :cond_12

    .line 691
    .line 692
    iget-object v2, v2, Ljd0;->m:Ljd0;

    .line 693
    .line 694
    goto :goto_11

    .line 695
    :cond_12
    if-nez v2, :cond_13

    .line 696
    .line 697
    invoke-virtual {v5}, Lld0;->d()Ljd0;

    .line 698
    .line 699
    .line 700
    move-result-object v2

    .line 701
    :cond_13
    :goto_12
    invoke-virtual {v5}, Lld0;->k()Ljd0;

    .line 702
    .line 703
    .line 704
    move-result-object v3

    .line 705
    invoke-static {v3, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 706
    .line 707
    .line 708
    move-result v3

    .line 709
    if-nez v3, :cond_14

    .line 710
    .line 711
    invoke-virtual {v5}, Lld0;->a()Ljd0;

    .line 712
    .line 713
    .line 714
    goto :goto_12

    .line 715
    :cond_14
    invoke-virtual {v5}, Lld0;->k()Ljd0;

    .line 716
    .line 717
    .line 718
    move-result-object v2

    .line 719
    invoke-static {v2}, Lza2;->k(Ljd0;)V

    .line 720
    .line 721
    .line 722
    iget v3, v11, Landroid/os/Message;->what:I

    .line 723
    .line 724
    invoke-virtual {v1, v3}, Lyu;->F(I)V

    .line 725
    .line 726
    .line 727
    iget-object v2, v2, Ljd0;->g:Lkd0;

    .line 728
    .line 729
    iget-object v3, v2, Lkd0;->a:Lmd0;

    .line 730
    .line 731
    move-object v5, v3

    .line 732
    iget-wide v3, v2, Lkd0;->b:J

    .line 733
    .line 734
    iget-wide v8, v2, Lkd0;->d:J

    .line 735
    .line 736
    move-object v2, v5

    .line 737
    move-wide v5, v8

    .line 738
    const/4 v9, 0x1

    .line 739
    const/4 v10, 0x0

    .line 740
    move-object/from16 v16, v7

    .line 741
    .line 742
    move-wide v7, v3

    .line 743
    move-object/from16 v14, v16

    .line 744
    .line 745
    invoke-virtual/range {v1 .. v10}, Lyu;->y(Lmd0;JJJZI)Ldk0;

    .line 746
    .line 747
    .line 748
    move-result-object v2

    .line 749
    iput-object v2, v1, Lyu;->P:Ldk0;

    .line 750
    .line 751
    goto :goto_13

    .line 752
    :cond_15
    move-object v14, v7

    .line 753
    :goto_13
    iget-boolean v2, v0, Lzt;->q:Z

    .line 754
    .line 755
    if-eqz v2, :cond_18

    .line 756
    .line 757
    iget-object v2, v1, Lyu;->i0:Lzt;

    .line 758
    .line 759
    if-eqz v2, :cond_16

    .line 760
    .line 761
    iget v2, v0, Lck0;->c:I

    .line 762
    .line 763
    const/16 v3, 0x138c

    .line 764
    .line 765
    if-eq v2, v3, :cond_16

    .line 766
    .line 767
    const/16 v3, 0x138b

    .line 768
    .line 769
    if-ne v2, v3, :cond_18

    .line 770
    .line 771
    :cond_16
    const-string v2, "Recoverable renderer error"

    .line 772
    .line 773
    invoke-static {v13, v2, v0}, Lou1;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 774
    .line 775
    .line 776
    iget-object v2, v1, Lyu;->i0:Lzt;

    .line 777
    .line 778
    if-nez v2, :cond_17

    .line 779
    .line 780
    iput-object v0, v1, Lyu;->i0:Lzt;

    .line 781
    .line 782
    :cond_17
    const/16 v2, 0x19

    .line 783
    .line 784
    invoke-virtual {v14, v2, v0}, Ltw0;->b(ILjava/lang/Object;)Lsw0;

    .line 785
    .line 786
    .line 787
    move-result-object v0

    .line 788
    iget-object v2, v14, Ltw0;->a:Landroid/os/Handler;

    .line 789
    .line 790
    iget-object v3, v0, Lsw0;->a:Landroid/os/Message;

    .line 791
    .line 792
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 793
    .line 794
    .line 795
    invoke-virtual {v2, v3}, Landroid/os/Handler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    .line 796
    .line 797
    .line 798
    invoke-virtual {v0}, Lsw0;->a()V

    .line 799
    .line 800
    .line 801
    goto :goto_14

    .line 802
    :cond_18
    invoke-static {v13, v12, v0}, Lou1;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 803
    .line 804
    .line 805
    const/4 v2, 0x0

    .line 806
    invoke-virtual {v1, v15, v2}, Lyu;->y0(ZZ)V

    .line 807
    .line 808
    .line 809
    iget-object v2, v1, Lyu;->P:Ldk0;

    .line 810
    .line 811
    invoke-virtual {v2, v0}, Ldk0;->f(Lzt;)Ldk0;

    .line 812
    .line 813
    .line 814
    move-result-object v0

    .line 815
    iput-object v0, v1, Lyu;->P:Ldk0;

    .line 816
    .line 817
    :cond_19
    :goto_14
    iget v0, v11, Landroid/os/Message;->what:I

    .line 818
    .line 819
    invoke-virtual {v1, v0}, Lyu;->F(I)V

    .line 820
    .line 821
    .line 822
    return v15

    .line 823
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final i(JJLlw;Landroid/media/MediaFormat;)V
    .locals 0

    .line 1
    iget-boolean p1, p0, Lyu;->M:Z

    .line 2
    .line 3
    if-eqz p1, :cond_0

    .line 4
    .line 5
    iget-object p0, p0, Lyu;->o:Ltw0;

    .line 6
    .line 7
    const/16 p1, 0x25

    .line 8
    .line 9
    invoke-virtual {p0, p1}, Ltw0;->a(I)Lsw0;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    invoke-virtual {p0}, Lsw0;->b()V

    .line 14
    .line 15
    .line 16
    :cond_0
    return-void
.end method

.method public final i0(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lyu;->S:Z

    .line 2
    .line 3
    invoke-virtual {p0}, Lyu;->Q()V

    .line 4
    .line 5
    .line 6
    iget-boolean p1, p0, Lyu;->T:Z

    .line 7
    .line 8
    if-eqz p1, :cond_0

    .line 9
    .line 10
    invoke-virtual {p0}, Lyu;->A()Z

    .line 11
    .line 12
    .line 13
    move-result p1

    .line 14
    if-eqz p1, :cond_0

    .line 15
    .line 16
    const/4 p1, 0x1

    .line 17
    invoke-virtual {p0, p1}, Lyu;->W(Z)V

    .line 18
    .line 19
    .line 20
    const/4 p1, 0x0

    .line 21
    invoke-virtual {p0, p1}, Lyu;->u(Z)V

    .line 22
    .line 23
    .line 24
    :cond_0
    return-void
.end method

.method public final j()V
    .locals 31

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lyu;->w:Lrw0;

    .line 4
    .line 5
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 9
    .line 10
    .line 11
    move-result-wide v10

    .line 12
    iget-object v1, v0, Lyu;->o:Ltw0;

    .line 13
    .line 14
    const/4 v12, 0x2

    .line 15
    invoke-virtual {v1, v12}, Ltw0;->f(I)V

    .line 16
    .line 17
    .line 18
    iget-object v1, v0, Lyu;->P:Ldk0;

    .line 19
    .line 20
    iget v2, v1, Ldk0;->e:I

    .line 21
    .line 22
    const/4 v13, 0x1

    .line 23
    if-eq v2, v13, :cond_b3

    .line 24
    .line 25
    const/4 v14, 0x4

    .line 26
    if-ne v2, v14, :cond_0

    .line 27
    .line 28
    goto/16 :goto_59

    .line 29
    .line 30
    :cond_0
    iget-object v1, v1, Ldk0;->a:Lzx0;

    .line 31
    .line 32
    invoke-virtual {v1}, Lzx0;->p()Z

    .line 33
    .line 34
    .line 35
    move-result v1

    .line 36
    const/4 v8, 0x0

    .line 37
    const/4 v2, 0x0

    .line 38
    if-nez v1, :cond_1

    .line 39
    .line 40
    iget-object v1, v0, Lyu;->z:Lae0;

    .line 41
    .line 42
    iget-boolean v1, v1, Lae0;->l:Z

    .line 43
    .line 44
    if-nez v1, :cond_2

    .line 45
    .line 46
    :cond_1
    move-object v14, v8

    .line 47
    move-wide/from16 v27, v10

    .line 48
    .line 49
    const/4 v15, 0x3

    .line 50
    const-wide v19, -0x7fffffffffffffffL    # -4.9E-324

    .line 51
    .line 52
    .line 53
    .line 54
    .line 55
    goto/16 :goto_3d

    .line 56
    .line 57
    :cond_2
    iget-object v1, v0, Lyu;->y:Lld0;

    .line 58
    .line 59
    iget-wide v3, v0, Lyu;->e0:J

    .line 60
    .line 61
    invoke-virtual {v1, v3, v4}, Lld0;->s(J)V

    .line 62
    .line 63
    .line 64
    iget-object v1, v0, Lyu;->y:Lld0;

    .line 65
    .line 66
    iget-object v3, v1, Lld0;->l:Ljd0;

    .line 67
    .line 68
    const/16 v4, 0x8

    .line 69
    .line 70
    if-eqz v3, :cond_5

    .line 71
    .line 72
    iget-object v5, v3, Ljd0;->g:Lkd0;

    .line 73
    .line 74
    iget-boolean v5, v5, Lkd0;->i:Z

    .line 75
    .line 76
    if-nez v5, :cond_3

    .line 77
    .line 78
    invoke-virtual {v3}, Ljd0;->g()Z

    .line 79
    .line 80
    .line 81
    move-result v3

    .line 82
    if-eqz v3, :cond_3

    .line 83
    .line 84
    iget-object v3, v1, Lld0;->l:Ljd0;

    .line 85
    .line 86
    iget-object v3, v3, Ljd0;->g:Lkd0;

    .line 87
    .line 88
    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    .line 89
    .line 90
    .line 91
    .line 92
    .line 93
    iget-wide v6, v3, Lkd0;->e:J

    .line 94
    .line 95
    cmp-long v3, v6, v16

    .line 96
    .line 97
    if-eqz v3, :cond_4

    .line 98
    .line 99
    iget v1, v1, Lld0;->n:I

    .line 100
    .line 101
    const/16 v3, 0x64

    .line 102
    .line 103
    if-ge v1, v3, :cond_4

    .line 104
    .line 105
    goto :goto_0

    .line 106
    :cond_3
    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    .line 107
    .line 108
    .line 109
    .line 110
    .line 111
    :cond_4
    move-wide/from16 v27, v10

    .line 112
    .line 113
    goto/16 :goto_9

    .line 114
    .line 115
    :cond_5
    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    :goto_0
    iget-object v1, v0, Lyu;->y:Lld0;

    .line 121
    .line 122
    iget-wide v5, v0, Lyu;->e0:J

    .line 123
    .line 124
    iget-object v3, v0, Lyu;->P:Ldk0;

    .line 125
    .line 126
    iget-object v7, v1, Lld0;->l:Ljd0;

    .line 127
    .line 128
    if-nez v7, :cond_6

    .line 129
    .line 130
    iget-object v5, v3, Ldk0;->a:Lzx0;

    .line 131
    .line 132
    iget-object v6, v3, Ldk0;->b:Lmd0;

    .line 133
    .line 134
    move-wide/from16 v27, v10

    .line 135
    .line 136
    iget-wide v9, v3, Ldk0;->c:J

    .line 137
    .line 138
    iget-wide v11, v3, Ldk0;->s:J

    .line 139
    .line 140
    const-wide v25, -0x7fffffffffffffffL    # -4.9E-324

    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    move-object/from16 v18, v1

    .line 146
    .line 147
    move-object/from16 v19, v5

    .line 148
    .line 149
    move-object/from16 v20, v6

    .line 150
    .line 151
    move-wide/from16 v21, v9

    .line 152
    .line 153
    move-wide/from16 v23, v11

    .line 154
    .line 155
    invoke-virtual/range {v18 .. v26}, Lld0;->h(Lzx0;Lmd0;JJJ)Lkd0;

    .line 156
    .line 157
    .line 158
    move-result-object v1

    .line 159
    goto :goto_1

    .line 160
    :cond_6
    move-wide/from16 v27, v10

    .line 161
    .line 162
    iget-object v3, v3, Ldk0;->a:Lzx0;

    .line 163
    .line 164
    invoke-virtual {v1, v3, v7, v5, v6}, Lld0;->e(Lzx0;Ljd0;J)Lkd0;

    .line 165
    .line 166
    .line 167
    move-result-object v1

    .line 168
    :goto_1
    if-eqz v1, :cond_11

    .line 169
    .line 170
    iget-object v3, v0, Lyu;->y:Lld0;

    .line 171
    .line 172
    iget-object v5, v3, Lld0;->l:Ljd0;

    .line 173
    .line 174
    if-nez v5, :cond_7

    .line 175
    .line 176
    const-wide v5, 0xe8d4a51000L

    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    :goto_2
    move-wide/from16 v20, v5

    .line 182
    .line 183
    goto :goto_3

    .line 184
    :cond_7
    iget-wide v6, v5, Ljd0;->p:J

    .line 185
    .line 186
    iget-object v5, v5, Ljd0;->g:Lkd0;

    .line 187
    .line 188
    iget-wide v9, v5, Lkd0;->e:J

    .line 189
    .line 190
    add-long/2addr v6, v9

    .line 191
    iget-wide v9, v1, Lkd0;->b:J

    .line 192
    .line 193
    sub-long v5, v6, v9

    .line 194
    .line 195
    goto :goto_2

    .line 196
    :goto_3
    move v5, v2

    .line 197
    :goto_4
    iget-object v6, v3, Lld0;->q:Ljava/util/ArrayList;

    .line 198
    .line 199
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 200
    .line 201
    .line 202
    move-result v6

    .line 203
    if-ge v5, v6, :cond_a

    .line 204
    .line 205
    iget-object v6, v3, Lld0;->q:Ljava/util/ArrayList;

    .line 206
    .line 207
    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 208
    .line 209
    .line 210
    move-result-object v6

    .line 211
    check-cast v6, Ljd0;

    .line 212
    .line 213
    iget-object v6, v6, Ljd0;->g:Lkd0;

    .line 214
    .line 215
    iget-wide v9, v6, Lkd0;->e:J

    .line 216
    .line 217
    iget-wide v11, v1, Lkd0;->e:J

    .line 218
    .line 219
    cmp-long v7, v9, v16

    .line 220
    .line 221
    if-eqz v7, :cond_8

    .line 222
    .line 223
    cmp-long v7, v9, v11

    .line 224
    .line 225
    if-nez v7, :cond_9

    .line 226
    .line 227
    :cond_8
    iget-wide v9, v6, Lkd0;->b:J

    .line 228
    .line 229
    iget-wide v11, v1, Lkd0;->b:J

    .line 230
    .line 231
    cmp-long v7, v9, v11

    .line 232
    .line 233
    if-nez v7, :cond_9

    .line 234
    .line 235
    iget-object v6, v6, Lkd0;->a:Lmd0;

    .line 236
    .line 237
    iget-object v7, v1, Lkd0;->a:Lmd0;

    .line 238
    .line 239
    invoke-virtual {v6, v7}, Lmd0;->equals(Ljava/lang/Object;)Z

    .line 240
    .line 241
    .line 242
    move-result v6

    .line 243
    if-eqz v6, :cond_9

    .line 244
    .line 245
    iget-object v6, v3, Lld0;->q:Ljava/util/ArrayList;

    .line 246
    .line 247
    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 248
    .line 249
    .line 250
    move-result-object v5

    .line 251
    check-cast v5, Ljd0;

    .line 252
    .line 253
    goto :goto_5

    .line 254
    :cond_9
    add-int/lit8 v5, v5, 0x1

    .line 255
    .line 256
    goto :goto_4

    .line 257
    :cond_a
    move-object v5, v8

    .line 258
    :goto_5
    if-nez v5, :cond_b

    .line 259
    .line 260
    iget-object v5, v3, Lld0;->e:Laa;

    .line 261
    .line 262
    iget-object v5, v5, Laa;->j:Ljava/lang/Object;

    .line 263
    .line 264
    check-cast v5, Lyu;

    .line 265
    .line 266
    new-instance v18, Ljd0;

    .line 267
    .line 268
    iget-object v6, v5, Lyu;->j:[Lxc;

    .line 269
    .line 270
    iget-object v7, v5, Lyu;->l:Lto;

    .line 271
    .line 272
    iget-object v9, v5, Lyu;->n:Lun;

    .line 273
    .line 274
    iget-object v10, v5, Lyu;->C:Lsk0;

    .line 275
    .line 276
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 277
    .line 278
    .line 279
    new-instance v11, Lv6;

    .line 280
    .line 281
    invoke-direct {v11, v9, v10}, Lv6;-><init>(Lun;Lsk0;)V

    .line 282
    .line 283
    .line 284
    iget-object v9, v5, Lyu;->z:Lae0;

    .line 285
    .line 286
    iget-object v10, v5, Lyu;->m:Lgz0;

    .line 287
    .line 288
    iget-object v5, v5, Lyu;->k0:Lcu;

    .line 289
    .line 290
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 291
    .line 292
    .line 293
    move-object/from16 v25, v1

    .line 294
    .line 295
    move-object/from16 v19, v6

    .line 296
    .line 297
    move-object/from16 v22, v7

    .line 298
    .line 299
    move-object/from16 v24, v9

    .line 300
    .line 301
    move-object/from16 v26, v10

    .line 302
    .line 303
    move-object/from16 v23, v11

    .line 304
    .line 305
    invoke-direct/range {v18 .. v26}, Ljd0;-><init>([Lxc;JLto;Lv6;Lae0;Lkd0;Lgz0;)V

    .line 306
    .line 307
    .line 308
    move-object/from16 v5, v18

    .line 309
    .line 310
    goto :goto_6

    .line 311
    :cond_b
    move-wide/from16 v6, v20

    .line 312
    .line 313
    iput-object v1, v5, Ljd0;->g:Lkd0;

    .line 314
    .line 315
    iput-wide v6, v5, Ljd0;->p:J

    .line 316
    .line 317
    :goto_6
    iget-object v6, v3, Lld0;->l:Ljd0;

    .line 318
    .line 319
    if-eqz v6, :cond_d

    .line 320
    .line 321
    iget-object v7, v6, Ljd0;->m:Ljd0;

    .line 322
    .line 323
    if-ne v5, v7, :cond_c

    .line 324
    .line 325
    goto :goto_7

    .line 326
    :cond_c
    invoke-virtual {v6}, Ljd0;->b()V

    .line 327
    .line 328
    .line 329
    iput-object v5, v6, Ljd0;->m:Ljd0;

    .line 330
    .line 331
    invoke-virtual {v6}, Ljd0;->c()V

    .line 332
    .line 333
    .line 334
    goto :goto_7

    .line 335
    :cond_d
    iput-object v5, v3, Lld0;->i:Ljd0;

    .line 336
    .line 337
    iget-object v6, v3, Lld0;->j:[Ljd0;

    .line 338
    .line 339
    invoke-static {v6, v5}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 340
    .line 341
    .line 342
    iget-object v6, v3, Lld0;->k:[Ljd0;

    .line 343
    .line 344
    invoke-static {v6, v5}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 345
    .line 346
    .line 347
    :goto_7
    iput-object v8, v3, Lld0;->o:Ljava/lang/Object;

    .line 348
    .line 349
    iput-object v5, v3, Lld0;->l:Ljd0;

    .line 350
    .line 351
    iget v6, v3, Lld0;->n:I

    .line 352
    .line 353
    add-int/2addr v6, v13

    .line 354
    iput v6, v3, Lld0;->n:I

    .line 355
    .line 356
    invoke-virtual {v3}, Lld0;->r()V

    .line 357
    .line 358
    .line 359
    iget-boolean v3, v5, Ljd0;->d:Z

    .line 360
    .line 361
    if-nez v3, :cond_e

    .line 362
    .line 363
    iget-wide v6, v1, Lkd0;->b:J

    .line 364
    .line 365
    iput-boolean v13, v5, Ljd0;->d:Z

    .line 366
    .line 367
    iget-object v3, v5, Ljd0;->a:Lrb0;

    .line 368
    .line 369
    invoke-virtual {v3, v0, v6, v7}, Lrb0;->k(Lhd0;J)V

    .line 370
    .line 371
    .line 372
    goto :goto_8

    .line 373
    :cond_e
    iget-boolean v3, v5, Ljd0;->e:Z

    .line 374
    .line 375
    if-eqz v3, :cond_f

    .line 376
    .line 377
    iget-object v3, v0, Lyu;->o:Ltw0;

    .line 378
    .line 379
    iget-object v6, v5, Ljd0;->a:Lrb0;

    .line 380
    .line 381
    invoke-virtual {v3, v4, v6}, Ltw0;->b(ILjava/lang/Object;)Lsw0;

    .line 382
    .line 383
    .line 384
    move-result-object v3

    .line 385
    invoke-virtual {v3}, Lsw0;->b()V

    .line 386
    .line 387
    .line 388
    :cond_f
    :goto_8
    iget-object v3, v0, Lyu;->y:Lld0;

    .line 389
    .line 390
    iget-object v3, v3, Lld0;->i:Ljd0;

    .line 391
    .line 392
    if-ne v3, v5, :cond_10

    .line 393
    .line 394
    iget-wide v5, v1, Lkd0;->b:J

    .line 395
    .line 396
    invoke-virtual {v0, v5, v6, v13}, Lyu;->R(JZ)V

    .line 397
    .line 398
    .line 399
    :cond_10
    invoke-virtual {v0, v2}, Lyu;->u(Z)V

    .line 400
    .line 401
    .line 402
    :cond_11
    :goto_9
    iget-boolean v1, v0, Lyu;->W:Z

    .line 403
    .line 404
    if-eqz v1, :cond_12

    .line 405
    .line 406
    iget-object v1, v0, Lyu;->y:Lld0;

    .line 407
    .line 408
    iget-object v1, v1, Lld0;->l:Ljd0;

    .line 409
    .line 410
    invoke-static {v1}, Lyu;->z(Ljd0;)Z

    .line 411
    .line 412
    .line 413
    move-result v1

    .line 414
    iput-boolean v1, v0, Lyu;->W:Z

    .line 415
    .line 416
    invoke-virtual {v0}, Lyu;->A0()V

    .line 417
    .line 418
    .line 419
    goto :goto_a

    .line 420
    :cond_12
    invoke-virtual {v0}, Lyu;->D()V

    .line 421
    .line 422
    .line 423
    :goto_a
    iget-object v6, v0, Lyu;->y:Lld0;

    .line 424
    .line 425
    iget-boolean v1, v0, Lyu;->T:Z

    .line 426
    .line 427
    const-wide/32 v9, 0x989680

    .line 428
    .line 429
    .line 430
    if-nez v1, :cond_13

    .line 431
    .line 432
    iget-boolean v1, v0, Lyu;->G:Z

    .line 433
    .line 434
    if-eqz v1, :cond_13

    .line 435
    .line 436
    iget-boolean v1, v0, Lyu;->m0:Z

    .line 437
    .line 438
    if-nez v1, :cond_13

    .line 439
    .line 440
    invoke-virtual {v0}, Lyu;->d()Z

    .line 441
    .line 442
    .line 443
    move-result v1

    .line 444
    if-eqz v1, :cond_14

    .line 445
    .line 446
    :cond_13
    :goto_b
    move v12, v2

    .line 447
    move/from16 v18, v4

    .line 448
    .line 449
    goto/16 :goto_10

    .line 450
    .line 451
    :cond_14
    invoke-virtual {v6}, Lld0;->c()Ljd0;

    .line 452
    .line 453
    .line 454
    move-result-object v1

    .line 455
    if-eqz v1, :cond_13

    .line 456
    .line 457
    invoke-virtual {v6}, Lld0;->d()Ljd0;

    .line 458
    .line 459
    .line 460
    move-result-object v3

    .line 461
    if-eq v1, v3, :cond_15

    .line 462
    .line 463
    goto :goto_b

    .line 464
    :cond_15
    iget-object v1, v1, Ljd0;->m:Ljd0;

    .line 465
    .line 466
    if-eqz v1, :cond_13

    .line 467
    .line 468
    iget-boolean v3, v1, Ljd0;->e:Z

    .line 469
    .line 470
    if-nez v3, :cond_16

    .line 471
    .line 472
    goto :goto_b

    .line 473
    :cond_16
    invoke-static {v3}, Lza2;->p(Z)V

    .line 474
    .line 475
    .line 476
    invoke-virtual {v1}, Ljd0;->e()J

    .line 477
    .line 478
    .line 479
    move-result-wide v11

    .line 480
    iget-wide v2, v0, Lyu;->e0:J

    .line 481
    .line 482
    sub-long/2addr v11, v2

    .line 483
    long-to-float v2, v11

    .line 484
    iget-object v3, v0, Lyu;->u:Ldh;

    .line 485
    .line 486
    invoke-virtual {v3}, Ldh;->i()Lfk0;

    .line 487
    .line 488
    .line 489
    move-result-object v3

    .line 490
    iget v3, v3, Lfk0;->a:F

    .line 491
    .line 492
    div-float/2addr v2, v3

    .line 493
    float-to-long v2, v2

    .line 494
    cmp-long v2, v2, v9

    .line 495
    .line 496
    if-lez v2, :cond_17

    .line 497
    .line 498
    move/from16 v18, v4

    .line 499
    .line 500
    const/4 v12, 0x0

    .line 501
    goto/16 :goto_10

    .line 502
    .line 503
    :cond_17
    const/4 v2, 0x0

    .line 504
    :goto_c
    iget-object v3, v6, Lld0;->k:[Ljd0;

    .line 505
    .line 506
    array-length v5, v3

    .line 507
    if-ge v2, v5, :cond_18

    .line 508
    .line 509
    aget-object v5, v3, v2

    .line 510
    .line 511
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 512
    .line 513
    .line 514
    iget-object v5, v5, Ljd0;->m:Ljd0;

    .line 515
    .line 516
    aput-object v5, v3, v2

    .line 517
    .line 518
    invoke-virtual {v6}, Lld0;->r()V

    .line 519
    .line 520
    .line 521
    add-int/lit8 v2, v2, 0x1

    .line 522
    .line 523
    goto :goto_c

    .line 524
    :cond_18
    iget-object v7, v0, Lyu;->c:[Luo0;

    .line 525
    .line 526
    const/4 v2, 0x0

    .line 527
    invoke-virtual {v6}, Lld0;->c()Ljd0;

    .line 528
    .line 529
    .line 530
    move-result-object v1

    .line 531
    if-nez v1, :cond_19

    .line 532
    .line 533
    goto :goto_b

    .line 534
    :cond_19
    iget-object v11, v1, Ljd0;->o:Lgz0;

    .line 535
    .line 536
    move v3, v2

    .line 537
    :goto_d
    array-length v5, v7

    .line 538
    if-ge v2, v5, :cond_1d

    .line 539
    .line 540
    invoke-virtual {v11, v2}, Lgz0;->f(I)Z

    .line 541
    .line 542
    .line 543
    move-result v5

    .line 544
    if-eqz v5, :cond_1c

    .line 545
    .line 546
    aget-object v5, v7, v2

    .line 547
    .line 548
    iget-object v12, v5, Luo0;->c:Lqo0;

    .line 549
    .line 550
    if-eqz v12, :cond_1c

    .line 551
    .line 552
    invoke-virtual {v5}, Luo0;->h()Z

    .line 553
    .line 554
    .line 555
    move-result v5

    .line 556
    if-nez v5, :cond_1c

    .line 557
    .line 558
    aget-object v5, v7, v2

    .line 559
    .line 560
    invoke-virtual {v5}, Luo0;->h()Z

    .line 561
    .line 562
    .line 563
    move-result v12

    .line 564
    xor-int/2addr v12, v13

    .line 565
    invoke-static {v12}, Lza2;->p(Z)V

    .line 566
    .line 567
    .line 568
    iget-object v12, v5, Luo0;->a:Lqo0;

    .line 569
    .line 570
    invoke-static {v12}, Luo0;->l(Lqo0;)Z

    .line 571
    .line 572
    .line 573
    move-result v12

    .line 574
    if-eqz v12, :cond_1a

    .line 575
    .line 576
    const/4 v12, 0x3

    .line 577
    goto :goto_e

    .line 578
    :cond_1a
    iget-object v12, v5, Luo0;->c:Lqo0;

    .line 579
    .line 580
    if-eqz v12, :cond_1b

    .line 581
    .line 582
    invoke-static {v12}, Luo0;->l(Lqo0;)Z

    .line 583
    .line 584
    .line 585
    move-result v12

    .line 586
    if-eqz v12, :cond_1b

    .line 587
    .line 588
    move v12, v14

    .line 589
    goto :goto_e

    .line 590
    :cond_1b
    const/4 v12, 0x2

    .line 591
    :goto_e
    iput v12, v5, Luo0;->d:I

    .line 592
    .line 593
    move v5, v3

    .line 594
    const/4 v3, 0x0

    .line 595
    move v12, v4

    .line 596
    move/from16 v18, v5

    .line 597
    .line 598
    invoke-virtual {v1}, Ljd0;->e()J

    .line 599
    .line 600
    .line 601
    move-result-wide v4

    .line 602
    move/from16 v30, v18

    .line 603
    .line 604
    move/from16 v18, v12

    .line 605
    .line 606
    move/from16 v12, v30

    .line 607
    .line 608
    invoke-virtual/range {v0 .. v5}, Lyu;->k(Ljd0;IZJ)V

    .line 609
    .line 610
    .line 611
    goto :goto_f

    .line 612
    :cond_1c
    move v12, v3

    .line 613
    move/from16 v18, v4

    .line 614
    .line 615
    :goto_f
    add-int/lit8 v2, v2, 0x1

    .line 616
    .line 617
    move v3, v12

    .line 618
    move/from16 v4, v18

    .line 619
    .line 620
    goto :goto_d

    .line 621
    :cond_1d
    move v12, v3

    .line 622
    move/from16 v18, v4

    .line 623
    .line 624
    invoke-virtual {v0}, Lyu;->d()Z

    .line 625
    .line 626
    .line 627
    move-result v2

    .line 628
    if-eqz v2, :cond_1e

    .line 629
    .line 630
    iget-object v2, v1, Ljd0;->a:Lrb0;

    .line 631
    .line 632
    invoke-virtual {v2}, Lrb0;->i()J

    .line 633
    .line 634
    .line 635
    move-result-wide v2

    .line 636
    iput-wide v2, v0, Lyu;->l0:J

    .line 637
    .line 638
    invoke-virtual {v1}, Ljd0;->g()Z

    .line 639
    .line 640
    .line 641
    move-result v2

    .line 642
    if-nez v2, :cond_1e

    .line 643
    .line 644
    invoke-virtual {v6, v1}, Lld0;->t(Ljd0;)I

    .line 645
    .line 646
    .line 647
    invoke-virtual {v0, v12}, Lyu;->u(Z)V

    .line 648
    .line 649
    .line 650
    invoke-virtual {v0}, Lyu;->D()V

    .line 651
    .line 652
    .line 653
    :cond_1e
    :goto_10
    iget-boolean v11, v0, Lyu;->G:Z

    .line 654
    .line 655
    iget-object v1, v0, Lyu;->c:[Luo0;

    .line 656
    .line 657
    iget-object v2, v0, Lyu;->y:Lld0;

    .line 658
    .line 659
    invoke-virtual {v2}, Lld0;->d()Ljd0;

    .line 660
    .line 661
    .line 662
    move-result-object v3

    .line 663
    if-nez v3, :cond_20

    .line 664
    .line 665
    :cond_1f
    :goto_11
    move-wide/from16 v19, v16

    .line 666
    .line 667
    goto/16 :goto_1c

    .line 668
    .line 669
    :cond_20
    iget-object v6, v3, Ljd0;->m:Ljd0;

    .line 670
    .line 671
    if-eqz v6, :cond_21

    .line 672
    .line 673
    iget-boolean v6, v0, Lyu;->T:Z

    .line 674
    .line 675
    if-eqz v6, :cond_22

    .line 676
    .line 677
    :cond_21
    move-object v15, v1

    .line 678
    move-wide/from16 v19, v16

    .line 679
    .line 680
    const/4 v14, 0x3

    .line 681
    goto/16 :goto_20

    .line 682
    .line 683
    :cond_22
    invoke-virtual {v2}, Lld0;->d()Ljd0;

    .line 684
    .line 685
    .line 686
    move-result-object v6

    .line 687
    iget-boolean v7, v6, Ljd0;->e:Z

    .line 688
    .line 689
    if-nez v7, :cond_23

    .line 690
    .line 691
    goto :goto_11

    .line 692
    :cond_23
    iget-object v7, v0, Lyu;->c:[Luo0;

    .line 693
    .line 694
    array-length v4, v7

    .line 695
    move v5, v12

    .line 696
    :goto_12
    if-ge v5, v4, :cond_24

    .line 697
    .line 698
    aget-object v8, v7, v5

    .line 699
    .line 700
    move-wide/from16 v22, v9

    .line 701
    .line 702
    iget-object v9, v8, Luo0;->a:Lqo0;

    .line 703
    .line 704
    invoke-virtual {v8, v6, v9}, Luo0;->f(Ljd0;Lqo0;)Z

    .line 705
    .line 706
    .line 707
    move-result v9

    .line 708
    if-eqz v9, :cond_1f

    .line 709
    .line 710
    iget-object v9, v8, Luo0;->c:Lqo0;

    .line 711
    .line 712
    invoke-virtual {v8, v6, v9}, Luo0;->f(Ljd0;Lqo0;)Z

    .line 713
    .line 714
    .line 715
    move-result v8

    .line 716
    if-eqz v8, :cond_1f

    .line 717
    .line 718
    add-int/lit8 v5, v5, 0x1

    .line 719
    .line 720
    move-wide/from16 v9, v22

    .line 721
    .line 722
    const/4 v8, 0x0

    .line 723
    goto :goto_12

    .line 724
    :cond_24
    move-wide/from16 v22, v9

    .line 725
    .line 726
    invoke-virtual {v0}, Lyu;->d()Z

    .line 727
    .line 728
    .line 729
    move-result v4

    .line 730
    if-eqz v4, :cond_25

    .line 731
    .line 732
    invoke-virtual {v2}, Lld0;->c()Ljd0;

    .line 733
    .line 734
    .line 735
    move-result-object v4

    .line 736
    invoke-virtual {v2}, Lld0;->d()Ljd0;

    .line 737
    .line 738
    .line 739
    move-result-object v5

    .line 740
    invoke-static {v4, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 741
    .line 742
    .line 743
    move-result v4

    .line 744
    if-eqz v4, :cond_25

    .line 745
    .line 746
    goto :goto_11

    .line 747
    :cond_25
    iget-object v4, v3, Ljd0;->m:Ljd0;

    .line 748
    .line 749
    iget-boolean v5, v4, Ljd0;->e:Z

    .line 750
    .line 751
    if-nez v5, :cond_26

    .line 752
    .line 753
    iget-wide v5, v0, Lyu;->e0:J

    .line 754
    .line 755
    invoke-virtual {v4}, Ljd0;->e()J

    .line 756
    .line 757
    .line 758
    move-result-wide v7

    .line 759
    cmp-long v4, v5, v7

    .line 760
    .line 761
    if-gez v4, :cond_26

    .line 762
    .line 763
    goto :goto_11

    .line 764
    :cond_26
    iget-object v4, v3, Ljd0;->m:Ljd0;

    .line 765
    .line 766
    iget-boolean v5, v4, Ljd0;->e:Z

    .line 767
    .line 768
    if-eqz v5, :cond_27

    .line 769
    .line 770
    invoke-static {v5}, Lza2;->p(Z)V

    .line 771
    .line 772
    .line 773
    invoke-virtual {v4}, Ljd0;->e()J

    .line 774
    .line 775
    .line 776
    move-result-wide v4

    .line 777
    iget-wide v6, v0, Lyu;->e0:J

    .line 778
    .line 779
    sub-long/2addr v4, v6

    .line 780
    long-to-float v4, v4

    .line 781
    iget-object v5, v0, Lyu;->u:Ldh;

    .line 782
    .line 783
    invoke-virtual {v5}, Ldh;->i()Lfk0;

    .line 784
    .line 785
    .line 786
    move-result-object v5

    .line 787
    iget v5, v5, Lfk0;->a:F

    .line 788
    .line 789
    div-float/2addr v4, v5

    .line 790
    float-to-long v4, v4

    .line 791
    cmp-long v4, v4, v22

    .line 792
    .line 793
    if-lez v4, :cond_27

    .line 794
    .line 795
    goto/16 :goto_11

    .line 796
    .line 797
    :cond_27
    iget-object v8, v3, Ljd0;->o:Lgz0;

    .line 798
    .line 799
    move v4, v12

    .line 800
    :goto_13
    iget-object v5, v2, Lld0;->j:[Ljd0;

    .line 801
    .line 802
    array-length v6, v5

    .line 803
    if-ge v4, v6, :cond_29

    .line 804
    .line 805
    iget-object v6, v2, Lld0;->k:[Ljd0;

    .line 806
    .line 807
    aget-object v7, v6, v4

    .line 808
    .line 809
    aget-object v9, v5, v4

    .line 810
    .line 811
    invoke-static {v7, v9}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 812
    .line 813
    .line 814
    move-result v7

    .line 815
    if-eqz v7, :cond_28

    .line 816
    .line 817
    aget-object v7, v5, v4

    .line 818
    .line 819
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 820
    .line 821
    .line 822
    iget-object v7, v7, Ljd0;->m:Ljd0;

    .line 823
    .line 824
    aput-object v7, v6, v4

    .line 825
    .line 826
    :cond_28
    aget-object v6, v5, v4

    .line 827
    .line 828
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 829
    .line 830
    .line 831
    iget-object v6, v6, Ljd0;->m:Ljd0;

    .line 832
    .line 833
    aput-object v6, v5, v4

    .line 834
    .line 835
    invoke-virtual {v2}, Lld0;->r()V

    .line 836
    .line 837
    .line 838
    aget-object v5, v5, v4

    .line 839
    .line 840
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 841
    .line 842
    .line 843
    add-int/lit8 v4, v4, 0x1

    .line 844
    .line 845
    goto :goto_13

    .line 846
    :cond_29
    aget-object v9, v5, v12

    .line 847
    .line 848
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 849
    .line 850
    .line 851
    iget-object v10, v9, Ljd0;->o:Lgz0;

    .line 852
    .line 853
    iget-object v4, v0, Lyu;->P:Ldk0;

    .line 854
    .line 855
    iget-object v4, v4, Ldk0;->a:Lzx0;

    .line 856
    .line 857
    iget-object v5, v9, Ljd0;->g:Lkd0;

    .line 858
    .line 859
    iget-object v5, v5, Lkd0;->a:Lmd0;

    .line 860
    .line 861
    iget-object v3, v3, Ljd0;->g:Lkd0;

    .line 862
    .line 863
    iget-object v3, v3, Lkd0;->a:Lmd0;

    .line 864
    .line 865
    move-object v7, v2

    .line 866
    move-object v2, v5

    .line 867
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    .line 868
    .line 869
    .line 870
    .line 871
    .line 872
    move-object/from16 v22, v7

    .line 873
    .line 874
    const/4 v7, 0x0

    .line 875
    move-object/from16 v23, v1

    .line 876
    .line 877
    move-object v1, v4

    .line 878
    move-object v4, v3

    .line 879
    move-object v3, v1

    .line 880
    move-wide/from16 v12, v16

    .line 881
    .line 882
    move-object/from16 v29, v22

    .line 883
    .line 884
    move-object/from16 v15, v23

    .line 885
    .line 886
    invoke-virtual/range {v0 .. v7}, Lyu;->F0(Lzx0;Lmd0;Lzx0;Lmd0;JZ)V

    .line 887
    .line 888
    .line 889
    iget-boolean v1, v9, Ljd0;->e:Z

    .line 890
    .line 891
    const/4 v2, -0x2

    .line 892
    if-eqz v1, :cond_4d

    .line 893
    .line 894
    if-eqz v11, :cond_2a

    .line 895
    .line 896
    iget-wide v3, v0, Lyu;->l0:J

    .line 897
    .line 898
    cmp-long v1, v3, v12

    .line 899
    .line 900
    if-nez v1, :cond_2b

    .line 901
    .line 902
    :cond_2a
    iget-object v1, v9, Ljd0;->a:Lrb0;

    .line 903
    .line 904
    invoke-virtual {v1}, Lrb0;->i()J

    .line 905
    .line 906
    .line 907
    move-result-wide v3

    .line 908
    cmp-long v1, v3, v12

    .line 909
    .line 910
    if-eqz v1, :cond_4d

    .line 911
    .line 912
    :cond_2b
    iput-wide v12, v0, Lyu;->l0:J

    .line 913
    .line 914
    if-eqz v11, :cond_2c

    .line 915
    .line 916
    iget-boolean v1, v0, Lyu;->m0:Z

    .line 917
    .line 918
    if-nez v1, :cond_2c

    .line 919
    .line 920
    const/4 v1, 0x1

    .line 921
    goto :goto_14

    .line 922
    :cond_2c
    const/4 v1, 0x0

    .line 923
    :goto_14
    if-eqz v1, :cond_48

    .line 924
    .line 925
    const/4 v3, 0x0

    .line 926
    :goto_15
    array-length v4, v15

    .line 927
    if-ge v3, v4, :cond_48

    .line 928
    .line 929
    invoke-virtual {v10, v3}, Lgz0;->f(I)Z

    .line 930
    .line 931
    .line 932
    move-result v4

    .line 933
    iget-object v5, v10, Lgz0;->k:Ljava/lang/Object;

    .line 934
    .line 935
    check-cast v5, [Lzc;

    .line 936
    .line 937
    if-eqz v4, :cond_47

    .line 938
    .line 939
    aget-object v4, v15, v3

    .line 940
    .line 941
    invoke-virtual {v4}, Luo0;->e()I

    .line 942
    .line 943
    .line 944
    move-result v4

    .line 945
    if-ne v4, v2, :cond_2d

    .line 946
    .line 947
    goto/16 :goto_19

    .line 948
    .line 949
    :cond_2d
    aget-object v4, v5, v3

    .line 950
    .line 951
    iget-object v6, v4, Lzc;->d:[Llw;

    .line 952
    .line 953
    invoke-virtual {v4}, Lzc;->e()I

    .line 954
    .line 955
    .line 956
    move-result v4

    .line 957
    aget-object v4, v6, v4

    .line 958
    .line 959
    iget-object v4, v4, Llw;->o:Ljava/lang/String;

    .line 960
    .line 961
    aget-object v5, v5, v3

    .line 962
    .line 963
    iget-object v6, v5, Lzc;->d:[Llw;

    .line 964
    .line 965
    invoke-virtual {v5}, Lzc;->e()I

    .line 966
    .line 967
    .line 968
    move-result v5

    .line 969
    aget-object v5, v6, v5

    .line 970
    .line 971
    iget-object v5, v5, Llw;->k:Ljava/lang/String;

    .line 972
    .line 973
    sget-object v6, Lnf0;->a:Ljava/util/ArrayList;

    .line 974
    .line 975
    if-nez v4, :cond_2e

    .line 976
    .line 977
    goto/16 :goto_18

    .line 978
    .line 979
    :cond_2e
    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    .line 980
    .line 981
    .line 982
    move-result v6

    .line 983
    const/16 v7, 0x10

    .line 984
    .line 985
    sparse-switch v6, :sswitch_data_0

    .line 986
    .line 987
    .line 988
    :goto_16
    const/4 v4, -0x1

    .line 989
    goto/16 :goto_17

    .line 990
    .line 991
    :sswitch_0
    const-string v6, "audio/g711-mlaw"

    .line 992
    .line 993
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 994
    .line 995
    .line 996
    move-result v4

    .line 997
    if-nez v4, :cond_2f

    .line 998
    .line 999
    goto :goto_16

    .line 1000
    :cond_2f
    const/16 v4, 0x14

    .line 1001
    .line 1002
    goto/16 :goto_17

    .line 1003
    .line 1004
    :sswitch_1
    const-string v6, "audio/g711-alaw"

    .line 1005
    .line 1006
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1007
    .line 1008
    .line 1009
    move-result v4

    .line 1010
    if-nez v4, :cond_30

    .line 1011
    .line 1012
    goto :goto_16

    .line 1013
    :cond_30
    const/16 v4, 0x13

    .line 1014
    .line 1015
    goto/16 :goto_17

    .line 1016
    .line 1017
    :sswitch_2
    const-string v6, "application/x-scte35"

    .line 1018
    .line 1019
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1020
    .line 1021
    .line 1022
    move-result v4

    .line 1023
    if-nez v4, :cond_31

    .line 1024
    .line 1025
    goto :goto_16

    .line 1026
    :cond_31
    const/16 v4, 0x12

    .line 1027
    .line 1028
    goto/16 :goto_17

    .line 1029
    .line 1030
    :sswitch_3
    const-string v6, "audio/mpeg"

    .line 1031
    .line 1032
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1033
    .line 1034
    .line 1035
    move-result v4

    .line 1036
    if-nez v4, :cond_32

    .line 1037
    .line 1038
    goto :goto_16

    .line 1039
    :cond_32
    const/16 v4, 0x11

    .line 1040
    .line 1041
    goto/16 :goto_17

    .line 1042
    .line 1043
    :sswitch_4
    const-string v6, "audio/flac"

    .line 1044
    .line 1045
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1046
    .line 1047
    .line 1048
    move-result v4

    .line 1049
    if-nez v4, :cond_33

    .line 1050
    .line 1051
    goto :goto_16

    .line 1052
    :cond_33
    move v4, v7

    .line 1053
    goto/16 :goto_17

    .line 1054
    .line 1055
    :sswitch_5
    const-string v6, "audio/eac3"

    .line 1056
    .line 1057
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1058
    .line 1059
    .line 1060
    move-result v4

    .line 1061
    if-nez v4, :cond_34

    .line 1062
    .line 1063
    goto :goto_16

    .line 1064
    :cond_34
    const/16 v4, 0xf

    .line 1065
    .line 1066
    goto/16 :goto_17

    .line 1067
    .line 1068
    :sswitch_6
    const-string v6, "video/apv"

    .line 1069
    .line 1070
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1071
    .line 1072
    .line 1073
    move-result v4

    .line 1074
    if-nez v4, :cond_35

    .line 1075
    .line 1076
    goto :goto_16

    .line 1077
    :cond_35
    const/16 v4, 0xe

    .line 1078
    .line 1079
    goto/16 :goto_17

    .line 1080
    .line 1081
    :sswitch_7
    const-string v6, "application/x-emsg"

    .line 1082
    .line 1083
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1084
    .line 1085
    .line 1086
    move-result v4

    .line 1087
    if-nez v4, :cond_36

    .line 1088
    .line 1089
    goto :goto_16

    .line 1090
    :cond_36
    const/16 v4, 0xd

    .line 1091
    .line 1092
    goto/16 :goto_17

    .line 1093
    .line 1094
    :sswitch_8
    const-string v6, "application/x-itut-t35"

    .line 1095
    .line 1096
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1097
    .line 1098
    .line 1099
    move-result v4

    .line 1100
    if-nez v4, :cond_37

    .line 1101
    .line 1102
    goto :goto_16

    .line 1103
    :cond_37
    const/16 v4, 0xc

    .line 1104
    .line 1105
    goto/16 :goto_17

    .line 1106
    .line 1107
    :sswitch_9
    const-string v6, "application/x-media3-cues"

    .line 1108
    .line 1109
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1110
    .line 1111
    .line 1112
    move-result v4

    .line 1113
    if-nez v4, :cond_38

    .line 1114
    .line 1115
    goto :goto_16

    .line 1116
    :cond_38
    const/16 v4, 0xb

    .line 1117
    .line 1118
    goto/16 :goto_17

    .line 1119
    .line 1120
    :sswitch_a
    const-string v6, "audio/raw"

    .line 1121
    .line 1122
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1123
    .line 1124
    .line 1125
    move-result v4

    .line 1126
    if-nez v4, :cond_39

    .line 1127
    .line 1128
    goto/16 :goto_16

    .line 1129
    .line 1130
    :cond_39
    const/16 v4, 0xa

    .line 1131
    .line 1132
    goto/16 :goto_17

    .line 1133
    .line 1134
    :sswitch_b
    const-string v6, "audio/ac3"

    .line 1135
    .line 1136
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1137
    .line 1138
    .line 1139
    move-result v4

    .line 1140
    if-nez v4, :cond_3a

    .line 1141
    .line 1142
    goto/16 :goto_16

    .line 1143
    .line 1144
    :cond_3a
    const/16 v4, 0x9

    .line 1145
    .line 1146
    goto/16 :goto_17

    .line 1147
    .line 1148
    :sswitch_c
    const-string v6, "application/meta"

    .line 1149
    .line 1150
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1151
    .line 1152
    .line 1153
    move-result v4

    .line 1154
    if-nez v4, :cond_3b

    .line 1155
    .line 1156
    goto/16 :goto_16

    .line 1157
    .line 1158
    :cond_3b
    move/from16 v4, v18

    .line 1159
    .line 1160
    goto/16 :goto_17

    .line 1161
    .line 1162
    :sswitch_d
    const-string v6, "audio/mp4a-latm"

    .line 1163
    .line 1164
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1165
    .line 1166
    .line 1167
    move-result v4

    .line 1168
    if-nez v4, :cond_3c

    .line 1169
    .line 1170
    goto/16 :goto_16

    .line 1171
    .line 1172
    :cond_3c
    const/4 v4, 0x7

    .line 1173
    goto :goto_17

    .line 1174
    :sswitch_e
    const-string v6, "audio/mpeg-L2"

    .line 1175
    .line 1176
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1177
    .line 1178
    .line 1179
    move-result v4

    .line 1180
    if-nez v4, :cond_3d

    .line 1181
    .line 1182
    goto/16 :goto_16

    .line 1183
    .line 1184
    :cond_3d
    const/4 v4, 0x6

    .line 1185
    goto :goto_17

    .line 1186
    :sswitch_f
    const-string v6, "audio/mpeg-L1"

    .line 1187
    .line 1188
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1189
    .line 1190
    .line 1191
    move-result v4

    .line 1192
    if-nez v4, :cond_3e

    .line 1193
    .line 1194
    goto/16 :goto_16

    .line 1195
    .line 1196
    :cond_3e
    const/4 v4, 0x5

    .line 1197
    goto :goto_17

    .line 1198
    :sswitch_10
    const-string v6, "application/id3"

    .line 1199
    .line 1200
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1201
    .line 1202
    .line 1203
    move-result v4

    .line 1204
    if-nez v4, :cond_3f

    .line 1205
    .line 1206
    goto/16 :goto_16

    .line 1207
    .line 1208
    :cond_3f
    move v4, v14

    .line 1209
    goto :goto_17

    .line 1210
    :sswitch_11
    const-string v6, "application/x-camera-motion"

    .line 1211
    .line 1212
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1213
    .line 1214
    .line 1215
    move-result v4

    .line 1216
    if-nez v4, :cond_40

    .line 1217
    .line 1218
    goto/16 :goto_16

    .line 1219
    .line 1220
    :cond_40
    const/4 v4, 0x3

    .line 1221
    goto :goto_17

    .line 1222
    :sswitch_12
    const-string v6, "application/x-icy"

    .line 1223
    .line 1224
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1225
    .line 1226
    .line 1227
    move-result v4

    .line 1228
    if-nez v4, :cond_41

    .line 1229
    .line 1230
    goto/16 :goto_16

    .line 1231
    .line 1232
    :cond_41
    const/4 v4, 0x2

    .line 1233
    goto :goto_17

    .line 1234
    :sswitch_13
    const-string v6, "application/vnd.dvb.ait"

    .line 1235
    .line 1236
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1237
    .line 1238
    .line 1239
    move-result v4

    .line 1240
    if-nez v4, :cond_42

    .line 1241
    .line 1242
    goto/16 :goto_16

    .line 1243
    .line 1244
    :cond_42
    const/4 v4, 0x1

    .line 1245
    goto :goto_17

    .line 1246
    :sswitch_14
    const-string v6, "audio/eac3-joc"

    .line 1247
    .line 1248
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1249
    .line 1250
    .line 1251
    move-result v4

    .line 1252
    if-nez v4, :cond_43

    .line 1253
    .line 1254
    goto/16 :goto_16

    .line 1255
    .line 1256
    :cond_43
    const/4 v4, 0x0

    .line 1257
    :goto_17
    packed-switch v4, :pswitch_data_0

    .line 1258
    .line 1259
    .line 1260
    goto :goto_18

    .line 1261
    :pswitch_0
    if-nez v5, :cond_44

    .line 1262
    .line 1263
    goto :goto_18

    .line 1264
    :cond_44
    invoke-static {v5}, Lnf0;->e(Ljava/lang/String;)Lfd0;

    .line 1265
    .line 1266
    .line 1267
    move-result-object v4

    .line 1268
    if-nez v4, :cond_45

    .line 1269
    .line 1270
    goto :goto_18

    .line 1271
    :cond_45
    invoke-virtual {v4}, Lfd0;->a()I

    .line 1272
    .line 1273
    .line 1274
    move-result v4

    .line 1275
    if-eqz v4, :cond_46

    .line 1276
    .line 1277
    if-eq v4, v7, :cond_46

    .line 1278
    .line 1279
    goto :goto_19

    .line 1280
    :cond_46
    :goto_18
    aget-object v4, v15, v3

    .line 1281
    .line 1282
    invoke-virtual {v4}, Luo0;->h()Z

    .line 1283
    .line 1284
    .line 1285
    move-result v4

    .line 1286
    if-nez v4, :cond_47

    .line 1287
    .line 1288
    const/4 v1, 0x0

    .line 1289
    goto :goto_1a

    .line 1290
    :cond_47
    :goto_19
    :pswitch_1
    add-int/lit8 v3, v3, 0x1

    .line 1291
    .line 1292
    goto/16 :goto_15

    .line 1293
    .line 1294
    :cond_48
    :goto_1a
    if-nez v1, :cond_4d

    .line 1295
    .line 1296
    invoke-virtual {v9}, Ljd0;->e()J

    .line 1297
    .line 1298
    .line 1299
    move-result-wide v1

    .line 1300
    array-length v3, v15

    .line 1301
    const/4 v4, 0x0

    .line 1302
    :goto_1b
    if-ge v4, v3, :cond_4b

    .line 1303
    .line 1304
    aget-object v5, v15, v4

    .line 1305
    .line 1306
    iget-object v6, v5, Luo0;->c:Lqo0;

    .line 1307
    .line 1308
    iget-object v7, v5, Luo0;->a:Lqo0;

    .line 1309
    .line 1310
    invoke-static {v7}, Luo0;->l(Lqo0;)Z

    .line 1311
    .line 1312
    .line 1313
    move-result v8

    .line 1314
    if-eqz v8, :cond_49

    .line 1315
    .line 1316
    iget v8, v5, Luo0;->d:I

    .line 1317
    .line 1318
    if-eq v8, v14, :cond_49

    .line 1319
    .line 1320
    const/4 v10, 0x2

    .line 1321
    if-eq v8, v10, :cond_49

    .line 1322
    .line 1323
    invoke-static {v7, v1, v2}, Luo0;->p(Lqo0;J)V

    .line 1324
    .line 1325
    .line 1326
    :cond_49
    if-eqz v6, :cond_4a

    .line 1327
    .line 1328
    invoke-static {v6}, Luo0;->l(Lqo0;)Z

    .line 1329
    .line 1330
    .line 1331
    move-result v7

    .line 1332
    if-eqz v7, :cond_4a

    .line 1333
    .line 1334
    iget v5, v5, Luo0;->d:I

    .line 1335
    .line 1336
    const/4 v11, 0x3

    .line 1337
    if-eq v5, v11, :cond_4a

    .line 1338
    .line 1339
    invoke-static {v6, v1, v2}, Luo0;->p(Lqo0;J)V

    .line 1340
    .line 1341
    .line 1342
    :cond_4a
    add-int/lit8 v4, v4, 0x1

    .line 1343
    .line 1344
    goto :goto_1b

    .line 1345
    :cond_4b
    invoke-virtual {v9}, Ljd0;->g()Z

    .line 1346
    .line 1347
    .line 1348
    move-result v1

    .line 1349
    if-nez v1, :cond_4c

    .line 1350
    .line 1351
    move-object/from16 v7, v29

    .line 1352
    .line 1353
    invoke-virtual {v7, v9}, Lld0;->t(Ljd0;)I

    .line 1354
    .line 1355
    .line 1356
    const/4 v1, 0x0

    .line 1357
    invoke-virtual {v0, v1}, Lyu;->u(Z)V

    .line 1358
    .line 1359
    .line 1360
    invoke-virtual {v0}, Lyu;->D()V

    .line 1361
    .line 1362
    .line 1363
    :cond_4c
    move-wide/from16 v19, v12

    .line 1364
    .line 1365
    :goto_1c
    const/4 v14, 0x3

    .line 1366
    goto/16 :goto_24

    .line 1367
    .line 1368
    :cond_4d
    array-length v1, v15

    .line 1369
    const/4 v3, 0x0

    .line 1370
    :goto_1d
    if-ge v3, v1, :cond_4c

    .line 1371
    .line 1372
    aget-object v4, v15, v3

    .line 1373
    .line 1374
    invoke-virtual {v9}, Ljd0;->e()J

    .line 1375
    .line 1376
    .line 1377
    move-result-wide v5

    .line 1378
    iget-object v7, v4, Luo0;->a:Lqo0;

    .line 1379
    .line 1380
    iget v11, v4, Luo0;->b:I

    .line 1381
    .line 1382
    invoke-virtual {v8, v11}, Lgz0;->f(I)Z

    .line 1383
    .line 1384
    .line 1385
    move-result v17

    .line 1386
    invoke-virtual {v10, v11}, Lgz0;->f(I)Z

    .line 1387
    .line 1388
    .line 1389
    move-result v18

    .line 1390
    move-wide/from16 v19, v12

    .line 1391
    .line 1392
    iget-object v12, v4, Luo0;->c:Lqo0;

    .line 1393
    .line 1394
    if-eqz v12, :cond_4f

    .line 1395
    .line 1396
    iget v13, v4, Luo0;->d:I

    .line 1397
    .line 1398
    const/4 v14, 0x3

    .line 1399
    if-eq v13, v14, :cond_50

    .line 1400
    .line 1401
    if-nez v13, :cond_4e

    .line 1402
    .line 1403
    invoke-static {v7}, Luo0;->l(Lqo0;)Z

    .line 1404
    .line 1405
    .line 1406
    move-result v13

    .line 1407
    if-eqz v13, :cond_4e

    .line 1408
    .line 1409
    goto :goto_1e

    .line 1410
    :cond_4e
    move-object v7, v12

    .line 1411
    goto :goto_1e

    .line 1412
    :cond_4f
    const/4 v14, 0x3

    .line 1413
    :cond_50
    :goto_1e
    if-eqz v17, :cond_53

    .line 1414
    .line 1415
    move-object v12, v7

    .line 1416
    check-cast v12, Lxc;

    .line 1417
    .line 1418
    iget-boolean v12, v12, Lxc;->v:Z

    .line 1419
    .line 1420
    if-nez v12, :cond_53

    .line 1421
    .line 1422
    invoke-virtual {v4}, Luo0;->e()I

    .line 1423
    .line 1424
    .line 1425
    move-result v12

    .line 1426
    if-ne v12, v2, :cond_51

    .line 1427
    .line 1428
    const/4 v12, 0x1

    .line 1429
    goto :goto_1f

    .line 1430
    :cond_51
    const/4 v12, 0x0

    .line 1431
    :goto_1f
    iget-object v13, v8, Lgz0;->j:Ljava/lang/Object;

    .line 1432
    .line 1433
    check-cast v13, [Lto0;

    .line 1434
    .line 1435
    aget-object v13, v13, v11

    .line 1436
    .line 1437
    iget-object v2, v10, Lgz0;->j:Ljava/lang/Object;

    .line 1438
    .line 1439
    check-cast v2, [Lto0;

    .line 1440
    .line 1441
    aget-object v2, v2, v11

    .line 1442
    .line 1443
    if-eqz v18, :cond_52

    .line 1444
    .line 1445
    invoke-static {v2, v13}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1446
    .line 1447
    .line 1448
    move-result v2

    .line 1449
    if-eqz v2, :cond_52

    .line 1450
    .line 1451
    if-nez v12, :cond_52

    .line 1452
    .line 1453
    invoke-virtual {v4}, Luo0;->h()Z

    .line 1454
    .line 1455
    .line 1456
    move-result v2

    .line 1457
    if-eqz v2, :cond_53

    .line 1458
    .line 1459
    :cond_52
    invoke-static {v7, v5, v6}, Luo0;->p(Lqo0;J)V

    .line 1460
    .line 1461
    .line 1462
    :cond_53
    add-int/lit8 v3, v3, 0x1

    .line 1463
    .line 1464
    move-wide/from16 v12, v19

    .line 1465
    .line 1466
    const/4 v2, -0x2

    .line 1467
    const/4 v14, 0x4

    .line 1468
    goto :goto_1d

    .line 1469
    :goto_20
    iget-object v1, v3, Ljd0;->g:Lkd0;

    .line 1470
    .line 1471
    iget-boolean v1, v1, Lkd0;->i:Z

    .line 1472
    .line 1473
    if-nez v1, :cond_54

    .line 1474
    .line 1475
    iget-boolean v1, v0, Lyu;->T:Z

    .line 1476
    .line 1477
    if-eqz v1, :cond_58

    .line 1478
    .line 1479
    :cond_54
    array-length v1, v15

    .line 1480
    const/4 v2, 0x0

    .line 1481
    :goto_21
    if-ge v2, v1, :cond_58

    .line 1482
    .line 1483
    aget-object v4, v15, v2

    .line 1484
    .line 1485
    invoke-virtual {v4, v3}, Luo0;->j(Ljd0;)Z

    .line 1486
    .line 1487
    .line 1488
    move-result v5

    .line 1489
    if-nez v5, :cond_55

    .line 1490
    .line 1491
    goto :goto_23

    .line 1492
    :cond_55
    invoke-virtual {v4, v3}, Luo0;->d(Ljd0;)Lqo0;

    .line 1493
    .line 1494
    .line 1495
    move-result-object v5

    .line 1496
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1497
    .line 1498
    .line 1499
    check-cast v5, Lxc;

    .line 1500
    .line 1501
    invoke-virtual {v5}, Lxc;->p()Z

    .line 1502
    .line 1503
    .line 1504
    move-result v5

    .line 1505
    if-eqz v5, :cond_57

    .line 1506
    .line 1507
    iget-object v5, v3, Ljd0;->g:Lkd0;

    .line 1508
    .line 1509
    iget-wide v5, v5, Lkd0;->e:J

    .line 1510
    .line 1511
    cmp-long v7, v5, v19

    .line 1512
    .line 1513
    if-eqz v7, :cond_56

    .line 1514
    .line 1515
    const-wide/high16 v7, -0x8000000000000000L

    .line 1516
    .line 1517
    cmp-long v7, v5, v7

    .line 1518
    .line 1519
    if-eqz v7, :cond_56

    .line 1520
    .line 1521
    iget-wide v7, v3, Ljd0;->p:J

    .line 1522
    .line 1523
    add-long v6, v7, v5

    .line 1524
    .line 1525
    goto :goto_22

    .line 1526
    :cond_56
    move-wide/from16 v6, v19

    .line 1527
    .line 1528
    :goto_22
    invoke-virtual {v4, v3}, Luo0;->d(Ljd0;)Lqo0;

    .line 1529
    .line 1530
    .line 1531
    move-result-object v4

    .line 1532
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1533
    .line 1534
    .line 1535
    invoke-static {v4, v6, v7}, Luo0;->p(Lqo0;J)V

    .line 1536
    .line 1537
    .line 1538
    :cond_57
    :goto_23
    add-int/lit8 v2, v2, 0x1

    .line 1539
    .line 1540
    goto :goto_21

    .line 1541
    :cond_58
    :goto_24
    iget-object v6, v0, Lyu;->y:Lld0;

    .line 1542
    .line 1543
    invoke-virtual {v6}, Lld0;->d()Ljd0;

    .line 1544
    .line 1545
    .line 1546
    move-result-object v1

    .line 1547
    if-eqz v1, :cond_63

    .line 1548
    .line 1549
    iget-object v2, v6, Lld0;->i:Ljd0;

    .line 1550
    .line 1551
    if-eq v2, v1, :cond_63

    .line 1552
    .line 1553
    const/4 v2, 0x0

    .line 1554
    :goto_25
    iget-object v3, v0, Lyu;->c:[Luo0;

    .line 1555
    .line 1556
    array-length v3, v3

    .line 1557
    if-ge v2, v3, :cond_5a

    .line 1558
    .line 1559
    iget-object v3, v1, Ljd0;->h:[Z

    .line 1560
    .line 1561
    aget-boolean v3, v3, v2

    .line 1562
    .line 1563
    if-nez v3, :cond_59

    .line 1564
    .line 1565
    const/4 v2, 0x0

    .line 1566
    goto :goto_26

    .line 1567
    :cond_59
    add-int/lit8 v2, v2, 0x1

    .line 1568
    .line 1569
    goto :goto_25

    .line 1570
    :cond_5a
    const/4 v2, 0x1

    .line 1571
    :goto_26
    if-eqz v2, :cond_5b

    .line 1572
    .line 1573
    goto/16 :goto_2b

    .line 1574
    .line 1575
    :cond_5b
    invoke-virtual {v6}, Lld0;->d()Ljd0;

    .line 1576
    .line 1577
    .line 1578
    move-result-object v1

    .line 1579
    iget-object v7, v1, Ljd0;->o:Lgz0;

    .line 1580
    .line 1581
    iget-object v8, v0, Lyu;->c:[Luo0;

    .line 1582
    .line 1583
    array-length v2, v8

    .line 1584
    const/4 v3, 0x0

    .line 1585
    const/4 v9, 0x1

    .line 1586
    :goto_27
    if-ge v3, v2, :cond_60

    .line 1587
    .line 1588
    aget-object v4, v8, v3

    .line 1589
    .line 1590
    invoke-virtual {v4}, Luo0;->c()I

    .line 1591
    .line 1592
    .line 1593
    move-result v5

    .line 1594
    iget-object v10, v0, Lyu;->u:Ldh;

    .line 1595
    .line 1596
    iget-object v11, v4, Luo0;->a:Lqo0;

    .line 1597
    .line 1598
    invoke-virtual {v4, v11, v1, v7, v10}, Luo0;->n(Lqo0;Ljd0;Lgz0;Ldh;)I

    .line 1599
    .line 1600
    .line 1601
    move-result v11

    .line 1602
    iget-object v12, v4, Luo0;->c:Lqo0;

    .line 1603
    .line 1604
    invoke-virtual {v4, v12, v1, v7, v10}, Luo0;->n(Lqo0;Ljd0;Lgz0;Ldh;)I

    .line 1605
    .line 1606
    .line 1607
    move-result v10

    .line 1608
    const/4 v12, 0x1

    .line 1609
    if-ne v11, v12, :cond_5c

    .line 1610
    .line 1611
    move v11, v10

    .line 1612
    :cond_5c
    and-int/lit8 v10, v11, 0x2

    .line 1613
    .line 1614
    if-eqz v10, :cond_5e

    .line 1615
    .line 1616
    iget-boolean v10, v0, Lyu;->b0:Z

    .line 1617
    .line 1618
    if-eqz v10, :cond_5e

    .line 1619
    .line 1620
    if-nez v10, :cond_5d

    .line 1621
    .line 1622
    goto :goto_28

    .line 1623
    :cond_5d
    const/4 v12, 0x0

    .line 1624
    iput-boolean v12, v0, Lyu;->b0:Z

    .line 1625
    .line 1626
    iget-object v10, v0, Lyu;->P:Ldk0;

    .line 1627
    .line 1628
    iget-boolean v10, v10, Ldk0;->p:Z

    .line 1629
    .line 1630
    if-eqz v10, :cond_5e

    .line 1631
    .line 1632
    iget-object v10, v0, Lyu;->o:Ltw0;

    .line 1633
    .line 1634
    const/4 v12, 0x2

    .line 1635
    invoke-virtual {v10, v12}, Ltw0;->g(I)V

    .line 1636
    .line 1637
    .line 1638
    :cond_5e
    :goto_28
    iget v10, v0, Lyu;->c0:I

    .line 1639
    .line 1640
    invoke-virtual {v4}, Luo0;->c()I

    .line 1641
    .line 1642
    .line 1643
    move-result v4

    .line 1644
    sub-int/2addr v5, v4

    .line 1645
    sub-int/2addr v10, v5

    .line 1646
    iput v10, v0, Lyu;->c0:I

    .line 1647
    .line 1648
    and-int/lit8 v4, v11, 0x1

    .line 1649
    .line 1650
    if-eqz v4, :cond_5f

    .line 1651
    .line 1652
    const/4 v4, 0x1

    .line 1653
    goto :goto_29

    .line 1654
    :cond_5f
    const/4 v4, 0x0

    .line 1655
    :goto_29
    and-int/2addr v9, v4

    .line 1656
    add-int/lit8 v3, v3, 0x1

    .line 1657
    .line 1658
    goto :goto_27

    .line 1659
    :cond_60
    if-eqz v9, :cond_62

    .line 1660
    .line 1661
    const/4 v2, 0x0

    .line 1662
    :goto_2a
    array-length v3, v8

    .line 1663
    if-ge v2, v3, :cond_62

    .line 1664
    .line 1665
    invoke-virtual {v7, v2}, Lgz0;->f(I)Z

    .line 1666
    .line 1667
    .line 1668
    move-result v3

    .line 1669
    if-eqz v3, :cond_61

    .line 1670
    .line 1671
    aget-object v3, v8, v2

    .line 1672
    .line 1673
    invoke-virtual {v3, v1}, Luo0;->j(Ljd0;)Z

    .line 1674
    .line 1675
    .line 1676
    move-result v3

    .line 1677
    if-nez v3, :cond_61

    .line 1678
    .line 1679
    const/4 v3, 0x0

    .line 1680
    invoke-virtual {v1}, Ljd0;->e()J

    .line 1681
    .line 1682
    .line 1683
    move-result-wide v4

    .line 1684
    invoke-virtual/range {v0 .. v5}, Lyu;->k(Ljd0;IZJ)V

    .line 1685
    .line 1686
    .line 1687
    :cond_61
    add-int/lit8 v2, v2, 0x1

    .line 1688
    .line 1689
    goto :goto_2a

    .line 1690
    :cond_62
    if-eqz v9, :cond_63

    .line 1691
    .line 1692
    invoke-virtual {v6}, Lld0;->d()Ljd0;

    .line 1693
    .line 1694
    .line 1695
    move-result-object v1

    .line 1696
    invoke-virtual {v0, v1}, Lyu;->b0(Ljd0;)V

    .line 1697
    .line 1698
    .line 1699
    :cond_63
    :goto_2b
    iget-object v10, v0, Lyu;->c:[Luo0;

    .line 1700
    .line 1701
    iget-object v11, v0, Lyu;->y:Lld0;

    .line 1702
    .line 1703
    const/4 v2, 0x0

    .line 1704
    :goto_2c
    invoke-virtual {v0}, Lyu;->v0()Z

    .line 1705
    .line 1706
    .line 1707
    move-result v1

    .line 1708
    if-nez v1, :cond_65

    .line 1709
    .line 1710
    :cond_64
    :goto_2d
    move v15, v14

    .line 1711
    const/4 v14, 0x0

    .line 1712
    goto/16 :goto_3c

    .line 1713
    .line 1714
    :cond_65
    iget-boolean v1, v0, Lyu;->T:Z

    .line 1715
    .line 1716
    if-eqz v1, :cond_66

    .line 1717
    .line 1718
    goto :goto_2d

    .line 1719
    :cond_66
    iget-object v1, v11, Lld0;->i:Ljd0;

    .line 1720
    .line 1721
    if-nez v1, :cond_67

    .line 1722
    .line 1723
    goto :goto_2d

    .line 1724
    :cond_67
    iget-object v1, v1, Ljd0;->m:Ljd0;

    .line 1725
    .line 1726
    if-eqz v1, :cond_64

    .line 1727
    .line 1728
    iget-wide v3, v0, Lyu;->e0:J

    .line 1729
    .line 1730
    invoke-virtual {v1}, Ljd0;->e()J

    .line 1731
    .line 1732
    .line 1733
    move-result-wide v5

    .line 1734
    cmp-long v3, v3, v5

    .line 1735
    .line 1736
    if-ltz v3, :cond_64

    .line 1737
    .line 1738
    const/4 v3, 0x0

    .line 1739
    :goto_2e
    iget-object v4, v0, Lyu;->c:[Luo0;

    .line 1740
    .line 1741
    array-length v4, v4

    .line 1742
    if-ge v3, v4, :cond_69

    .line 1743
    .line 1744
    iget-object v4, v1, Ljd0;->h:[Z

    .line 1745
    .line 1746
    aget-boolean v4, v4, v3

    .line 1747
    .line 1748
    if-nez v4, :cond_68

    .line 1749
    .line 1750
    const/4 v1, 0x0

    .line 1751
    goto :goto_2f

    .line 1752
    :cond_68
    add-int/lit8 v3, v3, 0x1

    .line 1753
    .line 1754
    goto :goto_2e

    .line 1755
    :cond_69
    const/4 v1, 0x1

    .line 1756
    :goto_2f
    if-eqz v1, :cond_64

    .line 1757
    .line 1758
    const/4 v12, -0x1

    .line 1759
    if-eqz v2, :cond_6a

    .line 1760
    .line 1761
    invoke-virtual {v0, v12}, Lyu;->F(I)V

    .line 1762
    .line 1763
    .line 1764
    :cond_6a
    const/4 v1, 0x0

    .line 1765
    iput-boolean v1, v0, Lyu;->m0:Z

    .line 1766
    .line 1767
    invoke-virtual {v11}, Lld0;->a()Ljd0;

    .line 1768
    .line 1769
    .line 1770
    move-result-object v13

    .line 1771
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1772
    .line 1773
    .line 1774
    iget-object v1, v0, Lyu;->P:Ldk0;

    .line 1775
    .line 1776
    iget-object v1, v1, Ldk0;->b:Lmd0;

    .line 1777
    .line 1778
    iget-object v1, v1, Lmd0;->a:Ljava/lang/Object;

    .line 1779
    .line 1780
    iget-object v2, v13, Ljd0;->g:Lkd0;

    .line 1781
    .line 1782
    iget-object v2, v2, Lkd0;->a:Lmd0;

    .line 1783
    .line 1784
    iget-object v2, v2, Lmd0;->a:Ljava/lang/Object;

    .line 1785
    .line 1786
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1787
    .line 1788
    .line 1789
    move-result v1

    .line 1790
    if-eqz v1, :cond_6b

    .line 1791
    .line 1792
    iget-object v1, v0, Lyu;->P:Ldk0;

    .line 1793
    .line 1794
    iget-object v1, v1, Ldk0;->b:Lmd0;

    .line 1795
    .line 1796
    iget v2, v1, Lmd0;->b:I

    .line 1797
    .line 1798
    if-ne v2, v12, :cond_6b

    .line 1799
    .line 1800
    iget-object v2, v13, Ljd0;->g:Lkd0;

    .line 1801
    .line 1802
    iget-object v2, v2, Lkd0;->a:Lmd0;

    .line 1803
    .line 1804
    iget v3, v2, Lmd0;->b:I

    .line 1805
    .line 1806
    if-ne v3, v12, :cond_6b

    .line 1807
    .line 1808
    iget v1, v1, Lmd0;->e:I

    .line 1809
    .line 1810
    iget v2, v2, Lmd0;->e:I

    .line 1811
    .line 1812
    if-eq v1, v2, :cond_6b

    .line 1813
    .line 1814
    const/4 v2, 0x1

    .line 1815
    goto :goto_30

    .line 1816
    :cond_6b
    const/4 v2, 0x0

    .line 1817
    :goto_30
    iget-object v1, v13, Ljd0;->g:Lkd0;

    .line 1818
    .line 1819
    iget-object v3, v1, Lkd0;->a:Lmd0;

    .line 1820
    .line 1821
    move v4, v2

    .line 1822
    move-object v5, v3

    .line 1823
    iget-wide v2, v1, Lkd0;->b:J

    .line 1824
    .line 1825
    iget-wide v6, v1, Lkd0;->d:J

    .line 1826
    .line 1827
    const/16 v24, 0x1

    .line 1828
    .line 1829
    xor-int/lit8 v8, v4, 0x1

    .line 1830
    .line 1831
    const/4 v9, 0x0

    .line 1832
    move-object v1, v5

    .line 1833
    move-wide v4, v6

    .line 1834
    move-wide v6, v2

    .line 1835
    move v15, v14

    .line 1836
    const/4 v14, 0x0

    .line 1837
    invoke-virtual/range {v0 .. v9}, Lyu;->y(Lmd0;JJJZI)Ldk0;

    .line 1838
    .line 1839
    .line 1840
    move-result-object v1

    .line 1841
    iput-object v1, v0, Lyu;->P:Ldk0;

    .line 1842
    .line 1843
    invoke-virtual {v0}, Lyu;->Q()V

    .line 1844
    .line 1845
    .line 1846
    invoke-virtual {v0}, Lyu;->E0()V

    .line 1847
    .line 1848
    .line 1849
    const/4 v2, 0x0

    .line 1850
    :goto_31
    array-length v1, v10

    .line 1851
    if-ge v2, v1, :cond_74

    .line 1852
    .line 1853
    iget-boolean v1, v0, Lyu;->G:Z

    .line 1854
    .line 1855
    if-nez v1, :cond_6c

    .line 1856
    .line 1857
    const/4 v1, 0x0

    .line 1858
    goto :goto_32

    .line 1859
    :cond_6c
    iget-object v1, v0, Lyu;->c:[Luo0;

    .line 1860
    .line 1861
    aget-object v1, v1, v2

    .line 1862
    .line 1863
    invoke-virtual {v1}, Luo0;->h()Z

    .line 1864
    .line 1865
    .line 1866
    move-result v1

    .line 1867
    :goto_32
    if-eqz v1, :cond_73

    .line 1868
    .line 1869
    iget-object v1, v11, Lld0;->k:[Ljd0;

    .line 1870
    .line 1871
    aget-object v1, v1, v2

    .line 1872
    .line 1873
    if-eq v13, v1, :cond_6d

    .line 1874
    .line 1875
    const/4 v1, 0x0

    .line 1876
    goto :goto_33

    .line 1877
    :cond_6d
    const/4 v1, 0x1

    .line 1878
    :goto_33
    if-eqz v1, :cond_73

    .line 1879
    .line 1880
    aget-object v1, v10, v2

    .line 1881
    .line 1882
    iget v3, v1, Luo0;->d:I

    .line 1883
    .line 1884
    const/4 v4, 0x4

    .line 1885
    if-eq v3, v15, :cond_6f

    .line 1886
    .line 1887
    if-ne v3, v4, :cond_6e

    .line 1888
    .line 1889
    goto :goto_34

    .line 1890
    :cond_6e
    const/4 v5, 0x2

    .line 1891
    if-ne v3, v5, :cond_73

    .line 1892
    .line 1893
    const/4 v3, 0x0

    .line 1894
    iput v3, v1, Luo0;->d:I

    .line 1895
    .line 1896
    goto :goto_38

    .line 1897
    :cond_6f
    :goto_34
    if-ne v3, v4, :cond_70

    .line 1898
    .line 1899
    const/4 v3, 0x1

    .line 1900
    goto :goto_35

    .line 1901
    :cond_70
    const/4 v3, 0x0

    .line 1902
    :goto_35
    iget-object v4, v1, Luo0;->a:Lqo0;

    .line 1903
    .line 1904
    iget-object v5, v1, Luo0;->c:Lqo0;

    .line 1905
    .line 1906
    if-eqz v3, :cond_71

    .line 1907
    .line 1908
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1909
    .line 1910
    .line 1911
    const/16 v3, 0x11

    .line 1912
    .line 1913
    invoke-interface {v5, v3, v4}, Ltk0;->g(ILjava/lang/Object;)V

    .line 1914
    .line 1915
    .line 1916
    goto :goto_36

    .line 1917
    :cond_71
    const/16 v3, 0x11

    .line 1918
    .line 1919
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1920
    .line 1921
    .line 1922
    invoke-interface {v4, v3, v5}, Ltk0;->g(ILjava/lang/Object;)V

    .line 1923
    .line 1924
    .line 1925
    :goto_36
    iget v4, v1, Luo0;->d:I

    .line 1926
    .line 1927
    const/4 v5, 0x4

    .line 1928
    if-ne v4, v5, :cond_72

    .line 1929
    .line 1930
    const/4 v4, 0x0

    .line 1931
    goto :goto_37

    .line 1932
    :cond_72
    const/4 v4, 0x1

    .line 1933
    :goto_37
    iput v4, v1, Luo0;->d:I

    .line 1934
    .line 1935
    goto :goto_39

    .line 1936
    :cond_73
    :goto_38
    const/16 v3, 0x11

    .line 1937
    .line 1938
    :goto_39
    add-int/lit8 v2, v2, 0x1

    .line 1939
    .line 1940
    goto :goto_31

    .line 1941
    :cond_74
    const/16 v3, 0x11

    .line 1942
    .line 1943
    iget-object v1, v0, Lyu;->P:Ldk0;

    .line 1944
    .line 1945
    iget v1, v1, Ldk0;->e:I

    .line 1946
    .line 1947
    if-ne v1, v15, :cond_75

    .line 1948
    .line 1949
    invoke-virtual {v0}, Lyu;->x0()V

    .line 1950
    .line 1951
    .line 1952
    :cond_75
    iget-object v1, v11, Lld0;->i:Ljd0;

    .line 1953
    .line 1954
    iget-object v1, v1, Ljd0;->o:Lgz0;

    .line 1955
    .line 1956
    const/4 v2, 0x0

    .line 1957
    :goto_3a
    array-length v4, v10

    .line 1958
    if-ge v2, v4, :cond_79

    .line 1959
    .line 1960
    invoke-virtual {v1, v2}, Lgz0;->f(I)Z

    .line 1961
    .line 1962
    .line 1963
    move-result v4

    .line 1964
    if-nez v4, :cond_76

    .line 1965
    .line 1966
    goto :goto_3b

    .line 1967
    :cond_76
    aget-object v4, v10, v2

    .line 1968
    .line 1969
    iget-object v5, v4, Luo0;->c:Lqo0;

    .line 1970
    .line 1971
    iget-object v4, v4, Luo0;->a:Lqo0;

    .line 1972
    .line 1973
    invoke-static {v4}, Luo0;->l(Lqo0;)Z

    .line 1974
    .line 1975
    .line 1976
    move-result v6

    .line 1977
    if-eqz v6, :cond_77

    .line 1978
    .line 1979
    invoke-interface {v4}, Lqo0;->h()V

    .line 1980
    .line 1981
    .line 1982
    goto :goto_3b

    .line 1983
    :cond_77
    if-eqz v5, :cond_78

    .line 1984
    .line 1985
    invoke-static {v5}, Luo0;->l(Lqo0;)Z

    .line 1986
    .line 1987
    .line 1988
    move-result v4

    .line 1989
    if-eqz v4, :cond_78

    .line 1990
    .line 1991
    invoke-interface {v5}, Lqo0;->h()V

    .line 1992
    .line 1993
    .line 1994
    :cond_78
    :goto_3b
    add-int/lit8 v2, v2, 0x1

    .line 1995
    .line 1996
    goto :goto_3a

    .line 1997
    :cond_79
    move v14, v15

    .line 1998
    const/4 v2, 0x1

    .line 1999
    goto/16 :goto_2c

    .line 2000
    .line 2001
    :goto_3c
    iget-object v1, v0, Lyu;->k0:Lcu;

    .line 2002
    .line 2003
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2004
    .line 2005
    .line 2006
    :goto_3d
    iget-object v1, v0, Lyu;->y:Lld0;

    .line 2007
    .line 2008
    iget-object v1, v1, Lld0;->i:Ljd0;

    .line 2009
    .line 2010
    if-nez v1, :cond_7a

    .line 2011
    .line 2012
    move-wide/from16 v2, v27

    .line 2013
    .line 2014
    invoke-virtual {v0, v2, v3}, Lyu;->V(J)V

    .line 2015
    .line 2016
    .line 2017
    return-void

    .line 2018
    :cond_7a
    move-wide/from16 v2, v27

    .line 2019
    .line 2020
    const-string v4, "doSomeWork"

    .line 2021
    .line 2022
    invoke-static {v4}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 2023
    .line 2024
    .line 2025
    invoke-virtual {v0}, Lyu;->E0()V

    .line 2026
    .line 2027
    .line 2028
    iget-boolean v4, v1, Ljd0;->e:Z

    .line 2029
    .line 2030
    if-eqz v4, :cond_86

    .line 2031
    .line 2032
    iget-object v4, v0, Lyu;->w:Lrw0;

    .line 2033
    .line 2034
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2035
    .line 2036
    .line 2037
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 2038
    .line 2039
    .line 2040
    move-result-wide v4

    .line 2041
    invoke-static {v4, v5}, Lb11;->I(J)J

    .line 2042
    .line 2043
    .line 2044
    move-result-wide v4

    .line 2045
    iput-wide v4, v0, Lyu;->f0:J

    .line 2046
    .line 2047
    iget-object v4, v1, Ljd0;->a:Lrb0;

    .line 2048
    .line 2049
    iget-object v5, v0, Lyu;->P:Ldk0;

    .line 2050
    .line 2051
    iget-wide v5, v5, Ldk0;->s:J

    .line 2052
    .line 2053
    iget-wide v7, v0, Lyu;->t:J

    .line 2054
    .line 2055
    sub-long/2addr v5, v7

    .line 2056
    invoke-virtual {v4, v5, v6}, Lrb0;->u(J)V

    .line 2057
    .line 2058
    .line 2059
    const/4 v4, 0x0

    .line 2060
    const/4 v5, 0x0

    .line 2061
    const/4 v6, 0x1

    .line 2062
    const/4 v12, 0x1

    .line 2063
    :goto_3e
    iget-object v7, v0, Lyu;->c:[Luo0;

    .line 2064
    .line 2065
    array-length v8, v7

    .line 2066
    if-ge v4, v8, :cond_85

    .line 2067
    .line 2068
    aget-object v7, v7, v4

    .line 2069
    .line 2070
    invoke-virtual {v7}, Luo0;->c()I

    .line 2071
    .line 2072
    .line 2073
    move-result v8

    .line 2074
    if-nez v8, :cond_7b

    .line 2075
    .line 2076
    const/4 v8, 0x0

    .line 2077
    invoke-virtual {v0, v4, v8}, Lyu;->H(IZ)V

    .line 2078
    .line 2079
    .line 2080
    goto/16 :goto_44

    .line 2081
    .line 2082
    :cond_7b
    iget-wide v8, v0, Lyu;->e0:J

    .line 2083
    .line 2084
    iget-wide v10, v0, Lyu;->f0:J

    .line 2085
    .line 2086
    iget-object v13, v7, Luo0;->c:Lqo0;

    .line 2087
    .line 2088
    iget-object v14, v7, Luo0;->a:Lqo0;

    .line 2089
    .line 2090
    invoke-static {v14}, Luo0;->l(Lqo0;)Z

    .line 2091
    .line 2092
    .line 2093
    move-result v17

    .line 2094
    if-eqz v17, :cond_7c

    .line 2095
    .line 2096
    invoke-interface {v14, v8, v9, v10, v11}, Lqo0;->c(JJ)V

    .line 2097
    .line 2098
    .line 2099
    :cond_7c
    if-eqz v13, :cond_7d

    .line 2100
    .line 2101
    invoke-static {v13}, Luo0;->l(Lqo0;)Z

    .line 2102
    .line 2103
    .line 2104
    move-result v14

    .line 2105
    if-eqz v14, :cond_7d

    .line 2106
    .line 2107
    invoke-interface {v13, v8, v9, v10, v11}, Lqo0;->c(JJ)V

    .line 2108
    .line 2109
    .line 2110
    :cond_7d
    if-eqz v12, :cond_7e

    .line 2111
    .line 2112
    invoke-virtual {v7}, Luo0;->g()Z

    .line 2113
    .line 2114
    .line 2115
    move-result v8

    .line 2116
    if-eqz v8, :cond_7e

    .line 2117
    .line 2118
    const/4 v8, 0x1

    .line 2119
    goto :goto_3f

    .line 2120
    :cond_7e
    const/4 v8, 0x0

    .line 2121
    :goto_3f
    iget-boolean v9, v0, Lyu;->M:Z

    .line 2122
    .line 2123
    if-eqz v9, :cond_80

    .line 2124
    .line 2125
    invoke-virtual {v7}, Luo0;->k()Z

    .line 2126
    .line 2127
    .line 2128
    move-result v9

    .line 2129
    if-eqz v9, :cond_80

    .line 2130
    .line 2131
    invoke-virtual {v7}, Luo0;->e()I

    .line 2132
    .line 2133
    .line 2134
    move-result v9

    .line 2135
    const/4 v10, 0x2

    .line 2136
    if-eq v9, v10, :cond_7f

    .line 2137
    .line 2138
    invoke-virtual {v7}, Luo0;->e()I

    .line 2139
    .line 2140
    .line 2141
    move-result v9

    .line 2142
    const/4 v10, 0x4

    .line 2143
    if-ne v9, v10, :cond_80

    .line 2144
    .line 2145
    :cond_7f
    invoke-virtual {v7}, Luo0;->g()Z

    .line 2146
    .line 2147
    .line 2148
    move-result v9

    .line 2149
    if-nez v9, :cond_80

    .line 2150
    .line 2151
    const/4 v12, 0x1

    .line 2152
    goto :goto_40

    .line 2153
    :cond_80
    move v12, v5

    .line 2154
    :goto_40
    invoke-virtual {v7, v1}, Luo0;->d(Ljd0;)Lqo0;

    .line 2155
    .line 2156
    .line 2157
    move-result-object v5

    .line 2158
    if-eqz v5, :cond_82

    .line 2159
    .line 2160
    move-object v7, v5

    .line 2161
    check-cast v7, Lxc;

    .line 2162
    .line 2163
    invoke-virtual {v7}, Lxc;->p()Z

    .line 2164
    .line 2165
    .line 2166
    move-result v7

    .line 2167
    if-nez v7, :cond_82

    .line 2168
    .line 2169
    invoke-interface {v5}, Lqo0;->d()Z

    .line 2170
    .line 2171
    .line 2172
    move-result v7

    .line 2173
    if-nez v7, :cond_82

    .line 2174
    .line 2175
    invoke-interface {v5}, Lqo0;->b()Z

    .line 2176
    .line 2177
    .line 2178
    move-result v5

    .line 2179
    if-eqz v5, :cond_81

    .line 2180
    .line 2181
    goto :goto_41

    .line 2182
    :cond_81
    const/4 v5, 0x0

    .line 2183
    goto :goto_42

    .line 2184
    :cond_82
    :goto_41
    const/4 v5, 0x1

    .line 2185
    :goto_42
    invoke-virtual {v0, v4, v5}, Lyu;->H(IZ)V

    .line 2186
    .line 2187
    .line 2188
    if-eqz v6, :cond_83

    .line 2189
    .line 2190
    if-eqz v5, :cond_83

    .line 2191
    .line 2192
    const/4 v6, 0x1

    .line 2193
    goto :goto_43

    .line 2194
    :cond_83
    const/4 v6, 0x0

    .line 2195
    :goto_43
    if-nez v5, :cond_84

    .line 2196
    .line 2197
    invoke-virtual {v0, v4}, Lyu;->G(I)V

    .line 2198
    .line 2199
    .line 2200
    :cond_84
    move v5, v12

    .line 2201
    move v12, v8

    .line 2202
    :goto_44
    add-int/lit8 v4, v4, 0x1

    .line 2203
    .line 2204
    const/4 v14, 0x0

    .line 2205
    goto/16 :goto_3e

    .line 2206
    .line 2207
    :cond_85
    iget-boolean v4, v0, Lyu;->M:Z

    .line 2208
    .line 2209
    if-eqz v4, :cond_87

    .line 2210
    .line 2211
    if-nez v5, :cond_87

    .line 2212
    .line 2213
    iget-object v4, v0, Lyu;->o:Ltw0;

    .line 2214
    .line 2215
    iget-object v4, v4, Ltw0;->a:Landroid/os/Handler;

    .line 2216
    .line 2217
    const/16 v5, 0x25

    .line 2218
    .line 2219
    invoke-virtual {v4, v5}, Landroid/os/Handler;->hasMessages(I)Z

    .line 2220
    .line 2221
    .line 2222
    move-result v4

    .line 2223
    if-nez v4, :cond_87

    .line 2224
    .line 2225
    iget-object v4, v0, Lyu;->o:Ltw0;

    .line 2226
    .line 2227
    invoke-virtual {v4, v5}, Ltw0;->a(I)Lsw0;

    .line 2228
    .line 2229
    .line 2230
    move-result-object v4

    .line 2231
    invoke-virtual {v4}, Lsw0;->b()V

    .line 2232
    .line 2233
    .line 2234
    goto :goto_45

    .line 2235
    :cond_86
    iget-object v4, v1, Ljd0;->a:Lrb0;

    .line 2236
    .line 2237
    invoke-virtual {v4}, Lrb0;->r()V

    .line 2238
    .line 2239
    .line 2240
    const/4 v6, 0x1

    .line 2241
    const/4 v12, 0x1

    .line 2242
    :cond_87
    :goto_45
    iget-object v4, v1, Ljd0;->g:Lkd0;

    .line 2243
    .line 2244
    iget-wide v4, v4, Lkd0;->e:J

    .line 2245
    .line 2246
    if-eqz v12, :cond_89

    .line 2247
    .line 2248
    iget-boolean v7, v1, Ljd0;->e:Z

    .line 2249
    .line 2250
    if-eqz v7, :cond_89

    .line 2251
    .line 2252
    cmp-long v7, v4, v19

    .line 2253
    .line 2254
    if-eqz v7, :cond_88

    .line 2255
    .line 2256
    iget-object v7, v0, Lyu;->P:Ldk0;

    .line 2257
    .line 2258
    iget-wide v7, v7, Ldk0;->s:J

    .line 2259
    .line 2260
    cmp-long v4, v4, v7

    .line 2261
    .line 2262
    if-gtz v4, :cond_89

    .line 2263
    .line 2264
    :cond_88
    const/4 v4, 0x1

    .line 2265
    goto :goto_46

    .line 2266
    :cond_89
    const/4 v4, 0x0

    .line 2267
    :goto_46
    if-eqz v4, :cond_8a

    .line 2268
    .line 2269
    iget-boolean v5, v0, Lyu;->T:Z

    .line 2270
    .line 2271
    if-eqz v5, :cond_8a

    .line 2272
    .line 2273
    const/4 v12, 0x0

    .line 2274
    iput-boolean v12, v0, Lyu;->T:Z

    .line 2275
    .line 2276
    iget-object v5, v0, Lyu;->P:Ldk0;

    .line 2277
    .line 2278
    iget v5, v5, Ldk0;->n:I

    .line 2279
    .line 2280
    iget-object v7, v0, Lyu;->Q:Lvu;

    .line 2281
    .line 2282
    invoke-virtual {v7, v12}, Lvu;->c(I)V

    .line 2283
    .line 2284
    .line 2285
    iget-object v7, v0, Lyu;->H:Lm8;

    .line 2286
    .line 2287
    iget-object v8, v0, Lyu;->P:Ldk0;

    .line 2288
    .line 2289
    iget v8, v8, Ldk0;->e:I

    .line 2290
    .line 2291
    invoke-virtual {v7, v8, v12}, Lm8;->c(IZ)I

    .line 2292
    .line 2293
    .line 2294
    move-result v7

    .line 2295
    const/4 v8, 0x5

    .line 2296
    invoke-virtual {v0, v7, v5, v8, v12}, Lyu;->D0(IIIZ)V

    .line 2297
    .line 2298
    .line 2299
    :cond_8a
    if-eqz v4, :cond_8c

    .line 2300
    .line 2301
    iget-object v4, v1, Ljd0;->g:Lkd0;

    .line 2302
    .line 2303
    iget-boolean v4, v4, Lkd0;->i:Z

    .line 2304
    .line 2305
    if-eqz v4, :cond_8c

    .line 2306
    .line 2307
    const/4 v4, 0x4

    .line 2308
    invoke-virtual {v0, v4}, Lyu;->r0(I)V

    .line 2309
    .line 2310
    .line 2311
    invoke-virtual {v0}, Lyu;->z0()V

    .line 2312
    .line 2313
    .line 2314
    :cond_8b
    const/4 v12, 0x1

    .line 2315
    goto/16 :goto_52

    .line 2316
    .line 2317
    :cond_8c
    iget-object v4, v0, Lyu;->P:Ldk0;

    .line 2318
    .line 2319
    iget v5, v4, Ldk0;->e:I

    .line 2320
    .line 2321
    const/4 v10, 0x2

    .line 2322
    if-ne v5, v10, :cond_9e

    .line 2323
    .line 2324
    iget-object v5, v0, Lyu;->y:Lld0;

    .line 2325
    .line 2326
    iget v7, v0, Lyu;->c0:I

    .line 2327
    .line 2328
    if-nez v7, :cond_8d

    .line 2329
    .line 2330
    invoke-virtual {v0}, Lyu;->C()Z

    .line 2331
    .line 2332
    .line 2333
    move-result v4

    .line 2334
    goto/16 :goto_4e

    .line 2335
    .line 2336
    :cond_8d
    if-nez v6, :cond_8f

    .line 2337
    .line 2338
    :cond_8e
    const/4 v4, 0x0

    .line 2339
    goto/16 :goto_4e

    .line 2340
    .line 2341
    :cond_8f
    iget-boolean v7, v4, Ldk0;->g:Z

    .line 2342
    .line 2343
    if-nez v7, :cond_91

    .line 2344
    .line 2345
    :cond_90
    :goto_47
    const/4 v4, 0x1

    .line 2346
    goto/16 :goto_4e

    .line 2347
    .line 2348
    :cond_91
    iget-object v7, v5, Lld0;->i:Ljd0;

    .line 2349
    .line 2350
    iget-object v4, v4, Ldk0;->a:Lzx0;

    .line 2351
    .line 2352
    iget-object v8, v7, Ljd0;->g:Lkd0;

    .line 2353
    .line 2354
    iget-object v8, v8, Lkd0;->a:Lmd0;

    .line 2355
    .line 2356
    invoke-virtual {v0, v4, v8}, Lyu;->w0(Lzx0;Lmd0;)Z

    .line 2357
    .line 2358
    .line 2359
    move-result v4

    .line 2360
    if-eqz v4, :cond_92

    .line 2361
    .line 2362
    iget-object v4, v0, Lyu;->A:Lsn;

    .line 2363
    .line 2364
    iget-wide v8, v4, Lsn;->h:J

    .line 2365
    .line 2366
    goto :goto_48

    .line 2367
    :cond_92
    move-wide/from16 v8, v19

    .line 2368
    .line 2369
    :goto_48
    iget-object v4, v5, Lld0;->l:Ljd0;

    .line 2370
    .line 2371
    invoke-virtual {v4}, Ljd0;->g()Z

    .line 2372
    .line 2373
    .line 2374
    move-result v5

    .line 2375
    if-eqz v5, :cond_93

    .line 2376
    .line 2377
    iget-object v5, v4, Ljd0;->g:Lkd0;

    .line 2378
    .line 2379
    iget-boolean v5, v5, Lkd0;->i:Z

    .line 2380
    .line 2381
    if-eqz v5, :cond_93

    .line 2382
    .line 2383
    const/4 v5, 0x1

    .line 2384
    goto :goto_49

    .line 2385
    :cond_93
    const/4 v5, 0x0

    .line 2386
    :goto_49
    iget-object v10, v4, Ljd0;->g:Lkd0;

    .line 2387
    .line 2388
    iget-object v10, v10, Lkd0;->a:Lmd0;

    .line 2389
    .line 2390
    invoke-virtual {v10}, Lmd0;->c()Z

    .line 2391
    .line 2392
    .line 2393
    move-result v10

    .line 2394
    if-eqz v10, :cond_94

    .line 2395
    .line 2396
    iget-boolean v10, v4, Ljd0;->e:Z

    .line 2397
    .line 2398
    if-nez v10, :cond_94

    .line 2399
    .line 2400
    const/4 v10, 0x1

    .line 2401
    goto :goto_4a

    .line 2402
    :cond_94
    const/4 v10, 0x0

    .line 2403
    :goto_4a
    if-nez v5, :cond_90

    .line 2404
    .line 2405
    if-eqz v10, :cond_95

    .line 2406
    .line 2407
    goto :goto_47

    .line 2408
    :cond_95
    invoke-virtual {v4}, Ljd0;->d()J

    .line 2409
    .line 2410
    .line 2411
    move-result-wide v4

    .line 2412
    invoke-virtual {v0, v4, v5}, Lyu;->p(J)J

    .line 2413
    .line 2414
    .line 2415
    move-result-wide v4

    .line 2416
    iget-object v10, v0, Lyu;->n:Lun;

    .line 2417
    .line 2418
    iget-object v11, v0, Lyu;->C:Lsk0;

    .line 2419
    .line 2420
    iget-object v12, v0, Lyu;->P:Ldk0;

    .line 2421
    .line 2422
    iget-object v12, v12, Ldk0;->a:Lzx0;

    .line 2423
    .line 2424
    iget-object v7, v7, Ljd0;->g:Lkd0;

    .line 2425
    .line 2426
    iget-object v7, v7, Lkd0;->a:Lmd0;

    .line 2427
    .line 2428
    iget-object v13, v0, Lyu;->u:Ldh;

    .line 2429
    .line 2430
    invoke-virtual {v13}, Ldh;->i()Lfk0;

    .line 2431
    .line 2432
    .line 2433
    move-result-object v13

    .line 2434
    iget v13, v13, Lfk0;->a:F

    .line 2435
    .line 2436
    iget-object v14, v0, Lyu;->P:Ldk0;

    .line 2437
    .line 2438
    iget-boolean v14, v14, Ldk0;->l:Z

    .line 2439
    .line 2440
    iget-boolean v14, v0, Lyu;->U:Z

    .line 2441
    .line 2442
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2443
    .line 2444
    .line 2445
    iget-object v7, v7, Lmd0;->a:Ljava/lang/Object;

    .line 2446
    .line 2447
    iget-object v15, v10, Lun;->b:Lxx0;

    .line 2448
    .line 2449
    invoke-virtual {v12, v7, v15}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 2450
    .line 2451
    .line 2452
    move-result-object v7

    .line 2453
    iget v7, v7, Lxx0;->c:I

    .line 2454
    .line 2455
    iget-object v15, v10, Lun;->a:Lyx0;

    .line 2456
    .line 2457
    move-wide/from16 v16, v8

    .line 2458
    .line 2459
    const-wide/16 v8, 0x0

    .line 2460
    .line 2461
    invoke-virtual {v12, v7, v15, v8, v9}, Lzx0;->m(ILyx0;J)Lyx0;

    .line 2462
    .line 2463
    .line 2464
    move-result-object v7

    .line 2465
    iget-object v7, v7, Lyx0;->b:Lzc0;

    .line 2466
    .line 2467
    iget-object v7, v7, Lzc0;->b:Lwc0;

    .line 2468
    .line 2469
    if-nez v7, :cond_97

    .line 2470
    .line 2471
    :cond_96
    const/4 v7, 0x0

    .line 2472
    goto :goto_4b

    .line 2473
    :cond_97
    iget-object v7, v7, Lwc0;->a:Landroid/net/Uri;

    .line 2474
    .line 2475
    invoke-virtual {v7}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    .line 2476
    .line 2477
    .line 2478
    move-result-object v7

    .line 2479
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 2480
    .line 2481
    .line 2482
    move-result v12

    .line 2483
    if-nez v12, :cond_98

    .line 2484
    .line 2485
    sget-object v12, Lun;->r:Lzn0;

    .line 2486
    .line 2487
    invoke-virtual {v12, v7}, Lv40;->contains(Ljava/lang/Object;)Z

    .line 2488
    .line 2489
    .line 2490
    move-result v7

    .line 2491
    if-eqz v7, :cond_96

    .line 2492
    .line 2493
    :cond_98
    const/4 v7, 0x1

    .line 2494
    :goto_4b
    invoke-static {v4, v5, v13}, Lb11;->A(JF)J

    .line 2495
    .line 2496
    .line 2497
    move-result-wide v4

    .line 2498
    if-eqz v14, :cond_9a

    .line 2499
    .line 2500
    if-eqz v7, :cond_99

    .line 2501
    .line 2502
    iget-wide v12, v10, Lun;->k:J

    .line 2503
    .line 2504
    goto :goto_4c

    .line 2505
    :cond_99
    iget-wide v12, v10, Lun;->j:J

    .line 2506
    .line 2507
    goto :goto_4c

    .line 2508
    :cond_9a
    if-eqz v7, :cond_9b

    .line 2509
    .line 2510
    iget-wide v12, v10, Lun;->i:J

    .line 2511
    .line 2512
    goto :goto_4c

    .line 2513
    :cond_9b
    iget-wide v12, v10, Lun;->h:J

    .line 2514
    .line 2515
    :goto_4c
    cmp-long v14, v16, v19

    .line 2516
    .line 2517
    if-eqz v14, :cond_9c

    .line 2518
    .line 2519
    const-wide/16 v14, 0x2

    .line 2520
    .line 2521
    div-long v14, v16, v14

    .line 2522
    .line 2523
    invoke-static {v14, v15, v12, v13}, Ljava/lang/Math;->min(JJ)J

    .line 2524
    .line 2525
    .line 2526
    move-result-wide v12

    .line 2527
    :cond_9c
    cmp-long v8, v12, v8

    .line 2528
    .line 2529
    if-lez v8, :cond_90

    .line 2530
    .line 2531
    cmp-long v4, v4, v12

    .line 2532
    .line 2533
    if-gez v4, :cond_90

    .line 2534
    .line 2535
    if-eqz v7, :cond_9d

    .line 2536
    .line 2537
    iget-boolean v4, v10, Lun;->m:Z

    .line 2538
    .line 2539
    goto :goto_4d

    .line 2540
    :cond_9d
    const/4 v4, 0x0

    .line 2541
    :goto_4d
    if-nez v4, :cond_8e

    .line 2542
    .line 2543
    iget-object v4, v10, Lun;->p:Ljava/util/concurrent/ConcurrentHashMap;

    .line 2544
    .line 2545
    invoke-virtual {v4, v11}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2546
    .line 2547
    .line 2548
    move-result-object v4

    .line 2549
    check-cast v4, Ltn;

    .line 2550
    .line 2551
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2552
    .line 2553
    .line 2554
    monitor-enter v4

    .line 2555
    :try_start_0
    iget v5, v4, Ltn;->d:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2556
    .line 2557
    monitor-exit v4

    .line 2558
    iget-object v4, v10, Lun;->c:Llm;

    .line 2559
    .line 2560
    iget v4, v4, Llm;->b:I

    .line 2561
    .line 2562
    mul-int/2addr v5, v4

    .line 2563
    iget-object v4, v10, Lun;->p:Ljava/util/concurrent/ConcurrentHashMap;

    .line 2564
    .line 2565
    invoke-virtual {v4, v11}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2566
    .line 2567
    .line 2568
    move-result-object v4

    .line 2569
    check-cast v4, Ltn;

    .line 2570
    .line 2571
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2572
    .line 2573
    .line 2574
    iget v4, v4, Ltn;->c:I

    .line 2575
    .line 2576
    if-lt v5, v4, :cond_8e

    .line 2577
    .line 2578
    goto/16 :goto_47

    .line 2579
    .line 2580
    :catchall_0
    move-exception v0

    .line 2581
    :try_start_1
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2582
    throw v0

    .line 2583
    :goto_4e
    if-eqz v4, :cond_9e

    .line 2584
    .line 2585
    const/4 v11, 0x3

    .line 2586
    invoke-virtual {v0, v11}, Lyu;->r0(I)V

    .line 2587
    .line 2588
    .line 2589
    const/4 v14, 0x0

    .line 2590
    iput-object v14, v0, Lyu;->i0:Lzt;

    .line 2591
    .line 2592
    invoke-virtual {v0}, Lyu;->v0()Z

    .line 2593
    .line 2594
    .line 2595
    move-result v4

    .line 2596
    if-eqz v4, :cond_8b

    .line 2597
    .line 2598
    const/4 v12, 0x0

    .line 2599
    invoke-virtual {v0, v12, v12}, Lyu;->G0(ZZ)V

    .line 2600
    .line 2601
    .line 2602
    iget-object v4, v0, Lyu;->u:Ldh;

    .line 2603
    .line 2604
    const/4 v12, 0x1

    .line 2605
    iput-boolean v12, v4, Ldh;->j:Z

    .line 2606
    .line 2607
    iget-object v4, v4, Ldh;->k:Ljava/lang/Object;

    .line 2608
    .line 2609
    check-cast v4, Leu0;

    .line 2610
    .line 2611
    invoke-virtual {v4}, Leu0;->b()V

    .line 2612
    .line 2613
    .line 2614
    invoke-virtual {v0}, Lyu;->x0()V

    .line 2615
    .line 2616
    .line 2617
    goto :goto_52

    .line 2618
    :cond_9e
    const/4 v12, 0x1

    .line 2619
    iget-object v4, v0, Lyu;->P:Ldk0;

    .line 2620
    .line 2621
    iget v4, v4, Ldk0;->e:I

    .line 2622
    .line 2623
    const/4 v11, 0x3

    .line 2624
    if-ne v4, v11, :cond_a6

    .line 2625
    .line 2626
    iget v4, v0, Lyu;->c0:I

    .line 2627
    .line 2628
    if-nez v4, :cond_9f

    .line 2629
    .line 2630
    invoke-virtual {v0}, Lyu;->C()Z

    .line 2631
    .line 2632
    .line 2633
    move-result v4

    .line 2634
    if-eqz v4, :cond_a0

    .line 2635
    .line 2636
    goto :goto_52

    .line 2637
    :cond_9f
    if-nez v6, :cond_a6

    .line 2638
    .line 2639
    :cond_a0
    invoke-virtual {v0}, Lyu;->v0()Z

    .line 2640
    .line 2641
    .line 2642
    move-result v4

    .line 2643
    const/4 v5, 0x0

    .line 2644
    invoke-virtual {v0, v4, v5}, Lyu;->G0(ZZ)V

    .line 2645
    .line 2646
    .line 2647
    const/4 v10, 0x2

    .line 2648
    invoke-virtual {v0, v10}, Lyu;->r0(I)V

    .line 2649
    .line 2650
    .line 2651
    iget-boolean v4, v0, Lyu;->U:Z

    .line 2652
    .line 2653
    if-eqz v4, :cond_a5

    .line 2654
    .line 2655
    iget-object v4, v0, Lyu;->y:Lld0;

    .line 2656
    .line 2657
    iget-object v4, v4, Lld0;->i:Ljd0;

    .line 2658
    .line 2659
    :goto_4f
    if-eqz v4, :cond_a2

    .line 2660
    .line 2661
    iget-object v5, v4, Ljd0;->o:Lgz0;

    .line 2662
    .line 2663
    iget-object v5, v5, Lgz0;->k:Ljava/lang/Object;

    .line 2664
    .line 2665
    check-cast v5, [Lzc;

    .line 2666
    .line 2667
    array-length v6, v5

    .line 2668
    const/4 v7, 0x0

    .line 2669
    :goto_50
    if-ge v7, v6, :cond_a1

    .line 2670
    .line 2671
    aget-object v8, v5, v7

    .line 2672
    .line 2673
    add-int/lit8 v7, v7, 0x1

    .line 2674
    .line 2675
    goto :goto_50

    .line 2676
    :cond_a1
    iget-object v4, v4, Ljd0;->m:Ljd0;

    .line 2677
    .line 2678
    goto :goto_4f

    .line 2679
    :cond_a2
    iget-object v4, v0, Lyu;->A:Lsn;

    .line 2680
    .line 2681
    iget-wide v5, v4, Lsn;->h:J

    .line 2682
    .line 2683
    cmp-long v7, v5, v19

    .line 2684
    .line 2685
    if-nez v7, :cond_a3

    .line 2686
    .line 2687
    goto :goto_51

    .line 2688
    :cond_a3
    iget-wide v7, v4, Lsn;->b:J

    .line 2689
    .line 2690
    add-long/2addr v5, v7

    .line 2691
    iput-wide v5, v4, Lsn;->h:J

    .line 2692
    .line 2693
    iget-wide v7, v4, Lsn;->g:J

    .line 2694
    .line 2695
    cmp-long v9, v7, v19

    .line 2696
    .line 2697
    if-eqz v9, :cond_a4

    .line 2698
    .line 2699
    cmp-long v5, v5, v7

    .line 2700
    .line 2701
    if-lez v5, :cond_a4

    .line 2702
    .line 2703
    iput-wide v7, v4, Lsn;->h:J

    .line 2704
    .line 2705
    :cond_a4
    move-wide/from16 v5, v19

    .line 2706
    .line 2707
    iput-wide v5, v4, Lsn;->l:J

    .line 2708
    .line 2709
    :cond_a5
    :goto_51
    invoke-virtual {v0}, Lyu;->z0()V

    .line 2710
    .line 2711
    .line 2712
    :cond_a6
    :goto_52
    iget-object v4, v0, Lyu;->P:Ldk0;

    .line 2713
    .line 2714
    iget v4, v4, Ldk0;->e:I

    .line 2715
    .line 2716
    const/4 v10, 0x2

    .line 2717
    if-ne v4, v10, :cond_a9

    .line 2718
    .line 2719
    const/4 v4, 0x0

    .line 2720
    :goto_53
    iget-object v5, v0, Lyu;->c:[Luo0;

    .line 2721
    .line 2722
    array-length v6, v5

    .line 2723
    if-ge v4, v6, :cond_a8

    .line 2724
    .line 2725
    aget-object v5, v5, v4

    .line 2726
    .line 2727
    invoke-virtual {v5, v1}, Luo0;->j(Ljd0;)Z

    .line 2728
    .line 2729
    .line 2730
    move-result v5

    .line 2731
    if-eqz v5, :cond_a7

    .line 2732
    .line 2733
    invoke-virtual {v0, v4}, Lyu;->G(I)V

    .line 2734
    .line 2735
    .line 2736
    :cond_a7
    add-int/lit8 v4, v4, 0x1

    .line 2737
    .line 2738
    goto :goto_53

    .line 2739
    :cond_a8
    iget-object v1, v0, Lyu;->P:Ldk0;

    .line 2740
    .line 2741
    iget-boolean v4, v1, Ldk0;->g:Z

    .line 2742
    .line 2743
    if-nez v4, :cond_a9

    .line 2744
    .line 2745
    iget-wide v4, v1, Ldk0;->r:J

    .line 2746
    .line 2747
    const-wide/32 v6, 0x7a120

    .line 2748
    .line 2749
    .line 2750
    cmp-long v1, v4, v6

    .line 2751
    .line 2752
    if-gez v1, :cond_a9

    .line 2753
    .line 2754
    iget-object v1, v0, Lyu;->y:Lld0;

    .line 2755
    .line 2756
    iget-object v1, v1, Lld0;->l:Ljd0;

    .line 2757
    .line 2758
    invoke-static {v1}, Lyu;->z(Ljd0;)Z

    .line 2759
    .line 2760
    .line 2761
    move-result v1

    .line 2762
    if-eqz v1, :cond_a9

    .line 2763
    .line 2764
    invoke-virtual {v0}, Lyu;->v0()Z

    .line 2765
    .line 2766
    .line 2767
    move-result v1

    .line 2768
    if-eqz v1, :cond_a9

    .line 2769
    .line 2770
    move v1, v12

    .line 2771
    goto :goto_54

    .line 2772
    :cond_a9
    const/4 v1, 0x0

    .line 2773
    :goto_54
    if-nez v1, :cond_aa

    .line 2774
    .line 2775
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    .line 2776
    .line 2777
    .line 2778
    .line 2779
    .line 2780
    iput-wide v5, v0, Lyu;->j0:J

    .line 2781
    .line 2782
    goto :goto_55

    .line 2783
    :cond_aa
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    .line 2784
    .line 2785
    .line 2786
    .line 2787
    .line 2788
    iget-wide v7, v0, Lyu;->j0:J

    .line 2789
    .line 2790
    cmp-long v1, v7, v5

    .line 2791
    .line 2792
    iget-object v4, v0, Lyu;->w:Lrw0;

    .line 2793
    .line 2794
    if-nez v1, :cond_ab

    .line 2795
    .line 2796
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2797
    .line 2798
    .line 2799
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 2800
    .line 2801
    .line 2802
    move-result-wide v4

    .line 2803
    iput-wide v4, v0, Lyu;->j0:J

    .line 2804
    .line 2805
    goto :goto_55

    .line 2806
    :cond_ab
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2807
    .line 2808
    .line 2809
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 2810
    .line 2811
    .line 2812
    move-result-wide v4

    .line 2813
    iget-wide v6, v0, Lyu;->j0:J

    .line 2814
    .line 2815
    sub-long/2addr v4, v6

    .line 2816
    const-wide/16 v6, 0xfa0

    .line 2817
    .line 2818
    cmp-long v1, v4, v6

    .line 2819
    .line 2820
    if-gez v1, :cond_b2

    .line 2821
    .line 2822
    :goto_55
    invoke-virtual {v0}, Lyu;->v0()Z

    .line 2823
    .line 2824
    .line 2825
    move-result v1

    .line 2826
    if-eqz v1, :cond_ac

    .line 2827
    .line 2828
    iget-object v1, v0, Lyu;->P:Ldk0;

    .line 2829
    .line 2830
    iget v1, v1, Ldk0;->e:I

    .line 2831
    .line 2832
    const/4 v11, 0x3

    .line 2833
    if-ne v1, v11, :cond_ac

    .line 2834
    .line 2835
    move v1, v12

    .line 2836
    goto :goto_56

    .line 2837
    :cond_ac
    const/4 v1, 0x0

    .line 2838
    :goto_56
    iget-boolean v4, v0, Lyu;->b0:Z

    .line 2839
    .line 2840
    if-eqz v4, :cond_ad

    .line 2841
    .line 2842
    iget-boolean v4, v0, Lyu;->a0:Z

    .line 2843
    .line 2844
    if-eqz v4, :cond_ad

    .line 2845
    .line 2846
    if-eqz v1, :cond_ad

    .line 2847
    .line 2848
    move v13, v12

    .line 2849
    goto :goto_57

    .line 2850
    :cond_ad
    const/4 v13, 0x0

    .line 2851
    :goto_57
    iget-object v4, v0, Lyu;->P:Ldk0;

    .line 2852
    .line 2853
    iget-boolean v5, v4, Ldk0;->p:Z

    .line 2854
    .line 2855
    if-eq v5, v13, :cond_ae

    .line 2856
    .line 2857
    invoke-virtual {v4, v13}, Ldk0;->h(Z)Ldk0;

    .line 2858
    .line 2859
    .line 2860
    move-result-object v4

    .line 2861
    iput-object v4, v0, Lyu;->P:Ldk0;

    .line 2862
    .line 2863
    :cond_ae
    const/4 v12, 0x0

    .line 2864
    iput-boolean v12, v0, Lyu;->a0:Z

    .line 2865
    .line 2866
    if-nez v13, :cond_b1

    .line 2867
    .line 2868
    iget-object v4, v0, Lyu;->P:Ldk0;

    .line 2869
    .line 2870
    iget v4, v4, Ldk0;->e:I

    .line 2871
    .line 2872
    const/4 v5, 0x4

    .line 2873
    if-ne v4, v5, :cond_af

    .line 2874
    .line 2875
    goto :goto_58

    .line 2876
    :cond_af
    if-nez v1, :cond_b0

    .line 2877
    .line 2878
    const/4 v10, 0x2

    .line 2879
    if-eq v4, v10, :cond_b0

    .line 2880
    .line 2881
    const/4 v11, 0x3

    .line 2882
    if-ne v4, v11, :cond_b1

    .line 2883
    .line 2884
    iget v1, v0, Lyu;->c0:I

    .line 2885
    .line 2886
    if-eqz v1, :cond_b1

    .line 2887
    .line 2888
    :cond_b0
    invoke-virtual {v0, v2, v3}, Lyu;->V(J)V

    .line 2889
    .line 2890
    .line 2891
    :cond_b1
    :goto_58
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 2892
    .line 2893
    .line 2894
    return-void

    .line 2895
    :cond_b2
    new-instance v0, Lbv0;

    .line 2896
    .line 2897
    const/16 v1, 0xfa0

    .line 2898
    .line 2899
    const/4 v12, 0x0

    .line 2900
    invoke-direct {v0, v12, v1}, Lbv0;-><init>(II)V

    .line 2901
    .line 2902
    .line 2903
    throw v0

    .line 2904
    :cond_b3
    :goto_59
    return-void

    .line 2905
    :sswitch_data_0
    .sparse-switch
        -0x7e929daa -> :sswitch_14
        -0x50bb4913 -> :sswitch_13
        -0x505c61b5 -> :sswitch_12
        -0x4b671bf6 -> :sswitch_11
        -0x4a682ec7 -> :sswitch_10
        -0x19cc928c -> :sswitch_f
        -0x19cc928b -> :sswitch_e
        -0x3313c2e -> :sswitch_d
        -0x29bcc9c -> :sswitch_c
        0xb269698 -> :sswitch_b
        0xb26d66f -> :sswitch_a
        0x1c029e8a -> :sswitch_9
        0x3ed9fa67 -> :sswitch_8
        0x44ce7ed0 -> :sswitch_7
        0x4f623693 -> :sswitch_6
        0x59ae0c65 -> :sswitch_5
        0x59aeaa01 -> :sswitch_4
        0x59b1e81e -> :sswitch_3
        0x62816bb7 -> :sswitch_2
        0x71710385 -> :sswitch_1
        0x717677f9 -> :sswitch_0
    .end sparse-switch

    .line 2906
    .line 2907
    .line 2908
    .line 2909
    .line 2910
    .line 2911
    .line 2912
    .line 2913
    .line 2914
    .line 2915
    .line 2916
    .line 2917
    .line 2918
    .line 2919
    .line 2920
    .line 2921
    .line 2922
    .line 2923
    .line 2924
    .line 2925
    .line 2926
    .line 2927
    .line 2928
    .line 2929
    .line 2930
    .line 2931
    .line 2932
    .line 2933
    .line 2934
    .line 2935
    .line 2936
    .line 2937
    .line 2938
    .line 2939
    .line 2940
    .line 2941
    .line 2942
    .line 2943
    .line 2944
    .line 2945
    .line 2946
    .line 2947
    .line 2948
    .line 2949
    .line 2950
    .line 2951
    .line 2952
    .line 2953
    .line 2954
    .line 2955
    .line 2956
    .line 2957
    .line 2958
    .line 2959
    .line 2960
    .line 2961
    .line 2962
    .line 2963
    .line 2964
    .line 2965
    .line 2966
    .line 2967
    .line 2968
    .line 2969
    .line 2970
    .line 2971
    .line 2972
    .line 2973
    .line 2974
    .line 2975
    .line 2976
    .line 2977
    .line 2978
    .line 2979
    .line 2980
    .line 2981
    .line 2982
    .line 2983
    .line 2984
    .line 2985
    .line 2986
    .line 2987
    .line 2988
    .line 2989
    .line 2990
    .line 2991
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method public final j0(Lfk0;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lyu;->o:Ltw0;

    .line 2
    .line 3
    const/16 v1, 0x10

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Ltw0;->f(I)V

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Lyu;->u:Ldh;

    .line 9
    .line 10
    invoke-virtual {v0, p1}, Ldh;->l(Lfk0;)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0}, Ldh;->i()Lfk0;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    const/4 v0, 0x1

    .line 18
    iget v1, p1, Lfk0;->a:F

    .line 19
    .line 20
    invoke-virtual {p0, p1, v1, v0, v0}, Lyu;->x(Lfk0;FZZ)V

    .line 21
    .line 22
    .line 23
    return-void
.end method

.method public final k(Ljd0;IZJ)V
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v2, v0, Lyu;->c:[Luo0;

    .line 6
    .line 7
    aget-object v10, v2, p2

    .line 8
    .line 9
    invoke-virtual {v10}, Luo0;->k()Z

    .line 10
    .line 11
    .line 12
    move-result v2

    .line 13
    if-eqz v2, :cond_0

    .line 14
    .line 15
    goto/16 :goto_9

    .line 16
    .line 17
    :cond_0
    iget-object v2, v0, Lyu;->y:Lld0;

    .line 18
    .line 19
    iget-object v2, v2, Lld0;->i:Ljd0;

    .line 20
    .line 21
    const/4 v11, 0x1

    .line 22
    if-ne v1, v2, :cond_1

    .line 23
    .line 24
    move v12, v11

    .line 25
    goto :goto_0

    .line 26
    :cond_1
    const/4 v12, 0x0

    .line 27
    :goto_0
    iget-object v2, v1, Ljd0;->o:Lgz0;

    .line 28
    .line 29
    iget-object v4, v2, Lgz0;->j:Ljava/lang/Object;

    .line 30
    .line 31
    check-cast v4, [Lto0;

    .line 32
    .line 33
    aget-object v4, v4, p2

    .line 34
    .line 35
    iget-object v2, v2, Lgz0;->k:Ljava/lang/Object;

    .line 36
    .line 37
    check-cast v2, [Lzc;

    .line 38
    .line 39
    aget-object v2, v2, p2

    .line 40
    .line 41
    invoke-virtual {v0}, Lyu;->v0()Z

    .line 42
    .line 43
    .line 44
    move-result v5

    .line 45
    if-eqz v5, :cond_2

    .line 46
    .line 47
    iget-object v5, v0, Lyu;->P:Ldk0;

    .line 48
    .line 49
    iget v5, v5, Ldk0;->e:I

    .line 50
    .line 51
    const/4 v6, 0x3

    .line 52
    if-ne v5, v6, :cond_2

    .line 53
    .line 54
    move v13, v11

    .line 55
    goto :goto_1

    .line 56
    :cond_2
    const/4 v13, 0x0

    .line 57
    :goto_1
    if-nez p3, :cond_3

    .line 58
    .line 59
    if-eqz v13, :cond_3

    .line 60
    .line 61
    move v14, v11

    .line 62
    goto :goto_2

    .line 63
    :cond_3
    const/4 v14, 0x0

    .line 64
    :goto_2
    iget v5, v0, Lyu;->c0:I

    .line 65
    .line 66
    add-int/2addr v5, v11

    .line 67
    iput v5, v0, Lyu;->c0:I

    .line 68
    .line 69
    iget-object v5, v1, Ljd0;->c:[Loq0;

    .line 70
    .line 71
    aget-object v5, v5, p2

    .line 72
    .line 73
    iget-wide v7, v1, Ljd0;->p:J

    .line 74
    .line 75
    iget-object v6, v1, Ljd0;->g:Lkd0;

    .line 76
    .line 77
    iget-object v9, v6, Lkd0;->a:Lmd0;

    .line 78
    .line 79
    iget-object v15, v10, Luo0;->a:Lqo0;

    .line 80
    .line 81
    iget-object v6, v10, Luo0;->c:Lqo0;

    .line 82
    .line 83
    if-eqz v2, :cond_4

    .line 84
    .line 85
    iget-object v3, v2, Lzc;->c:[I

    .line 86
    .line 87
    array-length v3, v3

    .line 88
    goto :goto_3

    .line 89
    :cond_4
    const/4 v3, 0x0

    .line 90
    :goto_3
    new-array v11, v3, [Llw;

    .line 91
    .line 92
    move-object/from16 p2, v5

    .line 93
    .line 94
    const/4 v5, 0x0

    .line 95
    :goto_4
    if-ge v5, v3, :cond_5

    .line 96
    .line 97
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 98
    .line 99
    .line 100
    move/from16 p3, v3

    .line 101
    .line 102
    iget-object v3, v2, Lzc;->d:[Llw;

    .line 103
    .line 104
    aget-object v3, v3, v5

    .line 105
    .line 106
    aput-object v3, v11, v5

    .line 107
    .line 108
    add-int/lit8 v5, v5, 0x1

    .line 109
    .line 110
    move/from16 v3, p3

    .line 111
    .line 112
    goto :goto_4

    .line 113
    :cond_5
    iget v2, v10, Luo0;->d:I

    .line 114
    .line 115
    iget-object v3, v0, Lyu;->u:Ldh;

    .line 116
    .line 117
    if-eqz v2, :cond_6

    .line 118
    .line 119
    const/4 v5, 0x2

    .line 120
    if-eq v2, v5, :cond_6

    .line 121
    .line 122
    const/4 v5, 0x4

    .line 123
    if-ne v2, v5, :cond_7

    .line 124
    .line 125
    :cond_6
    move-object/from16 v2, p2

    .line 126
    .line 127
    move-wide/from16 v5, p4

    .line 128
    .line 129
    move/from16 v17, v13

    .line 130
    .line 131
    move-object v13, v3

    .line 132
    move-object v3, v11

    .line 133
    const/4 v11, 0x1

    .line 134
    goto :goto_6

    .line 135
    :cond_7
    const/4 v2, 0x1

    .line 136
    iput-boolean v2, v10, Luo0;->f:Z

    .line 137
    .line 138
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 139
    .line 140
    .line 141
    move-object v5, v6

    .line 142
    check-cast v5, Lxc;

    .line 143
    .line 144
    iget v15, v5, Lxc;->p:I

    .line 145
    .line 146
    if-nez v15, :cond_8

    .line 147
    .line 148
    move/from16 v16, v2

    .line 149
    .line 150
    goto :goto_5

    .line 151
    :cond_8
    const/16 v16, 0x0

    .line 152
    .line 153
    :goto_5
    invoke-static/range {v16 .. v16}, Lza2;->p(Z)V

    .line 154
    .line 155
    .line 156
    iput-object v4, v5, Lxc;->l:Lto0;

    .line 157
    .line 158
    iput-object v9, v5, Lxc;->y:Lmd0;

    .line 159
    .line 160
    iput v2, v5, Lxc;->p:I

    .line 161
    .line 162
    invoke-virtual {v5, v14, v12}, Lxc;->s(ZZ)V

    .line 163
    .line 164
    .line 165
    move-object/from16 v4, p2

    .line 166
    .line 167
    move v15, v2

    .line 168
    move-object v2, v5

    .line 169
    move/from16 v17, v13

    .line 170
    .line 171
    move-object v13, v3

    .line 172
    move-object v3, v11

    .line 173
    move-object v11, v6

    .line 174
    move-wide/from16 v5, p4

    .line 175
    .line 176
    invoke-virtual/range {v2 .. v9}, Lxc;->B([Llw;Loq0;JJLmd0;)V

    .line 177
    .line 178
    .line 179
    invoke-virtual {v2, v5, v6, v14, v15}, Lxc;->C(JZZ)V

    .line 180
    .line 181
    .line 182
    invoke-virtual {v13, v11}, Ldh;->h(Lqo0;)V

    .line 183
    .line 184
    .line 185
    goto :goto_8

    .line 186
    :goto_6
    iput-boolean v11, v10, Luo0;->e:Z

    .line 187
    .line 188
    move-object/from16 v18, v2

    .line 189
    .line 190
    move-object v2, v15

    .line 191
    check-cast v2, Lxc;

    .line 192
    .line 193
    iget v11, v2, Lxc;->p:I

    .line 194
    .line 195
    if-nez v11, :cond_9

    .line 196
    .line 197
    const/16 v16, 0x1

    .line 198
    .line 199
    goto :goto_7

    .line 200
    :cond_9
    const/16 v16, 0x0

    .line 201
    .line 202
    :goto_7
    invoke-static/range {v16 .. v16}, Lza2;->p(Z)V

    .line 203
    .line 204
    .line 205
    iput-object v4, v2, Lxc;->l:Lto0;

    .line 206
    .line 207
    iput-object v9, v2, Lxc;->y:Lmd0;

    .line 208
    .line 209
    const/4 v11, 0x1

    .line 210
    iput v11, v2, Lxc;->p:I

    .line 211
    .line 212
    invoke-virtual {v2, v14, v12}, Lxc;->s(ZZ)V

    .line 213
    .line 214
    .line 215
    move-object/from16 v4, v18

    .line 216
    .line 217
    invoke-virtual/range {v2 .. v9}, Lxc;->B([Llw;Loq0;JJLmd0;)V

    .line 218
    .line 219
    .line 220
    invoke-virtual {v2, v5, v6, v14, v11}, Lxc;->C(JZZ)V

    .line 221
    .line 222
    .line 223
    invoke-virtual {v13, v15}, Ldh;->h(Lqo0;)V

    .line 224
    .line 225
    .line 226
    :goto_8
    new-instance v2, Ltu;

    .line 227
    .line 228
    invoke-direct {v2, v0}, Ltu;-><init>(Lyu;)V

    .line 229
    .line 230
    .line 231
    invoke-virtual {v10, v1}, Luo0;->d(Ljd0;)Lqo0;

    .line 232
    .line 233
    .line 234
    move-result-object v0

    .line 235
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 236
    .line 237
    .line 238
    const/16 v1, 0xb

    .line 239
    .line 240
    invoke-interface {v0, v1, v2}, Ltk0;->g(ILjava/lang/Object;)V

    .line 241
    .line 242
    .line 243
    if-eqz v17, :cond_a

    .line 244
    .line 245
    if-eqz v12, :cond_a

    .line 246
    .line 247
    invoke-virtual {v10}, Luo0;->q()V

    .line 248
    .line 249
    .line 250
    :cond_a
    :goto_9
    return-void
.end method

.method public final k0(Lcu;)V
    .locals 2

    .line 1
    iput-object p1, p0, Lyu;->k0:Lcu;

    .line 2
    .line 3
    iget-object v0, p0, Lyu;->P:Ldk0;

    .line 4
    .line 5
    iget-object v0, v0, Ldk0;->a:Lzx0;

    .line 6
    .line 7
    iget-object p0, p0, Lyu;->y:Lld0;

    .line 8
    .line 9
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 13
    .line 14
    .line 15
    iget-object p1, p0, Lld0;->q:Ljava/util/ArrayList;

    .line 16
    .line 17
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 18
    .line 19
    .line 20
    move-result p1

    .line 21
    if-nez p1, :cond_1

    .line 22
    .line 23
    new-instance p1, Ljava/util/ArrayList;

    .line 24
    .line 25
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 26
    .line 27
    .line 28
    const/4 v0, 0x0

    .line 29
    :goto_0
    iget-object v1, p0, Lld0;->q:Ljava/util/ArrayList;

    .line 30
    .line 31
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 32
    .line 33
    .line 34
    move-result v1

    .line 35
    if-ge v0, v1, :cond_0

    .line 36
    .line 37
    iget-object v1, p0, Lld0;->q:Ljava/util/ArrayList;

    .line 38
    .line 39
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    move-result-object v1

    .line 43
    check-cast v1, Ljd0;

    .line 44
    .line 45
    invoke-virtual {v1}, Ljd0;->i()V

    .line 46
    .line 47
    .line 48
    add-int/lit8 v0, v0, 0x1

    .line 49
    .line 50
    goto :goto_0

    .line 51
    :cond_0
    iput-object p1, p0, Lld0;->q:Ljava/util/ArrayList;

    .line 52
    .line 53
    const/4 p1, 0x0

    .line 54
    iput-object p1, p0, Lld0;->m:Ljd0;

    .line 55
    .line 56
    invoke-virtual {p0}, Lld0;->q()V

    .line 57
    .line 58
    .line 59
    :cond_1
    return-void
.end method

.method public final l([ZJ)V
    .locals 8

    .line 1
    invoke-virtual {p0}, Lyu;->A()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    xor-int/lit8 v0, v0, 0x1

    .line 6
    .line 7
    invoke-static {v0}, Lza2;->p(Z)V

    .line 8
    .line 9
    .line 10
    iget-object v0, p0, Lyu;->y:Lld0;

    .line 11
    .line 12
    invoke-virtual {v0}, Lld0;->d()Ljd0;

    .line 13
    .line 14
    .line 15
    move-result-object v2

    .line 16
    iget-object v0, v2, Ljd0;->o:Lgz0;

    .line 17
    .line 18
    const/4 v1, 0x0

    .line 19
    move v3, v1

    .line 20
    :goto_0
    iget-object v7, p0, Lyu;->c:[Luo0;

    .line 21
    .line 22
    array-length v4, v7

    .line 23
    if-ge v3, v4, :cond_1

    .line 24
    .line 25
    invoke-virtual {v0, v3}, Lgz0;->f(I)Z

    .line 26
    .line 27
    .line 28
    move-result v4

    .line 29
    if-nez v4, :cond_0

    .line 30
    .line 31
    aget-object v4, v7, v3

    .line 32
    .line 33
    invoke-virtual {v4}, Luo0;->o()V

    .line 34
    .line 35
    .line 36
    :cond_0
    add-int/lit8 v3, v3, 0x1

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_1
    move v3, v1

    .line 40
    :goto_1
    array-length v1, v7

    .line 41
    if-ge v3, v1, :cond_3

    .line 42
    .line 43
    invoke-virtual {v0, v3}, Lgz0;->f(I)Z

    .line 44
    .line 45
    .line 46
    move-result v1

    .line 47
    if-eqz v1, :cond_2

    .line 48
    .line 49
    aget-object v1, v7, v3

    .line 50
    .line 51
    invoke-virtual {v1, v2}, Luo0;->j(Ljd0;)Z

    .line 52
    .line 53
    .line 54
    move-result v1

    .line 55
    if-nez v1, :cond_2

    .line 56
    .line 57
    aget-boolean v4, p1, v3

    .line 58
    .line 59
    move-object v1, p0

    .line 60
    move-wide v5, p2

    .line 61
    invoke-virtual/range {v1 .. v6}, Lyu;->k(Ljd0;IZJ)V

    .line 62
    .line 63
    .line 64
    goto :goto_2

    .line 65
    :cond_2
    move-object v1, p0

    .line 66
    move-wide v5, p2

    .line 67
    :goto_2
    add-int/lit8 v3, v3, 0x1

    .line 68
    .line 69
    move-object p0, v1

    .line 70
    move-wide p2, v5

    .line 71
    goto :goto_1

    .line 72
    :cond_3
    return-void
.end method

.method public final l0(I)V
    .locals 2

    .line 1
    iput p1, p0, Lyu;->X:I

    .line 2
    .line 3
    iget-object v0, p0, Lyu;->P:Ldk0;

    .line 4
    .line 5
    iget-object v0, v0, Ldk0;->a:Lzx0;

    .line 6
    .line 7
    iget-object v1, p0, Lyu;->y:Lld0;

    .line 8
    .line 9
    iput p1, v1, Lld0;->g:I

    .line 10
    .line 11
    invoke-virtual {v1, v0}, Lld0;->x(Lzx0;)I

    .line 12
    .line 13
    .line 14
    move-result p1

    .line 15
    and-int/lit8 v0, p1, 0x1

    .line 16
    .line 17
    if-eqz v0, :cond_0

    .line 18
    .line 19
    const/4 p1, 0x1

    .line 20
    invoke-virtual {p0, p1}, Lyu;->W(Z)V

    .line 21
    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    and-int/lit8 p1, p1, 0x2

    .line 25
    .line 26
    if-eqz p1, :cond_1

    .line 27
    .line 28
    invoke-virtual {p0}, Lyu;->g()V

    .line 29
    .line 30
    .line 31
    :cond_1
    :goto_0
    const/4 p1, 0x0

    .line 32
    invoke-virtual {p0, p1}, Lyu;->u(Z)V

    .line 33
    .line 34
    .line 35
    return-void
.end method

.method public final m(Lzx0;Ljava/lang/Object;J)J
    .locals 3

    .line 1
    iget-object v0, p0, Lyu;->s:Lxx0;

    .line 2
    .line 3
    invoke-virtual {p1, p2, v0}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 4
    .line 5
    .line 6
    move-result-object p2

    .line 7
    iget p2, p2, Lxx0;->c:I

    .line 8
    .line 9
    iget-object p0, p0, Lyu;->r:Lyx0;

    .line 10
    .line 11
    invoke-virtual {p1, p2, p0}, Lzx0;->n(ILyx0;)V

    .line 12
    .line 13
    .line 14
    iget-wide p1, p0, Lyx0;->e:J

    .line 15
    .line 16
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    cmp-long p1, p1, v1

    .line 22
    .line 23
    if-eqz p1, :cond_2

    .line 24
    .line 25
    invoke-virtual {p0}, Lyx0;->a()Z

    .line 26
    .line 27
    .line 28
    move-result p1

    .line 29
    if-eqz p1, :cond_2

    .line 30
    .line 31
    iget-boolean p1, p0, Lyx0;->h:Z

    .line 32
    .line 33
    if-nez p1, :cond_0

    .line 34
    .line 35
    goto :goto_1

    .line 36
    :cond_0
    iget-wide p1, p0, Lyx0;->f:J

    .line 37
    .line 38
    cmp-long v1, p1, v1

    .line 39
    .line 40
    if-nez v1, :cond_1

    .line 41
    .line 42
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 43
    .line 44
    .line 45
    move-result-wide p1

    .line 46
    goto :goto_0

    .line 47
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 48
    .line 49
    .line 50
    move-result-wide v1

    .line 51
    add-long/2addr p1, v1

    .line 52
    :goto_0
    iget-wide v1, p0, Lyx0;->e:J

    .line 53
    .line 54
    sub-long/2addr p1, v1

    .line 55
    invoke-static {p1, p2}, Lb11;->I(J)J

    .line 56
    .line 57
    .line 58
    move-result-wide p0

    .line 59
    iget-wide v0, v0, Lxx0;->e:J

    .line 60
    .line 61
    add-long/2addr p3, v0

    .line 62
    sub-long/2addr p0, p3

    .line 63
    return-wide p0

    .line 64
    :cond_2
    :goto_1
    return-wide v1
.end method

.method public final m0(Z)V
    .locals 4

    .line 1
    if-nez p1, :cond_2

    .line 2
    .line 3
    iget-object v0, p0, Lyu;->N:Lxu;

    .line 4
    .line 5
    const/16 v1, 0x25

    .line 6
    .line 7
    iget-object v2, p0, Lyu;->o:Ltw0;

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    iget-boolean v0, p0, Lyu;->M:Z

    .line 12
    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    iget-object v0, v2, Ltw0;->a:Landroid/os/Handler;

    .line 16
    .line 17
    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    if-nez v0, :cond_0

    .line 22
    .line 23
    iget v0, p0, Lyu;->O:I

    .line 24
    .line 25
    add-int/lit8 v0, v0, 0x1

    .line 26
    .line 27
    iput v0, p0, Lyu;->O:I

    .line 28
    .line 29
    :cond_0
    iget v0, p0, Lyu;->O:I

    .line 30
    .line 31
    if-lez v0, :cond_1

    .line 32
    .line 33
    new-instance v3, Lx2;

    .line 34
    .line 35
    invoke-direct {v3, p0, v0}, Lx2;-><init>(Lyu;I)V

    .line 36
    .line 37
    .line 38
    iget-object v0, p0, Lyu;->F:Ltw0;

    .line 39
    .line 40
    invoke-virtual {v0, v3}, Ltw0;->d(Ljava/lang/Runnable;)V

    .line 41
    .line 42
    .line 43
    :cond_1
    const/4 v0, 0x0

    .line 44
    iput v0, p0, Lyu;->O:I

    .line 45
    .line 46
    iput-boolean v0, p0, Lyu;->M:Z

    .line 47
    .line 48
    invoke-virtual {v2, v1}, Ltw0;->f(I)V

    .line 49
    .line 50
    .line 51
    iget-object v1, p0, Lyu;->N:Lxu;

    .line 52
    .line 53
    if-eqz v1, :cond_2

    .line 54
    .line 55
    invoke-virtual {p0, v1}, Lyu;->X(Lxu;)V

    .line 56
    .line 57
    .line 58
    const/4 v1, 0x0

    .line 59
    iput-object v1, p0, Lyu;->N:Lxu;

    .line 60
    .line 61
    iput-boolean v0, p0, Lyu;->M:Z

    .line 62
    .line 63
    :cond_2
    iput-boolean p1, p0, Lyu;->L:Z

    .line 64
    .line 65
    invoke-virtual {p0}, Lyu;->b()V

    .line 66
    .line 67
    .line 68
    return-void
.end method

.method public final n(Lzx0;)Landroid/util/Pair;
    .locals 11

    .line 1
    invoke-virtual {p1}, Lzx0;->p()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const-wide/16 v1, 0x0

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    sget-object p0, Ldk0;->u:Lmd0;

    .line 10
    .line 11
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    invoke-static {p0, p1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    return-object p0

    .line 20
    :cond_0
    iget-boolean v0, p0, Lyu;->Y:Z

    .line 21
    .line 22
    invoke-virtual {p1, v0}, Lzx0;->a(Z)I

    .line 23
    .line 24
    .line 25
    move-result v6

    .line 26
    iget-object v5, p0, Lyu;->s:Lxx0;

    .line 27
    .line 28
    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    iget-object v4, p0, Lyu;->r:Lyx0;

    .line 34
    .line 35
    move-object v3, p1

    .line 36
    invoke-virtual/range {v3 .. v8}, Lzx0;->i(Lyx0;Lxx0;IJ)Landroid/util/Pair;

    .line 37
    .line 38
    .line 39
    move-result-object p1

    .line 40
    iget-object v4, p0, Lyu;->P:Ldk0;

    .line 41
    .line 42
    iget-object v6, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 43
    .line 44
    const/4 v9, 0x1

    .line 45
    const/4 v10, 0x0

    .line 46
    move-object v5, v3

    .line 47
    iget-object v3, p0, Lyu;->y:Lld0;

    .line 48
    .line 49
    const-wide/16 v7, 0x0

    .line 50
    .line 51
    invoke-virtual/range {v3 .. v10}, Lld0;->v(Ldk0;Lzx0;Ljava/lang/Object;JZZ)Lmd0;

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    move-object v3, v5

    .line 56
    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 57
    .line 58
    check-cast p1, Ljava/lang/Long;

    .line 59
    .line 60
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    .line 61
    .line 62
    .line 63
    move-result-wide v4

    .line 64
    invoke-virtual {v0}, Lmd0;->c()Z

    .line 65
    .line 66
    .line 67
    move-result p1

    .line 68
    if-eqz p1, :cond_1

    .line 69
    .line 70
    iget-object p1, v0, Lmd0;->a:Ljava/lang/Object;

    .line 71
    .line 72
    iget-object p0, p0, Lyu;->s:Lxx0;

    .line 73
    .line 74
    invoke-virtual {v3, p1, p0}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 75
    .line 76
    .line 77
    iget p1, v0, Lmd0;->c:I

    .line 78
    .line 79
    iget v3, v0, Lmd0;->b:I

    .line 80
    .line 81
    invoke-virtual {p0, v3}, Lxx0;->e(I)I

    .line 82
    .line 83
    .line 84
    move-result v3

    .line 85
    if-ne p1, v3, :cond_2

    .line 86
    .line 87
    iget-object p0, p0, Lxx0;->g:Lc3;

    .line 88
    .line 89
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 90
    .line 91
    .line 92
    goto :goto_0

    .line 93
    :cond_1
    move-wide v1, v4

    .line 94
    :cond_2
    :goto_0
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 95
    .line 96
    .line 97
    move-result-object p0

    .line 98
    invoke-static {v0, p0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 99
    .line 100
    .line 101
    move-result-object p0

    .line 102
    return-object p0
.end method

.method public final n0(Lir0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lyu;->K:Lir0;

    .line 2
    .line 3
    invoke-virtual {p0}, Lyu;->b()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final o(Ljd0;I)J
    .locals 1

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    const-wide/16 p0, 0x0

    .line 4
    .line 5
    return-wide p0

    .line 6
    :cond_0
    iget-boolean v0, p1, Ljd0;->e:Z

    .line 7
    .line 8
    if-eqz v0, :cond_2

    .line 9
    .line 10
    iget-object p0, p0, Lyu;->c:[Luo0;

    .line 11
    .line 12
    aget-object v0, p0, p2

    .line 13
    .line 14
    invoke-virtual {v0, p1}, Luo0;->j(Ljd0;)Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    if-nez v0, :cond_1

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_1
    aget-object p0, p0, p2

    .line 22
    .line 23
    invoke-virtual {p0, p1}, Luo0;->d(Ljd0;)Lqo0;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    check-cast p0, Lxc;

    .line 31
    .line 32
    iget-wide p0, p0, Lxc;->u:J

    .line 33
    .line 34
    return-wide p0

    .line 35
    :cond_2
    :goto_0
    iget-wide p0, p1, Ljd0;->p:J

    .line 36
    .line 37
    return-wide p0
.end method

.method public final o0(Lxr0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lyu;->J:Lxr0;

    .line 2
    .line 3
    return-void
.end method

.method public final p(J)J
    .locals 7

    .line 1
    iget-object v0, p0, Lyu;->y:Lld0;

    .line 2
    .line 3
    iget-object v0, v0, Lld0;->l:Ljd0;

    .line 4
    .line 5
    const-wide/16 v1, 0x0

    .line 6
    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    return-wide v1

    .line 10
    :cond_0
    iget-wide v3, p0, Lyu;->e0:J

    .line 11
    .line 12
    iget-wide v5, v0, Ljd0;->p:J

    .line 13
    .line 14
    sub-long/2addr v3, v5

    .line 15
    sub-long/2addr p1, v3

    .line 16
    invoke-static {v1, v2, p1, p2}, Ljava/lang/Math;->max(JJ)J

    .line 17
    .line 18
    .line 19
    move-result-wide p0

    .line 20
    return-wide p0
.end method

.method public final p0(Z)V
    .locals 2

    .line 1
    iput-boolean p1, p0, Lyu;->Y:Z

    .line 2
    .line 3
    iget-object v0, p0, Lyu;->P:Ldk0;

    .line 4
    .line 5
    iget-object v0, v0, Ldk0;->a:Lzx0;

    .line 6
    .line 7
    iget-object v1, p0, Lyu;->y:Lld0;

    .line 8
    .line 9
    iput-boolean p1, v1, Lld0;->h:Z

    .line 10
    .line 11
    invoke-virtual {v1, v0}, Lld0;->x(Lzx0;)I

    .line 12
    .line 13
    .line 14
    move-result p1

    .line 15
    and-int/lit8 v0, p1, 0x1

    .line 16
    .line 17
    if-eqz v0, :cond_0

    .line 18
    .line 19
    const/4 p1, 0x1

    .line 20
    invoke-virtual {p0, p1}, Lyu;->W(Z)V

    .line 21
    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    and-int/lit8 p1, p1, 0x2

    .line 25
    .line 26
    if-eqz p1, :cond_1

    .line 27
    .line 28
    invoke-virtual {p0}, Lyu;->g()V

    .line 29
    .line 30
    .line 31
    :cond_1
    :goto_0
    const/4 p1, 0x0

    .line 32
    invoke-virtual {p0, p1}, Lyu;->u(Z)V

    .line 33
    .line 34
    .line 35
    return-void
.end method

.method public final q(I)V
    .locals 3

    .line 1
    iget-object v0, p0, Lyu;->P:Ldk0;

    .line 2
    .line 3
    iget-boolean v1, v0, Ldk0;->l:Z

    .line 4
    .line 5
    iget v2, v0, Ldk0;->n:I

    .line 6
    .line 7
    iget v0, v0, Ldk0;->m:I

    .line 8
    .line 9
    invoke-virtual {p0, p1, v2, v0, v1}, Lyu;->D0(IIIZ)V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public final q0(Lrs0;)V
    .locals 6

    .line 1
    iget-object v0, p0, Lyu;->Q:Lvu;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, v1}, Lvu;->c(I)V

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Lyu;->z:Lae0;

    .line 8
    .line 9
    iget-object v1, v0, Lae0;->c:Ljava/util/ArrayList;

    .line 10
    .line 11
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    iget-object v2, p1, Lrs0;->b:[I

    .line 16
    .line 17
    array-length v2, v2

    .line 18
    if-eq v2, v1, :cond_0

    .line 19
    .line 20
    new-instance v2, Lrs0;

    .line 21
    .line 22
    new-instance v3, Ljava/util/Random;

    .line 23
    .line 24
    iget-object p1, p1, Lrs0;->a:Ljava/util/Random;

    .line 25
    .line 26
    invoke-virtual {p1}, Ljava/util/Random;->nextLong()J

    .line 27
    .line 28
    .line 29
    move-result-wide v4

    .line 30
    invoke-direct {v3, v4, v5}, Ljava/util/Random;-><init>(J)V

    .line 31
    .line 32
    .line 33
    invoke-direct {v2, v3}, Lrs0;-><init>(Ljava/util/Random;)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {v2, v1}, Lrs0;->a(I)Lrs0;

    .line 37
    .line 38
    .line 39
    move-result-object p1

    .line 40
    :cond_0
    iput-object p1, v0, Lae0;->k:Lrs0;

    .line 41
    .line 42
    invoke-virtual {v0}, Lae0;->b()Lzx0;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    const/4 v0, 0x0

    .line 47
    invoke-virtual {p0, p1, v0}, Lyu;->v(Lzx0;Z)V

    .line 48
    .line 49
    .line 50
    return-void
.end method

.method public final r()V
    .locals 1

    .line 1
    iget v0, p0, Lyu;->n0:F

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lyu;->u0(F)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final r0(I)V
    .locals 3

    .line 1
    iget-object v0, p0, Lyu;->P:Ldk0;

    .line 2
    .line 3
    iget v1, v0, Ldk0;->e:I

    .line 4
    .line 5
    if-eq v1, p1, :cond_2

    .line 6
    .line 7
    const/4 v1, 0x2

    .line 8
    if-eq p1, v1, :cond_0

    .line 9
    .line 10
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    .line 11
    .line 12
    .line 13
    .line 14
    .line 15
    iput-wide v1, p0, Lyu;->j0:J

    .line 16
    .line 17
    :cond_0
    const/4 v1, 0x3

    .line 18
    if-eq p1, v1, :cond_1

    .line 19
    .line 20
    iget-boolean v1, v0, Ldk0;->p:Z

    .line 21
    .line 22
    if-eqz v1, :cond_1

    .line 23
    .line 24
    const/4 v1, 0x0

    .line 25
    invoke-virtual {v0, v1}, Ldk0;->h(Z)Ldk0;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    iput-object v0, p0, Lyu;->P:Ldk0;

    .line 30
    .line 31
    :cond_1
    iget-object v0, p0, Lyu;->P:Ldk0;

    .line 32
    .line 33
    invoke-virtual {v0, p1}, Ldk0;->g(I)Ldk0;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    iput-object p1, p0, Lyu;->P:Ldk0;

    .line 38
    .line 39
    :cond_2
    return-void
.end method

.method public final s(Lid0;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lyu;->y:Lld0;

    .line 2
    .line 3
    iget-object v1, v0, Lld0;->l:Ljd0;

    .line 4
    .line 5
    if-eqz v1, :cond_0

    .line 6
    .line 7
    iget-object v1, v1, Ljd0;->a:Lrb0;

    .line 8
    .line 9
    if-ne v1, p1, :cond_0

    .line 10
    .line 11
    iget-wide v1, p0, Lyu;->e0:J

    .line 12
    .line 13
    invoke-virtual {v0, v1, v2}, Lld0;->s(J)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0}, Lyu;->D()V

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    :cond_0
    iget-object v0, v0, Lld0;->m:Ljd0;

    .line 21
    .line 22
    if-eqz v0, :cond_1

    .line 23
    .line 24
    iget-object v0, v0, Ljd0;->a:Lrb0;

    .line 25
    .line 26
    if-ne v0, p1, :cond_1

    .line 27
    .line 28
    invoke-virtual {p0}, Lyu;->E()V

    .line 29
    .line 30
    .line 31
    :cond_1
    return-void
.end method

.method public final s0(Lq11;)V
    .locals 5

    .line 1
    iget-object p0, p0, Lyu;->c:[Luo0;

    .line 2
    .line 3
    array-length v0, p0

    .line 4
    const/4 v1, 0x0

    .line 5
    :goto_0
    if-ge v1, v0, :cond_2

    .line 6
    .line 7
    aget-object v2, p0, v1

    .line 8
    .line 9
    invoke-virtual {v2}, Luo0;->e()I

    .line 10
    .line 11
    .line 12
    move-result v3

    .line 13
    const/4 v4, 0x2

    .line 14
    if-eq v3, v4, :cond_0

    .line 15
    .line 16
    invoke-virtual {v2}, Luo0;->e()I

    .line 17
    .line 18
    .line 19
    move-result v3

    .line 20
    const/4 v4, 0x4

    .line 21
    if-eq v3, v4, :cond_0

    .line 22
    .line 23
    goto :goto_1

    .line 24
    :cond_0
    iget-object v3, v2, Luo0;->a:Lqo0;

    .line 25
    .line 26
    const/4 v4, 0x7

    .line 27
    invoke-interface {v3, v4, p1}, Ltk0;->g(ILjava/lang/Object;)V

    .line 28
    .line 29
    .line 30
    iget-object v2, v2, Luo0;->c:Lqo0;

    .line 31
    .line 32
    if-eqz v2, :cond_1

    .line 33
    .line 34
    invoke-interface {v2, v4, p1}, Ltk0;->g(ILjava/lang/Object;)V

    .line 35
    .line 36
    .line 37
    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_2
    return-void
.end method

.method public final t(Ljava/io/IOException;I)V
    .locals 2

    .line 1
    new-instance v0, Lzt;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1, p1, p2}, Lzt;-><init>(ILjava/lang/Exception;I)V

    .line 5
    .line 6
    .line 7
    iget-object p1, p0, Lyu;->y:Lld0;

    .line 8
    .line 9
    iget-object p1, p1, Lld0;->i:Ljd0;

    .line 10
    .line 11
    if-eqz p1, :cond_0

    .line 12
    .line 13
    iget-object p1, p1, Ljd0;->g:Lkd0;

    .line 14
    .line 15
    iget-object p1, p1, Lkd0;->a:Lmd0;

    .line 16
    .line 17
    invoke-virtual {v0, p1}, Lzt;->a(Lmd0;)Lzt;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    :cond_0
    const-string p1, "ExoPlayerImplInternal"

    .line 22
    .line 23
    const-string p2, "Playback error"

    .line 24
    .line 25
    invoke-static {p1, p2, v0}, Lou1;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 26
    .line 27
    .line 28
    invoke-virtual {p0, v1, v1}, Lyu;->y0(ZZ)V

    .line 29
    .line 30
    .line 31
    iget-object p1, p0, Lyu;->P:Ldk0;

    .line 32
    .line 33
    invoke-virtual {p1, v0}, Ldk0;->f(Lzt;)Ldk0;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    iput-object p1, p0, Lyu;->P:Ldk0;

    .line 38
    .line 39
    return-void
.end method

.method public final t0(Ljava/lang/Object;Lxi;)V
    .locals 7

    .line 1
    iget-object v0, p0, Lyu;->c:[Luo0;

    .line 2
    .line 3
    array-length v1, v0

    .line 4
    const/4 v2, 0x0

    .line 5
    :goto_0
    const/4 v3, 0x2

    .line 6
    if-ge v2, v1, :cond_3

    .line 7
    .line 8
    aget-object v4, v0, v2

    .line 9
    .line 10
    invoke-virtual {v4}, Luo0;->e()I

    .line 11
    .line 12
    .line 13
    move-result v5

    .line 14
    if-eq v5, v3, :cond_0

    .line 15
    .line 16
    goto :goto_2

    .line 17
    :cond_0
    iget v3, v4, Luo0;->d:I

    .line 18
    .line 19
    const/4 v5, 0x4

    .line 20
    const/4 v6, 0x1

    .line 21
    if-eq v3, v5, :cond_2

    .line 22
    .line 23
    if-ne v3, v6, :cond_1

    .line 24
    .line 25
    goto :goto_1

    .line 26
    :cond_1
    iget-object v3, v4, Luo0;->a:Lqo0;

    .line 27
    .line 28
    invoke-interface {v3, v6, p1}, Ltk0;->g(ILjava/lang/Object;)V

    .line 29
    .line 30
    .line 31
    goto :goto_2

    .line 32
    :cond_2
    :goto_1
    iget-object v3, v4, Luo0;->c:Lqo0;

    .line 33
    .line 34
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 35
    .line 36
    .line 37
    invoke-interface {v3, v6, p1}, Ltk0;->g(ILjava/lang/Object;)V

    .line 38
    .line 39
    .line 40
    :goto_2
    add-int/lit8 v2, v2, 0x1

    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_3
    iget-object p1, p0, Lyu;->P:Ldk0;

    .line 44
    .line 45
    iget p1, p1, Ldk0;->e:I

    .line 46
    .line 47
    const/4 v0, 0x3

    .line 48
    if-eq p1, v0, :cond_4

    .line 49
    .line 50
    if-ne p1, v3, :cond_5

    .line 51
    .line 52
    :cond_4
    iget-object p0, p0, Lyu;->o:Ltw0;

    .line 53
    .line 54
    invoke-virtual {p0, v3}, Ltw0;->g(I)V

    .line 55
    .line 56
    .line 57
    :cond_5
    if-eqz p2, :cond_6

    .line 58
    .line 59
    invoke-virtual {p2}, Lxi;->c()V

    .line 60
    .line 61
    .line 62
    :cond_6
    return-void
.end method

.method public final u(Z)V
    .locals 5

    .line 1
    iget-object v0, p0, Lyu;->y:Lld0;

    .line 2
    .line 3
    iget-object v0, v0, Lld0;->l:Ljd0;

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    iget-object v1, p0, Lyu;->P:Ldk0;

    .line 8
    .line 9
    iget-object v1, v1, Ldk0;->b:Lmd0;

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    iget-object v1, v0, Ljd0;->g:Lkd0;

    .line 13
    .line 14
    iget-object v1, v1, Lkd0;->a:Lmd0;

    .line 15
    .line 16
    :goto_0
    iget-object v2, p0, Lyu;->P:Ldk0;

    .line 17
    .line 18
    iget-object v2, v2, Ldk0;->k:Lmd0;

    .line 19
    .line 20
    invoke-virtual {v2, v1}, Lmd0;->equals(Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    move-result v2

    .line 24
    if-nez v2, :cond_1

    .line 25
    .line 26
    iget-object v3, p0, Lyu;->P:Ldk0;

    .line 27
    .line 28
    invoke-virtual {v3, v1}, Ldk0;->c(Lmd0;)Ldk0;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    iput-object v1, p0, Lyu;->P:Ldk0;

    .line 33
    .line 34
    :cond_1
    iget-object v1, p0, Lyu;->P:Ldk0;

    .line 35
    .line 36
    if-nez v0, :cond_2

    .line 37
    .line 38
    iget-wide v3, v1, Ldk0;->s:J

    .line 39
    .line 40
    goto :goto_1

    .line 41
    :cond_2
    invoke-virtual {v0}, Ljd0;->d()J

    .line 42
    .line 43
    .line 44
    move-result-wide v3

    .line 45
    :goto_1
    iput-wide v3, v1, Ldk0;->q:J

    .line 46
    .line 47
    iget-object v1, p0, Lyu;->P:Ldk0;

    .line 48
    .line 49
    iget-wide v3, v1, Ldk0;->q:J

    .line 50
    .line 51
    invoke-virtual {p0, v3, v4}, Lyu;->p(J)J

    .line 52
    .line 53
    .line 54
    move-result-wide v3

    .line 55
    iput-wide v3, v1, Ldk0;->r:J

    .line 56
    .line 57
    if-eqz v2, :cond_3

    .line 58
    .line 59
    if-eqz p1, :cond_4

    .line 60
    .line 61
    :cond_3
    if-eqz v0, :cond_4

    .line 62
    .line 63
    iget-boolean p1, v0, Ljd0;->e:Z

    .line 64
    .line 65
    if-eqz p1, :cond_4

    .line 66
    .line 67
    iget-object p1, v0, Ljd0;->g:Lkd0;

    .line 68
    .line 69
    iget-object p1, p1, Lkd0;->a:Lmd0;

    .line 70
    .line 71
    iget-object v0, v0, Ljd0;->o:Lgz0;

    .line 72
    .line 73
    invoke-virtual {p0, p1, v0}, Lyu;->B0(Lmd0;Lgz0;)V

    .line 74
    .line 75
    .line 76
    :cond_4
    return-void
.end method

.method public final u0(F)V
    .locals 6

    .line 1
    iput p1, p0, Lyu;->n0:F

    .line 2
    .line 3
    iget-object v0, p0, Lyu;->H:Lm8;

    .line 4
    .line 5
    iget v0, v0, Lm8;->g:F

    .line 6
    .line 7
    mul-float/2addr p1, v0

    .line 8
    iget-object p0, p0, Lyu;->c:[Luo0;

    .line 9
    .line 10
    array-length v0, p0

    .line 11
    const/4 v1, 0x0

    .line 12
    :goto_0
    if-ge v1, v0, :cond_2

    .line 13
    .line 14
    aget-object v2, p0, v1

    .line 15
    .line 16
    invoke-virtual {v2}, Luo0;->e()I

    .line 17
    .line 18
    .line 19
    move-result v3

    .line 20
    const/4 v4, 0x1

    .line 21
    if-eq v3, v4, :cond_0

    .line 22
    .line 23
    goto :goto_1

    .line 24
    :cond_0
    iget-object v3, v2, Luo0;->a:Lqo0;

    .line 25
    .line 26
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 27
    .line 28
    .line 29
    move-result-object v4

    .line 30
    const/4 v5, 0x2

    .line 31
    invoke-interface {v3, v5, v4}, Ltk0;->g(ILjava/lang/Object;)V

    .line 32
    .line 33
    .line 34
    iget-object v2, v2, Luo0;->c:Lqo0;

    .line 35
    .line 36
    if-eqz v2, :cond_1

    .line 37
    .line 38
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 39
    .line 40
    .line 41
    move-result-object v3

    .line 42
    invoke-interface {v2, v5, v3}, Ltk0;->g(ILjava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    .line 46
    .line 47
    goto :goto_0

    .line 48
    :cond_2
    return-void
.end method

.method public final v(Lzx0;Z)V
    .locals 45

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    iget-object v0, v1, Lyu;->P:Ldk0;

    .line 4
    .line 5
    iget-object v3, v1, Lyu;->d0:Lxu;

    .line 6
    .line 7
    iget-object v9, v1, Lyu;->y:Lld0;

    .line 8
    .line 9
    iget v4, v1, Lyu;->X:I

    .line 10
    .line 11
    iget-boolean v5, v1, Lyu;->Y:Z

    .line 12
    .line 13
    iget-object v2, v1, Lyu;->r:Lyx0;

    .line 14
    .line 15
    iget-object v8, v1, Lyu;->s:Lxx0;

    .line 16
    .line 17
    iget-boolean v10, v1, Lyu;->I:Z

    .line 18
    .line 19
    invoke-virtual/range {p1 .. p1}, Lzx0;->p()Z

    .line 20
    .line 21
    .line 22
    move-result v6

    .line 23
    const/4 v12, 0x4

    .line 24
    const-wide/16 v13, 0x0

    .line 25
    .line 26
    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    if-eqz v6, :cond_3

    .line 32
    .line 33
    sget-object v2, Ldk0;->u:Lmd0;

    .line 34
    .line 35
    iget-object v3, v0, Ldk0;->b:Lmd0;

    .line 36
    .line 37
    invoke-virtual {v2, v3}, Lmd0;->equals(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    move-result v3

    .line 41
    if-eqz v3, :cond_1

    .line 42
    .line 43
    iget-wide v3, v0, Ldk0;->s:J

    .line 44
    .line 45
    cmp-long v3, v3, v13

    .line 46
    .line 47
    if-eqz v3, :cond_0

    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_0
    const/16 v27, 0x0

    .line 51
    .line 52
    goto :goto_1

    .line 53
    :cond_1
    :goto_0
    const/16 v27, 0x1

    .line 54
    .line 55
    :goto_1
    if-eqz v27, :cond_2

    .line 56
    .line 57
    if-eqz p2, :cond_2

    .line 58
    .line 59
    iget-object v3, v0, Ldk0;->a:Lzx0;

    .line 60
    .line 61
    invoke-virtual {v3}, Lzx0;->p()Z

    .line 62
    .line 63
    .line 64
    move-result v3

    .line 65
    if-nez v3, :cond_2

    .line 66
    .line 67
    iget-object v3, v0, Ldk0;->a:Lzx0;

    .line 68
    .line 69
    iget-object v0, v0, Ldk0;->b:Lmd0;

    .line 70
    .line 71
    iget-object v0, v0, Lmd0;->a:Ljava/lang/Object;

    .line 72
    .line 73
    invoke-virtual {v3, v0, v8}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 74
    .line 75
    .line 76
    move-result-object v0

    .line 77
    iget-boolean v0, v0, Lxx0;->f:Z

    .line 78
    .line 79
    if-nez v0, :cond_2

    .line 80
    .line 81
    const/16 v28, 0x1

    .line 82
    .line 83
    goto :goto_2

    .line 84
    :cond_2
    const/16 v28, 0x0

    .line 85
    .line 86
    :goto_2
    new-instance v18, Lwu;

    .line 87
    .line 88
    const/16 v26, 0x0

    .line 89
    .line 90
    const/16 v29, 0x4

    .line 91
    .line 92
    const-wide/16 v20, 0x0

    .line 93
    .line 94
    const-wide v22, -0x7fffffffffffffffL    # -4.9E-324

    .line 95
    .line 96
    .line 97
    .line 98
    .line 99
    const/16 v24, 0x0

    .line 100
    .line 101
    const/16 v25, 0x1

    .line 102
    .line 103
    move-object/from16 v19, v2

    .line 104
    .line 105
    invoke-direct/range {v18 .. v29}, Lwu;-><init>(Lmd0;JJZZZZZI)V

    .line 106
    .line 107
    .line 108
    move-object/from16 v3, p1

    .line 109
    .line 110
    move-object/from16 v9, v18

    .line 111
    .line 112
    goto/16 :goto_1e

    .line 113
    .line 114
    :cond_3
    iget-object v6, v0, Ldk0;->b:Lmd0;

    .line 115
    .line 116
    iget-object v15, v6, Lmd0;->a:Ljava/lang/Object;

    .line 117
    .line 118
    iget-object v7, v0, Ldk0;->a:Lzx0;

    .line 119
    .line 120
    invoke-virtual {v7}, Lzx0;->p()Z

    .line 121
    .line 122
    .line 123
    move-result v19

    .line 124
    if-nez v19, :cond_5

    .line 125
    .line 126
    iget-object v11, v6, Lmd0;->a:Ljava/lang/Object;

    .line 127
    .line 128
    invoke-virtual {v7, v11, v8}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 129
    .line 130
    .line 131
    move-result-object v7

    .line 132
    iget-boolean v7, v7, Lxx0;->f:Z

    .line 133
    .line 134
    if-eqz v7, :cond_4

    .line 135
    .line 136
    goto :goto_3

    .line 137
    :cond_4
    move-object v11, v9

    .line 138
    const/4 v9, 0x0

    .line 139
    goto :goto_4

    .line 140
    :cond_5
    :goto_3
    move-object v11, v9

    .line 141
    const/4 v9, 0x1

    .line 142
    :goto_4
    iget-object v7, v0, Ldk0;->b:Lmd0;

    .line 143
    .line 144
    invoke-virtual {v7}, Lmd0;->c()Z

    .line 145
    .line 146
    .line 147
    move-result v7

    .line 148
    if-nez v7, :cond_7

    .line 149
    .line 150
    if-eqz v9, :cond_6

    .line 151
    .line 152
    goto :goto_5

    .line 153
    :cond_6
    iget-wide v13, v0, Ldk0;->s:J

    .line 154
    .line 155
    goto :goto_6

    .line 156
    :cond_7
    :goto_5
    iget-wide v13, v0, Ldk0;->c:J

    .line 157
    .line 158
    :goto_6
    const-wide/16 v22, 0x1

    .line 159
    .line 160
    const/4 v7, -0x1

    .line 161
    if-eqz v3, :cond_b

    .line 162
    .line 163
    move-object/from16 v24, v6

    .line 164
    .line 165
    move v6, v5

    .line 166
    move v5, v4

    .line 167
    const/4 v4, 0x1

    .line 168
    move-object v7, v2

    .line 169
    move-object/from16 v30, v24

    .line 170
    .line 171
    move-object/from16 v2, p1

    .line 172
    .line 173
    invoke-static/range {v2 .. v8}, Lyu;->T(Lzx0;Lxu;ZIZLyx0;Lxx0;)Landroid/util/Pair;

    .line 174
    .line 175
    .line 176
    move-result-object v4

    .line 177
    if-nez v4, :cond_8

    .line 178
    .line 179
    invoke-virtual {v2, v6}, Lzx0;->a(Z)I

    .line 180
    .line 181
    .line 182
    move-result v3

    .line 183
    move v5, v3

    .line 184
    move-wide v3, v13

    .line 185
    move-object/from16 v18, v15

    .line 186
    .line 187
    const/4 v6, 0x1

    .line 188
    const/4 v15, 0x0

    .line 189
    const/16 v24, 0x0

    .line 190
    .line 191
    goto :goto_9

    .line 192
    :cond_8
    iget-wide v5, v3, Lxu;->c:J

    .line 193
    .line 194
    cmp-long v3, v5, v16

    .line 195
    .line 196
    iget-object v5, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 197
    .line 198
    if-nez v3, :cond_9

    .line 199
    .line 200
    invoke-virtual {v2, v5, v8}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 201
    .line 202
    .line 203
    move-result-object v3

    .line 204
    iget v3, v3, Lxx0;->c:I

    .line 205
    .line 206
    move v5, v3

    .line 207
    move-wide/from16 v24, v13

    .line 208
    .line 209
    const/4 v6, 0x0

    .line 210
    goto :goto_7

    .line 211
    :cond_9
    iget-object v3, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 212
    .line 213
    check-cast v3, Ljava/lang/Long;

    .line 214
    .line 215
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    .line 216
    .line 217
    .line 218
    move-result-wide v3

    .line 219
    move-wide/from16 v24, v3

    .line 220
    .line 221
    move-object v15, v5

    .line 222
    const/4 v5, -0x1

    .line 223
    const/4 v6, 0x1

    .line 224
    :goto_7
    iget v3, v0, Ldk0;->e:I

    .line 225
    .line 226
    if-ne v3, v12, :cond_a

    .line 227
    .line 228
    const/4 v3, 0x1

    .line 229
    goto :goto_8

    .line 230
    :cond_a
    const/4 v3, 0x0

    .line 231
    :goto_8
    move-wide/from16 v43, v24

    .line 232
    .line 233
    move/from16 v24, v3

    .line 234
    .line 235
    move-wide/from16 v3, v43

    .line 236
    .line 237
    move-object/from16 v18, v15

    .line 238
    .line 239
    move v15, v6

    .line 240
    const/4 v6, 0x0

    .line 241
    :goto_9
    move/from16 v38, v6

    .line 242
    .line 243
    move/from16 v39, v15

    .line 244
    .line 245
    move-object/from16 v6, v18

    .line 246
    .line 247
    move/from16 v37, v24

    .line 248
    .line 249
    move-object/from16 v12, v30

    .line 250
    .line 251
    const/4 v15, -0x1

    .line 252
    goto/16 :goto_e

    .line 253
    .line 254
    :cond_b
    move-object v7, v2

    .line 255
    move-object/from16 v30, v6

    .line 256
    .line 257
    move-object/from16 v2, p1

    .line 258
    .line 259
    move v6, v5

    .line 260
    move v5, v4

    .line 261
    iget-object v3, v0, Ldk0;->a:Lzx0;

    .line 262
    .line 263
    invoke-virtual {v3}, Lzx0;->p()Z

    .line 264
    .line 265
    .line 266
    move-result v3

    .line 267
    if-eqz v3, :cond_c

    .line 268
    .line 269
    invoke-virtual {v2, v6}, Lzx0;->a(Z)I

    .line 270
    .line 271
    .line 272
    move-result v3

    .line 273
    move v5, v3

    .line 274
    move-wide v3, v13

    .line 275
    move-object v6, v15

    .line 276
    move-object/from16 v12, v30

    .line 277
    .line 278
    const/4 v15, -0x1

    .line 279
    :goto_a
    const/16 v37, 0x0

    .line 280
    .line 281
    const/16 v38, 0x0

    .line 282
    .line 283
    const/16 v39, 0x0

    .line 284
    .line 285
    goto/16 :goto_e

    .line 286
    .line 287
    :cond_c
    invoke-virtual {v2, v15}, Lzx0;->b(Ljava/lang/Object;)I

    .line 288
    .line 289
    .line 290
    move-result v3

    .line 291
    const/4 v4, -0x1

    .line 292
    if-ne v3, v4, :cond_e

    .line 293
    .line 294
    move-object v3, v7

    .line 295
    iget-object v7, v0, Ldk0;->a:Lzx0;

    .line 296
    .line 297
    move-object/from16 v43, v8

    .line 298
    .line 299
    move-object v8, v2

    .line 300
    move-object v2, v3

    .line 301
    move-object/from16 v3, v43

    .line 302
    .line 303
    move-object/from16 v43, v15

    .line 304
    .line 305
    move v15, v4

    .line 306
    move v4, v5

    .line 307
    move v5, v6

    .line 308
    move-object/from16 v6, v43

    .line 309
    .line 310
    invoke-static/range {v2 .. v8}, Lyu;->U(Lyx0;Lxx0;IZLjava/lang/Object;Lzx0;Lzx0;)I

    .line 311
    .line 312
    .line 313
    move-result v4

    .line 314
    move-object/from16 v43, v3

    .line 315
    .line 316
    move-object v3, v2

    .line 317
    move-object v2, v8

    .line 318
    move-object/from16 v8, v43

    .line 319
    .line 320
    if-ne v4, v15, :cond_d

    .line 321
    .line 322
    invoke-virtual {v2, v5}, Lzx0;->a(Z)I

    .line 323
    .line 324
    .line 325
    move-result v4

    .line 326
    move v7, v4

    .line 327
    const/4 v4, 0x1

    .line 328
    goto :goto_b

    .line 329
    :cond_d
    move v7, v4

    .line 330
    const/4 v4, 0x0

    .line 331
    :goto_b
    move/from16 v38, v4

    .line 332
    .line 333
    move v5, v7

    .line 334
    move-object/from16 v12, v30

    .line 335
    .line 336
    const/16 v37, 0x0

    .line 337
    .line 338
    :goto_c
    const/16 v39, 0x0

    .line 339
    .line 340
    move-object v7, v3

    .line 341
    move-wide v3, v13

    .line 342
    goto/16 :goto_e

    .line 343
    .line 344
    :cond_e
    move-object v3, v7

    .line 345
    move-object v6, v15

    .line 346
    move v15, v4

    .line 347
    cmp-long v4, v13, v16

    .line 348
    .line 349
    if-nez v4, :cond_f

    .line 350
    .line 351
    invoke-virtual {v2, v6, v8}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 352
    .line 353
    .line 354
    move-result-object v4

    .line 355
    iget v7, v4, Lxx0;->c:I

    .line 356
    .line 357
    move v5, v7

    .line 358
    move-object/from16 v12, v30

    .line 359
    .line 360
    const/16 v37, 0x0

    .line 361
    .line 362
    const/16 v38, 0x0

    .line 363
    .line 364
    goto :goto_c

    .line 365
    :cond_f
    if-eqz v9, :cond_12

    .line 366
    .line 367
    iget-object v4, v0, Ldk0;->a:Lzx0;

    .line 368
    .line 369
    move-object/from16 v5, v30

    .line 370
    .line 371
    iget-object v7, v5, Lmd0;->a:Ljava/lang/Object;

    .line 372
    .line 373
    invoke-virtual {v4, v7, v8}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 374
    .line 375
    .line 376
    iget-object v4, v0, Ldk0;->a:Lzx0;

    .line 377
    .line 378
    iget v7, v8, Lxx0;->c:I

    .line 379
    .line 380
    move-wide/from16 v24, v13

    .line 381
    .line 382
    const-wide/16 v12, 0x0

    .line 383
    .line 384
    invoke-virtual {v4, v7, v3, v12, v13}, Lzx0;->m(ILyx0;J)Lyx0;

    .line 385
    .line 386
    .line 387
    move-result-object v4

    .line 388
    iget v4, v4, Lyx0;->m:I

    .line 389
    .line 390
    iget-object v7, v0, Ldk0;->a:Lzx0;

    .line 391
    .line 392
    iget-object v12, v5, Lmd0;->a:Ljava/lang/Object;

    .line 393
    .line 394
    invoke-virtual {v7, v12}, Lzx0;->b(Ljava/lang/Object;)I

    .line 395
    .line 396
    .line 397
    move-result v7

    .line 398
    if-ne v4, v7, :cond_10

    .line 399
    .line 400
    iget-wide v12, v8, Lxx0;->e:J

    .line 401
    .line 402
    add-long v13, v24, v12

    .line 403
    .line 404
    invoke-virtual {v2, v6, v8}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 405
    .line 406
    .line 407
    move-result-object v4

    .line 408
    iget v4, v4, Lxx0;->c:I

    .line 409
    .line 410
    move-object v12, v5

    .line 411
    move-wide v6, v13

    .line 412
    move v5, v4

    .line 413
    move-object v4, v8

    .line 414
    invoke-virtual/range {v2 .. v7}, Lzx0;->i(Lyx0;Lxx0;IJ)Landroid/util/Pair;

    .line 415
    .line 416
    .line 417
    move-result-object v5

    .line 418
    iget-object v4, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 419
    .line 420
    iget-object v5, v5, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 421
    .line 422
    check-cast v5, Ljava/lang/Long;

    .line 423
    .line 424
    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    .line 425
    .line 426
    .line 427
    move-result-wide v5

    .line 428
    move-object v7, v3

    .line 429
    move-wide/from16 v13, v24

    .line 430
    .line 431
    move-wide/from16 v43, v5

    .line 432
    .line 433
    move-object v6, v4

    .line 434
    move-wide/from16 v3, v43

    .line 435
    .line 436
    goto :goto_d

    .line 437
    :cond_10
    move-object v12, v5

    .line 438
    invoke-virtual {v2, v6, v8}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 439
    .line 440
    .line 441
    move-result-object v4

    .line 442
    iget-wide v4, v4, Lxx0;->d:J

    .line 443
    .line 444
    cmp-long v4, v4, v16

    .line 445
    .line 446
    if-eqz v4, :cond_11

    .line 447
    .line 448
    iget-wide v4, v8, Lxx0;->d:J

    .line 449
    .line 450
    sub-long v4, v4, v22

    .line 451
    .line 452
    move-wide/from16 v13, v24

    .line 453
    .line 454
    invoke-static {v13, v14, v4, v5}, Ljava/lang/Math;->min(JJ)J

    .line 455
    .line 456
    .line 457
    move-result-wide v4

    .line 458
    move-object v7, v3

    .line 459
    const-wide/16 v2, 0x0

    .line 460
    .line 461
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    .line 462
    .line 463
    .line 464
    move-result-wide v4

    .line 465
    move-wide v3, v4

    .line 466
    goto :goto_d

    .line 467
    :cond_11
    move-object v7, v3

    .line 468
    move-wide/from16 v13, v24

    .line 469
    .line 470
    move-wide v3, v13

    .line 471
    :goto_d
    move v5, v15

    .line 472
    const/16 v37, 0x0

    .line 473
    .line 474
    const/16 v38, 0x0

    .line 475
    .line 476
    const/16 v39, 0x1

    .line 477
    .line 478
    goto :goto_e

    .line 479
    :cond_12
    move-object v7, v3

    .line 480
    move-object/from16 v12, v30

    .line 481
    .line 482
    move-wide v3, v13

    .line 483
    move v5, v15

    .line 484
    goto/16 :goto_a

    .line 485
    .line 486
    :goto_e
    if-eq v5, v15, :cond_13

    .line 487
    .line 488
    move-object v2, v7

    .line 489
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    .line 490
    .line 491
    .line 492
    .line 493
    .line 494
    move-object v3, v2

    .line 495
    move-object v4, v8

    .line 496
    move-object/from16 v2, p1

    .line 497
    .line 498
    invoke-virtual/range {v2 .. v7}, Lzx0;->i(Lyx0;Lxx0;IJ)Landroid/util/Pair;

    .line 499
    .line 500
    .line 501
    move-result-object v3

    .line 502
    iget-object v6, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 503
    .line 504
    iget-object v2, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 505
    .line 506
    check-cast v2, Ljava/lang/Long;

    .line 507
    .line 508
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    .line 509
    .line 510
    .line 511
    move-result-wide v3

    .line 512
    move-object v5, v6

    .line 513
    move-object v2, v11

    .line 514
    move-wide v6, v3

    .line 515
    move-object v3, v0

    .line 516
    move-object v0, v8

    .line 517
    move v8, v10

    .line 518
    move-wide/from16 v10, v16

    .line 519
    .line 520
    :goto_f
    move-object/from16 v4, p1

    .line 521
    .line 522
    goto :goto_10

    .line 523
    :cond_13
    move-object v5, v6

    .line 524
    move-object v2, v11

    .line 525
    move-wide v6, v3

    .line 526
    move-object v3, v0

    .line 527
    move-object v0, v8

    .line 528
    move v8, v10

    .line 529
    move-wide v10, v6

    .line 530
    goto :goto_f

    .line 531
    :goto_10
    invoke-virtual/range {v2 .. v9}, Lld0;->v(Ldk0;Lzx0;Ljava/lang/Object;JZZ)Lmd0;

    .line 532
    .line 533
    .line 534
    move-result-object v2

    .line 535
    move-object v8, v4

    .line 536
    move-object v4, v3

    .line 537
    move-object v3, v8

    .line 538
    move-wide v7, v6

    .line 539
    move-object v6, v5

    .line 540
    iget v5, v2, Lmd0;->e:I

    .line 541
    .line 542
    move/from16 v24, v9

    .line 543
    .line 544
    if-eq v5, v15, :cond_15

    .line 545
    .line 546
    iget v9, v12, Lmd0;->e:I

    .line 547
    .line 548
    if-eq v9, v15, :cond_14

    .line 549
    .line 550
    if-lt v5, v9, :cond_14

    .line 551
    .line 552
    goto :goto_11

    .line 553
    :cond_14
    const/4 v5, 0x0

    .line 554
    goto :goto_12

    .line 555
    :cond_15
    :goto_11
    const/4 v5, 0x1

    .line 556
    :goto_12
    iget-object v9, v12, Lmd0;->a:Ljava/lang/Object;

    .line 557
    .line 558
    invoke-virtual {v9, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 559
    .line 560
    .line 561
    move-result v9

    .line 562
    if-eqz v9, :cond_16

    .line 563
    .line 564
    invoke-virtual {v12}, Lmd0;->c()Z

    .line 565
    .line 566
    .line 567
    move-result v25

    .line 568
    if-nez v25, :cond_16

    .line 569
    .line 570
    invoke-virtual {v2}, Lmd0;->c()Z

    .line 571
    .line 572
    .line 573
    move-result v25

    .line 574
    if-nez v25, :cond_16

    .line 575
    .line 576
    if-eqz v5, :cond_16

    .line 577
    .line 578
    const/4 v5, 0x1

    .line 579
    goto :goto_13

    .line 580
    :cond_16
    const/4 v5, 0x0

    .line 581
    :goto_13
    invoke-virtual {v3, v6, v0}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 582
    .line 583
    .line 584
    move-result-object v15

    .line 585
    if-nez v24, :cond_19

    .line 586
    .line 587
    cmp-long v13, v13, v10

    .line 588
    .line 589
    if-nez v13, :cond_19

    .line 590
    .line 591
    iget-object v13, v12, Lmd0;->a:Ljava/lang/Object;

    .line 592
    .line 593
    iget v14, v12, Lmd0;->b:I

    .line 594
    .line 595
    move/from16 v24, v5

    .line 596
    .line 597
    iget-object v5, v2, Lmd0;->a:Ljava/lang/Object;

    .line 598
    .line 599
    invoke-virtual {v13, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 600
    .line 601
    .line 602
    move-result v5

    .line 603
    if-nez v5, :cond_17

    .line 604
    .line 605
    goto :goto_14

    .line 606
    :cond_17
    invoke-virtual {v12}, Lmd0;->c()Z

    .line 607
    .line 608
    .line 609
    move-result v5

    .line 610
    if-eqz v5, :cond_18

    .line 611
    .line 612
    invoke-virtual {v15, v14}, Lxx0;->g(I)Z

    .line 613
    .line 614
    .line 615
    :cond_18
    invoke-virtual {v2}, Lmd0;->c()Z

    .line 616
    .line 617
    .line 618
    move-result v5

    .line 619
    if-eqz v5, :cond_1a

    .line 620
    .line 621
    iget v5, v2, Lmd0;->b:I

    .line 622
    .line 623
    invoke-virtual {v15, v5}, Lxx0;->g(I)Z

    .line 624
    .line 625
    .line 626
    goto :goto_14

    .line 627
    :cond_19
    move/from16 v24, v5

    .line 628
    .line 629
    :cond_1a
    :goto_14
    if-nez v24, :cond_1b

    .line 630
    .line 631
    goto :goto_15

    .line 632
    :cond_1b
    move-object v2, v12

    .line 633
    :goto_15
    invoke-virtual {v2}, Lmd0;->c()Z

    .line 634
    .line 635
    .line 636
    move-result v5

    .line 637
    if-eqz v5, :cond_1e

    .line 638
    .line 639
    invoke-virtual {v2, v12}, Lmd0;->equals(Ljava/lang/Object;)Z

    .line 640
    .line 641
    .line 642
    move-result v5

    .line 643
    if-eqz v5, :cond_1c

    .line 644
    .line 645
    iget-wide v13, v4, Ldk0;->s:J

    .line 646
    .line 647
    move-wide/from16 v35, v10

    .line 648
    .line 649
    move-wide/from16 v33, v13

    .line 650
    .line 651
    goto/16 :goto_18

    .line 652
    .line 653
    :cond_1c
    iget-object v5, v2, Lmd0;->a:Ljava/lang/Object;

    .line 654
    .line 655
    invoke-virtual {v3, v5, v0}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 656
    .line 657
    .line 658
    iget v5, v2, Lmd0;->c:I

    .line 659
    .line 660
    iget v6, v2, Lmd0;->b:I

    .line 661
    .line 662
    invoke-virtual {v0, v6}, Lxx0;->e(I)I

    .line 663
    .line 664
    .line 665
    move-result v6

    .line 666
    if-ne v5, v6, :cond_1d

    .line 667
    .line 668
    iget-object v5, v0, Lxx0;->g:Lc3;

    .line 669
    .line 670
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 671
    .line 672
    .line 673
    :cond_1d
    move-wide/from16 v35, v10

    .line 674
    .line 675
    const-wide/16 v33, 0x0

    .line 676
    .line 677
    goto :goto_18

    .line 678
    :cond_1e
    if-eqz v9, :cond_21

    .line 679
    .line 680
    invoke-virtual {v12}, Lmd0;->c()Z

    .line 681
    .line 682
    .line 683
    move-result v5

    .line 684
    if-eqz v5, :cond_21

    .line 685
    .line 686
    invoke-virtual {v3, v6, v0}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 687
    .line 688
    .line 689
    move-result-object v5

    .line 690
    iget-object v5, v5, Lxx0;->g:Lc3;

    .line 691
    .line 692
    iget v9, v12, Lmd0;->b:I

    .line 693
    .line 694
    invoke-virtual {v5, v9}, Lc3;->a(I)La3;

    .line 695
    .line 696
    .line 697
    move-result-object v5

    .line 698
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 699
    .line 700
    .line 701
    iget-wide v13, v4, Ldk0;->c:J

    .line 702
    .line 703
    cmp-long v9, v13, v16

    .line 704
    .line 705
    if-eqz v9, :cond_1f

    .line 706
    .line 707
    const-wide/16 v20, 0x0

    .line 708
    .line 709
    cmp-long v9, v20, v13

    .line 710
    .line 711
    if-gtz v9, :cond_1f

    .line 712
    .line 713
    goto :goto_17

    .line 714
    :cond_1f
    iget v9, v5, La3;->a:I

    .line 715
    .line 716
    iget v12, v12, Lmd0;->c:I

    .line 717
    .line 718
    if-le v9, v12, :cond_21

    .line 719
    .line 720
    iget-object v5, v5, La3;->e:[I

    .line 721
    .line 722
    aget v5, v5, v12

    .line 723
    .line 724
    const/4 v9, 0x2

    .line 725
    if-ne v5, v9, :cond_21

    .line 726
    .line 727
    invoke-virtual {v3, v6, v0}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 728
    .line 729
    .line 730
    move-result-object v5

    .line 731
    iget-wide v5, v5, Lxx0;->d:J

    .line 732
    .line 733
    cmp-long v9, v5, v16

    .line 734
    .line 735
    if-eqz v9, :cond_20

    .line 736
    .line 737
    sub-long v5, v5, v22

    .line 738
    .line 739
    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(JJ)J

    .line 740
    .line 741
    .line 742
    move-result-wide v5

    .line 743
    move-wide v13, v5

    .line 744
    goto :goto_16

    .line 745
    :cond_20
    move-wide v13, v7

    .line 746
    :goto_16
    move-wide/from16 v33, v13

    .line 747
    .line 748
    move-wide/from16 v35, v33

    .line 749
    .line 750
    goto :goto_18

    .line 751
    :cond_21
    :goto_17
    move-wide/from16 v33, v7

    .line 752
    .line 753
    move-wide/from16 v35, v10

    .line 754
    .line 755
    :goto_18
    iget-object v5, v4, Ldk0;->b:Lmd0;

    .line 756
    .line 757
    invoke-virtual {v2, v5}, Lmd0;->equals(Ljava/lang/Object;)Z

    .line 758
    .line 759
    .line 760
    move-result v5

    .line 761
    if-eqz v5, :cond_23

    .line 762
    .line 763
    iget-wide v5, v4, Ldk0;->s:J

    .line 764
    .line 765
    cmp-long v5, v33, v5

    .line 766
    .line 767
    if-eqz v5, :cond_22

    .line 768
    .line 769
    goto :goto_19

    .line 770
    :cond_22
    const/16 v40, 0x0

    .line 771
    .line 772
    goto :goto_1a

    .line 773
    :cond_23
    :goto_19
    const/16 v40, 0x1

    .line 774
    .line 775
    :goto_1a
    iget-object v5, v4, Ldk0;->b:Lmd0;

    .line 776
    .line 777
    iget-object v5, v5, Lmd0;->a:Ljava/lang/Object;

    .line 778
    .line 779
    invoke-virtual {v3, v5}, Lzx0;->b(Ljava/lang/Object;)I

    .line 780
    .line 781
    .line 782
    move-result v5

    .line 783
    const/4 v15, -0x1

    .line 784
    if-ne v5, v15, :cond_24

    .line 785
    .line 786
    const/4 v5, 0x4

    .line 787
    goto :goto_1b

    .line 788
    :cond_24
    const/4 v5, 0x3

    .line 789
    :goto_1b
    iget-object v6, v2, Lmd0;->a:Ljava/lang/Object;

    .line 790
    .line 791
    iget-object v7, v4, Ldk0;->b:Lmd0;

    .line 792
    .line 793
    iget-object v7, v7, Lmd0;->a:Ljava/lang/Object;

    .line 794
    .line 795
    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 796
    .line 797
    .line 798
    move-result v6

    .line 799
    if-eqz v6, :cond_26

    .line 800
    .line 801
    iget v6, v2, Lmd0;->b:I

    .line 802
    .line 803
    if-eq v6, v15, :cond_26

    .line 804
    .line 805
    iget-object v6, v2, Lmd0;->a:Ljava/lang/Object;

    .line 806
    .line 807
    invoke-virtual {v3, v6, v0}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 808
    .line 809
    .line 810
    move-result-object v6

    .line 811
    iget-object v6, v6, Lxx0;->g:Lc3;

    .line 812
    .line 813
    iget v7, v2, Lmd0;->b:I

    .line 814
    .line 815
    invoke-virtual {v6, v7}, Lc3;->a(I)La3;

    .line 816
    .line 817
    .line 818
    move-result-object v6

    .line 819
    iget v7, v2, Lmd0;->c:I

    .line 820
    .line 821
    iget-object v6, v6, La3;->e:[I

    .line 822
    .line 823
    array-length v8, v6

    .line 824
    if-ge v7, v8, :cond_25

    .line 825
    .line 826
    aget v6, v6, v7

    .line 827
    .line 828
    const/4 v9, 0x2

    .line 829
    if-eq v6, v9, :cond_26

    .line 830
    .line 831
    :cond_25
    const/16 v42, 0x0

    .line 832
    .line 833
    goto :goto_1c

    .line 834
    :cond_26
    move/from16 v42, v5

    .line 835
    .line 836
    :goto_1c
    if-eqz v40, :cond_27

    .line 837
    .line 838
    if-eqz p2, :cond_27

    .line 839
    .line 840
    iget-object v5, v4, Ldk0;->a:Lzx0;

    .line 841
    .line 842
    invoke-virtual {v5}, Lzx0;->p()Z

    .line 843
    .line 844
    .line 845
    move-result v5

    .line 846
    if-nez v5, :cond_27

    .line 847
    .line 848
    iget-object v5, v4, Ldk0;->a:Lzx0;

    .line 849
    .line 850
    iget-object v4, v4, Ldk0;->b:Lmd0;

    .line 851
    .line 852
    iget-object v4, v4, Lmd0;->a:Ljava/lang/Object;

    .line 853
    .line 854
    invoke-virtual {v5, v4, v0}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 855
    .line 856
    .line 857
    move-result-object v0

    .line 858
    iget-boolean v0, v0, Lxx0;->f:Z

    .line 859
    .line 860
    if-nez v0, :cond_27

    .line 861
    .line 862
    const/16 v41, 0x1

    .line 863
    .line 864
    goto :goto_1d

    .line 865
    :cond_27
    const/16 v41, 0x0

    .line 866
    .line 867
    :goto_1d
    new-instance v31, Lwu;

    .line 868
    .line 869
    move-object/from16 v32, v2

    .line 870
    .line 871
    invoke-direct/range {v31 .. v42}, Lwu;-><init>(Lmd0;JJZZZZZI)V

    .line 872
    .line 873
    .line 874
    move-object/from16 v9, v31

    .line 875
    .line 876
    :goto_1e
    iget-object v8, v9, Lwu;->a:Lmd0;

    .line 877
    .line 878
    iget-wide v10, v9, Lwu;->b:J

    .line 879
    .line 880
    const/4 v12, 0x0

    .line 881
    :try_start_0
    iget-boolean v0, v9, Lwu;->e:Z

    .line 882
    .line 883
    if-eqz v0, :cond_29

    .line 884
    .line 885
    iget-object v0, v1, Lyu;->P:Ldk0;

    .line 886
    .line 887
    iget v0, v0, Ldk0;->e:I

    .line 888
    .line 889
    const/4 v2, 0x1

    .line 890
    if-eq v0, v2, :cond_28

    .line 891
    .line 892
    const/4 v0, 0x4

    .line 893
    invoke-virtual {v1, v0}, Lyu;->r0(I)V

    .line 894
    .line 895
    .line 896
    :cond_28
    const/4 v4, 0x0

    .line 897
    goto :goto_20

    .line 898
    :catchall_0
    move-exception v0

    .line 899
    move-object v13, v3

    .line 900
    :goto_1f
    move-object v2, v8

    .line 901
    goto/16 :goto_2b

    .line 902
    .line 903
    :goto_20
    invoke-virtual {v1, v4, v4, v4, v2}, Lyu;->P(ZZZZ)V

    .line 904
    .line 905
    .line 906
    :cond_29
    iget-object v0, v1, Lyu;->c:[Luo0;

    .line 907
    .line 908
    array-length v2, v0

    .line 909
    const/4 v4, 0x0

    .line 910
    :goto_21
    if-ge v4, v2, :cond_2c

    .line 911
    .line 912
    aget-object v5, v0, v4

    .line 913
    .line 914
    iget-object v6, v5, Luo0;->a:Lqo0;

    .line 915
    .line 916
    check-cast v6, Lxc;

    .line 917
    .line 918
    iget-object v7, v6, Lxc;->x:Lzx0;

    .line 919
    .line 920
    invoke-static {v7, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 921
    .line 922
    .line 923
    move-result v7

    .line 924
    if-nez v7, :cond_2a

    .line 925
    .line 926
    iput-object v3, v6, Lxc;->x:Lzx0;

    .line 927
    .line 928
    invoke-virtual {v6}, Lxc;->F()V

    .line 929
    .line 930
    .line 931
    invoke-virtual {v6}, Lxc;->z()V

    .line 932
    .line 933
    .line 934
    :cond_2a
    iget-object v5, v5, Luo0;->c:Lqo0;

    .line 935
    .line 936
    if-eqz v5, :cond_2b

    .line 937
    .line 938
    check-cast v5, Lxc;

    .line 939
    .line 940
    iget-object v6, v5, Lxc;->x:Lzx0;

    .line 941
    .line 942
    invoke-static {v6, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 943
    .line 944
    .line 945
    move-result v6

    .line 946
    if-nez v6, :cond_2b

    .line 947
    .line 948
    iput-object v3, v5, Lxc;->x:Lzx0;

    .line 949
    .line 950
    invoke-virtual {v5}, Lxc;->F()V

    .line 951
    .line 952
    .line 953
    invoke-virtual {v5}, Lxc;->z()V

    .line 954
    .line 955
    .line 956
    :cond_2b
    add-int/lit8 v4, v4, 0x1

    .line 957
    .line 958
    goto :goto_21

    .line 959
    :cond_2c
    iget-boolean v0, v9, Lwu;->g:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 960
    .line 961
    if-nez v0, :cond_31

    .line 962
    .line 963
    :try_start_1
    iget-object v0, v1, Lyu;->c:[Luo0;

    .line 964
    .line 965
    array-length v0, v0

    .line 966
    new-array v6, v0, [J

    .line 967
    .line 968
    const/4 v0, 0x0

    .line 969
    :goto_22
    iget-object v2, v1, Lyu;->c:[Luo0;

    .line 970
    .line 971
    array-length v4, v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 972
    if-ge v0, v4, :cond_2d

    .line 973
    .line 974
    :try_start_2
    iget-object v2, v1, Lyu;->y:Lld0;

    .line 975
    .line 976
    iget-object v2, v2, Lld0;->j:[Ljd0;

    .line 977
    .line 978
    aget-object v2, v2, v0

    .line 979
    .line 980
    invoke-virtual {v1, v2, v0}, Lyu;->o(Ljd0;I)J

    .line 981
    .line 982
    .line 983
    move-result-wide v4

    .line 984
    aput-wide v4, v6, v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 985
    .line 986
    add-int/lit8 v0, v0, 0x1

    .line 987
    .line 988
    goto :goto_22

    .line 989
    :cond_2d
    :try_start_3
    array-length v0, v2

    .line 990
    new-array v7, v0, [J

    .line 991
    .line 992
    const/4 v0, 0x0

    .line 993
    :goto_23
    iget-object v2, v1, Lyu;->c:[Luo0;

    .line 994
    .line 995
    array-length v2, v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 996
    iget-object v4, v1, Lyu;->y:Lld0;

    .line 997
    .line 998
    if-ge v0, v2, :cond_2e

    .line 999
    .line 1000
    :try_start_4
    iget-object v2, v4, Lld0;->k:[Ljd0;

    .line 1001
    .line 1002
    aget-object v2, v2, v0

    .line 1003
    .line 1004
    invoke-virtual {v1, v2, v0}, Lyu;->o(Ljd0;I)J

    .line 1005
    .line 1006
    .line 1007
    move-result-wide v4

    .line 1008
    aput-wide v4, v7, v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 1009
    .line 1010
    add-int/lit8 v0, v0, 0x1

    .line 1011
    .line 1012
    goto :goto_23

    .line 1013
    :cond_2e
    move-object v2, v4

    .line 1014
    :try_start_5
    iget-wide v4, v1, Lyu;->e0:J

    .line 1015
    .line 1016
    invoke-virtual/range {v2 .. v7}, Lld0;->y(Lzx0;J[J[J)I

    .line 1017
    .line 1018
    .line 1019
    move-result v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 1020
    move-object v7, v3

    .line 1021
    and-int/lit8 v2, v0, 0x1

    .line 1022
    .line 1023
    if-eqz v2, :cond_2f

    .line 1024
    .line 1025
    const/4 v4, 0x0

    .line 1026
    :try_start_6
    invoke-virtual {v1, v4}, Lyu;->W(Z)V

    .line 1027
    .line 1028
    .line 1029
    goto :goto_25

    .line 1030
    :catchall_1
    move-exception v0

    .line 1031
    :goto_24
    move-object v13, v7

    .line 1032
    goto/16 :goto_1f

    .line 1033
    .line 1034
    :cond_2f
    const/16 v19, 0x2

    .line 1035
    .line 1036
    and-int/lit8 v0, v0, 0x2

    .line 1037
    .line 1038
    if-eqz v0, :cond_30

    .line 1039
    .line 1040
    invoke-virtual {v1}, Lyu;->g()V

    .line 1041
    .line 1042
    .line 1043
    :cond_30
    :goto_25
    move-object v2, v8

    .line 1044
    goto :goto_28

    .line 1045
    :catchall_2
    move-exception v0

    .line 1046
    move-object v7, v3

    .line 1047
    goto :goto_24

    .line 1048
    :cond_31
    move-object v7, v3

    .line 1049
    invoke-virtual {v7}, Lzx0;->p()Z

    .line 1050
    .line 1051
    .line 1052
    move-result v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 1053
    if-nez v0, :cond_30

    .line 1054
    .line 1055
    :try_start_7
    iget-object v0, v1, Lyu;->y:Lld0;

    .line 1056
    .line 1057
    iget-object v0, v0, Lld0;->i:Ljd0;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 1058
    .line 1059
    :goto_26
    if-eqz v0, :cond_33

    .line 1060
    .line 1061
    :try_start_8
    iget-object v2, v0, Ljd0;->g:Lkd0;

    .line 1062
    .line 1063
    iget-object v2, v2, Lkd0;->a:Lmd0;

    .line 1064
    .line 1065
    invoke-virtual {v2, v8}, Lmd0;->equals(Ljava/lang/Object;)Z

    .line 1066
    .line 1067
    .line 1068
    move-result v2

    .line 1069
    if-eqz v2, :cond_32

    .line 1070
    .line 1071
    iget-object v2, v1, Lyu;->y:Lld0;

    .line 1072
    .line 1073
    iget-object v3, v0, Ljd0;->g:Lkd0;

    .line 1074
    .line 1075
    invoke-virtual {v2, v7, v3}, Lld0;->m(Lzx0;Lkd0;)Lkd0;

    .line 1076
    .line 1077
    .line 1078
    move-result-object v2

    .line 1079
    iput-object v2, v0, Ljd0;->g:Lkd0;

    .line 1080
    .line 1081
    :cond_32
    iget-object v0, v0, Ljd0;->m:Ljd0;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 1082
    .line 1083
    goto :goto_26

    .line 1084
    :cond_33
    :try_start_9
    iget-boolean v6, v9, Lwu;->d:Z

    .line 1085
    .line 1086
    invoke-virtual {v1}, Lyu;->A()Z

    .line 1087
    .line 1088
    .line 1089
    move-result v5
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 1090
    move-object v2, v8

    .line 1091
    move-wide v3, v10

    .line 1092
    :try_start_a
    invoke-virtual/range {v1 .. v6}, Lyu;->Y(Lmd0;JZZ)J

    .line 1093
    .line 1094
    .line 1095
    move-result-wide v10
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 1096
    goto :goto_28

    .line 1097
    :catchall_3
    move-exception v0

    .line 1098
    move-wide v10, v3

    .line 1099
    :goto_27
    move-object v13, v7

    .line 1100
    goto/16 :goto_2b

    .line 1101
    .line 1102
    :catchall_4
    move-exception v0

    .line 1103
    move-object v2, v8

    .line 1104
    goto :goto_27

    .line 1105
    :goto_28
    iget-object v0, v1, Lyu;->P:Ldk0;

    .line 1106
    .line 1107
    iget-object v4, v0, Ldk0;->a:Lzx0;

    .line 1108
    .line 1109
    iget-object v5, v0, Ldk0;->b:Lmd0;

    .line 1110
    .line 1111
    iget-boolean v0, v9, Lwu;->f:Z

    .line 1112
    .line 1113
    if-eqz v0, :cond_34

    .line 1114
    .line 1115
    move-wide v6, v10

    .line 1116
    goto :goto_29

    .line 1117
    :cond_34
    move-wide/from16 v6, v16

    .line 1118
    .line 1119
    :goto_29
    const/4 v8, 0x0

    .line 1120
    move-object v3, v2

    .line 1121
    move-object/from16 v2, p1

    .line 1122
    .line 1123
    invoke-virtual/range {v1 .. v8}, Lyu;->F0(Lzx0;Lmd0;Lzx0;Lmd0;JZ)V

    .line 1124
    .line 1125
    .line 1126
    move-object v13, v2

    .line 1127
    move-object v2, v3

    .line 1128
    iget-boolean v0, v9, Lwu;->g:Z

    .line 1129
    .line 1130
    if-nez v0, :cond_35

    .line 1131
    .line 1132
    iget-wide v3, v9, Lwu;->c:J

    .line 1133
    .line 1134
    iget-object v0, v1, Lyu;->P:Ldk0;

    .line 1135
    .line 1136
    iget-wide v5, v0, Ldk0;->c:J

    .line 1137
    .line 1138
    cmp-long v0, v3, v5

    .line 1139
    .line 1140
    if-eqz v0, :cond_37

    .line 1141
    .line 1142
    :cond_35
    iget-wide v5, v9, Lwu;->c:J

    .line 1143
    .line 1144
    iget-boolean v0, v9, Lwu;->h:Z

    .line 1145
    .line 1146
    if-eqz v0, :cond_36

    .line 1147
    .line 1148
    move-wide v3, v10

    .line 1149
    move-wide v7, v3

    .line 1150
    goto :goto_2a

    .line 1151
    :cond_36
    iget-object v3, v1, Lyu;->P:Ldk0;

    .line 1152
    .line 1153
    iget-wide v3, v3, Ldk0;->d:J

    .line 1154
    .line 1155
    move-wide v7, v3

    .line 1156
    move-wide v3, v10

    .line 1157
    :goto_2a
    iget v10, v9, Lwu;->i:I

    .line 1158
    .line 1159
    move v9, v0

    .line 1160
    invoke-virtual/range {v1 .. v10}, Lyu;->y(Lmd0;JJJZI)Ldk0;

    .line 1161
    .line 1162
    .line 1163
    move-result-object v0

    .line 1164
    iput-object v0, v1, Lyu;->P:Ldk0;

    .line 1165
    .line 1166
    :cond_37
    invoke-virtual {v1}, Lyu;->Q()V

    .line 1167
    .line 1168
    .line 1169
    iget-object v0, v1, Lyu;->P:Ldk0;

    .line 1170
    .line 1171
    iget-object v0, v0, Ldk0;->a:Lzx0;

    .line 1172
    .line 1173
    invoke-virtual {v1, v13, v0}, Lyu;->S(Lzx0;Lzx0;)V

    .line 1174
    .line 1175
    .line 1176
    iget-object v0, v1, Lyu;->P:Ldk0;

    .line 1177
    .line 1178
    invoke-virtual {v0, v13}, Ldk0;->i(Lzx0;)Ldk0;

    .line 1179
    .line 1180
    .line 1181
    move-result-object v0

    .line 1182
    iput-object v0, v1, Lyu;->P:Ldk0;

    .line 1183
    .line 1184
    invoke-virtual {v13}, Lzx0;->p()Z

    .line 1185
    .line 1186
    .line 1187
    move-result v0

    .line 1188
    if-nez v0, :cond_38

    .line 1189
    .line 1190
    iput-object v12, v1, Lyu;->d0:Lxu;

    .line 1191
    .line 1192
    :cond_38
    const/4 v4, 0x0

    .line 1193
    invoke-virtual {v1, v4}, Lyu;->u(Z)V

    .line 1194
    .line 1195
    .line 1196
    iget-object v0, v1, Lyu;->o:Ltw0;

    .line 1197
    .line 1198
    const/4 v9, 0x2

    .line 1199
    invoke-virtual {v0, v9}, Ltw0;->g(I)V

    .line 1200
    .line 1201
    .line 1202
    return-void

    .line 1203
    :goto_2b
    iget-object v3, v1, Lyu;->P:Ldk0;

    .line 1204
    .line 1205
    iget-object v4, v3, Ldk0;->a:Lzx0;

    .line 1206
    .line 1207
    iget-object v5, v3, Ldk0;->b:Lmd0;

    .line 1208
    .line 1209
    iget-boolean v3, v9, Lwu;->f:Z

    .line 1210
    .line 1211
    if-eqz v3, :cond_39

    .line 1212
    .line 1213
    move-wide v6, v10

    .line 1214
    goto :goto_2c

    .line 1215
    :cond_39
    move-wide/from16 v6, v16

    .line 1216
    .line 1217
    :goto_2c
    const/4 v8, 0x0

    .line 1218
    move-object v3, v2

    .line 1219
    move-object v2, v13

    .line 1220
    invoke-virtual/range {v1 .. v8}, Lyu;->F0(Lzx0;Lmd0;Lzx0;Lmd0;JZ)V

    .line 1221
    .line 1222
    .line 1223
    move-object v2, v3

    .line 1224
    iget-boolean v3, v9, Lwu;->g:Z

    .line 1225
    .line 1226
    if-nez v3, :cond_3a

    .line 1227
    .line 1228
    iget-wide v3, v9, Lwu;->c:J

    .line 1229
    .line 1230
    iget-object v5, v1, Lyu;->P:Ldk0;

    .line 1231
    .line 1232
    iget-wide v5, v5, Ldk0;->c:J

    .line 1233
    .line 1234
    cmp-long v3, v3, v5

    .line 1235
    .line 1236
    if-eqz v3, :cond_3c

    .line 1237
    .line 1238
    :cond_3a
    iget-wide v5, v9, Lwu;->c:J

    .line 1239
    .line 1240
    iget-boolean v3, v9, Lwu;->h:Z

    .line 1241
    .line 1242
    if-eqz v3, :cond_3b

    .line 1243
    .line 1244
    move-wide v7, v10

    .line 1245
    goto :goto_2d

    .line 1246
    :cond_3b
    iget-object v4, v1, Lyu;->P:Ldk0;

    .line 1247
    .line 1248
    iget-wide v7, v4, Ldk0;->d:J

    .line 1249
    .line 1250
    :goto_2d
    iget v4, v9, Lwu;->i:I

    .line 1251
    .line 1252
    move v9, v3

    .line 1253
    move-wide/from16 v43, v10

    .line 1254
    .line 1255
    move v10, v4

    .line 1256
    move-wide/from16 v3, v43

    .line 1257
    .line 1258
    invoke-virtual/range {v1 .. v10}, Lyu;->y(Lmd0;JJJZI)Ldk0;

    .line 1259
    .line 1260
    .line 1261
    move-result-object v2

    .line 1262
    iput-object v2, v1, Lyu;->P:Ldk0;

    .line 1263
    .line 1264
    :cond_3c
    invoke-virtual {v1}, Lyu;->Q()V

    .line 1265
    .line 1266
    .line 1267
    iget-object v2, v1, Lyu;->P:Ldk0;

    .line 1268
    .line 1269
    iget-object v2, v2, Ldk0;->a:Lzx0;

    .line 1270
    .line 1271
    invoke-virtual {v1, v13, v2}, Lyu;->S(Lzx0;Lzx0;)V

    .line 1272
    .line 1273
    .line 1274
    iget-object v2, v1, Lyu;->P:Ldk0;

    .line 1275
    .line 1276
    invoke-virtual {v2, v13}, Ldk0;->i(Lzx0;)Ldk0;

    .line 1277
    .line 1278
    .line 1279
    move-result-object v2

    .line 1280
    iput-object v2, v1, Lyu;->P:Ldk0;

    .line 1281
    .line 1282
    invoke-virtual {v13}, Lzx0;->p()Z

    .line 1283
    .line 1284
    .line 1285
    move-result v2

    .line 1286
    if-nez v2, :cond_3d

    .line 1287
    .line 1288
    iput-object v12, v1, Lyu;->d0:Lxu;

    .line 1289
    .line 1290
    :cond_3d
    const/4 v4, 0x0

    .line 1291
    invoke-virtual {v1, v4}, Lyu;->u(Z)V

    .line 1292
    .line 1293
    .line 1294
    iget-object v1, v1, Lyu;->o:Ltw0;

    .line 1295
    .line 1296
    const/4 v9, 0x2

    .line 1297
    invoke-virtual {v1, v9}, Ltw0;->g(I)V

    .line 1298
    .line 1299
    .line 1300
    throw v0
.end method

.method public final v0()Z
    .locals 1

    .line 1
    iget-object p0, p0, Lyu;->P:Ldk0;

    .line 2
    .line 3
    iget-boolean v0, p0, Ldk0;->l:Z

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    iget p0, p0, Ldk0;->n:I

    .line 8
    .line 9
    if-nez p0, :cond_0

    .line 10
    .line 11
    const/4 p0, 0x1

    .line 12
    return p0

    .line 13
    :cond_0
    const/4 p0, 0x0

    .line 14
    return p0
.end method

.method public final w(Lid0;)V
    .locals 12

    .line 1
    iget-object v0, p0, Lyu;->y:Lld0;

    .line 2
    .line 3
    iget-object v1, v0, Lld0;->l:Ljd0;

    .line 4
    .line 5
    iget-object v2, p0, Lyu;->u:Ldh;

    .line 6
    .line 7
    const/4 v3, 0x1

    .line 8
    if-eqz v1, :cond_2

    .line 9
    .line 10
    iget-object v4, v1, Ljd0;->a:Lrb0;

    .line 11
    .line 12
    if-ne v4, p1, :cond_2

    .line 13
    .line 14
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 15
    .line 16
    .line 17
    iget-boolean p1, v1, Ljd0;->e:Z

    .line 18
    .line 19
    if-nez p1, :cond_0

    .line 20
    .line 21
    invoke-virtual {v2}, Ldh;->i()Lfk0;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    iget p1, p1, Lfk0;->a:F

    .line 26
    .line 27
    iget-object v2, p0, Lyu;->P:Ldk0;

    .line 28
    .line 29
    iget-object v2, v2, Ldk0;->a:Lzx0;

    .line 30
    .line 31
    invoke-virtual {v1, p1, v2}, Ljd0;->f(FLzx0;)V

    .line 32
    .line 33
    .line 34
    :cond_0
    iget-object p1, v1, Ljd0;->g:Lkd0;

    .line 35
    .line 36
    iget-object p1, p1, Lkd0;->a:Lmd0;

    .line 37
    .line 38
    iget-object v2, v1, Ljd0;->o:Lgz0;

    .line 39
    .line 40
    invoke-virtual {p0, p1, v2}, Lyu;->B0(Lmd0;Lgz0;)V

    .line 41
    .line 42
    .line 43
    iget-object p1, v0, Lld0;->i:Ljd0;

    .line 44
    .line 45
    if-ne v1, p1, :cond_1

    .line 46
    .line 47
    iget-object p1, v1, Ljd0;->g:Lkd0;

    .line 48
    .line 49
    iget-wide v4, p1, Lkd0;->b:J

    .line 50
    .line 51
    invoke-virtual {p0, v4, v5, v3}, Lyu;->R(JZ)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {p0}, Lyu;->A()Z

    .line 55
    .line 56
    .line 57
    move-result p1

    .line 58
    xor-int/2addr p1, v3

    .line 59
    invoke-static {p1}, Lza2;->p(Z)V

    .line 60
    .line 61
    .line 62
    iget-object p1, p0, Lyu;->c:[Luo0;

    .line 63
    .line 64
    array-length p1, p1

    .line 65
    new-array p1, p1, [Z

    .line 66
    .line 67
    invoke-virtual {v0}, Lld0;->d()Ljd0;

    .line 68
    .line 69
    .line 70
    move-result-object v0

    .line 71
    invoke-virtual {v0}, Ljd0;->e()J

    .line 72
    .line 73
    .line 74
    move-result-wide v2

    .line 75
    invoke-virtual {p0, p1, v2, v3}, Lyu;->l([ZJ)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {p0, v1}, Lyu;->b0(Ljd0;)V

    .line 79
    .line 80
    .line 81
    iget-object p1, p0, Lyu;->P:Ldk0;

    .line 82
    .line 83
    iget-object v3, p1, Ldk0;->b:Lmd0;

    .line 84
    .line 85
    iget-object v0, v1, Ljd0;->g:Lkd0;

    .line 86
    .line 87
    iget-wide v4, v0, Lkd0;->b:J

    .line 88
    .line 89
    iget-wide v6, p1, Ldk0;->c:J

    .line 90
    .line 91
    const/4 v10, 0x0

    .line 92
    const/4 v11, 0x5

    .line 93
    move-wide v8, v4

    .line 94
    move-object v2, p0

    .line 95
    invoke-virtual/range {v2 .. v11}, Lyu;->y(Lmd0;JJJZI)Ldk0;

    .line 96
    .line 97
    .line 98
    move-result-object p0

    .line 99
    move-object v1, v2

    .line 100
    iput-object p0, v1, Lyu;->P:Ldk0;

    .line 101
    .line 102
    goto :goto_0

    .line 103
    :cond_1
    move-object v1, p0

    .line 104
    :goto_0
    invoke-virtual {v1}, Lyu;->D()V

    .line 105
    .line 106
    .line 107
    return-void

    .line 108
    :cond_2
    move-object v1, p0

    .line 109
    const/4 p0, 0x0

    .line 110
    :goto_1
    iget-object v4, v0, Lld0;->q:Ljava/util/ArrayList;

    .line 111
    .line 112
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 113
    .line 114
    .line 115
    move-result v4

    .line 116
    if-ge p0, v4, :cond_4

    .line 117
    .line 118
    iget-object v4, v0, Lld0;->q:Ljava/util/ArrayList;

    .line 119
    .line 120
    invoke-virtual {v4, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 121
    .line 122
    .line 123
    move-result-object v4

    .line 124
    check-cast v4, Ljd0;

    .line 125
    .line 126
    iget-object v5, v4, Ljd0;->a:Lrb0;

    .line 127
    .line 128
    if-ne v5, p1, :cond_3

    .line 129
    .line 130
    goto :goto_2

    .line 131
    :cond_3
    add-int/lit8 p0, p0, 0x1

    .line 132
    .line 133
    goto :goto_1

    .line 134
    :cond_4
    const/4 v4, 0x0

    .line 135
    :goto_2
    if-eqz v4, :cond_5

    .line 136
    .line 137
    iget-boolean p0, v4, Ljd0;->e:Z

    .line 138
    .line 139
    xor-int/2addr p0, v3

    .line 140
    invoke-static {p0}, Lza2;->p(Z)V

    .line 141
    .line 142
    .line 143
    invoke-virtual {v2}, Ldh;->i()Lfk0;

    .line 144
    .line 145
    .line 146
    move-result-object p0

    .line 147
    iget p0, p0, Lfk0;->a:F

    .line 148
    .line 149
    iget-object v2, v1, Lyu;->P:Ldk0;

    .line 150
    .line 151
    iget-object v2, v2, Ldk0;->a:Lzx0;

    .line 152
    .line 153
    invoke-virtual {v4, p0, v2}, Ljd0;->f(FLzx0;)V

    .line 154
    .line 155
    .line 156
    iget-object p0, v0, Lld0;->m:Ljd0;

    .line 157
    .line 158
    if-eqz p0, :cond_5

    .line 159
    .line 160
    iget-object p0, p0, Ljd0;->a:Lrb0;

    .line 161
    .line 162
    if-ne p0, p1, :cond_5

    .line 163
    .line 164
    invoke-virtual {v1}, Lyu;->E()V

    .line 165
    .line 166
    .line 167
    :cond_5
    return-void
.end method

.method public final w0(Lzx0;Lmd0;)Z
    .locals 2

    .line 1
    invoke-virtual {p2}, Lmd0;->c()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_1

    .line 6
    .line 7
    invoke-virtual {p1}, Lzx0;->p()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    iget-object p2, p2, Lmd0;->a:Ljava/lang/Object;

    .line 15
    .line 16
    iget-object v0, p0, Lyu;->s:Lxx0;

    .line 17
    .line 18
    invoke-virtual {p1, p2, v0}, Lzx0;->g(Ljava/lang/Object;Lxx0;)Lxx0;

    .line 19
    .line 20
    .line 21
    move-result-object p2

    .line 22
    iget p2, p2, Lxx0;->c:I

    .line 23
    .line 24
    iget-object p0, p0, Lyu;->r:Lyx0;

    .line 25
    .line 26
    invoke-virtual {p1, p2, p0}, Lzx0;->n(ILyx0;)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {p0}, Lyx0;->a()Z

    .line 30
    .line 31
    .line 32
    move-result p1

    .line 33
    if-eqz p1, :cond_1

    .line 34
    .line 35
    iget-boolean p1, p0, Lyx0;->h:Z

    .line 36
    .line 37
    if-eqz p1, :cond_1

    .line 38
    .line 39
    iget-wide p0, p0, Lyx0;->e:J

    .line 40
    .line 41
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 42
    .line 43
    .line 44
    .line 45
    .line 46
    cmp-long p0, p0, v0

    .line 47
    .line 48
    if-eqz p0, :cond_1

    .line 49
    .line 50
    const/4 p0, 0x1

    .line 51
    return p0

    .line 52
    :cond_1
    :goto_0
    const/4 p0, 0x0

    .line 53
    return p0
.end method

.method public final x(Lfk0;FZZ)V
    .locals 30

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    if-eqz p3, :cond_1

    .line 4
    .line 5
    if-eqz p4, :cond_0

    .line 6
    .line 7
    iget-object v1, v0, Lyu;->Q:Lvu;

    .line 8
    .line 9
    const/4 v2, 0x1

    .line 10
    invoke-virtual {v1, v2}, Lvu;->c(I)V

    .line 11
    .line 12
    .line 13
    :cond_0
    iget-object v1, v0, Lyu;->P:Ldk0;

    .line 14
    .line 15
    new-instance v2, Ldk0;

    .line 16
    .line 17
    move-object v3, v2

    .line 18
    iget-object v2, v1, Ldk0;->a:Lzx0;

    .line 19
    .line 20
    move-object v4, v3

    .line 21
    iget-object v3, v1, Ldk0;->b:Lmd0;

    .line 22
    .line 23
    move-object v6, v4

    .line 24
    iget-wide v4, v1, Ldk0;->c:J

    .line 25
    .line 26
    move-object v8, v6

    .line 27
    iget-wide v6, v1, Ldk0;->d:J

    .line 28
    .line 29
    move-object v9, v8

    .line 30
    iget v8, v1, Ldk0;->e:I

    .line 31
    .line 32
    move-object v10, v9

    .line 33
    iget-object v9, v1, Ldk0;->f:Lzt;

    .line 34
    .line 35
    move-object v11, v10

    .line 36
    iget-boolean v10, v1, Ldk0;->g:Z

    .line 37
    .line 38
    move-object v12, v11

    .line 39
    iget-object v11, v1, Ldk0;->h:Lzy0;

    .line 40
    .line 41
    move-object v13, v12

    .line 42
    iget-object v12, v1, Ldk0;->i:Lgz0;

    .line 43
    .line 44
    move-object v14, v13

    .line 45
    iget-object v13, v1, Ldk0;->j:Ljava/util/List;

    .line 46
    .line 47
    move-object v15, v14

    .line 48
    iget-object v14, v1, Ldk0;->k:Lmd0;

    .line 49
    .line 50
    move-object/from16 v16, v15

    .line 51
    .line 52
    iget-boolean v15, v1, Ldk0;->l:Z

    .line 53
    .line 54
    move-object/from16 v17, v2

    .line 55
    .line 56
    iget v2, v1, Ldk0;->m:I

    .line 57
    .line 58
    move/from16 v18, v2

    .line 59
    .line 60
    iget v2, v1, Ldk0;->n:I

    .line 61
    .line 62
    move/from16 v20, v2

    .line 63
    .line 64
    move-object/from16 v19, v3

    .line 65
    .line 66
    iget-wide v2, v1, Ldk0;->q:J

    .line 67
    .line 68
    move-wide/from16 v21, v2

    .line 69
    .line 70
    iget-wide v2, v1, Ldk0;->r:J

    .line 71
    .line 72
    move-wide/from16 v23, v2

    .line 73
    .line 74
    iget-wide v2, v1, Ldk0;->s:J

    .line 75
    .line 76
    move-wide/from16 v25, v2

    .line 77
    .line 78
    iget-wide v2, v1, Ldk0;->t:J

    .line 79
    .line 80
    iget-boolean v1, v1, Ldk0;->p:Z

    .line 81
    .line 82
    move/from16 v27, v1

    .line 83
    .line 84
    move-object/from16 v1, v16

    .line 85
    .line 86
    move/from16 v16, v18

    .line 87
    .line 88
    move-object/from16 v18, p1

    .line 89
    .line 90
    move-wide/from16 v28, v2

    .line 91
    .line 92
    move-object/from16 v2, v17

    .line 93
    .line 94
    move-object/from16 v3, v19

    .line 95
    .line 96
    move/from16 v17, v20

    .line 97
    .line 98
    move-wide/from16 v19, v21

    .line 99
    .line 100
    move-wide/from16 v21, v23

    .line 101
    .line 102
    move-wide/from16 v23, v25

    .line 103
    .line 104
    move-wide/from16 v25, v28

    .line 105
    .line 106
    invoke-direct/range {v1 .. v27}, Ldk0;-><init>(Lzx0;Lmd0;JJILzt;ZLzy0;Lgz0;Ljava/util/List;Lmd0;ZIILfk0;JJJJZ)V

    .line 107
    .line 108
    .line 109
    move-object v3, v1

    .line 110
    move-object/from16 v1, v18

    .line 111
    .line 112
    iput-object v3, v0, Lyu;->P:Ldk0;

    .line 113
    .line 114
    goto :goto_0

    .line 115
    :cond_1
    move-object/from16 v1, p1

    .line 116
    .line 117
    :goto_0
    iget v2, v1, Lfk0;->a:F

    .line 118
    .line 119
    iget-object v3, v0, Lyu;->y:Lld0;

    .line 120
    .line 121
    iget-object v3, v3, Lld0;->i:Ljd0;

    .line 122
    .line 123
    :goto_1
    const/4 v4, 0x0

    .line 124
    if-eqz v3, :cond_4

    .line 125
    .line 126
    iget-object v5, v3, Ljd0;->o:Lgz0;

    .line 127
    .line 128
    iget-object v5, v5, Lgz0;->k:Ljava/lang/Object;

    .line 129
    .line 130
    check-cast v5, [Lzc;

    .line 131
    .line 132
    array-length v6, v5

    .line 133
    :goto_2
    if-ge v4, v6, :cond_3

    .line 134
    .line 135
    aget-object v7, v5, v4

    .line 136
    .line 137
    if-eqz v7, :cond_2

    .line 138
    .line 139
    invoke-virtual {v7, v2}, Lzc;->j(F)V

    .line 140
    .line 141
    .line 142
    :cond_2
    add-int/lit8 v4, v4, 0x1

    .line 143
    .line 144
    goto :goto_2

    .line 145
    :cond_3
    iget-object v3, v3, Ljd0;->m:Ljd0;

    .line 146
    .line 147
    goto :goto_1

    .line 148
    :cond_4
    iget-object v0, v0, Lyu;->c:[Luo0;

    .line 149
    .line 150
    array-length v2, v0

    .line 151
    :goto_3
    if-ge v4, v2, :cond_6

    .line 152
    .line 153
    aget-object v3, v0, v4

    .line 154
    .line 155
    iget v5, v1, Lfk0;->a:F

    .line 156
    .line 157
    iget-object v6, v3, Luo0;->a:Lqo0;

    .line 158
    .line 159
    move/from16 v7, p2

    .line 160
    .line 161
    invoke-interface {v6, v7, v5}, Lqo0;->n(FF)V

    .line 162
    .line 163
    .line 164
    iget-object v3, v3, Luo0;->c:Lqo0;

    .line 165
    .line 166
    if-eqz v3, :cond_5

    .line 167
    .line 168
    invoke-interface {v3, v7, v5}, Lqo0;->n(FF)V

    .line 169
    .line 170
    .line 171
    :cond_5
    add-int/lit8 v4, v4, 0x1

    .line 172
    .line 173
    goto :goto_3

    .line 174
    :cond_6
    return-void
.end method

.method public final x0()V
    .locals 4

    .line 1
    iget-object v0, p0, Lyu;->y:Lld0;

    .line 2
    .line 3
    iget-object v0, v0, Lld0;->i:Ljd0;

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    goto :goto_2

    .line 8
    :cond_0
    iget-object v0, v0, Ljd0;->o:Lgz0;

    .line 9
    .line 10
    const/4 v1, 0x0

    .line 11
    :goto_0
    iget-object v2, p0, Lyu;->c:[Luo0;

    .line 12
    .line 13
    array-length v3, v2

    .line 14
    if-ge v1, v3, :cond_2

    .line 15
    .line 16
    invoke-virtual {v0, v1}, Lgz0;->f(I)Z

    .line 17
    .line 18
    .line 19
    move-result v3

    .line 20
    if-nez v3, :cond_1

    .line 21
    .line 22
    goto :goto_1

    .line 23
    :cond_1
    aget-object v2, v2, v1

    .line 24
    .line 25
    invoke-virtual {v2}, Luo0;->q()V

    .line 26
    .line 27
    .line 28
    :goto_1
    add-int/lit8 v1, v1, 0x1

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_2
    :goto_2
    return-void
.end method

.method public final y(Lmd0;JJJZI)Ldk0;
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-wide/from16 v4, p4

    .line 6
    .line 7
    move/from16 v2, p9

    .line 8
    .line 9
    iget-boolean v3, v0, Lyu;->h0:Z

    .line 10
    .line 11
    const/4 v7, 0x0

    .line 12
    if-nez v3, :cond_1

    .line 13
    .line 14
    iget-object v3, v0, Lyu;->P:Ldk0;

    .line 15
    .line 16
    iget-wide v8, v3, Ldk0;->s:J

    .line 17
    .line 18
    cmp-long v3, p2, v8

    .line 19
    .line 20
    if-nez v3, :cond_1

    .line 21
    .line 22
    iget-object v3, v0, Lyu;->P:Ldk0;

    .line 23
    .line 24
    iget-object v3, v3, Ldk0;->b:Lmd0;

    .line 25
    .line 26
    invoke-virtual {v1, v3}, Lmd0;->equals(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result v3

    .line 30
    if-nez v3, :cond_0

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_0
    move v3, v7

    .line 34
    goto :goto_1

    .line 35
    :cond_1
    :goto_0
    const/4 v3, 0x1

    .line 36
    :goto_1
    iput-boolean v3, v0, Lyu;->h0:Z

    .line 37
    .line 38
    invoke-virtual {v0}, Lyu;->Q()V

    .line 39
    .line 40
    .line 41
    iget-object v3, v0, Lyu;->P:Ldk0;

    .line 42
    .line 43
    iget-object v8, v3, Ldk0;->h:Lzy0;

    .line 44
    .line 45
    iget-object v9, v3, Ldk0;->i:Lgz0;

    .line 46
    .line 47
    iget-object v10, v3, Ldk0;->j:Ljava/util/List;

    .line 48
    .line 49
    iget-object v11, v0, Lyu;->z:Lae0;

    .line 50
    .line 51
    iget-boolean v11, v11, Lae0;->l:Z

    .line 52
    .line 53
    if-eqz v11, :cond_10

    .line 54
    .line 55
    iget-object v3, v0, Lyu;->y:Lld0;

    .line 56
    .line 57
    iget-object v3, v3, Lld0;->i:Ljd0;

    .line 58
    .line 59
    if-nez v3, :cond_2

    .line 60
    .line 61
    sget-object v8, Lzy0;->d:Lzy0;

    .line 62
    .line 63
    goto :goto_2

    .line 64
    :cond_2
    iget-object v8, v3, Ljd0;->n:Lzy0;

    .line 65
    .line 66
    :goto_2
    if-nez v3, :cond_3

    .line 67
    .line 68
    iget-object v9, v0, Lyu;->m:Lgz0;

    .line 69
    .line 70
    goto :goto_3

    .line 71
    :cond_3
    iget-object v9, v3, Ljd0;->o:Lgz0;

    .line 72
    .line 73
    :goto_3
    iget-object v10, v9, Lgz0;->k:Ljava/lang/Object;

    .line 74
    .line 75
    check-cast v10, [Lzc;

    .line 76
    .line 77
    new-instance v11, Lr40;

    .line 78
    .line 79
    const/4 v12, 0x4

    .line 80
    invoke-direct {v11, v12}, Ln40;-><init>(I)V

    .line 81
    .line 82
    .line 83
    array-length v12, v10

    .line 84
    move v13, v7

    .line 85
    move v14, v13

    .line 86
    :goto_4
    if-ge v13, v12, :cond_6

    .line 87
    .line 88
    aget-object v15, v10, v13

    .line 89
    .line 90
    if-eqz v15, :cond_5

    .line 91
    .line 92
    iget-object v15, v15, Lzc;->d:[Llw;

    .line 93
    .line 94
    aget-object v15, v15, v7

    .line 95
    .line 96
    iget-object v15, v15, Llw;->l:Ldf0;

    .line 97
    .line 98
    if-nez v15, :cond_4

    .line 99
    .line 100
    new-instance v15, Ldf0;

    .line 101
    .line 102
    new-array v6, v7, [Lcf0;

    .line 103
    .line 104
    invoke-direct {v15, v6}, Ldf0;-><init>([Lcf0;)V

    .line 105
    .line 106
    .line 107
    invoke-virtual {v11, v15}, Ln40;->b(Ljava/lang/Object;)V

    .line 108
    .line 109
    .line 110
    goto :goto_5

    .line 111
    :cond_4
    invoke-virtual {v11, v15}, Ln40;->b(Ljava/lang/Object;)V

    .line 112
    .line 113
    .line 114
    const/4 v14, 0x1

    .line 115
    :cond_5
    :goto_5
    add-int/lit8 v13, v13, 0x1

    .line 116
    .line 117
    goto :goto_4

    .line 118
    :cond_6
    if-eqz v14, :cond_7

    .line 119
    .line 120
    invoke-virtual {v11}, Lr40;->f()Lzn0;

    .line 121
    .line 122
    .line 123
    move-result-object v6

    .line 124
    :goto_6
    move-object v10, v6

    .line 125
    goto :goto_7

    .line 126
    :cond_7
    sget-object v6, Lv40;->j:Ls40;

    .line 127
    .line 128
    sget-object v6, Lzn0;->m:Lzn0;

    .line 129
    .line 130
    goto :goto_6

    .line 131
    :goto_7
    if-eqz v3, :cond_8

    .line 132
    .line 133
    iget-object v6, v3, Ljd0;->g:Lkd0;

    .line 134
    .line 135
    iget-wide v11, v6, Lkd0;->d:J

    .line 136
    .line 137
    cmp-long v11, v11, v4

    .line 138
    .line 139
    if-eqz v11, :cond_8

    .line 140
    .line 141
    invoke-virtual {v6, v4, v5}, Lkd0;->a(J)Lkd0;

    .line 142
    .line 143
    .line 144
    move-result-object v6

    .line 145
    iput-object v6, v3, Ljd0;->g:Lkd0;

    .line 146
    .line 147
    :cond_8
    iget-object v3, v0, Lyu;->c:[Luo0;

    .line 148
    .line 149
    invoke-virtual {v0}, Lyu;->A()Z

    .line 150
    .line 151
    .line 152
    move-result v6

    .line 153
    if-eqz v6, :cond_9

    .line 154
    .line 155
    goto :goto_b

    .line 156
    :cond_9
    iget-object v6, v0, Lyu;->y:Lld0;

    .line 157
    .line 158
    iget-object v6, v6, Lld0;->i:Ljd0;

    .line 159
    .line 160
    if-eqz v6, :cond_f

    .line 161
    .line 162
    iget-object v6, v6, Ljd0;->o:Lgz0;

    .line 163
    .line 164
    move v11, v7

    .line 165
    move v12, v11

    .line 166
    :goto_8
    array-length v13, v3

    .line 167
    if-ge v11, v13, :cond_c

    .line 168
    .line 169
    invoke-virtual {v6, v11}, Lgz0;->f(I)Z

    .line 170
    .line 171
    .line 172
    move-result v13

    .line 173
    if-eqz v13, :cond_b

    .line 174
    .line 175
    aget-object v13, v3, v11

    .line 176
    .line 177
    invoke-virtual {v13}, Luo0;->e()I

    .line 178
    .line 179
    .line 180
    move-result v13

    .line 181
    const/4 v14, 0x1

    .line 182
    if-eq v13, v14, :cond_a

    .line 183
    .line 184
    move v14, v7

    .line 185
    goto :goto_9

    .line 186
    :cond_a
    iget-object v13, v6, Lgz0;->j:Ljava/lang/Object;

    .line 187
    .line 188
    check-cast v13, [Lto0;

    .line 189
    .line 190
    aget-object v13, v13, v11

    .line 191
    .line 192
    iget v13, v13, Lto0;->a:I

    .line 193
    .line 194
    if-eqz v13, :cond_b

    .line 195
    .line 196
    const/4 v12, 0x1

    .line 197
    :cond_b
    add-int/lit8 v11, v11, 0x1

    .line 198
    .line 199
    goto :goto_8

    .line 200
    :cond_c
    const/4 v14, 0x1

    .line 201
    :goto_9
    if-eqz v12, :cond_d

    .line 202
    .line 203
    if-eqz v14, :cond_d

    .line 204
    .line 205
    const/4 v14, 0x1

    .line 206
    goto :goto_a

    .line 207
    :cond_d
    move v14, v7

    .line 208
    :goto_a
    iget-boolean v3, v0, Lyu;->b0:Z

    .line 209
    .line 210
    if-ne v14, v3, :cond_e

    .line 211
    .line 212
    goto :goto_b

    .line 213
    :cond_e
    iput-boolean v14, v0, Lyu;->b0:Z

    .line 214
    .line 215
    if-nez v14, :cond_f

    .line 216
    .line 217
    iget-object v3, v0, Lyu;->P:Ldk0;

    .line 218
    .line 219
    iget-boolean v3, v3, Ldk0;->p:Z

    .line 220
    .line 221
    if-eqz v3, :cond_f

    .line 222
    .line 223
    iget-object v3, v0, Lyu;->o:Ltw0;

    .line 224
    .line 225
    const/4 v6, 0x2

    .line 226
    invoke-virtual {v3, v6}, Ltw0;->g(I)V

    .line 227
    .line 228
    .line 229
    :cond_f
    :goto_b
    move-object v11, v9

    .line 230
    move-object v12, v10

    .line 231
    move-object v10, v8

    .line 232
    goto :goto_c

    .line 233
    :cond_10
    iget-object v3, v3, Ldk0;->b:Lmd0;

    .line 234
    .line 235
    invoke-virtual {v1, v3}, Lmd0;->equals(Ljava/lang/Object;)Z

    .line 236
    .line 237
    .line 238
    move-result v3

    .line 239
    if-nez v3, :cond_f

    .line 240
    .line 241
    sget-object v8, Lzy0;->d:Lzy0;

    .line 242
    .line 243
    iget-object v9, v0, Lyu;->m:Lgz0;

    .line 244
    .line 245
    sget-object v10, Lzn0;->m:Lzn0;

    .line 246
    .line 247
    goto :goto_b

    .line 248
    :goto_c
    if-eqz p8, :cond_13

    .line 249
    .line 250
    iget-object v3, v0, Lyu;->Q:Lvu;

    .line 251
    .line 252
    iget-boolean v6, v3, Lvu;->c:Z

    .line 253
    .line 254
    if-eqz v6, :cond_12

    .line 255
    .line 256
    iget v6, v3, Lvu;->d:I

    .line 257
    .line 258
    const/4 v8, 0x5

    .line 259
    if-eq v6, v8, :cond_12

    .line 260
    .line 261
    if-ne v2, v8, :cond_11

    .line 262
    .line 263
    const/4 v6, 0x1

    .line 264
    goto :goto_d

    .line 265
    :cond_11
    move v6, v7

    .line 266
    :goto_d
    invoke-static {v6}, Lza2;->f(Z)V

    .line 267
    .line 268
    .line 269
    goto :goto_e

    .line 270
    :cond_12
    const/4 v14, 0x1

    .line 271
    iput-boolean v14, v3, Lvu;->b:Z

    .line 272
    .line 273
    iput-boolean v14, v3, Lvu;->c:Z

    .line 274
    .line 275
    iput v2, v3, Lvu;->d:I

    .line 276
    .line 277
    :cond_13
    :goto_e
    iget-object v2, v0, Lyu;->P:Ldk0;

    .line 278
    .line 279
    iget-wide v6, v2, Ldk0;->q:J

    .line 280
    .line 281
    invoke-virtual {v0, v6, v7}, Lyu;->p(J)J

    .line 282
    .line 283
    .line 284
    move-result-wide v8

    .line 285
    move-wide/from16 v6, p6

    .line 286
    .line 287
    move-object v0, v2

    .line 288
    move-wide/from16 v2, p2

    .line 289
    .line 290
    invoke-virtual/range {v0 .. v12}, Ldk0;->d(Lmd0;JJJJLzy0;Lgz0;Ljava/util/List;)Ldk0;

    .line 291
    .line 292
    .line 293
    move-result-object v0

    .line 294
    return-object v0
.end method

.method public final y0(ZZ)V
    .locals 4

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x1

    .line 3
    if-nez p1, :cond_1

    .line 4
    .line 5
    iget-boolean p1, p0, Lyu;->Z:Z

    .line 6
    .line 7
    if-nez p1, :cond_0

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    move p1, v0

    .line 11
    goto :goto_1

    .line 12
    :cond_1
    :goto_0
    move p1, v1

    .line 13
    :goto_1
    invoke-virtual {p0, p1, v0, v1, v0}, Lyu;->P(ZZZZ)V

    .line 14
    .line 15
    .line 16
    iget-object p1, p0, Lyu;->Q:Lvu;

    .line 17
    .line 18
    invoke-virtual {p1, p2}, Lvu;->c(I)V

    .line 19
    .line 20
    .line 21
    iget-object p1, p0, Lyu;->n:Lun;

    .line 22
    .line 23
    iget-object p2, p1, Lun;->p:Ljava/util/concurrent/ConcurrentHashMap;

    .line 24
    .line 25
    iget-object v0, p0, Lyu;->C:Lsk0;

    .line 26
    .line 27
    invoke-virtual {p2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    check-cast v2, Ltn;

    .line 32
    .line 33
    if-eqz v2, :cond_2

    .line 34
    .line 35
    iget v3, v2, Ltn;->a:I

    .line 36
    .line 37
    sub-int/2addr v3, v1

    .line 38
    iput v3, v2, Ltn;->a:I

    .line 39
    .line 40
    if-nez v3, :cond_2

    .line 41
    .line 42
    invoke-virtual {p2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    invoke-virtual {p1}, Lun;->c()V

    .line 46
    .line 47
    .line 48
    :cond_2
    iget-object p1, p0, Lyu;->P:Ldk0;

    .line 49
    .line 50
    iget-boolean p1, p1, Ldk0;->l:Z

    .line 51
    .line 52
    iget-object p2, p0, Lyu;->H:Lm8;

    .line 53
    .line 54
    invoke-virtual {p2, v1, p1}, Lm8;->c(IZ)I

    .line 55
    .line 56
    .line 57
    invoke-virtual {p0, v1}, Lyu;->r0(I)V

    .line 58
    .line 59
    .line 60
    return-void
.end method

.method public final z0()V
    .locals 5

    .line 1
    iget-object v0, p0, Lyu;->u:Ldh;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    iput-boolean v1, v0, Ldh;->j:Z

    .line 5
    .line 6
    iget-object v0, v0, Ldh;->k:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, Leu0;

    .line 9
    .line 10
    iget-boolean v2, v0, Leu0;->j:Z

    .line 11
    .line 12
    if-eqz v2, :cond_0

    .line 13
    .line 14
    invoke-virtual {v0}, Leu0;->m()J

    .line 15
    .line 16
    .line 17
    move-result-wide v2

    .line 18
    invoke-virtual {v0, v2, v3}, Leu0;->a(J)V

    .line 19
    .line 20
    .line 21
    iput-boolean v1, v0, Leu0;->j:Z

    .line 22
    .line 23
    :cond_0
    iget-object p0, p0, Lyu;->c:[Luo0;

    .line 24
    .line 25
    array-length v0, p0

    .line 26
    :goto_0
    if-ge v1, v0, :cond_3

    .line 27
    .line 28
    aget-object v2, p0, v1

    .line 29
    .line 30
    iget-object v3, v2, Luo0;->c:Lqo0;

    .line 31
    .line 32
    iget-object v2, v2, Luo0;->a:Lqo0;

    .line 33
    .line 34
    invoke-static {v2}, Luo0;->l(Lqo0;)Z

    .line 35
    .line 36
    .line 37
    move-result v4

    .line 38
    if-eqz v4, :cond_1

    .line 39
    .line 40
    invoke-static {v2}, Luo0;->b(Lqo0;)V

    .line 41
    .line 42
    .line 43
    :cond_1
    if-eqz v3, :cond_2

    .line 44
    .line 45
    invoke-static {v3}, Luo0;->l(Lqo0;)Z

    .line 46
    .line 47
    .line 48
    move-result v2

    .line 49
    if-eqz v2, :cond_2

    .line 50
    .line 51
    invoke-static {v3}, Luo0;->b(Lqo0;)V

    .line 52
    .line 53
    .line 54
    :cond_2
    add-int/lit8 v1, v1, 0x1

    .line 55
    .line 56
    goto :goto_0

    .line 57
    :cond_3
    return-void
.end method
