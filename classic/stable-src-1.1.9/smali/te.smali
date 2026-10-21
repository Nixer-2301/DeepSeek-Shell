.class public final Lte;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/hardware/Camera$PreviewCallback;


# instance fields
.field public final synthetic a:Lue;


# direct methods
.method public constructor <init>(Lue;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lte;->a:Lue;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final onPreviewFrame([BLandroid/hardware/Camera;)V
    .locals 7

    .line 1
    iget-object v0, p0, Lte;->a:Lue;

    .line 2
    .line 3
    invoke-virtual {v0}, Lue;->c()V

    .line 4
    .line 5
    .line 6
    iget-object v1, v0, Lue;->f:Landroid/hardware/Camera;

    .line 7
    .line 8
    const-string v2, "Camera1Session"

    .line 9
    .line 10
    if-eq p2, v1, :cond_0

    .line 11
    .line 12
    const-string p0, "Callback from a different camera. This should never happen."

    .line 13
    .line 14
    const/4 p1, 0x4

    .line 15
    invoke-static {p1, v2, p0}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    return-void

    .line 19
    :cond_0
    iget p2, v0, Lue;->i:I

    .line 20
    .line 21
    const/4 v1, 0x1

    .line 22
    if-eq p2, v1, :cond_1

    .line 23
    .line 24
    const-string p0, "Bytebuffer frame captured but camera is no longer running."

    .line 25
    .line 26
    const/4 p1, 0x2

    .line 27
    invoke-static {p1, v2, p0}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    return-void

    .line 31
    :cond_1
    sget-object p2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 32
    .line 33
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 34
    .line 35
    .line 36
    move-result-wide v2

    .line 37
    invoke-virtual {p2, v2, v3}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    .line 38
    .line 39
    .line 40
    move-result-wide v2

    .line 41
    iget-boolean p2, v0, Lue;->j:Z

    .line 42
    .line 43
    if-nez p2, :cond_2

    .line 44
    .line 45
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 46
    .line 47
    .line 48
    sget-object p2, Lue;->k:Llg0;

    .line 49
    .line 50
    iput-boolean v1, v0, Lue;->j:Z

    .line 51
    .line 52
    :cond_2
    new-instance p2, Lorg/webrtc/NV21Buffer;

    .line 53
    .line 54
    iget-object v1, v0, Lue;->h:Lgf;

    .line 55
    .line 56
    iget v4, v1, Lgf;->a:I

    .line 57
    .line 58
    iget v1, v1, Lgf;->b:I

    .line 59
    .line 60
    new-instance v5, Lse;

    .line 61
    .line 62
    const/4 v6, 0x0

    .line 63
    invoke-direct {v5, p0, p1, v6}, Lse;-><init>(Lte;[BI)V

    .line 64
    .line 65
    .line 66
    invoke-direct {p2, p1, v4, v1, v5}, Lorg/webrtc/NV21Buffer;-><init>([BIILse;)V

    .line 67
    .line 68
    .line 69
    new-instance p0, Ltf;

    .line 70
    .line 71
    iget-object p1, v0, Lue;->c:Landroid/content/Context;

    .line 72
    .line 73
    invoke-static {p1}, Lnf;->b(Landroid/content/Context;)I

    .line 74
    .line 75
    .line 76
    move-result p1

    .line 77
    iget-object v1, v0, Lue;->g:Landroid/hardware/Camera$CameraInfo;

    .line 78
    .line 79
    iget v4, v1, Landroid/hardware/Camera$CameraInfo;->facing:I

    .line 80
    .line 81
    if-nez v4, :cond_3

    .line 82
    .line 83
    rsub-int p1, p1, 0x168

    .line 84
    .line 85
    :cond_3
    iget v1, v1, Landroid/hardware/Camera$CameraInfo;->orientation:I

    .line 86
    .line 87
    add-int/2addr v1, p1

    .line 88
    rem-int/lit16 v1, v1, 0x168

    .line 89
    .line 90
    invoke-direct {p0, p2, v1, v2, v3}, Ltf;-><init>(Lorg/webrtc/VideoFrame$Buffer;IJ)V

    .line 91
    .line 92
    .line 93
    iget-object p1, v0, Lue;->b:Ly71;

    .line 94
    .line 95
    invoke-virtual {p1, v0, p0}, Ly71;->A(Lnf;Ltf;)V

    .line 96
    .line 97
    .line 98
    invoke-interface {p2}, Lorg/webrtc/VideoFrame$Buffer;->a()V

    .line 99
    .line 100
    .line 101
    return-void
.end method
