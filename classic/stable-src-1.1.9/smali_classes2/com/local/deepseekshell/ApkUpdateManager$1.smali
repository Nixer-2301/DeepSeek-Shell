.class Lcom/local/deepseekshell/ApkUpdateManager$1;
.super Ljava/lang/Object;
.source "ApkUpdateManager.java"

# interfaces
.implements Lcom/local/deepseekshell/ApkUpdatePolicy$Control;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/ApkUpdateManager;->download(Landroid/app/Activity;Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private last:J

.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final synthetic val$progress:Landroid/app/ProgressDialog;

.field final synthetic val$release:Lcom/local/deepseekshell/ApkUpdatePolicy$Release;


# direct methods
.method constructor <init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/Activity;Lcom/local/deepseekshell/ApkUpdatePolicy$Release;Landroid/app/ProgressDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 63
    iput-object p1, p0, Lcom/local/deepseekshell/ApkUpdateManager$1;->val$cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p2, p0, Lcom/local/deepseekshell/ApkUpdateManager$1;->val$activity:Landroid/app/Activity;

    iput-object p3, p0, Lcom/local/deepseekshell/ApkUpdateManager$1;->val$release:Lcom/local/deepseekshell/ApkUpdatePolicy$Release;

    iput-object p4, p0, Lcom/local/deepseekshell/ApkUpdateManager$1;->val$progress:Landroid/app/ProgressDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$progress$0(Landroid/app/ProgressDialog;I)V
    .locals 1

    .line 70
    invoke-virtual {p0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Landroid/app/ProgressDialog;->setProgress(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public cancelled()Z
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/local/deepseekshell/ApkUpdateManager$1;->val$cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/local/deepseekshell/ApkUpdateManager$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/local/deepseekshell/ApkUpdateManager$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public progress(J)V
    .locals 6

    .line 67
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 68
    iget-wide v2, p0, Lcom/local/deepseekshell/ApkUpdateManager$1;->last:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xc8

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    iget-object v2, p0, Lcom/local/deepseekshell/ApkUpdateManager$1;->val$release:Lcom/local/deepseekshell/ApkUpdatePolicy$Release;

    iget-wide v2, v2, Lcom/local/deepseekshell/ApkUpdatePolicy$Release;->size:J

    cmp-long v2, p1, v2

    if-eqz v2, :cond_0

    return-void

    .line 69
    :cond_0
    iput-wide v0, p0, Lcom/local/deepseekshell/ApkUpdateManager$1;->last:J

    const-wide/16 v0, 0x64

    mul-long/2addr p1, v0

    iget-object v0, p0, Lcom/local/deepseekshell/ApkUpdateManager$1;->val$release:Lcom/local/deepseekshell/ApkUpdatePolicy$Release;

    iget-wide v0, v0, Lcom/local/deepseekshell/ApkUpdatePolicy$Release;->size:J

    div-long/2addr p1, v0

    long-to-int p1, p1

    .line 70
    iget-object p2, p0, Lcom/local/deepseekshell/ApkUpdateManager$1;->val$activity:Landroid/app/Activity;

    iget-object v0, p0, Lcom/local/deepseekshell/ApkUpdateManager$1;->val$progress:Landroid/app/ProgressDialog;

    new-instance v1, Lcom/local/deepseekshell/ApkUpdateManager$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0, p1}, Lcom/local/deepseekshell/ApkUpdateManager$1$$ExternalSyntheticLambda0;-><init>(Landroid/app/ProgressDialog;I)V

    invoke-virtual {p2, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 71
    return-void
.end method
