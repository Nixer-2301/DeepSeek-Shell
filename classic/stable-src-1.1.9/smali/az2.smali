.class public final Laz2;
.super Laq2;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final synthetic k:Lvz2;


# direct methods
.method public constructor <init>(Lvz2;)V
    .locals 0

    .line 1
    iput-object p1, p0, Laz2;->k:Lvz2;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final synthetic get(I)Ljava/lang/Object;
    .locals 1

    .line 1
    iget-object p0, p0, Laz2;->k:Lvz2;

    .line 2
    .line 3
    iget v0, p0, Lvz2;->m:I

    .line 4
    .line 5
    invoke-static {p1, v0}, Lfh2;->a(II)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lvz2;->l:[Ljava/lang/Object;

    .line 9
    .line 10
    add-int/2addr p1, p1

    .line 11
    aget-object v0, p0, p1

    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    add-int/lit8 p1, p1, 0x1

    .line 17
    .line 18
    aget-object p0, p0, p1

    .line 19
    .line 20
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    new-instance p1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    .line 24
    .line 25
    invoke-direct {p1, v0, p0}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 26
    .line 27
    .line 28
    return-object p1
.end method

.method public final size()I
    .locals 0

    .line 1
    iget-object p0, p0, Laz2;->k:Lvz2;

    .line 2
    .line 3
    iget p0, p0, Lvz2;->m:I

    .line 4
    .line 5
    return p0
.end method
