.class public final Lcom/local/deepseekshell/DeepSeekWebSearch;
.super Ljava/lang/Object;
.source "DeepSeekWebSearch.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/local/deepseekshell/DeepSeekWebSearch$Job;,
        Lcom/local/deepseekshell/DeepSeekWebSearch$ConnectionFactory;,
        Lcom/local/deepseekshell/DeepSeekWebSearch$SearchFailure;
    }
.end annotation


# static fields
.field static final ENDPOINT:Ljava/lang/String; = "https://api.deepseek.com/v1/tools/search"

.field static final FETCH_ENDPOINT:Ljava/lang/String; = "https://api.deepseek.com/v1/tools/fetch"

.field private static final JOBS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/app/Activity;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/local/deepseekshell/DeepSeekWebSearch$Job;",
            ">;>;"
        }
    .end annotation
.end field

.field static final PREFS:Ljava/lang/String; = "shell_deepseek_search_agent_v2"

.field private static final WORKERS:Ljava/util/concurrent/ExecutorService;

.field private static nextRequest:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 27
    const/4 v0, 0x2

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/local/deepseekshell/DeepSeekWebSearch;->WORKERS:Ljava/util/concurrent/ExecutorService;

    .line 28
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/local/deepseekshell/DeepSeekWebSearch;->JOBS:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static api(Landroid/app/Activity;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 54
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v1, "api"

    invoke-static {p0, v1}, Lcom/local/deepseekshell/LegacyBackupMigration;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 55
    const-string v1, "accountReady"

    invoke-static {p0, v1}, Lcom/local/deepseekshell/LegacyBackupMigration;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 54
    :goto_0
    return p0
.end method

.method static body(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 60
    const-string v0, "query"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Ljava/lang/String;

    if-eqz v2, :cond_2

    .line 61
    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->codePointCount(II)I

    move-result v2

    .line 62
    const/4 v4, 0x1

    if-lt v2, v4, :cond_1

    const/16 v5, 0x80

    if-gt v2, v5, :cond_1

    .line 63
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "count"

    const/4 v2, 0x5

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "need_content"

    invoke-virtual {v0, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    .line 64
    const-string v1, "ori_question"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 65
    instance-of v2, p0, Ljava/lang/String;

    if-eqz v2, :cond_0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->codePointCount(II)I

    move-result v2

    if-gt v2, v5, :cond_0

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 67
    :cond_0
    return-object v0

    .line 62
    :cond_1
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "\u641c\u7d22\u8bcd\u9700\u4e3a 1\uff5e128 \u4e2a Unicode \u5b57\u7b26"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 60
    :cond_2
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "\u641c\u7d22\u8bcd\u5fc5\u987b\u662f\u6587\u672c"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static capability(Lorg/json/JSONObject;Z)Lorg/json/JSONObject;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 48
    const-string v0, ""

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    invoke-static {p0}, Lcom/local/deepseekshell/DeepSeekWebSearch;->official(Lorg/json/JSONObject;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "key"

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    move p0, v1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 49
    :goto_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "available"

    invoke-virtual {p1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p1

    const-string v2, "provider"

    const-string v3, "deepseek"

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 50
    const-string v2, "paid"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "count"

    const/4 v2, 0x5

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    const-string v0, "\u4ec5\u652f\u6301\u5df2\u914d\u7f6e\u5b98\u65b9 API Key \u7684 api.deepseek.com \u8fde\u63a5"

    :goto_1
    const-string p0, "reason"

    invoke-virtual {p1, p0, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    .line 49
    return-object p0
.end method

.method private static clip(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 84
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, p1, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private static config(Landroid/app/Activity;)Lorg/json/JSONObject;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 52
    invoke-static {p0}, Lcom/local/deepseekshell/PromptTurnState;->config(Landroid/app/Activity;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-static {p0}, Lcom/local/deepseekshell/PromptTurnState;->copy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private static consent(Landroid/content/Context;)Z
    .locals 2

    .line 58
    const-string v0, "shell_deepseek_search_agent_v2"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "accepted"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private static epoch(Landroid/app/Activity;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 57
    const-string v0, "epoch"

    invoke-static {p0, v0}, Lcom/local/deepseekshell/LegacyBackupMigration;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static fetchBody(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 70
    const-string v0, "url"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    instance-of v1, p0, Ljava/lang/String;

    if-eqz v1, :cond_0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Lcom/local/deepseekshell/DeepSeekWebSearch;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 71
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-static {p0}, Lcom/local/deepseekshell/DeepSeekWebSearch;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 70
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "\u6d4f\u89c8\u5730\u5740\u5fc5\u987b\u4e3a\u4e0d\u542b\u8d26\u53f7\u5bc6\u7801\u7684 HTTP/HTTPS URL"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static handleMessage(Landroid/app/Activity;Lorg/json/JSONObject;Ljava/lang/Object;)Z
    .locals 12

    .line 144
    const-string v0, "action"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 145
    const-string v1, "web-search"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "web-fetch"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 147
    :cond_0
    const/4 v1, 0x0

    const/4 v11, 0x1

    :try_start_0
    const-string v2, "web-search-cancel"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    if-eqz v2, :cond_2

    .line 148
    :try_start_1
    sget-object v2, Lcom/local/deepseekshell/DeepSeekWebSearch;->JOBS:Ljava/util/Map;

    monitor-enter v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    sget-object v0, Lcom/local/deepseekshell/DeepSeekWebSearch;->JOBS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    if-eqz p0, :cond_1

    const-string v0, "call"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/local/deepseekshell/DeepSeekWebSearch$Job;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/local/deepseekshell/DeepSeekWebSearch$Job;->cancel()V

    :cond_1
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 149
    :try_start_3
    const-string p0, "{}"

    invoke-static {p2, v10, p0, v1}, Lcom/local/deepseekshell/DeepSeekWebSearch;->reply(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    return v11

    .line 148
    :catchall_0
    move-exception v0

    move-object p0, v0

    :try_start_4
    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    throw p0
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    .line 184
    :catch_0
    move-exception v0

    move-object p0, v0

    move-object v9, p2

    goto/16 :goto_4

    .line 151
    :cond_2
    :try_start_6
    invoke-static {p0}, Lcom/local/deepseekshell/DeepSeekWebSearch;->api(Landroid/app/Activity;)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 152
    invoke-static {p0}, Lcom/local/deepseekshell/DeepSeekWebSearch;->config(Landroid/app/Activity;)Lorg/json/JSONObject;

    move-result-object v4

    .line 153
    const-string v2, "web-search-capability"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    if-eqz v2, :cond_3

    :try_start_7
    invoke-static {v4, v11}, Lcom/local/deepseekshell/DeepSeekWebSearch;->capability(Lorg/json/JSONObject;Z)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, v10, p0, v1}, Lcom/local/deepseekshell/DeepSeekWebSearch;->reply(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    return v11

    .line 154
    :cond_3
    :try_start_8
    invoke-static {v4, v11}, Lcom/local/deepseekshell/DeepSeekWebSearch;->capability(Lorg/json/JSONObject;Z)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "available"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 155
    const-string v2, "web-search-consent"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2

    if-eqz v2, :cond_5

    .line 156
    :try_start_9
    invoke-static {p0}, Lcom/local/deepseekshell/DeepSeekWebSearch;->consent(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_4

    const-string p0, "{\"accepted\":true}"

    invoke-static {p2, v10, p0, v1}, Lcom/local/deepseekshell/DeepSeekWebSearch;->reply(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return v11

    .line 157
    :cond_4
    invoke-static {p0}, Lcom/local/deepseekshell/DeepSeekWebSearch;->epoch(Landroid/app/Activity;)Ljava/lang/Object;

    move-result-object p1

    .line 158
    new-instance v0, Lcom/local/deepseekshell/DeepSeekWebSearch$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2, v10, p1}, Lcom/local/deepseekshell/DeepSeekWebSearch$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0

    .line 166
    return v11

    .line 168
    :cond_5
    :try_start_a
    const-string v2, "web-fetch"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    .line 169
    const-string v2, "web-search"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_2

    if-nez v0, :cond_7

    if-eqz v6, :cond_6

    goto :goto_0

    :cond_6
    :try_start_b
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u4e0d\u652f\u6301\u7684\u641c\u7d22\u64cd\u4f5c"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_0

    .line 170
    :cond_7
    :goto_0
    :try_start_c
    invoke-static {p0}, Lcom/local/deepseekshell/DeepSeekWebSearch;->consent(Landroid/content/Context;)Z

    move-result v0
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_2

    if-eqz v0, :cond_a

    .line 171
    if-eqz v6, :cond_8

    :try_start_d
    invoke-static {p1}, Lcom/local/deepseekshell/DeepSeekWebSearch;->fetchBody(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_0

    goto :goto_1

    :cond_8
    :try_start_e
    invoke-static {p1}, Lcom/local/deepseekshell/DeepSeekWebSearch;->body(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    :goto_1
    invoke-static {p0}, Lcom/local/deepseekshell/DeepSeekWebSearch;->epoch(Landroid/app/Activity;)Ljava/lang/Object;

    move-result-object v8

    new-instance v3, Lcom/local/deepseekshell/DeepSeekWebSearch$Job;

    invoke-direct {v3}, Lcom/local/deepseekshell/DeepSeekWebSearch$Job;-><init>()V

    .line 172
    sget-object v2, Lcom/local/deepseekshell/DeepSeekWebSearch;->JOBS:Ljava/util/Map;

    monitor-enter v2
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_2

    :try_start_f
    sget-object v0, Lcom/local/deepseekshell/DeepSeekWebSearch;->JOBS:Ljava/util/Map;

    new-instance v5, Lcom/local/deepseekshell/DeepSeekWebSearch$$ExternalSyntheticLambda1;

    invoke-direct {v5}, Lcom/local/deepseekshell/DeepSeekWebSearch$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v0, p0, v5}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v5

    const/4 v7, 0x2

    if-ge v5, v7, :cond_9

    invoke-interface {v0, v10, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v2
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_1

    .line 173
    :try_start_10
    sget-object v0, Lcom/local/deepseekshell/DeepSeekWebSearch;->WORKERS:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/local/deepseekshell/DeepSeekWebSearch$$ExternalSyntheticLambda2;
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_2

    move-object v7, p0

    move-object v5, p1

    move-object v9, p2

    :try_start_11
    invoke-direct/range {v2 .. v10}, Lcom/local/deepseekshell/DeepSeekWebSearch$$ExternalSyntheticLambda2;-><init>(Lcom/local/deepseekshell/DeepSeekWebSearch$Job;Lorg/json/JSONObject;Lorg/json/JSONObject;ZLandroid/app/Activity;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_1

    .line 183
    return v11

    .line 172
    :cond_9
    move-object v9, p2

    :try_start_12
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u5df2\u6709\u7f51\u9875\u641c\u7d22\u6b63\u5728\u8fdb\u884c"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_1
    move-exception v0

    move-object v9, p2

    :goto_2
    move-object p0, v0

    monitor-exit v2
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_2

    :try_start_13
    throw p0

    :catchall_2
    move-exception v0

    goto :goto_2

    .line 170
    :cond_a
    move-object v9, p2

    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u8bf7\u5148\u786e\u8ba4\u7f51\u9875\u641c\u7d22\u8ba1\u8d39\u63d0\u793a"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 154
    :cond_b
    move-object v9, p2

    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u4ec5\u652f\u6301\u5df2\u914d\u7f6e\u5b98\u65b9 API Key \u7684 api.deepseek.com \u8fde\u63a5"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 151
    :cond_c
    move-object v9, p2

    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u7f51\u9875\u641c\u7d22\u4ec5\u5728\u672c\u673a API \u6a21\u5f0f\u4e2d\u53ef\u7528"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_1

    .line 184
    :catch_1
    move-exception v0

    goto :goto_3

    :catch_2
    move-exception v0

    move-object v9, p2

    :goto_3
    move-object p0, v0

    :goto_4
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_d

    const-string p0, "\u7f51\u9875\u641c\u7d22\u4e0d\u53ef\u7528"

    goto :goto_5

    :cond_d
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    :goto_5
    invoke-static {v9, v10, v1, p0}, Lcom/local/deepseekshell/DeepSeekWebSearch;->reply(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return v11
.end method

.method static httpError(I)Ljava/lang/String;
    .locals 2

    .line 100
    sparse-switch p0, :sswitch_data_0

    .line 106
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7f51\u9875\u641c\u7d22\u8fd4\u56de HTTP "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\uff0c\u672a\u81ea\u52a8\u91cd\u8bd5"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 105
    :sswitch_0
    const-string p0, "\u7f51\u9875\u641c\u7d22\u8bf7\u6c42\u8fc7\u4e8e\u9891\u7e41\uff08HTTP 429\uff09\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    return-object p0

    .line 104
    :sswitch_1
    const-string p0, "DeepSeek \u641c\u7d22\u8bf7\u6c42\u88ab\u62d2\u7edd\uff08HTTP 403\uff09"

    return-object p0

    .line 103
    :sswitch_2
    const-string p0, "DeepSeek \u641c\u7d22\u8d26\u53f7\u4f59\u989d\u4e0d\u8db3\uff08HTTP 402\uff09"

    return-object p0

    .line 102
    :sswitch_3
    const-string p0, "DeepSeek \u641c\u7d22 API Key \u65e0\u6548\uff08HTTP 401\uff09"

    return-object p0

    .line 101
    :sswitch_4
    const-string p0, "\u7f51\u9875\u641c\u7d22\u53c2\u6570\u9519\u8bef\uff08HTTP 400\uff09\uff0c\u672a\u81ea\u52a8\u91cd\u8bd5"

    return-object p0

    :sswitch_data_0
    .sparse-switch
        0x190 -> :sswitch_4
        0x191 -> :sswitch_3
        0x192 -> :sswitch_2
        0x193 -> :sswitch_1
        0x1ad -> :sswitch_0
    .end sparse-switch
.end method

.method static synthetic lambda$handleMessage$0(Landroid/app/Activity;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 2

    .line 159
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 160
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/local/deepseekshell/DeepSeekWebSearch;->epoch(Landroid/app/Activity;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    invoke-static {p0}, Lcom/local/deepseekshell/DeepSeekWebSearch;->api(Landroid/app/Activity;)Z

    move-result p3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p3, :cond_1

    goto :goto_0

    .line 161
    :cond_1
    new-instance p3, Landroid/app/AlertDialog$Builder;

    invoke-direct {p3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "\u542f\u7528 DeepSeek \u7f51\u9875\u641c\u7d22\uff1f"

    invoke-virtual {p3, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    .line 162
    const-string v0, "\u5f00\u542f\u540e\uff0c\u6a21\u578b\u53ef\u6839\u636e\u5f53\u524d\u95ee\u9898\u81ea\u52a8\u751f\u6210\u641c\u7d22\u8bcd\u3001\u641c\u7d22\u548c\u6d4f\u89c8\u7f51\u9875\uff0c\u518d\u7ee7\u7eed\u601d\u8003\u56de\u7b54\u3002\u641c\u7d22\u8bcd\u548c\u7f51\u9875\u5730\u5740\u4f1a\u53d1\u9001\u7ed9 DeepSeek\uff1b\u6bcf\u6761\u95ee\u9898\u6700\u591a\u6267\u884c 6 \u6b21\u641c\u7d22/\u6d4f\u89c8\u3001\u6700\u591a 5 \u6b21\u6a21\u578b\u8bf7\u6c42\u3002\u6210\u529f\u4e14\u6709\u7ed3\u679c\u7684 Search/Fetch \u6309\u5b98\u65b9\u6807\u51c6\u989d\u5916\u8ba1\u8d39\uff0c\u5404\u8f6e\u6a21\u578b\u8bf7\u6c42\u4e5f\u8ba1\u8d39\u3002\u53ef\u968f\u65f6\u505c\u6b62\uff1b\u4e0d\u4f1a\u81ea\u52a8\u91cd\u8bd5\u5931\u8d25\u8bf7\u6c42\u3002"

    invoke-virtual {p3, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    new-instance v0, Lcom/local/deepseekshell/DeepSeekWebSearch$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1, p2}, Lcom/local/deepseekshell/DeepSeekWebSearch$$ExternalSyntheticLambda4;-><init>(Landroid/app/Activity;Ljava/lang/Object;Ljava/lang/String;)V

    .line 163
    const-string p0, "\u540c\u610f\u5e76\u542f\u7528"

    invoke-virtual {p3, p0, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    new-instance p3, Lcom/local/deepseekshell/DeepSeekWebSearch$$ExternalSyntheticLambda5;

    invoke-direct {p3, p1, p2}, Lcom/local/deepseekshell/DeepSeekWebSearch$$ExternalSyntheticLambda5;-><init>(Ljava/lang/Object;Ljava/lang/String;)V

    .line 164
    const-string v0, "\u53d6\u6d88"

    invoke-virtual {p0, v0, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    new-instance p3, Lcom/local/deepseekshell/DeepSeekWebSearch$$ExternalSyntheticLambda6;

    invoke-direct {p3, p1, p2}, Lcom/local/deepseekshell/DeepSeekWebSearch$$ExternalSyntheticLambda6;-><init>(Ljava/lang/Object;Ljava/lang/String;)V

    .line 165
    invoke-virtual {p0, p3}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p0

    invoke-static {p0}, Lcom/local/deepseekshell/MiuiStyle;->applyDialog(Landroid/app/AlertDialog;)V

    .line 166
    return-void

    .line 160
    :cond_2
    :goto_0
    :try_start_1
    const-string p0, "\u8fde\u63a5\u5df2\u6539\u53d8\uff0c\u8bf7\u91cd\u65b0\u64cd\u4f5c"

    invoke-static {p1, p2, v1, p0}, Lcom/local/deepseekshell/DeepSeekWebSearch;->reply(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string p0, "\u65e0\u6cd5\u786e\u8ba4\u5f53\u524d\u8fde\u63a5"

    invoke-static {p1, p2, v1, p0}, Lcom/local/deepseekshell/DeepSeekWebSearch;->reply(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 159
    :cond_3
    :goto_1
    const-string p0, "\u641c\u7d22\u786e\u8ba4\u7a97\u53e3\u5df2\u5173\u95ed"

    invoke-static {p1, p2, v1, p0}, Lcom/local/deepseekshell/DeepSeekWebSearch;->reply(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$handleMessage$1(Landroid/app/Activity;Ljava/lang/Object;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 163
    const-string p3, "shell_deepseek_search_agent_v2"

    const/4 p4, 0x0

    invoke-virtual {p0, p3, p4}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p3, "accepted"

    const/4 p4, 0x1

    invoke-interface {p0, p3, p4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string p0, "{\"accepted\":true}"

    const/4 p3, 0x0

    invoke-static {p1, p2, p0, p3}, Lcom/local/deepseekshell/DeepSeekWebSearch;->reply(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$handleMessage$2(Ljava/lang/Object;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 164
    const-string p2, "{\"accepted\":false}"

    const/4 p3, 0x0

    invoke-static {p0, p1, p2, p3}, Lcom/local/deepseekshell/DeepSeekWebSearch;->reply(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$handleMessage$3(Ljava/lang/Object;Ljava/lang/String;Landroid/content/DialogInterface;)V
    .locals 1

    .line 165
    const-string p2, "{\"accepted\":false}"

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/local/deepseekshell/DeepSeekWebSearch;->reply(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$handleMessage$4(Landroid/app/Activity;)Ljava/util/Map;
    .locals 0

    .line 172
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    return-object p0
.end method

.method static synthetic lambda$handleMessage$5(Lcom/local/deepseekshell/DeepSeekWebSearch$Job;Lorg/json/JSONObject;Lorg/json/JSONObject;ZLandroid/app/Activity;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;)V
    .locals 8

    .line 175
    const/4 v0, 0x0

    :try_start_0
    const-class v1, Lcom/local/deepseekshell/DeepSeekWebSearch;

    monitor-enter v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lcom/local/deepseekshell/DeepSeekWebSearch;->nextRequest:J

    sub-long/2addr v4, v2

    const-wide/16 v6, 0x0

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    sget-wide v6, Lcom/local/deepseekshell/DeepSeekWebSearch;->nextRequest:J

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    const-wide/16 v6, 0x258

    add-long/2addr v2, v6

    sput-wide v2, Lcom/local/deepseekshell/DeepSeekWebSearch;->nextRequest:J

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 176
    const-wide/16 v1, 0x1388

    cmp-long v1, v4, v1

    if-gtz v1, :cond_3

    .line 177
    :try_start_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    add-long/2addr v1, v4

    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    cmp-long v3, v3, v1

    if-gez v3, :cond_0

    invoke-virtual {p0}, Lcom/local/deepseekshell/DeepSeekWebSearch$Job;->check()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long v3, v1, v3

    const-wide/16 v5, 0x1

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    const-wide/16 v5, 0x32

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_0

    .line 178
    :cond_0
    new-instance v1, Lcom/local/deepseekshell/DeepSeekWebSearch$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lcom/local/deepseekshell/DeepSeekWebSearch$$ExternalSyntheticLambda3;-><init>()V

    invoke-static {p1, p2, p0, v1, p3}, Lcom/local/deepseekshell/DeepSeekWebSearch;->request(Lorg/json/JSONObject;Lorg/json/JSONObject;Lcom/local/deepseekshell/DeepSeekWebSearch$Job;Lcom/local/deepseekshell/DeepSeekWebSearch$ConnectionFactory;Z)Lorg/json/JSONObject;

    move-result-object p0

    .line 179
    invoke-static {p4}, Lcom/local/deepseekshell/DeepSeekWebSearch;->config(Landroid/app/Activity;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-static {p4}, Lcom/local/deepseekshell/DeepSeekWebSearch;->epoch(Landroid/app/Activity;)Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p5, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    invoke-static {p4}, Lcom/local/deepseekshell/DeepSeekWebSearch;->api(Landroid/app/Activity;)Z

    move-result p3

    if-eqz p3, :cond_2

    const-string p3, "endpoint"

    invoke-virtual {p1, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-string p5, "endpoint"

    invoke-virtual {p2, p5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p3, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    const-string p3, "key"

    invoke-virtual {p1, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p3, "key"

    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 180
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p6, p7, p0, v0}, Lcom/local/deepseekshell/DeepSeekWebSearch;->reply(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 182
    sget-object p0, Lcom/local/deepseekshell/DeepSeekWebSearch;->JOBS:Ljava/util/Map;

    monitor-enter p0

    :try_start_3
    sget-object p1, Lcom/local/deepseekshell/DeepSeekWebSearch;->JOBS:Ljava/util/Map;

    invoke-interface {p1, p4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    if-eqz p1, :cond_1

    invoke-interface {p1, p7}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    monitor-exit p0

    goto :goto_2

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1

    .line 179
    :cond_2
    :try_start_4
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u8fde\u63a5\u5df2\u6539\u53d8\uff0c\u641c\u7d22\u7ed3\u679c\u672a\u7528\u4e8e\u65b0\u8fde\u63a5"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 176
    :cond_3
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u7f51\u9875\u641c\u7d22\u8bf7\u6c42\u8fc7\u4e8e\u9891\u7e41\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 175
    :catchall_1
    move-exception p0

    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    throw p0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 182
    :catchall_2
    move-exception p0

    goto :goto_3

    .line 181
    :catch_0
    move-exception p0

    :try_start_7
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_4

    const-string p0, "\u7f51\u9875\u641c\u7d22\u672a\u5b8c\u6210"

    goto :goto_1

    :cond_4
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    :goto_1
    invoke-static {p6, p7, v0, p0}, Lcom/local/deepseekshell/DeepSeekWebSearch;->reply(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 182
    sget-object p0, Lcom/local/deepseekshell/DeepSeekWebSearch;->JOBS:Ljava/util/Map;

    monitor-enter p0

    :try_start_8
    sget-object p1, Lcom/local/deepseekshell/DeepSeekWebSearch;->JOBS:Ljava/util/Map;

    invoke-interface {p1, p4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    if-eqz p1, :cond_5

    invoke-interface {p1, p7}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    monitor-exit p0

    .line 183
    :goto_2
    return-void

    .line 182
    :catchall_3
    move-exception p1

    monitor-exit p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    throw p1

    :goto_3
    sget-object p1, Lcom/local/deepseekshell/DeepSeekWebSearch;->JOBS:Ljava/util/Map;

    monitor-enter p1

    :try_start_9
    sget-object p2, Lcom/local/deepseekshell/DeepSeekWebSearch;->JOBS:Ljava/util/Map;

    invoke-interface {p2, p4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map;

    if-eqz p2, :cond_6

    invoke-interface {p2, p7}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    monitor-exit p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    throw p0

    :catchall_4
    move-exception p0

    :try_start_a
    monitor-exit p1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    throw p0
.end method

.method static synthetic lambda$handleMessage$6(Ljava/net/URL;)Ljava/net/HttpURLConnection;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 178
    invoke-virtual {p0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    return-object p0
.end method

.method static normalize(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 86
    const-string v0, "results"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 87
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 88
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x5

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    const/4 v5, 0x1

    if-ge v3, v4, :cond_3

    .line 89
    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 90
    const-string v6, "url"

    const-string v7, ""

    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/local/deepseekshell/DeepSeekWebSearch;->safeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_0

    goto/16 :goto_2

    .line 91
    :cond_0
    const-string v9, "content"

    invoke-virtual {v4, v9, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 92
    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11}, Lorg/json/JSONObject;-><init>()V

    const-string v12, "\u672a\u547d\u540d\u7f51\u9875"

    const-string v13, "title"

    invoke-virtual {v4, v13, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const/16 v14, 0xf0

    invoke-static {v12, v14}, Lcom/local/deepseekshell/DeepSeekWebSearch;->clip(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v13, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v11

    invoke-virtual {v11, v6, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    .line 93
    const-string v8, "snippet"

    invoke-virtual {v4, v8, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/16 v12, 0x190

    invoke-static {v11, v12}, Lcom/local/deepseekshell/DeepSeekWebSearch;->clip(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6, v8, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    const-string v8, "summary"

    invoke-virtual {v4, v8, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/16 v12, 0x4b0

    invoke-static {v11, v12}, Lcom/local/deepseekshell/DeepSeekWebSearch;->clip(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6, v8, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    .line 94
    const/16 v8, 0xfa0

    invoke-static {v10, v8}, Lcom/local/deepseekshell/DeepSeekWebSearch;->clip(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6, v9, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v9

    if-le v9, v8, :cond_1

    goto :goto_1

    :cond_1
    move v5, v2

    :goto_1
    const-string v8, "content_truncated"

    invoke-virtual {v6, v8, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v5

    .line 95
    const-string v6, "site_name"

    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0xa0

    invoke-static {v8, v9}, Lcom/local/deepseekshell/DeepSeekWebSearch;->clip(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v6, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "date"

    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/16 v7, 0x50

    invoke-static {v4, v7}, Lcom/local/deepseekshell/DeepSeekWebSearch;->clip(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    .line 92
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 88
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 89
    :cond_2
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "\u7f51\u9875\u641c\u7d22\u7ed3\u679c\u683c\u5f0f\u65e0\u6548"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 97
    :cond_3
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "ok"

    invoke-virtual {p0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    const-string v2, "provider"

    const-string v3, "deepseek"

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 86
    :cond_4
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "\u7f51\u9875\u641c\u7d22\u54cd\u5e94\u7f3a\u5c11 results \u6570\u7ec4"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static normalizeFetch(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 74
    const-string v0, "content"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 75
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 76
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "ok"

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "provider"

    const-string v5, "deepseek"

    invoke-virtual {v2, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "url"

    invoke-virtual {v2, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 77
    const-string v2, "title"

    const-string v3, ""

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/16 v3, 0xf0

    invoke-static {p0, v3}, Lcom/local/deepseekshell/DeepSeekWebSearch;->clip(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const/16 p1, 0x2ee0

    invoke-static {v1, p1}, Lcom/local/deepseekshell/DeepSeekWebSearch;->clip(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    const-string p1, "content_truncated"

    invoke-virtual {p0, p1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    .line 76
    return-object p0

    .line 74
    :cond_1
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u7f51\u9875\u6b63\u6587\u683c\u5f0f\u65e0\u6548"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static official(Lorg/json/JSONObject;)Z
    .locals 4

    .line 41
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/URI;

    const-string v2, "endpoint"

    const-string v3, ""

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 42
    const-string p0, "https"

    invoke-virtual {v1}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "api.deepseek.com"

    invoke-virtual {v1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 43
    invoke-virtual {v1}, Ljava/net/URI;->getPort()I

    move-result p0

    const/4 v2, -0x1

    if-eq p0, v2, :cond_0

    invoke-virtual {v1}, Ljava/net/URI;->getPort()I

    move-result p0

    const/16 v2, 0x1bb

    if-ne p0, v2, :cond_1

    :cond_0
    invoke-virtual {v1}, Ljava/net/URI;->getRawUserInfo()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    .line 44
    invoke-virtual {v1}, Ljava/net/URI;->getRawQuery()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    invoke-virtual {v1}, Ljava/net/URI;->getRawFragment()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    nop

    .line 42
    :goto_0
    return v0

    .line 45
    :catch_0
    move-exception p0

    return v0
.end method

.method private static reply(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 138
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

    .line 139
    if-nez p3, :cond_1

    const-string p3, "result"

    invoke-virtual {p1, p3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    :cond_1
    const-string p2, "message"

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 140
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

    .line 141
    :catch_0
    move-exception p0

    :goto_2
    nop

    .line 142
    return-void
.end method

.method static request(Lorg/json/JSONObject;Lorg/json/JSONObject;Lcom/local/deepseekshell/DeepSeekWebSearch$Job;Lcom/local/deepseekshell/DeepSeekWebSearch$ConnectionFactory;)Lorg/json/JSONObject;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 110
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, p3, v0}, Lcom/local/deepseekshell/DeepSeekWebSearch;->request(Lorg/json/JSONObject;Lorg/json/JSONObject;Lcom/local/deepseekshell/DeepSeekWebSearch$Job;Lcom/local/deepseekshell/DeepSeekWebSearch$ConnectionFactory;Z)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static request(Lorg/json/JSONObject;Lorg/json/JSONObject;Lcom/local/deepseekshell/DeepSeekWebSearch$Job;Lcom/local/deepseekshell/DeepSeekWebSearch$ConnectionFactory;Z)Lorg/json/JSONObject;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 113
    invoke-static {p0}, Lcom/local/deepseekshell/DeepSeekWebSearch;->official(Lorg/json/JSONObject;)Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "key"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d

    .line 114
    if-eqz p4, :cond_0

    invoke-static {p1}, Lcom/local/deepseekshell/DeepSeekWebSearch;->fetchBody(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lcom/local/deepseekshell/DeepSeekWebSearch;->body(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "key"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    invoke-virtual {p2}, Lcom/local/deepseekshell/DeepSeekWebSearch$Job;->check()V

    .line 115
    new-instance v0, Ljava/net/URL;

    if-eqz p4, :cond_1

    const-string v1, "https://api.deepseek.com/v1/tools/fetch"

    goto :goto_1

    :cond_1
    const-string v1, "https://api.deepseek.com/v1/tools/search"

    :goto_1
    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-interface {p3, v0}, Lcom/local/deepseekshell/DeepSeekWebSearch$ConnectionFactory;->open(Ljava/net/URL;)Ljava/net/HttpURLConnection;

    move-result-object p3

    iput-object p3, p2, Lcom/local/deepseekshell/DeepSeekWebSearch$Job;->connection:Ljava/net/HttpURLConnection;

    .line 117
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p3, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 v2, 0x2710

    invoke-virtual {p3, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v2, 0x4e20

    invoke-virtual {p3, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 118
    const-string v2, "POST"

    invoke-virtual {p3, v2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/4 v2, 0x1

    invoke-virtual {p3, v2}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    invoke-virtual {p3, v1}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 119
    const-string v2, "Content-Type"

    const-string v3, "application/json"

    invoke-virtual {p3, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "Accept"

    const-string v3, "application/json"

    invoke-virtual {p3, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    const-string v2, "Authorization"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Bearer "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "key"

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, v2, p0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    array-length v2, p0

    invoke-virtual {p3, v2}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    invoke-virtual {p2}, Lcom/local/deepseekshell/DeepSeekWebSearch$Job;->check()V

    .line 122
    invoke-virtual {p3}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2
    :try_end_0
    .catch Lcom/local/deepseekshell/DeepSeekWebSearch$SearchFailure; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    :try_start_1
    invoke-virtual {v2, p0}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    if-eqz v2, :cond_2

    :try_start_2
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    :cond_2
    invoke-virtual {p2}, Lcom/local/deepseekshell/DeepSeekWebSearch$Job;->check()V

    .line 123
    invoke-virtual {p3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p0

    const/16 v2, 0xc8

    if-eq p0, v2, :cond_4

    .line 124
    const/16 p1, 0x1ad

    if-ne p0, p1, :cond_3

    const-class p1, Lcom/local/deepseekshell/DeepSeekWebSearch;

    monitor-enter p1
    :try_end_2
    .catch Lcom/local/deepseekshell/DeepSeekWebSearch$SearchFailure; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    :try_start_3
    sget-wide v1, Lcom/local/deepseekshell/DeepSeekWebSearch;->nextRequest:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-wide/16 v5, 0x1388

    add-long/2addr v3, v5

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    sput-wide v1, Lcom/local/deepseekshell/DeepSeekWebSearch;->nextRequest:J

    monitor-exit p1

    goto :goto_2

    :catchall_0
    move-exception p0

    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0

    .line 125
    :cond_3
    :goto_2
    new-instance p1, Lcom/local/deepseekshell/DeepSeekWebSearch$SearchFailure;

    invoke-static {p0}, Lcom/local/deepseekshell/DeepSeekWebSearch;->httpError(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lcom/local/deepseekshell/DeepSeekWebSearch$SearchFailure;-><init>(Ljava/lang/String;)V

    throw p1

    .line 127
    :cond_4
    invoke-virtual {p3}, Ljava/net/HttpURLConnection;->getContentType()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_a

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "application/json"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_a

    .line 128
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 129
    invoke-virtual {p3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2
    :try_end_4
    .catch Lcom/local/deepseekshell/DeepSeekWebSearch$SearchFailure; {:try_start_4 .. :try_end_4} :catch_3
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    const/16 v3, 0x2000

    :try_start_5
    new-array v3, v3, [B

    :goto_3
    invoke-virtual {v2, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_6

    invoke-virtual {p2}, Lcom/local/deepseekshell/DeepSeekWebSearch$Job;->check()V

    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v5

    add-int/2addr v5, v4

    const/high16 v6, 0x200000

    if-gt v5, v6, :cond_5

    invoke-virtual {p0, v3, v1, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_3

    :cond_5
    new-instance p0, Lcom/local/deepseekshell/DeepSeekWebSearch$SearchFailure;

    const-string p1, "\u7f51\u9875\u641c\u7d22\u54cd\u5e94\u8fc7\u5927"

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/DeepSeekWebSearch$SearchFailure;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :cond_6
    if-eqz v2, :cond_7

    :try_start_6
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 130
    :cond_7
    invoke-virtual {p2}, Lcom/local/deepseekshell/DeepSeekWebSearch$Job;->check()V
    :try_end_6
    .catch Lcom/local/deepseekshell/DeepSeekWebSearch$SearchFailure; {:try_start_6 .. :try_end_6} :catch_3
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    :try_start_7
    new-instance v1, Lorg/json/JSONObject;

    const-string v2, "UTF-8"

    invoke-virtual {p0, v2}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    if-eqz p4, :cond_8

    const-string p0, "url"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/local/deepseekshell/DeepSeekWebSearch;->normalizeFetch(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    goto :goto_4

    :cond_8
    invoke-static {v1}, Lcom/local/deepseekshell/DeepSeekWebSearch;->normalize(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_7
    .catch Lcom/local/deepseekshell/DeepSeekWebSearch$SearchFailure; {:try_start_7 .. :try_end_7} :catch_1
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    .line 133
    :goto_4
    iput-object v0, p2, Lcom/local/deepseekshell/DeepSeekWebSearch$Job;->connection:Ljava/net/HttpURLConnection;

    invoke-virtual {p3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 130
    return-object p0

    :catch_0
    move-exception p0

    :try_start_8
    new-instance p0, Lcom/local/deepseekshell/DeepSeekWebSearch$SearchFailure;

    const-string p1, "\u7f51\u9875\u641c\u7d22/\u6d4f\u89c8\u54cd\u5e94\u683c\u5f0f\u65e0\u6548"

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/DeepSeekWebSearch$SearchFailure;-><init>(Ljava/lang/String;)V

    :goto_5
    throw p0
    :try_end_8
    .catch Lcom/local/deepseekshell/DeepSeekWebSearch$SearchFailure; {:try_start_8 .. :try_end_8} :catch_3
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    :catch_1
    move-exception p0

    goto :goto_5

    .line 129
    :catchall_1
    move-exception p0

    if-eqz v2, :cond_9

    :try_start_9
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    goto :goto_6

    :catchall_2
    move-exception p1

    :try_start_a
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9
    :goto_6
    throw p0

    .line 127
    :cond_a
    new-instance p0, Lcom/local/deepseekshell/DeepSeekWebSearch$SearchFailure;

    const-string p1, "\u7f51\u9875\u641c\u7d22\u54cd\u5e94\u4e0d\u662f JSON"

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/DeepSeekWebSearch$SearchFailure;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_a
    .catch Lcom/local/deepseekshell/DeepSeekWebSearch$SearchFailure; {:try_start_a .. :try_end_a} :catch_3
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_2
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 122
    :catchall_3
    move-exception p0

    if-eqz v2, :cond_b

    :try_start_b
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    goto :goto_7

    :catchall_4
    move-exception p1

    :try_start_c
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_b
    :goto_7
    throw p0
    :try_end_c
    .catch Lcom/local/deepseekshell/DeepSeekWebSearch$SearchFailure; {:try_start_c .. :try_end_c} :catch_3
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_2
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    .line 133
    :catchall_5
    move-exception p0

    goto :goto_8

    .line 132
    :catch_2
    move-exception p0

    :try_start_d
    invoke-virtual {p2}, Lcom/local/deepseekshell/DeepSeekWebSearch$Job;->check()V

    new-instance p0, Lcom/local/deepseekshell/DeepSeekWebSearch$SearchFailure;

    const-string p1, "\u7f51\u9875\u641c\u7d22\u8fde\u63a5\u5931\u8d25\u6216\u8d85\u65f6\uff0c\u672a\u81ea\u52a8\u91cd\u8bd5"

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/DeepSeekWebSearch$SearchFailure;-><init>(Ljava/lang/String;)V

    throw p0

    .line 131
    :catch_3
    move-exception p0

    throw p0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    .line 133
    :goto_8
    iput-object v0, p2, Lcom/local/deepseekshell/DeepSeekWebSearch$Job;->connection:Ljava/net/HttpURLConnection;

    invoke-virtual {p3}, Ljava/net/HttpURLConnection;->disconnect()V

    throw p0

    .line 114
    :cond_c
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u641c\u7d22/\u6d4f\u89c8\u53c2\u6570\u4e0d\u80fd\u5305\u542b\u5f53\u524d API Key"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 113
    :cond_d
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u4ec5\u652f\u6301 DeepSeek \u5b98\u65b9\u8fde\u63a5\u7684\u7f51\u9875\u641c\u7d22"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static safeUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 80
    const-string v0, ""

    :try_start_0
    new-instance v1, Ljava/net/URI;

    invoke-direct {v1, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    const-string v2, "http"

    invoke-virtual {v1}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "https"

    invoke-virtual {v1}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 81
    :cond_0
    invoke-virtual {v1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Ljava/net/URI;->getRawUserInfo()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v2, 0x2000

    if-gt p0, v2, :cond_1

    invoke-virtual {v1}, Ljava/net/URI;->toASCIIString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_1
    nop

    .line 80
    :goto_0
    return-object v0

    .line 82
    :catch_0
    move-exception p0

    return-object v0
.end method
