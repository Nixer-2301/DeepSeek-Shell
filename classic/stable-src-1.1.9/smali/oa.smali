.class public final Loa;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lxh0;


# static fields
.field public static final a:Loa;

.field public static final b:Lmv;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Loa;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Loa;->a:Loa;

    .line 7
    .line 8
    const-string v0, "logRequest"

    .line 9
    .line 10
    invoke-static {v0}, Lmv;->b(Ljava/lang/String;)Lmv;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    sput-object v0, Loa;->b:Lmv;

    .line 15
    .line 16
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Lbd;

    .line 2
    .line 3
    check-cast p2, Lyh0;

    .line 4
    .line 5
    check-cast p1, Lxa;

    .line 6
    .line 7
    iget-object p0, p1, Lxa;->a:Ljava/util/ArrayList;

    .line 8
    .line 9
    sget-object p1, Loa;->b:Lmv;

    .line 10
    .line 11
    invoke-interface {p2, p1, p0}, Lyh0;->a(Lmv;Ljava/lang/Object;)Lyh0;

    .line 12
    .line 13
    .line 14
    return-void
.end method
