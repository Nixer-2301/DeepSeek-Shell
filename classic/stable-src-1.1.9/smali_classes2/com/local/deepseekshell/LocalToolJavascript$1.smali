.class Lcom/local/deepseekshell/LocalToolJavascript$1;
.super Ljava/lang/Object;
.source "LocalToolJavascript.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/LocalToolJavascript;->evaluate(Landroid/app/Activity;Ljava/lang/String;)Lorg/json/JSONObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$callback:Landroid/os/Messenger;

.field final synthetic val$code:Ljava/lang/String;

.field final synthetic val$result:Ljava/util/concurrent/CompletableFuture;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/os/Messenger;Ljava/util/concurrent/CompletableFuture;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 13
    iput-object p1, p0, Lcom/local/deepseekshell/LocalToolJavascript$1;->val$code:Ljava/lang/String;

    iput-object p2, p0, Lcom/local/deepseekshell/LocalToolJavascript$1;->val$callback:Landroid/os/Messenger;

    iput-object p3, p0, Lcom/local/deepseekshell/LocalToolJavascript$1;->val$result:Ljava/util/concurrent/CompletableFuture;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNullBinding(Landroid/content/ComponentName;)V
    .locals 2

    .line 13
    iget-object p1, p0, Lcom/local/deepseekshell/LocalToolJavascript$1;->val$result:Ljava/util/concurrent/CompletableFuture;

    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u8ba1\u7b97\u670d\u52a1\u672a\u8fde\u63a5"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 3

    .line 13
    const/4 p1, 0x0

    const/4 v0, 0x1

    :try_start_0
    invoke-static {p1, v0}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object p1

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "code"

    iget-object v2, p0, Lcom/local/deepseekshell/LocalToolJavascript$1;->val$code:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolJavascript$1;->val$callback:Landroid/os/Messenger;

    iput-object v0, p1, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    new-instance v0, Landroid/os/Messenger;

    invoke-direct {v0, p2}, Landroid/os/Messenger;-><init>(Landroid/os/IBinder;)V

    invoke-virtual {v0, p1}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    iget-object p2, p0, Lcom/local/deepseekshell/LocalToolJavascript$1;->val$result:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {p2, p1}, Ljava/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    :goto_0
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 2

    .line 13
    iget-object p1, p0, Lcom/local/deepseekshell/LocalToolJavascript$1;->val$result:Ljava/util/concurrent/CompletableFuture;

    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u8ba1\u7b97\u8fdb\u7a0b\u5df2\u9000\u51fa"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    return-void
.end method
