.class public final Lze;
.super Landroid/hardware/camera2/CameraCaptureSession$StateCallback;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final synthetic a:Laf;


# direct methods
.method public constructor <init>(Laf;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lze;->a:Laf;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final a(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 6

    .line 1
    iget-object p0, p0, Lze;->a:Laf;

    .line 2
    .line 3
    iget-object p0, p0, Laf;->g:Landroid/hardware/camera2/CameraCharacteristics;

    .line 4
    .line 5
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AF_AVAILABLE_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 6
    .line 7
    invoke-virtual {p0, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    check-cast p0, [I

    .line 12
    .line 13
    array-length v0, p0

    .line 14
    const/4 v1, 0x0

    .line 15
    :goto_0
    const/4 v2, 0x2

    .line 16
    const-string v3, "Camera2Session"

    .line 17
    .line 18
    if-ge v1, v0, :cond_1

    .line 19
    .line 20
    aget v4, p0, v1

    .line 21
    .line 22
    const/4 v5, 0x3

    .line 23
    if-ne v4, v5, :cond_0

    .line 24
    .line 25
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 26
    .line 27
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    invoke-virtual {p1, p0, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 32
    .line 33
    .line 34
    const-string p0, "Using continuous video auto-focus."

    .line 35
    .line 36
    invoke-static {v2, v3, p0}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    return-void

    .line 40
    :cond_0
    add-int/lit8 v1, v1, 0x1

    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_1
    const-string p0, "Auto-focus is not available."

    .line 44
    .line 45
    invoke-static {v2, v3, p0}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    return-void
.end method

.method public final b(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 10

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 3
    .line 4
    .line 5
    move-result-object v1

    .line 6
    const/4 v2, 0x1

    .line 7
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 8
    .line 9
    .line 10
    move-result-object v3

    .line 11
    iget-object p0, p0, Lze;->a:Laf;

    .line 12
    .line 13
    iget-object v4, p0, Laf;->g:Landroid/hardware/camera2/CameraCharacteristics;

    .line 14
    .line 15
    sget-object v5, Landroid/hardware/camera2/CameraCharacteristics;->LENS_INFO_AVAILABLE_OPTICAL_STABILIZATION:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 16
    .line 17
    invoke-virtual {v4, v5}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v4

    .line 21
    check-cast v4, [I

    .line 22
    .line 23
    const/4 v5, 0x2

    .line 24
    const-string v6, "Camera2Session"

    .line 25
    .line 26
    if-eqz v4, :cond_1

    .line 27
    .line 28
    array-length v7, v4

    .line 29
    move v8, v0

    .line 30
    :goto_0
    if-ge v8, v7, :cond_1

    .line 31
    .line 32
    aget v9, v4, v8

    .line 33
    .line 34
    if-ne v9, v2, :cond_0

    .line 35
    .line 36
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->LENS_OPTICAL_STABILIZATION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 37
    .line 38
    invoke-virtual {p1, p0, v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 39
    .line 40
    .line 41
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_VIDEO_STABILIZATION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 42
    .line 43
    invoke-virtual {p1, p0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 44
    .line 45
    .line 46
    const-string p0, "Using optical stabilization."

    .line 47
    .line 48
    invoke-static {v5, v6, p0}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    return-void

    .line 52
    :cond_0
    add-int/lit8 v8, v8, 0x1

    .line 53
    .line 54
    goto :goto_0

    .line 55
    :cond_1
    iget-object p0, p0, Laf;->g:Landroid/hardware/camera2/CameraCharacteristics;

    .line 56
    .line 57
    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AVAILABLE_VIDEO_STABILIZATION_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 58
    .line 59
    invoke-virtual {p0, v4}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    check-cast p0, [I

    .line 64
    .line 65
    if-eqz p0, :cond_3

    .line 66
    .line 67
    array-length v4, p0

    .line 68
    :goto_1
    if-ge v0, v4, :cond_3

    .line 69
    .line 70
    aget v7, p0, v0

    .line 71
    .line 72
    if-ne v7, v2, :cond_2

    .line 73
    .line 74
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_VIDEO_STABILIZATION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 75
    .line 76
    invoke-virtual {p1, p0, v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 77
    .line 78
    .line 79
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->LENS_OPTICAL_STABILIZATION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 80
    .line 81
    invoke-virtual {p1, p0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 82
    .line 83
    .line 84
    const-string p0, "Using video stabilization."

    .line 85
    .line 86
    invoke-static {v5, v6, p0}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 87
    .line 88
    .line 89
    return-void

    .line 90
    :cond_2
    add-int/lit8 v0, v0, 0x1

    .line 91
    .line 92
    goto :goto_1

    .line 93
    :cond_3
    const-string p0, "Stabilization not available."

    .line 94
    .line 95
    invoke-static {v5, v6, p0}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 96
    .line 97
    .line 98
    return-void
.end method

.method public final onConfigureFailed(Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 1

    .line 1
    sget-object v0, Laf;->q:Llg0;

    .line 2
    .line 3
    iget-object p0, p0, Lze;->a:Laf;

    .line 4
    .line 5
    invoke-virtual {p0}, Laf;->c()V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraCaptureSession;->close()V

    .line 9
    .line 10
    .line 11
    const-string p1, "Failed to configure capture session."

    .line 12
    .line 13
    invoke-virtual {p0, p1}, Laf;->d(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public final onConfigured(Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 9

    .line 1
    sget-object v0, Laf;->q:Llg0;

    .line 2
    .line 3
    iget-object v0, p0, Lze;->a:Laf;

    .line 4
    .line 5
    invoke-virtual {v0}, Laf;->c()V

    .line 6
    .line 7
    .line 8
    const/4 v1, 0x2

    .line 9
    const-string v2, "Camera2Session"

    .line 10
    .line 11
    const-string v3, "Camera capture session configured."

    .line 12
    .line 13
    invoke-static {v1, v2, v3}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    iput-object p1, v0, Laf;->n:Landroid/hardware/camera2/CameraCaptureSession;

    .line 17
    .line 18
    :try_start_0
    iget-object v3, v0, Laf;->l:Landroid/hardware/camera2/CameraDevice;

    .line 19
    .line 20
    const/4 v4, 0x3

    .line 21
    invoke-virtual {v3, v4}, Landroid/hardware/camera2/CameraDevice;->createCaptureRequest(I)Landroid/hardware/camera2/CaptureRequest$Builder;

    .line 22
    .line 23
    .line 24
    move-result-object v3

    .line 25
    sget-object v4, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 26
    .line 27
    new-instance v5, Landroid/util/Range;

    .line 28
    .line 29
    iget-object v6, v0, Laf;->k:Lgf;

    .line 30
    .line 31
    iget-object v6, v6, Lgf;->c:Lff;

    .line 32
    .line 33
    iget v6, v6, Lff;->a:I

    .line 34
    .line 35
    iget v7, v0, Laf;->j:I

    .line 36
    .line 37
    div-int/2addr v6, v7

    .line 38
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 39
    .line 40
    .line 41
    move-result-object v6

    .line 42
    iget-object v7, v0, Laf;->k:Lgf;

    .line 43
    .line 44
    iget-object v7, v7, Lgf;->c:Lff;

    .line 45
    .line 46
    iget v7, v7, Lff;->b:I

    .line 47
    .line 48
    iget v8, v0, Laf;->j:I

    .line 49
    .line 50
    div-int/2addr v7, v8

    .line 51
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 52
    .line 53
    .line 54
    move-result-object v7

    .line 55
    invoke-direct {v5, v6, v7}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {v3, v4, v5}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 59
    .line 60
    .line 61
    sget-object v4, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 62
    .line 63
    const/4 v5, 0x1

    .line 64
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 65
    .line 66
    .line 67
    move-result-object v5

    .line 68
    invoke-virtual {v3, v4, v5}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 69
    .line 70
    .line 71
    sget-object v4, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 72
    .line 73
    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 74
    .line 75
    invoke-virtual {v3, v4, v5}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {p0, v3}, Lze;->b(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    .line 79
    .line 80
    .line 81
    invoke-virtual {p0, v3}, Lze;->a(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    .line 82
    .line 83
    .line 84
    iget-object v4, v0, Laf;->m:Landroid/view/Surface;

    .line 85
    .line 86
    invoke-virtual {v3, v4}, Landroid/hardware/camera2/CaptureRequest$Builder;->addTarget(Landroid/view/Surface;)V

    .line 87
    .line 88
    .line 89
    invoke-virtual {v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    .line 90
    .line 91
    .line 92
    move-result-object v3

    .line 93
    new-instance v4, Lxe;

    .line 94
    .line 95
    invoke-direct {v4}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;-><init>()V

    .line 96
    .line 97
    .line 98
    iget-object v5, v0, Laf;->a:Landroid/os/Handler;

    .line 99
    .line 100
    invoke-virtual {p1, v3, v4, v5}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingRequest(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0

    .line 101
    .line 102
    .line 103
    iget-object p1, v0, Laf;->e:Lew0;

    .line 104
    .line 105
    new-instance v3, Laa;

    .line 106
    .line 107
    invoke-direct {v3, p0, v1}, Laa;-><init>(Ljava/lang/Object;I)V

    .line 108
    .line 109
    .line 110
    iget-object p0, p1, Lew0;->g:Lorg/webrtc/VideoSink;

    .line 111
    .line 112
    if-nez p0, :cond_0

    .line 113
    .line 114
    iget-object p0, p1, Lew0;->l:Lorg/webrtc/VideoSink;

    .line 115
    .line 116
    if-nez p0, :cond_0

    .line 117
    .line 118
    iput-object v3, p1, Lew0;->l:Lorg/webrtc/VideoSink;

    .line 119
    .line 120
    iget-object p0, p1, Lew0;->b:Landroid/os/Handler;

    .line 121
    .line 122
    iget-object p1, p1, Lew0;->m:Lua;

    .line 123
    .line 124
    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 125
    .line 126
    .line 127
    const-string p0, "Camera device successfully started."

    .line 128
    .line 129
    invoke-static {v1, v2, p0}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 130
    .line 131
    .line 132
    iget-object p0, v0, Laf;->b:Lup0;

    .line 133
    .line 134
    invoke-virtual {p0, v0}, Lup0;->D(Lnf;)V

    .line 135
    .line 136
    .line 137
    return-void

    .line 138
    :cond_0
    const-string p0, "SurfaceTextureHelper listener has already been set."

    .line 139
    .line 140
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 141
    .line 142
    .line 143
    return-void

    .line 144
    :catch_0
    move-exception p0

    .line 145
    new-instance p1, Ljava/lang/StringBuilder;

    .line 146
    .line 147
    const-string v1, "Failed to start capture request. "

    .line 148
    .line 149
    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 150
    .line 151
    .line 152
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 153
    .line 154
    .line 155
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 156
    .line 157
    .line 158
    move-result-object p0

    .line 159
    invoke-virtual {v0, p0}, Laf;->d(Ljava/lang/String;)V

    .line 160
    .line 161
    .line 162
    return-void
.end method
