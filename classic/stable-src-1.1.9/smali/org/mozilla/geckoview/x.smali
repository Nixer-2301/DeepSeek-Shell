.class public final synthetic Lorg/mozilla/geckoview/x;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic c:Lorg/mozilla/geckoview/WebExtensionController;

.field public final synthetic j:Ljava/lang/String;

.field public final synthetic k:Lorg/mozilla/geckoview/WebExtensionController$Message;

.field public final synthetic l:Lorg/mozilla/gecko/util/GeckoBundle;

.field public final synthetic m:Lorg/mozilla/gecko/util/EventCallback;

.field public final synthetic n:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/WebExtensionController;Ljava/lang/String;Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/x;->c:Lorg/mozilla/geckoview/WebExtensionController;

    .line 5
    .line 6
    iput-object p2, p0, Lorg/mozilla/geckoview/x;->j:Ljava/lang/String;

    .line 7
    .line 8
    iput-object p3, p0, Lorg/mozilla/geckoview/x;->k:Lorg/mozilla/geckoview/WebExtensionController$Message;

    .line 9
    .line 10
    iput-object p4, p0, Lorg/mozilla/geckoview/x;->l:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 11
    .line 12
    iput-object p5, p0, Lorg/mozilla/geckoview/x;->m:Lorg/mozilla/gecko/util/EventCallback;

    .line 13
    .line 14
    iput-object p6, p0, Lorg/mozilla/geckoview/x;->n:Lorg/mozilla/geckoview/GeckoSession;

    .line 15
    .line 16
    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 7

    .line 1
    iget-object v5, p0, Lorg/mozilla/geckoview/x;->n:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    move-object v6, p1

    .line 4
    check-cast v6, Lorg/mozilla/geckoview/WebExtension;

    .line 5
    .line 6
    iget-object v0, p0, Lorg/mozilla/geckoview/x;->c:Lorg/mozilla/geckoview/WebExtensionController;

    .line 7
    .line 8
    iget-object v1, p0, Lorg/mozilla/geckoview/x;->j:Ljava/lang/String;

    .line 9
    .line 10
    iget-object v2, p0, Lorg/mozilla/geckoview/x;->k:Lorg/mozilla/geckoview/WebExtensionController$Message;

    .line 11
    .line 12
    iget-object v3, p0, Lorg/mozilla/geckoview/x;->l:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 13
    .line 14
    iget-object v4, p0, Lorg/mozilla/geckoview/x;->m:Lorg/mozilla/gecko/util/EventCallback;

    .line 15
    .line 16
    invoke-static/range {v0 .. v6}, Lorg/mozilla/geckoview/WebExtensionController;->c(Lorg/mozilla/geckoview/WebExtensionController;Ljava/lang/String;Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebExtension;)V

    .line 17
    .line 18
    .line 19
    return-void
.end method
