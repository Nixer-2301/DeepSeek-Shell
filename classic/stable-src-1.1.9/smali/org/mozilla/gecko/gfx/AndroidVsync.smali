.class final Lorg/mozilla/gecko/gfx/AndroidVsync;
.super Lorg/mozilla/gecko/mozglue/JNIObject;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "AndroidVsync"


# instance fields
.field mChoreographer:Landroid/view/Choreographer;

.field private volatile mObservingVsync:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroid/os/Handler;

    .line 5
    .line 6
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 11
    .line 12
    .line 13
    new-instance v1, Lorg/mozilla/gecko/gfx/a;

    .line 14
    .line 15
    invoke-direct {v1, p0}, Lorg/mozilla/gecko/gfx/a;-><init>(Lorg/mozilla/gecko/gfx/AndroidVsync;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 19
    .line 20
    .line 21
    return-void
.end method

.method public static bridge synthetic i(Lorg/mozilla/gecko/gfx/AndroidVsync;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/gecko/gfx/AndroidVsync;->mObservingVsync:Z

    .line 2
    .line 3
    return p0
.end method

.method private native nativeNotifyVsync(J)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method


# virtual methods
.method public native disposeNative()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public doFrame(J)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/gecko/gfx/AndroidVsync;->mObservingVsync:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/AndroidVsync;->mChoreographer:Landroid/view/Choreographer;

    .line 6
    .line 7
    invoke-virtual {v0, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 8
    .line 9
    .line 10
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/gfx/AndroidVsync;->nativeNotifyVsync(J)V

    .line 11
    .line 12
    .line 13
    :cond_0
    return-void
.end method

.method public declared-synchronized observeVsync(Z)Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/gfx/AndroidVsync;->mObservingVsync:Z

    .line 3
    .line 4
    if-eq v0, p1, :cond_1

    .line 5
    .line 6
    iput-boolean p1, p0, Lorg/mozilla/gecko/gfx/AndroidVsync;->mObservingVsync:Z

    .line 7
    .line 8
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/AndroidVsync;->mChoreographer:Landroid/view/Choreographer;

    .line 9
    .line 10
    if-eqz v0, :cond_1

    .line 11
    .line 12
    if-eqz p1, :cond_0

    .line 13
    .line 14
    invoke-virtual {v0, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 15
    .line 16
    .line 17
    goto :goto_0

    .line 18
    :catchall_0
    move-exception p1

    .line 19
    goto :goto_1

    .line 20
    :cond_0
    invoke-virtual {v0, p0}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 21
    .line 22
    .line 23
    :cond_1
    :goto_0
    iget-boolean p1, p0, Lorg/mozilla/gecko/gfx/AndroidVsync;->mObservingVsync:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 24
    .line 25
    monitor-exit p0

    .line 26
    return p1

    .line 27
    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 28
    throw p1
.end method
