.class public final Lh90;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/view/SurfaceHolder;


# instance fields
.field public final a:Landroid/view/SurfaceHolder;

.field public final b:Landroid/view/Surface;


# direct methods
.method public constructor <init>(Landroid/view/SurfaceHolder;Landroid/view/Surface;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lh90;->a:Landroid/view/SurfaceHolder;

    .line 5
    .line 6
    iput-object p2, p0, Lh90;->b:Landroid/view/Surface;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final addCallback(Landroid/view/SurfaceHolder$Callback;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lh90;->a:Landroid/view/SurfaceHolder;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final getSurface()Landroid/view/Surface;
    .locals 0

    .line 1
    iget-object p0, p0, Lh90;->b:Landroid/view/Surface;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getSurfaceFrame()Landroid/graphics/Rect;
    .locals 0

    .line 1
    iget-object p0, p0, Lh90;->a:Landroid/view/SurfaceHolder;

    .line 2
    .line 3
    invoke-interface {p0}, Landroid/view/SurfaceHolder;->getSurfaceFrame()Landroid/graphics/Rect;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final isCreating()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lh90;->a:Landroid/view/SurfaceHolder;

    .line 2
    .line 3
    invoke-interface {p0}, Landroid/view/SurfaceHolder;->isCreating()Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final lockCanvas()Landroid/graphics/Canvas;
    .locals 0

    .line 1
    iget-object p0, p0, Lh90;->a:Landroid/view/SurfaceHolder;

    .line 2
    .line 3
    invoke-interface {p0}, Landroid/view/SurfaceHolder;->lockCanvas()Landroid/graphics/Canvas;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final lockCanvas(Landroid/graphics/Rect;)Landroid/graphics/Canvas;
    .locals 0

    .line 8
    iget-object p0, p0, Lh90;->a:Landroid/view/SurfaceHolder;

    invoke-interface {p0, p1}, Landroid/view/SurfaceHolder;->lockCanvas(Landroid/graphics/Rect;)Landroid/graphics/Canvas;

    move-result-object p0

    return-object p0
.end method

.method public final removeCallback(Landroid/view/SurfaceHolder$Callback;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lh90;->a:Landroid/view/SurfaceHolder;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Landroid/view/SurfaceHolder;->removeCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final setFixedSize(II)V
    .locals 0

    .line 1
    iget-object p0, p0, Lh90;->a:Landroid/view/SurfaceHolder;

    .line 2
    .line 3
    invoke-interface {p0, p1, p2}, Landroid/view/SurfaceHolder;->setFixedSize(II)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final setFormat(I)V
    .locals 0

    .line 1
    iget-object p0, p0, Lh90;->a:Landroid/view/SurfaceHolder;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Landroid/view/SurfaceHolder;->setFormat(I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final setKeepScreenOn(Z)V
    .locals 0

    .line 1
    iget-object p0, p0, Lh90;->a:Landroid/view/SurfaceHolder;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Landroid/view/SurfaceHolder;->setKeepScreenOn(Z)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final setSizeFromLayout()V
    .locals 0

    .line 1
    iget-object p0, p0, Lh90;->a:Landroid/view/SurfaceHolder;

    .line 2
    .line 3
    invoke-interface {p0}, Landroid/view/SurfaceHolder;->setSizeFromLayout()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final setType(I)V
    .locals 0

    .line 1
    iget-object p0, p0, Lh90;->a:Landroid/view/SurfaceHolder;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Landroid/view/SurfaceHolder;->setType(I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final unlockCanvasAndPost(Landroid/graphics/Canvas;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lh90;->a:Landroid/view/SurfaceHolder;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
