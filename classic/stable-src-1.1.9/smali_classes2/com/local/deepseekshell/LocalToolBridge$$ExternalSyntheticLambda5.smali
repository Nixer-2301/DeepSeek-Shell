.class public final synthetic Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/local/deepseekshell/LocalToolBridge$Job;

.field public final synthetic f$1:Lcom/local/deepseekshell/LocalToolCatalog$Entry;

.field public final synthetic f$2:Lorg/json/JSONObject;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Landroid/app/Activity;

.field public final synthetic f$5:Ljava/lang/String;

.field public final synthetic f$6:Ljava/lang/Object;

.field public final synthetic f$7:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/LocalToolBridge$Job;Lcom/local/deepseekshell/LocalToolCatalog$Entry;Lorg/json/JSONObject;Ljava/lang/String;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda5;->f$0:Lcom/local/deepseekshell/LocalToolBridge$Job;

    iput-object p2, p0, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda5;->f$1:Lcom/local/deepseekshell/LocalToolCatalog$Entry;

    iput-object p3, p0, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda5;->f$2:Lorg/json/JSONObject;

    iput-object p4, p0, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda5;->f$4:Landroid/app/Activity;

    iput-object p6, p0, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda5;->f$5:Ljava/lang/String;

    iput-object p7, p0, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda5;->f$6:Ljava/lang/Object;

    iput-object p8, p0, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda5;->f$7:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda5;->f$0:Lcom/local/deepseekshell/LocalToolBridge$Job;

    iget-object v1, p0, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda5;->f$1:Lcom/local/deepseekshell/LocalToolCatalog$Entry;

    iget-object v2, p0, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda5;->f$2:Lorg/json/JSONObject;

    iget-object v3, p0, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda5;->f$4:Landroid/app/Activity;

    iget-object v5, p0, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda5;->f$5:Ljava/lang/String;

    iget-object v6, p0, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda5;->f$6:Ljava/lang/Object;

    iget-object v7, p0, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda5;->f$7:Ljava/lang/String;

    invoke-static/range {v0 .. v7}, Lcom/local/deepseekshell/LocalToolBridge;->lambda$handleMessage$1(Lcom/local/deepseekshell/LocalToolBridge$Job;Lcom/local/deepseekshell/LocalToolCatalog$Entry;Lorg/json/JSONObject;Ljava/lang/String;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
