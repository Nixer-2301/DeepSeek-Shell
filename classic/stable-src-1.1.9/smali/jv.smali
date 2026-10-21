.class public final Ljv;
.super Lb00;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final k:Lm5;

.field public static final l:Lm5;

.field public static final m:Lm5;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 4

    .line 1
    new-instance v0, Lbh;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Lm5;

    .line 7
    .line 8
    new-instance v2, Lm61;

    .line 9
    .line 10
    const/4 v3, 0x5

    .line 11
    invoke-direct {v2, v3}, Lm61;-><init>(I)V

    .line 12
    .line 13
    .line 14
    const-string v3, "Fido.FIDO2_PRIVILEGED_API"

    .line 15
    .line 16
    invoke-direct {v1, v3, v2, v0}, Lm5;-><init>(Ljava/lang/String;Lm61;Lbh;)V

    .line 17
    .line 18
    .line 19
    sput-object v1, Ljv;->k:Lm5;

    .line 20
    .line 21
    new-instance v0, Lbh;

    .line 22
    .line 23
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 24
    .line 25
    .line 26
    new-instance v1, Lm61;

    .line 27
    .line 28
    const/4 v2, 0x3

    .line 29
    invoke-direct {v1, v2}, Lm61;-><init>(I)V

    .line 30
    .line 31
    .line 32
    new-instance v2, Lm5;

    .line 33
    .line 34
    const-string v3, "ClientTelemetry.API"

    .line 35
    .line 36
    invoke-direct {v2, v3, v1, v0}, Lm5;-><init>(Ljava/lang/String;Lm61;Lbh;)V

    .line 37
    .line 38
    .line 39
    sput-object v2, Ljv;->l:Lm5;

    .line 40
    .line 41
    new-instance v0, Lbh;

    .line 42
    .line 43
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 44
    .line 45
    .line 46
    new-instance v1, Lm61;

    .line 47
    .line 48
    const/4 v2, 0x2

    .line 49
    invoke-direct {v1, v2}, Lm61;-><init>(I)V

    .line 50
    .line 51
    .line 52
    new-instance v2, Lm5;

    .line 53
    .line 54
    const-string v3, "ModuleInstall.API"

    .line 55
    .line 56
    invoke-direct {v2, v3, v1, v0}, Lm5;-><init>(Ljava/lang/String;Lm61;Lbh;)V

    .line 57
    .line 58
    .line 59
    sput-object v2, Ljv;->m:Lm5;

    .line 60
    .line 61
    return-void
.end method


# virtual methods
.method public c(Lbx0;)Lwz2;
    .locals 3

    .line 1
    invoke-static {}, Lbc;->b()Lbc;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    sget-object v1, Ljv1;->a:Lhv;

    .line 6
    .line 7
    filled-new-array {v1}, [Lhv;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    iput-object v1, v0, Lbc;->e:Ljava/lang/Object;

    .line 12
    .line 13
    const/4 v1, 0x0

    .line 14
    iput-boolean v1, v0, Lbc;->b:Z

    .line 15
    .line 16
    new-instance v1, Ly71;

    .line 17
    .line 18
    const/16 v2, 0x18

    .line 19
    .line 20
    invoke-direct {v1, p1, v2}, Ly71;-><init>(Ljava/lang/Object;I)V

    .line 21
    .line 22
    .line 23
    iput-object v1, v0, Lbc;->d:Ljava/lang/Object;

    .line 24
    .line 25
    invoke-virtual {v0}, Lbc;->a()Lbc;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    const/4 v0, 0x2

    .line 30
    invoke-virtual {p0, v0, p1}, Lb00;->b(ILbc;)Lwz2;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    return-object p0
.end method
