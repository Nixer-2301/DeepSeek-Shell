.class public final Li10;
.super Lng;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final M:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field public final A:Z

.field public final B:Z

.field public C:Lae;

.field public D:Lk20;

.field public E:I

.field public F:Z

.field public volatile G:Z

.field public H:Z

.field public I:Lv40;

.field public J:Z

.field public K:J

.field public L:Z

.field public final j:J

.field public final k:I

.field public final l:I

.field public final m:Landroid/net/Uri;

.field public final n:Z

.field public final o:I

.field public final p:Lxl;

.field public final q:Lam;

.field public final r:Lae;

.field public final s:Z

.field public final t:Z

.field public final u:Lby0;

.field public final v:Li;

.field public final w:Ljava/util/List;

.field public final x:Lgq;

.field public final y:Lb40;

.field public final z:Lij0;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Li10;->M:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 7
    .line 8
    return-void
.end method

.method public constructor <init>(Li;Lxl;Lam;Llw;ZLxl;Lam;ZLandroid/net/Uri;Ljava/util/List;ILjava/lang/Object;JJJIZIZZLby0;Lgq;Lae;Lb40;Lij0;ZZLsk0;Ljava/lang/String;)V
    .locals 13

    move-object/from16 v0, p7

    const/4 v4, 0x1

    move-object v1, p0

    move-object v2, p2

    move-object/from16 v3, p3

    move-object/from16 v5, p4

    move/from16 v6, p11

    move-object/from16 v7, p12

    move-wide/from16 v8, p13

    move-wide/from16 v10, p15

    move-object/from16 v12, p32

    .line 1
    invoke-direct/range {v1 .. v12}, Lng;-><init>(Lxl;Lam;ILlw;ILjava/lang/Object;JJLjava/lang/String;)V

    .line 2
    invoke-virtual/range {p4 .. p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-wide/from16 v2, p17

    .line 3
    iput-wide v2, p0, Li10;->j:J

    move/from16 p2, p5

    .line 4
    iput-boolean p2, p0, Li10;->A:Z

    move/from16 p2, p19

    .line 5
    iput p2, p0, Li10;->o:I

    if-eqz p20, :cond_0

    sub-long v2, p15, p13

    goto :goto_0

    :cond_0
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    .line 6
    :goto_0
    iput-wide v2, p0, Li10;->K:J

    move/from16 p2, p21

    .line 7
    iput p2, p0, Li10;->l:I

    .line 8
    iput-object v0, p0, Li10;->q:Lam;

    move-object/from16 p2, p6

    .line 9
    iput-object p2, p0, Li10;->p:Lxl;

    if-eqz v0, :cond_1

    const/4 p2, 0x1

    goto :goto_1

    :cond_1
    const/4 p2, 0x0

    .line 10
    :goto_1
    iput-boolean p2, p0, Li10;->F:Z

    move/from16 p2, p8

    .line 11
    iput-boolean p2, p0, Li10;->B:Z

    move-object/from16 p2, p9

    .line 12
    iput-object p2, p0, Li10;->m:Landroid/net/Uri;

    move/from16 p2, p23

    .line 13
    iput-boolean p2, p0, Li10;->s:Z

    move-object/from16 p2, p24

    .line 14
    iput-object p2, p0, Li10;->u:Lby0;

    move/from16 p2, p22

    .line 15
    iput-boolean p2, p0, Li10;->t:Z

    .line 16
    iput-object p1, p0, Li10;->v:Li;

    move-object/from16 p1, p10

    .line 17
    iput-object p1, p0, Li10;->w:Ljava/util/List;

    move-object/from16 p1, p25

    .line 18
    iput-object p1, p0, Li10;->x:Lgq;

    move-object/from16 p1, p26

    .line 19
    iput-object p1, p0, Li10;->r:Lae;

    move-object/from16 p1, p27

    .line 20
    iput-object p1, p0, Li10;->y:Lb40;

    move-object/from16 p1, p28

    .line 21
    iput-object p1, p0, Li10;->z:Lij0;

    move/from16 p1, p29

    .line 22
    iput-boolean p1, p0, Li10;->L:Z

    move/from16 p1, p30

    .line 23
    iput-boolean p1, p0, Li10;->n:Z

    .line 24
    sget-object p1, Lv40;->j:Ls40;

    .line 25
    sget-object p1, Lzn0;->m:Lzn0;

    .line 26
    iput-object p1, p0, Li10;->I:Lv40;

    .line 27
    sget-object p1, Li10;->M:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result p1

    iput p1, p0, Li10;->k:I

    return-void
.end method

.method public static d(Ljava/lang/String;)[B
    .locals 4

    .line 1
    invoke-static {p0}, Lpw1;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const-string v1, "0x"

    .line 6
    .line 7
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    const/4 v0, 0x2

    .line 14
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    :cond_0
    new-instance v0, Ljava/math/BigInteger;

    .line 19
    .line 20
    const/16 v1, 0x10

    .line 21
    .line 22
    invoke-direct {v0, p0, v1}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0}, Ljava/math/BigInteger;->toByteArray()[B

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    new-array v0, v1, [B

    .line 30
    .line 31
    array-length v2, p0

    .line 32
    if-le v2, v1, :cond_1

    .line 33
    .line 34
    array-length v2, p0

    .line 35
    sub-int/2addr v2, v1

    .line 36
    goto :goto_0

    .line 37
    :cond_1
    const/4 v2, 0x0

    .line 38
    :goto_0
    array-length v3, p0

    .line 39
    sub-int/2addr v1, v3

    .line 40
    add-int/2addr v1, v2

    .line 41
    array-length v3, p0

    .line 42
    sub-int/2addr v3, v2

    .line 43
    invoke-static {p0, v2, v0, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 44
    .line 45
    .line 46
    return-object v0
.end method


# virtual methods
.method public final a()V
    .locals 4

    .line 1
    iget-object v0, p0, Li10;->D:Lk20;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Li10;->C:Lae;

    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    if-nez v0, :cond_1

    .line 10
    .line 11
    iget-object v0, p0, Li10;->r:Lae;

    .line 12
    .line 13
    if-eqz v0, :cond_1

    .line 14
    .line 15
    iget-object v2, v0, Lae;->b:Ljava/lang/Object;

    .line 16
    .line 17
    check-cast v2, Lcv;

    .line 18
    .line 19
    instance-of v3, v2, Lrz0;

    .line 20
    .line 21
    if-nez v3, :cond_0

    .line 22
    .line 23
    instance-of v2, v2, Lyw;

    .line 24
    .line 25
    if-eqz v2, :cond_1

    .line 26
    .line 27
    :cond_0
    iput-object v0, p0, Li10;->C:Lae;

    .line 28
    .line 29
    iput-boolean v1, p0, Li10;->F:Z

    .line 30
    .line 31
    :cond_1
    iget-object v0, p0, Li10;->q:Lam;

    .line 32
    .line 33
    iget-object v2, p0, Li10;->p:Lxl;

    .line 34
    .line 35
    iget-boolean v3, p0, Li10;->F:Z

    .line 36
    .line 37
    if-nez v3, :cond_2

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_2
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 41
    .line 42
    .line 43
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 44
    .line 45
    .line 46
    iget-boolean v3, p0, Li10;->B:Z

    .line 47
    .line 48
    invoke-virtual {p0, v2, v0, v3, v1}, Li10;->c(Lxl;Lam;ZZ)V

    .line 49
    .line 50
    .line 51
    iput v1, p0, Li10;->E:I

    .line 52
    .line 53
    iput-boolean v1, p0, Li10;->F:Z

    .line 54
    .line 55
    :goto_0
    iget-boolean v0, p0, Li10;->G:Z

    .line 56
    .line 57
    if-nez v0, :cond_4

    .line 58
    .line 59
    iget-boolean v0, p0, Li10;->t:Z

    .line 60
    .line 61
    const/4 v1, 0x1

    .line 62
    if-nez v0, :cond_3

    .line 63
    .line 64
    iget-object v0, p0, Lng;->i:Liu0;

    .line 65
    .line 66
    iget-object v2, p0, Lng;->b:Lam;

    .line 67
    .line 68
    iget-boolean v3, p0, Li10;->A:Z

    .line 69
    .line 70
    invoke-virtual {p0, v0, v2, v3, v1}, Li10;->c(Lxl;Lam;ZZ)V

    .line 71
    .line 72
    .line 73
    :cond_3
    iget-boolean v0, p0, Li10;->G:Z

    .line 74
    .line 75
    xor-int/2addr v0, v1

    .line 76
    iput-boolean v0, p0, Li10;->H:Z

    .line 77
    .line 78
    :cond_4
    return-void
.end method

.method public final b()V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Li10;->G:Z

    .line 3
    .line 4
    return-void
.end method

.method public final c(Lxl;Lam;ZZ)V
    .locals 21

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v2, p1

    .line 4
    .line 5
    move-object/from16 v3, p2

    .line 6
    .line 7
    iget v0, v1, Li10;->E:I

    .line 8
    .line 9
    const/4 v4, 0x0

    .line 10
    if-eqz p3, :cond_1

    .line 11
    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    const/4 v0, 0x1

    .line 15
    goto :goto_0

    .line 16
    :cond_0
    move v0, v4

    .line 17
    :goto_0
    move-object v11, v3

    .line 18
    :goto_1
    move/from16 v5, p4

    .line 19
    .line 20
    goto :goto_5

    .line 21
    :cond_1
    int-to-long v5, v0

    .line 22
    iget-wide v7, v3, Lam;->f:J

    .line 23
    .line 24
    const-wide/16 v9, -0x1

    .line 25
    .line 26
    cmp-long v0, v7, v9

    .line 27
    .line 28
    if-nez v0, :cond_2

    .line 29
    .line 30
    :goto_2
    move-wide/from16 v18, v9

    .line 31
    .line 32
    goto :goto_3

    .line 33
    :cond_2
    sub-long v9, v7, v5

    .line 34
    .line 35
    goto :goto_2

    .line 36
    :goto_3
    const-wide/16 v9, 0x0

    .line 37
    .line 38
    cmp-long v0, v5, v9

    .line 39
    .line 40
    if-nez v0, :cond_3

    .line 41
    .line 42
    cmp-long v0, v7, v18

    .line 43
    .line 44
    if-nez v0, :cond_3

    .line 45
    .line 46
    move-object v11, v3

    .line 47
    goto :goto_4

    .line 48
    :cond_3
    new-instance v11, Lam;

    .line 49
    .line 50
    iget-object v12, v3, Lam;->a:Landroid/net/Uri;

    .line 51
    .line 52
    iget v13, v3, Lam;->b:I

    .line 53
    .line 54
    iget-object v14, v3, Lam;->c:[B

    .line 55
    .line 56
    iget-object v15, v3, Lam;->d:Ljava/util/Map;

    .line 57
    .line 58
    iget-wide v7, v3, Lam;->e:J

    .line 59
    .line 60
    add-long v16, v7, v5

    .line 61
    .line 62
    iget v0, v3, Lam;->g:I

    .line 63
    .line 64
    move/from16 v20, v0

    .line 65
    .line 66
    invoke-direct/range {v11 .. v20}, Lam;-><init>(Landroid/net/Uri;I[BLjava/util/Map;JJI)V

    .line 67
    .line 68
    .line 69
    :goto_4
    move v0, v4

    .line 70
    goto :goto_1

    .line 71
    :goto_5
    :try_start_0
    invoke-virtual {v1, v2, v11, v5}, Li10;->g(Lxl;Lam;Z)Lin;

    .line 72
    .line 73
    .line 74
    move-result-object v5

    .line 75
    if-eqz v0, :cond_4

    .line 76
    .line 77
    iget v0, v1, Li10;->E:I

    .line 78
    .line 79
    invoke-virtual {v5, v0, v4}, Lin;->h(IZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 80
    .line 81
    .line 82
    goto :goto_6

    .line 83
    :catchall_0
    move-exception v0

    .line 84
    goto :goto_b

    .line 85
    :cond_4
    :goto_6
    :try_start_1
    iget-boolean v0, v1, Li10;->G:Z

    .line 86
    .line 87
    if-nez v0, :cond_5

    .line 88
    .line 89
    iget-object v0, v1, Li10;->C:Lae;

    .line 90
    .line 91
    iget-object v0, v0, Lae;->b:Ljava/lang/Object;

    .line 92
    .line 93
    check-cast v0, Lcv;

    .line 94
    .line 95
    invoke-interface {v0, v5}, Lcv;->c(Lin;)I

    .line 96
    .line 97
    .line 98
    move-result v0
    :try_end_1
    .catch Ljava/io/EOFException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 99
    if-nez v0, :cond_5

    .line 100
    .line 101
    goto :goto_6

    .line 102
    :catchall_1
    move-exception v0

    .line 103
    goto :goto_a

    .line 104
    :catch_0
    move-exception v0

    .line 105
    goto :goto_8

    .line 106
    :cond_5
    :try_start_2
    iget-wide v4, v5, Lin;->d:J

    .line 107
    .line 108
    :goto_7
    iget-wide v6, v3, Lam;->e:J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 109
    .line 110
    goto :goto_9

    .line 111
    :goto_8
    :try_start_3
    iget-object v4, v1, Lng;->d:Llw;

    .line 112
    .line 113
    iget v4, v4, Llw;->f:I

    .line 114
    .line 115
    and-int/lit16 v4, v4, 0x4000

    .line 116
    .line 117
    if-eqz v4, :cond_6

    .line 118
    .line 119
    iget-object v0, v1, Li10;->C:Lae;

    .line 120
    .line 121
    iget-object v0, v0, Lae;->b:Ljava/lang/Object;

    .line 122
    .line 123
    check-cast v0, Lcv;

    .line 124
    .line 125
    invoke-interface {v0}, Lcv;->a()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 126
    .line 127
    .line 128
    :try_start_4
    iget-wide v4, v5, Lin;->d:J

    .line 129
    .line 130
    goto :goto_7

    .line 131
    :goto_9
    sub-long/2addr v4, v6

    .line 132
    long-to-int v0, v4

    .line 133
    iput v0, v1, Li10;->E:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 134
    .line 135
    :try_start_5
    invoke-interface {v2}, Lxl;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1

    .line 136
    .line 137
    .line 138
    :catch_1
    return-void

    .line 139
    :cond_6
    :try_start_6
    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 140
    :goto_a
    :try_start_7
    iget-wide v4, v5, Lin;->d:J

    .line 141
    .line 142
    iget-wide v6, v3, Lam;->e:J

    .line 143
    .line 144
    sub-long/2addr v4, v6

    .line 145
    long-to-int v3, v4

    .line 146
    iput v3, v1, Li10;->E:I

    .line 147
    .line 148
    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 149
    :goto_b
    if-eqz v2, :cond_7

    .line 150
    .line 151
    :try_start_8
    invoke-interface {v2}, Lxl;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_2

    .line 152
    .line 153
    .line 154
    :catch_2
    :cond_7
    throw v0
.end method

.method public final e(I)I
    .locals 1

    .line 1
    iget-boolean v0, p0, Li10;->L:Z

    .line 2
    .line 3
    xor-int/lit8 v0, v0, 0x1

    .line 4
    .line 5
    invoke-static {v0}, Lza2;->p(Z)V

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Li10;->I:Lv40;

    .line 9
    .line 10
    invoke-virtual {v0}, Ljava/util/AbstractCollection;->size()I

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    if-lt p1, v0, :cond_0

    .line 15
    .line 16
    const/4 p0, 0x0

    .line 17
    return p0

    .line 18
    :cond_0
    iget-object p0, p0, Li10;->I:Lv40;

    .line 19
    .line 20
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    check-cast p0, Ljava/lang/Integer;

    .line 25
    .line 26
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 27
    .line 28
    .line 29
    move-result p0

    .line 30
    return p0
.end method

.method public final f()Z
    .locals 4

    .line 1
    iget-wide v0, p0, Li10;->K:J

    .line 2
    .line 3
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    .line 4
    .line 5
    .line 6
    .line 7
    .line 8
    cmp-long p0, v0, v2

    .line 9
    .line 10
    if-eqz p0, :cond_0

    .line 11
    .line 12
    const/4 p0, 0x1

    .line 13
    return p0

    .line 14
    :cond_0
    const/4 p0, 0x0

    .line 15
    return p0
.end method

.method public final g(Lxl;Lam;Z)Lin;
    .locals 33

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    invoke-interface/range {p1 .. p2}, Lxl;->b(Lam;)J

    .line 6
    .line 7
    .line 8
    move-result-wide v6

    .line 9
    iget-wide v8, v0, Lng;->g:J

    .line 10
    .line 11
    iget-object v10, v0, Li10;->u:Lby0;

    .line 12
    .line 13
    if-eqz p3, :cond_0

    .line 14
    .line 15
    :try_start_0
    iget-boolean v2, v0, Li10;->s:Z

    .line 16
    .line 17
    invoke-virtual {v10, v8, v9, v2}, Lby0;->e(JZ)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_0 .. :try_end_0} :catch_0

    .line 18
    .line 19
    .line 20
    goto :goto_0

    .line 21
    :catch_0
    move-exception v0

    .line 22
    new-instance v1, Ljava/io/IOException;

    .line 23
    .line 24
    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    .line 25
    .line 26
    .line 27
    throw v1

    .line 28
    :catch_1
    new-instance v0, Ljava/io/InterruptedIOException;

    .line 29
    .line 30
    invoke-direct {v0}, Ljava/io/InterruptedIOException;-><init>()V

    .line 31
    .line 32
    .line 33
    throw v0

    .line 34
    :cond_0
    :goto_0
    new-instance v2, Lin;

    .line 35
    .line 36
    iget-wide v4, v1, Lam;->e:J

    .line 37
    .line 38
    move-object/from16 v3, p1

    .line 39
    .line 40
    invoke-direct/range {v2 .. v7}, Lin;-><init>(Lxl;JJ)V

    .line 41
    .line 42
    .line 43
    iget-object v3, v0, Li10;->C:Lae;

    .line 44
    .line 45
    const/4 v5, 0x0

    .line 46
    if-nez v3, :cond_53

    .line 47
    .line 48
    iget-object v3, v0, Li10;->z:Lij0;

    .line 49
    .line 50
    iput v5, v2, Lin;->f:I

    .line 51
    .line 52
    const/4 v7, 0x3

    .line 53
    const/16 v11, 0xa

    .line 54
    .line 55
    const/16 v12, 0x8

    .line 56
    .line 57
    :try_start_1
    invoke-virtual {v3, v11}, Lij0;->C(I)V

    .line 58
    .line 59
    .line 60
    iget-object v15, v3, Lij0;->a:[B

    .line 61
    .line 62
    invoke-virtual {v2, v15, v5, v11, v5}, Lin;->e([BIIZ)Z
    :try_end_1
    .catch Ljava/io/EOFException; {:try_start_1 .. :try_end_1} :catch_2

    .line 63
    .line 64
    .line 65
    invoke-virtual {v3}, Lij0;->w()I

    .line 66
    .line 67
    .line 68
    move-result v15

    .line 69
    const/16 p3, 0x0

    .line 70
    .line 71
    const v6, 0x494433

    .line 72
    .line 73
    .line 74
    if-eq v15, v6, :cond_1

    .line 75
    .line 76
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    .line 77
    .line 78
    .line 79
    .line 80
    .line 81
    const/16 v17, 0x1

    .line 82
    .line 83
    goto/16 :goto_5

    .line 84
    .line 85
    :cond_1
    invoke-virtual {v3, v7}, Lij0;->G(I)V

    .line 86
    .line 87
    .line 88
    invoke-virtual {v3}, Lij0;->s()I

    .line 89
    .line 90
    .line 91
    move-result v6

    .line 92
    add-int/lit8 v15, v6, 0xa

    .line 93
    .line 94
    iget-object v7, v3, Lij0;->a:[B

    .line 95
    .line 96
    const/16 v17, 0x1

    .line 97
    .line 98
    array-length v4, v7

    .line 99
    if-le v15, v4, :cond_2

    .line 100
    .line 101
    invoke-virtual {v3, v15}, Lij0;->C(I)V

    .line 102
    .line 103
    .line 104
    iget-object v4, v3, Lij0;->a:[B

    .line 105
    .line 106
    invoke-static {v7, v5, v4, v5, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 107
    .line 108
    .line 109
    :cond_2
    iget-object v4, v3, Lij0;->a:[B

    .line 110
    .line 111
    invoke-virtual {v2, v4, v11, v6, v5}, Lin;->e([BIIZ)Z

    .line 112
    .line 113
    .line 114
    iget-object v4, v0, Li10;->y:Lb40;

    .line 115
    .line 116
    iget-object v7, v3, Lij0;->a:[B

    .line 117
    .line 118
    invoke-virtual {v4, v6, v7}, Lb40;->c(I[B)Ldf0;

    .line 119
    .line 120
    .line 121
    move-result-object v4

    .line 122
    if-nez v4, :cond_3

    .line 123
    .line 124
    :goto_1
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    goto :goto_5

    .line 130
    :cond_3
    iget-object v4, v4, Ldf0;->a:[Lcf0;

    .line 131
    .line 132
    array-length v6, v4

    .line 133
    move v7, v5

    .line 134
    :goto_2
    if-ge v7, v6, :cond_6

    .line 135
    .line 136
    aget-object v15, v4, v7

    .line 137
    .line 138
    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 139
    .line 140
    .line 141
    move-result-object v11

    .line 142
    const-class v13, Lhl0;

    .line 143
    .line 144
    invoke-virtual {v13, v11}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 145
    .line 146
    .line 147
    move-result v11

    .line 148
    if-eqz v11, :cond_4

    .line 149
    .line 150
    invoke-virtual {v13, v15}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    .line 151
    .line 152
    .line 153
    move-result-object v11

    .line 154
    check-cast v11, Lcf0;

    .line 155
    .line 156
    move-object v13, v11

    .line 157
    check-cast v13, Lhl0;

    .line 158
    .line 159
    iget-object v13, v13, Lhl0;->b:Ljava/lang/String;

    .line 160
    .line 161
    const-string v14, "com.apple.streaming.transportStreamTimestamp"

    .line 162
    .line 163
    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 164
    .line 165
    .line 166
    move-result v13

    .line 167
    if-eqz v13, :cond_4

    .line 168
    .line 169
    goto :goto_3

    .line 170
    :cond_4
    move-object/from16 v11, p3

    .line 171
    .line 172
    :goto_3
    if-eqz v11, :cond_5

    .line 173
    .line 174
    goto :goto_4

    .line 175
    :cond_5
    add-int/lit8 v7, v7, 0x1

    .line 176
    .line 177
    const/16 v11, 0xa

    .line 178
    .line 179
    goto :goto_2

    .line 180
    :cond_6
    move-object/from16 v11, p3

    .line 181
    .line 182
    :goto_4
    check-cast v11, Lhl0;

    .line 183
    .line 184
    if-nez v11, :cond_7

    .line 185
    .line 186
    goto :goto_1

    .line 187
    :cond_7
    iget-object v4, v11, Lhl0;->c:[B

    .line 188
    .line 189
    iget-object v6, v3, Lij0;->a:[B

    .line 190
    .line 191
    invoke-static {v4, v5, v6, v5, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 192
    .line 193
    .line 194
    invoke-virtual {v3, v5}, Lij0;->F(I)V

    .line 195
    .line 196
    .line 197
    invoke-virtual {v3, v12}, Lij0;->E(I)V

    .line 198
    .line 199
    .line 200
    invoke-virtual {v3}, Lij0;->n()J

    .line 201
    .line 202
    .line 203
    move-result-wide v3

    .line 204
    const-wide v6, 0x1ffffffffL

    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    and-long/2addr v3, v6

    .line 210
    goto :goto_5

    .line 211
    :catch_2
    const/16 p3, 0x0

    .line 212
    .line 213
    const/16 v17, 0x1

    .line 214
    .line 215
    goto :goto_1

    .line 216
    :goto_5
    iput v5, v2, Lin;->f:I

    .line 217
    .line 218
    iget-object v11, v0, Li10;->r:Lae;

    .line 219
    .line 220
    if-eqz v11, :cond_f

    .line 221
    .line 222
    iget-object v1, v11, Lae;->e:Ljava/lang/Object;

    .line 223
    .line 224
    check-cast v1, Loy2;

    .line 225
    .line 226
    iget-object v12, v11, Lae;->b:Ljava/lang/Object;

    .line 227
    .line 228
    check-cast v12, Lcv;

    .line 229
    .line 230
    instance-of v13, v12, Lrz0;

    .line 231
    .line 232
    if-nez v13, :cond_9

    .line 233
    .line 234
    instance-of v13, v12, Lyw;

    .line 235
    .line 236
    if-eqz v13, :cond_8

    .line 237
    .line 238
    goto :goto_6

    .line 239
    :cond_8
    move v13, v5

    .line 240
    goto :goto_7

    .line 241
    :cond_9
    :goto_6
    move/from16 v13, v17

    .line 242
    .line 243
    :goto_7
    xor-int/lit8 v13, v13, 0x1

    .line 244
    .line 245
    invoke-static {v13}, Lza2;->p(Z)V

    .line 246
    .line 247
    .line 248
    instance-of v13, v12, Lo41;

    .line 249
    .line 250
    if-eqz v13, :cond_a

    .line 251
    .line 252
    new-instance v12, Lo41;

    .line 253
    .line 254
    iget-object v13, v11, Lae;->c:Ljava/lang/Object;

    .line 255
    .line 256
    check-cast v13, Llw;

    .line 257
    .line 258
    iget-object v13, v13, Llw;->d:Ljava/lang/String;

    .line 259
    .line 260
    iget-object v14, v11, Lae;->d:Ljava/lang/Object;

    .line 261
    .line 262
    check-cast v14, Lby0;

    .line 263
    .line 264
    iget-boolean v15, v11, Lae;->a:Z

    .line 265
    .line 266
    invoke-direct {v12, v13, v14, v1, v15}, Lo41;-><init>(Ljava/lang/String;Lby0;Loy2;Z)V

    .line 267
    .line 268
    .line 269
    :goto_8
    move-object/from16 v21, v12

    .line 270
    .line 271
    goto :goto_9

    .line 272
    :cond_a
    instance-of v13, v12, Lf3;

    .line 273
    .line 274
    if-eqz v13, :cond_b

    .line 275
    .line 276
    new-instance v12, Lf3;

    .line 277
    .line 278
    invoke-direct {v12}, Lf3;-><init>()V

    .line 279
    .line 280
    .line 281
    goto :goto_8

    .line 282
    :cond_b
    instance-of v13, v12, Le1;

    .line 283
    .line 284
    if-eqz v13, :cond_c

    .line 285
    .line 286
    new-instance v12, Le1;

    .line 287
    .line 288
    invoke-direct {v12}, Le1;-><init>()V

    .line 289
    .line 290
    .line 291
    goto :goto_8

    .line 292
    :cond_c
    instance-of v13, v12, Lg1;

    .line 293
    .line 294
    if-eqz v13, :cond_d

    .line 295
    .line 296
    new-instance v12, Lg1;

    .line 297
    .line 298
    invoke-direct {v12}, Lg1;-><init>()V

    .line 299
    .line 300
    .line 301
    goto :goto_8

    .line 302
    :cond_d
    instance-of v13, v12, Lzf0;

    .line 303
    .line 304
    if-eqz v13, :cond_e

    .line 305
    .line 306
    new-instance v12, Lzf0;

    .line 307
    .line 308
    const-wide v13, -0x7fffffffffffffffL    # -4.9E-324

    .line 309
    .line 310
    .line 311
    .line 312
    .line 313
    invoke-direct {v12, v13, v14}, Lzf0;-><init>(J)V

    .line 314
    .line 315
    .line 316
    goto :goto_8

    .line 317
    :goto_9
    new-instance v20, Lae;

    .line 318
    .line 319
    iget-object v12, v11, Lae;->c:Ljava/lang/Object;

    .line 320
    .line 321
    move-object/from16 v22, v12

    .line 322
    .line 323
    check-cast v22, Llw;

    .line 324
    .line 325
    iget-object v12, v11, Lae;->d:Ljava/lang/Object;

    .line 326
    .line 327
    move-object/from16 v23, v12

    .line 328
    .line 329
    check-cast v23, Lby0;

    .line 330
    .line 331
    iget-boolean v11, v11, Lae;->a:Z

    .line 332
    .line 333
    move-object/from16 v24, v1

    .line 334
    .line 335
    move/from16 v25, v11

    .line 336
    .line 337
    invoke-direct/range {v20 .. v25}, Lae;-><init>(Lcv;Llw;Lby0;Loy2;Z)V

    .line 338
    .line 339
    .line 340
    move-wide/from16 v31, v3

    .line 341
    .line 342
    move v3, v5

    .line 343
    move-wide/from16 v27, v8

    .line 344
    .line 345
    :goto_a
    move-object/from16 v1, v20

    .line 346
    .line 347
    goto/16 :goto_2a

    .line 348
    .line 349
    :cond_e
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 350
    .line 351
    .line 352
    move-result-object v0

    .line 353
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 354
    .line 355
    .line 356
    move-result-object v0

    .line 357
    const-string v1, "Unexpected extractor type for recreation: "

    .line 358
    .line 359
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 360
    .line 361
    .line 362
    move-result-object v0

    .line 363
    invoke-static {v0}, Loy;->i(Ljava/lang/String;)V

    .line 364
    .line 365
    .line 366
    return-object p3

    .line 367
    :cond_f
    iget-object v1, v1, Lam;->a:Landroid/net/Uri;

    .line 368
    .line 369
    invoke-interface/range {p1 .. p1}, Lxl;->a()Ljava/util/Map;

    .line 370
    .line 371
    .line 372
    move-result-object v11

    .line 373
    iget-object v13, v0, Li10;->v:Li;

    .line 374
    .line 375
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 376
    .line 377
    .line 378
    iget-object v14, v0, Lng;->d:Llw;

    .line 379
    .line 380
    iget-object v15, v14, Llw;->o:Ljava/lang/String;

    .line 381
    .line 382
    invoke-static {v15}, Lg12;->a(Ljava/lang/String;)I

    .line 383
    .line 384
    .line 385
    move-result v15

    .line 386
    const-string v6, "Content-Type"

    .line 387
    .line 388
    invoke-interface {v11, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 389
    .line 390
    .line 391
    move-result-object v6

    .line 392
    check-cast v6, Ljava/util/List;

    .line 393
    .line 394
    if-eqz v6, :cond_11

    .line 395
    .line 396
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    .line 397
    .line 398
    .line 399
    move-result v7

    .line 400
    if-eqz v7, :cond_10

    .line 401
    .line 402
    goto :goto_b

    .line 403
    :cond_10
    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 404
    .line 405
    .line 406
    move-result-object v6

    .line 407
    check-cast v6, Ljava/lang/String;

    .line 408
    .line 409
    goto :goto_c

    .line 410
    :cond_11
    :goto_b
    move-object/from16 v6, p3

    .line 411
    .line 412
    :goto_c
    invoke-static {v6}, Lg12;->a(Ljava/lang/String;)I

    .line 413
    .line 414
    .line 415
    move-result v6

    .line 416
    invoke-virtual {v1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    .line 417
    .line 418
    .line 419
    move-result-object v1

    .line 420
    const/16 v20, 0x10

    .line 421
    .line 422
    const/16 v21, 0x4

    .line 423
    .line 424
    const/4 v11, 0x7

    .line 425
    const/16 v22, -0x1

    .line 426
    .line 427
    if-nez v1, :cond_13

    .line 428
    .line 429
    :cond_12
    move/from16 v7, v22

    .line 430
    .line 431
    goto/16 :goto_1a

    .line 432
    .line 433
    :cond_13
    const-string v12, ".ac3"

    .line 434
    .line 435
    invoke-virtual {v1, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 436
    .line 437
    .line 438
    move-result v12

    .line 439
    if-nez v12, :cond_35

    .line 440
    .line 441
    const-string v12, ".ec3"

    .line 442
    .line 443
    invoke-virtual {v1, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 444
    .line 445
    .line 446
    move-result v12

    .line 447
    if-eqz v12, :cond_14

    .line 448
    .line 449
    goto/16 :goto_19

    .line 450
    .line 451
    :cond_14
    const-string v12, ".ac4"

    .line 452
    .line 453
    invoke-virtual {v1, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 454
    .line 455
    .line 456
    move-result v12

    .line 457
    if-eqz v12, :cond_15

    .line 458
    .line 459
    move/from16 v7, v17

    .line 460
    .line 461
    goto/16 :goto_1a

    .line 462
    .line 463
    :cond_15
    const-string v12, ".adts"

    .line 464
    .line 465
    invoke-virtual {v1, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 466
    .line 467
    .line 468
    move-result v12

    .line 469
    if-nez v12, :cond_34

    .line 470
    .line 471
    const-string v12, ".aac"

    .line 472
    .line 473
    invoke-virtual {v1, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 474
    .line 475
    .line 476
    move-result v12

    .line 477
    if-eqz v12, :cond_16

    .line 478
    .line 479
    goto/16 :goto_18

    .line 480
    .line 481
    :cond_16
    const-string v12, ".amr"

    .line 482
    .line 483
    invoke-virtual {v1, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 484
    .line 485
    .line 486
    move-result v12

    .line 487
    if-eqz v12, :cond_17

    .line 488
    .line 489
    const/4 v7, 0x3

    .line 490
    goto/16 :goto_1a

    .line 491
    .line 492
    :cond_17
    const-string v12, ".flac"

    .line 493
    .line 494
    invoke-virtual {v1, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 495
    .line 496
    .line 497
    move-result v12

    .line 498
    if-eqz v12, :cond_18

    .line 499
    .line 500
    move/from16 v7, v21

    .line 501
    .line 502
    goto/16 :goto_1a

    .line 503
    .line 504
    :cond_18
    const-string v12, ".flv"

    .line 505
    .line 506
    invoke-virtual {v1, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 507
    .line 508
    .line 509
    move-result v12

    .line 510
    const/16 v16, 0x5

    .line 511
    .line 512
    if-eqz v12, :cond_19

    .line 513
    .line 514
    move/from16 v7, v16

    .line 515
    .line 516
    goto/16 :goto_1a

    .line 517
    .line 518
    :cond_19
    const-string v12, ".mid"

    .line 519
    .line 520
    invoke-virtual {v1, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 521
    .line 522
    .line 523
    move-result v12

    .line 524
    if-nez v12, :cond_33

    .line 525
    .line 526
    const-string v12, ".midi"

    .line 527
    .line 528
    invoke-virtual {v1, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 529
    .line 530
    .line 531
    move-result v12

    .line 532
    if-nez v12, :cond_33

    .line 533
    .line 534
    const-string v12, ".smf"

    .line 535
    .line 536
    invoke-virtual {v1, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 537
    .line 538
    .line 539
    move-result v12

    .line 540
    if-eqz v12, :cond_1a

    .line 541
    .line 542
    goto/16 :goto_17

    .line 543
    .line 544
    :cond_1a
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 545
    .line 546
    .line 547
    move-result v12

    .line 548
    add-int/lit8 v12, v12, -0x4

    .line 549
    .line 550
    const-string v7, ".mk"

    .line 551
    .line 552
    invoke-virtual {v1, v7, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    .line 553
    .line 554
    .line 555
    move-result v7

    .line 556
    if-nez v7, :cond_32

    .line 557
    .line 558
    const-string v7, ".webm"

    .line 559
    .line 560
    invoke-virtual {v1, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 561
    .line 562
    .line 563
    move-result v7

    .line 564
    if-eqz v7, :cond_1b

    .line 565
    .line 566
    goto/16 :goto_16

    .line 567
    .line 568
    :cond_1b
    const-string v7, ".mp3"

    .line 569
    .line 570
    invoke-virtual {v1, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 571
    .line 572
    .line 573
    move-result v7

    .line 574
    if-eqz v7, :cond_1c

    .line 575
    .line 576
    move v7, v11

    .line 577
    goto/16 :goto_1a

    .line 578
    .line 579
    :cond_1c
    const-string v7, ".mp4"

    .line 580
    .line 581
    invoke-virtual {v1, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 582
    .line 583
    .line 584
    move-result v12

    .line 585
    if-nez v12, :cond_31

    .line 586
    .line 587
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 588
    .line 589
    .line 590
    move-result v12

    .line 591
    add-int/lit8 v12, v12, -0x4

    .line 592
    .line 593
    const-string v5, ".m4"

    .line 594
    .line 595
    invoke-virtual {v1, v5, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    .line 596
    .line 597
    .line 598
    move-result v5

    .line 599
    if-nez v5, :cond_31

    .line 600
    .line 601
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 602
    .line 603
    .line 604
    move-result v5

    .line 605
    add-int/lit8 v5, v5, -0x5

    .line 606
    .line 607
    invoke-virtual {v1, v7, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    .line 608
    .line 609
    .line 610
    move-result v5

    .line 611
    if-nez v5, :cond_31

    .line 612
    .line 613
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 614
    .line 615
    .line 616
    move-result v5

    .line 617
    add-int/lit8 v5, v5, -0x5

    .line 618
    .line 619
    const-string v7, ".cmf"

    .line 620
    .line 621
    invoke-virtual {v1, v7, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    .line 622
    .line 623
    .line 624
    move-result v5

    .line 625
    if-eqz v5, :cond_1d

    .line 626
    .line 627
    goto/16 :goto_15

    .line 628
    .line 629
    :cond_1d
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 630
    .line 631
    .line 632
    move-result v5

    .line 633
    add-int/lit8 v5, v5, -0x4

    .line 634
    .line 635
    const-string v7, ".og"

    .line 636
    .line 637
    invoke-virtual {v1, v7, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    .line 638
    .line 639
    .line 640
    move-result v5

    .line 641
    if-nez v5, :cond_30

    .line 642
    .line 643
    const-string v5, ".opus"

    .line 644
    .line 645
    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 646
    .line 647
    .line 648
    move-result v5

    .line 649
    if-eqz v5, :cond_1e

    .line 650
    .line 651
    goto/16 :goto_14

    .line 652
    .line 653
    :cond_1e
    const-string v5, ".ps"

    .line 654
    .line 655
    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 656
    .line 657
    .line 658
    move-result v5

    .line 659
    if-nez v5, :cond_2f

    .line 660
    .line 661
    const-string v5, ".mpeg"

    .line 662
    .line 663
    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 664
    .line 665
    .line 666
    move-result v5

    .line 667
    if-nez v5, :cond_2f

    .line 668
    .line 669
    const-string v5, ".mpg"

    .line 670
    .line 671
    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 672
    .line 673
    .line 674
    move-result v5

    .line 675
    if-nez v5, :cond_2f

    .line 676
    .line 677
    const-string v5, ".m2p"

    .line 678
    .line 679
    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 680
    .line 681
    .line 682
    move-result v5

    .line 683
    if-eqz v5, :cond_1f

    .line 684
    .line 685
    goto/16 :goto_13

    .line 686
    .line 687
    :cond_1f
    const-string v5, ".ts"

    .line 688
    .line 689
    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 690
    .line 691
    .line 692
    move-result v7

    .line 693
    if-nez v7, :cond_2e

    .line 694
    .line 695
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 696
    .line 697
    .line 698
    move-result v7

    .line 699
    add-int/lit8 v7, v7, -0x4

    .line 700
    .line 701
    invoke-virtual {v1, v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    .line 702
    .line 703
    .line 704
    move-result v5

    .line 705
    if-eqz v5, :cond_20

    .line 706
    .line 707
    goto/16 :goto_12

    .line 708
    .line 709
    :cond_20
    const-string v5, ".wav"

    .line 710
    .line 711
    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 712
    .line 713
    .line 714
    move-result v5

    .line 715
    if-nez v5, :cond_2d

    .line 716
    .line 717
    const-string v5, ".wave"

    .line 718
    .line 719
    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 720
    .line 721
    .line 722
    move-result v5

    .line 723
    if-eqz v5, :cond_21

    .line 724
    .line 725
    goto/16 :goto_11

    .line 726
    .line 727
    :cond_21
    const-string v5, ".vtt"

    .line 728
    .line 729
    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 730
    .line 731
    .line 732
    move-result v5

    .line 733
    if-nez v5, :cond_2c

    .line 734
    .line 735
    const-string v5, ".webvtt"

    .line 736
    .line 737
    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 738
    .line 739
    .line 740
    move-result v5

    .line 741
    if-eqz v5, :cond_22

    .line 742
    .line 743
    goto/16 :goto_10

    .line 744
    .line 745
    :cond_22
    const-string v5, ".jpg"

    .line 746
    .line 747
    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 748
    .line 749
    .line 750
    move-result v5

    .line 751
    if-nez v5, :cond_2b

    .line 752
    .line 753
    const-string v5, ".jpeg"

    .line 754
    .line 755
    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 756
    .line 757
    .line 758
    move-result v5

    .line 759
    if-eqz v5, :cond_23

    .line 760
    .line 761
    goto :goto_f

    .line 762
    :cond_23
    const-string v5, ".avi"

    .line 763
    .line 764
    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 765
    .line 766
    .line 767
    move-result v5

    .line 768
    if-eqz v5, :cond_24

    .line 769
    .line 770
    move/from16 v7, v20

    .line 771
    .line 772
    goto/16 :goto_1a

    .line 773
    .line 774
    :cond_24
    const-string v5, ".png"

    .line 775
    .line 776
    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 777
    .line 778
    .line 779
    move-result v5

    .line 780
    if-eqz v5, :cond_25

    .line 781
    .line 782
    const/16 v7, 0x11

    .line 783
    .line 784
    goto/16 :goto_1a

    .line 785
    .line 786
    :cond_25
    const-string v5, ".webp"

    .line 787
    .line 788
    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 789
    .line 790
    .line 791
    move-result v5

    .line 792
    if-eqz v5, :cond_26

    .line 793
    .line 794
    const/16 v7, 0x12

    .line 795
    .line 796
    goto :goto_1a

    .line 797
    :cond_26
    const-string v5, ".bmp"

    .line 798
    .line 799
    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 800
    .line 801
    .line 802
    move-result v5

    .line 803
    if-nez v5, :cond_2a

    .line 804
    .line 805
    const-string v5, ".dib"

    .line 806
    .line 807
    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 808
    .line 809
    .line 810
    move-result v5

    .line 811
    if-eqz v5, :cond_27

    .line 812
    .line 813
    goto :goto_e

    .line 814
    :cond_27
    const-string v5, ".heic"

    .line 815
    .line 816
    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 817
    .line 818
    .line 819
    move-result v5

    .line 820
    if-nez v5, :cond_29

    .line 821
    .line 822
    const-string v5, ".heif"

    .line 823
    .line 824
    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 825
    .line 826
    .line 827
    move-result v5

    .line 828
    if-eqz v5, :cond_28

    .line 829
    .line 830
    goto :goto_d

    .line 831
    :cond_28
    const-string v5, ".avif"

    .line 832
    .line 833
    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 834
    .line 835
    .line 836
    move-result v1

    .line 837
    if-eqz v1, :cond_12

    .line 838
    .line 839
    const/16 v7, 0x15

    .line 840
    .line 841
    goto :goto_1a

    .line 842
    :cond_29
    :goto_d
    const/16 v7, 0x14

    .line 843
    .line 844
    goto :goto_1a

    .line 845
    :cond_2a
    :goto_e
    const/16 v7, 0x13

    .line 846
    .line 847
    goto :goto_1a

    .line 848
    :cond_2b
    :goto_f
    const/16 v7, 0xe

    .line 849
    .line 850
    goto :goto_1a

    .line 851
    :cond_2c
    :goto_10
    const/16 v7, 0xd

    .line 852
    .line 853
    goto :goto_1a

    .line 854
    :cond_2d
    :goto_11
    const/16 v7, 0xc

    .line 855
    .line 856
    goto :goto_1a

    .line 857
    :cond_2e
    :goto_12
    const/16 v7, 0xb

    .line 858
    .line 859
    goto :goto_1a

    .line 860
    :cond_2f
    :goto_13
    const/16 v7, 0xa

    .line 861
    .line 862
    goto :goto_1a

    .line 863
    :cond_30
    :goto_14
    const/16 v7, 0x9

    .line 864
    .line 865
    goto :goto_1a

    .line 866
    :cond_31
    :goto_15
    const/16 v7, 0x8

    .line 867
    .line 868
    goto :goto_1a

    .line 869
    :cond_32
    :goto_16
    const/4 v7, 0x6

    .line 870
    goto :goto_1a

    .line 871
    :cond_33
    :goto_17
    const/16 v7, 0xf

    .line 872
    .line 873
    goto :goto_1a

    .line 874
    :cond_34
    :goto_18
    const/4 v7, 0x2

    .line 875
    goto :goto_1a

    .line 876
    :cond_35
    :goto_19
    const/4 v7, 0x0

    .line 877
    :goto_1a
    new-instance v1, Ljava/util/ArrayList;

    .line 878
    .line 879
    sget-object v5, Li;->e:[I

    .line 880
    .line 881
    invoke-direct {v1, v11}, Ljava/util/ArrayList;-><init>(I)V

    .line 882
    .line 883
    .line 884
    invoke-static {v15, v1}, Li;->e(ILjava/util/ArrayList;)V

    .line 885
    .line 886
    .line 887
    invoke-static {v6, v1}, Li;->e(ILjava/util/ArrayList;)V

    .line 888
    .line 889
    .line 890
    invoke-static {v7, v1}, Li;->e(ILjava/util/ArrayList;)V

    .line 891
    .line 892
    .line 893
    const/4 v12, 0x0

    .line 894
    :goto_1b
    if-ge v12, v11, :cond_36

    .line 895
    .line 896
    aget v11, v5, v12

    .line 897
    .line 898
    invoke-static {v11, v1}, Li;->e(ILjava/util/ArrayList;)V

    .line 899
    .line 900
    .line 901
    add-int/lit8 v12, v12, 0x1

    .line 902
    .line 903
    const/4 v11, 0x7

    .line 904
    goto :goto_1b

    .line 905
    :cond_36
    const/4 v11, 0x0

    .line 906
    iput v11, v2, Lin;->f:I

    .line 907
    .line 908
    move/from16 v5, v21

    .line 909
    .line 910
    const/4 v11, 0x0

    .line 911
    move-object/from16 v21, p3

    .line 912
    .line 913
    :goto_1c
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 914
    .line 915
    .line 916
    move-result v12

    .line 917
    iget-object v5, v0, Li10;->u:Lby0;

    .line 918
    .line 919
    if-ge v11, v12, :cond_4b

    .line 920
    .line 921
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 922
    .line 923
    .line 924
    move-result-object v12

    .line 925
    check-cast v12, Ljava/lang/Integer;

    .line 926
    .line 927
    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    .line 928
    .line 929
    .line 930
    move-result v12

    .line 931
    if-eqz v12, :cond_46

    .line 932
    .line 933
    move-object/from16 v22, v1

    .line 934
    .line 935
    move/from16 v1, v17

    .line 936
    .line 937
    if-eq v12, v1, :cond_45

    .line 938
    .line 939
    const/4 v1, 0x2

    .line 940
    if-eq v12, v1, :cond_44

    .line 941
    .line 942
    const/4 v1, 0x7

    .line 943
    if-eq v12, v1, :cond_43

    .line 944
    .line 945
    iget-object v1, v0, Li10;->w:Ljava/util/List;

    .line 946
    .line 947
    sget-object v25, Lmv0;->i:Ltm2;

    .line 948
    .line 949
    move-object/from16 v26, v1

    .line 950
    .line 951
    const/16 v1, 0x8

    .line 952
    .line 953
    if-eq v12, v1, :cond_3e

    .line 954
    .line 955
    const/16 v1, 0xb

    .line 956
    .line 957
    if-eq v12, v1, :cond_38

    .line 958
    .line 959
    const/16 v1, 0xd

    .line 960
    .line 961
    if-eq v12, v1, :cond_37

    .line 962
    .line 963
    move-object/from16 v1, p3

    .line 964
    .line 965
    move-wide/from16 v31, v3

    .line 966
    .line 967
    move-wide/from16 v27, v8

    .line 968
    .line 969
    move/from16 v29, v11

    .line 970
    .line 971
    :goto_1d
    move-object/from16 v30, v14

    .line 972
    .line 973
    goto/16 :goto_26

    .line 974
    .line 975
    :cond_37
    new-instance v1, Lo41;

    .line 976
    .line 977
    move-wide/from16 v27, v8

    .line 978
    .line 979
    iget-object v8, v14, Llw;->d:Ljava/lang/String;

    .line 980
    .line 981
    iget-object v9, v13, Li;->c:Ljava/lang/Object;

    .line 982
    .line 983
    check-cast v9, Loy2;

    .line 984
    .line 985
    move/from16 v29, v11

    .line 986
    .line 987
    iget-boolean v11, v13, Li;->a:Z

    .line 988
    .line 989
    invoke-direct {v1, v8, v5, v9, v11}, Lo41;-><init>(Ljava/lang/String;Lby0;Loy2;Z)V

    .line 990
    .line 991
    .line 992
    move-wide/from16 v31, v3

    .line 993
    .line 994
    goto :goto_1d

    .line 995
    :cond_38
    move-wide/from16 v27, v8

    .line 996
    .line 997
    move/from16 v29, v11

    .line 998
    .line 999
    iget-object v1, v13, Li;->c:Ljava/lang/Object;

    .line 1000
    .line 1001
    check-cast v1, Loy2;

    .line 1002
    .line 1003
    iget-boolean v8, v13, Li;->a:Z

    .line 1004
    .line 1005
    if-eqz v26, :cond_39

    .line 1006
    .line 1007
    const/16 v9, 0x30

    .line 1008
    .line 1009
    move v11, v9

    .line 1010
    move-object/from16 v9, v26

    .line 1011
    .line 1012
    :goto_1e
    move-object/from16 v30, v1

    .line 1013
    .line 1014
    goto :goto_1f

    .line 1015
    :cond_39
    new-instance v9, Lkw;

    .line 1016
    .line 1017
    invoke-direct {v9}, Lkw;-><init>()V

    .line 1018
    .line 1019
    .line 1020
    const-string v11, "application/cea-608"

    .line 1021
    .line 1022
    invoke-static {v11}, Lnf0;->m(Ljava/lang/String;)Ljava/lang/String;

    .line 1023
    .line 1024
    .line 1025
    move-result-object v11

    .line 1026
    iput-object v11, v9, Lkw;->n:Ljava/lang/String;

    .line 1027
    .line 1028
    new-instance v11, Llw;

    .line 1029
    .line 1030
    invoke-direct {v11, v9}, Llw;-><init>(Lkw;)V

    .line 1031
    .line 1032
    .line 1033
    invoke-static {v11}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 1034
    .line 1035
    .line 1036
    move-result-object v9

    .line 1037
    move/from16 v11, v20

    .line 1038
    .line 1039
    goto :goto_1e

    .line 1040
    :goto_1f
    iget-object v1, v14, Llw;->k:Ljava/lang/String;

    .line 1041
    .line 1042
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 1043
    .line 1044
    .line 1045
    move-result v26

    .line 1046
    move/from16 v31, v8

    .line 1047
    .line 1048
    if-nez v26, :cond_3c

    .line 1049
    .line 1050
    const-string v8, "audio/mp4a-latm"

    .line 1051
    .line 1052
    invoke-static {v1, v8}, Lnf0;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1053
    .line 1054
    .line 1055
    move-result-object v8

    .line 1056
    if-eqz v8, :cond_3a

    .line 1057
    .line 1058
    goto :goto_20

    .line 1059
    :cond_3a
    or-int/lit8 v11, v11, 0x2

    .line 1060
    .line 1061
    :goto_20
    const-string v8, "video/avc"

    .line 1062
    .line 1063
    invoke-static {v1, v8}, Lnf0;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1064
    .line 1065
    .line 1066
    move-result-object v1

    .line 1067
    if-eqz v1, :cond_3b

    .line 1068
    .line 1069
    goto :goto_21

    .line 1070
    :cond_3b
    or-int/lit8 v11, v11, 0x4

    .line 1071
    .line 1072
    :cond_3c
    :goto_21
    if-nez v31, :cond_3d

    .line 1073
    .line 1074
    move-object/from16 v1, v25

    .line 1075
    .line 1076
    goto :goto_22

    .line 1077
    :cond_3d
    move-object/from16 v1, v30

    .line 1078
    .line 1079
    :goto_22
    xor-int/lit8 v8, v31, 0x1

    .line 1080
    .line 1081
    move-object/from16 v30, v14

    .line 1082
    .line 1083
    new-instance v14, Lrz0;

    .line 1084
    .line 1085
    move-wide/from16 v31, v3

    .line 1086
    .line 1087
    new-instance v3, Luo;

    .line 1088
    .line 1089
    invoke-direct {v3, v9, v11}, Luo;-><init>(Ljava/util/List;I)V

    .line 1090
    .line 1091
    .line 1092
    invoke-direct {v14, v8, v1, v5, v3}, Lrz0;-><init>(ILmv0;Lby0;Luo;)V

    .line 1093
    .line 1094
    .line 1095
    move-object v1, v14

    .line 1096
    goto/16 :goto_26

    .line 1097
    .line 1098
    :cond_3e
    move-wide/from16 v31, v3

    .line 1099
    .line 1100
    move-wide/from16 v27, v8

    .line 1101
    .line 1102
    move/from16 v29, v11

    .line 1103
    .line 1104
    move-object/from16 v30, v14

    .line 1105
    .line 1106
    iget-object v1, v13, Li;->c:Ljava/lang/Object;

    .line 1107
    .line 1108
    check-cast v1, Loy2;

    .line 1109
    .line 1110
    iget-boolean v3, v13, Li;->a:Z

    .line 1111
    .line 1112
    iget v4, v13, Li;->b:I

    .line 1113
    .line 1114
    if-nez v3, :cond_3f

    .line 1115
    .line 1116
    const/16 v1, 0x24

    .line 1117
    .line 1118
    move-object/from16 v3, v25

    .line 1119
    .line 1120
    goto :goto_23

    .line 1121
    :cond_3f
    move-object v3, v1

    .line 1122
    const/4 v1, 0x4

    .line 1123
    :goto_23
    sget-object v8, Lyw;->N:[B

    .line 1124
    .line 1125
    and-int/lit8 v8, v4, 0x1

    .line 1126
    .line 1127
    if-eqz v8, :cond_40

    .line 1128
    .line 1129
    const/16 v11, 0x40

    .line 1130
    .line 1131
    goto :goto_24

    .line 1132
    :cond_40
    const/4 v11, 0x0

    .line 1133
    :goto_24
    and-int/lit8 v4, v4, 0x2

    .line 1134
    .line 1135
    if-eqz v4, :cond_41

    .line 1136
    .line 1137
    or-int/lit16 v11, v11, 0x80

    .line 1138
    .line 1139
    :cond_41
    or-int/2addr v1, v11

    .line 1140
    new-instance v4, Lyw;

    .line 1141
    .line 1142
    if-eqz v26, :cond_42

    .line 1143
    .line 1144
    move-object/from16 v8, v26

    .line 1145
    .line 1146
    goto :goto_25

    .line 1147
    :cond_42
    sget-object v8, Lzn0;->m:Lzn0;

    .line 1148
    .line 1149
    :goto_25
    invoke-direct {v4, v3, v1, v5, v8}, Lyw;-><init>(Lmv0;ILby0;Ljava/util/List;)V

    .line 1150
    .line 1151
    .line 1152
    move-object v1, v4

    .line 1153
    goto :goto_26

    .line 1154
    :cond_43
    move-wide/from16 v31, v3

    .line 1155
    .line 1156
    move-wide/from16 v27, v8

    .line 1157
    .line 1158
    move/from16 v29, v11

    .line 1159
    .line 1160
    move-object/from16 v30, v14

    .line 1161
    .line 1162
    new-instance v1, Lzf0;

    .line 1163
    .line 1164
    const-wide/16 v3, 0x0

    .line 1165
    .line 1166
    invoke-direct {v1, v3, v4}, Lzf0;-><init>(J)V

    .line 1167
    .line 1168
    .line 1169
    goto :goto_26

    .line 1170
    :cond_44
    move-wide/from16 v31, v3

    .line 1171
    .line 1172
    move-wide/from16 v27, v8

    .line 1173
    .line 1174
    move/from16 v29, v11

    .line 1175
    .line 1176
    move-object/from16 v30, v14

    .line 1177
    .line 1178
    new-instance v1, Lf3;

    .line 1179
    .line 1180
    invoke-direct {v1}, Lf3;-><init>()V

    .line 1181
    .line 1182
    .line 1183
    goto :goto_26

    .line 1184
    :cond_45
    move-wide/from16 v31, v3

    .line 1185
    .line 1186
    move-wide/from16 v27, v8

    .line 1187
    .line 1188
    move/from16 v29, v11

    .line 1189
    .line 1190
    move-object/from16 v30, v14

    .line 1191
    .line 1192
    new-instance v1, Lg1;

    .line 1193
    .line 1194
    invoke-direct {v1}, Lg1;-><init>()V

    .line 1195
    .line 1196
    .line 1197
    goto :goto_26

    .line 1198
    :cond_46
    move-object/from16 v22, v1

    .line 1199
    .line 1200
    move-wide/from16 v31, v3

    .line 1201
    .line 1202
    move-wide/from16 v27, v8

    .line 1203
    .line 1204
    move/from16 v29, v11

    .line 1205
    .line 1206
    move-object/from16 v30, v14

    .line 1207
    .line 1208
    new-instance v1, Le1;

    .line 1209
    .line 1210
    invoke-direct {v1}, Le1;-><init>()V

    .line 1211
    .line 1212
    .line 1213
    :goto_26
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1214
    .line 1215
    .line 1216
    :try_start_2
    invoke-interface {v1, v2}, Lcv;->b(Lin;)Z

    .line 1217
    .line 1218
    .line 1219
    move-result v11
    :try_end_2
    .catch Ljava/io/EOFException; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1220
    const/4 v3, 0x0

    .line 1221
    iput v3, v2, Lin;->f:I

    .line 1222
    .line 1223
    goto :goto_27

    .line 1224
    :catchall_0
    move-exception v0

    .line 1225
    const/4 v3, 0x0

    .line 1226
    iput v3, v2, Lin;->f:I

    .line 1227
    .line 1228
    throw v0

    .line 1229
    :catch_3
    const/4 v3, 0x0

    .line 1230
    iput v3, v2, Lin;->f:I

    .line 1231
    .line 1232
    move v11, v3

    .line 1233
    :goto_27
    if-eqz v11, :cond_47

    .line 1234
    .line 1235
    new-instance v20, Lae;

    .line 1236
    .line 1237
    iget-object v4, v13, Li;->c:Ljava/lang/Object;

    .line 1238
    .line 1239
    move-object/from16 v24, v4

    .line 1240
    .line 1241
    check-cast v24, Loy2;

    .line 1242
    .line 1243
    iget-boolean v4, v13, Li;->a:Z

    .line 1244
    .line 1245
    move-object/from16 v21, v1

    .line 1246
    .line 1247
    move/from16 v25, v4

    .line 1248
    .line 1249
    move-object/from16 v23, v5

    .line 1250
    .line 1251
    move-object/from16 v22, v30

    .line 1252
    .line 1253
    invoke-direct/range {v20 .. v25}, Lae;-><init>(Lcv;Llw;Lby0;Loy2;Z)V

    .line 1254
    .line 1255
    .line 1256
    goto/16 :goto_a

    .line 1257
    .line 1258
    :cond_47
    if-nez v21, :cond_49

    .line 1259
    .line 1260
    if-eq v12, v15, :cond_48

    .line 1261
    .line 1262
    if-eq v12, v6, :cond_48

    .line 1263
    .line 1264
    if-eq v12, v7, :cond_48

    .line 1265
    .line 1266
    const/16 v4, 0xb

    .line 1267
    .line 1268
    if-ne v12, v4, :cond_4a

    .line 1269
    .line 1270
    goto :goto_28

    .line 1271
    :cond_48
    const/16 v4, 0xb

    .line 1272
    .line 1273
    :goto_28
    move-object/from16 v21, v1

    .line 1274
    .line 1275
    goto :goto_29

    .line 1276
    :cond_49
    const/16 v4, 0xb

    .line 1277
    .line 1278
    :cond_4a
    :goto_29
    add-int/lit8 v11, v29, 0x1

    .line 1279
    .line 1280
    move-object/from16 v1, v22

    .line 1281
    .line 1282
    move-wide/from16 v8, v27

    .line 1283
    .line 1284
    move-object/from16 v14, v30

    .line 1285
    .line 1286
    move-wide/from16 v3, v31

    .line 1287
    .line 1288
    const/4 v5, 0x4

    .line 1289
    const/16 v17, 0x1

    .line 1290
    .line 1291
    goto/16 :goto_1c

    .line 1292
    .line 1293
    :cond_4b
    move-wide/from16 v31, v3

    .line 1294
    .line 1295
    move-object v1, v5

    .line 1296
    move-wide/from16 v27, v8

    .line 1297
    .line 1298
    move-object/from16 v30, v14

    .line 1299
    .line 1300
    const/4 v3, 0x0

    .line 1301
    new-instance v20, Lae;

    .line 1302
    .line 1303
    invoke-virtual/range {v21 .. v21}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1304
    .line 1305
    .line 1306
    iget-object v4, v13, Li;->c:Ljava/lang/Object;

    .line 1307
    .line 1308
    move-object/from16 v24, v4

    .line 1309
    .line 1310
    check-cast v24, Loy2;

    .line 1311
    .line 1312
    iget-boolean v4, v13, Li;->a:Z

    .line 1313
    .line 1314
    move-object/from16 v23, v1

    .line 1315
    .line 1316
    move/from16 v25, v4

    .line 1317
    .line 1318
    move-object/from16 v22, v30

    .line 1319
    .line 1320
    invoke-direct/range {v20 .. v25}, Lae;-><init>(Lcv;Llw;Lby0;Loy2;Z)V

    .line 1321
    .line 1322
    .line 1323
    goto/16 :goto_a

    .line 1324
    .line 1325
    :goto_2a
    iput-object v1, v0, Li10;->C:Lae;

    .line 1326
    .line 1327
    iget-object v1, v1, Lae;->b:Ljava/lang/Object;

    .line 1328
    .line 1329
    check-cast v1, Lcv;

    .line 1330
    .line 1331
    instance-of v4, v1, Lf3;

    .line 1332
    .line 1333
    if-nez v4, :cond_4d

    .line 1334
    .line 1335
    instance-of v4, v1, Le1;

    .line 1336
    .line 1337
    if-nez v4, :cond_4d

    .line 1338
    .line 1339
    instance-of v4, v1, Lg1;

    .line 1340
    .line 1341
    if-nez v4, :cond_4d

    .line 1342
    .line 1343
    instance-of v1, v1, Lzf0;

    .line 1344
    .line 1345
    if-eqz v1, :cond_4c

    .line 1346
    .line 1347
    goto :goto_2b

    .line 1348
    :cond_4c
    move v1, v3

    .line 1349
    goto :goto_2c

    .line 1350
    :cond_4d
    :goto_2b
    const/4 v1, 0x1

    .line 1351
    :goto_2c
    iget-object v4, v0, Li10;->D:Lk20;

    .line 1352
    .line 1353
    if-eqz v1, :cond_50

    .line 1354
    .line 1355
    const-wide v18, -0x7fffffffffffffffL    # -4.9E-324

    .line 1356
    .line 1357
    .line 1358
    .line 1359
    .line 1360
    cmp-long v1, v31, v18

    .line 1361
    .line 1362
    if-eqz v1, :cond_4e

    .line 1363
    .line 1364
    move-wide/from16 v13, v31

    .line 1365
    .line 1366
    invoke-virtual {v10, v13, v14}, Lby0;->b(J)J

    .line 1367
    .line 1368
    .line 1369
    move-result-wide v8

    .line 1370
    goto :goto_2d

    .line 1371
    :cond_4e
    move-wide/from16 v8, v27

    .line 1372
    .line 1373
    :goto_2d
    iget-wide v5, v4, Lk20;->e0:J

    .line 1374
    .line 1375
    cmp-long v1, v5, v8

    .line 1376
    .line 1377
    if-eqz v1, :cond_52

    .line 1378
    .line 1379
    iput-wide v8, v4, Lk20;->e0:J

    .line 1380
    .line 1381
    iget-object v1, v4, Lk20;->D:[Lj20;

    .line 1382
    .line 1383
    array-length v4, v1

    .line 1384
    move v11, v3

    .line 1385
    :goto_2e
    if-ge v11, v4, :cond_52

    .line 1386
    .line 1387
    aget-object v5, v1, v11

    .line 1388
    .line 1389
    iget-wide v6, v5, Lj20;->I:J

    .line 1390
    .line 1391
    cmp-long v6, v6, v8

    .line 1392
    .line 1393
    if-eqz v6, :cond_4f

    .line 1394
    .line 1395
    iput-wide v8, v5, Lj20;->I:J

    .line 1396
    .line 1397
    const/4 v6, 0x1

    .line 1398
    iput-boolean v6, v5, Lj20;->C:Z

    .line 1399
    .line 1400
    :cond_4f
    add-int/lit8 v11, v11, 0x1

    .line 1401
    .line 1402
    goto :goto_2e

    .line 1403
    :cond_50
    iget-wide v5, v4, Lk20;->e0:J

    .line 1404
    .line 1405
    const-wide/16 v7, 0x0

    .line 1406
    .line 1407
    cmp-long v1, v5, v7

    .line 1408
    .line 1409
    if-eqz v1, :cond_52

    .line 1410
    .line 1411
    iput-wide v7, v4, Lk20;->e0:J

    .line 1412
    .line 1413
    iget-object v1, v4, Lk20;->D:[Lj20;

    .line 1414
    .line 1415
    array-length v4, v1

    .line 1416
    move v11, v3

    .line 1417
    :goto_2f
    if-ge v11, v4, :cond_52

    .line 1418
    .line 1419
    aget-object v5, v1, v11

    .line 1420
    .line 1421
    iget-wide v9, v5, Lj20;->I:J

    .line 1422
    .line 1423
    cmp-long v6, v9, v7

    .line 1424
    .line 1425
    if-eqz v6, :cond_51

    .line 1426
    .line 1427
    iput-wide v7, v5, Lj20;->I:J

    .line 1428
    .line 1429
    const/4 v6, 0x1

    .line 1430
    iput-boolean v6, v5, Lj20;->C:Z

    .line 1431
    .line 1432
    :cond_51
    add-int/lit8 v11, v11, 0x1

    .line 1433
    .line 1434
    goto :goto_2f

    .line 1435
    :cond_52
    iget-object v1, v0, Li10;->D:Lk20;

    .line 1436
    .line 1437
    iget-object v1, v1, Lk20;->F:Ljava/util/HashSet;

    .line 1438
    .line 1439
    invoke-virtual {v1}, Ljava/util/HashSet;->clear()V

    .line 1440
    .line 1441
    .line 1442
    iget-object v1, v0, Li10;->C:Lae;

    .line 1443
    .line 1444
    iget-object v4, v0, Li10;->D:Lk20;

    .line 1445
    .line 1446
    iget-object v1, v1, Lae;->b:Ljava/lang/Object;

    .line 1447
    .line 1448
    check-cast v1, Lcv;

    .line 1449
    .line 1450
    invoke-interface {v1, v4}, Lcv;->d(Ldv;)V

    .line 1451
    .line 1452
    .line 1453
    goto :goto_30

    .line 1454
    :cond_53
    move v3, v5

    .line 1455
    :goto_30
    iget-object v1, v0, Li10;->D:Lk20;

    .line 1456
    .line 1457
    iget-object v4, v1, Lk20;->f0:Lgq;

    .line 1458
    .line 1459
    iget-object v0, v0, Li10;->x:Lgq;

    .line 1460
    .line 1461
    invoke-static {v4, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1462
    .line 1463
    .line 1464
    move-result v4

    .line 1465
    if-nez v4, :cond_55

    .line 1466
    .line 1467
    iput-object v0, v1, Lk20;->f0:Lgq;

    .line 1468
    .line 1469
    move v5, v3

    .line 1470
    :goto_31
    iget-object v3, v1, Lk20;->D:[Lj20;

    .line 1471
    .line 1472
    array-length v4, v3

    .line 1473
    if-ge v5, v4, :cond_55

    .line 1474
    .line 1475
    iget-object v4, v1, Lk20;->W:[Z

    .line 1476
    .line 1477
    aget-boolean v4, v4, v5

    .line 1478
    .line 1479
    if-eqz v4, :cond_54

    .line 1480
    .line 1481
    aget-object v3, v3, v5

    .line 1482
    .line 1483
    iput-object v0, v3, Lj20;->L:Lgq;

    .line 1484
    .line 1485
    const/4 v6, 0x1

    .line 1486
    iput-boolean v6, v3, Lj20;->C:Z

    .line 1487
    .line 1488
    goto :goto_32

    .line 1489
    :cond_54
    const/4 v6, 0x1

    .line 1490
    :goto_32
    add-int/lit8 v5, v5, 0x1

    .line 1491
    .line 1492
    goto :goto_31

    .line 1493
    :cond_55
    return-object v2
.end method
