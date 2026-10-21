.class public abstract Lfn1;
.super Ldn1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final c()Ljn1;
    .locals 2

    .line 1
    iget-object v0, p0, Ldn1;->j:Ljn1;

    .line 2
    .line 3
    check-cast v0, Lgn1;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljn1;->g()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    iget-object v1, p0, Ldn1;->j:Ljn1;

    .line 10
    .line 11
    if-nez v0, :cond_0

    .line 12
    .line 13
    check-cast v1, Lgn1;

    .line 14
    .line 15
    return-object v1

    .line 16
    :cond_0
    check-cast v1, Lgn1;

    .line 17
    .line 18
    iget-object v0, v1, Lgn1;->zbb:Lzm1;

    .line 19
    .line 20
    invoke-virtual {v0}, Lzm1;->d()V

    .line 21
    .line 22
    .line 23
    invoke-super {p0}, Ldn1;->c()Ljn1;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    check-cast p0, Lgn1;

    .line 28
    .line 29
    return-object p0
.end method

.method public final d()Llm1;
    .locals 2

    .line 1
    iget-object v0, p0, Ldn1;->j:Ljn1;

    .line 2
    .line 3
    check-cast v0, Lgn1;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljn1;->g()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    iget-object v1, p0, Ldn1;->j:Ljn1;

    .line 10
    .line 11
    if-nez v0, :cond_0

    .line 12
    .line 13
    check-cast v1, Lgn1;

    .line 14
    .line 15
    return-object v1

    .line 16
    :cond_0
    check-cast v1, Lgn1;

    .line 17
    .line 18
    iget-object v0, v1, Lgn1;->zbb:Lzm1;

    .line 19
    .line 20
    invoke-virtual {v0}, Lzm1;->d()V

    .line 21
    .line 22
    .line 23
    invoke-super {p0}, Ldn1;->c()Ljn1;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    check-cast p0, Lgn1;

    .line 28
    .line 29
    return-object p0
.end method

.method public final f()V
    .locals 2

    .line 1
    invoke-super {p0}, Ldn1;->f()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Ldn1;->j:Ljn1;

    .line 5
    .line 6
    move-object v0, p0

    .line 7
    check-cast v0, Lgn1;

    .line 8
    .line 9
    iget-object v0, v0, Lgn1;->zbb:Lzm1;

    .line 10
    .line 11
    sget-object v1, Lzm1;->c:Lzm1;

    .line 12
    .line 13
    if-eq v0, v1, :cond_0

    .line 14
    .line 15
    check-cast p0, Lgn1;

    .line 16
    .line 17
    iget-object v0, p0, Lgn1;->zbb:Lzm1;

    .line 18
    .line 19
    invoke-virtual {v0}, Lzm1;->b()Lzm1;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    iput-object v0, p0, Lgn1;->zbb:Lzm1;

    .line 24
    .line 25
    :cond_0
    return-void
.end method
