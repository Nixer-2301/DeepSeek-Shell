.class final Lorg/mozilla/geckoview/PanZoomController$NativeProvider;
.super Lorg/mozilla/gecko/mozglue/JNIObject;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/PanZoomController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "NativeProvider"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/PanZoomController;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/PanZoomController;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->this$0:Lorg/mozilla/geckoview/PanZoomController;

    .line 2
    .line 3
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public static bridge synthetic M(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;IJIFFI)I
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p7}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->handleMouseEvent(IJIFFI)I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public static bridge synthetic N(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;JIFFFF)I
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p7}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->handleScrollEvent(JIFFFF)I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public static bridge synthetic O(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;Z)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->nativeSetIsLongpressEnabled(Z)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic P(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->setAttached(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method private native handleDragEvent(IJFFLorg/mozilla/gecko/GeckoDragAndDrop$DropData;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method private native handleMotionEvent(Lorg/mozilla/geckoview/PanZoomController$MotionEventData;FFLorg/mozilla/geckoview/GeckoResult;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/PanZoomController$MotionEventData;",
            "FF",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method private native handleMouseEvent(IJIFFI)I
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method private native handleScrollEvent(JIFFFF)I
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public static bridge synthetic i(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;IJFFLorg/mozilla/gecko/GeckoDragAndDrop$DropData;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p6}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->handleDragEvent(IJFFLorg/mozilla/gecko/GeckoDragAndDrop$DropData;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic l(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;Lorg/mozilla/geckoview/PanZoomController$MotionEventData;FFLorg/mozilla/geckoview/GeckoResult;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->handleMotionEvent(Lorg/mozilla/geckoview/PanZoomController$MotionEventData;FFLorg/mozilla/geckoview/GeckoResult;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private native nativeSetIsLongpressEnabled(Z)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method private setAttached(Z)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->this$0:Lorg/mozilla/geckoview/PanZoomController;

    .line 2
    .line 3
    if-eqz p1, :cond_0

    .line 4
    .line 5
    const/4 p1, 0x1

    .line 6
    invoke-static {v0, p1}, Lorg/mozilla/geckoview/PanZoomController;->b(Lorg/mozilla/geckoview/PanZoomController;Z)V

    .line 7
    .line 8
    .line 9
    iget-object p0, p0, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->this$0:Lorg/mozilla/geckoview/PanZoomController;

    .line 10
    .line 11
    invoke-static {p0}, Lorg/mozilla/geckoview/PanZoomController;->d(Lorg/mozilla/geckoview/PanZoomController;)V

    .line 12
    .line 13
    .line 14
    return-void

    .line 15
    :cond_0
    invoke-static {v0}, Lorg/mozilla/geckoview/PanZoomController;->a(Lorg/mozilla/geckoview/PanZoomController;)Z

    .line 16
    .line 17
    .line 18
    move-result p1

    .line 19
    if-eqz p1, :cond_1

    .line 20
    .line 21
    iget-object p1, p0, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->this$0:Lorg/mozilla/geckoview/PanZoomController;

    .line 22
    .line 23
    const/4 v0, 0x0

    .line 24
    invoke-static {p1, v0}, Lorg/mozilla/geckoview/PanZoomController;->b(Lorg/mozilla/geckoview/PanZoomController;Z)V

    .line 25
    .line 26
    .line 27
    iget-object p0, p0, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->this$0:Lorg/mozilla/geckoview/PanZoomController;

    .line 28
    .line 29
    invoke-static {p0}, Lorg/mozilla/geckoview/PanZoomController;->c(Lorg/mozilla/geckoview/PanZoomController;)V

    .line 30
    .line 31
    .line 32
    :cond_1
    return-void
.end method

.method private synthesizeNativeMouseEvent(IIII)V
    .locals 10
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->this$0:Lorg/mozilla/geckoview/PanZoomController;

    .line 2
    .line 3
    const-wide/16 v6, 0x0

    .line 4
    .line 5
    const/4 v8, 0x0

    .line 6
    const/16 v1, 0x2002

    .line 7
    .line 8
    const v2, 0x186a0

    .line 9
    .line 10
    .line 11
    move v3, p1

    .line 12
    move v4, p2

    .line 13
    move v5, p3

    .line 14
    move v9, p4

    .line 15
    invoke-static/range {v0 .. v9}, Lorg/mozilla/geckoview/PanZoomController;->e(Lorg/mozilla/geckoview/PanZoomController;IIIIIDII)V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method private synthesizeNativeTouchPoint(IIIIDI)V
    .locals 11
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    const v0, 0x186a0

    .line 2
    .line 3
    .line 4
    if-eq p1, v0, :cond_0

    .line 5
    .line 6
    iget-object v1, p0, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->this$0:Lorg/mozilla/geckoview/PanZoomController;

    .line 7
    .line 8
    const/16 v2, 0x1002

    .line 9
    .line 10
    const/4 v10, 0x0

    .line 11
    move v3, p1

    .line 12
    move v4, p2

    .line 13
    move v5, p3

    .line 14
    move v6, p4

    .line 15
    move-wide/from16 v7, p5

    .line 16
    .line 17
    move/from16 v9, p7

    .line 18
    .line 19
    invoke-static/range {v1 .. v10}, Lorg/mozilla/geckoview/PanZoomController;->e(Lorg/mozilla/geckoview/PanZoomController;IIIIIDII)V

    .line 20
    .line 21
    .line 22
    return-void

    .line 23
    :cond_0
    const-string p0, "Pointer ID reserved for mouse"

    .line 24
    .line 25
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    return-void
.end method


# virtual methods
.method public disposeNative()V
    .locals 0

    .line 1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    .line 4
    .line 5
    .line 6
    throw p0
.end method
