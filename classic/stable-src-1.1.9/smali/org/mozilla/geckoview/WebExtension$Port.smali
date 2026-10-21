.class public Lorg/mozilla/geckoview/WebExtension$Port;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Port"
.end annotation


# instance fields
.field delegate:Lorg/mozilla/geckoview/WebExtension$PortDelegate;

.field disconnected:Z

.field final id:J

.field final mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

.field private mEventListener:Lzd;

.field mListenersRegistered:Z

.field public final name:Ljava/lang/String;

.field public final sender:Lorg/mozilla/geckoview/WebExtension$MessageSender;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 47
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->disconnected:Z

    .line 48
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mListenersRegistered:Z

    .line 49
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$Port$1;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtension$Port$1;-><init>(Lorg/mozilla/geckoview/WebExtension$Port;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventListener:Lzd;

    const-wide/16 v0, -0x1

    .line 50
    iput-wide v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->id:J

    const/4 v0, 0x0

    .line 51
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->delegate:Lorg/mozilla/geckoview/WebExtension$PortDelegate;

    .line 52
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->sender:Lorg/mozilla/geckoview/WebExtension$MessageSender;

    .line 53
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->name:Ljava/lang/String;

    .line 54
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;JLorg/mozilla/geckoview/WebExtension$MessageSender;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->disconnected:Z

    .line 6
    .line 7
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mListenersRegistered:Z

    .line 8
    .line 9
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$Port$1;

    .line 10
    .line 11
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtension$Port$1;-><init>(Lorg/mozilla/geckoview/WebExtension$Port;)V

    .line 12
    .line 13
    .line 14
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventListener:Lzd;

    .line 15
    .line 16
    iput-wide p2, p0, Lorg/mozilla/geckoview/WebExtension$Port;->id:J

    .line 17
    .line 18
    const/4 v0, 0x0

    .line 19
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->delegate:Lorg/mozilla/geckoview/WebExtension$PortDelegate;

    .line 20
    .line 21
    iput-object p4, p0, Lorg/mozilla/geckoview/WebExtension$Port;->sender:Lorg/mozilla/geckoview/WebExtension$MessageSender;

    .line 22
    .line 23
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Port;->name:Ljava/lang/String;

    .line 24
    .line 25
    new-instance p1, Ljava/lang/StringBuilder;

    .line 26
    .line 27
    const-string p4, "port:"

    .line 28
    .line 29
    invoke-direct {p1, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object p1

    .line 39
    invoke-static {p1}, Lorg/mozilla/gecko/EventDispatcher;->byName(Ljava/lang/String;)Lorg/mozilla/gecko/EventDispatcher;

    .line 40
    .line 41
    .line 42
    move-result-object p1

    .line 43
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 44
    .line 45
    return-void
.end method

.method public static bridge synthetic a(Lorg/mozilla/geckoview/WebExtension$Port;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtension$Port;->disconnectFromExtension(Lorg/mozilla/gecko/util/EventCallback;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic b(Lorg/mozilla/geckoview/WebExtension$Port;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/WebExtension$Port;->portMessage(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private disconnectFromExtension(Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    .line 1
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Port;->delegate:Lorg/mozilla/geckoview/WebExtension$PortDelegate;

    .line 2
    .line 3
    invoke-interface {p1, p0}, Lorg/mozilla/geckoview/WebExtension$PortDelegate;->onDisconnect(Lorg/mozilla/geckoview/WebExtension$Port;)V

    .line 4
    .line 5
    .line 6
    invoke-direct {p0}, Lorg/mozilla/geckoview/WebExtension$Port;->disconnected()V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method private disconnected()V
    .locals 1

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/WebExtension$Port;->unregisterListeners()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 5
    .line 6
    invoke-virtual {v0}, Lorg/mozilla/gecko/EventDispatcher;->shutdown()V

    .line 7
    .line 8
    .line 9
    const/4 v0, 0x1

    .line 10
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->disconnected:Z

    .line 11
    .line 12
    return-void
.end method

.method private portMessage(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 1

    .line 1
    :try_start_0
    invoke-virtual {p1}, Lorg/mozilla/gecko/util/GeckoBundle;->y()Lorg/json/JSONObject;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    const-string v0, "data"

    .line 6
    .line 7
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 11
    iget-object p2, p0, Lorg/mozilla/geckoview/WebExtension$Port;->delegate:Lorg/mozilla/geckoview/WebExtension$PortDelegate;

    .line 12
    .line 13
    invoke-interface {p2, p1, p0}, Lorg/mozilla/geckoview/WebExtension$PortDelegate;->onPortMessage(Ljava/lang/Object;Lorg/mozilla/geckoview/WebExtension$Port;)V

    .line 14
    .line 15
    .line 16
    return-void

    .line 17
    :catch_0
    move-exception p0

    .line 18
    invoke-interface {p2, p0}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 19
    .line 20
    .line 21
    return-void
.end method

.method private registerListeners()V
    .locals 4

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mListenersRegistered:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 7
    .line 8
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventListener:Lzd;

    .line 9
    .line 10
    const-string v2, "GeckoView:WebExtension:Disconnect"

    .line 11
    .line 12
    const-string v3, "GeckoView:WebExtension:PortMessage"

    .line 13
    .line 14
    filled-new-array {v2, v3}, [Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lzd;[Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    const/4 v0, 0x1

    .line 22
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mListenersRegistered:Z

    .line 23
    .line 24
    return-void
.end method

.method private unregisterListeners()V
    .locals 4

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mListenersRegistered:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 7
    .line 8
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventListener:Lzd;

    .line 9
    .line 10
    const-string v2, "GeckoView:WebExtension:Disconnect"

    .line 11
    .line 12
    const-string v3, "GeckoView:WebExtension:PortMessage"

    .line 13
    .line 14
    filled-new-array {v2, v3}, [Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->unregisterUiThreadListener(Lzd;[Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    const/4 v0, 0x0

    .line 22
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mListenersRegistered:Z

    .line 23
    .line 24
    return-void
.end method


# virtual methods
.method public disconnect()V
    .locals 4

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->disconnected:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 7
    .line 8
    const/4 v1, 0x1

    .line 9
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 10
    .line 11
    .line 12
    const-string v1, "portId"

    .line 13
    .line 14
    iget-wide v2, p0, Lorg/mozilla/geckoview/WebExtension$Port;->id:J

    .line 15
    .line 16
    invoke-virtual {v0, v2, v3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->t(JLjava/lang/String;)V

    .line 17
    .line 18
    .line 19
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 20
    .line 21
    const-string v2, "GeckoView:WebExtension:PortDisconnect"

    .line 22
    .line 23
    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 24
    .line 25
    .line 26
    invoke-direct {p0}, Lorg/mozilla/geckoview/WebExtension$Port;->disconnected()V

    .line 27
    .line 28
    .line 29
    return-void
.end method

.method public postMessage(Lorg/json/JSONObject;)V
    .locals 2

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 5
    .line 6
    .line 7
    :try_start_0
    const-string v1, "message"

    .line 8
    .line 9
    invoke-static {p1}, Lorg/mozilla/gecko/util/GeckoBundle;->b(Lorg/json/JSONObject;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->q(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 14
    .line 15
    .line 16
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 17
    .line 18
    const-string p1, "GeckoView:WebExtension:PortMessageFromApp"

    .line 19
    .line 20
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :catch_0
    move-exception p0

    .line 25
    invoke-static {p0}, Lky0;->f(Ljava/lang/Throwable;)V

    .line 26
    .line 27
    .line 28
    return-void
.end method

.method public setDelegate(Lorg/mozilla/geckoview/WebExtension$PortDelegate;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Port;->delegate:Lorg/mozilla/geckoview/WebExtension$PortDelegate;

    .line 2
    .line 3
    if-eqz p1, :cond_0

    .line 4
    .line 5
    invoke-direct {p0}, Lorg/mozilla/geckoview/WebExtension$Port;->registerListeners()V

    .line 6
    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/geckoview/WebExtension$Port;->unregisterListeners()V

    .line 10
    .line 11
    .line 12
    return-void
.end method
