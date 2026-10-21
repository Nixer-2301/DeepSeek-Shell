.class final Lcom/local/deepseekshell/MarketChallenge;
.super Ljava/lang/Object;
.source "MarketChallenge.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static hex(Ljava/lang/String;)[B
    .locals 5

    .line 52
    const-string v0, "[a-fA-F0-9]{2,256}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    rem-int/lit8 v0, v0, 0x2

    if-nez v0, :cond_1

    .line 54
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    new-array v1, v0, [B

    .line 55
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 56
    mul-int/lit8 v3, v2, 0x2

    add-int/lit8 v4, v3, 0x2

    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    .line 55
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 57
    :cond_0
    return-object v1

    .line 53
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "\u65e0\u6548\u7684\u9a8c\u8bc1\u6311\u6218"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static solve(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 10
    move-object/from16 v0, p0

    const-string v1, "parameters"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 11
    if-eqz v1, :cond_7

    .line 12
    const-string v2, "algorithm"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "SHA-256"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 13
    const-string v2, "signature"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_7

    .line 15
    const-string v2, "cost"

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    const-string v5, "keyLength"

    const/16 v6, 0x20

    invoke-virtual {v1, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    .line 16
    const-string v6, "keyPrefix"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    .line 17
    if-lt v2, v4, :cond_6

    const/16 v7, 0x64

    if-gt v2, v7, :cond_6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-lt v5, v7, :cond_6

    const/16 v7, 0x40

    if-gt v5, v7, :cond_6

    const-string v8, "[a-f0-9]{1,4}"

    invoke-virtual {v6, v8}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_6

    .line 19
    const-string v8, "salt"

    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/local/deepseekshell/MarketChallenge;->hex(Ljava/lang/String;)[B

    move-result-object v8

    const-string v9, "nonce"

    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/local/deepseekshell/MarketChallenge;->hex(Ljava/lang/String;)[B

    move-result-object v9

    .line 20
    invoke-static {v3}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v3

    .line 21
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v10

    const-wide v12, 0x1dcd65000L

    add-long/2addr v10, v12

    .line 22
    const/4 v13, 0x0

    :goto_0
    const v14, 0xf4240

    if-ge v13, v14, :cond_5

    .line 23
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v14

    if-nez v14, :cond_4

    .line 24
    const-string v14, "expiresAt"

    move v15, v4

    move/from16 v16, v5

    const-wide/16 v4, 0x0

    invoke-virtual {v1, v14, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v17

    const-wide/16 v19, 0x3e8

    div-long v17, v17, v19

    cmp-long v4, v4, v17

    if-ltz v4, :cond_4

    .line 26
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    cmp-long v4, v4, v10

    if-gtz v4, :cond_3

    .line 28
    array-length v4, v8

    array-length v5, v9

    add-int/2addr v4, v5

    add-int/lit8 v4, v4, 0x4

    .line 29
    invoke-static {v4}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 30
    invoke-virtual {v4, v8}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 31
    invoke-virtual {v4, v9}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 32
    invoke-virtual {v4, v13}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 33
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v4

    .line 34
    const/4 v5, 0x0

    :goto_1
    if-ge v5, v2, :cond_0

    invoke-virtual {v3, v4}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v4

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 35
    :cond_0
    new-array v5, v7, [C

    .line 37
    const/4 v14, 0x0

    :goto_2
    array-length v7, v4

    if-ge v14, v7, :cond_1

    .line 38
    mul-int/lit8 v7, v14, 0x2

    move/from16 v18, v15

    aget-byte v15, v4, v14

    and-int/lit16 v15, v15, 0xff

    ushr-int/lit8 v15, v15, 0x4

    const-string v12, "0123456789abcdef"

    invoke-virtual {v12, v15}, Ljava/lang/String;->charAt(I)C

    move-result v15

    aput-char v15, v5, v7

    .line 39
    add-int/lit8 v7, v7, 0x1

    aget-byte v15, v4, v14

    and-int/lit8 v15, v15, 0xf

    invoke-virtual {v12, v15}, Ljava/lang/String;->charAt(I)C

    move-result v12

    aput-char v12, v5, v7

    .line 37
    add-int/lit8 v14, v14, 0x1

    move/from16 v15, v18

    const/16 v7, 0x40

    goto :goto_2

    .line 41
    :cond_1
    move/from16 v18, v15

    new-instance v4, Ljava/lang/String;

    move/from16 v7, v16

    const/4 v12, 0x0

    invoke-direct {v4, v5, v12, v7}, Ljava/lang/String;-><init>([CII)V

    .line 42
    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 43
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 44
    const-string v2, "challenge"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 45
    const-string v2, "counter"

    invoke-virtual {v1, v2, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "derivedKey"

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "solution"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 46
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    .line 43
    return-object v0

    .line 22
    :cond_2
    add-int/lit8 v13, v13, 0x1

    move v5, v7

    move/from16 v4, v18

    const/16 v7, 0x40

    goto/16 :goto_0

    .line 27
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u5b89\u5168\u9a8c\u8bc1\u8d85\u65f6\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 25
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u4eba\u673a\u9a8c\u8bc1\u5df2\u8fc7\u671f\uff0c\u8bf7\u91cd\u65b0\u9a8c\u8bc1"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 48
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u4eba\u673a\u9a8c\u8bc1\u6682\u672a\u5b8c\u6210\uff0c\u8bf7\u91cd\u8bd5"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 18
    :cond_6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u4eba\u673a\u9a8c\u8bc1\u53c2\u6570\u8d85\u51fa\u652f\u6301\u8303\u56f4"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 14
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u4eba\u673a\u9a8c\u8bc1\u683c\u5f0f\u4e0d\u517c\u5bb9\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
