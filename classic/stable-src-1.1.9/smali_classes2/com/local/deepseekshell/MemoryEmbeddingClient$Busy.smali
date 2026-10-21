.class final Lcom/local/deepseekshell/MemoryEmbeddingClient$Busy;
.super Ljava/io/IOException;
.source "MemoryEmbeddingClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/local/deepseekshell/MemoryEmbeddingClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Busy"
.end annotation


# instance fields
.field final seconds:I


# direct methods
.method constructor <init>(II)V
    .locals 2

    .line 25
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5411\u91cf\u670d\u52a1\u6682\u4e0d\u53ef\u7528\uff08"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\uff09\uff0c\u5df2\u9000\u56de\u672c\u5730\u68c0\u7d22"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    iput p2, p0, Lcom/local/deepseekshell/MemoryEmbeddingClient$Busy;->seconds:I

    return-void
.end method
