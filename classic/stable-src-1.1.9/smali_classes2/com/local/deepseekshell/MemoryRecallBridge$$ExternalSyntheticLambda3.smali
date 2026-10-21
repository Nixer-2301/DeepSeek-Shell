.class public final synthetic Lcom/local/deepseekshell/MemoryRecallBridge$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/local/deepseekshell/MemoryEmbeddingClient$Factory;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final open(Ljava/net/URL;)Ljava/net/HttpURLConnection;
    .locals 0

    .line 0
    invoke-static {p1}, Lcom/local/deepseekshell/MemoryRecallBridge;->lambda$handleMessage$3(Ljava/net/URL;)Ljava/net/HttpURLConnection;

    move-result-object p1

    return-object p1
.end method
