.class Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SessionMagnifierP"
.end annotation


# instance fields
.field private final mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

.field private mMagnifier:Landroid/widget/Magnifier;

.field private mView:Landroid/view/View;

.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method private constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$Compositor;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 7
    .line 8
    return-void
.end method

.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$Compositor;I)V
    .locals 0

    .line 9
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;-><init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$Compositor;)V

    return-void
.end method


# virtual methods
.method public dismiss()V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mMagnifier:Landroid/widget/Magnifier;

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    invoke-virtual {v0}, Landroid/widget/Magnifier;->dismiss()V

    .line 10
    .line 11
    .line 12
    const/4 v0, 0x0

    .line 13
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mMagnifier:Landroid/widget/Magnifier;

    .line 14
    .line 15
    return-void
.end method

.method public getView()Landroid/view/View;
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mView:Landroid/view/View;

    .line 5
    .line 6
    return-object p0
.end method

.method public setView(Landroid/view/View;)V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mMagnifier:Landroid/widget/Magnifier;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    invoke-virtual {v0}, Landroid/widget/Magnifier;->dismiss()V

    .line 9
    .line 10
    .line 11
    const/4 v0, 0x0

    .line 12
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mMagnifier:Landroid/widget/Magnifier;

    .line 13
    .line 14
    :cond_0
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mView:Landroid/view/View;

    .line 15
    .line 16
    return-void
.end method

.method public show(Landroid/graphics/PointF;)V
    .locals 2

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mView:Landroid/view/View;

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    goto :goto_0

    .line 9
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mMagnifier:Landroid/widget/Magnifier;

    .line 10
    .line 11
    if-nez v0, :cond_1

    .line 12
    .line 13
    new-instance v0, Landroid/widget/Magnifier;

    .line 14
    .line 15
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mView:Landroid/view/View;

    .line 16
    .line 17
    new-instance v1, Landroid/widget/Magnifier;

    .line 18
    .line 19
    invoke-direct {v1, v0}, Landroid/widget/Magnifier;-><init>(Landroid/view/View;)V

    .line 20
    .line 21
    .line 22
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mMagnifier:Landroid/widget/Magnifier;

    .line 23
    .line 24
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mView:Landroid/view/View;

    .line 25
    .line 26
    instance-of v1, v0, Lorg/mozilla/gecko/MagnifiableSurfaceView;

    .line 27
    .line 28
    if-eqz v1, :cond_2

    .line 29
    .line 30
    check-cast v0, Lorg/mozilla/gecko/MagnifiableSurfaceView;

    .line 31
    .line 32
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 33
    .line 34
    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->getMagnifiableSurface()Landroid/view/Surface;

    .line 35
    .line 36
    .line 37
    move-result-object v1

    .line 38
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/MagnifiableSurfaceView;->setMagnifierSurface(Landroid/view/Surface;)V

    .line 39
    .line 40
    .line 41
    :cond_2
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mMagnifier:Landroid/widget/Magnifier;

    .line 42
    .line 43
    iget v1, p1, Landroid/graphics/PointF;->x:F

    .line 44
    .line 45
    iget p1, p1, Landroid/graphics/PointF;->y:F

    .line 46
    .line 47
    invoke-virtual {v0, v1, p1}, Landroid/widget/Magnifier;->show(FF)V

    .line 48
    .line 49
    .line 50
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mView:Landroid/view/View;

    .line 51
    .line 52
    instance-of p1, p0, Lorg/mozilla/gecko/MagnifiableSurfaceView;

    .line 53
    .line 54
    if-eqz p1, :cond_3

    .line 55
    .line 56
    check-cast p0, Lorg/mozilla/gecko/MagnifiableSurfaceView;

    .line 57
    .line 58
    const/4 p1, 0x0

    .line 59
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/MagnifiableSurfaceView;->setMagnifierSurface(Landroid/view/Surface;)V

    .line 60
    .line 61
    .line 62
    :cond_3
    :goto_0
    return-void
.end method
