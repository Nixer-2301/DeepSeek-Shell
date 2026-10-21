.class public final synthetic Lcom/local/deepseekshell/LocalToolData$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:[I

.field public final synthetic f$2:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;[ILjava/util/concurrent/CountDownLatch;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/LocalToolData$$ExternalSyntheticLambda2;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lcom/local/deepseekshell/LocalToolData$$ExternalSyntheticLambda2;->f$1:[I

    iput-object p3, p0, Lcom/local/deepseekshell/LocalToolData$$ExternalSyntheticLambda2;->f$2:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolData$$ExternalSyntheticLambda2;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lcom/local/deepseekshell/LocalToolData$$ExternalSyntheticLambda2;->f$1:[I

    iget-object v2, p0, Lcom/local/deepseekshell/LocalToolData$$ExternalSyntheticLambda2;->f$2:Ljava/util/concurrent/CountDownLatch;

    invoke-static {v0, v1, v2}, Lcom/local/deepseekshell/LocalToolData;->lambda$speech$0(Landroid/app/Activity;[ILjava/util/concurrent/CountDownLatch;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method
