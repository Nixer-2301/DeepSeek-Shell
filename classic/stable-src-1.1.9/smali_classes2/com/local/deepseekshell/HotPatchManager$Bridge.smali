.class final Lcom/local/deepseekshell/HotPatchManager$Bridge;
.super Ljava/lang/Object;
.source "HotPatchManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/local/deepseekshell/HotPatchManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Bridge"
.end annotation


# instance fields
.field private final activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 264
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/HotPatchManager$Bridge;->activity:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public restart()V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 266
    iget-object v0, p0, Lcom/local/deepseekshell/HotPatchManager$Bridge;->activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/local/deepseekshell/HotPatchManager$Bridge;->activity:Landroid/app/Activity;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/local/deepseekshell/HotPatchManager$Bridge$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lcom/local/deepseekshell/HotPatchManager$Bridge$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public status()Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 265
    iget-object v0, p0, Lcom/local/deepseekshell/HotPatchManager$Bridge;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/local/deepseekshell/HotPatchManager;->status(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
