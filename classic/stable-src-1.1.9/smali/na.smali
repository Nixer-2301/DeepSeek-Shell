.class public final Lna;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lxh0;


# static fields
.field public static final a:Lna;

.field public static final b:Lmv;

.field public static final c:Lmv;

.field public static final d:Lmv;

.field public static final e:Lmv;

.field public static final f:Lmv;

.field public static final g:Lmv;

.field public static final h:Lmv;

.field public static final i:Lmv;

.field public static final j:Lmv;

.field public static final k:Lmv;

.field public static final l:Lmv;

.field public static final m:Lmv;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lna;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lna;->a:Lna;

    .line 7
    .line 8
    const-string v0, "sdkVersion"

    .line 9
    .line 10
    invoke-static {v0}, Lmv;->b(Ljava/lang/String;)Lmv;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    sput-object v0, Lna;->b:Lmv;

    .line 15
    .line 16
    const-string v0, "model"

    .line 17
    .line 18
    invoke-static {v0}, Lmv;->b(Ljava/lang/String;)Lmv;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    sput-object v0, Lna;->c:Lmv;

    .line 23
    .line 24
    const-string v0, "hardware"

    .line 25
    .line 26
    invoke-static {v0}, Lmv;->b(Ljava/lang/String;)Lmv;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    sput-object v0, Lna;->d:Lmv;

    .line 31
    .line 32
    const-string v0, "device"

    .line 33
    .line 34
    invoke-static {v0}, Lmv;->b(Ljava/lang/String;)Lmv;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    sput-object v0, Lna;->e:Lmv;

    .line 39
    .line 40
    const-string v0, "product"

    .line 41
    .line 42
    invoke-static {v0}, Lmv;->b(Ljava/lang/String;)Lmv;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    sput-object v0, Lna;->f:Lmv;

    .line 47
    .line 48
    const-string v0, "osBuild"

    .line 49
    .line 50
    invoke-static {v0}, Lmv;->b(Ljava/lang/String;)Lmv;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    sput-object v0, Lna;->g:Lmv;

    .line 55
    .line 56
    const-string v0, "manufacturer"

    .line 57
    .line 58
    invoke-static {v0}, Lmv;->b(Ljava/lang/String;)Lmv;

    .line 59
    .line 60
    .line 61
    move-result-object v0

    .line 62
    sput-object v0, Lna;->h:Lmv;

    .line 63
    .line 64
    const-string v0, "fingerprint"

    .line 65
    .line 66
    invoke-static {v0}, Lmv;->b(Ljava/lang/String;)Lmv;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    sput-object v0, Lna;->i:Lmv;

    .line 71
    .line 72
    const-string v0, "locale"

    .line 73
    .line 74
    invoke-static {v0}, Lmv;->b(Ljava/lang/String;)Lmv;

    .line 75
    .line 76
    .line 77
    move-result-object v0

    .line 78
    sput-object v0, Lna;->j:Lmv;

    .line 79
    .line 80
    const-string v0, "country"

    .line 81
    .line 82
    invoke-static {v0}, Lmv;->b(Ljava/lang/String;)Lmv;

    .line 83
    .line 84
    .line 85
    move-result-object v0

    .line 86
    sput-object v0, Lna;->k:Lmv;

    .line 87
    .line 88
    const-string v0, "mccMnc"

    .line 89
    .line 90
    invoke-static {v0}, Lmv;->b(Ljava/lang/String;)Lmv;

    .line 91
    .line 92
    .line 93
    move-result-object v0

    .line 94
    sput-object v0, Lna;->l:Lmv;

    .line 95
    .line 96
    const-string v0, "applicationBuild"

    .line 97
    .line 98
    invoke-static {v0}, Lmv;->b(Ljava/lang/String;)Lmv;

    .line 99
    .line 100
    .line 101
    move-result-object v0

    .line 102
    sput-object v0, Lna;->m:Lmv;

    .line 103
    .line 104
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    .line 1
    check-cast p1, Lb4;

    .line 2
    .line 3
    check-cast p2, Lyh0;

    .line 4
    .line 5
    move-object p0, p1

    .line 6
    check-cast p0, Lva;

    .line 7
    .line 8
    iget-object p0, p0, Lva;->a:Ljava/lang/Integer;

    .line 9
    .line 10
    sget-object v0, Lna;->b:Lmv;

    .line 11
    .line 12
    invoke-interface {p2, v0, p0}, Lyh0;->a(Lmv;Ljava/lang/Object;)Lyh0;

    .line 13
    .line 14
    .line 15
    check-cast p1, Lva;

    .line 16
    .line 17
    iget-object p0, p1, Lva;->b:Ljava/lang/String;

    .line 18
    .line 19
    sget-object v0, Lna;->c:Lmv;

    .line 20
    .line 21
    invoke-interface {p2, v0, p0}, Lyh0;->a(Lmv;Ljava/lang/Object;)Lyh0;

    .line 22
    .line 23
    .line 24
    sget-object p0, Lna;->d:Lmv;

    .line 25
    .line 26
    iget-object v0, p1, Lva;->c:Ljava/lang/String;

    .line 27
    .line 28
    invoke-interface {p2, p0, v0}, Lyh0;->a(Lmv;Ljava/lang/Object;)Lyh0;

    .line 29
    .line 30
    .line 31
    sget-object p0, Lna;->e:Lmv;

    .line 32
    .line 33
    iget-object v0, p1, Lva;->d:Ljava/lang/String;

    .line 34
    .line 35
    invoke-interface {p2, p0, v0}, Lyh0;->a(Lmv;Ljava/lang/Object;)Lyh0;

    .line 36
    .line 37
    .line 38
    sget-object p0, Lna;->f:Lmv;

    .line 39
    .line 40
    iget-object v0, p1, Lva;->e:Ljava/lang/String;

    .line 41
    .line 42
    invoke-interface {p2, p0, v0}, Lyh0;->a(Lmv;Ljava/lang/Object;)Lyh0;

    .line 43
    .line 44
    .line 45
    sget-object p0, Lna;->g:Lmv;

    .line 46
    .line 47
    iget-object v0, p1, Lva;->f:Ljava/lang/String;

    .line 48
    .line 49
    invoke-interface {p2, p0, v0}, Lyh0;->a(Lmv;Ljava/lang/Object;)Lyh0;

    .line 50
    .line 51
    .line 52
    sget-object p0, Lna;->h:Lmv;

    .line 53
    .line 54
    iget-object v0, p1, Lva;->g:Ljava/lang/String;

    .line 55
    .line 56
    invoke-interface {p2, p0, v0}, Lyh0;->a(Lmv;Ljava/lang/Object;)Lyh0;

    .line 57
    .line 58
    .line 59
    sget-object p0, Lna;->i:Lmv;

    .line 60
    .line 61
    iget-object v0, p1, Lva;->h:Ljava/lang/String;

    .line 62
    .line 63
    invoke-interface {p2, p0, v0}, Lyh0;->a(Lmv;Ljava/lang/Object;)Lyh0;

    .line 64
    .line 65
    .line 66
    sget-object p0, Lna;->j:Lmv;

    .line 67
    .line 68
    iget-object v0, p1, Lva;->i:Ljava/lang/String;

    .line 69
    .line 70
    invoke-interface {p2, p0, v0}, Lyh0;->a(Lmv;Ljava/lang/Object;)Lyh0;

    .line 71
    .line 72
    .line 73
    sget-object p0, Lna;->k:Lmv;

    .line 74
    .line 75
    iget-object v0, p1, Lva;->j:Ljava/lang/String;

    .line 76
    .line 77
    invoke-interface {p2, p0, v0}, Lyh0;->a(Lmv;Ljava/lang/Object;)Lyh0;

    .line 78
    .line 79
    .line 80
    sget-object p0, Lna;->l:Lmv;

    .line 81
    .line 82
    iget-object v0, p1, Lva;->k:Ljava/lang/String;

    .line 83
    .line 84
    invoke-interface {p2, p0, v0}, Lyh0;->a(Lmv;Ljava/lang/Object;)Lyh0;

    .line 85
    .line 86
    .line 87
    sget-object p0, Lna;->m:Lmv;

    .line 88
    .line 89
    iget-object p1, p1, Lva;->l:Ljava/lang/String;

    .line 90
    .line 91
    invoke-interface {p2, p0, p1}, Lyh0;->a(Lmv;Ljava/lang/Object;)Lyh0;

    .line 92
    .line 93
    .line 94
    return-void
.end method
