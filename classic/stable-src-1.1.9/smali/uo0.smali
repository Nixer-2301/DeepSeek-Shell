.class public final Luo0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Lqo0;

.field public final b:I

.field public final c:Lqo0;

.field public d:I

.field public e:Z

.field public f:Z


# direct methods
.method public constructor <init>(Lqo0;Lqo0;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Luo0;->a:Lqo0;

    .line 5
    .line 6
    iput p3, p0, Luo0;->b:I

    .line 7
    .line 8
    iput-object p2, p0, Luo0;->c:Lqo0;

    .line 9
    .line 10
    const/4 p1, 0x0

    .line 11
    iput p1, p0, Luo0;->d:I

    .line 12
    .line 13
    iput-boolean p1, p0, Luo0;->e:Z

    .line 14
    .line 15
    iput-boolean p1, p0, Luo0;->f:Z

    .line 16
    .line 17
    return-void
.end method

.method public static b(Lqo0;)V
    .locals 3

    .line 1
    move-object v0, p0

    .line 2
    check-cast v0, Lxc;

    .line 3
    .line 4
    iget v0, v0, Lxc;->p:I

    .line 5
    .line 6
    const/4 v1, 0x2

    .line 7
    if-ne v0, v1, :cond_1

    .line 8
    .line 9
    check-cast p0, Lxc;

    .line 10
    .line 11
    iget v0, p0, Lxc;->p:I

    .line 12
    .line 13
    const/4 v2, 0x1

    .line 14
    if-ne v0, v1, :cond_0

    .line 15
    .line 16
    move v0, v2

    .line 17
    goto :goto_0

    .line 18
    :cond_0
    const/4 v0, 0x0

    .line 19
    :goto_0
    invoke-static {v0}, Lza2;->p(Z)V

    .line 20
    .line 21
    .line 22
    iput v2, p0, Lxc;->p:I

    .line 23
    .line 24
    invoke-virtual {p0}, Lxc;->x()V

    .line 25
    .line 26
    .line 27
    :cond_1
    return-void
.end method

.method public static l(Lqo0;)Z
    .locals 0

    .line 1
    check-cast p0, Lxc;

    .line 2
    .line 3
    iget p0, p0, Lxc;->p:I

    .line 4
    .line 5
    if-eqz p0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_0
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public static p(Lqo0;J)V
    .locals 2

    .line 1
    move-object v0, p0

    .line 2
    check-cast v0, Lxc;

    .line 3
    .line 4
    const/4 v1, 0x1

    .line 5
    iput-boolean v1, v0, Lxc;->v:Z

    .line 6
    .line 7
    instance-of v0, p0, Lnx0;

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    check-cast p0, Lnx0;

    .line 12
    .line 13
    iget-boolean v0, p0, Lxc;->v:Z

    .line 14
    .line 15
    invoke-static {v0}, Lza2;->p(Z)V

    .line 16
    .line 17
    .line 18
    iput-wide p1, p0, Lnx0;->T:J

    .line 19
    .line 20
    :cond_0
    return-void
.end method


# virtual methods
.method public final a(Lqo0;Ldh;)V
    .locals 3

    .line 1
    iget-object v0, p0, Luo0;->a:Lqo0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x1

    .line 5
    if-eq v0, p1, :cond_1

    .line 6
    .line 7
    iget-object p0, p0, Luo0;->c:Lqo0;

    .line 8
    .line 9
    if-ne p0, p1, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    move p0, v1

    .line 13
    goto :goto_1

    .line 14
    :cond_1
    :goto_0
    move p0, v2

    .line 15
    :goto_1
    invoke-static {p0}, Lza2;->p(Z)V

    .line 16
    .line 17
    .line 18
    invoke-static {p1}, Luo0;->l(Lqo0;)Z

    .line 19
    .line 20
    .line 21
    move-result p0

    .line 22
    if-nez p0, :cond_2

    .line 23
    .line 24
    return-void

    .line 25
    :cond_2
    iget-object p0, p2, Ldh;->m:Ljava/lang/Object;

    .line 26
    .line 27
    check-cast p0, Lqo0;

    .line 28
    .line 29
    const/4 v0, 0x0

    .line 30
    if-ne p1, p0, :cond_3

    .line 31
    .line 32
    iput-object v0, p2, Ldh;->n:Ljava/lang/Object;

    .line 33
    .line 34
    iput-object v0, p2, Ldh;->m:Ljava/lang/Object;

    .line 35
    .line 36
    iput-boolean v2, p2, Ldh;->c:Z

    .line 37
    .line 38
    :cond_3
    invoke-static {p1}, Luo0;->b(Lqo0;)V

    .line 39
    .line 40
    .line 41
    check-cast p1, Lxc;

    .line 42
    .line 43
    iget p0, p1, Lxc;->p:I

    .line 44
    .line 45
    if-ne p0, v2, :cond_4

    .line 46
    .line 47
    goto :goto_2

    .line 48
    :cond_4
    move v2, v1

    .line 49
    :goto_2
    invoke-static {v2}, Lza2;->p(Z)V

    .line 50
    .line 51
    .line 52
    iget-object p0, p1, Lxc;->k:Lm5;

    .line 53
    .line 54
    invoke-virtual {p0}, Lm5;->c()V

    .line 55
    .line 56
    .line 57
    iput v1, p1, Lxc;->p:I

    .line 58
    .line 59
    iput-object v0, p1, Lxc;->q:Loq0;

    .line 60
    .line 61
    iput-object v0, p1, Lxc;->r:[Llw;

    .line 62
    .line 63
    iput-boolean v1, p1, Lxc;->v:Z

    .line 64
    .line 65
    invoke-virtual {p1}, Lxc;->r()V

    .line 66
    .line 67
    .line 68
    iput-object v0, p1, Lxc;->y:Lmd0;

    .line 69
    .line 70
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 71
    .line 72
    .line 73
    .line 74
    .line 75
    iput-wide v0, p1, Lxc;->z:J

    .line 76
    .line 77
    return-void
.end method

.method public final c()I
    .locals 1

    .line 1
    iget-object v0, p0, Luo0;->a:Lqo0;

    .line 2
    .line 3
    invoke-static {v0}, Luo0;->l(Lqo0;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    iget-object p0, p0, Luo0;->c:Lqo0;

    .line 8
    .line 9
    if-eqz p0, :cond_0

    .line 10
    .line 11
    invoke-static {p0}, Luo0;->l(Lqo0;)Z

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    if-eqz p0, :cond_0

    .line 16
    .line 17
    const/4 p0, 0x1

    .line 18
    goto :goto_0

    .line 19
    :cond_0
    const/4 p0, 0x0

    .line 20
    :goto_0
    add-int/2addr v0, p0

    .line 21
    return v0
.end method

.method public final d(Ljd0;)Lqo0;
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    if-eqz p1, :cond_2

    .line 3
    .line 4
    iget-object p1, p1, Ljd0;->c:[Loq0;

    .line 5
    .line 6
    iget v1, p0, Luo0;->b:I

    .line 7
    .line 8
    aget-object p1, p1, v1

    .line 9
    .line 10
    if-nez p1, :cond_0

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_0
    iget-object v1, p0, Luo0;->a:Lqo0;

    .line 14
    .line 15
    move-object v2, v1

    .line 16
    check-cast v2, Lxc;

    .line 17
    .line 18
    iget-object v2, v2, Lxc;->q:Loq0;

    .line 19
    .line 20
    if-ne v2, p1, :cond_1

    .line 21
    .line 22
    return-object v1

    .line 23
    :cond_1
    iget-object p0, p0, Luo0;->c:Lqo0;

    .line 24
    .line 25
    if-eqz p0, :cond_2

    .line 26
    .line 27
    move-object v1, p0

    .line 28
    check-cast v1, Lxc;

    .line 29
    .line 30
    iget-object v1, v1, Lxc;->q:Loq0;

    .line 31
    .line 32
    if-ne v1, p1, :cond_2

    .line 33
    .line 34
    return-object p0

    .line 35
    :cond_2
    :goto_0
    return-object v0
.end method

.method public final e()I
    .locals 0

    .line 1
    iget-object p0, p0, Luo0;->a:Lqo0;

    .line 2
    .line 3
    check-cast p0, Lxc;

    .line 4
    .line 5
    iget p0, p0, Lxc;->j:I

    .line 6
    .line 7
    return p0
.end method

.method public final f(Ljd0;Lqo0;)Z
    .locals 6

    .line 1
    if-nez p2, :cond_0

    .line 2
    .line 3
    goto :goto_1

    .line 4
    :cond_0
    iget-object v0, p1, Ljd0;->c:[Loq0;

    .line 5
    .line 6
    iget p0, p0, Luo0;->b:I

    .line 7
    .line 8
    aget-object v0, v0, p0

    .line 9
    .line 10
    move-object v1, p2

    .line 11
    check-cast v1, Lxc;

    .line 12
    .line 13
    iget-object v2, v1, Lxc;->q:Loq0;

    .line 14
    .line 15
    if-eqz v2, :cond_4

    .line 16
    .line 17
    if-ne v2, v0, :cond_1

    .line 18
    .line 19
    if-eqz v0, :cond_4

    .line 20
    .line 21
    invoke-virtual {v1}, Lxc;->p()Z

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    if-nez v0, :cond_4

    .line 26
    .line 27
    iget-object v0, p1, Ljd0;->m:Ljd0;

    .line 28
    .line 29
    iget-object v2, p1, Ljd0;->g:Lkd0;

    .line 30
    .line 31
    iget-boolean v2, v2, Lkd0;->f:Z

    .line 32
    .line 33
    if-eqz v2, :cond_1

    .line 34
    .line 35
    if-eqz v0, :cond_1

    .line 36
    .line 37
    iget-boolean v2, v0, Ljd0;->e:Z

    .line 38
    .line 39
    if-eqz v2, :cond_1

    .line 40
    .line 41
    instance-of v2, p2, Lnx0;

    .line 42
    .line 43
    if-nez v2, :cond_4

    .line 44
    .line 45
    instance-of p2, p2, Ljf0;

    .line 46
    .line 47
    if-nez p2, :cond_4

    .line 48
    .line 49
    iget-wide v2, v1, Lxc;->u:J

    .line 50
    .line 51
    invoke-virtual {v0}, Ljd0;->e()J

    .line 52
    .line 53
    .line 54
    move-result-wide v4

    .line 55
    cmp-long p2, v2, v4

    .line 56
    .line 57
    if-ltz p2, :cond_1

    .line 58
    .line 59
    goto :goto_1

    .line 60
    :cond_1
    iget-object p1, p1, Ljd0;->m:Ljd0;

    .line 61
    .line 62
    :goto_0
    if-eqz p1, :cond_3

    .line 63
    .line 64
    iget-object p2, p1, Ljd0;->c:[Loq0;

    .line 65
    .line 66
    aget-object p2, p2, p0

    .line 67
    .line 68
    iget-object v0, v1, Lxc;->q:Loq0;

    .line 69
    .line 70
    invoke-static {p2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 71
    .line 72
    .line 73
    move-result p2

    .line 74
    if-eqz p2, :cond_2

    .line 75
    .line 76
    goto :goto_1

    .line 77
    :cond_2
    iget-object p1, p1, Ljd0;->m:Ljd0;

    .line 78
    .line 79
    goto :goto_0

    .line 80
    :cond_3
    const/4 p0, 0x0

    .line 81
    return p0

    .line 82
    :cond_4
    :goto_1
    const/4 p0, 0x1

    .line 83
    return p0
.end method

.method public final g()Z
    .locals 2

    .line 1
    iget-object v0, p0, Luo0;->a:Lqo0;

    .line 2
    .line 3
    invoke-static {v0}, Luo0;->l(Lqo0;)Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    invoke-interface {v0}, Lqo0;->b()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    goto :goto_0

    .line 14
    :cond_0
    const/4 v0, 0x1

    .line 15
    :goto_0
    iget-object p0, p0, Luo0;->c:Lqo0;

    .line 16
    .line 17
    if-eqz p0, :cond_1

    .line 18
    .line 19
    invoke-static {p0}, Luo0;->l(Lqo0;)Z

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    if-eqz v1, :cond_1

    .line 24
    .line 25
    invoke-interface {p0}, Lqo0;->b()Z

    .line 26
    .line 27
    .line 28
    move-result p0

    .line 29
    and-int/2addr p0, v0

    .line 30
    return p0

    .line 31
    :cond_1
    return v0
.end method

.method public final h()Z
    .locals 1

    .line 1
    iget p0, p0, Luo0;->d:I

    .line 2
    .line 3
    const/4 v0, 0x2

    .line 4
    if-eq p0, v0, :cond_2

    .line 5
    .line 6
    const/4 v0, 0x4

    .line 7
    if-ne p0, v0, :cond_0

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    const/4 v0, 0x3

    .line 11
    if-ne p0, v0, :cond_1

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_1
    const/4 p0, 0x0

    .line 15
    return p0

    .line 16
    :cond_2
    :goto_0
    const/4 p0, 0x1

    .line 17
    return p0
.end method

.method public final i(Ljd0;)Z
    .locals 5

    .line 1
    iget v0, p0, Luo0;->d:I

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    const/4 v2, 0x0

    .line 5
    const/4 v3, 0x1

    .line 6
    if-eq v0, v1, :cond_0

    .line 7
    .line 8
    const/4 v1, 0x4

    .line 9
    if-ne v0, v1, :cond_1

    .line 10
    .line 11
    :cond_0
    invoke-virtual {p0, p1}, Luo0;->d(Ljd0;)Lqo0;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    iget-object v1, p0, Luo0;->a:Lqo0;

    .line 16
    .line 17
    if-ne v0, v1, :cond_1

    .line 18
    .line 19
    move v0, v3

    .line 20
    goto :goto_0

    .line 21
    :cond_1
    move v0, v2

    .line 22
    :goto_0
    iget v1, p0, Luo0;->d:I

    .line 23
    .line 24
    const/4 v4, 0x3

    .line 25
    if-ne v1, v4, :cond_2

    .line 26
    .line 27
    invoke-virtual {p0, p1}, Luo0;->d(Ljd0;)Lqo0;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    iget-object p0, p0, Luo0;->c:Lqo0;

    .line 32
    .line 33
    if-ne p1, p0, :cond_2

    .line 34
    .line 35
    move p0, v3

    .line 36
    goto :goto_1

    .line 37
    :cond_2
    move p0, v2

    .line 38
    :goto_1
    if-nez v0, :cond_4

    .line 39
    .line 40
    if-eqz p0, :cond_3

    .line 41
    .line 42
    goto :goto_2

    .line 43
    :cond_3
    return v2

    .line 44
    :cond_4
    :goto_2
    return v3
.end method

.method public final j(Ljd0;)Z
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Luo0;->d(Ljd0;)Lqo0;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    if-eqz p0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_0
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public final k()Z
    .locals 2

    .line 1
    iget v0, p0, Luo0;->d:I

    .line 2
    .line 3
    if-eqz v0, :cond_1

    .line 4
    .line 5
    const/4 v1, 0x2

    .line 6
    if-eq v0, v1, :cond_1

    .line 7
    .line 8
    const/4 v1, 0x4

    .line 9
    if-ne v0, v1, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    iget-object p0, p0, Luo0;->c:Lqo0;

    .line 13
    .line 14
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 15
    .line 16
    .line 17
    invoke-static {p0}, Luo0;->l(Lqo0;)Z

    .line 18
    .line 19
    .line 20
    move-result p0

    .line 21
    return p0

    .line 22
    :cond_1
    :goto_0
    iget-object p0, p0, Luo0;->a:Lqo0;

    .line 23
    .line 24
    invoke-static {p0}, Luo0;->l(Lqo0;)Z

    .line 25
    .line 26
    .line 27
    move-result p0

    .line 28
    return p0
.end method

.method public final m(Z)V
    .locals 3

    .line 1
    const/4 v0, 0x1

    .line 2
    const/4 v1, 0x0

    .line 3
    if-eqz p1, :cond_1

    .line 4
    .line 5
    iget-boolean p1, p0, Luo0;->e:Z

    .line 6
    .line 7
    if-eqz p1, :cond_3

    .line 8
    .line 9
    iget-object p1, p0, Luo0;->a:Lqo0;

    .line 10
    .line 11
    check-cast p1, Lxc;

    .line 12
    .line 13
    iget v2, p1, Lxc;->p:I

    .line 14
    .line 15
    if-nez v2, :cond_0

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_0
    move v0, v1

    .line 19
    :goto_0
    invoke-static {v0}, Lza2;->p(Z)V

    .line 20
    .line 21
    .line 22
    iget-object v0, p1, Lxc;->k:Lm5;

    .line 23
    .line 24
    invoke-virtual {v0}, Lm5;->c()V

    .line 25
    .line 26
    .line 27
    invoke-virtual {p1}, Lxc;->v()V

    .line 28
    .line 29
    .line 30
    iput-boolean v1, p0, Luo0;->e:Z

    .line 31
    .line 32
    return-void

    .line 33
    :cond_1
    iget-boolean p1, p0, Luo0;->f:Z

    .line 34
    .line 35
    if-eqz p1, :cond_3

    .line 36
    .line 37
    iget-object p1, p0, Luo0;->c:Lqo0;

    .line 38
    .line 39
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 40
    .line 41
    .line 42
    check-cast p1, Lxc;

    .line 43
    .line 44
    iget v2, p1, Lxc;->p:I

    .line 45
    .line 46
    if-nez v2, :cond_2

    .line 47
    .line 48
    goto :goto_1

    .line 49
    :cond_2
    move v0, v1

    .line 50
    :goto_1
    invoke-static {v0}, Lza2;->p(Z)V

    .line 51
    .line 52
    .line 53
    iget-object v0, p1, Lxc;->k:Lm5;

    .line 54
    .line 55
    invoke-virtual {v0}, Lm5;->c()V

    .line 56
    .line 57
    .line 58
    invoke-virtual {p1}, Lxc;->v()V

    .line 59
    .line 60
    .line 61
    iput-boolean v1, p0, Luo0;->f:Z

    .line 62
    .line 63
    :cond_3
    return-void
.end method

.method public final n(Lqo0;Ljd0;Lgz0;Ldh;)I
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    move-object/from16 v3, p3

    .line 8
    .line 9
    iget-object v4, v2, Ljd0;->c:[Loq0;

    .line 10
    .line 11
    const/4 v5, 0x1

    .line 12
    if-eqz v1, :cond_b

    .line 13
    .line 14
    invoke-static {v1}, Luo0;->l(Lqo0;)Z

    .line 15
    .line 16
    .line 17
    move-result v6

    .line 18
    if-eqz v6, :cond_b

    .line 19
    .line 20
    iget-object v6, v0, Luo0;->a:Lqo0;

    .line 21
    .line 22
    if-ne v1, v6, :cond_1

    .line 23
    .line 24
    iget v7, v0, Luo0;->d:I

    .line 25
    .line 26
    const/4 v8, 0x2

    .line 27
    if-eq v7, v8, :cond_0

    .line 28
    .line 29
    const/4 v8, 0x4

    .line 30
    if-ne v7, v8, :cond_1

    .line 31
    .line 32
    :cond_0
    return v5

    .line 33
    :cond_1
    iget-object v7, v0, Luo0;->c:Lqo0;

    .line 34
    .line 35
    const/4 v8, 0x3

    .line 36
    if-ne v1, v7, :cond_2

    .line 37
    .line 38
    iget v7, v0, Luo0;->d:I

    .line 39
    .line 40
    if-ne v7, v8, :cond_2

    .line 41
    .line 42
    return v5

    .line 43
    :cond_2
    move-object v9, v1

    .line 44
    check-cast v9, Lxc;

    .line 45
    .line 46
    iget-object v7, v9, Lxc;->q:Loq0;

    .line 47
    .line 48
    iget v10, v0, Luo0;->b:I

    .line 49
    .line 50
    aget-object v11, v4, v10

    .line 51
    .line 52
    const/4 v12, 0x0

    .line 53
    if-eq v7, v11, :cond_3

    .line 54
    .line 55
    move v7, v5

    .line 56
    goto :goto_0

    .line 57
    :cond_3
    move v7, v12

    .line 58
    :goto_0
    invoke-virtual {v3, v10}, Lgz0;->f(I)Z

    .line 59
    .line 60
    .line 61
    move-result v11

    .line 62
    if-eqz v11, :cond_4

    .line 63
    .line 64
    if-nez v7, :cond_4

    .line 65
    .line 66
    goto :goto_4

    .line 67
    :cond_4
    iget-boolean v7, v9, Lxc;->v:Z

    .line 68
    .line 69
    if-nez v7, :cond_7

    .line 70
    .line 71
    iget-object v0, v3, Lgz0;->k:Ljava/lang/Object;

    .line 72
    .line 73
    check-cast v0, [Lzc;

    .line 74
    .line 75
    aget-object v0, v0, v10

    .line 76
    .line 77
    if-eqz v0, :cond_5

    .line 78
    .line 79
    iget-object v1, v0, Lzc;->c:[I

    .line 80
    .line 81
    array-length v1, v1

    .line 82
    :goto_1
    move v3, v10

    .line 83
    goto :goto_2

    .line 84
    :cond_5
    move v1, v12

    .line 85
    goto :goto_1

    .line 86
    :goto_2
    new-array v10, v1, [Llw;

    .line 87
    .line 88
    :goto_3
    if-ge v12, v1, :cond_6

    .line 89
    .line 90
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 91
    .line 92
    .line 93
    iget-object v5, v0, Lzc;->d:[Llw;

    .line 94
    .line 95
    aget-object v5, v5, v12

    .line 96
    .line 97
    aput-object v5, v10, v12

    .line 98
    .line 99
    add-int/lit8 v12, v12, 0x1

    .line 100
    .line 101
    goto :goto_3

    .line 102
    :cond_6
    aget-object v11, v4, v3

    .line 103
    .line 104
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 105
    .line 106
    .line 107
    invoke-virtual {v2}, Ljd0;->e()J

    .line 108
    .line 109
    .line 110
    move-result-wide v12

    .line 111
    iget-wide v14, v2, Ljd0;->p:J

    .line 112
    .line 113
    iget-object v0, v2, Ljd0;->g:Lkd0;

    .line 114
    .line 115
    iget-object v0, v0, Lkd0;->a:Lmd0;

    .line 116
    .line 117
    move-object/from16 v16, v0

    .line 118
    .line 119
    invoke-virtual/range {v9 .. v16}, Lxc;->B([Llw;Loq0;JJLmd0;)V

    .line 120
    .line 121
    .line 122
    return v8

    .line 123
    :cond_7
    invoke-interface {v1}, Lqo0;->b()Z

    .line 124
    .line 125
    .line 126
    move-result v2

    .line 127
    if-eqz v2, :cond_a

    .line 128
    .line 129
    move-object/from16 v2, p4

    .line 130
    .line 131
    invoke-virtual {v0, v1, v2}, Luo0;->a(Lqo0;Ldh;)V

    .line 132
    .line 133
    .line 134
    if-eqz v11, :cond_8

    .line 135
    .line 136
    invoke-virtual {v0}, Luo0;->h()Z

    .line 137
    .line 138
    .line 139
    move-result v2

    .line 140
    if-eqz v2, :cond_b

    .line 141
    .line 142
    :cond_8
    if-ne v1, v6, :cond_9

    .line 143
    .line 144
    move v12, v5

    .line 145
    :cond_9
    invoke-virtual {v0, v12}, Luo0;->m(Z)V

    .line 146
    .line 147
    .line 148
    return v5

    .line 149
    :cond_a
    return v12

    .line 150
    :cond_b
    :goto_4
    return v5
.end method

.method public final o()V
    .locals 1

    .line 1
    iget-object v0, p0, Luo0;->a:Lqo0;

    .line 2
    .line 3
    invoke-static {v0}, Luo0;->l(Lqo0;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    const/4 v0, 0x1

    .line 10
    invoke-virtual {p0, v0}, Luo0;->m(Z)V

    .line 11
    .line 12
    .line 13
    :cond_0
    iget-object v0, p0, Luo0;->c:Lqo0;

    .line 14
    .line 15
    if-eqz v0, :cond_1

    .line 16
    .line 17
    invoke-static {v0}, Luo0;->l(Lqo0;)Z

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    if-nez v0, :cond_1

    .line 22
    .line 23
    const/4 v0, 0x0

    .line 24
    invoke-virtual {p0, v0}, Luo0;->m(Z)V

    .line 25
    .line 26
    .line 27
    :cond_1
    return-void
.end method

.method public final q()V
    .locals 7

    .line 1
    iget-object v0, p0, Luo0;->a:Lqo0;

    .line 2
    .line 3
    check-cast v0, Lxc;

    .line 4
    .line 5
    iget v1, v0, Lxc;->p:I

    .line 6
    .line 7
    const/4 v2, 0x2

    .line 8
    const/4 v3, 0x0

    .line 9
    const/4 v4, 0x1

    .line 10
    if-ne v1, v4, :cond_1

    .line 11
    .line 12
    iget v5, p0, Luo0;->d:I

    .line 13
    .line 14
    const/4 v6, 0x4

    .line 15
    if-eq v5, v6, :cond_1

    .line 16
    .line 17
    if-ne v1, v4, :cond_0

    .line 18
    .line 19
    move v3, v4

    .line 20
    :cond_0
    invoke-static {v3}, Lza2;->p(Z)V

    .line 21
    .line 22
    .line 23
    iput v2, v0, Lxc;->p:I

    .line 24
    .line 25
    invoke-virtual {v0}, Lxc;->w()V

    .line 26
    .line 27
    .line 28
    return-void

    .line 29
    :cond_1
    iget-object v0, p0, Luo0;->c:Lqo0;

    .line 30
    .line 31
    if-eqz v0, :cond_3

    .line 32
    .line 33
    check-cast v0, Lxc;

    .line 34
    .line 35
    iget v1, v0, Lxc;->p:I

    .line 36
    .line 37
    if-ne v1, v4, :cond_3

    .line 38
    .line 39
    iget p0, p0, Luo0;->d:I

    .line 40
    .line 41
    const/4 v5, 0x3

    .line 42
    if-eq p0, v5, :cond_3

    .line 43
    .line 44
    if-ne v1, v4, :cond_2

    .line 45
    .line 46
    move v3, v4

    .line 47
    :cond_2
    invoke-static {v3}, Lza2;->p(Z)V

    .line 48
    .line 49
    .line 50
    iput v2, v0, Lxc;->p:I

    .line 51
    .line 52
    invoke-virtual {v0}, Lxc;->w()V

    .line 53
    .line 54
    .line 55
    :cond_3
    return-void
.end method
