.class public final synthetic Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/local/deepseekshell/LocalToolBridge$Job;

.field public final synthetic f$1:Landroid/app/Activity;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/util/concurrent/CompletableFuture;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/LocalToolBridge$Job;Landroid/app/Activity;Ljava/lang/String;Ljava/util/concurrent/CompletableFuture;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda6;->f$0:Lcom/local/deepseekshell/LocalToolBridge$Job;

    iput-object p2, p0, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda6;->f$1:Landroid/app/Activity;

    iput-object p3, p0, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda6;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda6;->f$3:Ljava/util/concurrent/CompletableFuture;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda6;->f$0:Lcom/local/deepseekshell/LocalToolBridge$Job;

    iget-object v1, p0, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda6;->f$1:Landroid/app/Activity;

    iget-object v2, p0, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda6;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda6;->f$3:Ljava/util/concurrent/CompletableFuture;

    invoke-static {v0, v1, v2, v3}, Lcom/local/deepseekshell/LocalToolBridge;->lambda$question$0(Lcom/local/deepseekshell/LocalToolBridge$Job;Landroid/app/Activity;Ljava/lang/String;Ljava/util/concurrent/CompletableFuture;)V

    return-void
.end method
