.class public final Lbr1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Las1;


# instance fields
.field public final a:Lcr1;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    sget-object v0, Ltq1;->b:Ltq1;

    .line 2
    .line 3
    sget v0, Lt23;->a:I

    .line 4
    .line 5
    return-void
.end method

.method public constructor <init>(Lcr1;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lbr1;->a:Lcr1;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final a(Ljava/io/InputStream;Ltq1;)Lcr1;
    .locals 2

    .line 1
    invoke-static {p1}, Lpq1;->h(Ljava/io/InputStream;)Lpq1;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    sget v0, Lcr1;->zzd:I

    .line 6
    .line 7
    iget-object p0, p0, Lbr1;->a:Lcr1;

    .line 8
    .line 9
    invoke-virtual {p0}, Lcr1;->c()Lcr1;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    :try_start_0
    sget-object v0, Lbs1;->c:Lbs1;

    .line 14
    .line 15
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    invoke-virtual {v0, v1}, Lbs1;->a(Ljava/lang/Class;)Les1;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    iget-object v1, p1, Lpq1;->c:Lrg;

    .line 24
    .line 25
    if-eqz v1, :cond_0

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    new-instance v1, Lrg;

    .line 29
    .line 30
    invoke-direct {v1, p1}, Lrg;-><init>(Lpq1;)V

    .line 31
    .line 32
    .line 33
    :goto_0
    invoke-interface {v0, p0, v1, p2}, Les1;->b(Ljava/lang/Object;Lrg;Ltq1;)V

    .line 34
    .line 35
    .line 36
    invoke-interface {v0, p0}, Les1;->i(Ljava/lang/Object;)V
    :try_end_0
    .catch Llr1; {:try_start_0 .. :try_end_0} :catch_3
    .catch Lis1; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 37
    .line 38
    .line 39
    const/4 p2, 0x0

    .line 40
    invoke-virtual {p1, p2}, Lpq1;->m(I)V

    .line 41
    .line 42
    .line 43
    const/4 p1, 0x1

    .line 44
    invoke-static {p0, p1}, Lcr1;->o(Lcr1;Z)Z

    .line 45
    .line 46
    .line 47
    move-result p1

    .line 48
    if-eqz p1, :cond_1

    .line 49
    .line 50
    return-object p0

    .line 51
    :cond_1
    new-instance p0, Lis1;

    .line 52
    .line 53
    invoke-direct {p0}, Lis1;-><init>()V

    .line 54
    .line 55
    .line 56
    invoke-virtual {p0}, Lis1;->a()Llr1;

    .line 57
    .line 58
    .line 59
    move-result-object p0

    .line 60
    throw p0

    .line 61
    :catch_0
    move-exception p0

    .line 62
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 63
    .line 64
    .line 65
    move-result-object p1

    .line 66
    instance-of p1, p1, Llr1;

    .line 67
    .line 68
    if-eqz p1, :cond_2

    .line 69
    .line 70
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 71
    .line 72
    .line 73
    move-result-object p0

    .line 74
    check-cast p0, Llr1;

    .line 75
    .line 76
    throw p0

    .line 77
    :cond_2
    throw p0

    .line 78
    :catch_1
    move-exception p0

    .line 79
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 80
    .line 81
    .line 82
    move-result-object p1

    .line 83
    instance-of p1, p1, Llr1;

    .line 84
    .line 85
    if-eqz p1, :cond_3

    .line 86
    .line 87
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 88
    .line 89
    .line 90
    move-result-object p0

    .line 91
    check-cast p0, Llr1;

    .line 92
    .line 93
    throw p0

    .line 94
    :cond_3
    new-instance p1, Llr1;

    .line 95
    .line 96
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object p2

    .line 100
    invoke-direct {p1, p2, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 101
    .line 102
    .line 103
    throw p1

    .line 104
    :catch_2
    move-exception p0

    .line 105
    invoke-virtual {p0}, Lis1;->a()Llr1;

    .line 106
    .line 107
    .line 108
    move-result-object p0

    .line 109
    throw p0

    .line 110
    :catch_3
    move-exception p0

    .line 111
    iget-boolean p1, p0, Llr1;->c:Z

    .line 112
    .line 113
    if-eqz p1, :cond_4

    .line 114
    .line 115
    new-instance p1, Llr1;

    .line 116
    .line 117
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object p2

    .line 121
    invoke-direct {p1, p2, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 122
    .line 123
    .line 124
    throw p1

    .line 125
    :cond_4
    throw p0
.end method
