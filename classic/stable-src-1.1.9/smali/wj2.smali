.class public final Lwj2;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lxh0;


# static fields
.field public static final a:Lwj2;

.field public static final b:Lmv;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lwj2;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lwj2;->a:Lwj2;

    .line 7
    .line 8
    new-instance v0, Loy1;

    .line 9
    .line 10
    const/4 v1, 0x1

    .line 11
    invoke-direct {v0, v1}, Loy1;-><init>(I)V

    .line 12
    .line 13
    .line 14
    const-class v1, Lxy1;

    .line 15
    .line 16
    invoke-static {v1, v0}, Lj01;->n(Ljava/lang/Class;Loy1;)Ljava/util/HashMap;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    new-instance v1, Lmv;

    .line 21
    .line 22
    invoke-static {v0}, Lj01;->o(Ljava/util/HashMap;)Ljava/util/Map;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    const-string v2, "errorCode"

    .line 27
    .line 28
    invoke-direct {v1, v2, v0}, Lmv;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    .line 29
    .line 30
    .line 31
    sput-object v1, Lwj2;->b:Lmv;

    .line 32
    .line 33
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Lvu2;

    .line 2
    .line 3
    check-cast p2, Lyh0;

    .line 4
    .line 5
    sget-object p0, Lwj2;->b:Lmv;

    .line 6
    .line 7
    iget-object p1, p1, Lvu2;->a:Ltp2;

    .line 8
    .line 9
    invoke-interface {p2, p0, p1}, Lyh0;->a(Lmv;Ljava/lang/Object;)Lyh0;

    .line 10
    .line 11
    .line 12
    return-void
.end method
