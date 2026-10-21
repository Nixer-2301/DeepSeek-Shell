.class public final synthetic Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda24;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/local/deepseekshell/PersonaMarketActivity;

.field public final synthetic f$1:Lcom/local/deepseekshell/PersonaMarketActivity$Task;

.field public final synthetic f$2:Lcom/local/deepseekshell/PersonaMarketActivity$Error;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/PersonaMarketActivity;Lcom/local/deepseekshell/PersonaMarketActivity$Task;Lcom/local/deepseekshell/PersonaMarketActivity$Error;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda24;->f$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    iput-object p2, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda24;->f$1:Lcom/local/deepseekshell/PersonaMarketActivity$Task;

    iput-object p3, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda24;->f$2:Lcom/local/deepseekshell/PersonaMarketActivity$Error;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda24;->f$0:Lcom/local/deepseekshell/PersonaMarketActivity;

    iget-object v1, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda24;->f$1:Lcom/local/deepseekshell/PersonaMarketActivity$Task;

    iget-object v2, p0, Lcom/local/deepseekshell/PersonaMarketActivity$$ExternalSyntheticLambda24;->f$2:Lcom/local/deepseekshell/PersonaMarketActivity$Error;

    invoke-virtual {v0, v1, v2}, Lcom/local/deepseekshell/PersonaMarketActivity;->lambda$execute$0$com-local-deepseekshell-PersonaMarketActivity(Lcom/local/deepseekshell/PersonaMarketActivity$Task;Lcom/local/deepseekshell/PersonaMarketActivity$Error;)V

    return-void
.end method
