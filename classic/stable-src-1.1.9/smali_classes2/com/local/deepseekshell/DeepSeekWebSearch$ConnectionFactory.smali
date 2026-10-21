.class interface abstract Lcom/local/deepseekshell/DeepSeekWebSearch$ConnectionFactory;
.super Ljava/lang/Object;
.source "DeepSeekWebSearch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/local/deepseekshell/DeepSeekWebSearch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "ConnectionFactory"
.end annotation


# virtual methods
.method public abstract open(Ljava/net/URL;)Ljava/net/HttpURLConnection;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method
