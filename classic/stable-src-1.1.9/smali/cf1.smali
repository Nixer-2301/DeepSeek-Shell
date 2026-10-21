.class public final Lcf1;
.super Lgn1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field private static final zbd:Lcf1;


# instance fields
.field private zbA:Ltp1;

.field private zbB:Lpn1;

.field private zbC:Lmi1;

.field private zbD:Lbi1;

.field private zbE:Lgi1;

.field private zbF:Lcq1;

.field private zbG:Lv81;

.field private zbH:Lsm1;

.field private zbI:Ljava/lang/String;

.field private zbJ:Lak1;

.field private zbK:Lgl1;

.field private zbL:Lqb1;

.field private zbM:Lqb1;

.field private zbN:Lqb1;

.field private zbO:B

.field private zbe:I

.field private zbf:I

.field private zbg:J

.field private zbh:Lfh1;

.field private zbi:Lmi1;

.field private zbj:Lbi1;

.field private zbk:Lxh1;

.field private zbl:I

.field private zbm:Lh91;

.field private zbn:Lcm1;

.field private zbo:Lo91;

.field private zbp:Lji1;

.field private zbq:Lgg1;

.field private zbr:Laf1;

.field private zbs:Lqe1;

.field private zbt:Lzb1;

.field private zbu:Lsf1;

.field private zbv:Z

.field private zbw:Ljd1;

.field private zbx:Lwa1;

.field private zby:Lda1;

.field private zbz:Lzd1;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lcf1;

    .line 2
    .line 3
    invoke-direct {v0}, Lcf1;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcf1;->zbd:Lcf1;

    .line 7
    .line 8
    const-class v1, Lcf1;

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
    iput-byte v0, p0, Lcf1;->zbO:B

    .line 6
    .line 7
    sget-object v0, Lfo1;->l:Lfo1;

    .line 8
    .line 9
    iput-object v0, p0, Lcf1;->zbB:Lpn1;

    .line 10
    .line 11
    const-string v0, ""

    .line 12
    .line 13
    iput-object v0, p0, Lcf1;->zbI:Ljava/lang/String;

    .line 14
    .line 15
    return-void
.end method

.method public static o()Lcf1;
    .locals 1

    .line 1
    sget-object v0, Lcf1;->zbd:Lcf1;

    .line 2
    .line 3
    return-object v0
.end method

.method public static p([BLxm1;)Lcf1;
    .locals 1

    .line 1
    sget-object v0, Lcf1;->zbd:Lcf1;

    .line 2
    .line 3
    invoke-static {v0, p0, p1}, Ljn1;->m(Ljn1;[BLxm1;)Ljn1;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcf1;

    .line 8
    .line 9
    return-object p0
.end method


# virtual methods
.method public final i(ILjn1;)Ljava/lang/Object;
    .locals 39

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
    iput-byte v1, v0, Lcf1;->zbO:B

    .line 25
    .line 26
    const/4 v0, 0x0

    .line 27
    return-object v0

    .line 28
    :cond_1
    sget-object v0, Lcf1;->zbd:Lcf1;

    .line 29
    .line 30
    return-object v0

    .line 31
    :cond_2
    new-instance v0, Lf81;

    .line 32
    .line 33
    sget-object v1, Lcf1;->zbd:Lcf1;

    .line 34
    .line 35
    invoke-direct {v0, v1}, Ldn1;-><init>(Ljn1;)V

    .line 36
    .line 37
    .line 38
    return-object v0

    .line 39
    :cond_3
    new-instance v0, Lcf1;

    .line 40
    .line 41
    invoke-direct {v0}, Lcf1;-><init>()V

    .line 42
    .line 43
    .line 44
    return-object v0

    .line 45
    :cond_4
    sget-object v9, Ld81;->E:Ld81;

    .line 46
    .line 47
    const-string v37, "zbM"

    .line 48
    .line 49
    const-string v38, "zbN"

    .line 50
    .line 51
    const-string v1, "zbe"

    .line 52
    .line 53
    const-string v2, "zbf"

    .line 54
    .line 55
    const-string v3, "zbg"

    .line 56
    .line 57
    const-string v4, "zbh"

    .line 58
    .line 59
    const-string v5, "zbi"

    .line 60
    .line 61
    const-string v6, "zbj"

    .line 62
    .line 63
    const-string v7, "zbk"

    .line 64
    .line 65
    const-string v8, "zbl"

    .line 66
    .line 67
    const-string v10, "zbm"

    .line 68
    .line 69
    const-string v11, "zbn"

    .line 70
    .line 71
    const-string v12, "zbo"

    .line 72
    .line 73
    const-string v13, "zbp"

    .line 74
    .line 75
    const-string v14, "zbq"

    .line 76
    .line 77
    const-string v15, "zbu"

    .line 78
    .line 79
    const-string v16, "zbr"

    .line 80
    .line 81
    const-string v17, "zbt"

    .line 82
    .line 83
    const-string v18, "zbv"

    .line 84
    .line 85
    const-string v19, "zbw"

    .line 86
    .line 87
    const-string v20, "zbs"

    .line 88
    .line 89
    const-string v21, "zbx"

    .line 90
    .line 91
    const-string v22, "zby"

    .line 92
    .line 93
    const-string v23, "zbz"

    .line 94
    .line 95
    const-string v24, "zbA"

    .line 96
    .line 97
    const-string v25, "zbB"

    .line 98
    .line 99
    const-class v26, Ljf1;

    .line 100
    .line 101
    const-string v27, "zbE"

    .line 102
    .line 103
    const-string v28, "zbF"

    .line 104
    .line 105
    const-string v29, "zbC"

    .line 106
    .line 107
    const-string v30, "zbD"

    .line 108
    .line 109
    const-string v31, "zbG"

    .line 110
    .line 111
    const-string v32, "zbH"

    .line 112
    .line 113
    const-string v33, "zbI"

    .line 114
    .line 115
    const-string v34, "zbJ"

    .line 116
    .line 117
    const-string v35, "zbK"

    .line 118
    .line 119
    const-string v36, "zbL"

    .line 120
    .line 121
    filled-new-array/range {v1 .. v38}, [Ljava/lang/Object;

    .line 122
    .line 123
    .line 124
    move-result-object v0

    .line 125
    sget-object v1, Lcf1;->zbd:Lcf1;

    .line 126
    .line 127
    new-instance v2, Lgo1;

    .line 128
    .line 129
    const-string v3, "\u0001\"\u0000\u0002\u0001\'\"\u0000\u0001\t\u0001\u1002\u0000\u0002\u1009\u0001\u0003\u1409\u0002\u0004\u1009\u0003\u0005\u1009\u0004\u0006\u180c\u0005\u0007\u1409\u0006\u0008\u1409\u0007\t\u1409\u0008\n\u1009\t\u000b\u1409\n\u000c\u1009\u000e\r\u1009\u000b\u000e\u1009\r\u0010\u1007\u000f\u0011\u1009\u0010\u0012\u1009\u000c\u0013\u1409\u0011\u0014\u1009\u0012\u0015\u1409\u0013\u0016\u1009\u0014\u0018\u001b\u0019\u1009\u0017\u001a\u1009\u0018\u001b\u1409\u0015\u001e\u1009\u0016\u001f\u1409\u0019!\u1009\u001a\"\u1008\u001b#\u1009\u001c$\u1009\u001d%\u1009\u001e&\u1009\u001f\'\u1009 "

    .line 130
    .line 131
    invoke-direct {v2, v1, v3, v0}, Lgo1;-><init>(Llm1;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 132
    .line 133
    .line 134
    return-object v2

    .line 135
    :cond_5
    iget-byte v0, v0, Lcf1;->zbO:B

    .line 136
    .line 137
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 138
    .line 139
    .line 140
    move-result-object v0

    .line 141
    return-object v0
.end method

.method public final q()Lv81;
    .locals 0

    .line 1
    iget-object p0, p0, Lcf1;->zbG:Lv81;

    .line 2
    .line 3
    if-nez p0, :cond_0

    .line 4
    .line 5
    invoke-static {}, Lv81;->o()Lv81;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_0
    return-object p0
.end method
