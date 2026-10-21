.class public final Lys;
.super Lo;


# instance fields
.field public c:Lr;

.field public j:Ls3;

.field public k:Ls;


# virtual methods
.method public final b()Lv;
    .locals 4

    .line 1
    new-instance v0, Li;

    .line 2
    .line 3
    const/4 v1, 0x3

    .line 4
    invoke-direct {v0, v1}, Li;-><init>(I)V

    .line 5
    .line 6
    .line 7
    iget-object v1, p0, Lys;->c:Lr;

    .line 8
    .line 9
    invoke-virtual {v0, v1}, Li;->d(Lh;)V

    .line 10
    .line 11
    .line 12
    iget-object v1, p0, Lys;->j:Ls3;

    .line 13
    .line 14
    invoke-virtual {v0, v1}, Li;->d(Lh;)V

    .line 15
    .line 16
    .line 17
    iget-object p0, p0, Lys;->k:Ls;

    .line 18
    .line 19
    if-eqz p0, :cond_0

    .line 20
    .line 21
    new-instance v1, Lyb;

    .line 22
    .line 23
    const/4 v2, 0x0

    .line 24
    const/4 v3, 0x0

    .line 25
    invoke-direct {v1, v3, v3, p0, v2}, Lyb;-><init>(ZILh;I)V

    .line 26
    .line 27
    .line 28
    invoke-virtual {v0, v1}, Li;->d(Lh;)V

    .line 29
    .line 30
    .line 31
    :cond_0
    new-instance p0, Lvb;

    .line 32
    .line 33
    invoke-direct {p0, v0}, Ly;-><init>(Li;)V

    .line 34
    .line 35
    .line 36
    return-object p0
.end method
