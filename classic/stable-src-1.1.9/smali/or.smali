.class public final enum Lor;
.super Ljava/lang/Enum;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lr3;


# static fields
.field public static final enum j:Lor;

.field public static final enum k:Lor;

.field public static final enum l:Lor;

.field public static final enum m:Lor;

.field public static final enum n:Lor;

.field public static final synthetic o:[Lor;


# instance fields
.field public final c:I


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 1
    new-instance v0, Lor;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/16 v2, -0x104

    .line 5
    .line 6
    const-string v3, "ED256"

    .line 7
    .line 8
    invoke-direct {v0, v3, v1, v2}, Lor;-><init>(Ljava/lang/String;II)V

    .line 9
    .line 10
    .line 11
    sput-object v0, Lor;->j:Lor;

    .line 12
    .line 13
    new-instance v1, Lor;

    .line 14
    .line 15
    const/4 v2, 0x1

    .line 16
    const/16 v3, -0x105

    .line 17
    .line 18
    const-string v4, "ED512"

    .line 19
    .line 20
    invoke-direct {v1, v4, v2, v3}, Lor;-><init>(Ljava/lang/String;II)V

    .line 21
    .line 22
    .line 23
    sput-object v1, Lor;->k:Lor;

    .line 24
    .line 25
    new-instance v2, Lor;

    .line 26
    .line 27
    const/4 v3, 0x2

    .line 28
    const/4 v4, -0x8

    .line 29
    const-string v5, "ED25519"

    .line 30
    .line 31
    invoke-direct {v2, v5, v3, v4}, Lor;-><init>(Ljava/lang/String;II)V

    .line 32
    .line 33
    .line 34
    new-instance v3, Lor;

    .line 35
    .line 36
    const/4 v4, 0x3

    .line 37
    const/4 v5, -0x7

    .line 38
    const-string v6, "ES256"

    .line 39
    .line 40
    invoke-direct {v3, v6, v4, v5}, Lor;-><init>(Ljava/lang/String;II)V

    .line 41
    .line 42
    .line 43
    sput-object v3, Lor;->l:Lor;

    .line 44
    .line 45
    new-instance v4, Lor;

    .line 46
    .line 47
    const/4 v5, 0x4

    .line 48
    const/16 v6, -0x19

    .line 49
    .line 50
    const-string v7, "ECDH_HKDF_256"

    .line 51
    .line 52
    invoke-direct {v4, v7, v5, v6}, Lor;-><init>(Ljava/lang/String;II)V

    .line 53
    .line 54
    .line 55
    new-instance v5, Lor;

    .line 56
    .line 57
    const/4 v6, 0x5

    .line 58
    const/16 v7, -0x23

    .line 59
    .line 60
    const-string v8, "ES384"

    .line 61
    .line 62
    invoke-direct {v5, v8, v6, v7}, Lor;-><init>(Ljava/lang/String;II)V

    .line 63
    .line 64
    .line 65
    sput-object v5, Lor;->m:Lor;

    .line 66
    .line 67
    new-instance v6, Lor;

    .line 68
    .line 69
    const/4 v7, 0x6

    .line 70
    const/16 v8, -0x24

    .line 71
    .line 72
    const-string v9, "ES512"

    .line 73
    .line 74
    invoke-direct {v6, v9, v7, v8}, Lor;-><init>(Ljava/lang/String;II)V

    .line 75
    .line 76
    .line 77
    sput-object v6, Lor;->n:Lor;

    .line 78
    .line 79
    filled-new-array/range {v0 .. v6}, [Lor;

    .line 80
    .line 81
    .line 82
    move-result-object v0

    .line 83
    sput-object v0, Lor;->o:[Lor;

    .line 84
    .line 85
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    iput p3, p0, Lor;->c:I

    .line 5
    .line 6
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lor;
    .locals 1

    .line 1
    const-class v0, Lor;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lor;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Lor;
    .locals 1

    .line 1
    sget-object v0, Lor;->o:[Lor;

    .line 2
    .line 3
    invoke-virtual {v0}, [Lor;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lor;

    .line 8
    .line 9
    return-object v0
.end method


# virtual methods
.method public final a()I
    .locals 0

    .line 1
    iget p0, p0, Lor;->c:I

    .line 2
    .line 3
    return p0
.end method
