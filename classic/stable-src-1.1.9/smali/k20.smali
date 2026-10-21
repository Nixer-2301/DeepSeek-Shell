.class public final Lk20;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lo80;
.implements Les0;
.implements Ldv;


# static fields
.field public static final h0:Ljava/util/Set;


# instance fields
.field public final A:Ljava/util/ArrayList;

.field public final B:Ljava/util/Map;

.field public C:Lng;

.field public D:[Lj20;

.field public E:[I

.field public final F:Ljava/util/HashSet;

.field public final G:Landroid/util/SparseIntArray;

.field public H:Li20;

.field public I:I

.field public J:I

.field public K:Z

.field public L:Z

.field public M:I

.field public N:Llw;

.field public O:Llw;

.field public P:Z

.field public Q:Lzy0;

.field public R:Ljava/util/Set;

.field public S:[I

.field public T:I

.field public U:Z

.field public V:[Z

.field public W:[Z

.field public X:J

.field public Y:J

.field public Z:Z

.field public a0:Z

.field public b0:Z

.field public final c:Ljava/lang/String;

.field public c0:J

.field public d0:Z

.field public e0:J

.field public f0:Lgq;

.field public g0:Li10;

.field public final j:I

.field public final k:Lup0;

.field public final l:Lg10;

.field public final m:Lv6;

.field public final n:Llw;

.field public final o:Luf0;

.field public final p:Ljq;

.field public final q:Ltm2;

.field public final r:Lv6;

.field public final s:Ljq;

.field public final t:I

.field public final u:Ln7;

.field public final v:Ljava/util/ArrayList;

.field public final w:Ljava/util/List;

.field public final x:Lh20;

.field public final y:Lh20;

.field public final z:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    new-instance v0, Ljava/util/HashSet;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 5
    .line 6
    .line 7
    move-result-object v1

    .line 8
    const/4 v2, 0x2

    .line 9
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 10
    .line 11
    .line 12
    move-result-object v2

    .line 13
    const/4 v3, 0x5

    .line 14
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 15
    .line 16
    .line 17
    move-result-object v3

    .line 18
    filled-new-array {v1, v2, v3}, [Ljava/lang/Integer;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 27
    .line 28
    .line 29
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    sput-object v0, Lk20;->h0:Ljava/util/Set;

    .line 34
    .line 35
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILup0;Lg10;Ljava/util/Map;Lv6;JLlw;Luf0;Ljq;Ltm2;Ljq;ILho0;)V
    .locals 1

    .line 1
    move-object/from16 v0, p15

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    iput-object p1, p0, Lk20;->c:Ljava/lang/String;

    .line 7
    .line 8
    iput p2, p0, Lk20;->j:I

    .line 9
    .line 10
    iput-object p3, p0, Lk20;->k:Lup0;

    .line 11
    .line 12
    iput-object p4, p0, Lk20;->l:Lg10;

    .line 13
    .line 14
    iput-object p5, p0, Lk20;->B:Ljava/util/Map;

    .line 15
    .line 16
    iput-object p6, p0, Lk20;->m:Lv6;

    .line 17
    .line 18
    iput-object p9, p0, Lk20;->n:Llw;

    .line 19
    .line 20
    iput-object p10, p0, Lk20;->o:Luf0;

    .line 21
    .line 22
    iput-object p11, p0, Lk20;->p:Ljq;

    .line 23
    .line 24
    iput-object p12, p0, Lk20;->q:Ltm2;

    .line 25
    .line 26
    move-object p1, p13

    .line 27
    iput-object p1, p0, Lk20;->s:Ljq;

    .line 28
    .line 29
    move p1, p14

    .line 30
    iput p1, p0, Lk20;->t:I

    .line 31
    .line 32
    const/4 p1, 0x1

    .line 33
    if-eqz v0, :cond_0

    .line 34
    .line 35
    new-instance p2, Lv6;

    .line 36
    .line 37
    invoke-direct {p2, v0}, Lv6;-><init>(Lho0;)V

    .line 38
    .line 39
    .line 40
    goto :goto_0

    .line 41
    :cond_0
    new-instance p2, Lv6;

    .line 42
    .line 43
    const-string p3, "Loader:HlsSampleStreamWrapper"

    .line 44
    .line 45
    invoke-direct {p2, p3, p1}, Lv6;-><init>(Ljava/lang/String;I)V

    .line 46
    .line 47
    .line 48
    :goto_0
    iput-object p2, p0, Lk20;->r:Lv6;

    .line 49
    .line 50
    new-instance p2, Ln7;

    .line 51
    .line 52
    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    .line 53
    .line 54
    .line 55
    const/4 p3, 0x0

    .line 56
    iput-object p3, p2, Ln7;->j:Ljava/lang/Object;

    .line 57
    .line 58
    const/4 p4, 0x0

    .line 59
    iput-boolean p4, p2, Ln7;->c:Z

    .line 60
    .line 61
    iput-object p3, p2, Ln7;->k:Ljava/lang/Object;

    .line 62
    .line 63
    iput-object p2, p0, Lk20;->u:Ln7;

    .line 64
    .line 65
    new-array p2, p4, [I

    .line 66
    .line 67
    iput-object p2, p0, Lk20;->E:[I

    .line 68
    .line 69
    new-instance p2, Ljava/util/HashSet;

    .line 70
    .line 71
    sget-object p5, Lk20;->h0:Ljava/util/Set;

    .line 72
    .line 73
    invoke-interface {p5}, Ljava/util/Set;->size()I

    .line 74
    .line 75
    .line 76
    move-result p6

    .line 77
    invoke-direct {p2, p6}, Ljava/util/HashSet;-><init>(I)V

    .line 78
    .line 79
    .line 80
    iput-object p2, p0, Lk20;->F:Ljava/util/HashSet;

    .line 81
    .line 82
    new-instance p2, Landroid/util/SparseIntArray;

    .line 83
    .line 84
    invoke-interface {p5}, Ljava/util/Set;->size()I

    .line 85
    .line 86
    .line 87
    move-result p5

    .line 88
    invoke-direct {p2, p5}, Landroid/util/SparseIntArray;-><init>(I)V

    .line 89
    .line 90
    .line 91
    iput-object p2, p0, Lk20;->G:Landroid/util/SparseIntArray;

    .line 92
    .line 93
    new-array p2, p4, [Lj20;

    .line 94
    .line 95
    iput-object p2, p0, Lk20;->D:[Lj20;

    .line 96
    .line 97
    new-array p2, p4, [Z

    .line 98
    .line 99
    iput-object p2, p0, Lk20;->W:[Z

    .line 100
    .line 101
    new-array p2, p4, [Z

    .line 102
    .line 103
    iput-object p2, p0, Lk20;->V:[Z

    .line 104
    .line 105
    new-instance p2, Ljava/util/ArrayList;

    .line 106
    .line 107
    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 108
    .line 109
    .line 110
    iput-object p2, p0, Lk20;->v:Ljava/util/ArrayList;

    .line 111
    .line 112
    invoke-static {p2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 113
    .line 114
    .line 115
    move-result-object p2

    .line 116
    iput-object p2, p0, Lk20;->w:Ljava/util/List;

    .line 117
    .line 118
    new-instance p2, Ljava/util/ArrayList;

    .line 119
    .line 120
    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 121
    .line 122
    .line 123
    iput-object p2, p0, Lk20;->A:Ljava/util/ArrayList;

    .line 124
    .line 125
    new-instance p2, Lh20;

    .line 126
    .line 127
    invoke-direct {p2, p0, p4}, Lh20;-><init>(Lk20;I)V

    .line 128
    .line 129
    .line 130
    iput-object p2, p0, Lk20;->x:Lh20;

    .line 131
    .line 132
    new-instance p2, Lh20;

    .line 133
    .line 134
    invoke-direct {p2, p0, p1}, Lh20;-><init>(Lk20;I)V

    .line 135
    .line 136
    .line 137
    iput-object p2, p0, Lk20;->y:Lh20;

    .line 138
    .line 139
    invoke-static {p3}, Lb11;->n(Lqc0;)Landroid/os/Handler;

    .line 140
    .line 141
    .line 142
    move-result-object p1

    .line 143
    iput-object p1, p0, Lk20;->z:Landroid/os/Handler;

    .line 144
    .line 145
    iput-wide p7, p0, Lk20;->X:J

    .line 146
    .line 147
    iput-wide p7, p0, Lk20;->Y:J

    .line 148
    .line 149
    const-wide/high16 p1, -0x8000000000000000L

    .line 150
    .line 151
    iput-wide p1, p0, Lk20;->c0:J

    .line 152
    .line 153
    return-void
.end method

.method public static C(I)I
    .locals 3

    .line 1
    const/4 v0, 0x2

    .line 2
    const/4 v1, 0x1

    .line 3
    if-eq p0, v1, :cond_2

    .line 4
    .line 5
    const/4 v2, 0x3

    .line 6
    if-eq p0, v0, :cond_1

    .line 7
    .line 8
    if-eq p0, v2, :cond_0

    .line 9
    .line 10
    const/4 p0, 0x0

    .line 11
    return p0

    .line 12
    :cond_0
    return v1

    .line 13
    :cond_1
    return v2

    .line 14
    :cond_2
    return v0
.end method

.method public static x(II)Lpp;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "Unmapped track with id "

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    const-string p0, " of type "

    .line 12
    .line 13
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    const-string p1, "HlsSampleStreamWrapper"

    .line 24
    .line 25
    invoke-static {p1, p0}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    new-instance p0, Lpp;

    .line 29
    .line 30
    invoke-direct {p0}, Lpp;-><init>()V

    .line 31
    .line 32
    .line 33
    return-object p0
.end method

.method public static z(Llw;Llw;Z)Llw;
    .locals 7

    .line 1
    if-nez p0, :cond_0

    .line 2
    .line 3
    return-object p1

    .line 4
    :cond_0
    iget-object v0, p0, Llw;->k:Ljava/lang/String;

    .line 5
    .line 6
    iget-object v1, p1, Llw;->o:Ljava/lang/String;

    .line 7
    .line 8
    invoke-static {v1}, Lnf0;->g(Ljava/lang/String;)I

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    invoke-static {v2, v0}, Lb11;->r(ILjava/lang/String;)I

    .line 13
    .line 14
    .line 15
    move-result v3

    .line 16
    const/4 v4, 0x1

    .line 17
    if-ne v3, v4, :cond_1

    .line 18
    .line 19
    invoke-static {v2, v0}, Lb11;->s(ILjava/lang/String;)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    invoke-static {v0}, Lnf0;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    goto :goto_0

    .line 28
    :cond_1
    invoke-static {v0, v1}, Lnf0;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    :goto_0
    invoke-virtual {p1}, Llw;->a()Lkw;

    .line 33
    .line 34
    .line 35
    move-result-object v3

    .line 36
    iget-object v5, p0, Llw;->a:Ljava/lang/String;

    .line 37
    .line 38
    iput-object v5, v3, Lkw;->a:Ljava/lang/String;

    .line 39
    .line 40
    iget-object v5, p0, Llw;->b:Ljava/lang/String;

    .line 41
    .line 42
    iput-object v5, v3, Lkw;->b:Ljava/lang/String;

    .line 43
    .line 44
    iget-object v5, p0, Llw;->c:Lv40;

    .line 45
    .line 46
    invoke-static {v5}, Lv40;->j(Ljava/util/Collection;)Lv40;

    .line 47
    .line 48
    .line 49
    move-result-object v5

    .line 50
    iput-object v5, v3, Lkw;->c:Lv40;

    .line 51
    .line 52
    iget-object v5, p0, Llw;->d:Ljava/lang/String;

    .line 53
    .line 54
    iput-object v5, v3, Lkw;->d:Ljava/lang/String;

    .line 55
    .line 56
    iget v5, p0, Llw;->e:I

    .line 57
    .line 58
    iput v5, v3, Lkw;->e:I

    .line 59
    .line 60
    iget v5, p0, Llw;->f:I

    .line 61
    .line 62
    iput v5, v3, Lkw;->f:I

    .line 63
    .line 64
    const/4 v5, -0x1

    .line 65
    if-eqz p2, :cond_2

    .line 66
    .line 67
    iget v6, p0, Llw;->h:I

    .line 68
    .line 69
    goto :goto_1

    .line 70
    :cond_2
    move v6, v5

    .line 71
    :goto_1
    iput v6, v3, Lkw;->h:I

    .line 72
    .line 73
    if-eqz p2, :cond_3

    .line 74
    .line 75
    iget p2, p0, Llw;->i:I

    .line 76
    .line 77
    goto :goto_2

    .line 78
    :cond_3
    move p2, v5

    .line 79
    :goto_2
    iput p2, v3, Lkw;->i:I

    .line 80
    .line 81
    iput-object v0, v3, Lkw;->j:Ljava/lang/String;

    .line 82
    .line 83
    const/4 p2, 0x2

    .line 84
    if-ne v2, p2, :cond_4

    .line 85
    .line 86
    iget p2, p0, Llw;->v:I

    .line 87
    .line 88
    iput p2, v3, Lkw;->u:I

    .line 89
    .line 90
    iget p2, p0, Llw;->w:I

    .line 91
    .line 92
    iput p2, v3, Lkw;->v:I

    .line 93
    .line 94
    iget p2, p0, Llw;->A:F

    .line 95
    .line 96
    invoke-virtual {v3, p2}, Lkw;->b(F)V

    .line 97
    .line 98
    .line 99
    :cond_4
    if-eqz v1, :cond_5

    .line 100
    .line 101
    invoke-static {v1}, Lnf0;->m(Ljava/lang/String;)Ljava/lang/String;

    .line 102
    .line 103
    .line 104
    move-result-object p2

    .line 105
    iput-object p2, v3, Lkw;->n:Ljava/lang/String;

    .line 106
    .line 107
    :cond_5
    iget p2, p0, Llw;->I:I

    .line 108
    .line 109
    if-eq p2, v5, :cond_6

    .line 110
    .line 111
    if-ne v2, v4, :cond_6

    .line 112
    .line 113
    iput p2, v3, Lkw;->H:I

    .line 114
    .line 115
    :cond_6
    iget-object p0, p0, Llw;->l:Ldf0;

    .line 116
    .line 117
    if-eqz p0, :cond_8

    .line 118
    .line 119
    iget-object p1, p1, Llw;->l:Ldf0;

    .line 120
    .line 121
    if-eqz p1, :cond_7

    .line 122
    .line 123
    invoke-virtual {p1, p0}, Ldf0;->b(Ldf0;)Ldf0;

    .line 124
    .line 125
    .line 126
    move-result-object p0

    .line 127
    :cond_7
    iput-object p0, v3, Lkw;->k:Ldf0;

    .line 128
    .line 129
    :cond_8
    new-instance p0, Llw;

    .line 130
    .line 131
    invoke-direct {p0, v3}, Llw;-><init>(Lkw;)V

    .line 132
    .line 133
    .line 134
    return-object p0
.end method


# virtual methods
.method public final A(I)V
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lk20;->v:Ljava/util/ArrayList;

    .line 4
    .line 5
    iget-object v2, v0, Lk20;->r:Lv6;

    .line 6
    .line 7
    invoke-virtual {v2}, Lv6;->v()Z

    .line 8
    .line 9
    .line 10
    move-result v2

    .line 11
    const/4 v3, 0x1

    .line 12
    xor-int/2addr v2, v3

    .line 13
    invoke-static {v2}, Lza2;->p(Z)V

    .line 14
    .line 15
    .line 16
    move/from16 v2, p1

    .line 17
    .line 18
    :goto_0
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 19
    .line 20
    .line 21
    move-result v4

    .line 22
    const/4 v5, -0x1

    .line 23
    if-ge v2, v4, :cond_1

    .line 24
    .line 25
    invoke-virtual {v0, v2}, Lk20;->e(I)Z

    .line 26
    .line 27
    .line 28
    move-result v4

    .line 29
    if-eqz v4, :cond_0

    .line 30
    .line 31
    goto :goto_1

    .line 32
    :cond_0
    add-int/lit8 v2, v2, 0x1

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_1
    move v2, v5

    .line 36
    :goto_1
    if-ne v2, v5, :cond_2

    .line 37
    .line 38
    return-void

    .line 39
    :cond_2
    invoke-virtual {v0}, Lk20;->B()Li10;

    .line 40
    .line 41
    .line 42
    move-result-object v4

    .line 43
    iget-wide v4, v4, Lng;->h:J

    .line 44
    .line 45
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v6

    .line 49
    check-cast v6, Li10;

    .line 50
    .line 51
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 52
    .line 53
    .line 54
    move-result v7

    .line 55
    sget-object v8, Lb11;->a:Ljava/lang/String;

    .line 56
    .line 57
    if-ltz v2, :cond_14

    .line 58
    .line 59
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 60
    .line 61
    .line 62
    move-result v8

    .line 63
    if-gt v7, v8, :cond_14

    .line 64
    .line 65
    if-gt v2, v7, :cond_14

    .line 66
    .line 67
    if-eq v2, v7, :cond_3

    .line 68
    .line 69
    invoke-virtual {v1, v2, v7}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    .line 70
    .line 71
    .line 72
    move-result-object v2

    .line 73
    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 74
    .line 75
    .line 76
    :cond_3
    const/4 v7, 0x0

    .line 77
    :goto_2
    iget-object v8, v0, Lk20;->D:[Lj20;

    .line 78
    .line 79
    array-length v8, v8

    .line 80
    if-ge v7, v8, :cond_12

    .line 81
    .line 82
    invoke-virtual {v6, v7}, Li10;->e(I)I

    .line 83
    .line 84
    .line 85
    move-result v8

    .line 86
    iget-object v9, v0, Lk20;->D:[Lj20;

    .line 87
    .line 88
    aget-object v9, v9, v7

    .line 89
    .line 90
    iget-object v10, v9, Lj20;->a:Llq0;

    .line 91
    .line 92
    invoke-virtual {v9, v8}, Lj20;->g(I)J

    .line 93
    .line 94
    .line 95
    move-result-wide v8

    .line 96
    iget v11, v10, Llq0;->b:I

    .line 97
    .line 98
    iget-wide v12, v10, Llq0;->g:J

    .line 99
    .line 100
    cmp-long v12, v8, v12

    .line 101
    .line 102
    if-gtz v12, :cond_4

    .line 103
    .line 104
    move v12, v3

    .line 105
    goto :goto_3

    .line 106
    :cond_4
    const/4 v12, 0x0

    .line 107
    :goto_3
    invoke-static {v12}, Lza2;->f(Z)V

    .line 108
    .line 109
    .line 110
    iput-wide v8, v10, Llq0;->g:J

    .line 111
    .line 112
    const-wide/16 v12, 0x0

    .line 113
    .line 114
    cmp-long v12, v8, v12

    .line 115
    .line 116
    const/4 v13, 0x0

    .line 117
    if-eqz v12, :cond_c

    .line 118
    .line 119
    iget-object v12, v10, Llq0;->d:Lpd;

    .line 120
    .line 121
    iget-wide v14, v12, Lpd;->a:J

    .line 122
    .line 123
    cmp-long v8, v8, v14

    .line 124
    .line 125
    if-nez v8, :cond_5

    .line 126
    .line 127
    goto :goto_8

    .line 128
    :cond_5
    :goto_4
    iget-wide v8, v10, Llq0;->g:J

    .line 129
    .line 130
    iget-wide v14, v12, Lpd;->b:J

    .line 131
    .line 132
    cmp-long v8, v8, v14

    .line 133
    .line 134
    iget-object v9, v12, Lpd;->d:Ljava/lang/Object;

    .line 135
    .line 136
    check-cast v9, Lpd;

    .line 137
    .line 138
    if-lez v8, :cond_6

    .line 139
    .line 140
    move-object v12, v9

    .line 141
    goto :goto_4

    .line 142
    :cond_6
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 143
    .line 144
    .line 145
    iget-object v8, v9, Lpd;->c:Ljava/lang/Object;

    .line 146
    .line 147
    check-cast v8, Lw3;

    .line 148
    .line 149
    if-nez v8, :cond_7

    .line 150
    .line 151
    goto :goto_6

    .line 152
    :cond_7
    iget-object v8, v10, Llq0;->a:Lv6;

    .line 153
    .line 154
    monitor-enter v8

    .line 155
    :try_start_0
    iget-object v14, v8, Lv6;->l:Ljava/lang/Object;

    .line 156
    .line 157
    check-cast v14, Lun;

    .line 158
    .line 159
    iget-object v14, v14, Lun;->c:Llm;

    .line 160
    .line 161
    invoke-virtual {v14, v9}, Llm;->b(Lpd;)V

    .line 162
    .line 163
    .line 164
    move-object v14, v9

    .line 165
    :cond_8
    :goto_5
    if-eqz v14, :cond_a

    .line 166
    .line 167
    iget-object v15, v14, Lpd;->c:Ljava/lang/Object;

    .line 168
    .line 169
    check-cast v15, Lw3;

    .line 170
    .line 171
    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 172
    .line 173
    .line 174
    invoke-virtual {v8, v15}, Lv6;->F(Lw3;)V

    .line 175
    .line 176
    .line 177
    iget-object v14, v14, Lpd;->d:Ljava/lang/Object;

    .line 178
    .line 179
    check-cast v14, Lpd;

    .line 180
    .line 181
    if-eqz v14, :cond_9

    .line 182
    .line 183
    iget-object v15, v14, Lpd;->c:Ljava/lang/Object;

    .line 184
    .line 185
    check-cast v15, Lw3;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 186
    .line 187
    if-nez v15, :cond_8

    .line 188
    .line 189
    :cond_9
    move-object v14, v13

    .line 190
    goto :goto_5

    .line 191
    :catchall_0
    move-exception v0

    .line 192
    goto :goto_7

    .line 193
    :cond_a
    monitor-exit v8

    .line 194
    iput-object v13, v9, Lpd;->c:Ljava/lang/Object;

    .line 195
    .line 196
    iput-object v13, v9, Lpd;->d:Ljava/lang/Object;

    .line 197
    .line 198
    :goto_6
    new-instance v8, Lpd;

    .line 199
    .line 200
    iget-wide v13, v12, Lpd;->b:J

    .line 201
    .line 202
    invoke-direct {v8, v13, v14, v11}, Lpd;-><init>(JI)V

    .line 203
    .line 204
    .line 205
    iput-object v8, v12, Lpd;->d:Ljava/lang/Object;

    .line 206
    .line 207
    iget-wide v13, v10, Llq0;->g:J

    .line 208
    .line 209
    iget-wide v2, v12, Lpd;->b:J

    .line 210
    .line 211
    cmp-long v2, v13, v2

    .line 212
    .line 213
    if-nez v2, :cond_b

    .line 214
    .line 215
    move-object v12, v8

    .line 216
    :cond_b
    iput-object v12, v10, Llq0;->f:Lpd;

    .line 217
    .line 218
    iget-object v2, v10, Llq0;->e:Lpd;

    .line 219
    .line 220
    if-ne v2, v9, :cond_11

    .line 221
    .line 222
    iput-object v8, v10, Llq0;->e:Lpd;

    .line 223
    .line 224
    goto :goto_b

    .line 225
    :goto_7
    :try_start_1
    monitor-exit v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 226
    throw v0

    .line 227
    :cond_c
    :goto_8
    iget-object v2, v10, Llq0;->d:Lpd;

    .line 228
    .line 229
    iget-object v3, v2, Lpd;->c:Ljava/lang/Object;

    .line 230
    .line 231
    check-cast v3, Lw3;

    .line 232
    .line 233
    if-nez v3, :cond_d

    .line 234
    .line 235
    goto :goto_a

    .line 236
    :cond_d
    iget-object v3, v10, Llq0;->a:Lv6;

    .line 237
    .line 238
    monitor-enter v3

    .line 239
    :try_start_2
    iget-object v8, v3, Lv6;->l:Ljava/lang/Object;

    .line 240
    .line 241
    check-cast v8, Lun;

    .line 242
    .line 243
    iget-object v8, v8, Lun;->c:Llm;

    .line 244
    .line 245
    invoke-virtual {v8, v2}, Llm;->b(Lpd;)V

    .line 246
    .line 247
    .line 248
    move-object v8, v2

    .line 249
    :cond_e
    :goto_9
    if-eqz v8, :cond_10

    .line 250
    .line 251
    iget-object v9, v8, Lpd;->c:Ljava/lang/Object;

    .line 252
    .line 253
    check-cast v9, Lw3;

    .line 254
    .line 255
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 256
    .line 257
    .line 258
    invoke-virtual {v3, v9}, Lv6;->F(Lw3;)V

    .line 259
    .line 260
    .line 261
    iget-object v8, v8, Lpd;->d:Ljava/lang/Object;

    .line 262
    .line 263
    check-cast v8, Lpd;

    .line 264
    .line 265
    if-eqz v8, :cond_f

    .line 266
    .line 267
    iget-object v9, v8, Lpd;->c:Ljava/lang/Object;

    .line 268
    .line 269
    check-cast v9, Lw3;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 270
    .line 271
    if-nez v9, :cond_e

    .line 272
    .line 273
    :cond_f
    move-object v8, v13

    .line 274
    goto :goto_9

    .line 275
    :catchall_1
    move-exception v0

    .line 276
    goto :goto_c

    .line 277
    :cond_10
    monitor-exit v3

    .line 278
    iput-object v13, v2, Lpd;->c:Ljava/lang/Object;

    .line 279
    .line 280
    iput-object v13, v2, Lpd;->d:Ljava/lang/Object;

    .line 281
    .line 282
    :goto_a
    new-instance v2, Lpd;

    .line 283
    .line 284
    iget-wide v8, v10, Llq0;->g:J

    .line 285
    .line 286
    invoke-direct {v2, v8, v9, v11}, Lpd;-><init>(JI)V

    .line 287
    .line 288
    .line 289
    iput-object v2, v10, Llq0;->d:Lpd;

    .line 290
    .line 291
    iput-object v2, v10, Llq0;->e:Lpd;

    .line 292
    .line 293
    iput-object v2, v10, Llq0;->f:Lpd;

    .line 294
    .line 295
    :cond_11
    :goto_b
    add-int/lit8 v7, v7, 0x1

    .line 296
    .line 297
    const/4 v3, 0x1

    .line 298
    goto/16 :goto_2

    .line 299
    .line 300
    :goto_c
    :try_start_3
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 301
    throw v0

    .line 302
    :cond_12
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 303
    .line 304
    .line 305
    move-result v2

    .line 306
    if-eqz v2, :cond_13

    .line 307
    .line 308
    iget-wide v1, v0, Lk20;->X:J

    .line 309
    .line 310
    iget-wide v7, v6, Lng;->g:J

    .line 311
    .line 312
    invoke-static {v1, v2, v7, v8}, Ljava/lang/Math;->max(JJ)J

    .line 313
    .line 314
    .line 315
    move-result-wide v1

    .line 316
    iput-wide v1, v0, Lk20;->Y:J

    .line 317
    .line 318
    :goto_d
    const/4 v1, 0x0

    .line 319
    goto :goto_e

    .line 320
    :cond_13
    invoke-static {v1}, Lf22;->b(Ljava/lang/Iterable;)Ljava/lang/Object;

    .line 321
    .line 322
    .line 323
    move-result-object v1

    .line 324
    check-cast v1, Li10;

    .line 325
    .line 326
    const/4 v15, 0x1

    .line 327
    iput-boolean v15, v1, Li10;->J:Z

    .line 328
    .line 329
    goto :goto_d

    .line 330
    :goto_e
    iput-boolean v1, v0, Lk20;->b0:Z

    .line 331
    .line 332
    iget-object v1, v0, Lk20;->s:Ljq;

    .line 333
    .line 334
    iget v9, v0, Lk20;->I:I

    .line 335
    .line 336
    iget-wide v2, v6, Lng;->g:J

    .line 337
    .line 338
    new-instance v7, Lbd0;

    .line 339
    .line 340
    invoke-static {v2, v3}, Lb11;->T(J)J

    .line 341
    .line 342
    .line 343
    move-result-wide v13

    .line 344
    invoke-static {v4, v5}, Lb11;->T(J)J

    .line 345
    .line 346
    .line 347
    move-result-wide v15

    .line 348
    const/4 v8, 0x1

    .line 349
    const/4 v10, 0x0

    .line 350
    const/4 v11, 0x3

    .line 351
    const/4 v12, 0x0

    .line 352
    invoke-direct/range {v7 .. v16}, Lbd0;-><init>(IILlw;ILjava/lang/Object;JJ)V

    .line 353
    .line 354
    .line 355
    iget-object v0, v1, Ljq;->b:Lmd0;

    .line 356
    .line 357
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 358
    .line 359
    .line 360
    new-instance v2, Ljo;

    .line 361
    .line 362
    invoke-direct {v2, v1, v0, v7}, Ljo;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 363
    .line 364
    .line 365
    invoke-virtual {v1, v2}, Ljq;->a(Lkj;)V

    .line 366
    .line 367
    .line 368
    return-void

    .line 369
    :cond_14
    invoke-static {}, Lyf0;->d()V

    .line 370
    .line 371
    .line 372
    return-void
.end method

.method public final B()Li10;
    .locals 1

    .line 1
    iget-object p0, p0, Lk20;->v:Ljava/util/ArrayList;

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    invoke-static {v0, p0}, Lqt0;->h(ILjava/util/ArrayList;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    check-cast p0, Li10;

    .line 9
    .line 10
    return-object p0
.end method

.method public final D()Z
    .locals 4

    .line 1
    iget-wide v0, p0, Lk20;->Y:J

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

.method public final E()V
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-boolean v1, v0, Lk20;->P:Z

    .line 4
    .line 5
    if-nez v1, :cond_1a

    .line 6
    .line 7
    iget-object v1, v0, Lk20;->S:[I

    .line 8
    .line 9
    if-nez v1, :cond_1a

    .line 10
    .line 11
    iget-boolean v1, v0, Lk20;->K:Z

    .line 12
    .line 13
    if-nez v1, :cond_0

    .line 14
    .line 15
    goto/16 :goto_12

    .line 16
    .line 17
    :cond_0
    iget-object v1, v0, Lk20;->D:[Lj20;

    .line 18
    .line 19
    array-length v2, v1

    .line 20
    const/4 v3, 0x0

    .line 21
    move v4, v3

    .line 22
    :goto_0
    if-ge v4, v2, :cond_2

    .line 23
    .line 24
    aget-object v5, v1, v4

    .line 25
    .line 26
    invoke-virtual {v5}, Lj20;->l()Llw;

    .line 27
    .line 28
    .line 29
    move-result-object v5

    .line 30
    if-nez v5, :cond_1

    .line 31
    .line 32
    goto/16 :goto_12

    .line 33
    .line 34
    :cond_1
    add-int/lit8 v4, v4, 0x1

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_2
    iget-object v1, v0, Lk20;->Q:Lzy0;

    .line 38
    .line 39
    const/4 v2, 0x3

    .line 40
    const/4 v4, -0x1

    .line 41
    if-eqz v1, :cond_a

    .line 42
    .line 43
    iget v1, v1, Lzy0;->a:I

    .line 44
    .line 45
    new-array v5, v1, [I

    .line 46
    .line 47
    iput-object v5, v0, Lk20;->S:[I

    .line 48
    .line 49
    invoke-static {v5, v4}, Ljava/util/Arrays;->fill([II)V

    .line 50
    .line 51
    .line 52
    move v4, v3

    .line 53
    :goto_1
    if-ge v4, v1, :cond_9

    .line 54
    .line 55
    move v5, v3

    .line 56
    :goto_2
    iget-object v6, v0, Lk20;->D:[Lj20;

    .line 57
    .line 58
    array-length v7, v6

    .line 59
    if-ge v5, v7, :cond_8

    .line 60
    .line 61
    aget-object v6, v6, v5

    .line 62
    .line 63
    invoke-virtual {v6}, Lj20;->l()Llw;

    .line 64
    .line 65
    .line 66
    move-result-object v6

    .line 67
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 68
    .line 69
    .line 70
    iget-object v7, v0, Lk20;->Q:Lzy0;

    .line 71
    .line 72
    invoke-virtual {v7, v4}, Lzy0;->a(I)Lyy0;

    .line 73
    .line 74
    .line 75
    move-result-object v7

    .line 76
    iget-object v7, v7, Lyy0;->d:[Llw;

    .line 77
    .line 78
    aget-object v7, v7, v3

    .line 79
    .line 80
    iget-object v8, v6, Llw;->o:Ljava/lang/String;

    .line 81
    .line 82
    iget-object v9, v7, Llw;->o:Ljava/lang/String;

    .line 83
    .line 84
    invoke-static {v8}, Lnf0;->g(Ljava/lang/String;)I

    .line 85
    .line 86
    .line 87
    move-result v10

    .line 88
    if-eq v10, v2, :cond_3

    .line 89
    .line 90
    invoke-static {v9}, Lnf0;->g(Ljava/lang/String;)I

    .line 91
    .line 92
    .line 93
    move-result v6

    .line 94
    if-ne v10, v6, :cond_7

    .line 95
    .line 96
    goto :goto_3

    .line 97
    :cond_3
    invoke-static {v8, v9}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 98
    .line 99
    .line 100
    move-result v9

    .line 101
    if-nez v9, :cond_4

    .line 102
    .line 103
    goto :goto_4

    .line 104
    :cond_4
    const-string v9, "application/cea-608"

    .line 105
    .line 106
    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 107
    .line 108
    .line 109
    move-result v9

    .line 110
    if-nez v9, :cond_5

    .line 111
    .line 112
    const-string v9, "application/cea-708"

    .line 113
    .line 114
    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 115
    .line 116
    .line 117
    move-result v8

    .line 118
    if-eqz v8, :cond_6

    .line 119
    .line 120
    :cond_5
    iget v6, v6, Llw;->O:I

    .line 121
    .line 122
    iget v7, v7, Llw;->O:I

    .line 123
    .line 124
    if-ne v6, v7, :cond_7

    .line 125
    .line 126
    :cond_6
    :goto_3
    iget-object v6, v0, Lk20;->S:[I

    .line 127
    .line 128
    aput v5, v6, v4

    .line 129
    .line 130
    goto :goto_5

    .line 131
    :cond_7
    :goto_4
    add-int/lit8 v5, v5, 0x1

    .line 132
    .line 133
    goto :goto_2

    .line 134
    :cond_8
    :goto_5
    add-int/lit8 v4, v4, 0x1

    .line 135
    .line 136
    goto :goto_1

    .line 137
    :cond_9
    iget-object v0, v0, Lk20;->A:Ljava/util/ArrayList;

    .line 138
    .line 139
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 140
    .line 141
    .line 142
    move-result v1

    .line 143
    :goto_6
    if-ge v3, v1, :cond_1a

    .line 144
    .line 145
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 146
    .line 147
    .line 148
    move-result-object v2

    .line 149
    add-int/lit8 v3, v3, 0x1

    .line 150
    .line 151
    check-cast v2, Lg20;

    .line 152
    .line 153
    invoke-virtual {v2}, Lg20;->a()V

    .line 154
    .line 155
    .line 156
    goto :goto_6

    .line 157
    :cond_a
    iget-object v1, v0, Lk20;->D:[Lj20;

    .line 158
    .line 159
    array-length v1, v1

    .line 160
    const/4 v5, -0x2

    .line 161
    move v6, v3

    .line 162
    move v8, v4

    .line 163
    move v7, v5

    .line 164
    :goto_7
    const/4 v9, 0x1

    .line 165
    const/4 v10, 0x2

    .line 166
    if-ge v6, v1, :cond_10

    .line 167
    .line 168
    iget-object v11, v0, Lk20;->D:[Lj20;

    .line 169
    .line 170
    aget-object v11, v11, v6

    .line 171
    .line 172
    invoke-virtual {v11}, Lj20;->l()Llw;

    .line 173
    .line 174
    .line 175
    move-result-object v11

    .line 176
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 177
    .line 178
    .line 179
    iget-object v11, v11, Llw;->o:Ljava/lang/String;

    .line 180
    .line 181
    invoke-static {v11}, Lnf0;->l(Ljava/lang/String;)Z

    .line 182
    .line 183
    .line 184
    move-result v12

    .line 185
    if-eqz v12, :cond_b

    .line 186
    .line 187
    move v9, v10

    .line 188
    goto :goto_8

    .line 189
    :cond_b
    invoke-static {v11}, Lnf0;->h(Ljava/lang/String;)Z

    .line 190
    .line 191
    .line 192
    move-result v10

    .line 193
    if-eqz v10, :cond_c

    .line 194
    .line 195
    goto :goto_8

    .line 196
    :cond_c
    invoke-static {v11}, Lnf0;->k(Ljava/lang/String;)Z

    .line 197
    .line 198
    .line 199
    move-result v9

    .line 200
    if-eqz v9, :cond_d

    .line 201
    .line 202
    move v9, v2

    .line 203
    goto :goto_8

    .line 204
    :cond_d
    move v9, v5

    .line 205
    :goto_8
    invoke-static {v9}, Lk20;->C(I)I

    .line 206
    .line 207
    .line 208
    move-result v10

    .line 209
    invoke-static {v7}, Lk20;->C(I)I

    .line 210
    .line 211
    .line 212
    move-result v11

    .line 213
    if-le v10, v11, :cond_e

    .line 214
    .line 215
    move v8, v6

    .line 216
    move v7, v9

    .line 217
    goto :goto_9

    .line 218
    :cond_e
    if-ne v9, v7, :cond_f

    .line 219
    .line 220
    if-eq v8, v4, :cond_f

    .line 221
    .line 222
    move v8, v4

    .line 223
    :cond_f
    :goto_9
    add-int/lit8 v6, v6, 0x1

    .line 224
    .line 225
    goto :goto_7

    .line 226
    :cond_10
    iget-object v2, v0, Lk20;->l:Lg10;

    .line 227
    .line 228
    iget-object v2, v2, Lg10;->i:Lyy0;

    .line 229
    .line 230
    iget v5, v2, Lyy0;->a:I

    .line 231
    .line 232
    iput v4, v0, Lk20;->T:I

    .line 233
    .line 234
    new-array v4, v1, [I

    .line 235
    .line 236
    iput-object v4, v0, Lk20;->S:[I

    .line 237
    .line 238
    move v4, v3

    .line 239
    :goto_a
    if-ge v4, v1, :cond_11

    .line 240
    .line 241
    iget-object v6, v0, Lk20;->S:[I

    .line 242
    .line 243
    aput v4, v6, v4

    .line 244
    .line 245
    add-int/lit8 v4, v4, 0x1

    .line 246
    .line 247
    goto :goto_a

    .line 248
    :cond_11
    new-array v4, v1, [Lyy0;

    .line 249
    .line 250
    move v6, v3

    .line 251
    :goto_b
    if-ge v6, v1, :cond_18

    .line 252
    .line 253
    iget-object v11, v0, Lk20;->D:[Lj20;

    .line 254
    .line 255
    aget-object v11, v11, v6

    .line 256
    .line 257
    invoke-virtual {v11}, Lj20;->l()Llw;

    .line 258
    .line 259
    .line 260
    move-result-object v11

    .line 261
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 262
    .line 263
    .line 264
    iget-object v12, v0, Lk20;->n:Llw;

    .line 265
    .line 266
    iget-object v13, v0, Lk20;->c:Ljava/lang/String;

    .line 267
    .line 268
    if-ne v6, v8, :cond_15

    .line 269
    .line 270
    new-array v14, v5, [Llw;

    .line 271
    .line 272
    move v15, v3

    .line 273
    :goto_c
    if-ge v15, v5, :cond_14

    .line 274
    .line 275
    iget-object v3, v2, Lyy0;->d:[Llw;

    .line 276
    .line 277
    aget-object v3, v3, v15

    .line 278
    .line 279
    if-ne v7, v9, :cond_12

    .line 280
    .line 281
    if-eqz v12, :cond_12

    .line 282
    .line 283
    invoke-virtual {v3, v12}, Llw;->d(Llw;)Llw;

    .line 284
    .line 285
    .line 286
    move-result-object v3

    .line 287
    :cond_12
    if-ne v5, v9, :cond_13

    .line 288
    .line 289
    invoke-virtual {v11, v3}, Llw;->d(Llw;)Llw;

    .line 290
    .line 291
    .line 292
    move-result-object v3

    .line 293
    goto :goto_d

    .line 294
    :cond_13
    invoke-static {v3, v11, v9}, Lk20;->z(Llw;Llw;Z)Llw;

    .line 295
    .line 296
    .line 297
    move-result-object v3

    .line 298
    :goto_d
    aput-object v3, v14, v15

    .line 299
    .line 300
    add-int/lit8 v15, v15, 0x1

    .line 301
    .line 302
    const/4 v3, 0x0

    .line 303
    goto :goto_c

    .line 304
    :cond_14
    new-instance v3, Lyy0;

    .line 305
    .line 306
    invoke-direct {v3, v13, v14}, Lyy0;-><init>(Ljava/lang/String;[Llw;)V

    .line 307
    .line 308
    .line 309
    aput-object v3, v4, v6

    .line 310
    .line 311
    iput v6, v0, Lk20;->T:I

    .line 312
    .line 313
    const/4 v14, 0x0

    .line 314
    goto :goto_10

    .line 315
    :cond_15
    if-ne v7, v10, :cond_16

    .line 316
    .line 317
    iget-object v3, v11, Llw;->o:Ljava/lang/String;

    .line 318
    .line 319
    invoke-static {v3}, Lnf0;->h(Ljava/lang/String;)Z

    .line 320
    .line 321
    .line 322
    move-result v3

    .line 323
    if-eqz v3, :cond_16

    .line 324
    .line 325
    goto :goto_e

    .line 326
    :cond_16
    const/4 v12, 0x0

    .line 327
    :goto_e
    new-instance v3, Ljava/lang/StringBuilder;

    .line 328
    .line 329
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 330
    .line 331
    .line 332
    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 333
    .line 334
    .line 335
    const-string v14, ":muxed:"

    .line 336
    .line 337
    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 338
    .line 339
    .line 340
    if-ge v6, v8, :cond_17

    .line 341
    .line 342
    move v14, v6

    .line 343
    goto :goto_f

    .line 344
    :cond_17
    add-int/lit8 v14, v6, -0x1

    .line 345
    .line 346
    :goto_f
    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 347
    .line 348
    .line 349
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 350
    .line 351
    .line 352
    move-result-object v3

    .line 353
    const/4 v14, 0x0

    .line 354
    invoke-static {v12, v11, v14}, Lk20;->z(Llw;Llw;Z)Llw;

    .line 355
    .line 356
    .line 357
    move-result-object v11

    .line 358
    invoke-virtual {v11}, Llw;->a()Lkw;

    .line 359
    .line 360
    .line 361
    move-result-object v11

    .line 362
    iput-object v13, v11, Lkw;->l:Ljava/lang/String;

    .line 363
    .line 364
    new-instance v12, Llw;

    .line 365
    .line 366
    invoke-direct {v12, v11}, Llw;-><init>(Lkw;)V

    .line 367
    .line 368
    .line 369
    new-instance v11, Lyy0;

    .line 370
    .line 371
    filled-new-array {v12}, [Llw;

    .line 372
    .line 373
    .line 374
    move-result-object v12

    .line 375
    invoke-direct {v11, v3, v12}, Lyy0;-><init>(Ljava/lang/String;[Llw;)V

    .line 376
    .line 377
    .line 378
    aput-object v11, v4, v6

    .line 379
    .line 380
    :goto_10
    add-int/lit8 v6, v6, 0x1

    .line 381
    .line 382
    move v3, v14

    .line 383
    goto/16 :goto_b

    .line 384
    .line 385
    :cond_18
    move v14, v3

    .line 386
    invoke-virtual {v0, v4}, Lk20;->y([Lyy0;)Lzy0;

    .line 387
    .line 388
    .line 389
    move-result-object v1

    .line 390
    iput-object v1, v0, Lk20;->Q:Lzy0;

    .line 391
    .line 392
    iget-object v1, v0, Lk20;->R:Ljava/util/Set;

    .line 393
    .line 394
    if-nez v1, :cond_19

    .line 395
    .line 396
    move v3, v9

    .line 397
    goto :goto_11

    .line 398
    :cond_19
    move v3, v14

    .line 399
    :goto_11
    invoke-static {v3}, Lza2;->p(Z)V

    .line 400
    .line 401
    .line 402
    sget-object v1, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    .line 403
    .line 404
    iput-object v1, v0, Lk20;->R:Ljava/util/Set;

    .line 405
    .line 406
    iput-boolean v9, v0, Lk20;->L:Z

    .line 407
    .line 408
    iget-object v0, v0, Lk20;->k:Lup0;

    .line 409
    .line 410
    invoke-virtual {v0}, Lup0;->F()V

    .line 411
    .line 412
    .line 413
    :cond_1a
    :goto_12
    return-void
.end method

.method public final F()V
    .locals 2

    .line 1
    iget-object v0, p0, Lk20;->r:Lv6;

    .line 2
    .line 3
    invoke-virtual {v0}, Lv6;->w()V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lk20;->l:Lg10;

    .line 7
    .line 8
    iget-object v0, p0, Lg10;->o:Lcd;

    .line 9
    .line 10
    if-nez v0, :cond_1

    .line 11
    .line 12
    iget-object v0, p0, Lg10;->p:Landroid/net/Uri;

    .line 13
    .line 14
    if-eqz v0, :cond_0

    .line 15
    .line 16
    iget-object v1, p0, Lg10;->q:Landroid/net/Uri;

    .line 17
    .line 18
    invoke-virtual {v0, v1}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    if-eqz v0, :cond_0

    .line 23
    .line 24
    iget-object v0, p0, Lg10;->g:Lon;

    .line 25
    .line 26
    iget-object p0, p0, Lg10;->p:Landroid/net/Uri;

    .line 27
    .line 28
    invoke-virtual {v0, p0}, Lon;->k(Landroid/net/Uri;)V

    .line 29
    .line 30
    .line 31
    :cond_0
    return-void

    .line 32
    :cond_1
    throw v0
.end method

.method public final varargs G([Lyy0;[I)V
    .locals 5

    .line 1
    invoke-virtual {p0, p1}, Lk20;->y([Lyy0;)Lzy0;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    iput-object p1, p0, Lk20;->Q:Lzy0;

    .line 6
    .line 7
    new-instance p1, Ljava/util/HashSet;

    .line 8
    .line 9
    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    .line 10
    .line 11
    .line 12
    iput-object p1, p0, Lk20;->R:Ljava/util/Set;

    .line 13
    .line 14
    array-length p1, p2

    .line 15
    const/4 v0, 0x0

    .line 16
    move v1, v0

    .line 17
    :goto_0
    if-ge v1, p1, :cond_0

    .line 18
    .line 19
    aget v2, p2, v1

    .line 20
    .line 21
    iget-object v3, p0, Lk20;->R:Ljava/util/Set;

    .line 22
    .line 23
    iget-object v4, p0, Lk20;->Q:Lzy0;

    .line 24
    .line 25
    invoke-virtual {v4, v2}, Lzy0;->a(I)Lyy0;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    invoke-interface {v3, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    add-int/lit8 v1, v1, 0x1

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_0
    iput v0, p0, Lk20;->T:I

    .line 36
    .line 37
    new-instance p1, Lx2;

    .line 38
    .line 39
    const/16 p2, 0x17

    .line 40
    .line 41
    iget-object v0, p0, Lk20;->k:Lup0;

    .line 42
    .line 43
    invoke-direct {p1, v0, p2}, Lx2;-><init>(Ljava/lang/Object;I)V

    .line 44
    .line 45
    .line 46
    iget-object p2, p0, Lk20;->z:Landroid/os/Handler;

    .line 47
    .line 48
    invoke-virtual {p2, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 49
    .line 50
    .line 51
    const/4 p1, 0x1

    .line 52
    iput-boolean p1, p0, Lk20;->L:Z

    .line 53
    .line 54
    return-void
.end method

.method public final H()V
    .locals 6

    .line 1
    iget-object v0, p0, Lk20;->D:[Lj20;

    .line 2
    .line 3
    array-length v1, v0

    .line 4
    const/4 v2, 0x0

    .line 5
    move v3, v2

    .line 6
    :goto_0
    if-ge v3, v1, :cond_0

    .line 7
    .line 8
    aget-object v4, v0, v3

    .line 9
    .line 10
    iget-boolean v5, p0, Lk20;->Z:Z

    .line 11
    .line 12
    invoke-virtual {v4, v5}, Lj20;->p(Z)V

    .line 13
    .line 14
    .line 15
    add-int/lit8 v3, v3, 0x1

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_0
    iput-boolean v2, p0, Lk20;->Z:Z

    .line 19
    .line 20
    return-void
.end method

.method public final I(JZ)Z
    .locals 12

    .line 1
    iput-wide p1, p0, Lk20;->X:J

    .line 2
    .line 3
    invoke-virtual {p0}, Lk20;->D()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x1

    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    iput-wide p1, p0, Lk20;->Y:J

    .line 11
    .line 12
    return v1

    .line 13
    :cond_0
    iget-object v0, p0, Lk20;->l:Lg10;

    .line 14
    .line 15
    iget-boolean v0, v0, Lg10;->r:Z

    .line 16
    .line 17
    const/4 v2, 0x0

    .line 18
    const/4 v3, 0x0

    .line 19
    if-eqz v0, :cond_2

    .line 20
    .line 21
    move v0, v3

    .line 22
    :goto_0
    iget-object v4, p0, Lk20;->v:Ljava/util/ArrayList;

    .line 23
    .line 24
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 25
    .line 26
    .line 27
    move-result v4

    .line 28
    if-ge v0, v4, :cond_2

    .line 29
    .line 30
    iget-object v4, p0, Lk20;->v:Ljava/util/ArrayList;

    .line 31
    .line 32
    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v4

    .line 36
    check-cast v4, Li10;

    .line 37
    .line 38
    iget-wide v5, v4, Lng;->g:J

    .line 39
    .line 40
    cmp-long v5, v5, p1

    .line 41
    .line 42
    if-nez v5, :cond_1

    .line 43
    .line 44
    goto :goto_1

    .line 45
    :cond_1
    add-int/lit8 v0, v0, 0x1

    .line 46
    .line 47
    goto :goto_0

    .line 48
    :cond_2
    move-object v4, v2

    .line 49
    :goto_1
    iget-boolean v0, p0, Lk20;->K:Z

    .line 50
    .line 51
    if-eqz v0, :cond_d

    .line 52
    .line 53
    if-nez p3, :cond_d

    .line 54
    .line 55
    iget-object p3, p0, Lk20;->v:Ljava/util/ArrayList;

    .line 56
    .line 57
    invoke-virtual {p3}, Ljava/util/ArrayList;->isEmpty()Z

    .line 58
    .line 59
    .line 60
    move-result p3

    .line 61
    if-nez p3, :cond_d

    .line 62
    .line 63
    iget-object p3, p0, Lk20;->D:[Lj20;

    .line 64
    .line 65
    array-length p3, p3

    .line 66
    move v0, v3

    .line 67
    :goto_2
    if-ge v0, p3, :cond_c

    .line 68
    .line 69
    iget-object v5, p0, Lk20;->D:[Lj20;

    .line 70
    .line 71
    aget-object v5, v5, v0

    .line 72
    .line 73
    const-wide/high16 v6, -0x8000000000000000L

    .line 74
    .line 75
    if-eqz v4, :cond_7

    .line 76
    .line 77
    invoke-virtual {v4, v0}, Li10;->e(I)I

    .line 78
    .line 79
    .line 80
    move-result v8

    .line 81
    monitor-enter v5

    .line 82
    :try_start_0
    monitor-enter v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 83
    :try_start_1
    iput v3, v5, Lj20;->s:I

    .line 84
    .line 85
    iget-object v9, v5, Lj20;->a:Llq0;

    .line 86
    .line 87
    iget-object v10, v9, Llq0;->d:Lpd;

    .line 88
    .line 89
    iput-object v10, v9, Llq0;->e:Lpd;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 90
    .line 91
    :try_start_2
    monitor-exit v5

    .line 92
    iget v9, v5, Lj20;->q:I

    .line 93
    .line 94
    if-lt v8, v9, :cond_6

    .line 95
    .line 96
    iget v10, v5, Lj20;->p:I

    .line 97
    .line 98
    add-int/2addr v10, v9

    .line 99
    if-le v8, v10, :cond_3

    .line 100
    .line 101
    goto :goto_4

    .line 102
    :cond_3
    iget v10, v5, Lj20;->x:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 103
    .line 104
    const/4 v11, -0x1

    .line 105
    if-eq v10, v11, :cond_4

    .line 106
    .line 107
    if-lt v8, v10, :cond_4

    .line 108
    .line 109
    monitor-exit v5

    .line 110
    :goto_3
    move v5, v3

    .line 111
    goto :goto_8

    .line 112
    :cond_4
    :try_start_3
    iget v10, v5, Lj20;->y:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 113
    .line 114
    if-eq v10, v11, :cond_5

    .line 115
    .line 116
    if-lt v8, v10, :cond_5

    .line 117
    .line 118
    monitor-exit v5

    .line 119
    goto :goto_3

    .line 120
    :cond_5
    :try_start_4
    iput-wide v6, v5, Lj20;->t:J

    .line 121
    .line 122
    sub-int/2addr v8, v9

    .line 123
    iput v8, v5, Lj20;->s:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 124
    .line 125
    monitor-exit v5

    .line 126
    move v5, v1

    .line 127
    goto :goto_8

    .line 128
    :catchall_0
    move-exception p0

    .line 129
    goto :goto_5

    .line 130
    :cond_6
    :goto_4
    monitor-exit v5

    .line 131
    goto :goto_3

    .line 132
    :catchall_1
    move-exception p0

    .line 133
    :try_start_5
    monitor-exit v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 134
    :try_start_6
    throw p0

    .line 135
    :goto_5
    monitor-exit v5
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 136
    throw p0

    .line 137
    :cond_7
    invoke-virtual {p0}, Lk20;->h()J

    .line 138
    .line 139
    .line 140
    move-result-wide v8

    .line 141
    cmp-long v6, v8, v6

    .line 142
    .line 143
    if-eqz v6, :cond_9

    .line 144
    .line 145
    cmp-long v6, p1, v8

    .line 146
    .line 147
    if-gez v6, :cond_8

    .line 148
    .line 149
    goto :goto_6

    .line 150
    :cond_8
    move v6, v3

    .line 151
    goto :goto_7

    .line 152
    :cond_9
    :goto_6
    move v6, v1

    .line 153
    :goto_7
    invoke-virtual {v5, p1, p2, v6}, Lj20;->q(JZ)Z

    .line 154
    .line 155
    .line 156
    move-result v5

    .line 157
    :goto_8
    if-nez v5, :cond_b

    .line 158
    .line 159
    iget-object v5, p0, Lk20;->W:[Z

    .line 160
    .line 161
    aget-boolean v5, v5, v0

    .line 162
    .line 163
    if-nez v5, :cond_a

    .line 164
    .line 165
    iget-boolean v5, p0, Lk20;->U:Z

    .line 166
    .line 167
    if-nez v5, :cond_b

    .line 168
    .line 169
    :cond_a
    move p3, v3

    .line 170
    goto :goto_9

    .line 171
    :cond_b
    add-int/lit8 v0, v0, 0x1

    .line 172
    .line 173
    goto :goto_2

    .line 174
    :cond_c
    move p3, v1

    .line 175
    :goto_9
    if-eqz p3, :cond_d

    .line 176
    .line 177
    return v3

    .line 178
    :cond_d
    iput-wide p1, p0, Lk20;->Y:J

    .line 179
    .line 180
    iput-boolean v3, p0, Lk20;->b0:Z

    .line 181
    .line 182
    iget-object p1, p0, Lk20;->v:Ljava/util/ArrayList;

    .line 183
    .line 184
    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 185
    .line 186
    .line 187
    iget-object p1, p0, Lk20;->r:Lv6;

    .line 188
    .line 189
    invoke-virtual {p1}, Lv6;->v()Z

    .line 190
    .line 191
    .line 192
    move-result p1

    .line 193
    if-eqz p1, :cond_f

    .line 194
    .line 195
    iget-boolean p1, p0, Lk20;->K:Z

    .line 196
    .line 197
    if-eqz p1, :cond_e

    .line 198
    .line 199
    iget-object p1, p0, Lk20;->D:[Lj20;

    .line 200
    .line 201
    array-length p2, p1

    .line 202
    move p3, v3

    .line 203
    :goto_a
    if-ge p3, p2, :cond_e

    .line 204
    .line 205
    aget-object v0, p1, p3

    .line 206
    .line 207
    invoke-virtual {v0}, Lj20;->f()V

    .line 208
    .line 209
    .line 210
    add-int/lit8 p3, p3, 0x1

    .line 211
    .line 212
    goto :goto_a

    .line 213
    :cond_e
    iget-object p0, p0, Lk20;->r:Lv6;

    .line 214
    .line 215
    iget-object p0, p0, Lv6;->k:Ljava/lang/Object;

    .line 216
    .line 217
    check-cast p0, Lp80;

    .line 218
    .line 219
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 220
    .line 221
    .line 222
    invoke-virtual {p0, v3}, Lp80;->a(Z)V

    .line 223
    .line 224
    .line 225
    return v1

    .line 226
    :cond_f
    iget-object p1, p0, Lk20;->r:Lv6;

    .line 227
    .line 228
    iput-object v2, p1, Lv6;->l:Ljava/lang/Object;

    .line 229
    .line 230
    invoke-virtual {p0}, Lk20;->H()V

    .line 231
    .line 232
    .line 233
    return v1
.end method

.method public final a()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lk20;->r:Lv6;

    .line 2
    .line 3
    invoke-virtual {p0}, Lv6;->v()Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final b()V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lk20;->d0:Z

    .line 3
    .line 4
    iget-object v0, p0, Lk20;->z:Landroid/os/Handler;

    .line 5
    .line 6
    iget-object p0, p0, Lk20;->y:Lh20;

    .line 7
    .line 8
    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final c()V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lk20;->L:Z

    .line 2
    .line 3
    invoke-static {v0}, Lza2;->p(Z)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lk20;->Q:Lzy0;

    .line 7
    .line 8
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    .line 10
    .line 11
    iget-object p0, p0, Lk20;->R:Ljava/util/Set;

    .line 12
    .line 13
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public final e(I)Z
    .locals 4

    .line 1
    move v0, p1

    .line 2
    :goto_0
    iget-object v1, p0, Lk20;->v:Ljava/util/ArrayList;

    .line 3
    .line 4
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 5
    .line 6
    .line 7
    move-result v2

    .line 8
    const/4 v3, 0x0

    .line 9
    if-ge v0, v2, :cond_1

    .line 10
    .line 11
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    check-cast v1, Li10;

    .line 16
    .line 17
    iget-boolean v1, v1, Li10;->L:Z

    .line 18
    .line 19
    if-eqz v1, :cond_0

    .line 20
    .line 21
    return v3

    .line 22
    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_1
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    check-cast p1, Li10;

    .line 30
    .line 31
    move v0, v3

    .line 32
    :goto_1
    iget-object v1, p0, Lk20;->D:[Lj20;

    .line 33
    .line 34
    array-length v1, v1

    .line 35
    if-ge v0, v1, :cond_3

    .line 36
    .line 37
    invoke-virtual {p1, v0}, Li10;->e(I)I

    .line 38
    .line 39
    .line 40
    move-result v1

    .line 41
    iget-object v2, p0, Lk20;->D:[Lj20;

    .line 42
    .line 43
    aget-object v2, v2, v0

    .line 44
    .line 45
    invoke-virtual {v2}, Lj20;->j()I

    .line 46
    .line 47
    .line 48
    move-result v2

    .line 49
    if-le v2, v1, :cond_2

    .line 50
    .line 51
    return v3

    .line 52
    :cond_2
    add-int/lit8 v0, v0, 0x1

    .line 53
    .line 54
    goto :goto_1

    .line 55
    :cond_3
    const/4 p0, 0x1

    .line 56
    return p0
.end method

.method public final f(Lq80;JJZ)V
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    check-cast v1, Lng;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    iput-object v2, v0, Lk20;->C:Lng;

    .line 9
    .line 10
    new-instance v3, Lm80;

    .line 11
    .line 12
    iget-wide v4, v1, Lng;->a:J

    .line 13
    .line 14
    iget-object v6, v1, Lng;->b:Lam;

    .line 15
    .line 16
    move-wide/from16 v7, p2

    .line 17
    .line 18
    invoke-direct/range {v3 .. v8}, Lm80;-><init>(JLam;J)V

    .line 19
    .line 20
    .line 21
    iget-object v2, v1, Lng;->i:Liu0;

    .line 22
    .line 23
    iget-object v4, v2, Liu0;->c:Landroid/net/Uri;

    .line 24
    .line 25
    iput-object v4, v3, Lm80;->d:Landroid/net/Uri;

    .line 26
    .line 27
    iget-object v4, v2, Liu0;->d:Ljava/util/Map;

    .line 28
    .line 29
    iput-object v4, v3, Lm80;->e:Ljava/util/Map;

    .line 30
    .line 31
    move-wide/from16 v4, p4

    .line 32
    .line 33
    iput-wide v4, v3, Lm80;->f:J

    .line 34
    .line 35
    iget-wide v4, v2, Liu0;->b:J

    .line 36
    .line 37
    iput-wide v4, v3, Lm80;->g:J

    .line 38
    .line 39
    new-instance v2, Ln80;

    .line 40
    .line 41
    invoke-direct {v2, v3}, Ln80;-><init>(Lm80;)V

    .line 42
    .line 43
    .line 44
    iget-object v3, v0, Lk20;->q:Ltm2;

    .line 45
    .line 46
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 47
    .line 48
    .line 49
    iget v5, v1, Lng;->c:I

    .line 50
    .line 51
    iget-object v7, v1, Lng;->d:Llw;

    .line 52
    .line 53
    iget v8, v1, Lng;->e:I

    .line 54
    .line 55
    iget-object v9, v1, Lng;->f:Ljava/lang/Object;

    .line 56
    .line 57
    iget-wide v3, v1, Lng;->g:J

    .line 58
    .line 59
    iget-wide v10, v1, Lng;->h:J

    .line 60
    .line 61
    move-wide v12, v3

    .line 62
    new-instance v4, Lbd0;

    .line 63
    .line 64
    invoke-static {v12, v13}, Lb11;->T(J)J

    .line 65
    .line 66
    .line 67
    move-result-wide v12

    .line 68
    invoke-static {v10, v11}, Lb11;->T(J)J

    .line 69
    .line 70
    .line 71
    move-result-wide v10

    .line 72
    iget v6, v0, Lk20;->j:I

    .line 73
    .line 74
    move-wide v14, v12

    .line 75
    move-wide v12, v10

    .line 76
    move-wide v10, v14

    .line 77
    invoke-direct/range {v4 .. v13}, Lbd0;-><init>(IILlw;ILjava/lang/Object;JJ)V

    .line 78
    .line 79
    .line 80
    new-instance v1, Lod0;

    .line 81
    .line 82
    const/4 v3, 0x1

    .line 83
    iget-object v5, v0, Lk20;->s:Ljq;

    .line 84
    .line 85
    invoke-direct {v1, v5, v2, v4, v3}, Lod0;-><init>(Ljq;Ln80;Lbd0;I)V

    .line 86
    .line 87
    .line 88
    invoke-virtual {v5, v1}, Ljq;->a(Lkj;)V

    .line 89
    .line 90
    .line 91
    if-nez p6, :cond_2

    .line 92
    .line 93
    invoke-virtual {v0}, Lk20;->D()Z

    .line 94
    .line 95
    .line 96
    move-result v1

    .line 97
    if-nez v1, :cond_0

    .line 98
    .line 99
    iget v1, v0, Lk20;->M:I

    .line 100
    .line 101
    if-nez v1, :cond_1

    .line 102
    .line 103
    :cond_0
    invoke-virtual {v0}, Lk20;->H()V

    .line 104
    .line 105
    .line 106
    :cond_1
    iget v1, v0, Lk20;->M:I

    .line 107
    .line 108
    if-lez v1, :cond_2

    .line 109
    .line 110
    iget-object v1, v0, Lk20;->k:Lup0;

    .line 111
    .line 112
    invoke-virtual {v1, v0}, Lup0;->c(Les0;)V

    .line 113
    .line 114
    .line 115
    :cond_2
    return-void
.end method

.method public final g(Lq80;JJI)V
    .locals 14

    .line 1
    move/from16 v0, p6

    .line 2
    .line 3
    move-object v1, p1

    .line 4
    check-cast v1, Lng;

    .line 5
    .line 6
    new-instance v2, Lm80;

    .line 7
    .line 8
    iget-wide v3, v1, Lng;->a:J

    .line 9
    .line 10
    iget-object v5, v1, Lng;->b:Lam;

    .line 11
    .line 12
    move-wide/from16 v6, p2

    .line 13
    .line 14
    invoke-direct/range {v2 .. v7}, Lm80;-><init>(JLam;J)V

    .line 15
    .line 16
    .line 17
    if-eqz v0, :cond_0

    .line 18
    .line 19
    iget-object v3, v1, Lng;->i:Liu0;

    .line 20
    .line 21
    iget-object v4, v3, Liu0;->c:Landroid/net/Uri;

    .line 22
    .line 23
    iput-object v4, v2, Lm80;->d:Landroid/net/Uri;

    .line 24
    .line 25
    iget-object v4, v3, Liu0;->d:Ljava/util/Map;

    .line 26
    .line 27
    iput-object v4, v2, Lm80;->e:Ljava/util/Map;

    .line 28
    .line 29
    move-wide/from16 v4, p4

    .line 30
    .line 31
    iput-wide v4, v2, Lm80;->f:J

    .line 32
    .line 33
    iget-wide v3, v3, Liu0;->b:J

    .line 34
    .line 35
    iput-wide v3, v2, Lm80;->g:J

    .line 36
    .line 37
    :cond_0
    new-instance v3, Ln80;

    .line 38
    .line 39
    invoke-direct {v3, v2}, Ln80;-><init>(Lm80;)V

    .line 40
    .line 41
    .line 42
    iget v5, v1, Lng;->c:I

    .line 43
    .line 44
    iget-object v7, v1, Lng;->d:Llw;

    .line 45
    .line 46
    iget v8, v1, Lng;->e:I

    .line 47
    .line 48
    iget-object v9, v1, Lng;->f:Ljava/lang/Object;

    .line 49
    .line 50
    iget-wide v10, v1, Lng;->g:J

    .line 51
    .line 52
    iget-wide v1, v1, Lng;->h:J

    .line 53
    .line 54
    new-instance v4, Lbd0;

    .line 55
    .line 56
    invoke-static {v10, v11}, Lb11;->T(J)J

    .line 57
    .line 58
    .line 59
    move-result-wide v10

    .line 60
    invoke-static {v1, v2}, Lb11;->T(J)J

    .line 61
    .line 62
    .line 63
    move-result-wide v12

    .line 64
    iget v6, p0, Lk20;->j:I

    .line 65
    .line 66
    invoke-direct/range {v4 .. v13}, Lbd0;-><init>(IILlw;ILjava/lang/Object;JJ)V

    .line 67
    .line 68
    .line 69
    new-instance v1, Lnd0;

    .line 70
    .line 71
    iget-object p0, p0, Lk20;->s:Ljq;

    .line 72
    .line 73
    invoke-direct {v1, p0, v3, v4, v0}, Lnd0;-><init>(Ljq;Ln80;Lbd0;I)V

    .line 74
    .line 75
    .line 76
    invoke-virtual {p0, v1}, Ljq;->a(Lkj;)V

    .line 77
    .line 78
    .line 79
    return-void
.end method

.method public final h()J
    .locals 2

    .line 1
    invoke-virtual {p0}, Lk20;->D()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    iget-wide v0, p0, Lk20;->Y:J

    .line 8
    .line 9
    return-wide v0

    .line 10
    :cond_0
    iget-boolean v0, p0, Lk20;->b0:Z

    .line 11
    .line 12
    if-eqz v0, :cond_1

    .line 13
    .line 14
    const-wide/high16 v0, -0x8000000000000000L

    .line 15
    .line 16
    return-wide v0

    .line 17
    :cond_1
    invoke-virtual {p0}, Lk20;->B()Li10;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    iget-wide v0, p0, Lng;->h:J

    .line 22
    .line 23
    return-wide v0
.end method

.method public final n(II)Lbz0;
    .locals 10

    .line 1
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    sget-object v1, Lk20;->h0:Ljava/util/Set;

    .line 6
    .line 7
    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    const/4 v2, 0x0

    .line 12
    iget-object v3, p0, Lk20;->F:Ljava/util/HashSet;

    .line 13
    .line 14
    iget-object v4, p0, Lk20;->G:Landroid/util/SparseIntArray;

    .line 15
    .line 16
    const/4 v5, 0x0

    .line 17
    if-eqz v0, :cond_3

    .line 18
    .line 19
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    invoke-static {v0}, Lza2;->f(Z)V

    .line 28
    .line 29
    .line 30
    const/4 v0, -0x1

    .line 31
    invoke-virtual {v4, p2, v0}, Landroid/util/SparseIntArray;->get(II)I

    .line 32
    .line 33
    .line 34
    move-result v1

    .line 35
    if-ne v1, v0, :cond_0

    .line 36
    .line 37
    goto :goto_1

    .line 38
    :cond_0
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    invoke-virtual {v3, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 43
    .line 44
    .line 45
    move-result v0

    .line 46
    if-eqz v0, :cond_1

    .line 47
    .line 48
    iget-object v0, p0, Lk20;->E:[I

    .line 49
    .line 50
    aput p1, v0, v1

    .line 51
    .line 52
    :cond_1
    iget-object v0, p0, Lk20;->E:[I

    .line 53
    .line 54
    aget v0, v0, v1

    .line 55
    .line 56
    if-ne v0, p1, :cond_2

    .line 57
    .line 58
    iget-object v0, p0, Lk20;->D:[Lj20;

    .line 59
    .line 60
    aget-object v5, v0, v1

    .line 61
    .line 62
    goto :goto_1

    .line 63
    :cond_2
    invoke-static {p1, p2}, Lk20;->x(II)Lpp;

    .line 64
    .line 65
    .line 66
    move-result-object v5

    .line 67
    goto :goto_1

    .line 68
    :cond_3
    move v0, v2

    .line 69
    :goto_0
    iget-object v1, p0, Lk20;->D:[Lj20;

    .line 70
    .line 71
    array-length v6, v1

    .line 72
    if-ge v0, v6, :cond_5

    .line 73
    .line 74
    iget-object v6, p0, Lk20;->E:[I

    .line 75
    .line 76
    aget v6, v6, v0

    .line 77
    .line 78
    if-ne v6, p1, :cond_4

    .line 79
    .line 80
    aget-object v5, v1, v0

    .line 81
    .line 82
    goto :goto_1

    .line 83
    :cond_4
    add-int/lit8 v0, v0, 0x1

    .line 84
    .line 85
    goto :goto_0

    .line 86
    :cond_5
    :goto_1
    if-nez v5, :cond_d

    .line 87
    .line 88
    iget-boolean v0, p0, Lk20;->d0:Z

    .line 89
    .line 90
    if-eqz v0, :cond_6

    .line 91
    .line 92
    invoke-static {p1, p2}, Lk20;->x(II)Lpp;

    .line 93
    .line 94
    .line 95
    move-result-object p0

    .line 96
    return-object p0

    .line 97
    :cond_6
    iget-object v0, p0, Lk20;->D:[Lj20;

    .line 98
    .line 99
    array-length v0, v0

    .line 100
    const/4 v1, 0x1

    .line 101
    if-eq p2, v1, :cond_7

    .line 102
    .line 103
    const/4 v5, 0x2

    .line 104
    if-ne p2, v5, :cond_8

    .line 105
    .line 106
    :cond_7
    move v2, v1

    .line 107
    :cond_8
    new-instance v5, Lj20;

    .line 108
    .line 109
    iget-object v6, p0, Lk20;->p:Ljq;

    .line 110
    .line 111
    iget-object v7, p0, Lk20;->B:Ljava/util/Map;

    .line 112
    .line 113
    iget-object v8, p0, Lk20;->m:Lv6;

    .line 114
    .line 115
    iget-object v9, p0, Lk20;->o:Luf0;

    .line 116
    .line 117
    invoke-direct {v5, v8, v9, v6, v7}, Lj20;-><init>(Lv6;Luf0;Ljq;Ljava/util/Map;)V

    .line 118
    .line 119
    .line 120
    iget-wide v6, p0, Lk20;->X:J

    .line 121
    .line 122
    iput-wide v6, v5, Lj20;->t:J

    .line 123
    .line 124
    if-eqz v2, :cond_9

    .line 125
    .line 126
    iget-object v6, p0, Lk20;->f0:Lgq;

    .line 127
    .line 128
    iput-object v6, v5, Lj20;->L:Lgq;

    .line 129
    .line 130
    iput-boolean v1, v5, Lj20;->C:Z

    .line 131
    .line 132
    :cond_9
    iget-wide v6, p0, Lk20;->e0:J

    .line 133
    .line 134
    iget-wide v8, v5, Lj20;->I:J

    .line 135
    .line 136
    cmp-long v8, v8, v6

    .line 137
    .line 138
    if-eqz v8, :cond_a

    .line 139
    .line 140
    iput-wide v6, v5, Lj20;->I:J

    .line 141
    .line 142
    iput-boolean v1, v5, Lj20;->C:Z

    .line 143
    .line 144
    :cond_a
    iget-object v6, p0, Lk20;->g0:Li10;

    .line 145
    .line 146
    if-eqz v6, :cond_b

    .line 147
    .line 148
    iget v6, v6, Li10;->k:I

    .line 149
    .line 150
    int-to-long v6, v6

    .line 151
    iput-wide v6, v5, Lj20;->F:J

    .line 152
    .line 153
    :cond_b
    iput-object p0, v5, Lj20;->f:Lk20;

    .line 154
    .line 155
    iget-object v6, p0, Lk20;->E:[I

    .line 156
    .line 157
    add-int/lit8 v7, v0, 0x1

    .line 158
    .line 159
    invoke-static {v6, v7}, Ljava/util/Arrays;->copyOf([II)[I

    .line 160
    .line 161
    .line 162
    move-result-object v6

    .line 163
    iput-object v6, p0, Lk20;->E:[I

    .line 164
    .line 165
    aput p1, v6, v0

    .line 166
    .line 167
    iget-object p1, p0, Lk20;->D:[Lj20;

    .line 168
    .line 169
    sget-object v6, Lb11;->a:Ljava/lang/String;

    .line 170
    .line 171
    array-length v6, p1

    .line 172
    add-int/2addr v6, v1

    .line 173
    invoke-static {p1, v6}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 174
    .line 175
    .line 176
    move-result-object v1

    .line 177
    array-length p1, p1

    .line 178
    aput-object v5, v1, p1

    .line 179
    .line 180
    check-cast v1, [Lj20;

    .line 181
    .line 182
    iput-object v1, p0, Lk20;->D:[Lj20;

    .line 183
    .line 184
    iget-object p1, p0, Lk20;->W:[Z

    .line 185
    .line 186
    invoke-static {p1, v7}, Ljava/util/Arrays;->copyOf([ZI)[Z

    .line 187
    .line 188
    .line 189
    move-result-object p1

    .line 190
    iput-object p1, p0, Lk20;->W:[Z

    .line 191
    .line 192
    aput-boolean v2, p1, v0

    .line 193
    .line 194
    iget-boolean p1, p0, Lk20;->U:Z

    .line 195
    .line 196
    or-int/2addr p1, v2

    .line 197
    iput-boolean p1, p0, Lk20;->U:Z

    .line 198
    .line 199
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 200
    .line 201
    .line 202
    move-result-object p1

    .line 203
    invoke-virtual {v3, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 204
    .line 205
    .line 206
    invoke-virtual {v4, p2, v0}, Landroid/util/SparseIntArray;->append(II)V

    .line 207
    .line 208
    .line 209
    invoke-static {p2}, Lk20;->C(I)I

    .line 210
    .line 211
    .line 212
    move-result p1

    .line 213
    iget v1, p0, Lk20;->I:I

    .line 214
    .line 215
    invoke-static {v1}, Lk20;->C(I)I

    .line 216
    .line 217
    .line 218
    move-result v1

    .line 219
    if-le p1, v1, :cond_c

    .line 220
    .line 221
    iput v0, p0, Lk20;->J:I

    .line 222
    .line 223
    iput p2, p0, Lk20;->I:I

    .line 224
    .line 225
    :cond_c
    iget-object p1, p0, Lk20;->V:[Z

    .line 226
    .line 227
    invoke-static {p1, v7}, Ljava/util/Arrays;->copyOf([ZI)[Z

    .line 228
    .line 229
    .line 230
    move-result-object p1

    .line 231
    iput-object p1, p0, Lk20;->V:[Z

    .line 232
    .line 233
    :cond_d
    const/4 p1, 0x5

    .line 234
    if-ne p2, p1, :cond_f

    .line 235
    .line 236
    iget-object p1, p0, Lk20;->H:Li20;

    .line 237
    .line 238
    if-nez p1, :cond_e

    .line 239
    .line 240
    new-instance p1, Li20;

    .line 241
    .line 242
    iget p2, p0, Lk20;->t:I

    .line 243
    .line 244
    invoke-direct {p1, v5, p2}, Li20;-><init>(Lbz0;I)V

    .line 245
    .line 246
    .line 247
    iput-object p1, p0, Lk20;->H:Li20;

    .line 248
    .line 249
    :cond_e
    iget-object p0, p0, Lk20;->H:Li20;

    .line 250
    .line 251
    return-object p0

    .line 252
    :cond_f
    return-object v5
.end method

.method public final o(Lt80;)Z
    .locals 70

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lk20;->v:Ljava/util/ArrayList;

    .line 4
    .line 5
    iget-object v2, v0, Lk20;->u:Ln7;

    .line 6
    .line 7
    iget-object v3, v0, Lk20;->r:Lv6;

    .line 8
    .line 9
    iget-boolean v4, v0, Lk20;->b0:Z

    .line 10
    .line 11
    const/4 v5, 0x0

    .line 12
    if-nez v4, :cond_4a

    .line 13
    .line 14
    invoke-virtual {v3}, Lv6;->v()Z

    .line 15
    .line 16
    .line 17
    move-result v4

    .line 18
    if-nez v4, :cond_4a

    .line 19
    .line 20
    iget-object v4, v3, Lv6;->l:Ljava/lang/Object;

    .line 21
    .line 22
    check-cast v4, Ljava/io/IOException;

    .line 23
    .line 24
    if-eqz v4, :cond_0

    .line 25
    .line 26
    return v5

    .line 27
    :cond_0
    invoke-virtual {v0}, Lk20;->D()Z

    .line 28
    .line 29
    .line 30
    move-result v4

    .line 31
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    .line 32
    .line 33
    .line 34
    .line 35
    .line 36
    if-eqz v4, :cond_2

    .line 37
    .line 38
    sget-object v4, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 39
    .line 40
    iget-wide v8, v0, Lk20;->Y:J

    .line 41
    .line 42
    iget-object v10, v0, Lk20;->D:[Lj20;

    .line 43
    .line 44
    array-length v11, v10

    .line 45
    move v12, v5

    .line 46
    :goto_0
    if-ge v12, v11, :cond_1

    .line 47
    .line 48
    aget-object v13, v10, v12

    .line 49
    .line 50
    iget-wide v14, v0, Lk20;->Y:J

    .line 51
    .line 52
    iput-wide v14, v13, Lj20;->t:J

    .line 53
    .line 54
    add-int/lit8 v12, v12, 0x1

    .line 55
    .line 56
    goto :goto_0

    .line 57
    :cond_1
    move-wide/from16 v16, v6

    .line 58
    .line 59
    move-wide v11, v8

    .line 60
    move-wide v13, v11

    .line 61
    move-object v9, v4

    .line 62
    goto :goto_5

    .line 63
    :cond_2
    iget-object v4, v0, Lk20;->w:Ljava/util/List;

    .line 64
    .line 65
    invoke-virtual {v0}, Lk20;->B()Li10;

    .line 66
    .line 67
    .line 68
    move-result-object v8

    .line 69
    iget-boolean v9, v8, Li10;->H:Z

    .line 70
    .line 71
    iget-wide v10, v8, Lng;->g:J

    .line 72
    .line 73
    if-eqz v9, :cond_5

    .line 74
    .line 75
    invoke-virtual {v8}, Li10;->f()Z

    .line 76
    .line 77
    .line 78
    move-result v9

    .line 79
    if-nez v9, :cond_3

    .line 80
    .line 81
    goto :goto_2

    .line 82
    :cond_3
    iget-wide v8, v8, Li10;->K:J

    .line 83
    .line 84
    cmp-long v12, v8, v6

    .line 85
    .line 86
    if-eqz v12, :cond_4

    .line 87
    .line 88
    add-long/2addr v10, v8

    .line 89
    goto :goto_1

    .line 90
    :cond_4
    move-wide v10, v6

    .line 91
    :goto_1
    move-wide v8, v10

    .line 92
    goto :goto_3

    .line 93
    :cond_5
    :goto_2
    iget-wide v8, v0, Lk20;->X:J

    .line 94
    .line 95
    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->max(JJ)J

    .line 96
    .line 97
    .line 98
    move-result-wide v8

    .line 99
    :goto_3
    iget-wide v10, v0, Lk20;->X:J

    .line 100
    .line 101
    iget-boolean v12, v0, Lk20;->K:Z

    .line 102
    .line 103
    if-eqz v12, :cond_6

    .line 104
    .line 105
    iget-object v12, v0, Lk20;->D:[Lj20;

    .line 106
    .line 107
    array-length v13, v12

    .line 108
    move v14, v5

    .line 109
    :goto_4
    if-ge v14, v13, :cond_6

    .line 110
    .line 111
    aget-object v15, v12, v14

    .line 112
    .line 113
    monitor-enter v15

    .line 114
    move-wide/from16 v16, v6

    .line 115
    .line 116
    :try_start_0
    iget-wide v6, v15, Lj20;->v:J

    .line 117
    .line 118
    iget v5, v15, Lj20;->s:I

    .line 119
    .line 120
    move-object/from16 v19, v4

    .line 121
    .line 122
    invoke-virtual {v15, v5}, Lj20;->i(I)J

    .line 123
    .line 124
    .line 125
    move-result-wide v4

    .line 126
    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->max(JJ)J

    .line 127
    .line 128
    .line 129
    move-result-wide v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 130
    monitor-exit v15

    .line 131
    invoke-static {v10, v11, v4, v5}, Ljava/lang/Math;->max(JJ)J

    .line 132
    .line 133
    .line 134
    move-result-wide v10

    .line 135
    add-int/lit8 v14, v14, 0x1

    .line 136
    .line 137
    move-wide/from16 v6, v16

    .line 138
    .line 139
    move-object/from16 v4, v19

    .line 140
    .line 141
    const/4 v5, 0x0

    .line 142
    goto :goto_4

    .line 143
    :catchall_0
    move-exception v0

    .line 144
    :try_start_1
    monitor-exit v15
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 145
    throw v0

    .line 146
    :cond_6
    move-object/from16 v19, v4

    .line 147
    .line 148
    move-wide/from16 v16, v6

    .line 149
    .line 150
    move-wide v13, v10

    .line 151
    move-wide v11, v8

    .line 152
    move-object/from16 v9, v19

    .line 153
    .line 154
    :goto_5
    const/4 v15, 0x0

    .line 155
    iput-object v15, v2, Ln7;->j:Ljava/lang/Object;

    .line 156
    .line 157
    const/4 v4, 0x0

    .line 158
    iput-boolean v4, v2, Ln7;->c:Z

    .line 159
    .line 160
    iput-object v15, v2, Ln7;->k:Ljava/lang/Object;

    .line 161
    .line 162
    iget-object v4, v0, Lk20;->l:Lg10;

    .line 163
    .line 164
    iget-boolean v5, v0, Lk20;->L:Z

    .line 165
    .line 166
    if-nez v5, :cond_8

    .line 167
    .line 168
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    .line 169
    .line 170
    .line 171
    move-result v5

    .line 172
    if-nez v5, :cond_7

    .line 173
    .line 174
    goto :goto_6

    .line 175
    :cond_7
    const/16 v27, 0x0

    .line 176
    .line 177
    goto :goto_7

    .line 178
    :cond_8
    :goto_6
    const/16 v27, 0x1

    .line 179
    .line 180
    :goto_7
    iget-object v5, v4, Lg10;->k:Ly31;

    .line 181
    .line 182
    iget-object v7, v4, Lg10;->e:[Lf20;

    .line 183
    .line 184
    iget-object v8, v4, Lg10;->g:Lon;

    .line 185
    .line 186
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    .line 187
    .line 188
    .line 189
    move-result v10

    .line 190
    if-eqz v10, :cond_9

    .line 191
    .line 192
    move-object v10, v15

    .line 193
    goto :goto_8

    .line 194
    :cond_9
    invoke-static {v9}, Lf22;->b(Ljava/lang/Iterable;)Ljava/lang/Object;

    .line 195
    .line 196
    .line 197
    move-result-object v10

    .line 198
    check-cast v10, Li10;

    .line 199
    .line 200
    :goto_8
    if-nez v10, :cond_a

    .line 201
    .line 202
    const/4 v15, -0x1

    .line 203
    move-object/from16 v6, p1

    .line 204
    .line 205
    move-object/from16 v20, v5

    .line 206
    .line 207
    goto :goto_9

    .line 208
    :cond_a
    iget-object v6, v4, Lg10;->i:Lyy0;

    .line 209
    .line 210
    iget-object v15, v10, Lng;->d:Llw;

    .line 211
    .line 212
    invoke-virtual {v6, v15}, Lyy0;->a(Llw;)I

    .line 213
    .line 214
    .line 215
    move-result v6

    .line 216
    move v15, v6

    .line 217
    move-object/from16 v20, v5

    .line 218
    .line 219
    move-object/from16 v6, p1

    .line 220
    .line 221
    :goto_9
    iget-wide v5, v6, Lt80;->a:J

    .line 222
    .line 223
    sub-long v21, v11, v5

    .line 224
    .line 225
    move-wide/from16 v23, v5

    .line 226
    .line 227
    iget-wide v5, v4, Lg10;->t:J

    .line 228
    .line 229
    cmp-long v25, v5, v16

    .line 230
    .line 231
    if-eqz v25, :cond_b

    .line 232
    .line 233
    sub-long v5, v5, v23

    .line 234
    .line 235
    goto :goto_a

    .line 236
    :cond_b
    move-wide/from16 v5, v16

    .line 237
    .line 238
    :goto_a
    move-wide/from16 v23, v5

    .line 239
    .line 240
    if-eqz v10, :cond_d

    .line 241
    .line 242
    iget-boolean v5, v4, Lg10;->r:Z

    .line 243
    .line 244
    if-nez v5, :cond_d

    .line 245
    .line 246
    iget-wide v5, v10, Lng;->h:J

    .line 247
    .line 248
    move-wide/from16 v25, v5

    .line 249
    .line 250
    iget-wide v5, v10, Lng;->g:J

    .line 251
    .line 252
    sub-long v5, v25, v5

    .line 253
    .line 254
    move-wide/from16 v25, v5

    .line 255
    .line 256
    sub-long v5, v21, v25

    .line 257
    .line 258
    move-object/from16 v29, v7

    .line 259
    .line 260
    move-object/from16 v30, v8

    .line 261
    .line 262
    const-wide/16 v7, 0x0

    .line 263
    .line 264
    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(JJ)J

    .line 265
    .line 266
    .line 267
    move-result-wide v21

    .line 268
    cmp-long v5, v23, v16

    .line 269
    .line 270
    if-eqz v5, :cond_c

    .line 271
    .line 272
    sub-long v5, v23, v25

    .line 273
    .line 274
    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(JJ)J

    .line 275
    .line 276
    .line 277
    move-result-wide v5

    .line 278
    move-wide v7, v5

    .line 279
    move-object v5, v10

    .line 280
    goto :goto_c

    .line 281
    :cond_c
    :goto_b
    move-object v5, v10

    .line 282
    move-wide/from16 v7, v23

    .line 283
    .line 284
    goto :goto_c

    .line 285
    :cond_d
    move-object/from16 v29, v7

    .line 286
    .line 287
    move-object/from16 v30, v8

    .line 288
    .line 289
    goto :goto_b

    .line 290
    :goto_c
    invoke-virtual {v4, v5, v11, v12}, Lg10;->b(Li10;J)[Lwb0;

    .line 291
    .line 292
    .line 293
    move-result-object v10

    .line 294
    const/4 v6, -0x1

    .line 295
    if-eq v15, v6, :cond_e

    .line 296
    .line 297
    iget-object v6, v4, Lg10;->s:Lzc;

    .line 298
    .line 299
    move-object/from16 v23, v5

    .line 300
    .line 301
    invoke-virtual {v6, v15}, Lzc;->h(I)I

    .line 302
    .line 303
    .line 304
    move-result v5

    .line 305
    move-wide/from16 v24, v7

    .line 306
    .line 307
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 308
    .line 309
    .line 310
    move-result-wide v7

    .line 311
    invoke-virtual {v6, v5, v7, v8}, Lzc;->i(IJ)Z

    .line 312
    .line 313
    .line 314
    move-result v5

    .line 315
    if-eqz v5, :cond_f

    .line 316
    .line 317
    const/16 v31, 0x1

    .line 318
    .line 319
    :goto_d
    move-object v5, v4

    .line 320
    goto :goto_e

    .line 321
    :cond_e
    move-object/from16 v23, v5

    .line 322
    .line 323
    move-wide/from16 v24, v7

    .line 324
    .line 325
    :cond_f
    const/16 v31, 0x0

    .line 326
    .line 327
    goto :goto_d

    .line 328
    :goto_e
    iget-object v4, v5, Lg10;->s:Lzc;

    .line 329
    .line 330
    move-wide/from16 v32, v11

    .line 331
    .line 332
    move-wide/from16 v34, v13

    .line 333
    .line 334
    move-object/from16 v12, v20

    .line 335
    .line 336
    move-object/from16 v20, v23

    .line 337
    .line 338
    move-wide/from16 v7, v24

    .line 339
    .line 340
    move-object/from16 v13, v30

    .line 341
    .line 342
    const/4 v14, 0x1

    .line 343
    move-object v11, v5

    .line 344
    move-wide/from16 v5, v21

    .line 345
    .line 346
    invoke-virtual/range {v4 .. v10}, Lzc;->k(JJLjava/util/List;[Lwb0;)V

    .line 347
    .line 348
    .line 349
    iget-object v4, v11, Lg10;->s:Lzc;

    .line 350
    .line 351
    iget-object v5, v4, Lzc;->c:[I

    .line 352
    .line 353
    invoke-virtual {v4}, Lzc;->e()I

    .line 354
    .line 355
    .line 356
    move-result v4

    .line 357
    aget v4, v5, v4

    .line 358
    .line 359
    if-eq v15, v4, :cond_10

    .line 360
    .line 361
    move/from16 v21, v14

    .line 362
    .line 363
    goto :goto_f

    .line 364
    :cond_10
    const/16 v21, 0x0

    .line 365
    .line 366
    :goto_f
    aget-object v5, v29, v4

    .line 367
    .line 368
    invoke-virtual {v5}, Lf20;->b()Landroid/net/Uri;

    .line 369
    .line 370
    .line 371
    move-result-object v5

    .line 372
    iget-object v6, v11, Lg10;->h:Lh10;

    .line 373
    .line 374
    if-eqz v6, :cond_11

    .line 375
    .line 376
    iget-boolean v6, v6, Lh10;->k:Z

    .line 377
    .line 378
    if-eqz v6, :cond_11

    .line 379
    .line 380
    aget-object v6, v29, v4

    .line 381
    .line 382
    iget-object v6, v6, Lf20;->d:Ljava/lang/String;

    .line 383
    .line 384
    move-object/from16 v68, v6

    .line 385
    .line 386
    goto :goto_10

    .line 387
    :cond_11
    const/16 v68, 0x0

    .line 388
    .line 389
    :goto_10
    invoke-virtual {v13, v5}, Lon;->i(Landroid/net/Uri;)Z

    .line 390
    .line 391
    .line 392
    move-result v6

    .line 393
    if-nez v6, :cond_12

    .line 394
    .line 395
    iput-object v5, v2, Ln7;->k:Ljava/lang/Object;

    .line 396
    .line 397
    iput-object v5, v11, Lg10;->q:Landroid/net/Uri;

    .line 398
    .line 399
    move-object/from16 v21, v1

    .line 400
    .line 401
    move-object v14, v2

    .line 402
    move-object/from16 v20, v3

    .line 403
    .line 404
    goto/16 :goto_33

    .line 405
    .line 406
    :cond_12
    invoke-virtual {v13, v5, v14}, Lon;->b(Landroid/net/Uri;Z)Ls10;

    .line 407
    .line 408
    .line 409
    move-result-object v6

    .line 410
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 411
    .line 412
    .line 413
    iget-boolean v7, v6, Lx10;->c:Z

    .line 414
    .line 415
    iput-boolean v7, v11, Lg10;->r:Z

    .line 416
    .line 417
    iget-boolean v7, v6, Ls10;->o:Z

    .line 418
    .line 419
    if-eqz v7, :cond_13

    .line 420
    .line 421
    move-wide/from16 v7, v16

    .line 422
    .line 423
    goto :goto_11

    .line 424
    :cond_13
    iget-wide v7, v6, Ls10;->h:J

    .line 425
    .line 426
    iget-wide v9, v6, Ls10;->u:J

    .line 427
    .line 428
    add-long/2addr v7, v9

    .line 429
    iget-wide v9, v13, Lon;->D:J

    .line 430
    .line 431
    sub-long/2addr v7, v9

    .line 432
    :goto_11
    iput-wide v7, v11, Lg10;->t:J

    .line 433
    .line 434
    iget-wide v7, v6, Ls10;->h:J

    .line 435
    .line 436
    iget-wide v9, v13, Lon;->D:J

    .line 437
    .line 438
    sub-long v23, v7, v9

    .line 439
    .line 440
    move-object/from16 v22, v6

    .line 441
    .line 442
    move-object/from16 v19, v11

    .line 443
    .line 444
    move-wide/from16 v25, v32

    .line 445
    .line 446
    invoke-virtual/range {v19 .. v26}, Lg10;->e(Li10;ZLs10;JJ)Landroid/util/Pair;

    .line 447
    .line 448
    .line 449
    move-result-object v6

    .line 450
    move-object/from16 v7, v22

    .line 451
    .line 452
    iget-object v8, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 453
    .line 454
    check-cast v8, Ljava/lang/Long;

    .line 455
    .line 456
    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    .line 457
    .line 458
    .line 459
    move-result-wide v8

    .line 460
    iget-object v6, v6, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 461
    .line 462
    check-cast v6, Ljava/lang/Integer;

    .line 463
    .line 464
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    .line 465
    .line 466
    .line 467
    move-result v6

    .line 468
    if-nez v21, :cond_15

    .line 469
    .line 470
    :cond_14
    :goto_12
    move-object/from16 v11, v19

    .line 471
    .line 472
    move-object/from16 v10, v20

    .line 473
    .line 474
    goto :goto_14

    .line 475
    :cond_15
    if-eqz v31, :cond_16

    .line 476
    .line 477
    goto :goto_12

    .line 478
    :cond_16
    if-nez v20, :cond_17

    .line 479
    .line 480
    goto :goto_12

    .line 481
    :cond_17
    iget-wide v10, v7, Ls10;->k:J

    .line 482
    .line 483
    cmp-long v10, v8, v10

    .line 484
    .line 485
    if-gez v10, :cond_18

    .line 486
    .line 487
    goto :goto_13

    .line 488
    :cond_18
    invoke-static {v7, v8, v9, v6}, Lg10;->f(Ls10;JI)Lf10;

    .line 489
    .line 490
    .line 491
    move-result-object v10

    .line 492
    if-nez v10, :cond_19

    .line 493
    .line 494
    goto :goto_12

    .line 495
    :cond_19
    iget-object v10, v10, Lf10;->a:Lq10;

    .line 496
    .line 497
    iget-wide v10, v10, Lq10;->m:J

    .line 498
    .line 499
    add-long v10, v23, v10

    .line 500
    .line 501
    cmp-long v10, v10, v34

    .line 502
    .line 503
    if-gez v10, :cond_14

    .line 504
    .line 505
    :goto_13
    aget-object v4, v29, v15

    .line 506
    .line 507
    invoke-virtual {v4}, Lf20;->b()Landroid/net/Uri;

    .line 508
    .line 509
    .line 510
    move-result-object v5

    .line 511
    invoke-virtual {v13, v5, v14}, Lon;->b(Landroid/net/Uri;Z)Ls10;

    .line 512
    .line 513
    .line 514
    move-result-object v4

    .line 515
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 516
    .line 517
    .line 518
    iget-wide v6, v4, Ls10;->h:J

    .line 519
    .line 520
    iget-wide v8, v13, Lon;->D:J

    .line 521
    .line 522
    sub-long v23, v6, v8

    .line 523
    .line 524
    const/16 v21, 0x0

    .line 525
    .line 526
    move-object/from16 v22, v4

    .line 527
    .line 528
    invoke-virtual/range {v19 .. v26}, Lg10;->e(Li10;ZLs10;JJ)Landroid/util/Pair;

    .line 529
    .line 530
    .line 531
    move-result-object v4

    .line 532
    move-object/from16 v11, v19

    .line 533
    .line 534
    move-object/from16 v10, v20

    .line 535
    .line 536
    iget-object v6, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 537
    .line 538
    check-cast v6, Ljava/lang/Long;

    .line 539
    .line 540
    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    .line 541
    .line 542
    .line 543
    move-result-wide v8

    .line 544
    iget-object v4, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 545
    .line 546
    check-cast v4, Ljava/lang/Integer;

    .line 547
    .line 548
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 549
    .line 550
    .line 551
    move-result v6

    .line 552
    move v7, v6

    .line 553
    move v4, v15

    .line 554
    move-object/from16 v6, v22

    .line 555
    .line 556
    goto :goto_15

    .line 557
    :goto_14
    move-object/from16 v69, v7

    .line 558
    .line 559
    move v7, v6

    .line 560
    move-object/from16 v6, v69

    .line 561
    .line 562
    :goto_15
    iget-object v14, v6, Lx10;->a:Ljava/lang/String;

    .line 563
    .line 564
    move-object/from16 v20, v3

    .line 565
    .line 566
    iget-boolean v3, v6, Lx10;->c:Z

    .line 567
    .line 568
    move-object/from16 v21, v1

    .line 569
    .line 570
    iget-wide v0, v6, Ls10;->k:J

    .line 571
    .line 572
    move-wide/from16 v30, v0

    .line 573
    .line 574
    iget-object v0, v6, Ls10;->r:Lv40;

    .line 575
    .line 576
    if-eq v4, v15, :cond_1a

    .line 577
    .line 578
    const/4 v1, -0x1

    .line 579
    if-eq v15, v1, :cond_1a

    .line 580
    .line 581
    aget-object v1, v29, v15

    .line 582
    .line 583
    invoke-virtual {v1}, Lf20;->b()Landroid/net/Uri;

    .line 584
    .line 585
    .line 586
    move-result-object v1

    .line 587
    iget-object v13, v13, Lon;->l:Ljava/util/HashMap;

    .line 588
    .line 589
    invoke-virtual {v13, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 590
    .line 591
    .line 592
    move-result-object v13

    .line 593
    check-cast v13, Lnn;

    .line 594
    .line 595
    if-eqz v13, :cond_1a

    .line 596
    .line 597
    iget-object v13, v13, Lnn;->b:Ljava/util/HashMap;

    .line 598
    .line 599
    invoke-virtual {v13, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 600
    .line 601
    .line 602
    move-result v15

    .line 603
    invoke-static {v15}, Lza2;->p(Z)V

    .line 604
    .line 605
    .line 606
    invoke-virtual {v13, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 607
    .line 608
    .line 609
    move-result-object v1

    .line 610
    check-cast v1, Lmn;

    .line 611
    .line 612
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 613
    .line 614
    .line 615
    const/4 v13, 0x0

    .line 616
    iput-boolean v13, v1, Lmn;->t:Z

    .line 617
    .line 618
    :cond_1a
    cmp-long v1, v8, v30

    .line 619
    .line 620
    if-gez v1, :cond_1b

    .line 621
    .line 622
    new-instance v0, Lcd;

    .line 623
    .line 624
    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    .line 625
    .line 626
    .line 627
    iput-object v0, v11, Lg10;->o:Lcd;

    .line 628
    .line 629
    :goto_16
    move-object v14, v2

    .line 630
    goto/16 :goto_33

    .line 631
    .line 632
    :cond_1b
    invoke-static {v6, v8, v9, v7}, Lg10;->f(Ls10;JI)Lf10;

    .line 633
    .line 634
    .line 635
    move-result-object v1

    .line 636
    if-nez v1, :cond_1f

    .line 637
    .line 638
    iget-boolean v1, v6, Ls10;->o:Z

    .line 639
    .line 640
    if-nez v1, :cond_1c

    .line 641
    .line 642
    iput-object v5, v2, Ln7;->k:Ljava/lang/Object;

    .line 643
    .line 644
    iput-object v5, v11, Lg10;->q:Landroid/net/Uri;

    .line 645
    .line 646
    goto :goto_16

    .line 647
    :cond_1c
    if-nez v27, :cond_1d

    .line 648
    .line 649
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 650
    .line 651
    .line 652
    move-result v1

    .line 653
    if-eqz v1, :cond_1e

    .line 654
    .line 655
    :cond_1d
    const/4 v14, 0x1

    .line 656
    goto :goto_17

    .line 657
    :cond_1e
    new-instance v1, Lf10;

    .line 658
    .line 659
    invoke-static {v0}, Lf22;->b(Ljava/lang/Iterable;)Ljava/lang/Object;

    .line 660
    .line 661
    .line 662
    move-result-object v7

    .line 663
    check-cast v7, Lq10;

    .line 664
    .line 665
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 666
    .line 667
    .line 668
    move-result v0

    .line 669
    int-to-long v8, v0

    .line 670
    add-long v8, v30, v8

    .line 671
    .line 672
    const-wide/16 v29, 0x1

    .line 673
    .line 674
    sub-long v8, v8, v29

    .line 675
    .line 676
    const/4 v0, -0x1

    .line 677
    invoke-direct {v1, v7, v8, v9, v0}, Lf10;-><init>(Lq10;JI)V

    .line 678
    .line 679
    .line 680
    goto :goto_18

    .line 681
    :goto_17
    iput-boolean v14, v2, Ln7;->c:Z

    .line 682
    .line 683
    goto :goto_16

    .line 684
    :cond_1f
    :goto_18
    iget-boolean v0, v1, Lf10;->d:Z

    .line 685
    .line 686
    iget-object v7, v1, Lf10;->a:Lq10;

    .line 687
    .line 688
    const/4 v8, 0x0

    .line 689
    iput-object v8, v11, Lg10;->q:Landroid/net/Uri;

    .line 690
    .line 691
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 692
    .line 693
    .line 694
    iget-object v8, v7, Lq10;->j:Lp10;

    .line 695
    .line 696
    move-object v9, v14

    .line 697
    iget-wide v13, v7, Lq10;->m:J

    .line 698
    .line 699
    if-eqz v8, :cond_21

    .line 700
    .line 701
    iget-object v8, v8, Lq10;->o:Ljava/lang/String;

    .line 702
    .line 703
    if-nez v8, :cond_20

    .line 704
    .line 705
    goto :goto_1a

    .line 706
    :cond_20
    iget-object v15, v6, Lx10;->a:Ljava/lang/String;

    .line 707
    .line 708
    invoke-static {v15, v8}, Lce2;->d(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    .line 709
    .line 710
    .line 711
    move-result-object v8

    .line 712
    :goto_19
    move/from16 v22, v0

    .line 713
    .line 714
    const/4 v15, 0x1

    .line 715
    goto :goto_1b

    .line 716
    :cond_21
    :goto_1a
    const/4 v8, 0x0

    .line 717
    goto :goto_19

    .line 718
    :goto_1b
    invoke-virtual {v11, v8, v4, v15}, Lg10;->g(Landroid/net/Uri;IZ)Lc10;

    .line 719
    .line 720
    .line 721
    move-result-object v0

    .line 722
    iput-object v0, v2, Ln7;->j:Ljava/lang/Object;

    .line 723
    .line 724
    if-eqz v0, :cond_22

    .line 725
    .line 726
    goto :goto_22

    .line 727
    :cond_22
    iget-object v0, v7, Lq10;->o:Ljava/lang/String;

    .line 728
    .line 729
    if-nez v0, :cond_23

    .line 730
    .line 731
    const/4 v0, 0x0

    .line 732
    :goto_1c
    move/from16 v27, v3

    .line 733
    .line 734
    const/4 v15, 0x0

    .line 735
    goto :goto_1d

    .line 736
    :cond_23
    iget-object v15, v6, Lx10;->a:Ljava/lang/String;

    .line 737
    .line 738
    invoke-static {v15, v0}, Lce2;->d(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    .line 739
    .line 740
    .line 741
    move-result-object v0

    .line 742
    goto :goto_1c

    .line 743
    :goto_1d
    invoke-virtual {v11, v0, v4, v15}, Lg10;->g(Landroid/net/Uri;IZ)Lc10;

    .line 744
    .line 745
    .line 746
    move-result-object v3

    .line 747
    iput-object v3, v2, Ln7;->j:Ljava/lang/Object;

    .line 748
    .line 749
    if-eqz v3, :cond_24

    .line 750
    .line 751
    goto :goto_22

    .line 752
    :cond_24
    instance-of v3, v7, Ln10;

    .line 753
    .line 754
    if-eqz v3, :cond_27

    .line 755
    .line 756
    move-object v3, v7

    .line 757
    check-cast v3, Ln10;

    .line 758
    .line 759
    iget-boolean v3, v3, Ln10;->t:Z

    .line 760
    .line 761
    if-nez v3, :cond_26

    .line 762
    .line 763
    iget v3, v1, Lf10;->c:I

    .line 764
    .line 765
    if-nez v3, :cond_25

    .line 766
    .line 767
    if-eqz v27, :cond_25

    .line 768
    .line 769
    goto :goto_1e

    .line 770
    :cond_25
    const/16 v66, 0x0

    .line 771
    .line 772
    goto :goto_1f

    .line 773
    :cond_26
    :goto_1e
    const/16 v66, 0x1

    .line 774
    .line 775
    goto :goto_1f

    .line 776
    :cond_27
    move/from16 v66, v27

    .line 777
    .line 778
    :goto_1f
    if-nez v10, :cond_29

    .line 779
    .line 780
    sget-object v3, Li10;->M:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 781
    .line 782
    :cond_28
    :goto_20
    const/16 v65, 0x0

    .line 783
    .line 784
    goto :goto_21

    .line 785
    :cond_29
    iget-object v3, v10, Li10;->m:Landroid/net/Uri;

    .line 786
    .line 787
    invoke-virtual {v5, v3}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    .line 788
    .line 789
    .line 790
    move-result v3

    .line 791
    if-eqz v3, :cond_2a

    .line 792
    .line 793
    iget-boolean v3, v10, Li10;->H:Z

    .line 794
    .line 795
    if-eqz v3, :cond_2a

    .line 796
    .line 797
    goto :goto_20

    .line 798
    :cond_2a
    add-long v28, v23, v13

    .line 799
    .line 800
    if-eqz v66, :cond_2b

    .line 801
    .line 802
    cmp-long v3, v28, v25

    .line 803
    .line 804
    if-gez v3, :cond_28

    .line 805
    .line 806
    :cond_2b
    const/16 v65, 0x1

    .line 807
    .line 808
    :goto_21
    if-eqz v65, :cond_2c

    .line 809
    .line 810
    if-eqz v22, :cond_2c

    .line 811
    .line 812
    :goto_22
    goto/16 :goto_16

    .line 813
    .line 814
    :cond_2c
    iget-object v3, v11, Lg10;->a:Li;

    .line 815
    .line 816
    iget-object v15, v11, Lg10;->b:Lxl;

    .line 817
    .line 818
    move-object/from16 v37, v3

    .line 819
    .line 820
    iget-object v3, v11, Lg10;->f:[Llw;

    .line 821
    .line 822
    aget-object v40, v3, v4

    .line 823
    .line 824
    iget-object v3, v11, Lg10;->j:Ljava/util/List;

    .line 825
    .line 826
    iget-object v4, v11, Lg10;->s:Lzc;

    .line 827
    .line 828
    invoke-virtual {v4}, Lzc;->g()I

    .line 829
    .line 830
    .line 831
    move-result v47

    .line 832
    iget-object v4, v11, Lg10;->s:Lzc;

    .line 833
    .line 834
    invoke-virtual {v4}, Lzc;->f()Ljava/lang/Object;

    .line 835
    .line 836
    .line 837
    move-result-object v48

    .line 838
    iget-boolean v4, v11, Lg10;->m:Z

    .line 839
    .line 840
    move-object/from16 v46, v3

    .line 841
    .line 842
    iget-object v3, v11, Lg10;->d:Lor1;

    .line 843
    .line 844
    if-nez v0, :cond_2d

    .line 845
    .line 846
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 847
    .line 848
    .line 849
    move/from16 v59, v4

    .line 850
    .line 851
    const/4 v0, 0x0

    .line 852
    goto :goto_23

    .line 853
    :cond_2d
    move/from16 v59, v4

    .line 854
    .line 855
    iget-object v4, v12, Ly31;->j:Ljava/lang/Object;

    .line 856
    .line 857
    check-cast v4, Lax;

    .line 858
    .line 859
    invoke-virtual {v4, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 860
    .line 861
    .line 862
    move-result-object v0

    .line 863
    check-cast v0, [B

    .line 864
    .line 865
    :goto_23
    if-nez v8, :cond_2e

    .line 866
    .line 867
    const/4 v8, 0x0

    .line 868
    goto :goto_24

    .line 869
    :cond_2e
    iget-object v4, v12, Ly31;->j:Ljava/lang/Object;

    .line 870
    .line 871
    check-cast v4, Lax;

    .line 872
    .line 873
    invoke-virtual {v4, v8}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 874
    .line 875
    .line 876
    move-result-object v4

    .line 877
    move-object v8, v4

    .line 878
    check-cast v8, [B

    .line 879
    .line 880
    :goto_24
    iget-object v4, v11, Lg10;->l:Lsk0;

    .line 881
    .line 882
    sget-object v11, Li10;->M:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 883
    .line 884
    const-string v11, "The uri must be set."

    .line 885
    .line 886
    sget-object v53, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 887
    .line 888
    iget-object v12, v7, Lq10;->c:Ljava/lang/String;

    .line 889
    .line 890
    invoke-static {v9, v12}, Lce2;->d(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    .line 891
    .line 892
    .line 893
    move-result-object v12

    .line 894
    move-wide/from16 v25, v13

    .line 895
    .line 896
    iget-wide v13, v7, Lq10;->q:J

    .line 897
    .line 898
    move-wide/from16 v54, v13

    .line 899
    .line 900
    iget-wide v13, v7, Lq10;->r:J

    .line 901
    .line 902
    if-eqz v22, :cond_2f

    .line 903
    .line 904
    const/16 v27, 0x8

    .line 905
    .line 906
    move/from16 v58, v27

    .line 907
    .line 908
    goto :goto_25

    .line 909
    :cond_2f
    const/16 v58, 0x0

    .line 910
    .line 911
    :goto_25
    invoke-static {v12, v11}, Lza2;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 912
    .line 913
    .line 914
    new-instance v49, Lam;

    .line 915
    .line 916
    const/16 v51, 0x1

    .line 917
    .line 918
    const/16 v52, 0x0

    .line 919
    .line 920
    move-object/from16 v50, v12

    .line 921
    .line 922
    move-wide/from16 v56, v13

    .line 923
    .line 924
    invoke-direct/range {v49 .. v58}, Lam;-><init>(Landroid/net/Uri;I[BLjava/util/Map;JJI)V

    .line 925
    .line 926
    .line 927
    move-object/from16 v39, v49

    .line 928
    .line 929
    if-eqz v0, :cond_30

    .line 930
    .line 931
    const/16 v41, 0x1

    .line 932
    .line 933
    goto :goto_26

    .line 934
    :cond_30
    const/16 v41, 0x0

    .line 935
    .line 936
    :goto_26
    if-eqz v41, :cond_31

    .line 937
    .line 938
    iget-object v12, v7, Lq10;->p:Ljava/lang/String;

    .line 939
    .line 940
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 941
    .line 942
    .line 943
    invoke-static {v12}, Li10;->d(Ljava/lang/String;)[B

    .line 944
    .line 945
    .line 946
    move-result-object v12

    .line 947
    goto :goto_27

    .line 948
    :cond_31
    const/4 v12, 0x0

    .line 949
    :goto_27
    if-eqz v0, :cond_32

    .line 950
    .line 951
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 952
    .line 953
    .line 954
    new-instance v13, Lh3;

    .line 955
    .line 956
    invoke-direct {v13, v15, v0, v12}, Lh3;-><init>(Lxl;[B[B)V

    .line 957
    .line 958
    .line 959
    move-object/from16 v38, v13

    .line 960
    .line 961
    goto :goto_28

    .line 962
    :cond_32
    move-object/from16 v38, v15

    .line 963
    .line 964
    :goto_28
    iget-object v0, v7, Lq10;->j:Lp10;

    .line 965
    .line 966
    if-eqz v0, :cond_36

    .line 967
    .line 968
    if-eqz v8, :cond_33

    .line 969
    .line 970
    const/4 v12, 0x1

    .line 971
    goto :goto_29

    .line 972
    :cond_33
    const/4 v12, 0x0

    .line 973
    :goto_29
    if-eqz v12, :cond_34

    .line 974
    .line 975
    iget-object v13, v0, Lq10;->p:Ljava/lang/String;

    .line 976
    .line 977
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 978
    .line 979
    .line 980
    invoke-static {v13}, Li10;->d(Ljava/lang/String;)[B

    .line 981
    .line 982
    .line 983
    move-result-object v13

    .line 984
    goto :goto_2a

    .line 985
    :cond_34
    const/4 v13, 0x0

    .line 986
    :goto_2a
    iget-object v14, v0, Lq10;->c:Ljava/lang/String;

    .line 987
    .line 988
    invoke-static {v9, v14}, Lce2;->d(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    .line 989
    .line 990
    .line 991
    move-result-object v9

    .line 992
    move-object v14, v2

    .line 993
    move-object/from16 v27, v3

    .line 994
    .line 995
    iget-wide v2, v0, Lq10;->q:J

    .line 996
    .line 997
    move-wide/from16 v54, v2

    .line 998
    .line 999
    iget-wide v2, v0, Lq10;->r:J

    .line 1000
    .line 1001
    invoke-static {v9, v11}, Lza2;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1002
    .line 1003
    .line 1004
    new-instance v49, Lam;

    .line 1005
    .line 1006
    const/16 v51, 0x1

    .line 1007
    .line 1008
    const/16 v52, 0x0

    .line 1009
    .line 1010
    const/16 v58, 0x0

    .line 1011
    .line 1012
    move-wide/from16 v56, v2

    .line 1013
    .line 1014
    move-object/from16 v50, v9

    .line 1015
    .line 1016
    invoke-direct/range {v49 .. v58}, Lam;-><init>(Landroid/net/Uri;I[BLjava/util/Map;JJI)V

    .line 1017
    .line 1018
    .line 1019
    if-eqz v8, :cond_35

    .line 1020
    .line 1021
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1022
    .line 1023
    .line 1024
    new-instance v0, Lh3;

    .line 1025
    .line 1026
    invoke-direct {v0, v15, v8, v13}, Lh3;-><init>(Lxl;[B[B)V

    .line 1027
    .line 1028
    .line 1029
    move-object v8, v0

    .line 1030
    goto :goto_2b

    .line 1031
    :cond_35
    move-object v8, v15

    .line 1032
    :goto_2b
    move-object/from16 v42, v8

    .line 1033
    .line 1034
    move/from16 v44, v12

    .line 1035
    .line 1036
    move-object/from16 v8, v49

    .line 1037
    .line 1038
    goto :goto_2c

    .line 1039
    :cond_36
    move-object v14, v2

    .line 1040
    move-object/from16 v27, v3

    .line 1041
    .line 1042
    const/4 v8, 0x0

    .line 1043
    const/16 v42, 0x0

    .line 1044
    .line 1045
    const/16 v44, 0x0

    .line 1046
    .line 1047
    :goto_2c
    add-long v49, v23, v25

    .line 1048
    .line 1049
    iget-wide v2, v7, Lq10;->k:J

    .line 1050
    .line 1051
    add-long v51, v49, v2

    .line 1052
    .line 1053
    iget v0, v6, Ls10;->j:I

    .line 1054
    .line 1055
    iget v2, v7, Lq10;->l:I

    .line 1056
    .line 1057
    add-int/2addr v0, v2

    .line 1058
    if-eqz v10, :cond_3b

    .line 1059
    .line 1060
    iget-object v2, v10, Li10;->q:Lam;

    .line 1061
    .line 1062
    if-eq v8, v2, :cond_38

    .line 1063
    .line 1064
    if-eqz v8, :cond_37

    .line 1065
    .line 1066
    if-eqz v2, :cond_37

    .line 1067
    .line 1068
    iget-object v3, v8, Lam;->a:Landroid/net/Uri;

    .line 1069
    .line 1070
    iget-object v6, v2, Lam;->a:Landroid/net/Uri;

    .line 1071
    .line 1072
    invoke-virtual {v3, v6}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    .line 1073
    .line 1074
    .line 1075
    move-result v3

    .line 1076
    if-eqz v3, :cond_37

    .line 1077
    .line 1078
    iget-wide v11, v8, Lam;->e:J

    .line 1079
    .line 1080
    iget-wide v2, v2, Lam;->e:J

    .line 1081
    .line 1082
    cmp-long v2, v11, v2

    .line 1083
    .line 1084
    if-nez v2, :cond_37

    .line 1085
    .line 1086
    goto :goto_2d

    .line 1087
    :cond_37
    const/4 v2, 0x0

    .line 1088
    goto :goto_2e

    .line 1089
    :cond_38
    :goto_2d
    const/4 v2, 0x1

    .line 1090
    :goto_2e
    iget-object v3, v10, Li10;->m:Landroid/net/Uri;

    .line 1091
    .line 1092
    invoke-virtual {v5, v3}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    .line 1093
    .line 1094
    .line 1095
    move-result v3

    .line 1096
    if-eqz v3, :cond_39

    .line 1097
    .line 1098
    iget-boolean v3, v10, Li10;->H:Z

    .line 1099
    .line 1100
    if-eqz v3, :cond_39

    .line 1101
    .line 1102
    const/4 v3, 0x1

    .line 1103
    goto :goto_2f

    .line 1104
    :cond_39
    const/4 v3, 0x0

    .line 1105
    :goto_2f
    iget-object v6, v10, Li10;->y:Lb40;

    .line 1106
    .line 1107
    iget-object v9, v10, Li10;->z:Lij0;

    .line 1108
    .line 1109
    if-eqz v2, :cond_3a

    .line 1110
    .line 1111
    if-eqz v3, :cond_3a

    .line 1112
    .line 1113
    iget-boolean v2, v10, Li10;->J:Z

    .line 1114
    .line 1115
    if-nez v2, :cond_3a

    .line 1116
    .line 1117
    iget v2, v10, Li10;->l:I

    .line 1118
    .line 1119
    if-ne v2, v0, :cond_3a

    .line 1120
    .line 1121
    iget-object v15, v10, Li10;->C:Lae;

    .line 1122
    .line 1123
    goto :goto_30

    .line 1124
    :cond_3a
    const/4 v15, 0x0

    .line 1125
    :goto_30
    move-object/from16 v62, v15

    .line 1126
    .line 1127
    :goto_31
    move-object/from16 v63, v6

    .line 1128
    .line 1129
    move-object/from16 v64, v9

    .line 1130
    .line 1131
    goto :goto_32

    .line 1132
    :cond_3b
    new-instance v6, Lb40;

    .line 1133
    .line 1134
    const/4 v2, 0x0

    .line 1135
    invoke-direct {v6, v2}, Lb40;-><init>(La40;)V

    .line 1136
    .line 1137
    .line 1138
    new-instance v9, Lij0;

    .line 1139
    .line 1140
    const/16 v3, 0xa

    .line 1141
    .line 1142
    invoke-direct {v9, v3}, Lij0;-><init>(I)V

    .line 1143
    .line 1144
    .line 1145
    move-object/from16 v62, v2

    .line 1146
    .line 1147
    goto :goto_31

    .line 1148
    :goto_32
    new-instance v36, Li10;

    .line 1149
    .line 1150
    iget-wide v2, v1, Lf10;->b:J

    .line 1151
    .line 1152
    iget v1, v1, Lf10;->c:I

    .line 1153
    .line 1154
    const/16 v19, 0x1

    .line 1155
    .line 1156
    xor-int/lit8 v56, v22, 0x1

    .line 1157
    .line 1158
    iget-boolean v6, v7, Lq10;->s:Z

    .line 1159
    .line 1160
    move-object/from16 v9, v27

    .line 1161
    .line 1162
    iget-object v9, v9, Lor1;->j:Ljava/lang/Object;

    .line 1163
    .line 1164
    check-cast v9, Landroid/util/SparseArray;

    .line 1165
    .line 1166
    invoke-virtual {v9, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 1167
    .line 1168
    .line 1169
    move-result-object v10

    .line 1170
    check-cast v10, Lby0;

    .line 1171
    .line 1172
    if-nez v10, :cond_3c

    .line 1173
    .line 1174
    new-instance v10, Lby0;

    .line 1175
    .line 1176
    const-wide v11, 0x7ffffffffffffffeL

    .line 1177
    .line 1178
    .line 1179
    .line 1180
    .line 1181
    invoke-direct {v10, v11, v12}, Lby0;-><init>(J)V

    .line 1182
    .line 1183
    .line 1184
    invoke-virtual {v9, v0, v10}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1185
    .line 1186
    .line 1187
    :cond_3c
    move-object/from16 v60, v10

    .line 1188
    .line 1189
    iget-object v7, v7, Lq10;->n:Lgq;

    .line 1190
    .line 1191
    move/from16 v57, v0

    .line 1192
    .line 1193
    move/from16 v55, v1

    .line 1194
    .line 1195
    move-wide/from16 v53, v2

    .line 1196
    .line 1197
    move-object/from16 v67, v4

    .line 1198
    .line 1199
    move-object/from16 v45, v5

    .line 1200
    .line 1201
    move/from16 v58, v6

    .line 1202
    .line 1203
    move-object/from16 v61, v7

    .line 1204
    .line 1205
    move-object/from16 v43, v8

    .line 1206
    .line 1207
    invoke-direct/range {v36 .. v68}, Li10;-><init>(Li;Lxl;Lam;Llw;ZLxl;Lam;ZLandroid/net/Uri;Ljava/util/List;ILjava/lang/Object;JJJIZIZZLby0;Lgq;Lae;Lb40;Lij0;ZZLsk0;Ljava/lang/String;)V

    .line 1208
    .line 1209
    .line 1210
    move-object/from16 v0, v36

    .line 1211
    .line 1212
    iput-object v0, v14, Ln7;->j:Ljava/lang/Object;

    .line 1213
    .line 1214
    :goto_33
    iget-boolean v0, v14, Ln7;->c:Z

    .line 1215
    .line 1216
    iget-object v1, v14, Ln7;->j:Ljava/lang/Object;

    .line 1217
    .line 1218
    check-cast v1, Lng;

    .line 1219
    .line 1220
    iget-object v2, v14, Ln7;->k:Ljava/lang/Object;

    .line 1221
    .line 1222
    check-cast v2, Landroid/net/Uri;

    .line 1223
    .line 1224
    move-object/from16 v3, p0

    .line 1225
    .line 1226
    if-eqz v1, :cond_3d

    .line 1227
    .line 1228
    iget-wide v4, v3, Lk20;->c0:J

    .line 1229
    .line 1230
    const-wide/high16 v6, -0x8000000000000000L

    .line 1231
    .line 1232
    cmp-long v6, v4, v6

    .line 1233
    .line 1234
    if-eqz v6, :cond_3d

    .line 1235
    .line 1236
    iget-wide v6, v1, Lng;->g:J

    .line 1237
    .line 1238
    cmp-long v4, v6, v4

    .line 1239
    .line 1240
    if-ltz v4, :cond_3d

    .line 1241
    .line 1242
    const/4 v4, 0x1

    .line 1243
    goto :goto_34

    .line 1244
    :cond_3d
    const/4 v4, 0x0

    .line 1245
    :goto_34
    if-nez v0, :cond_49

    .line 1246
    .line 1247
    if-eqz v4, :cond_3e

    .line 1248
    .line 1249
    move-wide/from16 v5, v16

    .line 1250
    .line 1251
    :goto_35
    const/4 v14, 0x1

    .line 1252
    goto/16 :goto_3b

    .line 1253
    .line 1254
    :cond_3e
    if-nez v1, :cond_40

    .line 1255
    .line 1256
    if-eqz v2, :cond_3f

    .line 1257
    .line 1258
    iget-object v0, v3, Lk20;->k:Lup0;

    .line 1259
    .line 1260
    iget-object v0, v0, Lup0;->j:Ljava/lang/Object;

    .line 1261
    .line 1262
    check-cast v0, Lj10;

    .line 1263
    .line 1264
    iget-object v0, v0, Lj10;->j:Lon;

    .line 1265
    .line 1266
    iget-object v0, v0, Lon;->l:Ljava/util/HashMap;

    .line 1267
    .line 1268
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1269
    .line 1270
    .line 1271
    move-result-object v0

    .line 1272
    check-cast v0, Lnn;

    .line 1273
    .line 1274
    if-eqz v0, :cond_3f

    .line 1275
    .line 1276
    const/4 v14, 0x1

    .line 1277
    invoke-static {v0, v2, v14}, Lnn;->b(Lnn;Landroid/net/Uri;Z)V

    .line 1278
    .line 1279
    .line 1280
    const/16 v18, 0x0

    .line 1281
    .line 1282
    return v18

    .line 1283
    :cond_3f
    const/16 v18, 0x0

    .line 1284
    .line 1285
    goto/16 :goto_3c

    .line 1286
    .line 1287
    :cond_40
    instance-of v0, v1, Li10;

    .line 1288
    .line 1289
    if-eqz v0, :cond_48

    .line 1290
    .line 1291
    move-object v0, v1

    .line 1292
    check-cast v0, Li10;

    .line 1293
    .line 1294
    invoke-virtual/range {v21 .. v21}, Ljava/util/ArrayList;->isEmpty()Z

    .line 1295
    .line 1296
    .line 1297
    move-result v2

    .line 1298
    if-eqz v2, :cond_42

    .line 1299
    .line 1300
    :cond_41
    move-object/from16 v4, v21

    .line 1301
    .line 1302
    goto :goto_38

    .line 1303
    :cond_42
    invoke-virtual {v3}, Lk20;->B()Li10;

    .line 1304
    .line 1305
    .line 1306
    move-result-object v2

    .line 1307
    invoke-virtual {v2}, Li10;->f()Z

    .line 1308
    .line 1309
    .line 1310
    move-result v2

    .line 1311
    if-nez v2, :cond_43

    .line 1312
    .line 1313
    invoke-virtual/range {v21 .. v21}, Ljava/util/ArrayList;->size()I

    .line 1314
    .line 1315
    .line 1316
    move-result v2

    .line 1317
    const/16 v19, 0x1

    .line 1318
    .line 1319
    add-int/lit8 v2, v2, -0x1

    .line 1320
    .line 1321
    invoke-virtual {v3, v2}, Lk20;->A(I)V

    .line 1322
    .line 1323
    .line 1324
    goto :goto_36

    .line 1325
    :cond_43
    const/16 v19, 0x1

    .line 1326
    .line 1327
    :goto_36
    iget-boolean v2, v0, Li10;->n:Z

    .line 1328
    .line 1329
    if-eqz v2, :cond_41

    .line 1330
    .line 1331
    iget-boolean v2, v0, Li10;->L:Z

    .line 1332
    .line 1333
    if-eqz v2, :cond_41

    .line 1334
    .line 1335
    invoke-virtual/range {v21 .. v21}, Ljava/util/ArrayList;->size()I

    .line 1336
    .line 1337
    .line 1338
    move-result v2

    .line 1339
    add-int/lit8 v2, v2, -0x1

    .line 1340
    .line 1341
    :goto_37
    if-ltz v2, :cond_41

    .line 1342
    .line 1343
    move-object/from16 v4, v21

    .line 1344
    .line 1345
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1346
    .line 1347
    .line 1348
    move-result-object v5

    .line 1349
    check-cast v5, Li10;

    .line 1350
    .line 1351
    iget-wide v5, v5, Lng;->g:J

    .line 1352
    .line 1353
    iget-wide v7, v0, Lng;->g:J

    .line 1354
    .line 1355
    cmp-long v5, v5, v7

    .line 1356
    .line 1357
    if-gez v5, :cond_44

    .line 1358
    .line 1359
    goto :goto_38

    .line 1360
    :cond_44
    if-nez v5, :cond_45

    .line 1361
    .line 1362
    invoke-virtual {v3, v2}, Lk20;->e(I)Z

    .line 1363
    .line 1364
    .line 1365
    move-result v5

    .line 1366
    if-eqz v5, :cond_45

    .line 1367
    .line 1368
    invoke-virtual {v3, v2}, Lk20;->A(I)V

    .line 1369
    .line 1370
    .line 1371
    const/4 v15, 0x0

    .line 1372
    iput-boolean v15, v0, Li10;->L:Z

    .line 1373
    .line 1374
    goto :goto_38

    .line 1375
    :cond_45
    add-int/lit8 v2, v2, -0x1

    .line 1376
    .line 1377
    move-object/from16 v21, v4

    .line 1378
    .line 1379
    goto :goto_37

    .line 1380
    :goto_38
    iput-object v0, v3, Lk20;->g0:Li10;

    .line 1381
    .line 1382
    iget-object v2, v0, Lng;->d:Llw;

    .line 1383
    .line 1384
    iput-object v2, v3, Lk20;->N:Llw;

    .line 1385
    .line 1386
    move-wide/from16 v5, v16

    .line 1387
    .line 1388
    iput-wide v5, v3, Lk20;->Y:J

    .line 1389
    .line 1390
    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1391
    .line 1392
    .line 1393
    invoke-static {}, Lv40;->i()Lr40;

    .line 1394
    .line 1395
    .line 1396
    move-result-object v2

    .line 1397
    iget-object v4, v3, Lk20;->D:[Lj20;

    .line 1398
    .line 1399
    array-length v5, v4

    .line 1400
    const/4 v6, 0x0

    .line 1401
    :goto_39
    if-ge v6, v5, :cond_46

    .line 1402
    .line 1403
    aget-object v7, v4, v6

    .line 1404
    .line 1405
    iget v8, v7, Lj20;->q:I

    .line 1406
    .line 1407
    iget v7, v7, Lj20;->p:I

    .line 1408
    .line 1409
    add-int/2addr v8, v7

    .line 1410
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1411
    .line 1412
    .line 1413
    move-result-object v7

    .line 1414
    invoke-virtual {v2, v7}, Ln40;->b(Ljava/lang/Object;)V

    .line 1415
    .line 1416
    .line 1417
    add-int/lit8 v6, v6, 0x1

    .line 1418
    .line 1419
    goto :goto_39

    .line 1420
    :cond_46
    invoke-virtual {v2}, Lr40;->f()Lzn0;

    .line 1421
    .line 1422
    .line 1423
    move-result-object v2

    .line 1424
    iput-object v3, v0, Li10;->D:Lk20;

    .line 1425
    .line 1426
    iput-object v2, v0, Li10;->I:Lv40;

    .line 1427
    .line 1428
    iget-object v2, v3, Lk20;->D:[Lj20;

    .line 1429
    .line 1430
    array-length v4, v2

    .line 1431
    const/4 v5, 0x0

    .line 1432
    :goto_3a
    if-ge v5, v4, :cond_48

    .line 1433
    .line 1434
    aget-object v6, v2, v5

    .line 1435
    .line 1436
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1437
    .line 1438
    .line 1439
    iget v7, v0, Li10;->k:I

    .line 1440
    .line 1441
    int-to-long v7, v7

    .line 1442
    iput-wide v7, v6, Lj20;->F:J

    .line 1443
    .line 1444
    iget-boolean v7, v0, Li10;->L:Z

    .line 1445
    .line 1446
    if-eqz v7, :cond_47

    .line 1447
    .line 1448
    const/4 v14, 0x1

    .line 1449
    iput-boolean v14, v6, Lj20;->J:Z

    .line 1450
    .line 1451
    :cond_47
    add-int/lit8 v5, v5, 0x1

    .line 1452
    .line 1453
    goto :goto_3a

    .line 1454
    :cond_48
    iput-object v1, v3, Lk20;->C:Lng;

    .line 1455
    .line 1456
    iget-object v0, v3, Lk20;->q:Ltm2;

    .line 1457
    .line 1458
    iget v2, v1, Lng;->c:I

    .line 1459
    .line 1460
    invoke-virtual {v0, v2}, Ltm2;->j(I)I

    .line 1461
    .line 1462
    .line 1463
    move-result v0

    .line 1464
    move-object/from16 v2, v20

    .line 1465
    .line 1466
    invoke-virtual {v2, v1, v3, v0}, Lv6;->H(Lq80;Lo80;I)V

    .line 1467
    .line 1468
    .line 1469
    const/4 v14, 0x1

    .line 1470
    return v14

    .line 1471
    :cond_49
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    .line 1472
    .line 1473
    .line 1474
    .line 1475
    .line 1476
    goto/16 :goto_35

    .line 1477
    .line 1478
    :goto_3b
    iput-wide v5, v3, Lk20;->Y:J

    .line 1479
    .line 1480
    iput-boolean v14, v3, Lk20;->b0:Z

    .line 1481
    .line 1482
    return v14

    .line 1483
    :cond_4a
    move/from16 v18, v5

    .line 1484
    .line 1485
    :goto_3c
    return v18
.end method

.method public final p()J
    .locals 7

    .line 1
    iget-boolean v0, p0, Lk20;->b0:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const-wide/high16 v0, -0x8000000000000000L

    .line 6
    .line 7
    return-wide v0

    .line 8
    :cond_0
    invoke-virtual {p0}, Lk20;->D()Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    if-eqz v0, :cond_1

    .line 13
    .line 14
    iget-wide v0, p0, Lk20;->Y:J

    .line 15
    .line 16
    return-wide v0

    .line 17
    :cond_1
    iget-wide v0, p0, Lk20;->X:J

    .line 18
    .line 19
    invoke-virtual {p0}, Lk20;->B()Li10;

    .line 20
    .line 21
    .line 22
    move-result-object v2

    .line 23
    iget-boolean v3, v2, Li10;->H:Z

    .line 24
    .line 25
    if-eqz v3, :cond_2

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_2
    iget-object v2, p0, Lk20;->v:Ljava/util/ArrayList;

    .line 29
    .line 30
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 31
    .line 32
    .line 33
    move-result v2

    .line 34
    const/4 v3, 0x1

    .line 35
    if-le v2, v3, :cond_3

    .line 36
    .line 37
    iget-object v2, p0, Lk20;->v:Ljava/util/ArrayList;

    .line 38
    .line 39
    const/4 v3, 0x2

    .line 40
    invoke-static {v3, v2}, Lqt0;->h(ILjava/util/ArrayList;)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v2

    .line 44
    check-cast v2, Li10;

    .line 45
    .line 46
    goto :goto_0

    .line 47
    :cond_3
    const/4 v2, 0x0

    .line 48
    :goto_0
    if-eqz v2, :cond_4

    .line 49
    .line 50
    iget-wide v2, v2, Lng;->h:J

    .line 51
    .line 52
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    .line 53
    .line 54
    .line 55
    move-result-wide v0

    .line 56
    :cond_4
    iget-boolean v2, p0, Lk20;->K:Z

    .line 57
    .line 58
    if-eqz v2, :cond_5

    .line 59
    .line 60
    iget-object p0, p0, Lk20;->D:[Lj20;

    .line 61
    .line 62
    array-length v2, p0

    .line 63
    const/4 v3, 0x0

    .line 64
    :goto_1
    if-ge v3, v2, :cond_5

    .line 65
    .line 66
    aget-object v4, p0, v3

    .line 67
    .line 68
    monitor-enter v4

    .line 69
    :try_start_0
    iget-wide v5, v4, Lj20;->w:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 70
    .line 71
    monitor-exit v4

    .line 72
    invoke-static {v0, v1, v5, v6}, Ljava/lang/Math;->max(JJ)J

    .line 73
    .line 74
    .line 75
    move-result-wide v0

    .line 76
    add-int/lit8 v3, v3, 0x1

    .line 77
    .line 78
    goto :goto_1

    .line 79
    :catchall_0
    move-exception p0

    .line 80
    :try_start_1
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 81
    throw p0

    .line 82
    :cond_5
    return-wide v0
.end method

.method public final q(Lq80;JJ)V
    .locals 10

    .line 1
    check-cast p1, Lng;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    iput-object v0, p0, Lk20;->C:Lng;

    .line 5
    .line 6
    instance-of v0, p1, Lc10;

    .line 7
    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    move-object v0, p1

    .line 11
    check-cast v0, Lc10;

    .line 12
    .line 13
    iget-object v1, v0, Lc10;->j:[B

    .line 14
    .line 15
    iget-object v2, p0, Lk20;->l:Lg10;

    .line 16
    .line 17
    iput-object v1, v2, Lg10;->n:[B

    .line 18
    .line 19
    iget-object v1, v2, Lg10;->k:Ly31;

    .line 20
    .line 21
    iget-object v2, v0, Lng;->b:Lam;

    .line 22
    .line 23
    iget-object v2, v2, Lam;->a:Landroid/net/Uri;

    .line 24
    .line 25
    iget-object v0, v0, Lc10;->l:[B

    .line 26
    .line 27
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 28
    .line 29
    .line 30
    iget-object v1, v1, Ly31;->j:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast v1, Lax;

    .line 33
    .line 34
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 35
    .line 36
    .line 37
    invoke-virtual {v1, v2, v0}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    check-cast v0, [B

    .line 42
    .line 43
    :cond_0
    new-instance v1, Lm80;

    .line 44
    .line 45
    iget-wide v2, p1, Lng;->a:J

    .line 46
    .line 47
    iget-object v4, p1, Lng;->b:Lam;

    .line 48
    .line 49
    move-wide v5, p2

    .line 50
    invoke-direct/range {v1 .. v6}, Lm80;-><init>(JLam;J)V

    .line 51
    .line 52
    .line 53
    iget-object p2, p1, Lng;->i:Liu0;

    .line 54
    .line 55
    iget-object p3, p2, Liu0;->c:Landroid/net/Uri;

    .line 56
    .line 57
    iput-object p3, v1, Lm80;->d:Landroid/net/Uri;

    .line 58
    .line 59
    iget-object p3, p2, Liu0;->d:Ljava/util/Map;

    .line 60
    .line 61
    iput-object p3, v1, Lm80;->e:Ljava/util/Map;

    .line 62
    .line 63
    iput-wide p4, v1, Lm80;->f:J

    .line 64
    .line 65
    iget-wide p2, p2, Liu0;->b:J

    .line 66
    .line 67
    iput-wide p2, v1, Lm80;->g:J

    .line 68
    .line 69
    new-instance p2, Ln80;

    .line 70
    .line 71
    invoke-direct {p2, v1}, Ln80;-><init>(Lm80;)V

    .line 72
    .line 73
    .line 74
    iget-object p3, p0, Lk20;->q:Ltm2;

    .line 75
    .line 76
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 77
    .line 78
    .line 79
    iget v1, p1, Lng;->c:I

    .line 80
    .line 81
    iget-object v3, p1, Lng;->d:Llw;

    .line 82
    .line 83
    iget v4, p1, Lng;->e:I

    .line 84
    .line 85
    iget-object v5, p1, Lng;->f:Ljava/lang/Object;

    .line 86
    .line 87
    iget-wide p3, p1, Lng;->g:J

    .line 88
    .line 89
    iget-wide v6, p1, Lng;->h:J

    .line 90
    .line 91
    new-instance v0, Lbd0;

    .line 92
    .line 93
    invoke-static {p3, p4}, Lb11;->T(J)J

    .line 94
    .line 95
    .line 96
    move-result-wide p3

    .line 97
    invoke-static {v6, v7}, Lb11;->T(J)J

    .line 98
    .line 99
    .line 100
    move-result-wide v8

    .line 101
    iget v2, p0, Lk20;->j:I

    .line 102
    .line 103
    move-wide v6, p3

    .line 104
    invoke-direct/range {v0 .. v9}, Lbd0;-><init>(IILlw;ILjava/lang/Object;JJ)V

    .line 105
    .line 106
    .line 107
    new-instance p1, Lod0;

    .line 108
    .line 109
    const/4 p3, 0x0

    .line 110
    iget-object p4, p0, Lk20;->s:Ljq;

    .line 111
    .line 112
    invoke-direct {p1, p4, p2, v0, p3}, Lod0;-><init>(Ljq;Ln80;Lbd0;I)V

    .line 113
    .line 114
    .line 115
    invoke-virtual {p4, p1}, Ljq;->a(Lkj;)V

    .line 116
    .line 117
    .line 118
    iget-boolean p1, p0, Lk20;->L:Z

    .line 119
    .line 120
    if-nez p1, :cond_1

    .line 121
    .line 122
    new-instance p1, Ls80;

    .line 123
    .line 124
    invoke-direct {p1}, Ls80;-><init>()V

    .line 125
    .line 126
    .line 127
    iget-wide p2, p0, Lk20;->X:J

    .line 128
    .line 129
    iput-wide p2, p1, Ls80;->a:J

    .line 130
    .line 131
    new-instance p2, Lt80;

    .line 132
    .line 133
    invoke-direct {p2, p1}, Lt80;-><init>(Ls80;)V

    .line 134
    .line 135
    .line 136
    invoke-virtual {p0, p2}, Lk20;->o(Lt80;)Z

    .line 137
    .line 138
    .line 139
    return-void

    .line 140
    :cond_1
    iget-object p1, p0, Lk20;->k:Lup0;

    .line 141
    .line 142
    invoke-virtual {p1, p0}, Lup0;->c(Les0;)V

    .line 143
    .line 144
    .line 145
    return-void
.end method

.method public final s(Lwr0;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final v(Lq80;JJLjava/io/IOException;I)Ll80;
    .locals 30

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v5, p6

    .line 4
    .line 5
    move-object/from16 v1, p1

    .line 6
    .line 7
    check-cast v1, Lng;

    .line 8
    .line 9
    iget-object v2, v0, Lk20;->l:Lg10;

    .line 10
    .line 11
    iget-object v3, v2, Lg10;->h:Lh10;

    .line 12
    .line 13
    instance-of v4, v1, Li10;

    .line 14
    .line 15
    if-eqz v4, :cond_1

    .line 16
    .line 17
    move-object v6, v1

    .line 18
    check-cast v6, Li10;

    .line 19
    .line 20
    invoke-virtual {v6}, Li10;->f()Z

    .line 21
    .line 22
    .line 23
    move-result v6

    .line 24
    if-nez v6, :cond_1

    .line 25
    .line 26
    instance-of v6, v5, Ls20;

    .line 27
    .line 28
    if-eqz v6, :cond_1

    .line 29
    .line 30
    move-object v6, v5

    .line 31
    check-cast v6, Ls20;

    .line 32
    .line 33
    iget v6, v6, Ls20;->k:I

    .line 34
    .line 35
    const/16 v7, 0x19a

    .line 36
    .line 37
    if-eq v6, v7, :cond_0

    .line 38
    .line 39
    const/16 v7, 0x194

    .line 40
    .line 41
    if-ne v6, v7, :cond_1

    .line 42
    .line 43
    :cond_0
    sget-object v0, Lv6;->o:Ll80;

    .line 44
    .line 45
    return-object v0

    .line 46
    :cond_1
    iget-object v6, v1, Lng;->i:Liu0;

    .line 47
    .line 48
    iget-wide v7, v1, Lng;->h:J

    .line 49
    .line 50
    iget-wide v9, v1, Lng;->g:J

    .line 51
    .line 52
    iget-wide v11, v6, Liu0;->b:J

    .line 53
    .line 54
    new-instance v13, Lm80;

    .line 55
    .line 56
    iget-wide v14, v1, Lng;->a:J

    .line 57
    .line 58
    iget-object v6, v1, Lng;->b:Lam;

    .line 59
    .line 60
    move-wide/from16 v17, p2

    .line 61
    .line 62
    move-object/from16 v16, v6

    .line 63
    .line 64
    invoke-direct/range {v13 .. v18}, Lm80;-><init>(JLam;J)V

    .line 65
    .line 66
    .line 67
    iget-object v6, v1, Lng;->i:Liu0;

    .line 68
    .line 69
    iget-object v14, v6, Liu0;->c:Landroid/net/Uri;

    .line 70
    .line 71
    iput-object v14, v13, Lm80;->d:Landroid/net/Uri;

    .line 72
    .line 73
    iget-object v6, v6, Liu0;->d:Ljava/util/Map;

    .line 74
    .line 75
    iput-object v6, v13, Lm80;->e:Ljava/util/Map;

    .line 76
    .line 77
    move-wide/from16 v14, p4

    .line 78
    .line 79
    iput-wide v14, v13, Lm80;->f:J

    .line 80
    .line 81
    iput-wide v11, v13, Lm80;->g:J

    .line 82
    .line 83
    new-instance v6, Ln80;

    .line 84
    .line 85
    invoke-direct {v6, v13}, Ln80;-><init>(Lm80;)V

    .line 86
    .line 87
    .line 88
    invoke-static {v9, v10}, Lb11;->T(J)J

    .line 89
    .line 90
    .line 91
    invoke-static {v7, v8}, Lb11;->T(J)J

    .line 92
    .line 93
    .line 94
    new-instance v13, Lp3;

    .line 95
    .line 96
    const/4 v14, 0x2

    .line 97
    move/from16 v15, p7

    .line 98
    .line 99
    invoke-direct {v13, v15, v14, v5}, Lp3;-><init>(IILjava/lang/Object;)V

    .line 100
    .line 101
    .line 102
    instance-of v15, v1, Li10;

    .line 103
    .line 104
    if-eqz v15, :cond_2

    .line 105
    .line 106
    move-object v14, v1

    .line 107
    check-cast v14, Li10;

    .line 108
    .line 109
    iget-object v14, v14, Li10;->m:Landroid/net/Uri;

    .line 110
    .line 111
    invoke-virtual {v2, v14}, Lg10;->a(Landroid/net/Uri;)Lk80;

    .line 112
    .line 113
    .line 114
    move-result-object v14

    .line 115
    move-object/from16 p4, v14

    .line 116
    .line 117
    move v14, v4

    .line 118
    move-object/from16 v4, p4

    .line 119
    .line 120
    move-object/from16 p4, v6

    .line 121
    .line 122
    goto :goto_1

    .line 123
    :cond_2
    move v14, v4

    .line 124
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 125
    .line 126
    .line 127
    move-result-wide v4

    .line 128
    move-object/from16 p4, v6

    .line 129
    .line 130
    iget-object v6, v2, Lg10;->s:Lzc;

    .line 131
    .line 132
    iget-object v6, v6, Lzc;->c:[I

    .line 133
    .line 134
    array-length v6, v6

    .line 135
    move/from16 v20, v6

    .line 136
    .line 137
    if-eqz v3, :cond_3

    .line 138
    .line 139
    iget-boolean v6, v3, Lh10;->k:Z

    .line 140
    .line 141
    if-eqz v6, :cond_3

    .line 142
    .line 143
    const/4 v6, 0x1

    .line 144
    goto :goto_0

    .line 145
    :cond_3
    const/4 v6, 0x0

    .line 146
    :goto_0
    new-instance v16, Lk80;

    .line 147
    .line 148
    const/16 v19, 0x0

    .line 149
    .line 150
    invoke-virtual {v2, v4, v5, v6}, Lg10;->d(JZ)I

    .line 151
    .line 152
    .line 153
    move-result v21

    .line 154
    const/16 v18, 0x1

    .line 155
    .line 156
    move/from16 v17, v6

    .line 157
    .line 158
    invoke-direct/range {v16 .. v21}, Lk80;-><init>(ZIIII)V

    .line 159
    .line 160
    .line 161
    move-object/from16 v4, v16

    .line 162
    .line 163
    :goto_1
    iget-object v5, v0, Lk20;->q:Ltm2;

    .line 164
    .line 165
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 166
    .line 167
    .line 168
    invoke-static {v4, v13}, Ltm2;->h(Lk80;Lp3;)Ll80;

    .line 169
    .line 170
    .line 171
    move-result-object v4

    .line 172
    if-nez v4, :cond_4

    .line 173
    .line 174
    move-wide/from16 v18, v7

    .line 175
    .line 176
    const/4 v6, 0x0

    .line 177
    :goto_2
    const/4 v7, 0x0

    .line 178
    goto/16 :goto_7

    .line 179
    .line 180
    :cond_4
    iget v6, v4, Ll80;->a:I

    .line 181
    .line 182
    const/16 p5, 0x0

    .line 183
    .line 184
    if-eqz v3, :cond_5

    .line 185
    .line 186
    iget-boolean v5, v3, Lh10;->k:Z

    .line 187
    .line 188
    if-eqz v5, :cond_5

    .line 189
    .line 190
    goto :goto_3

    .line 191
    :cond_5
    move-object/from16 v3, p5

    .line 192
    .line 193
    :goto_3
    iget-wide v4, v4, Ll80;->b:J

    .line 194
    .line 195
    move-wide/from16 v18, v7

    .line 196
    .line 197
    const/4 v7, 0x1

    .line 198
    if-eq v6, v7, :cond_a

    .line 199
    .line 200
    const/4 v7, 0x2

    .line 201
    if-ne v6, v7, :cond_9

    .line 202
    .line 203
    iget-object v3, v2, Lg10;->i:Lyy0;

    .line 204
    .line 205
    iget-object v6, v1, Lng;->d:Llw;

    .line 206
    .line 207
    invoke-virtual {v3, v6}, Lyy0;->a(Llw;)I

    .line 208
    .line 209
    .line 210
    move-result v3

    .line 211
    const/4 v6, -0x1

    .line 212
    if-ne v3, v6, :cond_7

    .line 213
    .line 214
    :cond_6
    :goto_4
    move-object/from16 v6, p5

    .line 215
    .line 216
    goto :goto_2

    .line 217
    :cond_7
    iget-object v7, v2, Lg10;->s:Lzc;

    .line 218
    .line 219
    invoke-virtual {v7, v3}, Lzc;->h(I)I

    .line 220
    .line 221
    .line 222
    move-result v3

    .line 223
    if-ne v3, v6, :cond_8

    .line 224
    .line 225
    goto :goto_4

    .line 226
    :cond_8
    iget-object v2, v2, Lg10;->s:Lzc;

    .line 227
    .line 228
    invoke-virtual {v2, v3, v4, v5}, Lzc;->d(IJ)Z

    .line 229
    .line 230
    .line 231
    move-result v2

    .line 232
    :goto_5
    move-object/from16 v6, p5

    .line 233
    .line 234
    :goto_6
    move v7, v2

    .line 235
    goto :goto_7

    .line 236
    :cond_9
    const-string v0, "Invalid fallback selection type: "

    .line 237
    .line 238
    invoke-static {v6, v0}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 239
    .line 240
    .line 241
    move-result-object v0

    .line 242
    invoke-static {v0}, Loy;->i(Ljava/lang/String;)V

    .line 243
    .line 244
    .line 245
    return-object p5

    .line 246
    :cond_a
    if-eqz v3, :cond_b

    .line 247
    .line 248
    iget-object v2, v2, Lg10;->s:Lzc;

    .line 249
    .line 250
    iget-object v2, v2, Lzc;->e:[J

    .line 251
    .line 252
    const-wide/16 v6, 0x0

    .line 253
    .line 254
    invoke-static {v2, v6, v7}, Ljava/util/Arrays;->fill([JJ)V

    .line 255
    .line 256
    .line 257
    invoke-virtual {v3, v4, v5}, Lh10;->a(J)Z

    .line 258
    .line 259
    .line 260
    move-result v2

    .line 261
    goto :goto_5

    .line 262
    :cond_b
    if-eqz v15, :cond_6

    .line 263
    .line 264
    move-object v3, v1

    .line 265
    check-cast v3, Li10;

    .line 266
    .line 267
    iget-object v2, v2, Lg10;->g:Lon;

    .line 268
    .line 269
    iget-object v3, v3, Li10;->m:Landroid/net/Uri;

    .line 270
    .line 271
    iget-object v2, v2, Lon;->l:Ljava/util/HashMap;

    .line 272
    .line 273
    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 274
    .line 275
    .line 276
    move-result-object v2

    .line 277
    check-cast v2, Lnn;

    .line 278
    .line 279
    if-eqz v2, :cond_c

    .line 280
    .line 281
    move-object/from16 v6, p5

    .line 282
    .line 283
    invoke-static {v2, v3, v4, v5, v6}, Lnn;->c(Lnn;Landroid/net/Uri;JLjava/lang/String;)Z

    .line 284
    .line 285
    .line 286
    move-result v2

    .line 287
    goto :goto_6

    .line 288
    :cond_c
    move-object/from16 v6, p5

    .line 289
    .line 290
    const/4 v2, 0x0

    .line 291
    goto :goto_6

    .line 292
    :goto_7
    if-eqz v7, :cond_10

    .line 293
    .line 294
    if-eqz v14, :cond_e

    .line 295
    .line 296
    const-wide/16 v16, 0x0

    .line 297
    .line 298
    cmp-long v2, v11, v16

    .line 299
    .line 300
    if-nez v2, :cond_e

    .line 301
    .line 302
    iget-object v2, v0, Lk20;->v:Ljava/util/ArrayList;

    .line 303
    .line 304
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 305
    .line 306
    .line 307
    move-result v3

    .line 308
    const/4 v4, 0x1

    .line 309
    sub-int/2addr v3, v4

    .line 310
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 311
    .line 312
    .line 313
    move-result-object v3

    .line 314
    check-cast v3, Li10;

    .line 315
    .line 316
    if-ne v3, v1, :cond_d

    .line 317
    .line 318
    const/4 v3, 0x1

    .line 319
    goto :goto_8

    .line 320
    :cond_d
    const/4 v3, 0x0

    .line 321
    :goto_8
    invoke-static {v3}, Lza2;->p(Z)V

    .line 322
    .line 323
    .line 324
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    .line 325
    .line 326
    .line 327
    move-result v3

    .line 328
    if-eqz v3, :cond_f

    .line 329
    .line 330
    iget-wide v2, v0, Lk20;->X:J

    .line 331
    .line 332
    iput-wide v2, v0, Lk20;->Y:J

    .line 333
    .line 334
    :cond_e
    const/4 v4, 0x1

    .line 335
    goto :goto_9

    .line 336
    :cond_f
    invoke-static {v2}, Lf22;->b(Ljava/lang/Iterable;)Ljava/lang/Object;

    .line 337
    .line 338
    .line 339
    move-result-object v2

    .line 340
    check-cast v2, Li10;

    .line 341
    .line 342
    const/4 v4, 0x1

    .line 343
    iput-boolean v4, v2, Li10;->J:Z

    .line 344
    .line 345
    :goto_9
    sget-object v2, Lv6;->p:Ll80;

    .line 346
    .line 347
    const/4 v8, 0x0

    .line 348
    :goto_a
    move-object v11, v2

    .line 349
    goto :goto_b

    .line 350
    :cond_10
    const/4 v4, 0x1

    .line 351
    invoke-static {v13}, Ltm2;->l(Lp3;)J

    .line 352
    .line 353
    .line 354
    move-result-wide v2

    .line 355
    const-wide v11, -0x7fffffffffffffffL    # -4.9E-324

    .line 356
    .line 357
    .line 358
    .line 359
    .line 360
    cmp-long v5, v2, v11

    .line 361
    .line 362
    if-eqz v5, :cond_11

    .line 363
    .line 364
    new-instance v5, Ll80;

    .line 365
    .line 366
    const/4 v8, 0x0

    .line 367
    invoke-direct {v5, v2, v3, v8, v4}, Ll80;-><init>(JII)V

    .line 368
    .line 369
    .line 370
    move-object v2, v5

    .line 371
    goto :goto_a

    .line 372
    :cond_11
    const/4 v8, 0x0

    .line 373
    sget-object v2, Lv6;->q:Ll80;

    .line 374
    .line 375
    goto :goto_a

    .line 376
    :goto_b
    iget v2, v11, Ll80;->a:I

    .line 377
    .line 378
    if-eqz v2, :cond_13

    .line 379
    .line 380
    if-ne v2, v4, :cond_12

    .line 381
    .line 382
    goto :goto_c

    .line 383
    :cond_12
    move v14, v8

    .line 384
    goto :goto_d

    .line 385
    :cond_13
    :goto_c
    move v14, v4

    .line 386
    :goto_d
    move-object v2, v6

    .line 387
    xor-int/lit8 v6, v14, 0x1

    .line 388
    .line 389
    iget v3, v1, Lng;->c:I

    .line 390
    .line 391
    iget-object v4, v1, Lng;->d:Llw;

    .line 392
    .line 393
    iget v5, v1, Lng;->e:I

    .line 394
    .line 395
    iget-object v1, v1, Lng;->f:Ljava/lang/Object;

    .line 396
    .line 397
    new-instance v20, Lbd0;

    .line 398
    .line 399
    invoke-static {v9, v10}, Lb11;->T(J)J

    .line 400
    .line 401
    .line 402
    move-result-wide v26

    .line 403
    invoke-static/range {v18 .. v19}, Lb11;->T(J)J

    .line 404
    .line 405
    .line 406
    move-result-wide v28

    .line 407
    iget v8, v0, Lk20;->j:I

    .line 408
    .line 409
    move-object/from16 v25, v1

    .line 410
    .line 411
    move/from16 v21, v3

    .line 412
    .line 413
    move-object/from16 v23, v4

    .line 414
    .line 415
    move/from16 v24, v5

    .line 416
    .line 417
    move/from16 v22, v8

    .line 418
    .line 419
    invoke-direct/range {v20 .. v29}, Lbd0;-><init>(IILlw;ILjava/lang/Object;JJ)V

    .line 420
    .line 421
    .line 422
    new-instance v1, Lpd0;

    .line 423
    .line 424
    move-object v3, v2

    .line 425
    iget-object v2, v0, Lk20;->s:Ljq;

    .line 426
    .line 427
    move-object/from16 v5, p6

    .line 428
    .line 429
    move-object v8, v3

    .line 430
    move-object/from16 v4, v20

    .line 431
    .line 432
    move-object/from16 v3, p4

    .line 433
    .line 434
    invoke-direct/range {v1 .. v6}, Lpd0;-><init>(Ljq;Ln80;Lbd0;Ljava/io/IOException;Z)V

    .line 435
    .line 436
    .line 437
    invoke-virtual {v2, v1}, Ljq;->a(Lkj;)V

    .line 438
    .line 439
    .line 440
    if-nez v14, :cond_14

    .line 441
    .line 442
    iput-object v8, v0, Lk20;->C:Lng;

    .line 443
    .line 444
    :cond_14
    if-eqz v7, :cond_16

    .line 445
    .line 446
    iget-boolean v1, v0, Lk20;->L:Z

    .line 447
    .line 448
    if-nez v1, :cond_15

    .line 449
    .line 450
    new-instance v1, Ls80;

    .line 451
    .line 452
    invoke-direct {v1}, Ls80;-><init>()V

    .line 453
    .line 454
    .line 455
    iget-wide v2, v0, Lk20;->X:J

    .line 456
    .line 457
    iput-wide v2, v1, Ls80;->a:J

    .line 458
    .line 459
    new-instance v2, Lt80;

    .line 460
    .line 461
    invoke-direct {v2, v1}, Lt80;-><init>(Ls80;)V

    .line 462
    .line 463
    .line 464
    invoke-virtual {v0, v2}, Lk20;->o(Lt80;)Z

    .line 465
    .line 466
    .line 467
    return-object v11

    .line 468
    :cond_15
    iget-object v1, v0, Lk20;->k:Lup0;

    .line 469
    .line 470
    invoke-virtual {v1, v0}, Lup0;->c(Les0;)V

    .line 471
    .line 472
    .line 473
    :cond_16
    return-object v11
.end method

.method public final w(J)V
    .locals 10

    .line 1
    iget-object v0, p0, Lk20;->r:Lv6;

    .line 2
    .line 3
    iget-object v1, v0, Lv6;->l:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v1, Ljava/io/IOException;

    .line 6
    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    return-void

    .line 10
    :cond_0
    invoke-virtual {p0}, Lk20;->D()Z

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    if-eqz v1, :cond_1

    .line 15
    .line 16
    goto/16 :goto_5

    .line 17
    .line 18
    :cond_1
    invoke-virtual {v0}, Lv6;->v()Z

    .line 19
    .line 20
    .line 21
    move-result v1

    .line 22
    const/4 v2, 0x0

    .line 23
    const-wide/high16 v3, -0x8000000000000000L

    .line 24
    .line 25
    iget-object v5, p0, Lk20;->l:Lg10;

    .line 26
    .line 27
    iget-object v6, p0, Lk20;->v:Ljava/util/ArrayList;

    .line 28
    .line 29
    const/4 v7, 0x1

    .line 30
    if-eqz v1, :cond_6

    .line 31
    .line 32
    iget-object p1, p0, Lk20;->C:Lng;

    .line 33
    .line 34
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 35
    .line 36
    .line 37
    instance-of p2, p1, Li10;

    .line 38
    .line 39
    if-eqz p2, :cond_2

    .line 40
    .line 41
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 42
    .line 43
    .line 44
    move-result p2

    .line 45
    sub-int/2addr p2, v7

    .line 46
    invoke-virtual {p0, p2}, Lk20;->e(I)Z

    .line 47
    .line 48
    .line 49
    move-result p2

    .line 50
    if-nez p2, :cond_2

    .line 51
    .line 52
    goto/16 :goto_5

    .line 53
    .line 54
    :cond_2
    iget-wide v6, p0, Lk20;->c0:J

    .line 55
    .line 56
    cmp-long p0, v6, v3

    .line 57
    .line 58
    if-eqz p0, :cond_4

    .line 59
    .line 60
    iget-wide p0, p1, Lng;->g:J

    .line 61
    .line 62
    cmp-long p0, p0, v6

    .line 63
    .line 64
    if-gez p0, :cond_3

    .line 65
    .line 66
    goto :goto_0

    .line 67
    :cond_3
    iget-object p0, v0, Lv6;->k:Ljava/lang/Object;

    .line 68
    .line 69
    check-cast p0, Lp80;

    .line 70
    .line 71
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 72
    .line 73
    .line 74
    invoke-virtual {p0, v2}, Lp80;->a(Z)V

    .line 75
    .line 76
    .line 77
    return-void

    .line 78
    :cond_4
    :goto_0
    iget-object p0, v5, Lg10;->o:Lcd;

    .line 79
    .line 80
    if-eqz p0, :cond_5

    .line 81
    .line 82
    goto/16 :goto_5

    .line 83
    .line 84
    :cond_5
    iget-object p0, v5, Lg10;->s:Lzc;

    .line 85
    .line 86
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 87
    .line 88
    .line 89
    return-void

    .line 90
    :cond_6
    iget-object v0, p0, Lk20;->w:Ljava/util/List;

    .line 91
    .line 92
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 93
    .line 94
    .line 95
    move-result v1

    .line 96
    :goto_1
    const/4 v8, 0x2

    .line 97
    if-lez v1, :cond_7

    .line 98
    .line 99
    add-int/lit8 v9, v1, -0x1

    .line 100
    .line 101
    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 102
    .line 103
    .line 104
    move-result-object v9

    .line 105
    check-cast v9, Li10;

    .line 106
    .line 107
    invoke-virtual {v5, v9}, Lg10;->c(Li10;)I

    .line 108
    .line 109
    .line 110
    move-result v9

    .line 111
    if-ne v9, v8, :cond_7

    .line 112
    .line 113
    add-int/lit8 v1, v1, -0x1

    .line 114
    .line 115
    goto :goto_1

    .line 116
    :cond_7
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 117
    .line 118
    .line 119
    move-result v9

    .line 120
    if-ge v1, v9, :cond_8

    .line 121
    .line 122
    invoke-virtual {p0, v1}, Lk20;->A(I)V

    .line 123
    .line 124
    .line 125
    :cond_8
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 126
    .line 127
    .line 128
    move-result v1

    .line 129
    iget-object v9, v5, Lg10;->o:Lcd;

    .line 130
    .line 131
    if-nez v9, :cond_a

    .line 132
    .line 133
    iget-object v5, v5, Lg10;->s:Lzc;

    .line 134
    .line 135
    iget-object v9, v5, Lzc;->c:[I

    .line 136
    .line 137
    array-length v9, v9

    .line 138
    if-ge v9, v8, :cond_9

    .line 139
    .line 140
    goto :goto_2

    .line 141
    :cond_9
    invoke-virtual {v5, p1, p2, v0}, Lzc;->c(JLjava/util/List;)I

    .line 142
    .line 143
    .line 144
    move-result p1

    .line 145
    goto :goto_3

    .line 146
    :cond_a
    :goto_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 147
    .line 148
    .line 149
    move-result p1

    .line 150
    :goto_3
    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    .line 151
    .line 152
    .line 153
    move-result p1

    .line 154
    iget-wide v0, p0, Lk20;->c0:J

    .line 155
    .line 156
    cmp-long p2, v0, v3

    .line 157
    .line 158
    if-eqz p2, :cond_b

    .line 159
    .line 160
    :goto_4
    if-lez p1, :cond_b

    .line 161
    .line 162
    add-int/lit8 p2, p1, -0x1

    .line 163
    .line 164
    invoke-virtual {v6, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 165
    .line 166
    .line 167
    move-result-object p2

    .line 168
    check-cast p2, Li10;

    .line 169
    .line 170
    iget-wide v0, p2, Lng;->g:J

    .line 171
    .line 172
    iget-wide v3, p0, Lk20;->c0:J

    .line 173
    .line 174
    cmp-long p2, v0, v3

    .line 175
    .line 176
    if-ltz p2, :cond_b

    .line 177
    .line 178
    add-int/lit8 p1, p1, -0x1

    .line 179
    .line 180
    move v2, v7

    .line 181
    goto :goto_4

    .line 182
    :cond_b
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 183
    .line 184
    .line 185
    move-result p2

    .line 186
    if-ge p1, p2, :cond_c

    .line 187
    .line 188
    invoke-virtual {p0, p1}, Lk20;->A(I)V

    .line 189
    .line 190
    .line 191
    :cond_c
    if-eqz v2, :cond_d

    .line 192
    .line 193
    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    iput-wide p1, p0, Lk20;->Y:J

    .line 199
    .line 200
    iput-boolean v7, p0, Lk20;->b0:Z

    .line 201
    .line 202
    :cond_d
    :goto_5
    return-void
.end method

.method public final y([Lyy0;)Lzy0;
    .locals 7

    .line 1
    const/4 v0, 0x0

    .line 2
    move v1, v0

    .line 3
    :goto_0
    array-length v2, p1

    .line 4
    if-ge v1, v2, :cond_1

    .line 5
    .line 6
    aget-object v2, p1, v1

    .line 7
    .line 8
    iget v3, v2, Lyy0;->a:I

    .line 9
    .line 10
    new-array v3, v3, [Llw;

    .line 11
    .line 12
    move v4, v0

    .line 13
    :goto_1
    iget v5, v2, Lyy0;->a:I

    .line 14
    .line 15
    if-ge v4, v5, :cond_0

    .line 16
    .line 17
    iget-object v5, v2, Lyy0;->d:[Llw;

    .line 18
    .line 19
    aget-object v5, v5, v4

    .line 20
    .line 21
    iget-object v6, p0, Lk20;->o:Luf0;

    .line 22
    .line 23
    invoke-virtual {v6, v5}, Luf0;->h(Llw;)I

    .line 24
    .line 25
    .line 26
    move-result v6

    .line 27
    invoke-virtual {v5}, Llw;->a()Lkw;

    .line 28
    .line 29
    .line 30
    move-result-object v5

    .line 31
    iput v6, v5, Lkw;->R:I

    .line 32
    .line 33
    new-instance v6, Llw;

    .line 34
    .line 35
    invoke-direct {v6, v5}, Llw;-><init>(Lkw;)V

    .line 36
    .line 37
    .line 38
    aput-object v6, v3, v4

    .line 39
    .line 40
    add-int/lit8 v4, v4, 0x1

    .line 41
    .line 42
    goto :goto_1

    .line 43
    :cond_0
    new-instance v4, Lyy0;

    .line 44
    .line 45
    iget-object v2, v2, Lyy0;->b:Ljava/lang/String;

    .line 46
    .line 47
    invoke-direct {v4, v2, v3}, Lyy0;-><init>(Ljava/lang/String;[Llw;)V

    .line 48
    .line 49
    .line 50
    aput-object v4, p1, v1

    .line 51
    .line 52
    add-int/lit8 v1, v1, 0x1

    .line 53
    .line 54
    goto :goto_0

    .line 55
    :cond_1
    new-instance p0, Lzy0;

    .line 56
    .line 57
    invoke-direct {p0, p1}, Lzy0;-><init>([Lyy0;)V

    .line 58
    .line 59
    .line 60
    return-object p0
.end method
