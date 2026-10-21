.class public final enum Ldz;
.super Ljava/lang/Enum;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final enum j:Ldz;

.field public static final enum k:Ldz;

.field public static final enum l:Ldz;

.field public static final enum m:Ldz;

.field public static final enum n:Ldz;

.field public static final enum o:Ldz;

.field public static final enum p:Ldz;

.field public static final enum q:Ldz;

.field public static final enum r:Ldz;

.field public static final synthetic s:[Ldz;


# instance fields
.field public final c:S


# direct methods
.method static constructor <clinit>()V
    .locals 15

    .line 1
    new-instance v0, Ldz;

    .line 2
    .line 3
    const-string v1, "NONE"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v0, v1, v2, v2}, Ldz;-><init>(Ljava/lang/String;II)V

    .line 7
    .line 8
    .line 9
    sput-object v0, Ldz;->j:Ldz;

    .line 10
    .line 11
    new-instance v1, Ldz;

    .line 12
    .line 13
    const-string v2, "PORTRAIT_PRIMARY"

    .line 14
    .line 15
    const/4 v3, 0x1

    .line 16
    invoke-direct {v1, v2, v3, v3}, Ldz;-><init>(Ljava/lang/String;II)V

    .line 17
    .line 18
    .line 19
    sput-object v1, Ldz;->k:Ldz;

    .line 20
    .line 21
    new-instance v2, Ldz;

    .line 22
    .line 23
    const-string v3, "PORTRAIT_SECONDARY"

    .line 24
    .line 25
    const/4 v4, 0x2

    .line 26
    invoke-direct {v2, v3, v4, v4}, Ldz;-><init>(Ljava/lang/String;II)V

    .line 27
    .line 28
    .line 29
    sput-object v2, Ldz;->l:Ldz;

    .line 30
    .line 31
    new-instance v3, Ldz;

    .line 32
    .line 33
    iget-short v4, v1, Ldz;->c:S

    .line 34
    .line 35
    iget-short v5, v2, Ldz;->c:S

    .line 36
    .line 37
    or-int v6, v4, v5

    .line 38
    .line 39
    const-string v7, "PORTRAIT"

    .line 40
    .line 41
    const/4 v8, 0x3

    .line 42
    invoke-direct {v3, v7, v8, v6}, Ldz;-><init>(Ljava/lang/String;II)V

    .line 43
    .line 44
    .line 45
    sput-object v3, Ldz;->m:Ldz;

    .line 46
    .line 47
    move v6, v4

    .line 48
    new-instance v4, Ldz;

    .line 49
    .line 50
    const-string v7, "LANDSCAPE_PRIMARY"

    .line 51
    .line 52
    const/4 v8, 0x4

    .line 53
    invoke-direct {v4, v7, v8, v8}, Ldz;-><init>(Ljava/lang/String;II)V

    .line 54
    .line 55
    .line 56
    sput-object v4, Ldz;->n:Ldz;

    .line 57
    .line 58
    move v7, v5

    .line 59
    new-instance v5, Ldz;

    .line 60
    .line 61
    const-string v8, "LANDSCAPE_SECONDARY"

    .line 62
    .line 63
    const/4 v9, 0x5

    .line 64
    const/16 v10, 0x8

    .line 65
    .line 66
    invoke-direct {v5, v8, v9, v10}, Ldz;-><init>(Ljava/lang/String;II)V

    .line 67
    .line 68
    .line 69
    sput-object v5, Ldz;->o:Ldz;

    .line 70
    .line 71
    move v8, v6

    .line 72
    new-instance v6, Ldz;

    .line 73
    .line 74
    iget-short v9, v4, Ldz;->c:S

    .line 75
    .line 76
    iget-short v11, v5, Ldz;->c:S

    .line 77
    .line 78
    or-int v12, v9, v11

    .line 79
    .line 80
    const-string v13, "LANDSCAPE"

    .line 81
    .line 82
    const/4 v14, 0x6

    .line 83
    invoke-direct {v6, v13, v14, v12}, Ldz;-><init>(Ljava/lang/String;II)V

    .line 84
    .line 85
    .line 86
    sput-object v6, Ldz;->p:Ldz;

    .line 87
    .line 88
    move v12, v7

    .line 89
    new-instance v7, Ldz;

    .line 90
    .line 91
    or-int/2addr v8, v12

    .line 92
    or-int/2addr v8, v9

    .line 93
    or-int/2addr v8, v11

    .line 94
    const-string v9, "ANY"

    .line 95
    .line 96
    const/4 v11, 0x7

    .line 97
    invoke-direct {v7, v9, v11, v8}, Ldz;-><init>(Ljava/lang/String;II)V

    .line 98
    .line 99
    .line 100
    sput-object v7, Ldz;->q:Ldz;

    .line 101
    .line 102
    new-instance v8, Ldz;

    .line 103
    .line 104
    const-string v9, "DEFAULT"

    .line 105
    .line 106
    const/16 v11, 0x10

    .line 107
    .line 108
    invoke-direct {v8, v9, v10, v11}, Ldz;-><init>(Ljava/lang/String;II)V

    .line 109
    .line 110
    .line 111
    sput-object v8, Ldz;->r:Ldz;

    .line 112
    .line 113
    filled-new-array/range {v0 .. v8}, [Ldz;

    .line 114
    .line 115
    .line 116
    move-result-object v0

    .line 117
    sput-object v0, Ldz;->s:[Ldz;

    .line 118
    .line 119
    invoke-static {}, Ldz;->values()[Ldz;

    .line 120
    .line 121
    .line 122
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    int-to-short p1, p3

    .line 5
    iput-short p1, p0, Ldz;->c:S

    .line 6
    .line 7
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ldz;
    .locals 1

    .line 1
    const-class v0, Ldz;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Ldz;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Ldz;
    .locals 1

    .line 1
    sget-object v0, Ldz;->s:[Ldz;

    .line 2
    .line 3
    invoke-virtual {v0}, [Ldz;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Ldz;

    .line 8
    .line 9
    return-object v0
.end method
