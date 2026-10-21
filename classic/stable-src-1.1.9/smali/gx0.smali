.class public final Lgx0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Ljava/lang/String;


# direct methods
.method public constructor <init>(Liz2;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/ArrayList;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 7
    .line 8
    .line 9
    iget-object v1, p1, Liz2;->c:Ljava/lang/String;

    .line 10
    .line 11
    iput-object v1, p0, Lgx0;->a:Ljava/lang/String;

    .line 12
    .line 13
    iget-object p0, p1, Liz2;->j:Ljava/util/List;

    .line 14
    .line 15
    new-instance p1, Lkw2;

    .line 16
    .line 17
    const/16 v1, 0xf

    .line 18
    .line 19
    invoke-direct {p1, v1}, Lkw2;-><init>(I)V

    .line 20
    .line 21
    .line 22
    invoke-static {p0, p1}, Lxg2;->a(Ljava/util/List;Lzx2;)Ljava/util/AbstractList;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 27
    .line 28
    .line 29
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lqx1;)V
    .locals 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 31
    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iput-object p1, p0, Lgx0;->a:Ljava/lang/String;

    return-void
.end method
