.class public final Loz2;
.super Lkz2;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final a(Lms;Ljava/lang/Object;)V
    .locals 1

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->hashCode()I

    .line 2
    .line 3
    .line 4
    move-result p2

    .line 5
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 6
    .line 7
    .line 8
    move-result-object p2

    .line 9
    sget-object v0, Lrw2;->m:Lrw2;

    .line 10
    .line 11
    iget-object p0, p0, Lkz2;->b:Ltw2;

    .line 12
    .line 13
    invoke-virtual {p1, p2, v0, p0}, Lms;->f(Ljava/lang/Object;Lrw2;Ltw2;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method
