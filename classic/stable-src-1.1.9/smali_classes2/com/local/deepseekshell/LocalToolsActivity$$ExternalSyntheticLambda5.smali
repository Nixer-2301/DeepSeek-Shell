.class public final synthetic Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Lcom/local/deepseekshell/LocalToolsActivity;

.field public final synthetic f$1:Lcom/local/deepseekshell/LocalToolModules$Module;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/LocalToolsActivity;Lcom/local/deepseekshell/LocalToolModules$Module;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda5;->f$0:Lcom/local/deepseekshell/LocalToolsActivity;

    iput-object p2, p0, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda5;->f$1:Lcom/local/deepseekshell/LocalToolModules$Module;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda5;->f$0:Lcom/local/deepseekshell/LocalToolsActivity;

    iget-object v1, p0, Lcom/local/deepseekshell/LocalToolsActivity$$ExternalSyntheticLambda5;->f$1:Lcom/local/deepseekshell/LocalToolModules$Module;

    invoke-virtual {v0, v1, p1, p2}, Lcom/local/deepseekshell/LocalToolsActivity;->lambda$addTool$2$com-local-deepseekshell-LocalToolsActivity(Lcom/local/deepseekshell/LocalToolModules$Module;Landroid/widget/CompoundButton;Z)V

    return-void
.end method
