.class public final synthetic Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/local/deepseekshell/MemoryManagerActivity;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MemoryManagerActivity;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda17;->f$0:Lcom/local/deepseekshell/MemoryManagerActivity;

    iput-boolean p2, p0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda17;->f$1:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda17;->f$0:Lcom/local/deepseekshell/MemoryManagerActivity;

    iget-boolean v1, p0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda17;->f$1:Z

    invoke-virtual {v0, v1, p1, p2}, Lcom/local/deepseekshell/MemoryManagerActivity;->lambda$confirmProvider$0$com-local-deepseekshell-MemoryManagerActivity(ZLandroid/content/DialogInterface;I)V

    return-void
.end method
