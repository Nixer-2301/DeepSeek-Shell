.class public final Lu81;
.super Lgn1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field private static final zbd:Lu81;


# instance fields
.field private zbA:Ljava/lang/String;

.field private zbB:Lpn1;

.field private zbC:Lmn1;

.field private zbD:I

.field private zbE:Ln81;

.field private zbF:Lg81;

.field private zbG:I

.field private zbH:B

.field private zbe:I

.field private zbf:I

.field private zbg:Lnn1;

.field private zbh:Lk81;

.field private zbi:Lo81;

.field private zbj:I

.field private zbk:I

.field private zbl:Luk1;

.field private zbm:F

.field private zbn:F

.field private zbo:F

.field private zbp:F

.field private zbq:F

.field private zbr:Ljava/lang/String;

.field private zbs:Lq81;

.field private zbt:Ljava/lang/String;

.field private zbu:Ll81;

.field private zbv:Ls81;

.field private zbw:Lt81;

.field private zbx:I

.field private zby:J

.field private zbz:Lom1;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lu81;

    .line 2
    .line 3
    invoke-direct {v0}, Lu81;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lu81;->zbd:Lu81;

    .line 7
    .line 8
    const-class v1, Lu81;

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
    iput-byte v0, p0, Lu81;->zbH:B

    .line 6
    .line 7
    const/4 v1, -0x1

    .line 8
    iput v1, p0, Lu81;->zbf:I

    .line 9
    .line 10
    sget-object v1, Lkn1;->l:Lkn1;

    .line 11
    .line 12
    iput-object v1, p0, Lu81;->zbg:Lnn1;

    .line 13
    .line 14
    iput v0, p0, Lu81;->zbj:I

    .line 15
    .line 16
    const-string v0, ""

    .line 17
    .line 18
    iput-object v0, p0, Lu81;->zbr:Ljava/lang/String;

    .line 19
    .line 20
    iput-object v0, p0, Lu81;->zbt:Ljava/lang/String;

    .line 21
    .line 22
    iput-object v0, p0, Lu81;->zbA:Ljava/lang/String;

    .line 23
    .line 24
    sget-object v0, Lfo1;->l:Lfo1;

    .line 25
    .line 26
    iput-object v0, p0, Lu81;->zbB:Lpn1;

    .line 27
    .line 28
    sget-object v0, Lbn1;->l:Lbn1;

    .line 29
    .line 30
    iput-object v0, p0, Lu81;->zbC:Lmn1;

    .line 31
    .line 32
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
    iput-byte v1, v0, Lu81;->zbH:B

    .line 25
    .line 26
    const/4 v0, 0x0

    .line 27
    return-object v0

    .line 28
    :cond_1
    sget-object v0, Lu81;->zbd:Lu81;

    .line 29
    .line 30
    return-object v0

    .line 31
    :cond_2
    new-instance v0, Lf81;

    .line 32
    .line 33
    sget-object v1, Lu81;->zbd:Lu81;

    .line 34
    .line 35
    invoke-direct {v0, v1}, Ldn1;-><init>(Ljn1;)V

    .line 36
    .line 37
    .line 38
    return-object v0

    .line 39
    :cond_3
    new-instance v0, Lu81;

    .line 40
    .line 41
    invoke-direct {v0}, Lu81;-><init>()V

    .line 42
    .line 43
    .line 44
    return-object v0

    .line 45
    :cond_4
    sget-object v6, Ld81;->g:Ld81;

    .line 46
    .line 47
    sget-object v8, Ld81;->f:Ld81;

    .line 48
    .line 49
    const-string v30, "zbq"

    .line 50
    .line 51
    const-string v31, "zbG"

    .line 52
    .line 53
    const-string v1, "zbe"

    .line 54
    .line 55
    const-string v2, "zbf"

    .line 56
    .line 57
    const-string v3, "zbh"

    .line 58
    .line 59
    const-string v4, "zbi"

    .line 60
    .line 61
    const-string v5, "zbj"

    .line 62
    .line 63
    const-string v7, "zbk"

    .line 64
    .line 65
    const-string v9, "zbl"

    .line 66
    .line 67
    const-string v10, "zbp"

    .line 68
    .line 69
    const-string v11, "zbr"

    .line 70
    .line 71
    const-string v12, "zbs"

    .line 72
    .line 73
    const-string v13, "zbm"

    .line 74
    .line 75
    const-string v14, "zbt"

    .line 76
    .line 77
    const-string v15, "zbu"

    .line 78
    .line 79
    const-string v16, "zbv"

    .line 80
    .line 81
    const-string v17, "zbw"

    .line 82
    .line 83
    const-string v18, "zbx"

    .line 84
    .line 85
    const-string v19, "zby"

    .line 86
    .line 87
    const-string v20, "zbz"

    .line 88
    .line 89
    const-string v21, "zbo"

    .line 90
    .line 91
    const-string v22, "zbA"

    .line 92
    .line 93
    const-string v23, "zbB"

    .line 94
    .line 95
    const-string v24, "zbC"

    .line 96
    .line 97
    const-string v25, "zbD"

    .line 98
    .line 99
    const-string v26, "zbn"

    .line 100
    .line 101
    const-string v27, "zbE"

    .line 102
    .line 103
    const-string v28, "zbg"

    .line 104
    .line 105
    const-string v29, "zbF"

    .line 106
    .line 107
    filled-new-array/range {v1 .. v31}, [Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    move-result-object v0

    .line 111
    sget-object v1, Lu81;->zbd:Lu81;

    .line 112
    .line 113
    new-instance v2, Lgo1;

    .line 114
    .line 115
    const-string v3, "\u0001\u001c\u0000\u0001\u0001 \u001c\u0000\u0003\u0005\u0001\u1004\u0000\u0002\u1409\u0001\u0003\u1409\u0002\u0004\u180c\u0003\u0005\u180c\u0004\u0006\u1009\u0005\u0007\u1001\t\u0008\u1008\u000b\r\u1409\u000c\u000e\u1001\u0006\u000f\u1008\r\u0010\u1409\u000e\u0011\u1009\u000f\u0012\u1009\u0010\u0013\u1004\u0011\u0014\u1002\u0012\u0015\u1009\u0013\u0016\u1001\u0008\u0017\u1008\u0014\u0018\u001a\u0019\u0013\u001a\u1004\u0015\u001b\u1001\u0007\u001c\u1009\u0016\u001d\'\u001e\u1409\u0017\u001f\u1001\n \u1004\u0018"

    .line 116
    .line 117
    invoke-direct {v2, v1, v3, v0}, Lgo1;-><init>(Llm1;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 118
    .line 119
    .line 120
    return-object v2

    .line 121
    :cond_5
    iget-byte v0, v0, Lu81;->zbH:B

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

.method public final o()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lu81;->zbt:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final p()I
    .locals 0

    .line 1
    iget p0, p0, Lu81;->zbj:I

    .line 2
    .line 3
    invoke-static {p0}, Lwe2;->a(I)I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    if-nez p0, :cond_0

    .line 8
    .line 9
    const/4 p0, 0x3

    .line 10
    :cond_0
    return p0
.end method

.method public final q()F
    .locals 0

    .line 1
    iget p0, p0, Lu81;->zbp:F

    .line 2
    .line 3
    return p0
.end method

.method public final r()I
    .locals 0

    .line 1
    iget p0, p0, Lu81;->zbf:I

    .line 2
    .line 3
    return p0
.end method

.method public final s()Lk81;
    .locals 0

    .line 1
    iget-object p0, p0, Lu81;->zbh:Lk81;

    .line 2
    .line 3
    if-nez p0, :cond_0

    .line 4
    .line 5
    invoke-static {}, Lk81;->s()Lk81;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_0
    return-object p0
.end method

.method public final t()Lq81;
    .locals 0

    .line 1
    iget-object p0, p0, Lu81;->zbs:Lq81;

    .line 2
    .line 3
    if-nez p0, :cond_0

    .line 4
    .line 5
    invoke-static {}, Lq81;->o()Lq81;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_0
    return-object p0
.end method
