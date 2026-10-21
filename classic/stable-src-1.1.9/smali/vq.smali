.class public final enum Lvq;
.super Ljava/lang/Enum;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final enum j:Lvq;

.field public static final enum k:Lvq;

.field public static final enum l:Lvq;

.field public static final enum m:Lvq;

.field public static final enum n:Lvq;

.field public static final synthetic o:[Lvq;


# instance fields
.field public final c:Ljava/lang/Character;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 1
    new-instance v0, Lvq;

    .line 2
    .line 3
    const/16 v1, 0x22

    .line 4
    .line 5
    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    const-string v2, "DOUBLE_QUOTED"

    .line 10
    .line 11
    const/4 v3, 0x0

    .line 12
    invoke-direct {v0, v2, v3, v1}, Lvq;-><init>(Ljava/lang/String;ILjava/lang/Character;)V

    .line 13
    .line 14
    .line 15
    sput-object v0, Lvq;->j:Lvq;

    .line 16
    .line 17
    new-instance v1, Lvq;

    .line 18
    .line 19
    const/16 v2, 0x27

    .line 20
    .line 21
    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    const-string v3, "SINGLE_QUOTED"

    .line 26
    .line 27
    const/4 v4, 0x1

    .line 28
    invoke-direct {v1, v3, v4, v2}, Lvq;-><init>(Ljava/lang/String;ILjava/lang/Character;)V

    .line 29
    .line 30
    .line 31
    sput-object v1, Lvq;->k:Lvq;

    .line 32
    .line 33
    new-instance v2, Lvq;

    .line 34
    .line 35
    const/16 v3, 0x7c

    .line 36
    .line 37
    invoke-static {v3}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 38
    .line 39
    .line 40
    move-result-object v3

    .line 41
    const-string v4, "LITERAL"

    .line 42
    .line 43
    const/4 v5, 0x2

    .line 44
    invoke-direct {v2, v4, v5, v3}, Lvq;-><init>(Ljava/lang/String;ILjava/lang/Character;)V

    .line 45
    .line 46
    .line 47
    sput-object v2, Lvq;->l:Lvq;

    .line 48
    .line 49
    new-instance v3, Lvq;

    .line 50
    .line 51
    const/16 v4, 0x3e

    .line 52
    .line 53
    invoke-static {v4}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 54
    .line 55
    .line 56
    move-result-object v4

    .line 57
    const-string v5, "FOLDED"

    .line 58
    .line 59
    const/4 v6, 0x3

    .line 60
    invoke-direct {v3, v5, v6, v4}, Lvq;-><init>(Ljava/lang/String;ILjava/lang/Character;)V

    .line 61
    .line 62
    .line 63
    sput-object v3, Lvq;->m:Lvq;

    .line 64
    .line 65
    new-instance v4, Lvq;

    .line 66
    .line 67
    const/4 v5, 0x4

    .line 68
    const/4 v6, 0x0

    .line 69
    const-string v7, "PLAIN"

    .line 70
    .line 71
    invoke-direct {v4, v7, v5, v6}, Lvq;-><init>(Ljava/lang/String;ILjava/lang/Character;)V

    .line 72
    .line 73
    .line 74
    sput-object v4, Lvq;->n:Lvq;

    .line 75
    .line 76
    filled-new-array {v0, v1, v2, v3, v4}, [Lvq;

    .line 77
    .line 78
    .line 79
    move-result-object v0

    .line 80
    sput-object v0, Lvq;->o:[Lvq;

    .line 81
    .line 82
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/Character;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    iput-object p3, p0, Lvq;->c:Ljava/lang/Character;

    .line 5
    .line 6
    return-void
.end method

.method public static a(Ljava/lang/Character;)Lvq;
    .locals 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Character;->charValue()C

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/16 v1, 0x22

    .line 6
    .line 7
    if-eq v0, v1, :cond_3

    .line 8
    .line 9
    const/16 v1, 0x27

    .line 10
    .line 11
    if-eq v0, v1, :cond_2

    .line 12
    .line 13
    const/16 v1, 0x3e

    .line 14
    .line 15
    if-eq v0, v1, :cond_1

    .line 16
    .line 17
    const/16 v1, 0x7c

    .line 18
    .line 19
    if-ne v0, v1, :cond_0

    .line 20
    .line 21
    sget-object p0, Lvq;->l:Lvq;

    .line 22
    .line 23
    return-object p0

    .line 24
    :cond_0
    const-string v0, "Unknown scalar style character: "

    .line 25
    .line 26
    invoke-static {p0, v0}, Lw9;->h(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    const/4 p0, 0x0

    .line 30
    return-object p0

    .line 31
    :cond_1
    sget-object p0, Lvq;->m:Lvq;

    .line 32
    .line 33
    return-object p0

    .line 34
    :cond_2
    sget-object p0, Lvq;->k:Lvq;

    .line 35
    .line 36
    return-object p0

    .line 37
    :cond_3
    sget-object p0, Lvq;->j:Lvq;

    .line 38
    .line 39
    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lvq;
    .locals 1

    .line 1
    const-class v0, Lvq;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lvq;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Lvq;
    .locals 1

    .line 1
    sget-object v0, Lvq;->o:[Lvq;

    .line 2
    .line 3
    invoke-virtual {v0}, [Lvq;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lvq;

    .line 8
    .line 9
    return-object v0
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "Scalar style: \'"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lvq;->c:Ljava/lang/Character;

    .line 9
    .line 10
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const-string p0, "\'"

    .line 14
    .line 15
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    return-object p0
.end method
