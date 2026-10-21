.class Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;
.super Lorg/mozilla/geckoview/GeckoSessionHandler;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Handler"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/geckoview/GeckoSessionHandler<",
        "Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;",
        ">;"
    }
.end annotation


# instance fields
.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method private constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 2

    .line 1
    const-string v0, "GeckoView:Translations:Offer"

    .line 2
    .line 3
    const-string v1, "GeckoView:Translations:StateChange"

    .line 4
    .line 5
    filled-new-array {v0, v1}, [Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    const-string v1, "GeckoViewTranslations"

    .line 10
    .line 11
    invoke-direct {p0, v1, p1, v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    iput-object p1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 15
    .line 16
    return-void
.end method

.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession;I)V
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    return-void
.end method

.method public static synthetic a(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;->lambda$handleMessage$0(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private synthetic lambda$handleMessage$0(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    .line 2
    .line 3
    .line 4
    move-result p2

    .line 5
    if-eqz p2, :cond_0

    .line 6
    .line 7
    iget-object p0, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 8
    .line 9
    invoke-interface {p1, p0}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;->onExpectedTranslate(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 10
    .line 11
    .line 12
    :cond_0
    const/4 p0, 0x0

    .line 13
    return-object p0
.end method


# virtual methods
.method public bridge synthetic handleMessage(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    .line 83
    check-cast p1, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;->handleMessage(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method public handleMessage(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    const-string p0, "TranslationsController"

    .line 4
    .line 5
    const-string p1, "The translations session delegate is not set."

    .line 6
    .line 7
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 8
    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    const-string p4, "GeckoView:Translations:Offer"

    .line 12
    .line 13
    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    move-result p4

    .line 17
    if-eqz p4, :cond_1

    .line 18
    .line 19
    iget-object p0, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 20
    .line 21
    invoke-interface {p1, p0}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;->onOfferTranslate(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 22
    .line 23
    .line 24
    return-void

    .line 25
    :cond_1
    const-string p4, "GeckoView:Translations:StateChange"

    .line 26
    .line 27
    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    move-result p2

    .line 31
    if-eqz p2, :cond_2

    .line 32
    .line 33
    const-string p2, "data"

    .line 34
    .line 35
    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 36
    .line 37
    .line 38
    move-result-object p2

    .line 39
    invoke-static {p2}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;

    .line 40
    .line 41
    .line 42
    move-result-object p2

    .line 43
    iget-object p3, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 44
    .line 45
    invoke-interface {p1, p3, p2}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;->onTranslationStateChange(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;)V

    .line 46
    .line 47
    .line 48
    if-eqz p2, :cond_2

    .line 49
    .line 50
    iget-object p2, p2, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->detectedLanguages:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;

    .line 51
    .line 52
    if-eqz p2, :cond_2

    .line 53
    .line 54
    iget-object p3, p2, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;->docLangTag:Ljava/lang/String;

    .line 55
    .line 56
    if-eqz p3, :cond_2

    .line 57
    .line 58
    iget-object p3, p2, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;->userLangTag:Ljava/lang/String;

    .line 59
    .line 60
    if-eqz p3, :cond_2

    .line 61
    .line 62
    iget-object p2, p2, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;->isDocLangTagSupported:Ljava/lang/Boolean;

    .line 63
    .line 64
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    .line 65
    .line 66
    .line 67
    move-result p2

    .line 68
    if-eqz p2, :cond_2

    .line 69
    .line 70
    invoke-static {}, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation;->isTranslationsEngineSupported()Lorg/mozilla/geckoview/GeckoResult;

    .line 71
    .line 72
    .line 73
    move-result-object p2

    .line 74
    new-instance p3, Lorg/mozilla/geckoview/f;

    .line 75
    .line 76
    invoke-direct {p3, p0, p1}, Lorg/mozilla/geckoview/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 77
    .line 78
    .line 79
    invoke-virtual {p2, p3}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 80
    .line 81
    .line 82
    :cond_2
    return-void
.end method
