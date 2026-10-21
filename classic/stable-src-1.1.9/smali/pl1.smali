.class public final Lpl1;
.super Lgn1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field private static final zbd:Lpl1;


# instance fields
.field private zbA:I

.field private zbB:F

.field private zbC:Z

.field private zbD:I

.field private zbE:B

.field private zbe:I

.field private zbf:Lpn1;

.field private zbg:Lel1;

.field private zbh:Lel1;

.field private zbi:Lel1;

.field private zbj:Ljava/lang/String;

.field private zbk:F

.field private zbl:Lpn1;

.field private zbm:Lpn1;

.field private zbn:F

.field private zbo:Ljava/lang/String;

.field private zbp:Z

.field private zbq:Lpn1;

.field private zbr:I

.field private zbs:I

.field private zbt:Z

.field private zbu:Lll1;

.field private zbv:Z

.field private zbw:I

.field private zbx:I

.field private zby:I

.field private zbz:Lhm1;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lpl1;

    .line 2
    .line 3
    invoke-direct {v0}, Lpl1;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lpl1;->zbd:Lpl1;

    .line 7
    .line 8
    const-class v1, Lpl1;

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
    invoke-direct {p0}, Lgn1;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x2

    .line 5
    iput-byte v0, p0, Lpl1;->zbE:B

    .line 6
    .line 7
    sget-object v0, Lfo1;->l:Lfo1;

    .line 8
    .line 9
    iput-object v0, p0, Lpl1;->zbf:Lpn1;

    .line 10
    .line 11
    const-string v1, ""

    .line 12
    .line 13
    iput-object v1, p0, Lpl1;->zbj:Ljava/lang/String;

    .line 14
    .line 15
    iput-object v0, p0, Lpl1;->zbl:Lpn1;

    .line 16
    .line 17
    iput-object v0, p0, Lpl1;->zbm:Lpn1;

    .line 18
    .line 19
    iput-object v1, p0, Lpl1;->zbo:Ljava/lang/String;

    .line 20
    .line 21
    iput-object v0, p0, Lpl1;->zbq:Lpn1;

    .line 22
    .line 23
    return-void
.end method


# virtual methods
.method public final i(ILjn1;)Ljava/lang/Object;
    .locals 32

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
    iput-byte v1, v0, Lpl1;->zbE:B

    .line 25
    .line 26
    const/4 v0, 0x0

    .line 27
    return-object v0

    .line 28
    :cond_1
    sget-object v0, Lpl1;->zbd:Lpl1;

    .line 29
    .line 30
    return-object v0

    .line 31
    :cond_2
    new-instance v0, Lf81;

    .line 32
    .line 33
    sget-object v1, Lpl1;->zbd:Lpl1;

    .line 34
    .line 35
    invoke-direct {v0, v1}, Ldn1;-><init>(Ljn1;)V

    .line 36
    .line 37
    .line 38
    return-object v0

    .line 39
    :cond_3
    new-instance v0, Lpl1;

    .line 40
    .line 41
    invoke-direct {v0}, Lpl1;-><init>()V

    .line 42
    .line 43
    .line 44
    return-object v0

    .line 45
    :cond_4
    sget-object v28, Ld81;->f:Ld81;

    .line 46
    .line 47
    const-string v30, "zbC"

    .line 48
    .line 49
    const-string v31, "zbD"

    .line 50
    .line 51
    const-string v1, "zbe"

    .line 52
    .line 53
    const-string v2, "zbf"

    .line 54
    .line 55
    const-class v3, Lem1;

    .line 56
    .line 57
    const-string v4, "zbg"

    .line 58
    .line 59
    const-string v5, "zbh"

    .line 60
    .line 61
    const-string v6, "zbj"

    .line 62
    .line 63
    const-string v7, "zbk"

    .line 64
    .line 65
    const-string v8, "zbm"

    .line 66
    .line 67
    const-class v9, Lfl1;

    .line 68
    .line 69
    const-string v10, "zbn"

    .line 70
    .line 71
    const-string v11, "zbo"

    .line 72
    .line 73
    const-string v12, "zbl"

    .line 74
    .line 75
    const-class v13, Lhl1;

    .line 76
    .line 77
    const-string v14, "zbp"

    .line 78
    .line 79
    const-string v15, "zbq"

    .line 80
    .line 81
    const-class v16, Lwl1;

    .line 82
    .line 83
    const-string v17, "zbr"

    .line 84
    .line 85
    const-string v18, "zbs"

    .line 86
    .line 87
    const-string v19, "zbt"

    .line 88
    .line 89
    const-string v20, "zbu"

    .line 90
    .line 91
    const-string v21, "zbv"

    .line 92
    .line 93
    const-string v22, "zbw"

    .line 94
    .line 95
    const-string v23, "zbx"

    .line 96
    .line 97
    const-string v24, "zbi"

    .line 98
    .line 99
    const-string v25, "zby"

    .line 100
    .line 101
    const-string v26, "zbz"

    .line 102
    .line 103
    const-string v27, "zbA"

    .line 104
    .line 105
    const-string v29, "zbB"

    .line 106
    .line 107
    filled-new-array/range {v1 .. v31}, [Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    move-result-object v0

    .line 111
    sget-object v1, Lpl1;->zbd:Lpl1;

    .line 112
    .line 113
    new-instance v2, Lgo1;

    .line 114
    .line 115
    const-string v3, "\u0001\u0019\u0000\u0001\u0001d\u0019\u0000\u0004\u0006\u0001\u041b\u0002\u1409\u0000\u0003\u1409\u0001\u0004\u1008\u0003\u0005\u1001\u0004\u0006\u001b\u0007\u1001\u0005\u0008\u1008\u0006\t\u041b\n\u1007\u0007\u000b\u001b\u000c\u1004\u0008\r\u1004\t\u000e\u1007\n\u000f\u1409\u000b\u0010\u1007\u000c\u0011\u1004\r\u0012\u1004\u000e\u0013\u1409\u0002\u0014\u1004\u000f\u0015\u1009\u0010\u0016\u180c\u0011\u0017\u1001\u0012\u0018\u1007\u0013d\u1004\u0014"

    .line 116
    .line 117
    invoke-direct {v2, v1, v3, v0}, Lgo1;-><init>(Llm1;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 118
    .line 119
    .line 120
    return-object v2

    .line 121
    :cond_5
    iget-byte v0, v0, Lpl1;->zbE:B

    .line 122
    .line 123
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 124
    .line 125
    .line 126
    move-result-object v0

    .line 127
    return-object v0
.end method
