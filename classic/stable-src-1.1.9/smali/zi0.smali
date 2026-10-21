.class public final Lzi0;
.super Lo;


# instance fields
.field public c:Ls3;

.field public j:Luk;


# virtual methods
.method public final b()Lv;
    .locals 2

    .line 1
    new-instance v0, Li;

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    invoke-direct {v0, v1}, Li;-><init>(I)V

    .line 5
    .line 6
    .line 7
    iget-object v1, p0, Lzi0;->c:Ls3;

    .line 8
    .line 9
    invoke-virtual {v0, v1}, Li;->d(Lh;)V

    .line 10
    .line 11
    .line 12
    iget-object p0, p0, Lzi0;->j:Luk;

    .line 13
    .line 14
    invoke-virtual {v0, p0}, Li;->d(Lh;)V

    .line 15
    .line 16
    .line 17
    new-instance p0, Lfl;

    .line 18
    .line 19
    const/4 v1, 0x0

    .line 20
    invoke-direct {p0, v0, v1}, Lfl;-><init>(Li;I)V

    .line 21
    .line 22
    .line 23
    const/4 v0, -0x1

    .line 24
    iput v0, p0, Lfl;->l:I

    .line 25
    .line 26
    return-object p0
.end method
