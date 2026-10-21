.class public Lcom/google/mlkit/vision/text/internal/TextRegistrar;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcom/google/firebase/components/ComponentRegistrar;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public final a()Ljava/util/List;
    .locals 6

    .line 1
    const-class p0, Lcq2;

    .line 2
    .line 3
    invoke-static {p0}, Lgi;->a(Ljava/lang/Class;)Lgz0;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    new-instance v1, Lcp;

    .line 8
    .line 9
    const/4 v2, 0x1

    .line 10
    const/4 v3, 0x0

    .line 11
    const-class v4, Lof0;

    .line 12
    .line 13
    invoke-direct {v1, v2, v3, v4}, Lcp;-><init>(IILjava/lang/Class;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0, v1}, Lgz0;->a(Lcp;)V

    .line 17
    .line 18
    .line 19
    new-instance v1, Llg0;

    .line 20
    .line 21
    const/16 v4, 0x15

    .line 22
    .line 23
    invoke-direct {v1, v4}, Llg0;-><init>(I)V

    .line 24
    .line 25
    .line 26
    iput-object v1, v0, Lgz0;->l:Ljava/lang/Object;

    .line 27
    .line 28
    invoke-virtual {v0}, Lgz0;->c()Lgi;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    const-class v1, Luo2;

    .line 33
    .line 34
    invoke-static {v1}, Lgi;->a(Ljava/lang/Class;)Lgz0;

    .line 35
    .line 36
    .line 37
    move-result-object v1

    .line 38
    new-instance v5, Lcp;

    .line 39
    .line 40
    invoke-direct {v5, v2, v3, p0}, Lcp;-><init>(IILjava/lang/Class;)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {v1, v5}, Lgz0;->a(Lcp;)V

    .line 44
    .line 45
    .line 46
    new-instance p0, Lcp;

    .line 47
    .line 48
    const-class v5, Lpt;

    .line 49
    .line 50
    invoke-direct {p0, v2, v3, v5}, Lcp;-><init>(IILjava/lang/Class;)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {v1, p0}, Lgz0;->a(Lcp;)V

    .line 54
    .line 55
    .line 56
    new-instance p0, Ltm2;

    .line 57
    .line 58
    invoke-direct {p0, v4}, Ltm2;-><init>(I)V

    .line 59
    .line 60
    .line 61
    iput-object p0, v1, Lgz0;->l:Ljava/lang/Object;

    .line 62
    .line 63
    invoke-virtual {v1}, Lgz0;->c()Lgi;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    filled-new-array {v0, p0}, [Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    :goto_0
    const/4 v0, 0x2

    .line 72
    if-ge v3, v0, :cond_1

    .line 73
    .line 74
    sget-object v0, Lhw1;->n:Ldw1;

    .line 75
    .line 76
    aget-object v0, p0, v3

    .line 77
    .line 78
    if-eqz v0, :cond_0

    .line 79
    .line 80
    add-int/lit8 v3, v3, 0x1

    .line 81
    .line 82
    goto :goto_0

    .line 83
    :cond_0
    const-string p0, "at index "

    .line 84
    .line 85
    invoke-static {v3, p0}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object p0

    .line 89
    invoke-static {p0}, Ls31;->f(Ljava/lang/String;)V

    .line 90
    .line 91
    .line 92
    const/4 p0, 0x0

    .line 93
    return-object p0

    .line 94
    :cond_1
    invoke-static {v0, p0}, Lhw1;->m(I[Ljava/lang/Object;)Lqx1;

    .line 95
    .line 96
    .line 97
    move-result-object p0

    .line 98
    return-object p0
.end method
