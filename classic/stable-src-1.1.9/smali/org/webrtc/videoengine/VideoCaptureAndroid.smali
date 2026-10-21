.class public Lorg/webrtc/videoengine/VideoCaptureAndroid;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lof;


# instance fields
.field public final a:Ljava/lang/String;

.field public volatile b:J

.field public final c:Landroid/content/Context;

.field public final d:Lcf;

.field public final e:Ljava/util/concurrent/CountDownLatch;

.field public f:Z

.field public final g:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lkf;)V
    .locals 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    .line 5
    .line 6
    const/4 v1, 0x1

    .line 7
    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->e:Ljava/util/concurrent/CountDownLatch;

    .line 11
    .line 12
    const/4 v0, 0x0

    .line 13
    iput-boolean v0, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->f:Z

    .line 14
    .line 15
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    .line 16
    .line 17
    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 18
    .line 19
    .line 20
    iput-object v0, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->g:Ljava/util/concurrent/CountDownLatch;

    .line 21
    .line 22
    const-string v0, "Facing (front|back):"

    .line 23
    .line 24
    invoke-virtual {p2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    array-length v2, v0

    .line 29
    const/4 v3, 0x2

    .line 30
    const-string v4, "WEBRTC-JC"

    .line 31
    .line 32
    if-ne v2, v3, :cond_0

    .line 33
    .line 34
    aget-object p2, v0, v1

    .line 35
    .line 36
    const-string v0, " (infrared)"

    .line 37
    .line 38
    const-string v1, ""

    .line 39
    .line 40
    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p2

    .line 44
    iput-object p2, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->a:Ljava/lang/String;

    .line 45
    .line 46
    goto :goto_0

    .line 47
    :cond_0
    const-string v0, "VideoCaptureAndroid: Expected facing mode as part of name: "

    .line 48
    .line 49
    invoke-virtual {v0, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    .line 55
    .line 56
    iput-object p2, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->a:Ljava/lang/String;

    .line 57
    .line 58
    :goto_0
    iput-object p1, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->c:Landroid/content/Context;

    .line 59
    .line 60
    const/4 p2, 0x0

    .line 61
    :try_start_0
    iget-object v0, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->a:Ljava/lang/String;

    .line 62
    .line 63
    invoke-interface {p3, v0, p0}, Lkf;->a(Ljava/lang/String;Lorg/webrtc/videoengine/VideoCaptureAndroid;)Lcf;

    .line 64
    .line 65
    .line 66
    move-result-object p3

    .line 67
    iput-object p3, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->d:Lcf;

    .line 68
    .line 69
    sget-object v0, Lorg/webrtc/b;->b:[I

    .line 70
    .line 71
    invoke-static {p2, v0}, Lorg/webrtc/b;->d(Lsr;[I)Lorg/webrtc/b;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    const-string v1, "VideoCaptureAndroidSurfaceTextureHelper"

    .line 76
    .line 77
    invoke-interface {v0}, Lorg/webrtc/b;->c()Lsr;

    .line 78
    .line 79
    .line 80
    move-result-object v0

    .line 81
    new-instance v2, Lk9;

    .line 82
    .line 83
    const/16 v3, 0xe

    .line 84
    .line 85
    invoke-direct {v2, v3}, Lk9;-><init>(I)V

    .line 86
    .line 87
    .line 88
    new-instance v3, Landroid/os/HandlerThread;

    .line 89
    .line 90
    invoke-direct {v3, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 91
    .line 92
    .line 93
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 94
    .line 95
    .line 96
    new-instance v1, Landroid/os/Handler;

    .line 97
    .line 98
    invoke-virtual {v3}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    .line 99
    .line 100
    .line 101
    move-result-object v3

    .line 102
    invoke-direct {v1, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 103
    .line 104
    .line 105
    new-instance v3, Ldw0;

    .line 106
    .line 107
    invoke-direct {v3, v0, v1, v2}, Ldw0;-><init>(Lsr;Landroid/os/Handler;Lk9;)V

    .line 108
    .line 109
    .line 110
    invoke-static {v1, v3}, Lzc2;->b(Landroid/os/Handler;Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    .line 111
    .line 112
    .line 113
    move-result-object v0

    .line 114
    check-cast v0, Lew0;

    .line 115
    .line 116
    iput-object p1, p3, Lcf;->h:Landroid/content/Context;

    .line 117
    .line 118
    iput-object p0, p3, Lcf;->i:Lorg/webrtc/videoengine/VideoCaptureAndroid;

    .line 119
    .line 120
    iput-object v0, p3, Lcf;->j:Lew0;

    .line 121
    .line 122
    iget-object p1, v0, Lew0;->b:Landroid/os/Handler;

    .line 123
    .line 124
    iput-object p1, p3, Lcf;->g:Landroid/os/Handler;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 125
    .line 126
    return-void

    .line 127
    :catch_0
    move-exception p1

    .line 128
    new-instance p3, Ljava/lang/StringBuilder;

    .line 129
    .line 130
    const-string v0, "VideoCaptureAndroid: Exception while creating capturer: "

    .line 131
    .line 132
    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 133
    .line 134
    .line 135
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 136
    .line 137
    .line 138
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 139
    .line 140
    .line 141
    move-result-object p1

    .line 142
    invoke-static {v4, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    .line 144
    .line 145
    iput-object p2, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->d:Lcf;

    .line 146
    .line 147
    return-void
.end method

.method private native ProvideCameraFrame(IILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;IIJJ)V
    .annotation build Lorg/mozilla/gecko/annotation/WebRTCJNITarget;
    .end annotation
.end method

.method public static create(Ljava/lang/String;)Lorg/webrtc/videoengine/VideoCaptureAndroid;
    .locals 5
    .annotation build Lorg/mozilla/gecko/annotation/WebRTCJNITarget;
    .end annotation

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/4 v1, 0x0

    .line 6
    :try_start_0
    const-string v2, "display"

    .line 7
    .line 8
    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v2

    .line 12
    check-cast v2, Landroid/hardware/display/DisplayManager;

    .line 13
    .line 14
    if-nez v2, :cond_0

    .line 15
    .line 16
    goto :goto_1

    .line 17
    :cond_0
    invoke-virtual {v2, v1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    if-nez v2, :cond_1

    .line 22
    .line 23
    goto :goto_1

    .line 24
    :cond_1
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 25
    .line 26
    const/16 v4, 0x1f

    .line 27
    .line 28
    if-lt v3, v4, :cond_2

    .line 29
    .line 30
    const/4 v3, 0x2

    .line 31
    const/4 v4, 0x0

    .line 32
    invoke-virtual {v0, v2, v3, v4}, Landroid/content/Context;->createWindowContext(Landroid/view/Display;ILandroid/os/Bundle;)Landroid/content/Context;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    goto :goto_1

    .line 37
    :catchall_0
    move-exception v2

    .line 38
    goto :goto_0

    .line 39
    :cond_2
    invoke-virtual {v0, v2}, Landroid/content/Context;->createDisplayContext(Landroid/view/Display;)Landroid/content/Context;

    .line 40
    .line 41
    .line 42
    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 43
    goto :goto_1

    .line 44
    :goto_0
    const-string v3, "WEBRTC-JC"

    .line 45
    .line 46
    const-string v4, "GetRotationAwareContext: falling back to application context"

    .line 47
    .line 48
    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 49
    .line 50
    .line 51
    :goto_1
    new-instance v2, Lorg/webrtc/videoengine/VideoCaptureAndroid;

    .line 52
    .line 53
    invoke-static {v0}, Lwe;->h(Landroid/content/Context;)Z

    .line 54
    .line 55
    .line 56
    move-result v3

    .line 57
    if-eqz v3, :cond_3

    .line 58
    .line 59
    new-instance v1, Lwe;

    .line 60
    .line 61
    invoke-direct {v1, v0}, Lwe;-><init>(Landroid/content/Context;)V

    .line 62
    .line 63
    .line 64
    goto :goto_2

    .line 65
    :cond_3
    new-instance v3, Lqe;

    .line 66
    .line 67
    const/4 v4, 0x1

    .line 68
    invoke-direct {v3, v1, v4}, Lqe;-><init>(IZ)V

    .line 69
    .line 70
    .line 71
    move-object v1, v3

    .line 72
    :goto_2
    invoke-direct {v2, v0, p0, v1}, Lorg/webrtc/videoengine/VideoCaptureAndroid;-><init>(Landroid/content/Context;Ljava/lang/String;Lkf;)V

    .line 73
    .line 74
    .line 75
    return-object v2
.end method

.method private getDeviceOrientation()I
    .locals 2
    .annotation build Lorg/mozilla/gecko/annotation/WebRTCJNITarget;
    .end annotation

    .line 1
    const/4 v0, 0x0

    .line 2
    iget-object p0, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->c:Landroid/content/Context;

    .line 3
    .line 4
    if-eqz p0, :cond_3

    .line 5
    .line 6
    const-string v1, "window"

    .line 7
    .line 8
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    check-cast p0, Landroid/view/WindowManager;

    .line 13
    .line 14
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    invoke-virtual {p0}, Landroid/view/Display;->getRotation()I

    .line 19
    .line 20
    .line 21
    move-result p0

    .line 22
    const/4 v1, 0x1

    .line 23
    if-eq p0, v1, :cond_2

    .line 24
    .line 25
    const/4 v1, 0x2

    .line 26
    if-eq p0, v1, :cond_1

    .line 27
    .line 28
    const/4 v1, 0x3

    .line 29
    if-eq p0, v1, :cond_0

    .line 30
    .line 31
    return v0

    .line 32
    :cond_0
    const/16 p0, 0x10e

    .line 33
    .line 34
    return p0

    .line 35
    :cond_1
    const/16 p0, 0xb4

    .line 36
    .line 37
    return p0

    .line 38
    :cond_2
    const/16 p0, 0x5a

    .line 39
    .line 40
    return p0

    .line 41
    :cond_3
    return v0
.end method

.method private declared-synchronized startCapture(IIIIJ)Z
    .locals 5
    .annotation build Lorg/mozilla/gecko/annotation/WebRTCJNITarget;
    .end annotation

    .line 1
    const-string v0, "startCapture: "

    .line 2
    .line 3
    monitor-enter p0

    .line 4
    :try_start_0
    const-string v1, "WEBRTC-JC"

    .line 5
    .line 6
    new-instance v2, Ljava/lang/StringBuilder;

    .line 7
    .line 8
    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 12
    .line 13
    .line 14
    const-string v0, "x"

    .line 15
    .line 16
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    const-string v0, "@"

    .line 23
    .line 24
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    const-string p3, ":"

    .line 31
    .line 32
    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object p3

    .line 42
    invoke-static {v1, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 43
    .line 44
    .line 45
    iget-object p3, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->d:Lcf;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 46
    .line 47
    const/4 v0, 0x0

    .line 48
    if-nez p3, :cond_0

    .line 49
    .line 50
    monitor-exit p0

    .line 51
    return v0

    .line 52
    :cond_0
    const-wide/16 v1, 0x0

    .line 53
    .line 54
    cmp-long p3, p5, v1

    .line 55
    .line 56
    if-nez p3, :cond_1

    .line 57
    .line 58
    :try_start_1
    const-string p1, "WEBRTC-JC"

    .line 59
    .line 60
    const-string p2, "startCapture: invalid native capturer pointer"

    .line 61
    .line 62
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 63
    .line 64
    .line 65
    monitor-exit p0

    .line 66
    return v0

    .line 67
    :catchall_0
    move-exception p1

    .line 68
    goto :goto_0

    .line 69
    :cond_1
    :try_start_2
    iget-wide v3, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->b:J

    .line 70
    .line 71
    cmp-long p3, v3, v1

    .line 72
    .line 73
    if-eqz p3, :cond_2

    .line 74
    .line 75
    const-string p1, "WEBRTC-JC"

    .line 76
    .line 77
    const-string p2, "startCapture: already started"

    .line 78
    .line 79
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 80
    .line 81
    .line 82
    monitor-exit p0

    .line 83
    const/4 p0, 0x1

    .line 84
    return p0

    .line 85
    :cond_2
    :try_start_3
    iget-object p3, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->d:Lcf;

    .line 86
    .line 87
    invoke-virtual {p3, p1, p2, p4}, Lcf;->e(III)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 88
    .line 89
    .line 90
    :try_start_4
    iget-object p1, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->e:Ljava/util/concurrent/CountDownLatch;

    .line 91
    .line 92
    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 93
    .line 94
    .line 95
    :try_start_5
    iget-boolean p1, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->f:Z

    .line 96
    .line 97
    if-eqz p1, :cond_3

    .line 98
    .line 99
    iput-wide p5, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->b:J

    .line 100
    .line 101
    :cond_3
    iget-boolean p1, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->f:Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 102
    .line 103
    monitor-exit p0

    .line 104
    return p1

    .line 105
    :catch_0
    monitor-exit p0

    .line 106
    return v0

    .line 107
    :goto_0
    :try_start_6
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 108
    throw p1
.end method

.method private declared-synchronized stopCapture()Z
    .locals 6
    .annotation build Lorg/mozilla/gecko/annotation/WebRTCJNITarget;
    .end annotation

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    const-string v0, "WEBRTC-JC"

    .line 3
    .line 4
    const-string v1, "stopCapture"

    .line 5
    .line 6
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->d:Lcf;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    if-nez v0, :cond_0

    .line 13
    .line 14
    monitor-exit p0

    .line 15
    return v1

    .line 16
    :cond_0
    :try_start_1
    iget-wide v2, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->b:J

    .line 17
    .line 18
    const-wide/16 v4, 0x0

    .line 19
    .line 20
    cmp-long v0, v2, v4

    .line 21
    .line 22
    const/4 v2, 0x1

    .line 23
    if-nez v0, :cond_1

    .line 24
    .line 25
    const-string v0, "WEBRTC-JC"

    .line 26
    .line 27
    const-string v1, "stopCapture: wasn\'t started"

    .line 28
    .line 29
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 30
    .line 31
    .line 32
    monitor-exit p0

    .line 33
    return v2

    .line 34
    :catchall_0
    move-exception v0

    .line 35
    goto :goto_0

    .line 36
    :cond_1
    :try_start_2
    iput-wide v4, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->b:J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 37
    .line 38
    :try_start_3
    iget-object v0, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->d:Lcf;

    .line 39
    .line 40
    invoke-virtual {v0}, Lcf;->f()V

    .line 41
    .line 42
    .line 43
    iget-object v0, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->g:Ljava/util/concurrent/CountDownLatch;

    .line 44
    .line 45
    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 46
    .line 47
    .line 48
    :try_start_4
    const-string v0, "WEBRTC-JC"

    .line 49
    .line 50
    const-string v1, "stopCapture done"

    .line 51
    .line 52
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 53
    .line 54
    .line 55
    monitor-exit p0

    .line 56
    return v2

    .line 57
    :catch_0
    monitor-exit p0

    .line 58
    return v1

    .line 59
    :goto_0
    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 60
    throw v0
.end method


# virtual methods
.method public final a(Ltf;)V
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-wide v2, v0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->b:J

    .line 6
    .line 7
    const-wide/16 v4, 0x0

    .line 8
    .line 9
    cmp-long v2, v2, v4

    .line 10
    .line 11
    if-nez v2, :cond_0

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    iget-object v2, v1, Ltf;->c:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast v2, Lorg/webrtc/VideoFrame$Buffer;

    .line 17
    .line 18
    invoke-interface {v2}, Lorg/webrtc/VideoFrame$Buffer;->c()Lorg/webrtc/JavaI420Buffer;

    .line 19
    .line 20
    .line 21
    move-result-object v14

    .line 22
    if-nez v14, :cond_1

    .line 23
    .line 24
    :goto_0
    return-void

    .line 25
    :cond_1
    iget v2, v14, Lorg/webrtc/JavaI420Buffer;->a:I

    .line 26
    .line 27
    move v3, v2

    .line 28
    iget v2, v14, Lorg/webrtc/JavaI420Buffer;->b:I

    .line 29
    .line 30
    iget-object v4, v14, Lorg/webrtc/JavaI420Buffer;->c:Ljava/nio/ByteBuffer;

    .line 31
    .line 32
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    .line 33
    .line 34
    .line 35
    move-result-object v4

    .line 36
    move v5, v3

    .line 37
    move-object v3, v4

    .line 38
    iget v4, v14, Lorg/webrtc/JavaI420Buffer;->f:I

    .line 39
    .line 40
    iget-object v6, v14, Lorg/webrtc/JavaI420Buffer;->d:Ljava/nio/ByteBuffer;

    .line 41
    .line 42
    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    .line 43
    .line 44
    .line 45
    move-result-object v6

    .line 46
    move v7, v5

    .line 47
    move-object v5, v6

    .line 48
    iget v6, v14, Lorg/webrtc/JavaI420Buffer;->g:I

    .line 49
    .line 50
    iget-object v8, v14, Lorg/webrtc/JavaI420Buffer;->e:Ljava/nio/ByteBuffer;

    .line 51
    .line 52
    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    .line 53
    .line 54
    .line 55
    move-result-object v8

    .line 56
    move v9, v7

    .line 57
    move-object v7, v8

    .line 58
    iget v8, v14, Lorg/webrtc/JavaI420Buffer;->h:I

    .line 59
    .line 60
    move v10, v9

    .line 61
    iget v9, v1, Ltf;->a:I

    .line 62
    .line 63
    iget-wide v11, v1, Ltf;->b:J

    .line 64
    .line 65
    const-wide/32 v15, 0xf4240

    .line 66
    .line 67
    .line 68
    div-long/2addr v11, v15

    .line 69
    move v1, v10

    .line 70
    move-wide v10, v11

    .line 71
    iget-wide v12, v0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->b:J

    .line 72
    .line 73
    invoke-direct/range {v0 .. v13}, Lorg/webrtc/videoengine/VideoCaptureAndroid;->ProvideCameraFrame(IILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;IIJJ)V

    .line 74
    .line 75
    .line 76
    invoke-virtual {v14}, Lorg/webrtc/JavaI420Buffer;->a()V

    .line 77
    .line 78
    .line 79
    return-void
.end method
