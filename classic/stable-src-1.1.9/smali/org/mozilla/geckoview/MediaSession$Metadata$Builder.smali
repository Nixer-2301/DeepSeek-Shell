.class final Lorg/mozilla/geckoview/MediaSession$Metadata$Builder;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/MediaSession$Metadata;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private final mBundle:Lorg/mozilla/gecko/util/GeckoBundle;


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 5
    .line 6
    invoke-direct {v0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lorg/mozilla/geckoview/MediaSession$Metadata$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 10
    .line 11
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/MediaSession$Metadata;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    invoke-virtual {p1}, Lorg/mozilla/geckoview/MediaSession$Metadata;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/MediaSession$Metadata$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    return-void
.end method


# virtual methods
.method public album(Ljava/lang/String;)Lorg/mozilla/geckoview/MediaSession$Metadata$Builder;
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/MediaSession$Metadata$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const-string v1, "album"

    .line 4
    .line 5
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-object p0
.end method

.method public artist(Ljava/lang/String;)Lorg/mozilla/geckoview/MediaSession$Metadata$Builder;
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/MediaSession$Metadata$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const-string v1, "artist"

    .line 4
    .line 5
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-object p0
.end method

.method public title(Ljava/lang/String;)Lorg/mozilla/geckoview/MediaSession$Metadata$Builder;
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/MediaSession$Metadata$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const-string v1, "title"

    .line 4
    .line 5
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-object p0
.end method
