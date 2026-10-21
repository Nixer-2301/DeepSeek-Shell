.class Lorg/webrtc/EglBase10Impl;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/webrtc/b;


# static fields
.field public static final f:Lorg/webrtc/a;


# instance fields
.field public d:Ljavax/microedition/khronos/egl/EGLSurface;

.field public e:Lorg/webrtc/a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lorg/webrtc/a;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/webrtc/a;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lorg/webrtc/EglBase10Impl;->f:Lorg/webrtc/a;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 4

    .line 1
    invoke-virtual {p0}, Lorg/webrtc/EglBase10Impl;->g()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/webrtc/EglBase10Impl;->d:Ljavax/microedition/khronos/egl/EGLSurface;

    .line 5
    .line 6
    sget-object v1, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    .line 7
    .line 8
    if-eq v0, v1, :cond_0

    .line 9
    .line 10
    iget-object v2, p0, Lorg/webrtc/EglBase10Impl;->e:Lorg/webrtc/a;

    .line 11
    .line 12
    iget-object v3, v2, Lorg/webrtc/a;->a:Ljavax/microedition/khronos/egl/EGL10;

    .line 13
    .line 14
    iget-object v2, v2, Lorg/webrtc/a;->c:Ljavax/microedition/khronos/egl/EGLDisplay;

    .line 15
    .line 16
    invoke-interface {v3, v2, v0}, Ljavax/microedition/khronos/egl/EGL10;->eglDestroySurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)Z

    .line 17
    .line 18
    .line 19
    iput-object v1, p0, Lorg/webrtc/EglBase10Impl;->d:Ljavax/microedition/khronos/egl/EGLSurface;

    .line 20
    .line 21
    :cond_0
    iget-object v0, p0, Lorg/webrtc/EglBase10Impl;->e:Lorg/webrtc/a;

    .line 22
    .line 23
    iget-object v0, v0, Lorg/webrtc/a;->e:Lm5;

    .line 24
    .line 25
    invoke-virtual {v0}, Lm5;->v()V

    .line 26
    .line 27
    .line 28
    sget-object v0, Lorg/webrtc/EglBase10Impl;->f:Lorg/webrtc/a;

    .line 29
    .line 30
    iput-object v0, p0, Lorg/webrtc/EglBase10Impl;->e:Lorg/webrtc/a;

    .line 31
    .line 32
    return-void
.end method

.method public final c()Lsr;
    .locals 2

    .line 1
    new-instance v0, Ltr;

    .line 2
    .line 3
    iget-object p0, p0, Lorg/webrtc/EglBase10Impl;->e:Lorg/webrtc/a;

    .line 4
    .line 5
    iget-object v1, p0, Lorg/webrtc/a;->a:Ljavax/microedition/khronos/egl/EGL10;

    .line 6
    .line 7
    iget-object p0, p0, Lorg/webrtc/a;->b:Ljavax/microedition/khronos/egl/EGLContext;

    .line 8
    .line 9
    invoke-direct {v0, p0}, Ltr;-><init>(Ljavax/microedition/khronos/egl/EGLContext;)V

    .line 10
    .line 11
    .line 12
    return-object v0
.end method

.method public final e()V
    .locals 7

    .line 1
    invoke-virtual {p0}, Lorg/webrtc/EglBase10Impl;->g()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/webrtc/EglBase10Impl;->d:Ljavax/microedition/khronos/egl/EGLSurface;

    .line 5
    .line 6
    sget-object v1, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    .line 7
    .line 8
    if-ne v0, v1, :cond_1

    .line 9
    .line 10
    iget-object v0, p0, Lorg/webrtc/EglBase10Impl;->e:Lorg/webrtc/a;

    .line 11
    .line 12
    iget-object v2, v0, Lorg/webrtc/a;->a:Ljavax/microedition/khronos/egl/EGL10;

    .line 13
    .line 14
    const/16 v3, 0x3056

    .line 15
    .line 16
    const/16 v4, 0x3038

    .line 17
    .line 18
    const/16 v5, 0x3057

    .line 19
    .line 20
    const/4 v6, 0x1

    .line 21
    filled-new-array {v5, v6, v3, v6, v4}, [I

    .line 22
    .line 23
    .line 24
    move-result-object v3

    .line 25
    iget-object v4, v0, Lorg/webrtc/a;->c:Ljavax/microedition/khronos/egl/EGLDisplay;

    .line 26
    .line 27
    iget-object v0, v0, Lorg/webrtc/a;->d:Ljavax/microedition/khronos/egl/EGLConfig;

    .line 28
    .line 29
    invoke-interface {v2, v4, v0, v3}, Ljavax/microedition/khronos/egl/EGL10;->eglCreatePbufferSurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;[I)Ljavax/microedition/khronos/egl/EGLSurface;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    iput-object v0, p0, Lorg/webrtc/EglBase10Impl;->d:Ljavax/microedition/khronos/egl/EGLSurface;

    .line 34
    .line 35
    if-eq v0, v1, :cond_0

    .line 36
    .line 37
    return-void

    .line 38
    :cond_0
    new-instance p0, Landroid/opengl/GLException;

    .line 39
    .line 40
    invoke-interface {v2}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    .line 41
    .line 42
    .line 43
    move-result v0

    .line 44
    invoke-interface {v2}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    .line 45
    .line 46
    .line 47
    move-result v1

    .line 48
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v1

    .line 52
    new-instance v2, Ljava/lang/StringBuilder;

    .line 53
    .line 54
    const-string v3, "Failed to create pixel buffer surface with size 1x1: 0x"

    .line 55
    .line 56
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    .line 61
    .line 62
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v1

    .line 66
    invoke-direct {p0, v0, v1}, Landroid/opengl/GLException;-><init>(ILjava/lang/String;)V

    .line 67
    .line 68
    .line 69
    throw p0

    .line 70
    :cond_1
    const-string p0, "Already has an EGLSurface"

    .line 71
    .line 72
    invoke-static {p0}, Loy;->h(Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    return-void
.end method

.method public final f()V
    .locals 6

    .line 1
    invoke-virtual {p0}, Lorg/webrtc/EglBase10Impl;->g()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/webrtc/EglBase10Impl;->d:Ljavax/microedition/khronos/egl/EGLSurface;

    .line 5
    .line 6
    sget-object v1, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    .line 7
    .line 8
    if-eq v0, v1, :cond_2

    .line 9
    .line 10
    iget-object p0, p0, Lorg/webrtc/EglBase10Impl;->e:Lorg/webrtc/a;

    .line 11
    .line 12
    const-string v1, "eglMakeCurrent failed: 0x"

    .line 13
    .line 14
    iget-object v2, p0, Lorg/webrtc/a;->a:Ljavax/microedition/khronos/egl/EGL10;

    .line 15
    .line 16
    invoke-interface {v2}, Ljavax/microedition/khronos/egl/EGL10;->eglGetCurrentContext()Ljavax/microedition/khronos/egl/EGLContext;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    iget-object v3, p0, Lorg/webrtc/a;->b:Ljavax/microedition/khronos/egl/EGLContext;

    .line 21
    .line 22
    if-ne v2, v3, :cond_0

    .line 23
    .line 24
    iget-object v2, p0, Lorg/webrtc/a;->f:Ljavax/microedition/khronos/egl/EGLSurface;

    .line 25
    .line 26
    if-ne v2, v0, :cond_0

    .line 27
    .line 28
    return-void

    .line 29
    :cond_0
    sget-object v2, Lorg/webrtc/b;->a:Ljava/lang/Object;

    .line 30
    .line 31
    monitor-enter v2

    .line 32
    :try_start_0
    iget-object v3, p0, Lorg/webrtc/a;->a:Ljavax/microedition/khronos/egl/EGL10;

    .line 33
    .line 34
    iget-object v4, p0, Lorg/webrtc/a;->c:Ljavax/microedition/khronos/egl/EGLDisplay;

    .line 35
    .line 36
    iget-object v5, p0, Lorg/webrtc/a;->b:Ljavax/microedition/khronos/egl/EGLContext;

    .line 37
    .line 38
    invoke-interface {v3, v4, v0, v0, v5}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    .line 39
    .line 40
    .line 41
    move-result v3

    .line 42
    if-eqz v3, :cond_1

    .line 43
    .line 44
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 45
    iput-object v0, p0, Lorg/webrtc/a;->f:Ljavax/microedition/khronos/egl/EGLSurface;

    .line 46
    .line 47
    return-void

    .line 48
    :catchall_0
    move-exception p0

    .line 49
    goto :goto_0

    .line 50
    :cond_1
    :try_start_1
    new-instance v0, Landroid/opengl/GLException;

    .line 51
    .line 52
    iget-object v3, p0, Lorg/webrtc/a;->a:Ljavax/microedition/khronos/egl/EGL10;

    .line 53
    .line 54
    invoke-interface {v3}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    .line 55
    .line 56
    .line 57
    move-result v3

    .line 58
    new-instance v4, Ljava/lang/StringBuilder;

    .line 59
    .line 60
    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 61
    .line 62
    .line 63
    iget-object p0, p0, Lorg/webrtc/a;->a:Ljavax/microedition/khronos/egl/EGL10;

    .line 64
    .line 65
    invoke-interface {p0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    .line 66
    .line 67
    .line 68
    move-result p0

    .line 69
    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object p0

    .line 73
    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    .line 75
    .line 76
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object p0

    .line 80
    invoke-direct {v0, v3, p0}, Landroid/opengl/GLException;-><init>(ILjava/lang/String;)V

    .line 81
    .line 82
    .line 83
    throw v0

    .line 84
    :goto_0
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 85
    throw p0

    .line 86
    :cond_2
    const-string p0, "No EGLSurface - can\'t make current"

    .line 87
    .line 88
    invoke-static {p0}, Loy;->h(Ljava/lang/String;)V

    .line 89
    .line 90
    .line 91
    return-void
.end method

.method public final g()V
    .locals 1

    .line 1
    iget-object p0, p0, Lorg/webrtc/EglBase10Impl;->e:Lorg/webrtc/a;

    .line 2
    .line 3
    sget-object v0, Lorg/webrtc/EglBase10Impl;->f:Lorg/webrtc/a;

    .line 4
    .line 5
    if-eq p0, v0, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    const-string p0, "This object has been released"

    .line 9
    .line 10
    invoke-static {p0}, Loy;->h(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method
