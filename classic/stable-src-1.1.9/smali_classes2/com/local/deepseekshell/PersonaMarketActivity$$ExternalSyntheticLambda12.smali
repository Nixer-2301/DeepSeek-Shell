.class public final synthetic Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/local/deepseekshell/PersonaMarketActivity;

.field public final synthetic f$1:Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;

.field public final synthetic f$2:Landroid/widget/EditText;

.field public final synthetic f$3:Lorg/json/JSONObject;

.field public final synthetic f$4:Landroid/widget/LinearLayout;

.field public final synthetic f$5:Z


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/PersonaMarketActivity;Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;Landroid/widget/EditText;Lorg/json/JSONObject;Landroid/widget/LinearLayout;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda12;->f$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    iput-object p2, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda12;->f$1:Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;

    iput-object p3, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda12;->f$2:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda12;->f$3:Lorg/json/JSONObject;

    iput-object p5, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda12;->f$4:Landroid/widget/LinearLayout;

    iput-boolean p6, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda12;->f$5:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda12;->f$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    iget-object v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda12;->f$1:Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;

    iget-object v2, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda12;->f$2:Landroid/widget/EditText;

    iget-object v3, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda12;->f$3:Lorg/json/JSONObject;

    iget-object v4, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda12;->f$4:Landroid/widget/LinearLayout;

    iget-boolean v5, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda12;->f$5:Z

    invoke-virtual/range {v0 .. v5}, Lcom/local/deepseekshell/PersonaMarketActivity;->lambda$authForm$4$com-local-deepseekshell-PersonaMarketActivity(Lcom/local/deepseekshell/PersonaMarketActivity$VerificationForm;Landroid/widget/EditText;Lorg/json/JSONObject;Landroid/widget/LinearLayout;Z)V

    return-void
.end method
