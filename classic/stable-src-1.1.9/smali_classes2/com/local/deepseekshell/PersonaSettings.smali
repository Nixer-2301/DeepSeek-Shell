.class public final Lcom/local/deepseekshell/PersonaSettings;
.super Ljava/lang/Object;
.source "PersonaSettings.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lorg/json/JSONArray;Ljava/lang/String;)I
    .locals 0

    .line 12
    invoke-static {p0, p1}, Lcom/local/deepseekshell/PersonaSettings;->selectedIndex(Lorg/json/JSONArray;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static add(Landroid/app/Activity;Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V
    .locals 2

    .line 17
    nop

    .line 21
    invoke-static {p0}, Lcom/local/deepseekshell/PersonaStore;->selectedTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    .line 22
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/local/deepseekshell/FloatingMenuFontSettings;->get(Lorg/json/JSONObject;)I

    move-result v0

    int-to-float v0, v0

    .line 18
    const-string v1, "\u4eba\u8bbe\u9879"

    invoke-static {p0, v1, p2, v0}, Lcom/local/deepseekshell/MarketUi;->row(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;F)Landroid/widget/LinearLayout;

    move-result-object p2

    .line 23
    const-string v0, "\u9009\u62e9\u5df2\u4fdd\u5b58\u7684\u4eba\u8bbe\u63d0\u793a\u8bcd"

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 24
    const/4 v0, 0x6

    invoke-static {p0, v0, v0}, Lcom/local/deepseekshell/PersonaSettings;->params(Landroid/app/Activity;II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 25
    new-instance p1, Lcom/local/deepseekshell/PersonaSettings$1;

    invoke-direct {p1, p0, p2}, Lcom/local/deepseekshell/PersonaSettings$1;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 79
    return-void
.end method

.method private static dp(Landroid/app/Activity;I)I
    .locals 0

    .line 95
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

.method private static params(Landroid/app/Activity;II)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 89
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 90
    const/4 v1, 0x6

    invoke-static {p0, v1}, Lcom/local/deepseekshell/PersonaSettings;->dp(Landroid/app/Activity;I)I

    move-result v2

    invoke-static {p0, p1}, Lcom/local/deepseekshell/PersonaSettings;->dp(Landroid/app/Activity;I)I

    move-result p1

    invoke-static {p0, v1}, Lcom/local/deepseekshell/PersonaSettings;->dp(Landroid/app/Activity;I)I

    move-result v1

    invoke-static {p0, p2}, Lcom/local/deepseekshell/PersonaSettings;->dp(Landroid/app/Activity;I)I

    move-result p0

    invoke-virtual {v0, v2, p1, v1, p0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 91
    return-object v0
.end method

.method private static selectedIndex(Lorg/json/JSONArray;Ljava/lang/String;)I
    .locals 4

    .line 82
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 83
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_0

    const-string v2, ""

    goto :goto_1

    :cond_0
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "id"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_1
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 84
    add-int/lit8 v1, v1, 0x1

    return v1

    .line 82
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 85
    :cond_2
    return v0
.end method
