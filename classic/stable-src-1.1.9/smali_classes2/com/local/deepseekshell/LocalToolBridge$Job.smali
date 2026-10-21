.class final Lcom/local/deepseekshell/LocalToolBridge$Job;
.super Ljava/lang/Object;
.source "LocalToolBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/local/deepseekshell/LocalToolBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Job"
.end annotation


# instance fields
.field final backend:Ljava/lang/String;

.field final cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

.field volatile dialog:Landroid/app/AlertDialog;

.field final epoch:Ljava/lang/Object;

.field final name:Ljava/lang/String;

.field volatile overlayDismiss:Ljava/lang/Runnable;

.field final owner:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 24
    iput-object p1, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->owner:Landroid/app/Activity;

    iput-object p2, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->name:Ljava/lang/String;

    const-string p2, "epoch"

    invoke-static {p1, p2}, Lcom/local/deepseekshell/LegacyBackupMigration;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    iput-object p2, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->epoch:Ljava/lang/Object;

    invoke-static {p1}, Lcom/local/deepseekshell/LocalToolControl;->backend(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->backend:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method cancel()V
    .locals 2

    .line 27
    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolBridge$Job;->dismiss()V

    return-void
.end method

.method check()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 25
    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->owner:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->owner:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->epoch:Ljava/lang/Object;

    iget-object v1, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->owner:Landroid/app/Activity;

    const-string v2, "epoch"

    invoke-static {v1, v2}, Lcom/local/deepseekshell/LegacyBackupMigration;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->owner:Landroid/app/Activity;

    const-string v2, "accountReady"

    invoke-static {v1, v2}, Lcom/local/deepseekshell/LegacyBackupMigration;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->owner:Landroid/app/Activity;

    iget-object v1, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->name:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/local/deepseekshell/LocalToolCatalog;->enabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->name:Ljava/lang/String;

    const-string v1, "device_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->backend:Ljava/lang/String;

    iget-object v1, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->owner:Landroid/app/Activity;

    invoke-static {v1}, Lcom/local/deepseekshell/LocalToolControl;->backend(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u63a7\u5236\u540e\u7aef\u5df2\u53d8\u5316\uff0c\u8bf7\u91cd\u65b0\u53d1\u8d77\u5e76\u786e\u8ba4\u64cd\u4f5c"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    return-void

    :cond_2
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u8be5\u5de5\u5177\u5df2\u5173\u95ed"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u5de5\u5177\u8bf7\u6c42\u5df2\u53d6\u6d88\u6216\u5f53\u524d\u4f1a\u8bdd\u5df2\u6539\u53d8\uff0c\u672a\u7ee7\u7eed\u6267\u884c"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method dismiss()V
    .locals 2

    .line 26
    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->owner:Landroid/app/Activity;

    new-instance v1, Lcom/local/deepseekshell/LocalToolBridge$Job$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/local/deepseekshell/LocalToolBridge$Job$$ExternalSyntheticLambda0;-><init>(Lcom/local/deepseekshell/LocalToolBridge$Job;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$dismiss$0$com-local-deepseekshell-LocalToolBridge$Job()V
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->dialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->overlayDismiss:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->overlayDismiss:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_1
    return-void
.end method
