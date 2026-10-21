.class public final Lwn0;
.super Lo;


# instance fields
.field public c:Ls;

.field public j:Ll;

.field public k:Laj0;


# virtual methods
.method public final b()Lv;
    .locals 2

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
    iget-object v1, p0, Lwn0;->c:Ls;

    .line 8
    .line 9
    invoke-virtual {v0, v1}, Li;->d(Lh;)V

    .line 10
    .line 11
    .line 12
    iget-object v1, p0, Lwn0;->j:Ll;

    .line 13
    .line 14
    if-eqz v1, :cond_0

    .line 15
    .line 16
    invoke-virtual {v0, v1}, Li;->d(Lh;)V

    .line 17
    .line 18
    .line 19
    :cond_0
    iget-object p0, p0, Lwn0;->k:Laj0;

    .line 20
    .line 21
    if-eqz p0, :cond_1

    .line 22
    .line 23
    invoke-virtual {v0, p0}, Li;->d(Lh;)V

    .line 24
    .line 25
    .line 26
    :cond_1
    new-instance p0, Lfl;

    .line 27
    .line 28
    const/4 v1, 0x0

    .line 29
    invoke-direct {p0, v0, v1}, Lfl;-><init>(Li;I)V

    .line 30
    .line 31
    .line 32
    const/4 v0, -0x1

    .line 33
    iput v0, p0, Lfl;->l:I

    .line 34
    .line 35
    return-object p0
.end method
