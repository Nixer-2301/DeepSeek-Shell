.class public final Lue;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lnf;


# static fields
.field public static final k:Llg0;


# instance fields
.field public final a:Landroid/os/Handler;

.field public final b:Ly71;

.field public final c:Landroid/content/Context;

.field public final d:Lew0;

.field public final e:I

.field public final f:Landroid/hardware/Camera;

.field public final g:Landroid/hardware/Camera$CameraInfo;

.field public final h:Lgf;

.field public i:I

.field public j:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    sget-object v0, Ljf;->a:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    new-instance v0, Llg0;

    .line 7
    .line 8
    const/16 v1, 0x8

    .line 9
    .line 10
    invoke-direct {v0, v1}, Llg0;-><init>(I)V

    .line 11
    .line 12
    .line 13
    sput-object v0, Lue;->k:Llg0;

    .line 14
    .line 15
    return-void
.end method

.method public constructor <init>(Ly71;ZLandroid/content/Context;Lew0;ILandroid/hardware/Camera;Landroid/hardware/Camera$CameraInfo;Lgf;J)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance p9, Ljava/lang/StringBuilder;

    .line 5
    .line 6
    const-string p10, "Create new camera1 session on camera "

    .line 7
    .line 8
    invoke-direct {p9, p10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {p9, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 12
    .line 13
    .line 14
    invoke-virtual {p9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object p9

    .line 18
    const/4 p10, 0x2

    .line 19
    const-string v0, "Camera1Session"

    .line 20
    .line 21
    invoke-static {p10, v0, p9}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    new-instance p9, Landroid/os/Handler;

    .line 25
    .line 26
    invoke-direct {p9}, Landroid/os/Handler;-><init>()V

    .line 27
    .line 28
    .line 29
    iput-object p9, p0, Lue;->a:Landroid/os/Handler;

    .line 30
    .line 31
    iput-object p1, p0, Lue;->b:Ly71;

    .line 32
    .line 33
    iput-object p3, p0, Lue;->c:Landroid/content/Context;

    .line 34
    .line 35
    iput-object p4, p0, Lue;->d:Lew0;

    .line 36
    .line 37
    iput p5, p0, Lue;->e:I

    .line 38
    .line 39
    iput-object p6, p0, Lue;->f:Landroid/hardware/Camera;

    .line 40
    .line 41
    iput-object p7, p0, Lue;->g:Landroid/hardware/Camera$CameraInfo;

    .line 42
    .line 43
    iput-object p8, p0, Lue;->h:Lgf;

    .line 44
    .line 45
    iget p3, p8, Lgf;->a:I

    .line 46
    .line 47
    iget p5, p8, Lgf;->b:I

    .line 48
    .line 49
    invoke-virtual {p4, p3, p5}, Lew0;->a(II)V

    .line 50
    .line 51
    .line 52
    const-string p3, "Start capturing"

    .line 53
    .line 54
    invoke-static {p10, v0, p3}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {p0}, Lue;->c()V

    .line 58
    .line 59
    .line 60
    const/4 p3, 0x1

    .line 61
    iput p3, p0, Lue;->i:I

    .line 62
    .line 63
    new-instance p5, Lre;

    .line 64
    .line 65
    invoke-direct {p5, p0}, Lre;-><init>(Lue;)V

    .line 66
    .line 67
    .line 68
    invoke-virtual {p6, p5}, Landroid/hardware/Camera;->setErrorCallback(Landroid/hardware/Camera$ErrorCallback;)V

    .line 69
    .line 70
    .line 71
    if-eqz p2, :cond_1

    .line 72
    .line 73
    new-instance p2, Laa;

    .line 74
    .line 75
    invoke-direct {p2, p0, p3}, Laa;-><init>(Ljava/lang/Object;I)V

    .line 76
    .line 77
    .line 78
    iget-object p3, p4, Lew0;->g:Lorg/webrtc/VideoSink;

    .line 79
    .line 80
    if-nez p3, :cond_0

    .line 81
    .line 82
    iget-object p3, p4, Lew0;->l:Lorg/webrtc/VideoSink;

    .line 83
    .line 84
    if-nez p3, :cond_0

    .line 85
    .line 86
    iput-object p2, p4, Lew0;->l:Lorg/webrtc/VideoSink;

    .line 87
    .line 88
    iget-object p2, p4, Lew0;->b:Landroid/os/Handler;

    .line 89
    .line 90
    iget-object p3, p4, Lew0;->m:Lua;

    .line 91
    .line 92
    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 93
    .line 94
    .line 95
    goto :goto_0

    .line 96
    :cond_0
    const-string p0, "SurfaceTextureHelper listener has already been set."

    .line 97
    .line 98
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 99
    .line 100
    .line 101
    const/4 p0, 0x0

    .line 102
    throw p0

    .line 103
    :cond_1
    new-instance p2, Lte;

    .line 104
    .line 105
    invoke-direct {p2, p0}, Lte;-><init>(Lue;)V

    .line 106
    .line 107
    .line 108
    invoke-virtual {p6, p2}, Landroid/hardware/Camera;->setPreviewCallbackWithBuffer(Landroid/hardware/Camera$PreviewCallback;)V

    .line 109
    .line 110
    .line 111
    :goto_0
    :try_start_0
    invoke-virtual {p6}, Landroid/hardware/Camera;->startPreview()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 112
    .line 113
    .line 114
    return-void

    .line 115
    :catch_0
    move-exception p2

    .line 116
    invoke-virtual {p0}, Lue;->e()V

    .line 117
    .line 118
    .line 119
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object p2

    .line 123
    invoke-virtual {p1, p0, p2}, Ly71;->y(Lnf;Ljava/lang/String;)V

    .line 124
    .line 125
    .line 126
    return-void
.end method

.method public static d(Landroid/hardware/Camera$Parameters;III)Lgf;
    .locals 6

    .line 1
    invoke-virtual {p0}, Landroid/hardware/Camera$Parameters;->getSupportedPreviewFpsRange()Ljava/util/List;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    new-instance v1, Ljava/util/ArrayList;

    .line 6
    .line 7
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 8
    .line 9
    .line 10
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    if-eqz v2, :cond_0

    .line 19
    .line 20
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    check-cast v2, [I

    .line 25
    .line 26
    new-instance v3, Lff;

    .line 27
    .line 28
    const/4 v4, 0x0

    .line 29
    aget v4, v2, v4

    .line 30
    .line 31
    const/4 v5, 0x1

    .line 32
    aget v2, v2, v5

    .line 33
    .line 34
    invoke-direct {v3, v4, v2}, Lff;-><init>(II)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    goto :goto_0

    .line 41
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    .line 42
    .line 43
    const-string v2, "Available fps ranges: "

    .line 44
    .line 45
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 49
    .line 50
    .line 51
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    const/4 v2, 0x2

    .line 56
    const-string v3, "Camera1Session"

    .line 57
    .line 58
    invoke-static {v2, v3, v0}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    sget-object v0, Ljf;->a:Ljava/util/ArrayList;

    .line 62
    .line 63
    new-instance v0, Ldf;

    .line 64
    .line 65
    invoke-direct {v0, p3}, Ldf;-><init>(I)V

    .line 66
    .line 67
    .line 68
    invoke-static {v1, v0}, Ljava/util/Collections;->min(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object p3

    .line 72
    check-cast p3, Lff;

    .line 73
    .line 74
    invoke-virtual {p0}, Landroid/hardware/Camera$Parameters;->getSupportedPreviewSizes()Ljava/util/List;

    .line 75
    .line 76
    .line 77
    move-result-object p0

    .line 78
    invoke-static {p0}, Lqe;->f(Ljava/util/List;)Ljava/util/ArrayList;

    .line 79
    .line 80
    .line 81
    move-result-object p0

    .line 82
    new-instance v0, Lef;

    .line 83
    .line 84
    invoke-direct {v0, p1, p2}, Lef;-><init>(II)V

    .line 85
    .line 86
    .line 87
    invoke-static {p0, v0}, Ljava/util/Collections;->min(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    move-result-object p0

    .line 91
    check-cast p0, Lat0;

    .line 92
    .line 93
    sget-object p1, Ljf;->a:Ljava/util/ArrayList;

    .line 94
    .line 95
    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    .line 96
    .line 97
    .line 98
    sget-object p1, Lue;->k:Llg0;

    .line 99
    .line 100
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 101
    .line 102
    .line 103
    new-instance p1, Lgf;

    .line 104
    .line 105
    iget p2, p0, Lat0;->a:I

    .line 106
    .line 107
    iget p0, p0, Lat0;->b:I

    .line 108
    .line 109
    invoke-direct {p1, p2, p0, p3}, Lgf;-><init>(IILff;)V

    .line 110
    .line 111
    .line 112
    return-object p1
.end method

.method public static f(Landroid/hardware/Camera;Landroid/hardware/Camera$Parameters;Lgf;Lat0;Z)V
    .locals 3

    .line 1
    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->getSupportedFocusModes()Ljava/util/List;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v1, p2, Lgf;->c:Lff;

    .line 6
    .line 7
    iget v2, v1, Lff;->a:I

    .line 8
    .line 9
    iget v1, v1, Lff;->b:I

    .line 10
    .line 11
    invoke-virtual {p1, v2, v1}, Landroid/hardware/Camera$Parameters;->setPreviewFpsRange(II)V

    .line 12
    .line 13
    .line 14
    iget v1, p2, Lgf;->a:I

    .line 15
    .line 16
    iget p2, p2, Lgf;->b:I

    .line 17
    .line 18
    invoke-virtual {p1, v1, p2}, Landroid/hardware/Camera$Parameters;->setPreviewSize(II)V

    .line 19
    .line 20
    .line 21
    iget p2, p3, Lat0;->a:I

    .line 22
    .line 23
    iget p3, p3, Lat0;->b:I

    .line 24
    .line 25
    invoke-virtual {p1, p2, p3}, Landroid/hardware/Camera$Parameters;->setPictureSize(II)V

    .line 26
    .line 27
    .line 28
    if-nez p4, :cond_0

    .line 29
    .line 30
    const/16 p2, 0x11

    .line 31
    .line 32
    invoke-virtual {p1, p2}, Landroid/hardware/Camera$Parameters;->setPreviewFormat(I)V

    .line 33
    .line 34
    .line 35
    :cond_0
    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->isVideoStabilizationSupported()Z

    .line 36
    .line 37
    .line 38
    move-result p2

    .line 39
    if-eqz p2, :cond_1

    .line 40
    .line 41
    const/4 p2, 0x1

    .line 42
    invoke-virtual {p1, p2}, Landroid/hardware/Camera$Parameters;->setVideoStabilization(Z)V

    .line 43
    .line 44
    .line 45
    :cond_1
    if-eqz v0, :cond_2

    .line 46
    .line 47
    const-string p2, "continuous-video"

    .line 48
    .line 49
    invoke-interface {v0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 50
    .line 51
    .line 52
    move-result p3

    .line 53
    if-eqz p3, :cond_2

    .line 54
    .line 55
    invoke-virtual {p1, p2}, Landroid/hardware/Camera$Parameters;->setFocusMode(Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    :cond_2
    invoke-virtual {p0, p1}, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V

    .line 59
    .line 60
    .line 61
    return-void
.end method


# virtual methods
.method public final c()V
    .locals 1

    .line 1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object p0, p0, Lue;->a:Landroid/os/Handler;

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
    const-string p0, "Wrong thread"

    .line 19
    .line 20
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    return-void
.end method

.method public final e()V
    .locals 6

    .line 1
    const/4 v0, 0x2

    .line 2
    const-string v1, "Camera1Session"

    .line 3
    .line 4
    const-string v2, "Stop internal"

    .line 5
    .line 6
    invoke-static {v0, v1, v2}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0}, Lue;->c()V

    .line 10
    .line 11
    .line 12
    iget v2, p0, Lue;->i:I

    .line 13
    .line 14
    if-ne v2, v0, :cond_0

    .line 15
    .line 16
    const-string p0, "Camera is already stopped"

    .line 17
    .line 18
    invoke-static {v0, v1, p0}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    :cond_0
    iput v0, p0, Lue;->i:I

    .line 23
    .line 24
    iget-object v2, p0, Lue;->d:Lew0;

    .line 25
    .line 26
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 27
    .line 28
    .line 29
    const-string v3, "SurfaceTextureHelper"

    .line 30
    .line 31
    const-string v4, "stopListening()"

    .line 32
    .line 33
    invoke-static {v0, v3, v4}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    iget-object v3, v2, Lew0;->b:Landroid/os/Handler;

    .line 37
    .line 38
    iget-object v4, v2, Lew0;->m:Lua;

    .line 39
    .line 40
    invoke-virtual {v3, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 41
    .line 42
    .line 43
    new-instance v4, Lbw0;

    .line 44
    .line 45
    const/4 v5, 0x0

    .line 46
    invoke-direct {v4, v2, v5}, Lbw0;-><init>(Lew0;I)V

    .line 47
    .line 48
    .line 49
    new-instance v2, Ltx0;

    .line 50
    .line 51
    invoke-direct {v2, v4, v5}, Ltx0;-><init>(Ljava/lang/Object;I)V

    .line 52
    .line 53
    .line 54
    invoke-static {v3, v2}, Lzc2;->b(Landroid/os/Handler;Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    iget-object v2, p0, Lue;->f:Landroid/hardware/Camera;

    .line 58
    .line 59
    invoke-virtual {v2}, Landroid/hardware/Camera;->stopPreview()V

    .line 60
    .line 61
    .line 62
    invoke-virtual {v2}, Landroid/hardware/Camera;->release()V

    .line 63
    .line 64
    .line 65
    iget-object v2, p0, Lue;->b:Ly71;

    .line 66
    .line 67
    invoke-virtual {v2, p0}, Ly71;->w(Lnf;)V

    .line 68
    .line 69
    .line 70
    const-string p0, "Stop done"

    .line 71
    .line 72
    invoke-static {v0, v1, p0}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    return-void
.end method

.method public final stop()V
    .locals 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "Stop camera1 session on camera "

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget v1, p0, Lue;->e:I

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    const/4 v1, 0x2

    .line 18
    const-string v2, "Camera1Session"

    .line 19
    .line 20
    invoke-static {v1, v2, v0}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0}, Lue;->c()V

    .line 24
    .line 25
    .line 26
    iget v0, p0, Lue;->i:I

    .line 27
    .line 28
    if-eq v0, v1, :cond_0

    .line 29
    .line 30
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 31
    .line 32
    .line 33
    invoke-virtual {p0}, Lue;->e()V

    .line 34
    .line 35
    .line 36
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 37
    .line 38
    .line 39
    :cond_0
    return-void
.end method
