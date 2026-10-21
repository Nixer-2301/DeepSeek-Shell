.class public Lorg/mozilla/geckoview/IPProtectionController;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;,
        Lorg/mozilla/geckoview/IPProtectionController$EventListener;,
        Lorg/mozilla/geckoview/IPProtectionController$Delegate;,
        Lorg/mozilla/geckoview/IPProtectionController$AuthProvider;,
        Lorg/mozilla/geckoview/IPProtectionController$GpiProvider;,
        Lorg/mozilla/geckoview/IPProtectionController$Country;,
        Lorg/mozilla/geckoview/IPProtectionController$EnrollResult;,
        Lorg/mozilla/geckoview/IPProtectionController$ProxyState;,
        Lorg/mozilla/geckoview/IPProtectionController$UsageInfo;,
        Lorg/mozilla/geckoview/IPProtectionController$ServiceState;
    }
.end annotation

.annotation build Lorg/mozilla/geckoview/ExperimentalGeckoViewApi;
.end annotation


# static fields
.field private static final ERROR_LOGIN_NEEDED:Ljava/lang/String; = "login_needed"

.field private static final ERROR_NO_AUTH_PROVIDER:Ljava/lang/String; = "no_auth_provider"

.field private static final ERROR_NO_GPI_PROVIDER:Ljava/lang/String; = "no_gpi_provider"

.field private static final ERROR_NO_GPI_TOKEN:Ljava/lang/String; = "no_gpi_token"

.field private static final LOGTAG:Ljava/lang/String; = "IPProtectionController"

.field public static final SERVICE_STATE_OPTED_OUT:I = 0x3

.field public static final SERVICE_STATE_READY:I = 0x4

.field public static final SERVICE_STATE_UNAUTHENTICATED:I = 0x2

.field public static final SERVICE_STATE_UNAVAILABLE:I = 0x1

.field public static final SERVICE_STATE_UNINITIALIZED:I


# instance fields
.field private mAuthProvider:Lorg/mozilla/geckoview/IPProtectionController$AuthProvider;

.field private mDelegate:Lorg/mozilla/geckoview/IPProtectionController$Delegate;

.field private final mEventListener:Lzd;

.field private mGpiProvider:Lorg/mozilla/geckoview/IPProtectionController$GpiProvider;


# direct methods
.method public constructor <init>()V
    .locals 8

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lorg/mozilla/geckoview/IPProtectionController$EventListener;

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;-><init>(Lorg/mozilla/geckoview/IPProtectionController;I)V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Lorg/mozilla/geckoview/IPProtectionController;->mEventListener:Lzd;

    .line 11
    .line 12
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    const-string v6, "GeckoView:IPProtection:GPI:WarmUp"

    .line 17
    .line 18
    const-string v7, "GeckoView:IPProtection:GPI:RequestToken"

    .line 19
    .line 20
    const-string v1, "GeckoView:IPProtection:IPProtectionService:StateChanged"

    .line 21
    .line 22
    const-string v2, "GeckoView:IPProtection:IPPProxyManager:StateChanged"

    .line 23
    .line 24
    const-string v3, "GeckoView:IPProtection:IPPProxyManager:UsageChanged"

    .line 25
    .line 26
    const-string v4, "GeckoView:IPProtection:ServerList:ListChanged"

    .line 27
    .line 28
    const-string v5, "GeckoView:IPProtection:GetToken"

    .line 29
    .line 30
    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lzd;[Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    return-void
.end method

.method public static synthetic a(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/IPProtectionController;->toIPProxyException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic b(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/IPProtectionController$ProxyState;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/IPProtectionController;->lambda$getProxyState$1(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/IPProtectionController$ProxyState;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic c(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Integer;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/IPProtectionController;->lambda$getServiceState$0(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Integer;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private static countriesFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/IPProtectionController$Country;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v1, "countries"

    .line 7
    .line 8
    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->g(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    if-eqz p0, :cond_0

    .line 13
    .line 14
    array-length v1, p0

    .line 15
    const/4 v2, 0x0

    .line 16
    :goto_0
    if-ge v2, v1, :cond_0

    .line 17
    .line 18
    aget-object v3, p0, v2

    .line 19
    .line 20
    new-instance v4, Lorg/mozilla/geckoview/IPProtectionController$Country;

    .line 21
    .line 22
    invoke-direct {v4, v3}, Lorg/mozilla/geckoview/IPProtectionController$Country;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    add-int/lit8 v2, v2, 0x1

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_0
    return-object v0
.end method

.method public static synthetic d(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/IPProtectionController$EnrollResult;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/IPProtectionController;->lambda$enroll$2(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/IPProtectionController$EnrollResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static bridge synthetic e(Lorg/mozilla/geckoview/IPProtectionController;)Lorg/mozilla/geckoview/IPProtectionController$AuthProvider;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/IPProtectionController;->mAuthProvider:Lorg/mozilla/geckoview/IPProtectionController$AuthProvider;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic f(Lorg/mozilla/geckoview/IPProtectionController;)Lorg/mozilla/geckoview/IPProtectionController$Delegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/IPProtectionController;->mDelegate:Lorg/mozilla/geckoview/IPProtectionController$Delegate;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic g(Lorg/mozilla/geckoview/IPProtectionController;)Lorg/mozilla/geckoview/IPProtectionController$GpiProvider;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/IPProtectionController;->mGpiProvider:Lorg/mozilla/geckoview/IPProtectionController$GpiProvider;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic h(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/IPProtectionController;->countriesFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static bridge synthetic i(Ljava/lang/String;)I
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/IPProtectionController;->parseServiceState(Ljava/lang/String;)I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method private static synthetic lambda$enroll$2(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/IPProtectionController$EnrollResult;
    .locals 1

    .line 1
    if-eqz p0, :cond_0

    .line 2
    .line 3
    new-instance v0, Lorg/mozilla/geckoview/IPProtectionController$EnrollResult;

    .line 4
    .line 5
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/IPProtectionController$EnrollResult;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 6
    .line 7
    .line 8
    return-object v0

    .line 9
    :cond_0
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$EnrollResult;

    .line 10
    .line 11
    invoke-direct {p0}, Lorg/mozilla/geckoview/IPProtectionController$EnrollResult;-><init>()V

    .line 12
    .line 13
    .line 14
    return-object p0
.end method

.method private static synthetic lambda$getProxyState$1(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/IPProtectionController$ProxyState;
    .locals 1

    .line 1
    if-eqz p0, :cond_0

    .line 2
    .line 3
    new-instance v0, Lorg/mozilla/geckoview/IPProtectionController$ProxyState;

    .line 4
    .line 5
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/IPProtectionController$ProxyState;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 6
    .line 7
    .line 8
    return-object v0

    .line 9
    :cond_0
    const/4 p0, 0x0

    .line 10
    return-object p0
.end method

.method private static lambda$getServiceState$0(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Integer;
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
    invoke-static {p0}, Lorg/mozilla/geckoview/IPProtectionController;->parseServiceState(Ljava/lang/String;)I

    .line 9
    .line 10
    .line 11
    move-result p0

    .line 12
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method private static parseServiceState(Ljava/lang/String;)I
    .locals 7

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    const/4 v1, 0x4

    .line 9
    const/4 v2, 0x3

    .line 10
    const/4 v3, 0x2

    .line 11
    const/4 v4, 0x1

    .line 12
    const/4 v5, 0x0

    .line 13
    const/4 v6, -0x1

    .line 14
    sparse-switch v0, :sswitch_data_0

    .line 15
    .line 16
    .line 17
    :goto_0
    move p0, v6

    .line 18
    goto :goto_1

    .line 19
    :sswitch_0
    const-string v0, "ready"

    .line 20
    .line 21
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result p0

    .line 25
    if-nez p0, :cond_0

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    move p0, v1

    .line 29
    goto :goto_1

    .line 30
    :sswitch_1
    const-string v0, "optedout"

    .line 31
    .line 32
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result p0

    .line 36
    if-nez p0, :cond_1

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_1
    move p0, v2

    .line 40
    goto :goto_1

    .line 41
    :sswitch_2
    const-string v0, "unavailable"

    .line 42
    .line 43
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    move-result p0

    .line 47
    if-nez p0, :cond_2

    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_2
    move p0, v3

    .line 51
    goto :goto_1

    .line 52
    :sswitch_3
    const-string v0, "uninitialized"

    .line 53
    .line 54
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 55
    .line 56
    .line 57
    move-result p0

    .line 58
    if-nez p0, :cond_3

    .line 59
    .line 60
    goto :goto_0

    .line 61
    :cond_3
    move p0, v4

    .line 62
    goto :goto_1

    .line 63
    :sswitch_4
    const-string v0, "unauthenticated"

    .line 64
    .line 65
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 66
    .line 67
    .line 68
    move-result p0

    .line 69
    if-nez p0, :cond_4

    .line 70
    .line 71
    goto :goto_0

    .line 72
    :cond_4
    move p0, v5

    .line 73
    :goto_1
    packed-switch p0, :pswitch_data_0

    .line 74
    .line 75
    .line 76
    new-instance p0, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    .line 77
    .line 78
    invoke-direct {p0, v6}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;-><init>(I)V

    .line 79
    .line 80
    .line 81
    throw p0

    .line 82
    :pswitch_0
    return v1

    .line 83
    :pswitch_1
    return v2

    .line 84
    :pswitch_2
    return v4

    .line 85
    :pswitch_3
    return v5

    .line 86
    :pswitch_4
    return v3

    .line 87
    :sswitch_data_0
    .sparse-switch
        -0x753d19ca -> :sswitch_4
        -0x663b5165 -> :sswitch_3
        -0x27aa27b0 -> :sswitch_2
        -0x4f30c84 -> :sswitch_1
        0x675d9a3 -> :sswitch_0
    .end sparse-switch

    .line 88
    .line 89
    .line 90
    .line 91
    .line 92
    .line 93
    .line 94
    .line 95
    .line 96
    .line 97
    .line 98
    .line 99
    .line 100
    .line 101
    .line 102
    .line 103
    .line 104
    .line 105
    .line 106
    .line 107
    .line 108
    .line 109
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static toIPProxyException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;
    .locals 1

    .line 1
    instance-of v0, p0, Lnt;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    check-cast p0, Lnt;

    .line 6
    .line 7
    iget-object p0, p0, Lnt;->c:Ljava/lang/Object;

    .line 8
    .line 9
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    goto :goto_0

    .line 14
    :cond_0
    const/4 p0, 0x0

    .line 15
    :goto_0
    invoke-static {p0}, Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;->fromErrorString(Ljava/lang/String;)Lorg/mozilla/geckoview/IPProtectionController$IPProxyException;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    return-object p0
.end method


# virtual methods
.method public activate()Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 50
    invoke-virtual {p0, v2, v0, v1}, Lorg/mozilla/geckoview/IPProtectionController;->activate(ZZLjava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public activate(ZZLjava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZ",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    new-instance p0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 5
    .line 6
    const/4 v0, 0x3

    .line 7
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 8
    .line 9
    .line 10
    const-string v0, "userAction"

    .line 11
    .line 12
    invoke-virtual {p0, v0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 13
    .line 14
    .line 15
    const-string p1, "inPrivateBrowsing"

    .line 16
    .line 17
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 18
    .line 19
    .line 20
    if-eqz p3, :cond_0

    .line 21
    .line 22
    const-string p1, "country"

    .line 23
    .line 24
    invoke-virtual {p0, p1, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    const-string p2, "GeckoView:IPProtection:Activate"

    .line 32
    .line 33
    invoke-virtual {p1, p2, p0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    new-instance p1, Loy;

    .line 38
    .line 39
    const/16 p2, 0x10

    .line 40
    .line 41
    invoke-direct {p1, p2}, Loy;-><init>(I)V

    .line 42
    .line 43
    .line 44
    const/4 p2, 0x0

    .line 45
    invoke-virtual {p0, p2, p1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    return-object p0
.end method

.method public deactivate()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    const-string v0, "GeckoView:IPProtection:Deactivate"

    .line 9
    .line 10
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    new-instance v0, Loy;

    .line 15
    .line 16
    const/16 v1, 0x10

    .line 17
    .line 18
    invoke-direct {v0, v1}, Loy;-><init>(I)V

    .line 19
    .line 20
    .line 21
    const/4 v1, 0x0

    .line 22
    invoke-virtual {p0, v1, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    return-object p0
.end method

.method public enroll()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/IPProtectionController$EnrollResult;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    const-string v0, "GeckoView:IPProtection:Enroll"

    .line 9
    .line 10
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    new-instance v0, Loy;

    .line 15
    .line 16
    const/16 v1, 0x12

    .line 17
    .line 18
    invoke-direct {v0, v1}, Loy;-><init>(I)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    return-object p0
.end method

.method public getAuthProvider()Lorg/mozilla/geckoview/IPProtectionController$AuthProvider;
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/IPProtectionController;->mAuthProvider:Lorg/mozilla/geckoview/IPProtectionController$AuthProvider;

    .line 5
    .line 6
    return-object p0
.end method

.method public getCountryList()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    const-string v0, "GeckoView:IPProtection:ServerList:GetCountryList"

    .line 9
    .line 10
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    return-object p0
.end method

.method public getDelegate()Lorg/mozilla/geckoview/IPProtectionController$Delegate;
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/IPProtectionController;->mDelegate:Lorg/mozilla/geckoview/IPProtectionController$Delegate;

    .line 5
    .line 6
    return-object p0
.end method

.method public getGpiProvider()Lorg/mozilla/geckoview/IPProtectionController$GpiProvider;
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/IPProtectionController;->mGpiProvider:Lorg/mozilla/geckoview/IPProtectionController$GpiProvider;

    .line 5
    .line 6
    return-object p0
.end method

.method public getProxyState()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/IPProtectionController$ProxyState;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    const-string v0, "GeckoView:IPProtection:IPPProxyManager:GetState"

    .line 9
    .line 10
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    new-instance v0, Loy;

    .line 15
    .line 16
    const/16 v1, 0x11

    .line 17
    .line 18
    invoke-direct {v0, v1}, Loy;-><init>(I)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    return-object p0
.end method

.method public getServiceState()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    const-string v0, "GeckoView:IPProtection:IPProtectionService:GetState"

    .line 9
    .line 10
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    new-instance v0, Loy;

    .line 15
    .line 16
    const/16 v1, 0xf

    .line 17
    .line 18
    invoke-direct {v0, v1}, Loy;-><init>(I)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    return-object p0
.end method

.method public init()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    const-string v0, "GeckoView:IPProtection:Init"

    .line 9
    .line 10
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    return-object p0
.end method

.method public notifySignInStateChanged(Z)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    if-eqz p1, :cond_0

    .line 5
    .line 6
    iget-object p0, p0, Lorg/mozilla/geckoview/IPProtectionController;->mAuthProvider:Lorg/mozilla/geckoview/IPProtectionController$AuthProvider;

    .line 7
    .line 8
    if-nez p0, :cond_0

    .line 9
    .line 10
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 11
    .line 12
    const-string p1, "notifySignInStateChanged(true) requires an AuthProvider; call setAuthProvider first"

    .line 13
    .line 14
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    return-object p0

    .line 22
    :cond_0
    new-instance p0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 23
    .line 24
    const/4 v0, 0x1

    .line 25
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 26
    .line 27
    .line 28
    const-string v0, "isSignedIn"

    .line 29
    .line 30
    invoke-virtual {p0, v0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 31
    .line 32
    .line 33
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    const-string v0, "GeckoView:IPProtection:AuthStateChanged"

    .line 38
    .line 39
    invoke-virtual {p1, v0, p0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    return-object p0
.end method

.method public refreshUsage()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    const-string v0, "GeckoView:IPProtection:RefreshUsage"

    .line 9
    .line 10
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    new-instance v0, Loy;

    .line 15
    .line 16
    const/16 v1, 0x10

    .line 17
    .line 18
    invoke-direct {v0, v1}, Loy;-><init>(I)V

    .line 19
    .line 20
    .line 21
    const/4 v1, 0x0

    .line 22
    invoke-virtual {p0, v1, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    return-object p0
.end method

.method public setAuthProvider(Lorg/mozilla/geckoview/IPProtectionController$AuthProvider;)V
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/IPProtectionController;->mAuthProvider:Lorg/mozilla/geckoview/IPProtectionController$AuthProvider;

    .line 5
    .line 6
    return-void
.end method

.method public setDelegate(Lorg/mozilla/geckoview/IPProtectionController$Delegate;)V
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/IPProtectionController;->mDelegate:Lorg/mozilla/geckoview/IPProtectionController$Delegate;

    .line 5
    .line 6
    return-void
.end method

.method public setGpiProvider(Lorg/mozilla/geckoview/IPProtectionController$GpiProvider;)V
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/IPProtectionController;->mGpiProvider:Lorg/mozilla/geckoview/IPProtectionController$GpiProvider;

    .line 5
    .line 6
    return-void
.end method

.method public uninit()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    const-string v0, "GeckoView:IPProtection:Uninit"

    .line 9
    .line 10
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    return-object p0
.end method
