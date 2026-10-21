.class Lcom/local/deepseekshell/LocalToolControl$1;
.super Ljava/lang/Object;
.source "LocalToolControl.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/LocalToolControl;->bind(Landroid/content/Context;Ljava/util/concurrent/CountDownLatch;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$latch:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method constructor <init>(Ljava/util/concurrent/CountDownLatch;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 22
    iput-object p1, p0, Lcom/local/deepseekshell/LocalToolControl$1;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBindingDied(Landroid/content/ComponentName;)V
    .locals 0

    .line 22
    const/4 p1, 0x0

    invoke-static {p1}, Lcom/local/deepseekshell/LocalToolControl;->access$002(Landroid/os/IBinder;)Landroid/os/IBinder;

    iget-object p1, p0, Lcom/local/deepseekshell/LocalToolControl$1;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public onNullBinding(Landroid/content/ComponentName;)V
    .locals 0

    .line 22
    const/4 p1, 0x0

    invoke-static {p1}, Lcom/local/deepseekshell/LocalToolControl;->access$002(Landroid/os/IBinder;)Landroid/os/IBinder;

    iget-object p1, p0, Lcom/local/deepseekshell/LocalToolControl$1;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 0

    .line 22
    invoke-static {p2}, Lcom/local/deepseekshell/LocalToolControl;->access$002(Landroid/os/IBinder;)Landroid/os/IBinder;

    iget-object p1, p0, Lcom/local/deepseekshell/LocalToolControl$1;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    .line 22
    const/4 p1, 0x0

    invoke-static {p1}, Lcom/local/deepseekshell/LocalToolControl;->access$002(Landroid/os/IBinder;)Landroid/os/IBinder;

    return-void
.end method
