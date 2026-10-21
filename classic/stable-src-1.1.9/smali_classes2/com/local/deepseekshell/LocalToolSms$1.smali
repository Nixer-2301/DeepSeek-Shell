.class Lcom/local/deepseekshell/LocalToolSms$1;
.super Landroid/content/BroadcastReceiver;
.source "LocalToolSms.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/LocalToolSms;->send(Landroid/app/Activity;Lorg/json/JSONObject;)Lorg/json/JSONObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$latch:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$results:Ljava/util/List;


# direct methods
.method constructor <init>(Ljava/util/List;Ljava/util/concurrent/CountDownLatch;)V
    .locals 0

    .line 18
    iput-object p1, p0, Lcom/local/deepseekshell/LocalToolSms$1;->val$results:Ljava/util/List;

    iput-object p2, p0, Lcom/local/deepseekshell/LocalToolSms$1;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 18
    iget-object p1, p0, Lcom/local/deepseekshell/LocalToolSms$1;->val$results:Ljava/util/List;

    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolSms$1;->getResultCode()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/local/deepseekshell/LocalToolSms$1;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method
