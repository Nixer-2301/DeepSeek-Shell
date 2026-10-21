.class public final Lcom/local/deepseekshell/SkillManager;
.super Ljava/lang/Object;
.source "SkillManager.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addEntry(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 8
    return-void
.end method

.method static dp(Landroid/app/Activity;I)I
    .locals 0

    .line 9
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
