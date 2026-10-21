.class Lcom/local/deepseekshell/PromptSelectionBinding$1;
.super Ljava/lang/Object;
.source "PromptSelectionBinding.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/PromptSelectionBinding;->watch(Landroid/widget/Spinner;ZLandroid/widget/Switch;Landroid/widget/RadioButton;Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$draft:Lorg/json/JSONObject;

.field final synthetic val$enabled:Landroid/widget/Switch;

.field final synthetic val$existing:Landroid/widget/AdapterView$OnItemSelectedListener;

.field final synthetic val$isLocal:Z

.field final synthetic val$local:Landroid/widget/RadioButton;

.field final synthetic val$previous:[I


# direct methods
.method constructor <init>([ILandroid/widget/RadioButton;ZLandroid/widget/Switch;Lorg/json/JSONObject;Landroid/widget/AdapterView$OnItemSelectedListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 25
    iput-object p1, p0, Lcom/local/deepseekshell/PromptSelectionBinding$1;->val$previous:[I

    iput-object p2, p0, Lcom/local/deepseekshell/PromptSelectionBinding$1;->val$local:Landroid/widget/RadioButton;

    iput-boolean p3, p0, Lcom/local/deepseekshell/PromptSelectionBinding$1;->val$isLocal:Z

    iput-object p4, p0, Lcom/local/deepseekshell/PromptSelectionBinding$1;->val$enabled:Landroid/widget/Switch;

    iput-object p5, p0, Lcom/local/deepseekshell/PromptSelectionBinding$1;->val$draft:Lorg/json/JSONObject;

    iput-object p6, p0, Lcom/local/deepseekshell/PromptSelectionBinding$1;->val$existing:Landroid/widget/AdapterView$OnItemSelectedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 27
    iget-object v0, p0, Lcom/local/deepseekshell/PromptSelectionBinding$1;->val$previous:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    const/4 v2, 0x1

    if-eq p3, v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    iget-object v3, p0, Lcom/local/deepseekshell/PromptSelectionBinding$1;->val$previous:[I

    aput p3, v3, v1

    .line 28
    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/local/deepseekshell/PromptSelectionBinding$1;->val$local:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v0

    iget-boolean v3, p0, Lcom/local/deepseekshell/PromptSelectionBinding$1;->val$isLocal:Z

    if-ne v0, v3, :cond_2

    .line 29
    iget-object v0, p0, Lcom/local/deepseekshell/PromptSelectionBinding$1;->val$enabled:Landroid/widget/Switch;

    if-lez p3, :cond_1

    move v1, v2

    :cond_1
    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 30
    :try_start_0
    iget-object v0, p0, Lcom/local/deepseekshell/PromptSelectionBinding$1;->val$draft:Lorg/json/JSONObject;

    const-string v1, "promptSelectionChanged"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 32
    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/local/deepseekshell/PromptSelectionBinding$1;->val$existing:Landroid/widget/AdapterView$OnItemSelectedListener;

    if-eqz v0, :cond_3

    iget-object v1, p0, Lcom/local/deepseekshell/PromptSelectionBinding$1;->val$existing:Landroid/widget/AdapterView$OnItemSelectedListener;

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-wide v5, p4

    invoke-interface/range {v1 .. v6}, Landroid/widget/AdapterView$OnItemSelectedListener;->onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    .line 33
    :cond_3
    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    .line 35
    iget-object v0, p0, Lcom/local/deepseekshell/PromptSelectionBinding$1;->val$existing:Landroid/widget/AdapterView$OnItemSelectedListener;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/local/deepseekshell/PromptSelectionBinding$1;->val$existing:Landroid/widget/AdapterView$OnItemSelectedListener;

    invoke-interface {v0, p1}, Landroid/widget/AdapterView$OnItemSelectedListener;->onNothingSelected(Landroid/widget/AdapterView;)V

    .line 36
    :cond_0
    return-void
.end method
