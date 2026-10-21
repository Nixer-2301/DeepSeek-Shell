.class final Lcom/local/deepseekshell/LocalToolOverlay;
.super Ljava/lang/Object;
.source "LocalToolOverlay.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static allowed(Landroid/content/Context;)Z
    .locals 0

    .line 14
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$show$0(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/view/WindowManager;Landroid/widget/LinearLayout;Ljava/util/concurrent/CompletableFuture;Ljava/lang/Boolean;)V
    .locals 2

    .line 22
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p0

    if-eqz p0, :cond_0

    :try_start_0
    invoke-interface {p1, p2}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    :goto_0
    invoke-virtual {p3, p4}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method static synthetic lambda$show$1(Ljava/util/function/Consumer;Landroid/view/View;)V
    .locals 0

    .line 23
    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$show$2(Ljava/util/function/Consumer;Landroid/view/View;)V
    .locals 0

    .line 23
    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$show$3(Ljava/util/function/Consumer;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 23
    const/4 p1, 0x4

    const/4 v0, 0x0

    if-ne p2, p1, :cond_0

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return p2

    :cond_0
    return v0
.end method

.method static synthetic lambda$show$4(Ljava/util/function/Consumer;)V
    .locals 1

    .line 25
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method static show(Lcom/local/deepseekshell/LocalToolBridge$Job;Ljava/lang/String;Ljava/util/concurrent/CompletableFuture;)Ljava/lang/Runnable;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/local/deepseekshell/LocalToolBridge$Job;",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/CompletableFuture<",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Runnable;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 16
    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->owner:Landroid/app/Activity;

    invoke-static {v0}, Lcom/local/deepseekshell/LocalToolOverlay;->allowed(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 17
    iget-object p0, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->owner:Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "window"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 18
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x14

    invoke-static {p0, v3}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v1, v3, v3, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/16 v3, 0xf9

    const/16 v4, 0xfc

    const/16 v5, 0xf8

    invoke-static {v5, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    const/16 v4, 0x1c

    invoke-static {p0, v3, v4}, Lcom/local/deepseekshell/MarketUi;->shape(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-static {p0, v2}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v4

    const/16 v5, 0xc3

    const/16 v6, 0x42

    invoke-static {v5, v6, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-virtual {v3, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v3, 0xc

    invoke-static {p0, v3}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 19
    const/high16 v4, 0x41980000    # 19.0f

    sget v5, Lcom/local/deepseekshell/MarketUi;->TEXT:I

    const-string v6, "\u26a0\ufe0f \u786e\u8ba4\u8fd9\u6b21\u5de5\u5177\u64cd\u4f5c"

    invoke-static {p0, v6, v4, v5}, Lcom/local/deepseekshell/MarketUi;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v5, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-static {p0, v3}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v5

    const/4 v6, 0x0

    invoke-virtual {v4, v6, v6, v6, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 20
    new-instance v4, Landroid/widget/ScrollView;

    invoke-direct {v4, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/high16 v5, 0x41600000    # 14.0f

    sget v7, Lcom/local/deepseekshell/MarketUi;->TEXT:I

    invoke-static {p0, p1, v5, v7}, Lcom/local/deepseekshell/MarketUi;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    invoke-virtual {v4, p1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x154

    invoke-static {p0, v5}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->heightPixels:I

    div-int/lit8 v7, v7, 0x2

    invoke-static {v5, v7}, Ljava/lang/Math;->min(II)I

    move-result v5

    const/4 v7, -0x1

    invoke-direct {p1, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 21
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v3}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {p1, v6, v3, v6, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const-string v3, "\u53d6\u6d88"

    invoke-static {p0, v3, v6}, Lcom/local/deepseekshell/MarketUi;->action(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    const-string v4, "\u786e\u8ba4\u6267\u884c\u8fd9\u4e00\u6b21"

    invoke-static {p0, v4, v2}, Lcom/local/deepseekshell/MarketUi;->action(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setFilterTouchesWhenObscured(Z)V

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setFilterTouchesWhenObscured(Z)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, -0x2

    invoke-direct {v5, v6, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x40000000    # 2.0f

    invoke-direct {v5, v6, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v6, 0xa

    invoke-static {p0, v6}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {p1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 22
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    new-instance v5, Lcom/local/deepseekshell/LocalToolOverlay$$ExternalSyntheticLambda0;

    invoke-direct {v5, p1, v0, v1, p2}, Lcom/local/deepseekshell/LocalToolOverlay$$ExternalSyntheticLambda0;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/view/WindowManager;Landroid/widget/LinearLayout;Ljava/util/concurrent/CompletableFuture;)V

    .line 23
    new-instance p1, Lcom/local/deepseekshell/LocalToolOverlay$$ExternalSyntheticLambda1;

    invoke-direct {p1, v5}, Lcom/local/deepseekshell/LocalToolOverlay$$ExternalSyntheticLambda1;-><init>(Ljava/util/function/Consumer;)V

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Lcom/local/deepseekshell/LocalToolOverlay$$ExternalSyntheticLambda2;

    invoke-direct {p1, v5}, Lcom/local/deepseekshell/LocalToolOverlay$$ExternalSyntheticLambda2;-><init>(Ljava/util/function/Consumer;)V

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setFocusableInTouchMode(Z)V

    new-instance p1, Lcom/local/deepseekshell/LocalToolOverlay$$ExternalSyntheticLambda3;

    invoke-direct {p1, v5}, Lcom/local/deepseekshell/LocalToolOverlay$$ExternalSyntheticLambda3;-><init>(Ljava/util/function/Consumer;)V

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    new-instance p1, Lcom/local/deepseekshell/LocalToolOverlay$1;

    invoke-direct {p1, v5}, Lcom/local/deepseekshell/LocalToolOverlay$1;-><init>(Ljava/util/function/Consumer;)V

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 24
    new-instance v6, Landroid/view/WindowManager$LayoutParams;

    const/16 p1, 0x258

    invoke-static {p0, p1}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    const/16 v2, 0x20

    invoke-static {p0, v2}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result p0

    sub-int/2addr p2, p0

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result v7

    const/4 v10, 0x2

    const/4 v11, -0x3

    const/16 v9, 0x7f6

    invoke-direct/range {v6 .. v11}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const/16 p0, 0x11

    iput p0, v6, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const p0, 0x3eb33333    # 0.35f

    iput p0, v6, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    const-string p0, "Shell\uff1a\u5355\u6b21\u5de5\u5177\u786e\u8ba4"

    invoke-virtual {v6, p0}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 25
    invoke-interface {v0, v1, v6}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->requestFocus()Z

    new-instance p0, Lcom/local/deepseekshell/LocalToolOverlay$$ExternalSyntheticLambda4;

    invoke-direct {p0, v5}, Lcom/local/deepseekshell/LocalToolOverlay$$ExternalSyntheticLambda4;-><init>(Ljava/util/function/Consumer;)V

    return-object p0

    .line 16
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u8de8\u5e94\u7528\u63a7\u5236\u9700\u8981\u4f60\u5728\u672c\u5730\u5de5\u5177\u4e2d\u6388\u4e88\u786e\u8ba4\u60ac\u6d6e\u7a97\u6743\u9650\uff0c\u6216\u8fd4\u56de Shell \u540e\u91cd\u8bd5"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method
