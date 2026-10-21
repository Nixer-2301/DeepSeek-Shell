.class public final Ljm1;
.super Ljn1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field private static final zbb:Ljm1;


# instance fields
.field private zbd:I

.field private zbe:F

.field private zbf:F

.field private zbg:F

.field private zbh:Ljava/lang/String;

.field private zbi:I

.field private zbj:F

.field private zbk:F

.field private zbl:Z

.field private zbm:F

.field private zbn:F

.field private zbo:B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Ljm1;

    .line 2
    .line 3
    invoke-direct {v0}, Ljm1;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Ljm1;->zbb:Ljm1;

    .line 7
    .line 8
    const-class v1, Ljm1;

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
    iput-byte v0, p0, Ljm1;->zbo:B

    .line 6
    .line 7
    const-string v0, ""

    .line 8
    .line 9
    iput-object v0, p0, Ljm1;->zbh:Ljava/lang/String;

    .line 10
    .line 11
    const/4 v0, -0x1

    .line 12
    iput v0, p0, Ljm1;->zbi:I

    .line 13
    .line 14
    const/high16 v0, -0x40800000    # -1.0f

    .line 15
    .line 16
    iput v0, p0, Ljm1;->zbj:F

    .line 17
    .line 18
    iput v0, p0, Ljm1;->zbk:F

    .line 19
    .line 20
    return-void
.end method


# virtual methods
.method public final i(ILjn1;)Ljava/lang/Object;
    .locals 11

    .line 1
    add-int/lit8 p1, p1, -0x1

    .line 2
    .line 3
    if-eqz p1, :cond_5

    .line 4
    .line 5
    const/4 v0, 0x2

    .line 6
    if-eq p1, v0, :cond_4

    .line 7
    .line 8
    const/4 v0, 0x3

    .line 9
    if-eq p1, v0, :cond_3

    .line 10
    .line 11
    const/4 v0, 0x4

    .line 12
    if-eq p1, v0, :cond_2

    .line 13
    .line 14
    const/4 v0, 0x5

    .line 15
    if-eq p1, v0, :cond_1

    .line 16
    .line 17
    if-nez p2, :cond_0

    .line 18
    .line 19
    const/4 p1, 0x0

    .line 20
    goto :goto_0

    .line 21
    :cond_0
    const/4 p1, 0x1

    .line 22
    :goto_0
    iput-byte p1, p0, Ljm1;->zbo:B

    .line 23
    .line 24
    const/4 p0, 0x0

    .line 25
    return-object p0

    .line 26
    :cond_1
    sget-object p0, Ljm1;->zbb:Ljm1;

    .line 27
    .line 28
    return-object p0

    .line 29
    :cond_2
    new-instance p0, Lrl1;

    .line 30
    .line 31
    sget-object p1, Ljm1;->zbb:Ljm1;

    .line 32
    .line 33
    invoke-direct {p0, p1}, Ldn1;-><init>(Ljn1;)V

    .line 34
    .line 35
    .line 36
    return-object p0

    .line 37
    :cond_3
    new-instance p0, Ljm1;

    .line 38
    .line 39
    invoke-direct {p0}, Ljm1;-><init>()V

    .line 40
    .line 41
    .line 42
    return-object p0

    .line 43
    :cond_4
    const-string v9, "zbm"

    .line 44
    .line 45
    const-string v10, "zbn"

    .line 46
    .line 47
    const-string v0, "zbd"

    .line 48
    .line 49
    const-string v1, "zbe"

    .line 50
    .line 51
    const-string v2, "zbf"

    .line 52
    .line 53
    const-string v3, "zbg"

    .line 54
    .line 55
    const-string v4, "zbh"

    .line 56
    .line 57
    const-string v5, "zbi"

    .line 58
    .line 59
    const-string v6, "zbj"

    .line 60
    .line 61
    const-string v7, "zbk"

    .line 62
    .line 63
    const-string v8, "zbl"

    .line 64
    .line 65
    filled-new-array/range {v0 .. v10}, [Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object p0

    .line 69
    sget-object p1, Ljm1;->zbb:Ljm1;

    .line 70
    .line 71
    new-instance p2, Lgo1;

    .line 72
    .line 73
    const-string v0, "\u0001\n\u0000\u0001\u0001\u000b\n\u0000\u0000\u0001\u0001\u1501\u0000\u0002\u1001\u0001\u0003\u1001\u0002\u0004\u1008\u0003\u0005\u1004\u0004\u0007\u1001\u0005\u0008\u1001\u0006\t\u1007\u0007\n\u1001\u0008\u000b\u1001\t"

    .line 74
    .line 75
    invoke-direct {p2, p1, v0, p0}, Lgo1;-><init>(Llm1;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 76
    .line 77
    .line 78
    return-object p2

    .line 79
    :cond_5
    iget-byte p0, p0, Ljm1;->zbo:B

    .line 80
    .line 81
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 82
    .line 83
    .line 84
    move-result-object p0

    .line 85
    return-object p0
.end method
