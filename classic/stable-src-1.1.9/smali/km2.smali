.class public final Lkm2;
.super Lgl2;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lpl2;


# static fields
.field public static final o:Lo9;


# instance fields
.field public final n:Ljava/lang/Exception;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lo9;

    .line 2
    .line 3
    const/4 v1, 0x3

    .line 4
    invoke-direct {v0, v1}, Lo9;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Lkm2;->o:Lo9;

    .line 8
    .line 9
    return-void
.end method

.method public constructor <init>(Ljava/util/UUID;Ljava/lang/String;Ljava/lang/Exception;Lpn2;)V
    .locals 1

    .line 1
    const-string v0, "<missing root>"

    .line 2
    .line 3
    invoke-direct {p0, v0, p1, p2, p4}, Lgl2;-><init>(Ljava/lang/String;Ljava/util/UUID;Ljava/lang/String;Lpn2;)V

    .line 4
    .line 5
    .line 6
    iput-object p3, p0, Lkm2;->n:Ljava/lang/Exception;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final e(Ljava/lang/String;Lbn2;Lpn2;)Lsn2;
    .locals 1

    .line 1
    sget-object v0, Lbm2;->a:Ljava/util/concurrent/atomic/AtomicReference;

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    invoke-virtual {p0, p1, p2, v0, p3}, Lkm2;->l(Ljava/lang/String;Lbn2;ZLpn2;)Lom2;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public final h()Lbn2;
    .locals 0

    .line 1
    sget-object p0, Lzm2;->e:Lbn2;

    .line 2
    .line 3
    return-object p0
.end method

.method public final l(Ljava/lang/String;Lbn2;ZLpn2;)Lom2;
    .locals 7

    .line 1
    if-eqz p3, :cond_0

    .line 2
    .line 3
    sget-object v0, Lbm2;->a:Ljava/util/concurrent/atomic/AtomicReference;

    .line 4
    .line 5
    :cond_0
    new-instance v1, Lom2;

    .line 6
    .line 7
    move-object v3, p0

    .line 8
    move-object v2, p1

    .line 9
    move-object v4, p2

    .line 10
    move v5, p3

    .line 11
    move-object v6, p4

    .line 12
    invoke-direct/range {v1 .. v6}, Lom2;-><init>(Ljava/lang/String;Lpl2;Lbn2;ZLpn2;)V

    .line 13
    .line 14
    .line 15
    return-object v1
.end method

.method public final q()Ljava/lang/Exception;
    .locals 0

    .line 1
    iget-object p0, p0, Lkm2;->n:Ljava/lang/Exception;

    .line 2
    .line 3
    return-object p0
.end method
