.class public final synthetic Lcom/local/deepseekshell/LocalJavascriptService$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field public final synthetic f$0:Lcom/local/deepseekshell/LocalJavascriptService$1;

.field public final synthetic f$1:Landroid/os/Messenger;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/LocalJavascriptService$1;Landroid/os/Messenger;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/LocalJavascriptService$1$$ExternalSyntheticLambda0;->f$0:Lcom/local/deepseekshell/LocalJavascriptService$1;

    iput-object p2, p0, Lcom/local/deepseekshell/LocalJavascriptService$1$$ExternalSyntheticLambda0;->f$1:Landroid/os/Messenger;

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/local/deepseekshell/LocalJavascriptService$1$$ExternalSyntheticLambda0;->f$0:Lcom/local/deepseekshell/LocalJavascriptService$1;

    iget-object v1, p0, Lcom/local/deepseekshell/LocalJavascriptService$1$$ExternalSyntheticLambda0;->f$1:Landroid/os/Messenger;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/local/deepseekshell/LocalJavascriptService$1;->lambda$onPageFinished$0$com-local-deepseekshell-LocalJavascriptService$1(Landroid/os/Messenger;Ljava/lang/String;)V

    return-void
.end method
