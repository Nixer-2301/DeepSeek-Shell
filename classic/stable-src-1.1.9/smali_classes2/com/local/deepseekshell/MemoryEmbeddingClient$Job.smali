.class final Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;
.super Ljava/lang/Object;
.source "MemoryEmbeddingClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/local/deepseekshell/MemoryEmbeddingClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Job"
.end annotation


# instance fields
.field final cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

.field volatile connection:Ljava/net/HttpURLConnection;

.field final deadline:J

.field volatile validator:Lcom/local/deepseekshell/MemoryEmbeddingClient$Validator;


# direct methods
.method constructor <init>()V
    .locals 4

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide v2, 0x3a35294400L

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->deadline:J

    return-void
.end method


# virtual methods
.method active()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    iget-object v0, p0, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->validator:Lcom/local/deepseekshell/MemoryEmbeddingClient$Validator;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->validator:Lcom/local/deepseekshell/MemoryEmbeddingClient$Validator;

    invoke-interface {v0}, Lcom/local/deepseekshell/MemoryEmbeddingClient$Validator;->check()V

    :cond_0
    return-void

    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u8bb0\u5fc6\u68c0\u7d22\u5df2\u53d6\u6d88"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method cancel()V
    .locals 2

    .line 20
    iget-object v0, p0, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p0, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->connection:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_0
    return-void
.end method

.method check()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 22
    invoke-virtual {p0}, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->active()V

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->deadline:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u8bb0\u5fc6\u5411\u91cf\u7b49\u5f85\u8d85\u65f6"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method remaining()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 23
    invoke-virtual {p0}, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->check()V

    iget-wide v0, p0, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->deadline:J

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    long-to-int v0, v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method
