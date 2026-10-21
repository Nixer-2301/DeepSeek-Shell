.class public final Lcom/local/deepseekshell/OfflineOneShotClick;
.super Ljava/lang/Object;
.source "OfflineOneShotClick.java"

.implements Landroid/view/View$OnClickListener;

.field private final activity:Lcom/local/deepseekshell/MainActivity;

.method public constructor <init>(Lcom/local/deepseekshell/MainActivity;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/local/deepseekshell/OfflineOneShotClick;->activity:Lcom/local/deepseekshell/MainActivity;
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 0
    iget-object p1, p0, Lcom/local/deepseekshell/OfflineOneShotClick;->activity:Lcom/local/deepseekshell/MainActivity;
    invoke-virtual {p1}, Lcom/local/deepseekshell/MainActivity;->U4()V
    return-void
.end method
