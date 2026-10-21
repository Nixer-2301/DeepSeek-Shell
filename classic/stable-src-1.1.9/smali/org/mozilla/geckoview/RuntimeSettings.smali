.class public abstract Lorg/mozilla/geckoview/RuntimeSettings;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/RuntimeSettings$Pref;,
        Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;,
        Lorg/mozilla/geckoview/RuntimeSettings$Builder;
    }
.end annotation


# instance fields
.field private final mChildren:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/geckoview/RuntimeSettings;",
            ">;"
        }
    .end annotation
.end field

.field private mParent:Lorg/mozilla/geckoview/RuntimeSettings;

.field private final mPrefs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "*>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 22
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/RuntimeSettings;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;)V

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/RuntimeSettings;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/ArrayList;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mPrefs:Ljava/util/ArrayList;

    .line 10
    .line 11
    new-instance v0, Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mChildren:Ljava/util/ArrayList;

    .line 17
    .line 18
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/RuntimeSettings;->setParent(Lorg/mozilla/geckoview/RuntimeSettings;)V

    .line 19
    .line 20
    .line 21
    return-void
.end method

.method public static synthetic a(Ljava/util/ArrayList;Lorg/mozilla/geckoview/RuntimeSettings$Pref;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/RuntimeSettings;->lambda$commitResetPrefs$1(Ljava/util/ArrayList;Lorg/mozilla/geckoview/RuntimeSettings$Pref;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private addChild(Lorg/mozilla/geckoview/RuntimeSettings;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mChildren:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public static synthetic b(Ld7;Lorg/mozilla/geckoview/RuntimeSettings$Pref;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/RuntimeSettings;->lambda$getPrefsMap$0(Ld7;Lorg/mozilla/geckoview/RuntimeSettings$Pref;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private forAllPrefs(Lorg/mozilla/geckoview/GeckoResult$Consumer;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult$Consumer<",
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "*>;>;)V"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mChildren:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const/4 v2, 0x0

    .line 8
    move v3, v2

    .line 9
    :goto_0
    if-ge v3, v1, :cond_0

    .line 10
    .line 11
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v4

    .line 15
    add-int/lit8 v3, v3, 0x1

    .line 16
    .line 17
    check-cast v4, Lorg/mozilla/geckoview/RuntimeSettings;

    .line 18
    .line 19
    invoke-direct {v4, p1}, Lorg/mozilla/geckoview/RuntimeSettings;->forAllPrefs(Lorg/mozilla/geckoview/GeckoResult$Consumer;)V

    .line 20
    .line 21
    .line 22
    goto :goto_0

    .line 23
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mPrefs:Ljava/util/ArrayList;

    .line 24
    .line 25
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    :goto_1
    if-ge v2, v0, :cond_1

    .line 30
    .line 31
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    add-int/lit8 v2, v2, 0x1

    .line 36
    .line 37
    check-cast v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 38
    .line 39
    invoke-interface {p1, v1}, Lorg/mozilla/geckoview/GeckoResult$Consumer;->accept(Ljava/lang/Object;)V

    .line 40
    .line 41
    .line 42
    goto :goto_1

    .line 43
    :cond_1
    return-void
.end method

.method private static synthetic lambda$commitResetPrefs$1(Ljava/util/ArrayList;Lorg/mozilla/geckoview/RuntimeSettings$Pref;)V
    .locals 1

    .line 1
    invoke-virtual {p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->hasDefault()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    invoke-virtual {p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->isSet()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-nez v0, :cond_0

    .line 12
    .line 13
    return-void

    .line 14
    :cond_0
    iget-object p1, p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->name:Ljava/lang/String;

    .line 15
    .line 16
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 17
    .line 18
    .line 19
    return-void
.end method

.method private static synthetic lambda$getPrefsMap$0(Ld7;Lorg/mozilla/geckoview/RuntimeSettings$Pref;)V
    .locals 1

    .line 1
    iget-object v0, p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->name:Ljava/lang/String;

    .line 2
    .line 3
    invoke-virtual {p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p0, v0, p1}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method private setParent(Lorg/mozilla/geckoview/RuntimeSettings;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mParent:Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    if-eqz p1, :cond_0

    .line 4
    .line 5
    invoke-direct {p1, p0}, Lorg/mozilla/geckoview/RuntimeSettings;->addChild(Lorg/mozilla/geckoview/RuntimeSettings;)V

    .line 6
    .line 7
    .line 8
    :cond_0
    return-void
.end method


# virtual methods
.method public addPref(Lorg/mozilla/geckoview/RuntimeSettings$Pref;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "*>;)V"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mPrefs:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public commitResetPrefs()V
    .locals 3

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Lorg/mozilla/geckoview/c;

    .line 7
    .line 8
    const/4 v2, 0x2

    .line 9
    invoke-direct {v1, v0, v2}, Lorg/mozilla/geckoview/c;-><init>(Ljava/lang/Object;I)V

    .line 10
    .line 11
    .line 12
    invoke-direct {p0, v1}, Lorg/mozilla/geckoview/RuntimeSettings;->forAllPrefs(Lorg/mozilla/geckoview/GeckoResult$Consumer;)V

    .line 13
    .line 14
    .line 15
    new-instance p0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 16
    .line 17
    const/4 v1, 0x1

    .line 18
    invoke-direct {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 19
    .line 20
    .line 21
    const-string v1, "names"

    .line 22
    .line 23
    invoke-virtual {p0, v1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->v(Ljava/lang/String;Ljava/util/List;)V

    .line 24
    .line 25
    .line 26
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    const-string v1, "GeckoView:ResetUserPrefs"

    .line 31
    .line 32
    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 33
    .line 34
    .line 35
    return-void
.end method

.method public describeContents()I
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public getPrefsMap()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance v0, Ld7;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Lvs0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    new-instance v1, Lorg/mozilla/geckoview/c;

    .line 8
    .line 9
    const/4 v2, 0x3

    .line 10
    invoke-direct {v1, v0, v2}, Lorg/mozilla/geckoview/c;-><init>(Ljava/lang/Object;I)V

    .line 11
    .line 12
    .line 13
    invoke-direct {p0, v1}, Lorg/mozilla/geckoview/RuntimeSettings;->forAllPrefs(Lorg/mozilla/geckoview/GeckoResult$Consumer;)V

    .line 14
    .line 15
    .line 16
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    return-object p0
.end method

.method public getRuntime()Lorg/mozilla/geckoview/GeckoRuntime;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mParent:Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings;->getRuntime()Lorg/mozilla/geckoview/GeckoRuntime;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0

    .line 10
    :cond_0
    const/4 p0, 0x0

    .line 11
    return-object p0
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .locals 5

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mPrefs:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const/4 v2, 0x0

    .line 8
    :cond_0
    :goto_0
    if-ge v2, v1, :cond_2

    .line 9
    .line 10
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v3

    .line 14
    add-int/lit8 v2, v2, 0x1

    .line 15
    .line 16
    check-cast v3, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 17
    .line 18
    invoke-virtual {v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->hasDefault()Z

    .line 19
    .line 20
    .line 21
    move-result v4

    .line 22
    if-eqz v4, :cond_1

    .line 23
    .line 24
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 25
    .line 26
    .line 27
    move-result-object v4

    .line 28
    invoke-virtual {v4}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    .line 29
    .line 30
    .line 31
    move-result-object v4

    .line 32
    invoke-virtual {p1, v4}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v4

    .line 36
    invoke-virtual {v3, v4}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 37
    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_1
    check-cast v3, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 41
    .line 42
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 43
    .line 44
    .line 45
    move-result-object v4

    .line 46
    invoke-virtual {v4}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    .line 47
    .line 48
    .line 49
    move-result-object v4

    .line 50
    invoke-virtual {p1, v4}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object v4

    .line 54
    if-eqz v4, :cond_0

    .line 55
    .line 56
    invoke-virtual {v3, v4}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 57
    .line 58
    .line 59
    goto :goto_0

    .line 60
    :cond_2
    return-void
.end method

.method public updatePrefs(Lorg/mozilla/geckoview/RuntimeSettings;)V
    .locals 4

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mPrefs:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    iget-object v1, p1, Lorg/mozilla/geckoview/RuntimeSettings;->mPrefs:Ljava/util/ArrayList;

    .line 8
    .line 9
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    const-string v2, "Settings must be compatible"

    .line 14
    .line 15
    if-ne v0, v1, :cond_3

    .line 16
    .line 17
    const/4 v0, 0x0

    .line 18
    :goto_0
    iget-object v1, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mPrefs:Ljava/util/ArrayList;

    .line 19
    .line 20
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 21
    .line 22
    .line 23
    move-result v1

    .line 24
    if-ge v0, v1, :cond_2

    .line 25
    .line 26
    iget-object v1, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mPrefs:Ljava/util/ArrayList;

    .line 27
    .line 28
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    check-cast v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 33
    .line 34
    iget-object v1, v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->name:Ljava/lang/String;

    .line 35
    .line 36
    iget-object v3, p1, Lorg/mozilla/geckoview/RuntimeSettings;->mPrefs:Ljava/util/ArrayList;

    .line 37
    .line 38
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v3

    .line 42
    check-cast v3, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 43
    .line 44
    iget-object v3, v3, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->name:Ljava/lang/String;

    .line 45
    .line 46
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 47
    .line 48
    .line 49
    move-result v1

    .line 50
    if-eqz v1, :cond_1

    .line 51
    .line 52
    iget-object v1, p1, Lorg/mozilla/geckoview/RuntimeSettings;->mPrefs:Ljava/util/ArrayList;

    .line 53
    .line 54
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object v1

    .line 58
    check-cast v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 59
    .line 60
    invoke-virtual {v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->isSet()Z

    .line 61
    .line 62
    .line 63
    move-result v1

    .line 64
    if-nez v1, :cond_0

    .line 65
    .line 66
    goto :goto_1

    .line 67
    :cond_0
    iget-object v1, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mPrefs:Ljava/util/ArrayList;

    .line 68
    .line 69
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object v1

    .line 73
    check-cast v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 74
    .line 75
    iget-object v3, p1, Lorg/mozilla/geckoview/RuntimeSettings;->mPrefs:Ljava/util/ArrayList;

    .line 76
    .line 77
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object v3

    .line 81
    check-cast v3, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 82
    .line 83
    invoke-virtual {v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object v3

    .line 87
    invoke-virtual {v1, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 88
    .line 89
    .line 90
    :goto_1
    add-int/lit8 v0, v0, 0x1

    .line 91
    .line 92
    goto :goto_0

    .line 93
    :cond_1
    invoke-static {v2}, Lw9;->i(Ljava/lang/String;)V

    .line 94
    .line 95
    .line 96
    :cond_2
    return-void

    .line 97
    :cond_3
    invoke-static {v2}, Lw9;->i(Ljava/lang/String;)V

    .line 98
    .line 99
    .line 100
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mPrefs:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    move-result p2

    .line 7
    const/4 v0, 0x0

    .line 8
    :goto_0
    if-ge v0, p2, :cond_0

    .line 9
    .line 10
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    add-int/lit8 v0, v0, 0x1

    .line 15
    .line 16
    check-cast v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 17
    .line 18
    invoke-virtual {v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    return-void
.end method
