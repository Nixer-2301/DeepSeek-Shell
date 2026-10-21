.class public abstract Ldh2;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# direct methods
.method public static final varargs a(Ljava/util/logging/Level;Lk23;Ljava/lang/Exception;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 6

    .line 1
    new-instance v0, Lqf;

    .line 2
    .line 3
    const/4 v1, 0x4

    .line 4
    move-object v2, p0

    .line 5
    move-object v3, p2

    .line 6
    move-object v4, p3

    .line 7
    move-object v5, p4

    .line 8
    invoke-direct/range {v0 .. v5}, Lqf;-><init>(ILjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 9
    .line 10
    .line 11
    sget p0, Lco2;->a:I

    .line 12
    .line 13
    invoke-static {}, Lbm2;->a()Lsn2;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    new-instance p2, Lkotlin/jvm/internal/Ref$ObjectRef;

    .line 18
    .line 19
    invoke-direct {p2}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 20
    .line 21
    .line 22
    new-instance p3, Lao2;

    .line 23
    .line 24
    invoke-direct {p3, p2, p0, v0}, Lao2;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;Lsn2;Lqf;)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {p1, p3}, Lk23;->execute(Ljava/lang/Runnable;)V

    .line 28
    .line 29
    .line 30
    return-void
.end method
