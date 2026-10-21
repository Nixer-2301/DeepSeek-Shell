.class final Lcom/local/deepseekshell/MemoryVectorSettings;
.super Ljava/lang/Object;
.source "MemoryVectorSettings.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/local/deepseekshell/MemoryVectorSettings$Provider;
    }
.end annotation


# static fields
.field static final PREFS:Ljava/lang/String; = "shell_memory_vector_provider_v1"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static current(Landroid/content/Context;)Lcom/local/deepseekshell/MemoryVectorSettings$Provider;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 17
    const-string v0, "shell_memory_vector_provider_v1"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 18
    const-string v0, "source"

    const-string v1, "server"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "custom"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/local/deepseekshell/MemoryVectorSettings;->server()Lcom/local/deepseekshell/MemoryVectorSettings$Provider;

    move-result-object p0

    return-object p0

    .line 19
    :cond_0
    const-string v0, "endpoint"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v0, "model"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v0, "key"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v0, "dimensions"

    const/16 v5, 0x300

    invoke-interface {p0, v0, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    const-string v0, "query_prefix"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v0, "document_prefix"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static/range {v2 .. v7}, Lcom/local/deepseekshell/MemoryVectorSettings;->custom(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Lcom/local/deepseekshell/MemoryVectorSettings$Provider;

    move-result-object p0

    return-object p0
.end method

.method static custom(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Lcom/local/deepseekshell/MemoryVectorSettings$Provider;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 23
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    new-instance p0, Ljava/net/URI;

    invoke-direct {p0, v2}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 24
    const-string p1, "https"

    invoke-virtual {p0}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Ljava/net/URI;->getRawUserInfo()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_3

    invoke-virtual {p0}, Ljava/net/URI;->getRawQuery()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_3

    invoke-virtual {p0}, Ljava/net/URI;->getRawFragment()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result p0

    const/16 p1, 0x800

    if-gt p0, p1, :cond_3

    .line 25
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result p0

    const/16 p1, 0xa0

    if-gt p0, p1, :cond_2

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result p0

    const/16 p1, 0x1000

    if-gt p0, p1, :cond_2

    const-string p0, "\r"

    invoke-virtual {v4, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_2

    const-string p0, "\n"

    invoke-virtual {v4, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_2

    .line 26
    const/16 p0, 0x10

    if-lt p3, p0, :cond_1

    if-gt p3, p1, :cond_1

    .line 27
    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p0

    const/16 p1, 0x80

    if-gt p0, p1, :cond_0

    invoke-virtual {p5}, Ljava/lang/String;->length()I

    move-result p0

    if-gt p0, p1, :cond_0

    .line 28
    new-instance v0, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;

    const-string v1, "custom"

    move v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v0 .. v7}, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 27
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u4efb\u52a1\u524d\u7f00\u4e0d\u80fd\u8d85\u8fc7 128 \u5b57"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 26
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u5411\u91cf\u7ef4\u5ea6\u9700\u4e3a 16 \u5230 4096"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 25
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u6a21\u578b\u540d\u6216 API Key \u683c\u5f0f\u65e0\u6548"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 24
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u8bf7\u586b\u5199\u5b8c\u6574\u7684 HTTPS embeddings \u63a5\u53e3\u5730\u5740\uff0c\u4e0d\u5305\u542b\u8d26\u53f7\u3001\u67e5\u8be2\u53c2\u6570\u6216\u7247\u6bb5"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static publicState(Landroid/content/Context;)Lorg/json/JSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 36
    invoke-static {p0}, Lcom/local/deepseekshell/MemoryVectorSettings;->current(Landroid/content/Context;)Lcom/local/deepseekshell/MemoryVectorSettings$Provider;

    move-result-object p0

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "source"

    iget-object v2, p0, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->source:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "endpoint"

    iget-object v2, p0, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->endpoint:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "model"

    iget-object v2, p0, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->model:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "dimensions"

    iget v2, p0, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->dimensions:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    iget-object p0, p0, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->key:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    const-string v1, "has_key"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "local_available"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static save(Landroid/content/Context;Lcom/local/deepseekshell/MemoryVectorSettings$Provider;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 31
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/local/deepseekshell/MemoryRecall;->setEnabled(Landroid/content/Context;Z)V

    .line 32
    const-string v1, "shell_memory_vector_provider_v1"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "source"

    iget-object v1, p1, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->source:Ljava/lang/String;

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    iget-object v0, p1, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->endpoint:Ljava/lang/String;

    .line 33
    const-string v1, "endpoint"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "model"

    iget-object v1, p1, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->model:Ljava/lang/String;

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "key"

    iget-object v1, p1, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->key:Ljava/lang/String;

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    iget v0, p1, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->dimensions:I

    .line 34
    const-string v1, "dimensions"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "query_prefix"

    iget-object v1, p1, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->queryPrefix:Ljava/lang/String;

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "document_prefix"

    iget-object p1, p1, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->documentPrefix:Ljava/lang/String;

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 35
    return-void

    .line 34
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u5411\u91cf\u914d\u7f6e\u672a\u4fdd\u5b58"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static server()Lcom/local/deepseekshell/MemoryVectorSettings$Provider;
    .locals 8

    .line 21
    new-instance v0, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;

    const-string v6, "task: search result | query: "

    const-string v7, "title: {topic} | text: "

    const-string v1, "server"

    const-string v2, "https://shell.nixer.top/embedding/v1/embeddings"

    const-string v3, "embeddinggemma-2"

    const-string v4, ""

    const/16 v5, 0x300

    invoke-direct/range {v0 .. v7}, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method
