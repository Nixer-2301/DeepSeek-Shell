.class public final synthetic Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;

.field public final synthetic f$1:I

.field public final synthetic f$2:J

.field public final synthetic f$3:Lcom/local/deepseekshell/MemorySpaceModel;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;IJLcom/local/deepseekshell/MemorySpaceModel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda10;->f$0:Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;

    iput p2, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda10;->f$1:I

    iput-wide p3, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda10;->f$2:J

    iput-object p5, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda10;->f$3:Lcom/local/deepseekshell/MemorySpaceModel;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda10;->f$0:Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;

    iget v1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda10;->f$1:I

    iget-wide v2, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda10;->f$2:J

    iget-object v4, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda10;->f$3:Lcom/local/deepseekshell/MemorySpaceModel;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->lambda$load$1$com-local-deepseekshell-MemorySpaceDialog$Explorer(IJLcom/local/deepseekshell/MemorySpaceModel;)V

    return-void
.end method
