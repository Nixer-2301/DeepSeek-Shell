.class public final Lim0;
.super Lep0;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lim0;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final c:[B

.field public final j:Ljava/lang/Double;

.field public final k:Ljava/lang/String;

.field public final l:Ljava/util/List;

.field public final m:Ljava/lang/Integer;

.field public final n:Ljy0;

.field public final o:La11;

.field public final p:Lfa;

.field public final q:Ljava/lang/Long;

.field public final r:Landroid/os/ResultReceiver;

.field public final s:Ljava/util/List;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Llk1;

    .line 2
    .line 3
    const/16 v1, 0x1b

    .line 4
    .line 5
    invoke-direct {v0, v1}, Llk1;-><init>(I)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Lim0;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 9
    .line 10
    return-void
.end method

.method public constructor <init>([BLjava/lang/Double;Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/Integer;Ljy0;Ljava/lang/String;Lfa;Ljava/lang/Long;Ljava/lang/String;Landroid/os/ResultReceiver;Ljava/util/ArrayList;)V
    .locals 29

    move-object/from16 v0, p0

    move-object/from16 v1, p10

    .line 1
    const-string v2, "hints"

    const-string v3, "longRequestId"

    const-string v4, "extensions"

    const-string v5, "authenticationExtensions"

    const-string v6, "userVerification"

    const-string v7, "id"

    const-string v8, "tokenBinding"

    const-string v9, "requestId"

    const-string v10, "allowCredentials"

    const-string v11, "allowList"

    const-string v12, "timeoutSeconds"

    const-string v13, "timeout"

    .line 2
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    move-object/from16 v14, p11

    .line 3
    iput-object v14, v0, Lim0;->r:Landroid/os/ResultReceiver;

    const/4 v14, 0x0

    if-eqz v1, :cond_10

    .line 4
    invoke-static {}, Lit1;->a()Z

    move-result v15

    if-eqz v15, :cond_10

    .line 5
    :try_start_0
    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "challenge"

    .line 6
    invoke-virtual {v15, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lrw1;->a(Ljava/lang/String;)[B

    move-result-object v17

    .line 7
    invoke-static/range {v17 .. v17}, Lxa2;->f(Ljava/lang/Object;)V

    .line 8
    invoke-virtual {v15, v13}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 9
    invoke-virtual {v15, v13}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v12

    const-wide v18, 0x408f400000000000L    # 1000.0

    div-double v12, v12, v18

    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    :goto_0
    move-object/from16 v18, v1

    goto :goto_1

    .line 10
    :cond_0
    invoke-virtual {v15, v12}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 11
    invoke-virtual {v15, v12}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    goto :goto_0

    :cond_1
    move-object/from16 v18, v14

    .line 12
    :goto_1
    const-string v1, "rpId"

    .line 13
    invoke-virtual {v15, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    .line 14
    invoke-static/range {v19 .. v19}, Lxa2;->f(Ljava/lang/Object;)V

    .line 15
    invoke-virtual {v15, v11}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 16
    invoke-virtual {v15, v11}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    goto :goto_2

    .line 17
    :cond_2
    invoke-virtual {v15, v10}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 18
    invoke-virtual {v15, v10}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    goto :goto_2

    :cond_3
    move-object v1, v14

    :goto_2
    const/4 v10, 0x0

    if-eqz v1, :cond_5

    .line 19
    new-instance v11, Ljava/util/ArrayList;

    .line 20
    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    move v12, v10

    .line 21
    :goto_3
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-ge v12, v13, :cond_4

    .line 22
    invoke-virtual {v1, v12}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    .line 23
    invoke-static {v13}, Lfm0;->a(Lorg/json/JSONObject;)Lfm0;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v12, v12, 0x1

    goto :goto_3

    :cond_4
    move-object/from16 v20, v11

    goto :goto_4

    :cond_5
    move-object/from16 v20, v14

    .line 24
    :goto_4
    invoke-virtual {v15, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 25
    invoke-virtual {v15, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object/from16 v21, v1

    goto :goto_5

    :cond_6
    move-object/from16 v21, v14

    .line 26
    :goto_5
    invoke-virtual {v15, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 27
    invoke-virtual {v15, v8}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    new-instance v8, Ljy0;

    const-string v9, "status"

    .line 28
    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 29
    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_7

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_6

    :cond_7
    move-object v1, v14

    :goto_6
    invoke-direct {v8, v9, v1}, Ljy0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v22, v8

    goto :goto_7

    :cond_8
    move-object/from16 v22, v14

    .line 30
    :goto_7
    invoke-virtual {v15, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 31
    invoke-virtual {v15, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 32
    invoke-static {v1}, La11;->a(Ljava/lang/String;)La11;

    move-result-object v1

    goto :goto_8

    :cond_9
    move-object v1, v14

    .line 33
    :goto_8
    invoke-virtual {v15, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_a

    .line 34
    invoke-virtual {v15, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 35
    invoke-static {v4}, Lfa;->a(Lorg/json/JSONObject;)Lfa;

    move-result-object v4

    :goto_9
    move-object/from16 v24, v4

    goto :goto_a

    .line 36
    :cond_a
    invoke-virtual {v15, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 37
    invoke-virtual {v15, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-static {v4}, Lfa;->a(Lorg/json/JSONObject;)Lfa;

    move-result-object v4

    goto :goto_9

    :cond_b
    move-object/from16 v24, v14

    .line 38
    :goto_a
    invoke-virtual {v15, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_c

    .line 39
    invoke-virtual {v15, v3}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    move-object/from16 v25, v3

    goto :goto_b

    :cond_c
    move-object/from16 v25, v14

    .line 40
    :goto_b
    invoke-virtual {v15, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 41
    invoke-virtual {v15, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    .line 42
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 43
    :goto_c
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v10, v4, :cond_d

    .line 44
    invoke-virtual {v2, v10}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lgm0;->a(Ljava/lang/String;)Lgm0;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lwv1; {:try_start_0 .. :try_end_0} :catch_1

    add-int/lit8 v10, v10, 0x1

    goto :goto_c

    :cond_d
    move-object/from16 v28, v3

    goto :goto_d

    :cond_e
    move-object/from16 v28, v14

    .line 45
    :goto_d
    :try_start_1
    new-instance v16, Lim0;

    if-nez v1, :cond_f

    :goto_e
    move-object/from16 v23, v14

    goto :goto_f

    .line 46
    :cond_f
    iget-object v14, v1, La11;->c:Ljava/lang/String;

    goto :goto_e

    :goto_f
    const/16 v26, 0x0

    const/16 v27, 0x0

    .line 47
    invoke-direct/range {v16 .. v28}, Lim0;-><init>([BLjava/lang/Double;Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/Integer;Ljy0;Ljava/lang/String;Lfa;Ljava/lang/Long;Ljava/lang/String;Landroid/os/ResultReceiver;Ljava/util/ArrayList;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Lwv1; {:try_start_1 .. :try_end_1} :catch_0

    move-object/from16 v1, v16

    .line 48
    iget-object v2, v1, Lim0;->c:[B

    iput-object v2, v0, Lim0;->c:[B

    iget-object v2, v1, Lim0;->j:Ljava/lang/Double;

    iput-object v2, v0, Lim0;->j:Ljava/lang/Double;

    iget-object v2, v1, Lim0;->k:Ljava/lang/String;

    iput-object v2, v0, Lim0;->k:Ljava/lang/String;

    iget-object v2, v1, Lim0;->l:Ljava/util/List;

    iput-object v2, v0, Lim0;->l:Ljava/util/List;

    iget-object v2, v1, Lim0;->m:Ljava/lang/Integer;

    iput-object v2, v0, Lim0;->m:Ljava/lang/Integer;

    iget-object v2, v1, Lim0;->n:Ljy0;

    iput-object v2, v0, Lim0;->n:Ljy0;

    iget-object v2, v1, Lim0;->o:La11;

    iput-object v2, v0, Lim0;->o:La11;

    iget-object v2, v1, Lim0;->s:Ljava/util/List;

    iput-object v2, v0, Lim0;->s:Ljava/util/List;

    iget-object v2, v1, Lim0;->p:Lfa;

    iput-object v2, v0, Lim0;->p:Lfa;

    iget-object v1, v1, Lim0;->q:Ljava/lang/Long;

    iput-object v1, v0, Lim0;->q:Ljava/lang/Long;

    return-void

    :catch_0
    move-exception v0

    goto :goto_10

    :catch_1
    move-exception v0

    .line 49
    :goto_10
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 50
    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 51
    :cond_10
    invoke-static/range {p1 .. p1}, Lxa2;->f(Ljava/lang/Object;)V

    move-object/from16 v1, p1

    iput-object v1, v0, Lim0;->c:[B

    move-object/from16 v1, p2

    iput-object v1, v0, Lim0;->j:Ljava/lang/Double;

    .line 52
    invoke-static/range {p3 .. p3}, Lxa2;->f(Ljava/lang/Object;)V

    move-object/from16 v1, p3

    iput-object v1, v0, Lim0;->k:Ljava/lang/String;

    move-object/from16 v1, p4

    iput-object v1, v0, Lim0;->l:Ljava/util/List;

    move-object/from16 v1, p5

    iput-object v1, v0, Lim0;->m:Ljava/lang/Integer;

    move-object/from16 v1, p6

    iput-object v1, v0, Lim0;->n:Ljy0;

    move-object/from16 v1, p9

    iput-object v1, v0, Lim0;->q:Ljava/lang/Long;

    if-eqz p7, :cond_11

    .line 53
    :try_start_2
    invoke-static/range {p7 .. p7}, La11;->a(Ljava/lang/String;)La11;

    move-result-object v1

    iput-object v1, v0, Lim0;->o:La11;
    :try_end_2
    .catch Lwv1; {:try_start_2 .. :try_end_2} :catch_2

    :goto_11
    move-object/from16 v1, p12

    goto :goto_12

    :catch_2
    move-exception v0

    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 54
    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 55
    :cond_11
    iput-object v14, v0, Lim0;->o:La11;

    goto :goto_11

    .line 56
    :goto_12
    iput-object v1, v0, Lim0;->s:Ljava/util/List;

    move-object/from16 v1, p8

    iput-object v1, v0, Lim0;->p:Lfa;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    .line 1
    instance-of v0, p1, Lim0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    return v1

    .line 7
    :cond_0
    check-cast p1, Lim0;

    .line 8
    .line 9
    iget-object v0, p1, Lim0;->l:Ljava/util/List;

    .line 10
    .line 11
    iget-object v2, p0, Lim0;->c:[B

    .line 12
    .line 13
    iget-object v3, p1, Lim0;->c:[B

    .line 14
    .line 15
    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([B[B)Z

    .line 16
    .line 17
    .line 18
    move-result v2

    .line 19
    if-eqz v2, :cond_3

    .line 20
    .line 21
    iget-object v2, p0, Lim0;->j:Ljava/lang/Double;

    .line 22
    .line 23
    iget-object v3, p1, Lim0;->j:Ljava/lang/Double;

    .line 24
    .line 25
    invoke-static {v2, v3}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    move-result v2

    .line 29
    if-eqz v2, :cond_3

    .line 30
    .line 31
    iget-object v2, p0, Lim0;->k:Ljava/lang/String;

    .line 32
    .line 33
    iget-object v3, p1, Lim0;->k:Ljava/lang/String;

    .line 34
    .line 35
    invoke-static {v2, v3}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 36
    .line 37
    .line 38
    move-result v2

    .line 39
    if-eqz v2, :cond_3

    .line 40
    .line 41
    iget-object v2, p0, Lim0;->l:Ljava/util/List;

    .line 42
    .line 43
    if-nez v2, :cond_1

    .line 44
    .line 45
    if-eqz v0, :cond_2

    .line 46
    .line 47
    :cond_1
    if-eqz v2, :cond_3

    .line 48
    .line 49
    if-eqz v0, :cond_3

    .line 50
    .line 51
    invoke-interface {v2, v0}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    .line 52
    .line 53
    .line 54
    move-result v3

    .line 55
    if-eqz v3, :cond_3

    .line 56
    .line 57
    invoke-interface {v0, v2}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    .line 58
    .line 59
    .line 60
    move-result v0

    .line 61
    if-eqz v0, :cond_3

    .line 62
    .line 63
    :cond_2
    iget-object v0, p0, Lim0;->m:Ljava/lang/Integer;

    .line 64
    .line 65
    iget-object v2, p1, Lim0;->m:Ljava/lang/Integer;

    .line 66
    .line 67
    invoke-static {v0, v2}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 68
    .line 69
    .line 70
    move-result v0

    .line 71
    if-eqz v0, :cond_3

    .line 72
    .line 73
    iget-object v0, p0, Lim0;->n:Ljy0;

    .line 74
    .line 75
    iget-object v2, p1, Lim0;->n:Ljy0;

    .line 76
    .line 77
    invoke-static {v0, v2}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 78
    .line 79
    .line 80
    move-result v0

    .line 81
    if-eqz v0, :cond_3

    .line 82
    .line 83
    iget-object v0, p0, Lim0;->o:La11;

    .line 84
    .line 85
    iget-object v2, p1, Lim0;->o:La11;

    .line 86
    .line 87
    invoke-static {v0, v2}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 88
    .line 89
    .line 90
    move-result v0

    .line 91
    if-eqz v0, :cond_3

    .line 92
    .line 93
    iget-object v0, p0, Lim0;->s:Ljava/util/List;

    .line 94
    .line 95
    iget-object v2, p1, Lim0;->s:Ljava/util/List;

    .line 96
    .line 97
    invoke-static {v0, v2}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 98
    .line 99
    .line 100
    move-result v0

    .line 101
    if-eqz v0, :cond_3

    .line 102
    .line 103
    iget-object v0, p0, Lim0;->p:Lfa;

    .line 104
    .line 105
    iget-object v2, p1, Lim0;->p:Lfa;

    .line 106
    .line 107
    invoke-static {v0, v2}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 108
    .line 109
    .line 110
    move-result v0

    .line 111
    if-eqz v0, :cond_3

    .line 112
    .line 113
    iget-object p0, p0, Lim0;->q:Ljava/lang/Long;

    .line 114
    .line 115
    iget-object p1, p1, Lim0;->q:Ljava/lang/Long;

    .line 116
    .line 117
    invoke-static {p0, p1}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 118
    .line 119
    .line 120
    move-result p0

    .line 121
    if-eqz p0, :cond_3

    .line 122
    .line 123
    const/4 p0, 0x1

    .line 124
    return p0

    .line 125
    :cond_3
    return v1
.end method

.method public final hashCode()I
    .locals 11

    .line 1
    iget-object v0, p0, Lim0;->c:[B

    .line 2
    .line 3
    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    iget-object v9, p0, Lim0;->p:Lfa;

    .line 12
    .line 13
    iget-object v10, p0, Lim0;->q:Ljava/lang/Long;

    .line 14
    .line 15
    iget-object v2, p0, Lim0;->j:Ljava/lang/Double;

    .line 16
    .line 17
    iget-object v3, p0, Lim0;->k:Ljava/lang/String;

    .line 18
    .line 19
    iget-object v4, p0, Lim0;->l:Ljava/util/List;

    .line 20
    .line 21
    iget-object v5, p0, Lim0;->m:Ljava/lang/Integer;

    .line 22
    .line 23
    iget-object v6, p0, Lim0;->n:Ljy0;

    .line 24
    .line 25
    iget-object v7, p0, Lim0;->o:La11;

    .line 26
    .line 27
    iget-object v8, p0, Lim0;->s:Ljava/util/List;

    .line 28
    .line 29
    filled-new-array/range {v1 .. v10}, [Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    invoke-static {p0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    .line 34
    .line 35
    .line 36
    move-result p0

    .line 37
    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 20

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lim0;->c:[B

    .line 4
    .line 5
    invoke-static {v1}, Lrw1;->b([B)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    iget-object v2, v0, Lim0;->l:Ljava/util/List;

    .line 10
    .line 11
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    iget-object v3, v0, Lim0;->n:Ljy0;

    .line 16
    .line 17
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v3

    .line 21
    iget-object v4, v0, Lim0;->o:La11;

    .line 22
    .line 23
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v4

    .line 27
    iget-object v5, v0, Lim0;->s:Ljava/util/List;

    .line 28
    .line 29
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v5

    .line 33
    iget-object v6, v0, Lim0;->p:Lfa;

    .line 34
    .line 35
    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v6

    .line 39
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v7

    .line 43
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    .line 44
    .line 45
    .line 46
    move-result v7

    .line 47
    iget-object v8, v0, Lim0;->j:Ljava/lang/Double;

    .line 48
    .line 49
    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v9

    .line 53
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    .line 54
    .line 55
    .line 56
    move-result v9

    .line 57
    iget-object v10, v0, Lim0;->k:Ljava/lang/String;

    .line 58
    .line 59
    invoke-static {v10}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v11

    .line 63
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    .line 64
    .line 65
    .line 66
    move-result v11

    .line 67
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 68
    .line 69
    .line 70
    move-result v12

    .line 71
    iget-object v13, v0, Lim0;->m:Ljava/lang/Integer;

    .line 72
    .line 73
    invoke-static {v13}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object v14

    .line 77
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    .line 78
    .line 79
    .line 80
    move-result v14

    .line 81
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 82
    .line 83
    .line 84
    move-result v15

    .line 85
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 86
    .line 87
    .line 88
    move-result v16

    .line 89
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    .line 90
    .line 91
    .line 92
    move-result v17

    .line 93
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    .line 94
    .line 95
    .line 96
    move-result v18

    .line 97
    iget-object v0, v0, Lim0;->q:Ljava/lang/Long;

    .line 98
    .line 99
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v19

    .line 103
    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->length()I

    .line 104
    .line 105
    .line 106
    move-result v19

    .line 107
    add-int/lit8 v7, v7, 0x41

    .line 108
    .line 109
    add-int/2addr v7, v9

    .line 110
    add-int/lit8 v7, v7, 0xa

    .line 111
    .line 112
    add-int/2addr v7, v11

    .line 113
    add-int/lit8 v7, v7, 0xf

    .line 114
    .line 115
    add-int/2addr v7, v12

    .line 116
    add-int/lit8 v7, v7, 0xe

    .line 117
    .line 118
    add-int/2addr v7, v14

    .line 119
    add-int/lit8 v7, v7, 0x11

    .line 120
    .line 121
    add-int/2addr v7, v15

    .line 122
    add-int/lit8 v7, v7, 0x15

    .line 123
    .line 124
    add-int v7, v7, v16

    .line 125
    .line 126
    add-int/lit8 v7, v7, 0xa

    .line 127
    .line 128
    add-int v7, v7, v17

    .line 129
    .line 130
    add-int/lit8 v7, v7, 0x1d

    .line 131
    .line 132
    add-int v7, v7, v18

    .line 133
    .line 134
    add-int/lit8 v7, v7, 0x12

    .line 135
    .line 136
    add-int v7, v7, v19

    .line 137
    .line 138
    new-instance v9, Ljava/lang/StringBuilder;

    .line 139
    .line 140
    add-int/lit8 v7, v7, 0x1

    .line 141
    .line 142
    invoke-direct {v9, v7}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 143
    .line 144
    .line 145
    const-string v7, "PublicKeyCredentialRequestOptions{\n challenge="

    .line 146
    .line 147
    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 148
    .line 149
    .line 150
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 151
    .line 152
    .line 153
    const-string v1, ", \n timeoutSeconds="

    .line 154
    .line 155
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 156
    .line 157
    .line 158
    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 159
    .line 160
    .line 161
    const-string v1, ", \n rpId=\'"

    .line 162
    .line 163
    const-string v7, "\', \n allowList="

    .line 164
    .line 165
    invoke-static {v9, v1, v10, v7, v2}, Lj01;->r(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    .line 167
    .line 168
    const-string v1, ", \n requestId="

    .line 169
    .line 170
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 171
    .line 172
    .line 173
    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 174
    .line 175
    .line 176
    const-string v1, ", \n tokenBinding="

    .line 177
    .line 178
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 179
    .line 180
    .line 181
    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 182
    .line 183
    .line 184
    const-string v1, ", \n userVerification="

    .line 185
    .line 186
    const-string v2, ", \n hints="

    .line 187
    .line 188
    invoke-static {v9, v1, v4, v2, v5}, Lj01;->r(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 189
    .line 190
    .line 191
    const-string v1, ", \n authenticationExtensions="

    .line 192
    .line 193
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 194
    .line 195
    .line 196
    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 197
    .line 198
    .line 199
    const-string v1, ", \n longRequestId="

    .line 200
    .line 201
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 202
    .line 203
    .line 204
    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 205
    .line 206
    .line 207
    const-string v0, "}"

    .line 208
    .line 209
    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 210
    .line 211
    .line 212
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 213
    .line 214
    .line 215
    move-result-object v0

    .line 216
    return-object v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 4

    .line 1
    const/16 v0, 0x4f45

    .line 2
    .line 3
    invoke-static {p1, v0}, Lnb2;->k(Landroid/os/Parcel;I)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x2

    .line 8
    iget-object v2, p0, Lim0;->c:[B

    .line 9
    .line 10
    invoke-static {p1, v1, v2}, Lnb2;->b(Landroid/os/Parcel;I[B)V

    .line 11
    .line 12
    .line 13
    const/16 v1, 0x8

    .line 14
    .line 15
    iget-object v2, p0, Lim0;->j:Ljava/lang/Double;

    .line 16
    .line 17
    if-nez v2, :cond_0

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    const/4 v3, 0x3

    .line 21
    invoke-static {p1, v3, v1}, Lnb2;->j(Landroid/os/Parcel;II)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    .line 25
    .line 26
    .line 27
    move-result-wide v2

    .line 28
    invoke-virtual {p1, v2, v3}, Landroid/os/Parcel;->writeDouble(D)V

    .line 29
    .line 30
    .line 31
    :goto_0
    const/4 v2, 0x4

    .line 32
    iget-object v3, p0, Lim0;->k:Ljava/lang/String;

    .line 33
    .line 34
    invoke-static {p1, v2, v3}, Lnb2;->g(Landroid/os/Parcel;ILjava/lang/String;)V

    .line 35
    .line 36
    .line 37
    const/4 v2, 0x5

    .line 38
    iget-object v3, p0, Lim0;->l:Ljava/util/List;

    .line 39
    .line 40
    invoke-static {p1, v2, v3}, Lnb2;->i(Landroid/os/Parcel;ILjava/util/List;)V

    .line 41
    .line 42
    .line 43
    const/4 v2, 0x6

    .line 44
    iget-object v3, p0, Lim0;->m:Ljava/lang/Integer;

    .line 45
    .line 46
    invoke-static {p1, v2, v3}, Lnb2;->e(Landroid/os/Parcel;ILjava/lang/Integer;)V

    .line 47
    .line 48
    .line 49
    const/4 v2, 0x7

    .line 50
    iget-object v3, p0, Lim0;->n:Ljy0;

    .line 51
    .line 52
    invoke-static {p1, v2, v3, p2}, Lnb2;->f(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 53
    .line 54
    .line 55
    iget-object v2, p0, Lim0;->o:La11;

    .line 56
    .line 57
    if-nez v2, :cond_1

    .line 58
    .line 59
    const/4 v2, 0x0

    .line 60
    goto :goto_1

    .line 61
    :cond_1
    iget-object v2, v2, La11;->c:Ljava/lang/String;

    .line 62
    .line 63
    :goto_1
    invoke-static {p1, v1, v2}, Lnb2;->g(Landroid/os/Parcel;ILjava/lang/String;)V

    .line 64
    .line 65
    .line 66
    const/16 v2, 0x9

    .line 67
    .line 68
    iget-object v3, p0, Lim0;->p:Lfa;

    .line 69
    .line 70
    invoke-static {p1, v2, v3, p2}, Lnb2;->f(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 71
    .line 72
    .line 73
    iget-object v2, p0, Lim0;->q:Ljava/lang/Long;

    .line 74
    .line 75
    if-nez v2, :cond_2

    .line 76
    .line 77
    goto :goto_2

    .line 78
    :cond_2
    const/16 v3, 0xa

    .line 79
    .line 80
    invoke-static {p1, v3, v1}, Lnb2;->j(Landroid/os/Parcel;II)V

    .line 81
    .line 82
    .line 83
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    .line 84
    .line 85
    .line 86
    move-result-wide v1

    .line 87
    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeLong(J)V

    .line 88
    .line 89
    .line 90
    :goto_2
    const/16 v1, 0xc

    .line 91
    .line 92
    iget-object v2, p0, Lim0;->r:Landroid/os/ResultReceiver;

    .line 93
    .line 94
    invoke-static {p1, v1, v2, p2}, Lnb2;->f(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 95
    .line 96
    .line 97
    const/16 p2, 0xd

    .line 98
    .line 99
    iget-object p0, p0, Lim0;->s:Ljava/util/List;

    .line 100
    .line 101
    invoke-static {p1, p2, p0}, Lnb2;->i(Landroid/os/Parcel;ILjava/util/List;)V

    .line 102
    .line 103
    .line 104
    invoke-static {p1, v0}, Lnb2;->l(Landroid/os/Parcel;I)V

    .line 105
    .line 106
    .line 107
    return-void
.end method
