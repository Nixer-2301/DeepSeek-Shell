.class public final synthetic Lcom/local/deepseekshell/UiMotion$DialogBounds$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic f$0:Lcom/local/deepseekshell/UiMotion$DialogBounds;

.field public final synthetic f$1:Landroid/animation/ValueAnimator;

.field public final synthetic f$2:I

.field public final synthetic f$3:I

.field public final synthetic f$4:I

.field public final synthetic f$5:I

.field public final synthetic f$6:Landroid/view/Window;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/UiMotion$DialogBounds;Landroid/animation/ValueAnimator;IIIILandroid/view/Window;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds$$ExternalSyntheticLambda0;->f$0:Lcom/local/deepseekshell/UiMotion$DialogBounds;

    iput-object p2, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds$$ExternalSyntheticLambda0;->f$1:Landroid/animation/ValueAnimator;

    iput p3, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds$$ExternalSyntheticLambda0;->f$2:I

    iput p4, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds$$ExternalSyntheticLambda0;->f$3:I

    iput p5, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds$$ExternalSyntheticLambda0;->f$4:I

    iput p6, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds$$ExternalSyntheticLambda0;->f$5:I

    iput-object p7, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds$$ExternalSyntheticLambda0;->f$6:Landroid/view/Window;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds$$ExternalSyntheticLambda0;->f$0:Lcom/local/deepseekshell/UiMotion$DialogBounds;

    iget-object v1, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds$$ExternalSyntheticLambda0;->f$1:Landroid/animation/ValueAnimator;

    iget v2, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds$$ExternalSyntheticLambda0;->f$2:I

    iget v3, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds$$ExternalSyntheticLambda0;->f$3:I

    iget v4, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds$$ExternalSyntheticLambda0;->f$4:I

    iget v5, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds$$ExternalSyntheticLambda0;->f$5:I

    iget-object v6, p0, Lcom/local/deepseekshell/UiMotion$DialogBounds$$ExternalSyntheticLambda0;->f$6:Landroid/view/Window;

    move-object v7, p1

    invoke-virtual/range {v0 .. v7}, Lcom/local/deepseekshell/UiMotion$DialogBounds;->lambda$resize$0$com-local-deepseekshell-UiMotion$DialogBounds(Landroid/animation/ValueAnimator;IIIILandroid/view/Window;Landroid/animation/ValueAnimator;)V

    return-void
.end method
