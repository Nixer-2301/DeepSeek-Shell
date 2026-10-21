.class public final Lcom/local/deepseekshell/ImeInsets;
.super Ljava/lang/Object;
.source "ImeInsets.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/local/deepseekshell/ImeInsets$State;
    }
.end annotation


# static fields
.field private static final STATES:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Lcom/local/deepseekshell/ImeInsets$State;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 13
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/local/deepseekshell/ImeInsets;->STATES:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/view/View;I)I
    .locals 0

    .line 12
    invoke-static {p0, p1}, Lcom/local/deepseekshell/ImeInsets;->dp(Landroid/view/View;I)I

    move-result p0

    return p0
.end method

.method public static apply(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 4

    .line 18
    sget-object v0, Lcom/local/deepseekshell/ImeInsets;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/local/deepseekshell/ImeInsets$State;

    .line 19
    if-nez v0, :cond_0

    .line 20
    new-instance v0, Lcom/local/deepseekshell/ImeInsets$State;

    invoke-direct {v0, p0}, Lcom/local/deepseekshell/ImeInsets$State;-><init>(Landroid/view/View;)V

    .line 21
    sget-object v1, Lcom/local/deepseekshell/ImeInsets;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 24
    :cond_0
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I

    move-result v1

    iput v1, v0, Lcom/local/deepseekshell/ImeInsets$State;->left:I

    .line 25
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v1

    iput v1, v0, Lcom/local/deepseekshell/ImeInsets$State;->top:I

    .line 26
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    move-result v1

    iput v1, v0, Lcom/local/deepseekshell/ImeInsets$State;->right:I

    .line 27
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v1

    .line 28
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-lt v2, v3, :cond_1

    .line 29
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Insets;->bottom:I

    goto :goto_0

    .line 31
    :cond_1
    const/16 v2, 0x30

    invoke-static {p0, v2}, Lcom/local/deepseekshell/ImeInsets;->dp(Landroid/view/View;I)I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 33
    :goto_0
    const/4 v1, 0x0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    iput p0, v0, Lcom/local/deepseekshell/ImeInsets$State;->navigation:I

    .line 34
    invoke-virtual {v0}, Lcom/local/deepseekshell/ImeInsets$State;->update()V

    .line 35
    return-object p1
.end method

.method private static dp(Landroid/view/View;I)I
    .locals 0

    .line 39
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method
