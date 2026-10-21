.class public final Lku1;
.super Lzt1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final transient o:Lqu1;

.field public final transient p:Lnu1;


# direct methods
.method public constructor <init>(Lqu1;Lnu1;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, Lui1;-><init>(I)V

    .line 3
    .line 4
    .line 5
    iput-object p1, p0, Lku1;->o:Lqu1;

    .line 6
    .line 7
    iput-object p2, p0, Lku1;->p:Lnu1;

    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final contains(Ljava/lang/Object;)Z
    .locals 0

    .line 1
    iget-object p0, p0, Lku1;->o:Lqu1;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lqu1;->get(Ljava/lang/Object;)Ljava/lang/Object;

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
    iget-object p0, p0, Lku1;->p:Lnu1;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Llt1;->e([Ljava/lang/Object;)I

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
    iget-object p0, p0, Lku1;->p:Lnu1;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    invoke-virtual {p0, v0}, Llt1;->m(I)Lxr1;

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
    iget-object p0, p0, Lku1;->o:Lqu1;

    .line 2
    .line 3
    iget p0, p0, Lqu1;->n:I

    .line 4
    .line 5
    return p0
.end method
