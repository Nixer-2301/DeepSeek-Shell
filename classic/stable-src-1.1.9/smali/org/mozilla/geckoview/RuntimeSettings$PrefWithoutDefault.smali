.class Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;
.super Lorg/mozilla/geckoview/RuntimeSettings$Pref;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/RuntimeSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "PrefWithoutDefault"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/RuntimeSettings;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;)V
    .locals 1

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->this$0:Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    invoke-direct {p0, p1, p2, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method private addToBundle(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->isSet()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->a(Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public commit()V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->isSet()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    invoke-super {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit()V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public get()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->isSet()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x0

    .line 8
    return-object p0

    .line 9
    :cond_0
    invoke-super {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    return-object p0
.end method

.method public hasDefault()Z
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method
