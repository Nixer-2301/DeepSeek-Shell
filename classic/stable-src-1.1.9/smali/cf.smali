.class public abstract Lcf;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Lkf;

.field public final b:Lof;

.field public final c:Landroid/os/Handler;

.field public final d:Lup0;

.field public final e:Ly71;

.field public final f:Lj3;

.field public g:Landroid/os/Handler;

.field public h:Landroid/content/Context;

.field public i:Lorg/webrtc/videoengine/VideoCaptureAndroid;

.field public j:Lew0;

.field public final k:Ljava/lang/Object;

.field public l:Z

.field public m:Lnf;

.field public n:Ljava/lang/String;

.field public o:I

.field public p:I

.field public q:I

.field public r:I

.field public s:I

.field public t:Lb6;

.field public u:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/webrtc/videoengine/VideoCaptureAndroid;Lkf;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lup0;

    .line 5
    .line 6
    const/16 v1, 0x8

    .line 7
    .line 8
    invoke-direct {v0, p0, v1}, Lup0;-><init>(Ljava/lang/Object;I)V

    .line 9
    .line 10
    .line 11
    iput-object v0, p0, Lcf;->d:Lup0;

    .line 12
    .line 13
    new-instance v0, Ly71;

    .line 14
    .line 15
    const/4 v1, 0x7

    .line 16
    invoke-direct {v0, p0, v1}, Ly71;-><init>(Ljava/lang/Object;I)V

    .line 17
    .line 18
    .line 19
    iput-object v0, p0, Lcf;->e:Ly71;

    .line 20
    .line 21
    new-instance v0, Lj3;

    .line 22
    .line 23
    invoke-direct {v0, p0}, Lj3;-><init>(Lcf;)V

    .line 24
    .line 25
    .line 26
    iput-object v0, p0, Lcf;->f:Lj3;

    .line 27
    .line 28
    new-instance v0, Ljava/lang/Object;

    .line 29
    .line 30
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 31
    .line 32
    .line 33
    iput-object v0, p0, Lcf;->k:Ljava/lang/Object;

    .line 34
    .line 35
    const/4 v0, 0x1

    .line 36
    iput v0, p0, Lcf;->s:I

    .line 37
    .line 38
    iput-object p2, p0, Lcf;->b:Lof;

    .line 39
    .line 40
    iput-object p3, p0, Lcf;->a:Lkf;

    .line 41
    .line 42
    iput-object p1, p0, Lcf;->n:Ljava/lang/String;

    .line 43
    .line 44
    invoke-interface {p3}, Lkf;->c()[Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object p1

    .line 48
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    new-instance p2, Landroid/os/Handler;

    .line 53
    .line 54
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 55
    .line 56
    .line 57
    move-result-object p3

    .line 58
    invoke-direct {p2, p3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 59
    .line 60
    .line 61
    iput-object p2, p0, Lcf;->c:Landroid/os/Handler;

    .line 62
    .line 63
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 64
    .line 65
    .line 66
    move-result p2

    .line 67
    const/4 p3, 0x0

    .line 68
    if-nez p2, :cond_1

    .line 69
    .line 70
    iget-object p2, p0, Lcf;->n:Ljava/lang/String;

    .line 71
    .line 72
    invoke-interface {p1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 73
    .line 74
    .line 75
    move-result p1

    .line 76
    if-eqz p1, :cond_0

    .line 77
    .line 78
    return-void

    .line 79
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    .line 80
    .line 81
    const-string p2, "Camera name "

    .line 82
    .line 83
    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 84
    .line 85
    .line 86
    iget-object p0, p0, Lcf;->n:Ljava/lang/String;

    .line 87
    .line 88
    const-string p2, " does not match any known camera device."

    .line 89
    .line 90
    invoke-static {p1, p0, p2}, Lqt0;->l(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object p0

    .line 94
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 95
    .line 96
    .line 97
    throw p3

    .line 98
    :cond_1
    const-string p0, "No cameras attached."

    .line 99
    .line 100
    invoke-static {p0}, Loy;->h(Ljava/lang/String;)V

    .line 101
    .line 102
    .line 103
    throw p3
.end method

.method public static a(Lcf;)V
    .locals 2

    .line 1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object p0, p0, Lcf;->g:Landroid/os/Handler;

    .line 6
    .line 7
    invoke-virtual {p0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-virtual {p0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    if-ne v0, p0, :cond_0

    .line 16
    .line 17
    return-void

    .line 18
    :cond_0
    const-string p0, "Check is on camera thread failed."

    .line 19
    .line 20
    const/4 v0, 0x4

    .line 21
    const-string v1, "CameraCapturer"

    .line 22
    .line 23
    invoke-static {v0, v1, p0}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    const-string p0, "Not on camera thread."

    .line 27
    .line 28
    invoke-static {p0}, Loy;->h(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    return-void
.end method

.method public static b(Lcf;)V
    .locals 7

    .line 1
    const-string v0, "CameraCapturer"

    .line 2
    .line 3
    const-string v1, "switchCamera internal"

    .line 4
    .line 5
    const/4 v2, 0x2

    .line 6
    invoke-static {v2, v0, v1}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lcf;->a:Lkf;

    .line 10
    .line 11
    invoke-interface {v0}, Lkf;->c()[Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    const/4 v1, 0x0

    .line 20
    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    const/4 v3, 0x4

    .line 25
    if-nez v0, :cond_0

    .line 26
    .line 27
    const-string p0, "Attempted to switch to unknown camera device null"

    .line 28
    .line 29
    const-string v0, "CameraCapturer"

    .line 30
    .line 31
    invoke-static {v3, v0, p0}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    return-void

    .line 35
    :cond_0
    iget-object v0, p0, Lcf;->k:Ljava/lang/Object;

    .line 36
    .line 37
    monitor-enter v0

    .line 38
    :try_start_0
    iget v4, p0, Lcf;->s:I

    .line 39
    .line 40
    const/4 v5, 0x1

    .line 41
    if-eq v4, v5, :cond_1

    .line 42
    .line 43
    const-string p0, "Camera switch already in progress."

    .line 44
    .line 45
    const-string v1, "CameraCapturer"

    .line 46
    .line 47
    invoke-static {v3, v1, p0}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    monitor-exit v0

    .line 51
    return-void

    .line 52
    :catchall_0
    move-exception p0

    .line 53
    goto :goto_0

    .line 54
    :cond_1
    iget-boolean v4, p0, Lcf;->l:Z

    .line 55
    .line 56
    if-nez v4, :cond_2

    .line 57
    .line 58
    iget-object v6, p0, Lcf;->m:Lnf;

    .line 59
    .line 60
    if-nez v6, :cond_2

    .line 61
    .line 62
    const-string p0, "switchCamera: camera is not running."

    .line 63
    .line 64
    const-string v1, "CameraCapturer"

    .line 65
    .line 66
    invoke-static {v3, v1, p0}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    monitor-exit v0

    .line 70
    return-void

    .line 71
    :cond_2
    if-eqz v4, :cond_3

    .line 72
    .line 73
    iput v2, p0, Lcf;->s:I

    .line 74
    .line 75
    monitor-exit v0

    .line 76
    return-void

    .line 77
    :cond_3
    const/4 v3, 0x3

    .line 78
    iput v3, p0, Lcf;->s:I

    .line 79
    .line 80
    const-string v3, "CameraCapturer"

    .line 81
    .line 82
    const-string v4, "switchCamera: Stopping session"

    .line 83
    .line 84
    invoke-static {v2, v3, v4}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 85
    .line 86
    .line 87
    iget-object v3, p0, Lcf;->t:Lb6;

    .line 88
    .line 89
    iget-object v4, v3, Lb6;->c:Ljava/lang/Object;

    .line 90
    .line 91
    check-cast v4, Lew0;

    .line 92
    .line 93
    iget-object v4, v4, Lew0;->b:Landroid/os/Handler;

    .line 94
    .line 95
    iget-object v3, v3, Lb6;->d:Ljava/lang/Object;

    .line 96
    .line 97
    check-cast v3, Lua;

    .line 98
    .line 99
    invoke-virtual {v4, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 100
    .line 101
    .line 102
    iput-object v1, p0, Lcf;->t:Lb6;

    .line 103
    .line 104
    iget-object v3, p0, Lcf;->m:Lnf;

    .line 105
    .line 106
    iget-object v4, p0, Lcf;->g:Landroid/os/Handler;

    .line 107
    .line 108
    new-instance v6, Lbf;

    .line 109
    .line 110
    invoke-direct {v6, v3, v5}, Lbf;-><init>(Lnf;I)V

    .line 111
    .line 112
    .line 113
    invoke-virtual {v4, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 114
    .line 115
    .line 116
    iput-object v1, p0, Lcf;->m:Lnf;

    .line 117
    .line 118
    iput-object v1, p0, Lcf;->n:Ljava/lang/String;

    .line 119
    .line 120
    iput-boolean v5, p0, Lcf;->l:Z

    .line 121
    .line 122
    iput v5, p0, Lcf;->r:I

    .line 123
    .line 124
    const/4 v1, 0x0

    .line 125
    invoke-virtual {p0, v1}, Lcf;->d(I)V

    .line 126
    .line 127
    .line 128
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 129
    const-string p0, "CameraCapturer"

    .line 130
    .line 131
    const-string v0, "switchCamera done"

    .line 132
    .line 133
    invoke-static {v2, p0, v0}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 134
    .line 135
    .line 136
    return-void

    .line 137
    :goto_0
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 138
    throw p0
.end method


# virtual methods
.method public abstract c(Lup0;Ly71;Landroid/content/Context;Lew0;Ljava/lang/String;III)V
.end method

.method public final d(I)V
    .locals 4

    .line 1
    add-int/lit16 v0, p1, 0x2710

    .line 2
    .line 3
    int-to-long v0, v0

    .line 4
    iget-object v2, p0, Lcf;->c:Landroid/os/Handler;

    .line 5
    .line 6
    iget-object v3, p0, Lcf;->f:Lj3;

    .line 7
    .line 8
    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 9
    .line 10
    .line 11
    iget-object v0, p0, Lcf;->g:Landroid/os/Handler;

    .line 12
    .line 13
    new-instance v1, Lua;

    .line 14
    .line 15
    const/4 v2, 0x1

    .line 16
    invoke-direct {v1, p0, v2}, Lua;-><init>(Ljava/lang/Object;I)V

    .line 17
    .line 18
    .line 19
    int-to-long p0, p1

    .line 20
    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 21
    .line 22
    .line 23
    return-void
.end method

.method public final e(III)V
    .locals 4

    .line 1
    const-string v0, "CameraCapturer"

    .line 2
    .line 3
    const-string v1, "startCapture: "

    .line 4
    .line 5
    const-string v2, "x"

    .line 6
    .line 7
    const-string v3, "@"

    .line 8
    .line 9
    invoke-static {p1, v1, v2, v3, p2}, Lyh;->o(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/StringBuilder;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    const/4 v2, 0x2

    .line 21
    invoke-static {v2, v0, v1}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    iget-object v0, p0, Lcf;->h:Landroid/content/Context;

    .line 25
    .line 26
    if-eqz v0, :cond_2

    .line 27
    .line 28
    iget-object v0, p0, Lcf;->k:Ljava/lang/Object;

    .line 29
    .line 30
    monitor-enter v0

    .line 31
    :try_start_0
    iget-boolean v1, p0, Lcf;->l:Z

    .line 32
    .line 33
    const/4 v2, 0x3

    .line 34
    if-nez v1, :cond_1

    .line 35
    .line 36
    iget-object v1, p0, Lcf;->m:Lnf;

    .line 37
    .line 38
    if-eqz v1, :cond_0

    .line 39
    .line 40
    goto :goto_0

    .line 41
    :cond_0
    iput p1, p0, Lcf;->o:I

    .line 42
    .line 43
    iput p2, p0, Lcf;->p:I

    .line 44
    .line 45
    iput p3, p0, Lcf;->q:I

    .line 46
    .line 47
    const/4 p1, 0x1

    .line 48
    iput-boolean p1, p0, Lcf;->l:Z

    .line 49
    .line 50
    iput v2, p0, Lcf;->r:I

    .line 51
    .line 52
    const/4 p1, 0x0

    .line 53
    invoke-virtual {p0, p1}, Lcf;->d(I)V

    .line 54
    .line 55
    .line 56
    monitor-exit v0

    .line 57
    return-void

    .line 58
    :catchall_0
    move-exception p0

    .line 59
    goto :goto_1

    .line 60
    :cond_1
    :goto_0
    const-string p0, "CameraCapturer"

    .line 61
    .line 62
    const-string p1, "Session already open"

    .line 63
    .line 64
    invoke-static {v2, p0, p1}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    monitor-exit v0

    .line 68
    return-void

    .line 69
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 70
    throw p0

    .line 71
    :cond_2
    const-string p0, "CameraCapturer must be initialized before calling startCapture."

    .line 72
    .line 73
    invoke-static {p0}, Loy;->h(Ljava/lang/String;)V

    .line 74
    .line 75
    .line 76
    return-void
.end method

.method public final f()V
    .locals 7

    .line 1
    const-string v0, "CameraCapturer"

    .line 2
    .line 3
    const-string v1, "Stop capture"

    .line 4
    .line 5
    const/4 v2, 0x2

    .line 6
    invoke-static {v2, v0, v1}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lcf;->k:Ljava/lang/Object;

    .line 10
    .line 11
    monitor-enter v0

    .line 12
    :goto_0
    :try_start_0
    iget-boolean v1, p0, Lcf;->l:Z

    .line 13
    .line 14
    if-eqz v1, :cond_0

    .line 15
    .line 16
    const-string v1, "CameraCapturer"

    .line 17
    .line 18
    const-string v3, "Stop capture: Waiting for session to open"

    .line 19
    .line 20
    invoke-static {v2, v1, v3}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 21
    .line 22
    .line 23
    :try_start_1
    iget-object v1, p0, Lcf;->k:Ljava/lang/Object;

    .line 24
    .line 25
    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 26
    .line 27
    .line 28
    goto :goto_0

    .line 29
    :catchall_0
    move-exception p0

    .line 30
    goto :goto_2

    .line 31
    :catch_0
    :try_start_2
    const-string p0, "CameraCapturer"

    .line 32
    .line 33
    const-string v1, "Stop capture interrupted while waiting for the session to open."

    .line 34
    .line 35
    const/4 v2, 0x3

    .line 36
    invoke-static {v2, p0, v1}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    .line 44
    .line 45
    .line 46
    monitor-exit v0

    .line 47
    return-void

    .line 48
    :cond_0
    iget-object v1, p0, Lcf;->m:Lnf;

    .line 49
    .line 50
    if-eqz v1, :cond_1

    .line 51
    .line 52
    const-string v1, "CameraCapturer"

    .line 53
    .line 54
    const-string v3, "Stop capture: Nulling session"

    .line 55
    .line 56
    invoke-static {v2, v1, v3}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    iget-object v1, p0, Lcf;->t:Lb6;

    .line 60
    .line 61
    iget-object v3, v1, Lb6;->c:Ljava/lang/Object;

    .line 62
    .line 63
    check-cast v3, Lew0;

    .line 64
    .line 65
    iget-object v3, v3, Lew0;->b:Landroid/os/Handler;

    .line 66
    .line 67
    iget-object v1, v1, Lb6;->d:Ljava/lang/Object;

    .line 68
    .line 69
    check-cast v1, Lua;

    .line 70
    .line 71
    invoke-virtual {v3, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 72
    .line 73
    .line 74
    const/4 v1, 0x0

    .line 75
    iput-object v1, p0, Lcf;->t:Lb6;

    .line 76
    .line 77
    iget-object v3, p0, Lcf;->m:Lnf;

    .line 78
    .line 79
    iget-object v4, p0, Lcf;->g:Landroid/os/Handler;

    .line 80
    .line 81
    new-instance v5, Lbf;

    .line 82
    .line 83
    const/4 v6, 0x0

    .line 84
    invoke-direct {v5, v3, v6}, Lbf;-><init>(Lnf;I)V

    .line 85
    .line 86
    .line 87
    invoke-virtual {v4, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 88
    .line 89
    .line 90
    iput-object v1, p0, Lcf;->m:Lnf;

    .line 91
    .line 92
    iget-object p0, p0, Lcf;->i:Lorg/webrtc/videoengine/VideoCaptureAndroid;

    .line 93
    .line 94
    iget-object p0, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->g:Ljava/util/concurrent/CountDownLatch;

    .line 95
    .line 96
    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 97
    .line 98
    .line 99
    goto :goto_1

    .line 100
    :cond_1
    const-string p0, "CameraCapturer"

    .line 101
    .line 102
    const-string v1, "Stop capture: No session open"

    .line 103
    .line 104
    invoke-static {v2, p0, v1}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 105
    .line 106
    .line 107
    :goto_1
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 108
    const-string p0, "CameraCapturer"

    .line 109
    .line 110
    const-string v0, "Stop capture done"

    .line 111
    .line 112
    invoke-static {v2, p0, v0}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 113
    .line 114
    .line 115
    return-void

    .line 116
    :goto_2
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 117
    throw p0
.end method
