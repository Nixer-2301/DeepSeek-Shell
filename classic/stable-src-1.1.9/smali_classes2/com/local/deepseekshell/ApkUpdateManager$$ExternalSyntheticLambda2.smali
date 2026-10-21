.class public final synthetic Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Lcom/local/deepseekshell/ApkUpdatePolicy$Release;

.field public final synthetic f$2:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic f$3:Landroid/app/ProgressDialog;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Lcom/local/deepseekshell/ApkUpdatePolicy$Release;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/ProgressDialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda2;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda2;->f$1:Lcom/local/deepseekshell/ApkUpdatePolicy$Release;

    iput-object p3, p0, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda2;->f$2:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p4, p0, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda2;->f$3:Landroid/app/ProgressDialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda2;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda2;->f$1:Lcom/local/deepseekshell/ApkUpdatePolicy$Release;

    iget-object v2, p0, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda2;->f$2:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v3, p0, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda2;->f$3:Landroid/app/ProgressDialog;

    invoke-static {v0, v1, v2, v3}, Lcom/local/deepseekshell/ApkUpdateManager;->lambda$download$1(Landroid/app/Activity;Lcom/local/deepseekshell/ApkUpdatePolicy$Release;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/ProgressDialog;)V

    return-void
.end method
