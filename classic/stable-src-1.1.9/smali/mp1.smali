.class public final Lmp1;
.super Ljn1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field private static final zbb:Lmp1;


# instance fields
.field private zbd:I

.field private zbe:Z

.field private zbf:I

.field private zbg:Z

.field private zbh:I

.field private zbi:I

.field private zbj:I

.field private zbk:I

.field private zbl:Ljava/lang/String;

.field private zbm:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lmp1;

    .line 2
    .line 3
    invoke-direct {v0}, Lmp1;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lmp1;->zbb:Lmp1;

    .line 7
    .line 8
    const-class v1, Lmp1;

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
    const/4 v0, 0x1

    .line 5
    iput-boolean v0, p0, Lmp1;->zbg:Z

    .line 6
    .line 7
    const-string v0, ""

    .line 8
    .line 9
    iput-object v0, p0, Lmp1;->zbl:Ljava/lang/String;

    .line 10
    .line 11
    iput-object v0, p0, Lmp1;->zbm:Ljava/lang/String;

    .line 12
    .line 13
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
    sget-object v0, Lmp1;->zbb:Lmp1;

    .line 20
    .line 21
    return-object v0

    .line 22
    :cond_1
    new-instance v0, Lgp1;

    .line 23
    .line 24
    sget-object v1, Lmp1;->zbb:Lmp1;

    .line 25
    .line 26
    invoke-direct {v0, v1}, Ldn1;-><init>(Ljn1;)V

    .line 27
    .line 28
    .line 29
    return-object v0

    .line 30
    :cond_2
    new-instance v0, Lmp1;

    .line 31
    .line 32
    invoke-direct {v0}, Lmp1;-><init>()V

    .line 33
    .line 34
    .line 35
    return-object v0

    .line 36
    :cond_3
    sget-object v4, Lnp1;->c:Lnp1;

    .line 37
    .line 38
    sget-object v7, Lzf1;->E:Lzf1;

    .line 39
    .line 40
    sget-object v9, Lnp1;->b:Lnp1;

    .line 41
    .line 42
    const-string v14, "zbl"

    .line 43
    .line 44
    const-string v15, "zbm"

    .line 45
    .line 46
    const-string v1, "zbd"

    .line 47
    .line 48
    const-string v2, "zbe"

    .line 49
    .line 50
    const-string v3, "zbf"

    .line 51
    .line 52
    const-string v5, "zbg"

    .line 53
    .line 54
    const-string v6, "zbh"

    .line 55
    .line 56
    const-string v8, "zbi"

    .line 57
    .line 58
    const-string v10, "zbj"

    .line 59
    .line 60
    const-string v12, "zbk"

    .line 61
    .line 62
    move-object v11, v9

    .line 63
    move-object v13, v9

    .line 64
    filled-new-array/range {v1 .. v15}, [Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    move-result-object v0

    .line 68
    sget-object v1, Lmp1;->zbb:Lmp1;

    .line 69
    .line 70
    new-instance v2, Lgo1;

    .line 71
    .line 72
    const-string v3, "\u0001\t\u0000\u0001\u0001\t\t\u0000\u0000\u0000\u0001\u1007\u0000\u0002\u180c\u0001\u0003\u1007\u0002\u0004\u180c\u0003\u0005\u180c\u0004\u0006\u180c\u0005\u0007\u180c\u0006\u0008\u1008\u0007\t\u1008\u0008"

    .line 73
    .line 74
    invoke-direct {v2, v1, v3, v0}, Lgo1;-><init>(Llm1;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 75
    .line 76
    .line 77
    return-object v2

    .line 78
    :cond_4
    const/4 v0, 0x1

    .line 79
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 80
    .line 81
    .line 82
    move-result-object v0

    .line 83
    return-object v0
.end method
