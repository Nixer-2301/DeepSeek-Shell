.class public Lorg/mozilla/geckoview/GeckoDisplay;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;,
        Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;,
        Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;
    }
.end annotation


# instance fields
.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    return-void
.end method

.method private static getKeyboardHeight(Ly51;)I
    .locals 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x1e

    .line 4
    .line 5
    if-lt v0, v1, :cond_2

    .line 6
    .line 7
    invoke-virtual {p0}, Ly51;->g()Landroid/view/WindowInsets;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    const/4 v0, 0x0

    .line 12
    if-nez p0, :cond_0

    .line 13
    .line 14
    return v0

    .line 15
    :cond_0
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    invoke-virtual {p0, v1}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    invoke-static {v1}, Lsm;->f(Landroid/graphics/Insets;)I

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    if-nez v1, :cond_1

    .line 28
    .line 29
    return v0

    .line 30
    :cond_1
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    invoke-virtual {p0, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    invoke-static {p0}, Lsm;->f(Landroid/graphics/Insets;)I

    .line 39
    .line 40
    .line 41
    move-result p0

    .line 42
    sub-int/2addr v1, p0

    .line 43
    return v1

    .line 44
    :cond_2
    const/16 v1, 0x1d

    .line 45
    .line 46
    if-lt v0, v1, :cond_3

    .line 47
    .line 48
    const/16 v0, 0x8

    .line 49
    .line 50
    iget-object p0, p0, Ly51;->a:Lv51;

    .line 51
    .line 52
    invoke-virtual {p0, v0}, Lv51;->h(I)Ll50;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    iget p0, p0, Ll50;->d:I

    .line 57
    .line 58
    return p0

    .line 59
    :cond_3
    iget-object p0, p0, Ly51;->a:Lv51;

    .line 60
    .line 61
    invoke-virtual {p0}, Lv51;->m()Ll50;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    iget p0, p0, Ll50;->d:I

    .line 66
    .line 67
    return p0
.end method


# virtual methods
.method public capturePixels()Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoDisplay;->screenshot()Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->capture()Lorg/mozilla/geckoview/GeckoResult;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method

.method public safeAreaInsetsChanged(IIII)V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getDisplay()Lorg/mozilla/geckoview/GeckoDisplay;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    if-ne v0, p0, :cond_0

    .line 11
    .line 12
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 13
    .line 14
    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession;->onSafeAreaInsetsChanged(IIII)V

    .line 15
    .line 16
    .line 17
    :cond_0
    return-void
.end method

.method public screenOriginChanged(II)V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getDisplay()Lorg/mozilla/geckoview/GeckoDisplay;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    if-ne v0, p0, :cond_0

    .line 11
    .line 12
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 13
    .line 14
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession;->onScreenOriginChanged(II)V

    .line 15
    .line 16
    .line 17
    :cond_0
    return-void
.end method

.method public screenshot()Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;

    .line 2
    .line 3
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 4
    .line 5
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method

.method public setDynamicToolbarMaxHeight(I)V
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    if-eqz p0, :cond_0

    .line 7
    .line 8
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->setDynamicToolbarMaxHeight(I)V

    .line 9
    .line 10
    .line 11
    :cond_0
    return-void
.end method

.method public setVerticalClipping(I)V
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    if-eqz p0, :cond_0

    .line 7
    .line 8
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->setFixedBottomOffset(I)V

    .line 9
    .line 10
    .line 11
    :cond_0
    return-void
.end method

.method public shouldPinOnScreen()Z
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getDisplay()Lorg/mozilla/geckoview/GeckoDisplay;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    if-ne v0, p0, :cond_0

    .line 11
    .line 12
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 13
    .line 14
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->shouldPinOnScreen()Z

    .line 15
    .line 16
    .line 17
    move-result p0

    .line 18
    if-eqz p0, :cond_0

    .line 19
    .line 20
    const/4 p0, 0x1

    .line 21
    return p0

    .line 22
    :cond_0
    const/4 p0, 0x0

    .line 23
    return p0
.end method

.method public surfaceChanged(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;)V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getDisplay()Lorg/mozilla/geckoview/GeckoDisplay;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    if-ne v0, p0, :cond_0

    .line 11
    .line 12
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 13
    .line 14
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->onSurfaceChanged(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;)V

    .line 15
    .line 16
    .line 17
    :cond_0
    return-void
.end method

.method public surfaceDestroyed()V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getDisplay()Lorg/mozilla/geckoview/GeckoDisplay;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    if-ne v0, p0, :cond_0

    .line 11
    .line 12
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 13
    .line 14
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->onSurfaceDestroyed()V

    .line 15
    .line 16
    .line 17
    :cond_0
    return-void
.end method

.method public windowInsetsChanged(Ly51;)V
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoDisplay;->getKeyboardHeight(Ly51;)I

    .line 5
    .line 6
    .line 7
    move-result p1

    .line 8
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 9
    .line 10
    if-eqz p0, :cond_0

    .line 11
    .line 12
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->onKeyboardHeight(I)V

    .line 13
    .line 14
    .line 15
    :cond_0
    return-void
.end method
