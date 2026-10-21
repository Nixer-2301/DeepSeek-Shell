.class public Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private mHeight:I

.field private mLeft:I

.field private mNewSurfaceProvider:Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

.field private mSurface:Landroid/view/Surface;

.field private mSurfaceControl:Landroid/view/SurfaceControl;

.field private mTop:I

.field private mWidth:I


# direct methods
.method public constructor <init>(Landroid/view/Surface;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mSurface:Landroid/view/Surface;

    .line 5
    .line 6
    return-void
.end method

.method public static bridge synthetic a(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mHeight:I

    .line 2
    .line 3
    return p0
.end method

.method public static bridge synthetic b(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mLeft:I

    .line 2
    .line 3
    return p0
.end method

.method public static bridge synthetic c(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mNewSurfaceProvider:Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic d(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)Landroid/view/Surface;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mSurface:Landroid/view/Surface;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic e(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)Landroid/view/SurfaceControl;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mSurfaceControl:Landroid/view/SurfaceControl;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic f(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mTop:I

    .line 2
    .line 3
    return p0
.end method

.method public static bridge synthetic g(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;)I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mWidth:I

    .line 2
    .line 3
    return p0
.end method


# virtual methods
.method public build()Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;
    .locals 2

    .line 1
    iget v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mLeft:I

    .line 2
    .line 3
    if-ltz v0, :cond_0

    .line 4
    .line 5
    iget v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mTop:I

    .line 6
    .line 7
    if-ltz v0, :cond_0

    .line 8
    .line 9
    new-instance v0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;-><init>(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;I)V

    .line 13
    .line 14
    .line 15
    return-object v0

    .line 16
    :cond_0
    const-string p0, "Left and Top offsets can not be negative."

    .line 17
    .line 18
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    const/4 p0, 0x0

    .line 22
    return-object p0
.end method

.method public newSurfaceProvider(Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;)Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mNewSurfaceProvider:Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

    .line 2
    .line 3
    return-object p0
.end method

.method public offset(II)Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;
    .locals 0

    .line 1
    iput p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mLeft:I

    .line 2
    .line 3
    iput p2, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mTop:I

    .line 4
    .line 5
    return-object p0
.end method

.method public size(II)Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;
    .locals 0

    .line 1
    iput p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mWidth:I

    .line 2
    .line 3
    iput p2, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mHeight:I

    .line 4
    .line 5
    return-object p0
.end method

.method public surfaceControl(Landroid/view/SurfaceControl;)Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo$Builder;->mSurfaceControl:Landroid/view/SurfaceControl;

    .line 2
    .line 3
    return-object p0
.end method
