.class final Lcom/local/deepseekshell/MemorySpaceView;
.super Landroid/view/View;
.source "MemorySpaceView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/local/deepseekshell/MemorySpaceView$Hit;
    }
.end annotation


# instance fields
.field final density:F

.field downX:F

.field downY:F

.field final hits:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/local/deepseekshell/MemorySpaceView$Hit;",
            ">;"
        }
    .end annotation
.end field

.field lastX:F

.field lastY:F

.field final model:Lcom/local/deepseekshell/MemorySpaceModel;

.field moved:Z

.field onSelect:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final paint:Landroid/graphics/Paint;

.field panX:F

.field panY:F

.field pitch:F

.field final scale:Landroid/view/ScaleGestureDetector;

.field scaled:Z

.field selected:I

.field private final wordLayouts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/text/StaticLayout;",
            ">;"
        }
    .end annotation
.end field

.field private wordSize:F

.field private wordWidth:I

.field words:Z

.field yaw:F

.field zoom:F


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/local/deepseekshell/MemorySpaceModel;)V
    .locals 2

    .line 18
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 13
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/local/deepseekshell/MemorySpaceView;->hits:Ljava/util/List;

    .line 14
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/local/deepseekshell/MemorySpaceView;->words:Z

    const/4 v1, -0x1

    iput v1, p0, Lcom/local/deepseekshell/MemorySpaceView;->selected:I

    const v1, 0x3e8f5c29    # 0.28f

    iput v1, p0, Lcom/local/deepseekshell/MemorySpaceView;->yaw:F

    const v1, -0x41dc28f6    # -0.16f

    iput v1, p0, Lcom/local/deepseekshell/MemorySpaceView;->pitch:F

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lcom/local/deepseekshell/MemorySpaceView;->zoom:F

    .line 16
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/local/deepseekshell/MemorySpaceView;->wordLayouts:Ljava/util/Map;

    .line 18
    iput-object p2, p0, Lcom/local/deepseekshell/MemorySpaceView;->model:Lcom/local/deepseekshell/MemorySpaceModel;

    invoke-virtual {p0}, Lcom/local/deepseekshell/MemorySpaceView;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    iput p2, p0, Lcom/local/deepseekshell/MemorySpaceView;->density:F

    const-string p2, "\u8bb0\u5fc6\u7a7a\u95f4\uff0c\u53ef\u62d6\u52a8\u65cb\u8f6c\u3001\u53cc\u6307\u7f29\u653e\uff1b\u53ef\u8bfb\u5217\u8868\u63d0\u4f9b\u5b8c\u6574\u65e0\u969c\u788d\u5165\u53e3"

    invoke-virtual {p0, p2}, Lcom/local/deepseekshell/MemorySpaceView;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MemorySpaceView;->setFocusable(Z)V

    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MemorySpaceView;->setClickable(Z)V

    .line 19
    new-instance p2, Landroid/view/ScaleGestureDetector;

    new-instance v0, Lcom/local/deepseekshell/MemorySpaceView$1;

    invoke-direct {v0, p0}, Lcom/local/deepseekshell/MemorySpaceView$1;-><init>(Lcom/local/deepseekshell/MemorySpaceView;)V

    invoke-direct {p2, p1, v0}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object p2, p0, Lcom/local/deepseekshell/MemorySpaceView;->scale:Landroid/view/ScaleGestureDetector;

    .line 20
    return-void
.end method

.method private intercept(Z)V
    .locals 1

    .line 65
    invoke-virtual {p0}, Lcom/local/deepseekshell/MemorySpaceView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/local/deepseekshell/MemorySpaceView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$onDraw$0(Lcom/local/deepseekshell/MemorySpaceView$Hit;Lcom/local/deepseekshell/MemorySpaceView$Hit;)I
    .locals 0

    .line 40
    iget p1, p1, Lcom/local/deepseekshell/MemorySpaceView$Hit;->z:F

    iget p0, p0, Lcom/local/deepseekshell/MemorySpaceView$Hit;->z:F

    invoke-static {p1, p0}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    return p0
.end method

.method private wordLayout(I)Landroid/text/StaticLayout;
    .locals 7

    .line 52
    const/high16 v0, 0x43140000    # 148.0f

    iget v1, p0, Lcom/local/deepseekshell/MemorySpaceView;->density:F

    mul-float/2addr v1, v0

    invoke-virtual {p0}, Lcom/local/deepseekshell/MemorySpaceView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const v2, 0x3ee147ae    # 0.44f

    mul-float/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    float-to-int v0, v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0}, Lcom/local/deepseekshell/MemorySpaceView;->wordTextSize()F

    move-result v2

    iget v3, p0, Lcom/local/deepseekshell/MemorySpaceView;->wordWidth:I

    if-ne v0, v3, :cond_0

    iget v3, p0, Lcom/local/deepseekshell/MemorySpaceView;->wordSize:F

    cmpl-float v3, v2, v3

    if-eqz v3, :cond_1

    :cond_0
    iget-object v3, p0, Lcom/local/deepseekshell/MemorySpaceView;->wordLayouts:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->clear()V

    iput v0, p0, Lcom/local/deepseekshell/MemorySpaceView;->wordWidth:I

    iput v2, p0, Lcom/local/deepseekshell/MemorySpaceView;->wordSize:F

    .line 53
    :cond_1
    iget-object v3, p0, Lcom/local/deepseekshell/MemorySpaceView;->wordLayouts:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/text/StaticLayout;

    if-eqz v3, :cond_2

    return-object v3

    :cond_2
    iget-object v3, p0, Lcom/local/deepseekshell/MemorySpaceView;->model:Lcom/local/deepseekshell/MemorySpaceModel;

    iget-object v3, v3, Lcom/local/deepseekshell/MemorySpaceModel;->nodes:Ljava/util/List;

    invoke-interface {v3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/local/deepseekshell/MemorySpaceModel$Node;

    iget-object v3, v3, Lcom/local/deepseekshell/MemorySpaceModel$Node;->wordText:Ljava/lang/String;

    new-instance v4, Landroid/text/TextPaint;

    const/16 v5, 0x81

    invoke-direct {v4, v5}, Landroid/text/TextPaint;-><init>(I)V

    invoke-virtual {v4, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v4, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 54
    invoke-static {v3, v4}, Landroid/text/Layout;->getDesiredWidth(Ljava/lang/CharSequence;Landroid/text/TextPaint;)F

    move-result v2

    float-to-double v5, v2

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-int v2, v5

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 55
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v3, v2, v1, v4, v0}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    sget-object v1, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    invoke-virtual {v0, v1}, Landroid/text/StaticLayout$Builder;->setAlignment(Landroid/text/Layout$Alignment;)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/text/StaticLayout$Builder;->setIncludePad(Z)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    const/4 v1, 0x0

    const v3, 0x3f8f5c29    # 1.12f

    invoke-virtual {v0, v1, v3}, Landroid/text/StaticLayout$Builder;->setLineSpacing(FF)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/text/StaticLayout$Builder;->setBreakStrategy(I)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/text/StaticLayout$Builder;->setHyphenationFrequency(I)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/local/deepseekshell/MemorySpaceView;->wordLayouts:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method


# virtual methods
.method mode(Z)V
    .locals 0

    .line 21
    iput-boolean p1, p0, Lcom/local/deepseekshell/MemorySpaceView;->words:Z

    const/4 p1, -0x1

    iput p1, p0, Lcom/local/deepseekshell/MemorySpaceView;->selected:I

    invoke-virtual {p0}, Lcom/local/deepseekshell/MemorySpaceView;->reset()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 22

    .line 23
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    const v2, -0xefe8dd

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    iget-object v2, v0, Lcom/local/deepseekshell/MemorySpaceView;->hits:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    invoke-virtual {v0}, Lcom/local/deepseekshell/MemorySpaceView;->getWidth()I

    move-result v2

    int-to-float v7, v2

    invoke-virtual {v0}, Lcom/local/deepseekshell/MemorySpaceView;->getHeight()I

    move-result v2

    int-to-float v8, v2

    invoke-static {v7, v8}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const v3, 0x3ea8f5c3    # 0.33f

    mul-float/2addr v2, v3

    iget v3, v0, Lcom/local/deepseekshell/MemorySpaceView;->zoom:F

    mul-float/2addr v2, v3

    .line 25
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 26
    const/4 v12, 0x0

    :goto_0
    iget-object v3, v0, Lcom/local/deepseekshell/MemorySpaceView;->model:Lcom/local/deepseekshell/MemorySpaceModel;

    iget-object v3, v3, Lcom/local/deepseekshell/MemorySpaceModel;->nodes:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v12, v3, :cond_0

    iget-object v3, v0, Lcom/local/deepseekshell/MemorySpaceView;->model:Lcom/local/deepseekshell/MemorySpaceModel;

    iget-object v3, v3, Lcom/local/deepseekshell/MemorySpaceModel;->nodes:Ljava/util/List;

    invoke-interface {v3, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/local/deepseekshell/MemorySpaceModel$Node;

    iget v4, v3, Lcom/local/deepseekshell/MemorySpaceModel$Node;->x:F

    float-to-double v4, v4

    iget v6, v0, Lcom/local/deepseekshell/MemorySpaceView;->yaw:F

    float-to-double v14, v6

    invoke-static {v14, v15}, Ljava/lang/Math;->cos(D)D

    move-result-wide v14

    mul-double/2addr v4, v14

    iget v6, v3, Lcom/local/deepseekshell/MemorySpaceModel$Node;->z:F

    float-to-double v14, v6

    iget v6, v0, Lcom/local/deepseekshell/MemorySpaceView;->yaw:F

    const/high16 v16, 0x40800000    # 4.0f

    float-to-double v10, v6

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    mul-double/2addr v14, v10

    sub-double/2addr v4, v14

    double-to-float v4, v4

    iget v5, v3, Lcom/local/deepseekshell/MemorySpaceModel$Node;->x:F

    float-to-double v5, v5

    iget v10, v0, Lcom/local/deepseekshell/MemorySpaceView;->yaw:F

    float-to-double v10, v10

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    mul-double/2addr v5, v10

    iget v10, v3, Lcom/local/deepseekshell/MemorySpaceModel$Node;->z:F

    float-to-double v10, v10

    iget v14, v0, Lcom/local/deepseekshell/MemorySpaceView;->yaw:F

    float-to-double v14, v14

    invoke-static {v14, v15}, Ljava/lang/Math;->cos(D)D

    move-result-wide v14

    mul-double/2addr v10, v14

    add-double/2addr v5, v10

    double-to-float v5, v5

    iget v6, v3, Lcom/local/deepseekshell/MemorySpaceModel$Node;->y:F

    float-to-double v10, v6

    iget v6, v0, Lcom/local/deepseekshell/MemorySpaceView;->pitch:F

    float-to-double v14, v6

    invoke-static {v14, v15}, Ljava/lang/Math;->cos(D)D

    move-result-wide v14

    mul-double/2addr v10, v14

    float-to-double v5, v5

    iget v14, v0, Lcom/local/deepseekshell/MemorySpaceView;->pitch:F

    float-to-double v14, v14

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    mul-double/2addr v14, v5

    sub-double/2addr v10, v14

    double-to-float v10, v10

    iget v3, v3, Lcom/local/deepseekshell/MemorySpaceModel$Node;->y:F

    float-to-double v14, v3

    iget v3, v0, Lcom/local/deepseekshell/MemorySpaceView;->pitch:F

    move-wide/from16 v17, v14

    const/high16 v11, 0x40000000    # 2.0f

    float-to-double v13, v3

    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    mul-double v14, v17, v13

    iget v3, v0, Lcom/local/deepseekshell/MemorySpaceView;->pitch:F

    move/from16 v17, v11

    move v13, v12

    float-to-double v11, v3

    invoke-static {v11, v12}, Ljava/lang/Math;->cos(D)D

    move-result-wide v11

    mul-double/2addr v5, v11

    add-double/2addr v14, v5

    double-to-float v15, v14

    const v3, 0x40733333    # 3.8f

    add-float v5, v15, v3

    div-float/2addr v3, v5

    div-float v5, v7, v17

    iget v6, v0, Lcom/local/deepseekshell/MemorySpaceView;->panX:F

    add-float/2addr v5, v6

    mul-float/2addr v4, v2

    mul-float/2addr v4, v3

    add-float/2addr v5, v4

    div-float v4, v8, v17

    iget v6, v0, Lcom/local/deepseekshell/MemorySpaceView;->panY:F

    add-float/2addr v4, v6

    mul-float/2addr v10, v2

    mul-float/2addr v10, v3

    add-float/2addr v4, v10

    .line 28
    iget v3, v0, Lcom/local/deepseekshell/MemorySpaceView;->density:F

    iget-object v6, v0, Lcom/local/deepseekshell/MemorySpaceView;->model:Lcom/local/deepseekshell/MemorySpaceModel;

    iget-object v6, v6, Lcom/local/deepseekshell/MemorySpaceModel;->nodes:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    int-to-double v10, v6

    invoke-static {v10, v11}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v10

    double-to-float v6, v10

    mul-float v6, v6, v16

    const/high16 v10, 0x42000000    # 32.0f

    invoke-static {v10, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    mul-float/2addr v3, v6

    iget v6, v0, Lcom/local/deepseekshell/MemorySpaceView;->zoom:F

    float-to-double v10, v6

    invoke-static {v10, v11}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v10

    double-to-float v6, v10

    mul-float/2addr v3, v6

    .line 29
    move v12, v13

    int-to-double v10, v12

    const-wide v13, 0x4003331e3a7daa50L    # 2.39996

    mul-double/2addr v10, v13

    invoke-static {v10, v11}, Ljava/lang/Math;->cos(D)D

    move-result-wide v13

    double-to-float v6, v13

    mul-float/2addr v6, v3

    add-float v13, v5, v6

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v5, v5

    mul-float/2addr v5, v3

    add-float v14, v4, v5

    .line 30
    new-instance v11, Lcom/local/deepseekshell/MemorySpaceView$Hit;

    const/16 v16, 0x0

    invoke-direct/range {v11 .. v16}, Lcom/local/deepseekshell/MemorySpaceView$Hit;-><init>(IFFFLandroid/graphics/RectF;)V

    invoke-interface {v9, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 26
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_0

    .line 34
    :cond_0
    const/high16 v16, 0x40800000    # 4.0f

    const/high16 v17, 0x40000000    # 2.0f

    iget-boolean v2, v0, Lcom/local/deepseekshell/MemorySpaceView;->words:Z

    const/16 v10, 0xc

    if-nez v2, :cond_6

    .line 35
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [F

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v3

    new-array v3, v3, [F

    const/4 v4, 0x0

    :goto_1
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_1

    invoke-interface {v9, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/local/deepseekshell/MemorySpaceView$Hit;

    iget v5, v5, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    aput v5, v2, v4

    invoke-interface {v9, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/local/deepseekshell/MemorySpaceView$Hit;

    iget v5, v5, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    aput v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 36
    :cond_1
    iget v4, v0, Lcom/local/deepseekshell/MemorySpaceView;->density:F

    const/high16 v5, 0x41500000    # 13.0f

    mul-float/2addr v4, v5

    .line 37
    const/4 v5, 0x0

    :goto_2
    if-ge v5, v10, :cond_6

    const/4 v6, 0x0

    :goto_3
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v12

    if-ge v6, v12, :cond_5

    invoke-interface {v9, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/local/deepseekshell/MemorySpaceView$Hit;

    add-int/lit8 v13, v6, 0x1

    move v14, v13

    :goto_4
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v15

    if-ge v14, v15, :cond_4

    invoke-interface {v9, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/local/deepseekshell/MemorySpaceView$Hit;

    iget v10, v15, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    iget v11, v12, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    sub-float/2addr v10, v11

    iget v11, v15, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    iget v1, v12, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    sub-float/2addr v11, v1

    move-object/from16 v19, v2

    float-to-double v1, v10

    move-object/from16 v20, v3

    move/from16 v21, v4

    float-to-double v3, v11

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v1

    double-to-float v1, v1

    cmpg-float v2, v1, v21

    if-gez v2, :cond_3

    const v2, 0x3c23d70a    # 0.01f

    cmpg-float v2, v1, v2

    if-gez v2, :cond_2

    const/high16 v10, 0x3f800000    # 1.0f

    move v1, v10

    const/4 v11, 0x0

    :cond_2
    sub-float v4, v21, v1

    const/high16 v2, 0x3e800000    # 0.25f

    mul-float/2addr v4, v2

    div-float/2addr v4, v1

    iget v1, v12, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    mul-float/2addr v10, v4

    sub-float/2addr v1, v10

    iput v1, v12, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    iget v1, v12, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    mul-float/2addr v11, v4

    sub-float/2addr v1, v11

    iput v1, v12, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    iget v1, v15, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    add-float/2addr v1, v10

    iput v1, v15, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    iget v1, v15, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    add-float/2addr v1, v11

    iput v1, v15, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    :cond_3
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v1, p1

    move-object/from16 v2, v19

    move-object/from16 v3, v20

    move/from16 v4, v21

    const/16 v10, 0xc

    goto :goto_4

    :cond_4
    move-object/from16 v19, v2

    move-object/from16 v20, v3

    move/from16 v21, v4

    iget v1, v12, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    aget v2, v19, v6

    iget v3, v12, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    sub-float/2addr v2, v3

    const v3, 0x3ccccccd    # 0.025f

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    iput v1, v12, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    iget v1, v12, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    aget v2, v20, v6

    iget v4, v12, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    sub-float/2addr v2, v4

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    iput v1, v12, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    move-object/from16 v1, p1

    move v6, v13

    move-object/from16 v2, v19

    move-object/from16 v3, v20

    move/from16 v4, v21

    const/16 v10, 0xc

    goto/16 :goto_3

    :cond_5
    move-object/from16 v19, v2

    move-object/from16 v20, v3

    move/from16 v21, v4

    add-int/lit8 v5, v5, 0x1

    move-object/from16 v1, p1

    const/16 v10, 0xc

    goto/16 :goto_2

    .line 39
    :cond_6
    iget v1, v0, Lcom/local/deepseekshell/MemorySpaceView;->selected:I

    if-ltz v1, :cond_9

    iget-object v1, v0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/local/deepseekshell/MemorySpaceView;->density:F

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, v0, Lcom/local/deepseekshell/MemorySpaceView;->model:Lcom/local/deepseekshell/MemorySpaceModel;

    iget-object v1, v1, Lcom/local/deepseekshell/MemorySpaceModel;->edges:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_5
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/local/deepseekshell/MemorySpaceModel$Edge;

    iget v2, v1, Lcom/local/deepseekshell/MemorySpaceModel$Edge;->from:I

    iget v3, v0, Lcom/local/deepseekshell/MemorySpaceView;->selected:I

    if-eq v2, v3, :cond_8

    iget v2, v1, Lcom/local/deepseekshell/MemorySpaceModel$Edge;->to:I

    iget v3, v0, Lcom/local/deepseekshell/MemorySpaceView;->selected:I

    if-ne v2, v3, :cond_7

    goto :goto_6

    :cond_7
    move-object/from16 v1, p1

    goto :goto_5

    :cond_8
    :goto_6
    iget v2, v1, Lcom/local/deepseekshell/MemorySpaceModel$Edge;->from:I

    invoke-interface {v9, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/local/deepseekshell/MemorySpaceView$Hit;

    iget v1, v1, Lcom/local/deepseekshell/MemorySpaceModel$Edge;->to:I

    invoke-interface {v9, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/local/deepseekshell/MemorySpaceView$Hit;

    iget-object v3, v0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    const v4, -0x77624611

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget v3, v2, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    iget v2, v2, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    iget v4, v1, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    iget v5, v1, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    iget-object v6, v0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    move v1, v3

    move v3, v2

    move v2, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_5

    :cond_9
    move-object/from16 v1, p1

    .line 40
    new-instance v2, Lcom/local/deepseekshell/MemorySpaceView$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/local/deepseekshell/MemorySpaceView$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v9, v2}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 41
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/high16 v4, 0x41800000    # 16.0f

    if-eqz v3, :cond_1b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;

    iget-object v5, v0, Lcom/local/deepseekshell/MemorySpaceView;->model:Lcom/local/deepseekshell/MemorySpaceModel;

    iget-object v5, v5, Lcom/local/deepseekshell/MemorySpaceModel;->nodes:Ljava/util/List;

    iget v6, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->index:I

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/local/deepseekshell/MemorySpaceModel$Node;

    iget v6, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->index:I

    iget v9, v0, Lcom/local/deepseekshell/MemorySpaceView;->selected:I

    if-ne v6, v9, :cond_a

    const/4 v6, 0x1

    goto :goto_8

    :cond_a
    const/4 v6, 0x0

    :goto_8
    iget-boolean v9, v5, Lcom/local/deepseekshell/MemorySpaceModel$Node;->indexed:Z

    if-eqz v9, :cond_b

    sget-object v9, Lcom/local/deepseekshell/MemorySpaceModel;->COLORS:[I

    iget v10, v5, Lcom/local/deepseekshell/MemorySpaceModel$Node;->cluster:I

    rem-int/lit8 v10, v10, 0x5

    aget v9, v9, v10

    goto :goto_9

    :cond_b
    const v9, -0x786e61

    :goto_9
    iget v10, v0, Lcom/local/deepseekshell/MemorySpaceView;->density:F

    iget-object v11, v0, Lcom/local/deepseekshell/MemorySpaceView;->model:Lcom/local/deepseekshell/MemorySpaceModel;

    iget v12, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->index:I

    invoke-virtual {v11, v12}, Lcom/local/deepseekshell/MemorySpaceModel;->degree(I)I

    move-result v11

    const/4 v12, 0x2

    const/high16 v13, 0x40600000    # 3.5f

    if-le v11, v12, :cond_c

    const v11, 0x40933333    # 4.6f

    goto :goto_a

    :cond_c
    iget-object v11, v0, Lcom/local/deepseekshell/MemorySpaceView;->model:Lcom/local/deepseekshell/MemorySpaceModel;

    iget v12, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->index:I

    invoke-virtual {v11, v12}, Lcom/local/deepseekshell/MemorySpaceModel;->degree(I)I

    move-result v11

    if-lez v11, :cond_d

    move v11, v13

    goto :goto_a

    :cond_d
    const v11, 0x402ccccd    # 2.7f

    :goto_a
    mul-float/2addr v10, v11

    iget-boolean v11, v0, Lcom/local/deepseekshell/MemorySpaceView;->words:Z

    if-nez v11, :cond_f

    iget v11, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    const/high16 v12, -0x3d380000    # -100.0f

    cmpg-float v11, v11, v12

    if-ltz v11, :cond_e

    iget v11, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    const/high16 v14, 0x42c80000    # 100.0f

    add-float v15, v7, v14

    cmpl-float v11, v11, v15

    if-gtz v11, :cond_e

    iget v11, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    cmpg-float v11, v11, v12

    if-ltz v11, :cond_e

    iget v11, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    add-float/2addr v14, v8

    cmpl-float v11, v11, v14

    if-lez v11, :cond_f

    :cond_e
    goto :goto_7

    .line 42
    :cond_f
    iget-object v11, v0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    sget-object v12, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v11, v0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v11, v9}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v9, v0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    iget-boolean v11, v5, Lcom/local/deepseekshell/MemorySpaceModel$Node;->indexed:Z

    const/16 v12, 0xe6

    if-eqz v11, :cond_10

    move v11, v12

    goto :goto_b

    :cond_10
    const/16 v11, 0x78

    :goto_b
    invoke-virtual {v9, v11}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 43
    iget-boolean v9, v0, Lcom/local/deepseekshell/MemorySpaceView;->words:Z

    if-eqz v9, :cond_15

    iget v4, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->index:I

    invoke-direct {v0, v4}, Lcom/local/deepseekshell/MemorySpaceView;->wordLayout(I)Landroid/text/StaticLayout;

    move-result-object v4

    iget v9, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    invoke-virtual {v4}, Landroid/text/StaticLayout;->getWidth()I

    move-result v10

    int-to-float v10, v10

    div-float v10, v10, v17

    sub-float/2addr v9, v10

    iget v10, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    invoke-virtual {v4}, Landroid/text/StaticLayout;->getHeight()I

    move-result v12

    int-to-float v12, v12

    div-float v12, v12, v17

    sub-float/2addr v10, v12

    new-instance v12, Landroid/graphics/RectF;

    iget v13, v0, Lcom/local/deepseekshell/MemorySpaceView;->density:F

    mul-float v13, v13, v16

    sub-float v13, v9, v13

    iget v14, v0, Lcom/local/deepseekshell/MemorySpaceView;->density:F

    const/high16 v15, 0x40400000    # 3.0f

    mul-float/2addr v14, v15

    sub-float v14, v10, v14

    const/high16 v19, 0x40c00000    # 6.0f

    invoke-virtual {v4}, Landroid/text/StaticLayout;->getWidth()I

    move-result v11

    int-to-float v11, v11

    add-float/2addr v11, v9

    move/from16 v20, v15

    iget v15, v0, Lcom/local/deepseekshell/MemorySpaceView;->density:F

    mul-float v15, v15, v16

    add-float/2addr v11, v15

    invoke-virtual {v4}, Landroid/text/StaticLayout;->getHeight()I

    move-result v15

    int-to-float v15, v15

    add-float/2addr v15, v10

    move-object/from16 v21, v2

    iget v2, v0, Lcom/local/deepseekshell/MemorySpaceView;->density:F

    mul-float v2, v2, v20

    add-float/2addr v15, v2

    invoke-direct {v12, v13, v14, v11, v15}, Landroid/graphics/RectF;-><init>(FFFF)V

    new-instance v2, Landroid/graphics/RectF;

    const/4 v11, 0x0

    invoke-direct {v2, v11, v11, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-static {v12, v2}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v2

    if-nez v2, :cond_11

    move-object/from16 v2, v21

    goto/16 :goto_7

    .line 44
    :cond_11
    if-eqz v6, :cond_12

    iget-object v2, v0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    const v13, -0xd9c8ac

    invoke-virtual {v2, v13}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    const/16 v13, 0xd2

    invoke-virtual {v2, v13}, Landroid/graphics/Paint;->setAlpha(I)V

    iget v2, v0, Lcom/local/deepseekshell/MemorySpaceView;->density:F

    mul-float v2, v2, v19

    iget v13, v0, Lcom/local/deepseekshell/MemorySpaceView;->density:F

    mul-float v13, v13, v19

    iget-object v14, v0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v12, v2, v13, v14}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 45
    :cond_12
    invoke-virtual {v4}, Landroid/text/StaticLayout;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    if-eqz v6, :cond_13

    const v5, -0x120b01

    goto :goto_c

    :cond_13
    iget-boolean v5, v5, Lcom/local/deepseekshell/MemorySpaceModel$Node;->indexed:Z

    if-eqz v5, :cond_14

    const v5, -0x342712

    goto :goto_c

    :cond_14
    const v5, -0x7a6e5d

    :goto_c
    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->setColor(I)V

    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    move-result v2

    invoke-virtual {v1, v9, v10}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {v4, v1}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    iput-object v12, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->rect:Landroid/graphics/RectF;

    goto/16 :goto_e

    .line 46
    :cond_15
    move-object/from16 v21, v2

    const/4 v11, 0x0

    const/high16 v19, 0x40c00000    # 6.0f

    iget-object v2, v0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    const/16 v9, 0x16

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setAlpha(I)V

    iget v2, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    iget v9, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    mul-float/2addr v13, v10

    iget-object v14, v0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v9, v13, v14}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v2, v0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v12}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-boolean v2, v5, Lcom/local/deepseekshell/MemorySpaceModel$Node;->ai:Z

    if-eqz v2, :cond_16

    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    iget v9, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    iget v12, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    const v13, 0x3fd9999a    # 1.7f

    mul-float/2addr v13, v10

    sub-float/2addr v12, v13

    invoke-virtual {v2, v9, v12}, Landroid/graphics/Path;->moveTo(FF)V

    iget v9, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    const/high16 v12, 0x3f000000    # 0.5f

    mul-float/2addr v12, v10

    add-float/2addr v9, v12

    iget v14, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    sub-float/2addr v14, v12

    invoke-virtual {v2, v9, v14}, Landroid/graphics/Path;->lineTo(FF)V

    iget v9, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    add-float/2addr v9, v13

    iget v14, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    invoke-virtual {v2, v9, v14}, Landroid/graphics/Path;->lineTo(FF)V

    iget v9, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    add-float/2addr v9, v12

    iget v14, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    add-float/2addr v14, v12

    invoke-virtual {v2, v9, v14}, Landroid/graphics/Path;->lineTo(FF)V

    iget v9, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    iget v14, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    add-float/2addr v14, v13

    invoke-virtual {v2, v9, v14}, Landroid/graphics/Path;->lineTo(FF)V

    iget v9, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    sub-float/2addr v9, v12

    iget v14, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    add-float/2addr v14, v12

    invoke-virtual {v2, v9, v14}, Landroid/graphics/Path;->lineTo(FF)V

    iget v9, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    sub-float/2addr v9, v13

    iget v13, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    invoke-virtual {v2, v9, v13}, Landroid/graphics/Path;->lineTo(FF)V

    iget v9, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    sub-float/2addr v9, v12

    iget v13, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    sub-float/2addr v13, v12

    invoke-virtual {v2, v9, v13}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    iget-object v9, v0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v9}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_d

    :cond_16
    iget-object v2, v0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    iget v9, v0, Lcom/local/deepseekshell/MemorySpaceView;->density:F

    const v12, 0x3fa66666    # 1.3f

    mul-float/2addr v9, v12

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget v2, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    iget v9, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    iget-object v12, v0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v9, v10, v12}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v2, v0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    :goto_d
    new-instance v2, Landroid/graphics/RectF;

    iget v9, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    iget v12, v0, Lcom/local/deepseekshell/MemorySpaceView;->density:F

    mul-float/2addr v12, v4

    sub-float/2addr v9, v12

    iget v12, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    iget v13, v0, Lcom/local/deepseekshell/MemorySpaceView;->density:F

    mul-float/2addr v13, v4

    sub-float/2addr v12, v13

    iget v13, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    iget v14, v0, Lcom/local/deepseekshell/MemorySpaceView;->density:F

    mul-float/2addr v14, v4

    add-float/2addr v13, v14

    iget v14, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    iget v15, v0, Lcom/local/deepseekshell/MemorySpaceView;->density:F

    mul-float/2addr v15, v4

    add-float/2addr v14, v15

    invoke-direct {v2, v9, v12, v13, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v2, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->rect:Landroid/graphics/RectF;

    if-nez v6, :cond_17

    iget v2, v0, Lcom/local/deepseekshell/MemorySpaceView;->zoom:F

    cmpl-float v2, v2, v17

    if-lez v2, :cond_18

    :cond_17
    iget-object v2, v0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    const v4, -0x211707

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Lcom/local/deepseekshell/MemorySpaceView;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->scaledDensity:F

    const/high16 v9, 0x41400000    # 12.0f

    mul-float/2addr v4, v9

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v2, v5, Lcom/local/deepseekshell/MemorySpaceModel$Node;->label:Ljava/lang/String;

    iget v4, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    add-float/2addr v4, v10

    const/high16 v5, 0x40a00000    # 5.0f

    iget v9, v0, Lcom/local/deepseekshell/MemorySpaceView;->density:F

    mul-float/2addr v9, v5

    add-float/2addr v4, v9

    iget v5, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    iget v9, v0, Lcom/local/deepseekshell/MemorySpaceView;->density:F

    mul-float v9, v9, v19

    sub-float/2addr v5, v9

    iget-object v9, v0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v5, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 47
    :cond_18
    :goto_e
    if-eqz v6, :cond_1a

    iget-object v2, v0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    const v4, -0x1e1401

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    iget v4, v0, Lcom/local/deepseekshell/MemorySpaceView;->density:F

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget v2, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    iget v4, v3, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    iget-boolean v5, v0, Lcom/local/deepseekshell/MemorySpaceView;->words:Z

    if-eqz v5, :cond_19

    const/16 v5, 0x12

    goto :goto_f

    :cond_19
    const/16 v5, 0xc

    :goto_f
    int-to-float v5, v5

    iget v6, v0, Lcom/local/deepseekshell/MemorySpaceView;->density:F

    mul-float/2addr v5, v6

    iget-object v6, v0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v2, v0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    :cond_1a
    iget-object v2, v0, Lcom/local/deepseekshell/MemorySpaceView;->hits:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 48
    move-object/from16 v2, v21

    goto/16 :goto_7

    .line 49
    :cond_1b
    iget-object v2, v0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, v0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Lcom/local/deepseekshell/MemorySpaceView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->scaledDensity:F

    const/high16 v5, 0x41300000    # 11.0f

    mul-float/2addr v3, v5

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v2, v0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    const v3, -0x726351

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lcom/local/deepseekshell/MemorySpaceView;->model:Lcom/local/deepseekshell/MemorySpaceModel;

    iget-object v2, v2, Lcom/local/deepseekshell/MemorySpaceModel;->nodes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1c

    const-string v2, "\u8fd8\u6ca1\u6709\u8bb0\u5fc6\uff0c\u5148\u4fdd\u5b58\u4e00\u6761\u5427"

    goto :goto_10

    :cond_1c
    const-string v2, "\u62d6\u52a8\u65cb\u8f6c \u00b7 \u53cc\u6307\u7f29\u653e \u00b7 \u70b9\u51fb\u67e5\u770b"

    :goto_10
    iget v3, v0, Lcom/local/deepseekshell/MemorySpaceView;->density:F

    mul-float/2addr v3, v4

    const/high16 v4, 0x41900000    # 18.0f

    iget v5, v0, Lcom/local/deepseekshell/MemorySpaceView;->density:F

    mul-float/2addr v5, v4

    sub-float/2addr v8, v5

    iget-object v4, v0, Lcom/local/deepseekshell/MemorySpaceView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v8, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 50
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 12

    .line 57
    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceView;->scale:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    packed-switch v2, :pswitch_data_0

    .line 63
    :pswitch_0
    return v4

    .line 59
    :pswitch_1
    iput-boolean v4, p0, Lcom/local/deepseekshell/MemorySpaceView;->scaled:Z

    return v4

    .line 62
    :pswitch_2
    invoke-direct {p0, v3}, Lcom/local/deepseekshell/MemorySpaceView;->intercept(Z)V

    return v4

    .line 60
    :pswitch_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result p1

    if-ne p1, v4, :cond_1

    iget-object p1, p0, Lcom/local/deepseekshell/MemorySpaceView;->scale:Landroid/view/ScaleGestureDetector;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result p1

    if-nez p1, :cond_1

    iget-boolean p1, p0, Lcom/local/deepseekshell/MemorySpaceView;->scaled:Z

    if-nez p1, :cond_1

    iget p1, p0, Lcom/local/deepseekshell/MemorySpaceView;->lastX:F

    sub-float p1, v0, p1

    iget v2, p0, Lcom/local/deepseekshell/MemorySpaceView;->lastY:F

    sub-float v2, v1, v2

    iget v3, p0, Lcom/local/deepseekshell/MemorySpaceView;->downX:F

    sub-float v3, v0, v3

    float-to-double v5, v3

    iget v3, p0, Lcom/local/deepseekshell/MemorySpaceView;->downY:F

    sub-float v3, v1, v3

    float-to-double v7, v3

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v5

    const/high16 v3, 0x41000000    # 8.0f

    iget v7, p0, Lcom/local/deepseekshell/MemorySpaceView;->density:F

    mul-float/2addr v7, v3

    float-to-double v7, v7

    cmpl-double v3, v5, v7

    if-lez v3, :cond_0

    iput-boolean v4, p0, Lcom/local/deepseekshell/MemorySpaceView;->moved:Z

    :cond_0
    iget v3, p0, Lcom/local/deepseekshell/MemorySpaceView;->yaw:F

    const v5, 0x3bc49ba6    # 0.006f

    mul-float/2addr p1, v5

    add-float/2addr v3, p1

    iput v3, p0, Lcom/local/deepseekshell/MemorySpaceView;->yaw:F

    iget p1, p0, Lcom/local/deepseekshell/MemorySpaceView;->pitch:F

    mul-float/2addr v2, v5

    add-float/2addr p1, v2

    const v2, 0x3f99999a    # 1.2f

    invoke-static {v2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const v2, -0x40666666    # -1.2f

    invoke-static {v2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/local/deepseekshell/MemorySpaceView;->pitch:F

    invoke-virtual {p0}, Lcom/local/deepseekshell/MemorySpaceView;->invalidate()V

    :cond_1
    iput v0, p0, Lcom/local/deepseekshell/MemorySpaceView;->lastX:F

    iput v1, p0, Lcom/local/deepseekshell/MemorySpaceView;->lastY:F

    return v4

    .line 61
    :pswitch_4
    iget-boolean p1, p0, Lcom/local/deepseekshell/MemorySpaceView;->moved:Z

    if-nez p1, :cond_5

    iget-boolean p1, p0, Lcom/local/deepseekshell/MemorySpaceView;->scaled:Z

    if-nez p1, :cond_5

    iget-object p1, p0, Lcom/local/deepseekshell/MemorySpaceView;->hits:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v2, 0x0

    const-wide v5, 0x7fefffffffffffffL    # Double.MAX_VALUE

    :cond_2
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/local/deepseekshell/MemorySpaceView$Hit;

    iget-object v8, v7, Lcom/local/deepseekshell/MemorySpaceView$Hit;->rect:Landroid/graphics/RectF;

    if-eqz v8, :cond_2

    iget-object v8, v7, Lcom/local/deepseekshell/MemorySpaceView$Hit;->rect:Landroid/graphics/RectF;

    invoke-virtual {v8, v0, v1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v8

    if-eqz v8, :cond_2

    iget v8, v7, Lcom/local/deepseekshell/MemorySpaceView$Hit;->x:F

    sub-float/2addr v8, v0

    float-to-double v8, v8

    iget v10, v7, Lcom/local/deepseekshell/MemorySpaceView$Hit;->y:F

    sub-float/2addr v10, v1

    float-to-double v10, v10

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v8

    cmpg-double v10, v8, v5

    if-gez v10, :cond_2

    move-object v2, v7

    move-wide v5, v8

    goto :goto_0

    :cond_3
    if-eqz v2, :cond_4

    iget p1, v2, Lcom/local/deepseekshell/MemorySpaceView$Hit;->index:I

    iput p1, p0, Lcom/local/deepseekshell/MemorySpaceView;->selected:I

    invoke-virtual {p0}, Lcom/local/deepseekshell/MemorySpaceView;->invalidate()V

    iget-object p1, p0, Lcom/local/deepseekshell/MemorySpaceView;->onSelect:Ljava/util/function/Consumer;

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/local/deepseekshell/MemorySpaceView;->onSelect:Ljava/util/function/Consumer;

    iget v0, p0, Lcom/local/deepseekshell/MemorySpaceView;->selected:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_4
    invoke-virtual {p0}, Lcom/local/deepseekshell/MemorySpaceView;->performClick()Z

    :cond_5
    invoke-direct {p0, v3}, Lcom/local/deepseekshell/MemorySpaceView;->intercept(Z)V

    return v4

    .line 58
    :pswitch_5
    iput v0, p0, Lcom/local/deepseekshell/MemorySpaceView;->lastX:F

    iput v0, p0, Lcom/local/deepseekshell/MemorySpaceView;->downX:F

    iput v1, p0, Lcom/local/deepseekshell/MemorySpaceView;->lastY:F

    iput v1, p0, Lcom/local/deepseekshell/MemorySpaceView;->downY:F

    iput-boolean v3, p0, Lcom/local/deepseekshell/MemorySpaceView;->scaled:Z

    iput-boolean v3, p0, Lcom/local/deepseekshell/MemorySpaceView;->moved:Z

    invoke-direct {p0, v4}, Lcom/local/deepseekshell/MemorySpaceView;->intercept(Z)V

    return v4

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public performClick()Z
    .locals 1

    .line 64
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method reset()V
    .locals 1

    .line 22
    const v0, 0x3e8f5c29    # 0.28f

    iput v0, p0, Lcom/local/deepseekshell/MemorySpaceView;->yaw:F

    const v0, -0x41dc28f6    # -0.16f

    iput v0, p0, Lcom/local/deepseekshell/MemorySpaceView;->pitch:F

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/local/deepseekshell/MemorySpaceView;->zoom:F

    const/4 v0, 0x0

    iput v0, p0, Lcom/local/deepseekshell/MemorySpaceView;->panY:F

    iput v0, p0, Lcom/local/deepseekshell/MemorySpaceView;->panX:F

    invoke-virtual {p0}, Lcom/local/deepseekshell/MemorySpaceView;->invalidate()V

    return-void
.end method

.method wordTextSize()F
    .locals 2

    .line 51
    invoke-virtual {p0}, Lcom/local/deepseekshell/MemorySpaceView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->scaledDensity:F

    const/high16 v1, 0x41100000    # 9.0f

    mul-float/2addr v0, v1

    return v0
.end method
