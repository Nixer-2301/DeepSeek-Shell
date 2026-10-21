.class final Lcom/local/deepseekshell/MemoryVectorSettings$Provider;
.super Ljava/lang/Object;
.source "MemoryVectorSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/local/deepseekshell/MemoryVectorSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Provider"
.end annotation


# instance fields
.field final dimensions:I

.field final documentPrefix:Ljava/lang/String;

.field final endpoint:Ljava/lang/String;

.field final key:Ljava/lang/String;

.field final model:Ljava/lang/String;

.field final queryPrefix:Ljava/lang/String;

.field final source:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->source:Ljava/lang/String;

    iput-object p2, p0, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->endpoint:Ljava/lang/String;

    iput-object p3, p0, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->model:Ljava/lang/String;

    iput-object p4, p0, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->key:Ljava/lang/String;

    iput p5, p0, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->dimensions:I

    iput-object p6, p0, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->queryPrefix:Ljava/lang/String;

    iput-object p7, p0, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->documentPrefix:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method identity()Ljava/lang/String;
    .locals 3

    .line 14
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->source:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->endpoint:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->model:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->dimensions:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->queryPrefix:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->documentPrefix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
