.class public final synthetic Lcom/local/deepseekshell/MemorySpaceView$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 0
    check-cast p1, Lcom/local/deepseekshell/MemorySpaceView$Hit;

    check-cast p2, Lcom/local/deepseekshell/MemorySpaceView$Hit;

    invoke-static {p1, p2}, Lcom/local/deepseekshell/MemorySpaceView;->lambda$onDraw$0(Lcom/local/deepseekshell/MemorySpaceView$Hit;Lcom/local/deepseekshell/MemorySpaceView$Hit;)I

    move-result p1

    return p1
.end method
