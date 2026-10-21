.class public final Lcom/local/deepseekshell/PersonaMarketLauncher;
.super Ljava/lang/Object;
.source "PersonaMarketLauncher.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static add(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 5

    .line 13
    const/16 v0, 0x18

    const/4 v1, -0x1

    invoke-static {p0, v1, v0}, Lcom/local/deepseekshell/MarketUi;->shape(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 14
    const/4 v0, 0x0

    move v2, v0

    :goto_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 15
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v3, v3, Landroid/widget/Button;

    if-eqz v3, :cond_0

    .line 16
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    const/16 v4, 0xe

    invoke-static {v3, v1, v4}, Lcom/local/deepseekshell/MarketUi;->clickable(Landroid/view/View;II)V

    .line 17
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    sget v4, Lcom/local/deepseekshell/MarketUi;->TEXT:I

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setTextColor(I)V

    .line 18
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "\u63d0\u793a\u8bcd\u4e0e\u589e\u5f3a"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 19
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    const-string v4, "<b>\u63d0\u793a\u8bcd\u4e0e\u589e\u5f3a\u3000\u203a</b><br><small>\u9884\u6ce8\u5165\u4e0e\u4e0b\u4e00\u6b21\u56de\u7b54</small>"

    invoke-static {v4}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 20
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    const-string v4, "\u63d0\u793a\u8bcd\u4e0e\u589e\u5f3a\n\u9884\u6ce8\u5165\u4e0e\u4e0b\u4e00\u6b21\u56de\u7b54"

    invoke-virtual {v3, v4}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 14
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 23
    :cond_1
    nop

    .line 24
    invoke-static {p0}, Lcom/local/deepseekshell/PersonaMarketLauncher;->fontSize(Landroid/app/Activity;)I

    move-result v2

    int-to-float v2, v2

    const-string v3, "\u4eba\u8bbe\u5e02\u573a"

    const-string v4, "\u53d1\u73b0\u4e0e\u7ba1\u7406\u4eba\u8bbe"

    invoke-static {p0, v3, v4, v2}, Lcom/local/deepseekshell/MarketUi;->quickRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;F)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 25
    const-string v3, "\u6253\u5f00\u4eba\u8bbe\u5e02\u573a\uff0c\u6d4f\u89c8\u4e0e\u5bfc\u5165\u4eba\u8bbe"

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 26
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 27
    const/16 v1, 0x3c

    invoke-static {p0, v1}, Lcom/local/deepseekshell/PersonaMarketLauncher;->dp(Landroid/app/Activity;I)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 28
    const/4 v1, 0x4

    invoke-static {p0, v1}, Lcom/local/deepseekshell/PersonaMarketLauncher;->dp(Landroid/app/Activity;I)I

    move-result v1

    invoke-virtual {v3, v0, v0, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 29
    invoke-virtual {p1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 30
    invoke-static {p0}, Lcom/local/deepseekshell/PersonaMarketLauncher;->fontSize(Landroid/app/Activity;)I

    move-result v0

    invoke-static {p0, p1, v0}, Lcom/local/deepseekshell/FloatingSettings;->install(Landroid/app/Activity;Landroid/widget/LinearLayout;I)V

    .line 31
    new-instance p1, Lcom/local/deepseekshell/PersonaMarketLauncher$1;

    invoke-direct {p1, p0}, Lcom/local/deepseekshell/PersonaMarketLauncher$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 38
    return-void
.end method

.method private static dp(Landroid/app/Activity;I)I
    .locals 0

    .line 49
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static fontSize(Landroid/app/Activity;)I
    .locals 2

    .line 42
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "config"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 43
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 44
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/json/JSONObject;

    invoke-static {p0}, Lcom/local/deepseekshell/FloatingMenuFontSettings;->get(Lorg/json/JSONObject;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 45
    :catch_0
    move-exception p0

    const/4 p0, 0x0

    invoke-static {p0}, Lcom/local/deepseekshell/FloatingMenuFontSettings;->get(Lorg/json/JSONObject;)I

    move-result p0

    return p0
.end method
