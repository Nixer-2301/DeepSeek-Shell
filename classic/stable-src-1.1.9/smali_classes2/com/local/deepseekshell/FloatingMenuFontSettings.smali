.class public final Lcom/local/deepseekshell/FloatingMenuFontSettings;
.super Ljava/lang/Object;
.source "FloatingMenuFontSettings.java"


# static fields
.field private static final DEFAULT_SP:I = 0xf

.field private static final KEY:Ljava/lang/String; = "floatingMenuFontSize"

.field private static final MAX_SP:I = 0x14

.field private static final MIN_SP:I = 0xc

.field private static final pending:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/app/Activity;",
            "Landroid/widget/SeekBar;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 16
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/local/deepseekshell/FloatingMenuFontSettings;->pending:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static add(Landroid/widget/LinearLayout;Landroid/app/Activity;Landroid/widget/TextView;Lorg/json/JSONObject;)V
    .locals 3

    .line 30
    invoke-static {p3}, Lcom/local/deepseekshell/FloatingMenuFontSettings;->get(Lorg/json/JSONObject;)I

    move-result p3

    .line 31
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u60ac\u6d6e\u7a97\u83dc\u5355\u5b57\u4f53\u5927\u5c0f \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " sp"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 32
    new-instance v0, Landroid/widget/SeekBar;

    invoke-direct {v0, p1}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 33
    const-string v1, "\u60ac\u6d6e\u7a97\u83dc\u5355\u5b57\u4f53\u5927\u5c0f"

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 34
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 35
    add-int/lit8 p3, p3, -0xc

    invoke-virtual {v0, p3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 36
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p3

    iget p3, p3, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x42400000    # 48.0f

    mul-float/2addr p3, v1

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr p3, v1

    float-to-int p3, p3

    .line 37
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 38
    new-instance p0, Lcom/local/deepseekshell/FloatingMenuFontSettings$1;

    invoke-direct {p0, p2}, Lcom/local/deepseekshell/FloatingMenuFontSettings$1;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 45
    sget-object p0, Lcom/local/deepseekshell/FloatingMenuFontSettings;->pending:Ljava/util/WeakHashMap;

    invoke-virtual {p0, p1, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    return-void
.end method

.method public static get(Lorg/json/JSONObject;)I
    .locals 2

    .line 21
    const/16 v0, 0xf

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "floatingMenuFontSize"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 22
    :goto_0
    const/16 p0, 0x14

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/16 v0, 0xc

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static save(Lorg/json/JSONObject;Landroid/app/Activity;)Lorg/json/JSONObject;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 49
    sget-object v0, Lcom/local/deepseekshell/FloatingMenuFontSettings;->pending:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p1}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/SeekBar;

    .line 50
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    add-int/lit8 p1, p1, 0xc

    const-string v0, "floatingMenuFontSize"

    invoke-virtual {p0, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 51
    :cond_0
    return-object p0
.end method

.method public static titleSize(Lorg/json/JSONObject;)I
    .locals 0

    .line 26
    invoke-static {p0}, Lcom/local/deepseekshell/FloatingMenuFontSettings;->get(Lorg/json/JSONObject;)I

    move-result p0

    add-int/lit8 p0, p0, -0x2

    return p0
.end method
