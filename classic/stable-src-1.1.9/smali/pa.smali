.class public final Lpa;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lxh0;


# static fields
.field public static final a:Lpa;

.field public static final b:Lmv;

.field public static final c:Lmv;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lpa;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lpa;->a:Lpa;

    .line 7
    .line 8
    const-string v0, "clientType"

    .line 9
    .line 10
    invoke-static {v0}, Lmv;->b(Ljava/lang/String;)Lmv;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    sput-object v0, Lpa;->b:Lmv;

    .line 15
    .line 16
    const-string v0, "androidClientInfo"

    .line 17
    .line 18
    invoke-static {v0}, Lmv;->b(Ljava/lang/String;)Lmv;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    sput-object v0, Lpa;->c:Lmv;

    .line 23
    .line 24
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    .line 1
    check-cast p1, Lyg;

    .line 2
    .line 3
    check-cast p2, Lyh0;

    .line 4
    .line 5
    move-object p0, p1

    .line 6
    check-cast p0, Lya;

    .line 7
    .line 8
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    .line 10
    .line 11
    sget-object p0, Lxg;->c:Lxg;

    .line 12
    .line 13
    sget-object v0, Lpa;->b:Lmv;

    .line 14
    .line 15
    invoke-interface {p2, v0, p0}, Lyh0;->a(Lmv;Ljava/lang/Object;)Lyh0;

    .line 16
    .line 17
    .line 18
    check-cast p1, Lya;

    .line 19
    .line 20
    iget-object p0, p1, Lya;->a:Lva;

    .line 21
    .line 22
    sget-object p1, Lpa;->c:Lmv;

    .line 23
    .line 24
    invoke-interface {p2, p1, p0}, Lyh0;->a(Lmv;Ljava/lang/Object;)Lyh0;

    .line 25
    .line 26
    .line 27
    return-void
.end method
