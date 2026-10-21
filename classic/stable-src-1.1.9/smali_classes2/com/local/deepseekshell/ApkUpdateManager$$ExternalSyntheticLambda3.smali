.class public final synthetic Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/ProgressDialog;

.field public final synthetic f$1:Landroid/app/Activity;

.field public final synthetic f$2:Ljava/io/File;

.field public final synthetic f$3:Lcom/local/deepseekshell/ApkUpdatePolicy$Release;


# direct methods
.method public synthetic constructor <init>(Landroid/app/ProgressDialog;Landroid/app/Activity;Ljava/io/File;Lcom/local/deepseekshell/ApkUpdatePolicy$Release;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda3;->f$0:Landroid/app/ProgressDialog;

    iput-object p2, p0, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda3;->f$1:Landroid/app/Activity;

    iput-object p3, p0, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda3;->f$2:Ljava/io/File;

    iput-object p4, p0, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda3;->f$3:Lcom/local/deepseekshell/ApkUpdatePolicy$Release;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda3;->f$0:Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda3;->f$1:Landroid/app/Activity;

    iget-object v2, p0, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda3;->f$2:Ljava/io/File;

    iget-object v3, p0, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda3;->f$3:Lcom/local/deepseekshell/ApkUpdatePolicy$Release;

    invoke-static {v0, v1, v2, v3}, Lcom/local/deepseekshell/ApkUpdateManager;->lambda$download$2(Landroid/app/ProgressDialog;Landroid/app/Activity;Ljava/io/File;Lcom/local/deepseekshell/ApkUpdatePolicy$Release;)V

    return-void
.end method
