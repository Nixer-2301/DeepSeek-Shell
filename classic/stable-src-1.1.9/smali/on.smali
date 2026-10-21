.class public final Lon;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lo80;


# static fields
.field public static final E:Lsm;


# instance fields
.field public A:Ls10;

.field public B:Landroid/net/Uri;

.field public C:Z

.field public D:J

.field public final c:Ly31;

.field public final j:La20;

.field public final k:Ltm2;

.field public final l:Ljava/util/HashMap;

.field public final m:Ljava/util/concurrent/CopyOnWriteArrayList;

.field public n:Ljq;

.field public o:Lv6;

.field public p:Landroid/os/Handler;

.field public q:Lt10;

.field public r:Lic;

.field public s:Lw10;

.field public t:Lkj0;

.field public u:Lh10;

.field public v:Lv40;

.field public w:Lv40;

.field public x:Lv40;

.field public y:Lv40;

.field public z:Landroid/net/Uri;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lsm;

    .line 2
    .line 3
    const/4 v1, 0x5

    .line 4
    invoke-direct {v0, v1}, Lsm;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Lon;->E:Lsm;

    .line 8
    .line 9
    return-void
.end method

.method public constructor <init>(Ly31;Ltm2;La20;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lon;->c:Ly31;

    .line 5
    .line 6
    iput-object p3, p0, Lon;->j:La20;

    .line 7
    .line 8
    iput-object p2, p0, Lon;->k:Ltm2;

    .line 9
    .line 10
    new-instance p1, Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 11
    .line 12
    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    .line 13
    .line 14
    .line 15
    iput-object p1, p0, Lon;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 16
    .line 17
    new-instance p1, Ljava/util/HashMap;

    .line 18
    .line 19
    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 20
    .line 21
    .line 22
    iput-object p1, p0, Lon;->l:Ljava/util/HashMap;

    .line 23
    .line 24
    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    iput-wide p1, p0, Lon;->D:J

    .line 30
    .line 31
    return-void
.end method


# virtual methods
.method public final a(Ljava/util/List;Z)V
    .locals 5

    .line 1
    const/4 v0, 0x0

    .line 2
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 3
    .line 4
    .line 5
    move-result v1

    .line 6
    if-ge v0, v1, :cond_1

    .line 7
    .line 8
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    check-cast v1, Lf20;

    .line 13
    .line 14
    new-instance v2, Lnn;

    .line 15
    .line 16
    invoke-direct {v2, p0, v1, p2}, Lnn;-><init>(Lon;Lf20;Z)V

    .line 17
    .line 18
    .line 19
    iget-object v1, v1, Lf20;->b:Ljava/util/HashMap;

    .line 20
    .line 21
    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    invoke-static {v1}, Ld50;->j(Ljava/util/Collection;)Ld50;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    invoke-virtual {v1}, Lo40;->g()Lq01;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 34
    .line 35
    .line 36
    move-result v3

    .line 37
    if-eqz v3, :cond_0

    .line 38
    .line 39
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    move-result-object v3

    .line 43
    check-cast v3, Landroid/net/Uri;

    .line 44
    .line 45
    iget-object v4, p0, Lon;->l:Ljava/util/HashMap;

    .line 46
    .line 47
    invoke-virtual {v4, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    goto :goto_1

    .line 51
    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 52
    .line 53
    goto :goto_0

    .line 54
    :cond_1
    return-void
.end method

.method public final b(Landroid/net/Uri;Z)Ls10;
    .locals 2

    .line 1
    iget-object v0, p0, Lon;->l:Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    check-cast v1, Lnn;

    .line 8
    .line 9
    if-nez v1, :cond_0

    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    return-object p0

    .line 13
    :cond_0
    invoke-static {v1, p1}, Lnn;->a(Lnn;Landroid/net/Uri;)Ls10;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    if-eqz v1, :cond_2

    .line 18
    .line 19
    if-eqz p2, :cond_2

    .line 20
    .line 21
    const/4 p2, 0x0

    .line 22
    invoke-virtual {p0, p1, p2}, Lon;->j(Landroid/net/Uri;Z)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    check-cast p0, Lnn;

    .line 30
    .line 31
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 32
    .line 33
    .line 34
    iget-object p2, p0, Lnn;->b:Ljava/util/HashMap;

    .line 35
    .line 36
    invoke-virtual {p2, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    move-result v0

    .line 40
    invoke-static {v0}, Lza2;->p(Z)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    check-cast v0, Lmn;

    .line 48
    .line 49
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 50
    .line 51
    .line 52
    iget-boolean v0, v0, Lmn;->t:Z

    .line 53
    .line 54
    if-eqz v0, :cond_1

    .line 55
    .line 56
    goto :goto_0

    .line 57
    :cond_1
    invoke-virtual {p2, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    move-result v0

    .line 61
    invoke-static {v0}, Lza2;->p(Z)V

    .line 62
    .line 63
    .line 64
    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    move-result-object p2

    .line 68
    check-cast p2, Lmn;

    .line 69
    .line 70
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 71
    .line 72
    .line 73
    const/4 v0, 0x1

    .line 74
    iput-boolean v0, p2, Lmn;->t:Z

    .line 75
    .line 76
    invoke-static {p0, p1}, Lnn;->a(Lnn;Landroid/net/Uri;)Ls10;

    .line 77
    .line 78
    .line 79
    move-result-object p2

    .line 80
    if-eqz p2, :cond_2

    .line 81
    .line 82
    iget-boolean p2, p2, Ls10;->o:Z

    .line 83
    .line 84
    if-nez p2, :cond_2

    .line 85
    .line 86
    invoke-static {p0, p1, v0}, Lnn;->b(Lnn;Landroid/net/Uri;Z)V

    .line 87
    .line 88
    .line 89
    :cond_2
    :goto_0
    return-object v1
.end method

.method public final c(I)Lv40;
    .locals 1

    .line 1
    if-eqz p1, :cond_3

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    if-eq p1, v0, :cond_2

    .line 5
    .line 6
    const/4 v0, 0x2

    .line 7
    if-eq p1, v0, :cond_1

    .line 8
    .line 9
    const/4 v0, 0x3

    .line 10
    if-eq p1, v0, :cond_0

    .line 11
    .line 12
    const/4 p0, 0x0

    .line 13
    return-object p0

    .line 14
    :cond_0
    iget-object p0, p0, Lon;->y:Lv40;

    .line 15
    .line 16
    return-object p0

    .line 17
    :cond_1
    iget-object p0, p0, Lon;->x:Lv40;

    .line 18
    .line 19
    return-object p0

    .line 20
    :cond_2
    iget-object p0, p0, Lon;->w:Lv40;

    .line 21
    .line 22
    return-object p0

    .line 23
    :cond_3
    iget-object p0, p0, Lon;->v:Lv40;

    .line 24
    .line 25
    return-object p0
.end method

.method public final d(Landroid/net/Uri;)Landroid/net/Uri;
    .locals 2

    .line 1
    iget-object p0, p0, Lon;->A:Ls10;

    .line 2
    .line 3
    if-eqz p0, :cond_1

    .line 4
    .line 5
    iget-object v0, p0, Ls10;->v:Lr10;

    .line 6
    .line 7
    iget-boolean v0, v0, Lr10;->e:Z

    .line 8
    .line 9
    if-eqz v0, :cond_1

    .line 10
    .line 11
    iget-object p0, p0, Ls10;->t:Lz40;

    .line 12
    .line 13
    check-cast p0, Leo0;

    .line 14
    .line 15
    invoke-virtual {p0, p1}, Leo0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    check-cast p0, Lo10;

    .line 20
    .line 21
    if-eqz p0, :cond_1

    .line 22
    .line 23
    invoke-virtual {p1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    iget-wide v0, p0, Lo10;->b:J

    .line 28
    .line 29
    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    const-string v1, "_HLS_msn"

    .line 34
    .line 35
    invoke-virtual {p1, v1, v0}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 36
    .line 37
    .line 38
    iget p0, p0, Lo10;->c:I

    .line 39
    .line 40
    const/4 v0, -0x1

    .line 41
    if-eq p0, v0, :cond_0

    .line 42
    .line 43
    const-string v0, "_HLS_part"

    .line 44
    .line 45
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    invoke-virtual {p1, v0, p0}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 50
    .line 51
    .line 52
    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    return-object p0

    .line 57
    :cond_1
    return-object p1
.end method

.method public final e(Lf20;J)Z
    .locals 4

    .line 1
    iget-object p0, p0, Lon;->l:Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-virtual {p1}, Lf20;->b()Landroid/net/Uri;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    check-cast p0, Lnn;

    .line 12
    .line 13
    const/4 p1, 0x0

    .line 14
    if-eqz p0, :cond_2

    .line 15
    .line 16
    iget-object p0, p0, Lnn;->b:Ljava/util/HashMap;

    .line 17
    .line 18
    invoke-virtual {p0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    const/4 v0, 0x1

    .line 27
    move v1, v0

    .line 28
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 29
    .line 30
    .line 31
    move-result v2

    .line 32
    if-eqz v2, :cond_1

    .line 33
    .line 34
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v2

    .line 38
    check-cast v2, Lmn;

    .line 39
    .line 40
    iget-wide v2, v2, Lmn;->q:J

    .line 41
    .line 42
    cmp-long v2, p2, v2

    .line 43
    .line 44
    if-gtz v2, :cond_0

    .line 45
    .line 46
    move v2, v0

    .line 47
    goto :goto_1

    .line 48
    :cond_0
    move v2, p1

    .line 49
    :goto_1
    and-int/2addr v1, v2

    .line 50
    goto :goto_0

    .line 51
    :cond_1
    return v1

    .line 52
    :cond_2
    return p1
.end method

.method public final f(Lq80;JJZ)V
    .locals 12

    .line 1
    check-cast p1, Lrj0;

    .line 2
    .line 3
    new-instance v0, Lm80;

    .line 4
    .line 5
    iget-wide v1, p1, Lrj0;->a:J

    .line 6
    .line 7
    iget-object v3, p1, Lrj0;->b:Lam;

    .line 8
    .line 9
    move-wide v4, p2

    .line 10
    invoke-direct/range {v0 .. v5}, Lm80;-><init>(JLam;J)V

    .line 11
    .line 12
    .line 13
    iget-object p1, p1, Lrj0;->d:Liu0;

    .line 14
    .line 15
    iget-object v1, p1, Liu0;->c:Landroid/net/Uri;

    .line 16
    .line 17
    iput-object v1, v0, Lm80;->d:Landroid/net/Uri;

    .line 18
    .line 19
    iget-object v1, p1, Liu0;->d:Ljava/util/Map;

    .line 20
    .line 21
    iput-object v1, v0, Lm80;->e:Ljava/util/Map;

    .line 22
    .line 23
    move-wide/from16 v1, p4

    .line 24
    .line 25
    iput-wide v1, v0, Lm80;->f:J

    .line 26
    .line 27
    iget-wide v1, p1, Liu0;->b:J

    .line 28
    .line 29
    iput-wide v1, v0, Lm80;->g:J

    .line 30
    .line 31
    new-instance p1, Ln80;

    .line 32
    .line 33
    invoke-direct {p1, v0}, Ln80;-><init>(Lm80;)V

    .line 34
    .line 35
    .line 36
    iget-object v0, p0, Lon;->k:Ltm2;

    .line 37
    .line 38
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 39
    .line 40
    .line 41
    iget-object p0, p0, Lon;->n:Ljq;

    .line 42
    .line 43
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 44
    .line 45
    .line 46
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 47
    .line 48
    .line 49
    .line 50
    .line 51
    invoke-static {v0, v1}, Lb11;->T(J)J

    .line 52
    .line 53
    .line 54
    move-result-wide v8

    .line 55
    new-instance v2, Lbd0;

    .line 56
    .line 57
    const/4 v3, 0x4

    .line 58
    const/4 v4, -0x1

    .line 59
    const/4 v5, 0x0

    .line 60
    const/4 v6, 0x0

    .line 61
    const/4 v7, 0x0

    .line 62
    move-wide v10, v8

    .line 63
    invoke-direct/range {v2 .. v11}, Lbd0;-><init>(IILlw;ILjava/lang/Object;JJ)V

    .line 64
    .line 65
    .line 66
    new-instance v0, Lod0;

    .line 67
    .line 68
    const/4 v1, 0x1

    .line 69
    invoke-direct {v0, p0, p1, v2, v1}, Lod0;-><init>(Ljq;Ln80;Lbd0;I)V

    .line 70
    .line 71
    .line 72
    invoke-virtual {p0, v0}, Ljq;->a(Lkj;)V

    .line 73
    .line 74
    .line 75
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
    check-cast v1, Lrj0;

    .line 5
    .line 6
    new-instance v2, Lm80;

    .line 7
    .line 8
    iget-wide v3, v1, Lrj0;->a:J

    .line 9
    .line 10
    iget-object v5, v1, Lrj0;->b:Lam;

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
    iget-object v3, v1, Lrj0;->d:Liu0;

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
    iget-object p0, p0, Lon;->n:Ljq;

    .line 38
    .line 39
    new-instance v3, Ln80;

    .line 40
    .line 41
    invoke-direct {v3, v2}, Ln80;-><init>(Lm80;)V

    .line 42
    .line 43
    .line 44
    iget v5, v1, Lrj0;->c:I

    .line 45
    .line 46
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 47
    .line 48
    .line 49
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    .line 50
    .line 51
    .line 52
    .line 53
    .line 54
    invoke-static {v1, v2}, Lb11;->T(J)J

    .line 55
    .line 56
    .line 57
    move-result-wide v10

    .line 58
    new-instance v4, Lbd0;

    .line 59
    .line 60
    const/4 v6, -0x1

    .line 61
    const/4 v7, 0x0

    .line 62
    const/4 v8, 0x0

    .line 63
    const/4 v9, 0x0

    .line 64
    move-wide v12, v10

    .line 65
    invoke-direct/range {v4 .. v13}, Lbd0;-><init>(IILlw;ILjava/lang/Object;JJ)V

    .line 66
    .line 67
    .line 68
    new-instance v1, Lnd0;

    .line 69
    .line 70
    invoke-direct {v1, p0, v3, v4, v0}, Lnd0;-><init>(Ljq;Ln80;Lbd0;I)V

    .line 71
    .line 72
    .line 73
    invoke-virtual {p0, v1}, Ljq;->a(Lkj;)V

    .line 74
    .line 75
    .line 76
    return-void
.end method

.method public final h(Landroid/net/Uri;J)Z
    .locals 0

    .line 1
    iget-object p0, p0, Lon;->l:Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lnn;

    .line 8
    .line 9
    if-eqz p0, :cond_0

    .line 10
    .line 11
    invoke-virtual {p0, p1, p2, p3}, Lnn;->d(Landroid/net/Uri;J)Z

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    return p0

    .line 16
    :cond_0
    const/4 p0, 0x0

    .line 17
    return p0
.end method

.method public final i(Landroid/net/Uri;)Z
    .locals 6

    .line 1
    iget-object p0, p0, Lon;->l:Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lnn;

    .line 8
    .line 9
    if-nez p0, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    iget-object p0, p0, Lnn;->b:Ljava/util/HashMap;

    .line 13
    .line 14
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    invoke-static {v0}, Lza2;->p(Z)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    check-cast p0, Lmn;

    .line 26
    .line 27
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 28
    .line 29
    .line 30
    iget-object p1, p0, Lmn;->m:Ls10;

    .line 31
    .line 32
    if-nez p1, :cond_1

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 36
    .line 37
    .line 38
    move-result-wide v0

    .line 39
    iget-object p1, p0, Lmn;->m:Ls10;

    .line 40
    .line 41
    iget-wide v2, p1, Ls10;->u:J

    .line 42
    .line 43
    invoke-static {v2, v3}, Lb11;->T(J)J

    .line 44
    .line 45
    .line 46
    move-result-wide v2

    .line 47
    const-wide/16 v4, 0x7530

    .line 48
    .line 49
    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    .line 50
    .line 51
    .line 52
    move-result-wide v2

    .line 53
    iget-object p1, p0, Lmn;->m:Ls10;

    .line 54
    .line 55
    iget-boolean v4, p1, Ls10;->o:Z

    .line 56
    .line 57
    const/4 v5, 0x1

    .line 58
    if-nez v4, :cond_3

    .line 59
    .line 60
    iget p1, p1, Ls10;->d:I

    .line 61
    .line 62
    const/4 v4, 0x2

    .line 63
    if-eq p1, v4, :cond_3

    .line 64
    .line 65
    if-eq p1, v5, :cond_3

    .line 66
    .line 67
    iget-wide p0, p0, Lmn;->n:J

    .line 68
    .line 69
    add-long/2addr p0, v2

    .line 70
    cmp-long p0, p0, v0

    .line 71
    .line 72
    if-lez p0, :cond_2

    .line 73
    .line 74
    goto :goto_1

    .line 75
    :cond_2
    :goto_0
    const/4 p0, 0x0

    .line 76
    return p0

    .line 77
    :cond_3
    :goto_1
    return v5
.end method

.method public final j(Landroid/net/Uri;Z)V
    .locals 4

    .line 1
    iget-object v0, p0, Lon;->z:Landroid/net/Uri;

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_5

    .line 8
    .line 9
    iget-object v0, p0, Lon;->l:Ljava/util/HashMap;

    .line 10
    .line 11
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    check-cast v1, Lnn;

    .line 16
    .line 17
    const/4 v2, 0x0

    .line 18
    if-eqz v1, :cond_0

    .line 19
    .line 20
    iget-boolean v1, v1, Lnn;->c:Z

    .line 21
    .line 22
    goto :goto_0

    .line 23
    :cond_0
    move v1, v2

    .line 24
    :goto_0
    if-eqz v1, :cond_5

    .line 25
    .line 26
    iget-object v1, p0, Lon;->A:Ls10;

    .line 27
    .line 28
    if-eqz v1, :cond_1

    .line 29
    .line 30
    iget-boolean v1, v1, Ls10;->o:Z

    .line 31
    .line 32
    if-eqz v1, :cond_1

    .line 33
    .line 34
    goto :goto_1

    .line 35
    :cond_1
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    check-cast v0, Lnn;

    .line 40
    .line 41
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 42
    .line 43
    .line 44
    invoke-static {v0, p1}, Lnn;->a(Lnn;Landroid/net/Uri;)Ls10;

    .line 45
    .line 46
    .line 47
    move-result-object v1

    .line 48
    if-eqz v1, :cond_2

    .line 49
    .line 50
    iget-boolean v3, v1, Ls10;->o:Z

    .line 51
    .line 52
    if-eqz v3, :cond_2

    .line 53
    .line 54
    const/4 v2, 0x1

    .line 55
    :cond_2
    if-nez v2, :cond_3

    .line 56
    .line 57
    if-eqz p2, :cond_3

    .line 58
    .line 59
    invoke-virtual {p0, p1}, Lon;->d(Landroid/net/Uri;)Landroid/net/Uri;

    .line 60
    .line 61
    .line 62
    move-result-object p2

    .line 63
    invoke-virtual {v0, p1, p2}, Lnn;->e(Landroid/net/Uri;Landroid/net/Uri;)V

    .line 64
    .line 65
    .line 66
    iput-object p1, p0, Lon;->B:Landroid/net/Uri;

    .line 67
    .line 68
    return-void

    .line 69
    :cond_3
    iput-object p1, p0, Lon;->z:Landroid/net/Uri;

    .line 70
    .line 71
    if-eqz v2, :cond_4

    .line 72
    .line 73
    iput-object v1, p0, Lon;->A:Ls10;

    .line 74
    .line 75
    iget-object p0, p0, Lon;->q:Lt10;

    .line 76
    .line 77
    invoke-virtual {p0, v1}, Lt10;->t(Ls10;)V

    .line 78
    .line 79
    .line 80
    return-void

    .line 81
    :cond_4
    invoke-virtual {p0, p1}, Lon;->d(Landroid/net/Uri;)Landroid/net/Uri;

    .line 82
    .line 83
    .line 84
    move-result-object p0

    .line 85
    invoke-virtual {v0, p1, p0}, Lnn;->e(Landroid/net/Uri;Landroid/net/Uri;)V

    .line 86
    .line 87
    .line 88
    :cond_5
    :goto_1
    return-void
.end method

.method public final k(Landroid/net/Uri;)V
    .locals 1

    .line 1
    iget-object p0, p0, Lon;->l:Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lnn;

    .line 8
    .line 9
    if-eqz p0, :cond_1

    .line 10
    .line 11
    iget-object p0, p0, Lnn;->b:Ljava/util/HashMap;

    .line 12
    .line 13
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    invoke-static {v0}, Lza2;->p(Z)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    check-cast p0, Lmn;

    .line 25
    .line 26
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 27
    .line 28
    .line 29
    iget-object p1, p0, Lmn;->k:Lv6;

    .line 30
    .line 31
    invoke-virtual {p1}, Lv6;->w()V

    .line 32
    .line 33
    .line 34
    iget-object p0, p0, Lmn;->s:Ljava/io/IOException;

    .line 35
    .line 36
    if-nez p0, :cond_0

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_0
    throw p0

    .line 40
    :cond_1
    :goto_0
    return-void
.end method

.method public final q(Lq80;JJ)V
    .locals 21

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v0, p1

    .line 4
    .line 5
    check-cast v0, Lrj0;

    .line 6
    .line 7
    iget-object v2, v0, Lrj0;->f:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v2, Lx10;

    .line 10
    .line 11
    instance-of v3, v2, Ls10;

    .line 12
    .line 13
    if-eqz v3, :cond_0

    .line 14
    .line 15
    iget-object v4, v2, Lx10;->a:Ljava/lang/String;

    .line 16
    .line 17
    sget-object v5, Lw10;->o:Lw10;

    .line 18
    .line 19
    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 20
    .line 21
    .line 22
    move-result-object v7

    .line 23
    new-instance v4, Lkw;

    .line 24
    .line 25
    invoke-direct {v4}, Lkw;-><init>()V

    .line 26
    .line 27
    .line 28
    const-string v5, "0"

    .line 29
    .line 30
    iput-object v5, v4, Lkw;->a:Ljava/lang/String;

    .line 31
    .line 32
    const-string v5, "application/x-mpegURL"

    .line 33
    .line 34
    invoke-static {v5}, Lnf0;->m(Ljava/lang/String;)Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v5

    .line 38
    iput-object v5, v4, Lkw;->m:Ljava/lang/String;

    .line 39
    .line 40
    new-instance v8, Llw;

    .line 41
    .line 42
    invoke-direct {v8, v4}, Llw;-><init>(Lkw;)V

    .line 43
    .line 44
    .line 45
    new-instance v6, Lv10;

    .line 46
    .line 47
    const/4 v13, 0x0

    .line 48
    const/4 v14, 0x0

    .line 49
    const/4 v9, 0x0

    .line 50
    const/4 v10, 0x0

    .line 51
    const/4 v11, 0x0

    .line 52
    const/4 v12, 0x0

    .line 53
    invoke-direct/range {v6 .. v14}, Lv10;-><init>(Landroid/net/Uri;Llw;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    invoke-static {v6}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 57
    .line 58
    .line 59
    move-result-object v10

    .line 60
    new-instance v7, Lw10;

    .line 61
    .line 62
    sget-object v9, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 63
    .line 64
    sget-object v18, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 65
    .line 66
    const/16 v20, 0x0

    .line 67
    .line 68
    const-string v8, ""

    .line 69
    .line 70
    const/4 v15, 0x0

    .line 71
    const/16 v16, 0x0

    .line 72
    .line 73
    const/16 v17, 0x0

    .line 74
    .line 75
    move-object v11, v9

    .line 76
    move-object v12, v9

    .line 77
    move-object v13, v9

    .line 78
    move-object v14, v9

    .line 79
    move-object/from16 v19, v9

    .line 80
    .line 81
    invoke-direct/range {v7 .. v20}, Lw10;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Llw;Ljava/util/List;ZLjava/util/Map;Ljava/util/List;Lm5;)V

    .line 82
    .line 83
    .line 84
    goto :goto_0

    .line 85
    :cond_0
    move-object v7, v2

    .line 86
    check-cast v7, Lw10;

    .line 87
    .line 88
    :goto_0
    iput-object v7, v1, Lon;->s:Lw10;

    .line 89
    .line 90
    new-instance v4, Ld20;

    .line 91
    .line 92
    invoke-direct {v4, v7}, Ld20;-><init>(Lw10;)V

    .line 93
    .line 94
    .line 95
    :try_start_0
    invoke-virtual {v4}, Ld20;->c()V

    .line 96
    .line 97
    .line 98
    iget-object v5, v4, Ld20;->f:Lv40;

    .line 99
    .line 100
    iput-object v5, v1, Lon;->v:Lv40;

    .line 101
    .line 102
    const/4 v5, 0x1

    .line 103
    invoke-virtual {v4, v5}, Ld20;->b(I)Lv40;

    .line 104
    .line 105
    .line 106
    move-result-object v6

    .line 107
    iput-object v6, v1, Lon;->w:Lv40;

    .line 108
    .line 109
    const/4 v6, 0x2

    .line 110
    invoke-virtual {v4, v6}, Ld20;->b(I)Lv40;

    .line 111
    .line 112
    .line 113
    move-result-object v6

    .line 114
    iput-object v6, v1, Lon;->x:Lv40;

    .line 115
    .line 116
    const/4 v6, 0x3

    .line 117
    invoke-virtual {v4, v6}, Ld20;->b(I)Lv40;

    .line 118
    .line 119
    .line 120
    move-result-object v4

    .line 121
    iput-object v4, v1, Lon;->y:Lv40;
    :try_end_0
    .catch Lkj0; {:try_start_0 .. :try_end_0} :catch_0

    .line 122
    .line 123
    iget-object v4, v1, Lon;->s:Lw10;

    .line 124
    .line 125
    iget-object v4, v4, Lw10;->n:Lm5;

    .line 126
    .line 127
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    if-eqz v4, :cond_2

    .line 133
    .line 134
    new-instance v8, Lh10;

    .line 135
    .line 136
    iget-object v9, v1, Lon;->c:Ly31;

    .line 137
    .line 138
    new-instance v10, Lor1;

    .line 139
    .line 140
    const/16 v11, 0x8

    .line 141
    .line 142
    invoke-direct {v10, v1, v11}, Lor1;-><init>(Ljava/lang/Object;I)V

    .line 143
    .line 144
    .line 145
    iget-object v11, v1, Lon;->r:Lic;

    .line 146
    .line 147
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 148
    .line 149
    .line 150
    invoke-direct {v8, v9, v1, v10, v11}, Lh10;-><init>(Ly31;Lon;Lor1;Lic;)V

    .line 151
    .line 152
    .line 153
    iput-object v8, v1, Lon;->u:Lh10;

    .line 154
    .line 155
    iget-object v9, v4, Lm5;->j:Ljava/lang/Object;

    .line 156
    .line 157
    check-cast v9, Landroid/net/Uri;

    .line 158
    .line 159
    iget-object v4, v4, Lm5;->k:Ljava/lang/Object;

    .line 160
    .line 161
    check-cast v4, Ljava/lang/String;

    .line 162
    .line 163
    iget-object v10, v1, Lon;->n:Ljq;

    .line 164
    .line 165
    if-eqz v4, :cond_1

    .line 166
    .line 167
    iget-object v11, v8, Lh10;->h:Ljava/util/HashSet;

    .line 168
    .line 169
    invoke-virtual {v11, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 170
    .line 171
    .line 172
    move-result v11

    .line 173
    invoke-static {v11}, Lza2;->p(Z)V

    .line 174
    .line 175
    .line 176
    iput-object v4, v8, Lh10;->l:Ljava/lang/String;

    .line 177
    .line 178
    :cond_1
    iput-boolean v5, v8, Lh10;->k:Z

    .line 179
    .line 180
    invoke-virtual {v8, v6, v7}, Lh10;->c(J)V

    .line 181
    .line 182
    .line 183
    iget-object v4, v8, Lh10;->a:Lnu0;

    .line 184
    .line 185
    new-instance v11, Lor1;

    .line 186
    .line 187
    const/16 v12, 0xa

    .line 188
    .line 189
    invoke-direct {v11, v8, v12}, Lor1;-><init>(Ljava/lang/Object;I)V

    .line 190
    .line 191
    .line 192
    iput-object v9, v4, Lnu0;->d:Landroid/net/Uri;

    .line 193
    .line 194
    iput-object v11, v4, Lnu0;->e:Lor1;

    .line 195
    .line 196
    iput-object v10, v4, Lnu0;->f:Ljq;

    .line 197
    .line 198
    invoke-static {}, Lb11;->u()Landroid/os/Looper;

    .line 199
    .line 200
    .line 201
    move-result-object v8

    .line 202
    new-instance v9, Ltw0;

    .line 203
    .line 204
    new-instance v10, Landroid/os/Handler;

    .line 205
    .line 206
    const/4 v11, 0x0

    .line 207
    invoke-direct {v10, v8, v11}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    .line 208
    .line 209
    .line 210
    invoke-direct {v9, v10}, Ltw0;-><init>(Landroid/os/Handler;)V

    .line 211
    .line 212
    .line 213
    iput-object v9, v4, Lnu0;->h:Ltw0;

    .line 214
    .line 215
    new-instance v8, Lv6;

    .line 216
    .line 217
    const-string v9, "SteeringManifestTracker"

    .line 218
    .line 219
    invoke-direct {v8, v9, v5}, Lv6;-><init>(Ljava/lang/String;I)V

    .line 220
    .line 221
    .line 222
    iput-object v8, v4, Lnu0;->i:Lv6;

    .line 223
    .line 224
    iput-boolean v5, v4, Lnu0;->j:Z

    .line 225
    .line 226
    invoke-virtual {v4}, Lnu0;->b()V

    .line 227
    .line 228
    .line 229
    :cond_2
    iget-object v4, v1, Lon;->v:Lv40;

    .line 230
    .line 231
    const/4 v8, 0x0

    .line 232
    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 233
    .line 234
    .line 235
    move-result-object v4

    .line 236
    check-cast v4, Lf20;

    .line 237
    .line 238
    invoke-virtual {v4}, Lf20;->b()Landroid/net/Uri;

    .line 239
    .line 240
    .line 241
    move-result-object v4

    .line 242
    iput-object v4, v1, Lon;->z:Landroid/net/Uri;

    .line 243
    .line 244
    iget-object v4, v1, Lon;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 245
    .line 246
    new-instance v9, Lln;

    .line 247
    .line 248
    invoke-direct {v9, v1}, Lln;-><init>(Lon;)V

    .line 249
    .line 250
    .line 251
    invoke-virtual {v4, v9}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 252
    .line 253
    .line 254
    iget-object v4, v1, Lon;->v:Lv40;

    .line 255
    .line 256
    invoke-virtual {v1, v4, v5}, Lon;->a(Ljava/util/List;Z)V

    .line 257
    .line 258
    .line 259
    iget-object v4, v1, Lon;->w:Lv40;

    .line 260
    .line 261
    invoke-virtual {v1, v4, v8}, Lon;->a(Ljava/util/List;Z)V

    .line 262
    .line 263
    .line 264
    iget-object v4, v1, Lon;->x:Lv40;

    .line 265
    .line 266
    invoke-virtual {v1, v4, v8}, Lon;->a(Ljava/util/List;Z)V

    .line 267
    .line 268
    .line 269
    iget-object v4, v1, Lon;->y:Lv40;

    .line 270
    .line 271
    invoke-virtual {v1, v4, v8}, Lon;->a(Ljava/util/List;Z)V

    .line 272
    .line 273
    .line 274
    new-instance v9, Lm80;

    .line 275
    .line 276
    iget-wide v10, v0, Lrj0;->a:J

    .line 277
    .line 278
    iget-object v12, v0, Lrj0;->b:Lam;

    .line 279
    .line 280
    move-wide/from16 v13, p2

    .line 281
    .line 282
    invoke-direct/range {v9 .. v14}, Lm80;-><init>(JLam;J)V

    .line 283
    .line 284
    .line 285
    iget-object v4, v0, Lrj0;->d:Liu0;

    .line 286
    .line 287
    iget-object v5, v4, Liu0;->c:Landroid/net/Uri;

    .line 288
    .line 289
    iput-object v5, v9, Lm80;->d:Landroid/net/Uri;

    .line 290
    .line 291
    iget-object v5, v4, Liu0;->d:Ljava/util/Map;

    .line 292
    .line 293
    iput-object v5, v9, Lm80;->e:Ljava/util/Map;

    .line 294
    .line 295
    move-wide/from16 v10, p4

    .line 296
    .line 297
    iput-wide v10, v9, Lm80;->f:J

    .line 298
    .line 299
    iget-wide v4, v4, Liu0;->b:J

    .line 300
    .line 301
    iput-wide v4, v9, Lm80;->g:J

    .line 302
    .line 303
    new-instance v4, Ln80;

    .line 304
    .line 305
    invoke-direct {v4, v9}, Ln80;-><init>(Lm80;)V

    .line 306
    .line 307
    .line 308
    iget-object v5, v1, Lon;->l:Ljava/util/HashMap;

    .line 309
    .line 310
    iget-object v9, v1, Lon;->z:Landroid/net/Uri;

    .line 311
    .line 312
    invoke-virtual {v5, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 313
    .line 314
    .line 315
    move-result-object v5

    .line 316
    check-cast v5, Lnn;

    .line 317
    .line 318
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 319
    .line 320
    .line 321
    if-eqz v3, :cond_3

    .line 322
    .line 323
    iget-object v0, v0, Lrj0;->d:Liu0;

    .line 324
    .line 325
    iget-object v0, v0, Liu0;->c:Landroid/net/Uri;

    .line 326
    .line 327
    check-cast v2, Ls10;

    .line 328
    .line 329
    iget-object v3, v5, Lnn;->b:Ljava/util/HashMap;

    .line 330
    .line 331
    invoke-virtual {v3, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 332
    .line 333
    .line 334
    move-result v5

    .line 335
    invoke-static {v5}, Lza2;->p(Z)V

    .line 336
    .line 337
    .line 338
    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 339
    .line 340
    .line 341
    move-result-object v0

    .line 342
    check-cast v0, Lmn;

    .line 343
    .line 344
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 345
    .line 346
    .line 347
    invoke-virtual {v0, v2, v4}, Lmn;->d(Ls10;Ln80;)V

    .line 348
    .line 349
    .line 350
    goto :goto_1

    .line 351
    :cond_3
    iget-object v0, v1, Lon;->z:Landroid/net/Uri;

    .line 352
    .line 353
    invoke-static {v5, v0, v8}, Lnn;->b(Lnn;Landroid/net/Uri;Z)V

    .line 354
    .line 355
    .line 356
    :goto_1
    iget-object v0, v1, Lon;->k:Ltm2;

    .line 357
    .line 358
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 359
    .line 360
    .line 361
    iget-object v0, v1, Lon;->n:Ljq;

    .line 362
    .line 363
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 364
    .line 365
    .line 366
    invoke-static {v6, v7}, Lb11;->T(J)J

    .line 367
    .line 368
    .line 369
    move-result-wide v15

    .line 370
    new-instance v9, Lbd0;

    .line 371
    .line 372
    const/4 v10, 0x4

    .line 373
    const/4 v11, -0x1

    .line 374
    const/4 v12, 0x0

    .line 375
    const/4 v13, 0x0

    .line 376
    const/4 v14, 0x0

    .line 377
    move-wide/from16 v17, v15

    .line 378
    .line 379
    invoke-direct/range {v9 .. v18}, Lbd0;-><init>(IILlw;ILjava/lang/Object;JJ)V

    .line 380
    .line 381
    .line 382
    new-instance v1, Lod0;

    .line 383
    .line 384
    invoke-direct {v1, v0, v4, v9, v8}, Lod0;-><init>(Ljq;Ln80;Lbd0;I)V

    .line 385
    .line 386
    .line 387
    invoke-virtual {v0, v1}, Ljq;->a(Lkj;)V

    .line 388
    .line 389
    .line 390
    return-void

    .line 391
    :catch_0
    move-exception v0

    .line 392
    iput-object v0, v1, Lon;->t:Lkj0;

    .line 393
    .line 394
    return-void
.end method

.method public final v(Lq80;JJLjava/io/IOException;I)Ll80;
    .locals 6

    .line 1
    check-cast p1, Lrj0;

    .line 2
    .line 3
    new-instance v0, Lm80;

    .line 4
    .line 5
    iget-wide v1, p1, Lrj0;->a:J

    .line 6
    .line 7
    iget-object v3, p1, Lrj0;->b:Lam;

    .line 8
    .line 9
    move-wide v4, p2

    .line 10
    invoke-direct/range {v0 .. v5}, Lm80;-><init>(JLam;J)V

    .line 11
    .line 12
    .line 13
    iget-object p2, p1, Lrj0;->d:Liu0;

    .line 14
    .line 15
    iget-object p3, p2, Liu0;->c:Landroid/net/Uri;

    .line 16
    .line 17
    iput-object p3, v0, Lm80;->d:Landroid/net/Uri;

    .line 18
    .line 19
    iget-object p3, p2, Liu0;->d:Ljava/util/Map;

    .line 20
    .line 21
    iput-object p3, v0, Lm80;->e:Ljava/util/Map;

    .line 22
    .line 23
    iput-wide p4, v0, Lm80;->f:J

    .line 24
    .line 25
    iget-wide p2, p2, Liu0;->b:J

    .line 26
    .line 27
    iput-wide p2, v0, Lm80;->g:J

    .line 28
    .line 29
    new-instance p2, Ln80;

    .line 30
    .line 31
    invoke-direct {p2, v0}, Ln80;-><init>(Lm80;)V

    .line 32
    .line 33
    .line 34
    iget p1, p1, Lrj0;->c:I

    .line 35
    .line 36
    iget-object p3, p0, Lon;->k:Ltm2;

    .line 37
    .line 38
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 39
    .line 40
    .line 41
    move-object p3, p6

    .line 42
    :goto_0
    const/4 p4, 0x1

    .line 43
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 44
    .line 45
    .line 46
    .line 47
    .line 48
    if-eqz p3, :cond_2

    .line 49
    .line 50
    instance-of p5, p3, Lkj0;

    .line 51
    .line 52
    if-nez p5, :cond_1

    .line 53
    .line 54
    instance-of p5, p3, Ljava/io/FileNotFoundException;

    .line 55
    .line 56
    if-nez p5, :cond_1

    .line 57
    .line 58
    instance-of p5, p3, Lp20;

    .line 59
    .line 60
    if-nez p5, :cond_1

    .line 61
    .line 62
    instance-of p5, p3, Lr80;

    .line 63
    .line 64
    if-nez p5, :cond_1

    .line 65
    .line 66
    instance-of p5, p3, Lyl;

    .line 67
    .line 68
    if-eqz p5, :cond_0

    .line 69
    .line 70
    move-object p5, p3

    .line 71
    check-cast p5, Lyl;

    .line 72
    .line 73
    iget p5, p5, Lyl;->c:I

    .line 74
    .line 75
    const/16 v2, 0x7d8

    .line 76
    .line 77
    if-ne p5, v2, :cond_0

    .line 78
    .line 79
    goto :goto_1

    .line 80
    :cond_0
    invoke-virtual {p3}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 81
    .line 82
    .line 83
    move-result-object p3

    .line 84
    goto :goto_0

    .line 85
    :cond_1
    :goto_1
    move-wide v2, v0

    .line 86
    goto :goto_2

    .line 87
    :cond_2
    sub-int/2addr p7, p4

    .line 88
    mul-int/lit16 p7, p7, 0x3e8

    .line 89
    .line 90
    const/16 p3, 0x1388

    .line 91
    .line 92
    invoke-static {p7, p3}, Ljava/lang/Math;->min(II)I

    .line 93
    .line 94
    .line 95
    move-result p3

    .line 96
    int-to-long v2, p3

    .line 97
    :goto_2
    cmp-long p3, v2, v0

    .line 98
    .line 99
    const/4 p5, 0x0

    .line 100
    if-nez p3, :cond_3

    .line 101
    .line 102
    move p3, p4

    .line 103
    goto :goto_3

    .line 104
    :cond_3
    move p3, p5

    .line 105
    :goto_3
    iget-object p0, p0, Lon;->n:Ljq;

    .line 106
    .line 107
    invoke-virtual {p0, p2, p1, p6, p3}, Ljq;->b(Ln80;ILjava/io/IOException;Z)V

    .line 108
    .line 109
    .line 110
    if-eqz p3, :cond_4

    .line 111
    .line 112
    sget-object p0, Lv6;->q:Ll80;

    .line 113
    .line 114
    return-object p0

    .line 115
    :cond_4
    new-instance p0, Ll80;

    .line 116
    .line 117
    invoke-direct {p0, v2, v3, p5, p4}, Ll80;-><init>(JII)V

    .line 118
    .line 119
    .line 120
    return-object p0
.end method
