.class public final Lorg/mozilla/gecko/media/a;
.super La30;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final synthetic l:I


# instance fields
.field public final c:Lorg/mozilla/gecko/media/CodecProxy$Callbacks;

.field public j:Z

.field public final synthetic k:Lorg/mozilla/gecko/media/CodecProxy;


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/media/CodecProxy;Lorg/mozilla/gecko/media/CodecProxy$Callbacks;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/gecko/media/a;->k:Lorg/mozilla/gecko/media/CodecProxy;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string p1, "org.mozilla.gecko.media.ICodecCallbacks"

    .line 7
    .line 8
    invoke-virtual {p0, p0, p1}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    iput-object p2, p0, Lorg/mozilla/gecko/media/a;->c:Lorg/mozilla/gecko/media/CodecProxy$Callbacks;

    .line 12
    .line 13
    return-void
.end method


# virtual methods
.method public final declared-synchronized B(Lorg/mozilla/gecko/media/Sample;)V
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/a;->j:Z

    .line 3
    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    invoke-virtual {p1}, Lorg/mozilla/gecko/media/Sample;->dispose()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 7
    .line 8
    .line 9
    monitor-exit p0

    .line 10
    return-void

    .line 11
    :catchall_0
    move-exception p1

    .line 12
    goto :goto_1

    .line 13
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/a;->k:Lorg/mozilla/gecko/media/CodecProxy;

    .line 14
    .line 15
    iget v1, p1, Lorg/mozilla/gecko/media/Sample;->c:I

    .line 16
    .line 17
    invoke-static {v0, v1}, Lorg/mozilla/gecko/media/CodecProxy;->a(Lorg/mozilla/gecko/media/CodecProxy;I)Lorg/mozilla/gecko/media/SampleBuffer;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    iget-object v1, p0, Lorg/mozilla/gecko/media/a;->k:Lorg/mozilla/gecko/media/CodecProxy;

    .line 22
    .line 23
    iget-object v2, v1, Lorg/mozilla/gecko/media/CodecProxy;->e:Lorg/mozilla/gecko/gfx/GeckoSurface;

    .line 24
    .line 25
    if-eqz v2, :cond_1

    .line 26
    .line 27
    iget-object v1, v1, Lorg/mozilla/gecko/media/CodecProxy;->h:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 28
    .line 29
    invoke-virtual {v1, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_1
    if-nez v0, :cond_2

    .line 34
    .line 35
    invoke-virtual {p1}, Lorg/mozilla/gecko/media/Sample;->dispose()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 36
    .line 37
    .line 38
    monitor-exit p0

    .line 39
    return-void

    .line 40
    :cond_2
    :goto_0
    :try_start_2
    iget-object v1, p0, Lorg/mozilla/gecko/media/a;->c:Lorg/mozilla/gecko/media/CodecProxy$Callbacks;

    .line 41
    .line 42
    invoke-interface {v1, p1, v0}, Lorg/mozilla/gecko/media/CodecProxy$Callbacks;->onOutput(Lorg/mozilla/gecko/media/Sample;Lorg/mozilla/gecko/media/SampleBuffer;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 43
    .line 44
    .line 45
    monitor-exit p0

    .line 46
    return-void

    .line 47
    :goto_1
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 48
    throw p1
.end method

.method public final declared-synchronized e(J)V
    .locals 2

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/a;->j:Z

    .line 3
    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    iget-object v0, p0, Lorg/mozilla/gecko/media/a;->c:Lorg/mozilla/gecko/media/CodecProxy$Callbacks;

    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    invoke-interface {v0, p1, p2, v1}, Lorg/mozilla/gecko/media/CodecProxy$Callbacks;->onInputStatus(JZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 10
    .line 11
    .line 12
    goto :goto_0

    .line 13
    :catchall_0
    move-exception p1

    .line 14
    goto :goto_1

    .line 15
    :cond_0
    :goto_0
    monitor-exit p0

    .line 16
    return-void

    .line 17
    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 18
    throw p1
.end method

.method public final declared-synchronized h(Z)V
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/a;->j:Z

    .line 3
    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    iget-object v0, p0, Lorg/mozilla/gecko/media/a;->c:Lorg/mozilla/gecko/media/CodecProxy$Callbacks;

    .line 7
    .line 8
    invoke-interface {v0, p1}, Lorg/mozilla/gecko/media/CodecProxy$Callbacks;->onError(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 9
    .line 10
    .line 11
    goto :goto_0

    .line 12
    :catchall_0
    move-exception p1

    .line 13
    goto :goto_1

    .line 14
    :cond_0
    :goto_0
    monitor-exit p0

    .line 15
    return-void

    .line 16
    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 17
    throw p1
.end method

.method public final onError(Z)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/a;->h(Z)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public final declared-synchronized w(J)V
    .locals 2

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/a;->j:Z

    .line 3
    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    iget-object v0, p0, Lorg/mozilla/gecko/media/a;->c:Lorg/mozilla/gecko/media/CodecProxy$Callbacks;

    .line 7
    .line 8
    const/4 v1, 0x1

    .line 9
    invoke-interface {v0, p1, p2, v1}, Lorg/mozilla/gecko/media/CodecProxy$Callbacks;->onInputStatus(JZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 10
    .line 11
    .line 12
    goto :goto_0

    .line 13
    :catchall_0
    move-exception p1

    .line 14
    goto :goto_1

    .line 15
    :cond_0
    :goto_0
    monitor-exit p0

    .line 16
    return-void

    .line 17
    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 18
    throw p1
.end method

.method public final declared-synchronized y(Lmw;)V
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/a;->j:Z

    .line 3
    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    iget-object v0, p0, Lorg/mozilla/gecko/media/a;->c:Lorg/mozilla/gecko/media/CodecProxy$Callbacks;

    .line 7
    .line 8
    iget-object p1, p1, Lmw;->c:Landroid/media/MediaFormat;

    .line 9
    .line 10
    invoke-interface {v0, p1}, Lorg/mozilla/gecko/media/CodecProxy$Callbacks;->onOutputFormatChanged(Landroid/media/MediaFormat;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 11
    .line 12
    .line 13
    goto :goto_0

    .line 14
    :catchall_0
    move-exception p1

    .line 15
    goto :goto_1

    .line 16
    :cond_0
    :goto_0
    monitor-exit p0

    .line 17
    return-void

    .line 18
    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 19
    throw p1
.end method
