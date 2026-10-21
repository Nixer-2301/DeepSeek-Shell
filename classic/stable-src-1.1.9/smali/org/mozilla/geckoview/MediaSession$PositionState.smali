.class public Lorg/mozilla/geckoview/MediaSession$PositionState;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/MediaSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PositionState"
.end annotation


# instance fields
.field public final duration:D

.field public final playbackRate:D

.field public final position:D


# direct methods
.method public constructor <init>(DDD)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-wide p1, p0, Lorg/mozilla/geckoview/MediaSession$PositionState;->duration:D

    .line 5
    .line 6
    iput-wide p3, p0, Lorg/mozilla/geckoview/MediaSession$PositionState;->position:D

    .line 7
    .line 8
    iput-wide p5, p0, Lorg/mozilla/geckoview/MediaSession$PositionState;->playbackRate:D

    .line 9
    .line 10
    return-void
.end method

.method public static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/MediaSession$PositionState;
    .locals 7

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/MediaSession$PositionState;

    .line 2
    .line 3
    const-string v1, "duration"

    .line 4
    .line 5
    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->h(Ljava/lang/String;)D

    .line 6
    .line 7
    .line 8
    move-result-wide v1

    .line 9
    const-string v3, "position"

    .line 10
    .line 11
    invoke-virtual {p0, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->h(Ljava/lang/String;)D

    .line 12
    .line 13
    .line 14
    move-result-wide v3

    .line 15
    const-string v5, "playbackRate"

    .line 16
    .line 17
    invoke-virtual {p0, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->h(Ljava/lang/String;)D

    .line 18
    .line 19
    .line 20
    move-result-wide v5

    .line 21
    invoke-direct/range {v0 .. v6}, Lorg/mozilla/geckoview/MediaSession$PositionState;-><init>(DDD)V

    .line 22
    .line 23
    .line 24
    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "PositionState {duration="

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-wide v1, p0, Lorg/mozilla/geckoview/MediaSession$PositionState;->duration:D

    .line 9
    .line 10
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const-string v1, ", position="

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    iget-wide v1, p0, Lorg/mozilla/geckoview/MediaSession$PositionState;->position:D

    .line 19
    .line 20
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    const-string v1, ", playbackRate="

    .line 24
    .line 25
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    iget-wide v1, p0, Lorg/mozilla/geckoview/MediaSession$PositionState;->playbackRate:D

    .line 29
    .line 30
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    const-string p0, "}"

    .line 34
    .line 35
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    return-object p0
.end method
