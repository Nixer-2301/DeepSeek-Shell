.class public final enum Lz80;
.super Ljava/lang/Enum;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final enum c:Lz80;

.field public static final synthetic j:[Lz80;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lz80;

    .line 2
    .line 3
    sget-object v1, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    .line 4
    .line 5
    const-string v1, "WARNING"

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 9
    .line 10
    .line 11
    sput-object v0, Lz80;->c:Lz80;

    .line 12
    .line 13
    filled-new-array {v0}, [Lz80;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    sput-object v0, Lz80;->j:[Lz80;

    .line 18
    .line 19
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lz80;
    .locals 1

    .line 1
    const-class v0, Lz80;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lz80;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Lz80;
    .locals 1

    .line 1
    sget-object v0, Lz80;->j:[Lz80;

    .line 2
    .line 3
    invoke-virtual {v0}, [Lz80;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lz80;

    .line 8
    .line 9
    return-object v0
.end method
