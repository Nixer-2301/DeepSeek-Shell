.class public final Lxl1;
.super Ljn1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field private static final zbb:Lxl1;


# instance fields
.field private zbd:I

.field private zbe:I

.field private zbf:Lnn1;

.field private zbg:Lel1;

.field private zbh:Lel1;

.field private zbi:Ljava/lang/String;

.field private zbj:F

.field private zbk:Lpn1;

.field private zbl:Lel1;

.field private zbm:Lel1;

.field private zbn:Lnl1;

.field private zbo:Z

.field private zbp:Lzl1;

.field private zbq:B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lxl1;

    .line 2
    .line 3
    invoke-direct {v0}, Lxl1;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lxl1;->zbb:Lxl1;

    .line 7
    .line 8
    const-class v1, Lxl1;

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
    iput-byte v0, p0, Lxl1;->zbq:B

    .line 6
    .line 7
    sget-object v0, Lkn1;->l:Lkn1;

    .line 8
    .line 9
    iput-object v0, p0, Lxl1;->zbf:Lnn1;

    .line 10
    .line 11
    const-string v0, ""

    .line 12
    .line 13
    iput-object v0, p0, Lxl1;->zbi:Ljava/lang/String;

    .line 14
    .line 15
    sget-object v0, Lfo1;->l:Lfo1;

    .line 16
    .line 17
    iput-object v0, p0, Lxl1;->zbk:Lpn1;

    .line 18
    .line 19
    const/4 v0, 0x1

    .line 20
    iput-boolean v0, p0, Lxl1;->zbo:Z

    .line 21
    .line 22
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
    iput-byte v0, p0, Lxl1;->zbq:B

    .line 23
    .line 24
    const/4 p0, 0x0

    .line 25
    return-object p0

    .line 26
    :cond_1
    sget-object p0, Lxl1;->zbb:Lxl1;

    .line 27
    .line 28
    return-object p0

    .line 29
    :cond_2
    new-instance p0, Lrl1;

    .line 30
    .line 31
    sget-object v0, Lxl1;->zbb:Lxl1;

    .line 32
    .line 33
    invoke-direct {p0, v0}, Ldn1;-><init>(Ljn1;)V

    .line 34
    .line 35
    .line 36
    return-object p0

    .line 37
    :cond_3
    new-instance p0, Lxl1;

    .line 38
    .line 39
    invoke-direct {p0}, Lxl1;-><init>()V

    .line 40
    .line 41
    .line 42
    return-object p0

    .line 43
    :cond_4
    const-class v12, Lhl1;

    .line 44
    .line 45
    const-string v13, "zbf"

    .line 46
    .line 47
    const-string v0, "zbd"

    .line 48
    .line 49
    const-string v1, "zbe"

    .line 50
    .line 51
    const-string v2, "zbg"

    .line 52
    .line 53
    const-string v3, "zbh"

    .line 54
    .line 55
    const-string v4, "zbi"

    .line 56
    .line 57
    const-string v5, "zbj"

    .line 58
    .line 59
    const-string v6, "zbl"

    .line 60
    .line 61
    const-string v7, "zbm"

    .line 62
    .line 63
    const-string v8, "zbn"

    .line 64
    .line 65
    const-string v9, "zbo"

    .line 66
    .line 67
    const-string v10, "zbp"

    .line 68
    .line 69
    const-string v11, "zbk"

    .line 70
    .line 71
    filled-new-array/range {v0 .. v13}, [Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object p0

    .line 75
    sget-object v0, Lxl1;->zbb:Lxl1;

    .line 76
    .line 77
    new-instance v1, Lgo1;

    .line 78
    .line 79
    const-string v2, "\u0001\u000c\u0000\u0001\u0001\u000c\u000c\u0000\u0002\u0008\u0001\u1504\u0000\u0002\u1509\u0001\u0003\u1409\u0002\u0004\u1008\u0003\u0005\u1001\u0004\u0006\u1409\u0005\u0007\u1409\u0006\u0008\u1409\u0007\t\u1007\u0008\n\u1409\t\u000b\u041b\u000c\u0016"

    .line 80
    .line 81
    invoke-direct {v1, v0, v2, p0}, Lgo1;-><init>(Llm1;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 82
    .line 83
    .line 84
    return-object v1

    .line 85
    :cond_5
    iget-byte p0, p0, Lxl1;->zbq:B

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
