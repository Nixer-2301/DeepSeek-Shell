.class public final Lpb1;
.super Ljn1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field private static final zbb:Lpb1;


# instance fields
.field private zbd:I

.field private zbe:Lpn1;

.field private zbf:Lpn1;

.field private zbg:Lpn1;

.field private zbh:J

.field private zbi:Ljava/lang/String;

.field private zbj:Lpn1;

.field private zbk:Ljava/lang/String;

.field private zbl:Llb1;

.field private zbm:Lfb1;

.field private zbn:Lon1;

.field private zbo:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lpb1;

    .line 2
    .line 3
    invoke-direct {v0}, Lpb1;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lpb1;->zbb:Lpb1;

    .line 7
    .line 8
    const-class v1, Lpb1;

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
    sget-object v0, Lfo1;->l:Lfo1;

    .line 5
    .line 6
    iput-object v0, p0, Lpb1;->zbe:Lpn1;

    .line 7
    .line 8
    iput-object v0, p0, Lpb1;->zbf:Lpn1;

    .line 9
    .line 10
    iput-object v0, p0, Lpb1;->zbg:Lpn1;

    .line 11
    .line 12
    const-string v1, ""

    .line 13
    .line 14
    iput-object v1, p0, Lpb1;->zbi:Ljava/lang/String;

    .line 15
    .line 16
    iput-object v0, p0, Lpb1;->zbj:Lpn1;

    .line 17
    .line 18
    iput-object v1, p0, Lpb1;->zbk:Ljava/lang/String;

    .line 19
    .line 20
    sget-object v0, Lvn1;->l:Lvn1;

    .line 21
    .line 22
    iput-object v0, p0, Lpb1;->zbn:Lon1;

    .line 23
    .line 24
    return-void
.end method


# virtual methods
.method public final i(ILjn1;)Ljava/lang/Object;
    .locals 16

    .line 1
    add-int/lit8 v0, p1, -0x1

    .line 2
    .line 3
    if-eqz v0, :cond_4

    .line 4
    .line 5
    const/4 v1, 0x2

    .line 6
    if-eq v0, v1, :cond_3

    .line 7
    .line 8
    const/4 v1, 0x3

    .line 9
    if-eq v0, v1, :cond_2

    .line 10
    .line 11
    const/4 v1, 0x4

    .line 12
    if-eq v0, v1, :cond_1

    .line 13
    .line 14
    const/4 v1, 0x5

    .line 15
    if-eq v0, v1, :cond_0

    .line 16
    .line 17
    const/4 v0, 0x0

    .line 18
    return-object v0

    .line 19
    :cond_0
    sget-object v0, Lpb1;->zbb:Lpb1;

    .line 20
    .line 21
    return-object v0

    .line 22
    :cond_1
    new-instance v0, Lab1;

    .line 23
    .line 24
    sget-object v1, Lpb1;->zbb:Lpb1;

    .line 25
    .line 26
    invoke-direct {v0, v1}, Ldn1;-><init>(Ljn1;)V

    .line 27
    .line 28
    .line 29
    return-object v0

    .line 30
    :cond_2
    new-instance v0, Lpb1;

    .line 31
    .line 32
    invoke-direct {v0}, Lpb1;-><init>()V

    .line 33
    .line 34
    .line 35
    return-object v0

    .line 36
    :cond_3
    const-class v14, Lkb1;

    .line 37
    .line 38
    const-string v15, "zbl"

    .line 39
    .line 40
    const-string v1, "zbd"

    .line 41
    .line 42
    const-string v2, "zbe"

    .line 43
    .line 44
    const-class v3, Lmb1;

    .line 45
    .line 46
    const-string v4, "zbf"

    .line 47
    .line 48
    const-class v5, Lnb1;

    .line 49
    .line 50
    const-string v6, "zbh"

    .line 51
    .line 52
    const-string v7, "zbi"

    .line 53
    .line 54
    const-string v8, "zbj"

    .line 55
    .line 56
    const-string v9, "zbk"

    .line 57
    .line 58
    const-string v10, "zbm"

    .line 59
    .line 60
    const-string v11, "zbn"

    .line 61
    .line 62
    const-string v12, "zbo"

    .line 63
    .line 64
    const-string v13, "zbg"

    .line 65
    .line 66
    filled-new-array/range {v1 .. v15}, [Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    sget-object v1, Lpb1;->zbb:Lpb1;

    .line 71
    .line 72
    new-instance v2, Lgo1;

    .line 73
    .line 74
    const-string v3, "\u0000\u000b\u0000\u0001\u0001\u000b\u000b\u0000\u0005\u0000\u0001\u001b\u0002\u001b\u0003\u0002\u0004\u0208\u0005\u021a\u0006\u0208\u0007\u1009\u0001\u0008%\t\u0004\n\u001b\u000b\u1009\u0000"

    .line 75
    .line 76
    invoke-direct {v2, v1, v3, v0}, Lgo1;-><init>(Llm1;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 77
    .line 78
    .line 79
    return-object v2

    .line 80
    :cond_4
    const/4 v0, 0x1

    .line 81
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 82
    .line 83
    .line 84
    move-result-object v0

    .line 85
    return-object v0
.end method
