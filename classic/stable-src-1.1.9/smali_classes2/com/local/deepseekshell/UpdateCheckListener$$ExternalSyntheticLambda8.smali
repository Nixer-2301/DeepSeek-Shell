.class public final synthetic Lcom/local/deepseekshell/UpdateCheckListener$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/local/deepseekshell/UpdateCheckListener;

.field public final synthetic f$1:Landroid/app/ProgressDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/UpdateCheckListener;Landroid/app/ProgressDialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/UpdateCheckListener$$ExternalSyntheticLambda8;->f$0:Lcom/local/deepseekshell/UpdateCheckListener;

    iput-object p2, p0, Lcom/local/deepseekshell/UpdateCheckListener$$ExternalSyntheticLambda8;->f$1:Landroid/app/ProgressDialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/local/deepseekshell/UpdateCheckListener$$ExternalSyntheticLambda8;->f$0:Lcom/local/deepseekshell/UpdateCheckListener;

    iget-object v1, p0, Lcom/local/deepseekshell/UpdateCheckListener$$ExternalSyntheticLambda8;->f$1:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v1}, Lcom/local/deepseekshell/UpdateCheckListener;->lambda$download$1$com-local-deepseekshell-UpdateCheckListener(Landroid/app/ProgressDialog;)V

    return-void
.end method
