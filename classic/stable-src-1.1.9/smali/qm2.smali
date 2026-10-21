.class public final Lqm2;
.super Lsl2;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final o:Lqm2;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 1
    new-instance v0, Lqm2;

    .line 2
    .line 3
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    .line 4
    .line 5
    .line 6
    move-result-object v2

    .line 7
    invoke-static {v2}, Lgl2;->b(Ljava/util/UUID;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v3

    .line 11
    sget-object v4, Lzm2;->e:Lbn2;

    .line 12
    .line 13
    invoke-static {}, Lbm2;->c()Lpn2;

    .line 14
    .line 15
    .line 16
    move-result-object v5

    .line 17
    const-string v1, "<skip trace>"

    .line 18
    .line 19
    invoke-direct/range {v0 .. v5}, Lsl2;-><init>(Ljava/lang/String;Ljava/util/UUID;Ljava/lang/String;Lbn2;Lpn2;)V

    .line 20
    .line 21
    .line 22
    sput-object v0, Lqm2;->o:Lqm2;

    .line 23
    .line 24
    return-void
.end method


# virtual methods
.method public final e(Ljava/lang/String;Lbn2;Lpn2;)Lsn2;
    .locals 0

    .line 1
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 2
    .line 3
    const-string p1, "Can\'t create child trace for no trace!"

    .line 4
    .line 5
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    throw p0
.end method

.method public final f()Lbn2;
    .locals 0

    .line 1
    sget-object p0, Lzm2;->e:Lbn2;

    .line 2
    .line 3
    return-object p0
.end method
