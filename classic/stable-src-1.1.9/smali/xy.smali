.class public final synthetic Lxy;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueListener;
.implements Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;


# instance fields
.field public final synthetic c:Lorg/mozilla/geckoview/GeckoResult$Consumer;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoResult$Consumer;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lxy;->c:Lorg/mozilla/geckoview/GeckoResult$Consumer;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public onException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    iget-object p0, p0, Lxy;->c:Lorg/mozilla/geckoview/GeckoResult$Consumer;

    .line 2
    .line 3
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->i(Lorg/mozilla/geckoview/GeckoResult$Consumer;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public onValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    iget-object p0, p0, Lxy;->c:Lorg/mozilla/geckoview/GeckoResult$Consumer;

    .line 2
    .line 3
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->a(Lorg/mozilla/geckoview/GeckoResult$Consumer;Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method
