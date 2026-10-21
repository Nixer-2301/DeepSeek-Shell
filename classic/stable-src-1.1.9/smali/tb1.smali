.class public final Ltb1;
.super Ljn1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field private static final zbb:Ltb1;


# instance fields
.field private zbd:I

.field private zbe:F

.field private zbf:F

.field private zbg:Z

.field private zbh:I

.field private zbi:I

.field private zbj:F

.field private zbk:I

.field private zbl:I

.field private zbm:F

.field private zbn:F

.field private zbo:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Ltb1;

    .line 2
    .line 3
    invoke-direct {v0}, Ltb1;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Ltb1;->zbb:Ltb1;

    .line 7
    .line 8
    const-class v1, Ltb1;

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
    const v0, 0x3d4ccccd    # 0.05f

    .line 5
    .line 6
    .line 7
    iput v0, p0, Ltb1;->zbe:F

    .line 8
    .line 9
    const/high16 v0, 0x3f000000    # 0.5f

    .line 10
    .line 11
    iput v0, p0, Ltb1;->zbf:F

    .line 12
    .line 13
    const/16 v0, 0xa

    .line 14
    .line 15
    iput v0, p0, Ltb1;->zbh:I

    .line 16
    .line 17
    const/16 v1, 0xc8

    .line 18
    .line 19
    iput v1, p0, Ltb1;->zbi:I

    .line 20
    .line 21
    const v1, 0x3f4ccccd    # 0.8f

    .line 22
    .line 23
    .line 24
    iput v1, p0, Ltb1;->zbj:F

    .line 25
    .line 26
    const/4 v1, 0x4

    .line 27
    iput v1, p0, Ltb1;->zbk:I

    .line 28
    .line 29
    iput v0, p0, Ltb1;->zbl:I

    .line 30
    .line 31
    const v0, 0x3e4ccccd    # 0.2f

    .line 32
    .line 33
    .line 34
    iput v0, p0, Ltb1;->zbm:F

    .line 35
    .line 36
    const v0, 0x3dcccccd    # 0.1f

    .line 37
    .line 38
    .line 39
    iput v0, p0, Ltb1;->zbn:F

    .line 40
    .line 41
    return-void
.end method


# virtual methods
.method public final i(ILjn1;)Ljava/lang/Object;
    .locals 12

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
    sget-object p0, Ltb1;->zbb:Ltb1;

    .line 20
    .line 21
    return-object p0

    .line 22
    :cond_1
    new-instance p0, Lab1;

    .line 23
    .line 24
    sget-object p1, Ltb1;->zbb:Ltb1;

    .line 25
    .line 26
    invoke-direct {p0, p1}, Ldn1;-><init>(Ljn1;)V

    .line 27
    .line 28
    .line 29
    return-object p0

    .line 30
    :cond_2
    new-instance p0, Ltb1;

    .line 31
    .line 32
    invoke-direct {p0}, Ltb1;-><init>()V

    .line 33
    .line 34
    .line 35
    return-object p0

    .line 36
    :cond_3
    const-string v10, "zbj"

    .line 37
    .line 38
    const-string v11, "zbg"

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
    const-string v3, "zbh"

    .line 47
    .line 48
    const-string v4, "zbi"

    .line 49
    .line 50
    const-string v5, "zbk"

    .line 51
    .line 52
    const-string v6, "zbl"

    .line 53
    .line 54
    const-string v7, "zbm"

    .line 55
    .line 56
    const-string v8, "zbn"

    .line 57
    .line 58
    const-string v9, "zbo"

    .line 59
    .line 60
    filled-new-array/range {v0 .. v11}, [Ljava/lang/Object;

    .line 61
    .line 62
    .line 63
    move-result-object p0

    .line 64
    sget-object p1, Ltb1;->zbb:Ltb1;

    .line 65
    .line 66
    new-instance p2, Lgo1;

    .line 67
    .line 68
    const-string v0, "\u0001\u000b\u0000\u0001\u0001\u000b\u000b\u0000\u0000\u0000\u0001\u1001\u0000\u0002\u1001\u0001\u0003\u1004\u0003\u0004\u1004\u0004\u0005\u1004\u0006\u0006\u1004\u0007\u0007\u1001\u0008\u0008\u1001\t\t\u1007\n\n\u1001\u0005\u000b\u1007\u0002"

    .line 69
    .line 70
    invoke-direct {p2, p1, v0, p0}, Lgo1;-><init>(Llm1;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 71
    .line 72
    .line 73
    return-object p2

    .line 74
    :cond_4
    const/4 p0, 0x1

    .line 75
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 76
    .line 77
    .line 78
    move-result-object p0

    .line 79
    return-object p0
.end method
