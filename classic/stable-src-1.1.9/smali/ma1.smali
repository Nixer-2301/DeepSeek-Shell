.class public final Lma1;
.super Ljn1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field private static final zbb:Lma1;


# instance fields
.field private zbd:I

.field private zbe:Ljava/lang/String;

.field private zbf:Lum1;

.field private zbg:Lna1;

.field private zbh:Ljava/lang/String;

.field private zbi:Lum1;

.field private zbj:Lna1;

.field private zbk:Ljava/lang/String;

.field private zbl:Lum1;

.field private zbm:Lna1;

.field private zbn:Ljava/lang/String;

.field private zbo:Ljava/lang/String;

.field private zbp:Lna1;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lma1;

    .line 2
    .line 3
    invoke-direct {v0}, Lma1;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lma1;->zbb:Lma1;

    .line 7
    .line 8
    const-class v1, Lma1;

    .line 9
    .line 10
    invoke-static {v1, v0}, Ljn1;->d(Ljava/lang/Class;Ljn1;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljn1;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, ""

    .line 5
    .line 6
    iput-object v0, p0, Lma1;->zbe:Ljava/lang/String;

    .line 7
    .line 8
    sget-object v1, Lum1;->j:Ltm1;

    .line 9
    .line 10
    iput-object v1, p0, Lma1;->zbf:Lum1;

    .line 11
    .line 12
    iput-object v0, p0, Lma1;->zbh:Ljava/lang/String;

    .line 13
    .line 14
    iput-object v1, p0, Lma1;->zbi:Lum1;

    .line 15
    .line 16
    iput-object v0, p0, Lma1;->zbk:Ljava/lang/String;

    .line 17
    .line 18
    iput-object v1, p0, Lma1;->zbl:Lum1;

    .line 19
    .line 20
    iput-object v0, p0, Lma1;->zbn:Ljava/lang/String;

    .line 21
    .line 22
    iput-object v0, p0, Lma1;->zbo:Ljava/lang/String;

    .line 23
    .line 24
    return-void
.end method


# virtual methods
.method public final i(ILjn1;)Ljava/lang/Object;
    .locals 13

    .line 1
    add-int/lit8 p1, p1, -0x1

    .line 2
    .line 3
    if-eqz p1, :cond_4

    .line 4
    .line 5
    const/4 p0, 0x2

    .line 6
    if-eq p1, p0, :cond_3

    .line 7
    .line 8
    const/4 p0, 0x3

    .line 9
    if-eq p1, p0, :cond_2

    .line 10
    .line 11
    const/4 p0, 0x4

    .line 12
    if-eq p1, p0, :cond_1

    .line 13
    .line 14
    const/4 p0, 0x5

    .line 15
    if-eq p1, p0, :cond_0

    .line 16
    .line 17
    const/4 p0, 0x0

    .line 18
    return-object p0

    .line 19
    :cond_0
    sget-object p0, Lma1;->zbb:Lma1;

    .line 20
    .line 21
    return-object p0

    .line 22
    :cond_1
    new-instance p0, Lt91;

    .line 23
    .line 24
    sget-object p1, Lma1;->zbb:Lma1;

    .line 25
    .line 26
    invoke-direct {p0, p1}, Ldn1;-><init>(Ljn1;)V

    .line 27
    .line 28
    .line 29
    return-object p0

    .line 30
    :cond_2
    new-instance p0, Lma1;

    .line 31
    .line 32
    invoke-direct {p0}, Lma1;-><init>()V

    .line 33
    .line 34
    .line 35
    return-object p0

    .line 36
    :cond_3
    const-string v11, "zbm"

    .line 37
    .line 38
    const-string v12, "zbp"

    .line 39
    .line 40
    const-string v0, "zbd"

    .line 41
    .line 42
    const-string v1, "zbe"

    .line 43
    .line 44
    const-string v2, "zbf"

    .line 45
    .line 46
    const-string v3, "zbi"

    .line 47
    .line 48
    const-string v4, "zbh"

    .line 49
    .line 50
    const-string v5, "zbk"

    .line 51
    .line 52
    const-string v6, "zbl"

    .line 53
    .line 54
    const-string v7, "zbn"

    .line 55
    .line 56
    const-string v8, "zbo"

    .line 57
    .line 58
    const-string v9, "zbg"

    .line 59
    .line 60
    const-string v10, "zbj"

    .line 61
    .line 62
    filled-new-array/range {v0 .. v12}, [Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    move-result-object p0

    .line 66
    sget-object p1, Lma1;->zbb:Lma1;

    .line 67
    .line 68
    new-instance p2, Lgo1;

    .line 69
    .line 70
    const-string v0, "\u0001\u000c\u0000\u0001\u0001\u000c\u000c\u0000\u0000\u0000\u0001\u1008\u0000\u0002\u100a\u0001\u0003\u100a\u0004\u0004\u1008\u0003\u0005\u1008\u0006\u0006\u100a\u0007\u0007\u1008\t\u0008\u1008\n\t\u1009\u0002\n\u1009\u0005\u000b\u1009\u0008\u000c\u1009\u000b"

    .line 71
    .line 72
    invoke-direct {p2, p1, v0, p0}, Lgo1;-><init>(Llm1;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 73
    .line 74
    .line 75
    return-object p2

    .line 76
    :cond_4
    const/4 p0, 0x1

    .line 77
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 78
    .line 79
    .line 80
    move-result-object p0

    .line 81
    return-object p0
.end method
