.class public final Lorg/mozilla/gecko/media/GeckoHLSDemuxerWrapper;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/media/GeckoHLSDemuxerWrapper$Callbacks;
    }
.end annotation


# instance fields
.field public a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;


# direct methods
.method public static create(ILorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;)Lorg/mozilla/gecko/media/GeckoHLSDemuxerWrapper;
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    new-instance v0, Lorg/mozilla/gecko/media/GeckoHLSDemuxerWrapper;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    iput-object v1, v0, Lorg/mozilla/gecko/media/GeckoHLSDemuxerWrapper;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 8
    .line 9
    :try_start_0
    invoke-static {p0}, Lny;->a(I)Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    iput-object p0, v0, Lorg/mozilla/gecko/media/GeckoHLSDemuxerWrapper;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 14
    .line 15
    if-eqz p0, :cond_0

    .line 16
    .line 17
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->addDemuxerWrapperCallbackListener(Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 18
    .line 19
    .line 20
    return-object v0

    .line 21
    :catch_0
    move-exception p0

    .line 22
    goto :goto_0

    .line 23
    :cond_0
    return-object v0

    .line 24
    :goto_0
    const-string v1, "GeckoHLSDemuxerWrapper"

    .line 25
    .line 26
    const-string v2, "Constructing GeckoHLSDemuxerWrapper ... error"

    .line 27
    .line 28
    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 29
    .line 30
    .line 31
    const/16 p0, -0xc9

    .line 32
    .line 33
    invoke-interface {p1, p0}, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerCallbacks;->onError(I)V

    .line 34
    .line 35
    .line 36
    return-object v0
.end method

.method private destroy()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHLSDemuxerWrapper;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-static {v0}, Lny;->b(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHLSDemuxerWrapper;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 9
    .line 10
    invoke-virtual {v0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->release()V

    .line 11
    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHLSDemuxerWrapper;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 15
    .line 16
    :cond_0
    return-void
.end method

.method private getNextKeyFrameTime()J
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHLSDemuxerWrapper;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->getNextKeyFrameTime()J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    return-wide v0
.end method

.method private getSamples(II)[Lorg/mozilla/gecko/media/GeckoHLSSample;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHLSDemuxerWrapper;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    if-ne p1, v0, :cond_0

    .line 5
    .line 6
    sget-object p1, Luc;->j:Luc;

    .line 7
    .line 8
    goto :goto_0

    .line 9
    :cond_0
    const/4 v0, 0x2

    .line 10
    if-ne p1, v0, :cond_1

    .line 11
    .line 12
    sget-object p1, Luc;->k:Luc;

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_1
    const/4 v0, 0x3

    .line 16
    if-ne p1, v0, :cond_2

    .line 17
    .line 18
    sget-object p1, Luc;->l:Luc;

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_2
    sget-object p1, Luc;->c:Luc;

    .line 22
    .line 23
    :goto_0
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->getSamples(Luc;I)Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->size()I

    .line 28
    .line 29
    .line 30
    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->size()I

    .line 31
    .line 32
    .line 33
    move-result p1

    .line 34
    new-array p1, p1, [Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 35
    .line 36
    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    check-cast p0, [Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 41
    .line 42
    return-object p0
.end method

.method private isLiveStream()Z
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHLSDemuxerWrapper;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->isLiveStream()Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method


# virtual methods
.method public getAudioInfo(I)Lorg/mozilla/gecko/media/GeckoAudioInfo;
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHLSDemuxerWrapper;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->getAudioInfo(I)Lorg/mozilla/gecko/media/GeckoAudioInfo;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public getBuffered()J
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHLSDemuxerWrapper;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->getBufferedPosition()J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    return-wide v0
.end method

.method public getNumberOfTracks(I)I
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHLSDemuxerWrapper;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    if-ne p1, v0, :cond_0

    .line 5
    .line 6
    sget-object p1, Luc;->j:Luc;

    .line 7
    .line 8
    goto :goto_0

    .line 9
    :cond_0
    const/4 v0, 0x2

    .line 10
    if-ne p1, v0, :cond_1

    .line 11
    .line 12
    sget-object p1, Luc;->k:Luc;

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_1
    const/4 v0, 0x3

    .line 16
    if-ne p1, v0, :cond_2

    .line 17
    .line 18
    sget-object p1, Luc;->l:Luc;

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_2
    sget-object p1, Luc;->c:Luc;

    .line 22
    .line 23
    :goto_0
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->getNumberOfTracks(Luc;)I

    .line 24
    .line 25
    .line 26
    move-result p0

    .line 27
    return p0
.end method

.method public getVideoInfo(I)Lorg/mozilla/gecko/media/GeckoVideoInfo;
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHLSDemuxerWrapper;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->getVideoInfo(I)Lorg/mozilla/gecko/media/GeckoVideoInfo;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public seek(J)Z
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/media/GeckoHLSDemuxerWrapper;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->seek(J)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method
