.class public final Lorg/mozilla/geckoview/OverscrollEdgeEffect;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field static final AXIS_X:I = 0x0

.field static final AXIS_Y:I = 0x1

.field private static final BOTTOM:I = 0x1

.field private static final LEFT:I = 0x2

.field private static final RIGHT:I = 0x3

.field private static final TOP:I

.field private static sPaintField:Ljava/lang/reflect/Field;


# instance fields
.field private final mEdges:[Landroid/widget/EdgeEffect;

.field private mHeight:I

.field private mInvalidationCallback:Ljava/lang/Runnable;

.field private mSession:Lorg/mozilla/geckoview/GeckoSession;

.field private mWidth:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x4

    .line 5
    new-array v0, v0, [Landroid/widget/EdgeEffect;

    .line 6
    .line 7
    iput-object v0, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    .line 8
    .line 9
    return-void
.end method

.method private static draw(Landroid/widget/EdgeEffect;Landroid/graphics/Canvas;FFF)Z
    .locals 1

    .line 140
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 141
    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 142
    invoke-virtual {p1, p4}, Landroid/graphics/Canvas;->rotate(F)V

    .line 143
    invoke-virtual {p0, p1}, Landroid/widget/EdgeEffect;->draw(Landroid/graphics/Canvas;)Z

    move-result p0

    .line 144
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return p0
.end method

.method private getEdgeForAxisAndSide(IF)Landroid/widget/EdgeEffect;
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x1

    .line 3
    if-ne p1, v1, :cond_1

    .line 4
    .line 5
    cmpg-float p1, p2, v0

    .line 6
    .line 7
    iget-object p0, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    .line 8
    .line 9
    if-gez p1, :cond_0

    .line 10
    .line 11
    const/4 p1, 0x0

    .line 12
    aget-object p0, p0, p1

    .line 13
    .line 14
    return-object p0

    .line 15
    :cond_0
    aget-object p0, p0, v1

    .line 16
    .line 17
    return-object p0

    .line 18
    :cond_1
    cmpg-float p1, p2, v0

    .line 19
    .line 20
    iget-object p0, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    .line 21
    .line 22
    if-gez p1, :cond_2

    .line 23
    .line 24
    const/4 p1, 0x2

    .line 25
    aget-object p0, p0, p1

    .line 26
    .line 27
    return-object p0

    .line 28
    :cond_2
    const/4 p1, 0x3

    .line 29
    aget-object p0, p0, p1

    .line 30
    .line 31
    return-object p0
.end method

.method private setBlendMode(Landroid/widget/EdgeEffect;)V
    .locals 1
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "DiscouragedPrivateApi"
        }
    .end annotation

    .line 1
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v0, 0x1d

    .line 4
    .line 5
    if-ge p0, v0, :cond_1

    .line 6
    .line 7
    sget-object p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->sPaintField:Ljava/lang/reflect/Field;

    .line 8
    .line 9
    if-nez p0, :cond_0

    .line 10
    .line 11
    :try_start_0
    const-class p0, Landroid/widget/EdgeEffect;

    .line 12
    .line 13
    const-string v0, "mPaint"

    .line 14
    .line 15
    invoke-virtual {p0, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    sput-object p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->sPaintField:Ljava/lang/reflect/Field;

    .line 20
    .line 21
    const/4 v0, 0x1

    .line 22
    invoke-virtual {p0, v0}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    .line 23
    .line 24
    .line 25
    :cond_0
    :try_start_1
    sget-object p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->sPaintField:Ljava/lang/reflect/Field;

    .line 26
    .line 27
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    check-cast p0, Landroid/graphics/Paint;

    .line 32
    .line 33
    new-instance p1, Landroid/graphics/PorterDuffXfermode;

    .line 34
    .line 35
    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC:Landroid/graphics/PorterDuff$Mode;

    .line 36
    .line 37
    invoke-direct {p1, v0}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;
    :try_end_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_0

    .line 41
    .line 42
    .line 43
    :catch_0
    return-void

    .line 44
    :cond_1
    sget-object p0, Landroid/graphics/BlendMode;->SRC:Landroid/graphics/BlendMode;

    .line 45
    .line 46
    invoke-virtual {p1, p0}, Landroid/widget/EdgeEffect;->setBlendMode(Landroid/graphics/BlendMode;)V

    .line 47
    .line 48
    .line 49
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    goto/16 :goto_0

    .line 9
    .line 10
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    .line 11
    .line 12
    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 13
    .line 14
    .line 15
    iget-object v1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 16
    .line 17
    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->getSurfaceBounds(Landroid/graphics/Rect;)V

    .line 18
    .line 19
    .line 20
    iget-object v1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    .line 21
    .line 22
    const/4 v2, 0x0

    .line 23
    aget-object v1, v1, v2

    .line 24
    .line 25
    invoke-virtual {v1}, Landroid/widget/EdgeEffect;->isFinished()Z

    .line 26
    .line 27
    .line 28
    move-result v1

    .line 29
    if-nez v1, :cond_1

    .line 30
    .line 31
    iget-object v1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    .line 32
    .line 33
    aget-object v1, v1, v2

    .line 34
    .line 35
    iget v2, v0, Landroid/graphics/Rect;->left:I

    .line 36
    .line 37
    int-to-float v2, v2

    .line 38
    iget v3, v0, Landroid/graphics/Rect;->top:I

    .line 39
    .line 40
    int-to-float v3, v3

    .line 41
    const/4 v4, 0x0

    .line 42
    invoke-static {v1, p1, v2, v3, v4}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->draw(Landroid/widget/EdgeEffect;Landroid/graphics/Canvas;FFF)Z

    .line 43
    .line 44
    .line 45
    move-result v2

    .line 46
    :cond_1
    iget-object v1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    .line 47
    .line 48
    const/4 v3, 0x1

    .line 49
    aget-object v1, v1, v3

    .line 50
    .line 51
    invoke-virtual {v1}, Landroid/widget/EdgeEffect;->isFinished()Z

    .line 52
    .line 53
    .line 54
    move-result v1

    .line 55
    if-nez v1, :cond_2

    .line 56
    .line 57
    iget-object v1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    .line 58
    .line 59
    aget-object v1, v1, v3

    .line 60
    .line 61
    iget v3, v0, Landroid/graphics/Rect;->right:I

    .line 62
    .line 63
    int-to-float v3, v3

    .line 64
    iget v4, v0, Landroid/graphics/Rect;->bottom:I

    .line 65
    .line 66
    int-to-float v4, v4

    .line 67
    const/high16 v5, 0x43340000    # 180.0f

    .line 68
    .line 69
    invoke-static {v1, p1, v3, v4, v5}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->draw(Landroid/widget/EdgeEffect;Landroid/graphics/Canvas;FFF)Z

    .line 70
    .line 71
    .line 72
    move-result v1

    .line 73
    or-int/2addr v2, v1

    .line 74
    :cond_2
    iget-object v1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    .line 75
    .line 76
    const/4 v3, 0x2

    .line 77
    aget-object v1, v1, v3

    .line 78
    .line 79
    invoke-virtual {v1}, Landroid/widget/EdgeEffect;->isFinished()Z

    .line 80
    .line 81
    .line 82
    move-result v1

    .line 83
    if-nez v1, :cond_3

    .line 84
    .line 85
    iget-object v1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    .line 86
    .line 87
    aget-object v1, v1, v3

    .line 88
    .line 89
    iget v3, v0, Landroid/graphics/Rect;->left:I

    .line 90
    .line 91
    int-to-float v3, v3

    .line 92
    iget v4, v0, Landroid/graphics/Rect;->bottom:I

    .line 93
    .line 94
    int-to-float v4, v4

    .line 95
    const/high16 v5, 0x43870000    # 270.0f

    .line 96
    .line 97
    invoke-static {v1, p1, v3, v4, v5}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->draw(Landroid/widget/EdgeEffect;Landroid/graphics/Canvas;FFF)Z

    .line 98
    .line 99
    .line 100
    move-result v1

    .line 101
    or-int/2addr v2, v1

    .line 102
    :cond_3
    iget-object v1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    .line 103
    .line 104
    const/4 v3, 0x3

    .line 105
    aget-object v1, v1, v3

    .line 106
    .line 107
    invoke-virtual {v1}, Landroid/widget/EdgeEffect;->isFinished()Z

    .line 108
    .line 109
    .line 110
    move-result v1

    .line 111
    if-nez v1, :cond_4

    .line 112
    .line 113
    iget-object v1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    .line 114
    .line 115
    aget-object v1, v1, v3

    .line 116
    .line 117
    iget v3, v0, Landroid/graphics/Rect;->right:I

    .line 118
    .line 119
    int-to-float v3, v3

    .line 120
    iget v0, v0, Landroid/graphics/Rect;->top:I

    .line 121
    .line 122
    int-to-float v0, v0

    .line 123
    const/high16 v4, 0x42b40000    # 90.0f

    .line 124
    .line 125
    invoke-static {v1, p1, v3, v0, v4}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->draw(Landroid/widget/EdgeEffect;Landroid/graphics/Canvas;FFF)Z

    .line 126
    .line 127
    .line 128
    move-result p1

    .line 129
    or-int/2addr v2, p1

    .line 130
    :cond_4
    if-eqz v2, :cond_5

    .line 131
    .line 132
    iget-object p0, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mInvalidationCallback:Ljava/lang/Runnable;

    .line 133
    .line 134
    if-eqz p0, :cond_5

    .line 135
    .line 136
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 137
    .line 138
    .line 139
    :cond_5
    :goto_0
    return-void
.end method

.method public getInvalidationCallback()Ljava/lang/Runnable;
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mInvalidationCallback:Ljava/lang/Runnable;

    .line 5
    .line 6
    return-object p0
.end method

.method public setDistance(FI)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    cmpl-float v0, p1, v0

    .line 3
    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    goto :goto_1

    .line 7
    :cond_0
    float-to-int v0, p1

    .line 8
    int-to-float v0, v0

    .line 9
    invoke-direct {p0, p2, v0}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->getEdgeForAxisAndSide(IF)Landroid/widget/EdgeEffect;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    if-nez p2, :cond_1

    .line 14
    .line 15
    iget p2, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mWidth:I

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_1
    iget p2, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mHeight:I

    .line 19
    .line 20
    :goto_0
    int-to-float p2, p2

    .line 21
    div-float/2addr p1, p2

    .line 22
    invoke-virtual {v0, p1}, Landroid/widget/EdgeEffect;->onPull(F)V

    .line 23
    .line 24
    .line 25
    iget-object p0, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mInvalidationCallback:Ljava/lang/Runnable;

    .line 26
    .line 27
    if-eqz p0, :cond_2

    .line 28
    .line 29
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 30
    .line 31
    .line 32
    :cond_2
    :goto_1
    return-void
.end method

.method public setInvalidationCallback(Ljava/lang/Runnable;)V
    .locals 0

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mInvalidationCallback:Ljava/lang/Runnable;

    .line 5
    .line 6
    return-void
.end method

.method public setSession(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    return-void
.end method

.method public setSize(II)V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    aget-object v0, v0, v1

    .line 5
    .line 6
    invoke-virtual {v0, p2, p1}, Landroid/widget/EdgeEffect;->setSize(II)V

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    .line 10
    .line 11
    const/4 v1, 0x3

    .line 12
    aget-object v0, v0, v1

    .line 13
    .line 14
    invoke-virtual {v0, p2, p1}, Landroid/widget/EdgeEffect;->setSize(II)V

    .line 15
    .line 16
    .line 17
    iget-object v0, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    .line 18
    .line 19
    const/4 v1, 0x0

    .line 20
    aget-object v0, v0, v1

    .line 21
    .line 22
    invoke-virtual {v0, p1, p2}, Landroid/widget/EdgeEffect;->setSize(II)V

    .line 23
    .line 24
    .line 25
    iget-object v0, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    .line 26
    .line 27
    const/4 v1, 0x1

    .line 28
    aget-object v0, v0, v1

    .line 29
    .line 30
    invoke-virtual {v0, p1, p2}, Landroid/widget/EdgeEffect;->setSize(II)V

    .line 31
    .line 32
    .line 33
    iput p1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mWidth:I

    .line 34
    .line 35
    iput p2, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mHeight:I

    .line 36
    .line 37
    return-void
.end method

.method public setTheme(Landroid/content/Context;)V
    .locals 4

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    :goto_0
    iget-object v1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    .line 6
    .line 7
    array-length v1, v1

    .line 8
    if-ge v0, v1, :cond_2

    .line 9
    .line 10
    new-instance v1, Landroid/widget/EdgeEffect;

    .line 11
    .line 12
    invoke-direct {v1, p1}, Landroid/widget/EdgeEffect;-><init>(Landroid/content/Context;)V

    .line 13
    .line 14
    .line 15
    iget v2, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mWidth:I

    .line 16
    .line 17
    if-nez v2, :cond_0

    .line 18
    .line 19
    iget v3, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mHeight:I

    .line 20
    .line 21
    if-eqz v3, :cond_1

    .line 22
    .line 23
    :cond_0
    iget v3, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mHeight:I

    .line 24
    .line 25
    invoke-virtual {v1, v2, v3}, Landroid/widget/EdgeEffect;->setSize(II)V

    .line 26
    .line 27
    .line 28
    :cond_1
    invoke-direct {p0, v1}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setBlendMode(Landroid/widget/EdgeEffect;)V

    .line 29
    .line 30
    .line 31
    iget-object v2, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    .line 32
    .line 33
    aput-object v1, v2, v0

    .line 34
    .line 35
    add-int/lit8 v0, v0, 0x1

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_2
    return-void
.end method

.method public setVelocity(FI)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    cmpl-float v0, p1, v0

    .line 3
    .line 4
    if-nez v0, :cond_1

    .line 5
    .line 6
    iget-object p1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    .line 7
    .line 8
    const/4 v0, 0x1

    .line 9
    if-ne p2, v0, :cond_0

    .line 10
    .line 11
    const/4 p2, 0x0

    .line 12
    aget-object p1, p1, p2

    .line 13
    .line 14
    invoke-virtual {p1}, Landroid/widget/EdgeEffect;->onRelease()V

    .line 15
    .line 16
    .line 17
    iget-object p1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    .line 18
    .line 19
    aget-object p1, p1, v0

    .line 20
    .line 21
    invoke-virtual {p1}, Landroid/widget/EdgeEffect;->onRelease()V

    .line 22
    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_0
    const/4 p2, 0x2

    .line 26
    aget-object p1, p1, p2

    .line 27
    .line 28
    invoke-virtual {p1}, Landroid/widget/EdgeEffect;->onRelease()V

    .line 29
    .line 30
    .line 31
    iget-object p1, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mEdges:[Landroid/widget/EdgeEffect;

    .line 32
    .line 33
    const/4 p2, 0x3

    .line 34
    aget-object p1, p1, p2

    .line 35
    .line 36
    invoke-virtual {p1}, Landroid/widget/EdgeEffect;->onRelease()V

    .line 37
    .line 38
    .line 39
    :goto_0
    iget-object p0, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mInvalidationCallback:Ljava/lang/Runnable;

    .line 40
    .line 41
    if-eqz p0, :cond_3

    .line 42
    .line 43
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 44
    .line 45
    .line 46
    return-void

    .line 47
    :cond_1
    invoke-direct {p0, p2, p1}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->getEdgeForAxisAndSide(IF)Landroid/widget/EdgeEffect;

    .line 48
    .line 49
    .line 50
    move-result-object p2

    .line 51
    invoke-virtual {p2}, Landroid/widget/EdgeEffect;->isFinished()Z

    .line 52
    .line 53
    .line 54
    move-result v0

    .line 55
    if-nez v0, :cond_2

    .line 56
    .line 57
    invoke-virtual {p2}, Landroid/widget/EdgeEffect;->onRelease()V

    .line 58
    .line 59
    .line 60
    goto :goto_1

    .line 61
    :cond_2
    float-to-int p1, p1

    .line 62
    invoke-virtual {p2, p1}, Landroid/widget/EdgeEffect;->onAbsorb(I)V

    .line 63
    .line 64
    .line 65
    :goto_1
    iget-object p0, p0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->mInvalidationCallback:Ljava/lang/Runnable;

    .line 66
    .line 67
    if-eqz p0, :cond_3

    .line 68
    .line 69
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 70
    .line 71
    .line 72
    :cond_3
    return-void
.end method
