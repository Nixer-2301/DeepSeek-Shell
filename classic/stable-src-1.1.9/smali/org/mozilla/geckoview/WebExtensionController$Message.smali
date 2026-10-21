.class Lorg/mozilla/geckoview/WebExtensionController$Message;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtensionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Message"
.end annotation


# instance fields
.field final bundle:Lorg/mozilla/gecko/util/GeckoBundle;

.field final callback:Lorg/mozilla/gecko/util/EventCallback;

.field final event:Ljava/lang/String;

.field final session:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 5
    .line 6
    iput-object p3, p0, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 7
    .line 8
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController$Message;->event:Ljava/lang/String;

    .line 9
    .line 10
    iput-object p4, p0, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 11
    .line 12
    return-void
.end method
