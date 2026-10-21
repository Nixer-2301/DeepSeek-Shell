.class Lcom/local/deepseekshell/LocalJavascriptService$1;
.super Landroid/webkit/WebViewClient;
.source "LocalJavascriptService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/LocalJavascriptService;->run(Ljava/lang/String;Landroid/os/Messenger;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field evaluated:Z

.field final synthetic this$0:Lcom/local/deepseekshell/LocalJavascriptService;

.field final synthetic val$callback:Landroid/os/Messenger;

.field final synthetic val$code:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/local/deepseekshell/LocalJavascriptService;Ljava/lang/String;Landroid/os/Messenger;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 19
    iput-object p2, p0, Lcom/local/deepseekshell/LocalJavascriptService$1;->val$code:Ljava/lang/String;

    iput-object p3, p0, Lcom/local/deepseekshell/LocalJavascriptService$1;->val$callback:Landroid/os/Messenger;

    iput-object p1, p0, Lcom/local/deepseekshell/LocalJavascriptService$1;->this$0:Lcom/local/deepseekshell/LocalJavascriptService;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onPageFinished$0$com-local-deepseekshell-LocalJavascriptService$1(Landroid/os/Messenger;Ljava/lang/String;)V
    .locals 1

    .line 19
    :try_start_0
    new-instance v0, Lorg/json/JSONTokener;

    invoke-direct {v0, p2}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/json/JSONTokener;->nextValue()Ljava/lang/Object;

    move-result-object p2

    iget-object v0, p0, Lcom/local/deepseekshell/LocalJavascriptService$1;->this$0:Lcom/local/deepseekshell/LocalJavascriptService;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p1, p2}, Lcom/local/deepseekshell/LocalJavascriptService;->access$000(Lcom/local/deepseekshell/LocalJavascriptService;Landroid/os/Messenger;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    iget-object p2, p0, Lcom/local/deepseekshell/LocalJavascriptService$1;->this$0:Lcom/local/deepseekshell/LocalJavascriptService;

    const-string v0, "{\"ok\":false,\"error\":\"\u8ba1\u7b97\u7ed3\u679c\u683c\u5f0f\u65e0\u6548\"}"

    invoke-static {p2, p1, v0}, Lcom/local/deepseekshell/LocalJavascriptService;->access$000(Lcom/local/deepseekshell/LocalJavascriptService;Landroid/os/Messenger;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 2

    .line 19
    iget-boolean p2, p0, Lcom/local/deepseekshell/LocalJavascriptService$1;->evaluated:Z

    if-eqz p2, :cond_0

    return-void

    :cond_0
    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/local/deepseekshell/LocalJavascriptService$1;->evaluated:Z

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "(()=>{try{let result=(0,eval)("

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v0, p0, Lcom/local/deepseekshell/LocalJavascriptService$1;->val$code:Ljava/lang/String;

    invoke-static {v0}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ");if(result&&typeof result.then===\'function\')throw Error(\'\u53ea\u652f\u6301\u540c\u6b65\u8ba1\u7b97\');let text=JSON.stringify(result);return JSON.stringify({ok:true,result:text===undefined?\'undefined\':text.slice(0,16000),truncated:!!text&&text.length>16000});}catch(e){return JSON.stringify({ok:false,error:String(e).slice(0,500)});}})()"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/local/deepseekshell/LocalJavascriptService$1;->val$callback:Landroid/os/Messenger;

    new-instance v1, Lcom/local/deepseekshell/LocalJavascriptService$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Lcom/local/deepseekshell/LocalJavascriptService$1$$ExternalSyntheticLambda0;-><init>(Lcom/local/deepseekshell/LocalJavascriptService$1;Landroid/os/Messenger;)V

    invoke-virtual {p1, p2, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .locals 2

    .line 19
    new-instance p1, Landroid/webkit/WebResourceResponse;

    new-instance p2, Ljava/io/ByteArrayInputStream;

    const/4 v0, 0x0

    new-array v0, v0, [B

    invoke-direct {p2, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    const-string v0, "text/plain"

    const-string v1, "UTF-8"

    invoke-direct {p1, v0, v1, p2}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    return-object p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 0

    .line 19
    const/4 p1, 0x1

    return p1
.end method
