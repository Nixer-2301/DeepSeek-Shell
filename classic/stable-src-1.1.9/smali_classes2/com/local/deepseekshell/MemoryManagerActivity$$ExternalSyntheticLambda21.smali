.class public final synthetic Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/local/deepseekshell/MemoryManagerActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MemoryManagerActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda21;->f$0:Lcom/local/deepseekshell/MemoryManagerActivity;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda21;->f$0:Lcom/local/deepseekshell/MemoryManagerActivity;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/local/deepseekshell/MemoryManagerActivity;->lambda$chooseWorkspace$0$com-local-deepseekshell-MemoryManagerActivity(Ljava/lang/String;)V

    return-void
.end method
