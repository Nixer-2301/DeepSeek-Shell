.class public final synthetic Lcom/local/deepseekshell/MemoryRecallBridge$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;

.field public final synthetic f$1:Landroid/app/Activity;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:I

.field public final synthetic f$5:Ljava/lang/Object;

.field public final synthetic f$6:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/MemoryRecallBridge$$ExternalSyntheticLambda2;->f$0:Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;

    iput-object p2, p0, Lcom/local/deepseekshell/MemoryRecallBridge$$ExternalSyntheticLambda2;->f$1:Landroid/app/Activity;

    iput-object p3, p0, Lcom/local/deepseekshell/MemoryRecallBridge$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/local/deepseekshell/MemoryRecallBridge$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    iput p5, p0, Lcom/local/deepseekshell/MemoryRecallBridge$$ExternalSyntheticLambda2;->f$4:I

    iput-object p6, p0, Lcom/local/deepseekshell/MemoryRecallBridge$$ExternalSyntheticLambda2;->f$5:Ljava/lang/Object;

    iput-object p7, p0, Lcom/local/deepseekshell/MemoryRecallBridge$$ExternalSyntheticLambda2;->f$6:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/local/deepseekshell/MemoryRecallBridge$$ExternalSyntheticLambda2;->f$0:Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;

    iget-object v1, p0, Lcom/local/deepseekshell/MemoryRecallBridge$$ExternalSyntheticLambda2;->f$1:Landroid/app/Activity;

    iget-object v2, p0, Lcom/local/deepseekshell/MemoryRecallBridge$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/local/deepseekshell/MemoryRecallBridge$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    iget v4, p0, Lcom/local/deepseekshell/MemoryRecallBridge$$ExternalSyntheticLambda2;->f$4:I

    iget-object v5, p0, Lcom/local/deepseekshell/MemoryRecallBridge$$ExternalSyntheticLambda2;->f$5:Ljava/lang/Object;

    iget-object v6, p0, Lcom/local/deepseekshell/MemoryRecallBridge$$ExternalSyntheticLambda2;->f$6:Ljava/lang/String;

    invoke-static/range {v0 .. v6}, Lcom/local/deepseekshell/MemoryRecallBridge;->lambda$handleMessage$2(Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
