.class public final enum Lyx;
.super Ljava/lang/Enum;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final enum c:Lyx;

.field public static final enum j:Lyx;

.field public static final enum k:Lyx;

.field public static final synthetic l:[Lyx;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 1
    new-instance v0, Lyx;

    .line 2
    .line 3
    const-string v1, "PLAY_STATE_PREPARING"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 7
    .line 8
    .line 9
    sput-object v0, Lyx;->c:Lyx;

    .line 10
    .line 11
    new-instance v1, Lyx;

    .line 12
    .line 13
    const-string v2, "PLAY_STATE_PAUSED"

    .line 14
    .line 15
    const/4 v3, 0x1

    .line 16
    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 17
    .line 18
    .line 19
    sput-object v1, Lyx;->j:Lyx;

    .line 20
    .line 21
    new-instance v2, Lyx;

    .line 22
    .line 23
    const-string v3, "PLAY_STATE_PLAYING"

    .line 24
    .line 25
    const/4 v4, 0x2

    .line 26
    invoke-direct {v2, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 27
    .line 28
    .line 29
    sput-object v2, Lyx;->k:Lyx;

    .line 30
    .line 31
    filled-new-array {v0, v1, v2}, [Lyx;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    sput-object v0, Lyx;->l:[Lyx;

    .line 36
    .line 37
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lyx;
    .locals 1

    .line 1
    const-class v0, Lyx;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lyx;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Lyx;
    .locals 1

    .line 1
    sget-object v0, Lyx;->l:[Lyx;

    .line 2
    .line 3
    invoke-virtual {v0}, [Lyx;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lyx;

    .line 8
    .line 9
    return-object v0
.end method
