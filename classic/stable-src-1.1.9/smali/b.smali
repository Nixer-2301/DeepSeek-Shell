.class public abstract Lb;
.super Lc0;


# instance fields
.field public final m:Lc0;


# direct methods
.method public constructor <init>(Lc0;)V
    .locals 4

    .line 1
    iget v0, p1, Lc0;->c:I

    .line 2
    .line 3
    iget v1, p1, Lc0;->j:I

    .line 4
    .line 5
    const/16 v2, 0x40

    .line 6
    .line 7
    if-ne v2, v1, :cond_0

    .line 8
    .line 9
    iget v2, p1, Lc0;->k:I

    .line 10
    .line 11
    iget-object v3, p1, Lc0;->l:Lh;

    .line 12
    .line 13
    invoke-direct {p0, v0, v1, v2, v3}, Lc0;-><init>(IIILh;)V

    .line 14
    .line 15
    .line 16
    iput-object p1, p0, Lb;->m:Lc0;

    .line 17
    .line 18
    return-void

    .line 19
    :cond_0
    invoke-static {}, Lyf0;->d()V

    .line 20
    .line 21
    .line 22
    const/4 p0, 0x0

    .line 23
    throw p0
.end method


# virtual methods
.method public final j(Ly31;Z)V
    .locals 0

    .line 1
    iget-object p0, p0, Lb;->m:Lc0;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lv;->j(Ly31;Z)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final k()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lb;->m:Lc0;

    .line 2
    .line 3
    invoke-virtual {p0}, Lv;->k()Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final l(Z)I
    .locals 0

    .line 1
    iget-object p0, p0, Lb;->m:Lc0;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lv;->l(Z)I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public p()Lv;
    .locals 2

    .line 1
    new-instance v0, Lob;

    .line 2
    .line 3
    iget-object p0, p0, Lb;->m:Lc0;

    .line 4
    .line 5
    invoke-virtual {p0}, Lc0;->p()Lv;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    check-cast p0, Lc0;

    .line 10
    .line 11
    const/4 v1, 0x1

    .line 12
    invoke-direct {v0, p0, v1}, Lob;-><init>(Lc0;I)V

    .line 13
    .line 14
    .line 15
    return-object v0
.end method

.method public q()Lv;
    .locals 1

    .line 1
    new-instance v0, Lml;

    .line 2
    .line 3
    iget-object p0, p0, Lb;->m:Lc0;

    .line 4
    .line 5
    invoke-virtual {p0}, Lc0;->q()Lv;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    check-cast p0, Lc0;

    .line 10
    .line 11
    invoke-direct {v0, p0}, Lb;-><init>(Lc0;)V

    .line 12
    .line 13
    .line 14
    return-object v0
.end method

.method public final w(Lv;)Ly;
    .locals 0

    .line 1
    iget-object p0, p0, Lb;->m:Lc0;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lc0;->w(Lv;)Ly;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method
