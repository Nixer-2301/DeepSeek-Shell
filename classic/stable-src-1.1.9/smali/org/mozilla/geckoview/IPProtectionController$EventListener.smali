.class Lorg/mozilla/geckoview/IPProtectionController$EventListener;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lzd;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/IPProtectionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "EventListener"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/IPProtectionController;


# direct methods
.method private constructor <init>(Lorg/mozilla/geckoview/IPProtectionController;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->this$0:Lorg/mozilla/geckoview/IPProtectionController;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public synthetic constructor <init>(Lorg/mozilla/geckoview/IPProtectionController;I)V
    .locals 0

    .line 7
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;-><init>(Lorg/mozilla/geckoview/IPProtectionController;)V

    return-void
.end method

.method public static synthetic a(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/IPProtectionController$Delegate;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->lambda$handleMessage$0(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/IPProtectionController$Delegate;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic b(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->lambda$handleMessage$6(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic c(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/IPProtectionController$Delegate;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->lambda$handleMessage$3(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/IPProtectionController$Delegate;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic d(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/IPProtectionController$Delegate;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->lambda$handleMessage$2(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/IPProtectionController$Delegate;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic e(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->lambda$handleMessage$4(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic f(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/IPProtectionController$Delegate;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->lambda$handleMessage$1(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/IPProtectionController$Delegate;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic g(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->lambda$handleMessage$7(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic h(Ljava/lang/Void;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->lambda$handleMessage$5(Ljava/lang/Void;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private static lambda$handleMessage$0(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/IPProtectionController$Delegate;)V
    .locals 2

    .line 1
    const-string v0, "state"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    invoke-static {p0}, Lorg/mozilla/geckoview/IPProtectionController;->i(Ljava/lang/String;)I

    .line 9
    .line 10
    .line 11
    move-result p0

    .line 12
    invoke-interface {p1, p0}, Lorg/mozilla/geckoview/IPProtectionController$Delegate;->onServiceStateChanged(I)V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method private static synthetic lambda$handleMessage$1(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/IPProtectionController$Delegate;)V
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/IPProtectionController$ProxyState;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/IPProtectionController$ProxyState;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 4
    .line 5
    .line 6
    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/IPProtectionController$Delegate;->onProxyStateChanged(Lorg/mozilla/geckoview/IPProtectionController$ProxyState;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method private static synthetic lambda$handleMessage$2(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/IPProtectionController$Delegate;)V
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/IPProtectionController$UsageInfo;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/IPProtectionController$UsageInfo;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 4
    .line 5
    .line 6
    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/IPProtectionController$Delegate;->onUsageChanged(Lorg/mozilla/geckoview/IPProtectionController$UsageInfo;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method private static synthetic lambda$handleMessage$3(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/IPProtectionController$Delegate;)V
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/IPProtectionController;->h(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-interface {p1, p0}, Lorg/mozilla/geckoview/IPProtectionController$Delegate;->onCountryListChanged(Ljava/util/List;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method private static synthetic lambda$handleMessage$4(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 2

    .line 1
    if-eqz p0, :cond_0

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 10
    .line 11
    const/4 v1, 0x1

    .line 12
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 13
    .line 14
    .line 15
    const-string v1, "token"

    .line 16
    .line 17
    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    return-object v0

    .line 21
    :cond_0
    const-string p0, "login_needed"

    .line 22
    .line 23
    invoke-static {p0}, Loy;->h(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    const/4 p0, 0x0

    .line 27
    return-object p0
.end method

.method private static synthetic lambda$handleMessage$5(Ljava/lang/Void;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    const-string v0, "GeckoView:IPProtection:GPI:WarmUpCompleted"

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 9
    .line 10
    .line 11
    return-object v1
.end method

.method private static synthetic lambda$handleMessage$6(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2

    .line 1
    const-string v0, "IPProtectionController"

    .line 2
    .line 3
    const-string v1, "GPI warm-up failed"

    .line 4
    .line 5
    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 6
    .line 7
    .line 8
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    const-string v0, "GeckoView:IPProtection:GPI:WarmUpFailed"

    .line 13
    .line 14
    const/4 v1, 0x0

    .line 15
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 16
    .line 17
    .line 18
    return-object v1
.end method

.method private static synthetic lambda$handleMessage$7(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 2

    .line 1
    if-eqz p0, :cond_0

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 10
    .line 11
    const/4 v1, 0x1

    .line 12
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 13
    .line 14
    .line 15
    const-string v1, "token"

    .line 16
    .line 17
    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    return-object v0

    .line 21
    :cond_0
    const-string p0, "no_gpi_token"

    .line 22
    .line 23
    invoke-static {p0}, Loy;->h(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    const/4 p0, 0x0

    .line 27
    return-object p0
.end method

.method private tryAuthProvider(Ljava/lang/String;Lorg/mozilla/gecko/util/EventCallback;)Lorg/mozilla/geckoview/IPProtectionController$AuthProvider;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->this$0:Lorg/mozilla/geckoview/IPProtectionController;

    .line 2
    .line 3
    invoke-static {v0}, Lorg/mozilla/geckoview/IPProtectionController;->e(Lorg/mozilla/geckoview/IPProtectionController;)Lorg/mozilla/geckoview/IPProtectionController$AuthProvider;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    new-instance p0, Ljava/lang/StringBuilder;

    .line 10
    .line 11
    const-string v0, "Received event "

    .line 12
    .line 13
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    const-string p1, " but no auth provider is set"

    .line 20
    .line 21
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    const-string p1, "IPProtectionController"

    .line 29
    .line 30
    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 31
    .line 32
    .line 33
    const-string p0, "no_auth_provider"

    .line 34
    .line 35
    invoke-interface {p2, p0}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 36
    .line 37
    .line 38
    const/4 p0, 0x0

    .line 39
    return-object p0

    .line 40
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->this$0:Lorg/mozilla/geckoview/IPProtectionController;

    .line 41
    .line 42
    invoke-static {p0}, Lorg/mozilla/geckoview/IPProtectionController;->e(Lorg/mozilla/geckoview/IPProtectionController;)Lorg/mozilla/geckoview/IPProtectionController$AuthProvider;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    return-object p0
.end method

.method private tryGpiProvider(Ljava/lang/String;Lorg/mozilla/gecko/util/EventCallback;)Lorg/mozilla/geckoview/IPProtectionController$GpiProvider;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->this$0:Lorg/mozilla/geckoview/IPProtectionController;

    .line 2
    .line 3
    invoke-static {v0}, Lorg/mozilla/geckoview/IPProtectionController;->g(Lorg/mozilla/geckoview/IPProtectionController;)Lorg/mozilla/geckoview/IPProtectionController$GpiProvider;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    new-instance p0, Ljava/lang/StringBuilder;

    .line 10
    .line 11
    const-string v0, "Received event "

    .line 12
    .line 13
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    const-string p1, " but no GPI provider is set"

    .line 20
    .line 21
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    const-string p1, "IPProtectionController"

    .line 29
    .line 30
    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 31
    .line 32
    .line 33
    const-string p0, "no_gpi_provider"

    .line 34
    .line 35
    invoke-interface {p2, p0}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 36
    .line 37
    .line 38
    const/4 p0, 0x0

    .line 39
    return-object p0

    .line 40
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->this$0:Lorg/mozilla/geckoview/IPProtectionController;

    .line 41
    .line 42
    invoke-static {p0}, Lorg/mozilla/geckoview/IPProtectionController;->g(Lorg/mozilla/geckoview/IPProtectionController;)Lorg/mozilla/geckoview/IPProtectionController$GpiProvider;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    return-object p0
.end method

.method private withDelegate(Ljava/lang/String;Ljava/util/function/Consumer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/function/Consumer<",
            "Lorg/mozilla/geckoview/IPProtectionController$Delegate;",
            ">;)V"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->this$0:Lorg/mozilla/geckoview/IPProtectionController;

    .line 2
    .line 3
    invoke-static {v0}, Lorg/mozilla/geckoview/IPProtectionController;->f(Lorg/mozilla/geckoview/IPProtectionController;)Lorg/mozilla/geckoview/IPProtectionController$Delegate;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    new-instance p0, Ljava/lang/StringBuilder;

    .line 10
    .line 11
    const-string p2, "Received event "

    .line 12
    .line 13
    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    const-string p1, " but no delegate is set"

    .line 20
    .line 21
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    const-string p1, "IPProtectionController"

    .line 29
    .line 30
    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 31
    .line 32
    .line 33
    return-void

    .line 34
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->this$0:Lorg/mozilla/geckoview/IPProtectionController;

    .line 35
    .line 36
    invoke-static {p0}, Lorg/mozilla/geckoview/IPProtectionController;->f(Lorg/mozilla/geckoview/IPProtectionController;)Lorg/mozilla/geckoview/IPProtectionController$Delegate;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    invoke-interface {p2, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 41
    .line 42
    .line 43
    return-void
.end method


# virtual methods
.method public handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 6

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    const/4 v1, 0x3

    .line 9
    const/4 v2, 0x2

    .line 10
    const/4 v3, 0x1

    .line 11
    const/4 v4, 0x0

    .line 12
    const/4 v5, -0x1

    .line 13
    sparse-switch v0, :sswitch_data_0

    .line 14
    .line 15
    .line 16
    goto :goto_0

    .line 17
    :sswitch_0
    const-string v0, "GeckoView:IPProtection:GetToken"

    .line 18
    .line 19
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    if-nez v0, :cond_0

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    const/4 v5, 0x6

    .line 27
    goto :goto_0

    .line 28
    :sswitch_1
    const-string v0, "GeckoView:IPProtection:GPI:RequestToken"

    .line 29
    .line 30
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    if-nez v0, :cond_1

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_1
    const/4 v5, 0x5

    .line 38
    goto :goto_0

    .line 39
    :sswitch_2
    const-string v0, "GeckoView:IPProtection:GPI:WarmUp"

    .line 40
    .line 41
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 42
    .line 43
    .line 44
    move-result v0

    .line 45
    if-nez v0, :cond_2

    .line 46
    .line 47
    goto :goto_0

    .line 48
    :cond_2
    const/4 v5, 0x4

    .line 49
    goto :goto_0

    .line 50
    :sswitch_3
    const-string v0, "GeckoView:IPProtection:ServerList:ListChanged"

    .line 51
    .line 52
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 53
    .line 54
    .line 55
    move-result v0

    .line 56
    if-nez v0, :cond_3

    .line 57
    .line 58
    goto :goto_0

    .line 59
    :cond_3
    move v5, v1

    .line 60
    goto :goto_0

    .line 61
    :sswitch_4
    const-string v0, "GeckoView:IPProtection:IPPProxyManager:StateChanged"

    .line 62
    .line 63
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 64
    .line 65
    .line 66
    move-result v0

    .line 67
    if-nez v0, :cond_4

    .line 68
    .line 69
    goto :goto_0

    .line 70
    :cond_4
    move v5, v2

    .line 71
    goto :goto_0

    .line 72
    :sswitch_5
    const-string v0, "GeckoView:IPProtection:IPPProxyManager:UsageChanged"

    .line 73
    .line 74
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 75
    .line 76
    .line 77
    move-result v0

    .line 78
    if-nez v0, :cond_5

    .line 79
    .line 80
    goto :goto_0

    .line 81
    :cond_5
    move v5, v3

    .line 82
    goto :goto_0

    .line 83
    :sswitch_6
    const-string v0, "GeckoView:IPProtection:IPProtectionService:StateChanged"

    .line 84
    .line 85
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 86
    .line 87
    .line 88
    move-result v0

    .line 89
    if-nez v0, :cond_6

    .line 90
    .line 91
    goto :goto_0

    .line 92
    :cond_6
    move v5, v4

    .line 93
    :goto_0
    packed-switch v5, :pswitch_data_0

    .line 94
    .line 95
    .line 96
    goto :goto_1

    .line 97
    :pswitch_0
    invoke-direct {p0, p1, p3}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->tryAuthProvider(Ljava/lang/String;Lorg/mozilla/gecko/util/EventCallback;)Lorg/mozilla/geckoview/IPProtectionController$AuthProvider;

    .line 98
    .line 99
    .line 100
    move-result-object p0

    .line 101
    if-nez p0, :cond_7

    .line 102
    .line 103
    goto :goto_1

    .line 104
    :cond_7
    invoke-interface {p0}, Lorg/mozilla/geckoview/IPProtectionController$AuthProvider;->onTokenRequest()Lorg/mozilla/geckoview/GeckoResult;

    .line 105
    .line 106
    .line 107
    move-result-object p0

    .line 108
    new-instance p1, Lorg/mozilla/geckoview/a;

    .line 109
    .line 110
    const/4 p2, 0x7

    .line 111
    invoke-direct {p1, p2}, Lorg/mozilla/geckoview/a;-><init>(I)V

    .line 112
    .line 113
    .line 114
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 115
    .line 116
    .line 117
    move-result-object p0

    .line 118
    invoke-interface {p3, p0}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 119
    .line 120
    .line 121
    return-void

    .line 122
    :pswitch_1
    invoke-direct {p0, p1, p3}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->tryGpiProvider(Ljava/lang/String;Lorg/mozilla/gecko/util/EventCallback;)Lorg/mozilla/geckoview/IPProtectionController$GpiProvider;

    .line 123
    .line 124
    .line 125
    move-result-object p0

    .line 126
    if-nez p0, :cond_8

    .line 127
    .line 128
    :goto_1
    return-void

    .line 129
    :cond_8
    invoke-interface {p0}, Lorg/mozilla/geckoview/IPProtectionController$GpiProvider;->onTokenRequest()Lorg/mozilla/geckoview/GeckoResult;

    .line 130
    .line 131
    .line 132
    move-result-object p0

    .line 133
    new-instance p1, Lorg/mozilla/geckoview/a;

    .line 134
    .line 135
    const/16 p2, 0xa

    .line 136
    .line 137
    invoke-direct {p1, p2}, Lorg/mozilla/geckoview/a;-><init>(I)V

    .line 138
    .line 139
    .line 140
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 141
    .line 142
    .line 143
    move-result-object p0

    .line 144
    invoke-interface {p3, p0}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 145
    .line 146
    .line 147
    return-void

    .line 148
    :pswitch_2
    iget-object p0, p0, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->this$0:Lorg/mozilla/geckoview/IPProtectionController;

    .line 149
    .line 150
    invoke-static {p0}, Lorg/mozilla/geckoview/IPProtectionController;->g(Lorg/mozilla/geckoview/IPProtectionController;)Lorg/mozilla/geckoview/IPProtectionController$GpiProvider;

    .line 151
    .line 152
    .line 153
    move-result-object p0

    .line 154
    if-nez p0, :cond_9

    .line 155
    .line 156
    new-instance p0, Ljava/lang/StringBuilder;

    .line 157
    .line 158
    const-string p2, "Received "

    .line 159
    .line 160
    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 161
    .line 162
    .line 163
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 164
    .line 165
    .line 166
    const-string p1, " but no GPI provider is set"

    .line 167
    .line 168
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 169
    .line 170
    .line 171
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 172
    .line 173
    .line 174
    move-result-object p0

    .line 175
    const-string p1, "IPProtectionController"

    .line 176
    .line 177
    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    .line 179
    .line 180
    return-void

    .line 181
    :cond_9
    invoke-interface {p0}, Lorg/mozilla/geckoview/IPProtectionController$GpiProvider;->warmUp()Lorg/mozilla/geckoview/GeckoResult;

    .line 182
    .line 183
    .line 184
    move-result-object p0

    .line 185
    new-instance p1, Lorg/mozilla/geckoview/a;

    .line 186
    .line 187
    const/16 p2, 0x8

    .line 188
    .line 189
    invoke-direct {p1, p2}, Lorg/mozilla/geckoview/a;-><init>(I)V

    .line 190
    .line 191
    .line 192
    new-instance p2, Lorg/mozilla/geckoview/a;

    .line 193
    .line 194
    const/16 p3, 0x9

    .line 195
    .line 196
    invoke-direct {p2, p3}, Lorg/mozilla/geckoview/a;-><init>(I)V

    .line 197
    .line 198
    .line 199
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 200
    .line 201
    .line 202
    return-void

    .line 203
    :pswitch_3
    new-instance p3, Lorg/mozilla/geckoview/m;

    .line 204
    .line 205
    invoke-direct {p3, v1, p2}, Lorg/mozilla/geckoview/m;-><init>(ILorg/mozilla/gecko/util/GeckoBundle;)V

    .line 206
    .line 207
    .line 208
    invoke-direct {p0, p1, p3}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->withDelegate(Ljava/lang/String;Ljava/util/function/Consumer;)V

    .line 209
    .line 210
    .line 211
    return-void

    .line 212
    :pswitch_4
    new-instance p3, Lorg/mozilla/geckoview/m;

    .line 213
    .line 214
    invoke-direct {p3, v3, p2}, Lorg/mozilla/geckoview/m;-><init>(ILorg/mozilla/gecko/util/GeckoBundle;)V

    .line 215
    .line 216
    .line 217
    invoke-direct {p0, p1, p3}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->withDelegate(Ljava/lang/String;Ljava/util/function/Consumer;)V

    .line 218
    .line 219
    .line 220
    return-void

    .line 221
    :pswitch_5
    new-instance p3, Lorg/mozilla/geckoview/m;

    .line 222
    .line 223
    invoke-direct {p3, v2, p2}, Lorg/mozilla/geckoview/m;-><init>(ILorg/mozilla/gecko/util/GeckoBundle;)V

    .line 224
    .line 225
    .line 226
    invoke-direct {p0, p1, p3}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->withDelegate(Ljava/lang/String;Ljava/util/function/Consumer;)V

    .line 227
    .line 228
    .line 229
    return-void

    .line 230
    :pswitch_6
    new-instance p3, Lorg/mozilla/geckoview/m;

    .line 231
    .line 232
    invoke-direct {p3, v4, p2}, Lorg/mozilla/geckoview/m;-><init>(ILorg/mozilla/gecko/util/GeckoBundle;)V

    .line 233
    .line 234
    .line 235
    invoke-direct {p0, p1, p3}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->withDelegate(Ljava/lang/String;Ljava/util/function/Consumer;)V

    .line 236
    .line 237
    .line 238
    return-void

    .line 239
    :sswitch_data_0
    .sparse-switch
        -0x4355e2ea -> :sswitch_6
        -0x207d50ed -> :sswitch_5
        -0x138245dd -> :sswitch_4
        0x2c4b622b -> :sswitch_3
        0x4868d2c8 -> :sswitch_2
        0x4d61a572 -> :sswitch_1
        0x5de21651 -> :sswitch_0
    .end sparse-switch

    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
