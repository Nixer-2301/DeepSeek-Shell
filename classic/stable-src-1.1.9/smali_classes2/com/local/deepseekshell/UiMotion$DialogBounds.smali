.class final Lcom/local/deepseekshell/UiMotion$DialogBounds;
.super Ljava/lang/Object;
.source "UiMotion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/local/deepseekshell/UiMotion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "DialogBounds"
.end annotation


# instance fields
.field animator:Landroid/animation/ValueAnimator;

.field closed:Z

.field final dialog:Landroid/app/Dialog;

.field final owner:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Dialog;Landroid/app/Activity;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds;->dialog:Landroid/app/Dialog;

    iput-object p2, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds;->owner:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method cancel()V
    .locals 2

    .line 42
    iget-object v0, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds;->animator:Landroid/animation/ValueAnimator;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds;->animator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    return-void
.end method

.method close()V
    .locals 1

    .line 43
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds;->closed:Z

    invoke-virtual {p0}, Lcom/local/deepseekshell/UiMotion$DialogBounds;->cancel()V

    return-void
.end method

.method synthetic lambda$resize$0$com-local-deepseekshell-UiMotion$DialogBounds(Landroid/animation/ValueAnimator;IIIILandroid/view/Window;Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds;->animator:Landroid/animation/ValueAnimator;

    if-eq v0, p1, :cond_0

    return-void

    :cond_0
    iget-boolean p1, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds;->closed:Z

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds;->owner:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p7}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    int-to-float p7, p2

    sub-int/2addr p3, p2

    int-to-float p2, p3

    mul-float/2addr p2, p1

    add-float/2addr p7, p2

    invoke-static {p7}, Ljava/lang/Math;->round(F)I

    move-result p2

    int-to-float p3, p4

    sub-int/2addr p5, p4

    int-to-float p4, p5

    mul-float/2addr p4, p1

    add-float/2addr p3, p4

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p6}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p3

    iget p4, p3, Landroid/view/WindowManager$LayoutParams;->width:I

    if-ne p4, p2, :cond_2

    iget p3, p3, Landroid/view/WindowManager$LayoutParams;->height:I

    if-eq p3, p1, :cond_3

    :cond_2
    invoke-virtual {p6, p2, p1}, Landroid/view/Window;->setLayout(II)V

    :cond_3
    return-void

    :cond_4
    :goto_0
    invoke-virtual {p0}, Lcom/local/deepseekshell/UiMotion$DialogBounds;->cancel()V

    return-void
.end method

.method resize(IIZ)V
    .locals 9

    .line 35
    iget-object v0, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v4

    if-eqz v4, :cond_5

    iget-boolean v0, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds;->closed:Z

    if-eqz v0, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-virtual {p0}, Lcom/local/deepseekshell/UiMotion$DialogBounds;->cancel()V

    invoke-virtual {v4}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    invoke-virtual {v4}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    .line 36
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v3, 0x1

    if-lez v2, :cond_1

    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    :goto_0
    iget v5, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    if-lez v5, :cond_2

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    goto :goto_1

    :cond_2
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    :goto_1
    move v6, v0

    .line 37
    if-eqz p3, :cond_4

    invoke-static {}, Lcom/local/deepseekshell/UiMotion;->enabled()Z

    move-result p3

    if-eqz p3, :cond_4

    iget-object p3, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds;->dialog:Landroid/app/Dialog;

    invoke-virtual {p3}, Landroid/app/Dialog;->isShowing()Z

    move-result p3

    if-eqz p3, :cond_4

    if-ne v2, p1, :cond_3

    if-ne v6, p2, :cond_3

    move v5, p1

    move v6, p2

    goto :goto_2

    .line 38
    :cond_3
    const/4 p3, 0x2

    new-array p3, p3, [F

    fill-array-data p3, :array_0

    invoke-static {p3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v3

    iput-object v3, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds;->animator:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0xf0

    invoke-virtual {v3, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance p3, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v0, 0x3fc00000    # 1.5f

    invoke-direct {p3, v0}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v3, p3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 39
    new-instance v1, Lcom/local/deepseekshell/UiMotion$DialogBounds$$ExternalSyntheticLambda0;

    move v5, p1

    move v7, p2

    move-object v8, v4

    move v4, v2

    move-object v2, p0

    invoke-direct/range {v1 .. v8}, Lcom/local/deepseekshell/UiMotion$DialogBounds$$ExternalSyntheticLambda0;-><init>(Lcom/local/deepseekshell/UiMotion$DialogBounds;Landroid/animation/ValueAnimator;IIIILandroid/view/Window;)V

    move v6, v7

    move-object v4, v8

    invoke-virtual {v3, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 40
    new-instance v1, Lcom/local/deepseekshell/UiMotion$DialogBounds$1;

    invoke-direct/range {v1 .. v6}, Lcom/local/deepseekshell/UiMotion$DialogBounds$1;-><init>(Lcom/local/deepseekshell/UiMotion$DialogBounds;Landroid/animation/ValueAnimator;Landroid/view/Window;II)V

    invoke-virtual {v3, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->start()V

    .line 41
    return-void

    .line 37
    :cond_4
    move v5, p1

    move v6, p2

    :goto_2
    invoke-virtual {v4, v5, v6}, Landroid/view/Window;->setLayout(II)V

    return-void

    .line 35
    :cond_5
    :goto_3
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method size(ZZ)V
    .locals 5

    .line 27
    iget-object v0, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds;->closed:Z

    if-eqz v0, :cond_0

    goto/16 :goto_4

    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iget-object v1, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds;->owner:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 28
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    if-lez v1, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds;->owner:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 29
    :goto_0
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    if-lez v2, :cond_2

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds;->owner:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 30
    :goto_1
    if-eqz p1, :cond_3

    goto :goto_2

    :cond_3
    iget-object v2, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds;->owner:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    iget-object v3, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds;->owner:Landroid/app/Activity;

    const/16 v4, 0x14

    invoke-static {v3, v4}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v3

    sub-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 31
    :goto_2
    if-eqz p1, :cond_4

    goto :goto_3

    :cond_4
    iget-object p1, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds;->owner:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float p1, p1

    const v2, 0x3f451eb8    # 0.77f

    mul-float/2addr p1, v2

    float-to-int p1, p1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 32
    :goto_3
    const/4 p1, 0x1

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {p0, v1, p1, p2}, Lcom/local/deepseekshell/UiMotion$DialogBounds;->resize(IIZ)V

    .line 33
    return-void

    .line 27
    :cond_5
    :goto_4
    return-void
.end method
