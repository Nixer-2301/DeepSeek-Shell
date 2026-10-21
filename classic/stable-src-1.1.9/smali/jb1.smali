.class public final Ljb1;
.super Ljn1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field private static final zbb:Ljb1;


# instance fields
.field private zbd:I

.field private zbe:I

.field private zbf:Ljava/lang/Object;

.field private zbg:Lfb1;

.field private zbh:Ljava/lang/String;

.field private zbi:Ljava/lang/String;

.field private zbj:Ljava/lang/String;

.field private zbk:Lpn1;

.field private zbl:Lpn1;

.field private zbm:Lxn1;

.field private zbn:Lpn1;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Ljb1;

    .line 2
    .line 3
    invoke-direct {v0}, Ljb1;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Ljb1;->zbb:Ljb1;

    .line 7
    .line 8
    const-class v1, Ljb1;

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
    const/4 v0, 0x0

    .line 5
    iput v0, p0, Ljb1;->zbe:I

    .line 6
    .line 7
    sget-object v0, Lxn1;->j:Lxn1;

    .line 8
    .line 9
    iput-object v0, p0, Ljb1;->zbm:Lxn1;

    .line 10
    .line 11
    const-string v0, ""

    .line 12
    .line 13
    iput-object v0, p0, Ljb1;->zbh:Ljava/lang/String;

    .line 14
    .line 15
    iput-object v0, p0, Ljb1;->zbi:Ljava/lang/String;

    .line 16
    .line 17
    iput-object v0, p0, Ljb1;->zbj:Ljava/lang/String;

    .line 18
    .line 19
    sget-object v0, Lfo1;->l:Lfo1;

    .line 20
    .line 21
    iput-object v0, p0, Ljb1;->zbk:Lpn1;

    .line 22
    .line 23
    iput-object v0, p0, Ljb1;->zbl:Lpn1;

    .line 24
    .line 25
    iput-object v0, p0, Ljb1;->zbn:Lpn1;

    .line 26
    .line 27
    return-void
.end method


# virtual methods
.method public final i(ILjn1;)Ljava/lang/Object;
    .locals 17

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
    sget-object v0, Ljb1;->zbb:Ljb1;

    .line 20
    .line 21
    return-object v0

    .line 22
    :cond_1
    new-instance v0, Lab1;

    .line 23
    .line 24
    sget-object v1, Ljb1;->zbb:Ljb1;

    .line 25
    .line 26
    invoke-direct {v0, v1}, Ldn1;-><init>(Ljn1;)V

    .line 27
    .line 28
    .line 29
    return-object v0

    .line 30
    :cond_2
    new-instance v0, Ljb1;

    .line 31
    .line 32
    invoke-direct {v0}, Ljb1;-><init>()V

    .line 33
    .line 34
    .line 35
    return-object v0

    .line 36
    :cond_3
    sget-object v12, Lgb1;->a:Lwn1;

    .line 37
    .line 38
    const-string v15, "zbi"

    .line 39
    .line 40
    const-string v16, "zbj"

    .line 41
    .line 42
    const-string v1, "zbf"

    .line 43
    .line 44
    const-string v2, "zbe"

    .line 45
    .line 46
    const-string v3, "zbd"

    .line 47
    .line 48
    const-string v4, "zbg"

    .line 49
    .line 50
    const-string v5, "zbh"

    .line 51
    .line 52
    const-string v6, "zbk"

    .line 53
    .line 54
    const-class v7, Lhb1;

    .line 55
    .line 56
    const-string v8, "zbl"

    .line 57
    .line 58
    const-class v9, Lib1;

    .line 59
    .line 60
    const-class v10, Leb1;

    .line 61
    .line 62
    const-string v11, "zbm"

    .line 63
    .line 64
    const-string v13, "zbn"

    .line 65
    .line 66
    const-class v14, Lom1;

    .line 67
    .line 68
    filled-new-array/range {v1 .. v16}, [Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    sget-object v1, Ljb1;->zbb:Ljb1;

    .line 73
    .line 74
    new-instance v2, Lgo1;

    .line 75
    .line 76
    const-string v3, "\u0000\t\u0001\u0001\u0001\u000b\t\u0001\u0003\u0000\u0001\u1009\u0000\u0002\u0208\u0003\u001b\u0004\u001b\u0005<\u0000\u00082\t\u001b\n\u0208\u000b\u0208"

    .line 77
    .line 78
    invoke-direct {v2, v1, v3, v0}, Lgo1;-><init>(Llm1;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 79
    .line 80
    .line 81
    return-object v2

    .line 82
    :cond_4
    const/4 v0, 0x1

    .line 83
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    return-object v0
.end method
