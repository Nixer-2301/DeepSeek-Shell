.class public final synthetic Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/local/deepseekshell/LocalToolsActivity;

.field public final synthetic f$1:Lcom/local/deepseekshell/LocalToolCatalog$Entry;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/LocalToolsActivity;Lcom/local/deepseekshell/LocalToolCatalog$Entry;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda18;->f$0:Lcom/local/deepseekshell/LocalToolsActivity;

    iput-object p2, p0, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda18;->f$1:Lcom/local/deepseekshell/LocalToolCatalog$Entry;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda18;->f$0:Lcom/local/deepseekshell/LocalToolsActivity;

    iget-object v1, p0, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda18;->f$1:Lcom/local/deepseekshell/LocalToolCatalog$Entry;

    invoke-virtual {v0, v1}, Lcom/local/deepseekshell/LocalToolsActivity;->lambda$manageModule$1$com-local-deepseekshell-LocalToolsActivity(Lcom/local/deepseekshell/LocalToolCatalog$Entry;)V

    return-void
.end method
