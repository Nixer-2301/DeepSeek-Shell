.class final Lcom/local/deepseekshell/MemoryEmbeddingClient;
.super Ljava/lang/Object;
.source "MemoryEmbeddingClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;,
        Lcom/local/deepseekshell/MemoryEmbeddingClient$Factory;,
        Lcom/local/deepseekshell/MemoryEmbeddingClient$Busy;,
        Lcom/local/deepseekshell/MemoryEmbeddingClient$Validator;
    }
.end annotation


# static fields
.field static final DIMENSIONS:I = 0x300

.field static final ENDPOINT:Ljava/lang/String; = "https://shell.nixer.top/embedding/v1/embeddings"

.field static final MODEL:Ljava/lang/String; = "embeddinggemma-2"

.field static final TIMEOUT_MS:I = 0x3d090


# direct methods
.method constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static bounded(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 27
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 28
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_1

    invoke-virtual {p0, v1}, Ljava/lang/String;->codePointAt(I)I

    move-result v3

    new-instance v4, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Character;->toChars(I)[C

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/String;-><init>([C)V

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    array-length v5, v5

    add-int/2addr v2, v5

    const/16 v5, 0x300

    if-le v2, v5, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/Character;->charCount(I)I

    move-result v3

    add-int/2addr v1, v3

    goto :goto_0

    :cond_1
    :goto_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static document(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 3

    .line 31
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "title: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "topic"

    const-string v2, "none"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " | text: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "text"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/local/deepseekshell/MemoryEmbeddingClient;->bounded(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static normalize(Lorg/json/JSONArray;)[F
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 33
    const/16 v0, 0x300

    invoke-static {p0, v0}, Lcom/local/deepseekshell/MemoryEmbeddingClient;->normalize(Lorg/json/JSONArray;I)[F

    move-result-object p0

    return-object p0
.end method

.method static normalize(Lorg/json/JSONArray;I)[F
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 36
    if-eqz p0, :cond_5

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ne v0, p1, :cond_5

    const/16 v0, 0x10

    if-lt p1, v0, :cond_5

    const/16 v0, 0x1000

    if-gt p1, v0, :cond_5

    new-array v0, p1, [F

    .line 37
    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    move v4, v1

    :goto_0
    if-ge v4, p1, :cond_2

    invoke-virtual {p0, v4}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    instance-of v6, v5, Ljava/lang/Number;

    if-eqz v6, :cond_1

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->isFinite(D)Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(D)D

    move-result-wide v7

    const-wide v9, 0x4202a05f20000000L    # 1.0E10

    cmpl-double v7, v7, v9

    if-gtz v7, :cond_0

    double-to-float v7, v5

    aput v7, v0, v4

    mul-double/2addr v5, v5

    add-double/2addr v2, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u5411\u91cf\u5305\u542b\u65e0\u6548\u6570\u503c"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u5411\u91cf\u5305\u542b\u975e\u6570\u503c"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 38
    :cond_2
    const-wide v4, 0x3bc79ca10c924223L    # 1.0E-20

    cmpg-double p0, v2, v4

    if-ltz p0, :cond_4

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    :goto_1
    if-ge v1, p1, :cond_3

    aget p0, v0, v1

    double-to-float v4, v2

    div-float/2addr p0, v4

    aput p0, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    return-object v0

    :cond_4
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u670d\u52a1\u8fd4\u56de\u96f6\u5411\u91cf"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 36
    :cond_5
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u5411\u91cf\u7ef4\u5ea6\u4e0d\u6b63\u786e"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static query(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 30
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "task: search result | query: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/local/deepseekshell/MemoryEmbeddingClient;->bounded(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static request(Lorg/json/JSONArray;Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;Lcom/local/deepseekshell/MemoryEmbeddingClient$Factory;)[[F
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 41
    invoke-static {}, Lcom/local/deepseekshell/MemoryVectorSettings;->server()Lcom/local/deepseekshell/MemoryVectorSettings$Provider;

    move-result-object v0

    invoke-static {p0, p1, p2, v0}, Lcom/local/deepseekshell/MemoryEmbeddingClient;->request(Lorg/json/JSONArray;Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;Lcom/local/deepseekshell/MemoryEmbeddingClient$Factory;Lcom/local/deepseekshell/MemoryVectorSettings$Provider;)[[F

    move-result-object p0

    return-object p0
.end method

.method static request(Lorg/json/JSONArray;Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;Lcom/local/deepseekshell/MemoryEmbeddingClient$Factory;Lcom/local/deepseekshell/MemoryVectorSettings$Provider;)[[F
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 44
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_d

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/4 v2, 0x2

    if-gt v0, v2, :cond_d

    .line 45
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v0, v2, :cond_c

    .line 46
    invoke-virtual {p1}, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->check()V

    new-instance v0, Ljava/net/URL;

    iget-object v2, p3, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->endpoint:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-interface {p2, v0}, Lcom/local/deepseekshell/MemoryEmbeddingClient$Factory;->open(Ljava/net/URL;)Ljava/net/HttpURLConnection;

    move-result-object p2

    iput-object p2, p1, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->connection:Ljava/net/HttpURLConnection;

    .line 48
    const/4 v0, 0x0

    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p2, v2}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    invoke-virtual {p2, v2}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    const-string v3, "POST"

    invoke-virtual {p2, v3}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->remaining()I

    move-result v3

    const/16 v4, 0x3a98

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {p2, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    invoke-virtual {p1}, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->remaining()I

    move-result v3

    invoke-virtual {p2, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    invoke-virtual {p2, v1}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 49
    const-string v1, "Content-Type"

    const-string v3, "application/json; charset=utf-8"

    invoke-virtual {p2, v1, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "Accept"

    const-string v3, "application/json"

    invoke-virtual {p2, v1, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    iget-object v1, p3, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->key:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "Authorization"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Bearer "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p3, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->key:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v1, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    :cond_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "model"

    iget-object v4, p3, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->model:Ljava/lang/String;

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "input"

    invoke-virtual {v1, v3, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    array-length v3, v1

    invoke-virtual {p2, v3}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 52
    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    :try_start_1
    invoke-virtual {p1}, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->check()V

    invoke-virtual {v3, v1}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v3, :cond_1

    :try_start_2
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    :cond_1
    invoke-virtual {p1}, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->check()V

    invoke-virtual {p1}, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->remaining()I

    move-result v1

    invoke-virtual {p2, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    .line 53
    const/16 v3, 0x1ad

    if-eq v1, v3, :cond_a

    const/16 v3, 0x1f7

    if-eq v1, v3, :cond_a

    .line 54
    const/16 v3, 0xc8

    if-ne v1, v3, :cond_9

    .line 55
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    invoke-virtual {p1}, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->check()V

    invoke-virtual {p1}, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->remaining()I

    move-result v3

    invoke-virtual {p2, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    const/16 v4, 0x2000

    :try_start_3
    new-array v4, v4, [B

    :goto_0
    invoke-virtual {p1}, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->check()V

    invoke-virtual {p1}, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->remaining()I

    move-result v5

    invoke-virtual {p2, v5}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    invoke-virtual {v3, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const/4 v6, -0x1

    if-ne v5, v6, :cond_6

    if-eqz v3, :cond_2

    :try_start_4
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 56
    :cond_2
    new-instance v3, Lorg/json/JSONObject;

    new-instance v4, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, v1, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "data"

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ne v3, v4, :cond_5

    .line 57
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result p0

    new-array v3, p0, [[F

    :goto_1
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v2, v4, :cond_4

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "index"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    if-ltz v5, :cond_3

    if-ge v5, p0, :cond_3

    aget-object v6, v3, v5

    if-nez v6, :cond_3

    const-string v6, "embedding"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    iget v6, p3, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->dimensions:I

    invoke-static {v4, v6}, Lcom/local/deepseekshell/MemoryEmbeddingClient;->normalize(Lorg/json/JSONArray;I)[F

    move-result-object v4

    aput-object v4, v3, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string p3, "\u5411\u91cf\u987a\u5e8f\u65e0\u6548"

    invoke-direct {p0, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    invoke-virtual {p1}, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->check()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 58
    iput-object v0, p1, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->connection:Ljava/net/HttpURLConnection;

    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 57
    return-object v3

    .line 56
    :cond_5
    :try_start_5
    new-instance p0, Ljava/io/IOException;

    const-string p3, "\u5411\u91cf\u54cd\u5e94\u6570\u91cf\u4e0d\u5339\u914d"

    invoke-direct {p0, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 55
    :cond_6
    :try_start_6
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v6

    add-int/2addr v6, v5

    const/high16 v7, 0x80000

    if-gt v6, v7, :cond_7

    invoke-virtual {v1, v4, v2, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto/16 :goto_0

    :cond_7
    new-instance p0, Ljava/io/IOException;

    const-string p3, "\u5411\u91cf\u54cd\u5e94\u8fc7\u5927"

    invoke-direct {p0, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :catchall_0
    move-exception p0

    if-eqz v3, :cond_8

    :try_start_7
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p3

    :try_start_8
    invoke-virtual {p0, p3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8
    :goto_2
    throw p0

    .line 54
    :cond_9
    new-instance p0, Ljava/io/IOException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5411\u91cf\u670d\u52a1\u8fd4\u56de "

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, "\uff0c\u672a\u81ea\u52a8\u91cd\u8bd5"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 53
    :cond_a
    const/4 p0, 0x5

    :try_start_9
    const-string p3, "Retry-After"

    invoke-virtual {p2, p3}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p3
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    goto :goto_3

    :catch_0
    move-exception p3

    move p3, p0

    :goto_3
    :try_start_a
    new-instance v2, Lcom/local/deepseekshell/MemoryEmbeddingClient$Busy;

    const/16 v3, 0x12c

    invoke-static {v3, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    invoke-static {p0, p3}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-direct {v2, v1, p0}, Lcom/local/deepseekshell/MemoryEmbeddingClient$Busy;-><init>(II)V

    throw v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 52
    :catchall_2
    move-exception p0

    if-eqz v3, :cond_b

    :try_start_b
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception p3

    :try_start_c
    invoke-virtual {p0, p3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_b
    :goto_4
    throw p0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    .line 58
    :catchall_4
    move-exception p0

    iput-object v0, p1, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->connection:Ljava/net/HttpURLConnection;

    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->disconnect()V

    throw p0

    .line 45
    :cond_c
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u5411\u91cf\u8bf7\u6c42\u4e0d\u80fd\u5728\u754c\u9762\u7ebf\u7a0b\u6267\u884c"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 44
    :cond_d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u6bcf\u6b21\u5411\u91cf\u8bf7\u6c42\u53ea\u5141\u8bb8\u4e00\u5230\u4e24\u6761\u6587\u672c"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
