.class public final Lg91;
.super Lgn1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field private static final zbd:Lg91;


# instance fields
.field private zbe:I

.field private zbf:Lc91;

.field private zbg:Lpn1;

.field private zbh:F

.field private zbi:F

.field private zbj:F

.field private zbk:F

.field private zbl:F

.field private zbm:Lpn1;

.field private zbn:Lpn1;

.field private zbo:J

.field private zbp:J

.field private zbq:J

.field private zbr:F

.field private zbs:Le91;

.field private zbt:B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lg91;

    .line 2
    .line 3
    invoke-direct {v0}, Lg91;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lg91;->zbd:Lg91;

    .line 7
    .line 8
    const-class v1, Lg91;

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
    invoke-direct {p0}, Lgn1;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x2

    .line 5
    iput-byte v0, p0, Lg91;->zbt:B

    .line 6
    .line 7
    sget-object v0, Lfo1;->l:Lfo1;

    .line 8
    .line 9
    iput-object v0, p0, Lg91;->zbg:Lpn1;

    .line 10
    .line 11
    iput-object v0, p0, Lg91;->zbm:Lpn1;

    .line 12
    .line 13
    iput-object v0, p0, Lg91;->zbn:Lpn1;

    .line 14
    .line 15
    return-void
.end method


# virtual methods
.method public final i(ILjn1;)Ljava/lang/Object;
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    add-int/lit8 v1, p1, -0x1

    .line 4
    .line 5
    if-eqz v1, :cond_5

    .line 6
    .line 7
    const/4 v2, 0x2

    .line 8
    if-eq v1, v2, :cond_4

    .line 9
    .line 10
    const/4 v2, 0x3

    .line 11
    if-eq v1, v2, :cond_3

    .line 12
    .line 13
    const/4 v2, 0x4

    .line 14
    if-eq v1, v2, :cond_2

    .line 15
    .line 16
    const/4 v2, 0x5

    .line 17
    if-eq v1, v2, :cond_1

    .line 18
    .line 19
    if-nez p2, :cond_0

    .line 20
    .line 21
    const/4 v1, 0x0

    .line 22
    goto :goto_0

    .line 23
    :cond_0
    const/4 v1, 0x1

    .line 24
    :goto_0
    iput-byte v1, v0, Lg91;->zbt:B

    .line 25
    .line 26
    const/4 v0, 0x0

    .line 27
    return-object v0

    .line 28
    :cond_1
    sget-object v0, Lg91;->zbd:Lg91;

    .line 29
    .line 30
    return-object v0

    .line 31
    :cond_2
    new-instance v0, Lf81;

    .line 32
    .line 33
    sget-object v1, Lg91;->zbd:Lg91;

    .line 34
    .line 35
    invoke-direct {v0, v1}, Ldn1;-><init>(Ljn1;)V

    .line 36
    .line 37
    .line 38
    return-object v0

    .line 39
    :cond_3
    new-instance v0, Lg91;

    .line 40
    .line 41
    invoke-direct {v0}, Lg91;-><init>()V

    .line 42
    .line 43
    .line 44
    return-object v0

    .line 45
    :cond_4
    const-string v17, "zbl"

    .line 46
    .line 47
    const-string v18, "zbs"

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
    const-class v4, Lf91;

    .line 56
    .line 57
    const-string v5, "zbh"

    .line 58
    .line 59
    const-string v6, "zbi"

    .line 60
    .line 61
    const-string v7, "zbj"

    .line 62
    .line 63
    const-string v8, "zbk"

    .line 64
    .line 65
    const-string v9, "zbm"

    .line 66
    .line 67
    const-class v10, Ld91;

    .line 68
    .line 69
    const-string v11, "zbn"

    .line 70
    .line 71
    const-class v12, La91;

    .line 72
    .line 73
    const-string v13, "zbp"

    .line 74
    .line 75
    const-string v14, "zbr"

    .line 76
    .line 77
    const-string v15, "zbq"

    .line 78
    .line 79
    const-string v16, "zbo"

    .line 80
    .line 81
    filled-new-array/range {v1 .. v18}, [Ljava/lang/Object;

    .line 82
    .line 83
    .line 84
    move-result-object v0

    .line 85
    sget-object v1, Lg91;->zbd:Lg91;

    .line 86
    .line 87
    new-instance v2, Lgo1;

    .line 88
    .line 89
    const-string v3, "\u0001\u000e\u0000\u0001\u0001\u000e\u000e\u0000\u0003\u0000\u0001\u1009\u0000\u0002\u001b\u0003\u1001\u0001\u0004\u1001\u0002\u0005\u1001\u0003\u0006\u1001\u0004\u0007\u001b\u0008\u001b\t\u1003\u0007\n\u1001\t\u000b\u1003\u0008\u000c\u1003\u0006\r\u1001\u0005\u000e\u1009\n"

    .line 90
    .line 91
    invoke-direct {v2, v1, v3, v0}, Lgo1;-><init>(Llm1;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 92
    .line 93
    .line 94
    return-object v2

    .line 95
    :cond_5
    iget-byte v0, v0, Lg91;->zbt:B

    .line 96
    .line 97
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 98
    .line 99
    .line 100
    move-result-object v0

    .line 101
    return-object v0
.end method
