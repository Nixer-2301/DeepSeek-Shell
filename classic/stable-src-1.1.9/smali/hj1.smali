.class public final Lhj1;
.super Ljn1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field private static final zbb:Lhj1;


# instance fields
.field private zbd:I

.field private zbe:Lpn1;

.field private zbf:Lpn1;

.field private zbg:Lpn1;

.field private zbh:I

.field private zbi:Lpn1;

.field private zbj:Lpn1;

.field private zbk:Lpn1;

.field private zbl:Lpn1;

.field private zbm:Lpn1;

.field private zbn:I

.field private zbo:Z

.field private zbp:Lxj1;

.field private zbq:Lyj1;

.field private zbr:Lpn1;

.field private zbs:Lkj1;

.field private zbt:Ljava/lang/String;

.field private zbu:Ljava/lang/String;

.field private zbv:Llj1;

.field private zbw:Lpn1;

.field private zbx:B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lhj1;

    .line 2
    .line 3
    invoke-direct {v0}, Lhj1;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lhj1;->zbb:Lhj1;

    .line 7
    .line 8
    const-class v1, Lhj1;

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
    iput-byte v0, p0, Lhj1;->zbx:B

    .line 6
    .line 7
    sget-object v0, Lfo1;->l:Lfo1;

    .line 8
    .line 9
    iput-object v0, p0, Lhj1;->zbe:Lpn1;

    .line 10
    .line 11
    iput-object v0, p0, Lhj1;->zbf:Lpn1;

    .line 12
    .line 13
    iput-object v0, p0, Lhj1;->zbg:Lpn1;

    .line 14
    .line 15
    iput-object v0, p0, Lhj1;->zbi:Lpn1;

    .line 16
    .line 17
    iput-object v0, p0, Lhj1;->zbj:Lpn1;

    .line 18
    .line 19
    iput-object v0, p0, Lhj1;->zbk:Lpn1;

    .line 20
    .line 21
    iput-object v0, p0, Lhj1;->zbl:Lpn1;

    .line 22
    .line 23
    iput-object v0, p0, Lhj1;->zbm:Lpn1;

    .line 24
    .line 25
    iput-object v0, p0, Lhj1;->zbr:Lpn1;

    .line 26
    .line 27
    const-string v1, ""

    .line 28
    .line 29
    iput-object v1, p0, Lhj1;->zbt:Ljava/lang/String;

    .line 30
    .line 31
    iput-object v1, p0, Lhj1;->zbu:Ljava/lang/String;

    .line 32
    .line 33
    iput-object v0, p0, Lhj1;->zbw:Lpn1;

    .line 34
    .line 35
    return-void
.end method


# virtual methods
.method public final i(ILjn1;)Ljava/lang/Object;
    .locals 27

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
    iput-byte v1, v0, Lhj1;->zbx:B

    .line 25
    .line 26
    const/4 v0, 0x0

    .line 27
    return-object v0

    .line 28
    :cond_1
    sget-object v0, Lhj1;->zbb:Lhj1;

    .line 29
    .line 30
    return-object v0

    .line 31
    :cond_2
    new-instance v0, Luh1;

    .line 32
    .line 33
    sget-object v1, Lhj1;->zbb:Lhj1;

    .line 34
    .line 35
    invoke-direct {v0, v1}, Ldn1;-><init>(Ljn1;)V

    .line 36
    .line 37
    .line 38
    return-object v0

    .line 39
    :cond_3
    new-instance v0, Lhj1;

    .line 40
    .line 41
    invoke-direct {v0}, Lhj1;-><init>()V

    .line 42
    .line 43
    .line 44
    return-object v0

    .line 45
    :cond_4
    const-string v25, "zbw"

    .line 46
    .line 47
    const-class v26, Lom1;

    .line 48
    .line 49
    const-string v1, "zbd"

    .line 50
    .line 51
    const-string v2, "zbe"

    .line 52
    .line 53
    const-class v3, Lgj1;

    .line 54
    .line 55
    const-string v4, "zbf"

    .line 56
    .line 57
    const-class v5, Lpj1;

    .line 58
    .line 59
    const-string v6, "zbg"

    .line 60
    .line 61
    const-class v7, Lrj1;

    .line 62
    .line 63
    const-string v8, "zbh"

    .line 64
    .line 65
    const-string v9, "zbi"

    .line 66
    .line 67
    const-class v10, Luj1;

    .line 68
    .line 69
    const-string v11, "zbj"

    .line 70
    .line 71
    const-string v12, "zbn"

    .line 72
    .line 73
    const-string v13, "zbp"

    .line 74
    .line 75
    const-string v14, "zbq"

    .line 76
    .line 77
    const-string v15, "zbr"

    .line 78
    .line 79
    const-class v16, Lij1;

    .line 80
    .line 81
    const-string v17, "zbk"

    .line 82
    .line 83
    const-string v18, "zbl"

    .line 84
    .line 85
    const-string v19, "zbm"

    .line 86
    .line 87
    const-string v20, "zbs"

    .line 88
    .line 89
    const-string v21, "zbt"

    .line 90
    .line 91
    const-string v22, "zbu"

    .line 92
    .line 93
    const-string v23, "zbo"

    .line 94
    .line 95
    const-string v24, "zbv"

    .line 96
    .line 97
    filled-new-array/range {v1 .. v26}, [Ljava/lang/Object;

    .line 98
    .line 99
    .line 100
    move-result-object v0

    .line 101
    sget-object v1, Lhj1;->zbb:Lhj1;

    .line 102
    .line 103
    new-instance v2, Lgo1;

    .line 104
    .line 105
    const-string v3, "\u0000\u0013\u0000\u0001\u0001\u03ea\u0013\u0000\n\u0008\u0001\u041b\u0006\u041b\u0007\u041b\u0008\u0004\t\u041b\n\u021a\u000b\u0004\u000c\u1409\u0000\r\u1409\u0001\u000e\u041b\u000f\u021a\u0010\u021a\u0011\u021a\u0012\u1009\u0002\u0013\u0208\u0014\u0208\u0015\u0007\u03e9\u1409\u0003\u03ea\u001b"

    .line 106
    .line 107
    invoke-direct {v2, v1, v3, v0}, Lgo1;-><init>(Llm1;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 108
    .line 109
    .line 110
    return-object v2

    .line 111
    :cond_5
    iget-byte v0, v0, Lhj1;->zbx:B

    .line 112
    .line 113
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 114
    .line 115
    .line 116
    move-result-object v0

    .line 117
    return-object v0
.end method
