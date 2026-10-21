.class public final synthetic Lorg/mozilla/geckoview/f;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueListener;
.implements Lmi0;


# instance fields
.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/f;->c:Ljava/lang/Object;

    .line 2
    .line 3
    iput-object p2, p0, Lorg/mozilla/geckoview/f;->j:Ljava/lang/Object;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Object;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/f;->c:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$3;

    .line 4
    .line 5
    iget-object p0, p0, Lorg/mozilla/geckoview/f;->j:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    .line 8
    .line 9
    check-cast p1, Lorg/mozilla/geckoview/WebResponse;

    .line 10
    .line 11
    invoke-static {v0, p0, p1}, Lorg/mozilla/geckoview/GeckoSession$3;->a(Lorg/mozilla/geckoview/GeckoSession$3;Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Lorg/mozilla/geckoview/WebResponse;)V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public m(Ljava/lang/Object;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/f;->c:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, [Lv31;

    .line 4
    .line 5
    iget-object p0, p0, Lorg/mozilla/geckoview/f;->j:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Lorg/mozilla/geckoview/GeckoResult;

    .line 8
    .line 9
    check-cast p1, Ljava/util/List;

    .line 10
    .line 11
    invoke-static {v0, p0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->r([Lv31;Lorg/mozilla/geckoview/GeckoResult;Ljava/util/List;)V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public onValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/f;->c:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$4;

    .line 4
    .line 5
    iget-object p0, p0, Lorg/mozilla/geckoview/f;->j:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Ljava/lang/String;

    .line 8
    .line 9
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession;

    .line 10
    .line 11
    invoke-static {v0, p0, p1}, Lorg/mozilla/geckoview/GeckoSession$4;->c(Lorg/mozilla/geckoview/GeckoSession$4;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)Ljava/lang/Boolean;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public onValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1

    .line 16
    iget-object v0, p0, Lorg/mozilla/geckoview/f;->c:Ljava/lang/Object;

    check-cast v0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

    iget-object p0, p0, Lorg/mozilla/geckoview/f;->j:Ljava/lang/Object;

    check-cast p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {v0, p0, p1}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;->a(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method
