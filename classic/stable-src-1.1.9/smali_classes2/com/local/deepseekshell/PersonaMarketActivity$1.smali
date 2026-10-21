.class Lcom/local/deepseekshell/PersonaMarketActivity$1;
.super Ljava/lang/Object;
.source "PersonaMarketActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/PersonaMarketActivity;->buildBrowse()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/local/deepseekshell/PersonaMarketActivity;

.field final synthetic val$clear:Landroid/widget/ImageButton;


# direct methods
.method constructor <init>(Lcom/local/deepseekshell/PersonaMarketActivity;Landroid/widget/ImageButton;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 219
    iput-object p2, p0, Lcom/local/deepseekshell/PersonaMarketActivity$1;->val$clear:Landroid/widget/ImageButton;

    iput-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity$1;->this$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    .line 222
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 220
    return-void
.end method

.method synthetic lambda$onTextChanged$0$com-local-deepseekshell-PersonaMarketActivity$1()V
    .locals 2

    .line 233
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity$1;->this$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    invoke-static {v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->access$600(Lcom/local/deepseekshell/PersonaMarketActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity$1;->this$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    invoke-static {v0}, Lcom/local/deepseekshell/PersonaMarketActivity;->access$700(Lcom/local/deepseekshell/PersonaMarketActivity;)V

    goto :goto_0

    .line 234
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity$1;->this$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/local/deepseekshell/PersonaMarketActivity;->access$800(Lcom/local/deepseekshell/PersonaMarketActivity;Z)V

    .line 235
    :goto_0
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 225
    iget-object p2, p0, Lcom/local/deepseekshell/PersonaMarketActivity$1;->this$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Lcom/local/deepseekshell/PersonaMarketActivity;->access$002(Lcom/local/deepseekshell/PersonaMarketActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 226
    iget-object p2, p0, Lcom/local/deepseekshell/PersonaMarketActivity$1;->val$clear:Landroid/widget/ImageButton;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    const/4 p3, 0x0

    if-nez p1, :cond_0

    const/16 p1, 0x8

    goto :goto_0

    :cond_0
    move p1, p3

    :goto_0
    invoke-virtual {p2, p1}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 227
    iget-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity$1;->this$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    invoke-static {p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->access$108(Lcom/local/deepseekshell/PersonaMarketActivity;)I

    .line 228
    iget-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity$1;->this$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    invoke-static {p1, p3}, Lcom/local/deepseekshell/PersonaMarketActivity;->access$202(Lcom/local/deepseekshell/PersonaMarketActivity;Z)Z

    .line 229
    iget-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity$1;->this$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    invoke-static {p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->access$300(Lcom/local/deepseekshell/PersonaMarketActivity;)V

    .line 230
    iget-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity$1;->this$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    invoke-static {p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->access$400(Lcom/local/deepseekshell/PersonaMarketActivity;)Ljava/lang/Runnable;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity$1;->this$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    invoke-static {p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->access$500(Lcom/local/deepseekshell/PersonaMarketActivity;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/local/deepseekshell/PersonaMarketActivity$1;->this$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    invoke-static {p2}, Lcom/local/deepseekshell/PersonaMarketActivity;->access$400(Lcom/local/deepseekshell/PersonaMarketActivity;)Ljava/lang/Runnable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 231
    :cond_1
    iget-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity$1;->this$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    new-instance p2, Lcom/local/deepseekshell/PersonaMarketActivity$1$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/local/deepseekshell/PersonaMarketActivity$1$$ExternalSyntheticLambda0;-><init>(Lcom/local/deepseekshell/PersonaMarketActivity$1;)V

    invoke-static {p1, p2}, Lcom/local/deepseekshell/PersonaMarketActivity;->access$402(Lcom/local/deepseekshell/PersonaMarketActivity;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    .line 236
    iget-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity$1;->this$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    invoke-static {p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->access$500(Lcom/local/deepseekshell/PersonaMarketActivity;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/local/deepseekshell/PersonaMarketActivity$1;->this$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    invoke-static {p2}, Lcom/local/deepseekshell/PersonaMarketActivity;->access$400(Lcom/local/deepseekshell/PersonaMarketActivity;)Ljava/lang/Runnable;

    move-result-object p2

    const-wide/16 p3, 0x15e

    invoke-virtual {p1, p2, p3, p4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 237
    return-void
.end method
