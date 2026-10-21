.class public Lorg/mozilla/geckoview/MediaSession$ElementMetadata;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/MediaSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ElementMetadata"
.end annotation


# instance fields
.field public final audioTrackCount:I

.field public final duration:D

.field public final height:J

.field public final source:Ljava/lang/String;

.field public final videoTrackCount:I

.field public final width:J


# direct methods
.method public constructor <init>(Ljava/lang/String;DJJII)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;->source:Ljava/lang/String;

    .line 5
    .line 6
    iput-wide p2, p0, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;->duration:D

    .line 7
    .line 8
    iput-wide p4, p0, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;->width:J

    .line 9
    .line 10
    iput-wide p6, p0, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;->height:J

    .line 11
    .line 12
    iput p8, p0, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;->audioTrackCount:I

    .line 13
    .line 14
    iput p9, p0, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;->videoTrackCount:I

    .line 15
    .line 16
    return-void
.end method

.method public static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/MediaSession$ElementMetadata;
    .locals 13

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;

    .line 2
    .line 3
    const-string v1, "src"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-virtual {p0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    const-string v2, "duration"

    .line 11
    .line 12
    invoke-virtual {p0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->h(Ljava/lang/String;)D

    .line 13
    .line 14
    .line 15
    move-result-wide v2

    .line 16
    const-wide/16 v4, 0x0

    .line 17
    .line 18
    const-string v6, "width"

    .line 19
    .line 20
    invoke-virtual {p0, v4, v5, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->k(JLjava/lang/String;)J

    .line 21
    .line 22
    .line 23
    move-result-wide v6

    .line 24
    const-string v8, "height"

    .line 25
    .line 26
    invoke-virtual {p0, v4, v5, v8}, Lorg/mozilla/gecko/util/GeckoBundle;->k(JLjava/lang/String;)J

    .line 27
    .line 28
    .line 29
    move-result-wide v4

    .line 30
    const/4 v8, 0x0

    .line 31
    const-string v9, "audioTrackCount"

    .line 32
    .line 33
    invoke-virtual {p0, v8, v9}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 34
    .line 35
    .line 36
    move-result v9

    .line 37
    const-string v10, "videoTrackCount"

    .line 38
    .line 39
    invoke-virtual {p0, v8, v10}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 40
    .line 41
    .line 42
    move-result p0

    .line 43
    move-wide v11, v6

    .line 44
    move-wide v6, v4

    .line 45
    move-wide v4, v11

    .line 46
    move v8, v9

    .line 47
    move v9, p0

    .line 48
    invoke-direct/range {v0 .. v9}, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;-><init>(Ljava/lang/String;DJJII)V

    .line 49
    .line 50
    .line 51
    return-object v0
.end method
