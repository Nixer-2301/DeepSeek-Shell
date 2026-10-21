.class public interface abstract Lqo0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ltk0;


# virtual methods
.method public abstract b()Z
.end method

.method public abstract c(JJ)V
.end method

.method public abstract d()Z
.end method

.method public e(JJ)J
    .locals 0

    .line 1
    move-object p1, p0

    .line 2
    check-cast p1, Lxc;

    .line 3
    .line 4
    iget p1, p1, Lxc;->p:I

    .line 5
    .line 6
    const/4 p2, 0x1

    .line 7
    if-ne p1, p2, :cond_1

    .line 8
    .line 9
    invoke-interface {p0}, Lqo0;->d()Z

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    if-nez p1, :cond_0

    .line 14
    .line 15
    invoke-interface {p0}, Lqo0;->b()Z

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    if-eqz p0, :cond_1

    .line 20
    .line 21
    :cond_0
    const-wide/32 p0, 0xf4240

    .line 22
    .line 23
    .line 24
    return-wide p0

    .line 25
    :cond_1
    const-wide/16 p0, 0x2710

    .line 26
    .line 27
    return-wide p0
.end method

.method public abstract getName()Ljava/lang/String;
.end method

.method public h()V
    .locals 0

    .line 1
    return-void
.end method

.method public j(J)Z
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public abstract k()Lxb0;
.end method

.method public n(FF)V
    .locals 0

    .line 1
    return-void
.end method
