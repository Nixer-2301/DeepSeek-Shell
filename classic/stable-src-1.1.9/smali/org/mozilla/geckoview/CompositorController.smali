.class public final Lorg/mozilla/geckoview/CompositorController;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field private final mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

.field private mDefaultClearColor:I

.field private mDrawCallbacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private mFirstPaintCallback:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, -0x1

    .line 5
    iput v0, p0, Lorg/mozilla/geckoview/CompositorController;->mDefaultClearColor:I

    .line 6
    .line 7
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 8
    .line 9
    iput-object p1, p0, Lorg/mozilla/geckoview/CompositorController;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public addDrawCallback(Ljava/lang/Runnable;)V
    .locals 2

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/CompositorController;->mDrawCallbacks:Ljava/util/List;

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    new-instance v0, Ljava/util/ArrayList;

    .line 9
    .line 10
    const/4 v1, 0x2

    .line 11
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 12
    .line 13
    .line 14
    iput-object v0, p0, Lorg/mozilla/geckoview/CompositorController;->mDrawCallbacks:Ljava/util/List;

    .line 15
    .line 16
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/CompositorController;->mDrawCallbacks:Ljava/util/List;

    .line 17
    .line 18
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    move-result p1

    .line 22
    if-eqz p1, :cond_1

    .line 23
    .line 24
    iget-object p1, p0, Lorg/mozilla/geckoview/CompositorController;->mDrawCallbacks:Ljava/util/List;

    .line 25
    .line 26
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 27
    .line 28
    .line 29
    move-result p1

    .line 30
    const/4 v0, 0x1

    .line 31
    if-ne p1, v0, :cond_1

    .line 32
    .line 33
    iget-object p1, p0, Lorg/mozilla/geckoview/CompositorController;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 34
    .line 35
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->isReady()Z

    .line 36
    .line 37
    .line 38
    move-result p1

    .line 39
    if-eqz p1, :cond_1

    .line 40
    .line 41
    iget-object p0, p0, Lorg/mozilla/geckoview/CompositorController;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 42
    .line 43
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->enableLayerUpdateNotifications(Z)V

    .line 44
    .line 45
    .line 46
    :cond_1
    return-void
.end method

.method public getClearColor()I
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget p0, p0, Lorg/mozilla/geckoview/CompositorController;->mDefaultClearColor:I

    .line 5
    .line 6
    return p0
.end method

.method public getFirstPaintCallback()Ljava/lang/Runnable;
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/CompositorController;->mFirstPaintCallback:Ljava/lang/Runnable;

    .line 5
    .line 6
    return-object p0
.end method

.method public notifyDrawCallbacks()V
    .locals 1

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/CompositorController;->mDrawCallbacks:Ljava/util/List;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    check-cast v0, Ljava/lang/Runnable;

    .line 20
    .line 21
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 22
    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_0
    return-void
.end method

.method public onCompositorDetached()V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/CompositorController;->mDrawCallbacks:Ljava/util/List;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    invoke-interface {p0}, Ljava/util/List;->clear()V

    .line 6
    .line 7
    .line 8
    :cond_0
    return-void
.end method

.method public onCompositorReady()V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/CompositorController;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 2
    .line 3
    iget v1, p0, Lorg/mozilla/geckoview/CompositorController;->mDefaultClearColor:I

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->setDefaultClearColor(I)V

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Lorg/mozilla/geckoview/CompositorController;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 9
    .line 10
    iget-object p0, p0, Lorg/mozilla/geckoview/CompositorController;->mDrawCallbacks:Ljava/util/List;

    .line 11
    .line 12
    if-eqz p0, :cond_0

    .line 13
    .line 14
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    .line 15
    .line 16
    .line 17
    move-result p0

    .line 18
    if-nez p0, :cond_0

    .line 19
    .line 20
    const/4 p0, 0x1

    .line 21
    goto :goto_0

    .line 22
    :cond_0
    const/4 p0, 0x0

    .line 23
    :goto_0
    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->enableLayerUpdateNotifications(Z)V

    .line 24
    .line 25
    .line 26
    return-void
.end method

.method public onFirstPaint()V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/CompositorController;->mFirstPaintCallback:Ljava/lang/Runnable;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 6
    .line 7
    .line 8
    :cond_0
    return-void
.end method

.method public onPipModeChanged(Z)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/CompositorController;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->onPipModeChanged(Z)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public removeDrawCallback(Ljava/lang/Runnable;)V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/CompositorController;->mDrawCallbacks:Ljava/util/List;

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    goto :goto_0

    .line 9
    :cond_0
    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    if-eqz p1, :cond_1

    .line 14
    .line 15
    iget-object p1, p0, Lorg/mozilla/geckoview/CompositorController;->mDrawCallbacks:Ljava/util/List;

    .line 16
    .line 17
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 18
    .line 19
    .line 20
    move-result p1

    .line 21
    if-eqz p1, :cond_1

    .line 22
    .line 23
    iget-object p1, p0, Lorg/mozilla/geckoview/CompositorController;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 24
    .line 25
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->isReady()Z

    .line 26
    .line 27
    .line 28
    move-result p1

    .line 29
    if-eqz p1, :cond_1

    .line 30
    .line 31
    iget-object p0, p0, Lorg/mozilla/geckoview/CompositorController;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 32
    .line 33
    const/4 p1, 0x0

    .line 34
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->enableLayerUpdateNotifications(Z)V

    .line 35
    .line 36
    .line 37
    :cond_1
    :goto_0
    return-void
.end method

.method public setClearColor(I)V
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iput p1, p0, Lorg/mozilla/geckoview/CompositorController;->mDefaultClearColor:I

    .line 5
    .line 6
    iget-object p1, p0, Lorg/mozilla/geckoview/CompositorController;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 7
    .line 8
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->isReady()Z

    .line 9
    .line 10
    .line 11
    move-result p1

    .line 12
    if-eqz p1, :cond_0

    .line 13
    .line 14
    iget-object p1, p0, Lorg/mozilla/geckoview/CompositorController;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 15
    .line 16
    iget p0, p0, Lorg/mozilla/geckoview/CompositorController;->mDefaultClearColor:I

    .line 17
    .line 18
    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->setDefaultClearColor(I)V

    .line 19
    .line 20
    .line 21
    :cond_0
    return-void
.end method

.method public setFirstPaintCallback(Ljava/lang/Runnable;)V
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/CompositorController;->mFirstPaintCallback:Ljava/lang/Runnable;

    .line 5
    .line 6
    return-void
.end method
