.class public final Lj10;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lid0;
.implements Lb20;


# instance fields
.field public A:Lzy0;

.field public B:[Lk20;

.field public C:[Lk20;

.field public D:I

.field public E:Lti;

.field public final F:J

.field public final c:Li;

.field public final j:Lon;

.field public final k:Ly31;

.field public final l:Len;

.field public final m:Luf0;

.field public final n:Ljq;

.field public final o:Ltm2;

.field public final p:Ljq;

.field public final q:Lv6;

.field public final r:Ljava/util/IdentityHashMap;

.field public final s:Lor1;

.field public final t:Lbh;

.field public final u:Z

.field public final v:I

.field public final w:Lsk0;

.field public final x:Lup0;

.field public y:Lrb0;

.field public z:I


# direct methods
.method public constructor <init>(Li;Lon;Ly31;Len;Luf0;Ljq;Ltm2;Ljq;Lv6;Lbh;ZILsk0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lj10;->c:Li;

    .line 5
    .line 6
    iput-object p2, p0, Lj10;->j:Lon;

    .line 7
    .line 8
    iput-object p3, p0, Lj10;->k:Ly31;

    .line 9
    .line 10
    iput-object p4, p0, Lj10;->l:Len;

    .line 11
    .line 12
    iput-object p5, p0, Lj10;->m:Luf0;

    .line 13
    .line 14
    iput-object p6, p0, Lj10;->n:Ljq;

    .line 15
    .line 16
    iput-object p7, p0, Lj10;->o:Ltm2;

    .line 17
    .line 18
    iput-object p8, p0, Lj10;->p:Ljq;

    .line 19
    .line 20
    iput-object p9, p0, Lj10;->q:Lv6;

    .line 21
    .line 22
    iput-object p10, p0, Lj10;->t:Lbh;

    .line 23
    .line 24
    iput-boolean p11, p0, Lj10;->u:Z

    .line 25
    .line 26
    iput p12, p0, Lj10;->v:I

    .line 27
    .line 28
    iput-object p13, p0, Lj10;->w:Lsk0;

    .line 29
    .line 30
    new-instance p1, Lup0;

    .line 31
    .line 32
    const/16 p2, 0xc

    .line 33
    .line 34
    invoke-direct {p1, p0, p2}, Lup0;-><init>(Ljava/lang/Object;I)V

    .line 35
    .line 36
    .line 37
    iput-object p1, p0, Lj10;->x:Lup0;

    .line 38
    .line 39
    invoke-virtual {p10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 40
    .line 41
    .line 42
    new-instance p1, Lti;

    .line 43
    .line 44
    sget-object p2, Lv40;->j:Ls40;

    .line 45
    .line 46
    sget-object p2, Lzn0;->m:Lzn0;

    .line 47
    .line 48
    invoke-direct {p1, p2, p2}, Lti;-><init>(Lzn0;Ljava/util/List;)V

    .line 49
    .line 50
    .line 51
    iput-object p1, p0, Lj10;->E:Lti;

    .line 52
    .line 53
    new-instance p1, Ljava/util/IdentityHashMap;

    .line 54
    .line 55
    invoke-direct {p1}, Ljava/util/IdentityHashMap;-><init>()V

    .line 56
    .line 57
    .line 58
    iput-object p1, p0, Lj10;->r:Ljava/util/IdentityHashMap;

    .line 59
    .line 60
    new-instance p1, Lor1;

    .line 61
    .line 62
    const/16 p2, 0x13

    .line 63
    .line 64
    invoke-direct {p1, p2}, Lor1;-><init>(I)V

    .line 65
    .line 66
    .line 67
    iput-object p1, p0, Lj10;->s:Lor1;

    .line 68
    .line 69
    const/4 p1, 0x0

    .line 70
    new-array p2, p1, [Lk20;

    .line 71
    .line 72
    iput-object p2, p0, Lj10;->B:[Lk20;

    .line 73
    .line 74
    new-array p1, p1, [Lk20;

    .line 75
    .line 76
    iput-object p1, p0, Lj10;->C:[Lk20;

    .line 77
    .line 78
    const-wide/high16 p1, -0x8000000000000000L

    .line 79
    .line 80
    iput-wide p1, p0, Lj10;->F:J

    .line 81
    .line 82
    return-void
.end method

.method public static f(Llw;Llw;Z)Llw;
    .locals 12

    .line 1
    sget-object v0, Lv40;->j:Ls40;

    .line 2
    .line 3
    sget-object v0, Lzn0;->m:Lzn0;

    .line 4
    .line 5
    const/4 v1, -0x1

    .line 6
    if-eqz p1, :cond_0

    .line 7
    .line 8
    iget-object v0, p1, Llw;->k:Ljava/lang/String;

    .line 9
    .line 10
    iget-object v2, p1, Llw;->l:Ldf0;

    .line 11
    .line 12
    iget v3, p1, Llw;->I:I

    .line 13
    .line 14
    iget v4, p1, Llw;->e:I

    .line 15
    .line 16
    iget v5, p1, Llw;->f:I

    .line 17
    .line 18
    iget-object v6, p1, Llw;->d:Ljava/lang/String;

    .line 19
    .line 20
    iget-object v7, p1, Llw;->b:Ljava/lang/String;

    .line 21
    .line 22
    iget-object p1, p1, Llw;->c:Lv40;

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_0
    iget-object p1, p0, Llw;->k:Ljava/lang/String;

    .line 26
    .line 27
    const/4 v2, 0x1

    .line 28
    invoke-static {v2, p1}, Lb11;->s(ILjava/lang/String;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    iget-object v2, p0, Llw;->l:Ldf0;

    .line 33
    .line 34
    if-eqz p2, :cond_1

    .line 35
    .line 36
    iget v3, p0, Llw;->I:I

    .line 37
    .line 38
    iget v4, p0, Llw;->e:I

    .line 39
    .line 40
    iget v5, p0, Llw;->f:I

    .line 41
    .line 42
    iget-object v6, p0, Llw;->d:Ljava/lang/String;

    .line 43
    .line 44
    iget-object v7, p0, Llw;->b:Ljava/lang/String;

    .line 45
    .line 46
    iget-object v0, p0, Llw;->c:Lv40;

    .line 47
    .line 48
    move-object v11, v0

    .line 49
    move-object v0, p1

    .line 50
    move-object p1, v11

    .line 51
    goto :goto_0

    .line 52
    :cond_1
    const/4 v4, 0x0

    .line 53
    const/4 v6, 0x0

    .line 54
    move-object v3, v0

    .line 55
    move-object v0, p1

    .line 56
    move-object p1, v3

    .line 57
    move v3, v1

    .line 58
    move v5, v4

    .line 59
    move-object v7, v6

    .line 60
    :goto_0
    invoke-static {v0}, Lnf0;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v8

    .line 64
    if-eqz p2, :cond_2

    .line 65
    .line 66
    iget v9, p0, Llw;->h:I

    .line 67
    .line 68
    goto :goto_1

    .line 69
    :cond_2
    move v9, v1

    .line 70
    :goto_1
    if-eqz p2, :cond_3

    .line 71
    .line 72
    iget v1, p0, Llw;->i:I

    .line 73
    .line 74
    :cond_3
    new-instance p2, Lkw;

    .line 75
    .line 76
    invoke-direct {p2}, Lkw;-><init>()V

    .line 77
    .line 78
    .line 79
    iget-object v10, p0, Llw;->a:Ljava/lang/String;

    .line 80
    .line 81
    iput-object v10, p2, Lkw;->a:Ljava/lang/String;

    .line 82
    .line 83
    iput-object v7, p2, Lkw;->b:Ljava/lang/String;

    .line 84
    .line 85
    invoke-static {p1}, Lv40;->j(Ljava/util/Collection;)Lv40;

    .line 86
    .line 87
    .line 88
    move-result-object p1

    .line 89
    iput-object p1, p2, Lkw;->c:Lv40;

    .line 90
    .line 91
    iget-object p0, p0, Llw;->n:Ljava/lang/String;

    .line 92
    .line 93
    invoke-static {p0}, Lnf0;->m(Ljava/lang/String;)Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object p0

    .line 97
    iput-object p0, p2, Lkw;->m:Ljava/lang/String;

    .line 98
    .line 99
    invoke-static {v8}, Lnf0;->m(Ljava/lang/String;)Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object p0

    .line 103
    iput-object p0, p2, Lkw;->n:Ljava/lang/String;

    .line 104
    .line 105
    iput-object v0, p2, Lkw;->j:Ljava/lang/String;

    .line 106
    .line 107
    iput-object v2, p2, Lkw;->k:Ldf0;

    .line 108
    .line 109
    iput v9, p2, Lkw;->h:I

    .line 110
    .line 111
    iput v1, p2, Lkw;->i:I

    .line 112
    .line 113
    iput v3, p2, Lkw;->H:I

    .line 114
    .line 115
    iput v4, p2, Lkw;->e:I

    .line 116
    .line 117
    iput v5, p2, Lkw;->f:I

    .line 118
    .line 119
    iput-object v6, p2, Lkw;->d:Ljava/lang/String;

    .line 120
    .line 121
    new-instance p0, Llw;

    .line 122
    .line 123
    invoke-direct {p0, p2}, Llw;-><init>(Lkw;)V

    .line 124
    .line 125
    .line 126
    return-object p0
.end method


# virtual methods
.method public final a()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lj10;->E:Lti;

    .line 2
    .line 3
    invoke-virtual {p0}, Lti;->a()Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final b()V
    .locals 14

    .line 1
    iget-object v0, p0, Lj10;->B:[Lk20;

    .line 2
    .line 3
    array-length v1, v0

    .line 4
    const/4 v2, 0x0

    .line 5
    move v3, v2

    .line 6
    :goto_0
    if-ge v3, v1, :cond_7

    .line 7
    .line 8
    aget-object v4, v0, v3

    .line 9
    .line 10
    iget-object v5, v4, Lk20;->r:Lv6;

    .line 11
    .line 12
    iget-object v6, v4, Lk20;->l:Lg10;

    .line 13
    .line 14
    iget-object v7, v4, Lk20;->v:Ljava/util/ArrayList;

    .line 15
    .line 16
    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    .line 17
    .line 18
    .line 19
    move-result v8

    .line 20
    if-eqz v8, :cond_0

    .line 21
    .line 22
    goto/16 :goto_4

    .line 23
    .line 24
    :cond_0
    invoke-static {v7}, Lf22;->b(Ljava/lang/Iterable;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v7

    .line 28
    check-cast v7, Li10;

    .line 29
    .line 30
    invoke-virtual {v6, v7}, Lg10;->c(Li10;)I

    .line 31
    .line 32
    .line 33
    move-result v8

    .line 34
    iget v9, v7, Li10;->o:I

    .line 35
    .line 36
    const/4 v10, 0x1

    .line 37
    if-ne v8, v10, :cond_4

    .line 38
    .line 39
    invoke-virtual {v7}, Li10;->f()Z

    .line 40
    .line 41
    .line 42
    move-result v4

    .line 43
    if-nez v4, :cond_6

    .line 44
    .line 45
    const/4 v4, -0x1

    .line 46
    if-eq v9, v4, :cond_1

    .line 47
    .line 48
    goto :goto_1

    .line 49
    :cond_1
    move v10, v2

    .line 50
    :goto_1
    invoke-static {v10}, Lza2;->p(Z)V

    .line 51
    .line 52
    .line 53
    iget-object v4, v6, Lg10;->g:Lon;

    .line 54
    .line 55
    iget-object v5, v7, Li10;->m:Landroid/net/Uri;

    .line 56
    .line 57
    invoke-virtual {v4, v5, v2}, Lon;->b(Landroid/net/Uri;Z)Ls10;

    .line 58
    .line 59
    .line 60
    move-result-object v4

    .line 61
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 62
    .line 63
    .line 64
    iget-object v5, v4, Ls10;->r:Lv40;

    .line 65
    .line 66
    iget-wide v10, v7, Li10;->j:J

    .line 67
    .line 68
    iget-wide v12, v4, Ls10;->k:J

    .line 69
    .line 70
    sub-long/2addr v10, v12

    .line 71
    long-to-int v6, v10

    .line 72
    if-gez v6, :cond_2

    .line 73
    .line 74
    const-wide/16 v4, 0x0

    .line 75
    .line 76
    goto :goto_3

    .line 77
    :cond_2
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 78
    .line 79
    .line 80
    move-result v8

    .line 81
    if-ge v6, v8, :cond_3

    .line 82
    .line 83
    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object v4

    .line 87
    check-cast v4, Lp10;

    .line 88
    .line 89
    iget-object v4, v4, Lp10;->u:Lv40;

    .line 90
    .line 91
    goto :goto_2

    .line 92
    :cond_3
    iget-object v4, v4, Ls10;->s:Lv40;

    .line 93
    .line 94
    :goto_2
    invoke-interface {v4, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    move-result-object v4

    .line 98
    check-cast v4, Ln10;

    .line 99
    .line 100
    iget-wide v4, v4, Lq10;->k:J

    .line 101
    .line 102
    :goto_3
    iput-wide v4, v7, Li10;->K:J

    .line 103
    .line 104
    goto :goto_4

    .line 105
    :cond_4
    if-nez v8, :cond_5

    .line 106
    .line 107
    iget-object v5, v4, Lk20;->z:Landroid/os/Handler;

    .line 108
    .line 109
    new-instance v6, Ll7;

    .line 110
    .line 111
    const/16 v8, 0xc

    .line 112
    .line 113
    invoke-direct {v6, v8, v4, v7}, Ll7;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 114
    .line 115
    .line 116
    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 117
    .line 118
    .line 119
    goto :goto_4

    .line 120
    :cond_5
    const/4 v6, 0x2

    .line 121
    if-ne v8, v6, :cond_6

    .line 122
    .line 123
    iget-boolean v4, v4, Lk20;->b0:Z

    .line 124
    .line 125
    if-nez v4, :cond_6

    .line 126
    .line 127
    invoke-virtual {v5}, Lv6;->v()Z

    .line 128
    .line 129
    .line 130
    move-result v4

    .line 131
    if-eqz v4, :cond_6

    .line 132
    .line 133
    iget-object v4, v5, Lv6;->k:Ljava/lang/Object;

    .line 134
    .line 135
    check-cast v4, Lp80;

    .line 136
    .line 137
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 138
    .line 139
    .line 140
    invoke-virtual {v4, v2}, Lp80;->a(Z)V

    .line 141
    .line 142
    .line 143
    :cond_6
    :goto_4
    add-int/lit8 v3, v3, 0x1

    .line 144
    .line 145
    goto/16 :goto_0

    .line 146
    .line 147
    :cond_7
    iget-object v0, p0, Lj10;->y:Lrb0;

    .line 148
    .line 149
    invoke-virtual {v0, p0}, Lrb0;->c(Les0;)V

    .line 150
    .line 151
    .line 152
    return-void
.end method

.method public final c(Landroid/net/Uri;Lp3;Z)Z
    .locals 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v2, v0, Lj10;->B:[Lk20;

    .line 6
    .line 7
    array-length v3, v2

    .line 8
    const/4 v5, 0x0

    .line 9
    const/4 v6, 0x0

    .line 10
    :goto_0
    if-ge v5, v3, :cond_10

    .line 11
    .line 12
    aget-object v7, v2, v5

    .line 13
    .line 14
    iget-object v8, v7, Lk20;->l:Lg10;

    .line 15
    .line 16
    iget-object v9, v8, Lg10;->e:[Lf20;

    .line 17
    .line 18
    iget-object v10, v8, Lg10;->g:Lon;

    .line 19
    .line 20
    array-length v11, v9

    .line 21
    const/4 v12, 0x0

    .line 22
    :goto_1
    if-ge v12, v11, :cond_f

    .line 23
    .line 24
    aget-object v13, v9, v12

    .line 25
    .line 26
    iget-object v14, v10, Lon;->l:Ljava/util/HashMap;

    .line 27
    .line 28
    invoke-virtual {v14, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v14

    .line 32
    check-cast v14, Lnn;

    .line 33
    .line 34
    const/4 v15, 0x0

    .line 35
    if-eqz v14, :cond_0

    .line 36
    .line 37
    iget-object v14, v14, Lnn;->a:Lf20;

    .line 38
    .line 39
    goto :goto_2

    .line 40
    :cond_0
    move-object v14, v15

    .line 41
    :goto_2
    invoke-virtual {v13, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 42
    .line 43
    .line 44
    move-result v13

    .line 45
    if-eqz v13, :cond_e

    .line 46
    .line 47
    if-nez p3, :cond_1

    .line 48
    .line 49
    invoke-virtual {v8, v1}, Lg10;->a(Landroid/net/Uri;)Lk80;

    .line 50
    .line 51
    .line 52
    move-result-object v11

    .line 53
    iget-object v7, v7, Lk20;->q:Ltm2;

    .line 54
    .line 55
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 56
    .line 57
    .line 58
    move-object/from16 v13, p2

    .line 59
    .line 60
    invoke-static {v11, v13}, Ltm2;->h(Lk80;Lp3;)Ll80;

    .line 61
    .line 62
    .line 63
    move-result-object v7

    .line 64
    goto :goto_3

    .line 65
    :cond_1
    move-object/from16 v13, p2

    .line 66
    .line 67
    move-object v7, v15

    .line 68
    :goto_3
    iput-object v1, v8, Lg10;->p:Landroid/net/Uri;

    .line 69
    .line 70
    if-nez v7, :cond_2

    .line 71
    .line 72
    goto/16 :goto_b

    .line 73
    .line 74
    :cond_2
    iget v11, v7, Ll80;->a:I

    .line 75
    .line 76
    iget-object v12, v8, Lg10;->h:Lh10;

    .line 77
    .line 78
    if-eqz v12, :cond_3

    .line 79
    .line 80
    iget-boolean v14, v12, Lh10;->k:Z

    .line 81
    .line 82
    if-eqz v14, :cond_3

    .line 83
    .line 84
    :goto_4
    move/from16 v16, v5

    .line 85
    .line 86
    const/4 v14, 0x0

    .line 87
    goto :goto_5

    .line 88
    :cond_3
    move-object v12, v15

    .line 89
    goto :goto_4

    .line 90
    :goto_5
    iget-wide v4, v7, Ll80;->b:J

    .line 91
    .line 92
    const/4 v7, 0x1

    .line 93
    if-eq v11, v7, :cond_c

    .line 94
    .line 95
    const/4 v12, 0x2

    .line 96
    if-ne v11, v12, :cond_b

    .line 97
    .line 98
    move v11, v14

    .line 99
    :goto_6
    array-length v12, v9

    .line 100
    const/4 v7, -0x1

    .line 101
    if-ge v11, v12, :cond_6

    .line 102
    .line 103
    aget-object v12, v9, v11

    .line 104
    .line 105
    move/from16 v17, v14

    .line 106
    .line 107
    iget-object v14, v10, Lon;->l:Ljava/util/HashMap;

    .line 108
    .line 109
    invoke-virtual {v14, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    .line 111
    .line 112
    move-result-object v14

    .line 113
    check-cast v14, Lnn;

    .line 114
    .line 115
    if-eqz v14, :cond_4

    .line 116
    .line 117
    iget-object v14, v14, Lnn;->a:Lf20;

    .line 118
    .line 119
    goto :goto_7

    .line 120
    :cond_4
    move-object v14, v15

    .line 121
    :goto_7
    invoke-virtual {v12, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 122
    .line 123
    .line 124
    move-result v12

    .line 125
    if-eqz v12, :cond_5

    .line 126
    .line 127
    goto :goto_8

    .line 128
    :cond_5
    add-int/lit8 v11, v11, 0x1

    .line 129
    .line 130
    move/from16 v14, v17

    .line 131
    .line 132
    const/4 v7, 0x1

    .line 133
    goto :goto_6

    .line 134
    :cond_6
    move/from16 v17, v14

    .line 135
    .line 136
    move v11, v7

    .line 137
    :goto_8
    if-ne v11, v7, :cond_7

    .line 138
    .line 139
    goto :goto_a

    .line 140
    :cond_7
    iget-object v9, v8, Lg10;->s:Lzc;

    .line 141
    .line 142
    invoke-virtual {v9, v11}, Lzc;->h(I)I

    .line 143
    .line 144
    .line 145
    move-result v9

    .line 146
    if-ne v9, v7, :cond_8

    .line 147
    .line 148
    goto :goto_a

    .line 149
    :cond_8
    iget-object v7, v8, Lg10;->s:Lzc;

    .line 150
    .line 151
    invoke-virtual {v7, v9, v4, v5}, Lzc;->d(IJ)Z

    .line 152
    .line 153
    .line 154
    move-result v7

    .line 155
    if-eqz v7, :cond_a

    .line 156
    .line 157
    iget-object v7, v10, Lon;->l:Ljava/util/HashMap;

    .line 158
    .line 159
    invoke-virtual {v7, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    .line 161
    .line 162
    move-result-object v7

    .line 163
    check-cast v7, Lnn;

    .line 164
    .line 165
    if-eqz v7, :cond_9

    .line 166
    .line 167
    invoke-static {v7, v1, v4, v5, v15}, Lnn;->c(Lnn;Landroid/net/Uri;JLjava/lang/String;)Z

    .line 168
    .line 169
    .line 170
    move-result v4

    .line 171
    goto :goto_9

    .line 172
    :cond_9
    move/from16 v4, v17

    .line 173
    .line 174
    :goto_9
    if-eqz v4, :cond_a

    .line 175
    .line 176
    const/4 v7, 0x1

    .line 177
    goto :goto_c

    .line 178
    :cond_a
    :goto_a
    move/from16 v7, v17

    .line 179
    .line 180
    goto :goto_c

    .line 181
    :cond_b
    move/from16 v17, v14

    .line 182
    .line 183
    const-string v0, "Invalid fallback selection type: "

    .line 184
    .line 185
    invoke-static {v11, v0}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 186
    .line 187
    .line 188
    move-result-object v0

    .line 189
    invoke-static {v0}, Loy;->i(Ljava/lang/String;)V

    .line 190
    .line 191
    .line 192
    return v17

    .line 193
    :cond_c
    move/from16 v17, v14

    .line 194
    .line 195
    if-eqz v12, :cond_d

    .line 196
    .line 197
    iget-object v7, v8, Lg10;->s:Lzc;

    .line 198
    .line 199
    iget-object v7, v7, Lzc;->e:[J

    .line 200
    .line 201
    const-wide/16 v8, 0x0

    .line 202
    .line 203
    invoke-static {v7, v8, v9}, Ljava/util/Arrays;->fill([JJ)V

    .line 204
    .line 205
    .line 206
    invoke-virtual {v12, v4, v5}, Lh10;->a(J)Z

    .line 207
    .line 208
    .line 209
    move-result v7

    .line 210
    goto :goto_c

    .line 211
    :cond_d
    iget-object v7, v10, Lon;->l:Ljava/util/HashMap;

    .line 212
    .line 213
    invoke-virtual {v7, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 214
    .line 215
    .line 216
    move-result-object v7

    .line 217
    check-cast v7, Lnn;

    .line 218
    .line 219
    if-eqz v7, :cond_a

    .line 220
    .line 221
    invoke-static {v7, v1, v4, v5, v15}, Lnn;->c(Lnn;Landroid/net/Uri;JLjava/lang/String;)Z

    .line 222
    .line 223
    .line 224
    move-result v4

    .line 225
    move v7, v4

    .line 226
    goto :goto_c

    .line 227
    :cond_e
    move-object/from16 v13, p2

    .line 228
    .line 229
    move/from16 v16, v5

    .line 230
    .line 231
    const/16 v17, 0x0

    .line 232
    .line 233
    add-int/lit8 v12, v12, 0x1

    .line 234
    .line 235
    goto/16 :goto_1

    .line 236
    .line 237
    :cond_f
    move-object/from16 v13, p2

    .line 238
    .line 239
    :goto_b
    move/from16 v16, v5

    .line 240
    .line 241
    const/16 v17, 0x0

    .line 242
    .line 243
    goto :goto_a

    .line 244
    :goto_c
    or-int/2addr v6, v7

    .line 245
    add-int/lit8 v5, v16, 0x1

    .line 246
    .line 247
    goto/16 :goto_0

    .line 248
    .line 249
    :cond_10
    iget-object v1, v0, Lj10;->y:Lrb0;

    .line 250
    .line 251
    invoke-virtual {v1, v0}, Lrb0;->c(Les0;)V

    .line 252
    .line 253
    .line 254
    return v6
.end method

.method public final e(Ljava/lang/String;I[Lf20;[Llw;Llw;Ljava/util/List;Ljava/util/Map;J)Lk20;
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    new-instance v1, Lg10;

    .line 4
    .line 5
    iget-object v8, v0, Lj10;->s:Lor1;

    .line 6
    .line 7
    iget-object v10, v0, Lj10;->w:Lsk0;

    .line 8
    .line 9
    iget-object v2, v0, Lj10;->c:Li;

    .line 10
    .line 11
    iget-object v3, v0, Lj10;->j:Lon;

    .line 12
    .line 13
    iget-object v6, v0, Lj10;->k:Ly31;

    .line 14
    .line 15
    iget-object v7, v0, Lj10;->l:Len;

    .line 16
    .line 17
    move-object/from16 v4, p3

    .line 18
    .line 19
    move-object/from16 v5, p4

    .line 20
    .line 21
    move-object/from16 v9, p6

    .line 22
    .line 23
    invoke-direct/range {v1 .. v10}, Lg10;-><init>(Li;Lon;[Lf20;[Llw;Ly31;Len;Lor1;Ljava/util/List;Lsk0;)V

    .line 24
    .line 25
    .line 26
    new-instance v2, Lk20;

    .line 27
    .line 28
    iget v15, v0, Lj10;->v:I

    .line 29
    .line 30
    const/16 v16, 0x0

    .line 31
    .line 32
    iget-object v4, v0, Lj10;->x:Lup0;

    .line 33
    .line 34
    iget-object v7, v0, Lj10;->q:Lv6;

    .line 35
    .line 36
    iget-object v11, v0, Lj10;->m:Luf0;

    .line 37
    .line 38
    iget-object v12, v0, Lj10;->n:Ljq;

    .line 39
    .line 40
    iget-object v13, v0, Lj10;->o:Ltm2;

    .line 41
    .line 42
    iget-object v14, v0, Lj10;->p:Ljq;

    .line 43
    .line 44
    move/from16 v3, p2

    .line 45
    .line 46
    move-object/from16 v10, p5

    .line 47
    .line 48
    move-object/from16 v6, p7

    .line 49
    .line 50
    move-wide/from16 v8, p8

    .line 51
    .line 52
    move-object v5, v1

    .line 53
    move-object v1, v2

    .line 54
    move-object/from16 v2, p1

    .line 55
    .line 56
    invoke-direct/range {v1 .. v16}, Lk20;-><init>(Ljava/lang/String;ILup0;Lg10;Ljava/util/Map;Lv6;JLlw;Luf0;Ljq;Ltm2;Ljq;ILho0;)V

    .line 57
    .line 58
    .line 59
    iget-boolean v2, v1, Lk20;->b0:Z

    .line 60
    .line 61
    iget-wide v3, v0, Lj10;->F:J

    .line 62
    .line 63
    const/4 v0, 0x0

    .line 64
    if-eqz v2, :cond_1

    .line 65
    .line 66
    iget-wide v5, v1, Lk20;->c0:J

    .line 67
    .line 68
    const-wide/high16 v7, -0x8000000000000000L

    .line 69
    .line 70
    cmp-long v2, v5, v7

    .line 71
    .line 72
    if-eqz v2, :cond_1

    .line 73
    .line 74
    cmp-long v2, v3, v7

    .line 75
    .line 76
    if-eqz v2, :cond_0

    .line 77
    .line 78
    cmp-long v2, v3, v5

    .line 79
    .line 80
    if-lez v2, :cond_1

    .line 81
    .line 82
    :cond_0
    const/4 v2, 0x1

    .line 83
    goto :goto_0

    .line 84
    :cond_1
    move v2, v0

    .line 85
    :goto_0
    iput-wide v3, v1, Lk20;->c0:J

    .line 86
    .line 87
    iget-boolean v5, v1, Lk20;->K:Z

    .line 88
    .line 89
    if-eqz v5, :cond_2

    .line 90
    .line 91
    iget-object v5, v1, Lk20;->D:[Lj20;

    .line 92
    .line 93
    array-length v6, v5

    .line 94
    move v7, v0

    .line 95
    :goto_1
    if-ge v7, v6, :cond_2

    .line 96
    .line 97
    aget-object v8, v5, v7

    .line 98
    .line 99
    invoke-virtual {v8, v3, v4}, Lj20;->r(J)V

    .line 100
    .line 101
    .line 102
    add-int/lit8 v7, v7, 0x1

    .line 103
    .line 104
    goto :goto_1

    .line 105
    :cond_2
    if-eqz v2, :cond_3

    .line 106
    .line 107
    iput-boolean v0, v1, Lk20;->b0:Z

    .line 108
    .line 109
    iget-object v0, v1, Lk20;->k:Lup0;

    .line 110
    .line 111
    invoke-virtual {v0, v1}, Lup0;->c(Les0;)V

    .line 112
    .line 113
    .line 114
    :cond_3
    return-object v1
.end method

.method public final h()J
    .locals 2

    .line 1
    iget-object p0, p0, Lj10;->E:Lti;

    .line 2
    .line 3
    invoke-virtual {p0}, Lti;->h()J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    return-wide v0
.end method

.method public final i()J
    .locals 2

    .line 1
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 2
    .line 3
    .line 4
    .line 5
    .line 6
    return-wide v0
.end method

.method public final j(JLxr0;)J
    .locals 22

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p3

    .line 4
    .line 5
    iget-object v0, v0, Lj10;->C:[Lk20;

    .line 6
    .line 7
    array-length v2, v0

    .line 8
    const/4 v3, 0x0

    .line 9
    move v4, v3

    .line 10
    :goto_0
    if-ge v4, v2, :cond_11

    .line 11
    .line 12
    aget-object v5, v0, v4

    .line 13
    .line 14
    iget v6, v5, Lk20;->I:I

    .line 15
    .line 16
    const/4 v7, 0x2

    .line 17
    if-ne v6, v7, :cond_10

    .line 18
    .line 19
    iget-object v0, v5, Lk20;->l:Lg10;

    .line 20
    .line 21
    iget-object v2, v0, Lg10;->g:Lon;

    .line 22
    .line 23
    iget-object v4, v0, Lg10;->s:Lzc;

    .line 24
    .line 25
    invoke-virtual {v4}, Lzc;->e()I

    .line 26
    .line 27
    .line 28
    move-result v4

    .line 29
    iget-object v5, v0, Lg10;->e:[Lf20;

    .line 30
    .line 31
    array-length v6, v5

    .line 32
    const/4 v7, 0x1

    .line 33
    if-ge v4, v6, :cond_0

    .line 34
    .line 35
    const/4 v6, -0x1

    .line 36
    if-eq v4, v6, :cond_0

    .line 37
    .line 38
    iget-object v0, v0, Lg10;->s:Lzc;

    .line 39
    .line 40
    iget-object v4, v0, Lzc;->c:[I

    .line 41
    .line 42
    invoke-virtual {v0}, Lzc;->e()I

    .line 43
    .line 44
    .line 45
    move-result v0

    .line 46
    aget v0, v4, v0

    .line 47
    .line 48
    aget-object v0, v5, v0

    .line 49
    .line 50
    invoke-virtual {v0}, Lf20;->b()Landroid/net/Uri;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    invoke-virtual {v2, v0, v7}, Lon;->b(Landroid/net/Uri;Z)Ls10;

    .line 55
    .line 56
    .line 57
    move-result-object v0

    .line 58
    goto :goto_1

    .line 59
    :cond_0
    const/4 v0, 0x0

    .line 60
    :goto_1
    if-eqz v0, :cond_11

    .line 61
    .line 62
    iget-object v4, v0, Ls10;->r:Lv40;

    .line 63
    .line 64
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    .line 65
    .line 66
    .line 67
    move-result v5

    .line 68
    if-eqz v5, :cond_1

    .line 69
    .line 70
    goto/16 :goto_9

    .line 71
    .line 72
    :cond_1
    iget-wide v5, v0, Ls10;->h:J

    .line 73
    .line 74
    iget-wide v8, v2, Lon;->D:J

    .line 75
    .line 76
    sub-long/2addr v5, v8

    .line 77
    sub-long v8, p1, v5

    .line 78
    .line 79
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 80
    .line 81
    .line 82
    move-result-object v2

    .line 83
    invoke-static {v4, v2, v7}, Lb11;->d(Ljava/util/List;Ljava/lang/Long;Z)I

    .line 84
    .line 85
    .line 86
    move-result v2

    .line 87
    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    move-result-object v10

    .line 91
    check-cast v10, Lp10;

    .line 92
    .line 93
    iget-wide v10, v10, Lq10;->m:J

    .line 94
    .line 95
    iget-boolean v0, v0, Lx10;->c:Z

    .line 96
    .line 97
    if-eqz v0, :cond_2

    .line 98
    .line 99
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 100
    .line 101
    .line 102
    move-result v0

    .line 103
    sub-int/2addr v0, v7

    .line 104
    if-eq v2, v0, :cond_2

    .line 105
    .line 106
    add-int/2addr v2, v7

    .line 107
    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    move-result-object v0

    .line 111
    check-cast v0, Lp10;

    .line 112
    .line 113
    iget-wide v12, v0, Lq10;->m:J

    .line 114
    .line 115
    goto :goto_2

    .line 116
    :cond_2
    move-wide v12, v10

    .line 117
    :goto_2
    iget-wide v14, v1, Lxr0;->a:J

    .line 118
    .line 119
    iget-wide v0, v1, Lxr0;->b:J

    .line 120
    .line 121
    const-wide/16 v16, 0x0

    .line 122
    .line 123
    cmp-long v2, v14, v16

    .line 124
    .line 125
    if-nez v2, :cond_3

    .line 126
    .line 127
    cmp-long v2, v0, v16

    .line 128
    .line 129
    if-nez v2, :cond_3

    .line 130
    .line 131
    goto/16 :goto_8

    .line 132
    .line 133
    :cond_3
    sub-long v18, v8, v14

    .line 134
    .line 135
    xor-long/2addr v14, v8

    .line 136
    cmp-long v2, v14, v16

    .line 137
    .line 138
    if-ltz v2, :cond_4

    .line 139
    .line 140
    move v2, v7

    .line 141
    goto :goto_3

    .line 142
    :cond_4
    move v2, v3

    .line 143
    :goto_3
    xor-long v14, v8, v18

    .line 144
    .line 145
    cmp-long v4, v14, v16

    .line 146
    .line 147
    if-ltz v4, :cond_5

    .line 148
    .line 149
    move v4, v7

    .line 150
    goto :goto_4

    .line 151
    :cond_5
    move v4, v3

    .line 152
    :goto_4
    or-int/2addr v2, v4

    .line 153
    const-wide v14, 0x7fffffffffffffffL

    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    if-eqz v2, :cond_6

    .line 159
    .line 160
    move-wide/from16 v16, v18

    .line 161
    .line 162
    goto :goto_5

    .line 163
    :cond_6
    const/16 v2, 0x3f

    .line 164
    .line 165
    ushr-long v16, v18, v2

    .line 166
    .line 167
    const-wide/16 v20, 0x1

    .line 168
    .line 169
    xor-long v16, v16, v20

    .line 170
    .line 171
    add-long v16, v16, v14

    .line 172
    .line 173
    :goto_5
    const-wide/high16 v20, -0x8000000000000000L

    .line 174
    .line 175
    cmp-long v2, v16, v20

    .line 176
    .line 177
    if-nez v2, :cond_7

    .line 178
    .line 179
    cmp-long v2, v18, v20

    .line 180
    .line 181
    if-nez v2, :cond_8

    .line 182
    .line 183
    :cond_7
    cmp-long v2, v16, v14

    .line 184
    .line 185
    if-nez v2, :cond_9

    .line 186
    .line 187
    cmp-long v2, v18, v14

    .line 188
    .line 189
    if-eqz v2, :cond_9

    .line 190
    .line 191
    :cond_8
    move-wide/from16 v16, v20

    .line 192
    .line 193
    :cond_9
    invoke-static {v8, v9, v0, v1}, Lb11;->a(JJ)J

    .line 194
    .line 195
    .line 196
    move-result-wide v0

    .line 197
    cmp-long v2, v16, v10

    .line 198
    .line 199
    if-gtz v2, :cond_a

    .line 200
    .line 201
    cmp-long v2, v10, v0

    .line 202
    .line 203
    if-gtz v2, :cond_a

    .line 204
    .line 205
    move v2, v7

    .line 206
    goto :goto_6

    .line 207
    :cond_a
    move v2, v3

    .line 208
    :goto_6
    cmp-long v4, v16, v12

    .line 209
    .line 210
    if-gtz v4, :cond_b

    .line 211
    .line 212
    cmp-long v0, v12, v0

    .line 213
    .line 214
    if-gtz v0, :cond_b

    .line 215
    .line 216
    move v3, v7

    .line 217
    :cond_b
    if-eqz v2, :cond_c

    .line 218
    .line 219
    if-eqz v3, :cond_c

    .line 220
    .line 221
    sub-long v0, v10, v8

    .line 222
    .line 223
    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    .line 224
    .line 225
    .line 226
    move-result-wide v0

    .line 227
    sub-long v2, v12, v8

    .line 228
    .line 229
    invoke-static {v2, v3}, Ljava/lang/Math;->abs(J)J

    .line 230
    .line 231
    .line 232
    move-result-wide v2

    .line 233
    cmp-long v0, v0, v2

    .line 234
    .line 235
    if-gtz v0, :cond_e

    .line 236
    .line 237
    goto :goto_7

    .line 238
    :cond_c
    if-eqz v2, :cond_d

    .line 239
    .line 240
    :goto_7
    move-wide v8, v10

    .line 241
    goto :goto_8

    .line 242
    :cond_d
    if-eqz v3, :cond_f

    .line 243
    .line 244
    :cond_e
    move-wide v8, v12

    .line 245
    goto :goto_8

    .line 246
    :cond_f
    move-wide/from16 v8, v16

    .line 247
    .line 248
    :goto_8
    add-long/2addr v8, v5

    .line 249
    return-wide v8

    .line 250
    :cond_10
    add-int/lit8 v4, v4, 0x1

    .line 251
    .line 252
    goto/16 :goto_0

    .line 253
    .line 254
    :cond_11
    :goto_9
    return-wide p1
.end method

.method public final k(Lhd0;J)V
    .locals 25

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    check-cast v1, Lrb0;

    .line 6
    .line 7
    iput-object v1, v0, Lj10;->y:Lrb0;

    .line 8
    .line 9
    iget-object v1, v0, Lj10;->j:Lon;

    .line 10
    .line 11
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    iget-object v2, v1, Lon;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 15
    .line 16
    invoke-virtual {v2, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 17
    .line 18
    .line 19
    iget-object v2, v1, Lon;->s:Lw10;

    .line 20
    .line 21
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 22
    .line 23
    .line 24
    sget-object v7, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 25
    .line 26
    const/4 v10, 0x0

    .line 27
    invoke-virtual {v1, v10}, Lon;->c(I)Lv40;

    .line 28
    .line 29
    .line 30
    move-result-object v3

    .line 31
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 32
    .line 33
    .line 34
    const/4 v11, 0x2

    .line 35
    invoke-virtual {v1, v11}, Lon;->c(I)Lv40;

    .line 36
    .line 37
    .line 38
    move-result-object v12

    .line 39
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 40
    .line 41
    .line 42
    const/4 v4, 0x3

    .line 43
    invoke-virtual {v1, v4}, Lon;->c(I)Lv40;

    .line 44
    .line 45
    .line 46
    move-result-object v13

    .line 47
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 48
    .line 49
    .line 50
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    .line 51
    .line 52
    .line 53
    move-result v1

    .line 54
    iput v10, v0, Lj10;->z:I

    .line 55
    .line 56
    new-instance v14, Ljava/util/ArrayList;

    .line 57
    .line 58
    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 59
    .line 60
    .line 61
    const-string v15, "application/id3"

    .line 62
    .line 63
    const-string v4, "ID3"

    .line 64
    .line 65
    iget-object v5, v0, Lj10;->c:Li;

    .line 66
    .line 67
    iget-boolean v6, v0, Lj10;->u:Z

    .line 68
    .line 69
    if-nez v1, :cond_14

    .line 70
    .line 71
    move-object v1, v5

    .line 72
    iget-object v5, v2, Lw10;->j:Llw;

    .line 73
    .line 74
    iget-object v2, v2, Lw10;->k:Ljava/util/List;

    .line 75
    .line 76
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 77
    .line 78
    .line 79
    move-result v9

    .line 80
    move/from16 p1, v10

    .line 81
    .line 82
    new-array v10, v9, [I

    .line 83
    .line 84
    move/from16 v8, p1

    .line 85
    .line 86
    move/from16 v17, v8

    .line 87
    .line 88
    move/from16 v18, v17

    .line 89
    .line 90
    :goto_0
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 91
    .line 92
    .line 93
    move-result v11

    .line 94
    if-ge v8, v11, :cond_3

    .line 95
    .line 96
    invoke-interface {v3, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object v11

    .line 100
    check-cast v11, Lf20;

    .line 101
    .line 102
    iget-object v11, v11, Lf20;->a:Le20;

    .line 103
    .line 104
    iget-object v11, v11, Le20;->a:Llw;

    .line 105
    .line 106
    iget v0, v11, Llw;->w:I

    .line 107
    .line 108
    iget-object v11, v11, Llw;->k:Ljava/lang/String;

    .line 109
    .line 110
    if-gtz v0, :cond_0

    .line 111
    .line 112
    const/4 v0, 0x2

    .line 113
    invoke-static {v0, v11}, Lb11;->s(ILjava/lang/String;)Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object v20

    .line 117
    if-eqz v20, :cond_1

    .line 118
    .line 119
    :cond_0
    move/from16 v0, v18

    .line 120
    .line 121
    const/16 v19, 0x2

    .line 122
    .line 123
    goto :goto_1

    .line 124
    :cond_1
    const/4 v0, 0x1

    .line 125
    invoke-static {v0, v11}, Lb11;->s(ILjava/lang/String;)Ljava/lang/String;

    .line 126
    .line 127
    .line 128
    move-result-object v11

    .line 129
    if-eqz v11, :cond_2

    .line 130
    .line 131
    aput v0, v10, v8

    .line 132
    .line 133
    move/from16 v0, v18

    .line 134
    .line 135
    add-int/lit8 v18, v0, 0x1

    .line 136
    .line 137
    goto :goto_2

    .line 138
    :cond_2
    move/from16 v0, v18

    .line 139
    .line 140
    const/4 v11, -0x1

    .line 141
    aput v11, v10, v8

    .line 142
    .line 143
    goto :goto_2

    .line 144
    :goto_1
    aput v19, v10, v8

    .line 145
    .line 146
    add-int/lit8 v17, v17, 0x1

    .line 147
    .line 148
    move/from16 v18, v0

    .line 149
    .line 150
    :goto_2
    add-int/lit8 v8, v8, 0x1

    .line 151
    .line 152
    move-object/from16 v0, p0

    .line 153
    .line 154
    goto :goto_0

    .line 155
    :cond_3
    move/from16 v0, v18

    .line 156
    .line 157
    if-lez v17, :cond_4

    .line 158
    .line 159
    move/from16 v8, p1

    .line 160
    .line 161
    move/from16 v11, v17

    .line 162
    .line 163
    const/4 v0, 0x1

    .line 164
    goto :goto_3

    .line 165
    :cond_4
    if-ge v0, v9, :cond_5

    .line 166
    .line 167
    sub-int/2addr v9, v0

    .line 168
    move/from16 v0, p1

    .line 169
    .line 170
    move v11, v9

    .line 171
    const/4 v8, 0x1

    .line 172
    goto :goto_3

    .line 173
    :cond_5
    move/from16 v0, p1

    .line 174
    .line 175
    move v8, v0

    .line 176
    move v11, v9

    .line 177
    :goto_3
    new-array v9, v11, [Lf20;

    .line 178
    .line 179
    move-object/from16 v17, v4

    .line 180
    .line 181
    new-array v4, v11, [Llw;

    .line 182
    .line 183
    move/from16 v20, p1

    .line 184
    .line 185
    move/from16 v18, v0

    .line 186
    .line 187
    move-object/from16 v21, v1

    .line 188
    .line 189
    move/from16 v0, v20

    .line 190
    .line 191
    :goto_4
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 192
    .line 193
    .line 194
    move-result v1

    .line 195
    if-ge v0, v1, :cond_9

    .line 196
    .line 197
    if-eqz v18, :cond_6

    .line 198
    .line 199
    aget v1, v10, v0

    .line 200
    .line 201
    move-object/from16 v22, v2

    .line 202
    .line 203
    const/4 v2, 0x2

    .line 204
    if-ne v1, v2, :cond_8

    .line 205
    .line 206
    goto :goto_5

    .line 207
    :cond_6
    move-object/from16 v22, v2

    .line 208
    .line 209
    :goto_5
    if-eqz v8, :cond_7

    .line 210
    .line 211
    aget v1, v10, v0

    .line 212
    .line 213
    const/4 v2, 0x1

    .line 214
    if-eq v1, v2, :cond_8

    .line 215
    .line 216
    :cond_7
    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 217
    .line 218
    .line 219
    move-result-object v1

    .line 220
    check-cast v1, Lf20;

    .line 221
    .line 222
    aput-object v1, v9, v20

    .line 223
    .line 224
    iget-object v1, v1, Lf20;->a:Le20;

    .line 225
    .line 226
    iget-object v1, v1, Le20;->a:Llw;

    .line 227
    .line 228
    aput-object v1, v4, v20

    .line 229
    .line 230
    add-int/lit8 v20, v20, 0x1

    .line 231
    .line 232
    :cond_8
    add-int/lit8 v0, v0, 0x1

    .line 233
    .line 234
    move-object/from16 v2, v22

    .line 235
    .line 236
    goto :goto_4

    .line 237
    :cond_9
    move-object/from16 v22, v2

    .line 238
    .line 239
    aget-object v0, v4, p1

    .line 240
    .line 241
    iget-object v0, v0, Llw;->k:Ljava/lang/String;

    .line 242
    .line 243
    const/4 v2, 0x2

    .line 244
    invoke-static {v2, v0}, Lb11;->r(ILjava/lang/String;)I

    .line 245
    .line 246
    .line 247
    move-result v10

    .line 248
    const/4 v2, 0x1

    .line 249
    invoke-static {v2, v0}, Lb11;->r(ILjava/lang/String;)I

    .line 250
    .line 251
    .line 252
    move-result v0

    .line 253
    if-eq v0, v2, :cond_a

    .line 254
    .line 255
    if-nez v0, :cond_b

    .line 256
    .line 257
    invoke-interface {v12}, Ljava/util/List;->isEmpty()Z

    .line 258
    .line 259
    .line 260
    move-result v1

    .line 261
    if-eqz v1, :cond_b

    .line 262
    .line 263
    :cond_a
    if-gt v10, v2, :cond_b

    .line 264
    .line 265
    add-int v1, v0, v10

    .line 266
    .line 267
    if-lez v1, :cond_b

    .line 268
    .line 269
    move/from16 v16, v2

    .line 270
    .line 271
    goto :goto_6

    .line 272
    :cond_b
    move/from16 v16, p1

    .line 273
    .line 274
    :goto_6
    if-nez v18, :cond_c

    .line 275
    .line 276
    if-lez v0, :cond_c

    .line 277
    .line 278
    move v1, v2

    .line 279
    goto :goto_7

    .line 280
    :cond_c
    move v1, v2

    .line 281
    move/from16 v2, p1

    .line 282
    .line 283
    :goto_7
    const-string v3, "main"

    .line 284
    .line 285
    move-object v1, v3

    .line 286
    move-object v3, v9

    .line 287
    move/from16 v18, v10

    .line 288
    .line 289
    move-object/from16 v23, v17

    .line 290
    .line 291
    move-object/from16 v10, v21

    .line 292
    .line 293
    move-wide/from16 v8, p2

    .line 294
    .line 295
    move/from16 v17, v0

    .line 296
    .line 297
    move/from16 v21, v6

    .line 298
    .line 299
    move-object/from16 v6, v22

    .line 300
    .line 301
    move-object/from16 v0, p0

    .line 302
    .line 303
    invoke-virtual/range {v0 .. v9}, Lj10;->e(Ljava/lang/String;I[Lf20;[Llw;Llw;Ljava/util/List;Ljava/util/Map;J)Lk20;

    .line 304
    .line 305
    .line 306
    move-result-object v2

    .line 307
    invoke-virtual {v14, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 308
    .line 309
    .line 310
    if-eqz v21, :cond_13

    .line 311
    .line 312
    if-eqz v16, :cond_13

    .line 313
    .line 314
    new-instance v0, Ljava/util/ArrayList;

    .line 315
    .line 316
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 317
    .line 318
    .line 319
    if-lez v18, :cond_10

    .line 320
    .line 321
    new-array v3, v11, [Llw;

    .line 322
    .line 323
    move/from16 v8, p1

    .line 324
    .line 325
    :goto_8
    if-ge v8, v11, :cond_d

    .line 326
    .line 327
    aget-object v9, v4, v8

    .line 328
    .line 329
    move-object/from16 v16, v4

    .line 330
    .line 331
    iget-object v4, v9, Llw;->k:Ljava/lang/String;

    .line 332
    .line 333
    move-object/from16 v18, v7

    .line 334
    .line 335
    const/4 v7, 0x2

    .line 336
    invoke-static {v7, v4}, Lb11;->s(ILjava/lang/String;)Ljava/lang/String;

    .line 337
    .line 338
    .line 339
    move-result-object v4

    .line 340
    invoke-static {v4}, Lnf0;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 341
    .line 342
    .line 343
    move-result-object v19

    .line 344
    new-instance v7, Lkw;

    .line 345
    .line 346
    invoke-direct {v7}, Lkw;-><init>()V

    .line 347
    .line 348
    .line 349
    move/from16 v24, v8

    .line 350
    .line 351
    iget-object v8, v9, Llw;->a:Ljava/lang/String;

    .line 352
    .line 353
    iput-object v8, v7, Lkw;->a:Ljava/lang/String;

    .line 354
    .line 355
    iget-object v8, v9, Llw;->b:Ljava/lang/String;

    .line 356
    .line 357
    iput-object v8, v7, Lkw;->b:Ljava/lang/String;

    .line 358
    .line 359
    iget-object v8, v9, Llw;->c:Lv40;

    .line 360
    .line 361
    invoke-static {v8}, Lv40;->j(Ljava/util/Collection;)Lv40;

    .line 362
    .line 363
    .line 364
    move-result-object v8

    .line 365
    iput-object v8, v7, Lkw;->c:Lv40;

    .line 366
    .line 367
    iget-object v8, v9, Llw;->n:Ljava/lang/String;

    .line 368
    .line 369
    invoke-static {v8}, Lnf0;->m(Ljava/lang/String;)Ljava/lang/String;

    .line 370
    .line 371
    .line 372
    move-result-object v8

    .line 373
    iput-object v8, v7, Lkw;->m:Ljava/lang/String;

    .line 374
    .line 375
    invoke-static/range {v19 .. v19}, Lnf0;->m(Ljava/lang/String;)Ljava/lang/String;

    .line 376
    .line 377
    .line 378
    move-result-object v8

    .line 379
    iput-object v8, v7, Lkw;->n:Ljava/lang/String;

    .line 380
    .line 381
    iput-object v4, v7, Lkw;->j:Ljava/lang/String;

    .line 382
    .line 383
    iget-object v4, v9, Llw;->l:Ldf0;

    .line 384
    .line 385
    iput-object v4, v7, Lkw;->k:Ldf0;

    .line 386
    .line 387
    iget v4, v9, Llw;->h:I

    .line 388
    .line 389
    iput v4, v7, Lkw;->h:I

    .line 390
    .line 391
    iget v4, v9, Llw;->i:I

    .line 392
    .line 393
    iput v4, v7, Lkw;->i:I

    .line 394
    .line 395
    iget v4, v9, Llw;->v:I

    .line 396
    .line 397
    iput v4, v7, Lkw;->u:I

    .line 398
    .line 399
    iget v4, v9, Llw;->w:I

    .line 400
    .line 401
    iput v4, v7, Lkw;->v:I

    .line 402
    .line 403
    iget v4, v9, Llw;->A:F

    .line 404
    .line 405
    invoke-virtual {v7, v4}, Lkw;->b(F)V

    .line 406
    .line 407
    .line 408
    iget v4, v9, Llw;->e:I

    .line 409
    .line 410
    iput v4, v7, Lkw;->e:I

    .line 411
    .line 412
    iget v4, v9, Llw;->f:I

    .line 413
    .line 414
    iput v4, v7, Lkw;->f:I

    .line 415
    .line 416
    iget-object v4, v9, Llw;->G:Lnh;

    .line 417
    .line 418
    iput-object v4, v7, Lkw;->F:Lnh;

    .line 419
    .line 420
    new-instance v4, Llw;

    .line 421
    .line 422
    invoke-direct {v4, v7}, Llw;-><init>(Lkw;)V

    .line 423
    .line 424
    .line 425
    aput-object v4, v3, v24

    .line 426
    .line 427
    add-int/lit8 v8, v24, 0x1

    .line 428
    .line 429
    move-object/from16 v4, v16

    .line 430
    .line 431
    move-object/from16 v7, v18

    .line 432
    .line 433
    goto :goto_8

    .line 434
    :cond_d
    move-object/from16 v16, v4

    .line 435
    .line 436
    move-object/from16 v18, v7

    .line 437
    .line 438
    new-instance v4, Lyy0;

    .line 439
    .line 440
    invoke-direct {v4, v1, v3}, Lyy0;-><init>(Ljava/lang/String;[Llw;)V

    .line 441
    .line 442
    .line 443
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 444
    .line 445
    .line 446
    if-lez v17, :cond_f

    .line 447
    .line 448
    if-nez v5, :cond_e

    .line 449
    .line 450
    invoke-interface {v12}, Ljava/util/List;->isEmpty()Z

    .line 451
    .line 452
    .line 453
    move-result v3

    .line 454
    if-eqz v3, :cond_f

    .line 455
    .line 456
    :cond_e
    aget-object v3, v16, p1

    .line 457
    .line 458
    move/from16 v4, p1

    .line 459
    .line 460
    invoke-static {v3, v5, v4}, Lj10;->f(Llw;Llw;Z)Llw;

    .line 461
    .line 462
    .line 463
    move-result-object v3

    .line 464
    invoke-virtual {v3}, Llw;->a()Lkw;

    .line 465
    .line 466
    .line 467
    move-result-object v3

    .line 468
    iput-object v1, v3, Lkw;->l:Ljava/lang/String;

    .line 469
    .line 470
    new-instance v4, Llw;

    .line 471
    .line 472
    invoke-direct {v4, v3}, Llw;-><init>(Lkw;)V

    .line 473
    .line 474
    .line 475
    new-instance v3, Lyy0;

    .line 476
    .line 477
    const-string v5, "main:audio"

    .line 478
    .line 479
    filled-new-array {v4}, [Llw;

    .line 480
    .line 481
    .line 482
    move-result-object v4

    .line 483
    invoke-direct {v3, v5, v4}, Lyy0;-><init>(Ljava/lang/String;[Llw;)V

    .line 484
    .line 485
    .line 486
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 487
    .line 488
    .line 489
    :cond_f
    if-eqz v6, :cond_12

    .line 490
    .line 491
    const/4 v3, 0x0

    .line 492
    :goto_9
    invoke-interface {v6}, Ljava/util/List;->size()I

    .line 493
    .line 494
    .line 495
    move-result v4

    .line 496
    if-ge v3, v4, :cond_12

    .line 497
    .line 498
    const-string v4, "main:cc:"

    .line 499
    .line 500
    invoke-static {v3, v4}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 501
    .line 502
    .line 503
    move-result-object v4

    .line 504
    invoke-interface {v6, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 505
    .line 506
    .line 507
    move-result-object v5

    .line 508
    check-cast v5, Llw;

    .line 509
    .line 510
    invoke-virtual {v10, v5}, Li;->g(Llw;)Llw;

    .line 511
    .line 512
    .line 513
    move-result-object v5

    .line 514
    invoke-virtual {v5}, Llw;->a()Lkw;

    .line 515
    .line 516
    .line 517
    move-result-object v5

    .line 518
    iput-object v1, v5, Lkw;->l:Ljava/lang/String;

    .line 519
    .line 520
    new-instance v7, Llw;

    .line 521
    .line 522
    invoke-direct {v7, v5}, Llw;-><init>(Lkw;)V

    .line 523
    .line 524
    .line 525
    new-instance v5, Lyy0;

    .line 526
    .line 527
    filled-new-array {v7}, [Llw;

    .line 528
    .line 529
    .line 530
    move-result-object v7

    .line 531
    invoke-direct {v5, v4, v7}, Lyy0;-><init>(Ljava/lang/String;[Llw;)V

    .line 532
    .line 533
    .line 534
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 535
    .line 536
    .line 537
    add-int/lit8 v3, v3, 0x1

    .line 538
    .line 539
    goto :goto_9

    .line 540
    :cond_10
    move-object/from16 v16, v4

    .line 541
    .line 542
    move-object/from16 v18, v7

    .line 543
    .line 544
    new-array v3, v11, [Llw;

    .line 545
    .line 546
    const/4 v4, 0x0

    .line 547
    :goto_a
    if-ge v4, v11, :cond_11

    .line 548
    .line 549
    aget-object v6, v16, v4

    .line 550
    .line 551
    const/4 v7, 0x1

    .line 552
    invoke-static {v6, v5, v7}, Lj10;->f(Llw;Llw;Z)Llw;

    .line 553
    .line 554
    .line 555
    move-result-object v6

    .line 556
    aput-object v6, v3, v4

    .line 557
    .line 558
    add-int/lit8 v4, v4, 0x1

    .line 559
    .line 560
    goto :goto_a

    .line 561
    :cond_11
    new-instance v4, Lyy0;

    .line 562
    .line 563
    invoke-direct {v4, v1, v3}, Lyy0;-><init>(Ljava/lang/String;[Llw;)V

    .line 564
    .line 565
    .line 566
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 567
    .line 568
    .line 569
    :cond_12
    new-instance v3, Lyy0;

    .line 570
    .line 571
    new-instance v4, Lkw;

    .line 572
    .line 573
    invoke-direct {v4}, Lkw;-><init>()V

    .line 574
    .line 575
    .line 576
    move-object/from16 v11, v23

    .line 577
    .line 578
    iput-object v11, v4, Lkw;->a:Ljava/lang/String;

    .line 579
    .line 580
    invoke-static {v15}, Lnf0;->m(Ljava/lang/String;)Ljava/lang/String;

    .line 581
    .line 582
    .line 583
    move-result-object v5

    .line 584
    iput-object v5, v4, Lkw;->n:Ljava/lang/String;

    .line 585
    .line 586
    iput-object v1, v4, Lkw;->l:Ljava/lang/String;

    .line 587
    .line 588
    new-instance v1, Llw;

    .line 589
    .line 590
    invoke-direct {v1, v4}, Llw;-><init>(Lkw;)V

    .line 591
    .line 592
    .line 593
    filled-new-array {v1}, [Llw;

    .line 594
    .line 595
    .line 596
    move-result-object v1

    .line 597
    const-string v4, "main:id3"

    .line 598
    .line 599
    invoke-direct {v3, v4, v1}, Lyy0;-><init>(Ljava/lang/String;[Llw;)V

    .line 600
    .line 601
    .line 602
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 603
    .line 604
    .line 605
    const/4 v4, 0x0

    .line 606
    new-array v1, v4, [Lyy0;

    .line 607
    .line 608
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 609
    .line 610
    .line 611
    move-result-object v1

    .line 612
    check-cast v1, [Lyy0;

    .line 613
    .line 614
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    .line 615
    .line 616
    .line 617
    move-result v0

    .line 618
    filled-new-array {v0}, [I

    .line 619
    .line 620
    .line 621
    move-result-object v0

    .line 622
    invoke-virtual {v2, v1, v0}, Lk20;->G([Lyy0;[I)V

    .line 623
    .line 624
    .line 625
    goto :goto_b

    .line 626
    :cond_13
    move-object/from16 v18, v7

    .line 627
    .line 628
    move-object/from16 v11, v23

    .line 629
    .line 630
    goto :goto_b

    .line 631
    :cond_14
    move-object v11, v4

    .line 632
    move-object v10, v5

    .line 633
    move/from16 v21, v6

    .line 634
    .line 635
    move-object/from16 v18, v7

    .line 636
    .line 637
    :goto_b
    new-instance v0, Ljava/util/ArrayList;

    .line 638
    .line 639
    invoke-interface {v12}, Ljava/util/List;->size()I

    .line 640
    .line 641
    .line 642
    move-result v1

    .line 643
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 644
    .line 645
    .line 646
    new-instance v1, Ljava/util/ArrayList;

    .line 647
    .line 648
    invoke-interface {v12}, Ljava/util/List;->size()I

    .line 649
    .line 650
    .line 651
    move-result v2

    .line 652
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 653
    .line 654
    .line 655
    new-instance v2, Ljava/util/HashSet;

    .line 656
    .line 657
    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 658
    .line 659
    .line 660
    const/4 v3, 0x0

    .line 661
    :goto_c
    invoke-interface {v12}, Ljava/util/List;->size()I

    .line 662
    .line 663
    .line 664
    move-result v4

    .line 665
    if-ge v3, v4, :cond_1a

    .line 666
    .line 667
    invoke-interface {v12, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 668
    .line 669
    .line 670
    move-result-object v4

    .line 671
    check-cast v4, Lf20;

    .line 672
    .line 673
    iget-object v4, v4, Lf20;->a:Le20;

    .line 674
    .line 675
    iget-object v4, v4, Le20;->c:Ljava/lang/String;

    .line 676
    .line 677
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 678
    .line 679
    .line 680
    invoke-virtual {v2, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 681
    .line 682
    .line 683
    move-result v5

    .line 684
    if-nez v5, :cond_15

    .line 685
    .line 686
    move-object/from16 v17, v0

    .line 687
    .line 688
    move-object/from16 v19, v2

    .line 689
    .line 690
    move/from16 v22, v3

    .line 691
    .line 692
    move-object/from16 v7, v18

    .line 693
    .line 694
    move-object/from16 v0, p0

    .line 695
    .line 696
    move-object/from16 v18, v12

    .line 697
    .line 698
    move-object v12, v1

    .line 699
    goto/16 :goto_f

    .line 700
    .line 701
    :cond_15
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 702
    .line 703
    .line 704
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 705
    .line 706
    .line 707
    const/4 v5, 0x0

    .line 708
    const/16 v16, 0x1

    .line 709
    .line 710
    :goto_d
    invoke-interface {v12}, Ljava/util/List;->size()I

    .line 711
    .line 712
    .line 713
    move-result v6

    .line 714
    if-ge v5, v6, :cond_18

    .line 715
    .line 716
    invoke-interface {v12, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 717
    .line 718
    .line 719
    move-result-object v6

    .line 720
    check-cast v6, Lf20;

    .line 721
    .line 722
    iget-object v6, v6, Lf20;->a:Le20;

    .line 723
    .line 724
    iget-object v6, v6, Le20;->c:Ljava/lang/String;

    .line 725
    .line 726
    invoke-virtual {v4, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 727
    .line 728
    .line 729
    move-result v6

    .line 730
    if-eqz v6, :cond_17

    .line 731
    .line 732
    invoke-interface {v12, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 733
    .line 734
    .line 735
    move-result-object v6

    .line 736
    check-cast v6, Lf20;

    .line 737
    .line 738
    iget-object v7, v6, Lf20;->a:Le20;

    .line 739
    .line 740
    iget-object v7, v7, Le20;->a:Llw;

    .line 741
    .line 742
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 743
    .line 744
    .line 745
    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 746
    .line 747
    .line 748
    iget-object v6, v7, Llw;->k:Ljava/lang/String;

    .line 749
    .line 750
    const/4 v7, 0x1

    .line 751
    invoke-static {v7, v6}, Lb11;->r(ILjava/lang/String;)I

    .line 752
    .line 753
    .line 754
    move-result v6

    .line 755
    if-ne v6, v7, :cond_16

    .line 756
    .line 757
    const/4 v8, 0x1

    .line 758
    goto :goto_e

    .line 759
    :cond_16
    const/4 v8, 0x0

    .line 760
    :goto_e
    and-int v6, v16, v8

    .line 761
    .line 762
    move/from16 v16, v6

    .line 763
    .line 764
    :cond_17
    add-int/lit8 v5, v5, 0x1

    .line 765
    .line 766
    goto :goto_d

    .line 767
    :cond_18
    const-string v5, "audio:"

    .line 768
    .line 769
    invoke-virtual {v5, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 770
    .line 771
    .line 772
    move-result-object v4

    .line 773
    const/4 v5, 0x0

    .line 774
    new-array v6, v5, [Lf20;

    .line 775
    .line 776
    sget-object v7, Lb11;->a:Ljava/lang/String;

    .line 777
    .line 778
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 779
    .line 780
    .line 781
    move-result-object v6

    .line 782
    check-cast v6, [Lf20;

    .line 783
    .line 784
    new-array v7, v5, [Llw;

    .line 785
    .line 786
    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 787
    .line 788
    .line 789
    move-result-object v5

    .line 790
    check-cast v5, [Llw;

    .line 791
    .line 792
    move-object v7, v1

    .line 793
    move-object v1, v4

    .line 794
    move-object v4, v5

    .line 795
    const/4 v5, 0x0

    .line 796
    move v8, v3

    .line 797
    move-object v3, v6

    .line 798
    sget-object v6, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 799
    .line 800
    move-object v9, v2

    .line 801
    const/4 v2, 0x1

    .line 802
    move-object/from16 v17, v12

    .line 803
    .line 804
    move-object v12, v7

    .line 805
    move-object/from16 v7, v18

    .line 806
    .line 807
    move-object/from16 v18, v17

    .line 808
    .line 809
    move-object/from16 v17, v0

    .line 810
    .line 811
    move/from16 v22, v8

    .line 812
    .line 813
    move-object/from16 v19, v9

    .line 814
    .line 815
    move-object/from16 v0, p0

    .line 816
    .line 817
    move-wide/from16 v8, p2

    .line 818
    .line 819
    invoke-virtual/range {v0 .. v9}, Lj10;->e(Ljava/lang/String;I[Lf20;[Llw;Llw;Ljava/util/List;Ljava/util/Map;J)Lk20;

    .line 820
    .line 821
    .line 822
    move-result-object v2

    .line 823
    invoke-virtual {v14, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 824
    .line 825
    .line 826
    if-eqz v21, :cond_19

    .line 827
    .line 828
    if-eqz v16, :cond_19

    .line 829
    .line 830
    new-instance v3, Lyy0;

    .line 831
    .line 832
    const-string v4, ":id3"

    .line 833
    .line 834
    invoke-virtual {v1, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 835
    .line 836
    .line 837
    move-result-object v4

    .line 838
    new-instance v5, Lkw;

    .line 839
    .line 840
    invoke-direct {v5}, Lkw;-><init>()V

    .line 841
    .line 842
    .line 843
    iput-object v11, v5, Lkw;->a:Ljava/lang/String;

    .line 844
    .line 845
    invoke-static {v15}, Lnf0;->m(Ljava/lang/String;)Ljava/lang/String;

    .line 846
    .line 847
    .line 848
    move-result-object v6

    .line 849
    iput-object v6, v5, Lkw;->n:Ljava/lang/String;

    .line 850
    .line 851
    iput-object v1, v5, Lkw;->l:Ljava/lang/String;

    .line 852
    .line 853
    new-instance v6, Llw;

    .line 854
    .line 855
    invoke-direct {v6, v5}, Llw;-><init>(Lkw;)V

    .line 856
    .line 857
    .line 858
    filled-new-array {v6}, [Llw;

    .line 859
    .line 860
    .line 861
    move-result-object v5

    .line 862
    invoke-direct {v3, v4, v5}, Lyy0;-><init>(Ljava/lang/String;[Llw;)V

    .line 863
    .line 864
    .line 865
    const/4 v4, 0x0

    .line 866
    new-array v5, v4, [Llw;

    .line 867
    .line 868
    invoke-virtual {v12, v5}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 869
    .line 870
    .line 871
    move-result-object v4

    .line 872
    check-cast v4, [Llw;

    .line 873
    .line 874
    new-instance v5, Lyy0;

    .line 875
    .line 876
    invoke-direct {v5, v1, v4}, Lyy0;-><init>(Ljava/lang/String;[Llw;)V

    .line 877
    .line 878
    .line 879
    filled-new-array {v5, v3}, [Lyy0;

    .line 880
    .line 881
    .line 882
    move-result-object v1

    .line 883
    const/16 v20, 0x1

    .line 884
    .line 885
    filled-new-array/range {v20 .. v20}, [I

    .line 886
    .line 887
    .line 888
    move-result-object v3

    .line 889
    invoke-virtual {v2, v1, v3}, Lk20;->G([Lyy0;[I)V

    .line 890
    .line 891
    .line 892
    :cond_19
    :goto_f
    add-int/lit8 v3, v22, 0x1

    .line 893
    .line 894
    move-object v1, v12

    .line 895
    move-object/from16 v0, v17

    .line 896
    .line 897
    move-object/from16 v12, v18

    .line 898
    .line 899
    move-object/from16 v2, v19

    .line 900
    .line 901
    move-object/from16 v18, v7

    .line 902
    .line 903
    goto/16 :goto_c

    .line 904
    .line 905
    :cond_1a
    move-object/from16 v0, p0

    .line 906
    .line 907
    move-object/from16 v7, v18

    .line 908
    .line 909
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    .line 910
    .line 911
    .line 912
    move-result v1

    .line 913
    iput v1, v0, Lj10;->D:I

    .line 914
    .line 915
    new-instance v11, Ljava/util/ArrayList;

    .line 916
    .line 917
    invoke-interface {v13}, Ljava/util/List;->size()I

    .line 918
    .line 919
    .line 920
    move-result v1

    .line 921
    invoke-direct {v11, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 922
    .line 923
    .line 924
    new-instance v12, Ljava/util/ArrayList;

    .line 925
    .line 926
    invoke-interface {v13}, Ljava/util/List;->size()I

    .line 927
    .line 928
    .line 929
    move-result v1

    .line 930
    invoke-direct {v12, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 931
    .line 932
    .line 933
    new-instance v15, Ljava/util/HashSet;

    .line 934
    .line 935
    invoke-direct {v15}, Ljava/util/HashSet;-><init>()V

    .line 936
    .line 937
    .line 938
    const/4 v1, 0x0

    .line 939
    :goto_10
    invoke-interface {v13}, Ljava/util/List;->size()I

    .line 940
    .line 941
    .line 942
    move-result v2

    .line 943
    if-ge v1, v2, :cond_1f

    .line 944
    .line 945
    invoke-interface {v13, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 946
    .line 947
    .line 948
    move-result-object v2

    .line 949
    check-cast v2, Lf20;

    .line 950
    .line 951
    iget-object v2, v2, Lf20;->a:Le20;

    .line 952
    .line 953
    iget-object v2, v2, Le20;->c:Ljava/lang/String;

    .line 954
    .line 955
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 956
    .line 957
    .line 958
    invoke-virtual {v15, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 959
    .line 960
    .line 961
    move-result v3

    .line 962
    if-nez v3, :cond_1b

    .line 963
    .line 964
    move/from16 v16, v1

    .line 965
    .line 966
    const/4 v4, 0x0

    .line 967
    goto/16 :goto_13

    .line 968
    .line 969
    :cond_1b
    invoke-virtual {v11}, Ljava/util/ArrayList;->clear()V

    .line 970
    .line 971
    .line 972
    invoke-virtual {v12}, Ljava/util/ArrayList;->clear()V

    .line 973
    .line 974
    .line 975
    const/4 v3, 0x0

    .line 976
    :goto_11
    invoke-interface {v13}, Ljava/util/List;->size()I

    .line 977
    .line 978
    .line 979
    move-result v4

    .line 980
    if-ge v3, v4, :cond_1d

    .line 981
    .line 982
    invoke-interface {v13, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 983
    .line 984
    .line 985
    move-result-object v4

    .line 986
    check-cast v4, Lf20;

    .line 987
    .line 988
    iget-object v4, v4, Lf20;->a:Le20;

    .line 989
    .line 990
    iget-object v4, v4, Le20;->c:Ljava/lang/String;

    .line 991
    .line 992
    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 993
    .line 994
    .line 995
    move-result v4

    .line 996
    if-eqz v4, :cond_1c

    .line 997
    .line 998
    invoke-interface {v13, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 999
    .line 1000
    .line 1001
    move-result-object v4

    .line 1002
    check-cast v4, Lf20;

    .line 1003
    .line 1004
    invoke-virtual {v11, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1005
    .line 1006
    .line 1007
    iget-object v4, v4, Lf20;->a:Le20;

    .line 1008
    .line 1009
    iget-object v4, v4, Le20;->a:Llw;

    .line 1010
    .line 1011
    invoke-virtual {v12, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1012
    .line 1013
    .line 1014
    :cond_1c
    add-int/lit8 v3, v3, 0x1

    .line 1015
    .line 1016
    goto :goto_11

    .line 1017
    :cond_1d
    const-string v3, "subtitle:"

    .line 1018
    .line 1019
    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 1020
    .line 1021
    .line 1022
    move-result-object v2

    .line 1023
    const/4 v4, 0x0

    .line 1024
    new-array v3, v4, [Llw;

    .line 1025
    .line 1026
    invoke-virtual {v12, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 1027
    .line 1028
    .line 1029
    move-result-object v3

    .line 1030
    check-cast v3, [Llw;

    .line 1031
    .line 1032
    new-array v5, v4, [Lf20;

    .line 1033
    .line 1034
    sget-object v4, Lb11;->a:Ljava/lang/String;

    .line 1035
    .line 1036
    invoke-virtual {v11, v5}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 1037
    .line 1038
    .line 1039
    move-result-object v4

    .line 1040
    check-cast v4, [Lf20;

    .line 1041
    .line 1042
    sget-object v5, Lv40;->j:Ls40;

    .line 1043
    .line 1044
    sget-object v6, Lzn0;->m:Lzn0;

    .line 1045
    .line 1046
    move v5, v1

    .line 1047
    move-object v1, v2

    .line 1048
    const/4 v2, 0x3

    .line 1049
    move v8, v5

    .line 1050
    const/4 v5, 0x0

    .line 1051
    move-object v9, v4

    .line 1052
    move-object v4, v3

    .line 1053
    move-object v3, v9

    .line 1054
    move/from16 v16, v8

    .line 1055
    .line 1056
    move-wide/from16 v8, p2

    .line 1057
    .line 1058
    invoke-virtual/range {v0 .. v9}, Lj10;->e(Ljava/lang/String;I[Lf20;[Llw;Llw;Ljava/util/List;Ljava/util/Map;J)Lk20;

    .line 1059
    .line 1060
    .line 1061
    move-result-object v2

    .line 1062
    invoke-virtual {v14, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1063
    .line 1064
    .line 1065
    array-length v3, v4

    .line 1066
    new-array v5, v3, [Llw;

    .line 1067
    .line 1068
    const/4 v6, 0x0

    .line 1069
    :goto_12
    if-ge v6, v3, :cond_1e

    .line 1070
    .line 1071
    aget-object v8, v4, v6

    .line 1072
    .line 1073
    invoke-virtual {v10, v8}, Li;->g(Llw;)Llw;

    .line 1074
    .line 1075
    .line 1076
    move-result-object v8

    .line 1077
    aput-object v8, v5, v6

    .line 1078
    .line 1079
    add-int/lit8 v6, v6, 0x1

    .line 1080
    .line 1081
    goto :goto_12

    .line 1082
    :cond_1e
    new-instance v3, Lyy0;

    .line 1083
    .line 1084
    invoke-direct {v3, v1, v5}, Lyy0;-><init>(Ljava/lang/String;[Llw;)V

    .line 1085
    .line 1086
    .line 1087
    filled-new-array {v3}, [Lyy0;

    .line 1088
    .line 1089
    .line 1090
    move-result-object v1

    .line 1091
    const/4 v4, 0x0

    .line 1092
    new-array v3, v4, [I

    .line 1093
    .line 1094
    invoke-virtual {v2, v1, v3}, Lk20;->G([Lyy0;[I)V

    .line 1095
    .line 1096
    .line 1097
    :goto_13
    add-int/lit8 v1, v16, 0x1

    .line 1098
    .line 1099
    goto/16 :goto_10

    .line 1100
    .line 1101
    :cond_1f
    const/4 v4, 0x0

    .line 1102
    new-array v1, v4, [Lk20;

    .line 1103
    .line 1104
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 1105
    .line 1106
    .line 1107
    move-result-object v1

    .line 1108
    check-cast v1, [Lk20;

    .line 1109
    .line 1110
    iput-object v1, v0, Lj10;->B:[Lk20;

    .line 1111
    .line 1112
    array-length v1, v1

    .line 1113
    iput v1, v0, Lj10;->z:I

    .line 1114
    .line 1115
    move v1, v4

    .line 1116
    :goto_14
    iget v2, v0, Lj10;->D:I

    .line 1117
    .line 1118
    iget-object v3, v0, Lj10;->B:[Lk20;

    .line 1119
    .line 1120
    if-ge v1, v2, :cond_20

    .line 1121
    .line 1122
    aget-object v2, v3, v1

    .line 1123
    .line 1124
    iget-object v2, v2, Lk20;->l:Lg10;

    .line 1125
    .line 1126
    const/4 v7, 0x1

    .line 1127
    iput-boolean v7, v2, Lg10;->m:Z

    .line 1128
    .line 1129
    add-int/lit8 v1, v1, 0x1

    .line 1130
    .line 1131
    goto :goto_14

    .line 1132
    :cond_20
    array-length v1, v3

    .line 1133
    move v10, v4

    .line 1134
    :goto_15
    if-ge v10, v1, :cond_22

    .line 1135
    .line 1136
    aget-object v2, v3, v10

    .line 1137
    .line 1138
    iget-boolean v4, v2, Lk20;->L:Z

    .line 1139
    .line 1140
    if-nez v4, :cond_21

    .line 1141
    .line 1142
    new-instance v4, Ls80;

    .line 1143
    .line 1144
    invoke-direct {v4}, Ls80;-><init>()V

    .line 1145
    .line 1146
    .line 1147
    iget-wide v5, v2, Lk20;->X:J

    .line 1148
    .line 1149
    iput-wide v5, v4, Ls80;->a:J

    .line 1150
    .line 1151
    new-instance v5, Lt80;

    .line 1152
    .line 1153
    invoke-direct {v5, v4}, Lt80;-><init>(Ls80;)V

    .line 1154
    .line 1155
    .line 1156
    invoke-virtual {v2, v5}, Lk20;->o(Lt80;)Z

    .line 1157
    .line 1158
    .line 1159
    :cond_21
    add-int/lit8 v10, v10, 0x1

    .line 1160
    .line 1161
    goto :goto_15

    .line 1162
    :cond_22
    iget-object v1, v0, Lj10;->B:[Lk20;

    .line 1163
    .line 1164
    iput-object v1, v0, Lj10;->C:[Lk20;

    .line 1165
    .line 1166
    return-void
.end method

.method public final l([Lzc;[Z[Loq0;[ZJ)J
    .locals 40

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-wide/from16 v3, p5

    .line 6
    .line 7
    array-length v5, v1

    .line 8
    new-array v5, v5, [I

    .line 9
    .line 10
    array-length v6, v1

    .line 11
    new-array v6, v6, [I

    .line 12
    .line 13
    const/4 v8, 0x0

    .line 14
    :goto_0
    array-length v9, v1

    .line 15
    iget-object v10, v0, Lj10;->r:Ljava/util/IdentityHashMap;

    .line 16
    .line 17
    const/4 v11, -0x1

    .line 18
    if-ge v8, v9, :cond_4

    .line 19
    .line 20
    aget-object v9, p3, v8

    .line 21
    .line 22
    if-nez v9, :cond_0

    .line 23
    .line 24
    move v9, v11

    .line 25
    goto :goto_1

    .line 26
    :cond_0
    invoke-virtual {v10, v9}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object v9

    .line 30
    check-cast v9, Ljava/lang/Integer;

    .line 31
    .line 32
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    .line 33
    .line 34
    .line 35
    move-result v9

    .line 36
    :goto_1
    aput v9, v5, v8

    .line 37
    .line 38
    aput v11, v6, v8

    .line 39
    .line 40
    aget-object v9, v1, v8

    .line 41
    .line 42
    if-eqz v9, :cond_3

    .line 43
    .line 44
    iget-object v9, v9, Lzc;->a:Lyy0;

    .line 45
    .line 46
    const/4 v10, 0x0

    .line 47
    :goto_2
    iget-object v12, v0, Lj10;->B:[Lk20;

    .line 48
    .line 49
    array-length v13, v12

    .line 50
    if-ge v10, v13, :cond_3

    .line 51
    .line 52
    aget-object v12, v12, v10

    .line 53
    .line 54
    invoke-virtual {v12}, Lk20;->c()V

    .line 55
    .line 56
    .line 57
    iget-object v12, v12, Lk20;->Q:Lzy0;

    .line 58
    .line 59
    iget-object v12, v12, Lzy0;->b:Lzn0;

    .line 60
    .line 61
    invoke-virtual {v12, v9}, Lv40;->indexOf(Ljava/lang/Object;)I

    .line 62
    .line 63
    .line 64
    move-result v12

    .line 65
    if-ltz v12, :cond_1

    .line 66
    .line 67
    goto :goto_3

    .line 68
    :cond_1
    move v12, v11

    .line 69
    :goto_3
    if-eq v12, v11, :cond_2

    .line 70
    .line 71
    aput v10, v6, v8

    .line 72
    .line 73
    goto :goto_4

    .line 74
    :cond_2
    add-int/lit8 v10, v10, 0x1

    .line 75
    .line 76
    goto :goto_2

    .line 77
    :cond_3
    :goto_4
    add-int/lit8 v8, v8, 0x1

    .line 78
    .line 79
    goto :goto_0

    .line 80
    :cond_4
    invoke-virtual {v10}, Ljava/util/IdentityHashMap;->clear()V

    .line 81
    .line 82
    .line 83
    array-length v8, v1

    .line 84
    new-array v9, v8, [Loq0;

    .line 85
    .line 86
    array-length v12, v1

    .line 87
    new-array v13, v12, [Loq0;

    .line 88
    .line 89
    array-length v14, v1

    .line 90
    new-array v15, v14, [Lzc;

    .line 91
    .line 92
    const/16 v16, 0x0

    .line 93
    .line 94
    iget-object v7, v0, Lj10;->B:[Lk20;

    .line 95
    .line 96
    array-length v7, v7

    .line 97
    new-array v7, v7, [Lk20;

    .line 98
    .line 99
    move-object/from16 v17, v5

    .line 100
    .line 101
    move-object/from16 v19, v6

    .line 102
    .line 103
    move/from16 v5, v16

    .line 104
    .line 105
    move v11, v5

    .line 106
    move/from16 v18, v11

    .line 107
    .line 108
    :goto_5
    iget-object v6, v0, Lj10;->B:[Lk20;

    .line 109
    .line 110
    array-length v6, v6

    .line 111
    if-ge v11, v6, :cond_2c

    .line 112
    .line 113
    move-object/from16 v20, v13

    .line 114
    .line 115
    move/from16 v6, v16

    .line 116
    .line 117
    :goto_6
    array-length v13, v1

    .line 118
    move-object/from16 v21, v15

    .line 119
    .line 120
    if-ge v6, v13, :cond_7

    .line 121
    .line 122
    aget v13, v17, v6

    .line 123
    .line 124
    if-ne v13, v11, :cond_5

    .line 125
    .line 126
    aget-object v13, p3, v6

    .line 127
    .line 128
    goto :goto_7

    .line 129
    :cond_5
    const/4 v13, 0x0

    .line 130
    :goto_7
    aput-object v13, v20, v6

    .line 131
    .line 132
    aget v13, v19, v6

    .line 133
    .line 134
    if-ne v13, v11, :cond_6

    .line 135
    .line 136
    aget-object v15, v1, v6

    .line 137
    .line 138
    goto :goto_8

    .line 139
    :cond_6
    const/4 v15, 0x0

    .line 140
    :goto_8
    aput-object v15, v21, v6

    .line 141
    .line 142
    add-int/lit8 v6, v6, 0x1

    .line 143
    .line 144
    move-object/from16 v15, v21

    .line 145
    .line 146
    goto :goto_6

    .line 147
    :cond_7
    iget-object v6, v0, Lj10;->B:[Lk20;

    .line 148
    .line 149
    aget-object v6, v6, v11

    .line 150
    .line 151
    iget-object v13, v6, Lk20;->r:Lv6;

    .line 152
    .line 153
    const/16 v22, 0x0

    .line 154
    .line 155
    iget-object v15, v6, Lk20;->l:Lg10;

    .line 156
    .line 157
    move/from16 v23, v5

    .line 158
    .line 159
    iget-object v5, v15, Lg10;->e:[Lf20;

    .line 160
    .line 161
    move-object/from16 v24, v5

    .line 162
    .line 163
    iget-object v5, v15, Lg10;->g:Lon;

    .line 164
    .line 165
    move-object/from16 v25, v7

    .line 166
    .line 167
    iget-object v7, v6, Lk20;->v:Ljava/util/ArrayList;

    .line 168
    .line 169
    invoke-virtual {v6}, Lk20;->c()V

    .line 170
    .line 171
    .line 172
    move-object/from16 v26, v7

    .line 173
    .line 174
    iget v7, v6, Lk20;->M:I

    .line 175
    .line 176
    move/from16 v27, v7

    .line 177
    .line 178
    move/from16 v7, v16

    .line 179
    .line 180
    :goto_9
    if-ge v7, v14, :cond_c

    .line 181
    .line 182
    aget-object v28, v20, v7

    .line 183
    .line 184
    const/16 v29, 0x1

    .line 185
    .line 186
    move-object/from16 v2, v28

    .line 187
    .line 188
    check-cast v2, Lg20;

    .line 189
    .line 190
    if-eqz v2, :cond_9

    .line 191
    .line 192
    aget-object v28, v21, v7

    .line 193
    .line 194
    if-eqz v28, :cond_8

    .line 195
    .line 196
    aget-boolean v28, p2, v7

    .line 197
    .line 198
    if-nez v28, :cond_9

    .line 199
    .line 200
    :cond_8
    move/from16 v28, v7

    .line 201
    .line 202
    goto :goto_a

    .line 203
    :cond_9
    move/from16 v28, v7

    .line 204
    .line 205
    move/from16 v30, v8

    .line 206
    .line 207
    const/4 v8, -0x1

    .line 208
    goto :goto_b

    .line 209
    :goto_a
    iget v7, v6, Lk20;->M:I

    .line 210
    .line 211
    add-int/lit8 v7, v7, -0x1

    .line 212
    .line 213
    iput v7, v6, Lk20;->M:I

    .line 214
    .line 215
    iget v7, v2, Lg20;->k:I

    .line 216
    .line 217
    move/from16 v30, v8

    .line 218
    .line 219
    const/4 v8, -0x1

    .line 220
    if-eq v7, v8, :cond_b

    .line 221
    .line 222
    iget-object v7, v2, Lg20;->j:Lk20;

    .line 223
    .line 224
    iget v8, v2, Lg20;->c:I

    .line 225
    .line 226
    invoke-virtual {v7}, Lk20;->c()V

    .line 227
    .line 228
    .line 229
    move/from16 v29, v8

    .line 230
    .line 231
    iget-object v8, v7, Lk20;->S:[I

    .line 232
    .line 233
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 234
    .line 235
    .line 236
    iget-object v8, v7, Lk20;->S:[I

    .line 237
    .line 238
    aget v8, v8, v29

    .line 239
    .line 240
    if-ltz v8, :cond_a

    .line 241
    .line 242
    move/from16 v29, v8

    .line 243
    .line 244
    iget-object v8, v7, Lk20;->V:[Z

    .line 245
    .line 246
    aget-boolean v8, v8, v29

    .line 247
    .line 248
    invoke-static {v8}, Lza2;->p(Z)V

    .line 249
    .line 250
    .line 251
    iget-object v7, v7, Lk20;->V:[Z

    .line 252
    .line 253
    aput-boolean v16, v7, v29

    .line 254
    .line 255
    :cond_a
    const/4 v8, -0x1

    .line 256
    iput v8, v2, Lg20;->k:I

    .line 257
    .line 258
    :cond_b
    aput-object v22, v20, v28

    .line 259
    .line 260
    :goto_b
    add-int/lit8 v7, v28, 0x1

    .line 261
    .line 262
    move/from16 v8, v30

    .line 263
    .line 264
    goto :goto_9

    .line 265
    :cond_c
    move/from16 v30, v8

    .line 266
    .line 267
    const/4 v8, -0x1

    .line 268
    const/16 v29, 0x1

    .line 269
    .line 270
    if-nez v18, :cond_d

    .line 271
    .line 272
    iget-boolean v2, v6, Lk20;->a0:Z

    .line 273
    .line 274
    if-eqz v2, :cond_f

    .line 275
    .line 276
    if-nez v27, :cond_e

    .line 277
    .line 278
    :cond_d
    move-object v2, v9

    .line 279
    goto :goto_d

    .line 280
    :cond_e
    move-object v2, v9

    .line 281
    goto :goto_c

    .line 282
    :cond_f
    move-object v2, v9

    .line 283
    iget-wide v8, v6, Lk20;->X:J

    .line 284
    .line 285
    cmp-long v7, v3, v8

    .line 286
    .line 287
    if-eqz v7, :cond_10

    .line 288
    .line 289
    goto :goto_d

    .line 290
    :cond_10
    :goto_c
    move/from16 v7, v16

    .line 291
    .line 292
    goto :goto_e

    .line 293
    :goto_d
    move/from16 v7, v29

    .line 294
    .line 295
    :goto_e
    iget-object v8, v15, Lg10;->s:Lzc;

    .line 296
    .line 297
    move-object/from16 v27, v2

    .line 298
    .line 299
    move v9, v7

    .line 300
    move-object v2, v8

    .line 301
    move/from16 v7, v16

    .line 302
    .line 303
    :goto_f
    if-ge v7, v14, :cond_17

    .line 304
    .line 305
    move/from16 v28, v7

    .line 306
    .line 307
    aget-object v7, v21, v28

    .line 308
    .line 309
    if-nez v7, :cond_11

    .line 310
    .line 311
    move/from16 v39, v14

    .line 312
    .line 313
    goto/16 :goto_12

    .line 314
    .line 315
    :cond_11
    move/from16 v38, v9

    .line 316
    .line 317
    iget-object v9, v6, Lk20;->Q:Lzy0;

    .line 318
    .line 319
    move/from16 v39, v14

    .line 320
    .line 321
    iget-object v14, v7, Lzc;->a:Lyy0;

    .line 322
    .line 323
    iget-object v9, v9, Lzy0;->b:Lzn0;

    .line 324
    .line 325
    invoke-virtual {v9, v14}, Lv40;->indexOf(Ljava/lang/Object;)I

    .line 326
    .line 327
    .line 328
    move-result v9

    .line 329
    if-ltz v9, :cond_12

    .line 330
    .line 331
    goto :goto_10

    .line 332
    :cond_12
    const/4 v9, -0x1

    .line 333
    :goto_10
    iget v14, v6, Lk20;->T:I

    .line 334
    .line 335
    if-ne v9, v14, :cond_14

    .line 336
    .line 337
    iget-object v2, v15, Lg10;->s:Lzc;

    .line 338
    .line 339
    iget-object v14, v2, Lzc;->c:[I

    .line 340
    .line 341
    invoke-virtual {v2}, Lzc;->e()I

    .line 342
    .line 343
    .line 344
    move-result v2

    .line 345
    aget v2, v14, v2

    .line 346
    .line 347
    aget-object v2, v24, v2

    .line 348
    .line 349
    invoke-virtual {v2}, Lf20;->b()Landroid/net/Uri;

    .line 350
    .line 351
    .line 352
    move-result-object v2

    .line 353
    iget-object v14, v5, Lon;->l:Ljava/util/HashMap;

    .line 354
    .line 355
    invoke-virtual {v14, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 356
    .line 357
    .line 358
    move-result-object v14

    .line 359
    check-cast v14, Lnn;

    .line 360
    .line 361
    if-eqz v14, :cond_13

    .line 362
    .line 363
    iget-object v14, v14, Lnn;->b:Ljava/util/HashMap;

    .line 364
    .line 365
    invoke-virtual {v14, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 366
    .line 367
    .line 368
    move-result v31

    .line 369
    invoke-static/range {v31 .. v31}, Lza2;->p(Z)V

    .line 370
    .line 371
    .line 372
    invoke-virtual {v14, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 373
    .line 374
    .line 375
    move-result-object v2

    .line 376
    check-cast v2, Lmn;

    .line 377
    .line 378
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 379
    .line 380
    .line 381
    move/from16 v14, v16

    .line 382
    .line 383
    iput-boolean v14, v2, Lmn;->t:Z

    .line 384
    .line 385
    :cond_13
    iput-object v7, v15, Lg10;->s:Lzc;

    .line 386
    .line 387
    move-object v2, v7

    .line 388
    :cond_14
    aget-object v7, v20, v28

    .line 389
    .line 390
    if-nez v7, :cond_16

    .line 391
    .line 392
    iget v7, v6, Lk20;->M:I

    .line 393
    .line 394
    add-int/lit8 v7, v7, 0x1

    .line 395
    .line 396
    iput v7, v6, Lk20;->M:I

    .line 397
    .line 398
    new-instance v7, Lg20;

    .line 399
    .line 400
    invoke-direct {v7, v6, v9}, Lg20;-><init>(Lk20;I)V

    .line 401
    .line 402
    .line 403
    aput-object v7, v20, v28

    .line 404
    .line 405
    aput-boolean v29, p4, v28

    .line 406
    .line 407
    iget-object v14, v6, Lk20;->S:[I

    .line 408
    .line 409
    if-eqz v14, :cond_16

    .line 410
    .line 411
    invoke-virtual {v7}, Lg20;->a()V

    .line 412
    .line 413
    .line 414
    iget-object v7, v6, Lk20;->S:[I

    .line 415
    .line 416
    aget v7, v7, v9

    .line 417
    .line 418
    if-nez v38, :cond_16

    .line 419
    .line 420
    if-ltz v7, :cond_16

    .line 421
    .line 422
    iget-object v9, v6, Lk20;->D:[Lj20;

    .line 423
    .line 424
    aget-object v7, v9, v7

    .line 425
    .line 426
    invoke-virtual {v7}, Lj20;->j()I

    .line 427
    .line 428
    .line 429
    move-result v9

    .line 430
    if-eqz v9, :cond_15

    .line 431
    .line 432
    move/from16 v9, v29

    .line 433
    .line 434
    invoke-virtual {v7, v3, v4, v9}, Lj20;->q(JZ)Z

    .line 435
    .line 436
    .line 437
    move-result v7

    .line 438
    if-nez v7, :cond_15

    .line 439
    .line 440
    const/4 v7, 0x1

    .line 441
    goto :goto_11

    .line 442
    :cond_15
    const/4 v7, 0x0

    .line 443
    :goto_11
    move v9, v7

    .line 444
    goto :goto_12

    .line 445
    :cond_16
    move/from16 v9, v38

    .line 446
    .line 447
    :goto_12
    add-int/lit8 v7, v28, 0x1

    .line 448
    .line 449
    move/from16 v14, v39

    .line 450
    .line 451
    const/16 v16, 0x0

    .line 452
    .line 453
    const/16 v29, 0x1

    .line 454
    .line 455
    goto/16 :goto_f

    .line 456
    .line 457
    :cond_17
    move/from16 v38, v9

    .line 458
    .line 459
    move/from16 v39, v14

    .line 460
    .line 461
    iget v7, v6, Lk20;->M:I

    .line 462
    .line 463
    if-nez v7, :cond_1c

    .line 464
    .line 465
    iget-object v2, v15, Lg10;->s:Lzc;

    .line 466
    .line 467
    iget-object v7, v2, Lzc;->c:[I

    .line 468
    .line 469
    invoke-virtual {v2}, Lzc;->e()I

    .line 470
    .line 471
    .line 472
    move-result v2

    .line 473
    aget v2, v7, v2

    .line 474
    .line 475
    aget-object v2, v24, v2

    .line 476
    .line 477
    invoke-virtual {v2}, Lf20;->b()Landroid/net/Uri;

    .line 478
    .line 479
    .line 480
    move-result-object v2

    .line 481
    iget-object v5, v5, Lon;->l:Ljava/util/HashMap;

    .line 482
    .line 483
    invoke-virtual {v5, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 484
    .line 485
    .line 486
    move-result-object v5

    .line 487
    check-cast v5, Lnn;

    .line 488
    .line 489
    if-eqz v5, :cond_18

    .line 490
    .line 491
    iget-object v5, v5, Lnn;->b:Ljava/util/HashMap;

    .line 492
    .line 493
    invoke-virtual {v5, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 494
    .line 495
    .line 496
    move-result v7

    .line 497
    invoke-static {v7}, Lza2;->p(Z)V

    .line 498
    .line 499
    .line 500
    invoke-virtual {v5, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 501
    .line 502
    .line 503
    move-result-object v2

    .line 504
    check-cast v2, Lmn;

    .line 505
    .line 506
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 507
    .line 508
    .line 509
    const/4 v14, 0x0

    .line 510
    iput-boolean v14, v2, Lmn;->t:Z

    .line 511
    .line 512
    :cond_18
    move-object/from16 v2, v22

    .line 513
    .line 514
    iput-object v2, v15, Lg10;->o:Lcd;

    .line 515
    .line 516
    iput-object v2, v6, Lk20;->O:Llw;

    .line 517
    .line 518
    const/4 v9, 0x1

    .line 519
    iput-boolean v9, v6, Lk20;->Z:Z

    .line 520
    .line 521
    invoke-virtual/range {v26 .. v26}, Ljava/util/ArrayList;->clear()V

    .line 522
    .line 523
    .line 524
    invoke-virtual {v13}, Lv6;->v()Z

    .line 525
    .line 526
    .line 527
    move-result v2

    .line 528
    if-eqz v2, :cond_1a

    .line 529
    .line 530
    iget-boolean v2, v6, Lk20;->K:Z

    .line 531
    .line 532
    if-eqz v2, :cond_19

    .line 533
    .line 534
    iget-object v2, v6, Lk20;->D:[Lj20;

    .line 535
    .line 536
    array-length v5, v2

    .line 537
    const/4 v7, 0x0

    .line 538
    :goto_13
    if-ge v7, v5, :cond_19

    .line 539
    .line 540
    aget-object v8, v2, v7

    .line 541
    .line 542
    invoke-virtual {v8}, Lj20;->f()V

    .line 543
    .line 544
    .line 545
    add-int/lit8 v7, v7, 0x1

    .line 546
    .line 547
    goto :goto_13

    .line 548
    :cond_19
    iget-object v2, v13, Lv6;->k:Ljava/lang/Object;

    .line 549
    .line 550
    check-cast v2, Lp80;

    .line 551
    .line 552
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 553
    .line 554
    .line 555
    const/4 v14, 0x0

    .line 556
    invoke-virtual {v2, v14}, Lp80;->a(Z)V

    .line 557
    .line 558
    .line 559
    goto :goto_14

    .line 560
    :cond_1a
    invoke-virtual {v6}, Lk20;->H()V

    .line 561
    .line 562
    .line 563
    :cond_1b
    :goto_14
    move/from16 v9, v38

    .line 564
    .line 565
    goto :goto_19

    .line 566
    :cond_1c
    invoke-virtual/range {v26 .. v26}, Ljava/util/ArrayList;->isEmpty()Z

    .line 567
    .line 568
    .line 569
    move-result v5

    .line 570
    if-nez v5, :cond_1f

    .line 571
    .line 572
    invoke-static {v2, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 573
    .line 574
    .line 575
    move-result v5

    .line 576
    if-nez v5, :cond_1f

    .line 577
    .line 578
    iget-boolean v5, v6, Lk20;->a0:Z

    .line 579
    .line 580
    if-nez v5, :cond_1e

    .line 581
    .line 582
    const-wide/16 v7, 0x0

    .line 583
    .line 584
    cmp-long v5, v3, v7

    .line 585
    .line 586
    if-gez v5, :cond_1d

    .line 587
    .line 588
    neg-long v7, v3

    .line 589
    :cond_1d
    move-wide/from16 v32, v7

    .line 590
    .line 591
    invoke-virtual {v6}, Lk20;->B()Li10;

    .line 592
    .line 593
    .line 594
    move-result-object v5

    .line 595
    invoke-virtual {v15, v5, v3, v4}, Lg10;->b(Li10;J)[Lwb0;

    .line 596
    .line 597
    .line 598
    move-result-object v37

    .line 599
    const-wide v34, -0x7fffffffffffffffL    # -4.9E-324

    .line 600
    .line 601
    .line 602
    .line 603
    .line 604
    iget-object v7, v6, Lk20;->w:Ljava/util/List;

    .line 605
    .line 606
    move-object/from16 v31, v2

    .line 607
    .line 608
    move-object/from16 v36, v7

    .line 609
    .line 610
    invoke-virtual/range {v31 .. v37}, Lzc;->k(JJLjava/util/List;[Lwb0;)V

    .line 611
    .line 612
    .line 613
    iget-object v7, v15, Lg10;->i:Lyy0;

    .line 614
    .line 615
    iget-object v5, v5, Lng;->d:Llw;

    .line 616
    .line 617
    invoke-virtual {v7, v5}, Lyy0;->a(Llw;)I

    .line 618
    .line 619
    .line 620
    move-result v5

    .line 621
    iget-object v7, v2, Lzc;->c:[I

    .line 622
    .line 623
    invoke-virtual {v2}, Lzc;->e()I

    .line 624
    .line 625
    .line 626
    move-result v2

    .line 627
    aget v2, v7, v2

    .line 628
    .line 629
    if-eq v2, v5, :cond_1f

    .line 630
    .line 631
    :cond_1e
    const/4 v9, 0x1

    .line 632
    goto :goto_15

    .line 633
    :cond_1f
    const/4 v9, 0x1

    .line 634
    goto :goto_16

    .line 635
    :goto_15
    iput-boolean v9, v6, Lk20;->Z:Z

    .line 636
    .line 637
    move v2, v9

    .line 638
    move/from16 v38, v2

    .line 639
    .line 640
    goto :goto_17

    .line 641
    :goto_16
    move/from16 v2, v18

    .line 642
    .line 643
    :goto_17
    if-eqz v38, :cond_1b

    .line 644
    .line 645
    invoke-virtual {v6, v3, v4, v2}, Lk20;->I(JZ)Z

    .line 646
    .line 647
    .line 648
    const/4 v2, 0x0

    .line 649
    :goto_18
    if-ge v2, v12, :cond_1b

    .line 650
    .line 651
    aget-object v5, v20, v2

    .line 652
    .line 653
    if-eqz v5, :cond_20

    .line 654
    .line 655
    aput-boolean v9, p4, v2

    .line 656
    .line 657
    :cond_20
    add-int/lit8 v2, v2, 0x1

    .line 658
    .line 659
    const/4 v9, 0x1

    .line 660
    goto :goto_18

    .line 661
    :goto_19
    iget-object v2, v6, Lk20;->A:Ljava/util/ArrayList;

    .line 662
    .line 663
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 664
    .line 665
    .line 666
    const/4 v5, 0x0

    .line 667
    :goto_1a
    if-ge v5, v12, :cond_22

    .line 668
    .line 669
    aget-object v7, v20, v5

    .line 670
    .line 671
    if-eqz v7, :cond_21

    .line 672
    .line 673
    check-cast v7, Lg20;

    .line 674
    .line 675
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 676
    .line 677
    .line 678
    :cond_21
    add-int/lit8 v5, v5, 0x1

    .line 679
    .line 680
    goto :goto_1a

    .line 681
    :cond_22
    const/4 v5, 0x1

    .line 682
    iput-boolean v5, v6, Lk20;->a0:Z

    .line 683
    .line 684
    const/4 v2, 0x0

    .line 685
    const/4 v5, 0x0

    .line 686
    :goto_1b
    array-length v7, v1

    .line 687
    if-ge v2, v7, :cond_26

    .line 688
    .line 689
    aget-object v7, v20, v2

    .line 690
    .line 691
    aget v8, v19, v2

    .line 692
    .line 693
    if-ne v8, v11, :cond_23

    .line 694
    .line 695
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 696
    .line 697
    .line 698
    aput-object v7, v27, v2

    .line 699
    .line 700
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 701
    .line 702
    .line 703
    move-result-object v5

    .line 704
    invoke-virtual {v10, v7, v5}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 705
    .line 706
    .line 707
    const/4 v5, 0x1

    .line 708
    goto :goto_1d

    .line 709
    :cond_23
    aget v8, v17, v2

    .line 710
    .line 711
    if-ne v8, v11, :cond_25

    .line 712
    .line 713
    if-nez v7, :cond_24

    .line 714
    .line 715
    const/4 v7, 0x1

    .line 716
    goto :goto_1c

    .line 717
    :cond_24
    const/4 v7, 0x0

    .line 718
    :goto_1c
    invoke-static {v7}, Lza2;->p(Z)V

    .line 719
    .line 720
    .line 721
    :cond_25
    :goto_1d
    add-int/lit8 v2, v2, 0x1

    .line 722
    .line 723
    goto :goto_1b

    .line 724
    :cond_26
    if-eqz v5, :cond_2a

    .line 725
    .line 726
    aput-object v6, v25, v23

    .line 727
    .line 728
    add-int/lit8 v5, v23, 0x1

    .line 729
    .line 730
    if-nez v23, :cond_28

    .line 731
    .line 732
    const/4 v2, 0x1

    .line 733
    iput-boolean v2, v15, Lg10;->m:Z

    .line 734
    .line 735
    if-nez v9, :cond_27

    .line 736
    .line 737
    iget-object v7, v0, Lj10;->C:[Lk20;

    .line 738
    .line 739
    array-length v8, v7

    .line 740
    if-eqz v8, :cond_27

    .line 741
    .line 742
    const/16 v16, 0x0

    .line 743
    .line 744
    aget-object v7, v7, v16

    .line 745
    .line 746
    if-eq v6, v7, :cond_2b

    .line 747
    .line 748
    :cond_27
    iget-object v6, v0, Lj10;->s:Lor1;

    .line 749
    .line 750
    iget-object v6, v6, Lor1;->j:Ljava/lang/Object;

    .line 751
    .line 752
    check-cast v6, Landroid/util/SparseArray;

    .line 753
    .line 754
    invoke-virtual {v6}, Landroid/util/SparseArray;->clear()V

    .line 755
    .line 756
    .line 757
    move/from16 v18, v2

    .line 758
    .line 759
    goto :goto_1f

    .line 760
    :cond_28
    const/4 v2, 0x1

    .line 761
    iget v6, v0, Lj10;->D:I

    .line 762
    .line 763
    if-ge v11, v6, :cond_29

    .line 764
    .line 765
    goto :goto_1e

    .line 766
    :cond_29
    const/4 v2, 0x0

    .line 767
    :goto_1e
    iput-boolean v2, v15, Lg10;->m:Z

    .line 768
    .line 769
    goto :goto_1f

    .line 770
    :cond_2a
    move/from16 v5, v23

    .line 771
    .line 772
    :cond_2b
    :goto_1f
    add-int/lit8 v11, v11, 0x1

    .line 773
    .line 774
    move-object/from16 v13, v20

    .line 775
    .line 776
    move-object/from16 v15, v21

    .line 777
    .line 778
    move-object/from16 v7, v25

    .line 779
    .line 780
    move-object/from16 v9, v27

    .line 781
    .line 782
    move/from16 v8, v30

    .line 783
    .line 784
    move/from16 v14, v39

    .line 785
    .line 786
    const/16 v16, 0x0

    .line 787
    .line 788
    goto/16 :goto_5

    .line 789
    .line 790
    :cond_2c
    move-object/from16 v2, p3

    .line 791
    .line 792
    move/from16 v23, v5

    .line 793
    .line 794
    move-object/from16 v25, v7

    .line 795
    .line 796
    move v5, v8

    .line 797
    move-object v6, v9

    .line 798
    move/from16 v14, v16

    .line 799
    .line 800
    invoke-static {v6, v14, v2, v14, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 801
    .line 802
    .line 803
    move/from16 v5, v23

    .line 804
    .line 805
    move-object/from16 v1, v25

    .line 806
    .line 807
    invoke-static {v5, v1}, Lb11;->K(I[Ljava/lang/Object;)[Ljava/lang/Object;

    .line 808
    .line 809
    .line 810
    move-result-object v1

    .line 811
    check-cast v1, [Lk20;

    .line 812
    .line 813
    iput-object v1, v0, Lj10;->C:[Lk20;

    .line 814
    .line 815
    invoke-static {v1}, Lv40;->k([Ljava/lang/Object;)Lzn0;

    .line 816
    .line 817
    .line 818
    move-result-object v1

    .line 819
    new-instance v2, Loy;

    .line 820
    .line 821
    const/16 v5, 0xe

    .line 822
    .line 823
    invoke-direct {v2, v5}, Loy;-><init>(I)V

    .line 824
    .line 825
    .line 826
    invoke-static {v1, v2}, Ll22;->a(Ljava/util/List;Lbx;)Ljava/util/AbstractList;

    .line 827
    .line 828
    .line 829
    move-result-object v2

    .line 830
    iget-object v5, v0, Lj10;->t:Lbh;

    .line 831
    .line 832
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 833
    .line 834
    .line 835
    new-instance v5, Lti;

    .line 836
    .line 837
    invoke-direct {v5, v1, v2}, Lti;-><init>(Lzn0;Ljava/util/List;)V

    .line 838
    .line 839
    .line 840
    iput-object v5, v0, Lj10;->E:Lti;

    .line 841
    .line 842
    return-wide v3
.end method

.method public final m()Lzy0;
    .locals 0

    .line 1
    iget-object p0, p0, Lj10;->A:Lzy0;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    return-object p0
.end method

.method public final o(Lt80;)Z
    .locals 6

    .line 1
    iget-object v0, p0, Lj10;->A:Lzy0;

    .line 2
    .line 3
    if-nez v0, :cond_2

    .line 4
    .line 5
    iget-object p0, p0, Lj10;->B:[Lk20;

    .line 6
    .line 7
    array-length p1, p0

    .line 8
    const/4 v0, 0x0

    .line 9
    move v1, v0

    .line 10
    :goto_0
    if-ge v1, p1, :cond_1

    .line 11
    .line 12
    aget-object v2, p0, v1

    .line 13
    .line 14
    iget-boolean v3, v2, Lk20;->L:Z

    .line 15
    .line 16
    if-nez v3, :cond_0

    .line 17
    .line 18
    new-instance v3, Ls80;

    .line 19
    .line 20
    invoke-direct {v3}, Ls80;-><init>()V

    .line 21
    .line 22
    .line 23
    iget-wide v4, v2, Lk20;->X:J

    .line 24
    .line 25
    iput-wide v4, v3, Ls80;->a:J

    .line 26
    .line 27
    new-instance v4, Lt80;

    .line 28
    .line 29
    invoke-direct {v4, v3}, Lt80;-><init>(Ls80;)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {v2, v4}, Lk20;->o(Lt80;)Z

    .line 33
    .line 34
    .line 35
    :cond_0
    add-int/lit8 v1, v1, 0x1

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_1
    return v0

    .line 39
    :cond_2
    iget-object p0, p0, Lj10;->E:Lti;

    .line 40
    .line 41
    invoke-virtual {p0, p1}, Lti;->o(Lt80;)Z

    .line 42
    .line 43
    .line 44
    move-result p0

    .line 45
    return p0
.end method

.method public final p()J
    .locals 2

    .line 1
    iget-object p0, p0, Lj10;->E:Lti;

    .line 2
    .line 3
    invoke-virtual {p0}, Lti;->p()J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    return-wide v0
.end method

.method public final r()V
    .locals 4

    .line 1
    iget-object p0, p0, Lj10;->B:[Lk20;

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
    invoke-virtual {v2}, Lk20;->F()V

    .line 10
    .line 11
    .line 12
    iget-boolean v3, v2, Lk20;->b0:Z

    .line 13
    .line 14
    if-eqz v3, :cond_1

    .line 15
    .line 16
    iget-boolean v2, v2, Lk20;->L:Z

    .line 17
    .line 18
    if-eqz v2, :cond_0

    .line 19
    .line 20
    goto :goto_1

    .line 21
    :cond_0
    const-string p0, "Loading finished before preparation is complete."

    .line 22
    .line 23
    const/4 v0, 0x0

    .line 24
    invoke-static {p0, v0}, Lkj0;->a(Ljava/lang/String;Ljava/lang/RuntimeException;)Lkj0;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    throw p0

    .line 29
    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_2
    return-void
.end method

.method public final t(J)J
    .locals 4

    .line 1
    iget-object v0, p0, Lj10;->C:[Lk20;

    .line 2
    .line 3
    array-length v1, v0

    .line 4
    if-lez v1, :cond_1

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    aget-object v0, v0, v1

    .line 8
    .line 9
    invoke-virtual {v0, p1, p2, v1}, Lk20;->I(JZ)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    const/4 v1, 0x1

    .line 14
    :goto_0
    iget-object v2, p0, Lj10;->C:[Lk20;

    .line 15
    .line 16
    array-length v3, v2

    .line 17
    if-ge v1, v3, :cond_0

    .line 18
    .line 19
    aget-object v2, v2, v1

    .line 20
    .line 21
    invoke-virtual {v2, p1, p2, v0}, Lk20;->I(JZ)Z

    .line 22
    .line 23
    .line 24
    add-int/lit8 v1, v1, 0x1

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    if-eqz v0, :cond_1

    .line 28
    .line 29
    iget-object p0, p0, Lj10;->s:Lor1;

    .line 30
    .line 31
    iget-object p0, p0, Lor1;->j:Ljava/lang/Object;

    .line 32
    .line 33
    check-cast p0, Landroid/util/SparseArray;

    .line 34
    .line 35
    invoke-virtual {p0}, Landroid/util/SparseArray;->clear()V

    .line 36
    .line 37
    .line 38
    :cond_1
    return-wide p1
.end method

.method public final u(J)V
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v0, v0, Lj10;->C:[Lk20;

    .line 4
    .line 5
    array-length v1, v0

    .line 6
    const/4 v2, 0x0

    .line 7
    move v3, v2

    .line 8
    :goto_0
    if-ge v3, v1, :cond_6

    .line 9
    .line 10
    aget-object v4, v0, v3

    .line 11
    .line 12
    iget-boolean v5, v4, Lk20;->K:Z

    .line 13
    .line 14
    if-eqz v5, :cond_5

    .line 15
    .line 16
    invoke-virtual {v4}, Lk20;->D()Z

    .line 17
    .line 18
    .line 19
    move-result v5

    .line 20
    if-eqz v5, :cond_0

    .line 21
    .line 22
    goto :goto_7

    .line 23
    :cond_0
    iget-object v5, v4, Lk20;->D:[Lj20;

    .line 24
    .line 25
    array-length v5, v5

    .line 26
    move v6, v2

    .line 27
    :goto_1
    if-ge v6, v5, :cond_5

    .line 28
    .line 29
    iget-object v7, v4, Lk20;->D:[Lj20;

    .line 30
    .line 31
    aget-object v8, v7, v6

    .line 32
    .line 33
    iget-object v7, v4, Lk20;->V:[Z

    .line 34
    .line 35
    aget-boolean v7, v7, v6

    .line 36
    .line 37
    iget-object v14, v8, Lj20;->a:Llq0;

    .line 38
    .line 39
    monitor-enter v8

    .line 40
    :try_start_0
    iget v9, v8, Lj20;->p:I

    .line 41
    .line 42
    const-wide/16 v15, -0x1

    .line 43
    .line 44
    if-eqz v9, :cond_4

    .line 45
    .line 46
    iget-object v10, v8, Lj20;->n:[J

    .line 47
    .line 48
    iget v11, v8, Lj20;->r:I

    .line 49
    .line 50
    aget-wide v12, v10, v11

    .line 51
    .line 52
    cmp-long v10, p1, v12

    .line 53
    .line 54
    if-gez v10, :cond_1

    .line 55
    .line 56
    goto :goto_4

    .line 57
    :cond_1
    if-eqz v7, :cond_2

    .line 58
    .line 59
    iget v7, v8, Lj20;->s:I

    .line 60
    .line 61
    if-eq v7, v9, :cond_2

    .line 62
    .line 63
    add-int/lit8 v9, v7, 0x1

    .line 64
    .line 65
    :cond_2
    move v10, v9

    .line 66
    goto :goto_2

    .line 67
    :catchall_0
    move-exception v0

    .line 68
    goto :goto_6

    .line 69
    :goto_2
    const/4 v13, 0x0

    .line 70
    move v9, v11

    .line 71
    move-wide/from16 v11, p1

    .line 72
    .line 73
    invoke-virtual/range {v8 .. v13}, Lj20;->h(IIJZ)I

    .line 74
    .line 75
    .line 76
    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 77
    const/4 v9, -0x1

    .line 78
    if-ne v7, v9, :cond_3

    .line 79
    .line 80
    monitor-exit v8

    .line 81
    :goto_3
    move-wide v7, v15

    .line 82
    goto :goto_5

    .line 83
    :cond_3
    :try_start_1
    invoke-virtual {v8, v7}, Lj20;->e(I)J

    .line 84
    .line 85
    .line 86
    move-result-wide v15
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 87
    monitor-exit v8

    .line 88
    goto :goto_3

    .line 89
    :cond_4
    :goto_4
    monitor-exit v8

    .line 90
    goto :goto_3

    .line 91
    :goto_5
    invoke-virtual {v14, v7, v8}, Llq0;->a(J)V

    .line 92
    .line 93
    .line 94
    add-int/lit8 v6, v6, 0x1

    .line 95
    .line 96
    goto :goto_1

    .line 97
    :goto_6
    :try_start_2
    monitor-exit v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 98
    throw v0

    .line 99
    :cond_5
    :goto_7
    add-int/lit8 v3, v3, 0x1

    .line 100
    .line 101
    goto :goto_0

    .line 102
    :cond_6
    return-void
.end method

.method public final w(J)V
    .locals 0

    .line 1
    iget-object p0, p0, Lj10;->E:Lti;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lti;->w(J)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
