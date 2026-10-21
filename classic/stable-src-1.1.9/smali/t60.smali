.class public final Lt60;
.super Lo;


# instance fields
.field public c:Ln;

.field public j:Lsn0;

.field public k:Ls3;

.field public l:Ls;


# virtual methods
.method public final b()Lv;
    .locals 2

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
    iget-object v1, p0, Lt60;->c:Ln;

    .line 8
    .line 9
    invoke-virtual {v0, v1}, Li;->d(Lh;)V

    .line 10
    .line 11
    .line 12
    iget-object v1, p0, Lt60;->j:Lsn0;

    .line 13
    .line 14
    invoke-virtual {v0, v1}, Li;->d(Lh;)V

    .line 15
    .line 16
    .line 17
    iget-object v1, p0, Lt60;->k:Ls3;

    .line 18
    .line 19
    invoke-virtual {v0, v1}, Li;->d(Lh;)V

    .line 20
    .line 21
    .line 22
    iget-object p0, p0, Lt60;->l:Ls;

    .line 23
    .line 24
    invoke-virtual {v0, p0}, Li;->d(Lh;)V

    .line 25
    .line 26
    .line 27
    new-instance p0, Lfl;

    .line 28
    .line 29
    const/4 v1, 0x0

    .line 30
    invoke-direct {p0, v0, v1}, Lfl;-><init>(Li;I)V

    .line 31
    .line 32
    .line 33
    const/4 v0, -0x1

    .line 34
    iput v0, p0, Lfl;->l:I

    .line 35
    .line 36
    return-object p0
.end method
