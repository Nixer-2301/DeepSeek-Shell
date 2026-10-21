.class public final Lm03;
.super Lo03;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final synthetic r(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Lg23;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lx03;->h(Lg23;)Z

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final bridge synthetic s(Ljava/lang/Object;Ljava/lang/Throwable;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lo13;

    .line 2
    .line 3
    invoke-interface {p1, p2}, Lo13;->a(Ljava/lang/Object;)Lg23;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    const-string p2, "AsyncFunction.apply returned null instead of a Future. Did you mean to return immediateFuture(null)? %s"

    .line 8
    .line 9
    invoke-static {p0, p2, p1}, Lai2;->d(Lg23;Ljava/lang/String;Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    return-object p0
.end method
