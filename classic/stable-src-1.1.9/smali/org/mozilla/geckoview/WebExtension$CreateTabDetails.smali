.class public Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CreateTabDetails"
.end annotation


# instance fields
.field public final active:Ljava/lang/Boolean;

.field public final cookieStoreId:Ljava/lang/String;

.field public final discarded:Ljava/lang/Boolean;

.field public final index:Ljava/lang/Integer;

.field public final openInReaderMode:Ljava/lang/Boolean;

.field public final pinned:Ljava/lang/Boolean;

.field public final url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 71
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;->active:Ljava/lang/Boolean;

    .line 72
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;->cookieStoreId:Ljava/lang/String;

    .line 73
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;->discarded:Ljava/lang/Boolean;

    .line 74
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;->index:Ljava/lang/Integer;

    .line 75
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;->openInReaderMode:Ljava/lang/Boolean;

    .line 76
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;->pinned:Ljava/lang/Boolean;

    .line 77
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;->url:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 3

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
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;->active:Ljava/lang/Boolean;

    .line 11
    .line 12
    const-string v0, "cookieStoreId"

    .line 13
    .line 14
    const/4 v1, 0x0

    .line 15
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;->cookieStoreId:Ljava/lang/String;

    .line 20
    .line 21
    const-string v0, "discarded"

    .line 22
    .line 23
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->e(Ljava/lang/String;)Ljava/lang/Boolean;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;->discarded:Ljava/lang/Boolean;

    .line 28
    .line 29
    const-string v0, "index"

    .line 30
    .line 31
    iget-object v2, p1, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 32
    .line 33
    invoke-virtual {v2, v0}, Lvs0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    if-nez v0, :cond_0

    .line 38
    .line 39
    move-object v0, v1

    .line 40
    goto :goto_0

    .line 41
    :cond_0
    check-cast v0, Ljava/lang/Integer;

    .line 42
    .line 43
    :goto_0
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;->index:Ljava/lang/Integer;

    .line 44
    .line 45
    const-string v0, "openInReaderMode"

    .line 46
    .line 47
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->e(Ljava/lang/String;)Ljava/lang/Boolean;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;->openInReaderMode:Ljava/lang/Boolean;

    .line 52
    .line 53
    const-string v0, "pinned"

    .line 54
    .line 55
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->e(Ljava/lang/String;)Ljava/lang/Boolean;

    .line 56
    .line 57
    .line 58
    move-result-object v0

    .line 59
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;->pinned:Ljava/lang/Boolean;

    .line 60
    .line 61
    const-string v0, "url"

    .line 62
    .line 63
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object p1

    .line 67
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;->url:Ljava/lang/String;

    .line 68
    .line 69
    return-void
.end method
