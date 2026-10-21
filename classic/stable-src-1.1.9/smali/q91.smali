.class public final Lq91;
.super Lgn1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field private static final zbd:Lq91;


# instance fields
.field private zbe:I

.field private zbf:I

.field private zbg:Ljava/lang/Object;

.field private zbh:I

.field private zbi:Ljava/lang/Object;

.field private zbj:Ljava/lang/String;

.field private zbk:Ljava/lang/String;

.field private zbl:Lum1;

.field private zbm:Lzo1;

.field private zbn:I

.field private zbo:I

.field private zbp:Z

.field private zbq:I

.field private zbr:Lum1;

.field private zbs:B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lq91;

    .line 2
    .line 3
    invoke-direct {v0}, Lq91;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lq91;->zbd:Lq91;

    .line 7
    .line 8
    const-class v1, Lq91;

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
    const/4 v0, 0x0

    .line 5
    iput v0, p0, Lq91;->zbf:I

    .line 6
    .line 7
    iput v0, p0, Lq91;->zbh:I

    .line 8
    .line 9
    const/4 v0, 0x2

    .line 10
    iput-byte v0, p0, Lq91;->zbs:B

    .line 11
    .line 12
    const-string v0, "FaceAttributesClientBrainEmbedder"

    .line 13
    .line 14
    iput-object v0, p0, Lq91;->zbj:Ljava/lang/String;

    .line 15
    .line 16
    const-string v0, ""

    .line 17
    .line 18
    iput-object v0, p0, Lq91;->zbk:Ljava/lang/String;

    .line 19
    .line 20
    sget-object v0, Lum1;->j:Ltm1;

    .line 21
    .line 22
    iput-object v0, p0, Lq91;->zbl:Lum1;

    .line 23
    .line 24
    const/4 v1, 0x1

    .line 25
    iput-boolean v1, p0, Lq91;->zbp:Z

    .line 26
    .line 27
    iput v1, p0, Lq91;->zbq:I

    .line 28
    .line 29
    iput-object v0, p0, Lq91;->zbr:Lum1;

    .line 30
    .line 31
    return-void
.end method


# virtual methods
.method public final i(ILjn1;)Ljava/lang/Object;
    .locals 18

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
    iput-byte v1, v0, Lq91;->zbs:B

    .line 25
    .line 26
    const/4 v0, 0x0

    .line 27
    return-object v0

    .line 28
    :cond_1
    sget-object v0, Lq91;->zbd:Lq91;

    .line 29
    .line 30
    return-object v0

    .line 31
    :cond_2
    new-instance v0, Lf81;

    .line 32
    .line 33
    sget-object v1, Lq91;->zbd:Lq91;

    .line 34
    .line 35
    invoke-direct {v0, v1}, Ldn1;-><init>(Ljn1;)V

    .line 36
    .line 37
    .line 38
    return-object v0

    .line 39
    :cond_3
    new-instance v0, Lq91;

    .line 40
    .line 41
    invoke-direct {v0}, Lq91;-><init>()V

    .line 42
    .line 43
    .line 44
    return-object v0

    .line 45
    :cond_4
    sget-object v9, Ld81;->n:Ld81;

    .line 46
    .line 47
    const-string v16, "zbl"

    .line 48
    .line 49
    const-string v17, "zbo"

    .line 50
    .line 51
    const-string v1, "zbg"

    .line 52
    .line 53
    const-string v2, "zbf"

    .line 54
    .line 55
    const-string v3, "zbi"

    .line 56
    .line 57
    const-string v4, "zbh"

    .line 58
    .line 59
    const-string v5, "zbe"

    .line 60
    .line 61
    const-class v6, Lx81;

    .line 62
    .line 63
    const-string v7, "zbp"

    .line 64
    .line 65
    const-string v8, "zbq"

    .line 66
    .line 67
    const-class v10, Lx91;

    .line 68
    .line 69
    const-string v11, "zbj"

    .line 70
    .line 71
    const-string v12, "zbk"

    .line 72
    .line 73
    const-string v13, "zbn"

    .line 74
    .line 75
    const-string v14, "zbm"

    .line 76
    .line 77
    const-string v15, "zbr"

    .line 78
    .line 79
    filled-new-array/range {v1 .. v17}, [Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object v0

    .line 83
    sget-object v1, Lq91;->zbd:Lq91;

    .line 84
    .line 85
    new-instance v2, Lgo1;

    .line 86
    .line 87
    const-string v3, "\u0004\r\u0002\u0001\u0002\u0010\r\u0000\u0000\u0001\u0002<\u0000\u0003;\u0000\u0004\u1007\u0006\u0005\u180c\u0007\u0007\u043c\u0001\u0008;\u0001\t\u1008\u0000\n\u1008\u0001\u000c\u1004\u0004\r\u1009\u0003\u000e\u100a\u0008\u000f\u100a\u0002\u0010\u1004\u0005"

    .line 88
    .line 89
    invoke-direct {v2, v1, v3, v0}, Lgo1;-><init>(Llm1;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 90
    .line 91
    .line 92
    return-object v2

    .line 93
    :cond_5
    iget-byte v0, v0, Lq91;->zbs:B

    .line 94
    .line 95
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 96
    .line 97
    .line 98
    move-result-object v0

    .line 99
    return-object v0
.end method
