.class public final synthetic Lcom/local/deepseekshell/LocalToolOverlay$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic f$1:Landroid/view/WindowManager;

.field public final synthetic f$2:Landroid/widget/LinearLayout;

.field public final synthetic f$3:Ljava/util/concurrent/CompletableFuture;


# direct methods
.method public synthetic constructor <init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/view/WindowManager;Landroid/widget/LinearLayout;Ljava/util/concurrent/CompletableFuture;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/LocalToolOverlay$$ExternalSyntheticLambda0;->f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p2, p0, Lcom/local/deepseekshell/LocalToolOverlay$$ExternalSyntheticLambda0;->f$1:Landroid/view/WindowManager;

    iput-object p3, p0, Lcom/local/deepseekshell/LocalToolOverlay$$ExternalSyntheticLambda0;->f$2:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lcom/local/deepseekshell/LocalToolOverlay$$ExternalSyntheticLambda0;->f$3:Ljava/util/concurrent/CompletableFuture;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolOverlay$$ExternalSyntheticLambda0;->f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v1, p0, Lcom/local/deepseekshell/LocalToolOverlay$$ExternalSyntheticLambda0;->f$1:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/local/deepseekshell/LocalToolOverlay$$ExternalSyntheticLambda0;->f$2:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/local/deepseekshell/LocalToolOverlay$$ExternalSyntheticLambda0;->f$3:Ljava/util/concurrent/CompletableFuture;

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/local/deepseekshell/LocalToolOverlay;->lambda$show$0(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/view/WindowManager;Landroid/widget/LinearLayout;Ljava/util/concurrent/CompletableFuture;Ljava/lang/Boolean;)V

    return-void
.end method
