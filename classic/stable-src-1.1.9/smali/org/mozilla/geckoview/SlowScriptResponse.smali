.class public final enum Lorg/mozilla/geckoview/SlowScriptResponse;
.super Ljava/lang/Enum;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/mozilla/geckoview/SlowScriptResponse;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/mozilla/geckoview/SlowScriptResponse;

.field public static final enum CONTINUE:Lorg/mozilla/geckoview/SlowScriptResponse;

.field public static final enum STOP:Lorg/mozilla/geckoview/SlowScriptResponse;


# direct methods
.method private static synthetic $values()[Lorg/mozilla/geckoview/SlowScriptResponse;
    .locals 2

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/SlowScriptResponse;->STOP:Lorg/mozilla/geckoview/SlowScriptResponse;

    .line 2
    .line 3
    sget-object v1, Lorg/mozilla/geckoview/SlowScriptResponse;->CONTINUE:Lorg/mozilla/geckoview/SlowScriptResponse;

    .line 4
    .line 5
    filled-new-array {v0, v1}, [Lorg/mozilla/geckoview/SlowScriptResponse;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/SlowScriptResponse;

    .line 2
    .line 3
    const-string v1, "STOP"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v0, v1, v2}, Lorg/mozilla/geckoview/SlowScriptResponse;-><init>(Ljava/lang/String;I)V

    .line 7
    .line 8
    .line 9
    sput-object v0, Lorg/mozilla/geckoview/SlowScriptResponse;->STOP:Lorg/mozilla/geckoview/SlowScriptResponse;

    .line 10
    .line 11
    new-instance v0, Lorg/mozilla/geckoview/SlowScriptResponse;

    .line 12
    .line 13
    const-string v1, "CONTINUE"

    .line 14
    .line 15
    const/4 v2, 0x1

    .line 16
    invoke-direct {v0, v1, v2}, Lorg/mozilla/geckoview/SlowScriptResponse;-><init>(Ljava/lang/String;I)V

    .line 17
    .line 18
    .line 19
    sput-object v0, Lorg/mozilla/geckoview/SlowScriptResponse;->CONTINUE:Lorg/mozilla/geckoview/SlowScriptResponse;

    .line 20
    .line 21
    invoke-static {}, Lorg/mozilla/geckoview/SlowScriptResponse;->$values()[Lorg/mozilla/geckoview/SlowScriptResponse;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    sput-object v0, Lorg/mozilla/geckoview/SlowScriptResponse;->$VALUES:[Lorg/mozilla/geckoview/SlowScriptResponse;

    .line 26
    .line 27
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/mozilla/geckoview/SlowScriptResponse;
    .locals 1

    .line 1
    const-class v0, Lorg/mozilla/geckoview/SlowScriptResponse;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lorg/mozilla/geckoview/SlowScriptResponse;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Lorg/mozilla/geckoview/SlowScriptResponse;
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/SlowScriptResponse;->$VALUES:[Lorg/mozilla/geckoview/SlowScriptResponse;

    .line 2
    .line 3
    invoke-virtual {v0}, [Lorg/mozilla/geckoview/SlowScriptResponse;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lorg/mozilla/geckoview/SlowScriptResponse;

    .line 8
    .line 9
    return-object v0
.end method
