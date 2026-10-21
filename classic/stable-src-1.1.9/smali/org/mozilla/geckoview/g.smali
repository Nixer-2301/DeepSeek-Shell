.class public final synthetic Lorg/mozilla/geckoview/g;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:Lorg/mozilla/geckoview/GeckoSession$3;

.field public final synthetic j:Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

.field public final synthetic k:Lorg/mozilla/geckoview/WebResponse;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession$3;Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Lorg/mozilla/geckoview/WebResponse;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/g;->c:Lorg/mozilla/geckoview/GeckoSession$3;

    .line 5
    .line 6
    iput-object p2, p0, Lorg/mozilla/geckoview/g;->j:Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    .line 7
    .line 8
    iput-object p3, p0, Lorg/mozilla/geckoview/g;->k:Lorg/mozilla/geckoview/WebResponse;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/g;->j:Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    .line 2
    .line 3
    iget-object v1, p0, Lorg/mozilla/geckoview/g;->k:Lorg/mozilla/geckoview/WebResponse;

    .line 4
    .line 5
    iget-object p0, p0, Lorg/mozilla/geckoview/g;->c:Lorg/mozilla/geckoview/GeckoSession$3;

    .line 6
    .line 7
    invoke-static {p0, v0, v1}, Lorg/mozilla/geckoview/GeckoSession$3;->c(Lorg/mozilla/geckoview/GeckoSession$3;Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Lorg/mozilla/geckoview/WebResponse;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method
