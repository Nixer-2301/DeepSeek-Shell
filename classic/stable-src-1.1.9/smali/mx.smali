.class public final Lmx;
.super Landroid/view/View$DragShadowBuilder;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Landroid/graphics/Bitmap;


# direct methods
.method public constructor <init>(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroid/view/View$DragShadowBuilder;-><init>()V

    .line 2
    .line 3
    .line 4
    if-eqz p1, :cond_0

    .line 5
    .line 6
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-lez v0, :cond_0

    .line 11
    .line 12
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    if-lez v0, :cond_0

    .line 17
    .line 18
    iput-object p1, p0, Lmx;->a:Landroid/graphics/Bitmap;

    .line 19
    .line 20
    return-void

    .line 21
    :cond_0
    const/4 p1, 0x0

    .line 22
    iput-object p1, p0, Lmx;->a:Landroid/graphics/Bitmap;

    .line 23
    .line 24
    return-void
.end method


# virtual methods
.method public final onDrawShadow(Landroid/graphics/Canvas;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lmx;->a:Landroid/graphics/Bitmap;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    invoke-super {p0, p1}, Landroid/view/View$DragShadowBuilder;->onDrawShadow(Landroid/graphics/Canvas;)V

    .line 6
    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    const/4 p0, 0x0

    .line 10
    const/4 v1, 0x0

    .line 11
    invoke-virtual {p1, v0, v1, v1, p0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public final onProvideShadowMetrics(Landroid/graphics/Point;Landroid/graphics/Point;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lmx;->a:Landroid/graphics/Bitmap;

    .line 2
    .line 3
    if-nez v0, :cond_4

    .line 4
    .line 5
    invoke-super {p0, p1, p2}, Landroid/view/View$DragShadowBuilder;->onProvideShadowMetrics(Landroid/graphics/Point;Landroid/graphics/Point;)V

    .line 6
    .line 7
    .line 8
    iget p0, p1, Landroid/graphics/Point;->x:I

    .line 9
    .line 10
    if-lez p0, :cond_0

    .line 11
    .line 12
    iget p0, p1, Landroid/graphics/Point;->y:I

    .line 13
    .line 14
    if-gtz p0, :cond_1

    .line 15
    .line 16
    :cond_0
    const/4 p0, 0x1

    .line 17
    invoke-virtual {p1, p0, p0}, Landroid/graphics/Point;->set(II)V

    .line 18
    .line 19
    .line 20
    :cond_1
    iget p0, p2, Landroid/graphics/Point;->x:I

    .line 21
    .line 22
    if-ltz p0, :cond_3

    .line 23
    .line 24
    iget p0, p2, Landroid/graphics/Point;->y:I

    .line 25
    .line 26
    if-gez p0, :cond_2

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_2
    return-void

    .line 30
    :cond_3
    :goto_0
    const/4 p0, 0x0

    .line 31
    invoke-virtual {p2, p0, p0}, Landroid/graphics/Point;->set(II)V

    .line 32
    .line 33
    .line 34
    return-void

    .line 35
    :cond_4
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    .line 36
    .line 37
    .line 38
    move-result p0

    .line 39
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    .line 40
    .line 41
    .line 42
    move-result p2

    .line 43
    invoke-virtual {p1, p0, p2}, Landroid/graphics/Point;->set(II)V

    .line 44
    .line 45
    .line 46
    return-void
.end method
