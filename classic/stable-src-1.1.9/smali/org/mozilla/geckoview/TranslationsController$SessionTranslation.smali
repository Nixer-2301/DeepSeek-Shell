.class public Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/TranslationsController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SessionTranslation"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;,
        Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions;,
        Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;,
        Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;,
        Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;,
        Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;
    }
.end annotation


# static fields
.field private static final GET_NEVER_TRANSLATE_SITE:Ljava/lang/String; = "GeckoView:Translations:GetNeverTranslateSite"

.field private static final ON_OFFER_EVENT:Ljava/lang/String; = "GeckoView:Translations:Offer"

.field private static final ON_STATE_CHANGE_EVENT:Ljava/lang/String; = "GeckoView:Translations:StateChange"

.field private static final RESTORE_PAGE_EVENT:Ljava/lang/String; = "GeckoView:Translations:RestorePage"

.field private static final SET_NEVER_TRANSLATE_SITE:Ljava/lang/String; = "GeckoView:Translations:SetNeverTranslateSite"

.field private static final TRANSLATE_EVENT:Ljava/lang/String; = "GeckoView:Translations:Translate"


# instance fields
.field private final mHandler:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    new-instance v0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    invoke-direct {v0, p1, v1}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;-><init>(Lorg/mozilla/geckoview/GeckoSession;I)V

    .line 10
    .line 11
    .line 12
    iput-object v0, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->mHandler:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

    .line 13
    .line 14
    return-void
.end method

.method public static synthetic a(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->lambda$baseTranslate$2(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic b(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->lambda$translate$0(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private baseTranslate(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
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
    invoke-static {}, Lux0;->g()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 5
    .line 6
    const/4 v1, 0x2

    .line 7
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 8
    .line 9
    .line 10
    const-string v1, "sourceLanguage"

    .line 11
    .line 12
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    const-string p1, "targetLanguage"

    .line 16
    .line 17
    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    iget-object p0, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 21
    .line 22
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    const-string p1, "GeckoView:Translations:Translate"

    .line 27
    .line 28
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    new-instance p1, Lky0;

    .line 33
    .line 34
    const/16 p2, 0x14

    .line 35
    .line 36
    invoke-direct {p1, p2}, Lky0;-><init>(I)V

    .line 37
    .line 38
    .line 39
    new-instance p2, Lky0;

    .line 40
    .line 41
    const/16 v0, 0x15

    .line 42
    .line 43
    invoke-direct {p2, v0}, Lky0;-><init>(I)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    return-object p0
.end method

.method public static synthetic c(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->lambda$getNeverTranslateSiteSetting$6(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic d(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->lambda$restoreOriginalPage$4(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic e(Ljava/lang/Boolean;)Ljava/lang/Boolean;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->lambda$getNeverTranslateSiteSetting$5(Ljava/lang/Boolean;)Ljava/lang/Boolean;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic f(Ljava/lang/Void;)Ljava/lang/Void;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->lambda$restoreOriginalPage$3(Ljava/lang/Void;)Ljava/lang/Void;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic g(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->lambda$setNeverTranslateSiteSetting$8(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic h(Ljava/lang/Void;)Ljava/lang/Void;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->lambda$baseTranslate$1(Ljava/lang/Void;)Ljava/lang/Void;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic i(Ljava/lang/Void;)Ljava/lang/Void;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->lambda$setNeverTranslateSiteSetting$7(Ljava/lang/Void;)Ljava/lang/Void;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private static synthetic lambda$baseTranslate$1(Ljava/lang/Void;)Ljava/lang/Void;
    .locals 0

    .line 1
    return-object p0
.end method

.method private static synthetic lambda$baseTranslate$2(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 1

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;->isEngineDeactivated(Ljava/lang/Throwable;)Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_0

    .line 6
    .line 7
    new-instance p0, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;

    .line 8
    .line 9
    const/16 v0, -0xc

    .line 10
    .line 11
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;-><init>(I)V

    .line 12
    .line 13
    .line 14
    return-object p0

    .line 15
    :cond_0
    new-instance p0, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;

    .line 16
    .line 17
    const/4 v0, -0x3

    .line 18
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;-><init>(I)V

    .line 19
    .line 20
    .line 21
    return-object p0
.end method

.method private static synthetic lambda$getNeverTranslateSiteSetting$5(Ljava/lang/Boolean;)Ljava/lang/Boolean;
    .locals 0

    .line 1
    return-object p0
.end method

.method private static synthetic lambda$getNeverTranslateSiteSetting$6(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 1

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;->isEngineDeactivated(Ljava/lang/Throwable;)Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_0

    .line 6
    .line 7
    new-instance p0, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;

    .line 8
    .line 9
    const/16 v0, -0xc

    .line 10
    .line 11
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;-><init>(I)V

    .line 12
    .line 13
    .line 14
    return-object p0

    .line 15
    :cond_0
    new-instance p0, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;

    .line 16
    .line 17
    const/4 v0, -0x1

    .line 18
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;-><init>(I)V

    .line 19
    .line 20
    .line 21
    return-object p0
.end method

.method private static synthetic lambda$restoreOriginalPage$3(Ljava/lang/Void;)Ljava/lang/Void;
    .locals 0

    .line 1
    return-object p0
.end method

.method private static synthetic lambda$restoreOriginalPage$4(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 1

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;->isEngineDeactivated(Ljava/lang/Throwable;)Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_0

    .line 6
    .line 7
    new-instance p0, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;

    .line 8
    .line 9
    const/16 v0, -0xc

    .line 10
    .line 11
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;-><init>(I)V

    .line 12
    .line 13
    .line 14
    return-object p0

    .line 15
    :cond_0
    new-instance p0, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;

    .line 16
    .line 17
    const/4 v0, -0x4

    .line 18
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;-><init>(I)V

    .line 19
    .line 20
    .line 21
    return-object p0
.end method

.method private static synthetic lambda$setNeverTranslateSiteSetting$7(Ljava/lang/Void;)Ljava/lang/Void;
    .locals 0

    .line 1
    return-object p0
.end method

.method private static synthetic lambda$setNeverTranslateSiteSetting$8(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 1

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;->isEngineDeactivated(Ljava/lang/Throwable;)Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_0

    .line 6
    .line 7
    new-instance p0, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;

    .line 8
    .line 9
    const/16 v0, -0xc

    .line 10
    .line 11
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;-><init>(I)V

    .line 12
    .line 13
    .line 14
    return-object p0

    .line 15
    :cond_0
    new-instance p0, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;

    .line 16
    .line 17
    const/4 v0, -0x1

    .line 18
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;-><init>(I)V

    .line 19
    .line 20
    .line 21
    return-object p0
.end method

.method private synthetic lambda$translate$0(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 4

    .line 1
    invoke-virtual {p4}, Ljava/lang/Long;->longValue()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    const-wide/16 v2, 0x0

    .line 6
    .line 7
    cmp-long p4, v0, v2

    .line 8
    .line 9
    if-lez p4, :cond_0

    .line 10
    .line 11
    new-instance p0, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;

    .line 12
    .line 13
    const/16 p2, -0xb

    .line 14
    .line 15
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;-><init>(I)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 19
    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_0
    invoke-direct {p0, p2, p3}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->baseTranslate(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/GeckoResult;->completeFrom(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 27
    .line 28
    .line 29
    :goto_0
    const/4 p0, 0x0

    .line 30
    return-object p0
.end method


# virtual methods
.method public getHandler()Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->mHandler:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

    .line 2
    .line 3
    return-object p0
.end method

.method public getNeverTranslateSiteSetting()Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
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
    iget-object p0, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    const-string v0, "GeckoView:Translations:GetNeverTranslateSite"

    .line 11
    .line 12
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBoolean(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    new-instance v0, Lky0;

    .line 17
    .line 18
    const/16 v1, 0x16

    .line 19
    .line 20
    invoke-direct {v0, v1}, Lky0;-><init>(I)V

    .line 21
    .line 22
    .line 23
    new-instance v1, Lky0;

    .line 24
    .line 25
    const/16 v2, 0x17

    .line 26
    .line 27
    invoke-direct {v1, v2}, Lky0;-><init>(I)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    return-object p0
.end method

.method public restoreOriginalPage()Lorg/mozilla/geckoview/GeckoResult;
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

    .line 1
    invoke-static {}, Lux0;->g()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    const-string v0, "GeckoView:Translations:RestorePage"

    .line 11
    .line 12
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    new-instance v0, Lky0;

    .line 17
    .line 18
    const/16 v1, 0x12

    .line 19
    .line 20
    invoke-direct {v0, v1}, Lky0;-><init>(I)V

    .line 21
    .line 22
    .line 23
    new-instance v1, Lky0;

    .line 24
    .line 25
    const/16 v2, 0x13

    .line 26
    .line 27
    invoke-direct {v1, v2}, Lky0;-><init>(I)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    return-object p0
.end method

.method public setNeverTranslateSiteSetting(Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Boolean;",
            ")",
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
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 5
    .line 6
    const/4 v1, 0x2

    .line 7
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 11
    .line 12
    .line 13
    iget-object v1, v0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 14
    .line 15
    const-string v2, "neverTranslate"

    .line 16
    .line 17
    invoke-virtual {v1, v2, p1}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    iget-object p0, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 21
    .line 22
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    const-string p1, "GeckoView:Translations:SetNeverTranslateSite"

    .line 27
    .line 28
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    new-instance p1, Lky0;

    .line 33
    .line 34
    const/16 v0, 0x10

    .line 35
    .line 36
    invoke-direct {p1, v0}, Lky0;-><init>(I)V

    .line 37
    .line 38
    .line 39
    new-instance v0, Lky0;

    .line 40
    .line 41
    const/16 v1, 0x11

    .line 42
    .line 43
    invoke-direct {v0, v1}, Lky0;-><init>(I)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    return-object p0
.end method

.method public translate(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    if-eqz p3, :cond_0

    .line 2
    .line 3
    iget-boolean p3, p3, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions;->downloadModel:Z

    .line 4
    .line 5
    if-nez p3, :cond_0

    .line 6
    .line 7
    new-instance p3, Lorg/mozilla/geckoview/GeckoResult;

    .line 8
    .line 9
    invoke-direct {p3}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 10
    .line 11
    .line 12
    invoke-static {p1, p2}, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation;->checkPairDownloadSize(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    new-instance v1, Lho;

    .line 17
    .line 18
    invoke-direct {v1, p0, p3, p1, p2}, Lho;-><init>(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/String;Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 22
    .line 23
    .line 24
    return-object p3

    .line 25
    :cond_0
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->baseTranslate(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    return-object p0
.end method

.method public translate(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;",
            "Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 30
    iget-object v0, p1, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;->fromLanguage:Ljava/lang/String;

    iget-object p1, p1, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;->toLanguage:Ljava/lang/String;

    invoke-virtual {p0, v0, p1, p2}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->translate(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method
