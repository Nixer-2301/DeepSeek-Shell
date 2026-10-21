.class public final Lyc;
.super Ljava/util/IdentityHashMap;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field private static final serialVersionUID:J = -0x4d627f4e9b8f4d0eL


# virtual methods
.method public final put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 1
    check-cast p2, Lph0;

    .line 2
    .line 3
    new-instance v0, Lz3;

    .line 4
    .line 5
    iget-object v1, p2, Lph0;->a:Lww0;

    .line 6
    .line 7
    iget-object v2, p2, Lph0;->b:Lpb0;

    .line 8
    .line 9
    iget-object p2, p2, Lph0;->c:Lpb0;

    .line 10
    .line 11
    invoke-direct {v0, v1, v2, p2}, Lph0;-><init>(Lww0;Lpb0;Lpb0;)V

    .line 12
    .line 13
    .line 14
    invoke-super {p0, p1, v0}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    check-cast p0, Lph0;

    .line 19
    .line 20
    return-object p0
.end method
