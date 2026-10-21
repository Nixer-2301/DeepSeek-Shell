.class Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtensionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MessageRecipient"
.end annotation


# instance fields
.field public final nativeApp:Ljava/lang/String;

.field public final session:Lorg/mozilla/geckoview/GeckoSession;

.field public final webExtensionId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;->webExtensionId:Ljava/lang/String;

    .line 5
    .line 6
    iput-object p2, p0, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;->nativeApp:Ljava/lang/String;

    .line 7
    .line 8
    iput-object p3, p0, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 9
    .line 10
    return-void
.end method

.method private static equals(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0

    .line 42
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 1
    instance-of v0, p1, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    return v1

    .line 7
    :cond_0
    check-cast p1, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;

    .line 8
    .line 9
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;->webExtensionId:Ljava/lang/String;

    .line 10
    .line 11
    iget-object v2, p1, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;->webExtensionId:Ljava/lang/String;

    .line 12
    .line 13
    invoke-static {v0, v2}, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-eqz v0, :cond_1

    .line 18
    .line 19
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;->nativeApp:Ljava/lang/String;

    .line 20
    .line 21
    iget-object v2, p1, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;->nativeApp:Ljava/lang/String;

    .line 22
    .line 23
    invoke-static {v0, v2}, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    if-eqz v0, :cond_1

    .line 28
    .line 29
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 30
    .line 31
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 32
    .line 33
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    move-result p0

    .line 37
    if-eqz p0, :cond_1

    .line 38
    .line 39
    const/4 p0, 0x1

    .line 40
    return p0

    .line 41
    :cond_1
    return v1
.end method

.method public hashCode()I
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;->webExtensionId:Ljava/lang/String;

    .line 2
    .line 3
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;->nativeApp:Ljava/lang/String;

    .line 4
    .line 5
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 6
    .line 7
    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-static {p0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    return p0
.end method
