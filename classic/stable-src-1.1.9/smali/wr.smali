.class public final Lwr;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/webrtc/b;


# static fields
.field public static final f:Lbo;


# instance fields
.field public d:Landroid/opengl/EGLSurface;

.field public e:Lbo;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lbo;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Lbo;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Lwr;->f:Lbo;

    .line 8
    .line 9
    return-void
.end method

.method public constructor <init>(Landroid/opengl/EGLContext;[I)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    .line 5
    .line 6
    iput-object v0, p0, Lwr;->d:Landroid/opengl/EGLSurface;

    .line 7
    .line 8
    new-instance v0, Lbo;

    .line 9
    .line 10
    invoke-direct {v0, p1, p2}, Lbo;-><init>(Landroid/opengl/EGLContext;[I)V

    .line 11
    .line 12
    .line 13
    iput-object v0, p0, Lwr;->e:Lbo;

    .line 14
    .line 15
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    .line 1
    invoke-virtual {p0}, Lwr;->g()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lwr;->d:Landroid/opengl/EGLSurface;

    .line 5
    .line 6
    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    .line 7
    .line 8
    if-eq v0, v1, :cond_0

    .line 9
    .line 10
    iget-object v1, p0, Lwr;->e:Lbo;

    .line 11
    .line 12
    iget-object v1, v1, Lbo;->k:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast v1, Landroid/opengl/EGLDisplay;

    .line 15
    .line 16
    invoke-static {v1, v0}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    .line 17
    .line 18
    .line 19
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    .line 20
    .line 21
    iput-object v0, p0, Lwr;->d:Landroid/opengl/EGLSurface;

    .line 22
    .line 23
    :cond_0
    iget-object v0, p0, Lwr;->e:Lbo;

    .line 24
    .line 25
    iget-object v0, v0, Lbo;->m:Ljava/lang/Object;

    .line 26
    .line 27
    check-cast v0, Lm5;

    .line 28
    .line 29
    invoke-virtual {v0}, Lm5;->v()V

    .line 30
    .line 31
    .line 32
    sget-object v0, Lwr;->f:Lbo;

    .line 33
    .line 34
    iput-object v0, p0, Lwr;->e:Lbo;

    .line 35
    .line 36
    return-void
.end method

.method public final c()Lsr;
    .locals 1

    .line 1
    new-instance v0, Lvr;

    .line 2
    .line 3
    iget-object p0, p0, Lwr;->e:Lbo;

    .line 4
    .line 5
    iget-object p0, p0, Lbo;->j:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Landroid/opengl/EGLContext;

    .line 8
    .line 9
    invoke-direct {v0, p0}, Lvr;-><init>(Landroid/opengl/EGLContext;)V

    .line 10
    .line 11
    .line 12
    return-object v0
.end method

.method public final e()V
    .locals 4

    .line 1
    invoke-virtual {p0}, Lwr;->g()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lwr;->d:Landroid/opengl/EGLSurface;

    .line 5
    .line 6
    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    .line 7
    .line 8
    if-ne v0, v1, :cond_1

    .line 9
    .line 10
    const/16 v0, 0x3056

    .line 11
    .line 12
    const/16 v1, 0x3038

    .line 13
    .line 14
    const/16 v2, 0x3057

    .line 15
    .line 16
    const/4 v3, 0x1

    .line 17
    filled-new-array {v2, v3, v0, v3, v1}, [I

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    iget-object v1, p0, Lwr;->e:Lbo;

    .line 22
    .line 23
    iget-object v2, v1, Lbo;->k:Ljava/lang/Object;

    .line 24
    .line 25
    check-cast v2, Landroid/opengl/EGLDisplay;

    .line 26
    .line 27
    iget-object v1, v1, Lbo;->l:Ljava/lang/Object;

    .line 28
    .line 29
    check-cast v1, Landroid/opengl/EGLConfig;

    .line 30
    .line 31
    const/4 v3, 0x0

    .line 32
    invoke-static {v2, v1, v0, v3}, Landroid/opengl/EGL14;->eglCreatePbufferSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;[II)Landroid/opengl/EGLSurface;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    iput-object v0, p0, Lwr;->d:Landroid/opengl/EGLSurface;

    .line 37
    .line 38
    sget-object p0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    .line 39
    .line 40
    if-eq v0, p0, :cond_0

    .line 41
    .line 42
    return-void

    .line 43
    :cond_0
    new-instance p0, Landroid/opengl/GLException;

    .line 44
    .line 45
    invoke-static {}, Landroid/opengl/EGL14;->eglGetError()I

    .line 46
    .line 47
    .line 48
    move-result v0

    .line 49
    invoke-static {}, Landroid/opengl/EGL14;->eglGetError()I

    .line 50
    .line 51
    .line 52
    move-result v1

    .line 53
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v1

    .line 57
    new-instance v2, Ljava/lang/StringBuilder;

    .line 58
    .line 59
    const-string v3, "Failed to create pixel buffer surface with size 1x1: 0x"

    .line 60
    .line 61
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    .line 66
    .line 67
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object v1

    .line 71
    invoke-direct {p0, v0, v1}, Landroid/opengl/GLException;-><init>(ILjava/lang/String;)V

    .line 72
    .line 73
    .line 74
    throw p0

    .line 75
    :cond_1
    const-string p0, "Already has an EGLSurface"

    .line 76
    .line 77
    invoke-static {p0}, Loy;->h(Ljava/lang/String;)V

    .line 78
    .line 79
    .line 80
    return-void
.end method

.method public final f()V
    .locals 5

    .line 1
    invoke-virtual {p0}, Lwr;->g()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lwr;->d:Landroid/opengl/EGLSurface;

    .line 5
    .line 6
    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    .line 7
    .line 8
    if-eq v0, v1, :cond_2

    .line 9
    .line 10
    iget-object p0, p0, Lwr;->e:Lbo;

    .line 11
    .line 12
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 13
    .line 14
    .line 15
    const-string v1, "eglMakeCurrent failed: 0x"

    .line 16
    .line 17
    invoke-static {}, Landroid/opengl/EGL14;->eglGetCurrentContext()Landroid/opengl/EGLContext;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    iget-object v3, p0, Lbo;->j:Ljava/lang/Object;

    .line 22
    .line 23
    check-cast v3, Landroid/opengl/EGLContext;

    .line 24
    .line 25
    if-ne v2, v3, :cond_0

    .line 26
    .line 27
    iget-object v2, p0, Lbo;->n:Ljava/lang/Object;

    .line 28
    .line 29
    check-cast v2, Landroid/opengl/EGLSurface;

    .line 30
    .line 31
    if-ne v2, v0, :cond_0

    .line 32
    .line 33
    return-void

    .line 34
    :cond_0
    sget-object v2, Lorg/webrtc/b;->a:Ljava/lang/Object;

    .line 35
    .line 36
    monitor-enter v2

    .line 37
    :try_start_0
    iget-object v3, p0, Lbo;->k:Ljava/lang/Object;

    .line 38
    .line 39
    check-cast v3, Landroid/opengl/EGLDisplay;

    .line 40
    .line 41
    iget-object v4, p0, Lbo;->j:Ljava/lang/Object;

    .line 42
    .line 43
    check-cast v4, Landroid/opengl/EGLContext;

    .line 44
    .line 45
    invoke-static {v3, v0, v0, v4}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    .line 46
    .line 47
    .line 48
    move-result v3

    .line 49
    if-eqz v3, :cond_1

    .line 50
    .line 51
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 52
    iput-object v0, p0, Lbo;->n:Ljava/lang/Object;

    .line 53
    .line 54
    return-void

    .line 55
    :catchall_0
    move-exception p0

    .line 56
    goto :goto_0

    .line 57
    :cond_1
    :try_start_1
    new-instance p0, Landroid/opengl/GLException;

    .line 58
    .line 59
    invoke-static {}, Landroid/opengl/EGL14;->eglGetError()I

    .line 60
    .line 61
    .line 62
    move-result v0

    .line 63
    new-instance v3, Ljava/lang/StringBuilder;

    .line 64
    .line 65
    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    invoke-static {}, Landroid/opengl/EGL14;->eglGetError()I

    .line 69
    .line 70
    .line 71
    move-result v1

    .line 72
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v1

    .line 76
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    .line 78
    .line 79
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object v1

    .line 83
    invoke-direct {p0, v0, v1}, Landroid/opengl/GLException;-><init>(ILjava/lang/String;)V

    .line 84
    .line 85
    .line 86
    throw p0

    .line 87
    :goto_0
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 88
    throw p0

    .line 89
    :cond_2
    const-string p0, "No EGLSurface - can\'t make current"

    .line 90
    .line 91
    invoke-static {p0}, Loy;->h(Ljava/lang/String;)V

    .line 92
    .line 93
    .line 94
    return-void
.end method

.method public final g()V
    .locals 1

    .line 1
    iget-object p0, p0, Lwr;->e:Lbo;

    .line 2
    .line 3
    sget-object v0, Lwr;->f:Lbo;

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
