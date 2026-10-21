.class public final Lorg/mozilla/geckoview/StorageController;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/StorageController$StorageControllerClearFlags;,
        Lorg/mozilla/geckoview/StorageController$ClearFlags;
    }
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "StorageController"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic a(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/StorageController;->lambda$getPermissions$2(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic b(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/StorageController;->lambda$getAllPermissions$0(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic c(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/StorageController;->lambda$getPermissions$1(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static createSafeSessionContextId(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1
    if-nez p0, :cond_0

    .line 2
    .line 3
    const/4 p0, 0x0

    .line 4
    return-object p0

    .line 5
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_1

    .line 10
    .line 11
    const-string p0, "gvctxempty"

    .line 12
    .line 13
    return-object p0

    .line 14
    :cond_1
    new-instance v0, Ljava/math/BigInteger;

    .line 15
    .line 16
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    invoke-direct {v0, p0}, Ljava/math/BigInteger;-><init>([B)V

    .line 21
    .line 22
    .line 23
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    const-string v0, "gvctx%x"

    .line 28
    .line 29
    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 34
    .line 35
    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    return-object p0
.end method

.method private static synthetic lambda$getAllPermissions$0(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 1

    .line 1
    const-string v0, "permissions"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->g(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->fromBundleArray([Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/ArrayList;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method

.method private static synthetic lambda$getPermissions$1(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 1

    .line 1
    const-string v0, "permissions"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->g(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->fromBundleArray([Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/ArrayList;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method

.method private static synthetic lambda$getPermissions$2(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "An error occurred when getting permissions: "

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    const-string v1, "StorageController"

    .line 16
    .line 17
    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 18
    .line 19
    .line 20
    return-object p0
.end method

.method public static retrieveUnsafeSessionContextId(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1
    if-eqz p0, :cond_2

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    const-string v0, "gvctxempty"

    .line 11
    .line 12
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    if-eqz v0, :cond_1

    .line 17
    .line 18
    const-string p0, ""

    .line 19
    .line 20
    return-object p0

    .line 21
    :cond_1
    new-instance v0, Ljava/math/BigInteger;

    .line 22
    .line 23
    const/4 v1, 0x5

    .line 24
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    const/16 v1, 0x10

    .line 29
    .line 30
    invoke-direct {v0, p0, v1}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {v0}, Ljava/math/BigInteger;->toByteArray()[B

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    new-instance v0, Ljava/lang/String;

    .line 38
    .line 39
    const-string v1, "UTF-8"

    .line 40
    .line 41
    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    .line 42
    .line 43
    .line 44
    move-result-object v1

    .line 45
    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 46
    .line 47
    .line 48
    return-object v0

    .line 49
    :cond_2
    :goto_0
    const/4 p0, 0x0

    .line 50
    return-object p0
.end method

.method private setPermissionInternal(Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;IZ)V
    .locals 1

    .line 1
    iget p0, p1, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->permission:I

    .line 2
    .line 3
    const/4 v0, 0x7

    .line 4
    if-ne p0, v0, :cond_0

    .line 5
    .line 6
    const/4 p0, 0x3

    .line 7
    if-ne p2, p0, :cond_0

    .line 8
    .line 9
    const-string p0, "StorageController"

    .line 10
    .line 11
    const-string p1, "Cannot set a tracking permission to VALUE_PROMPT, aborting."

    .line 12
    .line 13
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 14
    .line 15
    .line 16
    return-void

    .line 17
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->toGeckoBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    const-string p1, "newValue"

    .line 22
    .line 23
    invoke-virtual {p0, p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->s(ILjava/lang/String;)V

    .line 24
    .line 25
    .line 26
    const-string p1, "allowPermanentPrivateBrowsing"

    .line 27
    .line 28
    invoke-virtual {p0, p1, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 29
    .line 30
    .line 31
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 32
    .line 33
    .line 34
    move-result-object p1

    .line 35
    const-string p2, "GeckoView:SetPermission"

    .line 36
    .line 37
    invoke-virtual {p1, p2, p0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 38
    .line 39
    .line 40
    return-void
.end method


# virtual methods
.method public clearData(J)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->g()V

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
    const-string v0, "flags"

    .line 11
    .line 12
    invoke-virtual {p0, p1, p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->t(JLjava/lang/String;)V

    .line 13
    .line 14
    .line 15
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    const-string p2, "GeckoView:ClearData"

    .line 20
    .line 21
    invoke-virtual {p1, p2, p0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    return-object p0
.end method

.method public clearDataForSessionContext(Ljava/lang/String;)V
    .locals 1

    .line 1
    new-instance p0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v0, "contextId"

    .line 8
    .line 9
    invoke-static {p1}, Lorg/mozilla/geckoview/StorageController;->createSafeSessionContextId(Ljava/lang/String;)Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-virtual {p0, v0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    const-string v0, "GeckoView:ClearSessionContextData"

    .line 21
    .line 22
    invoke-virtual {p1, v0, p0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public clearDataFromBaseDomain(Ljava/lang/String;J)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->g()V

    .line 2
    .line 3
    .line 4
    new-instance p0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 5
    .line 6
    const/4 v0, 0x2

    .line 7
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 8
    .line 9
    .line 10
    const-string v0, "baseDomain"

    .line 11
    .line 12
    invoke-virtual {p0, v0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    const-string p1, "flags"

    .line 16
    .line 17
    invoke-virtual {p0, p2, p3, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->t(JLjava/lang/String;)V

    .line 18
    .line 19
    .line 20
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    const-string p2, "GeckoView:ClearBaseDomainData"

    .line 25
    .line 26
    invoke-virtual {p1, p2, p0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    return-object p0
.end method

.method public clearDataFromHost(Ljava/lang/String;J)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->g()V

    .line 2
    .line 3
    .line 4
    new-instance p0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 5
    .line 6
    const/4 v0, 0x2

    .line 7
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 8
    .line 9
    .line 10
    const-string v0, "host"

    .line 11
    .line 12
    invoke-virtual {p0, v0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    const-string p1, "flags"

    .line 16
    .line 17
    invoke-virtual {p0, p2, p3, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->t(JLjava/lang/String;)V

    .line 18
    .line 19
    .line 20
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    const-string p2, "GeckoView:ClearHostData"

    .line 25
    .line 26
    invoke-virtual {p1, p2, p0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    return-object p0
.end method

.method public getAllPermissions()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;",
            ">;>;"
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
    const-string v0, "GeckoView:GetAllPermissions"

    .line 9
    .line 10
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    new-instance v0, Lyf0;

    .line 15
    .line 16
    const/16 v1, 0x19

    .line 17
    .line 18
    invoke-direct {v0, v1}, Lyf0;-><init>(I)V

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

.method public getPermissions(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;",
            ">;>;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 60
    invoke-static {}, Lux0;->a()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 61
    invoke-virtual {p0, p1, v0, v1}, Lorg/mozilla/geckoview/StorageController;->getPermissions(Ljava/lang/String;Ljava/lang/String;Z)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public getPermissions(Ljava/lang/String;Ljava/lang/String;Z)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;",
            ">;>;"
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
    const/4 v0, 0x2

    .line 7
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 8
    .line 9
    .line 10
    const-string v0, "uri"

    .line 11
    .line 12
    invoke-virtual {p0, v0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    const-string p1, "contextId"

    .line 16
    .line 17
    invoke-static {p2}, Lorg/mozilla/geckoview/StorageController;->createSafeSessionContextId(Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p2

    .line 21
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    const-string p1, "privateBrowsingId"

    .line 25
    .line 26
    invoke-virtual {p0, p3, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->s(ILjava/lang/String;)V

    .line 27
    .line 28
    .line 29
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 30
    .line 31
    .line 32
    move-result-object p1

    .line 33
    const-string p2, "GeckoView:GetPermissionsByURI"

    .line 34
    .line 35
    invoke-virtual {p1, p2, p0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    new-instance p1, Lyf0;

    .line 40
    .line 41
    const/16 p2, 0x17

    .line 42
    .line 43
    invoke-direct {p1, p2}, Lyf0;-><init>(I)V

    .line 44
    .line 45
    .line 46
    new-instance p2, Lyf0;

    .line 47
    .line 48
    const/16 p3, 0x18

    .line 49
    .line 50
    invoke-direct {p2, p3}, Lyf0;-><init>(I)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    return-object p0
.end method

.method public getPermissions(Ljava/lang/String;Z)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;",
            ">;>;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 58
    invoke-static {}, Lux0;->a()V

    const/4 v0, 0x0

    .line 59
    invoke-virtual {p0, p1, v0, p2}, Lorg/mozilla/geckoview/StorageController;->getPermissions(Ljava/lang/String;Ljava/lang/String;Z)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public setPermission(Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;I)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, p1, p2, v0}, Lorg/mozilla/geckoview/StorageController;->setPermissionInternal(Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;IZ)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public setPrivateBrowsingPermanentPermission(Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;I)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, p1, p2, v0}, Lorg/mozilla/geckoview/StorageController;->setPermissionInternal(Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;IZ)V

    .line 3
    .line 4
    .line 5
    return-void
.end method
