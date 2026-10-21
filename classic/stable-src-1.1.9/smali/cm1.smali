.class public final Lcm1;
.super Ljn1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field private static final zbb:Lcm1;


# instance fields
.field private zbd:I

.field private zbe:Lum1;

.field private zbf:I

.field private zbg:I

.field private zbh:Ljava/lang/String;

.field private zbi:Lpn1;

.field private zbj:Ldm1;

.field private zbk:Lpn1;

.field private zbl:Lsl1;

.field private zbm:Lql1;

.field private zbn:Lpn1;

.field private zbo:B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lcm1;

    .line 2
    .line 3
    invoke-direct {v0}, Lcm1;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcm1;->zbb:Lcm1;

    .line 7
    .line 8
    const-class v1, Lcm1;

    .line 9
    .line 10
    invoke-static {v1, v0}, Ljn1;->d(Ljava/lang/Class;Ljn1;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljn1;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x2

    .line 5
    iput-byte v0, p0, Lcm1;->zbo:B

    .line 6
    .line 7
    sget-object v0, Lum1;->j:Ltm1;

    .line 8
    .line 9
    iput-object v0, p0, Lcm1;->zbe:Lum1;

    .line 10
    .line 11
    const-string v0, ""

    .line 12
    .line 13
    iput-object v0, p0, Lcm1;->zbh:Ljava/lang/String;

    .line 14
    .line 15
    sget-object v0, Lfo1;->l:Lfo1;

    .line 16
    .line 17
    iput-object v0, p0, Lcm1;->zbi:Lpn1;

    .line 18
    .line 19
    iput-object v0, p0, Lcm1;->zbk:Lpn1;

    .line 20
    .line 21
    iput-object v0, p0, Lcm1;->zbn:Lpn1;

    .line 22
    .line 23
    return-void
.end method


# virtual methods
.method public final i(ILjn1;)Ljava/lang/Object;
    .locals 14

    .line 1
    add-int/lit8 v0, p1, -0x1

    .line 2
    .line 3
    if-eqz v0, :cond_5

    .line 4
    .line 5
    const/4 v1, 0x2

    .line 6
    if-eq v0, v1, :cond_4

    .line 7
    .line 8
    const/4 v1, 0x3

    .line 9
    if-eq v0, v1, :cond_3

    .line 10
    .line 11
    const/4 v1, 0x4

    .line 12
    if-eq v0, v1, :cond_2

    .line 13
    .line 14
    const/4 v1, 0x5

    .line 15
    if-eq v0, v1, :cond_1

    .line 16
    .line 17
    if-nez p2, :cond_0

    .line 18
    .line 19
    const/4 v0, 0x0

    .line 20
    goto :goto_0

    .line 21
    :cond_0
    const/4 v0, 0x1

    .line 22
    :goto_0
    iput-byte v0, p0, Lcm1;->zbo:B

    .line 23
    .line 24
    const/4 p0, 0x0

    .line 25
    return-object p0

    .line 26
    :cond_1
    sget-object p0, Lcm1;->zbb:Lcm1;

    .line 27
    .line 28
    return-object p0

    .line 29
    :cond_2
    new-instance p0, Lrl1;

    .line 30
    .line 31
    sget-object v0, Lcm1;->zbb:Lcm1;

    .line 32
    .line 33
    invoke-direct {p0, v0}, Ldn1;-><init>(Ljn1;)V

    .line 34
    .line 35
    .line 36
    return-object p0

    .line 37
    :cond_3
    new-instance p0, Lcm1;

    .line 38
    .line 39
    invoke-direct {p0}, Lcm1;-><init>()V

    .line 40
    .line 41
    .line 42
    return-object p0

    .line 43
    :cond_4
    const-string v12, "zbf"

    .line 44
    .line 45
    const-string v13, "zbg"

    .line 46
    .line 47
    const-string v0, "zbd"

    .line 48
    .line 49
    const-string v1, "zbe"

    .line 50
    .line 51
    const-string v2, "zbh"

    .line 52
    .line 53
    const-string v3, "zbi"

    .line 54
    .line 55
    const-class v4, Lpl1;

    .line 56
    .line 57
    const-string v5, "zbj"

    .line 58
    .line 59
    const-string v6, "zbk"

    .line 60
    .line 61
    const-class v7, Lbm1;

    .line 62
    .line 63
    const-string v8, "zbl"

    .line 64
    .line 65
    const-string v9, "zbm"

    .line 66
    .line 67
    const-string v10, "zbn"

    .line 68
    .line 69
    const-class v11, Lam1;

    .line 70
    .line 71
    filled-new-array/range {v0 .. v13}, [Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object p0

    .line 75
    sget-object v0, Lcm1;->zbb:Lcm1;

    .line 76
    .line 77
    new-instance v1, Lgo1;

    .line 78
    .line 79
    const-string v2, "\u0001\n\u0000\u0001\u0001\n\n\u0000\u0003\u0004\u0001\u150a\u0000\u0002\u1008\u0003\u0003\u041b\u0004\u1009\u0004\u0005\u041b\u0006\u1009\u0005\u0007\u1009\u0006\u0008\u041b\t\u1004\u0001\n\u1004\u0002"

    .line 80
    .line 81
    invoke-direct {v1, v0, v2, p0}, Lgo1;-><init>(Llm1;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 82
    .line 83
    .line 84
    return-object v1

    .line 85
    :cond_5
    iget-byte p0, p0, Lcm1;->zbo:B

    .line 86
    .line 87
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 88
    .line 89
    .line 90
    move-result-object p0

    .line 91
    return-object p0
.end method
