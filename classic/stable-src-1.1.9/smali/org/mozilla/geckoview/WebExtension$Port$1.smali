.class Lorg/mozilla/geckoview/WebExtension$Port$1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lzd;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension$Port;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/WebExtension$Port;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/WebExtension$Port;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Port$1;->this$0:Lorg/mozilla/geckoview/WebExtension$Port;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 1

    .line 1
    const-string v0, "GeckoView:WebExtension:Disconnect"

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$Port$1;->this$0:Lorg/mozilla/geckoview/WebExtension$Port;

    .line 10
    .line 11
    invoke-static {p0, p3}, Lorg/mozilla/geckoview/WebExtension$Port;->a(Lorg/mozilla/geckoview/WebExtension$Port;Lorg/mozilla/gecko/util/EventCallback;)V

    .line 12
    .line 13
    .line 14
    return-void

    .line 15
    :cond_0
    const-string v0, "GeckoView:WebExtension:PortMessage"

    .line 16
    .line 17
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    move-result p1

    .line 21
    if-eqz p1, :cond_1

    .line 22
    .line 23
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$Port$1;->this$0:Lorg/mozilla/geckoview/WebExtension$Port;

    .line 24
    .line 25
    invoke-static {p0, p2, p3}, Lorg/mozilla/geckoview/WebExtension$Port;->b(Lorg/mozilla/geckoview/WebExtension$Port;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    .line 26
    .line 27
    .line 28
    :cond_1
    return-void
.end method
