.class public final Lcom/local/deepseekshell/LocalToolBridge;
.super Ljava/lang/Object;
.source "LocalToolBridge.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/local/deepseekshell/LocalToolBridge$Job;
    }
.end annotation


# static fields
.field private static final CONFIRM:Ljava/util/concurrent/Semaphore;

.field private static final CURRENT:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Lcom/local/deepseekshell/LocalToolBridge$Job;",
            ">;"
        }
    .end annotation
.end field

.field private static final JOBS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/app/Activity;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/local/deepseekshell/LocalToolBridge$Job;",
            ">;>;"
        }
    .end annotation
.end field

.field static final WORKERS:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 18
    const/4 v0, 0x4

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/local/deepseekshell/LocalToolBridge;->WORKERS:Ljava/util/concurrent/ExecutorService;

    .line 19
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/local/deepseekshell/LocalToolBridge;->JOBS:Ljava/util/Map;

    .line 20
    new-instance v0, Ljava/util/concurrent/Semaphore;

    const/4 v1, 0x1

    invoke-direct {v0, v1, v1}, Ljava/util/concurrent/Semaphore;-><init>(IZ)V

    sput-object v0, Lcom/local/deepseekshell/LocalToolBridge;->CONFIRM:Ljava/util/concurrent/Semaphore;

    .line 21
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/local/deepseekshell/LocalToolBridge;->CURRENT:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static check()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 29
    sget-object v0, Lcom/local/deepseekshell/LocalToolBridge;->CURRENT:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/local/deepseekshell/LocalToolBridge$Job;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/local/deepseekshell/LocalToolBridge$Job;->check()V

    :cond_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u5de5\u5177\u5df2\u505c\u6b62"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static confirm(Lcom/local/deepseekshell/LocalToolBridge$Job;Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 35
    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolBridge$Job;->check()V

    sget-object v0, Lcom/local/deepseekshell/LocalToolBridge;->CONFIRM:Ljava/util/concurrent/Semaphore;

    const-wide/16 v1, 0x14

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Ljava/util/concurrent/Semaphore;->tryAcquire(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 36
    new-instance v5, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v5}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    new-instance v6, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-direct {v6, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 37
    :try_start_0
    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->owner:Landroid/app/Activity;

    new-instance v1, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda3;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    :try_start_1
    invoke-direct/range {v1 .. v6}, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda3;-><init>(Lcom/local/deepseekshell/LocalToolBridge$Job;Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/concurrent/CompletableFuture;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 42
    sget-object p0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 p1, 0x78

    invoke-virtual {v5, p1, p2, p0}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_0

    const-wide/16 p0, 0xb4

    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V

    invoke-virtual {v2}, Lcom/local/deepseekshell/LocalToolBridge$Job;->check()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 43
    invoke-virtual {v2}, Lcom/local/deepseekshell/LocalToolBridge$Job;->dismiss()V

    sget-object p0, Lcom/local/deepseekshell/LocalToolBridge;->CONFIRM:Ljava/util/concurrent/Semaphore;

    invoke-virtual {p0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 44
    return-void

    .line 42
    :cond_0
    :try_start_2
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u7528\u6237\u672a\u540c\u610f\uff0c\u672c\u6b21\u5de5\u5177\u672a\u6267\u884c"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 43
    :catchall_0
    move-exception v0

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object v2, p0

    :goto_0
    move-object p0, v0

    invoke-virtual {v2}, Lcom/local/deepseekshell/LocalToolBridge$Job;->dismiss()V

    sget-object p1, Lcom/local/deepseekshell/LocalToolBridge;->CONFIRM:Ljava/util/concurrent/Semaphore;

    invoke-virtual {p1}, Ljava/util/concurrent/Semaphore;->release()V

    throw p0

    .line 35
    :cond_1
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u5df2\u6709\u5f85\u786e\u8ba4\u64cd\u4f5c\uff0c\u672c\u6b21\u672a\u6267\u884c"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static controlBackend(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 30
    sget-object v0, Lcom/local/deepseekshell/LocalToolBridge;->CURRENT:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/local/deepseekshell/LocalToolBridge$Job;

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/local/deepseekshell/LocalToolControl;->backend(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    iget-object p0, v0, Lcom/local/deepseekshell/LocalToolBridge$Job;->backend:Ljava/lang/String;

    :goto_0
    return-object p0
.end method

.method static failure(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 3

    .line 46
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "error"

    if-nez p0, :cond_0

    const-string p0, "\u7cfb\u7edf\u672a\u786e\u8ba4\u5de5\u5177\u6267\u884c\u6210\u529f"

    :cond_0
    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0
.end method

.method public static handleMessage(Landroid/app/Activity;Lorg/json/JSONObject;Ljava/lang/Object;)Z
    .locals 13

    .line 48
    const-string v0, "action"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v1, "local-tool-"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 50
    :cond_0
    const/4 v1, 0x1

    :try_start_0
    const-string v3, "local-tool-cancel"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    if-eqz v3, :cond_2

    :try_start_1
    sget-object v2, Lcom/local/deepseekshell/LocalToolBridge;->JOBS:Ljava/util/Map;

    monitor-enter v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    sget-object v0, Lcom/local/deepseekshell/LocalToolBridge;->JOBS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    if-eqz v0, :cond_1

    const-string v3, "call"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/local/deepseekshell/LocalToolBridge$Job;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/local/deepseekshell/LocalToolBridge$Job;->cancel()V

    :cond_1
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-static {}, Lcom/local/deepseekshell/LocalToolData;->ok()Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {p2, v10, p1}, Lcom/local/deepseekshell/LocalToolBridge;->reply(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    return v1

    :catchall_0
    move-exception v0

    move-object p1, v0

    :try_start_4
    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    throw p1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    .line 62
    :catch_0
    move-exception v0

    move-object p1, v0

    move-object v7, p0

    move-object v9, p2

    goto/16 :goto_7

    .line 51
    :cond_2
    :try_start_6
    const-string v3, "local-tool-catalog"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    if-eqz v3, :cond_3

    :try_start_7
    invoke-static {p0}, Lcom/local/deepseekshell/LocalToolCatalog;->state(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {p2, v10, p1}, Lcom/local/deepseekshell/LocalToolBridge;->reply(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    return v1

    .line 52
    :cond_3
    :try_start_8
    const-string v3, "local-tool-run"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 53
    const-string v0, "name"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/local/deepseekshell/LocalToolCatalog;->entry(Ljava/lang/String;)Lcom/local/deepseekshell/LocalToolCatalog$Entry;

    move-result-object v4

    new-instance v5, Lorg/json/JSONObject;

    const-string v0, "arguments"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v5, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v4, v5}, Lcom/local/deepseekshell/LocalToolCatalog;->validate(Lcom/local/deepseekshell/LocalToolCatalog$Entry;Lorg/json/JSONObject;)V

    .line 54
    invoke-static {p0, v8}, Lcom/local/deepseekshell/LocalToolCatalog;->enabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 55
    invoke-virtual {p0}, Landroid/app/Activity;->hasWindowFocus()Z

    move-result v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2

    if-nez v0, :cond_6

    :try_start_9
    iget-boolean v0, v4, Lcom/local/deepseekshell/LocalToolCatalog$Entry;->dangerous:Z

    if-nez v0, :cond_4

    iget-object v0, v4, Lcom/local/deepseekshell/LocalToolCatalog$Entry;->group:Ljava/lang/String;

    const-string v3, "control"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    :cond_4
    invoke-static {p0}, Lcom/local/deepseekshell/LocalToolOverlay;->allowed(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_0

    :cond_5
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "\u8bf7\u8fd4\u56de Shell \u540e\u8c03\u7528\uff1b\u8de8\u5e94\u7528\u8bbe\u5907\u64cd\u4f5c\u9700\u5355\u72ec\u6388\u6743\u786e\u8ba4\u60ac\u6d6e\u7a97"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0

    .line 56
    :cond_6
    :goto_0
    :try_start_a
    new-instance v3, Lcom/local/deepseekshell/LocalToolBridge$Job;

    invoke-direct {v3, p0, v8}, Lcom/local/deepseekshell/LocalToolBridge$Job;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/local/deepseekshell/LocalToolBridge$Job;->check()V

    .line 57
    sget-object v6, Lcom/local/deepseekshell/LocalToolBridge;->JOBS:Ljava/util/Map;

    monitor-enter v6
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_2

    :try_start_b
    sget-object v0, Lcom/local/deepseekshell/LocalToolBridge;->JOBS:Ljava/util/Map;

    new-instance v7, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda4;

    invoke-direct {v7}, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda4;-><init>()V

    invoke-interface {v0, p0, v7}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v7

    const/4 v9, 0x4

    if-ge v7, v9, :cond_b

    invoke-interface {v0, v10}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_b

    invoke-interface {v0, v10, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v6
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 59
    :try_start_c
    const-string v0, "shell_local_tool_ledger"

    invoke-virtual {p0, v0, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-class v6, Lcom/local/deepseekshell/LocalToolBridge;

    monitor-enter v6
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_2

    :try_start_d
    invoke-interface {v0, v10}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_a

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Map;->size()I

    move-result v7
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    const/16 v9, 0x100

    if-le v7, v9, :cond_7

    :try_start_e
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    invoke-interface {v7}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    invoke-interface {v7}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object p1, v0

    move-object v7, p0

    move-object v9, p2

    goto :goto_4

    :cond_7
    :goto_1
    :try_start_f
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    invoke-interface {v0, v10, v11, v12}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v0

    if-eqz v0, :cond_9

    monitor-exit v6
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_2

    .line 60
    :try_start_10
    const-string v0, "origin"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_2

    const/16 v6, 0xfa0

    if-le v0, v6, :cond_8

    :try_start_11
    invoke-virtual {p1, v2, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_0

    :cond_8
    move-object v6, p1

    .line 61
    :try_start_12
    sget-object p1, Lcom/local/deepseekshell/LocalToolBridge;->WORKERS:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda5;
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_2

    move-object v7, p0

    move-object v9, p2

    :try_start_13
    invoke-direct/range {v2 .. v10}, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda5;-><init>(Lcom/local/deepseekshell/LocalToolBridge$Job;Lcom/local/deepseekshell/LocalToolCatalog$Entry;Lorg/json/JSONObject;Ljava/lang/String;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_1

    .line 62
    goto/16 :goto_8

    .line 59
    :cond_9
    move-object v7, p0

    move-object v9, p2

    :try_start_14
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u65e0\u6cd5\u4fdd\u5b58\u9632\u91cd\u590d\u6267\u884c\u8bb0\u5f55"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    :goto_2
    throw p0

    :cond_a
    move-object v7, p0

    move-object v9, p2

    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u6b64\u5de5\u5177\u8bf7\u6c42\u5df2\u5904\u7406\u8fc7\uff0c\u4e0d\u4f1a\u91cd\u590d\u6267\u884c"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :catchall_2
    move-exception v0

    move-object v7, p0

    move-object v9, p2

    :goto_3
    move-object p1, v0

    :goto_4
    monitor-exit v6
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_3

    :try_start_15
    throw p1
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_1

    :catchall_3
    move-exception v0

    goto :goto_3

    .line 57
    :cond_b
    move-object v7, p0

    move-object v9, p2

    :try_start_16
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u5de5\u5177\u8bf7\u6c42\u91cd\u590d\u6216\u5e76\u884c\u6570\u91cf\u5df2\u8fbe\u4e0a\u9650"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_4
    move-exception v0

    move-object v7, p0

    move-object v9, p2

    :goto_5
    move-object p0, v0

    monitor-exit v6
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_5

    :try_start_17
    throw p0

    :catchall_5
    move-exception v0

    goto :goto_5

    .line 54
    :cond_c
    move-object v7, p0

    move-object v9, p2

    new-instance p0, Ljava/lang/Exception;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u5de5\u5177\u672a\u5f00\u542f\uff1a"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\uff0c\u8bf7\u7531\u7528\u6237\u5728\u60ac\u6d6e\u7a97\u7684\u672c\u5730\u5de5\u5177\u4e2d\u5f00\u542f"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 52
    :cond_d
    move-object v7, p0

    move-object v9, p2

    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u672a\u77e5\u672c\u5730\u5de5\u5177\u6865\u63a5\u64cd\u4f5c"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_1

    .line 62
    :catch_1
    move-exception v0

    goto :goto_6

    :catch_2
    move-exception v0

    move-object v7, p0

    move-object v9, p2

    :goto_6
    move-object p1, v0

    :goto_7
    sget-object p0, Lcom/local/deepseekshell/LocalToolBridge;->JOBS:Ljava/util/Map;

    monitor-enter p0

    :try_start_18
    sget-object p2, Lcom/local/deepseekshell/LocalToolBridge;->JOBS:Ljava/util/Map;

    invoke-interface {p2, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map;

    if-eqz p2, :cond_e

    invoke-interface {p2, v10}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_e
    monitor-exit p0
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_6

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/local/deepseekshell/LocalToolBridge;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-static {v9, v10, p0}, Lcom/local/deepseekshell/LocalToolBridge;->reply(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 63
    :goto_8
    return v1

    .line 62
    :catchall_6
    move-exception v0

    move-object p1, v0

    :try_start_19
    monitor-exit p0
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_6

    throw p1
.end method

.method static synthetic lambda$confirm$0(Lcom/local/deepseekshell/LocalToolBridge$Job;Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/concurrent/CompletableFuture;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 3

    .line 37
    :try_start_0
    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolBridge$Job;->check()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5de5\u5177\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->name:Ljava/lang/String;

    invoke-static {v1}, Lcom/local/deepseekshell/LocalToolPresentation;->title(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\u6267\u884c\u65b9\u5f0f\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->name:Ljava/lang/String;

    const-string v2, "device_"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "root"

    iget-object v2, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->backend:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "Root"

    goto :goto_0

    :cond_0
    const-string v1, "Shizuku"

    goto :goto_0

    :cond_1
    const-string v1, "Android \u672c\u673a"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcom/local/deepseekshell/LocalToolPresentation;->arguments(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p2, ""

    goto :goto_1

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\n\n\u5bf9\u5e94\u7528\u6237\u6d88\u606f\uff1a\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_1
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\n\n\u26a0\ufe0f \u6b64\u64cd\u4f5c\u53ef\u80fd\u53d1\u9001\u4fe1\u606f\u3001\u4ea7\u751f\u8d39\u7528\u3001\u4fee\u6539\u6216\u5220\u9664\u6570\u636e\u3001\u6539\u53d8\u7cfb\u7edf\u72b6\u6001\u3002\u53ea\u6709\u4f60\u786e\u8ba4\u540e\u624d\u6267\u884c\u672c\u6b21\u53c2\u6570\uff0c\u4e0d\u4ee3\u8868\u540c\u610f\u540e\u7eed\u64cd\u4f5c\u3002\u5931\u8d25\u6216\u8d85\u65f6\u53ef\u80fd\u5df2\u4ea7\u751f\u90e8\u5206\u6548\u679c\uff0c\u4e0d\u4f1a\u81ea\u52a8\u91cd\u8bd5\u3002"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 38
    iget-object p2, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->owner:Landroid/app/Activity;

    invoke-virtual {p2}, Landroid/app/Activity;->hasWindowFocus()Z

    move-result p2

    if-nez p2, :cond_3

    invoke-static {p0, p1, p3}, Lcom/local/deepseekshell/LocalToolOverlay;->show(Lcom/local/deepseekshell/LocalToolBridge$Job;Ljava/lang/String;Ljava/util/concurrent/CompletableFuture;)Ljava/lang/Runnable;

    move-result-object p1

    iput-object p1, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->overlayDismiss:Ljava/lang/Runnable;

    return-void

    .line 39
    :cond_3
    iget-object p2, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->owner:Landroid/app/Activity;

    sget v0, Lcom/local/deepseekshell/MarketUi;->TEXT:I

    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {p2, p1, v1, v0}, Lcom/local/deepseekshell/MarketUi;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    const/16 v0, 0xc

    const/16 v1, 0x10

    const/16 v2, 0x18

    invoke-virtual {p1, v2, v0, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->owner:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 40
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->owner:Landroid/app/Activity;

    invoke-direct {p1, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u26a0\ufe0f \u786e\u8ba4\u8fd9\u6b21\u5de5\u5177\u64cd\u4f5c"

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v1, "\u786e\u8ba4\u6267\u884c\u8fd9\u4e00\u6b21"

    new-instance v2, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda8;

    invoke-direct {v2, p4}, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda8;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;)V

    invoke-virtual {p1, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v1, "\u53d6\u6d88"

    new-instance v2, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda9;

    invoke-direct {v2, p4}, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda9;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;)V

    invoke-virtual {p1, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->dialog:Landroid/app/AlertDialog;

    new-instance v1, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda10;

    invoke-direct {v1, p3, p4}, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda10;-><init>(Ljava/util/concurrent/CompletableFuture;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    invoke-static {p1}, Lcom/local/deepseekshell/LocalToolBridge;->warning(Landroid/app/AlertDialog;)V

    const/4 p4, -0x1

    invoke-virtual {p1, p4}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setFilterTouchesWhenObscured(Z)V

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget-object p2, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->owner:Landroid/app/Activity;

    const/16 p4, 0x168

    invoke-static {p2, p4}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result p2

    iget-object p0, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->owner:Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    div-int/lit8 p0, p0, 0x2

    invoke-static {p2, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    iput p0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 41
    goto :goto_2

    :catch_0
    move-exception p0

    invoke-virtual {p3, p0}, Ljava/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    :goto_2
    return-void
.end method

.method static synthetic lambda$confirm$1(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 40
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method static synthetic lambda$confirm$2(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 40
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method static synthetic lambda$confirm$3(Ljava/util/concurrent/CompletableFuture;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/content/DialogInterface;)V
    .locals 0

    .line 40
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    return-void
.end method

.method static synthetic lambda$handleMessage$0(Landroid/app/Activity;)Ljava/util/Map;
    .locals 0

    .line 57
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    return-object p0
.end method

.method static synthetic lambda$handleMessage$1(Lcom/local/deepseekshell/LocalToolBridge$Job;Lcom/local/deepseekshell/LocalToolCatalog$Entry;Lorg/json/JSONObject;Ljava/lang/String;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;)V
    .locals 2

    .line 61
    sget-object v0, Lcom/local/deepseekshell/LocalToolBridge;->CURRENT:Ljava/lang/ThreadLocal;

    invoke-virtual {v0, p0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolBridge$Job;->check()V

    iget-boolean v1, p1, Lcom/local/deepseekshell/LocalToolCatalog$Entry;->dangerous:Z

    if-eqz v1, :cond_0

    invoke-static {p0, p2, p3}, Lcom/local/deepseekshell/LocalToolBridge;->confirm(Lcom/local/deepseekshell/LocalToolBridge$Job;Lorg/json/JSONObject;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolBridge$Job;->check()V

    const/4 v0, 0x1

    invoke-static {p4, p5, p2}, Lcom/local/deepseekshell/LocalToolData;->execute(Landroid/app/Activity;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolBridge$Job;->check()V

    const-string p0, "ok"

    invoke-virtual {p2, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1

    const-string p0, "ok"

    invoke-virtual {p2, p0, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    :cond_1
    invoke-static {p6, p7, p2}, Lcom/local/deepseekshell/LocalToolBridge;->reply(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    sget-object p0, Lcom/local/deepseekshell/LocalToolBridge;->CURRENT:Ljava/lang/ThreadLocal;

    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->remove()V

    sget-object p0, Lcom/local/deepseekshell/LocalToolBridge;->JOBS:Ljava/util/Map;

    monitor-enter p0

    :try_start_1
    sget-object p1, Lcom/local/deepseekshell/LocalToolBridge;->JOBS:Ljava/util/Map;

    invoke-interface {p1, p4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    if-eqz p1, :cond_2

    invoke-interface {p1, p7}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    monitor-exit p0

    goto :goto_1

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :catchall_1
    move-exception p0

    :try_start_2
    instance-of p2, p0, Ljava/util/concurrent/ExecutionException;

    if-eqz p2, :cond_3

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p2

    if-eqz p2, :cond_3

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    :cond_3
    instance-of p2, p0, Ljava/lang/SecurityException;

    if-eqz p2, :cond_4

    const-string p0, "\u7cfb\u7edf\u6743\u9650\u4e0d\u8db3\uff0c\u8bf7\u6253\u5f00\u8be5\u5de5\u5177\u7684\u6743\u9650\u7ba1\u7406"

    goto :goto_0

    :cond_4
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    :goto_0
    if-eqz v0, :cond_5

    iget-boolean p1, p1, Lcom/local/deepseekshell/LocalToolCatalog$Entry;->dangerous:Z

    if-eqz p1, :cond_5

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\uff1b\u64cd\u4f5c\u672a\u786e\u8ba4\u5b8c\u6210\uff0c\u53ef\u80fd\u5df2\u6709\u90e8\u5206\u6548\u679c\uff0c\u4e0d\u4f1a\u81ea\u52a8\u91cd\u8bd5"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_5
    invoke-static {p0}, Lcom/local/deepseekshell/LocalToolBridge;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-static {p6, p7, p0}, Lcom/local/deepseekshell/LocalToolBridge;->reply(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    sget-object p0, Lcom/local/deepseekshell/LocalToolBridge;->CURRENT:Ljava/lang/ThreadLocal;

    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->remove()V

    sget-object p0, Lcom/local/deepseekshell/LocalToolBridge;->JOBS:Ljava/util/Map;

    monitor-enter p0

    :try_start_3
    sget-object p1, Lcom/local/deepseekshell/LocalToolBridge;->JOBS:Ljava/util/Map;

    invoke-interface {p1, p4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    if-eqz p1, :cond_6

    invoke-interface {p1, p7}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    monitor-exit p0

    :goto_1
    return-void

    :catchall_2
    move-exception p1

    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    throw p1

    :catchall_3
    move-exception p0

    sget-object p1, Lcom/local/deepseekshell/LocalToolBridge;->CURRENT:Ljava/lang/ThreadLocal;

    invoke-virtual {p1}, Ljava/lang/ThreadLocal;->remove()V

    sget-object p1, Lcom/local/deepseekshell/LocalToolBridge;->JOBS:Ljava/util/Map;

    monitor-enter p1

    :try_start_4
    sget-object p2, Lcom/local/deepseekshell/LocalToolBridge;->JOBS:Ljava/util/Map;

    invoke-interface {p2, p4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map;

    if-eqz p2, :cond_7

    invoke-interface {p2, p7}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    monitor-exit p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    throw p0

    :catchall_4
    move-exception p0

    :try_start_5
    monitor-exit p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    throw p0
.end method

.method static synthetic lambda$question$0(Lcom/local/deepseekshell/LocalToolBridge$Job;Landroid/app/Activity;Ljava/lang/String;Ljava/util/concurrent/CompletableFuture;)V
    .locals 4

    .line 33
    if-eqz p0, :cond_0

    :try_start_0
    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolBridge$Job;->check()V

    :cond_0
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const-string v1, "\u8f93\u5165\u4f60\u7684\u56de\u590d"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setMinLines(I)V

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setMaxLines(I)V

    const/4 v1, 0x1

    new-array v1, v1, [Landroid/text/InputFilter;

    new-instance v2, Landroid/text/InputFilter$LengthFilter;

    const/16 v3, 0x1f40

    invoke-direct {v2, v3}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    const/16 v1, 0x10

    const/16 v2, 0x18

    invoke-virtual {v0, v2, v1, v2, v1}, Landroid/widget/EditText;->setPadding(IIII)V

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p1, "\u6a21\u578b\u60f3\u95ee\u4f60"

    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "\u53d1\u9001\u56de\u7b54"

    new-instance v1, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda0;

    invoke-direct {v1, p3, v0}, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda0;-><init>(Ljava/util/concurrent/CompletableFuture;Landroid/widget/EditText;)V

    invoke-virtual {p1, p2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "\u53d6\u6d88"

    new-instance v0, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda1;

    invoke-direct {v0, p3}, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda1;-><init>(Ljava/util/concurrent/CompletableFuture;)V

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    new-instance p2, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda2;

    invoke-direct {p2, p3}, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda2;-><init>(Ljava/util/concurrent/CompletableFuture;)V

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    if-eqz p0, :cond_1

    iput-object p1, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->dialog:Landroid/app/AlertDialog;

    :cond_1
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    invoke-static {p1}, Lcom/local/deepseekshell/MiuiStyle;->applyDialog(Landroid/app/AlertDialog;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p3, p0}, Ljava/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    :goto_0
    return-void
.end method

.method static synthetic lambda$question$1(Ljava/util/concurrent/CompletableFuture;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 33
    :try_start_0
    invoke-static {}, Lcom/local/deepseekshell/LocalToolData;->ok()Lorg/json/JSONObject;

    move-result-object p2

    const-string p3, "answer"

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    :goto_0
    return-void
.end method

.method static synthetic lambda$question$2(Ljava/util/concurrent/CompletableFuture;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 33
    new-instance p1, Ljava/lang/Exception;

    const-string p2, "\u7528\u6237\u53d6\u6d88\u4e86\u56de\u7b54"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    return-void
.end method

.method static synthetic lambda$question$3(Ljava/util/concurrent/CompletableFuture;Landroid/content/DialogInterface;)V
    .locals 1

    .line 33
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "\u63d0\u95ee\u7a97\u53e3\u5df2\u5173\u95ed"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    return-void
.end method

.method static synthetic lambda$question$4(Lcom/local/deepseekshell/LocalToolBridge$Job;)V
    .locals 1

    .line 33
    if-eqz p0, :cond_0

    iget-object v0, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->dialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/local/deepseekshell/LocalToolBridge$Job;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    :cond_0
    return-void
.end method

.method static question(Landroid/app/Activity;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 33
    invoke-static {}, Lcom/local/deepseekshell/LocalToolBridge;->check()V

    sget-object v0, Lcom/local/deepseekshell/LocalToolBridge;->CONFIRM:Ljava/util/concurrent/Semaphore;

    const-wide/16 v1, 0x14

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Ljava/util/concurrent/Semaphore;->tryAcquire(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/local/deepseekshell/LocalToolBridge;->CURRENT:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/local/deepseekshell/LocalToolBridge$Job;

    :try_start_0
    new-instance v1, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v1}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    new-instance v2, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda6;

    invoke-direct {v2, v0, p0, p1, v1}, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda6;-><init>(Lcom/local/deepseekshell/LocalToolBridge$Job;Landroid/app/Activity;Ljava/lang/String;Ljava/util/concurrent/CompletableFuture;)V

    invoke-virtual {p0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    sget-object p1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x78

    invoke-virtual {v1, v2, v3, p1}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    new-instance v1, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda7;

    invoke-direct {v1, v0}, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda7;-><init>(Lcom/local/deepseekshell/LocalToolBridge$Job;)V

    invoke-virtual {p0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    sget-object p0, Lcom/local/deepseekshell/LocalToolBridge;->CONFIRM:Ljava/util/concurrent/Semaphore;

    invoke-virtual {p0}, Ljava/util/concurrent/Semaphore;->release()V

    return-object p1

    :catchall_0
    move-exception p1

    :try_start_3
    new-instance v1, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda7;

    invoke-direct {v1, v0}, Lcom/local/deepseekshell/LocalToolBridge$$ExternalSyntheticLambda7;-><init>(Lcom/local/deepseekshell/LocalToolBridge$Job;)V

    invoke-virtual {p0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p0

    sget-object p1, Lcom/local/deepseekshell/LocalToolBridge;->CONFIRM:Ljava/util/concurrent/Semaphore;

    invoke-virtual {p1}, Ljava/util/concurrent/Semaphore;->release()V

    throw p0

    :cond_0
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u5df2\u6709\u786e\u8ba4\u7a97\u53e3\uff0c\u8bf7\u7a0d\u540e\u518d\u8bd5"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static reply(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 3

    .line 45
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "postMessage"

    const-class v2, Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "id"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "type"

    const-string v2, "end"

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "result"

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    :goto_0
    return-void
.end method

.method static ui(Landroid/app/Activity;Ljava/util/concurrent/Callable;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/app/Activity;",
            "Ljava/util/concurrent/Callable<",
            "TT;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 31
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    invoke-interface {p1}, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v0, Ljava/util/concurrent/FutureTask;

    invoke-direct {v0, p1}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :try_start_0
    sget-object p0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x2710

    invoke-virtual {v0, v1, v2, p0}, Ljava/util/concurrent/FutureTask;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Ljava/util/concurrent/FutureTask;->cancel(Z)Z

    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u754c\u9762\u64cd\u4f5c\u8d85\u65f6\u6216\u672a\u5b8c\u6210"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static warning(Landroid/app/AlertDialog;)V
    .locals 4

    .line 32
    invoke-static {p0}, Lcom/local/deepseekshell/MiuiStyle;->applyDialog(Landroid/app/AlertDialog;)V

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/16 v1, 0xf9

    const/16 v2, 0xfc

    const/16 v3, 0xf8

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    const/16 v2, 0x1c

    invoke-static {v1, v2}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v1

    const/16 v2, 0xc3

    const/16 v3, 0x42

    invoke-static {v2, v3, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
