.class Lcom/local/deepseekshell/UiMotion$DialogBounds$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "UiMotion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/UiMotion$DialogBounds;->resize(IIZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/local/deepseekshell/UiMotion$DialogBounds;

.field final synthetic val$height:I

.field final synthetic val$next:Landroid/animation/ValueAnimator;

.field final synthetic val$width:I

.field final synthetic val$window:Landroid/view/Window;


# direct methods
.method constructor <init>(Lcom/local/deepseekshell/UiMotion$DialogBounds;Landroid/animation/ValueAnimator;Landroid/view/Window;II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 40
    iput-object p2, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds$1;->val$next:Landroid/animation/ValueAnimator;

    iput-object p3, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds$1;->val$window:Landroid/view/Window;

    iput p4, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds$1;->val$width:I

    iput p5, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds$1;->val$height:I

    iput-object p1, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds$1;->this$0:Lcom/local/deepseekshell/UiMotion$DialogBounds;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    .line 40
    iget-object p1, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds$1;->this$0:Lcom/local/deepseekshell/UiMotion$DialogBounds;

    iget-object p1, p1, Lcom/local/deepseekshell/UiMotion$DialogBounds;->animator:Landroid/animation/ValueAnimator;

    iget-object v0, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds$1;->val$next:Landroid/animation/ValueAnimator;

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds$1;->this$0:Lcom/local/deepseekshell/UiMotion$DialogBounds;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/local/deepseekshell/UiMotion$DialogBounds;->animator:Landroid/animation/ValueAnimator;

    iget-object p1, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds$1;->this$0:Lcom/local/deepseekshell/UiMotion$DialogBounds;

    iget-boolean p1, p1, Lcom/local/deepseekshell/UiMotion$DialogBounds;->closed:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds$1;->this$0:Lcom/local/deepseekshell/UiMotion$DialogBounds;

    iget-object p1, p1, Lcom/local/deepseekshell/UiMotion$DialogBounds;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds$1;->val$window:Landroid/view/Window;

    iget v0, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds$1;->val$width:I

    iget v1, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds$1;->val$height:I

    invoke-virtual {p1, v0, v1}, Landroid/view/Window;->setLayout(II)V

    :cond_0
    return-void
.end method
