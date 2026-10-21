.class public final synthetic Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda34;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/local/deepseekshell/PersonaMarketActivity;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/PersonaMarketActivity;ZLorg/json/JSONObject;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda34;->f$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    iput-boolean p2, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda34;->f$1:Z

    iput-object p3, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda34;->f$2:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda34;->f$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    iget-boolean v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda34;->f$1:Z

    iget-object v2, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda34;->f$2:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, v2, p1}, Lcom/local/deepseekshell/PersonaMarketActivity;->lambda$detail$1$com-local-deepseekshell-PersonaMarketActivity(ZLorg/json/JSONObject;Landroid/view/View;)V

    return-void
.end method
