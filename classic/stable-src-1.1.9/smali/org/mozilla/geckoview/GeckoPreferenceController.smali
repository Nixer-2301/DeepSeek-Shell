.class public Lorg/mozilla/geckoview/GeckoPreferenceController;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;,
        Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;,
        Lorg/mozilla/geckoview/GeckoPreferenceController$PrefBranch;,
        Lorg/mozilla/geckoview/GeckoPreferenceController$PrefType;,
        Lorg/mozilla/geckoview/GeckoPreferenceController$Observer;
    }
.end annotation

.annotation build Lorg/mozilla/geckoview/ExperimentalGeckoViewApi;
.end annotation


# static fields
.field private static final CLEAR_PREF:Ljava/lang/String; = "GeckoView:Preferences:ClearPref"

.field private static final DEBUG:Z = false

.field private static final GET_PREF:Ljava/lang/String; = "GeckoView:Preferences:GetPref"

.field private static final LOGTAG:Ljava/lang/String; = "GeckoPreference"

.field public static final PREF_BRANCH_DEFAULT:I = 0x1

.field public static final PREF_BRANCH_USER:I = 0x0

.field public static final PREF_TYPE_BOOL:I = 0x80

.field public static final PREF_TYPE_INT:I = 0x40

.field public static final PREF_TYPE_INVALID:I = 0x0

.field public static final PREF_TYPE_STRING:I = 0x20

.field private static final SET_PREF:Ljava/lang/String; = "GeckoView:Preferences:SetPref"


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
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController;->lambda$setGeckoPrefs$10(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/Map;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic b(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Void;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController;->lambda$setGeckoPref$4(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Void;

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
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController;->lambda$setGeckoPref$7(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static clearGeckoUserPref(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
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
    const-string v1, "pref"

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
    const-string v1, "GeckoView:Preferences:ClearPref"

    .line 20
    .line 21
    invoke-virtual {p0, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    return-object p0
.end method

.method public static synthetic d(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController;->lambda$setGeckoPref$9(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic e(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController;->lambda$getGeckoPrefs$2(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic f(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Void;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController;->lambda$setGeckoPref$8(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Void;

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
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController;->lambda$setGeckoPref$5(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static getGeckoPref(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference<",
            "*>;>;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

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
    filled-new-array {p0}, [Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    new-instance v2, Ljava/util/ArrayList;

    .line 15
    .line 16
    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 17
    .line 18
    .line 19
    const/4 v3, 0x0

    .line 20
    aget-object p0, p0, v3

    .line 21
    .line 22
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    invoke-virtual {v2, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    const-string v2, "prefs"

    .line 33
    .line 34
    invoke-virtual {v0, v2, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->v(Ljava/lang/String;Ljava/util/List;)V

    .line 35
    .line 36
    .line 37
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    const-string v2, "GeckoView:Preferences:GetPref"

    .line 42
    .line 43
    invoke-virtual {p0, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    new-instance v0, Loy;

    .line 48
    .line 49
    invoke-direct {v0, v1}, Loy;-><init>(I)V

    .line 50
    .line 51
    .line 52
    new-instance v1, Loy;

    .line 53
    .line 54
    const/4 v2, 0x2

    .line 55
    invoke-direct {v1, v2}, Loy;-><init>(I)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    return-object p0
.end method

.method public static getGeckoPrefs(Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference<",
            "*>;>;>;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 1
    invoke-static {}, Lux0;->a()V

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
    const-string v1, "prefs"

    .line 11
    .line 12
    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->v(Ljava/lang/String;Ljava/util/List;)V

    .line 13
    .line 14
    .line 15
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    const-string v1, "GeckoView:Preferences:GetPref"

    .line 20
    .line 21
    invoke-virtual {p0, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    new-instance v0, Lsm;

    .line 26
    .line 27
    const/16 v1, 0x16

    .line 28
    .line 29
    invoke-direct {v0, v1}, Lsm;-><init>(I)V

    .line 30
    .line 31
    .line 32
    new-instance v1, Lsm;

    .line 33
    .line 34
    const/16 v2, 0x17

    .line 35
    .line 36
    invoke-direct {v1, v2}, Lsm;-><init>(I)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    return-object p0
.end method

.method public static synthetic h(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController;->lambda$getGeckoPref$1(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic i(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Void;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController;->lambda$setGeckoPref$6(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Void;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic j(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController;->lambda$setGeckoPrefs$11(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic k(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController;->lambda$getGeckoPrefs$3(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic l(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController;->lambda$getGeckoPref$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private static synthetic lambda$getGeckoPref$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;
    .locals 3

    .line 1
    if-eqz p0, :cond_2

    .line 2
    .line 3
    const-string v0, "prefs"

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->g(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    const-string v0, "Could not deserialize the preference."

    .line 10
    .line 11
    if-eqz p0, :cond_1

    .line 12
    .line 13
    array-length v1, p0

    .line 14
    const/4 v2, 0x1

    .line 15
    if-ne v1, v2, :cond_1

    .line 16
    .line 17
    const/4 v1, 0x0

    .line 18
    aget-object p0, p0, v1

    .line 19
    .line 20
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    if-eqz p0, :cond_0

    .line 25
    .line 26
    return-object p0

    .line 27
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    .line 28
    .line 29
    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    throw p0

    .line 33
    :cond_1
    new-instance p0, Ljava/lang/Exception;

    .line 34
    .line 35
    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    throw p0

    .line 39
    :cond_2
    new-instance p0, Ljava/lang/Exception;

    .line 40
    .line 41
    const-string v0, "Received a null preference message."

    .line 42
    .line 43
    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    throw p0
.end method

.method private static synthetic lambda$getGeckoPref$1(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 1

    .line 1
    new-instance p0, Ljava/lang/Exception;

    .line 2
    .line 3
    const-string v0, "Could not retrieve the preference."

    .line 4
    .line 5
    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-object p0
.end method

.method private static synthetic lambda$getGeckoPrefs$2(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 1

    .line 1
    if-eqz p0, :cond_1

    .line 2
    .line 3
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;->fromBundleArray(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    return-object p0

    .line 10
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    .line 11
    .line 12
    const-string v0, "Could not deserialize the preference."

    .line 13
    .line 14
    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    throw p0

    .line 18
    :cond_1
    new-instance p0, Ljava/lang/Exception;

    .line 19
    .line 20
    const-string v0, "Received a null preference message."

    .line 21
    .line 22
    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    throw p0
.end method

.method private static synthetic lambda$getGeckoPrefs$3(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 1

    .line 1
    new-instance p0, Ljava/lang/Exception;

    .line 2
    .line 3
    const-string v0, "Could not retrieve the preferences."

    .line 4
    .line 5
    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-object p0
.end method

.method private static synthetic lambda$setGeckoPref$4(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Void;
    .locals 1

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController;->parseResponseFromSetting(Lorg/mozilla/gecko/util/GeckoBundle;)Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x0

    .line 8
    return-object p0

    .line 9
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    .line 10
    .line 11
    const-string v0, "Unable to set preference."

    .line 12
    .line 13
    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    throw p0
.end method

.method private static synthetic lambda$setGeckoPref$5(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 1

    .line 1
    new-instance p0, Ljava/lang/Exception;

    .line 2
    .line 3
    const-string v0, "Could not retrieve the results."

    .line 4
    .line 5
    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-object p0
.end method

.method private static synthetic lambda$setGeckoPref$6(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Void;
    .locals 1

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController;->parseResponseFromSetting(Lorg/mozilla/gecko/util/GeckoBundle;)Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x0

    .line 8
    return-object p0

    .line 9
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    .line 10
    .line 11
    const-string v0, "Unable to set preference."

    .line 12
    .line 13
    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    throw p0
.end method

.method private static synthetic lambda$setGeckoPref$7(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 1

    .line 1
    new-instance p0, Ljava/lang/Exception;

    .line 2
    .line 3
    const-string v0, "Could not retrieve the results."

    .line 4
    .line 5
    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-object p0
.end method

.method private static synthetic lambda$setGeckoPref$8(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Void;
    .locals 1

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController;->parseResponseFromSetting(Lorg/mozilla/gecko/util/GeckoBundle;)Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x0

    .line 8
    return-object p0

    .line 9
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    .line 10
    .line 11
    const-string v0, "Unable to set preference."

    .line 12
    .line 13
    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    throw p0
.end method

.method private static synthetic lambda$setGeckoPref$9(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 1

    .line 1
    new-instance p0, Ljava/lang/Exception;

    .line 2
    .line 3
    const-string v0, "Could not retrieve the results."

    .line 4
    .line 5
    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-object p0
.end method

.method private static lambda$setGeckoPrefs$10(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/Map;
    .locals 7

    .line 1
    if-eqz p0, :cond_3

    .line 2
    .line 3
    const-string v0, "prefs"

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->g(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    if-eqz p0, :cond_2

    .line 10
    .line 11
    new-instance v0, Ljava/util/HashMap;

    .line 12
    .line 13
    array-length v1, p0

    .line 14
    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 15
    .line 16
    .line 17
    array-length v1, p0

    .line 18
    const/4 v2, 0x0

    .line 19
    move v3, v2

    .line 20
    :goto_0
    if-ge v3, v1, :cond_1

    .line 21
    .line 22
    aget-object v4, p0, v3

    .line 23
    .line 24
    const-string v5, "pref"

    .line 25
    .line 26
    const/4 v6, 0x0

    .line 27
    invoke-virtual {v4, v5, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v5

    .line 31
    const-string v6, "isSet"

    .line 32
    .line 33
    invoke-virtual {v4, v6, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 34
    .line 35
    .line 36
    move-result v4

    .line 37
    if-eqz v5, :cond_0

    .line 38
    .line 39
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 40
    .line 41
    .line 42
    move-result-object v4

    .line 43
    invoke-virtual {v0, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    add-int/lit8 v3, v3, 0x1

    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    .line 50
    .line 51
    const-string v0, "Received a null preference name."

    .line 52
    .line 53
    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    throw p0

    .line 57
    :cond_1
    return-object v0

    .line 58
    :cond_2
    new-instance p0, Ljava/lang/Exception;

    .line 59
    .line 60
    const-string v0, "Received a null result bundle."

    .line 61
    .line 62
    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    throw p0

    .line 66
    :cond_3
    new-instance p0, Ljava/lang/Exception;

    .line 67
    .line 68
    const-string v0, "Received a null result message."

    .line 69
    .line 70
    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 71
    .line 72
    .line 73
    throw p0
.end method

.method private static synthetic lambda$setGeckoPrefs$11(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 1

    .line 1
    new-instance p0, Ljava/lang/Exception;

    .line 2
    .line 3
    const-string v0, "Could not retrieve the results."

    .line 4
    .line 5
    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-object p0
.end method

.method private static parseResponseFromSetting(Lorg/mozilla/gecko/util/GeckoBundle;)Z
    .locals 3

    .line 1
    if-eqz p0, :cond_2

    .line 2
    .line 3
    const-string v0, "prefs"

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->g(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    if-eqz p0, :cond_1

    .line 10
    .line 11
    array-length v0, p0

    .line 12
    const/4 v1, 0x1

    .line 13
    const/4 v2, 0x0

    .line 14
    if-ne v0, v1, :cond_0

    .line 15
    .line 16
    aget-object p0, p0, v2

    .line 17
    .line 18
    const-string v0, "isSet"

    .line 19
    .line 20
    invoke-virtual {p0, v0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 21
    .line 22
    .line 23
    move-result p0

    .line 24
    return p0

    .line 25
    :cond_0
    return v2

    .line 26
    :cond_1
    new-instance p0, Ljava/lang/Exception;

    .line 27
    .line 28
    const-string v0, "Received a null result bundle."

    .line 29
    .line 30
    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    throw p0

    .line 34
    :cond_2
    new-instance p0, Ljava/lang/Exception;

    .line 35
    .line 36
    const-string v0, "Received a null result message."

    .line 37
    .line 38
    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    throw p0
.end method

.method public static setGeckoPref(Ljava/lang/String;Ljava/lang/Boolean;I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            "I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 82
    invoke-static {}, Lux0;->g()V

    .line 83
    invoke-static {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setBoolPref(Ljava/lang/String;Ljava/lang/Boolean;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object p0

    .line 84
    new-instance p1, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 85
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    .line 86
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 87
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 p2, 0x0

    aget-object p0, p0, p2

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    .line 88
    invoke-virtual {p1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->r(Ljava/util/List;)V

    .line 89
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p0

    const-string v0, "GeckoView:Preferences:SetPref"

    .line 90
    invoke-virtual {p0, v0, p1}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    new-instance p1, Lsm;

    const/16 v0, 0x1d

    invoke-direct {p1, v0}, Lsm;-><init>(I)V

    new-instance v0, Loy;

    invoke-direct {v0, p2}, Loy;-><init>(I)V

    .line 91
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public static setGeckoPref(Ljava/lang/String;Ljava/lang/Integer;I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            "I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/mozilla/geckoview/HandlerThread;
    .end annotation

    .line 72
    invoke-static {}, Lux0;->g()V

    .line 73
    invoke-static {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setIntPref(Ljava/lang/String;Ljava/lang/Integer;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object p0

    .line 74
    new-instance p1, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 75
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    .line 76
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 77
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 p2, 0x0

    aget-object p0, p0, p2

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    .line 78
    invoke-virtual {p1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->r(Ljava/util/List;)V

    .line 79
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p0

    const-string p2, "GeckoView:Preferences:SetPref"

    .line 80
    invoke-virtual {p0, p2, p1}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    new-instance p1, Lsm;

    const/16 p2, 0x19

    invoke-direct {p1, p2}, Lsm;-><init>(I)V

    new-instance p2, Lsm;

    const/16 v0, 0x1a

    invoke-direct {p2, v0}, Lsm;-><init>(I)V

    .line 81
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public static setGeckoPref(Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I)",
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
    invoke-static {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setStringPref(Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    new-instance p1, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 9
    .line 10
    const/4 p2, 0x1

    .line 11
    invoke-direct {p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    filled-new-array {p0}, [Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    new-instance v0, Ljava/util/ArrayList;

    .line 23
    .line 24
    invoke-direct {v0, p2}, Ljava/util/ArrayList;-><init>(I)V

    .line 25
    .line 26
    .line 27
    const/4 p2, 0x0

    .line 28
    aget-object p0, p0, p2

    .line 29
    .line 30
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    invoke-virtual {p1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->r(Ljava/util/List;)V

    .line 41
    .line 42
    .line 43
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    const-string p2, "GeckoView:Preferences:SetPref"

    .line 48
    .line 49
    invoke-virtual {p0, p2, p1}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    new-instance p1, Lsm;

    .line 54
    .line 55
    const/16 p2, 0x1b

    .line 56
    .line 57
    invoke-direct {p1, p2}, Lsm;-><init>(I)V

    .line 58
    .line 59
    .line 60
    new-instance p2, Lsm;

    .line 61
    .line 62
    const/16 v0, 0x1c

    .line 63
    .line 64
    invoke-direct {p2, v0}, Lsm;-><init>(I)V

    .line 65
    .line 66
    .line 67
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    return-object p0
.end method

.method public static setGeckoPrefs(Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference<",
            "*>;>;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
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
    new-instance v0, Ljava/util/ArrayList;

    .line 5
    .line 6
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 7
    .line 8
    .line 9
    move-result v1

    .line 10
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 11
    .line 12
    .line 13
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 18
    .line 19
    .line 20
    move-result v1

    .line 21
    if-eqz v1, :cond_0

    .line 22
    .line 23
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    check-cast v1, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    .line 28
    .line 29
    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_0
    new-instance p0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 38
    .line 39
    const/4 v1, 0x1

    .line 40
    invoke-direct {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->r(Ljava/util/List;)V

    .line 44
    .line 45
    .line 46
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    const-string v1, "GeckoView:Preferences:SetPref"

    .line 51
    .line 52
    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    new-instance v0, Lsm;

    .line 57
    .line 58
    const/16 v1, 0x15

    .line 59
    .line 60
    invoke-direct {v0, v1}, Lsm;-><init>(I)V

    .line 61
    .line 62
    .line 63
    new-instance v1, Lsm;

    .line 64
    .line 65
    const/16 v2, 0x18

    .line 66
    .line 67
    invoke-direct {v1, v2}, Lsm;-><init>(I)V

    .line 68
    .line 69
    .line 70
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    .line 71
    .line 72
    .line 73
    move-result-object p0

    .line 74
    return-object p0
.end method

.method public static toBranchString(I)Ljava/lang/String;
    .locals 3

    .line 1
    if-eqz p0, :cond_1

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    const-string v1, "default"

    .line 5
    .line 6
    if-eq p0, v0, :cond_0

    .line 7
    .line 8
    new-instance v0, Ljava/lang/StringBuilder;

    .line 9
    .line 10
    const-string v2, "Tried to convert an unknown pref branch of "

    .line 11
    .line 12
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    const-string p0, " !"

    .line 19
    .line 20
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    const-string v0, "GeckoPreference"

    .line 28
    .line 29
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    .line 31
    .line 32
    :cond_0
    return-object v1

    .line 33
    :cond_1
    const-string p0, "user"

    .line 34
    .line 35
    return-object p0
.end method

.method public static toTypeString(I)Ljava/lang/String;
    .locals 1

    .line 1
    if-eqz p0, :cond_3

    .line 2
    .line 3
    const/16 v0, 0x20

    .line 4
    .line 5
    if-eq p0, v0, :cond_2

    .line 6
    .line 7
    const/16 v0, 0x40

    .line 8
    .line 9
    if-eq p0, v0, :cond_1

    .line 10
    .line 11
    const/16 v0, 0x80

    .line 12
    .line 13
    if-eq p0, v0, :cond_0

    .line 14
    .line 15
    const-string p0, "UNKNOWN"

    .line 16
    .line 17
    return-object p0

    .line 18
    :cond_0
    const-string p0, "PREF_BOOL"

    .line 19
    .line 20
    return-object p0

    .line 21
    :cond_1
    const-string p0, "PREF_INT"

    .line 22
    .line 23
    return-object p0

    .line 24
    :cond_2
    const-string p0, "PREF_STRING"

    .line 25
    .line 26
    return-object p0

    .line 27
    :cond_3
    const-string p0, "PREF_INVALID"

    .line 28
    .line 29
    return-object p0
.end method
