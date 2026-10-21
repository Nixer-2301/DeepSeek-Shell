.class public interface abstract Lorg/mozilla/gecko/util/EventCallback;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# direct methods
.method public static synthetic h(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->lambda$resolveTo$0(Ljava/lang/Throwable;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic lambda$resolveTo$0(Ljava/lang/Throwable;)V
    .locals 1

    .line 1
    instance-of v0, p1, Ljava/lang/Exception;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    new-instance p0, Lorg/mozilla/geckoview/GeckoResult$UncaughtException;

    .line 14
    .line 15
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoResult$UncaughtException;-><init>(Ljava/lang/Throwable;)V

    .line 16
    .line 17
    .line 18
    throw p0
.end method


# virtual methods
.method public resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TT;>;)V"
        }
    .end annotation

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    const/4 p1, 0x0

    .line 4
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 5
    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    new-instance v0, Lgt;

    .line 9
    .line 10
    const/4 v1, 0x0

    .line 11
    invoke-direct {v0, p0, v1}, Lgt;-><init>(Lorg/mozilla/gecko/util/EventCallback;I)V

    .line 12
    .line 13
    .line 14
    new-instance v1, Lgt;

    .line 15
    .line 16
    const/4 v2, 0x1

    .line 17
    invoke-direct {v1, p0, v2}, Lgt;-><init>(Lorg/mozilla/gecko/util/EventCallback;I)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 21
    .line 22
    .line 23
    return-void
.end method

.method public abstract sendError(Ljava/lang/Object;)V
.end method

.method public abstract sendSuccess(Ljava/lang/Object;)V
.end method
