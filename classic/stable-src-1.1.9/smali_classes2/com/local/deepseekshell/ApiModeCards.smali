.class public final Lcom/local/deepseekshell/ApiModeCards;
.super Ljava/lang/Object;
.source "ApiModeCards.java"


# static fields
.field private static final BLUE:I

.field private static final TEXT:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 15
    const/16 v0, 0x5f

    const/16 v1, 0xef

    const/16 v2, 0x31

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/local/deepseekshell/ApiModeCards;->BLUE:I

    .line 16
    const/16 v0, 0x26

    const/16 v1, 0x2c

    const/16 v2, 0x23

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/local/deepseekshell/ApiModeCards;->TEXT:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static add(Landroid/app/Activity;Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V
    .locals 16

    .line 20
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    new-instance v2, Landroid/widget/RadioGroup;

    invoke-direct {v2, v0}, Landroid/widget/RadioGroup;-><init>(Landroid/content/Context;)V

    .line 21
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/RadioGroup;->setOrientation(I)V

    .line 22
    const/4 v4, 0x2

    invoke-static {v0, v4}, Lcom/local/deepseekshell/ApiModeCards;->dp(Landroid/app/Activity;I)I

    move-result v5

    const/4 v6, 0x4

    invoke-static {v0, v6}, Lcom/local/deepseekshell/ApiModeCards;->dp(Landroid/app/Activity;I)I

    move-result v7

    invoke-static {v0, v4}, Lcom/local/deepseekshell/ApiModeCards;->dp(Landroid/app/Activity;I)I

    move-result v8

    invoke-static {v0, v6}, Lcom/local/deepseekshell/ApiModeCards;->dp(Landroid/app/Activity;I)I

    move-result v6

    invoke-virtual {v2, v5, v7, v8, v6}, Landroid/widget/RadioGroup;->setPadding(IIII)V

    .line 23
    const-string v5, "Responses"

    const-string v6, "Anthropic Messages"

    const-string v7, "Chat Completions"

    filled-new-array {v7, v5, v6}, [Ljava/lang/String;

    move-result-object v5

    .line 24
    const-string v6, "apiRequestMode"

    const-string v7, "chat_completions"

    invoke-virtual {v1, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 25
    const-string v7, "responses"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/4 v8, 0x0

    if-eqz v7, :cond_0

    move v4, v3

    goto :goto_0

    :cond_0
    const-string v7, "anthropic_messages"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_0

    :cond_1
    move v4, v8

    .line 26
    :goto_0
    move v6, v8

    :goto_1
    const/4 v7, -0x1

    const/4 v9, 0x3

    if-ge v6, v9, :cond_4

    .line 27
    new-instance v9, Landroid/widget/RadioButton;

    invoke-direct {v9, v0}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    .line 28
    aget-object v10, v5, v6

    invoke-virtual {v9, v10}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 29
    const/high16 v10, 0x41700000    # 15.0f

    invoke-virtual {v9, v10}, Landroid/widget/RadioButton;->setTextSize(F)V

    .line 30
    sget v10, Lcom/local/deepseekshell/ApiModeCards;->TEXT:I

    invoke-virtual {v9, v10}, Landroid/widget/RadioButton;->setTextColor(I)V

    .line 31
    const/16 v10, 0x10

    invoke-virtual {v9, v10}, Landroid/widget/RadioButton;->setGravity(I)V

    .line 32
    new-instance v10, Landroid/content/res/ColorStateList;

    const v11, 0x10100a0

    filled-new-array {v11}, [I

    move-result-object v11

    new-array v12, v8, [I

    filled-new-array {v11, v12}, [[I

    move-result-object v11

    sget v12, Lcom/local/deepseekshell/ApiModeCards;->BLUE:I

    const/16 v13, 0xa0

    const/16 v14, 0xaa

    const/16 v15, 0x9b

    invoke-static {v15, v13, v14}, Landroid/graphics/Color;->rgb(III)I

    move-result v13

    filled-new-array {v12, v13}, [I

    move-result-object v12

    invoke-direct {v10, v11, v12}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    invoke-virtual {v9, v10}, Landroid/widget/RadioButton;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    .line 33
    const/16 v10, 0xe

    invoke-static {v0, v10}, Lcom/local/deepseekshell/ApiModeCards;->dp(Landroid/app/Activity;I)I

    move-result v11

    invoke-static {v0, v10}, Lcom/local/deepseekshell/ApiModeCards;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-virtual {v9, v11, v8, v10, v8}, Landroid/widget/RadioButton;->setPadding(IIII)V

    .line 34
    const/16 v10, 0x36

    invoke-static {v0, v10}, Lcom/local/deepseekshell/ApiModeCards;->dp(Landroid/app/Activity;I)I

    move-result v11

    invoke-virtual {v9, v11}, Landroid/widget/RadioButton;->setMinHeight(I)V

    .line 35
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\u9009\u62e9 API \u8bf7\u6c42\u65b9\u5f0f\uff1a"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    aget-object v12, v5, v6

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/RadioButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 36
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/RadioButton;->setTag(Ljava/lang/Object;)V

    .line 37
    if-ne v6, v4, :cond_2

    move v11, v3

    goto :goto_2

    :cond_2
    move v11, v8

    :goto_2
    invoke-static {v0, v11}, Lcom/local/deepseekshell/ApiModeCards;->card(Landroid/app/Activity;Z)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/RadioButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 38
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v11

    invoke-virtual {v9, v11}, Landroid/widget/RadioButton;->setId(I)V

    .line 39
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v10}, Lcom/local/deepseekshell/ApiModeCards;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-direct {v11, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 40
    if-lez v6, :cond_3

    const/16 v7, 0xa

    invoke-static {v0, v7}, Lcom/local/deepseekshell/ApiModeCards;->dp(Landroid/app/Activity;I)I

    move-result v7

    iput v7, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 41
    :cond_3
    invoke-virtual {v2, v9, v11}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 26
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_1

    .line 43
    :cond_4
    invoke-virtual {v2, v4}, Landroid/widget/RadioGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/RadioGroup;->check(I)V

    .line 44
    new-instance v3, Lcom/local/deepseekshell/ApiModeCards$$ExternalSyntheticLambda0;

    invoke-direct {v3, v0, v1}, Lcom/local/deepseekshell/ApiModeCards$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Lorg/json/JSONObject;)V

    invoke-virtual {v2, v3}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    .line 58
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v7, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object/from16 v1, p1

    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 59
    return-void
.end method

.method private static card(Landroid/app/Activity;Z)Landroid/graphics/drawable/GradientDrawable;
    .locals 4

    .line 62
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 63
    const/16 v1, 0xff

    if-eqz p1, :cond_0

    const/16 v2, 0xef

    const/16 v3, 0xf4

    invoke-static {v2, v3, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    goto :goto_0

    :cond_0
    const/4 v2, -0x1

    :goto_0
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 64
    const/16 v2, 0x12

    invoke-static {p0, v2}, Lcom/local/deepseekshell/ApiModeCards;->dp(Landroid/app/Activity;I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 65
    const/4 v2, 0x1

    invoke-static {p0, v2}, Lcom/local/deepseekshell/ApiModeCards;->dp(Landroid/app/Activity;I)I

    move-result p0

    if-eqz p1, :cond_1

    const/16 p1, 0xa4

    const/16 v2, 0xba

    invoke-static {p1, v2, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    goto :goto_1

    :cond_1
    const/16 p1, 0xe3

    const/16 v1, 0xe9

    const/16 v2, 0xe0

    invoke-static {v2, p1, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    :goto_1
    invoke-virtual {v0, p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 66
    return-object v0
.end method

.method private static dp(Landroid/app/Activity;I)I
    .locals 0

    .line 69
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

.method static synthetic lambda$add$0(Landroid/app/Activity;Lorg/json/JSONObject;Landroid/widget/RadioGroup;I)V
    .locals 5

    .line 45
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p2}, Landroid/widget/RadioGroup;->getChildCount()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_3

    .line 46
    invoke-virtual {p2, v1}, Landroid/widget/RadioGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 47
    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v4

    if-ne v4, p3, :cond_0

    goto :goto_1

    :cond_0
    move v3, v0

    .line 48
    :goto_1
    invoke-static {p0, v3}, Lcom/local/deepseekshell/ApiModeCards;->card(Landroid/app/Activity;Z)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 49
    instance-of v4, v2, Landroid/widget/RadioButton;

    if-eqz v4, :cond_2

    check-cast v2, Landroid/widget/RadioButton;

    if-eqz v3, :cond_1

    sget v3, Lcom/local/deepseekshell/ApiModeCards;->BLUE:I

    goto :goto_2

    :cond_1
    sget v3, Lcom/local/deepseekshell/ApiModeCards;->TEXT:I

    :goto_2
    invoke-virtual {v2, v3}, Landroid/widget/RadioButton;->setTextColor(I)V

    .line 45
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 51
    :cond_3
    invoke-virtual {p2, p3}, Landroid/widget/RadioGroup;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 52
    if-nez p0, :cond_4

    return-void

    .line 53
    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 55
    :try_start_0
    const-string p2, "apiRequestMode"

    if-ne p0, v3, :cond_5

    const-string p0, "responses"

    goto :goto_3

    :cond_5
    const/4 p3, 0x2

    if-ne p0, p3, :cond_6

    const-string p0, "anthropic_messages"

    goto :goto_3

    :cond_6
    const-string p0, "chat_completions"

    :goto_3
    invoke-virtual {p1, p2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    .line 56
    :catch_0
    move-exception p0

    :goto_4
    nop

    .line 57
    return-void
.end method
