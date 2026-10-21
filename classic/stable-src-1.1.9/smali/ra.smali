.class public final Lra;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lxh0;


# static fields
.field public static final a:Lra;

.field public static final b:Lmv;

.field public static final c:Lmv;

.field public static final d:Lmv;

.field public static final e:Lmv;

.field public static final f:Lmv;

.field public static final g:Lmv;

.field public static final h:Lmv;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lra;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lra;->a:Lra;

    .line 7
    .line 8
    const-string v0, "requestTimeMs"

    .line 9
    .line 10
    invoke-static {v0}, Lmv;->b(Ljava/lang/String;)Lmv;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    sput-object v0, Lra;->b:Lmv;

    .line 15
    .line 16
    const-string v0, "requestUptimeMs"

    .line 17
    .line 18
    invoke-static {v0}, Lmv;->b(Ljava/lang/String;)Lmv;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    sput-object v0, Lra;->c:Lmv;

    .line 23
    .line 24
    const-string v0, "clientInfo"

    .line 25
    .line 26
    invoke-static {v0}, Lmv;->b(Ljava/lang/String;)Lmv;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    sput-object v0, Lra;->d:Lmv;

    .line 31
    .line 32
    const-string v0, "logSource"

    .line 33
    .line 34
    invoke-static {v0}, Lmv;->b(Ljava/lang/String;)Lmv;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    sput-object v0, Lra;->e:Lmv;

    .line 39
    .line 40
    const-string v0, "logSourceName"

    .line 41
    .line 42
    invoke-static {v0}, Lmv;->b(Ljava/lang/String;)Lmv;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    sput-object v0, Lra;->f:Lmv;

    .line 47
    .line 48
    const-string v0, "logEvent"

    .line 49
    .line 50
    invoke-static {v0}, Lmv;->b(Ljava/lang/String;)Lmv;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    sput-object v0, Lra;->g:Lmv;

    .line 55
    .line 56
    const-string v0, "qosTier"

    .line 57
    .line 58
    invoke-static {v0}, Lmv;->b(Ljava/lang/String;)Lmv;

    .line 59
    .line 60
    .line 61
    move-result-object v0

    .line 62
    sput-object v0, Lra;->h:Lmv;

    .line 63
    .line 64
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2

    .line 1
    check-cast p1, Lx80;

    .line 2
    .line 3
    check-cast p2, Lyh0;

    .line 4
    .line 5
    move-object p0, p1

    .line 6
    check-cast p0, Leb;

    .line 7
    .line 8
    iget-wide v0, p0, Leb;->a:J

    .line 9
    .line 10
    sget-object p0, Lra;->b:Lmv;

    .line 11
    .line 12
    invoke-interface {p2, p0, v0, v1}, Lyh0;->d(Lmv;J)Lyh0;

    .line 13
    .line 14
    .line 15
    check-cast p1, Leb;

    .line 16
    .line 17
    iget-wide v0, p1, Leb;->b:J

    .line 18
    .line 19
    sget-object p0, Lra;->c:Lmv;

    .line 20
    .line 21
    invoke-interface {p2, p0, v0, v1}, Lyh0;->d(Lmv;J)Lyh0;

    .line 22
    .line 23
    .line 24
    sget-object p0, Lra;->d:Lmv;

    .line 25
    .line 26
    iget-object v0, p1, Leb;->c:Lya;

    .line 27
    .line 28
    invoke-interface {p2, p0, v0}, Lyh0;->a(Lmv;Ljava/lang/Object;)Lyh0;

    .line 29
    .line 30
    .line 31
    sget-object p0, Lra;->e:Lmv;

    .line 32
    .line 33
    iget-object v0, p1, Leb;->d:Ljava/lang/Integer;

    .line 34
    .line 35
    invoke-interface {p2, p0, v0}, Lyh0;->a(Lmv;Ljava/lang/Object;)Lyh0;

    .line 36
    .line 37
    .line 38
    sget-object p0, Lra;->f:Lmv;

    .line 39
    .line 40
    iget-object v0, p1, Leb;->e:Ljava/lang/String;

    .line 41
    .line 42
    invoke-interface {p2, p0, v0}, Lyh0;->a(Lmv;Ljava/lang/Object;)Lyh0;

    .line 43
    .line 44
    .line 45
    sget-object p0, Lra;->g:Lmv;

    .line 46
    .line 47
    iget-object p1, p1, Leb;->f:Ljava/util/ArrayList;

    .line 48
    .line 49
    invoke-interface {p2, p0, p1}, Lyh0;->a(Lmv;Ljava/lang/Object;)Lyh0;

    .line 50
    .line 51
    .line 52
    sget-object p0, Lra;->h:Lmv;

    .line 53
    .line 54
    sget-object p1, Lom0;->c:Lom0;

    .line 55
    .line 56
    invoke-interface {p2, p0, p1}, Lyh0;->a(Lmv;Ljava/lang/Object;)Lyh0;

    .line 57
    .line 58
    .line 59
    return-void
.end method
