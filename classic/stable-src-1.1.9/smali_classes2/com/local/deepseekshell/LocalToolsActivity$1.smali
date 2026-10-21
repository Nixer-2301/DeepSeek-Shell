.class Lcom/local/deepseekshell/LocalToolsActivity$1;
.super Ljava/lang/Object;
.source "LocalToolsActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/LocalToolsActivity;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/local/deepseekshell/LocalToolsActivity;

.field final synthetic val$clear:Landroid/widget/ImageButton;


# direct methods
.method constructor <init>(Lcom/local/deepseekshell/LocalToolsActivity;Landroid/widget/ImageButton;)V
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

    .line 103
    iput-object p2, p0, Lcom/local/deepseekshell/LocalToolsActivity$1;->val$clear:Landroid/widget/ImageButton;

    iput-object p1, p0, Lcom/local/deepseekshell/LocalToolsActivity$1;->this$0:Lcom/local/deepseekshell/LocalToolsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    .line 106
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 104
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 105
    iget-object p2, p0, Lcom/local/deepseekshell/LocalToolsActivity$1;->this$0:Lcom/local/deepseekshell/LocalToolsActivity;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    sget-object p4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p3, p4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Lcom/local/deepseekshell/LocalToolsActivity;->access$002(Lcom/local/deepseekshell/LocalToolsActivity;Ljava/lang/String;)Ljava/lang/String;

    iget-object p2, p0, Lcom/local/deepseekshell/LocalToolsActivity$1;->val$clear:Landroid/widget/ImageButton;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-nez p1, :cond_0

    const/16 p1, 0x8

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {p2, p1}, Landroid/widget/ImageButton;->setVisibility(I)V

    iget-object p1, p0, Lcom/local/deepseekshell/LocalToolsActivity$1;->this$0:Lcom/local/deepseekshell/LocalToolsActivity;

    invoke-static {p1}, Lcom/local/deepseekshell/LocalToolsActivity;->access$200(Lcom/local/deepseekshell/LocalToolsActivity;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/local/deepseekshell/LocalToolsActivity$1;->this$0:Lcom/local/deepseekshell/LocalToolsActivity;

    invoke-static {p2}, Lcom/local/deepseekshell/LocalToolsActivity;->access$100(Lcom/local/deepseekshell/LocalToolsActivity;)Ljava/lang/Runnable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lcom/local/deepseekshell/LocalToolsActivity$1;->this$0:Lcom/local/deepseekshell/LocalToolsActivity;

    invoke-static {p1}, Lcom/local/deepseekshell/LocalToolsActivity;->access$200(Lcom/local/deepseekshell/LocalToolsActivity;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/local/deepseekshell/LocalToolsActivity$1;->this$0:Lcom/local/deepseekshell/LocalToolsActivity;

    invoke-static {p2}, Lcom/local/deepseekshell/LocalToolsActivity;->access$100(Lcom/local/deepseekshell/LocalToolsActivity;)Ljava/lang/Runnable;

    move-result-object p2

    const-wide/16 p3, 0x78

    invoke-virtual {p1, p2, p3, p4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
