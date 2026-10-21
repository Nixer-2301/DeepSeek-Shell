.class public final Lsi;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Les0;


# instance fields
.field public final c:Les0;

.field public final j:Lv40;


# direct methods
.method public constructor <init>(Les0;Ljava/util/List;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lsi;->c:Les0;

    .line 5
    .line 6
    invoke-static {p2}, Lv40;->j(Ljava/util/Collection;)Lv40;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    iput-object p1, p0, Lsi;->j:Lv40;

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lsi;->c:Les0;

    .line 2
    .line 3
    invoke-interface {p0}, Les0;->a()Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final h()J
    .locals 2

    .line 1
    iget-object p0, p0, Lsi;->c:Les0;

    .line 2
    .line 3
    invoke-interface {p0}, Les0;->h()J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    return-wide v0
.end method

.method public final o(Lt80;)Z
    .locals 0

    .line 1
    iget-object p0, p0, Lsi;->c:Les0;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Les0;->o(Lt80;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final p()J
    .locals 2

    .line 1
    iget-object p0, p0, Lsi;->c:Les0;

    .line 2
    .line 3
    invoke-interface {p0}, Les0;->p()J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    return-wide v0
.end method

.method public final w(J)V
    .locals 0

    .line 1
    iget-object p0, p0, Lsi;->c:Les0;

    .line 2
    .line 3
    invoke-interface {p0, p1, p2}, Les0;->w(J)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
