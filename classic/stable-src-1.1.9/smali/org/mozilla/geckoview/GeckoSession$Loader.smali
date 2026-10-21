.class public Lorg/mozilla/geckoview/GeckoSession$Loader;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Loader"
.end annotation


# instance fields
.field private mAppLinkLaunchType:I

.field private mHeaderFilter:I

.field private mHeaders:Lorg/mozilla/gecko/util/GeckoBundle;

.field private mIsDataUri:Z

.field private mLoadFlags:I

.field private mOriginalInput:Ljava/lang/String;

.field private mReferrerSession:Lorg/mozilla/geckoview/GeckoSession;

.field private mReferrerUri:Ljava/lang/String;

.field private mTextDirectiveUserActivation:Z

.field private mUri:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mLoadFlags:I

    .line 6
    .line 7
    const/4 v1, 0x1

    .line 8
    iput v1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mHeaderFilter:I

    .line 9
    .line 10
    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mAppLinkLaunchType:I

    .line 11
    .line 12
    return-void
.end method

.method public static bridge synthetic a(Lorg/mozilla/geckoview/GeckoSession$Loader;)I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mAppLinkLaunchType:I

    .line 2
    .line 3
    return p0
.end method

.method public static bridge synthetic b(Lorg/mozilla/geckoview/GeckoSession$Loader;)I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mHeaderFilter:I

    .line 2
    .line 3
    return p0
.end method

.method public static bridge synthetic c(Lorg/mozilla/geckoview/GeckoSession$Loader;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mHeaders:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    return-object p0
.end method

.method private static createDataUri(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p1, :cond_0

    goto :goto_0

    .line 34
    :cond_0
    const-string p1, ""

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "data:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static createDataUri([BLjava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1
    if-eqz p1, :cond_0

    .line 2
    .line 3
    goto :goto_0

    .line 4
    :cond_0
    const-string p1, ""

    .line 5
    .line 6
    :goto_0
    const/4 v0, 0x2

    .line 7
    invoke-static {p0, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    new-instance v0, Ljava/lang/StringBuilder;

    .line 12
    .line 13
    const-string v1, "data:"

    .line 14
    .line 15
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    const-string p1, ";base64,"

    .line 22
    .line 23
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    .line 25
    .line 26
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    return-object p0
.end method

.method public static bridge synthetic d(Lorg/mozilla/geckoview/GeckoSession$Loader;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mIsDataUri:Z

    .line 2
    .line 3
    return p0
.end method

.method public static bridge synthetic e(Lorg/mozilla/geckoview/GeckoSession$Loader;)I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mLoadFlags:I

    .line 2
    .line 3
    return p0
.end method

.method private static equals(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0

    .line 124
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static bridge synthetic f(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mOriginalInput:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic g(Lorg/mozilla/geckoview/GeckoSession$Loader;)Lorg/mozilla/geckoview/GeckoSession;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mReferrerSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic h(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mReferrerUri:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic i(Lorg/mozilla/geckoview/GeckoSession$Loader;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mTextDirectiveUserActivation:Z

    .line 2
    .line 3
    return p0
.end method

.method public static bridge synthetic j(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mUri:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method


# virtual methods
.method public additionalHeaders(Ljava/util/Map;)Lorg/mozilla/geckoview/GeckoSession$Loader;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/mozilla/geckoview/GeckoSession$Loader;"
        }
    .end annotation

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/Map;->size()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 8
    .line 9
    .line 10
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 19
    .line 20
    .line 21
    move-result v1

    .line 22
    if-eqz v1, :cond_1

    .line 23
    .line 24
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    check-cast v1, Ljava/util/Map$Entry;

    .line 29
    .line 30
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    if-nez v2, :cond_0

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_0
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    check-cast v2, Ljava/lang/String;

    .line 42
    .line 43
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v1

    .line 47
    check-cast v1, Ljava/lang/String;

    .line 48
    .line 49
    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    goto :goto_0

    .line 53
    :cond_1
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mHeaders:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 54
    .line 55
    return-object p0
.end method

.method public appLinkLaunchType(I)Lorg/mozilla/geckoview/GeckoSession$Loader;
    .locals 0

    .line 1
    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mAppLinkLaunchType:I

    .line 2
    .line 3
    return-object p0
.end method

.method public data(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$Loader;
    .locals 0

    .line 11
    invoke-static {p1, p2}, Lorg/mozilla/geckoview/GeckoSession$Loader;->createDataUri(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mUri:Ljava/lang/String;

    const/4 p1, 0x1

    .line 12
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mIsDataUri:Z

    return-object p0
.end method

.method public data([BLjava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$Loader;
    .locals 0

    .line 1
    invoke-static {p1, p2}, Lorg/mozilla/geckoview/GeckoSession$Loader;->createDataUri([BLjava/lang/String;)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mUri:Ljava/lang/String;

    .line 6
    .line 7
    const/4 p1, 0x1

    .line 8
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mIsDataUri:Z

    .line 9
    .line 10
    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 1
    instance-of v0, p1, Lorg/mozilla/geckoview/GeckoSession$Loader;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    return v1

    .line 7
    :cond_0
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$Loader;

    .line 8
    .line 9
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mUri:Ljava/lang/String;

    .line 10
    .line 11
    iget-object v2, p1, Lorg/mozilla/geckoview/GeckoSession$Loader;->mUri:Ljava/lang/String;

    .line 12
    .line 13
    invoke-static {v0, v2}, Lorg/mozilla/geckoview/GeckoSession$Loader;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-eqz v0, :cond_1

    .line 18
    .line 19
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mReferrerSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 20
    .line 21
    iget-object v2, p1, Lorg/mozilla/geckoview/GeckoSession$Loader;->mReferrerSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 22
    .line 23
    invoke-static {v0, v2}, Lorg/mozilla/geckoview/GeckoSession$Loader;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    if-eqz v0, :cond_1

    .line 28
    .line 29
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mReferrerUri:Ljava/lang/String;

    .line 30
    .line 31
    iget-object v2, p1, Lorg/mozilla/geckoview/GeckoSession$Loader;->mReferrerUri:Ljava/lang/String;

    .line 32
    .line 33
    invoke-static {v0, v2}, Lorg/mozilla/geckoview/GeckoSession$Loader;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    move-result v0

    .line 37
    if-eqz v0, :cond_1

    .line 38
    .line 39
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mHeaders:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 40
    .line 41
    iget-object v2, p1, Lorg/mozilla/geckoview/GeckoSession$Loader;->mHeaders:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 42
    .line 43
    invoke-static {v0, v2}, Lorg/mozilla/geckoview/GeckoSession$Loader;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    move-result v0

    .line 47
    if-eqz v0, :cond_1

    .line 48
    .line 49
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mLoadFlags:I

    .line 50
    .line 51
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    iget v2, p1, Lorg/mozilla/geckoview/GeckoSession$Loader;->mLoadFlags:I

    .line 56
    .line 57
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 58
    .line 59
    .line 60
    move-result-object v2

    .line 61
    invoke-static {v0, v2}, Lorg/mozilla/geckoview/GeckoSession$Loader;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 62
    .line 63
    .line 64
    move-result v0

    .line 65
    if-eqz v0, :cond_1

    .line 66
    .line 67
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mIsDataUri:Z

    .line 68
    .line 69
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 70
    .line 71
    .line 72
    move-result-object v0

    .line 73
    iget-boolean v2, p1, Lorg/mozilla/geckoview/GeckoSession$Loader;->mIsDataUri:Z

    .line 74
    .line 75
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 76
    .line 77
    .line 78
    move-result-object v2

    .line 79
    invoke-static {v0, v2}, Lorg/mozilla/geckoview/GeckoSession$Loader;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 80
    .line 81
    .line 82
    move-result v0

    .line 83
    if-eqz v0, :cond_1

    .line 84
    .line 85
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mHeaderFilter:I

    .line 86
    .line 87
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 88
    .line 89
    .line 90
    move-result-object v0

    .line 91
    iget v2, p1, Lorg/mozilla/geckoview/GeckoSession$Loader;->mHeaderFilter:I

    .line 92
    .line 93
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 94
    .line 95
    .line 96
    move-result-object v2

    .line 97
    invoke-static {v0, v2}, Lorg/mozilla/geckoview/GeckoSession$Loader;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 98
    .line 99
    .line 100
    move-result v0

    .line 101
    if-eqz v0, :cond_1

    .line 102
    .line 103
    iget-boolean p0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mTextDirectiveUserActivation:Z

    .line 104
    .line 105
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 106
    .line 107
    .line 108
    move-result-object p0

    .line 109
    iget-boolean p1, p1, Lorg/mozilla/geckoview/GeckoSession$Loader;->mTextDirectiveUserActivation:Z

    .line 110
    .line 111
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 112
    .line 113
    .line 114
    move-result-object p1

    .line 115
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 116
    .line 117
    .line 118
    move-result p0

    .line 119
    if-eqz p0, :cond_1

    .line 120
    .line 121
    const/4 p0, 0x1

    .line 122
    return p0

    .line 123
    :cond_1
    return v1
.end method

.method public flags(I)Lorg/mozilla/geckoview/GeckoSession$Loader;
    .locals 0

    .line 1
    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mLoadFlags:I

    .line 2
    .line 3
    return-object p0
.end method

.method public hashCode()I
    .locals 7

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mUri:Ljava/lang/String;

    .line 2
    .line 3
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mReferrerSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 4
    .line 5
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mReferrerUri:Ljava/lang/String;

    .line 6
    .line 7
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mHeaders:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 8
    .line 9
    iget v4, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mLoadFlags:I

    .line 10
    .line 11
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 12
    .line 13
    .line 14
    move-result-object v4

    .line 15
    iget-boolean v5, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mIsDataUri:Z

    .line 16
    .line 17
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 18
    .line 19
    .line 20
    move-result-object v5

    .line 21
    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mHeaderFilter:I

    .line 22
    .line 23
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 24
    .line 25
    .line 26
    move-result-object v6

    .line 27
    filled-new-array/range {v0 .. v6}, [Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    invoke-static {p0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    .line 32
    .line 33
    .line 34
    move-result p0

    .line 35
    return p0
.end method

.method public headerFilter(I)Lorg/mozilla/geckoview/GeckoSession$Loader;
    .locals 0

    .line 1
    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mHeaderFilter:I

    .line 2
    .line 3
    return-object p0
.end method

.method public originalInput(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$Loader;
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mOriginalInput:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public referrer(Landroid/net/Uri;)Lorg/mozilla/geckoview/GeckoSession$Loader;
    .locals 0

    .line 1
    if-eqz p1, :cond_0

    .line 2
    .line 3
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    goto :goto_0

    .line 8
    :cond_0
    const/4 p1, 0x0

    .line 9
    :goto_0
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mReferrerUri:Ljava/lang/String;

    .line 10
    .line 11
    return-object p0
.end method

.method public referrer(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$Loader;
    .locals 0

    .line 13
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mReferrerUri:Ljava/lang/String;

    return-object p0
.end method

.method public referrer(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSession$Loader;
    .locals 0

    .line 12
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mReferrerSession:Lorg/mozilla/geckoview/GeckoSession;

    return-object p0
.end method

.method public textDirectiveUserActivation(Z)Lorg/mozilla/geckoview/GeckoSession$Loader;
    .locals 0

    .line 1
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mTextDirectiveUserActivation:Z

    .line 2
    .line 3
    return-object p0
.end method

.method public uri(Landroid/net/Uri;)Lorg/mozilla/geckoview/GeckoSession$Loader;
    .locals 0

    .line 1
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mUri:Ljava/lang/String;

    .line 6
    .line 7
    const/4 p1, 0x0

    .line 8
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mIsDataUri:Z

    .line 9
    .line 10
    return-object p0
.end method

.method public uri(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$Loader;
    .locals 0

    .line 11
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mUri:Ljava/lang/String;

    const/4 p1, 0x0

    .line 12
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoSession$Loader;->mIsDataUri:Z

    return-object p0
.end method
