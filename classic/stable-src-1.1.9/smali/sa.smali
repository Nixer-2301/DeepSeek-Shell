.class public final Lsa;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lxh0;


# static fields
.field public static final a:Lsa;

.field public static final b:Lmv;

.field public static final c:Lmv;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lsa;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lsa;->a:Lsa;

    .line 7
    .line 8
    const-string v0, "networkType"

    .line 9
    .line 10
    invoke-static {v0}, Lmv;->b(Ljava/lang/String;)Lmv;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    sput-object v0, Lsa;->b:Lmv;

    .line 15
    .line 16
    const-string v0, "mobileSubtype"

    .line 17
    .line 18
    invoke-static {v0}, Lmv;->b(Ljava/lang/String;)Lmv;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    sput-object v0, Lsa;->c:Lmv;

    .line 23
    .line 24
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    .line 1
    check-cast p1, Llh0;

    .line 2
    .line 3
    check-cast p2, Lyh0;

    .line 4
    .line 5
    move-object p0, p1

    .line 6
    check-cast p0, Lgb;

    .line 7
    .line 8
    iget-object p0, p0, Lgb;->a:Lkh0;

    .line 9
    .line 10
    sget-object v0, Lsa;->b:Lmv;

    .line 11
    .line 12
    invoke-interface {p2, v0, p0}, Lyh0;->a(Lmv;Ljava/lang/Object;)Lyh0;

    .line 13
    .line 14
    .line 15
    check-cast p1, Lgb;

    .line 16
    .line 17
    iget-object p0, p1, Lgb;->b:Ljh0;

    .line 18
    .line 19
    sget-object p1, Lsa;->c:Lmv;

    .line 20
    .line 21
    invoke-interface {p2, p1, p0}, Lyh0;->a(Lmv;Ljava/lang/Object;)Lyh0;

    .line 22
    .line 23
    .line 24
    return-void
.end method
