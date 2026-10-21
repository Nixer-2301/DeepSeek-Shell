.class public abstract Lxg2;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# direct methods
.method public static a(Ljava/util/List;Lzx2;)Ljava/util/AbstractList;
    .locals 1

    .line 1
    instance-of v0, p0, Ljava/util/RandomAccess;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Laj1;

    .line 6
    .line 7
    invoke-direct {v0, p0, p1}, Laj1;-><init>(Ljava/util/List;Lzx2;)V

    .line 8
    .line 9
    .line 10
    return-object v0

    .line 11
    :cond_0
    new-instance v0, Lbj1;

    .line 12
    .line 13
    invoke-direct {v0, p0, p1}, Lbj1;-><init>(Ljava/util/List;Lzx2;)V

    .line 14
    .line 15
    .line 16
    return-object v0
.end method
