.class public final Lcom/local/deepseekshell/OfflineContextCompressClickListener;
.super Ljava/lang/Object;
.source "OfflineContextCompressClickListener.java"
.implements Landroid/view/View$OnClickListener;

.field private final activity:Lcom/local/deepseekshell/MainActivity;

.field private final apiMode:Z

.method public constructor <init>(Lcom/local/deepseekshell/MainActivity;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/OfflineContextCompressClickListener;->activity:Lcom/local/deepseekshell/MainActivity;

    iput-boolean p2, p0, Lcom/local/deepseekshell/OfflineContextCompressClickListener;->apiMode:Z

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-boolean p1, p0, Lcom/local/deepseekshell/OfflineContextCompressClickListener;->apiMode:Z

    if-nez p1, :enabled

    iget-object p0, p0, Lcom/local/deepseekshell/OfflineContextCompressClickListener;->activity:Lcom/local/deepseekshell/MainActivity;

    const-string p1, "仅自接 API 模式可使用上下文压缩"

    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    return-void

    :enabled
    iget-object p0, p0, Lcom/local/deepseekshell/OfflineContextCompressClickListener;->activity:Lcom/local/deepseekshell/MainActivity;

    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity;->V4()V

    return-void
.end method
