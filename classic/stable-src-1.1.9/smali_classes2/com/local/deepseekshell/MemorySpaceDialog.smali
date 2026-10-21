.class final Lcom/local/deepseekshell/MemorySpaceDialog;
.super Ljava/lang/Object;
.source "MemorySpaceDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static show(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 1

    .line 16
    new-instance v0, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;

    invoke-direct {v0, p0, p1}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/local/deepseekshell/MemorySpaceDialog$Explorer;->show()V

    return-void
.end method
