.class Lorg/mozilla/geckoview/GeckoSession$Compositor;
.super Lorg/mozilla/gecko/mozglue/JNIObject;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Compositor"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Compositor;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method private notifyCompositorScrollUpdate(FFFI)V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Compositor;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession;->onCompositorScrollUpdate(FFFI)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method private onCompositorAttached()V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Compositor;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->onCompositorAttached()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method private onCompositorDetached()V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Compositor;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->onCompositorDetached()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method private recvToolbarAnimatorMessage(I)V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Compositor;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->handleCompositorMessage(I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method private requestNewSurface()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Compositor;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession;->p(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    invoke-interface {p0}, Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;->requestNewSurface()V

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    const-string p0, "GeckoSession"

    .line 14
    .line 15
    const-string v0, "Cannot request new Surface: No NewSurfaceProvider set."

    .line 16
    .line 17
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 18
    .line 19
    .line 20
    return-void
.end method

.method private startDragAndDrop(Landroid/graphics/Bitmap;)V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Compositor;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->startDragAndDrop(Landroid/graphics/Bitmap;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method private updateDragImage(Landroid/graphics/Bitmap;)V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Compositor;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->updateDragImage(Landroid/graphics/Bitmap;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method private updateOverscrollOffset(FF)V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Compositor;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession;->updateOverscrollOffset(FF)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method private updateOverscrollVelocity(FF)V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Compositor;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession;->updateOverscrollVelocity(FF)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public native attachNPZC(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public native disposeNative()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public native enableLayerUpdateNotifications(Z)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public finalize()V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->disposeNative()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public native getMagnifiableSurface()Landroid/view/Surface;
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public isReady()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Compositor;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->isCompositorReady()Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public native notifyMemoryPressure()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public native onBoundsChanged(IIII)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public native onKeyboardHeightChanged(I)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public native onPipModeChanged(Z)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public native onSafeAreaInsetsChanged(IIII)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public native requestScreenPixels(Lorg/mozilla/geckoview/GeckoResult;Landroid/graphics/Bitmap;IIIIII)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Landroid/graphics/Bitmap;",
            ">;",
            "Landroid/graphics/Bitmap;",
            "IIIIII)V"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public native sendToolbarAnimatorMessage(I)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public native setDefaultClearColor(I)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public native setDynamicToolbarMaxHeight(I)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public native setFixedBottomOffset(I)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public native setMaxToolbarHeight(I)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public setPointerIcon(ILandroid/graphics/Bitmap;FF)V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Compositor;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession;->setPointerIcon(ILandroid/graphics/Bitmap;FF)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public native syncPauseCompositor()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public native syncResumeResizeCompositor(IIIILjava/lang/Object;Ljava/lang/Object;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method
