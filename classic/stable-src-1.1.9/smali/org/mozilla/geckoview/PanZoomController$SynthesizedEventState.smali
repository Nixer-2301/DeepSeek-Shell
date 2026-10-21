.class Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/PanZoomController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SynthesizedEventState"
.end annotation


# instance fields
.field public downTime:J

.field public final pointers:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/geckoview/PanZoomController$PointerInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/ArrayList;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public addPointer(II)I
    .locals 2

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;-><init>(I)V

    .line 5
    .line 6
    .line 7
    iput p1, v0, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->pointerId:I

    .line 8
    .line 9
    iput p2, v0, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->source:I

    .line 10
    .line 11
    iget-object p1, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    iget-object p0, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    .line 17
    .line 18
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 19
    .line 20
    .line 21
    move-result p0

    .line 22
    add-int/lit8 p0, p0, -0x1

    .line 23
    .line 24
    return p0
.end method

.method public getPointerButtonState(I)I
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    move v1, v0

    .line 3
    :goto_0
    iget-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 6
    .line 7
    .line 8
    move-result v2

    .line 9
    if-ge v1, v2, :cond_1

    .line 10
    .line 11
    iget-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    check-cast v2, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;

    .line 18
    .line 19
    iget v2, v2, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->source:I

    .line 20
    .line 21
    if-ne v2, p1, :cond_0

    .line 22
    .line 23
    iget-object p0, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    .line 24
    .line 25
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    check-cast p0, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;

    .line 30
    .line 31
    iget p0, p0, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->buttonState:I

    .line 32
    .line 33
    return p0

    .line 34
    :cond_0
    add-int/lit8 v1, v1, 0x1

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_1
    return v0
.end method

.method public getPointerCoords(I)[Landroid/view/MotionEvent$PointerCoords;
    .locals 5

    .line 1
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->getPointerCount(I)I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    new-array v0, v0, [Landroid/view/MotionEvent$PointerCoords;

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    move v2, v1

    .line 9
    :goto_0
    iget-object v3, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    .line 10
    .line 11
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 12
    .line 13
    .line 14
    move-result v3

    .line 15
    if-ge v1, v3, :cond_1

    .line 16
    .line 17
    iget-object v3, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    .line 18
    .line 19
    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v3

    .line 23
    check-cast v3, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;

    .line 24
    .line 25
    iget v3, v3, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->source:I

    .line 26
    .line 27
    if-ne v3, p1, :cond_0

    .line 28
    .line 29
    add-int/lit8 v3, v2, 0x1

    .line 30
    .line 31
    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    .line 32
    .line 33
    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v4

    .line 37
    check-cast v4, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;

    .line 38
    .line 39
    invoke-virtual {v4}, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->getCoords()Landroid/view/MotionEvent$PointerCoords;

    .line 40
    .line 41
    .line 42
    move-result-object v4

    .line 43
    aput-object v4, v0, v2

    .line 44
    .line 45
    move v2, v3

    .line 46
    :cond_0
    add-int/lit8 v1, v1, 0x1

    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_1
    return-object v0
.end method

.method public getPointerCount(I)I
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    move v1, v0

    .line 3
    :goto_0
    iget-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 6
    .line 7
    .line 8
    move-result v2

    .line 9
    if-ge v0, v2, :cond_1

    .line 10
    .line 11
    iget-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    check-cast v2, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;

    .line 18
    .line 19
    iget v2, v2, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->source:I

    .line 20
    .line 21
    if-ne v2, p1, :cond_0

    .line 22
    .line 23
    add-int/lit8 v1, v1, 0x1

    .line 24
    .line 25
    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_1
    return v1
.end method

.method public getPointerIndex(I)I
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    :goto_0
    iget-object v1, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    .line 3
    .line 4
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 5
    .line 6
    .line 7
    move-result v1

    .line 8
    if-ge v0, v1, :cond_1

    .line 9
    .line 10
    iget-object v1, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    .line 11
    .line 12
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    check-cast v1, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;

    .line 17
    .line 18
    iget v1, v1, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->pointerId:I

    .line 19
    .line 20
    if-ne v1, p1, :cond_0

    .line 21
    .line 22
    return v0

    .line 23
    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_1
    const/4 p0, -0x1

    .line 27
    return p0
.end method

.method public getPointerProperties(I)[Landroid/view/MotionEvent$PointerProperties;
    .locals 5

    .line 1
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->getPointerCount(I)I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    new-array v0, v0, [Landroid/view/MotionEvent$PointerProperties;

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    move v2, v1

    .line 9
    :goto_0
    iget-object v3, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    .line 10
    .line 11
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 12
    .line 13
    .line 14
    move-result v3

    .line 15
    if-ge v1, v3, :cond_3

    .line 16
    .line 17
    iget-object v3, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    .line 18
    .line 19
    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v3

    .line 23
    check-cast v3, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;

    .line 24
    .line 25
    iget v3, v3, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->source:I

    .line 26
    .line 27
    if-ne v3, p1, :cond_2

    .line 28
    .line 29
    new-instance v3, Landroid/view/MotionEvent$PointerProperties;

    .line 30
    .line 31
    invoke-direct {v3}, Landroid/view/MotionEvent$PointerProperties;-><init>()V

    .line 32
    .line 33
    .line 34
    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    .line 35
    .line 36
    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v4

    .line 40
    check-cast v4, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;

    .line 41
    .line 42
    iget v4, v4, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->pointerId:I

    .line 43
    .line 44
    iput v4, v3, Landroid/view/MotionEvent$PointerProperties;->id:I

    .line 45
    .line 46
    const/16 v4, 0x1002

    .line 47
    .line 48
    if-eq p1, v4, :cond_1

    .line 49
    .line 50
    const/16 v4, 0x2002

    .line 51
    .line 52
    if-eq p1, v4, :cond_0

    .line 53
    .line 54
    goto :goto_1

    .line 55
    :cond_0
    const/4 v4, 0x3

    .line 56
    iput v4, v3, Landroid/view/MotionEvent$PointerProperties;->toolType:I

    .line 57
    .line 58
    goto :goto_1

    .line 59
    :cond_1
    const/4 v4, 0x1

    .line 60
    iput v4, v3, Landroid/view/MotionEvent$PointerProperties;->toolType:I

    .line 61
    .line 62
    :goto_1
    add-int/lit8 v4, v2, 0x1

    .line 63
    .line 64
    aput-object v3, v0, v2

    .line 65
    .line 66
    move v2, v4

    .line 67
    :cond_2
    add-int/lit8 v1, v1, 0x1

    .line 68
    .line 69
    goto :goto_0

    .line 70
    :cond_3
    return-object v0
.end method
