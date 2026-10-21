.class final Lcom/local/deepseekshell/FloatingSettings;
.super Ljava/lang/Object;
.source "FloatingSettings.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static animate(Landroid/view/View;Z)V
    .locals 0

    .line 35
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationX(F)V

    invoke-static {p0}, Lcom/local/deepseekshell/UiMotion;->enter(Landroid/view/View;)V

    return-void
.end method

.method private static dismiss(Landroid/app/Activity;)V
    .locals 2

    .line 19
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "quickPanel"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Landroid/widget/PopupWindow;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/widget/PopupWindow;

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    :cond_0
    :goto_0
    return-void
.end method

.method private static entry(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)V
    .locals 0

    .line 34
    int-to-float p4, p4

    invoke-static {p0, p2, p3, p4}, Lcom/local/deepseekshell/MarketUi;->quickRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;F)Landroid/widget/LinearLayout;

    move-result-object p0

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "\u8bbe\u7f6e\uff1a"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance p2, Lcom/local/deepseekshell/FloatingSettings$$ExternalSyntheticLambda8;

    invoke-direct {p2, p5}, Lcom/local/deepseekshell/FloatingSettings$$ExternalSyntheticLambda8;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 p4, -0x2

    invoke-direct {p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static install(Landroid/app/Activity;Landroid/widget/LinearLayout;I)V
    .locals 9

    .line 12
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 13
    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v6, v1

    move-object v7, v6

    :goto_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v2, v1, :cond_2

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "API \u4e0e\u5185\u6838"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v6, v1

    goto :goto_1

    :cond_0
    const-string v4, "\u5916\u89c2\u4e0e\u80cc\u666f"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v7, v1

    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 14
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    goto :goto_2

    .line 15
    :cond_3
    nop

    .line 16
    const-string v0, "\u5de5\u5177\u3001\u8bb0\u5fc6\u3001\u6280\u80fd\u4e0e\u8fde\u63a5"

    int-to-float v1, p2

    const-string v2, "\u8bbe\u7f6e"

    invoke-static {p0, v2, v0, v1}, Lcom/local/deepseekshell/MarketUi;->quickRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;F)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "\u6253\u5f00\u8bbe\u7f6e\u76ee\u5f55"

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    const/4 v1, 0x2

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 17
    new-instance v3, Lcom/local/deepseekshell/FloatingSettings$$ExternalSyntheticLambda7;

    move-object v4, p0

    move-object v5, p1

    move v8, p2

    invoke-direct/range {v3 .. v8}, Lcom/local/deepseekshell/FloatingSettings$$ExternalSyntheticLambda7;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/view/View;Landroid/view/View;I)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 18
    return-void
.end method

.method static synthetic lambda$entry$0(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 34
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$install$0(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/view/View;Landroid/view/View;ILandroid/view/View;)V
    .locals 0

    .line 17
    invoke-static {p0, p1, p2, p3, p4}, Lcom/local/deepseekshell/FloatingSettings;->open(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/view/View;Landroid/view/View;I)V

    return-void
.end method

.method static synthetic lambda$open$0(Landroid/widget/LinearLayout;Ljava/util/List;Landroid/app/Activity;Landroid/view/View;)V
    .locals 0

    .line 26
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->removeAllViews()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/view/View;

    invoke-virtual {p0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    const-string p1, "\u5feb\u6377\u8bbe\u7f6e"

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-static {p2, p0}, Lcom/local/deepseekshell/FloatingSettings;->update(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/local/deepseekshell/FloatingSettings;->animate(Landroid/view/View;Z)V

    return-void
.end method

.method static synthetic lambda$open$1(Landroid/app/Activity;)V
    .locals 2

    .line 27
    invoke-static {p0}, Lcom/local/deepseekshell/FloatingSettings;->dismiss(Landroid/app/Activity;)V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/local/deepseekshell/LocalToolsActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic lambda$open$2(Landroid/app/Activity;)V
    .locals 2

    .line 28
    invoke-static {p0}, Lcom/local/deepseekshell/FloatingSettings;->dismiss(Landroid/app/Activity;)V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/local/deepseekshell/MemoryManagerActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic lambda$open$3(Landroid/app/Activity;)V
    .locals 2

    .line 29
    invoke-static {p0}, Lcom/local/deepseekshell/FloatingSettings;->dismiss(Landroid/app/Activity;)V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/local/deepseekshell/SkillManagerActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic lambda$open$4(Landroid/view/View;)V
    .locals 0

    .line 30
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    :cond_0
    return-void
.end method

.method static synthetic lambda$open$5(Landroid/view/View;)V
    .locals 0

    .line 31
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    :cond_0
    return-void
.end method

.method static synthetic lambda$update$0(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 3

    .line 20
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "quickPanel"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Landroid/widget/PopupWindow;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/widget/PopupWindow;

    invoke-virtual {p0}, Landroid/widget/PopupWindow;->getWidth()I

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v0, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    invoke-virtual {p1, v1, v2}, Landroid/widget/LinearLayout;->measure(II)V

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Landroid/widget/PopupWindow;->update(II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    :cond_0
    :goto_0
    return-void
.end method

.method static open(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/view/View;Landroid/view/View;I)V
    .locals 9

    .line 22
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    :goto_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v4

    if-ge v3, v4, :cond_0

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 23
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 24
    const-string v5, "back"

    const-string v6, "\u8fd4\u56de\u5feb\u6377\u8bbe\u7f6e"

    invoke-static {p0, v5, v6}, Lcom/local/deepseekshell/MarketUi;->icon(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/ImageButton;

    move-result-object v5

    const/4 v6, -0x1

    invoke-static {v5, v6, v4}, Lcom/local/deepseekshell/MarketUi;->clickable(Landroid/view/View;II)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x2c

    invoke-static {p0, v7}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {p0, v7}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-direct {v4, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 25
    add-int/lit8 v4, p4, 0x2

    int-to-float v4, v4

    sget v7, Lcom/local/deepseekshell/MarketUi;->TEXT:I

    const-string v8, "\u8bbe\u7f6e"

    invoke-static {p0, v8, v4, v7}, Lcom/local/deepseekshell/MarketUi;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v4

    const/4 v7, 0x0

    const/4 v8, 0x1

    invoke-virtual {v4, v7, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x30

    invoke-static {p0, v7}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-direct {v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 26
    new-instance v3, Lcom/local/deepseekshell/FloatingSettings$$ExternalSyntheticLambda0;

    invoke-direct {v3, p1, v2, p0}, Lcom/local/deepseekshell/FloatingSettings$$ExternalSyntheticLambda0;-><init>(Landroid/widget/LinearLayout;Ljava/util/List;Landroid/app/Activity;)V

    invoke-virtual {v5, v3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 27
    new-instance v5, Lcom/local/deepseekshell/FloatingSettings$$ExternalSyntheticLambda1;

    invoke-direct {v5, p0}, Lcom/local/deepseekshell/FloatingSettings$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u672c\u5730\u5de5\u5177"

    const-string v3, "\u6743\u9650\u4e0e\u8bbe\u5907\u63a7\u5236"

    move-object v0, p0

    move-object v1, p1

    move v4, p4

    invoke-static/range {v0 .. v5}, Lcom/local/deepseekshell/FloatingSettings;->entry(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)V

    .line 28
    new-instance v5, Lcom/local/deepseekshell/FloatingSettings$$ExternalSyntheticLambda2;

    invoke-direct {v5, p0}, Lcom/local/deepseekshell/FloatingSettings$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u8bb0\u5fc6"

    const-string v3, "\u5bf9\u8bdd\u8bb0\u5fc6\u4e0e\u8bb0\u5fc6\u7a7a\u95f4"

    invoke-static/range {v0 .. v5}, Lcom/local/deepseekshell/FloatingSettings;->entry(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)V

    .line 29
    new-instance v5, Lcom/local/deepseekshell/FloatingSettings$$ExternalSyntheticLambda3;

    invoke-direct {v5, p0}, Lcom/local/deepseekshell/FloatingSettings$$ExternalSyntheticLambda3;-><init>(Landroid/app/Activity;)V

    const-string v2, "SKILL"

    const-string v3, "\u7ba1\u7406\u672c\u5730\u6280\u80fd"

    invoke-static/range {v0 .. v5}, Lcom/local/deepseekshell/FloatingSettings;->entry(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)V

    .line 30
    new-instance v5, Lcom/local/deepseekshell/FloatingSettings$$ExternalSyntheticLambda4;

    invoke-direct {v5, p3}, Lcom/local/deepseekshell/FloatingSettings$$ExternalSyntheticLambda4;-><init>(Landroid/view/View;)V

    const-string v2, "\u5916\u89c2\u4e0e\u80cc\u666f"

    const-string v3, "\u804a\u5929\u6837\u5f0f\u4e0e\u80cc\u666f"

    invoke-static/range {v0 .. v5}, Lcom/local/deepseekshell/FloatingSettings;->entry(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)V

    .line 31
    new-instance v5, Lcom/local/deepseekshell/FloatingSettings$$ExternalSyntheticLambda5;

    invoke-direct {v5, p2}, Lcom/local/deepseekshell/FloatingSettings$$ExternalSyntheticLambda5;-><init>(Landroid/view/View;)V

    const-string v2, "API \u4e0e\u5185\u6838"

    const-string v3, "\u8fde\u63a5\u3001\u6a21\u578b\u4e0e\u4e0a\u4e0b\u6587"

    invoke-static/range {v0 .. v5}, Lcom/local/deepseekshell/FloatingSettings;->entry(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)V

    .line 32
    const-string v0, "\u8bbe\u7f6e\u76ee\u5f55\uff0c\u4e94\u4e2a\u5165\u53e3"

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-static/range {p0 .. p1}, Lcom/local/deepseekshell/FloatingSettings;->update(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    invoke-static {p1, v8}, Lcom/local/deepseekshell/FloatingSettings;->animate(Landroid/view/View;Z)V

    .line 33
    return-void
.end method

.method private static update(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 1

    .line 20
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->requestLayout()V

    new-instance v0, Lcom/local/deepseekshell/FloatingSettings$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1}, Lcom/local/deepseekshell/FloatingSettings$$ExternalSyntheticLambda6;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
