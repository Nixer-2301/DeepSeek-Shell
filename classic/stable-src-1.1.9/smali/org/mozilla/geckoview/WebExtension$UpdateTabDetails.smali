.class public Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "UpdateTabDetails"
.end annotation


# instance fields
.field public final active:Ljava/lang/Boolean;

.field public final autoDiscardable:Ljava/lang/Boolean;

.field public final highlighted:Ljava/lang/Boolean;

.field public final muted:Ljava/lang/Boolean;

.field public final pinned:Ljava/lang/Boolean;

.field public final url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 55
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->active:Ljava/lang/Boolean;

    .line 56
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->autoDiscardable:Ljava/lang/Boolean;

    .line 57
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->highlighted:Ljava/lang/Boolean;

    .line 58
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->muted:Ljava/lang/Boolean;

    .line 59
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->pinned:Ljava/lang/Boolean;

    .line 60
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->url:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "active"

    .line 5
    .line 6
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->e(Ljava/lang/String;)Ljava/lang/Boolean;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->active:Ljava/lang/Boolean;

    .line 11
    .line 12
    const-string v0, "autoDiscardable"

    .line 13
    .line 14
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->e(Ljava/lang/String;)Ljava/lang/Boolean;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->autoDiscardable:Ljava/lang/Boolean;

    .line 19
    .line 20
    const-string v0, "highlighted"

    .line 21
    .line 22
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->e(Ljava/lang/String;)Ljava/lang/Boolean;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->highlighted:Ljava/lang/Boolean;

    .line 27
    .line 28
    const-string v0, "muted"

    .line 29
    .line 30
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->e(Ljava/lang/String;)Ljava/lang/Boolean;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->muted:Ljava/lang/Boolean;

    .line 35
    .line 36
    const-string v0, "pinned"

    .line 37
    .line 38
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->e(Ljava/lang/String;)Ljava/lang/Boolean;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->pinned:Ljava/lang/Boolean;

    .line 43
    .line 44
    const-string v0, "url"

    .line 45
    .line 46
    const/4 v1, 0x0

    .line 47
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object p1

    .line 51
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;->url:Ljava/lang/String;

    .line 52
    .line 53
    return-void
.end method
