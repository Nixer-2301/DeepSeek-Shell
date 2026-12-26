.class public final Lcom/local/deepseekshell/ToggleModeClickListener;
.super Ljava/lang/Object;
.source "ToggleModeClickListener.java"
.implements Landroid/view/View$OnClickListener;

.field private final activity:Lcom/local/deepseekshell/MainActivity;

.field private final dialog:Landroid/app/AlertDialog;

.method public constructor <init>(Lcom/local/deepseekshell/MainActivity;Landroid/app/AlertDialog;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/ToggleModeClickListener;->activity:Lcom/local/deepseekshell/MainActivity;

    iput-object p2, p0, Lcom/local/deepseekshell/ToggleModeClickListener;->dialog:Landroid/app/AlertDialog;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 0

    iget-object p1, p0, Lcom/local/deepseekshell/ToggleModeClickListener;->activity:Lcom/local/deepseekshell/MainActivity;

    iget-object p0, p0, Lcom/local/deepseekshell/ToggleModeClickListener;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    invoke-virtual {p1}, Lcom/local/deepseekshell/MainActivity;->E4()V

    return-void
.end method
