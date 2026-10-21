.class public Lorg/mozilla/geckoview/MediaSession;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/MediaSession$Handler;,
        Lorg/mozilla/geckoview/MediaSession$Feature;,
        Lorg/mozilla/geckoview/MediaSession$MSFeature;,
        Lorg/mozilla/geckoview/MediaSession$PositionState;,
        Lorg/mozilla/geckoview/MediaSession$Metadata;,
        Lorg/mozilla/geckoview/MediaSession$ElementMetadata;,
        Lorg/mozilla/geckoview/MediaSession$Delegate;,
        Lorg/mozilla/geckoview/MediaSession$SystemAudioFocusChange;
    }
.end annotation


# static fields
.field private static final ACTIVATED_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:Activated"

.field private static final AUDIO_SESSION_TYPE_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:AudioSessionType"

.field private static final DEACTIVATED_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:Deactivated"

.field private static final DEBUG:Z = false

.field private static final FEATURES_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:Features"

.field private static final FULLSCREEN_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:Fullscreen"

.field private static final LOGTAG:Ljava/lang/String; = "MediaSession"

.field private static final METADATA_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:Metadata"

.field private static final MUTE_AUDIO_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:MuteAudio"

.field private static final NEXT_TRACK_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:NextTrack"

.field private static final PAUSE_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:Pause"

.field private static final PLAYBACK_NONE_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:Playback:None"

.field private static final PLAYBACK_PAUSED_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:Playback:Paused"

.field private static final PLAYBACK_PLAYING_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:Playback:Playing"

.field private static final PLAY_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:Play"

.field private static final POSITION_STATE_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:PositionState"

.field private static final PREV_TRACK_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:PrevTrack"

.field private static final SEEK_BACKWARD_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:SeekBackward"

.field private static final SEEK_FORWARD_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:SeekForward"

.field private static final SEEK_TO_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:SeekTo"

.field private static final SKIP_AD_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:SkipAd"

.field private static final STOP_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:Stop"

.field private static final SYSTEM_AUDIO_FOCUS_EVENT:Ljava/lang/String; = "GeckoView:MediaSession:SystemAudioFocus"

.field public static final SYSTEM_AUDIO_FOCUS_GAIN:I = 0x0

.field public static final SYSTEM_AUDIO_FOCUS_PERMANENT_LOSS:I = 0x2

.field public static final SYSTEM_AUDIO_FOCUS_TRANSIENT_LOSS:I = 0x1


# instance fields
.field private mIsActive:Z

.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/MediaSession;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public isActive()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/geckoview/MediaSession;->mIsActive:Z

    .line 2
    .line 3
    return p0
.end method

.method public muteAudio(Z)V
    .locals 2

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "mute"

    .line 8
    .line 9
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 10
    .line 11
    .line 12
    iget-object p0, p0, Lorg/mozilla/geckoview/MediaSession;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 13
    .line 14
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    const-string p1, "GeckoView:MediaSession:MuteAudio"

    .line 19
    .line 20
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 21
    .line 22
    .line 23
    return-void
.end method

.method public nextTrack()V
    .locals 2

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/MediaSession;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    const-string v0, "GeckoView:MediaSession:NextTrack"

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public notifySystemAudioFocusChange(I)V
    .locals 2

    .line 1
    const/4 v0, 0x1

    .line 2
    if-eq p1, v0, :cond_1

    .line 3
    .line 4
    const/4 v1, 0x2

    .line 5
    if-eq p1, v1, :cond_0

    .line 6
    .line 7
    const-string p1, "gain"

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    const-string p1, "system-permanent"

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_1
    const-string p1, "system-transient"

    .line 14
    .line 15
    :goto_0
    new-instance v1, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 16
    .line 17
    invoke-direct {v1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 18
    .line 19
    .line 20
    const-string v0, "reason"

    .line 21
    .line 22
    invoke-virtual {v1, v0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    iget-object p0, p0, Lorg/mozilla/geckoview/MediaSession;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 26
    .line 27
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    const-string p1, "GeckoView:MediaSession:SystemAudioFocus"

    .line 32
    .line 33
    invoke-virtual {p0, p1, v1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 34
    .line 35
    .line 36
    return-void
.end method

.method public pause()V
    .locals 2

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/MediaSession;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    const-string v0, "GeckoView:MediaSession:Pause"

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public play()V
    .locals 2

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/MediaSession;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    const-string v0, "GeckoView:MediaSession:Play"

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public previousTrack()V
    .locals 2

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/MediaSession;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    const-string v0, "GeckoView:MediaSession:PrevTrack"

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public seekBackward()V
    .locals 4

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 5
    .line 6
    .line 7
    iget-object v1, v0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 8
    .line 9
    const-wide/16 v2, 0x0

    .line 10
    .line 11
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    const-string v3, "offset"

    .line 16
    .line 17
    invoke-virtual {v1, v3, v2}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    iget-object p0, p0, Lorg/mozilla/geckoview/MediaSession;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 21
    .line 22
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    const-string v1, "GeckoView:MediaSession:SeekBackward"

    .line 27
    .line 28
    invoke-virtual {p0, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 29
    .line 30
    .line 31
    return-void
.end method

.method public seekForward()V
    .locals 4

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 5
    .line 6
    .line 7
    iget-object v1, v0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 8
    .line 9
    const-wide/16 v2, 0x0

    .line 10
    .line 11
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    const-string v3, "offset"

    .line 16
    .line 17
    invoke-virtual {v1, v3, v2}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    iget-object p0, p0, Lorg/mozilla/geckoview/MediaSession;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 21
    .line 22
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    const-string v1, "GeckoView:MediaSession:SeekForward"

    .line 27
    .line 28
    invoke-virtual {p0, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 29
    .line 30
    .line 31
    return-void
.end method

.method public seekTo(DZ)V
    .locals 2

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 5
    .line 6
    .line 7
    iget-object v1, v0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 8
    .line 9
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    const-string p2, "time"

    .line 14
    .line 15
    invoke-virtual {v1, p2, p1}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    const-string p1, "fast"

    .line 19
    .line 20
    invoke-virtual {v0, p1, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 21
    .line 22
    .line 23
    iget-object p0, p0, Lorg/mozilla/geckoview/MediaSession;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 24
    .line 25
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    const-string p1, "GeckoView:MediaSession:SeekTo"

    .line 30
    .line 31
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 32
    .line 33
    .line 34
    return-void
.end method

.method public setActive(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lorg/mozilla/geckoview/MediaSession;->mIsActive:Z

    .line 2
    .line 3
    return-void
.end method

.method public skipAd()V
    .locals 2

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/MediaSession;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    const-string v0, "GeckoView:MediaSession:SkipAd"

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public stop()V
    .locals 2

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/MediaSession;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    const-string v0, "GeckoView:MediaSession:Stop"

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method
