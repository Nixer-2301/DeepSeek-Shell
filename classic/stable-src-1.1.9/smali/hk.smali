.class public final Lhk;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final b:Lbe;


# instance fields
.field public final a:Lzn0;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lw9;

    .line 2
    .line 3
    const/16 v1, 0x12

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lw9;-><init>(I)V

    .line 6
    .line 7
    .line 8
    new-instance v1, Lbe;

    .line 9
    .line 10
    sget-object v2, Ldh0;->c:Ldh0;

    .line 11
    .line 12
    invoke-direct {v1, v0, v2}, Lbe;-><init>(Lbx;Lui0;)V

    .line 13
    .line 14
    .line 15
    sput-object v1, Lhk;->b:Lbe;

    .line 16
    .line 17
    new-instance v0, Lhk;

    .line 18
    .line 19
    sget-object v1, Lv40;->j:Ls40;

    .line 20
    .line 21
    sget-object v1, Lzn0;->m:Lzn0;

    .line 22
    .line 23
    invoke-direct {v0, v1}, Lhk;-><init>(Ljava/util/List;)V

    .line 24
    .line 25
    .line 26
    const/4 v0, 0x0

    .line 27
    invoke-static {v0}, Lb11;->D(I)V

    .line 28
    .line 29
    .line 30
    const/4 v0, 0x1

    .line 31
    invoke-static {v0}, Lb11;->D(I)V

    .line 32
    .line 33
    .line 34
    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Lhk;->b:Lbe;

    .line 5
    .line 6
    invoke-static {p1, v0}, Lv40;->q(Ljava/util/List;Ljava/util/Comparator;)Lzn0;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    iput-object p1, p0, Lhk;->a:Lzn0;

    .line 11
    .line 12
    return-void
.end method
