.class public final synthetic Lorg/mozilla/geckoview/h;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic c:Lorg/mozilla/geckoview/GeckoSession$5;

.field public final synthetic j:Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

.field public final synthetic k:Lorg/mozilla/gecko/util/GeckoBundle;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession$5;Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/h;->c:Lorg/mozilla/geckoview/GeckoSession$5;

    .line 5
    .line 6
    iput-object p2, p0, Lorg/mozilla/geckoview/h;->j:Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    .line 7
    .line 8
    iput-object p3, p0, Lorg/mozilla/geckoview/h;->k:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/h;->k:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    check-cast p1, Ljava/io/InputStream;

    .line 4
    .line 5
    iget-object v1, p0, Lorg/mozilla/geckoview/h;->c:Lorg/mozilla/geckoview/GeckoSession$5;

    .line 6
    .line 7
    iget-object p0, p0, Lorg/mozilla/geckoview/h;->j:Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    .line 8
    .line 9
    invoke-static {v1, p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSession$5;->a(Lorg/mozilla/geckoview/GeckoSession$5;Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/io/InputStream;)V

    .line 10
    .line 11
    .line 12
    return-void
.end method
