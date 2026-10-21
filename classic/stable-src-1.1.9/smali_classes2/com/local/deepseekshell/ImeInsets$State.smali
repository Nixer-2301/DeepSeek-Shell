.class final Lcom/local/deepseekshell/ImeInsets$State;
.super Ljava/lang/Object;
.source "ImeInsets.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/local/deepseekshell/ImeInsets;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "State"
.end annotation


# instance fields
.field lastBottom:I

.field left:I

.field final location:[I

.field navigation:I

.field right:I

.field top:I

.field final view:Landroid/view/View;

.field final visible:Landroid/graphics/Rect;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/local/deepseekshell/ImeInsets$State;->visible:Landroid/graphics/Rect;

    .line 45
    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/local/deepseekshell/ImeInsets$State;->location:[I

    .line 50
    const/4 v0, -0x1

    iput v0, p0, Lcom/local/deepseekshell/ImeInsets$State;->lastBottom:I

    .line 52
    iput-object p1, p0, Lcom/local/deepseekshell/ImeInsets$State;->view:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 0

    .line 54
    invoke-virtual {p0}, Lcom/local/deepseekshell/ImeInsets$State;->update()V

    return-void
.end method

.method update()V
    .locals 7

    .line 57
    iget-object v0, p0, Lcom/local/deepseekshell/ImeInsets$State;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/local/deepseekshell/ImeInsets$State;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    if-gtz v0, :cond_0

    goto/16 :goto_0

    .line 58
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/ImeInsets$State;->view:Landroid/view/View;

    iget-object v1, p0, Lcom/local/deepseekshell/ImeInsets$State;->visible:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 59
    iget-object v0, p0, Lcom/local/deepseekshell/ImeInsets$State;->visible:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    if-gtz v0, :cond_1

    return-void

    .line 60
    :cond_1
    iget-object v0, p0, Lcom/local/deepseekshell/ImeInsets$State;->view:Landroid/view/View;

    iget-object v1, p0, Lcom/local/deepseekshell/ImeInsets$State;->location:[I

    invoke-virtual {v0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 61
    iget-object v0, p0, Lcom/local/deepseekshell/ImeInsets$State;->location:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    iget-object v2, p0, Lcom/local/deepseekshell/ImeInsets$State;->view:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    add-int/2addr v0, v2

    iget-object v2, p0, Lcom/local/deepseekshell/ImeInsets$State;->visible:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v0, v2

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 62
    iget-object v3, p0, Lcom/local/deepseekshell/ImeInsets$State;->view:Landroid/view/View;

    const/16 v4, 0x50

    invoke-static {v3, v4}, Lcom/local/deepseekshell/ImeInsets;->access$000(Landroid/view/View;I)I

    move-result v3

    if-lt v0, v3, :cond_2

    move v2, v0

    .line 63
    :cond_2
    iget v3, p0, Lcom/local/deepseekshell/ImeInsets$State;->navigation:I

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 64
    iget-object v3, p0, Lcom/local/deepseekshell/ImeInsets$State;->view:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getPaddingLeft()I

    move-result v3

    iget v4, p0, Lcom/local/deepseekshell/ImeInsets$State;->left:I

    if-ne v3, v4, :cond_3

    iget-object v3, p0, Lcom/local/deepseekshell/ImeInsets$State;->view:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    iget v4, p0, Lcom/local/deepseekshell/ImeInsets$State;->top:I

    if-ne v3, v4, :cond_3

    iget-object v3, p0, Lcom/local/deepseekshell/ImeInsets$State;->view:Landroid/view/View;

    .line 65
    invoke-virtual {v3}, Landroid/view/View;->getPaddingRight()I

    move-result v3

    iget v4, p0, Lcom/local/deepseekshell/ImeInsets$State;->right:I

    if-ne v3, v4, :cond_3

    iget-object v3, p0, Lcom/local/deepseekshell/ImeInsets$State;->view:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    if-ne v3, v2, :cond_3

    return-void

    .line 66
    :cond_3
    iget-object v3, p0, Lcom/local/deepseekshell/ImeInsets$State;->view:Landroid/view/View;

    iget v4, p0, Lcom/local/deepseekshell/ImeInsets$State;->left:I

    iget v5, p0, Lcom/local/deepseekshell/ImeInsets$State;->top:I

    iget v6, p0, Lcom/local/deepseekshell/ImeInsets$State;->right:I

    invoke-virtual {v3, v4, v5, v6, v2}, Landroid/view/View;->setPadding(IIII)V

    .line 68
    iget v3, p0, Lcom/local/deepseekshell/ImeInsets$State;->lastBottom:I

    if-eq v3, v2, :cond_4

    .line 69
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "visibleBottom="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/local/deepseekshell/ImeInsets$State;->visible:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " rootBottom="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/local/deepseekshell/ImeInsets$State;->location:[I

    aget v1, v4, v1

    iget-object v4, p0, Lcom/local/deepseekshell/ImeInsets$State;->view:Landroid/view/View;

    .line 70
    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v4

    add-int/2addr v1, v4

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " overlap="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " navigation="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/local/deepseekshell/ImeInsets$State;->navigation:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " appliedBottom="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 69
    const-string v1, "ShellIme"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    iput v2, p0, Lcom/local/deepseekshell/ImeInsets$State;->lastBottom:I

    .line 75
    :cond_4
    return-void

    .line 57
    :cond_5
    :goto_0
    return-void
.end method
