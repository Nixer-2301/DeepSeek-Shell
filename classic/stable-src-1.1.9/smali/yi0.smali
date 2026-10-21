.class public final Lyi0;
.super Lo;


# instance fields
.field public c:Lz;

.field public j:Lz;


# virtual methods
.method public final b()Lv;
    .locals 5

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
    iget-object v1, p0, Lyi0;->c:Lz;

    .line 8
    .line 9
    const/4 v2, 0x0

    .line 10
    if-eqz v1, :cond_0

    .line 11
    .line 12
    new-instance v3, Lyb;

    .line 13
    .line 14
    const/4 v4, 0x1

    .line 15
    invoke-direct {v3, v2, v2, v1, v4}, Lyb;-><init>(ZILh;I)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0, v3}, Li;->d(Lh;)V

    .line 19
    .line 20
    .line 21
    :cond_0
    iget-object p0, p0, Lyi0;->j:Lz;

    .line 22
    .line 23
    if-eqz p0, :cond_1

    .line 24
    .line 25
    new-instance v1, Lyb;

    .line 26
    .line 27
    const/4 v3, 0x1

    .line 28
    const/4 v4, 0x1

    .line 29
    invoke-direct {v1, v2, v3, p0, v4}, Lyb;-><init>(ZILh;I)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {v0, v1}, Li;->d(Lh;)V

    .line 33
    .line 34
    .line 35
    :cond_1
    new-instance p0, Lfl;

    .line 36
    .line 37
    const/4 v1, 0x0

    .line 38
    invoke-direct {p0, v0, v1}, Lfl;-><init>(Li;I)V

    .line 39
    .line 40
    .line 41
    const/4 v0, -0x1

    .line 42
    iput v0, p0, Lfl;->l:I

    .line 43
    .line 44
    return-object p0
.end method
