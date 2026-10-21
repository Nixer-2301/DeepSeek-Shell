.class final Lcom/local/deepseekshell/MemorySpaceModel;
.super Ljava/lang/Object;
.source "MemorySpaceModel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/local/deepseekshell/MemorySpaceModel$Node;,
        Lcom/local/deepseekshell/MemorySpaceModel$Edge;
    }
.end annotation


# static fields
.field static final COLORS:[I


# instance fields
.field final clusters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final edges:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/local/deepseekshell/MemorySpaceModel$Edge;",
            ">;"
        }
    .end annotation
.end field

.field indexed:I

.field final nodes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/local/deepseekshell/MemorySpaceModel$Node;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 8
    const v0, -0x2d5b9a

    const v1, -0x207e62

    const v2, -0xa47201

    const v3, -0x5f7306

    const v4, -0xb7475f

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/local/deepseekshell/MemorySpaceModel;->COLORS:[I

    return-void
.end method

.method constructor <init>()V
    .locals 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/local/deepseekshell/MemorySpaceModel;->nodes:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/local/deepseekshell/MemorySpaceModel;->edges:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/local/deepseekshell/MemorySpaceModel;->clusters:Ljava/util/List;

    return-void
.end method

.method static build(Lorg/json/JSONArray;Ljava/util/Map;)Lcom/local/deepseekshell/MemorySpaceModel;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[F>;)",
            "Lcom/local/deepseekshell/MemorySpaceModel;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 17
    new-instance v0, Lcom/local/deepseekshell/MemorySpaceModel;

    invoke-direct {v0}, Lcom/local/deepseekshell/MemorySpaceModel;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 18
    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v6

    const/4 v7, 0x1

    if-ge v4, v6, :cond_4

    new-instance v6, Lcom/local/deepseekshell/MemorySpaceModel$Node;

    invoke-virtual {p0, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    invoke-direct {v6, v8}, Lcom/local/deepseekshell/MemorySpaceModel$Node;-><init>(Lorg/json/JSONObject;)V

    iget-object v8, v0, Lcom/local/deepseekshell/MemorySpaceModel;->nodes:Ljava/util/List;

    invoke-interface {v8, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v8, v6, Lcom/local/deepseekshell/MemorySpaceModel$Node;->id:Ljava/lang/String;

    invoke-interface {p1, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [F

    if-eqz v8, :cond_3

    array-length v9, v8

    if-lez v9, :cond_3

    if-nez v5, :cond_0

    array-length v5, v8

    :cond_0
    array-length v9, v8

    if-ne v9, v5, :cond_1

    move v9, v7

    goto :goto_1

    :cond_1
    move v9, v3

    :goto_1
    array-length v10, v8

    move v11, v3

    :goto_2
    if-ge v11, v10, :cond_2

    aget v12, v8, v11

    invoke-static {v12}, Ljava/lang/Float;->isFinite(F)Z

    move-result v12

    and-int/2addr v9, v12

    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    :cond_2
    if-eqz v9, :cond_3

    iput-boolean v7, v6, Lcom/local/deepseekshell/MemorySpaceModel$Node;->indexed:Z

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v8}, [F->clone()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [F

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 19
    :cond_4
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p0

    iput p0, v0, Lcom/local/deepseekshell/MemorySpaceModel;->indexed:I

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p0

    const/4 p1, 0x2

    if-lt p0, p1, :cond_5

    invoke-static {v1}, Lcom/local/deepseekshell/MemorySpaceModel;->project(Ljava/util/List;)[[F

    move-result-object p0

    move v4, v3

    :goto_3
    array-length v5, p0

    if-ge v4, v5, :cond_5

    iget-object v5, v0, Lcom/local/deepseekshell/MemorySpaceModel;->nodes:Ljava/util/List;

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/local/deepseekshell/MemorySpaceModel$Node;

    aget-object v6, p0, v4

    aget v6, v6, v3

    iput v6, v5, Lcom/local/deepseekshell/MemorySpaceModel$Node;->x:F

    aget-object v6, p0, v4

    aget v6, v6, v7

    iput v6, v5, Lcom/local/deepseekshell/MemorySpaceModel$Node;->y:F

    aget-object v6, p0, v4

    aget v6, v6, p1

    iput v6, v5, Lcom/local/deepseekshell/MemorySpaceModel$Node;->z:F

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 21
    :cond_5
    iget-object p0, v0, Lcom/local/deepseekshell/MemorySpaceModel;->nodes:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6
    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/local/deepseekshell/MemorySpaceModel$Node;

    iget-boolean v4, v2, Lcom/local/deepseekshell/MemorySpaceModel$Node;->indexed:Z

    if-eqz v4, :cond_7

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v4, p1, :cond_6

    :cond_7
    add-int/lit8 v4, v3, 0x1

    int-to-double v5, v3

    const-wide v7, 0x4003331febf94ff2L    # 2.3999632297

    mul-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    double-to-float v3, v7

    const v7, 0x3f8f5c29    # 1.12f

    mul-float/2addr v3, v7

    iput v3, v2, Lcom/local/deepseekshell/MemorySpaceModel$Node;->x:F

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v3, v5

    const v5, 0x3f59999a    # 0.85f

    mul-float/2addr v3, v5

    iput v3, v2, Lcom/local/deepseekshell/MemorySpaceModel$Node;->y:F

    const/4 v3, 0x0

    iput v3, v2, Lcom/local/deepseekshell/MemorySpaceModel$Node;->z:F

    move v3, v4

    goto :goto_4

    .line 22
    :cond_8
    invoke-direct {v0}, Lcom/local/deepseekshell/MemorySpaceModel;->cluster()V

    invoke-direct {v0}, Lcom/local/deepseekshell/MemorySpaceModel;->connect()V

    return-object v0
.end method

.method private cluster()V
    .locals 17

    .line 45
    move-object/from16 v0, p0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, v0, Lcom/local/deepseekshell/MemorySpaceModel;->nodes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/local/deepseekshell/MemorySpaceModel$Node;

    iget-boolean v4, v3, Lcom/local/deepseekshell/MemorySpaceModel$Node;->indexed:Z

    if-eqz v4, :cond_0

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    return-void

    .line 46
    :cond_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    int-to-double v2, v2

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-int v2, v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/4 v4, 0x5

    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v4, 0x2

    new-array v5, v4, [I

    const/4 v6, 0x3

    aput v6, v5, v3

    const/4 v7, 0x0

    aput v2, v5, v7

    sget-object v8, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v8, v5}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [[F

    .line 47
    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/local/deepseekshell/MemorySpaceModel$Node;

    iget v8, v8, Lcom/local/deepseekshell/MemorySpaceModel$Node;->x:F

    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/local/deepseekshell/MemorySpaceModel$Node;

    iget v9, v9, Lcom/local/deepseekshell/MemorySpaceModel$Node;->y:F

    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/local/deepseekshell/MemorySpaceModel$Node;

    iget v10, v10, Lcom/local/deepseekshell/MemorySpaceModel$Node;->z:F

    new-array v11, v6, [F

    aput v8, v11, v7

    aput v9, v11, v3

    aput v10, v11, v4

    aput-object v11, v5, v7

    .line 48
    move v8, v3

    :goto_1
    if-ge v8, v2, :cond_6

    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/local/deepseekshell/MemorySpaceModel$Node;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    const/high16 v11, -0x40800000    # -1.0f

    :cond_3
    :goto_2
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_5

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/local/deepseekshell/MemorySpaceModel$Node;

    const v13, 0x7f7fffff    # Float.MAX_VALUE

    move v14, v7

    :goto_3
    if-ge v14, v8, :cond_4

    aget-object v15, v5, v14

    invoke-static {v12, v15}, Lcom/local/deepseekshell/MemorySpaceModel;->dist(Lcom/local/deepseekshell/MemorySpaceModel$Node;[F)F

    move-result v15

    invoke-static {v13, v15}, Ljava/lang/Math;->min(FF)F

    move-result v13

    add-int/lit8 v14, v14, 0x1

    goto :goto_3

    :cond_4
    cmpl-float v14, v13, v11

    if-lez v14, :cond_3

    move-object v9, v12

    move v11, v13

    goto :goto_2

    :cond_5
    iget v10, v9, Lcom/local/deepseekshell/MemorySpaceModel$Node;->x:F

    iget v11, v9, Lcom/local/deepseekshell/MemorySpaceModel$Node;->y:F

    iget v9, v9, Lcom/local/deepseekshell/MemorySpaceModel$Node;->z:F

    new-array v12, v6, [F

    aput v10, v12, v7

    aput v11, v12, v3

    aput v9, v12, v4

    aput-object v12, v5, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 49
    :cond_6
    move v8, v7

    :goto_4
    const/16 v9, 0xa

    if-ge v8, v9, :cond_c

    new-array v9, v4, [I

    aput v6, v9, v3

    aput v2, v9, v7

    sget-object v10, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v10, v9}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [[F

    new-array v10, v2, [I

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_5
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_9

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/local/deepseekshell/MemorySpaceModel$Node;

    move v13, v3

    move v14, v7

    :goto_6
    if-ge v13, v2, :cond_8

    aget-object v15, v5, v13

    invoke-static {v12, v15}, Lcom/local/deepseekshell/MemorySpaceModel;->dist(Lcom/local/deepseekshell/MemorySpaceModel$Node;[F)F

    move-result v15

    move/from16 v16, v3

    aget-object v3, v5, v14

    invoke-static {v12, v3}, Lcom/local/deepseekshell/MemorySpaceModel;->dist(Lcom/local/deepseekshell/MemorySpaceModel$Node;[F)F

    move-result v3

    cmpg-float v3, v15, v3

    if-gez v3, :cond_7

    move v14, v13

    :cond_7
    add-int/lit8 v13, v13, 0x1

    move/from16 v3, v16

    goto :goto_6

    :cond_8
    move/from16 v16, v3

    iput v14, v12, Lcom/local/deepseekshell/MemorySpaceModel$Node;->cluster:I

    aget v3, v10, v14

    add-int/lit8 v3, v3, 0x1

    aput v3, v10, v14

    aget-object v3, v9, v14

    aget v13, v3, v7

    iget v15, v12, Lcom/local/deepseekshell/MemorySpaceModel$Node;->x:F

    add-float/2addr v13, v15

    aput v13, v3, v7

    aget-object v3, v9, v14

    aget v13, v3, v16

    iget v15, v12, Lcom/local/deepseekshell/MemorySpaceModel$Node;->y:F

    add-float/2addr v13, v15

    aput v13, v3, v16

    aget-object v3, v9, v14

    aget v13, v3, v4

    iget v12, v12, Lcom/local/deepseekshell/MemorySpaceModel$Node;->z:F

    add-float/2addr v13, v12

    aput v13, v3, v4

    move/from16 v3, v16

    goto :goto_5

    :cond_9
    move/from16 v16, v3

    move v3, v7

    :goto_7
    if-ge v3, v2, :cond_b

    aget v11, v10, v3

    if-lez v11, :cond_a

    move v11, v7

    :goto_8
    if-ge v11, v6, :cond_a

    aget-object v12, v5, v3

    aget-object v13, v9, v3

    aget v13, v13, v11

    aget v14, v10, v3

    int-to-float v14, v14

    div-float/2addr v13, v14

    aput v13, v12, v11

    add-int/lit8 v11, v11, 0x1

    goto :goto_8

    :cond_a
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :cond_b
    add-int/lit8 v8, v8, 0x1

    move/from16 v3, v16

    goto/16 :goto_4

    .line 50
    :cond_c
    move/from16 v16, v3

    move v3, v7

    :goto_9
    if-ge v3, v2, :cond_11

    new-instance v4, Ljava/util/TreeMap;

    invoke-direct {v4}, Ljava/util/TreeMap;-><init>()V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_d
    :goto_a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_e

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/local/deepseekshell/MemorySpaceModel$Node;

    iget v8, v6, Lcom/local/deepseekshell/MemorySpaceModel$Node;->cluster:I

    if-ne v8, v3, :cond_d

    iget-object v8, v6, Lcom/local/deepseekshell/MemorySpaceModel$Node;->topic:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_d

    iget-object v8, v6, Lcom/local/deepseekshell/MemorySpaceModel$Node;->topic:Ljava/lang/String;

    iget-object v6, v6, Lcom/local/deepseekshell/MemorySpaceModel$Node;->topic:Ljava/lang/String;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v4, v6, v9}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    add-int/lit8 v6, v6, 0x1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v4, v8, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a

    :cond_e
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u4e3b\u9898 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v6, v7

    :cond_f
    :goto_b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_10

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    if-le v9, v6, :cond_f

    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    goto :goto_b

    :cond_10
    iget-object v4, v0, Lcom/local/deepseekshell/MemorySpaceModel;->clusters:Ljava/util/List;

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_9

    .line 51
    :cond_11
    return-void
.end method

.method private connect()V
    .locals 13

    .line 56
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    iget-object v3, p0, Lcom/local/deepseekshell/MemorySpaceModel;->nodes:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_7

    iget-object v3, p0, Lcom/local/deepseekshell/MemorySpaceModel;->nodes:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/local/deepseekshell/MemorySpaceModel$Node;

    iget-object v3, v3, Lcom/local/deepseekshell/MemorySpaceModel$Node;->memory:Lorg/json/JSONObject;

    const-string v4, "relations"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-nez v3, :cond_0

    goto/16 :goto_4

    :cond_0
    iget-object v4, p0, Lcom/local/deepseekshell/MemorySpaceModel;->nodes:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/local/deepseekshell/MemorySpaceModel$Node;

    iget-object v4, v4, Lcom/local/deepseekshell/MemorySpaceModel$Node;->memory:Lorg/json/JSONObject;

    invoke-static {v4}, Lcom/local/deepseekshell/MemorySpaceModel;->names(Lorg/json/JSONObject;)Ljava/util/Set;

    move-result-object v4

    .line 57
    move v5, v1

    :goto_1
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_6

    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_1

    goto/16 :goto_3

    :cond_1
    const-string v7, "from"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/local/deepseekshell/MemorySpaceModel;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "to"

    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/local/deepseekshell/MemorySpaceModel;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "predicate"

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-interface {v4, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_2

    goto/16 :goto_3

    .line 58
    :cond_2
    move v9, v1

    :goto_2
    iget-object v10, p0, Lcom/local/deepseekshell/MemorySpaceModel;->nodes:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    if-ge v9, v10, :cond_5

    if-eq v2, v9, :cond_4

    iget-object v10, p0, Lcom/local/deepseekshell/MemorySpaceModel;->nodes:Ljava/util/List;

    invoke-interface {v10, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/local/deepseekshell/MemorySpaceModel$Node;

    iget-object v10, v10, Lcom/local/deepseekshell/MemorySpaceModel$Node;->memory:Lorg/json/JSONObject;

    const-string v11, "conversation"

    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iget-object v12, p0, Lcom/local/deepseekshell/MemorySpaceModel;->nodes:Ljava/util/List;

    invoke-interface {v12, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/local/deepseekshell/MemorySpaceModel$Node;

    iget-object v12, v12, Lcom/local/deepseekshell/MemorySpaceModel$Node;->memory:Lorg/json/JSONObject;

    invoke-virtual {v12, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_4

    iget-object v10, p0, Lcom/local/deepseekshell/MemorySpaceModel;->nodes:Ljava/util/List;

    invoke-interface {v10, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/local/deepseekshell/MemorySpaceModel$Node;

    iget-object v10, v10, Lcom/local/deepseekshell/MemorySpaceModel$Node;->memory:Lorg/json/JSONObject;

    invoke-static {v10}, Lcom/local/deepseekshell/MemorySpaceModel;->names(Lorg/json/JSONObject;)Ljava/util/Set;

    move-result-object v10

    invoke-interface {v10, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_3

    invoke-interface {v10, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_4

    :cond_3
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2, v9}, Ljava/lang/Math;->min(II)I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ":"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-static {v2, v9}, Ljava/lang/Math;->max(II)I

    move-result v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v0, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_4

    iget-object v10, p0, Lcom/local/deepseekshell/MemorySpaceModel;->edges:Ljava/util/List;

    new-instance v11, Lcom/local/deepseekshell/MemorySpaceModel$Edge;

    iget-object v12, p0, Lcom/local/deepseekshell/MemorySpaceModel;->nodes:Ljava/util/List;

    invoke-interface {v12, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/local/deepseekshell/MemorySpaceModel$Node;

    iget-object v12, v12, Lcom/local/deepseekshell/MemorySpaceModel$Node;->id:Ljava/lang/String;

    invoke-direct {v11, v2, v9, v6, v12}, Lcom/local/deepseekshell/MemorySpaceModel$Edge;-><init>(IILjava/lang/String;Ljava/lang/String;)V

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_2

    .line 57
    :cond_5
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1

    .line 56
    :cond_6
    :goto_4
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 61
    :cond_7
    return-void
.end method

.method private static dist(Lcom/local/deepseekshell/MemorySpaceModel$Node;[F)F
    .locals 4

    .line 52
    iget v0, p0, Lcom/local/deepseekshell/MemorySpaceModel$Node;->x:F

    const/4 v1, 0x0

    aget v2, p1, v1

    sub-float/2addr v0, v2

    iget v2, p0, Lcom/local/deepseekshell/MemorySpaceModel$Node;->x:F

    aget v1, p1, v1

    sub-float/2addr v2, v1

    mul-float/2addr v0, v2

    iget v1, p0, Lcom/local/deepseekshell/MemorySpaceModel$Node;->y:F

    const/4 v2, 0x1

    aget v3, p1, v2

    sub-float/2addr v1, v3

    iget v3, p0, Lcom/local/deepseekshell/MemorySpaceModel$Node;->y:F

    aget v2, p1, v2

    sub-float/2addr v3, v2

    mul-float/2addr v1, v3

    add-float/2addr v0, v1

    iget v1, p0, Lcom/local/deepseekshell/MemorySpaceModel$Node;->z:F

    const/4 v2, 0x2

    aget v3, p1, v2

    sub-float/2addr v1, v3

    iget p0, p0, Lcom/local/deepseekshell/MemorySpaceModel$Node;->z:F

    aget p1, p1, v2

    sub-float/2addr p0, p1

    mul-float/2addr v1, p0

    add-float/2addr v0, v1

    return v0
.end method

.method private static names(Lorg/json/JSONObject;)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 53
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const-string v1, "entities"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_2

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_2

    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_0

    goto :goto_2

    :cond_0
    const-string v4, "name"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/local/deepseekshell/MemorySpaceModel;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v4, "aliases"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-eqz v3, :cond_1

    move v4, v1

    :goto_1
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_1

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/local/deepseekshell/MemorySpaceModel;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const-string p0, ""

    invoke-interface {v0, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private static norm(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 54
    sget-object v0, Ljava/text/Normalizer$Form;->NFKC:Ljava/text/Normalizer$Form;

    invoke-static {p0, v0}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "[\\p{P}\\p{S}\\s]+"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static normalize([D)D
    .locals 7

    .line 43
    array-length v0, p0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v0, :cond_0

    aget-wide v5, p0, v4

    mul-double/2addr v5, v5

    add-double/2addr v1, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    const-wide v4, 0x3d719799812dea11L    # 1.0E-12

    cmpl-double v2, v0, v4

    if-lez v2, :cond_1

    :goto_1
    array-length v2, p0

    if-ge v3, v2, :cond_1

    aget-wide v4, p0, v3

    div-double/2addr v4, v0

    aput-wide v4, p0, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    return-wide v0
.end method

.method private static orthogonal([D[[DI)V
    .locals 10

    .line 42
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p2, :cond_2

    const-wide/16 v2, 0x0

    move v4, v0

    :goto_1
    array-length v5, p0

    if-ge v4, v5, :cond_0

    aget-wide v5, p0, v4

    aget-object v7, p1, v1

    aget-wide v8, v7, v4

    mul-double/2addr v5, v8

    add-double/2addr v2, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_0
    move v4, v0

    :goto_2
    array-length v5, p0

    if-ge v4, v5, :cond_1

    aget-wide v5, p0, v4

    aget-object v7, p1, v1

    aget-wide v8, v7, v4

    mul-double/2addr v8, v2

    sub-double/2addr v5, v8

    aput-wide v5, p0, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method static project(Ljava/util/List;)[[F
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[F>;)[[F"
        }
    .end annotation

    .line 25
    move-object/from16 v0, p0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [F

    array-length v3, v3

    const/4 v4, 0x2

    new-array v5, v4, [I

    const/4 v6, 0x1

    aput v3, v5, v6

    aput v1, v5, v2

    sget-object v7, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v7, v5}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [[F

    new-array v7, v3, [D

    .line 26
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [F

    move v10, v2

    :goto_0
    if-ge v10, v3, :cond_0

    aget-wide v11, v7, v10

    aget v13, v9, v10

    int-to-float v14, v1

    div-float/2addr v13, v14

    float-to-double v13, v13

    add-double/2addr v11, v13

    aput-wide v11, v7, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 27
    :cond_1
    move v8, v2

    :goto_1
    if-ge v8, v1, :cond_3

    move v9, v2

    :goto_2
    if-ge v9, v3, :cond_2

    aget-object v10, v5, v8

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [F

    aget v11, v11, v9

    float-to-double v11, v11

    aget-wide v13, v7, v9

    sub-double/2addr v11, v13

    double-to-float v11, v11

    aput v11, v10, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 28
    :cond_3
    new-array v0, v4, [I

    aput v3, v0, v6

    const/4 v7, 0x3

    aput v7, v0, v2

    sget-object v8, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v8, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[D

    new-array v4, v4, [I

    aput v7, v4, v6

    aput v1, v4, v2

    sget-object v6, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v6, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[F

    .line 29
    move v6, v2

    const-wide/16 v10, 0x0

    :goto_3
    if-ge v6, v7, :cond_d

    .line 30
    aget-object v12, v0, v6

    move v13, v2

    :goto_4
    if-ge v13, v3, :cond_4

    add-int/lit8 v14, v13, 0x1

    add-int/lit8 v15, v6, 0x1

    mul-int/2addr v15, v14

    int-to-double v8, v15

    const-wide v16, 0x3ff9e353f7ced917L    # 1.618

    mul-double v8, v8, v16

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    add-int/lit8 v15, v13, 0x3

    add-int/lit8 v16, v6, 0x2

    mul-int v15, v15, v16

    move-wide/from16 v16, v8

    int-to-double v7, v15

    const-wide v18, 0x3fe75c28f5c28f5cL    # 0.73

    mul-double v7, v7, v18

    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    add-double v8, v16, v7

    aput-wide v8, v12, v13

    move v13, v14

    const/4 v7, 0x3

    goto :goto_4

    .line 31
    :cond_4
    invoke-static {v12, v0, v6}, Lcom/local/deepseekshell/MemorySpaceModel;->orthogonal([D[[DI)V

    invoke-static {v12}, Lcom/local/deepseekshell/MemorySpaceModel;->normalize([D)D

    .line 32
    move v7, v2

    :goto_5
    const/16 v8, 0x12

    if-ge v7, v8, :cond_a

    .line 33
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v8

    if-nez v8, :cond_9

    .line 34
    new-array v8, v3, [D

    array-length v9, v5

    move v13, v2

    :goto_6
    if-ge v13, v9, :cond_7

    aget-object v14, v5, v13

    move v15, v2

    const-wide/16 v16, 0x0

    :goto_7
    if-ge v15, v3, :cond_5

    aget v2, v14, v15

    move-wide/from16 v19, v10

    move v11, v9

    float-to-double v9, v2

    aget-wide v21, v12, v15

    mul-double v9, v9, v21

    add-double v16, v16, v9

    add-int/lit8 v15, v15, 0x1

    move v9, v11

    move-wide/from16 v10, v19

    const/4 v2, 0x0

    goto :goto_7

    :cond_5
    move-wide/from16 v19, v10

    move v11, v9

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v3, :cond_6

    aget-wide v9, v8, v2

    aget v15, v14, v2

    move-wide/from16 v21, v9

    float-to-double v9, v15

    mul-double v9, v9, v16

    add-double v9, v21, v9

    aput-wide v9, v8, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_6
    add-int/lit8 v13, v13, 0x1

    move v9, v11

    move-wide/from16 v10, v19

    const/4 v2, 0x0

    goto :goto_6

    .line 35
    :cond_7
    move-wide/from16 v19, v10

    invoke-static {v8, v0, v6}, Lcom/local/deepseekshell/MemorySpaceModel;->orthogonal([D[[DI)V

    invoke-static {v8}, Lcom/local/deepseekshell/MemorySpaceModel;->normalize([D)D

    move-result-wide v9

    const-wide v13, 0x3d719799812dea11L    # 1.0E-12

    cmpg-double v2, v9, v13

    if-gez v2, :cond_8

    goto :goto_9

    :cond_8
    aput-object v8, v0, v6

    .line 32
    add-int/lit8 v7, v7, 0x1

    move-object v12, v8

    move-wide/from16 v10, v19

    const/4 v2, 0x0

    goto :goto_5

    .line 33
    :cond_9
    new-instance v0, Ljava/util/concurrent/CancellationException;

    invoke-direct {v0}, Ljava/util/concurrent/CancellationException;-><init>()V

    throw v0

    .line 32
    :cond_a
    move-wide/from16 v19, v10

    .line 37
    :goto_9
    move-wide/from16 v10, v19

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v1, :cond_c

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    :goto_b
    if-ge v7, v3, :cond_b

    aget-object v13, v5, v2

    aget v13, v13, v7

    float-to-double v13, v13

    aget-wide v16, v12, v7

    mul-double v13, v13, v16

    add-double/2addr v8, v13

    add-int/lit8 v7, v7, 0x1

    goto :goto_b

    :cond_b
    aget-object v7, v4, v2

    double-to-float v13, v8

    aput v13, v7, v6

    invoke-static {v8, v9}, Ljava/lang/Math;->abs(D)D

    move-result-wide v7

    invoke-static {v10, v11, v7, v8}, Ljava/lang/Math;->max(DD)D

    move-result-wide v10

    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 29
    :cond_c
    add-int/lit8 v6, v6, 0x1

    const/4 v2, 0x0

    const/4 v7, 0x3

    goto/16 :goto_3

    .line 39
    :cond_d
    move-wide/from16 v19, v10

    const-wide v0, 0x3ddb7cdfd9d7bdbbL    # 1.0E-10

    cmpl-double v0, v19, v0

    if-lez v0, :cond_f

    array-length v0, v4

    const/4 v1, 0x0

    :goto_c
    if-ge v1, v0, :cond_f

    aget-object v2, v4, v1

    const/4 v3, 0x0

    :goto_d
    const/4 v5, 0x3

    if-ge v3, v5, :cond_e

    aget v6, v2, v3

    float-to-double v6, v6

    div-double v6, v6, v19

    double-to-float v6, v6

    aput v6, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_d

    :cond_e
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 40
    :cond_f
    return-object v4
.end method

.method static scoped(Lorg/json/JSONArray;Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 15
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const-string v4, "scope"

    const-string v5, "conversation"

    if-eqz v3, :cond_0

    const-string v3, "global"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_1

    :cond_0
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    :goto_1
    new-instance v3, Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method


# virtual methods
.method degree(I)I
    .locals 4

    .line 62
    iget-object v0, p0, Lcom/local/deepseekshell/MemorySpaceModel;->edges:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/local/deepseekshell/MemorySpaceModel$Edge;

    iget v3, v2, Lcom/local/deepseekshell/MemorySpaceModel$Edge;->from:I

    if-eq v3, p1, :cond_1

    iget v2, v2, Lcom/local/deepseekshell/MemorySpaceModel$Edge;->to:I

    if-ne v2, p1, :cond_0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method
