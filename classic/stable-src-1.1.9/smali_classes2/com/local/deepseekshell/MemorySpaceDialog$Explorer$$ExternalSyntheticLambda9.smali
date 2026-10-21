.class public final synthetic Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda9;->f$0:Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;

    iput p2, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda9;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda9;->f$0:Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;

    iget v1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$$ExternalSyntheticLambda9;->f$1:I

    invoke-virtual {v0, v1}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->lambda$load$0$com-local-deepseekshell-MemorySpaceDialog$Explorer(I)V

    return-void
.end method
