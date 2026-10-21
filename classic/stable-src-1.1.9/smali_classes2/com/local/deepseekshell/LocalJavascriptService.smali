.class public final Lcom/local/deepseekshell/LocalJavascriptService;
.super Landroid/app/Service;
.source "LocalJavascriptService.java"


# instance fields
.field private web:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/local/deepseekshell/LocalJavascriptService;Landroid/os/Messenger;Ljava/lang/String;)V
    .locals 0

    .line 11
    invoke-direct {p0, p1, p2}, Lcom/local/deepseekshell/LocalJavascriptService;->send(Landroid/os/Messenger;Ljava/lang/String;)V

    return-void
.end method

.method private run(Ljava/lang/String;Landroid/os/Messenger;)V
    .locals 8

    .line 16
    :try_start_0
    iget-object v0, p0, Lcom/local/deepseekshell/LocalJavascriptService;->web:Landroid/webkit/WebView;

    if-nez v0, :cond_1

    .line 17
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    const-string v0, "local_tool_js"

    invoke-static {v0}, Landroid/webkit/WebView;->setDataDirectorySuffix(Ljava/lang/String;)V

    .line 18
    :cond_0
    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/local/deepseekshell/LocalJavascriptService;->web:Landroid/webkit/WebView;

    iget-object v0, p0, Lcom/local/deepseekshell/LocalJavascriptService;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    iget-object v0, p0, Lcom/local/deepseekshell/LocalJavascriptService;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    iget-object v0, p0, Lcom/local/deepseekshell/LocalJavascriptService;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    iget-object v0, p0, Lcom/local/deepseekshell/LocalJavascriptService;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setBlockNetworkLoads(Z)V

    iget-object v0, p0, Lcom/local/deepseekshell/LocalJavascriptService;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    iget-object v0, p0, Lcom/local/deepseekshell/LocalJavascriptService;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setSupportMultipleWindows(Z)V

    .line 19
    iget-object v0, p0, Lcom/local/deepseekshell/LocalJavascriptService;->web:Landroid/webkit/WebView;

    new-instance v1, Lcom/local/deepseekshell/LocalJavascriptService$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/local/deepseekshell/LocalJavascriptService$1;-><init>(Lcom/local/deepseekshell/LocalJavascriptService;Ljava/lang/String;Landroid/os/Messenger;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 20
    iget-object v2, p0, Lcom/local/deepseekshell/LocalJavascriptService;->web:Landroid/webkit/WebView;

    const-string v4, "<meta http-equiv=\"Content-Security-Policy\" content=\"default-src \'none\'; script-src \'unsafe-inline\' \'unsafe-eval\'; connect-src \'none\'; form-action \'none\'; base-uri \'none\'\"><body></body>"

    const-string v5, "text/html"

    const-string v6, "UTF-8"

    const/4 v7, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 21
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lcom/local/deepseekshell/LocalJavascriptService$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2}, Lcom/local/deepseekshell/LocalJavascriptService$$ExternalSyntheticLambda0;-><init>(Lcom/local/deepseekshell/LocalJavascriptService;Landroid/os/Messenger;)V

    const-wide/16 v1, 0x9c4

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 22
    goto :goto_0

    .line 16
    :cond_1
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "\u8ba1\u7b97\u670d\u52a1\u5fd9"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 22
    :catch_0
    move-exception v0

    const-string p1, "{\"ok\":false,\"error\":\"\u72ec\u7acb\u8ba1\u7b97\u670d\u52a1\u4e0d\u53ef\u7528\"}"

    invoke-direct {p0, p2, p1}, Lcom/local/deepseekshell/LocalJavascriptService;->send(Landroid/os/Messenger;Ljava/lang/String;)V

    .line 23
    :goto_0
    return-void
.end method

.method private send(Landroid/os/Messenger;Ljava/lang/String;)V
    .locals 3

    .line 24
    const/4 v0, 0x0

    const/4 v1, 0x1

    :try_start_0
    invoke-static {v0, v1}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v0

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "result"

    invoke-virtual {v1, v2, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    invoke-virtual {p1, v0}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    :goto_0
    return-void
.end method


# virtual methods
.method synthetic lambda$onBind$0$com-local-deepseekshell-LocalJavascriptService(Landroid/os/Message;)Z
    .locals 4

    .line 13
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    const-string v2, "code"

    const-string v3, ""

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object p1, p1, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    invoke-direct {p0, v0, p1}, Lcom/local/deepseekshell/LocalJavascriptService;->run(Ljava/lang/String;Landroid/os/Messenger;)V

    return v1
.end method

.method synthetic lambda$run$0$com-local-deepseekshell-LocalJavascriptService(Landroid/os/Messenger;)V
    .locals 1

    .line 21
    const-string v0, "{\"ok\":false,\"error\":\"JavaScript \u6267\u884c\u8d85\u8fc72\u79d2\"}"

    invoke-direct {p0, p1, v0}, Lcom/local/deepseekshell/LocalJavascriptService;->send(Landroid/os/Messenger;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalJavascriptService;->stopSelf()V

    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 3

    .line 13
    new-instance p1, Landroid/os/Messenger;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    new-instance v2, Lcom/local/deepseekshell/LocalJavascriptService$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/local/deepseekshell/LocalJavascriptService$$ExternalSyntheticLambda1;-><init>(Lcom/local/deepseekshell/LocalJavascriptService;)V

    invoke-direct {v0, v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    invoke-direct {p1, v0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    invoke-virtual {p1}, Landroid/os/Messenger;->getBinder()Landroid/os/IBinder;

    move-result-object p1

    return-object p1
.end method

.method public onDestroy()V
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/local/deepseekshell/LocalJavascriptService;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/local/deepseekshell/LocalJavascriptService;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V

    iget-object v0, p0, Lcom/local/deepseekshell/LocalJavascriptService;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/local/deepseekshell/LocalJavascriptService;->web:Landroid/webkit/WebView;

    :cond_0
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    return-void
.end method
