.class public final Lll1;
.super Ljn1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field private static final zbb:Lll1;


# instance fields
.field private zbA:Lmn1;

.field private zbB:Lnn1;

.field private zbC:F

.field private zbD:I

.field private zbE:I

.field private zbF:B

.field private zbd:I

.field private zbe:Lel1;

.field private zbf:F

.field private zbg:Lum1;

.field private zbh:Lum1;

.field private zbi:Lel1;

.field private zbj:I

.field private zbk:Lpn1;

.field private zbl:Z

.field private zbm:Z

.field private zbn:Lpn1;

.field private zbo:Ljava/lang/String;

.field private zbp:Ljava/lang/String;

.field private zbq:Lpn1;

.field private zbr:Lpn1;

.field private zbs:I

.field private zbt:I

.field private zbu:F

.field private zbv:F

.field private zbw:F

.field private zbx:I

.field private zby:Ltl1;

.field private zbz:Lpn1;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lll1;

    .line 2
    .line 3
    invoke-direct {v0}, Lll1;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lll1;->zbb:Lll1;

    .line 7
    .line 8
    const-class v1, Lll1;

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
    const/4 v0, 0x2

    .line 5
    iput-byte v0, p0, Lll1;->zbF:B

    .line 6
    .line 7
    sget-object v0, Lum1;->j:Ltm1;

    .line 8
    .line 9
    iput-object v0, p0, Lll1;->zbg:Lum1;

    .line 10
    .line 11
    iput-object v0, p0, Lll1;->zbh:Lum1;

    .line 12
    .line 13
    sget-object v0, Lfo1;->l:Lfo1;

    .line 14
    .line 15
    iput-object v0, p0, Lll1;->zbk:Lpn1;

    .line 16
    .line 17
    iput-object v0, p0, Lll1;->zbn:Lpn1;

    .line 18
    .line 19
    const-string v1, ""

    .line 20
    .line 21
    iput-object v1, p0, Lll1;->zbo:Ljava/lang/String;

    .line 22
    .line 23
    iput-object v1, p0, Lll1;->zbp:Ljava/lang/String;

    .line 24
    .line 25
    iput-object v0, p0, Lll1;->zbq:Lpn1;

    .line 26
    .line 27
    iput-object v0, p0, Lll1;->zbr:Lpn1;

    .line 28
    .line 29
    const/4 v1, 0x1

    .line 30
    iput v1, p0, Lll1;->zbt:I

    .line 31
    .line 32
    iput-object v0, p0, Lll1;->zbz:Lpn1;

    .line 33
    .line 34
    sget-object v0, Lbn1;->l:Lbn1;

    .line 35
    .line 36
    iput-object v0, p0, Lll1;->zbA:Lmn1;

    .line 37
    .line 38
    sget-object v0, Lkn1;->l:Lkn1;

    .line 39
    .line 40
    iput-object v0, p0, Lll1;->zbB:Lnn1;

    .line 41
    .line 42
    return-void
.end method


# virtual methods
.method public final i(ILjn1;)Ljava/lang/Object;
    .locals 35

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
    iput-byte v1, v0, Lll1;->zbF:B

    .line 25
    .line 26
    const/4 v0, 0x0

    .line 27
    return-object v0

    .line 28
    :cond_1
    sget-object v0, Lll1;->zbb:Lll1;

    .line 29
    .line 30
    return-object v0

    .line 31
    :cond_2
    new-instance v0, Ltj1;

    .line 32
    .line 33
    sget-object v1, Lll1;->zbb:Lll1;

    .line 34
    .line 35
    invoke-direct {v0, v1}, Ldn1;-><init>(Ljn1;)V

    .line 36
    .line 37
    .line 38
    return-object v0

    .line 39
    :cond_3
    new-instance v0, Lll1;

    .line 40
    .line 41
    invoke-direct {v0}, Lll1;-><init>()V

    .line 42
    .line 43
    .line 44
    return-object v0

    .line 45
    :cond_4
    sget-object v21, Lzf1;->t:Lzf1;

    .line 46
    .line 47
    const-string v33, "zbD"

    .line 48
    .line 49
    const-string v34, "zbE"

    .line 50
    .line 51
    const-string v1, "zbd"

    .line 52
    .line 53
    const-string v2, "zbe"

    .line 54
    .line 55
    const-string v3, "zbf"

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
    const-string v7, "zbi"

    .line 64
    .line 65
    const-string v8, "zbk"

    .line 66
    .line 67
    const-class v9, Lml1;

    .line 68
    .line 69
    const-string v10, "zbl"

    .line 70
    .line 71
    const-string v11, "zbm"

    .line 72
    .line 73
    const-string v12, "zbn"

    .line 74
    .line 75
    const-class v13, Ljm1;

    .line 76
    .line 77
    const-string v14, "zbo"

    .line 78
    .line 79
    const-string v15, "zbq"

    .line 80
    .line 81
    const-class v16, Lel1;

    .line 82
    .line 83
    const-string v17, "zbr"

    .line 84
    .line 85
    const-class v18, Lhl1;

    .line 86
    .line 87
    const-string v19, "zbs"

    .line 88
    .line 89
    const-string v20, "zbt"

    .line 90
    .line 91
    const-string v22, "zbw"

    .line 92
    .line 93
    const-string v23, "zbp"

    .line 94
    .line 95
    const-string v24, "zbx"

    .line 96
    .line 97
    const-string v25, "zby"

    .line 98
    .line 99
    const-string v26, "zbz"

    .line 100
    .line 101
    const-class v27, Lel1;

    .line 102
    .line 103
    const-string v28, "zbA"

    .line 104
    .line 105
    const-string v29, "zbB"

    .line 106
    .line 107
    const-string v30, "zbu"

    .line 108
    .line 109
    const-string v31, "zbv"

    .line 110
    .line 111
    const-string v32, "zbC"

    .line 112
    .line 113
    filled-new-array/range {v1 .. v34}, [Ljava/lang/Object;

    .line 114
    .line 115
    .line 116
    move-result-object v0

    .line 117
    sget-object v1, Lll1;->zbb:Lll1;

    .line 118
    .line 119
    new-instance v2, Lgo1;

    .line 120
    .line 121
    const-string v3, "\u0001\u001b\u0000\u0001\u0001d\u001b\u0000\u0007\u0007\u0001\u1509\u0000\u0002\u1001\u0001\u0003\u100a\u0002\u0004\u100a\u0003\u0005\u1004\u0005\u0006\u1409\u0004\u0007\u041b\u0008\u1007\u0006\t\u1007\u0007\n\u041b\u000b\u1008\u0008\u000c\u041b\r\u041b\u000e\u1004\n\u000f\u180c\u000b\u0010\u1001\u000e\u0011\u1008\t\u0012\u1004\u000f\u0013\u1009\u0010\u0014\u041b\u0015\u0013\u0016\u0016\u0017\u1001\u000c\u0018\u1001\r\u0019\u1001\u0011\u001a\u1004\u0012d\u1004\u0013"

    .line 122
    .line 123
    invoke-direct {v2, v1, v3, v0}, Lgo1;-><init>(Llm1;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 124
    .line 125
    .line 126
    return-object v2

    .line 127
    :cond_5
    iget-byte v0, v0, Lll1;->zbF:B

    .line 128
    .line 129
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 130
    .line 131
    .line 132
    move-result-object v0

    .line 133
    return-object v0
.end method
