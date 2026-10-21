.class public final synthetic Lcom/local/deepseekshell/LocalJavascriptService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/local/deepseekshell/LocalJavascriptService;

.field public final synthetic f$1:Landroid/os/Messenger;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/LocalJavascriptService;Landroid/os/Messenger;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/LocalJavascriptService$$ExternalSyntheticLambda0;->f$0:Lcom/local/deepseekshell/LocalJavascriptService;

    iput-object p2, p0, Lcom/local/deepseekshell/LocalJavascriptService$$ExternalSyntheticLambda0;->f$1:Landroid/os/Messenger;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/local/deepseekshell/LocalJavascriptService$$ExternalSyntheticLambda0;->f$0:Lcom/local/deepseekshell/LocalJavascriptService;

    iget-object v1, p0, Lcom/local/deepseekshell/LocalJavascriptService$$ExternalSyntheticLambda0;->f$1:Landroid/os/Messenger;

    invoke-virtual {v0, v1}, Lcom/local/deepseekshell/LocalJavascriptService;->lambda$run$0$com-local-deepseekshell-LocalJavascriptService(Landroid/os/Messenger;)V

    return-void
.end method
