.class Lorg/mozilla/geckoview/PanZoomController$PointerInfo;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/PanZoomController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PointerInfo"
.end annotation


# static fields
.field public static final RESERVED_MOUSE_POINTER_ID:I = 0x186a0


# instance fields
.field public buttonState:I

.field public orientation:I

.field public pointerId:I

.field public pressure:D

.field public source:I

.field public surfaceX:I

.field public surfaceY:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public getCoords()Landroid/view/MotionEvent$PointerCoords;
    .locals 3

    .line 1
    new-instance v0, Landroid/view/MotionEvent$PointerCoords;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/view/MotionEvent$PointerCoords;-><init>()V

    .line 4
    .line 5
    .line 6
    iget v1, p0, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->orientation:I

    .line 7
    .line 8
    int-to-float v1, v1

    .line 9
    iput v1, v0, Landroid/view/MotionEvent$PointerCoords;->orientation:F

    .line 10
    .line 11
    iget-wide v1, p0, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->pressure:D

    .line 12
    .line 13
    double-to-float v1, v1

    .line 14
    iput v1, v0, Landroid/view/MotionEvent$PointerCoords;->pressure:F

    .line 15
    .line 16
    iget v1, p0, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->surfaceX:I

    .line 17
    .line 18
    int-to-float v1, v1

    .line 19
    iput v1, v0, Landroid/view/MotionEvent$PointerCoords;->x:F

    .line 20
    .line 21
    iget p0, p0, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->surfaceY:I

    .line 22
    .line 23
    int-to-float p0, p0

    .line 24
    iput p0, v0, Landroid/view/MotionEvent$PointerCoords;->y:F

    .line 25
    .line 26
    return-object v0
.end method
