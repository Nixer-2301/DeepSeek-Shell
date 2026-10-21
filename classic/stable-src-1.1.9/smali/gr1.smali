.class public final Lgr1;
.super Ljava/util/AbstractList;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final c:Ler1;


# direct methods
.method public constructor <init>(Ler1;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lgr1;->c:Ler1;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final get(I)Ljava/lang/Object;
    .locals 0

    .line 1
    iget-object p0, p0, Lgr1;->c:Ler1;

    .line 2
    .line 3
    check-cast p0, Ldr1;

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Ldr1;->b(I)I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    invoke-static {p0}, Lq23;->a(I)Lq23;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    if-nez p0, :cond_0

    .line 14
    .line 15
    sget-object p0, Lq23;->j:Lq23;

    .line 16
    .line 17
    :cond_0
    return-object p0
.end method

.method public final size()I
    .locals 0

    .line 1
    iget-object p0, p0, Lgr1;->c:Ler1;

    .line 2
    .line 3
    check-cast p0, Ldr1;

    .line 4
    .line 5
    iget p0, p0, Ldr1;->k:I

    .line 6
    .line 7
    return p0
.end method
