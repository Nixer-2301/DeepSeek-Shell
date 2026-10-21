.class public final Lhw0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public a:Lgw0;

.field public b:Landroid/view/View;

.field public c:Lorg/mozilla/gecko/MagnifiableSurfaceView;

.field public d:Landroid/view/TextureView;


# virtual methods
.method public final a()Landroid/view/SurfaceControl;
    .locals 2

    .line 1
    iget-object p0, p0, Lhw0;->c:Lorg/mozilla/gecko/MagnifiableSurfaceView;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 6
    .line 7
    const/16 v1, 0x1d

    .line 8
    .line 9
    if-lt v0, v1, :cond_0

    .line 10
    .line 11
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getSurfaceControl()Landroid/view/SurfaceControl;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0

    .line 16
    :cond_0
    const/4 p0, 0x0

    .line 17
    return-object p0
.end method
