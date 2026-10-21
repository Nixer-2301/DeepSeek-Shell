.class public final synthetic Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda40;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/local/deepseekshell/PersonaMarketActivity;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Z

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/PersonaMarketActivity;ZZLjava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda40;->f$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    iput-boolean p2, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda40;->f$1:Z

    iput-boolean p3, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda40;->f$2:Z

    iput-object p4, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda40;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda40;->f$4:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda40;->f$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    iget-boolean v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda40;->f$1:Z

    iget-boolean v2, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda40;->f$2:Z

    iget-object v3, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda40;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda40;->f$4:Lorg/json/JSONObject;

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Lcom/local/deepseekshell/PersonaMarketActivity;->lambda$card$1$com-local-deepseekshell-PersonaMarketActivity(ZZLjava/lang/String;Lorg/json/JSONObject;Landroid/view/View;)V

    return-void
.end method
