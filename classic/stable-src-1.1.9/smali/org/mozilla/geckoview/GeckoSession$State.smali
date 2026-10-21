.class final enum Lorg/mozilla/geckoview/GeckoSession$State;
.super Ljava/lang/Enum;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lch0;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "State"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/mozilla/geckoview/GeckoSession$State;",
        ">;",
        "Lch0;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/mozilla/geckoview/GeckoSession$State;

.field public static final enum INITIAL:Lorg/mozilla/geckoview/GeckoSession$State;

.field public static final enum READY:Lorg/mozilla/geckoview/GeckoSession$State;


# instance fields
.field private final mRank:I


# direct methods
.method private static synthetic $values()[Lorg/mozilla/geckoview/GeckoSession$State;
    .locals 2

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoSession$State;->INITIAL:Lorg/mozilla/geckoview/GeckoSession$State;

    .line 2
    .line 3
    sget-object v1, Lorg/mozilla/geckoview/GeckoSession$State;->READY:Lorg/mozilla/geckoview/GeckoSession$State;

    .line 4
    .line 5
    filled-new-array {v0, v1}, [Lorg/mozilla/geckoview/GeckoSession$State;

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
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$State;

    .line 2
    .line 3
    const-string v1, "INITIAL"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v0, v1, v2, v2}, Lorg/mozilla/geckoview/GeckoSession$State;-><init>(Ljava/lang/String;II)V

    .line 7
    .line 8
    .line 9
    sput-object v0, Lorg/mozilla/geckoview/GeckoSession$State;->INITIAL:Lorg/mozilla/geckoview/GeckoSession$State;

    .line 10
    .line 11
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$State;

    .line 12
    .line 13
    const-string v1, "READY"

    .line 14
    .line 15
    const/4 v2, 0x1

    .line 16
    invoke-direct {v0, v1, v2, v2}, Lorg/mozilla/geckoview/GeckoSession$State;-><init>(Ljava/lang/String;II)V

    .line 17
    .line 18
    .line 19
    sput-object v0, Lorg/mozilla/geckoview/GeckoSession$State;->READY:Lorg/mozilla/geckoview/GeckoSession$State;

    .line 20
    .line 21
    invoke-static {}, Lorg/mozilla/geckoview/GeckoSession$State;->$values()[Lorg/mozilla/geckoview/GeckoSession$State;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    sput-object v0, Lorg/mozilla/geckoview/GeckoSession$State;->$VALUES:[Lorg/mozilla/geckoview/GeckoSession$State;

    .line 26
    .line 27
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    iput p3, p0, Lorg/mozilla/geckoview/GeckoSession$State;->mRank:I

    .line 5
    .line 6
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$State;
    .locals 1

    .line 1
    const-class v0, Lorg/mozilla/geckoview/GeckoSession$State;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lorg/mozilla/geckoview/GeckoSession$State;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Lorg/mozilla/geckoview/GeckoSession$State;
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoSession$State;->$VALUES:[Lorg/mozilla/geckoview/GeckoSession$State;

    .line 2
    .line 3
    invoke-virtual {v0}, [Lorg/mozilla/geckoview/GeckoSession$State;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lorg/mozilla/geckoview/GeckoSession$State;

    .line 8
    .line 9
    return-object v0
.end method


# virtual methods
.method public is(Lch0;)Z
    .locals 0

    .line 1
    if-ne p0, p1, :cond_0

    .line 2
    .line 3
    const/4 p0, 0x1

    .line 4
    return p0

    .line 5
    :cond_0
    const/4 p0, 0x0

    .line 6
    return p0
.end method

.method public isAtLeast(Lch0;)Z
    .locals 1

    .line 1
    instance-of v0, p1, Lorg/mozilla/geckoview/GeckoSession$State;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession$State;->mRank:I

    .line 6
    .line 7
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$State;

    .line 8
    .line 9
    iget p1, p1, Lorg/mozilla/geckoview/GeckoSession$State;->mRank:I

    .line 10
    .line 11
    if-lt p0, p1, :cond_0

    .line 12
    .line 13
    const/4 p0, 0x1

    .line 14
    return p0

    .line 15
    :cond_0
    const/4 p0, 0x0

    .line 16
    return p0
.end method
