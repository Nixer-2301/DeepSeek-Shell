.class public final Lcom/local/deepseekshell/OfflineContextCompressClickListener;
.super Lcom/local/deepseekshell/ContextCompressionButton;
.source "OfflineContextCompressClickListener.java"

.field private final activity:Lcom/local/deepseekshell/MainActivity;

.method public constructor <init>(Lcom/local/deepseekshell/MainActivity;Z)V
    .locals 0

    invoke-direct {p0, p2}, Lcom/local/deepseekshell/ContextCompressionButton;-><init>(Z)V

    iput-object p1, p0, Lcom/local/deepseekshell/OfflineContextCompressClickListener;->activity:Lcom/local/deepseekshell/MainActivity;

    return-void
.end method

.method public request(ZLandroid/webkit/ValueCallback;)V
    .locals 1

    iget-object v0, p0, Lcom/local/deepseekshell/OfflineContextCompressClickListener;->activity:Lcom/local/deepseekshell/MainActivity;

    invoke-virtual {v0, p1, p2}, Lcom/local/deepseekshell/MainActivity;->requestContextCompact(ZLandroid/webkit/ValueCallback;)V

    return-void
.end method
