.class public interface abstract Lnv0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public j([BII)Lhv0;
    .locals 2

    .line 1
    invoke-static {}, Lv40;->i()Lr40;

    .line 2
    .line 3
    .line 4
    move-result-object p2

    .line 5
    new-instance v0, Laa;

    .line 6
    .line 7
    const/16 v1, 0x19

    .line 8
    .line 9
    invoke-direct {v0, p2, v1}, Laa;-><init>(Ljava/lang/Object;I)V

    .line 10
    .line 11
    .line 12
    const/4 v1, 0x0

    .line 13
    invoke-interface {p0, p1, v1, p3, v0}, Lnv0;->t([BIILkj;)V

    .line 14
    .line 15
    .line 16
    new-instance p0, Lkk;

    .line 17
    .line 18
    invoke-virtual {p2}, Lr40;->f()Lzn0;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    invoke-direct {p0, p1}, Lkk;-><init>(Lzn0;)V

    .line 23
    .line 24
    .line 25
    return-object p0
.end method

.method public reset()V
    .locals 0

    .line 1
    return-void
.end method

.method public abstract t([BIILkj;)V
.end method
