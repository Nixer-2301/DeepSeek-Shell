.class public final Lub0;
.super Lvc;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final i:Ljava/util/HashMap;

.field public j:Landroid/os/Handler;

.field public final k:Lvc;

.field public final l:Z

.field public final m:Lyx0;

.field public final n:Lxx0;

.field public o:Lsb0;

.field public p:Lrb0;

.field public q:Z

.field public r:Z

.field public s:Z


# direct methods
.method public constructor <init>(Lvc;Z)V
    .locals 2

    .line 1
    invoke-direct {p0}, Lvc;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/HashMap;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lub0;->i:Ljava/util/HashMap;

    .line 10
    .line 11
    iput-object p1, p0, Lub0;->k:Lvc;

    .line 12
    .line 13
    const/4 v0, 0x1

    .line 14
    if-eqz p2, :cond_0

    .line 15
    .line 16
    invoke-virtual {p1}, Lvc;->h()Z

    .line 17
    .line 18
    .line 19
    move-result p2

    .line 20
    if-eqz p2, :cond_0

    .line 21
    .line 22
    move p2, v0

    .line 23
    goto :goto_0

    .line 24
    :cond_0
    const/4 p2, 0x0

    .line 25
    :goto_0
    iput-boolean p2, p0, Lub0;->l:Z

    .line 26
    .line 27
    new-instance p2, Lyx0;

    .line 28
    .line 29
    invoke-direct {p2}, Lyx0;-><init>()V

    .line 30
    .line 31
    .line 32
    iput-object p2, p0, Lub0;->m:Lyx0;

    .line 33
    .line 34
    new-instance p2, Lxx0;

    .line 35
    .line 36
    invoke-direct {p2}, Lxx0;-><init>()V

    .line 37
    .line 38
    .line 39
    iput-object p2, p0, Lub0;->n:Lxx0;

    .line 40
    .line 41
    invoke-virtual {p1}, Lvc;->f()Lzx0;

    .line 42
    .line 43
    .line 44
    move-result-object p2

    .line 45
    if-eqz p2, :cond_1

    .line 46
    .line 47
    new-instance p1, Lsb0;

    .line 48
    .line 49
    const/4 v1, 0x0

    .line 50
    invoke-direct {p1, p2, v1, v1}, Lsb0;-><init>(Lzx0;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 51
    .line 52
    .line 53
    iput-object p1, p0, Lub0;->o:Lsb0;

    .line 54
    .line 55
    iput-boolean v0, p0, Lub0;->s:Z

    .line 56
    .line 57
    return-void

    .line 58
    :cond_1
    invoke-virtual {p1}, Lvc;->g()Lzc0;

    .line 59
    .line 60
    .line 61
    move-result-object p1

    .line 62
    new-instance p2, Lsb0;

    .line 63
    .line 64
    new-instance v0, Ltb0;

    .line 65
    .line 66
    invoke-direct {v0, p1}, Ltb0;-><init>(Lzc0;)V

    .line 67
    .line 68
    .line 69
    sget-object p1, Lyx0;->p:Ljava/lang/Object;

    .line 70
    .line 71
    sget-object v1, Lsb0;->e:Ljava/lang/Object;

    .line 72
    .line 73
    invoke-direct {p2, v0, p1, v1}, Lsb0;-><init>(Lzx0;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 74
    .line 75
    .line 76
    iput-object p2, p0, Lub0;->o:Lsb0;

    .line 77
    .line 78
    return-void
.end method


# virtual methods
.method public final bridge synthetic a(Lmd0;Lv6;J)Lid0;
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2, p3, p4}, Lub0;->s(Lmd0;Lv6;J)Lrb0;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public final c()V
    .locals 2

    .line 1
    iget-object p0, p0, Lub0;->i:Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-eqz v0, :cond_0

    .line 16
    .line 17
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    check-cast v0, Lri;

    .line 22
    .line 23
    iget-object v1, v0, Lri;->a:Lvc;

    .line 24
    .line 25
    iget-object v0, v0, Lri;->b:Lpi;

    .line 26
    .line 27
    invoke-virtual {v1, v0}, Lvc;->b(Lpi;)V

    .line 28
    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_0
    return-void
.end method

.method public final e()V
    .locals 2

    .line 1
    iget-object p0, p0, Lub0;->i:Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-eqz v0, :cond_0

    .line 16
    .line 17
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    check-cast v0, Lri;

    .line 22
    .line 23
    iget-object v1, v0, Lri;->a:Lvc;

    .line 24
    .line 25
    iget-object v0, v0, Lri;->b:Lpi;

    .line 26
    .line 27
    invoke-virtual {v1, v0}, Lvc;->d(Lpi;)V

    .line 28
    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_0
    return-void
.end method

.method public final f()Lzx0;
    .locals 0

    .line 1
    iget-object p0, p0, Lub0;->k:Lvc;

    .line 2
    .line 3
    invoke-virtual {p0}, Lvc;->f()Lzx0;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final g()Lzc0;
    .locals 0

    .line 1
    iget-object p0, p0, Lub0;->k:Lvc;

    .line 2
    .line 3
    invoke-virtual {p0}, Lvc;->g()Lzc0;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final h()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lub0;->k:Lvc;

    .line 2
    .line 3
    invoke-virtual {p0}, Lvc;->h()Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final i()V
    .locals 1

    .line 1
    iget-object p0, p0, Lub0;->i:Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-eqz v0, :cond_0

    .line 16
    .line 17
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    check-cast v0, Lri;

    .line 22
    .line 23
    iget-object v0, v0, Lri;->a:Lvc;

    .line 24
    .line 25
    invoke-virtual {v0}, Lvc;->i()V

    .line 26
    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_0
    return-void
.end method

.method public final k(Len;)V
    .locals 0

    .line 1
    const/4 p1, 0x0

    .line 2
    invoke-static {p1}, Lb11;->n(Lqc0;)Landroid/os/Handler;

    .line 3
    .line 4
    .line 5
    move-result-object p1

    .line 6
    iput-object p1, p0, Lub0;->j:Landroid/os/Handler;

    .line 7
    .line 8
    iget-boolean p1, p0, Lub0;->l:Z

    .line 9
    .line 10
    if-nez p1, :cond_0

    .line 11
    .line 12
    const/4 p1, 0x1

    .line 13
    iput-boolean p1, p0, Lub0;->q:Z

    .line 14
    .line 15
    invoke-virtual {p0}, Lub0;->t()V

    .line 16
    .line 17
    .line 18
    :cond_0
    return-void
.end method

.method public final m(Lid0;)V
    .locals 2

    .line 1
    move-object v0, p1

    .line 2
    check-cast v0, Lrb0;

    .line 3
    .line 4
    iget-object v1, v0, Lrb0;->m:Lid0;

    .line 5
    .line 6
    if-eqz v1, :cond_0

    .line 7
    .line 8
    iget-object v1, v0, Lrb0;->l:Lvc;

    .line 9
    .line 10
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    iget-object v0, v0, Lrb0;->m:Lid0;

    .line 14
    .line 15
    invoke-virtual {v1, v0}, Lvc;->m(Lid0;)V

    .line 16
    .line 17
    .line 18
    :cond_0
    iget-object v0, p0, Lub0;->p:Lrb0;

    .line 19
    .line 20
    if-ne p1, v0, :cond_1

    .line 21
    .line 22
    const/4 p1, 0x0

    .line 23
    iput-object p1, p0, Lub0;->p:Lrb0;

    .line 24
    .line 25
    :cond_1
    return-void
.end method

.method public final o()V
    .locals 4

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lub0;->r:Z

    .line 3
    .line 4
    iput-boolean v0, p0, Lub0;->q:Z

    .line 5
    .line 6
    iget-object p0, p0, Lub0;->i:Ljava/util/HashMap;

    .line 7
    .line 8
    invoke-virtual {p0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    if-eqz v1, :cond_0

    .line 21
    .line 22
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    check-cast v1, Lri;

    .line 27
    .line 28
    iget-object v2, v1, Lri;->a:Lvc;

    .line 29
    .line 30
    iget-object v3, v1, Lri;->c:Lqi;

    .line 31
    .line 32
    iget-object v1, v1, Lri;->b:Lpi;

    .line 33
    .line 34
    invoke-virtual {v2, v1}, Lvc;->n(Lpi;)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {v2, v3}, Lvc;->q(Lrd0;)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {v2, v3}, Lvc;->p(Lkq;)V

    .line 41
    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_0
    invoke-virtual {p0}, Ljava/util/HashMap;->clear()V

    .line 45
    .line 46
    .line 47
    return-void
.end method

.method public final r(Lzc0;)V
    .locals 4

    .line 1
    iget-boolean v0, p0, Lub0;->s:Z

    .line 2
    .line 3
    if-eqz v0, :cond_1

    .line 4
    .line 5
    iget-object v0, p0, Lub0;->o:Lsb0;

    .line 6
    .line 7
    iget-object v1, v0, Lpw;->b:Lzx0;

    .line 8
    .line 9
    instance-of v2, v1, Lay0;

    .line 10
    .line 11
    if-eqz v2, :cond_0

    .line 12
    .line 13
    new-instance v2, Lay0;

    .line 14
    .line 15
    check-cast v1, Lay0;

    .line 16
    .line 17
    iget-object v1, v1, Lpw;->b:Lzx0;

    .line 18
    .line 19
    invoke-direct {v2, v1, p1}, Lay0;-><init>(Lzx0;Lzc0;)V

    .line 20
    .line 21
    .line 22
    goto :goto_0

    .line 23
    :cond_0
    new-instance v2, Lay0;

    .line 24
    .line 25
    invoke-direct {v2, v1, p1}, Lay0;-><init>(Lzx0;Lzc0;)V

    .line 26
    .line 27
    .line 28
    :goto_0
    new-instance v1, Lsb0;

    .line 29
    .line 30
    iget-object v3, v0, Lsb0;->c:Ljava/lang/Object;

    .line 31
    .line 32
    iget-object v0, v0, Lsb0;->d:Ljava/lang/Object;

    .line 33
    .line 34
    invoke-direct {v1, v2, v3, v0}, Lsb0;-><init>(Lzx0;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 35
    .line 36
    .line 37
    iput-object v1, p0, Lub0;->o:Lsb0;

    .line 38
    .line 39
    goto :goto_1

    .line 40
    :cond_1
    new-instance v0, Lsb0;

    .line 41
    .line 42
    new-instance v1, Ltb0;

    .line 43
    .line 44
    invoke-direct {v1, p1}, Ltb0;-><init>(Lzc0;)V

    .line 45
    .line 46
    .line 47
    sget-object v2, Lyx0;->p:Ljava/lang/Object;

    .line 48
    .line 49
    sget-object v3, Lsb0;->e:Ljava/lang/Object;

    .line 50
    .line 51
    invoke-direct {v0, v1, v2, v3}, Lsb0;-><init>(Lzx0;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 52
    .line 53
    .line 54
    iput-object v0, p0, Lub0;->o:Lsb0;

    .line 55
    .line 56
    :goto_1
    iget-object p0, p0, Lub0;->k:Lvc;

    .line 57
    .line 58
    invoke-virtual {p0, p1}, Lvc;->r(Lzc0;)V

    .line 59
    .line 60
    .line 61
    return-void
.end method

.method public final s(Lmd0;Lv6;J)Lrb0;
    .locals 1

    .line 1
    new-instance v0, Lrb0;

    .line 2
    .line 3
    invoke-direct {v0, p1, p2, p3, p4}, Lrb0;-><init>(Lmd0;Lv6;J)V

    .line 4
    .line 5
    .line 6
    iget-object p2, v0, Lrb0;->l:Lvc;

    .line 7
    .line 8
    const/4 p3, 0x1

    .line 9
    if-nez p2, :cond_0

    .line 10
    .line 11
    move p2, p3

    .line 12
    goto :goto_0

    .line 13
    :cond_0
    const/4 p2, 0x0

    .line 14
    :goto_0
    invoke-static {p2}, Lza2;->p(Z)V

    .line 15
    .line 16
    .line 17
    iget-object p2, p0, Lub0;->k:Lvc;

    .line 18
    .line 19
    iput-object p2, v0, Lrb0;->l:Lvc;

    .line 20
    .line 21
    iget-boolean p2, p0, Lub0;->r:Z

    .line 22
    .line 23
    if-eqz p2, :cond_2

    .line 24
    .line 25
    iget-object p2, p1, Lmd0;->a:Ljava/lang/Object;

    .line 26
    .line 27
    iget-object p3, p0, Lub0;->o:Lsb0;

    .line 28
    .line 29
    iget-object p3, p3, Lsb0;->d:Ljava/lang/Object;

    .line 30
    .line 31
    if-eqz p3, :cond_1

    .line 32
    .line 33
    sget-object p3, Lsb0;->e:Ljava/lang/Object;

    .line 34
    .line 35
    invoke-virtual {p2, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 36
    .line 37
    .line 38
    move-result p3

    .line 39
    if-eqz p3, :cond_1

    .line 40
    .line 41
    iget-object p0, p0, Lub0;->o:Lsb0;

    .line 42
    .line 43
    iget-object p2, p0, Lsb0;->d:Ljava/lang/Object;

    .line 44
    .line 45
    :cond_1
    invoke-virtual {p1, p2}, Lmd0;->a(Ljava/lang/Object;)Lmd0;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    invoke-virtual {v0, p0}, Lrb0;->b(Lmd0;)V

    .line 50
    .line 51
    .line 52
    return-object v0

    .line 53
    :cond_2
    iput-object v0, p0, Lub0;->p:Lrb0;

    .line 54
    .line 55
    iget-boolean p1, p0, Lub0;->q:Z

    .line 56
    .line 57
    if-nez p1, :cond_3

    .line 58
    .line 59
    iput-boolean p3, p0, Lub0;->q:Z

    .line 60
    .line 61
    invoke-virtual {p0}, Lub0;->t()V

    .line 62
    .line 63
    .line 64
    :cond_3
    return-object v0
.end method

.method public final t()V
    .locals 6

    .line 1
    iget-object v0, p0, Lub0;->i:Ljava/util/HashMap;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 5
    .line 6
    .line 7
    move-result v2

    .line 8
    xor-int/lit8 v2, v2, 0x1

    .line 9
    .line 10
    invoke-static {v2}, Lza2;->f(Z)V

    .line 11
    .line 12
    .line 13
    new-instance v2, Lpi;

    .line 14
    .line 15
    const/4 v3, 0x0

    .line 16
    invoke-direct {v2, p0, v3}, Lpi;-><init>(Ljava/lang/Object;I)V

    .line 17
    .line 18
    .line 19
    new-instance v3, Lqi;

    .line 20
    .line 21
    invoke-direct {v3, p0}, Lqi;-><init>(Lub0;)V

    .line 22
    .line 23
    .line 24
    new-instance v4, Lri;

    .line 25
    .line 26
    iget-object v5, p0, Lub0;->k:Lvc;

    .line 27
    .line 28
    invoke-direct {v4, v5, v2, v3}, Lri;-><init>(Lvc;Lpi;Lqi;)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {v0, v1, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    iget-object v0, p0, Lub0;->j:Landroid/os/Handler;

    .line 35
    .line 36
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 37
    .line 38
    .line 39
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 40
    .line 41
    .line 42
    iget-object v1, v5, Lvc;->c:Ljq;

    .line 43
    .line 44
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 45
    .line 46
    .line 47
    iget-object v1, v1, Ljq;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 48
    .line 49
    new-instance v4, Lqd0;

    .line 50
    .line 51
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 52
    .line 53
    .line 54
    iput-object v0, v4, Lqd0;->a:Landroid/os/Handler;

    .line 55
    .line 56
    iput-object v3, v4, Lqd0;->b:Lrd0;

    .line 57
    .line 58
    invoke-virtual {v1, v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 59
    .line 60
    .line 61
    iget-object v0, p0, Lub0;->j:Landroid/os/Handler;

    .line 62
    .line 63
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 64
    .line 65
    .line 66
    iget-object v0, v5, Lvc;->d:Ljq;

    .line 67
    .line 68
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 69
    .line 70
    .line 71
    iget-object v0, v0, Ljq;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 72
    .line 73
    new-instance v1, Liq;

    .line 74
    .line 75
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 76
    .line 77
    .line 78
    iput-object v3, v1, Liq;->a:Lkq;

    .line 79
    .line 80
    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 81
    .line 82
    .line 83
    iget-object v0, p0, Lvc;->g:Lsk0;

    .line 84
    .line 85
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 86
    .line 87
    .line 88
    iget-object v1, p0, Lvc;->h:Lic;

    .line 89
    .line 90
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 91
    .line 92
    .line 93
    invoke-virtual {v5, v2, v0, v1}, Lvc;->j(Lpi;Lsk0;Lic;)V

    .line 94
    .line 95
    .line 96
    iget-object p0, p0, Lvc;->b:Ljava/util/HashSet;

    .line 97
    .line 98
    invoke-virtual {p0}, Ljava/util/HashSet;->isEmpty()Z

    .line 99
    .line 100
    .line 101
    move-result p0

    .line 102
    if-eqz p0, :cond_0

    .line 103
    .line 104
    invoke-virtual {v5, v2}, Lvc;->b(Lpi;)V

    .line 105
    .line 106
    .line 107
    :cond_0
    return-void
.end method

.method public final u(J)Z
    .locals 5

    .line 1
    iget-object v0, p0, Lub0;->p:Lrb0;

    .line 2
    .line 3
    iget-object v1, p0, Lub0;->o:Lsb0;

    .line 4
    .line 5
    iget-object v2, v0, Lrb0;->c:Lmd0;

    .line 6
    .line 7
    iget-object v2, v2, Lmd0;->a:Ljava/lang/Object;

    .line 8
    .line 9
    invoke-virtual {v1, v2}, Lsb0;->b(Ljava/lang/Object;)I

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    const/4 v2, -0x1

    .line 14
    const/4 v3, 0x0

    .line 15
    if-ne v1, v2, :cond_0

    .line 16
    .line 17
    return v3

    .line 18
    :cond_0
    iget-object v2, p0, Lub0;->o:Lsb0;

    .line 19
    .line 20
    iget-object p0, p0, Lub0;->n:Lxx0;

    .line 21
    .line 22
    invoke-virtual {v2, v1, p0, v3}, Lsb0;->f(ILxx0;Z)Lxx0;

    .line 23
    .line 24
    .line 25
    iget-wide v1, p0, Lxx0;->d:J

    .line 26
    .line 27
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    cmp-long p0, v1, v3

    .line 33
    .line 34
    if-eqz p0, :cond_1

    .line 35
    .line 36
    cmp-long p0, p1, v1

    .line 37
    .line 38
    if-ltz p0, :cond_1

    .line 39
    .line 40
    const-wide/16 p0, 0x1

    .line 41
    .line 42
    sub-long/2addr v1, p0

    .line 43
    const-wide/16 p0, 0x0

    .line 44
    .line 45
    invoke-static {p0, p1, v1, v2}, Ljava/lang/Math;->max(JJ)J

    .line 46
    .line 47
    .line 48
    move-result-wide p1

    .line 49
    :cond_1
    iput-wide p1, v0, Lrb0;->o:J

    .line 50
    .line 51
    const/4 p0, 0x1

    .line 52
    return p0
.end method
