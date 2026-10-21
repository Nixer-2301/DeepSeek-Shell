.class Lorg/mozilla/geckoview/RuntimeSettings$Pref;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/RuntimeSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Pref"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public final defaultValue:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private mIsSet:Z

.field private mValue:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field public final name:Ljava/lang/String;

.field final synthetic this$0:Lorg/mozilla/geckoview/RuntimeSettings;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "TT;)V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->this$0:Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    iput-object p2, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->name:Ljava/lang/String;

    .line 7
    .line 8
    iput-object p3, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->defaultValue:Ljava/lang/Object;

    .line 9
    .line 10
    iput-object p3, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->mValue:Ljava/lang/Object;

    .line 11
    .line 12
    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/RuntimeSettings;->addPref(Lorg/mozilla/geckoview/RuntimeSettings$Pref;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method public static bridge synthetic a(Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->addToBundle(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private addToBundle(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->mIsSet:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->mValue:Ljava/lang/Object;

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->defaultValue:Ljava/lang/Object;

    .line 9
    .line 10
    :goto_0
    instance-of v1, v0, Ljava/lang/String;

    .line 11
    .line 12
    if-eqz v1, :cond_1

    .line 13
    .line 14
    iget-object p0, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->name:Ljava/lang/String;

    .line 15
    .line 16
    check-cast v0, Ljava/lang/String;

    .line 17
    .line 18
    invoke-virtual {p1, p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    :cond_1
    instance-of v1, v0, Ljava/lang/Integer;

    .line 23
    .line 24
    if-eqz v1, :cond_2

    .line 25
    .line 26
    iget-object p0, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->name:Ljava/lang/String;

    .line 27
    .line 28
    check-cast v0, Ljava/lang/Integer;

    .line 29
    .line 30
    iget-object p1, p1, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 31
    .line 32
    invoke-virtual {p1, p0, v0}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    return-void

    .line 36
    :cond_2
    instance-of v1, v0, Ljava/lang/Boolean;

    .line 37
    .line 38
    iget-object p0, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->name:Ljava/lang/String;

    .line 39
    .line 40
    if-eqz v1, :cond_3

    .line 41
    .line 42
    check-cast v0, Ljava/lang/Boolean;

    .line 43
    .line 44
    iget-object p1, p1, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 45
    .line 46
    invoke-virtual {p1, p0, v0}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    return-void

    .line 50
    :cond_3
    const-string p1, "Unhandled pref type for "

    .line 51
    .line 52
    invoke-static {p1, p0}, Lqt0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    invoke-static {p0}, Lyf0;->i(Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    return-void
.end method


# virtual methods
.method public commit()V
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->this$0:Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings;->getRuntime()Lorg/mozilla/geckoview/GeckoRuntime;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    return-void

    .line 10
    :cond_0
    new-instance v1, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 11
    .line 12
    const/4 v2, 0x1

    .line 13
    invoke-direct {v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 14
    .line 15
    .line 16
    invoke-direct {p0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->addToBundle(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoRuntime;->setDefaultPrefs(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 20
    .line 21
    .line 22
    return-void
.end method

.method public commit(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 23
    iget-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->mValue:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 24
    :cond_0
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 25
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit()V

    return-void
.end method

.method public get()Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->mValue:Ljava/lang/Object;

    .line 2
    .line 3
    return-object p0
.end method

.method public hasDefault()Z
    .locals 0

    .line 1
    const/4 p0, 0x1

    .line 2
    return p0
.end method

.method public isSet()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->mIsSet:Z

    .line 2
    .line 3
    return p0
.end method

.method public reset()V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->defaultValue:Ljava/lang/Object;

    .line 2
    .line 3
    iput-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->mValue:Ljava/lang/Object;

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    iput-boolean v0, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->mIsSet:Z

    .line 7
    .line 8
    return-void
.end method

.method public set(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->mValue:Ljava/lang/Object;

    .line 2
    .line 3
    const/4 p1, 0x1

    .line 4
    iput-boolean p1, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->mIsSet:Z

    .line 5
    .line 6
    return-void
.end method
