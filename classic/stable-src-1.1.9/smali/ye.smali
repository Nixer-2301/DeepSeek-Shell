.class public final Lye;
.super Landroid/hardware/camera2/CameraDevice$StateCallback;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final synthetic a:Laf;


# direct methods
.method public constructor <init>(Laf;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lye;->a:Laf;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/hardware/camera2/CameraDevice$StateCallback;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final onClosed(Landroid/hardware/camera2/CameraDevice;)V
    .locals 2

    .line 1
    iget-object p0, p0, Lye;->a:Laf;

    .line 2
    .line 3
    invoke-virtual {p0}, Laf;->c()V

    .line 4
    .line 5
    .line 6
    const-string p1, "Camera device closed."

    .line 7
    .line 8
    const/4 v0, 0x2

    .line 9
    const-string v1, "Camera2Session"

    .line 10
    .line 11
    invoke-static {v0, v1, p1}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    iget-object p1, p0, Laf;->c:Ly71;

    .line 15
    .line 16
    invoke-virtual {p1, p0}, Ly71;->w(Lnf;)V

    .line 17
    .line 18
    .line 19
    return-void
.end method

.method public final onDisconnected(Landroid/hardware/camera2/CameraDevice;)V
    .locals 1

    .line 1
    iget-object p0, p0, Lye;->a:Laf;

    .line 2
    .line 3
    invoke-virtual {p0}, Laf;->c()V

    .line 4
    .line 5
    .line 6
    iget-object p1, p0, Laf;->n:Landroid/hardware/camera2/CameraCaptureSession;

    .line 7
    .line 8
    const/4 v0, 0x2

    .line 9
    if-nez p1, :cond_0

    .line 10
    .line 11
    iget p1, p0, Laf;->o:I

    .line 12
    .line 13
    if-eq p1, v0, :cond_0

    .line 14
    .line 15
    const/4 p1, 0x1

    .line 16
    goto :goto_0

    .line 17
    :cond_0
    const/4 p1, 0x0

    .line 18
    :goto_0
    iput v0, p0, Laf;->o:I

    .line 19
    .line 20
    invoke-virtual {p0}, Laf;->e()V

    .line 21
    .line 22
    .line 23
    if-eqz p1, :cond_1

    .line 24
    .line 25
    iget-object p0, p0, Laf;->b:Lup0;

    .line 26
    .line 27
    const-string p1, "Camera disconnected / evicted."

    .line 28
    .line 29
    invoke-virtual {p0, v0, p1}, Lup0;->E(ILjava/lang/String;)V

    .line 30
    .line 31
    .line 32
    return-void

    .line 33
    :cond_1
    iget-object p1, p0, Laf;->c:Ly71;

    .line 34
    .line 35
    invoke-virtual {p1, p0}, Ly71;->x(Lnf;)V

    .line 36
    .line 37
    .line 38
    return-void
.end method

.method public final onError(Landroid/hardware/camera2/CameraDevice;I)V
    .locals 0

    .line 1
    iget-object p0, p0, Lye;->a:Laf;

    .line 2
    .line 3
    invoke-virtual {p0}, Laf;->c()V

    .line 4
    .line 5
    .line 6
    const/4 p1, 0x1

    .line 7
    if-eq p2, p1, :cond_4

    .line 8
    .line 9
    const/4 p1, 0x2

    .line 10
    if-eq p2, p1, :cond_3

    .line 11
    .line 12
    const/4 p1, 0x3

    .line 13
    if-eq p2, p1, :cond_2

    .line 14
    .line 15
    const/4 p1, 0x4

    .line 16
    if-eq p2, p1, :cond_1

    .line 17
    .line 18
    const/4 p1, 0x5

    .line 19
    if-eq p2, p1, :cond_0

    .line 20
    .line 21
    const-string p1, "Unknown camera error: "

    .line 22
    .line 23
    invoke-static {p2, p1}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    goto :goto_0

    .line 28
    :cond_0
    const-string p1, "Camera service has encountered a fatal error."

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_1
    const-string p1, "Camera device has encountered a fatal error."

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_2
    const-string p1, "Camera device could not be opened due to a device policy."

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_3
    const-string p1, "Camera device could not be opened because there are too many other open camera devices."

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_4
    const-string p1, "Camera device is in use already."

    .line 41
    .line 42
    :goto_0
    invoke-virtual {p0, p1}, Laf;->d(Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    return-void
.end method

.method public final onOpened(Landroid/hardware/camera2/CameraDevice;)V
    .locals 3

    .line 1
    iget-object p0, p0, Lye;->a:Laf;

    .line 2
    .line 3
    invoke-virtual {p0}, Laf;->c()V

    .line 4
    .line 5
    .line 6
    const-string v0, "Camera opened."

    .line 7
    .line 8
    const/4 v1, 0x2

    .line 9
    const-string v2, "Camera2Session"

    .line 10
    .line 11
    invoke-static {v1, v2, v0}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    iput-object p1, p0, Laf;->l:Landroid/hardware/camera2/CameraDevice;

    .line 15
    .line 16
    iget-object v0, p0, Laf;->e:Lew0;

    .line 17
    .line 18
    iget-object v1, p0, Laf;->k:Lgf;

    .line 19
    .line 20
    iget v2, v1, Lgf;->a:I

    .line 21
    .line 22
    iget v1, v1, Lgf;->b:I

    .line 23
    .line 24
    invoke-virtual {v0, v2, v1}, Lew0;->a(II)V

    .line 25
    .line 26
    .line 27
    new-instance v1, Landroid/view/Surface;

    .line 28
    .line 29
    iget-object v0, v0, Lew0;->d:Landroid/graphics/SurfaceTexture;

    .line 30
    .line 31
    invoke-direct {v1, v0}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    .line 32
    .line 33
    .line 34
    iput-object v1, p0, Laf;->m:Landroid/view/Surface;

    .line 35
    .line 36
    :try_start_0
    filled-new-array {v1}, [Landroid/view/Surface;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    new-instance v1, Lze;

    .line 45
    .line 46
    invoke-direct {v1, p0}, Lze;-><init>(Laf;)V

    .line 47
    .line 48
    .line 49
    iget-object v2, p0, Laf;->a:Landroid/os/Handler;

    .line 50
    .line 51
    invoke-virtual {p1, v0, v1, v2}, Landroid/hardware/camera2/CameraDevice;->createCaptureSession(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)V
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0

    .line 52
    .line 53
    .line 54
    return-void

    .line 55
    :catch_0
    move-exception p1

    .line 56
    new-instance v0, Ljava/lang/StringBuilder;

    .line 57
    .line 58
    const-string v1, "Failed to create capture session. "

    .line 59
    .line 60
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 61
    .line 62
    .line 63
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 64
    .line 65
    .line 66
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object p1

    .line 70
    invoke-virtual {p0, p1}, Laf;->d(Ljava/lang/String;)V

    .line 71
    .line 72
    .line 73
    return-void
.end method
