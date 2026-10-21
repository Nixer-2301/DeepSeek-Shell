.class public final Luj0;
.super Lo;


# instance fields
.field public c:Ln;

.field public j:Ls3;

.field public k:Ls3;

.field public l:Ls;


# virtual methods
.method public final b()Lv;
    .locals 5

    .line 1
    new-instance v0, Li;

    .line 2
    .line 3
    const/4 v1, 0x4

    .line 4
    invoke-direct {v0, v1}, Li;-><init>(I)V

    .line 5
    .line 6
    .line 7
    iget-object v1, p0, Luj0;->c:Ln;

    .line 8
    .line 9
    invoke-virtual {v0, v1}, Li;->d(Lh;)V

    .line 10
    .line 11
    .line 12
    iget-object v1, p0, Luj0;->j:Ls3;

    .line 13
    .line 14
    if-eqz v1, :cond_0

    .line 15
    .line 16
    new-instance v2, Lyb;

    .line 17
    .line 18
    const/4 v3, 0x1

    .line 19
    const/4 v4, 0x0

    .line 20
    invoke-direct {v2, v4, v4, v1, v3}, Lyb;-><init>(ZILh;I)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {v0, v2}, Li;->d(Lh;)V

    .line 24
    .line 25
    .line 26
    :cond_0
    iget-object v1, p0, Luj0;->k:Ls3;

    .line 27
    .line 28
    invoke-virtual {v0, v1}, Li;->d(Lh;)V

    .line 29
    .line 30
    .line 31
    iget-object p0, p0, Luj0;->l:Ls;

    .line 32
    .line 33
    invoke-virtual {v0, p0}, Li;->d(Lh;)V

    .line 34
    .line 35
    .line 36
    new-instance p0, Lfl;

    .line 37
    .line 38
    const/4 v1, 0x0

    .line 39
    invoke-direct {p0, v0, v1}, Lfl;-><init>(Li;I)V

    .line 40
    .line 41
    .line 42
    const/4 v0, -0x1

    .line 43
    iput v0, p0, Lfl;->l:I

    .line 44
    .line 45
    return-object p0
.end method
