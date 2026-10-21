.class public final synthetic Lcom/local/deepseekshell/MarketImages$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/local/deepseekshell/MarketImages;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/widget/ImageView;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MarketImages;Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/MarketImages$$ExternalSyntheticLambda0;->f$0:Lcom/local/deepseekshell/MarketImages;

    iput-object p2, p0, Lcom/local/deepseekshell/MarketImages$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/local/deepseekshell/MarketImages$$ExternalSyntheticLambda0;->f$2:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/local/deepseekshell/MarketImages$$ExternalSyntheticLambda0;->f$0:Lcom/local/deepseekshell/MarketImages;

    iget-object v1, p0, Lcom/local/deepseekshell/MarketImages$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/local/deepseekshell/MarketImages$$ExternalSyntheticLambda0;->f$2:Landroid/widget/ImageView;

    invoke-virtual {v0, v1, v2}, Lcom/local/deepseekshell/MarketImages;->lambda$load$0$com-local-deepseekshell-MarketImages(Ljava/lang/String;Landroid/widget/ImageView;)V

    return-void
.end method
