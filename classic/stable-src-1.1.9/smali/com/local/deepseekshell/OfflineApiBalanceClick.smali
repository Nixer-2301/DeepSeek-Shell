.class public final Lcom/local/deepseekshell/OfflineApiBalanceClick;
.super Ljava/lang/Object;
.source "OfflineApiBalanceClick.java"

.implements Landroid/view/View$OnClickListener;

.field private final activity:Lcom/local/deepseekshell/MainActivity;
.field private final endpoint:Landroid/widget/EditText;
.field private final key:Landroid/widget/EditText;
.field private final button:Landroid/widget/Button;
.field private final status:Landroid/widget/TextView;

.method public constructor <init>(Lcom/local/deepseekshell/MainActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/Button;Landroid/widget/TextView;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/local/deepseekshell/OfflineApiBalanceClick;->activity:Lcom/local/deepseekshell/MainActivity;
    iput-object p2, p0, Lcom/local/deepseekshell/OfflineApiBalanceClick;->endpoint:Landroid/widget/EditText;
    iput-object p3, p0, Lcom/local/deepseekshell/OfflineApiBalanceClick;->key:Landroid/widget/EditText;
    iput-object p4, p0, Lcom/local/deepseekshell/OfflineApiBalanceClick;->button:Landroid/widget/Button;
    iput-object p5, p0, Lcom/local/deepseekshell/OfflineApiBalanceClick;->status:Landroid/widget/TextView;
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 8
    iget-object v0, p0, Lcom/local/deepseekshell/OfflineApiBalanceClick;->endpoint:Landroid/widget/EditText;
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v3
    iget-object v0, p0, Lcom/local/deepseekshell/OfflineApiBalanceClick;->key:Landroid/widget/EditText;
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v4
    iget-object v5, p0, Lcom/local/deepseekshell/OfflineApiBalanceClick;->button:Landroid/widget/Button;
    const/4 v0, 0x0
    invoke-virtual {v5, v0}, Landroid/view/View;->setEnabled(Z)V
    iget-object v6, p0, Lcom/local/deepseekshell/OfflineApiBalanceClick;->status:Landroid/widget/TextView;
    const-string v0, "\u6b63\u5728\u67e5\u8be2 DeepSeek \u4f59\u989d\u2026"
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    new-instance v0, Ljava/lang/Thread;
    new-instance v1, Lcom/local/deepseekshell/OfflineApiBalanceTask;
    iget-object v2, p0, Lcom/local/deepseekshell/OfflineApiBalanceClick;->activity:Lcom/local/deepseekshell/MainActivity;
    invoke-direct/range {v1 .. v6}, Lcom/local/deepseekshell/OfflineApiBalanceTask;-><init>(Lcom/local/deepseekshell/MainActivity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;Landroid/widget/TextView;)V
    const-string v7, "deepseek-balance"
    invoke-direct {v0, v1, v7}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    return-void
.end method
