.class public final Lpt1;
.super Ltt1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final transient o:I

.field public final transient p:I

.field public final synthetic q:Ltt1;


# direct methods
.method public constructor <init>(Ltt1;II)V
    .locals 0

    .line 1
    iput-object p1, p0, Lpt1;->q:Ltt1;

    .line 2
    .line 3
    const/4 p1, 0x2

    .line 4
    invoke-direct {p0, p1}, Lui1;-><init>(I)V

    .line 5
    .line 6
    .line 7
    iput p2, p0, Lpt1;->o:I

    .line 8
    .line 9
    iput p3, p0, Lpt1;->p:I

    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final g()[Ljava/lang/Object;
    .locals 0

    .line 1
    iget-object p0, p0, Lpt1;->q:Ltt1;

    .line 2
    .line 3
    invoke-virtual {p0}, Lui1;->g()[Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final get(I)Ljava/lang/Object;
    .locals 1

    .line 1
    iget v0, p0, Lpt1;->p:I

    .line 2
    .line 3
    invoke-static {p1, v0}, Lbj2;->a(II)V

    .line 4
    .line 5
    .line 6
    iget v0, p0, Lpt1;->o:I

    .line 7
    .line 8
    add-int/2addr p1, v0

    .line 9
    iget-object p0, p0, Lpt1;->q:Ltt1;

    .line 10
    .line 11
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public final h()I
    .locals 1

    .line 1
    iget-object v0, p0, Lpt1;->q:Ltt1;

    .line 2
    .line 3
    invoke-virtual {v0}, Lui1;->h()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    iget p0, p0, Lpt1;->o:I

    .line 8
    .line 9
    add-int/2addr v0, p0

    .line 10
    return v0
.end method

.method public final i()I
    .locals 2

    .line 1
    iget-object v0, p0, Lpt1;->q:Ltt1;

    .line 2
    .line 3
    invoke-virtual {v0}, Lui1;->h()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    iget v1, p0, Lpt1;->o:I

    .line 8
    .line 9
    add-int/2addr v0, v1

    .line 10
    iget p0, p0, Lpt1;->p:I

    .line 11
    .line 12
    add-int/2addr v0, p0

    .line 13
    return v0
.end method

.method public final m(II)Ltt1;
    .locals 1

    .line 1
    iget v0, p0, Lpt1;->p:I

    .line 2
    .line 3
    invoke-static {p1, p2, v0}, Lbj2;->b(III)V

    .line 4
    .line 5
    .line 6
    iget v0, p0, Lpt1;->o:I

    .line 7
    .line 8
    add-int/2addr p1, v0

    .line 9
    add-int/2addr p2, v0

    .line 10
    iget-object p0, p0, Lpt1;->q:Ltt1;

    .line 11
    .line 12
    invoke-virtual {p0, p1, p2}, Ltt1;->m(II)Ltt1;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final size()I
    .locals 0

    .line 1
    iget p0, p0, Lpt1;->p:I

    .line 2
    .line 3
    return p0
.end method

.method public final bridge synthetic subList(II)Ljava/util/List;
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2}, Lpt1;->m(II)Ltt1;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
