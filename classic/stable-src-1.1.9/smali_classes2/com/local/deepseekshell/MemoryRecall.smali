.class final Lcom/local/deepseekshell/MemoryRecall;
.super Ljava/lang/Object;
.source "MemoryRecall.java"

# interfaces
.implements Lcom/local/deepseekshell/MemoryRetrievalProvider;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/local/deepseekshell/MemoryRecall$Cache;
    }
.end annotation


# static fields
.field private static final CACHES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/content/Context;",
            "Lcom/local/deepseekshell/MemoryRecall$Cache;",
            ">;"
        }
    .end annotation
.end field

.field private static final JOBS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;",
            ">;"
        }
    .end annotation
.end field

.field static final PREFS:Ljava/lang/String; = "shell_memory_semantic_v1"

.field private static final REMOTE:Ljava/util/concurrent/Semaphore;

.field private static volatile retryAfter:J


# instance fields
.field private final context:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 15
    new-instance v0, Ljava/util/concurrent/Semaphore;

    const/4 v1, 0x1

    invoke-direct {v0, v1, v1}, Ljava/util/concurrent/Semaphore;-><init>(IZ)V

    sput-object v0, Lcom/local/deepseekshell/MemoryRecall;->REMOTE:Ljava/util/concurrent/Semaphore;

    .line 16
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/local/deepseekshell/MemoryRecall;->JOBS:Ljava/util/Set;

    .line 17
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/local/deepseekshell/MemoryRecall;->CACHES:Ljava/util/Map;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/local/deepseekshell/MemoryRecall;->context:Landroid/content/Context;

    return-void
.end method

.method private static declared-synchronized cache(Landroid/content/Context;)Lcom/local/deepseekshell/MemoryRecall$Cache;
    .locals 3

    const-class v0, Lcom/local/deepseekshell/MemoryRecall;

    monitor-enter v0

    .line 25
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sget-object v1, Lcom/local/deepseekshell/MemoryRecall;->CACHES:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/local/deepseekshell/MemoryRecall$Cache;

    if-nez v1, :cond_0

    new-instance v1, Lcom/local/deepseekshell/MemoryRecall$Cache;

    invoke-direct {v1, p0}, Lcom/local/deepseekshell/MemoryRecall$Cache;-><init>(Landroid/content/Context;)V

    sget-object v2, Lcom/local/deepseekshell/MemoryRecall;->CACHES:Ljava/util/Map;

    invoke-interface {v2, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit v0

    return-object v1

    .line 25
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method static cachedVectors(Landroid/content/Context;Lorg/json/JSONArray;)Ljava/util/Map;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[F>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 89
    invoke-static {p0}, Lcom/local/deepseekshell/MemoryVectorSettings;->current(Landroid/content/Context;)Lcom/local/deepseekshell/MemoryVectorSettings$Provider;

    move-result-object v0

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    invoke-static {p0}, Lcom/local/deepseekshell/MemoryRecall;->cache(Landroid/content/Context;)Lcom/local/deepseekshell/MemoryRecall$Cache;

    move-result-object p0

    .line 90
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_1

    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v3, v0}, Lcom/local/deepseekshell/MemoryRecall;->document(Lorg/json/JSONObject;Lcom/local/deepseekshell/MemoryVectorSettings$Provider;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v0}, Lcom/local/deepseekshell/MemoryRecall;->hash(Ljava/lang/String;Lcom/local/deepseekshell/MemoryVectorSettings$Provider;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/local/deepseekshell/MemoryRecall$Cache;->get(Ljava/lang/String;)[F

    move-result-object v4

    if-eqz v4, :cond_0

    array-length v5, v4

    iget v6, v0, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->dimensions:I

    if-ne v5, v6, :cond_0

    const-string v5, "id"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4}, [F->clone()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [F

    invoke-interface {v1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method static capability(Landroid/content/Context;)Lorg/json/JSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 24
    invoke-static {p0}, Lcom/local/deepseekshell/MemoryVectorSettings;->publicState(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "configured"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "enabled"

    invoke-static {p0}, Lcom/local/deepseekshell/MemoryRecall;->enabled(Landroid/content/Context;)Z

    move-result p0

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "timeout_ms"

    const v1, 0x3d090

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "local_fallback"

    invoke-virtual {p0, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static cosine([F[F)D
    .locals 7

    .line 36
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    if-eqz p0, :cond_2

    if-eqz p1, :cond_2

    array-length v2, p0

    array-length v3, p1

    if-eq v2, v3, :cond_0

    goto :goto_1

    :cond_0
    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    :goto_0
    array-length v5, p0

    if-ge v4, v5, :cond_1

    aget v5, p0, v4

    aget v6, p1, v4

    mul-float/2addr v5, v6

    float-to-double v5, v5

    add-double/2addr v2, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    const-wide/high16 p0, 0x3ff0000000000000L    # 1.0

    invoke-static {p0, p1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide p0

    return-wide p0

    :cond_2
    :goto_1
    return-wide v0
.end method

.method private static document(Lorg/json/JSONObject;Lcom/local/deepseekshell/MemoryVectorSettings$Provider;)Ljava/lang/String;
    .locals 3

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p1, p1, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->documentPrefix:Ljava/lang/String;

    const-string v1, "topic"

    const-string v2, "none"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "{topic}"

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "text"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/local/deepseekshell/MemoryEmbeddingClient;->bounded(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static enabled(Landroid/content/Context;)Z
    .locals 2

    .line 22
    const-string v0, "shell_memory_semantic_v1"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "enabled"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private static entityScores(Ljava/util/List;Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 40
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v2, "entity_score"

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONObject;

    invoke-static {v1, p1}, Lcom/local/deepseekshell/MemoryFacts;->entityScore(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto :goto_0

    .line 41
    :cond_0
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONObject;

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    if-lez v3, :cond_1

    const-string v3, "relations"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_1

    const/4 v3, 0x0

    :goto_1
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_1

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "from"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "to"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 42
    :cond_2
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4

    invoke-static {v0, v3}, Lcom/local/deepseekshell/MemoryFacts;->entityScore(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    if-lez v3, :cond_4

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto :goto_2

    .line 43
    :cond_5
    return-void
.end method

.method static hash(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 26
    invoke-static {}, Lcom/local/deepseekshell/MemoryVectorSettings;->server()Lcom/local/deepseekshell/MemoryVectorSettings$Provider;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/local/deepseekshell/MemoryRecall;->hash(Ljava/lang/String;Lcom/local/deepseekshell/MemoryVectorSettings$Provider;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static hash(Ljava/lang/String;Lcom/local/deepseekshell/MemoryVectorSettings$Provider;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 27
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->identity()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-byte v2, p0, v1

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    and-int/lit16 v2, v2, 0xff

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v4, "%02x"

    invoke-static {v3, v4, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$ranked$0(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)I
    .locals 4

    .line 38
    invoke-virtual {p2, p0}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v0

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Double;->compare(DD)I

    move-result p0

    if-nez p0, :cond_0

    const-string p0, "updatedAt"

    invoke-virtual {p2, p0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    :cond_0
    return p0
.end method

.method static synthetic lambda$recall$0(Lorg/json/JSONObject;Lorg/json/JSONObject;)I
    .locals 3

    .line 59
    const-string v0, "lexical_score"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "updatedAt"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide p0

    invoke-static {v1, v2, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result v0

    :cond_0
    return v0
.end method

.method static synthetic lambda$recall$1(Ljava/util/Map;Lorg/json/JSONObject;Lorg/json/JSONObject;)I
    .locals 5

    .line 76
    const-string v0, "id"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide/16 v2, 0x0

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-interface {p0, v1, v2}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Double;

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0, v2}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Double;

    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-static {v3, v4, v0, v1}, Ljava/lang/Double;->compare(DD)I

    move-result p0

    if-nez p0, :cond_0

    const-string p0, "updatedAt"

    invoke-virtual {p2, p0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    :cond_0
    return p0
.end method

.method static synthetic lambda$search$0(Ljava/net/URL;)Ljava/net/HttpURLConnection;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 21
    invoke-virtual {p0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    return-object p0
.end method

.method private static lexical(Lorg/json/JSONObject;Ljava/lang/String;)I
    .locals 9

    .line 37
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0}, Lcom/local/deepseekshell/MemoryFacts;->searchable(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    const/16 v0, 0x1e

    goto :goto_0

    :cond_1
    move v0, v2

    :goto_0
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    const-string v4, "[^\\p{L}\\p{N}]+"

    invoke-virtual {p1, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    move v6, v2

    :goto_1
    if-ge v6, v5, :cond_3

    aget-object v7, v4, v6

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-le v8, v1, :cond_2

    invoke-interface {v3, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_3
    :goto_2
    add-int/lit8 v1, v2, 0x2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    if-gt v1, v4, :cond_5

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character$UnicodeScript;->of(I)Ljava/lang/Character$UnicodeScript;

    move-result-object v4

    sget-object v5, Ljava/lang/Character$UnicodeScript;->HAN:Ljava/lang/Character$UnicodeScript;

    if-ne v4, v5, :cond_4

    add-int/lit8 v4, v2, 0x1

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character$UnicodeScript;->of(I)Ljava/lang/Character$UnicodeScript;

    move-result-object v4

    sget-object v5, Ljava/lang/Character$UnicodeScript;->HAN:Ljava/lang/Character$UnicodeScript;

    if-ne v4, v5, :cond_4

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_5
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_6
    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_6

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_7
    return v0
.end method

.method private static ranked(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONObject;

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmpl-double v2, v2, v4

    if-lez v2, :cond_0

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    new-instance p0, Lcom/local/deepseekshell/MemoryRecall$$ExternalSyntheticLambda2;

    invoke-direct {p0, p1}, Lcom/local/deepseekshell/MemoryRecall$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, p0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    return-object v0
.end method

.method static recall(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ILcom/local/deepseekshell/MemoryEmbeddingClient$Job;Lcom/local/deepseekshell/MemoryEmbeddingClient$Factory;)Lorg/json/JSONObject;
    .locals 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 45
    move-object/from16 v1, p0

    move-object/from16 v2, p4

    move-object/from16 v0, p5

    const-string v3, "] "

    const-string v4, "topic"

    const-string v5, ""

    if-nez p1, :cond_0

    move-object v6, v5

    goto :goto_0

    :cond_0
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    :goto_0
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    const/16 v8, 0x7d0

    const/4 v9, 0x0

    if-le v7, v8, :cond_1

    invoke-virtual {v6, v9, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    :cond_1
    if-nez p2, :cond_2

    move-object v7, v5

    goto :goto_1

    :cond_2
    move-object/from16 v7, p2

    .line 46
    :goto_1
    invoke-static {v1}, Lcom/local/deepseekshell/MemoryVectorSettings;->current(Landroid/content/Context;)Lcom/local/deepseekshell/MemoryVectorSettings$Provider;

    move-result-object v8

    .line 47
    sget-object v10, Lcom/local/deepseekshell/MemoryRecall;->JOBS:Ljava/util/Set;

    invoke-interface {v10, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 49
    :try_start_0
    invoke-virtual {v2}, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->active()V

    invoke-static {v1, v7}, Lcom/local/deepseekshell/MemoryStore;->candidates(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 50
    move v13, v9

    :goto_2
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v14
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_b

    const-string v15, "entity_score"

    move/from16 p1, v9

    const-string v9, "lexical_score"

    if-ge v13, v14, :cond_3

    :try_start_1
    invoke-virtual {v11, v13}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    invoke-static {v14, v6}, Lcom/local/deepseekshell/MemoryRecall;->lexical(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v14, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v9

    invoke-static {v14, v6}, Lcom/local/deepseekshell/MemoryFacts;->entityScore(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v9, v15, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-interface {v12, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v13, v13, 0x1

    move/from16 v9, p1

    goto :goto_2

    .line 52
    :cond_3
    invoke-static {v12, v6}, Lcom/local/deepseekshell/MemoryRecall;->entityScores(Ljava/util/List;Ljava/lang/String;)V

    .line 53
    invoke-static {v1}, Lcom/local/deepseekshell/MemoryRecall;->enabled(Landroid/content/Context;)Z

    move-result v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_a

    const-string v11, "vector_score"

    if-eqz v10, :cond_16

    :try_start_2
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_16

    invoke-interface {v12}, Ljava/util/List;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_16

    .line 54
    invoke-static {v1}, Lcom/local/deepseekshell/MemoryRecall;->cache(Landroid/content/Context;)Lcom/local/deepseekshell/MemoryRecall$Cache;

    move-result-object v10
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_a

    :try_start_3
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, v8, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->queryPrefix:Ljava/lang/String;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lcom/local/deepseekshell/MemoryEmbeddingClient;->bounded(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13, v8}, Lcom/local/deepseekshell/MemoryRecall;->hash(Ljava/lang/String;Lcom/local/deepseekshell/MemoryVectorSettings$Provider;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v10, v14}, Lcom/local/deepseekshell/MemoryRecall$Cache;->get(Ljava/lang/String;)[F

    move-result-object v16

    .line 55
    sget-object v17, Lcom/local/deepseekshell/MemoryRecall;->REMOTE:Ljava/util/concurrent/Semaphore;

    invoke-virtual/range {v17 .. v17}, Ljava/util/concurrent/Semaphore;->tryAcquire()Z

    move-result v17
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_5

    .line 56
    if-eqz v17, :cond_f

    :try_start_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    sget-wide v20, Lcom/local/deepseekshell/MemoryRecall;->retryAfter:J
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    cmp-long v18, v18, v20

    if-ltz v18, :cond_f

    .line 58
    move-object/from16 v18, v3

    const-string v3, "\u4e91\u7aef\u8bb0\u5fc6\u5df2\u5173\u95ed"

    if-nez v16, :cond_5

    move-object/from16 v19, v4

    :try_start_5
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v4, v13}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v4

    invoke-static {v4, v2, v0, v8}, Lcom/local/deepseekshell/MemoryEmbeddingClient;->request(Lorg/json/JSONArray;Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;Lcom/local/deepseekshell/MemoryEmbeddingClient$Factory;Lcom/local/deepseekshell/MemoryVectorSettings$Provider;)[[F

    move-result-object v4

    aget-object v4, v4, p1
    :try_end_5
    .catch Lcom/local/deepseekshell/MemoryEmbeddingClient$Busy; {:try_start_5 .. :try_end_5} :catch_3
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :try_start_6
    invoke-static {v1}, Lcom/local/deepseekshell/MemoryRecall;->enabled(Landroid/content/Context;)Z

    move-result v13

    if-eqz v13, :cond_4

    invoke-virtual {v10, v14, v4}, Lcom/local/deepseekshell/MemoryRecall$Cache;->put(Ljava/lang/String;[F)V

    move-object/from16 v16, v4

    const/4 v4, 0x1

    goto :goto_3

    :cond_4
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_6
    .catch Lcom/local/deepseekshell/MemoryEmbeddingClient$Busy; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 63
    :catch_0
    move-exception v0

    move-object/from16 v16, v4

    move-object/from16 v20, v5

    move/from16 v4, p1

    goto/16 :goto_c

    .line 62
    :catch_1
    move-exception v0

    move-object/from16 v16, v4

    move-object/from16 v20, v5

    move/from16 v4, p1

    goto/16 :goto_e

    .line 63
    :catch_2
    move-exception v0

    move/from16 v4, p1

    goto/16 :goto_b

    .line 62
    :catch_3
    move-exception v0

    move/from16 v4, p1

    goto/16 :goto_d

    .line 58
    :cond_5
    move-object/from16 v19, v4

    move/from16 v4, p1

    .line 59
    :goto_3
    :try_start_7
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13, v12}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v14, Lcom/local/deepseekshell/MemoryRecall$$ExternalSyntheticLambda0;

    invoke-direct {v14}, Lcom/local/deepseekshell/MemoryRecall$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v13, v14}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 60
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_4
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v20

    if-eqz v20, :cond_8

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v20
    :try_end_7
    .catch Lcom/local/deepseekshell/MemoryEmbeddingClient$Busy; {:try_start_7 .. :try_end_7} :catch_b
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_a
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    move/from16 p2, v4

    :try_start_8
    move-object/from16 v4, v20

    check-cast v4, Lorg/json/JSONObject;

    invoke-static {v4, v8}, Lcom/local/deepseekshell/MemoryRecall;->document(Lorg/json/JSONObject;Lcom/local/deepseekshell/MemoryVectorSettings$Provider;)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v20, v13

    invoke-static {v4, v8}, Lcom/local/deepseekshell/MemoryRecall;->hash(Ljava/lang/String;Lcom/local/deepseekshell/MemoryVectorSettings$Provider;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Lcom/local/deepseekshell/MemoryRecall$Cache;->get(Ljava/lang/String;)[F

    move-result-object v13

    if-nez v13, :cond_6

    invoke-interface {v14, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_6

    invoke-interface {v14, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6
    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v4
    :try_end_8
    .catch Lcom/local/deepseekshell/MemoryEmbeddingClient$Busy; {:try_start_8 .. :try_end_8} :catch_5
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_4
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    const/16 v13, 0x8

    if-lt v4, v13, :cond_7

    goto :goto_5

    :cond_7
    move/from16 v4, p2

    move-object/from16 v13, v20

    goto :goto_4

    .line 63
    :catch_4
    move-exception v0

    move/from16 v4, p2

    goto/16 :goto_b

    .line 62
    :catch_5
    move-exception v0

    move/from16 v4, p2

    goto/16 :goto_d

    .line 60
    :cond_8
    move/from16 p2, v4

    .line 61
    :goto_5
    move/from16 v13, p1

    move/from16 v4, p2

    :goto_6
    move/from16 p2, v4

    :try_start_9
    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v4

    if-ge v13, v4, :cond_d

    invoke-virtual {v2}, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->check()V

    invoke-static {v1}, Lcom/local/deepseekshell/MemoryRecall;->enabled(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_c

    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V
    :try_end_9
    .catch Lcom/local/deepseekshell/MemoryEmbeddingClient$Busy; {:try_start_9 .. :try_end_9} :catch_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_8
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    move-object/from16 v20, v5

    :try_start_a
    invoke-interface {v14, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v5, v13, 0x1

    move/from16 v21, v13

    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v13

    if-ge v5, v13, :cond_9

    invoke-interface {v14, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_9
    invoke-static {v4, v2, v0, v8}, Lcom/local/deepseekshell/MemoryEmbeddingClient;->request(Lorg/json/JSONArray;Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;Lcom/local/deepseekshell/MemoryEmbeddingClient$Factory;Lcom/local/deepseekshell/MemoryVectorSettings$Provider;)[[F

    move-result-object v5

    invoke-static {v1}, Lcom/local/deepseekshell/MemoryRecall;->enabled(Landroid/content/Context;)Z

    move-result v13

    if-eqz v13, :cond_b

    move/from16 v13, p1

    :goto_7
    array-length v0, v5

    if-ge v13, v0, :cond_a

    invoke-virtual {v4, v13}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v8}, Lcom/local/deepseekshell/MemoryRecall;->hash(Ljava/lang/String;Lcom/local/deepseekshell/MemoryVectorSettings$Provider;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v22, v4

    aget-object v4, v5, v13

    invoke-virtual {v10, v0, v4}, Lcom/local/deepseekshell/MemoryRecall$Cache;->put(Ljava/lang/String;[F)V

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, p5

    move-object/from16 v4, v22

    goto :goto_7

    :cond_a
    add-int/lit8 v13, v21, 0x2

    move-object/from16 v0, p5

    move-object/from16 v5, v20

    const/4 v4, 0x1

    goto :goto_6

    :cond_b
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_8
    throw v0

    :cond_c
    move-object/from16 v20, v5

    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    :try_end_a
    .catch Lcom/local/deepseekshell/MemoryEmbeddingClient$Busy; {:try_start_a .. :try_end_a} :catch_7
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_6
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    goto :goto_8

    .line 63
    :catch_6
    move-exception v0

    goto :goto_9

    .line 62
    :catch_7
    move-exception v0

    goto :goto_a

    .line 63
    :cond_d
    move-object/from16 v20, v5

    move/from16 v4, p2

    move-object/from16 v3, v16

    move-object/from16 v0, v20

    goto :goto_11

    :catch_8
    move-exception v0

    move-object/from16 v20, v5

    :goto_9
    move/from16 v4, p2

    goto :goto_c

    .line 62
    :catch_9
    move-exception v0

    move-object/from16 v20, v5

    :goto_a
    move/from16 v4, p2

    goto :goto_e

    .line 83
    :catchall_0
    move-exception v0

    move/from16 p2, v4

    goto/16 :goto_26

    .line 63
    :catch_a
    move-exception v0

    move/from16 p2, v4

    :goto_b
    move-object/from16 v20, v5

    :goto_c
    :try_start_b
    iget-object v3, v2, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-nez v3, :cond_e

    const-string v0, "\u5411\u91cf\u68c0\u7d22\u672a\u5b8c\u6210\uff0c\u4f7f\u7528\u53ef\u7528\u7684\u672c\u5730\u8bb0\u5fc6"

    goto :goto_f

    :cond_e
    throw v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    .line 62
    :catch_b
    move-exception v0

    move/from16 p2, v4

    :goto_d
    move-object/from16 v20, v5

    :goto_e
    :try_start_c
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    iget v3, v0, Lcom/local/deepseekshell/MemoryEmbeddingClient$Busy;->seconds:I
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    move/from16 p2, v4

    int-to-long v3, v3

    const-wide/16 v21, 0x3e8

    mul-long v3, v3, v21

    add-long/2addr v13, v3

    :try_start_d
    sput-wide v13, Lcom/local/deepseekshell/MemoryRecall;->retryAfter:J

    invoke-virtual {v0}, Lcom/local/deepseekshell/MemoryEmbeddingClient$Busy;->getMessage()Ljava/lang/String;

    move-result-object v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    .line 63
    move/from16 v4, p2

    :goto_f
    move-object/from16 v3, v16

    goto :goto_11

    .line 83
    :catchall_1
    move-exception v0

    goto/16 :goto_26

    :catchall_2
    move-exception v0

    move/from16 v9, p1

    goto/16 :goto_28

    .line 56
    :cond_f
    move-object/from16 v18, v3

    move-object/from16 v19, v4

    move-object/from16 v20, v5

    .line 64
    if-eqz v17, :cond_10

    :try_start_e
    const-string v0, "\u5411\u91cf\u670d\u52a1\u6682\u5fd9\uff0c\u4f7f\u7528\u672c\u5730\u68c0\u7d22"

    goto :goto_10

    :cond_10
    const-string v0, "\u5df2\u6709\u5411\u91cf\u68c0\u7d22\u6b63\u5728\u8fdb\u884c\uff0c\u4f7f\u7528\u672c\u5730\u68c0\u7d22"
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_2

    :goto_10
    move/from16 v4, p1

    move-object/from16 v3, v16

    .line 65
    :goto_11
    :try_start_f
    invoke-static {v1}, Lcom/local/deepseekshell/MemoryRecall;->enabled(Landroid/content/Context;)Z

    move-result v5

    if-eqz v5, :cond_14

    if-eqz v3, :cond_14

    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move/from16 v13, p1

    :goto_12
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_13

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lorg/json/JSONObject;

    move-object/from16 p2, v0

    invoke-static {v14, v8}, Lcom/local/deepseekshell/MemoryRecall;->document(Lorg/json/JSONObject;Lcom/local/deepseekshell/MemoryVectorSettings$Provider;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v8}, Lcom/local/deepseekshell/MemoryRecall;->hash(Ljava/lang/String;Lcom/local/deepseekshell/MemoryVectorSettings$Provider;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/local/deepseekshell/MemoryRecall$Cache;->get(Ljava/lang/String;)[F

    move-result-object v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    if-eqz v0, :cond_11

    add-int/lit8 v13, v13, 0x1

    move/from16 p5, v4

    move-object/from16 v16, v5

    :try_start_10
    invoke-static {v3, v0}, Lcom/local/deepseekshell/MemoryRecall;->cosine([F[F)D

    move-result-wide v4

    const-wide v21, 0x3fc999999999999aL    # 0.2

    cmpl-double v0, v4, v21

    if-ltz v0, :cond_12

    invoke-virtual {v14, v11, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_3

    goto :goto_13

    .line 83
    :catchall_3
    move-exception v0

    goto :goto_16

    .line 65
    :cond_11
    move/from16 p5, v4

    move-object/from16 v16, v5

    :cond_12
    :goto_13
    move-object/from16 v0, p2

    move/from16 v4, p5

    move-object/from16 v5, v16

    goto :goto_12

    :cond_13
    move-object/from16 p2, v0

    move/from16 p5, v4

    goto :goto_14

    :cond_14
    move-object/from16 p2, v0

    move/from16 p5, v4

    move/from16 v13, p1

    :goto_14
    if-lez v13, :cond_15

    const/4 v0, 0x1

    goto :goto_15

    :cond_15
    move/from16 v0, p1

    :goto_15
    move-object/from16 v3, p2

    move/from16 v4, p5

    goto :goto_17

    .line 83
    :catchall_4
    move-exception v0

    move/from16 p5, v4

    :goto_16
    move/from16 v9, p5

    goto/16 :goto_28

    :catchall_5
    move-exception v0

    move/from16 v9, p1

    move/from16 v17, v9

    goto/16 :goto_28

    .line 53
    :cond_16
    move-object/from16 v18, v3

    move-object/from16 v19, v4

    move-object/from16 v20, v5

    .line 67
    move/from16 v0, p1

    move v4, v0

    move v13, v4

    move/from16 v17, v13

    move-object/from16 v3, v20

    const/4 v10, 0x0

    :goto_17
    :try_start_11
    invoke-virtual {v2}, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->active()V

    .line 68
    invoke-virtual {v8}, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->identity()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1}, Lcom/local/deepseekshell/MemoryVectorSettings;->current(Landroid/content/Context;)Lcom/local/deepseekshell/MemoryVectorSettings$Provider;

    move-result-object v14

    invoke-virtual {v14}, Lcom/local/deepseekshell/MemoryVectorSettings$Provider;->identity()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v5, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2e

    .line 70
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    invoke-static {v1, v7}, Lcom/local/deepseekshell/MemoryStore;->candidates(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    move/from16 v14, p1

    :goto_18
    move/from16 p2, v0

    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_9

    const-string v1, "id"

    if-ge v14, v0, :cond_17

    :try_start_12
    invoke-virtual {v7, v14}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v5, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_6

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v1, p0

    move/from16 v0, p2

    goto :goto_18

    .line 83
    :catchall_6
    move-exception v0

    move v9, v4

    goto/16 :goto_28

    .line 71
    :cond_17
    :try_start_13
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_19
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v14
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_9

    if-eqz v14, :cond_1a

    :try_start_14
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lorg/json/JSONObject;

    move-object/from16 p5, v0

    invoke-virtual {v14, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14}, Lcom/local/deepseekshell/MemoryRecall;->stripScores(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v14

    invoke-virtual {v14}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_19

    :cond_18
    invoke-interface/range {p5 .. p5}, Ljava/util/Iterator;->remove()V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_6

    :cond_19
    move-object/from16 v0, p5

    goto :goto_19

    .line 72
    :cond_1a
    :try_start_15
    invoke-static {v12, v6}, Lcom/local/deepseekshell/MemoryRecall;->entityScores(Ljava/util/List;Ljava/lang/String;)V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_9

    .line 73
    if-eqz p2, :cond_1e

    :try_start_16
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move/from16 v13, p1

    :cond_1b
    :goto_1a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/json/JSONObject;

    invoke-static {v5, v8}, Lcom/local/deepseekshell/MemoryRecall;->document(Lorg/json/JSONObject;Lcom/local/deepseekshell/MemoryVectorSettings$Provider;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v8}, Lcom/local/deepseekshell/MemoryRecall;->hash(Ljava/lang/String;Lcom/local/deepseekshell/MemoryVectorSettings$Provider;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v10, v5}, Lcom/local/deepseekshell/MemoryRecall$Cache;->get(Ljava/lang/String;)[F

    move-result-object v5

    if-eqz v5, :cond_1b

    add-int/lit8 v13, v13, 0x1

    goto :goto_1a

    :cond_1c
    if-lez v13, :cond_1d

    invoke-static/range {p0 .. p0}, Lcom/local/deepseekshell/MemoryRecall;->enabled(Landroid/content/Context;)Z

    move-result v0
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_6

    if-eqz v0, :cond_1d

    const/4 v0, 0x1

    goto :goto_1b

    :cond_1d
    move/from16 v0, p1

    goto :goto_1b

    :cond_1e
    move/from16 v0, p2

    .line 74
    :goto_1b
    :try_start_17
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 75
    filled-new-array {v9, v15, v11}, [Ljava/lang/String;

    move-result-object v8
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_9

    move/from16 v9, p1

    :goto_1c
    const/4 v11, 0x3

    if-ge v9, v11, :cond_21

    :try_start_18
    aget-object v11, v8, v9

    invoke-static {v12, v11}, Lcom/local/deepseekshell/MemoryRecall;->ranked(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object v14
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_0

    move/from16 v15, p1

    :goto_1d
    move/from16 p2, v4

    :try_start_19
    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v4

    if-ge v15, v4, :cond_20

    invoke-interface {v14, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/json/JSONObject;

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide/16 v21, 0x0

    move-object/from16 p5, v7

    invoke-static/range {v21 .. v22}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    invoke-interface {v5, v4, v7}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Double;

    invoke-virtual {v7}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v21

    add-int/lit8 v7, v15, 0x3d

    move-object/from16 v16, v8

    int-to-double v7, v7

    const-wide/high16 v23, 0x3ff0000000000000L    # 1.0

    div-double v23, v23, v7

    add-double v21, v21, v23

    invoke-static/range {v21 .. v22}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    invoke-interface {v5, v4, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v6, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/json/JSONArray;

    if-nez v7, :cond_1f

    new-instance v7, Lorg/json/JSONArray;

    invoke-direct {v7}, Lorg/json/JSONArray;-><init>()V

    invoke-interface {v6, v4, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1f
    const-string v4, "_score"

    move-object/from16 v8, v20

    invoke-virtual {v11, v4, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_1

    add-int/lit8 v15, v15, 0x1

    move/from16 v4, p2

    move-object/from16 v7, p5

    move-object/from16 v20, v8

    move-object/from16 v8, v16

    goto :goto_1d

    :cond_20
    move-object/from16 p5, v7

    move-object/from16 v16, v8

    move-object/from16 v8, v20

    add-int/lit8 v9, v9, 0x1

    move/from16 v4, p2

    move-object/from16 v8, v16

    goto :goto_1c

    .line 76
    :cond_21
    move/from16 p2, v4

    move-object/from16 p5, v7

    move-object/from16 v8, v20

    :try_start_1a
    new-instance v4, Lcom/local/deepseekshell/MemoryRecall$$ExternalSyntheticLambda1;

    invoke-direct {v4, v5}, Lcom/local/deepseekshell/MemoryRecall$$ExternalSyntheticLambda1;-><init>(Ljava/util/Map;)V

    invoke-interface {v12, v4}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 77
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 78
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    move/from16 v11, p1

    :goto_1e
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_2a

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lorg/json/JSONObject;

    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-interface {v5, v15}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v16

    if-nez v16, :cond_22

    move-object/from16 v20, v1

    move-object/from16 v21, v8

    move-object/from16 v22, v10

    move-object/from16 v10, v18

    move-object/from16 v23, v19

    move-object/from16 v19, v9

    move/from16 v18, v11

    goto/16 :goto_21

    :cond_22
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v20, v1

    const-string v1, "subject"

    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v14, v19

    invoke-virtual {v12, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->isEmpty()Z

    move-result v19
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_7

    move-object/from16 v21, v8

    const-string v8, " \u00b7 "

    if-eqz v19, :cond_23

    move-object/from16 v19, v9

    move-object/from16 v22, v10

    move-object/from16 v9, v21

    goto :goto_1f

    :cond_23
    move-object/from16 v19, v9

    :try_start_1b
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_7

    move-object/from16 v22, v10

    :try_start_1c
    invoke-virtual {v12, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    :goto_1f
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "- ["

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    move-object/from16 v10, v18

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v18

    if-eqz v18, :cond_24

    move/from16 v18, v11

    move-object/from16 v23, v14

    move-object/from16 v1, v21

    goto :goto_20

    :cond_24
    move/from16 v18, v11

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v23, v14

    const-string v14, "["

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_20
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v9, "text"

    invoke-virtual {v12, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v9, "\n"

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v11

    add-int/2addr v9, v11

    const/16 v11, 0xbb8

    if-le v9, v11, :cond_25

    goto :goto_21

    .line 79
    :cond_25
    invoke-static {v12}, Lcom/local/deepseekshell/MemoryRecall;->stripScores(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v9

    const-string v11, "score"

    invoke-interface {v5, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    invoke-virtual {v9, v11, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v9

    const-string v11, "matched_by"

    invoke-interface {v6, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    invoke-virtual {v9, v11, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v9

    invoke-virtual {v9}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v11

    sget-object v14, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v11, v14}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v11

    array-length v11, v11

    add-int v11, v18, v11

    const/16 v14, 0x3000

    if-le v11, v14, :cond_26

    .line 78
    :goto_21
    move/from16 v11, v18

    move-object/from16 v9, v19

    move-object/from16 v1, v20

    move-object/from16 v8, v21

    move-object/from16 v19, v23

    move-object/from16 v18, v10

    move-object/from16 v10, v22

    goto/16 :goto_1e

    .line 79
    :cond_26
    invoke-virtual {v4, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 80
    const-string v1, "relations"

    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_28

    move/from16 v9, p1

    :goto_22
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v12

    const/4 v14, 0x4

    invoke-static {v14, v12}, Ljava/lang/Math;->min(II)I

    move-result v12

    if-ge v9, v12, :cond_28

    invoke-virtual {v1, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v18, v1

    const-string v1, "  \u76f8\u5173\u5173\u7cfb\uff1a"

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v14, "from"

    invoke-virtual {v12, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v14, "predicate"

    invoke-virtual {v12, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v14, "to"

    invoke-virtual {v12, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v12, "\uff08\u4f9d\u636e\u8bb0\u5fc6 "

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v12, "\uff09\n"

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->length()I

    move-result v12

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v14

    add-int/2addr v12, v14

    const/16 v14, 0xbb8

    if-gt v12, v14, :cond_27

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_27
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v1, v18

    goto :goto_22

    .line 81
    :cond_28
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/16 v8, 0xc

    move/from16 v9, p3

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    const/4 v12, 0x1

    invoke-static {v12, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    if-lt v1, v8, :cond_29

    goto :goto_23

    :cond_29
    move-object/from16 v18, v10

    move-object/from16 v9, v19

    move-object/from16 v1, v20

    move-object/from16 v8, v21

    move-object/from16 v10, v22

    move-object/from16 v19, v23

    goto/16 :goto_1e

    .line 78
    :cond_2a
    move-object/from16 v22, v10

    .line 82
    :goto_23
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "ok"

    const/4 v12, 0x1

    invoke-virtual {v1, v5, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    const-string v5, "items"

    invoke-virtual {v1, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v4, "context"

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v4, "revision"

    invoke-static/range {p0 .. p0}, Lcom/local/deepseekshell/MemoryStore;->revision(Landroid/content/Context;)J

    move-result-wide v5

    invoke-virtual {v1, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v1

    const-string v4, "retrieval"

    if-eqz v0, :cond_2b

    const-string v5, "local-rrf-vector"

    goto :goto_24

    :cond_2b
    const-string v5, "local-rrf"

    :goto_24
    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v4, "vector_available"

    invoke-virtual {v1, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "indexed_visible"

    invoke-virtual {v0, v1, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "visible_count"

    invoke-virtual/range {p5 .. p5}, Lorg/json/JSONArray;->length()I

    move-result v4

    invoke-virtual {v0, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "warning"

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "context_budget_chars"

    const/16 v11, 0xbb8

    invoke-virtual {v0, v1, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_8

    .line 83
    if-eqz p2, :cond_2c

    if-eqz v22, :cond_2c

    invoke-virtual/range {v22 .. v22}, Lcom/local/deepseekshell/MemoryRecall$Cache;->save()V

    :cond_2c
    if-eqz v17, :cond_2d

    sget-object v1, Lcom/local/deepseekshell/MemoryRecall;->REMOTE:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v1}, Ljava/util/concurrent/Semaphore;->release()V

    :cond_2d
    sget-object v1, Lcom/local/deepseekshell/MemoryRecall;->JOBS:Ljava/util/Set;

    invoke-interface {v1, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 82
    return-object v0

    .line 83
    :catchall_7
    move-exception v0

    goto :goto_25

    .line 68
    :cond_2e
    move/from16 p2, v4

    move-object/from16 v22, v10

    :try_start_1d
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u5411\u91cf\u6765\u6e90\u5df2\u6539\u53d8\uff0c\u8bf7\u91cd\u65b0\u68c0\u7d22"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_8

    .line 83
    :catchall_8
    move-exception v0

    move/from16 v9, p2

    move-object/from16 v10, v22

    goto :goto_28

    :catchall_9
    move-exception v0

    move/from16 p2, v4

    :goto_25
    move-object/from16 v22, v10

    :goto_26
    move/from16 v9, p2

    goto :goto_28

    :catchall_a
    move-exception v0

    move/from16 v9, p1

    goto :goto_27

    :catchall_b
    move-exception v0

    move/from16 p1, v9

    :goto_27
    move/from16 v17, v9

    const/4 v10, 0x0

    :goto_28
    if-eqz v9, :cond_2f

    if-eqz v10, :cond_2f

    invoke-virtual {v10}, Lcom/local/deepseekshell/MemoryRecall$Cache;->save()V

    :cond_2f
    if-eqz v17, :cond_30

    sget-object v1, Lcom/local/deepseekshell/MemoryRecall;->REMOTE:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v1}, Ljava/util/concurrent/Semaphore;->release()V

    :cond_30
    sget-object v1, Lcom/local/deepseekshell/MemoryRecall;->JOBS:Ljava/util/Set;

    invoke-interface {v1, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    throw v0
.end method

.method static setEnabled(Landroid/content/Context;Z)V
    .locals 2

    .line 23
    const-string v0, "shell_memory_semantic_v1"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "enabled"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    sget-object p0, Lcom/local/deepseekshell/MemoryRecall;->JOBS:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;

    invoke-virtual {p1}, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;->cancel()V

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u8bb0\u5fc6\u8bbe\u7f6e\u672a\u4fdd\u5b58"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static stripScores(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 85
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "entity_score"

    const-string v1, "vector_score"

    const-string v2, "lexical_score"

    filled-new-array {v2, p0, v1}, [Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_0

    aget-object v2, p0, v1

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public search(Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONArray;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 21
    iget-object v0, p0, Lcom/local/deepseekshell/MemoryRecall;->context:Landroid/content/Context;

    new-instance v4, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;

    invoke-direct {v4}, Lcom/local/deepseekshell/MemoryEmbeddingClient$Job;-><init>()V

    new-instance v5, Lcom/local/deepseekshell/MemoryRecall$$ExternalSyntheticLambda3;

    invoke-direct {v5}, Lcom/local/deepseekshell/MemoryRecall$$ExternalSyntheticLambda3;-><init>()V

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    invoke-static/range {v0 .. v5}, Lcom/local/deepseekshell/MemoryRecall;->recall(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ILcom/local/deepseekshell/MemoryEmbeddingClient$Job;Lcom/local/deepseekshell/MemoryEmbeddingClient$Factory;)Lorg/json/JSONObject;

    move-result-object p1

    const-string p2, "items"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method
