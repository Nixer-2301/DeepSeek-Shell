.class public final synthetic Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda27;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# instance fields
.field public final synthetic f$0:Lcom/local/deepseekshell/MemoryManagerActivity;

.field public final synthetic f$1:Landroid/app/AlertDialog;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Landroid/widget/EditText;

.field public final synthetic f$4:[Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MemoryManagerActivity;Landroid/app/AlertDialog;Ljava/lang/String;Landroid/widget/EditText;[Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda27;->f$0:Lcom/local/deepseekshell/MemoryManagerActivity;

    iput-object p2, p0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda27;->f$1:Landroid/app/AlertDialog;

    iput-object p3, p0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda27;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda27;->f$3:Landroid/widget/EditText;

    iput-object p5, p0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda27;->f$4:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onShow(Landroid/content/DialogInterface;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda27;->f$0:Lcom/local/deepseekshell/MemoryManagerActivity;

    iget-object v1, p0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda27;->f$1:Landroid/app/AlertDialog;

    iget-object v2, p0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda27;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda27;->f$3:Landroid/widget/EditText;

    iget-object v4, p0, Lcom/local/deepseekshell/MemoryManagerActivity$$ExternalSyntheticLambda27;->f$4:[Ljava/lang/String;

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Lcom/local/deepseekshell/MemoryManagerActivity;->lambda$edit$3$com-local-deepseekshell-MemoryManagerActivity(Landroid/app/AlertDialog;Ljava/lang/String;Landroid/widget/EditText;[Ljava/lang/String;Landroid/content/DialogInterface;)V

    return-void
.end method
