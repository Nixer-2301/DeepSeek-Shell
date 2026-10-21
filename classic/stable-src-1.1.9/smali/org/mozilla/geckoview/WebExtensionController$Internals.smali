.class Lorg/mozilla/geckoview/WebExtensionController$Internals;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lzd;
.implements Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore$Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtensionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Internals"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/WebExtensionController;


# direct methods
.method private constructor <init>(Lorg/mozilla/geckoview/WebExtensionController;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController$Internals;->this$0:Lorg/mozilla/geckoview/WebExtensionController;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public synthetic constructor <init>(Lorg/mozilla/geckoview/WebExtensionController;I)V
    .locals 0

    .line 7
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController$Internals;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 1

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController$Internals;->this$0:Lorg/mozilla/geckoview/WebExtensionController;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    invoke-virtual {p0, p1, p2, p3, v0}, Lorg/mozilla/geckoview/WebExtensionController;->handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public onNewExtension(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController$Internals;->this$0:Lorg/mozilla/geckoview/WebExtensionController;

    .line 2
    .line 3
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    .line 4
    .line 5
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method
