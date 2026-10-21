.class public abstract Lsl2;
.super Lgl2;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final n:Lbn2;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lgl2;Lbn2;Lpn2;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p4}, Lgl2;-><init>(Ljava/lang/String;Lgl2;Lpn2;)V

    .line 2
    .line 3
    .line 4
    iget-boolean p1, p3, Lbn2;->c:Z

    .line 5
    .line 6
    invoke-static {p1}, Lai2;->a(Z)V

    .line 7
    .line 8
    .line 9
    iput-object p3, p0, Lsl2;->n:Lbn2;

    .line 10
    .line 11
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/UUID;Ljava/lang/String;Lbn2;Lpn2;)V
    .locals 0

    .line 12
    invoke-direct {p0, p1, p2, p3, p5}, Lgl2;-><init>(Ljava/lang/String;Ljava/util/UUID;Ljava/lang/String;Lpn2;)V

    .line 13
    iget-boolean p1, p4, Lbn2;->c:Z

    .line 14
    invoke-static {p1}, Lai2;->a(Z)V

    iput-object p4, p0, Lsl2;->n:Lbn2;

    return-void
.end method


# virtual methods
.method public final h()Lbn2;
    .locals 1

    .line 1
    iget-object v0, p0, Lsl2;->n:Lbn2;

    .line 2
    .line 3
    invoke-interface {p0}, Lsn2;->f()Lbn2;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-static {v0, p0}, Lbn2;->a(Lbn2;Lbn2;)Lbn2;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method
