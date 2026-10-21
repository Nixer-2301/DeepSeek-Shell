.class public Lorg/mozilla/geckoview/WebPushController;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/WebPushController$EventListener;
    }
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "WebPushController"


# instance fields
.field private mDelegate:Lorg/mozilla/geckoview/WebPushDelegate;

.field private mEventListener:Lzd;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lorg/mozilla/geckoview/WebPushController$EventListener;

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/WebPushController$EventListener;-><init>(Lorg/mozilla/geckoview/WebPushController;I)V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Lorg/mozilla/geckoview/WebPushController;->mEventListener:Lzd;

    .line 11
    .line 12
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    iget-object p0, p0, Lorg/mozilla/geckoview/WebPushController;->mEventListener:Lzd;

    .line 17
    .line 18
    const-string v1, "GeckoView:PushUnsubscribe"

    .line 19
    .line 20
    const-string v2, "GeckoView:PushGetSubscription"

    .line 21
    .line 22
    const-string v3, "GeckoView:PushSubscribe"

    .line 23
    .line 24
    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    invoke-virtual {v0, p0, v1}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lzd;[Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    return-void
.end method

.method public static synthetic a(Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/WebPushController;->lambda$onPushEvent$1(Ljava/lang/Throwable;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic b(Ljava/lang/String;[BLjava/lang/Void;)V
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Lorg/mozilla/geckoview/WebPushController;->lambda$onPushEvent$0(Ljava/lang/String;[BLjava/lang/Void;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic c(Lorg/mozilla/geckoview/WebPushController;)Lorg/mozilla/geckoview/WebPushDelegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebPushController;->mDelegate:Lorg/mozilla/geckoview/WebPushDelegate;

    .line 2
    .line 3
    return-object p0
.end method

.method private static synthetic lambda$onPushEvent$0(Ljava/lang/String;[BLjava/lang/Void;)V
    .locals 1

    .line 1
    new-instance p2, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v0, 0x2

    .line 4
    invoke-direct {p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v0, "scope"

    .line 8
    .line 9
    invoke-virtual {p2, v0, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    const-string p0, "data"

    .line 13
    .line 14
    invoke-static {p1}, Lorg/mozilla/geckoview/Base64Utils;->encode([B)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    invoke-virtual {p2, p0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    const-string p1, "GeckoView:PushEvent"

    .line 26
    .line 27
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 28
    .line 29
    .line 30
    return-void
.end method

.method private static synthetic lambda$onPushEvent$1(Ljava/lang/Throwable;)V
    .locals 2

    .line 1
    const-string v0, "WebPushController"

    .line 2
    .line 3
    const-string v1, "Unable to deliver Web Push message"

    .line 4
    .line 5
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public getDelegate()Lorg/mozilla/geckoview/WebPushDelegate;
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/WebPushController;->mDelegate:Lorg/mozilla/geckoview/WebPushDelegate;

    .line 5
    .line 6
    return-object p0
.end method

.method public onPushEvent(Ljava/lang/String;)V
    .locals 1

    .line 28
    invoke-static {}, Lux0;->c()V

    const/4 v0, 0x0

    .line 29
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/geckoview/WebPushController;->onPushEvent(Ljava/lang/String;[B)V

    return-void
.end method

.method public onPushEvent(Ljava/lang/String;[B)V
    .locals 2

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    sget-object p0, Lorg/mozilla/gecko/GeckoThread$State;->JNI_READY:Lorg/mozilla/gecko/GeckoThread$State;

    .line 5
    .line 6
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoThread;->j(Lorg/mozilla/gecko/GeckoThread$State;)Lorg/mozilla/gecko/i;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    new-instance v0, Lqm;

    .line 11
    .line 12
    const/16 v1, 0xa

    .line 13
    .line 14
    invoke-direct {v0, v1, p1, p2}, Lqm;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 15
    .line 16
    .line 17
    new-instance p1, Ls31;

    .line 18
    .line 19
    const/16 p2, 0xf

    .line 20
    .line 21
    invoke-direct {p1, p2}, Ls31;-><init>(I)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 25
    .line 26
    .line 27
    return-void
.end method

.method public onSubscriptionChanged(Ljava/lang/String;)V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    new-instance p0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 5
    .line 6
    const/4 v0, 0x1

    .line 7
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 8
    .line 9
    .line 10
    const-string v0, "scope"

    .line 11
    .line 12
    invoke-virtual {p0, v0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    const-string v0, "GeckoView:PushSubscriptionChanged"

    .line 20
    .line 21
    invoke-virtual {p1, v0, p0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 22
    .line 23
    .line 24
    return-void
.end method

.method public setDelegate(Lorg/mozilla/geckoview/WebPushDelegate;)V
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/WebPushController;->mDelegate:Lorg/mozilla/geckoview/WebPushDelegate;

    .line 5
    .line 6
    return-void
.end method
