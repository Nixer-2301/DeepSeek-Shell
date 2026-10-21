.class public final synthetic Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Ljava/util/concurrent/CompletableFuture;

.field public final synthetic f$1:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public synthetic constructor <init>(Ljava/util/concurrent/CompletableFuture;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda10;->f$0:Ljava/util/concurrent/CompletableFuture;

    iput-object p2, p0, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda10;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda10;->f$0:Ljava/util/concurrent/CompletableFuture;

    iget-object v1, p0, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda10;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-static {v0, v1, p1}, Lcom/local/deepseekshell/LocalToolBridge;->lambda$confirm$3(Ljava/util/concurrent/CompletableFuture;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/content/DialogInterface;)V

    return-void
.end method
