.class final Lcom/local/deepseekshell/LocalToolJavascript;
.super Ljava/lang/Object;
.source "LocalToolJavascript.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static evaluate(Landroid/app/Activity;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 11
    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 12
    new-instance v2, Landroid/os/Messenger;

    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    new-instance v5, Lcom/local/deepseekshell/LocalToolJavascript$$ExternalSyntheticLambda0;

    invoke-direct {v5, v0}, Lcom/local/deepseekshell/LocalToolJavascript$$ExternalSyntheticLambda0;-><init>(Ljava/util/concurrent/CompletableFuture;)V

    invoke-direct {v3, v4, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    invoke-direct {v2, v3}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    .line 13
    new-instance v3, Lcom/local/deepseekshell/LocalToolJavascript$1;

    invoke-direct {v3, p1, v2, v0}, Lcom/local/deepseekshell/LocalToolJavascript$1;-><init>(Ljava/lang/String;Landroid/os/Messenger;Ljava/util/concurrent/CompletableFuture;)V

    .line 14
    new-instance p1, Lcom/local/deepseekshell/LocalToolJavascript$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0, v3}, Lcom/local/deepseekshell/LocalToolJavascript$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;Landroid/content/ServiceConnection;)V

    invoke-static {p0, p1}, Lcom/local/deepseekshell/LocalToolBridge;->ui(Landroid/app/Activity;Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 15
    :try_start_0
    sget-object p1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x6

    invoke-virtual {v0, v4, v5, p1}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    new-instance v0, Lcom/local/deepseekshell/LocalToolJavascript$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, v3}, Lcom/local/deepseekshell/LocalToolJavascript$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;Landroid/content/ServiceConnection;)V

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    :try_start_1
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "JavaScript \u8d85\u65f6\uff0c\u72ec\u7acb\u8ba1\u7b97\u8fdb\u7a0b\u5df2\u7ed3\u675f\uff0c\u672a\u91cd\u8bd5"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    new-instance v0, Lcom/local/deepseekshell/LocalToolJavascript$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, v3}, Lcom/local/deepseekshell/LocalToolJavascript$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;Landroid/content/ServiceConnection;)V

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    throw p1

    .line 14
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u65e0\u6cd5\u542f\u52a8\u72ec\u7acb\u8ba1\u7b97\u670d\u52a1"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic lambda$evaluate$0(Ljava/util/concurrent/CompletableFuture;Landroid/os/Message;)Z
    .locals 2

    .line 12
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "result"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$evaluate$1(Landroid/app/Activity;Landroid/content/ServiceConnection;)Ljava/lang/Boolean;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 14
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/local/deepseekshell/LocalJavascriptService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v1, 0x1

    invoke-virtual {p0, v0, p1, v1}, Landroid/app/Activity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$evaluate$2(Landroid/app/Activity;Landroid/content/ServiceConnection;)V
    .locals 1

    .line 15
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/app/Activity;->unbindService(Landroid/content/ServiceConnection;)V

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/local/deepseekshell/LocalJavascriptService;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Landroid/app/Activity;->stopService(Landroid/content/Intent;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    :goto_0
    return-void
.end method
