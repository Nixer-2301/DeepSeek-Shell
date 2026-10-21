.class public final Lxx1;
.super Llw1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final transient o:Ldy1;

.field public final transient p:Lay1;


# direct methods
.method public constructor <init>(Ldy1;Lay1;)V
    .locals 1

    .line 1
    const/4 v0, 0x3

    .line 2
    invoke-direct {p0, v0}, Lui1;-><init>(I)V

    .line 3
    .line 4
    .line 5
    iput-object p1, p0, Lxx1;->o:Ldy1;

    .line 6
    .line 7
    iput-object p2, p0, Lxx1;->p:Lay1;

    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final contains(Ljava/lang/Object;)Z
    .locals 0

    .line 1
    iget-object p0, p0, Lxx1;->o:Ldy1;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Ldy1;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    const/4 p0, 0x1

    .line 10
    return p0

    .line 11
    :cond_0
    const/4 p0, 0x0

    .line 12
    return p0
.end method

.method public final e([Ljava/lang/Object;)I
    .locals 0

    .line 1
    iget-object p0, p0, Lxx1;->p:Lay1;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lhw1;->e([Ljava/lang/Object;)I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final synthetic iterator()Ljava/util/Iterator;
    .locals 1

    .line 1
    iget-object p0, p0, Lxx1;->p:Lay1;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    invoke-virtual {p0, v0}, Lhw1;->n(I)Ldw1;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public final size()I
    .locals 0

    .line 1
    const/4 p0, 0x1

    .line 2
    return p0
.end method
