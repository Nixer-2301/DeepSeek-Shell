.class public final synthetic Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda23;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/local/deepseekshell/MemoryManagerActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/widget/CheckBox;

.field public final synthetic f$3:Landroid/widget/CheckBox;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MemoryManagerActivity;Ljava/lang/String;Landroid/widget/CheckBox;Landroid/widget/CheckBox;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda23;->f$0:Lcom/local/deepseekshell/MemoryManagerActivity;

    iput-object p2, p0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda23;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda23;->f$2:Landroid/widget/CheckBox;

    iput-object p4, p0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda23;->f$3:Landroid/widget/CheckBox;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda23;->f$0:Lcom/local/deepseekshell/MemoryManagerActivity;

    iget-object v1, p0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda23;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda23;->f$2:Landroid/widget/CheckBox;

    iget-object v3, p0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda23;->f$3:Landroid/widget/CheckBox;

    move-object v4, p1

    move v5, p2

    invoke-virtual/range {v0 .. v5}, Lcom/local/deepseekshell/MemoryManagerActivity;->lambda$configureWorkspace$1$com-local-deepseekshell-MemoryManagerActivity(Ljava/lang/String;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/content/DialogInterface;I)V

    return-void
.end method
