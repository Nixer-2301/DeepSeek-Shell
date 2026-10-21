.class public Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/PanZoomController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "InputResultDetail"
.end annotation

.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# instance fields
.field private final mHandledResult:I

.field private final mOverscrollDirections:I

.field private final mScrollableDirections:I


# direct methods
.method public constructor <init>(III)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput p1, p0, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;->mHandledResult:I

    .line 5
    .line 6
    iput p2, p0, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;->mScrollableDirections:I

    .line 7
    .line 8
    iput p3, p0, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;->mOverscrollDirections:I

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public handledResult()I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;->mHandledResult:I

    .line 2
    .line 3
    return p0
.end method

.method public overscrollDirections()I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;->mOverscrollDirections:I

    .line 2
    .line 3
    return p0
.end method

.method public scrollableDirections()I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;->mScrollableDirections:I

    .line 2
    .line 3
    return p0
.end method
