.class final enum Lcom/tom_roush/fontbox/type1/Token$Kind;
.super Ljava/lang/Enum;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tom_roush/fontbox/type1/Token;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Kind"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/tom_roush/fontbox/type1/Token$Kind;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum c:Lcom/tom_roush/fontbox/type1/Token$Kind;

.field public static final enum j:Lcom/tom_roush/fontbox/type1/Token$Kind;

.field public static final enum k:Lcom/tom_roush/fontbox/type1/Token$Kind;

.field public static final enum l:Lcom/tom_roush/fontbox/type1/Token$Kind;

.field public static final enum m:Lcom/tom_roush/fontbox/type1/Token$Kind;

.field public static final enum n:Lcom/tom_roush/fontbox/type1/Token$Kind;

.field public static final enum o:Lcom/tom_roush/fontbox/type1/Token$Kind;

.field public static final enum p:Lcom/tom_roush/fontbox/type1/Token$Kind;

.field public static final enum q:Lcom/tom_roush/fontbox/type1/Token$Kind;

.field public static final enum r:Lcom/tom_roush/fontbox/type1/Token$Kind;

.field public static final enum s:Lcom/tom_roush/fontbox/type1/Token$Kind;

.field public static final enum t:Lcom/tom_roush/fontbox/type1/Token$Kind;

.field public static final synthetic u:[Lcom/tom_roush/fontbox/type1/Token$Kind;


# direct methods
.method static constructor <clinit>()V
    .locals 15

    .line 1
    new-instance v0, Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 2
    .line 3
    const-string v1, "NONE"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 7
    .line 8
    .line 9
    new-instance v1, Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 10
    .line 11
    const-string v2, "STRING"

    .line 12
    .line 13
    const/4 v3, 0x1

    .line 14
    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 15
    .line 16
    .line 17
    sput-object v1, Lcom/tom_roush/fontbox/type1/Token$Kind;->c:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 18
    .line 19
    new-instance v2, Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 20
    .line 21
    const-string v3, "NAME"

    .line 22
    .line 23
    const/4 v4, 0x2

    .line 24
    invoke-direct {v2, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 25
    .line 26
    .line 27
    sput-object v2, Lcom/tom_roush/fontbox/type1/Token$Kind;->j:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 28
    .line 29
    new-instance v3, Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 30
    .line 31
    const-string v4, "LITERAL"

    .line 32
    .line 33
    const/4 v5, 0x3

    .line 34
    invoke-direct {v3, v4, v5}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 35
    .line 36
    .line 37
    sput-object v3, Lcom/tom_roush/fontbox/type1/Token$Kind;->k:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 38
    .line 39
    new-instance v4, Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 40
    .line 41
    const-string v5, "REAL"

    .line 42
    .line 43
    const/4 v6, 0x4

    .line 44
    invoke-direct {v4, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 45
    .line 46
    .line 47
    sput-object v4, Lcom/tom_roush/fontbox/type1/Token$Kind;->l:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 48
    .line 49
    new-instance v5, Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 50
    .line 51
    const-string v6, "INTEGER"

    .line 52
    .line 53
    const/4 v7, 0x5

    .line 54
    invoke-direct {v5, v6, v7}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 55
    .line 56
    .line 57
    sput-object v5, Lcom/tom_roush/fontbox/type1/Token$Kind;->m:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 58
    .line 59
    new-instance v6, Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 60
    .line 61
    const-string v7, "START_ARRAY"

    .line 62
    .line 63
    const/4 v8, 0x6

    .line 64
    invoke-direct {v6, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 65
    .line 66
    .line 67
    sput-object v6, Lcom/tom_roush/fontbox/type1/Token$Kind;->n:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 68
    .line 69
    new-instance v7, Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 70
    .line 71
    const-string v8, "END_ARRAY"

    .line 72
    .line 73
    const/4 v9, 0x7

    .line 74
    invoke-direct {v7, v8, v9}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 75
    .line 76
    .line 77
    sput-object v7, Lcom/tom_roush/fontbox/type1/Token$Kind;->o:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 78
    .line 79
    new-instance v8, Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 80
    .line 81
    const-string v9, "START_PROC"

    .line 82
    .line 83
    const/16 v10, 0x8

    .line 84
    .line 85
    invoke-direct {v8, v9, v10}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 86
    .line 87
    .line 88
    sput-object v8, Lcom/tom_roush/fontbox/type1/Token$Kind;->p:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 89
    .line 90
    new-instance v9, Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 91
    .line 92
    const-string v10, "END_PROC"

    .line 93
    .line 94
    const/16 v11, 0x9

    .line 95
    .line 96
    invoke-direct {v9, v10, v11}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 97
    .line 98
    .line 99
    sput-object v9, Lcom/tom_roush/fontbox/type1/Token$Kind;->q:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 100
    .line 101
    new-instance v10, Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 102
    .line 103
    const-string v11, "START_DICT"

    .line 104
    .line 105
    const/16 v12, 0xa

    .line 106
    .line 107
    invoke-direct {v10, v11, v12}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 108
    .line 109
    .line 110
    sput-object v10, Lcom/tom_roush/fontbox/type1/Token$Kind;->r:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 111
    .line 112
    new-instance v11, Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 113
    .line 114
    const-string v12, "END_DICT"

    .line 115
    .line 116
    const/16 v13, 0xb

    .line 117
    .line 118
    invoke-direct {v11, v12, v13}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 119
    .line 120
    .line 121
    sput-object v11, Lcom/tom_roush/fontbox/type1/Token$Kind;->s:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 122
    .line 123
    new-instance v12, Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 124
    .line 125
    const-string v13, "CHARSTRING"

    .line 126
    .line 127
    const/16 v14, 0xc

    .line 128
    .line 129
    invoke-direct {v12, v13, v14}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 130
    .line 131
    .line 132
    sput-object v12, Lcom/tom_roush/fontbox/type1/Token$Kind;->t:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 133
    .line 134
    filled-new-array/range {v0 .. v12}, [Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 135
    .line 136
    .line 137
    move-result-object v0

    .line 138
    sput-object v0, Lcom/tom_roush/fontbox/type1/Token$Kind;->u:[Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 139
    .line 140
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/tom_roush/fontbox/type1/Token$Kind;
    .locals 1

    .line 1
    const-class v0, Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Lcom/tom_roush/fontbox/type1/Token$Kind;
    .locals 1

    .line 1
    sget-object v0, Lcom/tom_roush/fontbox/type1/Token$Kind;->u:[Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 2
    .line 3
    invoke-virtual {v0}, [Lcom/tom_roush/fontbox/type1/Token$Kind;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 8
    .line 9
    return-object v0
.end method
