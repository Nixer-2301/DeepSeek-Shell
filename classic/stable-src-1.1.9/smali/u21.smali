.class public final Lu21;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final w:Lfv;


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public d:[F

.field public e:[F

.field public f:[F

.field public g:[F

.field public h:[I

.field public i:[I

.field public j:[I

.field public k:I

.field public l:Landroid/view/VelocityTracker;

.field public final m:F

.field public n:F

.field public final o:I

.field public p:I

.field public final q:Landroid/widget/OverScroller;

.field public final r:Landroidx/drawerlayout/widget/a;

.field public s:Landroid/view/View;

.field public t:Z

.field public final u:Landroidx/drawerlayout/widget/DrawerLayout;

.field public final v:Lua;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lfv;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Lfv;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Lu21;->w:Lfv;

    .line 8
    .line 9
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroidx/drawerlayout/widget/DrawerLayout;Landroidx/drawerlayout/widget/a;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, -0x1

    .line 5
    iput v0, p0, Lu21;->c:I

    .line 6
    .line 7
    new-instance v0, Lua;

    .line 8
    .line 9
    const/16 v1, 0xd

    .line 10
    .line 11
    invoke-direct {v0, p0, v1}, Lua;-><init>(Ljava/lang/Object;I)V

    .line 12
    .line 13
    .line 14
    iput-object v0, p0, Lu21;->v:Lua;

    .line 15
    .line 16
    iput-object p2, p0, Lu21;->u:Landroidx/drawerlayout/widget/DrawerLayout;

    .line 17
    .line 18
    iput-object p3, p0, Lu21;->r:Landroidx/drawerlayout/widget/a;

    .line 19
    .line 20
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    .line 21
    .line 22
    .line 23
    move-result-object p2

    .line 24
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 25
    .line 26
    .line 27
    move-result-object p3

    .line 28
    invoke-virtual {p3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 29
    .line 30
    .line 31
    move-result-object p3

    .line 32
    iget p3, p3, Landroid/util/DisplayMetrics;->density:F

    .line 33
    .line 34
    const/high16 v0, 0x41a00000    # 20.0f

    .line 35
    .line 36
    mul-float/2addr p3, v0

    .line 37
    const/high16 v0, 0x3f000000    # 0.5f

    .line 38
    .line 39
    add-float/2addr p3, v0

    .line 40
    float-to-int p3, p3

    .line 41
    iput p3, p0, Lu21;->o:I

    .line 42
    .line 43
    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    .line 44
    .line 45
    .line 46
    move-result p3

    .line 47
    iput p3, p0, Lu21;->b:I

    .line 48
    .line 49
    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    .line 50
    .line 51
    .line 52
    move-result p3

    .line 53
    int-to-float p3, p3

    .line 54
    iput p3, p0, Lu21;->m:F

    .line 55
    .line 56
    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    .line 57
    .line 58
    .line 59
    move-result p2

    .line 60
    int-to-float p2, p2

    .line 61
    iput p2, p0, Lu21;->n:F

    .line 62
    .line 63
    new-instance p2, Landroid/widget/OverScroller;

    .line 64
    .line 65
    sget-object p3, Lu21;->w:Lfv;

    .line 66
    .line 67
    invoke-direct {p2, p1, p3}, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    .line 68
    .line 69
    .line 70
    iput-object p2, p0, Lu21;->q:Landroid/widget/OverScroller;

    .line 71
    .line 72
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    .line 1
    const/4 v0, -0x1

    .line 2
    iput v0, p0, Lu21;->c:I

    .line 3
    .line 4
    iget-object v0, p0, Lu21;->d:[F

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    goto :goto_0

    .line 9
    :cond_0
    const/4 v1, 0x0

    .line 10
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 11
    .line 12
    .line 13
    iget-object v0, p0, Lu21;->e:[F

    .line 14
    .line 15
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 16
    .line 17
    .line 18
    iget-object v0, p0, Lu21;->f:[F

    .line 19
    .line 20
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 21
    .line 22
    .line 23
    iget-object v0, p0, Lu21;->g:[F

    .line 24
    .line 25
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 26
    .line 27
    .line 28
    iget-object v0, p0, Lu21;->h:[I

    .line 29
    .line 30
    const/4 v1, 0x0

    .line 31
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    .line 32
    .line 33
    .line 34
    iget-object v0, p0, Lu21;->i:[I

    .line 35
    .line 36
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    .line 37
    .line 38
    .line 39
    iget-object v0, p0, Lu21;->j:[I

    .line 40
    .line 41
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    .line 42
    .line 43
    .line 44
    iput v1, p0, Lu21;->k:I

    .line 45
    .line 46
    :goto_0
    iget-object v0, p0, Lu21;->l:Landroid/view/VelocityTracker;

    .line 47
    .line 48
    if-eqz v0, :cond_1

    .line 49
    .line 50
    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 51
    .line 52
    .line 53
    const/4 v0, 0x0

    .line 54
    iput-object v0, p0, Lu21;->l:Landroid/view/VelocityTracker;

    .line 55
    .line 56
    :cond_1
    return-void
.end method

.method public final b(Landroid/view/View;I)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v1, p0, Lu21;->u:Landroidx/drawerlayout/widget/DrawerLayout;

    .line 6
    .line 7
    if-ne v0, v1, :cond_2

    .line 8
    .line 9
    iput-object p1, p0, Lu21;->s:Landroid/view/View;

    .line 10
    .line 11
    iput p2, p0, Lu21;->c:I

    .line 12
    .line 13
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    check-cast p1, Landroidx/drawerlayout/widget/DrawerLayout$LayoutParams;

    .line 18
    .line 19
    const/4 p2, 0x0

    .line 20
    iput-boolean p2, p1, Landroidx/drawerlayout/widget/DrawerLayout$LayoutParams;->c:Z

    .line 21
    .line 22
    iget-object p1, p0, Lu21;->r:Landroidx/drawerlayout/widget/a;

    .line 23
    .line 24
    iget-object p2, p1, Landroidx/drawerlayout/widget/a;->d:Landroidx/drawerlayout/widget/DrawerLayout;

    .line 25
    .line 26
    iget p1, p1, Landroidx/drawerlayout/widget/a;->a:I

    .line 27
    .line 28
    const/4 v0, 0x3

    .line 29
    if-ne p1, v0, :cond_0

    .line 30
    .line 31
    const/4 v0, 0x5

    .line 32
    :cond_0
    invoke-virtual {p2, v0}, Landroidx/drawerlayout/widget/DrawerLayout;->d(I)Landroid/view/View;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    if-eqz p1, :cond_1

    .line 37
    .line 38
    invoke-virtual {p2, p1}, Landroidx/drawerlayout/widget/DrawerLayout;->b(Landroid/view/View;)V

    .line 39
    .line 40
    .line 41
    :cond_1
    const/4 p1, 0x1

    .line 42
    invoke-virtual {p0, p1}, Lu21;->q(I)V

    .line 43
    .line 44
    .line 45
    return-void

    .line 46
    :cond_2
    const-string p0, "captureChildView: parameter must be a descendant of the ViewDragHelper\'s tracked parent view ("

    .line 47
    .line 48
    const-string p1, ")"

    .line 49
    .line 50
    invoke-static {v1, p0, p1}, Lky0;->b(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 51
    .line 52
    .line 53
    return-void
.end method

.method public final c(FFII)Z
    .locals 2

    .line 1
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    .line 6
    .line 7
    .line 8
    move-result p2

    .line 9
    iget-object v0, p0, Lu21;->h:[I

    .line 10
    .line 11
    aget v0, v0, p3

    .line 12
    .line 13
    and-int/2addr v0, p4

    .line 14
    if-ne v0, p4, :cond_1

    .line 15
    .line 16
    iget v0, p0, Lu21;->p:I

    .line 17
    .line 18
    and-int/2addr v0, p4

    .line 19
    if-eqz v0, :cond_1

    .line 20
    .line 21
    iget-object v0, p0, Lu21;->j:[I

    .line 22
    .line 23
    aget v0, v0, p3

    .line 24
    .line 25
    and-int/2addr v0, p4

    .line 26
    if-eq v0, p4, :cond_1

    .line 27
    .line 28
    iget-object v0, p0, Lu21;->i:[I

    .line 29
    .line 30
    aget p3, v0, p3

    .line 31
    .line 32
    and-int v0, p3, p4

    .line 33
    .line 34
    if-eq v0, p4, :cond_1

    .line 35
    .line 36
    iget p0, p0, Lu21;->b:I

    .line 37
    .line 38
    int-to-float v0, p0

    .line 39
    cmpg-float v1, p1, v0

    .line 40
    .line 41
    if-gtz v1, :cond_0

    .line 42
    .line 43
    cmpg-float p2, p2, v0

    .line 44
    .line 45
    if-gtz p2, :cond_0

    .line 46
    .line 47
    goto :goto_0

    .line 48
    :cond_0
    and-int p2, p3, p4

    .line 49
    .line 50
    if-nez p2, :cond_1

    .line 51
    .line 52
    int-to-float p0, p0

    .line 53
    cmpl-float p0, p1, p0

    .line 54
    .line 55
    if-lez p0, :cond_1

    .line 56
    .line 57
    const/4 p0, 0x1

    .line 58
    return p0

    .line 59
    :cond_1
    :goto_0
    const/4 p0, 0x0

    .line 60
    return p0
.end method

.method public final d(Landroid/view/View;F)Z
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p1, :cond_0

    .line 3
    .line 4
    goto :goto_2

    .line 5
    :cond_0
    invoke-static {p1}, Landroidx/drawerlayout/widget/DrawerLayout;->i(Landroid/view/View;)Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    if-eqz v1, :cond_1

    .line 10
    .line 11
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    .line 12
    .line 13
    .line 14
    move-result p1

    .line 15
    goto :goto_0

    .line 16
    :cond_1
    move p1, v0

    .line 17
    :goto_0
    const/4 v1, 0x1

    .line 18
    if-lez p1, :cond_2

    .line 19
    .line 20
    move p1, v1

    .line 21
    goto :goto_1

    .line 22
    :cond_2
    move p1, v0

    .line 23
    :goto_1
    if-eqz p1, :cond_3

    .line 24
    .line 25
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    .line 26
    .line 27
    .line 28
    move-result p1

    .line 29
    iget p0, p0, Lu21;->b:I

    .line 30
    .line 31
    int-to-float p0, p0

    .line 32
    cmpl-float p0, p1, p0

    .line 33
    .line 34
    if-lez p0, :cond_3

    .line 35
    .line 36
    return v1

    .line 37
    :cond_3
    :goto_2
    return v0
.end method

.method public final e(I)V
    .locals 4

    .line 1
    iget-object v0, p0, Lu21;->d:[F

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget v1, p0, Lu21;->k:I

    .line 6
    .line 7
    const/4 v2, 0x1

    .line 8
    shl-int/2addr v2, p1

    .line 9
    and-int v3, v1, v2

    .line 10
    .line 11
    if-eqz v3, :cond_0

    .line 12
    .line 13
    const/4 v3, 0x0

    .line 14
    aput v3, v0, p1

    .line 15
    .line 16
    iget-object v0, p0, Lu21;->e:[F

    .line 17
    .line 18
    aput v3, v0, p1

    .line 19
    .line 20
    iget-object v0, p0, Lu21;->f:[F

    .line 21
    .line 22
    aput v3, v0, p1

    .line 23
    .line 24
    iget-object v0, p0, Lu21;->g:[F

    .line 25
    .line 26
    aput v3, v0, p1

    .line 27
    .line 28
    iget-object v0, p0, Lu21;->h:[I

    .line 29
    .line 30
    const/4 v3, 0x0

    .line 31
    aput v3, v0, p1

    .line 32
    .line 33
    iget-object v0, p0, Lu21;->i:[I

    .line 34
    .line 35
    aput v3, v0, p1

    .line 36
    .line 37
    iget-object v0, p0, Lu21;->j:[I

    .line 38
    .line 39
    aput v3, v0, p1

    .line 40
    .line 41
    not-int p1, v2

    .line 42
    and-int/2addr p1, v1

    .line 43
    iput p1, p0, Lu21;->k:I

    .line 44
    .line 45
    :cond_0
    return-void
.end method

.method public final f(III)I
    .locals 3

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    const/4 p0, 0x0

    .line 4
    return p0

    .line 5
    :cond_0
    iget-object p0, p0, Lu21;->u:Landroidx/drawerlayout/widget/DrawerLayout;

    .line 6
    .line 7
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    div-int/lit8 v0, p0, 0x2

    .line 12
    .line 13
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    int-to-float v1, v1

    .line 18
    int-to-float p0, p0

    .line 19
    div-float/2addr v1, p0

    .line 20
    const/high16 p0, 0x3f800000    # 1.0f

    .line 21
    .line 22
    invoke-static {p0, v1}, Ljava/lang/Math;->min(FF)F

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    int-to-float v0, v0

    .line 27
    const/high16 v2, 0x3f000000    # 0.5f

    .line 28
    .line 29
    sub-float/2addr v1, v2

    .line 30
    const v2, 0x3ef1463b

    .line 31
    .line 32
    .line 33
    mul-float/2addr v1, v2

    .line 34
    float-to-double v1, v1

    .line 35
    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    .line 36
    .line 37
    .line 38
    move-result-wide v1

    .line 39
    double-to-float v1, v1

    .line 40
    mul-float/2addr v1, v0

    .line 41
    add-float/2addr v1, v0

    .line 42
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    .line 43
    .line 44
    .line 45
    move-result p2

    .line 46
    if-lez p2, :cond_1

    .line 47
    .line 48
    int-to-float p0, p2

    .line 49
    div-float/2addr v1, p0

    .line 50
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    .line 51
    .line 52
    .line 53
    move-result p0

    .line 54
    const/high16 p1, 0x447a0000    # 1000.0f

    .line 55
    .line 56
    mul-float/2addr p0, p1

    .line 57
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    .line 58
    .line 59
    .line 60
    move-result p0

    .line 61
    mul-int/lit8 p0, p0, 0x4

    .line 62
    .line 63
    goto :goto_0

    .line 64
    :cond_1
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    .line 65
    .line 66
    .line 67
    move-result p1

    .line 68
    int-to-float p1, p1

    .line 69
    int-to-float p2, p3

    .line 70
    div-float/2addr p1, p2

    .line 71
    add-float/2addr p1, p0

    .line 72
    const/high16 p0, 0x43800000    # 256.0f

    .line 73
    .line 74
    mul-float/2addr p1, p0

    .line 75
    float-to-int p0, p1

    .line 76
    :goto_0
    const/16 p1, 0x258

    .line 77
    .line 78
    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    .line 79
    .line 80
    .line 81
    move-result p0

    .line 82
    return p0
.end method

.method public final g()Z
    .locals 10

    .line 1
    iget v0, p0, Lu21;->a:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x2

    .line 5
    if-ne v0, v2, :cond_5

    .line 6
    .line 7
    iget-object v0, p0, Lu21;->q:Landroid/widget/OverScroller;

    .line 8
    .line 9
    invoke-virtual {v0}, Landroid/widget/OverScroller;->computeScrollOffset()Z

    .line 10
    .line 11
    .line 12
    move-result v3

    .line 13
    invoke-virtual {v0}, Landroid/widget/OverScroller;->getCurrX()I

    .line 14
    .line 15
    .line 16
    move-result v4

    .line 17
    invoke-virtual {v0}, Landroid/widget/OverScroller;->getCurrY()I

    .line 18
    .line 19
    .line 20
    move-result v5

    .line 21
    iget-object v6, p0, Lu21;->s:Landroid/view/View;

    .line 22
    .line 23
    invoke-virtual {v6}, Landroid/view/View;->getLeft()I

    .line 24
    .line 25
    .line 26
    move-result v6

    .line 27
    sub-int v6, v4, v6

    .line 28
    .line 29
    iget-object v7, p0, Lu21;->s:Landroid/view/View;

    .line 30
    .line 31
    invoke-virtual {v7}, Landroid/view/View;->getTop()I

    .line 32
    .line 33
    .line 34
    move-result v7

    .line 35
    sub-int v7, v5, v7

    .line 36
    .line 37
    if-eqz v6, :cond_0

    .line 38
    .line 39
    iget-object v8, p0, Lu21;->s:Landroid/view/View;

    .line 40
    .line 41
    sget-object v9, Lt21;->a:Ljava/util/WeakHashMap;

    .line 42
    .line 43
    invoke-virtual {v8, v6}, Landroid/view/View;->offsetLeftAndRight(I)V

    .line 44
    .line 45
    .line 46
    :cond_0
    if-eqz v7, :cond_1

    .line 47
    .line 48
    iget-object v8, p0, Lu21;->s:Landroid/view/View;

    .line 49
    .line 50
    sget-object v9, Lt21;->a:Ljava/util/WeakHashMap;

    .line 51
    .line 52
    invoke-virtual {v8, v7}, Landroid/view/View;->offsetTopAndBottom(I)V

    .line 53
    .line 54
    .line 55
    :cond_1
    if-nez v6, :cond_2

    .line 56
    .line 57
    if-eqz v7, :cond_3

    .line 58
    .line 59
    :cond_2
    iget-object v6, p0, Lu21;->r:Landroidx/drawerlayout/widget/a;

    .line 60
    .line 61
    iget-object v7, p0, Lu21;->s:Landroid/view/View;

    .line 62
    .line 63
    invoke-virtual {v6, v7, v4}, Landroidx/drawerlayout/widget/a;->b(Landroid/view/View;I)V

    .line 64
    .line 65
    .line 66
    :cond_3
    if-eqz v3, :cond_4

    .line 67
    .line 68
    invoke-virtual {v0}, Landroid/widget/OverScroller;->getFinalX()I

    .line 69
    .line 70
    .line 71
    move-result v6

    .line 72
    if-ne v4, v6, :cond_4

    .line 73
    .line 74
    invoke-virtual {v0}, Landroid/widget/OverScroller;->getFinalY()I

    .line 75
    .line 76
    .line 77
    move-result v4

    .line 78
    if-ne v5, v4, :cond_4

    .line 79
    .line 80
    invoke-virtual {v0}, Landroid/widget/OverScroller;->abortAnimation()V

    .line 81
    .line 82
    .line 83
    move v3, v1

    .line 84
    :cond_4
    if-nez v3, :cond_5

    .line 85
    .line 86
    iget-object v0, p0, Lu21;->u:Landroidx/drawerlayout/widget/DrawerLayout;

    .line 87
    .line 88
    iget-object v3, p0, Lu21;->v:Lua;

    .line 89
    .line 90
    invoke-virtual {v0, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 91
    .line 92
    .line 93
    :cond_5
    iget p0, p0, Lu21;->a:I

    .line 94
    .line 95
    if-ne p0, v2, :cond_6

    .line 96
    .line 97
    const/4 p0, 0x1

    .line 98
    return p0

    .line 99
    :cond_6
    return v1
.end method

.method public final h(F)V
    .locals 11

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lu21;->t:Z

    .line 3
    .line 4
    iget-object v1, p0, Lu21;->s:Landroid/view/View;

    .line 5
    .line 6
    iget-object v2, p0, Lu21;->r:Landroidx/drawerlayout/widget/a;

    .line 7
    .line 8
    iget-object v3, v2, Landroidx/drawerlayout/widget/a;->d:Landroidx/drawerlayout/widget/DrawerLayout;

    .line 9
    .line 10
    sget-object v4, Landroidx/drawerlayout/widget/DrawerLayout;->K:[I

    .line 11
    .line 12
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 13
    .line 14
    .line 15
    move-result-object v4

    .line 16
    check-cast v4, Landroidx/drawerlayout/widget/DrawerLayout$LayoutParams;

    .line 17
    .line 18
    iget v4, v4, Landroidx/drawerlayout/widget/DrawerLayout$LayoutParams;->b:F

    .line 19
    .line 20
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    .line 21
    .line 22
    .line 23
    move-result v5

    .line 24
    const/4 v6, 0x3

    .line 25
    invoke-virtual {v3, v1, v6}, Landroidx/drawerlayout/widget/DrawerLayout;->a(Landroid/view/View;I)Z

    .line 26
    .line 27
    .line 28
    move-result v6

    .line 29
    const/4 v7, 0x0

    .line 30
    const/high16 v8, 0x3f000000    # 0.5f

    .line 31
    .line 32
    const/4 v9, 0x0

    .line 33
    if-eqz v6, :cond_2

    .line 34
    .line 35
    cmpl-float p1, p1, v9

    .line 36
    .line 37
    if-gtz p1, :cond_1

    .line 38
    .line 39
    if-nez p1, :cond_0

    .line 40
    .line 41
    cmpl-float p1, v4, v8

    .line 42
    .line 43
    if-lez p1, :cond_0

    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_0
    neg-int p1, v5

    .line 47
    goto :goto_3

    .line 48
    :cond_1
    :goto_0
    move p1, v7

    .line 49
    goto :goto_3

    .line 50
    :cond_2
    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    .line 51
    .line 52
    .line 53
    move-result v6

    .line 54
    cmpg-float v10, p1, v9

    .line 55
    .line 56
    if-ltz v10, :cond_4

    .line 57
    .line 58
    cmpl-float p1, p1, v9

    .line 59
    .line 60
    if-nez p1, :cond_3

    .line 61
    .line 62
    cmpl-float p1, v4, v8

    .line 63
    .line 64
    if-lez p1, :cond_3

    .line 65
    .line 66
    goto :goto_2

    .line 67
    :cond_3
    :goto_1
    move p1, v6

    .line 68
    goto :goto_3

    .line 69
    :cond_4
    :goto_2
    sub-int/2addr v6, v5

    .line 70
    goto :goto_1

    .line 71
    :goto_3
    iget-object v2, v2, Landroidx/drawerlayout/widget/a;->b:Lu21;

    .line 72
    .line 73
    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    .line 74
    .line 75
    .line 76
    move-result v1

    .line 77
    iget-boolean v4, v2, Lu21;->t:Z

    .line 78
    .line 79
    if-eqz v4, :cond_6

    .line 80
    .line 81
    iget-object v4, v2, Lu21;->l:Landroid/view/VelocityTracker;

    .line 82
    .line 83
    iget v5, v2, Lu21;->c:I

    .line 84
    .line 85
    invoke-virtual {v4, v5}, Landroid/view/VelocityTracker;->getXVelocity(I)F

    .line 86
    .line 87
    .line 88
    move-result v4

    .line 89
    float-to-int v4, v4

    .line 90
    iget-object v5, v2, Lu21;->l:Landroid/view/VelocityTracker;

    .line 91
    .line 92
    iget v6, v2, Lu21;->c:I

    .line 93
    .line 94
    invoke-virtual {v5, v6}, Landroid/view/VelocityTracker;->getYVelocity(I)F

    .line 95
    .line 96
    .line 97
    move-result v5

    .line 98
    float-to-int v5, v5

    .line 99
    invoke-virtual {v2, p1, v1, v4, v5}, Lu21;->j(IIII)Z

    .line 100
    .line 101
    .line 102
    invoke-virtual {v3}, Landroid/view/View;->invalidate()V

    .line 103
    .line 104
    .line 105
    iput-boolean v7, p0, Lu21;->t:Z

    .line 106
    .line 107
    iget p1, p0, Lu21;->a:I

    .line 108
    .line 109
    if-ne p1, v0, :cond_5

    .line 110
    .line 111
    invoke-virtual {p0, v7}, Lu21;->q(I)V

    .line 112
    .line 113
    .line 114
    :cond_5
    return-void

    .line 115
    :cond_6
    const-string p0, "Cannot settleCapturedViewAt outside of a call to Callback#onViewReleased"

    .line 116
    .line 117
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 118
    .line 119
    .line 120
    return-void
.end method

.method public final i(II)Landroid/view/View;
    .locals 3

    .line 1
    iget-object p0, p0, Lu21;->u:Landroidx/drawerlayout/widget/DrawerLayout;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    add-int/lit8 v0, v0, -0x1

    .line 8
    .line 9
    :goto_0
    if-ltz v0, :cond_1

    .line 10
    .line 11
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    .line 16
    .line 17
    .line 18
    move-result v2

    .line 19
    if-lt p1, v2, :cond_0

    .line 20
    .line 21
    invoke-virtual {v1}, Landroid/view/View;->getRight()I

    .line 22
    .line 23
    .line 24
    move-result v2

    .line 25
    if-ge p1, v2, :cond_0

    .line 26
    .line 27
    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    .line 28
    .line 29
    .line 30
    move-result v2

    .line 31
    if-lt p2, v2, :cond_0

    .line 32
    .line 33
    invoke-virtual {v1}, Landroid/view/View;->getBottom()I

    .line 34
    .line 35
    .line 36
    move-result v2

    .line 37
    if-ge p2, v2, :cond_0

    .line 38
    .line 39
    return-object v1

    .line 40
    :cond_0
    add-int/lit8 v0, v0, -0x1

    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_1
    const/4 p0, 0x0

    .line 44
    return-object p0
.end method

.method public final j(IIII)Z
    .locals 11

    .line 1
    iget-object v0, p0, Lu21;->s:Landroid/view/View;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    .line 4
    .line 5
    .line 6
    move-result v2

    .line 7
    iget-object v0, p0, Lu21;->s:Landroid/view/View;

    .line 8
    .line 9
    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    .line 10
    .line 11
    .line 12
    move-result v3

    .line 13
    sub-int v4, p1, v2

    .line 14
    .line 15
    sub-int v5, p2, v3

    .line 16
    .line 17
    iget-object v1, p0, Lu21;->q:Landroid/widget/OverScroller;

    .line 18
    .line 19
    const/4 p1, 0x0

    .line 20
    if-nez v4, :cond_0

    .line 21
    .line 22
    if-nez v5, :cond_0

    .line 23
    .line 24
    invoke-virtual {v1}, Landroid/widget/OverScroller;->abortAnimation()V

    .line 25
    .line 26
    .line 27
    invoke-virtual {p0, p1}, Lu21;->q(I)V

    .line 28
    .line 29
    .line 30
    return p1

    .line 31
    :cond_0
    iget-object p2, p0, Lu21;->s:Landroid/view/View;

    .line 32
    .line 33
    iget v0, p0, Lu21;->n:F

    .line 34
    .line 35
    float-to-int v0, v0

    .line 36
    iget v6, p0, Lu21;->m:F

    .line 37
    .line 38
    float-to-int v6, v6

    .line 39
    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    .line 40
    .line 41
    .line 42
    move-result v7

    .line 43
    if-ge v7, v0, :cond_1

    .line 44
    .line 45
    move p3, p1

    .line 46
    goto :goto_0

    .line 47
    :cond_1
    if-le v7, v6, :cond_3

    .line 48
    .line 49
    if-lez p3, :cond_2

    .line 50
    .line 51
    move p3, v6

    .line 52
    goto :goto_0

    .line 53
    :cond_2
    neg-int p3, v6

    .line 54
    :cond_3
    :goto_0
    iget v0, p0, Lu21;->n:F

    .line 55
    .line 56
    float-to-int v0, v0

    .line 57
    invoke-static {p4}, Ljava/lang/Math;->abs(I)I

    .line 58
    .line 59
    .line 60
    move-result v7

    .line 61
    if-ge v7, v0, :cond_4

    .line 62
    .line 63
    move p4, p1

    .line 64
    goto :goto_1

    .line 65
    :cond_4
    if-le v7, v6, :cond_6

    .line 66
    .line 67
    if-lez p4, :cond_5

    .line 68
    .line 69
    move p4, v6

    .line 70
    goto :goto_1

    .line 71
    :cond_5
    neg-int p4, v6

    .line 72
    :cond_6
    :goto_1
    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    .line 73
    .line 74
    .line 75
    move-result v0

    .line 76
    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    .line 77
    .line 78
    .line 79
    move-result v6

    .line 80
    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    .line 81
    .line 82
    .line 83
    move-result v7

    .line 84
    invoke-static {p4}, Ljava/lang/Math;->abs(I)I

    .line 85
    .line 86
    .line 87
    move-result v8

    .line 88
    add-int v9, v7, v8

    .line 89
    .line 90
    add-int v10, v0, v6

    .line 91
    .line 92
    if-eqz p3, :cond_7

    .line 93
    .line 94
    int-to-float v0, v7

    .line 95
    int-to-float v7, v9

    .line 96
    :goto_2
    div-float/2addr v0, v7

    .line 97
    goto :goto_3

    .line 98
    :cond_7
    int-to-float v0, v0

    .line 99
    int-to-float v7, v10

    .line 100
    goto :goto_2

    .line 101
    :goto_3
    if-eqz p4, :cond_8

    .line 102
    .line 103
    int-to-float v6, v8

    .line 104
    int-to-float v7, v9

    .line 105
    :goto_4
    div-float/2addr v6, v7

    .line 106
    goto :goto_5

    .line 107
    :cond_8
    int-to-float v6, v6

    .line 108
    int-to-float v7, v10

    .line 109
    goto :goto_4

    .line 110
    :goto_5
    invoke-static {p2}, Landroidx/drawerlayout/widget/DrawerLayout;->i(Landroid/view/View;)Z

    .line 111
    .line 112
    .line 113
    move-result v7

    .line 114
    if-eqz v7, :cond_9

    .line 115
    .line 116
    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    .line 117
    .line 118
    .line 119
    move-result p2

    .line 120
    goto :goto_6

    .line 121
    :cond_9
    move p2, p1

    .line 122
    :goto_6
    invoke-virtual {p0, v4, p3, p2}, Lu21;->f(III)I

    .line 123
    .line 124
    .line 125
    move-result p2

    .line 126
    invoke-virtual {p0, v5, p4, p1}, Lu21;->f(III)I

    .line 127
    .line 128
    .line 129
    move-result p1

    .line 130
    int-to-float p2, p2

    .line 131
    mul-float/2addr p2, v0

    .line 132
    int-to-float p1, p1

    .line 133
    mul-float/2addr p1, v6

    .line 134
    add-float/2addr p1, p2

    .line 135
    float-to-int v6, p1

    .line 136
    invoke-virtual/range {v1 .. v6}, Landroid/widget/OverScroller;->startScroll(IIIII)V

    .line 137
    .line 138
    .line 139
    const/4 p1, 0x2

    .line 140
    invoke-virtual {p0, p1}, Lu21;->q(I)V

    .line 141
    .line 142
    .line 143
    const/4 p0, 0x1

    .line 144
    return p0
.end method

.method public final k(I)Z
    .locals 2

    .line 1
    iget p0, p0, Lu21;->k:I

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    shl-int v1, v0, p1

    .line 5
    .line 6
    and-int/2addr p0, v1

    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    return v0

    .line 10
    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    .line 11
    .line 12
    const-string v0, "Ignoring pointerId="

    .line 13
    .line 14
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    const-string p1, " because ACTION_DOWN was not received for this pointer before ACTION_MOVE. It likely happened because  ViewDragHelper did not receive all the events in the event stream."

    .line 21
    .line 22
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    const-string p1, "ViewDragHelper"

    .line 30
    .line 31
    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 32
    .line 33
    .line 34
    const/4 p0, 0x0

    .line 35
    return p0
.end method

.method public final l(Landroid/view/MotionEvent;)V
    .locals 10

    .line 1
    iget-object v0, p0, Lu21;->r:Landroidx/drawerlayout/widget/a;

    .line 2
    .line 3
    iget-object v1, v0, Landroidx/drawerlayout/widget/a;->c:Lua;

    .line 4
    .line 5
    iget-object v2, v0, Landroidx/drawerlayout/widget/a;->d:Landroidx/drawerlayout/widget/DrawerLayout;

    .line 6
    .line 7
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    .line 8
    .line 9
    .line 10
    move-result v3

    .line 11
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    .line 12
    .line 13
    .line 14
    move-result v4

    .line 15
    if-nez v3, :cond_0

    .line 16
    .line 17
    invoke-virtual {p0}, Lu21;->a()V

    .line 18
    .line 19
    .line 20
    :cond_0
    iget-object v5, p0, Lu21;->l:Landroid/view/VelocityTracker;

    .line 21
    .line 22
    if-nez v5, :cond_1

    .line 23
    .line 24
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    .line 25
    .line 26
    .line 27
    move-result-object v5

    .line 28
    iput-object v5, p0, Lu21;->l:Landroid/view/VelocityTracker;

    .line 29
    .line 30
    :cond_1
    iget-object v5, p0, Lu21;->l:Landroid/view/VelocityTracker;

    .line 31
    .line 32
    invoke-virtual {v5, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 33
    .line 34
    .line 35
    const-wide/16 v5, 0xa0

    .line 36
    .line 37
    const/4 v7, 0x0

    .line 38
    if-eqz v3, :cond_1a

    .line 39
    .line 40
    const/4 v8, 0x1

    .line 41
    if-eq v3, v8, :cond_18

    .line 42
    .line 43
    const/4 v9, 0x2

    .line 44
    if-eq v3, v9, :cond_d

    .line 45
    .line 46
    const/4 v0, 0x3

    .line 47
    if-eq v3, v0, :cond_b

    .line 48
    .line 49
    const/4 v0, 0x5

    .line 50
    if-eq v3, v0, :cond_7

    .line 51
    .line 52
    const/4 v0, 0x6

    .line 53
    if-eq v3, v0, :cond_2

    .line 54
    .line 55
    goto/16 :goto_7

    .line 56
    .line 57
    :cond_2
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getPointerId(I)I

    .line 58
    .line 59
    .line 60
    move-result v0

    .line 61
    iget v1, p0, Lu21;->a:I

    .line 62
    .line 63
    if-ne v1, v8, :cond_6

    .line 64
    .line 65
    iget v1, p0, Lu21;->c:I

    .line 66
    .line 67
    if-ne v0, v1, :cond_6

    .line 68
    .line 69
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    .line 70
    .line 71
    .line 72
    move-result v1

    .line 73
    :goto_0
    const/4 v2, -0x1

    .line 74
    if-ge v7, v1, :cond_5

    .line 75
    .line 76
    invoke-virtual {p1, v7}, Landroid/view/MotionEvent;->getPointerId(I)I

    .line 77
    .line 78
    .line 79
    move-result v3

    .line 80
    iget v4, p0, Lu21;->c:I

    .line 81
    .line 82
    if-ne v3, v4, :cond_3

    .line 83
    .line 84
    goto :goto_1

    .line 85
    :cond_3
    invoke-virtual {p1, v7}, Landroid/view/MotionEvent;->getX(I)F

    .line 86
    .line 87
    .line 88
    move-result v4

    .line 89
    invoke-virtual {p1, v7}, Landroid/view/MotionEvent;->getY(I)F

    .line 90
    .line 91
    .line 92
    move-result v5

    .line 93
    float-to-int v4, v4

    .line 94
    float-to-int v5, v5

    .line 95
    invoke-virtual {p0, v4, v5}, Lu21;->i(II)Landroid/view/View;

    .line 96
    .line 97
    .line 98
    move-result-object v4

    .line 99
    iget-object v5, p0, Lu21;->s:Landroid/view/View;

    .line 100
    .line 101
    if-ne v4, v5, :cond_4

    .line 102
    .line 103
    invoke-virtual {p0, v5, v3}, Lu21;->t(Landroid/view/View;I)Z

    .line 104
    .line 105
    .line 106
    move-result v3

    .line 107
    if-eqz v3, :cond_4

    .line 108
    .line 109
    iget p1, p0, Lu21;->c:I

    .line 110
    .line 111
    goto :goto_2

    .line 112
    :cond_4
    :goto_1
    add-int/lit8 v7, v7, 0x1

    .line 113
    .line 114
    goto :goto_0

    .line 115
    :cond_5
    move p1, v2

    .line 116
    :goto_2
    if-ne p1, v2, :cond_6

    .line 117
    .line 118
    invoke-virtual {p0}, Lu21;->m()V

    .line 119
    .line 120
    .line 121
    :cond_6
    invoke-virtual {p0, v0}, Lu21;->e(I)V

    .line 122
    .line 123
    .line 124
    return-void

    .line 125
    :cond_7
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getPointerId(I)I

    .line 126
    .line 127
    .line 128
    move-result v0

    .line 129
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getX(I)F

    .line 130
    .line 131
    .line 132
    move-result v3

    .line 133
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    .line 134
    .line 135
    .line 136
    move-result p1

    .line 137
    invoke-virtual {p0, v0, v3, p1}, Lu21;->o(IFF)V

    .line 138
    .line 139
    .line 140
    iget v4, p0, Lu21;->a:I

    .line 141
    .line 142
    if-nez v4, :cond_8

    .line 143
    .line 144
    float-to-int v3, v3

    .line 145
    float-to-int p1, p1

    .line 146
    invoke-virtual {p0, v3, p1}, Lu21;->i(II)Landroid/view/View;

    .line 147
    .line 148
    .line 149
    move-result-object p1

    .line 150
    invoke-virtual {p0, p1, v0}, Lu21;->t(Landroid/view/View;I)Z

    .line 151
    .line 152
    .line 153
    iget-object p1, p0, Lu21;->h:[I

    .line 154
    .line 155
    aget p1, p1, v0

    .line 156
    .line 157
    iget p0, p0, Lu21;->p:I

    .line 158
    .line 159
    and-int/2addr p0, p1

    .line 160
    if-eqz p0, :cond_1b

    .line 161
    .line 162
    invoke-virtual {v2, v1, v5, v6}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 163
    .line 164
    .line 165
    return-void

    .line 166
    :cond_8
    float-to-int v1, v3

    .line 167
    float-to-int p1, p1

    .line 168
    iget-object v2, p0, Lu21;->s:Landroid/view/View;

    .line 169
    .line 170
    if-nez v2, :cond_9

    .line 171
    .line 172
    goto :goto_3

    .line 173
    :cond_9
    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    .line 174
    .line 175
    .line 176
    move-result v3

    .line 177
    if-lt v1, v3, :cond_a

    .line 178
    .line 179
    invoke-virtual {v2}, Landroid/view/View;->getRight()I

    .line 180
    .line 181
    .line 182
    move-result v3

    .line 183
    if-ge v1, v3, :cond_a

    .line 184
    .line 185
    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    .line 186
    .line 187
    .line 188
    move-result v1

    .line 189
    if-lt p1, v1, :cond_a

    .line 190
    .line 191
    invoke-virtual {v2}, Landroid/view/View;->getBottom()I

    .line 192
    .line 193
    .line 194
    move-result v1

    .line 195
    if-ge p1, v1, :cond_a

    .line 196
    .line 197
    move v7, v8

    .line 198
    :cond_a
    :goto_3
    if-eqz v7, :cond_1b

    .line 199
    .line 200
    iget-object p1, p0, Lu21;->s:Landroid/view/View;

    .line 201
    .line 202
    invoke-virtual {p0, p1, v0}, Lu21;->t(Landroid/view/View;I)Z

    .line 203
    .line 204
    .line 205
    return-void

    .line 206
    :cond_b
    iget p1, p0, Lu21;->a:I

    .line 207
    .line 208
    if-ne p1, v8, :cond_c

    .line 209
    .line 210
    const/4 p1, 0x0

    .line 211
    invoke-virtual {p0, p1}, Lu21;->h(F)V

    .line 212
    .line 213
    .line 214
    :cond_c
    invoke-virtual {p0}, Lu21;->a()V

    .line 215
    .line 216
    .line 217
    return-void

    .line 218
    :cond_d
    iget v1, p0, Lu21;->a:I

    .line 219
    .line 220
    if-ne v1, v8, :cond_13

    .line 221
    .line 222
    iget v1, p0, Lu21;->c:I

    .line 223
    .line 224
    invoke-virtual {p0, v1}, Lu21;->k(I)Z

    .line 225
    .line 226
    .line 227
    move-result v1

    .line 228
    if-nez v1, :cond_e

    .line 229
    .line 230
    goto/16 :goto_7

    .line 231
    .line 232
    :cond_e
    iget v1, p0, Lu21;->c:I

    .line 233
    .line 234
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    .line 235
    .line 236
    .line 237
    move-result v1

    .line 238
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    .line 239
    .line 240
    .line 241
    move-result v2

    .line 242
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    .line 243
    .line 244
    .line 245
    move-result v1

    .line 246
    iget-object v3, p0, Lu21;->f:[F

    .line 247
    .line 248
    iget v4, p0, Lu21;->c:I

    .line 249
    .line 250
    aget v3, v3, v4

    .line 251
    .line 252
    sub-float/2addr v2, v3

    .line 253
    float-to-int v2, v2

    .line 254
    iget-object v3, p0, Lu21;->g:[F

    .line 255
    .line 256
    aget v3, v3, v4

    .line 257
    .line 258
    sub-float/2addr v1, v3

    .line 259
    float-to-int v1, v1

    .line 260
    iget-object v3, p0, Lu21;->s:Landroid/view/View;

    .line 261
    .line 262
    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    .line 263
    .line 264
    .line 265
    move-result v3

    .line 266
    add-int/2addr v3, v2

    .line 267
    iget-object v4, p0, Lu21;->s:Landroid/view/View;

    .line 268
    .line 269
    invoke-virtual {v4}, Landroid/view/View;->getTop()I

    .line 270
    .line 271
    .line 272
    iget-object v4, p0, Lu21;->s:Landroid/view/View;

    .line 273
    .line 274
    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    .line 275
    .line 276
    .line 277
    move-result v4

    .line 278
    iget-object v5, p0, Lu21;->s:Landroid/view/View;

    .line 279
    .line 280
    invoke-virtual {v5}, Landroid/view/View;->getTop()I

    .line 281
    .line 282
    .line 283
    move-result v5

    .line 284
    if-eqz v2, :cond_f

    .line 285
    .line 286
    iget-object v6, p0, Lu21;->s:Landroid/view/View;

    .line 287
    .line 288
    invoke-virtual {v0, v6, v3}, Landroidx/drawerlayout/widget/a;->a(Landroid/view/View;I)I

    .line 289
    .line 290
    .line 291
    move-result v3

    .line 292
    iget-object v6, p0, Lu21;->s:Landroid/view/View;

    .line 293
    .line 294
    sub-int v4, v3, v4

    .line 295
    .line 296
    sget-object v7, Lt21;->a:Ljava/util/WeakHashMap;

    .line 297
    .line 298
    invoke-virtual {v6, v4}, Landroid/view/View;->offsetLeftAndRight(I)V

    .line 299
    .line 300
    .line 301
    :cond_f
    if-eqz v1, :cond_10

    .line 302
    .line 303
    iget-object v4, p0, Lu21;->s:Landroid/view/View;

    .line 304
    .line 305
    invoke-virtual {v4}, Landroid/view/View;->getTop()I

    .line 306
    .line 307
    .line 308
    move-result v4

    .line 309
    iget-object v6, p0, Lu21;->s:Landroid/view/View;

    .line 310
    .line 311
    sub-int/2addr v4, v5

    .line 312
    sget-object v5, Lt21;->a:Ljava/util/WeakHashMap;

    .line 313
    .line 314
    invoke-virtual {v6, v4}, Landroid/view/View;->offsetTopAndBottom(I)V

    .line 315
    .line 316
    .line 317
    :cond_10
    if-nez v2, :cond_11

    .line 318
    .line 319
    if-eqz v1, :cond_12

    .line 320
    .line 321
    :cond_11
    iget-object v1, p0, Lu21;->s:Landroid/view/View;

    .line 322
    .line 323
    invoke-virtual {v0, v1, v3}, Landroidx/drawerlayout/widget/a;->b(Landroid/view/View;I)V

    .line 324
    .line 325
    .line 326
    :cond_12
    invoke-virtual {p0, p1}, Lu21;->p(Landroid/view/MotionEvent;)V

    .line 327
    .line 328
    .line 329
    return-void

    .line 330
    :cond_13
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    .line 331
    .line 332
    .line 333
    move-result v0

    .line 334
    :goto_4
    if-ge v7, v0, :cond_17

    .line 335
    .line 336
    invoke-virtual {p1, v7}, Landroid/view/MotionEvent;->getPointerId(I)I

    .line 337
    .line 338
    .line 339
    move-result v1

    .line 340
    invoke-virtual {p0, v1}, Lu21;->k(I)Z

    .line 341
    .line 342
    .line 343
    move-result v2

    .line 344
    if-nez v2, :cond_14

    .line 345
    .line 346
    goto :goto_5

    .line 347
    :cond_14
    invoke-virtual {p1, v7}, Landroid/view/MotionEvent;->getX(I)F

    .line 348
    .line 349
    .line 350
    move-result v2

    .line 351
    invoke-virtual {p1, v7}, Landroid/view/MotionEvent;->getY(I)F

    .line 352
    .line 353
    .line 354
    move-result v3

    .line 355
    iget-object v4, p0, Lu21;->d:[F

    .line 356
    .line 357
    aget v4, v4, v1

    .line 358
    .line 359
    sub-float v4, v2, v4

    .line 360
    .line 361
    iget-object v5, p0, Lu21;->e:[F

    .line 362
    .line 363
    aget v5, v5, v1

    .line 364
    .line 365
    sub-float v5, v3, v5

    .line 366
    .line 367
    invoke-virtual {p0, v1, v4, v5}, Lu21;->n(IFF)V

    .line 368
    .line 369
    .line 370
    iget v5, p0, Lu21;->a:I

    .line 371
    .line 372
    if-ne v5, v8, :cond_15

    .line 373
    .line 374
    goto :goto_6

    .line 375
    :cond_15
    float-to-int v2, v2

    .line 376
    float-to-int v3, v3

    .line 377
    invoke-virtual {p0, v2, v3}, Lu21;->i(II)Landroid/view/View;

    .line 378
    .line 379
    .line 380
    move-result-object v2

    .line 381
    invoke-virtual {p0, v2, v4}, Lu21;->d(Landroid/view/View;F)Z

    .line 382
    .line 383
    .line 384
    move-result v3

    .line 385
    if-eqz v3, :cond_16

    .line 386
    .line 387
    invoke-virtual {p0, v2, v1}, Lu21;->t(Landroid/view/View;I)Z

    .line 388
    .line 389
    .line 390
    move-result v1

    .line 391
    if-eqz v1, :cond_16

    .line 392
    .line 393
    goto :goto_6

    .line 394
    :cond_16
    :goto_5
    add-int/lit8 v7, v7, 0x1

    .line 395
    .line 396
    goto :goto_4

    .line 397
    :cond_17
    :goto_6
    invoke-virtual {p0, p1}, Lu21;->p(Landroid/view/MotionEvent;)V

    .line 398
    .line 399
    .line 400
    return-void

    .line 401
    :cond_18
    iget p1, p0, Lu21;->a:I

    .line 402
    .line 403
    if-ne p1, v8, :cond_19

    .line 404
    .line 405
    invoke-virtual {p0}, Lu21;->m()V

    .line 406
    .line 407
    .line 408
    :cond_19
    invoke-virtual {p0}, Lu21;->a()V

    .line 409
    .line 410
    .line 411
    return-void

    .line 412
    :cond_1a
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    .line 413
    .line 414
    .line 415
    move-result v0

    .line 416
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    .line 417
    .line 418
    .line 419
    move-result v3

    .line 420
    invoke-virtual {p1, v7}, Landroid/view/MotionEvent;->getPointerId(I)I

    .line 421
    .line 422
    .line 423
    move-result p1

    .line 424
    float-to-int v4, v0

    .line 425
    float-to-int v7, v3

    .line 426
    invoke-virtual {p0, v4, v7}, Lu21;->i(II)Landroid/view/View;

    .line 427
    .line 428
    .line 429
    move-result-object v4

    .line 430
    invoke-virtual {p0, p1, v0, v3}, Lu21;->o(IFF)V

    .line 431
    .line 432
    .line 433
    invoke-virtual {p0, v4, p1}, Lu21;->t(Landroid/view/View;I)Z

    .line 434
    .line 435
    .line 436
    iget-object v0, p0, Lu21;->h:[I

    .line 437
    .line 438
    aget p1, v0, p1

    .line 439
    .line 440
    iget p0, p0, Lu21;->p:I

    .line 441
    .line 442
    and-int/2addr p0, p1

    .line 443
    if-eqz p0, :cond_1b

    .line 444
    .line 445
    invoke-virtual {v2, v1, v5, v6}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 446
    .line 447
    .line 448
    :cond_1b
    :goto_7
    return-void
.end method

.method public final m()V
    .locals 5

    .line 1
    iget-object v0, p0, Lu21;->l:Landroid/view/VelocityTracker;

    .line 2
    .line 3
    const/16 v1, 0x3e8

    .line 4
    .line 5
    iget v2, p0, Lu21;->m:F

    .line 6
    .line 7
    invoke-virtual {v0, v1, v2}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    .line 8
    .line 9
    .line 10
    iget-object v0, p0, Lu21;->l:Landroid/view/VelocityTracker;

    .line 11
    .line 12
    iget v1, p0, Lu21;->c:I

    .line 13
    .line 14
    invoke-virtual {v0, v1}, Landroid/view/VelocityTracker;->getXVelocity(I)F

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    iget v1, p0, Lu21;->n:F

    .line 19
    .line 20
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    .line 21
    .line 22
    .line 23
    move-result v3

    .line 24
    cmpg-float v1, v3, v1

    .line 25
    .line 26
    const/4 v4, 0x0

    .line 27
    if-gez v1, :cond_0

    .line 28
    .line 29
    move v2, v4

    .line 30
    goto :goto_0

    .line 31
    :cond_0
    cmpl-float v1, v3, v2

    .line 32
    .line 33
    if-lez v1, :cond_2

    .line 34
    .line 35
    cmpl-float v0, v0, v4

    .line 36
    .line 37
    if-lez v0, :cond_1

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_1
    neg-float v2, v2

    .line 41
    goto :goto_0

    .line 42
    :cond_2
    move v2, v0

    .line 43
    :goto_0
    iget-object v0, p0, Lu21;->l:Landroid/view/VelocityTracker;

    .line 44
    .line 45
    iget v1, p0, Lu21;->c:I

    .line 46
    .line 47
    invoke-virtual {v0, v1}, Landroid/view/VelocityTracker;->getYVelocity(I)F

    .line 48
    .line 49
    .line 50
    move-result v0

    .line 51
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    .line 52
    .line 53
    .line 54
    invoke-virtual {p0, v2}, Lu21;->h(F)V

    .line 55
    .line 56
    .line 57
    return-void
.end method

.method public final n(IFF)V
    .locals 3

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-virtual {p0, p2, p3, p1, v0}, Lu21;->c(FFII)Z

    .line 3
    .line 4
    .line 5
    move-result v1

    .line 6
    const/4 v2, 0x4

    .line 7
    invoke-virtual {p0, p3, p2, p1, v2}, Lu21;->c(FFII)Z

    .line 8
    .line 9
    .line 10
    move-result v2

    .line 11
    if-eqz v2, :cond_0

    .line 12
    .line 13
    or-int/lit8 v1, v1, 0x4

    .line 14
    .line 15
    :cond_0
    const/4 v2, 0x2

    .line 16
    invoke-virtual {p0, p2, p3, p1, v2}, Lu21;->c(FFII)Z

    .line 17
    .line 18
    .line 19
    move-result v2

    .line 20
    if-eqz v2, :cond_1

    .line 21
    .line 22
    or-int/lit8 v1, v1, 0x2

    .line 23
    .line 24
    :cond_1
    const/16 v2, 0x8

    .line 25
    .line 26
    invoke-virtual {p0, p3, p2, p1, v2}, Lu21;->c(FFII)Z

    .line 27
    .line 28
    .line 29
    move-result p2

    .line 30
    if-eqz p2, :cond_2

    .line 31
    .line 32
    or-int/lit8 v1, v1, 0x8

    .line 33
    .line 34
    :cond_2
    if-eqz v1, :cond_4

    .line 35
    .line 36
    iget-object p2, p0, Lu21;->i:[I

    .line 37
    .line 38
    aget p3, p2, p1

    .line 39
    .line 40
    or-int/2addr p3, v1

    .line 41
    aput p3, p2, p1

    .line 42
    .line 43
    and-int/lit8 p2, v1, 0x1

    .line 44
    .line 45
    iget-object p0, p0, Lu21;->r:Landroidx/drawerlayout/widget/a;

    .line 46
    .line 47
    iget-object p3, p0, Landroidx/drawerlayout/widget/a;->d:Landroidx/drawerlayout/widget/DrawerLayout;

    .line 48
    .line 49
    if-ne p2, v0, :cond_3

    .line 50
    .line 51
    const/4 p2, 0x3

    .line 52
    invoke-virtual {p3, p2}, Landroidx/drawerlayout/widget/DrawerLayout;->d(I)Landroid/view/View;

    .line 53
    .line 54
    .line 55
    move-result-object p2

    .line 56
    goto :goto_0

    .line 57
    :cond_3
    const/4 p2, 0x5

    .line 58
    invoke-virtual {p3, p2}, Landroidx/drawerlayout/widget/DrawerLayout;->d(I)Landroid/view/View;

    .line 59
    .line 60
    .line 61
    move-result-object p2

    .line 62
    :goto_0
    if-eqz p2, :cond_4

    .line 63
    .line 64
    invoke-virtual {p3, p2}, Landroidx/drawerlayout/widget/DrawerLayout;->f(Landroid/view/View;)I

    .line 65
    .line 66
    .line 67
    move-result p3

    .line 68
    if-nez p3, :cond_4

    .line 69
    .line 70
    iget-object p0, p0, Landroidx/drawerlayout/widget/a;->b:Lu21;

    .line 71
    .line 72
    invoke-virtual {p0, p2, p1}, Lu21;->b(Landroid/view/View;I)V

    .line 73
    .line 74
    .line 75
    :cond_4
    return-void
.end method

.method public final o(IFF)V
    .locals 10

    .line 1
    iget-object v0, p0, Lu21;->d:[F

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    array-length v2, v0

    .line 7
    if-gt v2, p1, :cond_2

    .line 8
    .line 9
    :cond_0
    add-int/lit8 v2, p1, 0x1

    .line 10
    .line 11
    new-array v3, v2, [F

    .line 12
    .line 13
    new-array v4, v2, [F

    .line 14
    .line 15
    new-array v5, v2, [F

    .line 16
    .line 17
    new-array v6, v2, [F

    .line 18
    .line 19
    new-array v7, v2, [I

    .line 20
    .line 21
    new-array v8, v2, [I

    .line 22
    .line 23
    new-array v2, v2, [I

    .line 24
    .line 25
    if-eqz v0, :cond_1

    .line 26
    .line 27
    array-length v9, v0

    .line 28
    invoke-static {v0, v1, v3, v1, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 29
    .line 30
    .line 31
    iget-object v0, p0, Lu21;->e:[F

    .line 32
    .line 33
    array-length v9, v0

    .line 34
    invoke-static {v0, v1, v4, v1, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 35
    .line 36
    .line 37
    iget-object v0, p0, Lu21;->f:[F

    .line 38
    .line 39
    array-length v9, v0

    .line 40
    invoke-static {v0, v1, v5, v1, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 41
    .line 42
    .line 43
    iget-object v0, p0, Lu21;->g:[F

    .line 44
    .line 45
    array-length v9, v0

    .line 46
    invoke-static {v0, v1, v6, v1, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 47
    .line 48
    .line 49
    iget-object v0, p0, Lu21;->h:[I

    .line 50
    .line 51
    array-length v9, v0

    .line 52
    invoke-static {v0, v1, v7, v1, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 53
    .line 54
    .line 55
    iget-object v0, p0, Lu21;->i:[I

    .line 56
    .line 57
    array-length v9, v0

    .line 58
    invoke-static {v0, v1, v8, v1, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 59
    .line 60
    .line 61
    iget-object v0, p0, Lu21;->j:[I

    .line 62
    .line 63
    array-length v9, v0

    .line 64
    invoke-static {v0, v1, v2, v1, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 65
    .line 66
    .line 67
    :cond_1
    iput-object v3, p0, Lu21;->d:[F

    .line 68
    .line 69
    iput-object v4, p0, Lu21;->e:[F

    .line 70
    .line 71
    iput-object v5, p0, Lu21;->f:[F

    .line 72
    .line 73
    iput-object v6, p0, Lu21;->g:[F

    .line 74
    .line 75
    iput-object v7, p0, Lu21;->h:[I

    .line 76
    .line 77
    iput-object v8, p0, Lu21;->i:[I

    .line 78
    .line 79
    iput-object v2, p0, Lu21;->j:[I

    .line 80
    .line 81
    :cond_2
    iget-object v0, p0, Lu21;->d:[F

    .line 82
    .line 83
    iget-object v2, p0, Lu21;->f:[F

    .line 84
    .line 85
    aput p2, v2, p1

    .line 86
    .line 87
    aput p2, v0, p1

    .line 88
    .line 89
    iget-object v0, p0, Lu21;->e:[F

    .line 90
    .line 91
    iget-object v2, p0, Lu21;->g:[F

    .line 92
    .line 93
    aput p3, v2, p1

    .line 94
    .line 95
    aput p3, v0, p1

    .line 96
    .line 97
    iget-object v0, p0, Lu21;->h:[I

    .line 98
    .line 99
    float-to-int p2, p2

    .line 100
    float-to-int p3, p3

    .line 101
    iget-object v2, p0, Lu21;->u:Landroidx/drawerlayout/widget/DrawerLayout;

    .line 102
    .line 103
    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    .line 104
    .line 105
    .line 106
    move-result v3

    .line 107
    iget v4, p0, Lu21;->o:I

    .line 108
    .line 109
    add-int/2addr v3, v4

    .line 110
    const/4 v5, 0x1

    .line 111
    if-ge p2, v3, :cond_3

    .line 112
    .line 113
    move v1, v5

    .line 114
    :cond_3
    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    .line 115
    .line 116
    .line 117
    move-result v3

    .line 118
    add-int/2addr v3, v4

    .line 119
    if-ge p3, v3, :cond_4

    .line 120
    .line 121
    or-int/lit8 v1, v1, 0x4

    .line 122
    .line 123
    :cond_4
    invoke-virtual {v2}, Landroid/view/View;->getRight()I

    .line 124
    .line 125
    .line 126
    move-result v3

    .line 127
    sub-int/2addr v3, v4

    .line 128
    if-le p2, v3, :cond_5

    .line 129
    .line 130
    or-int/lit8 v1, v1, 0x2

    .line 131
    .line 132
    :cond_5
    invoke-virtual {v2}, Landroid/view/View;->getBottom()I

    .line 133
    .line 134
    .line 135
    move-result p2

    .line 136
    sub-int/2addr p2, v4

    .line 137
    if-le p3, p2, :cond_6

    .line 138
    .line 139
    or-int/lit8 v1, v1, 0x8

    .line 140
    .line 141
    :cond_6
    aput v1, v0, p1

    .line 142
    .line 143
    iget p2, p0, Lu21;->k:I

    .line 144
    .line 145
    shl-int p1, v5, p1

    .line 146
    .line 147
    or-int/2addr p1, p2

    .line 148
    iput p1, p0, Lu21;->k:I

    .line 149
    .line 150
    return-void
.end method

.method public final p(Landroid/view/MotionEvent;)V
    .locals 6

    .line 1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    :goto_0
    if-ge v1, v0, :cond_1

    .line 7
    .line 8
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    invoke-virtual {p0, v2}, Lu21;->k(I)Z

    .line 13
    .line 14
    .line 15
    move-result v3

    .line 16
    if-nez v3, :cond_0

    .line 17
    .line 18
    goto :goto_1

    .line 19
    :cond_0
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    .line 20
    .line 21
    .line 22
    move-result v3

    .line 23
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    .line 24
    .line 25
    .line 26
    move-result v4

    .line 27
    iget-object v5, p0, Lu21;->f:[F

    .line 28
    .line 29
    aput v3, v5, v2

    .line 30
    .line 31
    iget-object v3, p0, Lu21;->g:[F

    .line 32
    .line 33
    aput v4, v3, v2

    .line 34
    .line 35
    :goto_1
    add-int/lit8 v1, v1, 0x1

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_1
    return-void
.end method

.method public final q(I)V
    .locals 7

    .line 1
    iget-object v0, p0, Lu21;->u:Landroidx/drawerlayout/widget/DrawerLayout;

    .line 2
    .line 3
    iget-object v1, p0, Lu21;->v:Lua;

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 6
    .line 7
    .line 8
    iget v0, p0, Lu21;->a:I

    .line 9
    .line 10
    if-eq v0, p1, :cond_c

    .line 11
    .line 12
    iput p1, p0, Lu21;->a:I

    .line 13
    .line 14
    iget-object v0, p0, Lu21;->r:Landroidx/drawerlayout/widget/a;

    .line 15
    .line 16
    iget-object v1, v0, Landroidx/drawerlayout/widget/a;->d:Landroidx/drawerlayout/widget/DrawerLayout;

    .line 17
    .line 18
    iget-object v0, v0, Landroidx/drawerlayout/widget/a;->b:Lu21;

    .line 19
    .line 20
    iget-object v0, v0, Lu21;->s:Landroid/view/View;

    .line 21
    .line 22
    iget-object v2, v1, Landroidx/drawerlayout/widget/DrawerLayout;->n:Lu21;

    .line 23
    .line 24
    iget v2, v2, Lu21;->a:I

    .line 25
    .line 26
    iget-object v3, v1, Landroidx/drawerlayout/widget/DrawerLayout;->o:Lu21;

    .line 27
    .line 28
    iget v3, v3, Lu21;->a:I

    .line 29
    .line 30
    const/4 v4, 0x0

    .line 31
    const/4 v5, 0x1

    .line 32
    if-eq v2, v5, :cond_2

    .line 33
    .line 34
    if-ne v3, v5, :cond_0

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_0
    const/4 v6, 0x2

    .line 38
    if-eq v2, v6, :cond_3

    .line 39
    .line 40
    if-ne v3, v6, :cond_1

    .line 41
    .line 42
    goto :goto_1

    .line 43
    :cond_1
    move v6, v4

    .line 44
    goto :goto_1

    .line 45
    :cond_2
    :goto_0
    move v6, v5

    .line 46
    :cond_3
    :goto_1
    if-eqz v0, :cond_9

    .line 47
    .line 48
    if-nez p1, :cond_9

    .line 49
    .line 50
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 51
    .line 52
    .line 53
    move-result-object p1

    .line 54
    check-cast p1, Landroidx/drawerlayout/widget/DrawerLayout$LayoutParams;

    .line 55
    .line 56
    iget p1, p1, Landroidx/drawerlayout/widget/DrawerLayout$LayoutParams;->b:F

    .line 57
    .line 58
    const/4 v2, 0x0

    .line 59
    cmpl-float v2, p1, v2

    .line 60
    .line 61
    const/16 v3, 0x20

    .line 62
    .line 63
    if-nez v2, :cond_6

    .line 64
    .line 65
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 66
    .line 67
    .line 68
    move-result-object p1

    .line 69
    check-cast p1, Landroidx/drawerlayout/widget/DrawerLayout$LayoutParams;

    .line 70
    .line 71
    iget v2, p1, Landroidx/drawerlayout/widget/DrawerLayout$LayoutParams;->d:I

    .line 72
    .line 73
    and-int/2addr v2, v5

    .line 74
    if-ne v2, v5, :cond_9

    .line 75
    .line 76
    iput v4, p1, Landroidx/drawerlayout/widget/DrawerLayout$LayoutParams;->d:I

    .line 77
    .line 78
    iget-object p1, v1, Landroidx/drawerlayout/widget/DrawerLayout;->z:Ljava/util/ArrayList;

    .line 79
    .line 80
    if-eqz p1, :cond_5

    .line 81
    .line 82
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 83
    .line 84
    .line 85
    move-result p1

    .line 86
    sub-int/2addr p1, v5

    .line 87
    if-gez p1, :cond_4

    .line 88
    .line 89
    goto :goto_2

    .line 90
    :cond_4
    iget-object p0, v1, Landroidx/drawerlayout/widget/DrawerLayout;->z:Ljava/util/ArrayList;

    .line 91
    .line 92
    invoke-static {p1, p0}, Lqt0;->g(ILjava/util/ArrayList;)Ljava/lang/ClassCastException;

    .line 93
    .line 94
    .line 95
    move-result-object p0

    .line 96
    throw p0

    .line 97
    :cond_5
    :goto_2
    invoke-virtual {v1, v0, v4}, Landroidx/drawerlayout/widget/DrawerLayout;->l(Landroid/view/View;Z)V

    .line 98
    .line 99
    .line 100
    invoke-virtual {v1}, Landroid/view/View;->hasWindowFocus()Z

    .line 101
    .line 102
    .line 103
    move-result p1

    .line 104
    if-eqz p1, :cond_9

    .line 105
    .line 106
    invoke-virtual {v1}, Landroid/view/View;->getRootView()Landroid/view/View;

    .line 107
    .line 108
    .line 109
    move-result-object p1

    .line 110
    if-eqz p1, :cond_9

    .line 111
    .line 112
    invoke-virtual {p1, v3}, Landroid/view/View;->sendAccessibilityEvent(I)V

    .line 113
    .line 114
    .line 115
    goto :goto_4

    .line 116
    :cond_6
    const/high16 v2, 0x3f800000    # 1.0f

    .line 117
    .line 118
    cmpl-float p1, p1, v2

    .line 119
    .line 120
    if-nez p1, :cond_9

    .line 121
    .line 122
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 123
    .line 124
    .line 125
    move-result-object p1

    .line 126
    check-cast p1, Landroidx/drawerlayout/widget/DrawerLayout$LayoutParams;

    .line 127
    .line 128
    iget v2, p1, Landroidx/drawerlayout/widget/DrawerLayout$LayoutParams;->d:I

    .line 129
    .line 130
    and-int/2addr v2, v5

    .line 131
    if-nez v2, :cond_9

    .line 132
    .line 133
    iput v5, p1, Landroidx/drawerlayout/widget/DrawerLayout$LayoutParams;->d:I

    .line 134
    .line 135
    iget-object p1, v1, Landroidx/drawerlayout/widget/DrawerLayout;->z:Ljava/util/ArrayList;

    .line 136
    .line 137
    if-eqz p1, :cond_8

    .line 138
    .line 139
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 140
    .line 141
    .line 142
    move-result p1

    .line 143
    sub-int/2addr p1, v5

    .line 144
    if-gez p1, :cond_7

    .line 145
    .line 146
    goto :goto_3

    .line 147
    :cond_7
    iget-object p0, v1, Landroidx/drawerlayout/widget/DrawerLayout;->z:Ljava/util/ArrayList;

    .line 148
    .line 149
    invoke-static {p1, p0}, Lqt0;->g(ILjava/util/ArrayList;)Ljava/lang/ClassCastException;

    .line 150
    .line 151
    .line 152
    move-result-object p0

    .line 153
    throw p0

    .line 154
    :cond_8
    :goto_3
    invoke-virtual {v1, v0, v5}, Landroidx/drawerlayout/widget/DrawerLayout;->l(Landroid/view/View;Z)V

    .line 155
    .line 156
    .line 157
    invoke-virtual {v1}, Landroid/view/View;->hasWindowFocus()Z

    .line 158
    .line 159
    .line 160
    move-result p1

    .line 161
    if-eqz p1, :cond_9

    .line 162
    .line 163
    invoke-virtual {v1, v3}, Landroid/view/View;->sendAccessibilityEvent(I)V

    .line 164
    .line 165
    .line 166
    :cond_9
    :goto_4
    iget p1, v1, Landroidx/drawerlayout/widget/DrawerLayout;->r:I

    .line 167
    .line 168
    if-eq v6, p1, :cond_b

    .line 169
    .line 170
    iput v6, v1, Landroidx/drawerlayout/widget/DrawerLayout;->r:I

    .line 171
    .line 172
    iget-object p1, v1, Landroidx/drawerlayout/widget/DrawerLayout;->z:Ljava/util/ArrayList;

    .line 173
    .line 174
    if-eqz p1, :cond_b

    .line 175
    .line 176
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 177
    .line 178
    .line 179
    move-result p1

    .line 180
    sub-int/2addr p1, v5

    .line 181
    if-gez p1, :cond_a

    .line 182
    .line 183
    goto :goto_5

    .line 184
    :cond_a
    iget-object p0, v1, Landroidx/drawerlayout/widget/DrawerLayout;->z:Ljava/util/ArrayList;

    .line 185
    .line 186
    invoke-static {p1, p0}, Lqt0;->g(ILjava/util/ArrayList;)Ljava/lang/ClassCastException;

    .line 187
    .line 188
    .line 189
    move-result-object p0

    .line 190
    throw p0

    .line 191
    :cond_b
    :goto_5
    iget p1, p0, Lu21;->a:I

    .line 192
    .line 193
    if-nez p1, :cond_c

    .line 194
    .line 195
    const/4 p1, 0x0

    .line 196
    iput-object p1, p0, Lu21;->s:Landroid/view/View;

    .line 197
    .line 198
    :cond_c
    return-void
.end method

.method public final r(Landroid/view/MotionEvent;)Z
    .locals 13

    .line 1
    iget-object v0, p0, Lu21;->r:Landroidx/drawerlayout/widget/a;

    .line 2
    .line 3
    iget-object v1, v0, Landroidx/drawerlayout/widget/a;->c:Lua;

    .line 4
    .line 5
    iget-object v2, v0, Landroidx/drawerlayout/widget/a;->d:Landroidx/drawerlayout/widget/DrawerLayout;

    .line 6
    .line 7
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    .line 8
    .line 9
    .line 10
    move-result v3

    .line 11
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    .line 12
    .line 13
    .line 14
    move-result v4

    .line 15
    if-nez v3, :cond_0

    .line 16
    .line 17
    invoke-virtual {p0}, Lu21;->a()V

    .line 18
    .line 19
    .line 20
    :cond_0
    iget-object v5, p0, Lu21;->l:Landroid/view/VelocityTracker;

    .line 21
    .line 22
    if-nez v5, :cond_1

    .line 23
    .line 24
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    .line 25
    .line 26
    .line 27
    move-result-object v5

    .line 28
    iput-object v5, p0, Lu21;->l:Landroid/view/VelocityTracker;

    .line 29
    .line 30
    :cond_1
    iget-object v5, p0, Lu21;->l:Landroid/view/VelocityTracker;

    .line 31
    .line 32
    invoke-virtual {v5, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 33
    .line 34
    .line 35
    const-wide/16 v5, 0xa0

    .line 36
    .line 37
    const/4 v7, 0x2

    .line 38
    const/4 v8, 0x0

    .line 39
    const/4 v9, 0x1

    .line 40
    if-eqz v3, :cond_f

    .line 41
    .line 42
    if-eq v3, v9, :cond_e

    .line 43
    .line 44
    if-eq v3, v7, :cond_5

    .line 45
    .line 46
    const/4 v0, 0x3

    .line 47
    if-eq v3, v0, :cond_e

    .line 48
    .line 49
    const/4 v0, 0x5

    .line 50
    if-eq v3, v0, :cond_3

    .line 51
    .line 52
    const/4 v0, 0x6

    .line 53
    if-eq v3, v0, :cond_2

    .line 54
    .line 55
    goto/16 :goto_5

    .line 56
    .line 57
    :cond_2
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getPointerId(I)I

    .line 58
    .line 59
    .line 60
    move-result p1

    .line 61
    invoke-virtual {p0, p1}, Lu21;->e(I)V

    .line 62
    .line 63
    .line 64
    goto/16 :goto_5

    .line 65
    .line 66
    :cond_3
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getPointerId(I)I

    .line 67
    .line 68
    .line 69
    move-result v0

    .line 70
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getX(I)F

    .line 71
    .line 72
    .line 73
    move-result v3

    .line 74
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    .line 75
    .line 76
    .line 77
    move-result p1

    .line 78
    invoke-virtual {p0, v0, v3, p1}, Lu21;->o(IFF)V

    .line 79
    .line 80
    .line 81
    iget v4, p0, Lu21;->a:I

    .line 82
    .line 83
    if-nez v4, :cond_4

    .line 84
    .line 85
    iget-object p1, p0, Lu21;->h:[I

    .line 86
    .line 87
    aget p1, p1, v0

    .line 88
    .line 89
    iget v0, p0, Lu21;->p:I

    .line 90
    .line 91
    and-int/2addr p1, v0

    .line 92
    if-eqz p1, :cond_11

    .line 93
    .line 94
    invoke-virtual {v2, v1, v5, v6}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 95
    .line 96
    .line 97
    goto/16 :goto_5

    .line 98
    .line 99
    :cond_4
    if-ne v4, v7, :cond_11

    .line 100
    .line 101
    float-to-int v1, v3

    .line 102
    float-to-int p1, p1

    .line 103
    invoke-virtual {p0, v1, p1}, Lu21;->i(II)Landroid/view/View;

    .line 104
    .line 105
    .line 106
    move-result-object p1

    .line 107
    iget-object v1, p0, Lu21;->s:Landroid/view/View;

    .line 108
    .line 109
    if-ne p1, v1, :cond_11

    .line 110
    .line 111
    invoke-virtual {p0, p1, v0}, Lu21;->t(Landroid/view/View;I)Z

    .line 112
    .line 113
    .line 114
    goto/16 :goto_5

    .line 115
    .line 116
    :cond_5
    iget-object v1, p0, Lu21;->d:[F

    .line 117
    .line 118
    if-eqz v1, :cond_11

    .line 119
    .line 120
    iget-object v1, p0, Lu21;->e:[F

    .line 121
    .line 122
    if-nez v1, :cond_6

    .line 123
    .line 124
    goto/16 :goto_5

    .line 125
    .line 126
    :cond_6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    .line 127
    .line 128
    .line 129
    move-result v1

    .line 130
    move v2, v8

    .line 131
    :goto_0
    if-ge v2, v1, :cond_d

    .line 132
    .line 133
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    .line 134
    .line 135
    .line 136
    move-result v3

    .line 137
    invoke-virtual {p0, v3}, Lu21;->k(I)Z

    .line 138
    .line 139
    .line 140
    move-result v4

    .line 141
    if-nez v4, :cond_7

    .line 142
    .line 143
    goto :goto_3

    .line 144
    :cond_7
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    .line 145
    .line 146
    .line 147
    move-result v4

    .line 148
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    .line 149
    .line 150
    .line 151
    move-result v5

    .line 152
    iget-object v6, p0, Lu21;->d:[F

    .line 153
    .line 154
    aget v6, v6, v3

    .line 155
    .line 156
    sub-float v6, v4, v6

    .line 157
    .line 158
    iget-object v7, p0, Lu21;->e:[F

    .line 159
    .line 160
    aget v7, v7, v3

    .line 161
    .line 162
    sub-float v7, v5, v7

    .line 163
    .line 164
    float-to-int v4, v4

    .line 165
    float-to-int v5, v5

    .line 166
    invoke-virtual {p0, v4, v5}, Lu21;->i(II)Landroid/view/View;

    .line 167
    .line 168
    .line 169
    move-result-object v4

    .line 170
    if-eqz v4, :cond_8

    .line 171
    .line 172
    invoke-virtual {p0, v4, v6}, Lu21;->d(Landroid/view/View;F)Z

    .line 173
    .line 174
    .line 175
    move-result v5

    .line 176
    if-eqz v5, :cond_8

    .line 177
    .line 178
    move v5, v9

    .line 179
    goto :goto_1

    .line 180
    :cond_8
    move v5, v8

    .line 181
    :goto_1
    if-eqz v5, :cond_a

    .line 182
    .line 183
    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    .line 184
    .line 185
    .line 186
    move-result v10

    .line 187
    float-to-int v11, v6

    .line 188
    add-int/2addr v11, v10

    .line 189
    invoke-virtual {v0, v4, v11}, Landroidx/drawerlayout/widget/a;->a(Landroid/view/View;I)I

    .line 190
    .line 191
    .line 192
    move-result v11

    .line 193
    invoke-virtual {v4}, Landroid/view/View;->getTop()I

    .line 194
    .line 195
    .line 196
    invoke-virtual {v4}, Landroid/view/View;->getTop()I

    .line 197
    .line 198
    .line 199
    invoke-static {v4}, Landroidx/drawerlayout/widget/DrawerLayout;->i(Landroid/view/View;)Z

    .line 200
    .line 201
    .line 202
    move-result v12

    .line 203
    if-eqz v12, :cond_9

    .line 204
    .line 205
    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    .line 206
    .line 207
    .line 208
    move-result v12

    .line 209
    goto :goto_2

    .line 210
    :cond_9
    move v12, v8

    .line 211
    :goto_2
    if-eqz v12, :cond_d

    .line 212
    .line 213
    if-lez v12, :cond_a

    .line 214
    .line 215
    if-ne v11, v10, :cond_a

    .line 216
    .line 217
    goto :goto_4

    .line 218
    :cond_a
    invoke-virtual {p0, v3, v6, v7}, Lu21;->n(IFF)V

    .line 219
    .line 220
    .line 221
    iget v6, p0, Lu21;->a:I

    .line 222
    .line 223
    if-ne v6, v9, :cond_b

    .line 224
    .line 225
    goto :goto_4

    .line 226
    :cond_b
    if-eqz v5, :cond_c

    .line 227
    .line 228
    invoke-virtual {p0, v4, v3}, Lu21;->t(Landroid/view/View;I)Z

    .line 229
    .line 230
    .line 231
    move-result v3

    .line 232
    if-eqz v3, :cond_c

    .line 233
    .line 234
    goto :goto_4

    .line 235
    :cond_c
    :goto_3
    add-int/lit8 v2, v2, 0x1

    .line 236
    .line 237
    goto :goto_0

    .line 238
    :cond_d
    :goto_4
    invoke-virtual {p0, p1}, Lu21;->p(Landroid/view/MotionEvent;)V

    .line 239
    .line 240
    .line 241
    goto :goto_5

    .line 242
    :cond_e
    invoke-virtual {p0}, Lu21;->a()V

    .line 243
    .line 244
    .line 245
    goto :goto_5

    .line 246
    :cond_f
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    .line 247
    .line 248
    .line 249
    move-result v0

    .line 250
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    .line 251
    .line 252
    .line 253
    move-result v3

    .line 254
    invoke-virtual {p1, v8}, Landroid/view/MotionEvent;->getPointerId(I)I

    .line 255
    .line 256
    .line 257
    move-result p1

    .line 258
    invoke-virtual {p0, p1, v0, v3}, Lu21;->o(IFF)V

    .line 259
    .line 260
    .line 261
    float-to-int v0, v0

    .line 262
    float-to-int v3, v3

    .line 263
    invoke-virtual {p0, v0, v3}, Lu21;->i(II)Landroid/view/View;

    .line 264
    .line 265
    .line 266
    move-result-object v0

    .line 267
    iget-object v3, p0, Lu21;->s:Landroid/view/View;

    .line 268
    .line 269
    if-ne v0, v3, :cond_10

    .line 270
    .line 271
    iget v3, p0, Lu21;->a:I

    .line 272
    .line 273
    if-ne v3, v7, :cond_10

    .line 274
    .line 275
    invoke-virtual {p0, v0, p1}, Lu21;->t(Landroid/view/View;I)Z

    .line 276
    .line 277
    .line 278
    :cond_10
    iget-object v0, p0, Lu21;->h:[I

    .line 279
    .line 280
    aget p1, v0, p1

    .line 281
    .line 282
    iget v0, p0, Lu21;->p:I

    .line 283
    .line 284
    and-int/2addr p1, v0

    .line 285
    if-eqz p1, :cond_11

    .line 286
    .line 287
    invoke-virtual {v2, v1, v5, v6}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 288
    .line 289
    .line 290
    :cond_11
    :goto_5
    iget p0, p0, Lu21;->a:I

    .line 291
    .line 292
    if-ne p0, v9, :cond_12

    .line 293
    .line 294
    return v9

    .line 295
    :cond_12
    return v8
.end method

.method public final s(Landroid/view/View;II)Z
    .locals 0

    .line 1
    iput-object p1, p0, Lu21;->s:Landroid/view/View;

    .line 2
    .line 3
    const/4 p1, -0x1

    .line 4
    iput p1, p0, Lu21;->c:I

    .line 5
    .line 6
    const/4 p1, 0x0

    .line 7
    invoke-virtual {p0, p2, p3, p1, p1}, Lu21;->j(IIII)Z

    .line 8
    .line 9
    .line 10
    move-result p1

    .line 11
    if-nez p1, :cond_0

    .line 12
    .line 13
    iget p2, p0, Lu21;->a:I

    .line 14
    .line 15
    if-nez p2, :cond_0

    .line 16
    .line 17
    iget-object p2, p0, Lu21;->s:Landroid/view/View;

    .line 18
    .line 19
    if-eqz p2, :cond_0

    .line 20
    .line 21
    const/4 p2, 0x0

    .line 22
    iput-object p2, p0, Lu21;->s:Landroid/view/View;

    .line 23
    .line 24
    :cond_0
    return p1
.end method

.method public final t(Landroid/view/View;I)Z
    .locals 4

    .line 1
    iget-object v0, p0, Lu21;->s:Landroid/view/View;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    if-ne p1, v0, :cond_0

    .line 5
    .line 6
    iget v0, p0, Lu21;->c:I

    .line 7
    .line 8
    if-ne v0, p2, :cond_0

    .line 9
    .line 10
    return v1

    .line 11
    :cond_0
    if-eqz p1, :cond_1

    .line 12
    .line 13
    iget-object v0, p0, Lu21;->r:Landroidx/drawerlayout/widget/a;

    .line 14
    .line 15
    iget-object v2, v0, Landroidx/drawerlayout/widget/a;->d:Landroidx/drawerlayout/widget/DrawerLayout;

    .line 16
    .line 17
    invoke-static {p1}, Landroidx/drawerlayout/widget/DrawerLayout;->i(Landroid/view/View;)Z

    .line 18
    .line 19
    .line 20
    move-result v3

    .line 21
    if-eqz v3, :cond_1

    .line 22
    .line 23
    iget v0, v0, Landroidx/drawerlayout/widget/a;->a:I

    .line 24
    .line 25
    invoke-virtual {v2, p1, v0}, Landroidx/drawerlayout/widget/DrawerLayout;->a(Landroid/view/View;I)Z

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    if-eqz v0, :cond_1

    .line 30
    .line 31
    invoke-virtual {v2, p1}, Landroidx/drawerlayout/widget/DrawerLayout;->f(Landroid/view/View;)I

    .line 32
    .line 33
    .line 34
    move-result v0

    .line 35
    if-nez v0, :cond_1

    .line 36
    .line 37
    iput p2, p0, Lu21;->c:I

    .line 38
    .line 39
    invoke-virtual {p0, p1, p2}, Lu21;->b(Landroid/view/View;I)V

    .line 40
    .line 41
    .line 42
    return v1

    .line 43
    :cond_1
    const/4 p0, 0x0

    .line 44
    return p0
.end method
