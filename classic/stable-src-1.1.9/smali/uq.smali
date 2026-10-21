.class public final enum Luq;
.super Ljava/lang/Enum;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final enum j:Luq;

.field public static final enum k:Luq;

.field public static final enum l:Luq;

.field public static final synthetic m:[Luq;


# instance fields
.field public final c:Ljava/lang/Boolean;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 1
    new-instance v0, Luq;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 5
    .line 6
    const-string v3, "FLOW"

    .line 7
    .line 8
    invoke-direct {v0, v3, v2, v1}, Luq;-><init>(Ljava/lang/String;Ljava/lang/Boolean;I)V

    .line 9
    .line 10
    .line 11
    sput-object v0, Luq;->j:Luq;

    .line 12
    .line 13
    new-instance v1, Luq;

    .line 14
    .line 15
    const/4 v2, 0x1

    .line 16
    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 17
    .line 18
    const-string v4, "BLOCK"

    .line 19
    .line 20
    invoke-direct {v1, v4, v3, v2}, Luq;-><init>(Ljava/lang/String;Ljava/lang/Boolean;I)V

    .line 21
    .line 22
    .line 23
    sput-object v1, Luq;->k:Luq;

    .line 24
    .line 25
    new-instance v2, Luq;

    .line 26
    .line 27
    const/4 v3, 0x2

    .line 28
    const/4 v4, 0x0

    .line 29
    const-string v5, "AUTO"

    .line 30
    .line 31
    invoke-direct {v2, v5, v4, v3}, Luq;-><init>(Ljava/lang/String;Ljava/lang/Boolean;I)V

    .line 32
    .line 33
    .line 34
    sput-object v2, Luq;->l:Luq;

    .line 35
    .line 36
    filled-new-array {v0, v1, v2}, [Luq;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    sput-object v0, Luq;->m:[Luq;

    .line 41
    .line 42
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Boolean;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, Luq;->c:Ljava/lang/Boolean;

    .line 5
    .line 6
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Luq;
    .locals 1

    .line 1
    const-class v0, Luq;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Luq;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Luq;
    .locals 1

    .line 1
    sget-object v0, Luq;->m:[Luq;

    .line 2
    .line 3
    invoke-virtual {v0}, [Luq;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Luq;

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
    const-string v1, "Flow style: \'"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Luq;->c:Ljava/lang/Boolean;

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
