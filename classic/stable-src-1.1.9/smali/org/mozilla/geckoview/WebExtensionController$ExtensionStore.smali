.class Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtensionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ExtensionStore"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore$Observer;
    }
.end annotation


# instance fields
.field private final mData:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation
.end field

.field private mObserver:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore$Observer;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/HashMap;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->mData:Ljava/util/Map;

    .line 10
    .line 11
    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    .line 12
    invoke-direct {p0}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;-><init>()V

    return-void
.end method

.method public static synthetic a(Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->lambda$get$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private synthetic lambda$get$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->mObserver:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore$Observer;

    .line 2
    .line 3
    invoke-interface {v0, p1}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore$Observer;->onNewExtension(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->mData:Ljava/util/Map;

    .line 8
    .line 9
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 10
    .line 11
    invoke-interface {p0, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    return-object p1
.end method


# virtual methods
.method public get(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->mData:Ljava/util/Map;

    .line 2
    .line 3
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lorg/mozilla/geckoview/WebExtension;

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0

    .line 16
    :cond_0
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 17
    .line 18
    const/4 v1, 0x1

    .line 19
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 20
    .line 21
    .line 22
    const-string v1, "extensionId"

    .line 23
    .line 24
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    const-string v1, "GeckoView:WebExtension:Get"

    .line 32
    .line 33
    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    new-instance v0, Lorg/mozilla/geckoview/c;

    .line 38
    .line 39
    const/4 v1, 0x4

    .line 40
    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/c;-><init>(Ljava/lang/Object;I)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    return-object p0
.end method

.method public remove(Ljava/lang/String;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->mData:Ljava/util/Map;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public setObserver(Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore$Observer;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->mObserver:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore$Observer;

    .line 2
    .line 3
    return-void
.end method

.method public update(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->mData:Ljava/util/Map;

    .line 2
    .line 3
    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    return-void
.end method
