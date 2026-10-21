.class public final Lqr2;
.super Lfr2;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final synthetic k:Lxr2;


# direct methods
.method public constructor <init>(Lxr2;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lqr2;->k:Lxr2;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final f()Z
    .locals 0

    .line 1
    const/4 p0, 0x1

    .line 2
    return p0
.end method

.method public final synthetic get(I)Ljava/lang/Object;
    .locals 2

    .line 1
    new-instance v0, Ljava/util/AbstractMap$SimpleImmutableEntry;

    .line 2
    .line 3
    iget-object p0, p0, Lqr2;->k:Lxr2;

    .line 4
    .line 5
    iget-object p0, p0, Lxr2;->l:Las2;

    .line 6
    .line 7
    iget-object v1, p0, Las2;->m:Llt2;

    .line 8
    .line 9
    iget-object v1, v1, Llt2;->o:Lfr2;

    .line 10
    .line 11
    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    iget-object p0, p0, Las2;->n:Lfr2;

    .line 16
    .line 17
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    invoke-direct {v0, v1, p0}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 22
    .line 23
    .line 24
    return-object v0
.end method

.method public final size()I
    .locals 0

    .line 1
    iget-object p0, p0, Lqr2;->k:Lxr2;

    .line 2
    .line 3
    iget-object p0, p0, Lxr2;->l:Las2;

    .line 4
    .line 5
    iget-object p0, p0, Las2;->n:Lfr2;

    .line 6
    .line 7
    invoke-virtual {p0}, Ljava/util/AbstractCollection;->size()I

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    return p0
.end method
