.class final Lcom/local/deepseekshell/MemoryRecallBridge;
.super Ljava/lang/Object;
.source "MemoryRecallBridge.java"


# static fields
.field private static final JOBS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/app/Activity;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final WORKER:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 11
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v6, Ljava/util/concurrent/ArrayBlockingQueue;

    const/16 v1, 0x8

    invoke-direct {v6, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    const/4 v1, 0x1

    const/4 v2, 0x1

    const-wide/16 v3, 0x1e

    invoke-direct/range {v0 .. v6}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    sput-object v0, Lcom/local/deepseekshell/MemoryRecallBridge;->WORKER:Ljava/util/concurrent/ExecutorService;

    .line 12
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/local/deepseekshell/MemoryRecallBridge;->JOBS:Ljava/util/Map;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static handleMessage(Landroid/app/Activity;Lorg/json/JSONObject;Ljava/lang/Object;)Z
    .locals 11

    .line 15
    const-string v0, "action"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v1, "memory-search"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "memory-search-cancel"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "memory-capability"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 17
    :cond_0
    const/4 v1, 0x0

    const/4 v10, 0x1

    :try_start_0
    const-string v2, "memory-capability"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4

    if-eqz v2, :cond_1

    :try_start_1
    invoke-static {p0}, Lcom/local/deepseekshell/MemoryRecall;->capability(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, v9, p0, v1}, Lcom/local/deepseekshell/MemoryRecallBridge;->reply(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return v10

    .line 26
    :catch_0
    move-exception v0

    move-object p0, v0

    move-object v8, p2

    goto/16 :goto_4

    .line 18
    :cond_1
    :try_start_2
    const-string v2, "memory-search-cancel"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_4

    if-eqz v0, :cond_3

    :try_start_3
    sget-object v2, Lcom/local/deepseekshell/MemoryRecallBridge;->JOBS:Ljava/util/Map;

    monitor-enter v2
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    :try_start_4
    sget-object v0, Lcom/local/deepseekshell/MemoryRecallBridge;->JOBS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    if-eqz p0, :cond_2

    const-string v0, "call"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->cancel()V

    :cond_2
    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    const-string p0, "{}"

    invoke-static {p2, v9, p0, v1}, Lcom/local/deepseekshell/MemoryRecallBridge;->reply(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    return v10

    :catchall_0
    move-exception v0

    move-object p0, v0

    :try_start_6
    monitor-exit v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :try_start_7
    throw p0
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    .line 19
    :cond_3
    :try_start_8
    const-string v0, "json"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x2ee0

    if-gt v0, v2, :cond_8

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 20
    const-string p1, "query"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    instance-of v2, p1, Ljava/lang/String;

    if-eqz v2, :cond_7

    move-object v2, p1

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x7d0

    if-gt v2, v3, :cond_7

    move-object v5, p1

    check-cast v5, Ljava/lang/String;

    const-string p1, "conversation"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v2, 0x100

    if-gt p1, v2, :cond_6

    const-string p1, "limit"

    const/4 v2, 0x6

    invoke-virtual {v0, p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    if-lt v7, v10, :cond_5

    const/16 p1, 0xc

    if-gt v7, p1, :cond_5

    .line 21
    const-string p1, "epoch"

    invoke-static {p0, p1}, Lcom/local/deepseekshell/LegacyBackupMigration;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    new-instance v3, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;

    invoke-direct {v3}, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;-><init>()V

    .line 22
    new-instance v0, Lcom/local/deepseekshell/MemoryRecallBridge$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/local/deepseekshell/MemoryRecallBridge$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Ljava/lang/Object;)V

    iput-object v0, v3, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->validator:Lcom/local/deepseekshell/MemoryEmbeddingClient$Validator;

    .line 23
    sget-object p1, Lcom/local/deepseekshell/MemoryRecallBridge;->JOBS:Ljava/util/Map;

    monitor-enter p1
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_4

    :try_start_9
    sget-object v0, Lcom/local/deepseekshell/MemoryRecallBridge;->JOBS:Ljava/util/Map;

    new-instance v2, Lcom/local/deepseekshell/MemoryRecallBridge$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lcom/local/deepseekshell/MemoryRecallBridge$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v0, p0, v2}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v2

    const/4 v4, 0x2

    if-ge v2, v4, :cond_4

    invoke-interface {v0, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    invoke-interface {v0, v9, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 24
    :try_start_a
    sget-object p1, Lcom/local/deepseekshell/MemoryRecallBridge;->WORKER:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/local/deepseekshell/MemoryRecallBridge$$ExternalSyntheticLambda2;
    :try_end_a
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_a .. :try_end_a} :catch_2
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_4

    move-object v4, p0

    move-object v8, p2

    :try_start_b
    invoke-direct/range {v2 .. v9}, Lcom/local/deepseekshell/MemoryRecallBridge$$ExternalSyntheticLambda2;-><init>(Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_b
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_b .. :try_end_b} :catch_1
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_3

    .line 25
    nop

    .line 26
    goto/16 :goto_5

    .line 25
    :catch_1
    move-exception v0

    goto :goto_0

    :catch_2
    move-exception v0

    move-object v4, p0

    move-object v8, p2

    :goto_0
    :try_start_c
    sget-object p0, Lcom/local/deepseekshell/MemoryRecallBridge;->JOBS:Ljava/util/Map;

    monitor-enter p0
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_3

    :try_start_d
    sget-object p1, Lcom/local/deepseekshell/MemoryRecallBridge;->JOBS:Ljava/util/Map;

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    invoke-interface {p1, v9}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit p0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    :try_start_e
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u672c\u673a\u8bb0\u5fc6\u961f\u5217\u5df2\u6ee1\uff0c\u672a\u7ee7\u7eed\u8bf7\u6c42"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_3

    :catchall_1
    move-exception v0

    move-object p1, v0

    :try_start_f
    monitor-exit p0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_1

    :try_start_10
    throw p1
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_3

    .line 23
    :cond_4
    move-object v8, p2

    :try_start_11
    new-instance p0, Ljava/io/IOException;

    const-string p2, "\u5df2\u6709\u8bb0\u5fc6\u68c0\u7d22\u6b63\u5728\u8fdb\u884c\uff0c\u8bf7\u5148\u505c\u6b62\u6216\u7b49\u5f85"

    invoke-direct {p0, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_2
    move-exception v0

    move-object v8, p2

    :goto_1
    move-object p0, v0

    monitor-exit p1
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_3

    :try_start_12
    throw p0

    :catchall_3
    move-exception v0

    goto :goto_1

    .line 20
    :cond_5
    move-object v8, p2

    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u8bb0\u5fc6\u8fd4\u56de\u6570\u91cf\u65e0\u6548"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    :goto_2
    throw p0

    :cond_6
    move-object v8, p2

    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u5bf9\u8bdd\u6807\u8bc6\u65e0\u6548"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :cond_7
    move-object v8, p2

    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u68c0\u7d22\u8bcd\u9700\u4e3a\u6700\u591a 2000 \u5b57\u7684\u6587\u5b57"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    .line 19
    :cond_8
    move-object v8, p2

    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u8bb0\u5fc6\u68c0\u7d22\u53c2\u6570\u8fc7\u5927"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_3

    .line 26
    :catch_3
    move-exception v0

    goto :goto_3

    :catch_4
    move-exception v0

    move-object v8, p2

    :goto_3
    move-object p0, v0

    :goto_4
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {v8, v9, v1, p0}, Lcom/local/deepseekshell/MemoryRecallBridge;->reply(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_5
    return v10
.end method

.method static synthetic lambda$handleMessage$0(Landroid/app/Activity;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 22
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "epoch"

    invoke-static {p0, v0}, Lcom/local/deepseekshell/LegacyBackupMigration;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v0, "accountReady"

    invoke-static {p0, v0}, Lcom/local/deepseekshell/LegacyBackupMigration;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    return-void

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u5f53\u524d\u8fde\u63a5\u6216\u9875\u9762\u5df2\u6539\u53d8\uff0c\u672a\u7ee7\u7eed\u68c0\u7d22\u8bb0\u5fc6"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u65e0\u6cd5\u6838\u5bf9\u5f53\u524d\u8bb0\u5fc6\u8bf7\u6c42"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :catch_1
    move-exception p0

    throw p0
.end method

.method static synthetic lambda$handleMessage$1(Landroid/app/Activity;)Ljava/util/Map;
    .locals 0

    .line 23
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    return-object p0
.end method

.method static synthetic lambda$handleMessage$2(Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;Ljava/lang/String;)V
    .locals 8

    .line 24
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->active()V

    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    new-instance v7, Lcom/local/deepseekshell/MemoryRecallBridge$$ExternalSyntheticLambda3;

    invoke-direct {v7}, Lcom/local/deepseekshell/MemoryRecallBridge$$ExternalSyntheticLambda3;-><init>()V

    move-object v6, p0

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    invoke-static/range {v2 .. v7}, Lcom/local/deepseekshell/MemoryRecall;->recall(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ILcom/local/deepseekshell/MemoryEmbeddingClient$Job;Lcom/local/deepseekshell/MemoryEmbeddingClient$Factory;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {v6}, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->active()V

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p5, p6, p0, v1}, Lcom/local/deepseekshell/MemoryRecallBridge;->reply(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    sget-object p0, Lcom/local/deepseekshell/MemoryRecallBridge;->JOBS:Ljava/util/Map;

    monitor-enter p0

    :try_start_1
    sget-object p2, Lcom/local/deepseekshell/MemoryRecallBridge;->JOBS:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    if-eqz p1, :cond_0

    invoke-interface {p1, p6}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    monitor-exit p0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object p1, v0

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :catchall_1
    move-exception v0

    move-object p0, v0

    goto :goto_2

    :catch_0
    move-exception v0

    move-object p0, v0

    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_1

    const-string p0, "\u8bb0\u5fc6\u68c0\u7d22\u672a\u5b8c\u6210"

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-static {p5, p6, v1, p0}, Lcom/local/deepseekshell/MemoryRecallBridge;->reply(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    sget-object p0, Lcom/local/deepseekshell/MemoryRecallBridge;->JOBS:Ljava/util/Map;

    monitor-enter p0

    :try_start_3
    sget-object p2, Lcom/local/deepseekshell/MemoryRecallBridge;->JOBS:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    if-eqz p1, :cond_2

    invoke-interface {p1, p6}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    monitor-exit p0

    :goto_1
    return-void

    :catchall_2
    move-exception v0

    move-object p1, v0

    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    throw p1

    :goto_2
    sget-object p2, Lcom/local/deepseekshell/MemoryRecallBridge;->JOBS:Ljava/util/Map;

    monitor-enter p2

    :try_start_4
    sget-object p3, Lcom/local/deepseekshell/MemoryRecallBridge;->JOBS:Ljava/util/Map;

    invoke-interface {p3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    if-eqz p1, :cond_3

    invoke-interface {p1, p6}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    monitor-exit p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    throw p0

    :catchall_3
    move-exception v0

    move-object p0, v0

    :try_start_5
    monitor-exit p2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    throw p0
.end method

.method static synthetic lambda$handleMessage$3(Ljava/net/URL;)Ljava/net/HttpURLConnection;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 24
    invoke-virtual {p0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    return-object p0
.end method

.method private static reply(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 13
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "id"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "type"

    if-nez p3, :cond_0

    const-string v1, "end"

    goto :goto_0

    :cond_0
    const-string v1, "error"

    :goto_0
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p3, :cond_1

    const-string p3, "result"

    invoke-virtual {p1, p3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    :cond_1
    const-string p2, "message"

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :goto_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    const-string p3, "postMessage"

    const-class v0, Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p2, p3, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p2, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    :goto_2
    return-void
.end method
