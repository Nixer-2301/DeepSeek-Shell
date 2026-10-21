.class public final Lcom/local/deepseekshell/ApkUpdatePolicy;
.super Ljava/lang/Object;
.source "ApkUpdatePolicy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/local/deepseekshell/ApkUpdatePolicy$Release;,
        Lcom/local/deepseekshell/ApkUpdatePolicy$Control;
    }
.end annotation


# static fields
.field public static final MAX_BYTES:J = 0x20000000L


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static copyVerified(Ljava/io/InputStream;Ljava/io/OutputStream;Lcom/local/deepseekshell/ApkUpdatePolicy$Release;Lcom/local/deepseekshell/ApkUpdatePolicy$Control;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 53
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 54
    const v1, 0x8000

    new-array v1, v1, [B

    .line 55
    const-wide/16 v2, 0x0

    .line 56
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    const-string v6, "\u4e0b\u8f7d\u5df2\u53d6\u6d88"

    if-eq v4, v5, :cond_3

    .line 57
    invoke-interface {p3}, Lcom/local/deepseekshell/ApkUpdatePolicy$Control;->cancelled()Z

    move-result v5

    if-nez v5, :cond_2

    .line 58
    if-nez v4, :cond_0

    goto :goto_0

    .line 59
    :cond_0
    int-to-long v5, v4

    add-long/2addr v2, v5

    .line 60
    iget-wide v5, p2, Lcom/local/deepseekshell/ApkUpdatePolicy$Release;->size:J

    cmp-long v5, v2, v5

    if-gtz v5, :cond_1

    .line 61
    const/4 v5, 0x0

    invoke-virtual {v0, v1, v5, v4}, Ljava/security/MessageDigest;->update([BII)V

    invoke-virtual {p1, v1, v5, v4}, Ljava/io/OutputStream;->write([BII)V

    .line 62
    invoke-interface {p3, v2, v3}, Lcom/local/deepseekshell/ApkUpdatePolicy$Control;->progress(J)V

    goto :goto_0

    .line 60
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u5b89\u88c5\u5305\u8d85\u8fc7\u58f0\u660e\u5927\u5c0f"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 57
    :cond_2
    new-instance p0, Ljava/lang/InterruptedException;

    invoke-direct {p0, v6}, Ljava/lang/InterruptedException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 64
    :cond_3
    invoke-interface {p3}, Lcom/local/deepseekshell/ApkUpdatePolicy$Control;->cancelled()Z

    move-result p0

    if-nez p0, :cond_6

    .line 65
    iget-wide v4, p2, Lcom/local/deepseekshell/ApkUpdatePolicy$Release;->size:J

    cmp-long p0, v2, v4

    if-nez p0, :cond_5

    .line 66
    iget-object p0, p2, Lcom/local/deepseekshell/ApkUpdatePolicy$Release;->sha256:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p2

    invoke-static {p2}, Lcom/local/deepseekshell/ApkUpdatePolicy;->hex([B)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    .line 67
    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    .line 68
    return-void

    .line 66
    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u5b89\u88c5\u5305 SHA-256 \u6821\u9a8c\u5931\u8d25"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 65
    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u5b89\u88c5\u5305\u4e0b\u8f7d\u4e0d\u5b8c\u6574"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 64
    :cond_6
    new-instance p0, Ljava/lang/InterruptedException;

    invoke-direct {p0, v6}, Ljava/lang/InterruptedException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static hex([B)Ljava/lang/String;
    .locals 6

    .line 71
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 72
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "%02x"

    invoke-static {v4, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 73
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static read(Lorg/json/JSONObject;Ljava/lang/String;J)Lcom/local/deepseekshell/ApkUpdatePolicy$Release;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 30
    const-string v1, "artifactType"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "apk"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 31
    const-string v1, ".dev"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "dev"

    goto :goto_0

    :cond_0
    const-string v1, "stable"

    .line 32
    :goto_0
    const-string v2, "channel"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v1, "packageName"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 34
    const-string v1, "versionCode"

    const-wide/16 v4, -0x1

    invoke-virtual {p0, v1, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v7

    .line 35
    cmp-long v1, v7, p2

    if-lez v1, :cond_5

    .line 36
    const-string v1, "sizeBytes"

    invoke-virtual {p0, v1, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    .line 37
    const-wide/16 v1, 0x0

    cmp-long v1, v5, v1

    if-lez v1, :cond_4

    const-wide/32 v1, 0x20000000

    cmp-long v1, v5, v1

    if-gtz v1, :cond_4

    .line 38
    const-string v1, "sha256"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 39
    const-string v1, "[0-9a-f]{64}"

    invoke-virtual {v2, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 40
    const-string v1, "versionName"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 41
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v9, 0x64

    if-gt v1, v9, :cond_2

    .line 42
    const-string v1, "downloadUrl"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 43
    new-instance v0, Ljava/net/URI;

    invoke-direct {v0, v1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 44
    const-string v9, "https"

    invoke-virtual {v0}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    const-string v9, "shell.nixer.top"

    invoke-virtual {v0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 45
    invoke-virtual {v0}, Ljava/net/URI;->getPort()I

    move-result v9

    const/4 v10, -0x1

    if-ne v9, v10, :cond_1

    invoke-virtual {v0}, Ljava/net/URI;->getUserInfo()Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_1

    invoke-virtual {v0}, Ljava/net/URI;->getRawQuery()Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_1

    .line 46
    invoke-virtual {v0}, Ljava/net/URI;->getRawFragment()Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_1

    invoke-virtual {v0}, Ljava/net/URI;->getRawPath()Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_1

    .line 47
    invoke-virtual {v0}, Ljava/net/URI;->getRawPath()Ljava/lang/String;

    move-result-object v0

    const-string v9, "/downloads/[A-Za-z0-9._-]+\\.apk"

    invoke-virtual {v0, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 49
    new-instance v0, Lcom/local/deepseekshell/ApkUpdatePolicy$Release;

    const/4 v9, 0x0

    move-object v3, p1

    invoke-direct/range {v0 .. v9}, Lcom/local/deepseekshell/ApkUpdatePolicy$Release;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLcom/local/deepseekshell/ApkUpdatePolicy$1;)V

    return-object v0

    .line 48
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u5b89\u88c5\u5305\u5730\u5740\u4e0d\u53d7\u4fe1\u4efb"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 41
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u5b89\u88c5\u5305\u7248\u672c\u540d\u65e0\u6548"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 39
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u5b89\u88c5\u5305\u7f3a\u5c11\u6709\u6548 SHA-256"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 37
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u5b89\u88c5\u5305\u5927\u5c0f\u4e0d\u53d7\u652f\u6301"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 35
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u66f4\u65b0\u7248\u672c\u4e0d\u9ad8\u4e8e\u5f53\u524d\u7248\u672c"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 33
    :cond_6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u66f4\u65b0\u5305\u540d\u6216\u901a\u9053\u4e0d\u5339\u914d"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 30
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u4e0d\u662f\u5b8c\u6574\u5b89\u88c5\u5305"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
