.class public final synthetic Lcom/local/deepseekshell/LocalJavascriptService$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/os/Handler$Callback;


# instance fields
.field public final synthetic f$0:Lcom/local/deepseekshell/LocalJavascriptService;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/LocalJavascriptService;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/LocalJavascriptService$$ExternalSyntheticLambda1;->f$0:Lcom/local/deepseekshell/LocalJavascriptService;

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/local/deepseekshell/LocalJavascriptService$$ExternalSyntheticLambda1;->f$0:Lcom/local/deepseekshell/LocalJavascriptService;

    invoke-virtual {v0, p1}, Lcom/local/deepseekshell/LocalJavascriptService;->lambda$onBind$0$com-local-deepseekshell-LocalJavascriptService(Landroid/os/Message;)Z

    move-result p1

    return p1
.end method
