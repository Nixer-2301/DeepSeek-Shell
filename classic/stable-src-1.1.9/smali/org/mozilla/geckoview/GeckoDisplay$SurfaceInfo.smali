.class public Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoDisplay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SurfaceInfo"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;
    }
.end annotation


# instance fields
.field final mHeight:I

.field final mLeft:I

.field final mNewSurfaceProvider:Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

.field final mSurface:Landroid/view/Surface;

.field final mSurfaceControl:Landroid/view/SurfaceControl;

.field final mTop:I

.field final mWidth:I


# direct methods
.method private constructor <init>(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->d(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)Landroid/view/Surface;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mSurface:Landroid/view/Surface;

    .line 9
    .line 10
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->e(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)Landroid/view/SurfaceControl;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mSurfaceControl:Landroid/view/SurfaceControl;

    .line 15
    .line 16
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->c(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mNewSurfaceProvider:Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

    .line 21
    .line 22
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->b(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)I

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    iput v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mLeft:I

    .line 27
    .line 28
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->f(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)I

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    iput v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mTop:I

    .line 33
    .line 34
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->g(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)I

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    iput v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mWidth:I

    .line 39
    .line 40
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->a(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)I

    .line 41
    .line 42
    .line 43
    move-result p1

    .line 44
    iput p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mHeight:I

    .line 45
    .line 46
    return-void
.end method

.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;I)V
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;-><init>(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)V

    return-void
.end method
