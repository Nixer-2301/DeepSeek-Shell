.class final Lcom/local/deepseekshell/s;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field static final a:I = 0x200000

.field static final b:I = 0xc000

.field static final c:I = 0x4000

.field private static final d:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 1
    const-string v0, "core.capabilities"

    .line 2
    .line 3
    const-string v1, "stream.open"

    .line 4
    .line 5
    const-string v2, "stream.step"

    .line 6
    .line 7
    const-string v3, "stream.close"

    .line 8
    .line 9
    const-string v4, "seed.open"

    .line 10
    .line 11
    const-string v5, "seed.step"

    .line 12
    .line 13
    const-string v6, "seed.close"

    .line 14
    .line 15
    const-string v7, "history.project"

    .line 16
    .line 17
    const-string v8, "history.receipt"

    .line 18
    .line 19
    filled-new-array/range {v0 .. v8}, [Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    new-instance v1, Ljava/util/HashSet;

    .line 24
    .line 25
    const/16 v2, 0x9

    .line 26
    .line 27
    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(I)V

    .line 28
    .line 29
    .line 30
    const/4 v3, 0x0

    .line 31
    :goto_0
    if-ge v3, v2, :cond_1

    .line 32
    .line 33
    aget-object v4, v0, v3

    .line 34
    .line 35
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    invoke-virtual {v1, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 39
    .line 40
    .line 41
    move-result v5

    .line 42
    if-eqz v5, :cond_0

    .line 43
    .line 44
    add-int/lit8 v3, v3, 0x1

    .line 45
    .line 46
    goto :goto_0

    .line 47
    :cond_0
    const-string v0, "duplicate element: "

    .line 48
    .line 49
    invoke-static {v4, v0}, Lqt0;->i(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    return-void

    .line 57
    :cond_1
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    sput-object v0, Lcom/local/deepseekshell/s;->d:Ljava/util/Set;

    .line 62
    .line 63
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static a(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    instance-of p0, p0, Ljava/lang/Boolean;

    .line 6
    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    return-void

    .line 10
    :cond_0
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    throw p0
.end method

.method public static b(Ljava/lang/String;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    move v2, v1

    .line 8
    move v3, v2

    .line 9
    move v4, v3

    .line 10
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 11
    .line 12
    .line 13
    move-result v5

    .line 14
    if-ge v2, v5, :cond_6

    .line 15
    .line 16
    invoke-virtual {p0, v2}, Ljava/lang/String;->codePointAt(I)I

    .line 17
    .line 18
    .line 19
    move-result v5

    .line 20
    invoke-static {v5}, Ljava/lang/Character;->charCount(I)I

    .line 21
    .line 22
    .line 23
    move-result v6

    .line 24
    const/16 v7, 0x7f

    .line 25
    .line 26
    if-gt v5, v7, :cond_0

    .line 27
    .line 28
    const/4 v7, 0x1

    .line 29
    goto :goto_1

    .line 30
    :cond_0
    const/16 v7, 0x7ff

    .line 31
    .line 32
    if-gt v5, v7, :cond_1

    .line 33
    .line 34
    const/4 v7, 0x2

    .line 35
    goto :goto_1

    .line 36
    :cond_1
    const v7, 0xffff

    .line 37
    .line 38
    .line 39
    if-gt v5, v7, :cond_2

    .line 40
    .line 41
    const/4 v7, 0x3

    .line 42
    goto :goto_1

    .line 43
    :cond_2
    const/4 v7, 0x4

    .line 44
    :goto_1
    const v8, 0xd800

    .line 45
    .line 46
    .line 47
    if-lt v5, v8, :cond_4

    .line 48
    .line 49
    const v8, 0xdfff

    .line 50
    .line 51
    .line 52
    if-le v5, v8, :cond_3

    .line 53
    .line 54
    goto :goto_2

    .line 55
    :cond_3
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    throw p0

    .line 60
    :cond_4
    :goto_2
    add-int v5, v4, v7

    .line 61
    .line 62
    const/16 v8, 0x4000

    .line 63
    .line 64
    if-le v5, v8, :cond_5

    .line 65
    .line 66
    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object v3

    .line 70
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 71
    .line 72
    .line 73
    move v4, v1

    .line 74
    move v3, v2

    .line 75
    :cond_5
    add-int/2addr v4, v7

    .line 76
    add-int/2addr v2, v6

    .line 77
    goto :goto_0

    .line 78
    :cond_6
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 79
    .line 80
    .line 81
    move-result v1

    .line 82
    if-ge v3, v1, :cond_7

    .line 83
    .line 84
    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object p0

    .line 88
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 89
    .line 90
    .line 91
    :cond_7
    return-object v0
.end method

.method private static c(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1

    .line 1
    const/16 v0, 0x40

    .line 2
    .line 3
    invoke-static {p0, p1, v0}, Lcom/local/deepseekshell/s;->x(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    const-string p1, "[a-f0-9]{64}"

    .line 8
    .line 9
    invoke-virtual {p0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    if-eqz p0, :cond_0

    .line 14
    .line 15
    return-void

    .line 16
    :cond_0
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    throw p0
.end method

.method private static varargs d(Lorg/json/JSONObject;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 3

    .line 1
    new-instance v0, Ljava/util/HashSet;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-direct {v0, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    if-eqz v1, :cond_1

    .line 19
    .line 20
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    invoke-virtual {v0, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    if-eqz v1, :cond_0

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_0
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    throw p0

    .line 36
    :cond_1
    array-length p1, p2

    .line 37
    const/4 v0, 0x0

    .line 38
    :goto_1
    if-ge v0, p1, :cond_3

    .line 39
    .line 40
    aget-object v1, p2, v0

    .line 41
    .line 42
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 43
    .line 44
    .line 45
    move-result v2

    .line 46
    if-eqz v2, :cond_2

    .line 47
    .line 48
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    .line 49
    .line 50
    .line 51
    move-result v1

    .line 52
    if-nez v1, :cond_2

    .line 53
    .line 54
    add-int/lit8 v0, v0, 0x1

    .line 55
    .line 56
    goto :goto_1

    .line 57
    :cond_2
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    throw p0

    .line 62
    :cond_3
    return-void
.end method

.method private static e(Lorg/json/JSONArray;)V
    .locals 4

    .line 1
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x5

    .line 6
    if-gt v0, v1, :cond_2

    .line 7
    .line 8
    new-instance v0, Ljava/util/HashSet;

    .line 9
    .line 10
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 11
    .line 12
    .line 13
    const/4 v1, 0x0

    .line 14
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    if-ge v1, v2, :cond_1

    .line 19
    .line 20
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    instance-of v3, v2, Ljava/lang/String;

    .line 25
    .line 26
    if-eqz v3, :cond_0

    .line 27
    .line 28
    check-cast v2, Ljava/lang/String;

    .line 29
    .line 30
    const-string v3, "[A-Za-z0-9_-]{1,200}"

    .line 31
    .line 32
    invoke-virtual {v2, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 33
    .line 34
    .line 35
    move-result v3

    .line 36
    if-eqz v3, :cond_0

    .line 37
    .line 38
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 39
    .line 40
    .line 41
    move-result v2

    .line 42
    if-eqz v2, :cond_0

    .line 43
    .line 44
    add-int/lit8 v1, v1, 0x1

    .line 45
    .line 46
    goto :goto_0

    .line 47
    :cond_0
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    throw p0

    .line 52
    :cond_1
    return-void

    .line 53
    :cond_2
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    throw p0
.end method

.method private static f(Lorg/json/JSONArray;)V
    .locals 10

    .line 1
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/16 v1, 0x3e8

    .line 6
    .line 7
    if-gt v0, v1, :cond_8

    .line 8
    .line 9
    new-instance v0, Ljava/util/HashSet;

    .line 10
    .line 11
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 12
    .line 13
    .line 14
    const/4 v1, 0x0

    .line 15
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    .line 16
    .line 17
    .line 18
    move-result v2

    .line 19
    if-ge v1, v2, :cond_7

    .line 20
    .line 21
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    const-string v8, "text_hash"

    .line 26
    .line 27
    const-string v9, "has_content"

    .line 28
    .line 29
    const-string v3, "message_id"

    .line 30
    .line 31
    const-string v4, "parent_id"

    .line 32
    .line 33
    const-string v5, "role"

    .line 34
    .line 35
    const-string v6, "status"

    .line 36
    .line 37
    const-string v7, "ref_file_ids"

    .line 38
    .line 39
    filled-new-array/range {v3 .. v9}, [Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v3

    .line 43
    const-string v4, "message_id"

    .line 44
    .line 45
    const-string v5, "role"

    .line 46
    .line 47
    const-string v6, "status"

    .line 48
    .line 49
    filled-new-array {v4, v5, v6}, [Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v7

    .line 53
    invoke-static {v2, v3, v7}, Lcom/local/deepseekshell/s;->d(Lorg/json/JSONObject;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    invoke-static {v2, v4}, Lcom/local/deepseekshell/s;->m(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    const-string v3, "parent_id"

    .line 60
    .line 61
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 62
    .line 63
    .line 64
    move-result v7

    .line 65
    if-eqz v7, :cond_6

    .line 66
    .line 67
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    .line 68
    .line 69
    .line 70
    move-result-wide v7

    .line 71
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 72
    .line 73
    .line 74
    move-result-object v7

    .line 75
    invoke-virtual {v0, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 76
    .line 77
    .line 78
    move-result v7

    .line 79
    if-eqz v7, :cond_5

    .line 80
    .line 81
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    .line 82
    .line 83
    .line 84
    move-result v7

    .line 85
    if-nez v7, :cond_1

    .line 86
    .line 87
    invoke-static {v2, v3}, Lcom/local/deepseekshell/s;->m(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 88
    .line 89
    .line 90
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    .line 91
    .line 92
    .line 93
    move-result-wide v7

    .line 94
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    .line 95
    .line 96
    .line 97
    move-result-wide v3

    .line 98
    cmp-long v3, v7, v3

    .line 99
    .line 100
    if-eqz v3, :cond_0

    .line 101
    .line 102
    goto :goto_1

    .line 103
    :cond_0
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 104
    .line 105
    .line 106
    move-result-object p0

    .line 107
    throw p0

    .line 108
    :cond_1
    :goto_1
    const-string v3, "USER"

    .line 109
    .line 110
    const-string v4, "ASSISTANT"

    .line 111
    .line 112
    filled-new-array {v3, v4}, [Ljava/lang/String;

    .line 113
    .line 114
    .line 115
    move-result-object v3

    .line 116
    invoke-static {v2, v5, v3}, Lcom/local/deepseekshell/s;->j(Lorg/json/JSONObject;Ljava/lang/String;[Ljava/lang/String;)V

    .line 117
    .line 118
    .line 119
    const/16 v3, 0x28

    .line 120
    .line 121
    invoke-static {v2, v6, v3}, Lcom/local/deepseekshell/s;->g(Lorg/json/JSONObject;Ljava/lang/String;I)V

    .line 122
    .line 123
    .line 124
    const-string v3, "ref_file_ids"

    .line 125
    .line 126
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 127
    .line 128
    .line 129
    move-result v4

    .line 130
    if-eqz v4, :cond_2

    .line 131
    .line 132
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 133
    .line 134
    .line 135
    move-result-object v3

    .line 136
    invoke-static {v3}, Lcom/local/deepseekshell/s;->e(Lorg/json/JSONArray;)V

    .line 137
    .line 138
    .line 139
    :cond_2
    const-string v3, "text_hash"

    .line 140
    .line 141
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 142
    .line 143
    .line 144
    move-result v4

    .line 145
    if-eqz v4, :cond_3

    .line 146
    .line 147
    invoke-static {v2, v3}, Lcom/local/deepseekshell/s;->c(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 148
    .line 149
    .line 150
    :cond_3
    const-string v3, "has_content"

    .line 151
    .line 152
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 153
    .line 154
    .line 155
    move-result v4

    .line 156
    if-eqz v4, :cond_4

    .line 157
    .line 158
    invoke-static {v2, v3}, Lcom/local/deepseekshell/s;->a(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 159
    .line 160
    .line 161
    :cond_4
    add-int/lit8 v1, v1, 0x1

    .line 162
    .line 163
    goto/16 :goto_0

    .line 164
    .line 165
    :cond_5
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 166
    .line 167
    .line 168
    move-result-object p0

    .line 169
    throw p0

    .line 170
    :cond_6
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 171
    .line 172
    .line 173
    move-result-object p0

    .line 174
    throw p0

    .line 175
    :cond_7
    return-void

    .line 176
    :cond_8
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 177
    .line 178
    .line 179
    move-result-object p0

    .line 180
    throw p0
.end method

.method private static g(Lorg/json/JSONObject;Ljava/lang/String;I)V
    .locals 1

    .line 1
    invoke-static {p0, p1, p2}, Lcom/local/deepseekshell/s;->x(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    new-instance p1, Ljava/lang/StringBuilder;

    .line 6
    .line 7
    const-string v0, "[A-Za-z0-9_-]{1,"

    .line 8
    .line 9
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 13
    .line 14
    .line 15
    const-string p2, "}"

    .line 16
    .line 17
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    invoke-virtual {p0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 25
    .line 26
    .line 27
    move-result p0

    .line 28
    if-eqz p0, :cond_0

    .line 29
    .line 30
    return-void

    .line 31
    :cond_0
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    throw p0
.end method

.method private static h(Lorg/json/JSONObject;)V
    .locals 5

    .line 1
    const-string v0, "text"

    .line 2
    .line 3
    const-string v1, "reasoning"

    .line 4
    .line 5
    const-string v2, "revisions"

    .line 6
    .line 7
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v3

    .line 11
    const/4 v4, 0x0

    .line 12
    new-array v4, v4, [Ljava/lang/String;

    .line 13
    .line 14
    invoke-static {p0, v3, v4}, Lcom/local/deepseekshell/s;->d(Lorg/json/JSONObject;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 18
    .line 19
    .line 20
    move-result v3

    .line 21
    const/high16 v4, 0x40000

    .line 22
    .line 23
    if-eqz v3, :cond_0

    .line 24
    .line 25
    invoke-static {p0, v0, v4}, Lcom/local/deepseekshell/s;->x(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    :cond_0
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 29
    .line 30
    .line 31
    move-result v3

    .line 32
    if-eqz v3, :cond_1

    .line 33
    .line 34
    invoke-static {p0, v1, v4}, Lcom/local/deepseekshell/s;->x(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    :cond_1
    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 38
    .line 39
    .line 40
    move-result v3

    .line 41
    if-eqz v3, :cond_2

    .line 42
    .line 43
    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 44
    .line 45
    .line 46
    move-result-object v2

    .line 47
    invoke-static {v2}, Lcom/local/deepseekshell/s;->p(Lorg/json/JSONArray;)V

    .line 48
    .line 49
    .line 50
    :cond_2
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 55
    .line 56
    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    array-length v0, v0

    .line 61
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    invoke-virtual {p0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 66
    .line 67
    .line 68
    move-result-object p0

    .line 69
    array-length p0, p0

    .line 70
    add-int/2addr v0, p0

    .line 71
    if-gt v0, v4, :cond_3

    .line 72
    .line 73
    return-void

    .line 74
    :cond_3
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 75
    .line 76
    .line 77
    move-result-object p0

    .line 78
    throw p0
.end method

.method public static i()Ljava/io/IOException;
    .locals 4

    .line 1
    new-instance v0, Lcom/local/deepseekshell/c$a;

    .line 2
    .line 3
    const-string v1, "\u6838\u5fc3\u8bf7\u6c42\u683c\u5f0f\u65e0\u6548\uff0c\u672a\u4e0a\u4f20\u5185\u5bb9"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    const-string v3, "invalid_core_input"

    .line 7
    .line 8
    invoke-direct {v0, v3, v1, v2}, Lcom/local/deepseekshell/c$a;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 9
    .line 10
    .line 11
    return-object v0
.end method

.method private static varargs j(Lorg/json/JSONObject;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 1

    .line 1
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 2
    .line 3
    .line 4
    move-result-object p2

    .line 5
    const/16 v0, 0x28

    .line 6
    .line 7
    invoke-static {p0, p1, v0}, Lcom/local/deepseekshell/s;->x(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-interface {p2, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    if-eqz p0, :cond_0

    .line 16
    .line 17
    return-void

    .line 18
    :cond_0
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    throw p0
.end method

.method public static k(Ljava/lang/String;)Z
    .locals 1

    .line 1
    if-eqz p0, :cond_0

    .line 2
    .line 3
    sget-object v0, Lcom/local/deepseekshell/s;->d:Ljava/util/Set;

    .line 4
    .line 5
    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    if-eqz p0, :cond_0

    .line 10
    .line 11
    const/4 p0, 0x1

    .line 12
    return p0

    .line 13
    :cond_0
    const/4 p0, 0x0

    .line 14
    return p0
.end method

.method private static l(Lorg/json/JSONObject;)V
    .locals 4

    .line 1
    const-string v0, "prompt_hash"

    .line 2
    .line 3
    const-string v1, "ref_file_ids"

    .line 4
    .line 5
    filled-new-array {v0, v1}, [Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v2

    .line 9
    filled-new-array {v0, v1}, [Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v3

    .line 13
    invoke-static {p0, v2, v3}, Lcom/local/deepseekshell/s;->d(Lorg/json/JSONObject;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    invoke-static {p0, v0}, Lcom/local/deepseekshell/s;->c(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    invoke-static {p0}, Lcom/local/deepseekshell/s;->e(Lorg/json/JSONArray;)V

    .line 24
    .line 25
    .line 26
    return-void
.end method

.method private static m(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 2

    .line 1
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    instance-of p1, p0, Ljava/lang/Number;

    .line 6
    .line 7
    if-eqz p1, :cond_1

    .line 8
    .line 9
    check-cast p0, Ljava/lang/Number;

    .line 10
    .line 11
    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    .line 12
    .line 13
    .line 14
    move-result-wide p0

    .line 15
    invoke-static {p0, p1}, Ljava/lang/Double;->isFinite(D)Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-eqz v0, :cond_0

    .line 20
    .line 21
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    .line 22
    .line 23
    cmpg-double v0, p0, v0

    .line 24
    .line 25
    if-ltz v0, :cond_0

    .line 26
    .line 27
    const-wide v0, 0x433fffffffffffffL    # 9.007199254740991E15

    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    cmpl-double v0, p0, v0

    .line 33
    .line 34
    if-gtz v0, :cond_0

    .line 35
    .line 36
    invoke-static {p0, p1}, Ljava/lang/Math;->floor(D)D

    .line 37
    .line 38
    .line 39
    move-result-wide v0

    .line 40
    cmpl-double p0, p0, v0

    .line 41
    .line 42
    if-nez p0, :cond_0

    .line 43
    .line 44
    return-void

    .line 45
    :cond_0
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    throw p0

    .line 50
    :cond_1
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    throw p0
.end method

.method private static n(Lorg/json/JSONObject;)V
    .locals 6

    .line 1
    const-string v0, "parent"

    .line 2
    .line 3
    const-string v1, "requestId"

    .line 4
    .line 5
    const-string v2, "complete"

    .line 6
    .line 7
    const-string v3, "ambiguous"

    .line 8
    .line 9
    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v4

    .line 13
    filled-new-array {v2}, [Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v5

    .line 17
    invoke-static {p0, v4, v5}, Lcom/local/deepseekshell/s;->d(Lorg/json/JSONObject;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 21
    .line 22
    .line 23
    move-result v4

    .line 24
    if-eqz v4, :cond_0

    .line 25
    .line 26
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    .line 27
    .line 28
    .line 29
    move-result v4

    .line 30
    if-nez v4, :cond_0

    .line 31
    .line 32
    invoke-static {p0, v0}, Lcom/local/deepseekshell/s;->m(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    :cond_0
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 36
    .line 37
    .line 38
    move-result v4

    .line 39
    if-eqz v4, :cond_1

    .line 40
    .line 41
    invoke-static {p0, v1}, Lcom/local/deepseekshell/s;->m(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    :cond_1
    invoke-static {p0, v2}, Lcom/local/deepseekshell/s;->a(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 48
    .line 49
    .line 50
    move-result v4

    .line 51
    if-eqz v4, :cond_2

    .line 52
    .line 53
    invoke-static {p0, v3}, Lcom/local/deepseekshell/s;->a(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    :cond_2
    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    .line 57
    .line 58
    .line 59
    move-result v2

    .line 60
    if-eqz v2, :cond_4

    .line 61
    .line 62
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 63
    .line 64
    .line 65
    move-result v2

    .line 66
    if-eqz v2, :cond_3

    .line 67
    .line 68
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    .line 69
    .line 70
    .line 71
    move-result v0

    .line 72
    if-nez v0, :cond_3

    .line 73
    .line 74
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 75
    .line 76
    .line 77
    move-result v0

    .line 78
    if-eqz v0, :cond_3

    .line 79
    .line 80
    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    .line 81
    .line 82
    .line 83
    move-result p0

    .line 84
    if-nez p0, :cond_3

    .line 85
    .line 86
    goto :goto_0

    .line 87
    :cond_3
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 88
    .line 89
    .line 90
    move-result-object p0

    .line 91
    throw p0

    .line 92
    :cond_4
    :goto_0
    return-void
.end method

.method private static o(Lorg/json/JSONObject;)V
    .locals 4

    .line 1
    const-string v0, "current"

    .line 2
    .line 3
    const-string v1, "revisions"

    .line 4
    .line 5
    filled-new-array {v0, v1}, [Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v2

    .line 9
    filled-new-array {v0, v1}, [Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v3

    .line 13
    invoke-static {p0, v2, v3}, Lcom/local/deepseekshell/s;->d(Lorg/json/JSONObject;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    invoke-static {v0}, Lcom/local/deepseekshell/s;->v(Lorg/json/JSONObject;)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    invoke-static {p0}, Lcom/local/deepseekshell/s;->p(Lorg/json/JSONArray;)V

    .line 28
    .line 29
    .line 30
    return-void
.end method

.method private static p(Lorg/json/JSONArray;)V
    .locals 6

    .line 1
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/16 v1, 0x8

    .line 6
    .line 7
    if-gt v0, v1, :cond_2

    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    move v1, v0

    .line 11
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    if-ge v0, v2, :cond_1

    .line 16
    .line 17
    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    invoke-static {v2}, Lcom/local/deepseekshell/s;->v(Lorg/json/JSONObject;)V

    .line 22
    .line 23
    .line 24
    const-string v3, "text"

    .line 25
    .line 26
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v3

    .line 30
    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 31
    .line 32
    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 33
    .line 34
    .line 35
    move-result-object v3

    .line 36
    array-length v3, v3

    .line 37
    const-string v5, "reasoning"

    .line 38
    .line 39
    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v2

    .line 43
    invoke-virtual {v2, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 44
    .line 45
    .line 46
    move-result-object v2

    .line 47
    array-length v2, v2

    .line 48
    add-int/2addr v3, v2

    .line 49
    add-int/2addr v1, v3

    .line 50
    const/high16 v2, 0x80000

    .line 51
    .line 52
    if-gt v1, v2, :cond_0

    .line 53
    .line 54
    add-int/lit8 v0, v0, 0x1

    .line 55
    .line 56
    goto :goto_0

    .line 57
    :cond_0
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    throw p0

    .line 62
    :cond_1
    return-void

    .line 63
    :cond_2
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    throw p0
.end method

.method private static q(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1

    .line 1
    const/16 v0, 0x2000

    .line 2
    .line 3
    invoke-static {p0, p1, v0}, Lcom/local/deepseekshell/s;->x(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    const-string p1, "[A-Za-z0-9_.-]{1,8192}"

    .line 8
    .line 9
    invoke-virtual {p0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    if-eqz p0, :cond_0

    .line 14
    .line 15
    return-void

    .line 16
    :cond_0
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    throw p0
.end method

.method private static r(Lorg/json/JSONObject;)V
    .locals 6

    .line 1
    const/16 v0, 0x20

    .line 2
    .line 3
    const-string v1, "type"

    .line 4
    .line 5
    invoke-static {p0, v1, v0}, Lcom/local/deepseekshell/s;->x(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    .line 13
    .line 14
    .line 15
    move-result v2

    .line 16
    const/4 v3, 0x2

    .line 17
    const/4 v4, 0x0

    .line 18
    const/4 v5, -0x1

    .line 19
    sparse-switch v2, :sswitch_data_0

    .line 20
    .line 21
    .line 22
    goto/16 :goto_0

    .line 23
    .line 24
    :sswitch_0
    const-string v2, "uploaded"

    .line 25
    .line 26
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result v0

    .line 30
    if-nez v0, :cond_0

    .line 31
    .line 32
    goto/16 :goto_0

    .line 33
    .line 34
    :cond_0
    const/16 v5, 0xa

    .line 35
    .line 36
    goto/16 :goto_0

    .line 37
    .line 38
    :sswitch_1
    const-string v2, "seed_complete"

    .line 39
    .line 40
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 41
    .line 42
    .line 43
    move-result v0

    .line 44
    if-nez v0, :cond_1

    .line 45
    .line 46
    goto/16 :goto_0

    .line 47
    .line 48
    :cond_1
    const/16 v5, 0x9

    .line 49
    .line 50
    goto/16 :goto_0

    .line 51
    .line 52
    :sswitch_2
    const-string v2, "seed_ready_ids"

    .line 53
    .line 54
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 55
    .line 56
    .line 57
    move-result v0

    .line 58
    if-nez v0, :cond_2

    .line 59
    .line 60
    goto/16 :goto_0

    .line 61
    .line 62
    :cond_2
    const/16 v5, 0x8

    .line 63
    .line 64
    goto/16 :goto_0

    .line 65
    .line 66
    :sswitch_3
    const-string v2, "reconciled"

    .line 67
    .line 68
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 69
    .line 70
    .line 71
    move-result v0

    .line 72
    if-nez v0, :cond_3

    .line 73
    .line 74
    goto :goto_0

    .line 75
    :cond_3
    const/4 v5, 0x7

    .line 76
    goto :goto_0

    .line 77
    :sswitch_4
    const-string v2, "original_ready_ids"

    .line 78
    .line 79
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 80
    .line 81
    .line 82
    move-result v0

    .line 83
    if-nez v0, :cond_4

    .line 84
    .line 85
    goto :goto_0

    .line 86
    :cond_4
    const/4 v5, 0x6

    .line 87
    goto :goto_0

    .line 88
    :sswitch_5
    const-string v2, "saved"

    .line 89
    .line 90
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 91
    .line 92
    .line 93
    move-result v0

    .line 94
    if-nez v0, :cond_5

    .line 95
    .line 96
    goto :goto_0

    .line 97
    :cond_5
    const/4 v5, 0x5

    .line 98
    goto :goto_0

    .line 99
    :sswitch_6
    const-string v2, "resolved"

    .line 100
    .line 101
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 102
    .line 103
    .line 104
    move-result v0

    .line 105
    if-nez v0, :cond_6

    .line 106
    .line 107
    goto :goto_0

    .line 108
    :cond_6
    const/4 v5, 0x4

    .line 109
    goto :goto_0

    .line 110
    :sswitch_7
    const-string v2, "complete"

    .line 111
    .line 112
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 113
    .line 114
    .line 115
    move-result v0

    .line 116
    if-nez v0, :cond_7

    .line 117
    .line 118
    goto :goto_0

    .line 119
    :cond_7
    const/4 v5, 0x3

    .line 120
    goto :goto_0

    .line 121
    :sswitch_8
    const-string v2, "forward"

    .line 122
    .line 123
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 124
    .line 125
    .line 126
    move-result v0

    .line 127
    if-nez v0, :cond_8

    .line 128
    .line 129
    goto :goto_0

    .line 130
    :cond_8
    move v5, v3

    .line 131
    goto :goto_0

    .line 132
    :sswitch_9
    const-string v2, "prepared"

    .line 133
    .line 134
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 135
    .line 136
    .line 137
    move-result v0

    .line 138
    if-nez v0, :cond_9

    .line 139
    .line 140
    goto :goto_0

    .line 141
    :cond_9
    const/4 v5, 0x1

    .line 142
    goto :goto_0

    .line 143
    :sswitch_a
    const-string v2, "cancel"

    .line 144
    .line 145
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 146
    .line 147
    .line 148
    move-result v0

    .line 149
    if-nez v0, :cond_a

    .line 150
    .line 151
    goto :goto_0

    .line 152
    :cond_a
    move v5, v4

    .line 153
    :goto_0
    packed-switch v5, :pswitch_data_0

    .line 154
    .line 155
    .line 156
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 157
    .line 158
    .line 159
    move-result-object p0

    .line 160
    throw p0

    .line 161
    :pswitch_0
    const-string v0, "file"

    .line 162
    .line 163
    filled-new-array {v1, v0}, [Ljava/lang/String;

    .line 164
    .line 165
    .line 166
    move-result-object v2

    .line 167
    filled-new-array {v1, v0}, [Ljava/lang/String;

    .line 168
    .line 169
    .line 170
    move-result-object v1

    .line 171
    invoke-static {p0, v2, v1}, Lcom/local/deepseekshell/s;->d(Lorg/json/JSONObject;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 172
    .line 173
    .line 174
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 175
    .line 176
    .line 177
    move-result-object p0

    .line 178
    const-string v0, "id"

    .line 179
    .line 180
    filled-new-array {v0}, [Ljava/lang/String;

    .line 181
    .line 182
    .line 183
    move-result-object v1

    .line 184
    filled-new-array {v0}, [Ljava/lang/String;

    .line 185
    .line 186
    .line 187
    move-result-object v2

    .line 188
    invoke-static {p0, v1, v2}, Lcom/local/deepseekshell/s;->d(Lorg/json/JSONObject;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 189
    .line 190
    .line 191
    const/16 v1, 0xc8

    .line 192
    .line 193
    invoke-static {p0, v0, v1}, Lcom/local/deepseekshell/s;->g(Lorg/json/JSONObject;Ljava/lang/String;I)V

    .line 194
    .line 195
    .line 196
    return-void

    .line 197
    :pswitch_1
    const-string v0, "seed"

    .line 198
    .line 199
    const-string v2, "original"

    .line 200
    .line 201
    filled-new-array {v1, v0, v2}, [Ljava/lang/String;

    .line 202
    .line 203
    .line 204
    move-result-object v5

    .line 205
    filled-new-array {v1}, [Ljava/lang/String;

    .line 206
    .line 207
    .line 208
    move-result-object v1

    .line 209
    invoke-static {p0, v5, v1}, Lcom/local/deepseekshell/s;->d(Lorg/json/JSONObject;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 210
    .line 211
    .line 212
    filled-new-array {v0, v2}, [Ljava/lang/String;

    .line 213
    .line 214
    .line 215
    move-result-object v0

    .line 216
    :goto_1
    if-ge v4, v3, :cond_c

    .line 217
    .line 218
    aget-object v1, v0, v4

    .line 219
    .line 220
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 221
    .line 222
    .line 223
    move-result v2

    .line 224
    if-eqz v2, :cond_b

    .line 225
    .line 226
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    .line 227
    .line 228
    .line 229
    move-result v2

    .line 230
    if-nez v2, :cond_b

    .line 231
    .line 232
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 233
    .line 234
    .line 235
    move-result-object v1

    .line 236
    invoke-static {v1}, Lcom/local/deepseekshell/s;->n(Lorg/json/JSONObject;)V

    .line 237
    .line 238
    .line 239
    :cond_b
    add-int/lit8 v4, v4, 0x1

    .line 240
    .line 241
    goto :goto_1

    .line 242
    :pswitch_2
    const-string v0, "parent"

    .line 243
    .line 244
    const-string v2, "requestId"

    .line 245
    .line 246
    filled-new-array {v1, v0, v2}, [Ljava/lang/String;

    .line 247
    .line 248
    .line 249
    move-result-object v3

    .line 250
    filled-new-array {v1, v0, v2}, [Ljava/lang/String;

    .line 251
    .line 252
    .line 253
    move-result-object v1

    .line 254
    invoke-static {p0, v3, v1}, Lcom/local/deepseekshell/s;->d(Lorg/json/JSONObject;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 255
    .line 256
    .line 257
    invoke-static {p0, v0}, Lcom/local/deepseekshell/s;->m(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 258
    .line 259
    .line 260
    invoke-static {p0, v2}, Lcom/local/deepseekshell/s;->m(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 261
    .line 262
    .line 263
    return-void

    .line 264
    :pswitch_3
    const-string v0, "revision"

    .line 265
    .line 266
    filled-new-array {v1, v0}, [Ljava/lang/String;

    .line 267
    .line 268
    .line 269
    move-result-object v2

    .line 270
    filled-new-array {v1, v0}, [Ljava/lang/String;

    .line 271
    .line 272
    .line 273
    move-result-object v1

    .line 274
    invoke-static {p0, v2, v1}, Lcom/local/deepseekshell/s;->d(Lorg/json/JSONObject;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 275
    .line 276
    .line 277
    invoke-static {p0, v0}, Lcom/local/deepseekshell/s;->m(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 278
    .line 279
    .line 280
    return-void

    .line 281
    :pswitch_4
    const-string v0, "template"

    .line 282
    .line 283
    filled-new-array {v1, v0}, [Ljava/lang/String;

    .line 284
    .line 285
    .line 286
    move-result-object v2

    .line 287
    filled-new-array {v1, v0}, [Ljava/lang/String;

    .line 288
    .line 289
    .line 290
    move-result-object v1

    .line 291
    invoke-static {p0, v2, v1}, Lcom/local/deepseekshell/s;->d(Lorg/json/JSONObject;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 292
    .line 293
    .line 294
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 295
    .line 296
    .line 297
    move-result-object p0

    .line 298
    invoke-static {p0}, Lcom/local/deepseekshell/s;->y(Lorg/json/JSONObject;)V

    .line 299
    .line 300
    .line 301
    return-void

    .line 302
    :pswitch_5
    const-string v0, "ok"

    .line 303
    .line 304
    filled-new-array {v1, v0}, [Ljava/lang/String;

    .line 305
    .line 306
    .line 307
    move-result-object v2

    .line 308
    filled-new-array {v1, v0}, [Ljava/lang/String;

    .line 309
    .line 310
    .line 311
    move-result-object v1

    .line 312
    invoke-static {p0, v2, v1}, Lcom/local/deepseekshell/s;->d(Lorg/json/JSONObject;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 313
    .line 314
    .line 315
    invoke-static {p0, v0}, Lcom/local/deepseekshell/s;->a(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 316
    .line 317
    .line 318
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    .line 319
    .line 320
    .line 321
    move-result p0

    .line 322
    if-eqz p0, :cond_d

    .line 323
    .line 324
    :cond_c
    return-void

    .line 325
    :cond_d
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 326
    .line 327
    .line 328
    move-result-object p0

    .line 329
    throw p0

    .line 330
    :pswitch_6
    filled-new-array {v1}, [Ljava/lang/String;

    .line 331
    .line 332
    .line 333
    move-result-object v0

    .line 334
    filled-new-array {v1}, [Ljava/lang/String;

    .line 335
    .line 336
    .line 337
    move-result-object v1

    .line 338
    invoke-static {p0, v0, v1}, Lcom/local/deepseekshell/s;->d(Lorg/json/JSONObject;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 339
    .line 340
    .line 341
    return-void

    .line 342
    nop

    .line 343
    :sswitch_data_0
    .sparse-switch
        -0x5185d186 -> :sswitch_a
        -0x4c446bc3 -> :sswitch_9
        -0x285c6d3b -> :sswitch_8
        -0x23bacec7 -> :sswitch_7
        -0x14584408 -> :sswitch_6
        0x6826e87 -> :sswitch_5
        0x1459492e -> :sswitch_4
        0x24f5bed6 -> :sswitch_3
        0x290745ce -> :sswitch_2
        0x3a874347 -> :sswitch_1
        0x5d389e60 -> :sswitch_0
    .end sparse-switch

    .line 344
    .line 345
    .line 346
    .line 347
    .line 348
    .line 349
    .line 350
    .line 351
    .line 352
    .line 353
    .line 354
    .line 355
    .line 356
    .line 357
    .line 358
    .line 359
    .line 360
    .line 361
    .line 362
    .line 363
    .line 364
    .line 365
    .line 366
    .line 367
    .line 368
    .line 369
    .line 370
    .line 371
    .line 372
    .line 373
    .line 374
    .line 375
    .line 376
    .line 377
    .line 378
    .line 379
    .line 380
    .line 381
    .line 382
    .line 383
    .line 384
    .line 385
    .line 386
    .line 387
    .line 388
    .line 389
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_6
        :pswitch_6
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_2
        :pswitch_2
        :pswitch_0
    .end packed-switch
.end method

.method private static s(Lorg/json/JSONObject;)V
    .locals 13

    .line 1
    const-string v11, "userResponseId"

    .line 2
    .line 3
    const-string v12, "request"

    .line 4
    .line 5
    const-string v0, "schema"

    .line 6
    .line 7
    const-string v1, "version"

    .line 8
    .line 9
    const-string v2, "identity"

    .line 10
    .line 11
    const-string v3, "allowLocal"

    .line 12
    .line 13
    const-string v4, "phase"

    .line 14
    .line 15
    const-string v5, "revision"

    .line 16
    .line 17
    const-string v6, "template"

    .line 18
    .line 19
    const-string v7, "file"

    .line 20
    .line 21
    const-string v8, "parent"

    .line 22
    .line 23
    const-string v9, "seedRequestId"

    .line 24
    .line 25
    const-string v10, "userRequestId"

    .line 26
    .line 27
    filled-new-array/range {v0 .. v12}, [Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    const-string v5, "phase"

    .line 32
    .line 33
    const-string v6, "revision"

    .line 34
    .line 35
    const-string v1, "schema"

    .line 36
    .line 37
    const-string v2, "version"

    .line 38
    .line 39
    const-string v3, "identity"

    .line 40
    .line 41
    const-string v4, "allowLocal"

    .line 42
    .line 43
    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v1

    .line 47
    invoke-static {p0, v0, v1}, Lcom/local/deepseekshell/s;->d(Lorg/json/JSONObject;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    const-string v0, "schema"

    .line 51
    .line 52
    const/16 v1, 0x14

    .line 53
    .line 54
    invoke-static {p0, v0, v1}, Lcom/local/deepseekshell/s;->x(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v0

    .line 58
    const-string v1, "dss.seed"

    .line 59
    .line 60
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 61
    .line 62
    .line 63
    move-result v0

    .line 64
    if-eqz v0, :cond_5

    .line 65
    .line 66
    const-string v0, "version"

    .line 67
    .line 68
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object v1

    .line 72
    instance-of v1, v1, Ljava/lang/Number;

    .line 73
    .line 74
    if-eqz v1, :cond_5

    .line 75
    .line 76
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    .line 77
    .line 78
    .line 79
    move-result-wide v0

    .line 80
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    .line 81
    .line 82
    cmpl-double v0, v0, v2

    .line 83
    .line 84
    if-nez v0, :cond_5

    .line 85
    .line 86
    const-string v0, "identity"

    .line 87
    .line 88
    invoke-static {p0, v0}, Lcom/local/deepseekshell/s;->c(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 89
    .line 90
    .line 91
    const-string v0, "allowLocal"

    .line 92
    .line 93
    invoke-static {p0, v0}, Lcom/local/deepseekshell/s;->a(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 94
    .line 95
    .line 96
    const-string v0, "forwarding"

    .line 97
    .line 98
    const-string v1, "done"

    .line 99
    .line 100
    const-string v2, "preparing"

    .line 101
    .line 102
    const-string v3, "seeding"

    .line 103
    .line 104
    const-string v4, "ready"

    .line 105
    .line 106
    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object v0

    .line 110
    const-string v1, "phase"

    .line 111
    .line 112
    invoke-static {p0, v1, v0}, Lcom/local/deepseekshell/s;->j(Lorg/json/JSONObject;Ljava/lang/String;[Ljava/lang/String;)V

    .line 113
    .line 114
    .line 115
    const-string v0, "revision"

    .line 116
    .line 117
    invoke-static {p0, v0}, Lcom/local/deepseekshell/s;->m(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 118
    .line 119
    .line 120
    const-string v0, "template"

    .line 121
    .line 122
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 123
    .line 124
    .line 125
    move-result v1

    .line 126
    if-eqz v1, :cond_0

    .line 127
    .line 128
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    .line 129
    .line 130
    .line 131
    move-result v1

    .line 132
    if-nez v1, :cond_0

    .line 133
    .line 134
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 135
    .line 136
    .line 137
    move-result-object v0

    .line 138
    invoke-static {v0}, Lcom/local/deepseekshell/s;->y(Lorg/json/JSONObject;)V

    .line 139
    .line 140
    .line 141
    :cond_0
    const-string v0, "file"

    .line 142
    .line 143
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 144
    .line 145
    .line 146
    move-result v1

    .line 147
    if-eqz v1, :cond_1

    .line 148
    .line 149
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    .line 150
    .line 151
    .line 152
    move-result v1

    .line 153
    if-nez v1, :cond_1

    .line 154
    .line 155
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 156
    .line 157
    .line 158
    move-result-object v0

    .line 159
    const-string v1, "id"

    .line 160
    .line 161
    filled-new-array {v1}, [Ljava/lang/String;

    .line 162
    .line 163
    .line 164
    move-result-object v2

    .line 165
    filled-new-array {v1}, [Ljava/lang/String;

    .line 166
    .line 167
    .line 168
    move-result-object v3

    .line 169
    invoke-static {v0, v2, v3}, Lcom/local/deepseekshell/s;->d(Lorg/json/JSONObject;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 170
    .line 171
    .line 172
    const/16 v2, 0xc8

    .line 173
    .line 174
    invoke-static {v0, v1, v2}, Lcom/local/deepseekshell/s;->g(Lorg/json/JSONObject;Ljava/lang/String;I)V

    .line 175
    .line 176
    .line 177
    :cond_1
    const-string v0, "userRequestId"

    .line 178
    .line 179
    const-string v1, "userResponseId"

    .line 180
    .line 181
    const-string v2, "parent"

    .line 182
    .line 183
    const-string v3, "seedRequestId"

    .line 184
    .line 185
    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    .line 186
    .line 187
    .line 188
    move-result-object v0

    .line 189
    const/4 v1, 0x0

    .line 190
    :goto_0
    const/4 v2, 0x4

    .line 191
    if-ge v1, v2, :cond_3

    .line 192
    .line 193
    aget-object v2, v0, v1

    .line 194
    .line 195
    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 196
    .line 197
    .line 198
    move-result v3

    .line 199
    if-eqz v3, :cond_2

    .line 200
    .line 201
    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    .line 202
    .line 203
    .line 204
    move-result v3

    .line 205
    if-nez v3, :cond_2

    .line 206
    .line 207
    invoke-static {p0, v2}, Lcom/local/deepseekshell/s;->m(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 208
    .line 209
    .line 210
    :cond_2
    add-int/lit8 v1, v1, 0x1

    .line 211
    .line 212
    goto :goto_0

    .line 213
    :cond_3
    const-string v0, "request"

    .line 214
    .line 215
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 216
    .line 217
    .line 218
    move-result v1

    .line 219
    if-eqz v1, :cond_4

    .line 220
    .line 221
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    .line 222
    .line 223
    .line 224
    move-result v1

    .line 225
    if-nez v1, :cond_4

    .line 226
    .line 227
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 228
    .line 229
    .line 230
    move-result-object p0

    .line 231
    invoke-static {p0}, Lcom/local/deepseekshell/s;->l(Lorg/json/JSONObject;)V

    .line 232
    .line 233
    .line 234
    :cond_4
    return-void

    .line 235
    :cond_5
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 236
    .line 237
    .line 238
    move-result-object p0

    .line 239
    throw p0
.end method

.method private static t(Lorg/json/JSONObject;Z)V
    .locals 6

    .line 1
    const-string v0, "checkpoint"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const/4 v2, 0x0

    .line 8
    const/4 v3, 0x1

    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    if-nez v1, :cond_0

    .line 16
    .line 17
    move v1, v3

    .line 18
    goto :goto_0

    .line 19
    :cond_0
    move v1, v2

    .line 20
    :goto_0
    const-string v4, "record"

    .line 21
    .line 22
    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 23
    .line 24
    .line 25
    move-result v5

    .line 26
    if-eqz v5, :cond_1

    .line 27
    .line 28
    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    .line 29
    .line 30
    .line 31
    move-result v5

    .line 32
    if-nez v5, :cond_1

    .line 33
    .line 34
    move v2, v3

    .line 35
    :cond_1
    if-eqz v1, :cond_2

    .line 36
    .line 37
    if-nez v2, :cond_3

    .line 38
    .line 39
    :cond_2
    if-eqz p1, :cond_4

    .line 40
    .line 41
    if-nez v1, :cond_4

    .line 42
    .line 43
    if-eqz v2, :cond_3

    .line 44
    .line 45
    goto :goto_1

    .line 46
    :cond_3
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    throw p0

    .line 51
    :cond_4
    :goto_1
    if-eqz v1, :cond_5

    .line 52
    .line 53
    invoke-static {p0, v0}, Lcom/local/deepseekshell/s;->q(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    :cond_5
    if-eqz v2, :cond_6

    .line 57
    .line 58
    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    invoke-static {p0}, Lcom/local/deepseekshell/s;->s(Lorg/json/JSONObject;)V

    .line 63
    .line 64
    .line 65
    :cond_6
    return-void
.end method

.method public static u(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 13

    .line 1
    invoke-static {p0}, Lcom/local/deepseekshell/s;->k(Ljava/lang/String;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_11

    .line 6
    .line 7
    if-eqz p1, :cond_11

    .line 8
    .line 9
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 14
    .line 15
    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    array-length v0, v0

    .line 20
    const/high16 v1, 0x200000

    .line 21
    .line 22
    if-gt v0, v1, :cond_10

    .line 23
    .line 24
    new-instance v0, Lorg/json/JSONObject;

    .line 25
    .line 26
    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 30
    .line 31
    .line 32
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    .line 33
    .line 34
    .line 35
    move-result v1

    .line 36
    const/4 v2, 0x1

    .line 37
    const/4 v3, 0x0

    .line 38
    const/4 v4, -0x1

    .line 39
    sparse-switch v1, :sswitch_data_0

    .line 40
    .line 41
    .line 42
    goto/16 :goto_0

    .line 43
    .line 44
    :sswitch_0
    const-string v1, "stream.close"

    .line 45
    .line 46
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 47
    .line 48
    .line 49
    move-result p0

    .line 50
    if-nez p0, :cond_0

    .line 51
    .line 52
    goto/16 :goto_0

    .line 53
    .line 54
    :cond_0
    const/16 v4, 0x8

    .line 55
    .line 56
    goto/16 :goto_0

    .line 57
    .line 58
    :sswitch_1
    const-string v1, "stream.step"

    .line 59
    .line 60
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 61
    .line 62
    .line 63
    move-result p0

    .line 64
    if-nez p0, :cond_1

    .line 65
    .line 66
    goto :goto_0

    .line 67
    :cond_1
    const/4 v4, 0x7

    .line 68
    goto :goto_0

    .line 69
    :sswitch_2
    const-string v1, "stream.open"

    .line 70
    .line 71
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 72
    .line 73
    .line 74
    move-result p0

    .line 75
    if-nez p0, :cond_2

    .line 76
    .line 77
    goto :goto_0

    .line 78
    :cond_2
    const/4 v4, 0x6

    .line 79
    goto :goto_0

    .line 80
    :sswitch_3
    const-string v1, "seed.close"

    .line 81
    .line 82
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 83
    .line 84
    .line 85
    move-result p0

    .line 86
    if-nez p0, :cond_3

    .line 87
    .line 88
    goto :goto_0

    .line 89
    :cond_3
    const/4 v4, 0x5

    .line 90
    goto :goto_0

    .line 91
    :sswitch_4
    const-string v1, "seed.step"

    .line 92
    .line 93
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 94
    .line 95
    .line 96
    move-result p0

    .line 97
    if-nez p0, :cond_4

    .line 98
    .line 99
    goto :goto_0

    .line 100
    :cond_4
    const/4 v4, 0x4

    .line 101
    goto :goto_0

    .line 102
    :sswitch_5
    const-string v1, "seed.open"

    .line 103
    .line 104
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 105
    .line 106
    .line 107
    move-result p0

    .line 108
    if-nez p0, :cond_5

    .line 109
    .line 110
    goto :goto_0

    .line 111
    :cond_5
    const/4 v4, 0x3

    .line 112
    goto :goto_0

    .line 113
    :sswitch_6
    const-string v1, "history.receipt"

    .line 114
    .line 115
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 116
    .line 117
    .line 118
    move-result p0

    .line 119
    if-nez p0, :cond_6

    .line 120
    .line 121
    goto :goto_0

    .line 122
    :cond_6
    const/4 v4, 0x2

    .line 123
    goto :goto_0

    .line 124
    :sswitch_7
    const-string v1, "history.project"

    .line 125
    .line 126
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 127
    .line 128
    .line 129
    move-result p0

    .line 130
    if-nez p0, :cond_7

    .line 131
    .line 132
    goto :goto_0

    .line 133
    :cond_7
    move v4, v2

    .line 134
    goto :goto_0

    .line 135
    :sswitch_8
    const-string v1, "core.capabilities"

    .line 136
    .line 137
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 138
    .line 139
    .line 140
    move-result p0

    .line 141
    if-nez p0, :cond_8

    .line 142
    .line 143
    goto :goto_0

    .line 144
    :cond_8
    move v4, v3

    .line 145
    :goto_0
    const-string p0, "messages"

    .line 146
    .line 147
    const-string v1, "checkpoint"

    .line 148
    .line 149
    const-string v5, "retention"

    .line 150
    .line 151
    const-string v6, "idempotency_key"

    .line 152
    .line 153
    const-string v7, "seq"

    .line 154
    .line 155
    const-string v8, "core_id"

    .line 156
    .line 157
    packed-switch v4, :pswitch_data_0

    .line 158
    .line 159
    .line 160
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 161
    .line 162
    .line 163
    move-result-object p0

    .line 164
    throw p0

    .line 165
    :pswitch_0
    invoke-static {v0, v2}, Lcom/local/deepseekshell/s;->w(Lorg/json/JSONObject;Z)V

    .line 166
    .line 167
    .line 168
    return-object p1

    .line 169
    :pswitch_1
    invoke-static {v0, v3}, Lcom/local/deepseekshell/s;->w(Lorg/json/JSONObject;Z)V

    .line 170
    .line 171
    .line 172
    return-object p1

    .line 173
    :pswitch_2
    const-string p0, "mode"

    .line 174
    .line 175
    const-string v1, "initial"

    .line 176
    .line 177
    filled-new-array {v6, p0, v5, v1}, [Ljava/lang/String;

    .line 178
    .line 179
    .line 180
    move-result-object v2

    .line 181
    filled-new-array {v6, p0, v5}, [Ljava/lang/String;

    .line 182
    .line 183
    .line 184
    move-result-object v3

    .line 185
    invoke-static {v0, v2, v3}, Lcom/local/deepseekshell/s;->d(Lorg/json/JSONObject;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 186
    .line 187
    .line 188
    invoke-static {v0, v6}, Lcom/local/deepseekshell/s;->z(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 189
    .line 190
    .line 191
    const-string v2, "official"

    .line 192
    .line 193
    const-string v3, "api"

    .line 194
    .line 195
    filled-new-array {v2, v3}, [Ljava/lang/String;

    .line 196
    .line 197
    .line 198
    move-result-object v2

    .line 199
    invoke-static {v0, p0, v2}, Lcom/local/deepseekshell/s;->j(Lorg/json/JSONObject;Ljava/lang/String;[Ljava/lang/String;)V

    .line 200
    .line 201
    .line 202
    invoke-static {v0, v5}, Lcom/local/deepseekshell/s;->a(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 203
    .line 204
    .line 205
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 206
    .line 207
    .line 208
    move-result p0

    .line 209
    if-eqz p0, :cond_f

    .line 210
    .line 211
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 212
    .line 213
    .line 214
    move-result-object p0

    .line 215
    invoke-static {p0}, Lcom/local/deepseekshell/s;->h(Lorg/json/JSONObject;)V

    .line 216
    .line 217
    .line 218
    return-object p1

    .line 219
    :pswitch_3
    filled-new-array {v8, v7}, [Ljava/lang/String;

    .line 220
    .line 221
    .line 222
    move-result-object p0

    .line 223
    filled-new-array {v8, v7}, [Ljava/lang/String;

    .line 224
    .line 225
    .line 226
    move-result-object v1

    .line 227
    invoke-static {v0, p0, v1}, Lcom/local/deepseekshell/s;->d(Lorg/json/JSONObject;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 228
    .line 229
    .line 230
    invoke-static {v0, v8}, Lcom/local/deepseekshell/s;->z(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 231
    .line 232
    .line 233
    invoke-static {v0, v7}, Lcom/local/deepseekshell/s;->m(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 234
    .line 235
    .line 236
    return-object p1

    .line 237
    :pswitch_4
    const-string p0, "event"

    .line 238
    .line 239
    filled-new-array {v8, v7, p0}, [Ljava/lang/String;

    .line 240
    .line 241
    .line 242
    move-result-object v1

    .line 243
    filled-new-array {v8, v7, p0}, [Ljava/lang/String;

    .line 244
    .line 245
    .line 246
    move-result-object v2

    .line 247
    invoke-static {v0, v1, v2}, Lcom/local/deepseekshell/s;->d(Lorg/json/JSONObject;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 248
    .line 249
    .line 250
    invoke-static {v0, v8}, Lcom/local/deepseekshell/s;->z(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 251
    .line 252
    .line 253
    invoke-static {v0, v7}, Lcom/local/deepseekshell/s;->m(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 254
    .line 255
    .line 256
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 257
    .line 258
    .line 259
    move-result-object p0

    .line 260
    invoke-static {p0}, Lcom/local/deepseekshell/s;->r(Lorg/json/JSONObject;)V

    .line 261
    .line 262
    .line 263
    return-object p1

    .line 264
    :pswitch_5
    const-string v11, "record"

    .line 265
    .line 266
    const-string v12, "checkpoint"

    .line 267
    .line 268
    const-string v7, "idempotency_key"

    .line 269
    .line 270
    const-string v8, "identity"

    .line 271
    .line 272
    const-string v9, "allow_local"

    .line 273
    .line 274
    const-string v10, "request"

    .line 275
    .line 276
    filled-new-array/range {v7 .. v12}, [Ljava/lang/String;

    .line 277
    .line 278
    .line 279
    move-result-object p0

    .line 280
    const-string v1, "identity"

    .line 281
    .line 282
    const-string v2, "allow_local"

    .line 283
    .line 284
    filled-new-array {v6, v1, v2}, [Ljava/lang/String;

    .line 285
    .line 286
    .line 287
    move-result-object v4

    .line 288
    invoke-static {v0, p0, v4}, Lcom/local/deepseekshell/s;->d(Lorg/json/JSONObject;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 289
    .line 290
    .line 291
    invoke-static {v0, v6}, Lcom/local/deepseekshell/s;->z(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 292
    .line 293
    .line 294
    invoke-static {v0, v1}, Lcom/local/deepseekshell/s;->c(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 295
    .line 296
    .line 297
    invoke-static {v0, v2}, Lcom/local/deepseekshell/s;->a(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 298
    .line 299
    .line 300
    const-string p0, "request"

    .line 301
    .line 302
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 303
    .line 304
    .line 305
    move-result v1

    .line 306
    if-eqz v1, :cond_9

    .line 307
    .line 308
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 309
    .line 310
    .line 311
    move-result-object p0

    .line 312
    invoke-static {p0}, Lcom/local/deepseekshell/s;->l(Lorg/json/JSONObject;)V

    .line 313
    .line 314
    .line 315
    :cond_9
    invoke-static {v0, v3}, Lcom/local/deepseekshell/s;->t(Lorg/json/JSONObject;Z)V

    .line 316
    .line 317
    .line 318
    return-object p1

    .line 319
    :pswitch_6
    const-string v3, "record"

    .line 320
    .line 321
    const-string v4, "original"

    .line 322
    .line 323
    filled-new-array {v3, v1, p0, v4}, [Ljava/lang/String;

    .line 324
    .line 325
    .line 326
    move-result-object v1

    .line 327
    filled-new-array {p0}, [Ljava/lang/String;

    .line 328
    .line 329
    .line 330
    move-result-object v3

    .line 331
    invoke-static {v0, v1, v3}, Lcom/local/deepseekshell/s;->d(Lorg/json/JSONObject;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 332
    .line 333
    .line 334
    invoke-static {v0, v2}, Lcom/local/deepseekshell/s;->t(Lorg/json/JSONObject;Z)V

    .line 335
    .line 336
    .line 337
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 338
    .line 339
    .line 340
    move-result-object p0

    .line 341
    invoke-static {p0}, Lcom/local/deepseekshell/s;->f(Lorg/json/JSONArray;)V

    .line 342
    .line 343
    .line 344
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 345
    .line 346
    .line 347
    move-result p0

    .line 348
    if-eqz p0, :cond_f

    .line 349
    .line 350
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 351
    .line 352
    .line 353
    move-result-object p0

    .line 354
    invoke-static {p0}, Lcom/local/deepseekshell/s;->l(Lorg/json/JSONObject;)V

    .line 355
    .line 356
    .line 357
    return-object p1

    .line 358
    :pswitch_7
    const-string v10, "retention"

    .line 359
    .line 360
    const-string v11, "retentions"

    .line 361
    .line 362
    const-string v6, "record"

    .line 363
    .line 364
    const-string v7, "checkpoint"

    .line 365
    .line 366
    const-string v8, "messages"

    .line 367
    .line 368
    const-string v9, "current_message_id"

    .line 369
    .line 370
    filled-new-array/range {v6 .. v11}, [Ljava/lang/String;

    .line 371
    .line 372
    .line 373
    move-result-object v2

    .line 374
    filled-new-array {p0}, [Ljava/lang/String;

    .line 375
    .line 376
    .line 377
    move-result-object v4

    .line 378
    invoke-static {v0, v2, v4}, Lcom/local/deepseekshell/s;->d(Lorg/json/JSONObject;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 379
    .line 380
    .line 381
    invoke-static {v0, v3}, Lcom/local/deepseekshell/s;->t(Lorg/json/JSONObject;Z)V

    .line 382
    .line 383
    .line 384
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 385
    .line 386
    .line 387
    move-result-object p0

    .line 388
    invoke-static {p0}, Lcom/local/deepseekshell/s;->f(Lorg/json/JSONArray;)V

    .line 389
    .line 390
    .line 391
    const-string p0, "current_message_id"

    .line 392
    .line 393
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 394
    .line 395
    .line 396
    move-result v2

    .line 397
    if-eqz v2, :cond_a

    .line 398
    .line 399
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    .line 400
    .line 401
    .line 402
    move-result v2

    .line 403
    if-nez v2, :cond_a

    .line 404
    .line 405
    invoke-static {v0, p0}, Lcom/local/deepseekshell/s;->m(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 406
    .line 407
    .line 408
    :cond_a
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 409
    .line 410
    .line 411
    move-result p0

    .line 412
    if-eqz p0, :cond_b

    .line 413
    .line 414
    invoke-static {v0, v5}, Lcom/local/deepseekshell/s;->a(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 415
    .line 416
    .line 417
    :cond_b
    const-string p0, "retentions"

    .line 418
    .line 419
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 420
    .line 421
    .line 422
    move-result v2

    .line 423
    if-eqz v2, :cond_f

    .line 424
    .line 425
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 426
    .line 427
    .line 428
    move-result-object p0

    .line 429
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    .line 430
    .line 431
    .line 432
    move-result v0

    .line 433
    const/16 v2, 0x10

    .line 434
    .line 435
    if-gt v0, v2, :cond_e

    .line 436
    .line 437
    :goto_1
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    .line 438
    .line 439
    .line 440
    move-result v0

    .line 441
    if-ge v3, v0, :cond_f

    .line 442
    .line 443
    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    .line 444
    .line 445
    .line 446
    move-result-object v0

    .line 447
    const-string v2, "message_id"

    .line 448
    .line 449
    const-string v4, "state"

    .line 450
    .line 451
    filled-new-array {v2, v4, v1}, [Ljava/lang/String;

    .line 452
    .line 453
    .line 454
    move-result-object v5

    .line 455
    filled-new-array {v2}, [Ljava/lang/String;

    .line 456
    .line 457
    .line 458
    move-result-object v6

    .line 459
    invoke-static {v0, v5, v6}, Lcom/local/deepseekshell/s;->d(Lorg/json/JSONObject;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 460
    .line 461
    .line 462
    invoke-static {v0, v2}, Lcom/local/deepseekshell/s;->m(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 463
    .line 464
    .line 465
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 466
    .line 467
    .line 468
    move-result v2

    .line 469
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 470
    .line 471
    .line 472
    move-result v5

    .line 473
    if-eq v2, v5, :cond_d

    .line 474
    .line 475
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 476
    .line 477
    .line 478
    move-result v2

    .line 479
    if-eqz v2, :cond_c

    .line 480
    .line 481
    invoke-static {v0, v1}, Lcom/local/deepseekshell/s;->q(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 482
    .line 483
    .line 484
    goto :goto_2

    .line 485
    :cond_c
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 486
    .line 487
    .line 488
    move-result-object v0

    .line 489
    invoke-static {v0}, Lcom/local/deepseekshell/s;->o(Lorg/json/JSONObject;)V

    .line 490
    .line 491
    .line 492
    :goto_2
    add-int/lit8 v3, v3, 0x1

    .line 493
    .line 494
    goto :goto_1

    .line 495
    :cond_d
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 496
    .line 497
    .line 498
    move-result-object p0

    .line 499
    throw p0

    .line 500
    :cond_e
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 501
    .line 502
    .line 503
    move-result-object p0

    .line 504
    throw p0

    .line 505
    :cond_f
    return-object p1

    .line 506
    :pswitch_8
    new-array p0, v3, [Ljava/lang/String;

    .line 507
    .line 508
    new-array v1, v3, [Ljava/lang/String;

    .line 509
    .line 510
    invoke-static {v0, p0, v1}, Lcom/local/deepseekshell/s;->d(Lorg/json/JSONObject;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 511
    .line 512
    .line 513
    return-object p1

    .line 514
    :cond_10
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 515
    .line 516
    .line 517
    move-result-object p0

    .line 518
    throw p0

    .line 519
    :cond_11
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 520
    .line 521
    .line 522
    move-result-object p0

    .line 523
    throw p0

    .line 524
    nop

    .line 525
    :sswitch_data_0
    .sparse-switch
        -0x5cf9da5b -> :sswitch_8
        -0x354d9441 -> :sswitch_7
        0x1da492de -> :sswitch_6
        0x22caefa7 -> :sswitch_5
        0x22ccd029 -> :sswitch_4
        0x35e8403b -> :sswitch_3
        0x5e4cbff8 -> :sswitch_2
        0x5e4ea07a -> :sswitch_1
        0x6aa07a0a -> :sswitch_0
    .end sparse-switch

    .line 526
    .line 527
    .line 528
    .line 529
    .line 530
    .line 531
    .line 532
    .line 533
    .line 534
    .line 535
    .line 536
    .line 537
    .line 538
    .line 539
    .line 540
    .line 541
    .line 542
    .line 543
    .line 544
    .line 545
    .line 546
    .line 547
    .line 548
    .line 549
    .line 550
    .line 551
    .line 552
    .line 553
    .line 554
    .line 555
    .line 556
    .line 557
    .line 558
    .line 559
    .line 560
    .line 561
    .line 562
    .line 563
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static v(Lorg/json/JSONObject;)V
    .locals 4

    .line 1
    const-string v0, "text"

    .line 2
    .line 3
    const-string v1, "reasoning"

    .line 4
    .line 5
    filled-new-array {v0, v1}, [Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v2

    .line 9
    filled-new-array {v0, v1}, [Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v3

    .line 13
    invoke-static {p0, v2, v3}, Lcom/local/deepseekshell/s;->d(Lorg/json/JSONObject;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    const/high16 v2, 0x40000

    .line 17
    .line 18
    invoke-static {p0, v0, v2}, Lcom/local/deepseekshell/s;->x(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 23
    .line 24
    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    array-length v0, v0

    .line 29
    invoke-static {p0, v1, v2}, Lcom/local/deepseekshell/s;->x(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    invoke-virtual {p0, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    array-length p0, p0

    .line 38
    add-int/2addr v0, p0

    .line 39
    if-gt v0, v2, :cond_0

    .line 40
    .line 41
    return-void

    .line 42
    :cond_0
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    throw p0
.end method

.method private static w(Lorg/json/JSONObject;Z)V
    .locals 8

    .line 1
    const/4 v0, 0x3

    .line 2
    const-string v1, "event"

    .line 3
    .line 4
    const/4 v2, 0x1

    .line 5
    const/4 v3, 0x0

    .line 6
    const/4 v4, 0x2

    .line 7
    const-string v5, "seq"

    .line 8
    .line 9
    const-string v6, "core_id"

    .line 10
    .line 11
    if-eqz p1, :cond_0

    .line 12
    .line 13
    new-array v7, v4, [Ljava/lang/String;

    .line 14
    .line 15
    aput-object v6, v7, v3

    .line 16
    .line 17
    aput-object v5, v7, v2

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-array v7, v0, [Ljava/lang/String;

    .line 21
    .line 22
    aput-object v6, v7, v3

    .line 23
    .line 24
    aput-object v5, v7, v2

    .line 25
    .line 26
    aput-object v1, v7, v4

    .line 27
    .line 28
    :goto_0
    if-eqz p1, :cond_1

    .line 29
    .line 30
    new-array v0, v4, [Ljava/lang/String;

    .line 31
    .line 32
    aput-object v6, v0, v3

    .line 33
    .line 34
    aput-object v5, v0, v2

    .line 35
    .line 36
    goto :goto_1

    .line 37
    :cond_1
    new-array v0, v0, [Ljava/lang/String;

    .line 38
    .line 39
    aput-object v6, v0, v3

    .line 40
    .line 41
    aput-object v5, v0, v2

    .line 42
    .line 43
    aput-object v1, v0, v4

    .line 44
    .line 45
    :goto_1
    invoke-static {p0, v7, v0}, Lcom/local/deepseekshell/s;->d(Lorg/json/JSONObject;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    invoke-static {p0, v6}, Lcom/local/deepseekshell/s;->z(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    invoke-static {p0, v5}, Lcom/local/deepseekshell/s;->m(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    if-eqz p1, :cond_2

    .line 55
    .line 56
    return-void

    .line 57
    :cond_2
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    const/16 p1, 0x10

    .line 62
    .line 63
    const-string v0, "type"

    .line 64
    .line 65
    invoke-static {p0, v0, p1}, Lcom/local/deepseekshell/s;->x(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object p1

    .line 69
    const-string v1, "chunk"

    .line 70
    .line 71
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 72
    .line 73
    .line 74
    move-result p1

    .line 75
    if-eqz p1, :cond_3

    .line 76
    .line 77
    const-string p1, "text"

    .line 78
    .line 79
    filled-new-array {v0, p1}, [Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object v1

    .line 83
    filled-new-array {v0, p1}, [Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    invoke-static {p0, v1, v0}, Lcom/local/deepseekshell/s;->d(Lorg/json/JSONObject;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 88
    .line 89
    .line 90
    const/16 v0, 0x4000

    .line 91
    .line 92
    invoke-static {p0, p1, v0}, Lcom/local/deepseekshell/s;->x(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    return-void

    .line 96
    :cond_3
    filled-new-array {v0}, [Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object p1

    .line 100
    filled-new-array {v0}, [Ljava/lang/String;

    .line 101
    .line 102
    .line 103
    move-result-object v1

    .line 104
    invoke-static {p0, p1, v1}, Lcom/local/deepseekshell/s;->d(Lorg/json/JSONObject;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 105
    .line 106
    .line 107
    const-string p1, "end"

    .line 108
    .line 109
    const-string v1, "cancel"

    .line 110
    .line 111
    filled-new-array {p1, v1}, [Ljava/lang/String;

    .line 112
    .line 113
    .line 114
    move-result-object p1

    .line 115
    invoke-static {p0, v0, p1}, Lcom/local/deepseekshell/s;->j(Lorg/json/JSONObject;Ljava/lang/String;[Ljava/lang/String;)V

    .line 116
    .line 117
    .line 118
    return-void
.end method

.method private static x(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 1
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    instance-of p1, p0, Ljava/lang/String;

    .line 6
    .line 7
    if-eqz p1, :cond_4

    .line 8
    .line 9
    check-cast p0, Ljava/lang/String;

    .line 10
    .line 11
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 12
    .line 13
    invoke-virtual {p0, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    array-length p1, p1

    .line 18
    if-gt p1, p2, :cond_4

    .line 19
    .line 20
    const/4 p1, 0x0

    .line 21
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 22
    .line 23
    .line 24
    move-result p2

    .line 25
    if-ge p1, p2, :cond_3

    .line 26
    .line 27
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    .line 28
    .line 29
    .line 30
    move-result p2

    .line 31
    invoke-static {p2}, Ljava/lang/Character;->isHighSurrogate(C)Z

    .line 32
    .line 33
    .line 34
    move-result v0

    .line 35
    if-eqz v0, :cond_1

    .line 36
    .line 37
    add-int/lit8 p1, p1, 0x1

    .line 38
    .line 39
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 40
    .line 41
    .line 42
    move-result p2

    .line 43
    if-ge p1, p2, :cond_0

    .line 44
    .line 45
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    .line 46
    .line 47
    .line 48
    move-result p2

    .line 49
    invoke-static {p2}, Ljava/lang/Character;->isLowSurrogate(C)Z

    .line 50
    .line 51
    .line 52
    move-result p2

    .line 53
    if-eqz p2, :cond_0

    .line 54
    .line 55
    goto :goto_1

    .line 56
    :cond_0
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 57
    .line 58
    .line 59
    move-result-object p0

    .line 60
    throw p0

    .line 61
    :cond_1
    invoke-static {p2}, Ljava/lang/Character;->isLowSurrogate(C)Z

    .line 62
    .line 63
    .line 64
    move-result p2

    .line 65
    if-nez p2, :cond_2

    .line 66
    .line 67
    :goto_1
    add-int/lit8 p1, p1, 0x1

    .line 68
    .line 69
    goto :goto_0

    .line 70
    :cond_2
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 71
    .line 72
    .line 73
    move-result-object p0

    .line 74
    throw p0

    .line 75
    :cond_3
    return-object p0

    .line 76
    :cond_4
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 77
    .line 78
    .line 79
    move-result-object p0

    .line 80
    throw p0
.end method

.method private static y(Lorg/json/JSONObject;)V
    .locals 4

    .line 1
    const/16 v0, 0x14

    .line 2
    .line 3
    const-string v1, "source"

    .line 4
    .line 5
    invoke-static {p0, v1, v0}, Lcom/local/deepseekshell/s;->x(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    const-string v2, "server"

    .line 10
    .line 11
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    const-string v3, "revision"

    .line 16
    .line 17
    if-eqz v2, :cond_0

    .line 18
    .line 19
    const-string v0, "deliveryId"

    .line 20
    .line 21
    filled-new-array {v1, v3, v0}, [Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    filled-new-array {v1, v3, v0}, [Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    invoke-static {p0, v2, v1}, Lcom/local/deepseekshell/s;->d(Lorg/json/JSONObject;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    invoke-static {p0, v3}, Lcom/local/deepseekshell/s;->c(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    invoke-static {p0, v0}, Lcom/local/deepseekshell/s;->z(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    return-void

    .line 39
    :cond_0
    const-string v2, "local-preset"

    .line 40
    .line 41
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 42
    .line 43
    .line 44
    move-result v0

    .line 45
    if-eqz v0, :cond_2

    .line 46
    .line 47
    const-string v0, "presetId"

    .line 48
    .line 49
    filled-new-array {v1, v3, v0}, [Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v2

    .line 53
    filled-new-array {v1, v3, v0}, [Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v1

    .line 57
    invoke-static {p0, v2, v1}, Lcom/local/deepseekshell/s;->d(Lorg/json/JSONObject;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    const/16 v1, 0x46

    .line 61
    .line 62
    invoke-static {p0, v3, v1}, Lcom/local/deepseekshell/s;->x(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v1

    .line 66
    const-string v2, "local:[a-f0-9]{64}"

    .line 67
    .line 68
    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 69
    .line 70
    .line 71
    move-result v1

    .line 72
    if-eqz v1, :cond_1

    .line 73
    .line 74
    invoke-static {p0, v0}, Lcom/local/deepseekshell/s;->z(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 75
    .line 76
    .line 77
    return-void

    .line 78
    :cond_1
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 79
    .line 80
    .line 81
    move-result-object p0

    .line 82
    throw p0

    .line 83
    :cond_2
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 84
    .line 85
    .line 86
    move-result-object p0

    .line 87
    throw p0
.end method

.method private static z(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1

    .line 1
    const/16 v0, 0x24

    .line 2
    .line 3
    invoke-static {p0, p1, v0}, Lcom/local/deepseekshell/s;->x(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    const-string p1, "[a-f0-9]{8}(-[a-f0-9]{4}){3}-[a-f0-9]{12}"

    .line 8
    .line 9
    invoke-virtual {p0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    if-eqz p0, :cond_0

    .line 14
    .line 15
    return-void

    .line 16
    :cond_0
    invoke-static {}, Lcom/local/deepseekshell/s;->i()Ljava/io/IOException;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    throw p0
.end method
