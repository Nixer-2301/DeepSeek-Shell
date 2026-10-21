.class public final enum Lorg/mozilla/gecko/process/GeckoProcessType;
.super Ljava/lang/Enum;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/mozilla/gecko/process/GeckoProcessType;",
        ">;"
    }
.end annotation

.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/mozilla/gecko/process/GeckoProcessType;

.field public static final enum CONTENT:Lorg/mozilla/gecko/process/GeckoProcessType;

.field public static final enum CONTENT_ISOLATED:Lorg/mozilla/gecko/process/GeckoProcessType;

.field public static final enum CONTENT_ISOLATED_WITH_ZYGOTE:Lorg/mozilla/gecko/process/GeckoProcessType;

.field public static final enum FORKSERVER:Lorg/mozilla/gecko/process/GeckoProcessType;

.field public static final enum GMPLUGIN:Lorg/mozilla/gecko/process/GeckoProcessType;

.field public static final enum GPU:Lorg/mozilla/gecko/process/GeckoProcessType;

.field public static final enum IPDLUNITTEST:Lorg/mozilla/gecko/process/GeckoProcessType;

.field public static final enum OBSOLETE1:Lorg/mozilla/gecko/process/GeckoProcessType;

.field public static final enum OBSOLETE2:Lorg/mozilla/gecko/process/GeckoProcessType;

.field public static final enum PARENT:Lorg/mozilla/gecko/process/GeckoProcessType;

.field public static final enum RDD:Lorg/mozilla/gecko/process/GeckoProcessType;

.field public static final enum SOCKET:Lorg/mozilla/gecko/process/GeckoProcessType;

.field public static final enum UTILITY:Lorg/mozilla/gecko/process/GeckoProcessType;

.field public static final enum VR:Lorg/mozilla/gecko/process/GeckoProcessType;


# instance fields
.field private final mGeckoName:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lorg/mozilla/gecko/process/GeckoProcessType;
    .locals 14

    .line 1
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->PARENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 2
    .line 3
    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessType;->OBSOLETE1:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 4
    .line 5
    sget-object v2, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 6
    .line 7
    sget-object v3, Lorg/mozilla/gecko/process/GeckoProcessType;->IPDLUNITTEST:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 8
    .line 9
    sget-object v4, Lorg/mozilla/gecko/process/GeckoProcessType;->GMPLUGIN:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 10
    .line 11
    sget-object v5, Lorg/mozilla/gecko/process/GeckoProcessType;->GPU:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 12
    .line 13
    sget-object v6, Lorg/mozilla/gecko/process/GeckoProcessType;->VR:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 14
    .line 15
    sget-object v7, Lorg/mozilla/gecko/process/GeckoProcessType;->RDD:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 16
    .line 17
    sget-object v8, Lorg/mozilla/gecko/process/GeckoProcessType;->SOCKET:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 18
    .line 19
    sget-object v9, Lorg/mozilla/gecko/process/GeckoProcessType;->OBSOLETE2:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 20
    .line 21
    sget-object v10, Lorg/mozilla/gecko/process/GeckoProcessType;->FORKSERVER:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 22
    .line 23
    sget-object v11, Lorg/mozilla/gecko/process/GeckoProcessType;->UTILITY:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 24
    .line 25
    sget-object v12, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT_ISOLATED:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 26
    .line 27
    sget-object v13, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT_ISOLATED_WITH_ZYGOTE:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 28
    .line 29
    filled-new-array/range {v0 .. v13}, [Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 1
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const-string v2, "default"

    .line 5
    .line 6
    const-string v3, "PARENT"

    .line 7
    .line 8
    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 9
    .line 10
    .line 11
    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->PARENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 12
    .line 13
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 14
    .line 15
    const/4 v1, 0x1

    .line 16
    const-string v2, "plugin"

    .line 17
    .line 18
    const-string v3, "OBSOLETE1"

    .line 19
    .line 20
    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 21
    .line 22
    .line 23
    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->OBSOLETE1:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 24
    .line 25
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 26
    .line 27
    const/4 v1, 0x2

    .line 28
    const-string v2, "tab"

    .line 29
    .line 30
    const-string v3, "CONTENT"

    .line 31
    .line 32
    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 33
    .line 34
    .line 35
    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 36
    .line 37
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 38
    .line 39
    const/4 v1, 0x3

    .line 40
    const-string v2, "ipdlunittest"

    .line 41
    .line 42
    const-string v3, "IPDLUNITTEST"

    .line 43
    .line 44
    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 45
    .line 46
    .line 47
    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->IPDLUNITTEST:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 48
    .line 49
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 50
    .line 51
    const/4 v1, 0x4

    .line 52
    const-string v2, "gmplugin"

    .line 53
    .line 54
    const-string v3, "GMPLUGIN"

    .line 55
    .line 56
    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 57
    .line 58
    .line 59
    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->GMPLUGIN:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 60
    .line 61
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 62
    .line 63
    const/4 v1, 0x5

    .line 64
    const-string v2, "gpu"

    .line 65
    .line 66
    const-string v3, "GPU"

    .line 67
    .line 68
    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 69
    .line 70
    .line 71
    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->GPU:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 72
    .line 73
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 74
    .line 75
    const/4 v1, 0x6

    .line 76
    const-string v2, "vr"

    .line 77
    .line 78
    const-string v3, "VR"

    .line 79
    .line 80
    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 81
    .line 82
    .line 83
    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->VR:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 84
    .line 85
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 86
    .line 87
    const/4 v1, 0x7

    .line 88
    const-string v2, "rdd"

    .line 89
    .line 90
    const-string v3, "RDD"

    .line 91
    .line 92
    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 93
    .line 94
    .line 95
    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->RDD:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 96
    .line 97
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 98
    .line 99
    const/16 v1, 0x8

    .line 100
    .line 101
    const-string v2, "socket"

    .line 102
    .line 103
    const-string v3, "SOCKET"

    .line 104
    .line 105
    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 106
    .line 107
    .line 108
    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->SOCKET:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 109
    .line 110
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 111
    .line 112
    const/16 v1, 0x9

    .line 113
    .line 114
    const-string v2, "sandboxbroker"

    .line 115
    .line 116
    const-string v3, "OBSOLETE2"

    .line 117
    .line 118
    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 119
    .line 120
    .line 121
    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->OBSOLETE2:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 122
    .line 123
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 124
    .line 125
    const/16 v1, 0xa

    .line 126
    .line 127
    const-string v2, "forkserver"

    .line 128
    .line 129
    const-string v3, "FORKSERVER"

    .line 130
    .line 131
    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 132
    .line 133
    .line 134
    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->FORKSERVER:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 135
    .line 136
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 137
    .line 138
    const/16 v1, 0xb

    .line 139
    .line 140
    const-string v2, "utility"

    .line 141
    .line 142
    const-string v3, "UTILITY"

    .line 143
    .line 144
    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 145
    .line 146
    .line 147
    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->UTILITY:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 148
    .line 149
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 150
    .line 151
    const/16 v1, 0xc

    .line 152
    .line 153
    const-string v2, "isolatedTab"

    .line 154
    .line 155
    const-string v3, "CONTENT_ISOLATED"

    .line 156
    .line 157
    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 158
    .line 159
    .line 160
    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT_ISOLATED:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 161
    .line 162
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 163
    .line 164
    const/16 v1, 0xd

    .line 165
    .line 166
    const-string v2, "zygoteTab"

    .line 167
    .line 168
    const-string v3, "CONTENT_ISOLATED_WITH_ZYGOTE"

    .line 169
    .line 170
    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 171
    .line 172
    .line 173
    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT_ISOLATED_WITH_ZYGOTE:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 174
    .line 175
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoProcessType;->$values()[Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 176
    .line 177
    .line 178
    move-result-object v0

    .line 179
    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->$VALUES:[Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 180
    .line 181
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    iput-object p3, p0, Lorg/mozilla/gecko/process/GeckoProcessType;->mGeckoName:Ljava/lang/String;

    .line 5
    .line 6
    return-void
.end method

.method public static determineContentProcessType()Lorg/mozilla/gecko/process/GeckoProcessType;
    .locals 3

    .line 1
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->n:Lorg/mozilla/gecko/process/GeckoProcessManager;

    .line 2
    .line 3
    iget-boolean v1, v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->k:Z

    .line 4
    .line 5
    if-eqz v1, :cond_0

    .line 6
    .line 7
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 8
    .line 9
    const/16 v2, 0x1d

    .line 10
    .line 11
    if-lt v1, v2, :cond_0

    .line 12
    .line 13
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT_ISOLATED_WITH_ZYGOTE:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 14
    .line 15
    return-object v0

    .line 16
    :cond_0
    iget-boolean v0, v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->j:Z

    .line 17
    .line 18
    if-eqz v0, :cond_1

    .line 19
    .line 20
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT_ISOLATED:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 21
    .line 22
    return-object v0

    .line 23
    :cond_1
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 24
    .line 25
    return-object v0
.end method

.method private static fromInt(I)Lorg/mozilla/gecko/process/GeckoProcessType;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoProcessType;->values()[Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    aget-object p0, v0, p0

    .line 6
    .line 7
    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/mozilla/gecko/process/GeckoProcessType;
    .locals 1

    .line 1
    const-class v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Lorg/mozilla/gecko/process/GeckoProcessType;
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->$VALUES:[Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 2
    .line 3
    invoke-virtual {v0}, [Lorg/mozilla/gecko/process/GeckoProcessType;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 8
    .line 9
    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/process/GeckoProcessType;->mGeckoName:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method
