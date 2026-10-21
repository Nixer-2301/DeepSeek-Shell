.class public final Lcom/local/deepseekshell/MarketApi;
.super Ljava/lang/Object;
.source "MarketApi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/local/deepseekshell/MarketApi$Session;,
        Lcom/local/deepseekshell/MarketApi$Trace;,
        Lcom/local/deepseekshell/MarketApi$Failure;
    }
.end annotation


# static fields
.field public static final ORIGIN:Ljava/lang/String; = "https://shell.nixer.top"

.field public static final ROOT:Ljava/lang/String; = "/market/api/v1"


# instance fields
.field private blockedUntil:J

.field private csrf:Ljava/lang/String;

.field private final origin:Ljava/lang/String;

.field private final session:Lcom/local/deepseekshell/MarketApi$Session;

.field private final trace:Lcom/local/deepseekshell/MarketApi$Trace;


# direct methods
.method public constructor <init>(Lcom/local/deepseekshell/MarketApi$Session;Lcom/local/deepseekshell/MarketApi$Trace;)V
    .locals 1

    .line 49
    const-string v0, "https://shell.nixer.top"

    invoke-direct {p0, v0, p1, p2}, Lcom/local/deepseekshell/MarketApi;-><init>(Ljava/lang/String;Lcom/local/deepseekshell/MarketApi$Session;Lcom/local/deepseekshell/MarketApi$Trace;)V

    .line 50
    return-void
.end method

.method constructor <init>(Ljava/lang/String;Lcom/local/deepseekshell/MarketApi$Session;Lcom/local/deepseekshell/MarketApi$Trace;)V
    .locals 1

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    const-string v0, ""

    iput-object v0, p0, Lcom/local/deepseekshell/MarketApi;->csrf:Ljava/lang/String;

    .line 54
    iput-object p1, p0, Lcom/local/deepseekshell/MarketApi;->origin:Ljava/lang/String;

    .line 55
    iput-object p2, p0, Lcom/local/deepseekshell/MarketApi;->session:Lcom/local/deepseekshell/MarketApi$Session;

    .line 56
    iput-object p3, p0, Lcom/local/deepseekshell/MarketApi;->trace:Lcom/local/deepseekshell/MarketApi$Trace;

    .line 57
    return-void
.end method

.method static parseRetryAfter(Ljava/lang/String;)I
    .locals 2

    .line 175
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const v1, 0x15180

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 176
    :catch_0
    move-exception p0

    .line 177
    return v0
.end method

.method public static personaPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 92
    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 93
    :goto_0
    const-string v0, "[A-HJKMNP-Z2-9]{4,10}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/market/api/v1/market/personas/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 93
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "\u4eba\u8bbe\u7f16\u53f7\u65e0\u6548"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static read(Ljava/io/InputStream;I)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 182
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 183
    :cond_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 184
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 186
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_2

    .line 187
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    add-int/2addr v3, v2

    if-gt v3, p1, :cond_1

    .line 188
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 187
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u5e02\u573a\u54cd\u5e94\u8fc7\u5927\uff0c\u8bf7\u7f29\u5c0f\u67e5\u8be2\u8303\u56f4"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 190
    :cond_2
    const-string p0, "UTF-8"

    invoke-virtual {v0, p0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private request(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Z)Lorg/json/JSONObject;
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 99
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    const-string v0, "csrf"

    const-string v4, "\uff09"

    const-string v5, "ok"

    const-string v6, "invalid_response"

    const-string v7, "/market/"

    invoke-virtual {v3, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_17

    .line 100
    const-string v7, ".."

    invoke-virtual {v3, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_17

    .line 101
    const-string v7, "\\"

    invoke-virtual {v3, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_17

    .line 102
    const-string v7, "\r"

    invoke-virtual {v3, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_17

    .line 103
    const-string v7, "\n"

    invoke-virtual {v3, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_17

    .line 104
    iget-wide v7, v1, Lcom/local/deepseekshell/MarketApi;->blockedUntil:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    sub-long/2addr v7, v9

    .line 105
    const-wide/16 v9, 0x0

    cmp-long v9, v7, v9

    const/16 v12, 0x1ad

    if-gtz v9, :cond_16

    .line 107
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v1, Lcom/local/deepseekshell/MarketApi;->origin:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 108
    new-instance v8, Ljava/net/URL;

    invoke-direct {v8, v7}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v8

    check-cast v8, Ljava/net/HttpURLConnection;

    .line 109
    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 110
    invoke-virtual {v8, v2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 111
    const/16 v13, 0x2ee0

    invoke-virtual {v8, v13}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 112
    const/16 v13, 0x4e20

    invoke-virtual {v8, v13}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 113
    const-string v13, "Accept"

    const-string v14, "application/json"

    invoke-virtual {v8, v13, v14}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    const-string v13, "User-Agent"

    const-string v14, "DeepSeek-Shell-Free/1.2.0-dev-1"

    invoke-virtual {v8, v13, v14}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    iget-object v13, v1, Lcom/local/deepseekshell/MarketApi;->session:Lcom/local/deepseekshell/MarketApi$Session;

    invoke-interface {v13, v7}, Lcom/local/deepseekshell/MarketApi$Session;->cookies(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 116
    if-eqz v13, :cond_0

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_0

    const-string v14, "Cookie"

    invoke-virtual {v8, v14, v13}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    :cond_0
    if-eqz p4, :cond_1

    const-string v13, "X-CSRF-Token"

    iget-object v14, v1, Lcom/local/deepseekshell/MarketApi;->csrf:Ljava/lang/String;

    invoke-virtual {v8, v13, v14}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    :cond_1
    nop

    .line 119
    nop

    .line 121
    const/4 v13, 0x1

    const-string v15, "\\?"

    const-string v16, "network"

    if-eqz p3, :cond_3

    .line 122
    const-wide/16 v17, 0x3e8

    :try_start_0
    invoke-virtual/range {p3 .. p3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v11, "UTF-8"

    invoke-virtual {v10, v11}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v10

    .line 123
    invoke-virtual {v8, v13}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 124
    const-string v11, "Content-Type"

    const-string v14, "application/json; charset=utf-8"

    invoke-virtual {v8, v11, v14}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 125
    array-length v11, v10

    invoke-virtual {v8, v11}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 126
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v11
    :try_end_0
    .catch Lcom/local/deepseekshell/MarketApi$Failure; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 127
    :try_start_1
    invoke-virtual {v11, v10}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 128
    if-eqz v11, :cond_4

    :try_start_2
    invoke-virtual {v11}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catch Lcom/local/deepseekshell/MarketApi$Failure; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    .line 126
    :catchall_0
    move-exception v0

    move-object v4, v0

    if-eqz v11, :cond_2

    :try_start_3
    invoke-virtual {v11}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    throw v4
    :try_end_4
    .catch Lcom/local/deepseekshell/MarketApi$Failure; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 167
    :catchall_2
    move-exception v0

    move v10, v9

    :goto_1
    move-object/from16 v5, v16

    goto/16 :goto_c

    .line 163
    :catch_0
    move-exception v0

    move v10, v9

    goto/16 :goto_b

    .line 121
    :cond_3
    const-wide/16 v17, 0x3e8

    .line 130
    :cond_4
    :goto_2
    :try_start_5
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v10
    :try_end_5
    .catch Lcom/local/deepseekshell/MarketApi$Failure; {:try_start_5 .. :try_end_5} :catch_4
    .catchall {:try_start_5 .. :try_end_5} :catchall_7

    .line 131
    :try_start_6
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_3
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_6

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/util/Map$Entry;

    .line 132
    invoke-interface {v14}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v19

    if-eqz v19, :cond_5

    invoke-interface {v14}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v9, v19

    check-cast v9, Ljava/lang/String;

    const-string v13, "Set-Cookie"

    invoke-virtual {v9, v13}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 133
    iget-object v9, v1, Lcom/local/deepseekshell/MarketApi;->session:Lcom/local/deepseekshell/MarketApi$Session;

    invoke-interface {v14}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    invoke-interface {v9, v7, v13}, Lcom/local/deepseekshell/MarketApi$Session;->accept(Ljava/lang/String;Ljava/util/List;)V

    .line 134
    :cond_5
    const/4 v9, 0x0

    const/4 v13, 0x1

    goto :goto_3

    .line 135
    :cond_6
    const-string v7, "Retry-After"

    invoke-virtual {v8, v7}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/local/deepseekshell/MarketApi;->parseRetryAfter(Ljava/lang/String;)I

    move-result v7

    .line 136
    if-ne v10, v12, :cond_7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    const/4 v9, 0x1

    invoke-static {v9, v7}, Ljava/lang/Math;->max(II)I

    move-result v9

    int-to-long v13, v9

    mul-long v13, v13, v17

    add-long/2addr v11, v13

    iput-wide v11, v1, Lcom/local/deepseekshell/MarketApi;->blockedUntil:J

    .line 137
    :cond_7
    const/16 v9, 0x12c

    const/16 v11, 0x190

    if-lt v10, v9, :cond_9

    if-lt v10, v11, :cond_8

    goto :goto_4

    .line 138
    :cond_8
    new-instance v0, Lcom/local/deepseekshell/MarketApi$Failure;

    const-string v4, "redirect"

    const-string v5, "\u5e02\u573a\u63a5\u53e3\u5730\u5740\u53d1\u751f\u53d8\u5316\uff0c\u8bf7\u66f4\u65b0\u5ba2\u6237\u7aef"

    const/4 v6, 0x0

    invoke-direct {v0, v10, v4, v5, v6}, Lcom/local/deepseekshell/MarketApi$Failure;-><init>(ILjava/lang/String;Ljava/lang/String;I)V

    throw v0

    .line 141
    :cond_9
    :goto_4
    if-lt v10, v11, :cond_a

    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v9

    goto :goto_5

    :cond_a
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v9
    :try_end_6
    .catch Lcom/local/deepseekshell/MarketApi$Failure; {:try_start_6 .. :try_end_6} :catch_3
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    .line 142
    :goto_5
    const/high16 v12, 0x200000

    :try_start_7
    invoke-static {v9, v12}, Lcom/local/deepseekshell/MarketApi;->read(Ljava/io/InputStream;I)Ljava/lang/String;

    move-result-object v12
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 143
    if-eqz v9, :cond_b

    :try_start_8
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catch Lcom/local/deepseekshell/MarketApi$Failure; {:try_start_8 .. :try_end_8} :catch_3
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    .line 146
    :cond_b
    :try_start_9
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9, v12}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_2
    .catch Lcom/local/deepseekshell/MarketApi$Failure; {:try_start_9 .. :try_end_9} :catch_3
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    .line 149
    nop

    .line 150
    if-ge v10, v11, :cond_10

    const/4 v11, 0x0

    :try_start_a
    invoke-virtual {v9, v5, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v12

    if-nez v12, :cond_c

    goto :goto_6

    .line 158
    :cond_c
    const-string v4, "data"

    invoke-virtual {v9, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 159
    if-eqz v4, :cond_f

    .line 160
    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_d

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/local/deepseekshell/MarketApi;->csrf:Ljava/lang/String;
    :try_end_a
    .catch Lcom/local/deepseekshell/MarketApi$Failure; {:try_start_a .. :try_end_a} :catch_3
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    .line 161
    :cond_d
    nop

    .line 162
    nop

    .line 167
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 169
    iget-object v0, v1, Lcom/local/deepseekshell/MarketApi;->trace:Lcom/local/deepseekshell/MarketApi$Trace;

    if-eqz v0, :cond_e

    iget-object v0, v1, Lcom/local/deepseekshell/MarketApi;->trace:Lcom/local/deepseekshell/MarketApi$Trace;

    const/4 v6, 0x2

    invoke-virtual {v3, v15, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    const/16 v20, 0x0

    aget-object v3, v3, v20

    invoke-interface {v0, v2, v3, v10, v5}, Lcom/local/deepseekshell/MarketApi$Trace;->event(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 162
    :cond_e
    return-object v4

    .line 159
    :cond_f
    :try_start_b
    new-instance v0, Lcom/local/deepseekshell/MarketApi$Failure;

    const-string v4, "\u5e02\u573a\u54cd\u5e94\u7f3a\u5c11 data \u5b57\u6bb5"

    const/4 v11, 0x0

    invoke-direct {v0, v10, v6, v4, v11}, Lcom/local/deepseekshell/MarketApi$Failure;-><init>(ILjava/lang/String;Ljava/lang/String;I)V

    throw v0

    .line 151
    :cond_10
    :goto_6
    const-string v0, "error"

    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_b
    .catch Lcom/local/deepseekshell/MarketApi$Failure; {:try_start_b .. :try_end_b} :catch_3
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    .line 152
    const-string v5, "http"

    if-nez v0, :cond_11

    :goto_7
    goto :goto_8

    :cond_11
    :try_start_c
    const-string v6, "code"

    invoke-virtual {v0, v6, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_c
    .catch Lcom/local/deepseekshell/MarketApi$Failure; {:try_start_c .. :try_end_c} :catch_3
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    goto :goto_7

    .line 154
    :goto_8
    if-nez v0, :cond_12

    :try_start_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u5e02\u573a\u8bf7\u6c42\u5931\u8d25\uff08HTTP "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_9

    :cond_12
    const-string v4, "message"

    const-string v6, "\u8bf7\u6c42\u5931\u8d25"

    invoke-virtual {v0, v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 155
    :goto_9
    const/16 v4, 0x191

    if-ne v10, v4, :cond_13

    const-string v4, ""

    iput-object v4, v1, Lcom/local/deepseekshell/MarketApi;->csrf:Ljava/lang/String;

    .line 156
    :cond_13
    new-instance v4, Lcom/local/deepseekshell/MarketApi$Failure;

    invoke-direct {v4, v10, v5, v0, v7}, Lcom/local/deepseekshell/MarketApi$Failure;-><init>(ILjava/lang/String;Ljava/lang/String;I)V

    throw v4
    :try_end_d
    .catch Lcom/local/deepseekshell/MarketApi$Failure; {:try_start_d .. :try_end_d} :catch_1
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    .line 167
    :catchall_3
    move-exception v0

    goto :goto_c

    .line 163
    :catch_1
    move-exception v0

    move-object/from16 v16, v5

    goto :goto_b

    .line 147
    :catch_2
    move-exception v0

    .line 148
    :try_start_e
    new-instance v0, Lcom/local/deepseekshell/MarketApi$Failure;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u5e02\u573a\u8fd4\u56de\u4e86\u65e0\u6cd5\u8bc6\u522b\u7684\u54cd\u5e94\uff08HTTP "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v10, v6, v4, v7}, Lcom/local/deepseekshell/MarketApi$Failure;-><init>(ILjava/lang/String;Ljava/lang/String;I)V

    throw v0
    :try_end_e
    .catch Lcom/local/deepseekshell/MarketApi$Failure; {:try_start_e .. :try_end_e} :catch_3
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    .line 140
    :catchall_4
    move-exception v0

    move-object v4, v0

    if-eqz v9, :cond_14

    :try_start_f
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    goto :goto_a

    :catchall_5
    move-exception v0

    :try_start_10
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_14
    :goto_a
    throw v4
    :try_end_10
    .catch Lcom/local/deepseekshell/MarketApi$Failure; {:try_start_10 .. :try_end_10} :catch_3
    .catchall {:try_start_10 .. :try_end_10} :catchall_6

    .line 167
    :catchall_6
    move-exception v0

    goto/16 :goto_1

    .line 163
    :catch_3
    move-exception v0

    goto :goto_b

    .line 167
    :catchall_7
    move-exception v0

    move-object/from16 v5, v16

    const/4 v10, 0x0

    goto :goto_c

    .line 163
    :catch_4
    move-exception v0

    const/4 v10, 0x0

    .line 164
    :goto_b
    :try_start_11
    iget-object v4, v0, Lcom/local/deepseekshell/MarketApi$Failure;->code:Ljava/lang/String;
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_6

    .line 165
    :try_start_12
    throw v0
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_8

    .line 167
    :catchall_8
    move-exception v0

    move-object v5, v4

    :goto_c
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 169
    iget-object v4, v1, Lcom/local/deepseekshell/MarketApi;->trace:Lcom/local/deepseekshell/MarketApi$Trace;

    if-eqz v4, :cond_15

    iget-object v4, v1, Lcom/local/deepseekshell/MarketApi;->trace:Lcom/local/deepseekshell/MarketApi$Trace;

    const/4 v6, 0x2

    invoke-virtual {v3, v15, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    const/16 v20, 0x0

    aget-object v3, v3, v20

    invoke-interface {v4, v2, v3, v10, v5}, Lcom/local/deepseekshell/MarketApi$Trace;->event(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 170
    :cond_15
    throw v0

    .line 106
    :cond_16
    const-wide/16 v17, 0x3e8

    new-instance v0, Lcom/local/deepseekshell/MarketApi$Failure;

    const-wide/16 v2, 0x3e7

    add-long/2addr v7, v2

    div-long v7, v7, v17

    long-to-int v2, v7

    const-string v3, "rate_limited"

    const-string v4, "\u8bf7\u6c42\u8fc7\u4e8e\u9891\u7e41\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    invoke-direct {v0, v12, v3, v4, v2}, Lcom/local/deepseekshell/MarketApi$Failure;-><init>(ILjava/lang/String;Ljava/lang/String;I)V

    throw v0

    .line 103
    :cond_17
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "\u65e0\u6548\u7684\u5e02\u573a\u63a5\u53e3\u8def\u5f84"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public declared-synchronized get(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    .line 60
    :try_start_0
    const-string v0, "GET"

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, v0, p1, v1, v2}, Lcom/local/deepseekshell/MarketApi;->request(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Z)Lorg/json/JSONObject;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    .line 60
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public personas(Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 78
    const-string v0, "latest"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "popular"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "imports"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 79
    move-object p2, v0

    .line 80
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/market/api/v1/market/personas?q="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 83
    const-string v1, "UTF-8"

    invoke-static {p1, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "&sort="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "&page="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 87
    const/4 p2, 0x1

    invoke-static {p2, p3}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "&pageSize=20"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 80
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MarketApi;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public declared-synchronized post(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    .line 64
    :try_start_0
    iget-object v0, p0, Lcom/local/deepseekshell/MarketApi;->csrf:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "/market/api/v1/auth/csrf"

    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MarketApi;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "csrf"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/local/deepseekshell/MarketApi;->csrf:Ljava/lang/String;

    .line 65
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/MarketApi;->csrf:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v1, 0x193

    if-nez v0, :cond_3

    .line 67
    const/4 v0, 0x1

    :try_start_1
    const-string v2, "POST"

    invoke-direct {p0, v2, p1, p2, v0}, Lcom/local/deepseekshell/MarketApi;->request(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Z)Lorg/json/JSONObject;

    move-result-object p1
    :try_end_1
    .catch Lcom/local/deepseekshell/MarketApi$Failure; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object p1

    .line 68
    :catch_0
    move-exception v2

    .line 70
    :try_start_2
    iget v3, v2, Lcom/local/deepseekshell/MarketApi$Failure;->status:I

    if-ne v3, v1, :cond_2

    const-string v1, "csrf"

    iget-object v3, v2, Lcom/local/deepseekshell/MarketApi$Failure;->code:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 71
    const-string v1, "/market/api/v1/auth/csrf"

    invoke-virtual {p0, v1}, Lcom/local/deepseekshell/MarketApi;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "csrf"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/local/deepseekshell/MarketApi;->csrf:Ljava/lang/String;

    .line 72
    iget-object v1, p0, Lcom/local/deepseekshell/MarketApi;->csrf:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 73
    const-string v1, "POST"

    invoke-direct {p0, v1, p1, p2, v0}, Lcom/local/deepseekshell/MarketApi;->request(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Z)Lorg/json/JSONObject;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object p1

    .line 72
    :cond_1
    :try_start_3
    throw v2

    .line 70
    :cond_2
    throw v2

    .line 65
    :cond_3
    new-instance p1, Lcom/local/deepseekshell/MarketApi$Failure;

    const-string p2, "csrf"

    const-string v0, "\u65e0\u6cd5\u83b7\u53d6\u8d26\u53f7\u9a8c\u8bc1\u4fe1\u606f\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    const/4 v2, 0x0

    invoke-direct {p1, v1, p2, v0, v2}, Lcom/local/deepseekshell/MarketApi$Failure;-><init>(ILjava/lang/String;Ljava/lang/String;I)V

    throw p1

    .line 63
    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method
