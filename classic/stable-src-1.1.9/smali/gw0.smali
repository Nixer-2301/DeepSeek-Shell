.class public final Lgw0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;
.implements Landroid/view/SurfaceHolder$Callback;


# instance fields
.field public c:Lfw0;

.field public j:Landroid/view/Surface;

.field public k:I

.field public l:I

.field public final synthetic m:Lhw0;


# direct methods
.method public constructor <init>(Lhw0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lgw0;->m:Lhw0;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 1

    .line 1
    new-instance v0, Landroid/view/Surface;

    .line 2
    .line 3
    invoke-direct {v0, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    .line 4
    .line 5
    .line 6
    iput-object v0, p0, Lgw0;->j:Landroid/view/Surface;

    .line 7
    .line 8
    iput p2, p0, Lgw0;->k:I

    .line 9
    .line 10
    iput p3, p0, Lgw0;->l:I

    .line 11
    .line 12
    iget-object p0, p0, Lgw0;->c:Lfw0;

    .line 13
    .line 14
    if-eqz p0, :cond_0

    .line 15
    .line 16
    const/4 p1, 0x0

    .line 17
    invoke-interface {p0, v0, p1, p2, p3}, Lfw0;->onSurfaceChanged(Landroid/view/Surface;Landroid/view/SurfaceControl;II)V

    .line 18
    .line 19
    .line 20
    :cond_0
    return-void
.end method

.method public final onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 0

    .line 1
    iget-object p1, p0, Lgw0;->c:Lfw0;

    .line 2
    .line 3
    if-eqz p1, :cond_0

    .line 4
    .line 5
    invoke-interface {p1}, Lfw0;->onSurfaceDestroyed()V

    .line 6
    .line 7
    .line 8
    :cond_0
    const/4 p1, 0x0

    .line 9
    iput-object p1, p0, Lgw0;->j:Landroid/view/Surface;

    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    return p0
.end method

.method public final onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 1

    .line 1
    iput p2, p0, Lgw0;->k:I

    .line 2
    .line 3
    iput p3, p0, Lgw0;->l:I

    .line 4
    .line 5
    iget-object p1, p0, Lgw0;->c:Lfw0;

    .line 6
    .line 7
    if-eqz p1, :cond_0

    .line 8
    .line 9
    iget-object p0, p0, Lgw0;->j:Landroid/view/Surface;

    .line 10
    .line 11
    const/4 v0, 0x0

    .line 12
    invoke-interface {p1, p0, v0, p2, p3}, Lfw0;->onSurfaceChanged(Landroid/view/Surface;Landroid/view/SurfaceControl;II)V

    .line 13
    .line 14
    .line 15
    :cond_0
    return-void
.end method

.method public final onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 3

    .line 1
    new-instance v0, Landroid/view/Surface;

    .line 2
    .line 3
    invoke-direct {v0, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    .line 4
    .line 5
    .line 6
    iput-object v0, p0, Lgw0;->j:Landroid/view/Surface;

    .line 7
    .line 8
    iget-object p1, p0, Lgw0;->c:Lfw0;

    .line 9
    .line 10
    if-eqz p1, :cond_0

    .line 11
    .line 12
    iget v1, p0, Lgw0;->k:I

    .line 13
    .line 14
    iget p0, p0, Lgw0;->l:I

    .line 15
    .line 16
    const/4 v2, 0x0

    .line 17
    invoke-interface {p1, v0, v2, v1, p0}, Lfw0;->onSurfaceChanged(Landroid/view/Surface;Landroid/view/SurfaceControl;II)V

    .line 18
    .line 19
    .line 20
    :cond_0
    return-void
.end method

.method public final surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 0

    .line 1
    iget-object p2, p0, Lgw0;->c:Lfw0;

    .line 2
    .line 3
    if-eqz p2, :cond_0

    .line 4
    .line 5
    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    iget-object p0, p0, Lgw0;->m:Lhw0;

    .line 10
    .line 11
    invoke-virtual {p0}, Lhw0;->a()Landroid/view/SurfaceControl;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    invoke-interface {p2, p1, p0, p3, p4}, Lfw0;->onSurfaceChanged(Landroid/view/Surface;Landroid/view/SurfaceControl;II)V

    .line 16
    .line 17
    .line 18
    :cond_0
    return-void
.end method

.method public final surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lgw0;->c:Lfw0;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    invoke-interface {p0}, Lfw0;->onSurfaceDestroyed()V

    .line 6
    .line 7
    .line 8
    :cond_0
    return-void
.end method
