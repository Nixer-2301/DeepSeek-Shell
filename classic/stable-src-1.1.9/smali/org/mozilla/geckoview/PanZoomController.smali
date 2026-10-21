.class public Lorg/mozilla/geckoview/PanZoomController;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;,
        Lorg/mozilla/geckoview/PanZoomController$MotionEventData;,
        Lorg/mozilla/geckoview/PanZoomController$NativeProvider;,
        Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;,
        Lorg/mozilla/geckoview/PanZoomController$PointerInfo;,
        Lorg/mozilla/geckoview/PanZoomController$OverscrollDirections;,
        Lorg/mozilla/geckoview/PanZoomController$ScrollableDirections;,
        Lorg/mozilla/geckoview/PanZoomController$InputResult;,
        Lorg/mozilla/geckoview/PanZoomController$ScrollBehaviorType;
    }
.end annotation


# static fields
.field private static final EVENT_SOURCE_MOTION:I = 0x1

.field private static final EVENT_SOURCE_MOUSE:I = 0x2

.field private static final EVENT_SOURCE_SCROLL:I = 0x0

.field public static final INPUT_RESULT_HANDLED:I = 0x1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final INPUT_RESULT_HANDLED_CONTENT:I = 0x2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final INPUT_RESULT_IGNORED:I = 0x3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final INPUT_RESULT_UNHANDLED:I = 0x0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static final LOGTAG:Ljava/lang/String; = "GeckoNPZC"

.field public static final OVERSCROLL_FLAG_HORIZONTAL:I = 0x1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final OVERSCROLL_FLAG_NONE:I = 0x0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final OVERSCROLL_FLAG_VERTICAL:I = 0x2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final SCROLLABLE_FLAG_BOTTOM:I = 0x4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final SCROLLABLE_FLAG_LEFT:I = 0x8
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final SCROLLABLE_FLAG_NONE:I = 0x0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final SCROLLABLE_FLAG_RIGHT:I = 0x2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final SCROLLABLE_FLAG_TOP:I = 0x1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final SCROLL_BEHAVIOR_AUTO:I = 0x1

.field public static final SCROLL_BEHAVIOR_SMOOTH:I

.field private static sTreatMouseAsTouch:Ljava/lang/Boolean;


# instance fields
.field private mAttached:Z

.field private mLastDownTime:J

.field final mNative:Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

.field private mPointerScrollFactor:F

.field private mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

.field private mQueuedEvents:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Landroid/view/MotionEvent;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;

.field private mSynthesizedEvent:Z

.field private final mTempRect:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroid/graphics/Rect;

    .line 5
    .line 6
    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mTempRect:Landroid/graphics/Rect;

    .line 10
    .line 11
    const/high16 v0, 0x42800000    # 64.0f

    .line 12
    .line 13
    iput v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mPointerScrollFactor:F

    .line 14
    .line 15
    const/4 v0, 0x0

    .line 16
    iput-boolean v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mSynthesizedEvent:Z

    .line 17
    .line 18
    new-instance v0, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

    .line 19
    .line 20
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;-><init>(Lorg/mozilla/geckoview/PanZoomController;)V

    .line 21
    .line 22
    .line 23
    iput-object v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mNative:Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

    .line 24
    .line 25
    iput-object p1, p0, Lorg/mozilla/geckoview/PanZoomController;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 26
    .line 27
    invoke-direct {p0}, Lorg/mozilla/geckoview/PanZoomController;->enableEventQueue()V

    .line 28
    .line 29
    .line 30
    return-void
.end method

.method public static bridge synthetic a(Lorg/mozilla/geckoview/PanZoomController;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/geckoview/PanZoomController;->mAttached:Z

    .line 2
    .line 3
    return p0
.end method

.method public static bridge synthetic b(Lorg/mozilla/geckoview/PanZoomController;Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lorg/mozilla/geckoview/PanZoomController;->mAttached:Z

    .line 2
    .line 3
    return-void
.end method

.method private buildScrollMessage(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 4

    .line 1
    new-instance p0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    invoke-direct {p0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p1}, Lorg/mozilla/geckoview/ScreenLength;->getValue()D

    .line 7
    .line 8
    .line 9
    move-result-wide v0

    .line 10
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    iget-object v1, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 15
    .line 16
    const-string v2, "widthValue"

    .line 17
    .line 18
    invoke-virtual {v1, v2, v0}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    const-string v0, "widthType"

    .line 22
    .line 23
    invoke-virtual {p1}, Lorg/mozilla/geckoview/ScreenLength;->getType()I

    .line 24
    .line 25
    .line 26
    move-result p1

    .line 27
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->s(ILjava/lang/String;)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {p2}, Lorg/mozilla/geckoview/ScreenLength;->getValue()D

    .line 31
    .line 32
    .line 33
    move-result-wide v2

    .line 34
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    const-string v0, "heightValue"

    .line 39
    .line 40
    invoke-virtual {v1, v0, p1}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    const-string p1, "heightType"

    .line 44
    .line 45
    invoke-virtual {p2}, Lorg/mozilla/geckoview/ScreenLength;->getType()I

    .line 46
    .line 47
    .line 48
    move-result p2

    .line 49
    invoke-virtual {p0, p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->s(ILjava/lang/String;)V

    .line 50
    .line 51
    .line 52
    const-string p1, "behavior"

    .line 53
    .line 54
    invoke-virtual {p0, p3, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->s(ILjava/lang/String;)V

    .line 55
    .line 56
    .line 57
    return-object p0
.end method

.method public static bridge synthetic c(Lorg/mozilla/geckoview/PanZoomController;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/PanZoomController;->enableEventQueue()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic d(Lorg/mozilla/geckoview/PanZoomController;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/PanZoomController;->flushEventQueue()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic e(Lorg/mozilla/geckoview/PanZoomController;IIIIIDII)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p9}, Lorg/mozilla/geckoview/PanZoomController;->synthesizeNativePointer(IIIIIDII)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private enableEventQueue()V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mQueuedEvents:Ljava/util/ArrayList;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Ljava/util/ArrayList;

    .line 6
    .line 7
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mQueuedEvents:Ljava/util/ArrayList;

    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    const-string p0, "Already have an event queue"

    .line 14
    .line 15
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method private flushEventQueue()V
    .locals 6

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mQueuedEvents:Ljava/util/ArrayList;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    goto :goto_1

    .line 6
    :cond_0
    const/4 v1, 0x0

    .line 7
    iput-object v1, p0, Lorg/mozilla/geckoview/PanZoomController;->mQueuedEvents:Ljava/util/ArrayList;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    const/4 v2, 0x0

    .line 14
    :goto_0
    if-ge v2, v1, :cond_4

    .line 15
    .line 16
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v3

    .line 20
    add-int/lit8 v2, v2, 0x1

    .line 21
    .line 22
    check-cast v3, Landroid/util/Pair;

    .line 23
    .line 24
    iget-object v4, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast v4, Ljava/lang/Integer;

    .line 27
    .line 28
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 29
    .line 30
    .line 31
    move-result v4

    .line 32
    if-eqz v4, :cond_3

    .line 33
    .line 34
    const/4 v5, 0x1

    .line 35
    if-eq v4, v5, :cond_2

    .line 36
    .line 37
    const/4 v5, 0x2

    .line 38
    if-eq v4, v5, :cond_1

    .line 39
    .line 40
    goto :goto_0

    .line 41
    :cond_1
    iget-object v3, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 42
    .line 43
    check-cast v3, Landroid/view/MotionEvent;

    .line 44
    .line 45
    invoke-direct {p0, v3}, Lorg/mozilla/geckoview/PanZoomController;->handleMouseEvent(Landroid/view/MotionEvent;)I

    .line 46
    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_2
    iget-object v3, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 50
    .line 51
    check-cast v3, Landroid/view/MotionEvent;

    .line 52
    .line 53
    invoke-direct {p0, v3}, Lorg/mozilla/geckoview/PanZoomController;->handleMotionEvent(Landroid/view/MotionEvent;)V

    .line 54
    .line 55
    .line 56
    goto :goto_0

    .line 57
    :cond_3
    iget-object v3, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 58
    .line 59
    check-cast v3, Landroid/view/MotionEvent;

    .line 60
    .line 61
    invoke-direct {p0, v3}, Lorg/mozilla/geckoview/PanZoomController;->handleScrollEvent(Landroid/view/MotionEvent;)I

    .line 62
    .line 63
    .line 64
    goto :goto_0

    .line 65
    :cond_4
    :goto_1
    return-void
.end method

.method private handleMotionEvent(Landroid/view/MotionEvent;)V
    .locals 1

    const/4 v0, 0x0

    .line 106
    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/PanZoomController;->handleMotionEvent(Landroid/view/MotionEvent;Lorg/mozilla/geckoview/GeckoResult;)V

    return-void
.end method

.method private handleMotionEvent(Landroid/view/MotionEvent;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/MotionEvent;",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;",
            ">;)V"
        }
    .end annotation

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mAttached:Z

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    iget-object p0, p0, Lorg/mozilla/geckoview/PanZoomController;->mQueuedEvents:Ljava/util/ArrayList;

    .line 7
    .line 8
    new-instance v0, Landroid/util/Pair;

    .line 9
    .line 10
    const/4 v2, 0x1

    .line 11
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 12
    .line 13
    .line 14
    move-result-object v3

    .line 15
    invoke-direct {v0, v3, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    if-eqz p2, :cond_2

    .line 22
    .line 23
    new-instance p0, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;

    .line 24
    .line 25
    invoke-direct {p0, v2, v1, v1}, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;-><init>(III)V

    .line 26
    .line 27
    .line 28
    invoke-virtual {p2, p0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    if-nez v0, :cond_1

    .line 37
    .line 38
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    .line 39
    .line 40
    .line 41
    move-result-wide v0

    .line 42
    iput-wide v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mLastDownTime:J

    .line 43
    .line 44
    goto :goto_0

    .line 45
    :cond_1
    iget-wide v2, p0, Lorg/mozilla/geckoview/PanZoomController;->mLastDownTime:J

    .line 46
    .line 47
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    .line 48
    .line 49
    .line 50
    move-result-wide v4

    .line 51
    cmp-long v0, v2, v4

    .line 52
    .line 53
    if-eqz v0, :cond_3

    .line 54
    .line 55
    if-eqz p2, :cond_2

    .line 56
    .line 57
    new-instance p0, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;

    .line 58
    .line 59
    invoke-direct {p0, v1, v1, v1}, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;-><init>(III)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {p2, p0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 63
    .line 64
    .line 65
    :cond_2
    return-void

    .line 66
    :cond_3
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    .line 67
    .line 68
    .line 69
    move-result v0

    .line 70
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    .line 71
    .line 72
    .line 73
    move-result v1

    .line 74
    sub-float/2addr v0, v1

    .line 75
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    .line 76
    .line 77
    .line 78
    move-result v1

    .line 79
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    .line 80
    .line 81
    .line 82
    move-result v2

    .line 83
    sub-float/2addr v1, v2

    .line 84
    iget-boolean v2, p0, Lorg/mozilla/geckoview/PanZoomController;->mSynthesizedEvent:Z

    .line 85
    .line 86
    if-nez v2, :cond_4

    .line 87
    .line 88
    iget-object v2, p0, Lorg/mozilla/geckoview/PanZoomController;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 89
    .line 90
    float-to-int v3, v0

    .line 91
    float-to-int v4, v1

    .line 92
    invoke-virtual {v2, v3, v4}, Lorg/mozilla/geckoview/GeckoSession;->onScreenOriginChanged(II)V

    .line 93
    .line 94
    .line 95
    :cond_4
    new-instance v2, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;

    .line 96
    .line 97
    invoke-direct {v2, p1}, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;-><init>(Landroid/view/MotionEvent;)V

    .line 98
    .line 99
    .line 100
    iget-object p0, p0, Lorg/mozilla/geckoview/PanZoomController;->mNative:Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

    .line 101
    .line 102
    invoke-static {p0, v2, v0, v1, p2}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->l(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;Lorg/mozilla/geckoview/PanZoomController$MotionEventData;FFLorg/mozilla/geckoview/GeckoResult;)V

    .line 103
    .line 104
    .line 105
    return-void
.end method

.method private handleMouseEvent(Landroid/view/MotionEvent;)I
    .locals 12

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mAttached:Z

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    iget-object p0, p0, Lorg/mozilla/geckoview/PanZoomController;->mQueuedEvents:Ljava/util/ArrayList;

    .line 7
    .line 8
    new-instance v0, Landroid/util/Pair;

    .line 9
    .line 10
    const/4 v2, 0x2

    .line 11
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    invoke-direct {v0, v2, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    return v1

    .line 22
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-gtz v0, :cond_1

    .line 27
    .line 28
    return v1

    .line 29
    :cond_1
    new-instance v0, Landroid/view/MotionEvent$PointerCoords;

    .line 30
    .line 31
    invoke-direct {v0}, Landroid/view/MotionEvent$PointerCoords;-><init>()V

    .line 32
    .line 33
    .line 34
    invoke-virtual {p1, v1, v0}, Landroid/view/MotionEvent;->getPointerCoords(ILandroid/view/MotionEvent$PointerCoords;)V

    .line 35
    .line 36
    .line 37
    iget-object v1, p0, Lorg/mozilla/geckoview/PanZoomController;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 38
    .line 39
    iget-object v2, p0, Lorg/mozilla/geckoview/PanZoomController;->mTempRect:Landroid/graphics/Rect;

    .line 40
    .line 41
    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoSession;->getSurfaceBounds(Landroid/graphics/Rect;)V

    .line 42
    .line 43
    .line 44
    iget v1, v0, Landroid/view/MotionEvent$PointerCoords;->x:F

    .line 45
    .line 46
    iget-object v2, p0, Lorg/mozilla/geckoview/PanZoomController;->mTempRect:Landroid/graphics/Rect;

    .line 47
    .line 48
    iget v3, v2, Landroid/graphics/Rect;->left:I

    .line 49
    .line 50
    int-to-float v3, v3

    .line 51
    sub-float v9, v1, v3

    .line 52
    .line 53
    iget v0, v0, Landroid/view/MotionEvent$PointerCoords;->y:F

    .line 54
    .line 55
    iget v1, v2, Landroid/graphics/Rect;->top:I

    .line 56
    .line 57
    int-to-float v1, v1

    .line 58
    sub-float v10, v0, v1

    .line 59
    .line 60
    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController;->mNative:Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

    .line 61
    .line 62
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    .line 63
    .line 64
    .line 65
    move-result v5

    .line 66
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    .line 67
    .line 68
    .line 69
    move-result-wide v6

    .line 70
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getMetaState()I

    .line 71
    .line 72
    .line 73
    move-result v8

    .line 74
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getButtonState()I

    .line 75
    .line 76
    .line 77
    move-result v11

    .line 78
    invoke-static/range {v4 .. v11}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->M(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;IJIFFI)I

    .line 79
    .line 80
    .line 81
    move-result p0

    .line 82
    return p0
.end method

.method private handleScrollEvent(Landroid/view/MotionEvent;)I
    .locals 12

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mAttached:Z

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    iget-object p0, p0, Lorg/mozilla/geckoview/PanZoomController;->mQueuedEvents:Ljava/util/ArrayList;

    .line 7
    .line 8
    new-instance v0, Landroid/util/Pair;

    .line 9
    .line 10
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    invoke-direct {v0, v1, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    const/4 p0, 0x1

    .line 21
    return p0

    .line 22
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-gtz v0, :cond_1

    .line 27
    .line 28
    return v1

    .line 29
    :cond_1
    new-instance v0, Landroid/view/MotionEvent$PointerCoords;

    .line 30
    .line 31
    invoke-direct {v0}, Landroid/view/MotionEvent$PointerCoords;-><init>()V

    .line 32
    .line 33
    .line 34
    invoke-virtual {p1, v1, v0}, Landroid/view/MotionEvent;->getPointerCoords(ILandroid/view/MotionEvent$PointerCoords;)V

    .line 35
    .line 36
    .line 37
    iget-object v1, p0, Lorg/mozilla/geckoview/PanZoomController;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 38
    .line 39
    iget-object v2, p0, Lorg/mozilla/geckoview/PanZoomController;->mTempRect:Landroid/graphics/Rect;

    .line 40
    .line 41
    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoSession;->getSurfaceBounds(Landroid/graphics/Rect;)V

    .line 42
    .line 43
    .line 44
    iget v1, v0, Landroid/view/MotionEvent$PointerCoords;->x:F

    .line 45
    .line 46
    iget-object v2, p0, Lorg/mozilla/geckoview/PanZoomController;->mTempRect:Landroid/graphics/Rect;

    .line 47
    .line 48
    iget v3, v2, Landroid/graphics/Rect;->left:I

    .line 49
    .line 50
    int-to-float v3, v3

    .line 51
    sub-float v8, v1, v3

    .line 52
    .line 53
    iget v0, v0, Landroid/view/MotionEvent$PointerCoords;->y:F

    .line 54
    .line 55
    iget v1, v2, Landroid/graphics/Rect;->top:I

    .line 56
    .line 57
    int-to-float v1, v1

    .line 58
    sub-float v9, v0, v1

    .line 59
    .line 60
    const/16 v0, 0xa

    .line 61
    .line 62
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    .line 63
    .line 64
    .line 65
    move-result v0

    .line 66
    iget v1, p0, Lorg/mozilla/geckoview/PanZoomController;->mPointerScrollFactor:F

    .line 67
    .line 68
    mul-float v10, v0, v1

    .line 69
    .line 70
    const/16 v0, 0x9

    .line 71
    .line 72
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    .line 73
    .line 74
    .line 75
    move-result v0

    .line 76
    iget v1, p0, Lorg/mozilla/geckoview/PanZoomController;->mPointerScrollFactor:F

    .line 77
    .line 78
    mul-float v11, v0, v1

    .line 79
    .line 80
    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController;->mNative:Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

    .line 81
    .line 82
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    .line 83
    .line 84
    .line 85
    move-result-wide v5

    .line 86
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getMetaState()I

    .line 87
    .line 88
    .line 89
    move-result v7

    .line 90
    invoke-static/range {v4 .. v11}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->N(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;JIFFFF)I

    .line 91
    .line 92
    .line 93
    move-result p0

    .line 94
    return p0
.end method

.method private mayTouchpadScroll(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getButtonState()I

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    if-nez v1, :cond_1

    .line 10
    .line 11
    const/4 v1, 0x1

    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    iget-wide v2, p0, Lorg/mozilla/geckoview/PanZoomController;->mLastDownTime:J

    .line 15
    .line 16
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    .line 17
    .line 18
    .line 19
    move-result-wide p0

    .line 20
    cmp-long p0, v2, p0

    .line 21
    .line 22
    if-nez p0, :cond_1

    .line 23
    .line 24
    const/4 p0, 0x2

    .line 25
    if-eq v0, p0, :cond_0

    .line 26
    .line 27
    if-eq v0, v1, :cond_0

    .line 28
    .line 29
    const/4 p0, 0x3

    .line 30
    if-ne v0, p0, :cond_1

    .line 31
    .line 32
    :cond_0
    return v1

    .line 33
    :cond_1
    const/4 p0, 0x0

    .line 34
    return p0
.end method

.method private synthesizeNativePointer(IIIIIDII)V
    .locals 27

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move/from16 v15, p1

    .line 4
    .line 5
    move/from16 v1, p2

    .line 6
    .line 7
    move/from16 v2, p3

    .line 8
    .line 9
    iget-object v3, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    .line 10
    .line 11
    if-nez v3, :cond_0

    .line 12
    .line 13
    new-instance v3, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    .line 14
    .line 15
    invoke-direct {v3}, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;-><init>()V

    .line 16
    .line 17
    .line 18
    iput-object v3, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    .line 19
    .line 20
    :cond_0
    iget-object v3, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    .line 21
    .line 22
    invoke-virtual {v3, v1}, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->getPointerIndex(I)I

    .line 23
    .line 24
    .line 25
    move-result v3

    .line 26
    const-string v4, "GeckoNPZC"

    .line 27
    .line 28
    const/4 v5, 0x7

    .line 29
    const/4 v6, 0x5

    .line 30
    const/4 v7, 0x3

    .line 31
    const/4 v8, 0x0

    .line 32
    const/4 v9, 0x2

    .line 33
    const/4 v10, 0x6

    .line 34
    const/4 v11, 0x1

    .line 35
    if-eq v2, v7, :cond_8

    .line 36
    .line 37
    if-eq v2, v6, :cond_6

    .line 38
    .line 39
    if-eq v2, v10, :cond_4

    .line 40
    .line 41
    if-eq v2, v5, :cond_1

    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_1
    if-gez v3, :cond_3

    .line 45
    .line 46
    iget-object v3, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    .line 47
    .line 48
    invoke-virtual {v3, v1, v15}, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->addPointer(II)I

    .line 49
    .line 50
    .line 51
    move-result v3

    .line 52
    :cond_2
    :goto_0
    move v1, v2

    .line 53
    move v2, v3

    .line 54
    goto :goto_1

    .line 55
    :cond_3
    move v2, v3

    .line 56
    move v1, v9

    .line 57
    goto :goto_1

    .line 58
    :cond_4
    if-gez v3, :cond_5

    .line 59
    .line 60
    const-string v0, "Pointer-up for invalid pointer"

    .line 61
    .line 62
    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    .line 64
    .line 65
    return-void

    .line 66
    :cond_5
    iget-object v1, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    .line 67
    .line 68
    iget-object v1, v1, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    .line 69
    .line 70
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 71
    .line 72
    .line 73
    move-result v1

    .line 74
    if-ne v1, v11, :cond_2

    .line 75
    .line 76
    move v2, v3

    .line 77
    move v1, v11

    .line 78
    goto :goto_1

    .line 79
    :cond_6
    iget-object v4, v0, Lorg/mozilla/geckoview/PanZoomController;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 80
    .line 81
    invoke-virtual {v4}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    .line 82
    .line 83
    .line 84
    move-result-object v4

    .line 85
    invoke-virtual {v4}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    .line 86
    .line 87
    .line 88
    move-result-object v4

    .line 89
    if-eqz v4, :cond_7

    .line 90
    .line 91
    invoke-virtual {v4}, Landroid/view/View;->requestFocus()Z

    .line 92
    .line 93
    .line 94
    :cond_7
    if-gez v3, :cond_3

    .line 95
    .line 96
    iget-object v3, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    .line 97
    .line 98
    invoke-virtual {v3, v1, v15}, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->addPointer(II)I

    .line 99
    .line 100
    .line 101
    move-result v3

    .line 102
    if-nez v3, :cond_2

    .line 103
    .line 104
    iget-object v1, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    .line 105
    .line 106
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 107
    .line 108
    .line 109
    move-result-wide v12

    .line 110
    iput-wide v12, v1, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->downTime:J

    .line 111
    .line 112
    move v2, v3

    .line 113
    move v1, v8

    .line 114
    goto :goto_1

    .line 115
    :cond_8
    if-gez v3, :cond_2

    .line 116
    .line 117
    const-string v0, "Pointer-cancel for invalid pointer"

    .line 118
    .line 119
    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    .line 121
    .line 122
    return-void

    .line 123
    :goto_1
    iget-object v3, v0, Lorg/mozilla/geckoview/PanZoomController;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 124
    .line 125
    iget-object v4, v0, Lorg/mozilla/geckoview/PanZoomController;->mTempRect:Landroid/graphics/Rect;

    .line 126
    .line 127
    invoke-virtual {v3, v4}, Lorg/mozilla/geckoview/GeckoSession;->getSurfaceBounds(Landroid/graphics/Rect;)V

    .line 128
    .line 129
    .line 130
    iget-object v3, v0, Lorg/mozilla/geckoview/PanZoomController;->mTempRect:Landroid/graphics/Rect;

    .line 131
    .line 132
    iget v4, v3, Landroid/graphics/Rect;->left:I

    .line 133
    .line 134
    add-int v4, p4, v4

    .line 135
    .line 136
    iget v3, v3, Landroid/graphics/Rect;->top:I

    .line 137
    .line 138
    add-int v3, p5, v3

    .line 139
    .line 140
    iget-object v12, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    .line 141
    .line 142
    iget-object v12, v12, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    .line 143
    .line 144
    invoke-virtual {v12, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 145
    .line 146
    .line 147
    move-result-object v12

    .line 148
    check-cast v12, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;

    .line 149
    .line 150
    iput v4, v12, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->surfaceX:I

    .line 151
    .line 152
    iput v3, v12, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->surfaceY:I

    .line 153
    .line 154
    move-wide/from16 v3, p6

    .line 155
    .line 156
    iput-wide v3, v12, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->pressure:D

    .line 157
    .line 158
    move/from16 v3, p8

    .line 159
    .line 160
    iput v3, v12, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->orientation:I

    .line 161
    .line 162
    const/16 v3, 0x2002

    .line 163
    .line 164
    if-ne v15, v3, :cond_b

    .line 165
    .line 166
    if-eqz v1, :cond_a

    .line 167
    .line 168
    if-ne v1, v9, :cond_9

    .line 169
    .line 170
    goto :goto_2

    .line 171
    :cond_9
    if-ne v1, v11, :cond_b

    .line 172
    .line 173
    iget v3, v12, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->buttonState:I

    .line 174
    .line 175
    and-int v3, v3, p9

    .line 176
    .line 177
    iput v3, v12, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->buttonState:I

    .line 178
    .line 179
    goto :goto_3

    .line 180
    :cond_a
    :goto_2
    iget v3, v12, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->buttonState:I

    .line 181
    .line 182
    or-int v3, v3, p9

    .line 183
    .line 184
    iput v3, v12, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->buttonState:I

    .line 185
    .line 186
    :cond_b
    :goto_3
    if-eq v1, v6, :cond_d

    .line 187
    .line 188
    if-ne v1, v10, :cond_c

    .line 189
    .line 190
    goto :goto_4

    .line 191
    :cond_c
    move v3, v8

    .line 192
    goto :goto_5

    .line 193
    :cond_d
    :goto_4
    shl-int/lit8 v3, v2, 0x8

    .line 194
    .line 195
    const v4, 0xff00

    .line 196
    .line 197
    .line 198
    and-int/2addr v3, v4

    .line 199
    :goto_5
    and-int/lit16 v4, v1, 0xff

    .line 200
    .line 201
    or-int/2addr v3, v4

    .line 202
    iget-object v4, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    .line 203
    .line 204
    iget-wide v12, v4, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->downTime:J

    .line 205
    .line 206
    move v6, v5

    .line 207
    move v5, v3

    .line 208
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 209
    .line 210
    .line 211
    move-result-wide v3

    .line 212
    iget-object v9, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    .line 213
    .line 214
    invoke-virtual {v9, v15}, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->getPointerCount(I)I

    .line 215
    .line 216
    .line 217
    move-result v9

    .line 218
    iget-object v14, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    .line 219
    .line 220
    invoke-virtual {v14, v15}, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->getPointerProperties(I)[Landroid/view/MotionEvent$PointerProperties;

    .line 221
    .line 222
    .line 223
    move-result-object v14

    .line 224
    iget-object v6, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    .line 225
    .line 226
    invoke-virtual {v6, v15}, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->getPointerCoords(I)[Landroid/view/MotionEvent$PointerCoords;

    .line 227
    .line 228
    .line 229
    move-result-object v6

    .line 230
    iget-object v7, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    .line 231
    .line 232
    invoke-virtual {v7, v15}, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->getPointerButtonState(I)I

    .line 233
    .line 234
    .line 235
    move-result v7

    .line 236
    move/from16 v17, v10

    .line 237
    .line 238
    move v10, v7

    .line 239
    move-object v7, v14

    .line 240
    const/4 v14, 0x0

    .line 241
    const/16 v18, 0x3

    .line 242
    .line 243
    const/16 v16, 0x0

    .line 244
    .line 245
    move/from16 v19, v8

    .line 246
    .line 247
    move-object v8, v6

    .line 248
    move v6, v9

    .line 249
    const/4 v9, 0x0

    .line 250
    move/from16 v20, v11

    .line 251
    .line 252
    const/4 v11, 0x0

    .line 253
    move/from16 v21, v1

    .line 254
    .line 255
    move-wide/from16 v25, v12

    .line 256
    .line 257
    move v13, v2

    .line 258
    move-wide/from16 v1, v25

    .line 259
    .line 260
    const/4 v12, 0x0

    .line 261
    move/from16 v22, v13

    .line 262
    .line 263
    const/4 v13, 0x0

    .line 264
    move/from16 v24, v21

    .line 265
    .line 266
    move/from16 v23, v22

    .line 267
    .line 268
    invoke-static/range {v1 .. v16}, Landroid/view/MotionEvent;->obtain(JJII[Landroid/view/MotionEvent$PointerProperties;[Landroid/view/MotionEvent$PointerCoords;IIFFIIII)Landroid/view/MotionEvent;

    .line 269
    .line 270
    .line 271
    move-result-object v1

    .line 272
    const/4 v2, 0x1

    .line 273
    iput-boolean v2, v0, Lorg/mozilla/geckoview/PanZoomController;->mSynthesizedEvent:Z

    .line 274
    .line 275
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/PanZoomController;->onTouchEvent(Landroid/view/MotionEvent;)V

    .line 276
    .line 277
    .line 278
    const/4 v1, 0x0

    .line 279
    iput-boolean v1, v0, Lorg/mozilla/geckoview/PanZoomController;->mSynthesizedEvent:Z

    .line 280
    .line 281
    move/from16 v9, v24

    .line 282
    .line 283
    const/4 v1, 0x6

    .line 284
    if-eq v9, v1, :cond_f

    .line 285
    .line 286
    if-eq v9, v2, :cond_f

    .line 287
    .line 288
    const/4 v1, 0x3

    .line 289
    if-eq v9, v1, :cond_f

    .line 290
    .line 291
    const/4 v6, 0x7

    .line 292
    if-ne v9, v6, :cond_e

    .line 293
    .line 294
    goto :goto_6

    .line 295
    :cond_e
    return-void

    .line 296
    :cond_f
    :goto_6
    iget-object v0, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    .line 297
    .line 298
    iget-object v0, v0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    .line 299
    .line 300
    move/from16 v13, v23

    .line 301
    .line 302
    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 303
    .line 304
    .line 305
    return-void
.end method

.method private treatMouseAsTouch()Z
    .locals 2

    .line 1
    sget-object p0, Lorg/mozilla/geckoview/PanZoomController;->sTreatMouseAsTouch:Ljava/lang/Boolean;

    .line 2
    .line 3
    if-nez p0, :cond_2

    .line 4
    .line 5
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    const/4 v0, 0x0

    .line 10
    if-nez p0, :cond_0

    .line 11
    .line 12
    return v0

    .line 13
    :cond_0
    const-string v1, "uimode"

    .line 14
    .line 15
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    check-cast p0, Landroid/app/UiModeManager;

    .line 20
    .line 21
    invoke-virtual {p0}, Landroid/app/UiModeManager;->getCurrentModeType()I

    .line 22
    .line 23
    .line 24
    move-result p0

    .line 25
    const/4 v1, 0x4

    .line 26
    if-ne p0, v1, :cond_1

    .line 27
    .line 28
    const/4 v0, 0x1

    .line 29
    :cond_1
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    sput-object p0, Lorg/mozilla/geckoview/PanZoomController;->sTreatMouseAsTouch:Ljava/lang/Boolean;

    .line 34
    .line 35
    :cond_2
    sget-object p0, Lorg/mozilla/geckoview/PanZoomController;->sTreatMouseAsTouch:Ljava/lang/Boolean;

    .line 36
    .line 37
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 38
    .line 39
    .line 40
    move-result p0

    .line 41
    return p0
.end method


# virtual methods
.method public finalize()V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/PanZoomController;->mNative:Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

    .line 2
    .line 3
    invoke-static {p0}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->P(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public getScrollFactor()F
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget p0, p0, Lorg/mozilla/geckoview/PanZoomController;->mPointerScrollFactor:F

    .line 5
    .line 6
    return p0
.end method

.method public onDragEvent(Landroid/view/DragEvent;)Z
    .locals 12

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-boolean v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mAttached:Z

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    goto :goto_1

    .line 10
    :cond_0
    invoke-virtual {p1}, Landroid/view/DragEvent;->getAction()I

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    const/4 v2, 0x3

    .line 15
    const/4 v3, 0x1

    .line 16
    if-eq v0, v3, :cond_4

    .line 17
    .line 18
    const/4 v4, 0x2

    .line 19
    if-eq v0, v4, :cond_3

    .line 20
    .line 21
    if-eq v0, v2, :cond_2

    .line 22
    .line 23
    const/4 v4, 0x4

    .line 24
    if-eq v0, v4, :cond_1

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_1
    sput-boolean v3, Lorg/mozilla/gecko/GeckoDragAndDrop;->e:Z

    .line 28
    .line 29
    goto :goto_2

    .line 30
    :cond_2
    invoke-virtual {p1}, Landroid/view/DragEvent;->getX()F

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    sput v0, Lorg/mozilla/gecko/GeckoDragAndDrop;->c:F

    .line 35
    .line 36
    invoke-virtual {p1}, Landroid/view/DragEvent;->getY()F

    .line 37
    .line 38
    .line 39
    move-result v0

    .line 40
    sput v0, Lorg/mozilla/gecko/GeckoDragAndDrop;->d:F

    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_3
    invoke-virtual {p1}, Landroid/view/DragEvent;->getX()F

    .line 44
    .line 45
    .line 46
    move-result v0

    .line 47
    sput v0, Lorg/mozilla/gecko/GeckoDragAndDrop;->c:F

    .line 48
    .line 49
    invoke-virtual {p1}, Landroid/view/DragEvent;->getY()F

    .line 50
    .line 51
    .line 52
    move-result v0

    .line 53
    sput v0, Lorg/mozilla/gecko/GeckoDragAndDrop;->d:F

    .line 54
    .line 55
    goto :goto_0

    .line 56
    :cond_4
    sput-boolean v1, Lorg/mozilla/gecko/GeckoDragAndDrop;->e:Z

    .line 57
    .line 58
    invoke-virtual {p1}, Landroid/view/DragEvent;->getX()F

    .line 59
    .line 60
    .line 61
    move-result v0

    .line 62
    sput v0, Lorg/mozilla/gecko/GeckoDragAndDrop;->c:F

    .line 63
    .line 64
    invoke-virtual {p1}, Landroid/view/DragEvent;->getY()F

    .line 65
    .line 66
    .line 67
    move-result v0

    .line 68
    sput v0, Lorg/mozilla/gecko/GeckoDragAndDrop;->d:F

    .line 69
    .line 70
    :goto_0
    sget-boolean v0, Lorg/mozilla/gecko/GeckoDragAndDrop;->e:Z

    .line 71
    .line 72
    if-eqz v0, :cond_5

    .line 73
    .line 74
    :goto_1
    return v1

    .line 75
    :cond_5
    :goto_2
    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController;->mNative:Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

    .line 76
    .line 77
    invoke-virtual {p1}, Landroid/view/DragEvent;->getAction()I

    .line 78
    .line 79
    .line 80
    move-result v5

    .line 81
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 82
    .line 83
    .line 84
    move-result-wide v6

    .line 85
    sget v8, Lorg/mozilla/gecko/GeckoDragAndDrop;->c:F

    .line 86
    .line 87
    sget v9, Lorg/mozilla/gecko/GeckoDragAndDrop;->d:F

    .line 88
    .line 89
    invoke-virtual {p1}, Landroid/view/DragEvent;->getClipDescription()Landroid/content/ClipDescription;

    .line 90
    .line 91
    .line 92
    move-result-object p0

    .line 93
    invoke-virtual {p1}, Landroid/view/DragEvent;->getAction()I

    .line 94
    .line 95
    .line 96
    move-result v0

    .line 97
    const/4 v10, 0x5

    .line 98
    const/4 v11, 0x0

    .line 99
    if-ne v0, v10, :cond_8

    .line 100
    .line 101
    :goto_3
    if-ge v1, v2, :cond_6

    .line 102
    .line 103
    sget-object p1, Lorg/mozilla/gecko/GeckoDragAndDrop;->a:[Ljava/lang/String;

    .line 104
    .line 105
    aget-object p1, p1, v1

    .line 106
    .line 107
    invoke-virtual {p0, p1}, Landroid/content/ClipDescription;->hasMimeType(Ljava/lang/String;)Z

    .line 108
    .line 109
    .line 110
    move-result v0

    .line 111
    if-eqz v0, :cond_7

    .line 112
    .line 113
    new-instance v11, Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;

    .line 114
    .line 115
    invoke-direct {v11, p1}, Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;-><init>(Ljava/lang/String;)V

    .line 116
    .line 117
    .line 118
    :cond_6
    :goto_4
    move-object v10, v11

    .line 119
    goto :goto_5

    .line 120
    :cond_7
    add-int/lit8 v1, v1, 0x1

    .line 121
    .line 122
    goto :goto_3

    .line 123
    :cond_8
    invoke-virtual {p1}, Landroid/view/DragEvent;->getAction()I

    .line 124
    .line 125
    .line 126
    move-result v0

    .line 127
    if-eq v0, v2, :cond_9

    .line 128
    .line 129
    goto :goto_4

    .line 130
    :cond_9
    invoke-virtual {p1}, Landroid/view/DragEvent;->getClipData()Landroid/content/ClipData;

    .line 131
    .line 132
    .line 133
    move-result-object p1

    .line 134
    if-eqz p1, :cond_6

    .line 135
    .line 136
    invoke-virtual {p1}, Landroid/content/ClipData;->getItemCount()I

    .line 137
    .line 138
    .line 139
    move-result v0

    .line 140
    if-nez v0, :cond_a

    .line 141
    .line 142
    goto :goto_4

    .line 143
    :cond_a
    const-string v0, "application/x-moz-draganddrop"

    .line 144
    .line 145
    invoke-virtual {p0, v0}, Landroid/content/ClipDescription;->hasMimeType(Ljava/lang/String;)Z

    .line 146
    .line 147
    .line 148
    move-result v0

    .line 149
    if-eqz v0, :cond_b

    .line 150
    .line 151
    new-instance v11, Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;

    .line 152
    .line 153
    invoke-direct {v11}, Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;-><init>()V

    .line 154
    .line 155
    .line 156
    goto :goto_4

    .line 157
    :cond_b
    const-string v0, "text/html"

    .line 158
    .line 159
    invoke-virtual {p0, v0}, Landroid/content/ClipDescription;->hasMimeType(Ljava/lang/String;)Z

    .line 160
    .line 161
    .line 162
    move-result p0

    .line 163
    if-eqz p0, :cond_d

    .line 164
    .line 165
    invoke-virtual {p1, v1}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    .line 166
    .line 167
    .line 168
    move-result-object p0

    .line 169
    invoke-virtual {p0}, Landroid/content/ClipData$Item;->getHtmlText()Ljava/lang/String;

    .line 170
    .line 171
    .line 172
    move-result-object p0

    .line 173
    if-nez p0, :cond_c

    .line 174
    .line 175
    goto :goto_4

    .line 176
    :cond_c
    new-instance v11, Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;

    .line 177
    .line 178
    invoke-virtual {p0}, Ljava/lang/String;->toString()Ljava/lang/String;

    .line 179
    .line 180
    .line 181
    move-result-object p0

    .line 182
    invoke-direct {v11, v0, p0}, Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 183
    .line 184
    .line 185
    goto :goto_4

    .line 186
    :cond_d
    invoke-virtual {p1, v1}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    .line 187
    .line 188
    .line 189
    move-result-object p0

    .line 190
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 191
    .line 192
    .line 193
    move-result-object p1

    .line 194
    invoke-virtual {p0, p1}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    .line 195
    .line 196
    .line 197
    move-result-object p0

    .line 198
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 199
    .line 200
    .line 201
    move-result p1

    .line 202
    if-nez p1, :cond_6

    .line 203
    .line 204
    new-instance v11, Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;

    .line 205
    .line 206
    const-string p1, "text/plain"

    .line 207
    .line 208
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    .line 209
    .line 210
    .line 211
    move-result-object p0

    .line 212
    invoke-direct {v11, p1, p0}, Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    .line 214
    .line 215
    goto :goto_4

    .line 216
    :goto_5
    invoke-static/range {v4 .. v10}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->i(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;IJFFLorg/mozilla/gecko/GeckoDragAndDrop$DropData;)V

    .line 217
    .line 218
    .line 219
    return v3
.end method

.method public onMotionEvent(Landroid/view/MotionEvent;)V
    .locals 4

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    const/16 v1, 0x8

    .line 9
    .line 10
    if-ne v0, v1, :cond_2

    .line 11
    .line 12
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    .line 13
    .line 14
    .line 15
    move-result-wide v0

    .line 16
    iget-wide v2, p0, Lorg/mozilla/geckoview/PanZoomController;->mLastDownTime:J

    .line 17
    .line 18
    cmp-long v0, v0, v2

    .line 19
    .line 20
    if-ltz v0, :cond_0

    .line 21
    .line 22
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    .line 23
    .line 24
    .line 25
    move-result-wide v0

    .line 26
    iput-wide v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mLastDownTime:J

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDeviceId()I

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    invoke-static {v0}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    if-eqz v0, :cond_1

    .line 38
    .line 39
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDeviceId()I

    .line 40
    .line 41
    .line 42
    move-result v0

    .line 43
    invoke-static {v0}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    invoke-virtual {v0}, Landroid/view/InputDevice;->getSources()I

    .line 48
    .line 49
    .line 50
    move-result v0

    .line 51
    const v1, 0x100008

    .line 52
    .line 53
    .line 54
    and-int/2addr v0, v1

    .line 55
    if-ne v0, v1, :cond_1

    .line 56
    .line 57
    goto :goto_1

    .line 58
    :cond_1
    :goto_0
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/PanZoomController;->handleScrollEvent(Landroid/view/MotionEvent;)I

    .line 59
    .line 60
    .line 61
    return-void

    .line 62
    :cond_2
    const/4 v1, 0x7

    .line 63
    if-eq v0, v1, :cond_4

    .line 64
    .line 65
    const/16 v1, 0x9

    .line 66
    .line 67
    if-eq v0, v1, :cond_4

    .line 68
    .line 69
    const/16 v1, 0xa

    .line 70
    .line 71
    if-ne v0, v1, :cond_3

    .line 72
    .line 73
    goto :goto_2

    .line 74
    :cond_3
    :goto_1
    return-void

    .line 75
    :cond_4
    :goto_2
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/PanZoomController;->handleMouseEvent(Landroid/view/MotionEvent;)I

    .line 76
    .line 77
    .line 78
    return-void
.end method

.method public onMouseEvent(Landroid/view/MotionEvent;)V
    .locals 2

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getToolType(I)I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    const/4 v1, 0x3

    .line 10
    if-ne v0, v1, :cond_0

    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/PanZoomController;->handleMotionEvent(Landroid/view/MotionEvent;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)V
    .locals 2

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    invoke-direct {p0}, Lorg/mozilla/geckoview/PanZoomController;->treatMouseAsTouch()Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-nez v0, :cond_0

    .line 9
    .line 10
    const/4 v0, 0x0

    .line 11
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getToolType(I)I

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    const/4 v1, 0x3

    .line 16
    if-ne v0, v1, :cond_0

    .line 17
    .line 18
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/PanZoomController;->mayTouchpadScroll(Landroid/view/MotionEvent;)Z

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    if-nez v0, :cond_0

    .line 23
    .line 24
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/PanZoomController;->handleMouseEvent(Landroid/view/MotionEvent;)I

    .line 25
    .line 26
    .line 27
    return-void

    .line 28
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/PanZoomController;->handleMotionEvent(Landroid/view/MotionEvent;)V

    .line 29
    .line 30
    .line 31
    return-void
.end method

.method public onTouchEventForDetailResult(Landroid/view/MotionEvent;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/MotionEvent;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;",
            ">;"
        }
    .end annotation

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    invoke-direct {p0}, Lorg/mozilla/geckoview/PanZoomController;->treatMouseAsTouch()Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-nez v0, :cond_0

    .line 9
    .line 10
    const/4 v0, 0x0

    .line 11
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getToolType(I)I

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    const/4 v2, 0x3

    .line 16
    if-ne v1, v2, :cond_0

    .line 17
    .line 18
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/PanZoomController;->mayTouchpadScroll(Landroid/view/MotionEvent;)Z

    .line 19
    .line 20
    .line 21
    move-result v1

    .line 22
    if-nez v1, :cond_0

    .line 23
    .line 24
    new-instance v1, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;

    .line 25
    .line 26
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/PanZoomController;->handleMouseEvent(Landroid/view/MotionEvent;)I

    .line 27
    .line 28
    .line 29
    move-result p0

    .line 30
    invoke-direct {v1, p0, v0, v0}, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;-><init>(III)V

    .line 31
    .line 32
    .line 33
    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    return-object p0

    .line 38
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    .line 39
    .line 40
    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 41
    .line 42
    .line 43
    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/PanZoomController;->handleMotionEvent(Landroid/view/MotionEvent;Lorg/mozilla/geckoview/GeckoResult;)V

    .line 44
    .line 45
    .line 46
    return-object v0
.end method

.method public scrollBy(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;)V
    .locals 1

    const/4 v0, 0x0

    .line 17
    invoke-virtual {p0, p1, p2, v0}, Lorg/mozilla/geckoview/PanZoomController;->scrollBy(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)V

    return-void
.end method

.method public scrollBy(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/geckoview/PanZoomController;->buildScrollMessage(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    iget-object p0, p0, Lorg/mozilla/geckoview/PanZoomController;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 6
    .line 7
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    const-string p2, "GeckoView:ScrollBy"

    .line 12
    .line 13
    invoke-virtual {p0, p2, p1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public scrollTo(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;)V
    .locals 1

    const/4 v0, 0x0

    .line 17
    invoke-virtual {p0, p1, p2, v0}, Lorg/mozilla/geckoview/PanZoomController;->scrollTo(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)V

    return-void
.end method

.method public scrollTo(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/geckoview/PanZoomController;->buildScrollMessage(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    iget-object p0, p0, Lorg/mozilla/geckoview/PanZoomController;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 6
    .line 7
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    const-string p2, "GeckoView:ScrollTo"

    .line 12
    .line 13
    invoke-virtual {p0, p2, p1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public scrollToBottom()V
    .locals 3

    .line 1
    invoke-static {}, Lorg/mozilla/geckoview/ScreenLength;->zero()Lorg/mozilla/geckoview/ScreenLength;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {}, Lorg/mozilla/geckoview/ScreenLength;->bottom()Lorg/mozilla/geckoview/ScreenLength;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    const/4 v2, 0x0

    .line 10
    invoke-virtual {p0, v0, v1, v2}, Lorg/mozilla/geckoview/PanZoomController;->scrollTo(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public scrollToTop()V
    .locals 3

    .line 1
    invoke-static {}, Lorg/mozilla/geckoview/ScreenLength;->zero()Lorg/mozilla/geckoview/ScreenLength;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {}, Lorg/mozilla/geckoview/ScreenLength;->top()Lorg/mozilla/geckoview/ScreenLength;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    const/4 v2, 0x0

    .line 10
    invoke-virtual {p0, v0, v1, v2}, Lorg/mozilla/geckoview/PanZoomController;->scrollTo(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public setIsLongpressEnabled(Z)V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-boolean v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mAttached:Z

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    iget-object p0, p0, Lorg/mozilla/geckoview/PanZoomController;->mNative:Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

    .line 9
    .line 10
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->O(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;Z)V

    .line 11
    .line 12
    .line 13
    :cond_0
    return-void
.end method

.method public setScrollFactor(F)V
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iput p1, p0, Lorg/mozilla/geckoview/PanZoomController;->mPointerScrollFactor:F

    .line 5
    .line 6
    return-void
.end method
