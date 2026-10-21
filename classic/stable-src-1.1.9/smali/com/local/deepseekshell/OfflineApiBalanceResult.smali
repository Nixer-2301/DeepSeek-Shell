.class public final Lcom/local/deepseekshell/OfflineApiBalanceResult;
.super Ljava/lang/Object;
.source "OfflineApiBalanceResult.java"

.implements Ljava/lang/Runnable;

.field private final activity:Lcom/local/deepseekshell/MainActivity;
.field private final button:Landroid/widget/Button;
.field private final status:Landroid/widget/TextView;
.field private final text:Ljava/lang/String;

.method public constructor <init>(Lcom/local/deepseekshell/MainActivity;Landroid/widget/Button;Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/local/deepseekshell/OfflineApiBalanceResult;->activity:Lcom/local/deepseekshell/MainActivity;
    iput-object p2, p0, Lcom/local/deepseekshell/OfflineApiBalanceResult;->button:Landroid/widget/Button;
    iput-object p3, p0, Lcom/local/deepseekshell/OfflineApiBalanceResult;->status:Landroid/widget/TextView;
    iput-object p4, p0, Lcom/local/deepseekshell/OfflineApiBalanceResult;->text:Ljava/lang/String;
    return-void
.end method

.method public run()V
    .locals 2
    iget-object v0, p0, Lcom/local/deepseekshell/OfflineApiBalanceResult;->button:Landroid/widget/Button;
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V
    iget-object v0, p0, Lcom/local/deepseekshell/OfflineApiBalanceResult;->status:Landroid/widget/TextView;
    iget-object v1, p0, Lcom/local/deepseekshell/OfflineApiBalanceResult;->text:Ljava/lang/String;
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    iget-object v0, p0, Lcom/local/deepseekshell/OfflineApiBalanceResult;->activity:Lcom/local/deepseekshell/MainActivity;
    iget-object v1, p0, Lcom/local/deepseekshell/OfflineApiBalanceResult;->text:Ljava/lang/String;
    invoke-virtual {v0, v1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V
    return-void
.end method
