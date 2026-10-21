.class public final synthetic Lcom/local/deepseekshell/LocalToolJavascript$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Landroid/content/ServiceConnection;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Landroid/content/ServiceConnection;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/LocalToolJavascript$$ExternalSyntheticLambda1;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lcom/local/deepseekshell/LocalToolJavascript$$ExternalSyntheticLambda1;->f$1:Landroid/content/ServiceConnection;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolJavascript$$ExternalSyntheticLambda1;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lcom/local/deepseekshell/LocalToolJavascript$$ExternalSyntheticLambda1;->f$1:Landroid/content/ServiceConnection;

    invoke-static {v0, v1}, Lcom/local/deepseekshell/LocalToolJavascript;->lambda$evaluate$1(Landroid/app/Activity;Landroid/content/ServiceConnection;)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
