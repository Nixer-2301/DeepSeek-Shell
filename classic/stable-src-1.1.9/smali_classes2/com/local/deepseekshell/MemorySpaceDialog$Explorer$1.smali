.class Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$1;
.super Ljava/lang/Object;
.source "MemorySpaceDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;


# direct methods
.method constructor <init>(Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 31
    iput-object p1, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$1;->this$0:Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 31
    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$1;->this$0:Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;

    iget-boolean v0, v0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->closed:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$1;->this$0:Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;

    iget-object v0, v0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->owner:Landroid/app/Activity;

    invoke-static {v0}, Lcom/local/deepseekshell/MemoryStore;->revision(Landroid/content/Context;)J

    move-result-wide v0

    iget-object v2, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$1;->this$0:Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;

    iget-wide v2, v2, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->revision:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$1;->this$0:Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;

    invoke-virtual {v0}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->load()V

    :cond_1
    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer$1;->this$0:Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;

    iget-object v0, v0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->main:Landroid/os/Handler;

    const-wide/16 v1, 0x640

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
