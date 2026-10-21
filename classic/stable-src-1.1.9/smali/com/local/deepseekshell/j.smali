.class final Lcom/local/deepseekshell/j;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field static final a:[Ljava/lang/String;

.field static final b:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 1
    const-string v4, "composer"

    .line 2
    .line 3
    const-string v5, "footer"

    .line 4
    .line 5
    const-string v0, "user"

    .line 6
    .line 7
    const-string v1, "thinkingControl"

    .line 8
    .line 9
    const-string v2, "thinking"

    .line 10
    .line 11
    const-string v3, "assistant"

    .line 12
    .line 13
    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    sput-object v0, Lcom/local/deepseekshell/j;->a:[Ljava/lang/String;

    .line 18
    .line 19
    const-string v5, "\u8f93\u5165\u6846"

    .line 20
    .line 21
    const-string v6, "\u5e95\u90e8\u63d0\u793a"

    .line 22
    .line 23
    const-string v1, "\u7528\u6237\u6d88\u606f"

    .line 24
    .line 25
    const-string v2, "\u601d\u8003\u6807\u9898"

    .line 26
    .line 27
    const-string v3, "\u601d\u8003\u6b63\u6587"

    .line 28
    .line 29
    const-string v4, "\u56de\u590d\u6b63\u6587"

    .line 30
    .line 31
    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    sput-object v0, Lcom/local/deepseekshell/j;->b:[Ljava/lang/String;

    .line 36
    .line 37
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static a(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 20

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    const-string v1, "opacity"

    .line 4
    .line 5
    const-string v2, "text"

    .line 6
    .line 7
    const-string v3, "background"

    .line 8
    .line 9
    new-instance v4, Lorg/json/JSONObject;

    .line 10
    .line 11
    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 12
    .line 13
    .line 14
    if-nez v0, :cond_0

    .line 15
    .line 16
    goto/16 :goto_5

    .line 17
    .line 18
    :cond_0
    :try_start_0
    const-string v5, "light"

    .line 19
    .line 20
    const-string v6, "dark"

    .line 21
    .line 22
    filled-new-array {v5, v6}, [Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v5

    .line 26
    const/4 v7, 0x0

    .line 27
    :goto_0
    const/4 v8, 0x2

    .line 28
    if-ge v7, v8, :cond_9

    .line 29
    .line 30
    aget-object v8, v5, v7

    .line 31
    .line 32
    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 33
    .line 34
    .line 35
    move-result-object v9

    .line 36
    new-instance v10, Lorg/json/JSONObject;

    .line 37
    .line 38
    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    .line 39
    .line 40
    .line 41
    if-nez v9, :cond_1

    .line 42
    .line 43
    move-object/from16 v16, v5

    .line 44
    .line 45
    goto/16 :goto_4

    .line 46
    .line 47
    :cond_1
    sget-object v11, Lcom/local/deepseekshell/j;->a:[Ljava/lang/String;

    .line 48
    .line 49
    array-length v12, v11

    .line 50
    const/4 v13, 0x0

    .line 51
    :goto_1
    if-ge v13, v12, :cond_7

    .line 52
    .line 53
    aget-object v14, v11, v13

    .line 54
    .line 55
    invoke-virtual {v9, v14}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 56
    .line 57
    .line 58
    move-result-object v15

    .line 59
    if-nez v15, :cond_3

    .line 60
    .line 61
    :cond_2
    move-object/from16 v16, v5

    .line 62
    .line 63
    :goto_2
    move-object/from16 v18, v11

    .line 64
    .line 65
    move/from16 v17, v12

    .line 66
    .line 67
    goto :goto_3

    .line 68
    :cond_3
    invoke-virtual {v15, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object v6

    .line 72
    invoke-virtual {v15, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v0

    .line 76
    invoke-virtual {v15, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object v15

    .line 80
    invoke-static {v6}, Lcom/local/deepseekshell/j;->b(Ljava/lang/String;)Z

    .line 81
    .line 82
    .line 83
    move-result v16

    .line 84
    if-eqz v16, :cond_2

    .line 85
    .line 86
    invoke-static {v0}, Lcom/local/deepseekshell/j;->b(Ljava/lang/String;)Z

    .line 87
    .line 88
    .line 89
    move-result v16

    .line 90
    if-eqz v16, :cond_2

    .line 91
    .line 92
    move-object/from16 v16, v5

    .line 93
    .line 94
    instance-of v5, v15, Ljava/lang/Number;

    .line 95
    .line 96
    if-nez v5, :cond_4

    .line 97
    .line 98
    goto :goto_2

    .line 99
    :cond_4
    check-cast v15, Ljava/lang/Number;

    .line 100
    .line 101
    move-object v5, v11

    .line 102
    move/from16 v17, v12

    .line 103
    .line 104
    invoke-virtual {v15}, Ljava/lang/Number;->doubleValue()D

    .line 105
    .line 106
    .line 107
    move-result-wide v11

    .line 108
    invoke-static {v11, v12}, Ljava/lang/Double;->isFinite(D)Z

    .line 109
    .line 110
    .line 111
    move-result v15

    .line 112
    if-eqz v15, :cond_5

    .line 113
    .line 114
    const-wide/16 v18, 0x0

    .line 115
    .line 116
    cmpg-double v15, v11, v18

    .line 117
    .line 118
    if-ltz v15, :cond_5

    .line 119
    .line 120
    const-wide/high16 v18, 0x4059000000000000L    # 100.0

    .line 121
    .line 122
    cmpl-double v15, v11, v18

    .line 123
    .line 124
    if-gtz v15, :cond_5

    .line 125
    .line 126
    invoke-static {v11, v12}, Ljava/lang/Math;->rint(D)D

    .line 127
    .line 128
    .line 129
    move-result-wide v18

    .line 130
    cmpl-double v15, v11, v18

    .line 131
    .line 132
    if-eqz v15, :cond_6

    .line 133
    .line 134
    :cond_5
    move-object/from16 v18, v5

    .line 135
    .line 136
    goto :goto_3

    .line 137
    :cond_6
    new-instance v15, Lorg/json/JSONObject;

    .line 138
    .line 139
    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V

    .line 140
    .line 141
    .line 142
    move-object/from16 v18, v5

    .line 143
    .line 144
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 145
    .line 146
    invoke-virtual {v6, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 147
    .line 148
    .line 149
    move-result-object v6

    .line 150
    invoke-virtual {v15, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 151
    .line 152
    .line 153
    move-result-object v6

    .line 154
    invoke-virtual {v0, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 155
    .line 156
    .line 157
    move-result-object v0

    .line 158
    invoke-virtual {v6, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 159
    .line 160
    .line 161
    move-result-object v0

    .line 162
    double-to-int v5, v11

    .line 163
    invoke-virtual {v0, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 164
    .line 165
    .line 166
    move-result-object v0

    .line 167
    invoke-virtual {v10, v14, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 168
    .line 169
    .line 170
    :goto_3
    add-int/lit8 v13, v13, 0x1

    .line 171
    .line 172
    move-object/from16 v0, p0

    .line 173
    .line 174
    move-object/from16 v5, v16

    .line 175
    .line 176
    move/from16 v12, v17

    .line 177
    .line 178
    move-object/from16 v11, v18

    .line 179
    .line 180
    goto/16 :goto_1

    .line 181
    .line 182
    :cond_7
    move-object/from16 v16, v5

    .line 183
    .line 184
    invoke-virtual {v10}, Lorg/json/JSONObject;->length()I

    .line 185
    .line 186
    .line 187
    move-result v0

    .line 188
    if-lez v0, :cond_8

    .line 189
    .line 190
    invoke-virtual {v4, v8, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 191
    .line 192
    .line 193
    :cond_8
    :goto_4
    add-int/lit8 v7, v7, 0x1

    .line 194
    .line 195
    move-object/from16 v0, p0

    .line 196
    .line 197
    move-object/from16 v5, v16

    .line 198
    .line 199
    goto/16 :goto_0

    .line 200
    .line 201
    :cond_9
    :goto_5
    return-object v4

    .line 202
    :catch_0
    move-exception v0

    .line 203
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 204
    .line 205
    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    .line 206
    .line 207
    .line 208
    throw v1
.end method

.method public static b(Ljava/lang/String;)Z
    .locals 1

    .line 1
    if-eqz p0, :cond_0

    .line 2
    .line 3
    const-string v0, "#[0-9a-fA-F]{6}"

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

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

.method public static c(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 6

    .line 1
    const-string v0, "dark"

    .line 2
    .line 3
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    const-string v0, "thinking"

    .line 8
    .line 9
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    const/4 v1, 0x1

    .line 14
    const/4 v2, 0x0

    .line 15
    const-string v3, "thinkingControl"

    .line 16
    .line 17
    if-nez v0, :cond_1

    .line 18
    .line 19
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    if-nez v0, :cond_1

    .line 24
    .line 25
    const-string v0, "footer"

    .line 26
    .line 27
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    move-result v0

    .line 31
    if-eqz v0, :cond_0

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_0
    move v0, v2

    .line 35
    goto :goto_1

    .line 36
    :cond_1
    :goto_0
    move v0, v1

    .line 37
    :goto_1
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    move-result v3

    .line 41
    if-nez v3, :cond_3

    .line 42
    .line 43
    const-string v3, "composer"

    .line 44
    .line 45
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 46
    .line 47
    .line 48
    move-result v3

    .line 49
    if-eqz v3, :cond_2

    .line 50
    .line 51
    goto :goto_2

    .line 52
    :cond_2
    move v1, v2

    .line 53
    :cond_3
    :goto_2
    const-string v2, "user"

    .line 54
    .line 55
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 56
    .line 57
    .line 58
    move-result v3

    .line 59
    if-eqz v3, :cond_5

    .line 60
    .line 61
    if-eqz p0, :cond_4

    .line 62
    .line 63
    const-string v3, "#303442"

    .line 64
    .line 65
    goto :goto_3

    .line 66
    :cond_4
    const-string v3, "#EEF2FF"

    .line 67
    .line 68
    goto :goto_3

    .line 69
    :cond_5
    if-eqz p0, :cond_7

    .line 70
    .line 71
    if-eqz v1, :cond_6

    .line 72
    .line 73
    const-string v3, "#1C1D21"

    .line 74
    .line 75
    goto :goto_3

    .line 76
    :cond_6
    const-string v3, "#18191D"

    .line 77
    .line 78
    goto :goto_3

    .line 79
    :cond_7
    const-string v3, "#FFFFFF"

    .line 80
    .line 81
    :goto_3
    :try_start_0
    new-instance v4, Lorg/json/JSONObject;

    .line 82
    .line 83
    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 84
    .line 85
    .line 86
    const-string v5, "background"

    .line 87
    .line 88
    invoke-virtual {v4, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 89
    .line 90
    .line 91
    move-result-object v3

    .line 92
    const-string v4, "text"

    .line 93
    .line 94
    if-eqz p0, :cond_9

    .line 95
    .line 96
    if-eqz v0, :cond_8

    .line 97
    .line 98
    const-string v0, "#C3C6CE"

    .line 99
    .line 100
    goto :goto_4

    .line 101
    :cond_8
    const-string v0, "#F0F1F3"

    .line 102
    .line 103
    goto :goto_4

    .line 104
    :cond_9
    if-eqz v0, :cond_a

    .line 105
    .line 106
    const-string v0, "#50545C"

    .line 107
    .line 108
    goto :goto_4

    .line 109
    :cond_a
    const-string v0, "#202124"

    .line 110
    .line 111
    :goto_4
    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 112
    .line 113
    .line 114
    move-result-object v0

    .line 115
    const-string v3, "opacity"

    .line 116
    .line 117
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 118
    .line 119
    .line 120
    move-result p1

    .line 121
    if-eqz p1, :cond_b

    .line 122
    .line 123
    const/16 p0, 0x64

    .line 124
    .line 125
    goto :goto_5

    .line 126
    :cond_b
    if-eqz v1, :cond_d

    .line 127
    .line 128
    if-eqz p0, :cond_c

    .line 129
    .line 130
    const/16 p0, 0x5f

    .line 131
    .line 132
    goto :goto_5

    .line 133
    :cond_c
    const/16 p0, 0x5e

    .line 134
    .line 135
    goto :goto_5

    .line 136
    :cond_d
    if-eqz p0, :cond_e

    .line 137
    .line 138
    const/16 p0, 0x58

    .line 139
    .line 140
    goto :goto_5

    .line 141
    :cond_e
    const/16 p0, 0x54

    .line 142
    .line 143
    :goto_5
    invoke-virtual {v0, v3, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 144
    .line 145
    .line 146
    move-result-object p0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 147
    return-object p0

    .line 148
    :catch_0
    move-exception p0

    .line 149
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 150
    .line 151
    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    .line 152
    .line 153
    .line 154
    throw p1
.end method

.method public static d(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    if-nez p0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x0

    .line 8
    goto :goto_0

    .line 9
    :cond_0
    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    :goto_0
    if-nez p0, :cond_1

    .line 14
    .line 15
    invoke-static {p1, p2}, Lcom/local/deepseekshell/j;->c(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    :cond_1
    return-object p0
.end method

.method public static e(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 4

    .line 1
    const-string v0, "bubbleColors"

    .line 2
    .line 3
    const-string v1, "backgroundEnabled"

    .line 4
    .line 5
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    .line 6
    .line 7
    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    .line 11
    .line 12
    .line 13
    move-result v3

    .line 14
    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    invoke-static {p0}, Lcom/local/deepseekshell/j;->a(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    invoke-virtual {v1, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 27
    .line 28
    .line 29
    move-result-object p0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 30
    return-object p0

    .line 31
    :catch_0
    move-exception p0

    .line 32
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 33
    .line 34
    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    .line 35
    .line 36
    .line 37
    throw v0
.end method
