.class public final synthetic Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Lcom/local/deepseekshell/ApkUpdatePolicy$Release;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Ljava/io/File;Lcom/local/deepseekshell/ApkUpdatePolicy$Release;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda0;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda0;->f$2:Lcom/local/deepseekshell/ApkUpdatePolicy$Release;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda0;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda0;->f$2:Lcom/local/deepseekshell/ApkUpdatePolicy$Release;

    invoke-static {v0, v1, v2, p1, p2}, Lcom/local/deepseekshell/ApkUpdateManager;->lambda$ready$0(Landroid/app/Activity;Ljava/io/File;Lcom/local/deepseekshell/ApkUpdatePolicy$Release;Landroid/content/DialogInterface;I)V

    return-void
.end method
