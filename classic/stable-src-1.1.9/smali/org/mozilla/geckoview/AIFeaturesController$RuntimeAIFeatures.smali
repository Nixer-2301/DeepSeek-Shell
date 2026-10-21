.class public Lorg/mozilla/geckoview/AIFeaturesController$RuntimeAIFeatures;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/AIFeaturesController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RuntimeAIFeatures"
.end annotation


# static fields
.field private static final LIST_FEATURES_EVENT:Ljava/lang/String; = "GeckoView:AIFeature:ListFeatures"

.field private static final MAKE_FEATURE_AVAILABLE_EVENT:Ljava/lang/String; = "GeckoView:AIFeature:MakeAvailable"

.field private static final SET_FEATURE_ENABLED_EVENT:Ljava/lang/String; = "GeckoView:AIFeature:SetEnabled"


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

.method public static synthetic a(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/Map;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/AIFeaturesController$RuntimeAIFeatures;->lambda$listFeatures$0(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/Map;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic b(Ljava/lang/Void;)Ljava/lang/Void;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/AIFeaturesController$RuntimeAIFeatures;->lambda$makeFeatureAvailable$3(Ljava/lang/Void;)Ljava/lang/Void;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic c(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/AIFeaturesController$RuntimeAIFeatures;->lambda$makeFeatureAvailable$4(Ljava/lang/Throwable;)Ljava/lang/Throwable;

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
    invoke-static {p0}, Lorg/mozilla/geckoview/AIFeaturesController$RuntimeAIFeatures;->lambda$setFeatureEnablement$2(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic e(Ljava/lang/Void;)Ljava/lang/Void;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/AIFeaturesController$RuntimeAIFeatures;->lambda$setFeatureEnablement$1(Ljava/lang/Void;)Ljava/lang/Void;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private static lambda$listFeatures$0(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/Map;
    .locals 6

    .line 1
    new-instance v0, Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    :try_start_0
    const-string v1, "features"

    .line 7
    .line 8
    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->g(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    if-eqz p0, :cond_1

    .line 13
    .line 14
    array-length v1, p0

    .line 15
    const/4 v2, 0x0

    .line 16
    :goto_0
    if-ge v2, v1, :cond_1

    .line 17
    .line 18
    aget-object v3, p0, v2

    .line 19
    .line 20
    const-string v4, "featureId"

    .line 21
    .line 22
    const/4 v5, 0x0

    .line 23
    invoke-virtual {v3, v4, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v4

    .line 27
    if-eqz v4, :cond_0

    .line 28
    .line 29
    invoke-static {v3}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;

    .line 30
    .line 31
    .line 32
    move-result-object v3

    .line 33
    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 34
    .line 35
    .line 36
    :cond_0
    add-int/lit8 v2, v2, 0x1

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_1
    return-object v0

    .line 40
    :catch_0
    move-exception p0

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    .line 42
    .line 43
    const-string v1, "An issue occurred while deserializing AI features: "

    .line 44
    .line 45
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 49
    .line 50
    .line 51
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    const-string v0, "AIFeaturesController"

    .line 56
    .line 57
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    .line 59
    .line 60
    new-instance p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeaturesException;

    .line 61
    .line 62
    const/4 v0, -0x2

    .line 63
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeaturesException;-><init>(I)V

    .line 64
    .line 65
    .line 66
    throw p0
.end method

.method private static synthetic lambda$makeFeatureAvailable$3(Ljava/lang/Void;)Ljava/lang/Void;
    .locals 0

    .line 1
    return-object p0
.end method

.method private static synthetic lambda$makeFeatureAvailable$4(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 1

    .line 1
    check-cast p0, Lnt;

    .line 2
    .line 3
    iget-object p0, p0, Lnt;->c:Ljava/lang/Object;

    .line 4
    .line 5
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    const-string v0, "Unknown AI feature"

    .line 10
    .line 11
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    if-eqz p0, :cond_0

    .line 16
    .line 17
    new-instance p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeaturesException;

    .line 18
    .line 19
    const/4 v0, -0x3

    .line 20
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeaturesException;-><init>(I)V

    .line 21
    .line 22
    .line 23
    throw p0

    .line 24
    :cond_0
    new-instance p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeaturesException;

    .line 25
    .line 26
    const/4 v0, -0x5

    .line 27
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeaturesException;-><init>(I)V

    .line 28
    .line 29
    .line 30
    throw p0
.end method

.method private static synthetic lambda$setFeatureEnablement$1(Ljava/lang/Void;)Ljava/lang/Void;
    .locals 0

    .line 1
    return-object p0
.end method

.method private static synthetic lambda$setFeatureEnablement$2(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 1

    .line 1
    check-cast p0, Lnt;

    .line 2
    .line 3
    iget-object p0, p0, Lnt;->c:Ljava/lang/Object;

    .line 4
    .line 5
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    const-string v0, "Unknown AI feature"

    .line 10
    .line 11
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    if-eqz p0, :cond_0

    .line 16
    .line 17
    new-instance p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeaturesException;

    .line 18
    .line 19
    const/4 v0, -0x3

    .line 20
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeaturesException;-><init>(I)V

    .line 21
    .line 22
    .line 23
    throw p0

    .line 24
    :cond_0
    new-instance p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeaturesException;

    .line 25
    .line 26
    const/4 v0, -0x4

    .line 27
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeaturesException;-><init>(I)V

    .line 28
    .line 29
    .line 30
    throw p0
.end method

.method public static listFeatures()Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;",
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
    move-result-object v0

    .line 8
    const-string v1, "GeckoView:AIFeature:ListFeatures"

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    new-instance v1, Llq;

    .line 15
    .line 16
    const/4 v2, 0x6

    .line 17
    invoke-direct {v1, v2}, Llq;-><init>(I)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    return-object v0
.end method

.method public static makeFeatureAvailable(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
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
    const/4 v1, 0x1

    .line 7
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 8
    .line 9
    .line 10
    const-string v1, "featureId"

    .line 11
    .line 12
    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    const-string v1, "GeckoView:AIFeature:MakeAvailable"

    .line 20
    .line 21
    invoke-virtual {p0, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    new-instance v0, Llq;

    .line 26
    .line 27
    const/4 v1, 0x7

    .line 28
    invoke-direct {v0, v1}, Llq;-><init>(I)V

    .line 29
    .line 30
    .line 31
    new-instance v1, Llq;

    .line 32
    .line 33
    const/16 v2, 0x8

    .line 34
    .line 35
    invoke-direct {v1, v2}, Llq;-><init>(I)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    return-object p0
.end method

.method public static setFeatureEnablement(Ljava/lang/String;Z)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z)",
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
    const-string v1, "featureId"

    .line 11
    .line 12
    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    const-string p0, "isEnabled"

    .line 16
    .line 17
    invoke-virtual {v0, p0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 18
    .line 19
    .line 20
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    const-string p1, "GeckoView:AIFeature:SetEnabled"

    .line 25
    .line 26
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    new-instance p1, Llq;

    .line 31
    .line 32
    const/4 v0, 0x4

    .line 33
    invoke-direct {p1, v0}, Llq;-><init>(I)V

    .line 34
    .line 35
    .line 36
    new-instance v0, Llq;

    .line 37
    .line 38
    const/4 v1, 0x5

    .line 39
    invoke-direct {v0, v1}, Llq;-><init>(I)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    return-object p0
.end method
