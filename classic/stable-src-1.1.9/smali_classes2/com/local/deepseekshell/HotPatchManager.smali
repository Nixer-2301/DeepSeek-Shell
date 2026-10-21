.class public final Lcom/local/deepseekshell/HotPatchManager;
.super Ljava/lang/Object;
.source "HotPatchManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/local/deepseekshell/HotPatchManager$Bridge;
    }
.end annotation


# static fields
.field private static final ACTIVE:Ljava/lang/String; = "active"

.field private static final DEFAULT_PROMPT_LIMIT:I = 0x30d40

.field private static final DIRECTORY:Ljava/lang/String; = "hotpatch"

.field private static final MAX_ENTRY_BYTES:I = 0x400000

.field private static final MAX_PATCH_BYTES:I = 0x1000000

.field private static final PATCH_PUBLIC_CERT:Ljava/lang/String; = "MIIDHDCCAgSgAwIBAgIJALLM+BUGtcsHMA0GCSqGSIb3DQEBDAUAMDwxCzAJBgNVBAYTAkNOMQ4wDAYDVQQKEwVOaXhlcjEdMBsGA1UEAxMURGVlcFNlZWsgU2hlbGwgUGF0Y2gwHhcNMjYwOTI4MTUzMTUxWhcNMzYwOTI1MTUzMTUxWjA8MQswCQYDVQQGEwJDTjEOMAwGA1UEChMFTml4ZXIxHTAbBgNVBAMTFERlZXBTZWVrIFNoZWxsIFBhdGNoMIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAycVE5ssIiF/GjeUyQFvw55a8DhL7GpEEYMIMUZQjcljGJwfC6B0UABVMfWY2elW6w4SAeJ3p/y17Tt2Hq0VnHMfCtNzJqSjQVqFO+BiDXJjh34DRaBildYxtK0HD2VoeIx38caNHa+rX2eJfFANrQagv8lhf0Dyo2YF2ZrOLLNLG1NhTSQ4rC1zZb1jb0Ep6/r6lwdqq0xvt8SPP9EBhrN8m33x6ekwSG5ni6bwwE7/uQ2cl104l0X4o20mZZlFLCa0Xwv9sBk6TFvTc7RTj0YZj9Kyczwp9Qp+6K4VbGgClnGVASCHwUCrSLmA8ZqQclY5MjpkPrfdiULcJAZJ2IQIDAQABoyEwHzAdBgNVHQ4EFgQUVmLtnogyf5KTslUzODL2YqcjiaowDQYJKoZIhvcNAQEMBQADggEBAKOCP+f0vdyv5Xwi3uk+8TihseYlR5F03WIVaDc8gkqKfYKXjQ+Mhpi21zL/mHjvzvvQat3vdpMZtO/lIRvw9oMcURZxgCeTqY/+Wp7AEiTWdLpJHaTanbBOe8Uj217wbb6m5US44xRuevbTxkAO8z912XpqrKN/9Gfx2RE+8/GdO43sVxYWIFXWmd6AKuvMRsFOHIcihum7EgLus0oSChqEwio7LGkt1fE7fbDJ9GFGu48kWLQz26J8B766fV5H/0kasLfF9+6bFJ9F+h2uliPqblv0rwZJE+asntN2PuszsRW2Z59zwPwgmJhVsiXpKhhmsNbCsi/j+alczm2FTaU="

.field private static final PATCH_SCHEMA:I = 0x2

.field private static volatile cachedManifest:Lorg/json/JSONObject;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static activeDir(Landroid/content/Context;)Ljava/io/File;
    .locals 3

    .line 257
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v2, "hotpatch"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string p0, "active"

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static builtinPromptData(Landroid/content/Context;)Lorg/json/JSONObject;
    .locals 7

    .line 84
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 86
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/local/deepseekshell/HotPatchManager;->readManifest(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v1

    .line 87
    invoke-static {p0}, Lcom/local/deepseekshell/HotPatchManager;->installedVersionCode(Landroid/content/Context;)J

    move-result-wide v2

    .line 88
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const-string v5, ".dev"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    const-string v4, "dev"

    goto :goto_0

    :cond_1
    const-string v4, "stable"

    .line 89
    :goto_0
    invoke-static {v1}, Lcom/local/deepseekshell/HotPatchManager;->isFormalManifest(Lorg/json/JSONObject;)Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "packageName"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    const-string v5, "channel"

    .line 90
    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    const-string v4, "versionCode"

    .line 91
    const-wide/16 v5, -0x1

    invoke-virtual {v1, v4, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    cmp-long v4, v4, v2

    if-nez v4, :cond_5

    const-string v4, "minVersionCode"

    .line 92
    const-wide v5, 0x7fffffffffffffffL

    invoke-virtual {v1, v4, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    cmp-long v2, v4, v2

    if-gtz v2, :cond_5

    .line 93
    invoke-static {v1}, Lcom/local/deepseekshell/HotPatchManager;->verifyManifest(Lorg/json/JSONObject;)Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_2

    .line 94
    :cond_2
    new-instance v2, Ljava/io/File;

    invoke-static {p0}, Lcom/local/deepseekshell/HotPatchManager;->activeDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    const-string v3, "payload.js"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 95
    const-string p0, "payloadSha256"

    const-string v3, ""

    invoke-virtual {v1, p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 96
    const-string v1, "[0-9a-f]{64}"

    invoke-virtual {p0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/32 v5, 0x400000

    cmp-long v1, v3, v5

    if-gtz v1, :cond_4

    .line 97
    invoke-static {v2}, Lcom/local/deepseekshell/HotPatchManager;->sha256(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_1

    .line 98
    :cond_3
    new-instance p0, Ljava/lang/String;

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 v2, 0x400000

    invoke-static {v1, v2}, Lcom/local/deepseekshell/HotPatchManager;->readAll(Ljava/io/InputStream;I)[B

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 99
    invoke-static {p0}, Lcom/local/deepseekshell/BuiltinPromptResources;->parseEnvelope(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 97
    :cond_4
    :goto_1
    return-object v0

    .line 93
    :cond_5
    :goto_2
    return-object v0

    .line 100
    :catch_0
    move-exception p0

    return-object v0
.end method

.method public static builtinPromptOverride(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 79
    const-string v0, "builtin_prompt_constitution.md"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 80
    :cond_0
    invoke-static {p0}, Lcom/local/deepseekshell/HotPatchManager;->builtinPromptData(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object p0

    const-string p1, "7f1d4b4e-3d5a-4b9c-8f21-6c2d9a7e5b15"

    invoke-static {p0, p1}, Lcom/local/deepseekshell/BuiltinPromptResources;->entry(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 81
    if-eqz p0, :cond_2

    const-string p1, "deleted"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const-string p1, "content"

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_2
    :goto_0
    return-object v0
.end method

.method private static delete(Ljava/io/File;)V
    .locals 4

    .line 260
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-static {v3}, Lcom/local/deepseekshell/HotPatchManager;->delete(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    return-void
.end method

.method private static download(Ljava/lang/String;Ljava/io/File;J)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 203
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 204
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 205
    const/16 v1, 0x2710

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 206
    const/16 v1, 0x7530

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 207
    const-string v1, "Accept"

    const-string v2, "application/zip,application/octet-stream"

    invoke-virtual {p0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 209
    :try_start_0
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_7

    .line 210
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v1

    .line 211
    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-lez v5, :cond_1

    cmp-long v1, v1, p2

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "\u8865\u4e01\u5927\u5c0f\u4e0e\u6e05\u5355\u4e0d\u4e00\u81f4"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 212
    :cond_1
    :goto_0
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    :try_start_1
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 213
    const/16 p1, 0x2000

    :try_start_2
    new-array p1, p1, [B

    .line 214
    :goto_1
    invoke-virtual {v1, p1}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_3

    .line 215
    int-to-long v6, v5

    add-long/2addr v3, v6

    .line 216
    const-wide/32 v6, 0x1000000

    cmp-long v6, v3, v6

    if-gtz v6, :cond_2

    cmp-long v6, v3, p2

    if-gtz v6, :cond_2

    .line 217
    invoke-virtual {v2, p1, v0, v5}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_1

    .line 216
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "\u8865\u4e01\u8fc7\u5927"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 219
    :cond_3
    cmp-long p1, v3, p2

    if-nez p1, :cond_5

    .line 220
    :try_start_3
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v1, :cond_4

    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 221
    :cond_4
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 222
    return-void

    .line 219
    :cond_5
    :try_start_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "\u8865\u4e01\u4e0b\u8f7d\u4e0d\u5b8c\u6574"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 212
    :catchall_0
    move-exception p1

    :try_start_6
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p2

    :try_start_7
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz v1, :cond_6

    :try_start_8
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p2

    :try_start_9
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_3
    throw p1

    .line 209
    :cond_7
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u8865\u4e01\u4e0b\u8f7d HTTP "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 221
    :catchall_4
    move-exception p1

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    throw p1
.end method

.method public static downloadAndInstall(Landroid/app/Activity;Lorg/json/JSONObject;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 115
    const-string v0, "artifactType"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "patch"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 116
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".dev"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "dev"

    goto :goto_0

    :cond_0
    const-string v0, "stable"

    .line 117
    :goto_0
    const-string v1, "channel"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 118
    const-string v0, "signingProfile"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "production"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const-string v0, "patchVersion"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_f

    .line 119
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "packageName"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 120
    const-string v0, "downloadUrl"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 121
    const-string v2, "https://shell.nixer.top/"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 122
    const-string v2, "sha256"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 123
    const-string v3, "[0-9a-f]{64}"

    invoke-virtual {v2, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_c

    .line 124
    const-string v4, "sizeBytes"

    const-wide/16 v5, -0x1

    invoke-virtual {p1, v4, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 125
    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-lez v6, :cond_b

    const-wide/32 v6, 0x1000000

    cmp-long v6, v4, v6

    if-gtz v6, :cond_b

    .line 127
    new-instance v6, Ljava/io/File;

    invoke-virtual {p0}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;

    move-result-object v7

    const-string v8, "hotpatch"

    invoke-direct {v6, v7, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 128
    new-instance v7, Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "staging-"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    invoke-virtual {v8, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v6, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 129
    invoke-virtual {v7}, Ljava/io/File;->mkdirs()Z

    move-result v8

    if-nez v8, :cond_2

    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v8

    if-eqz v8, :cond_1

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u65e0\u6cd5\u521b\u5efa\u8865\u4e01\u6682\u5b58\u76ee\u5f55"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 130
    :cond_2
    :goto_1
    new-instance v8, Ljava/io/File;

    const-string v9, "patch.zip"

    invoke-direct {v8, v7, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 132
    :try_start_0
    invoke-static {v0, v8, v4, v5}, Lcom/local/deepseekshell/HotPatchManager;->download(Ljava/lang/String;Ljava/io/File;J)V

    .line 133
    invoke-static {v8}, Lcom/local/deepseekshell/HotPatchManager;->sha256(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 134
    new-instance v0, Ljava/io/File;

    const-string v2, "payload"

    invoke-direct {v0, v7, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 135
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-eqz v2, :cond_9

    .line 136
    invoke-static {v8, v0}, Lcom/local/deepseekshell/HotPatchManager;->unzip(Ljava/io/File;Ljava/io/File;)V

    .line 137
    new-instance v2, Ljava/io/File;

    const-string v4, "manifest.json"

    invoke-direct {v2, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p0, v2, p1}, Lcom/local/deepseekshell/HotPatchManager;->parseManifest(Landroid/content/Context;Ljava/io/File;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    .line 138
    const-string v2, "payloadSha256"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 139
    new-instance v2, Ljava/io/File;

    const-string v4, "payload.js"

    invoke-direct {v2, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 140
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/32 v8, 0x400000

    cmp-long v4, v4, v8

    if-gtz v4, :cond_8

    .line 141
    invoke-virtual {v1, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-static {v2}, Lcom/local/deepseekshell/HotPatchManager;->sha256(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 142
    invoke-static {p0}, Lcom/local/deepseekshell/HotPatchManager;->activeDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 143
    new-instance v1, Ljava/io/File;

    const-string v2, "previous"

    invoke-direct {v1, v6, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 144
    invoke-static {v1}, Lcom/local/deepseekshell/HotPatchManager;->delete(Ljava/io/File;)V

    .line 145
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {p0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_2

    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u65e0\u6cd5\u4fdd\u5b58\u65e7\u8865\u4e01"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 146
    :cond_4
    :goto_2
    invoke-virtual {v0, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 147
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-virtual {v1, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 148
    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u65e0\u6cd5\u542f\u7528\u8865\u4e01"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 150
    :cond_6
    invoke-static {v1}, Lcom/local/deepseekshell/HotPatchManager;->delete(Ljava/io/File;)V

    .line 151
    sput-object p1, Lcom/local/deepseekshell/HotPatchManager;->cachedManifest:Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 156
    invoke-static {v7}, Lcom/local/deepseekshell/HotPatchManager;->delete(Ljava/io/File;)V

    .line 157
    nop

    .line 158
    return-void

    .line 141
    :cond_7
    :try_start_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u8865\u4e01\u5185\u5bb9\u6821\u9a8c\u5931\u8d25"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 140
    :cond_8
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u8865\u4e01\u7f3a\u5c11\u6709\u6548 payload.js"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 135
    :cond_9
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u65e0\u6cd5\u521b\u5efa\u8865\u4e01\u5185\u5bb9\u76ee\u5f55"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 133
    :cond_a
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u8865\u4e01 SHA-256 \u6821\u9a8c\u5931\u8d25"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 156
    :catchall_0
    move-exception p0

    goto :goto_3

    .line 152
    :catch_0
    move-exception p0

    .line 153
    :try_start_2
    invoke-static {v7}, Lcom/local/deepseekshell/HotPatchManager;->delete(Ljava/io/File;)V

    .line 154
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 156
    :goto_3
    invoke-static {v7}, Lcom/local/deepseekshell/HotPatchManager;->delete(Ljava/io/File;)V

    .line 157
    throw p0

    .line 125
    :cond_b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u8865\u4e01\u5927\u5c0f\u4e0d\u53d7\u652f\u6301"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 123
    :cond_c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u8865\u4e01\u7f3a\u5c11 SHA-256"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 121
    :cond_d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u8865\u4e01\u5730\u5740\u4e0d\u53d7\u4fe1\u4efb"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 119
    :cond_e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u8865\u4e01\u5305\u540d\u4e0d\u5339\u914d"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 118
    :cond_f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u8865\u4e01\u4e0d\u662f\u6b63\u5f0f\u7b7e\u540d\u7248\u672c"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 117
    :cond_10
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u8865\u4e01\u901a\u9053\u4e0d\u5339\u914d"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 115
    :cond_11
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u4e0d\u662f\u8d44\u6e90\u8865\u4e01"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static injectScript(Landroid/content/Context;Landroid/webkit/WebView;)V
    .locals 5

    .line 61
    invoke-static {p0}, Lcom/local/deepseekshell/HotPatchManager;->readManifest(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    .line 62
    invoke-static {v0}, Lcom/local/deepseekshell/HotPatchManager;->isFormalManifest(Lorg/json/JSONObject;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "versionCode"

    const-wide/16 v2, -0x1

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    invoke-static {p0}, Lcom/local/deepseekshell/HotPatchManager;->installedVersionCode(Landroid/content/Context;)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    goto :goto_2

    .line 63
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/local/deepseekshell/HotPatchManager;->activeDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    const-string v1, "payload.js"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 64
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/32 v3, 0x400000

    cmp-long p0, v1, v3

    if-lez p0, :cond_1

    goto :goto_1

    .line 66
    :cond_1
    :try_start_0
    new-instance p0, Ljava/lang/String;

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 v0, 0x400000

    invoke-static {v1, v0}, Lcom/local/deepseekshell/HotPatchManager;->readAll(Ljava/io/InputStream;I)[B

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "(function(){try{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "}catch(e){}})();"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 68
    :catch_0
    move-exception p0

    :goto_0
    nop

    .line 69
    return-void

    .line 64
    :cond_2
    :goto_1
    return-void

    .line 62
    :cond_3
    :goto_2
    return-void
.end method

.method public static install(Landroid/app/Activity;Landroid/webkit/WebView;)V
    .locals 2

    .line 48
    new-instance v0, Lcom/local/deepseekshell/HotPatchManager$Bridge;

    invoke-direct {v0, p0}, Lcom/local/deepseekshell/HotPatchManager$Bridge;-><init>(Landroid/app/Activity;)V

    const-string v1, "ShellPatch"

    invoke-virtual {p1, v0, v1}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 49
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/local/deepseekshell/HotPatchManager;->scheduleInjection(Landroid/app/Activity;Landroid/webkit/WebView;I)V

    .line 50
    return-void
.end method

.method private static installedVersionCode(Landroid/content/Context;)J
    .locals 2

    .line 252
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 253
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    int-to-long v0, p0

    :goto_0
    return-wide v0

    .line 254
    :catch_0
    move-exception p0

    const-wide v0, 0x7fffffffffffffffL

    return-wide v0
.end method

.method private static isFormalManifest(Lorg/json/JSONObject;)Z
    .locals 4

    .line 194
    const/4 v0, 0x0

    if-eqz p0, :cond_1

    const-string v1, "schema"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    .line 195
    const-string v1, "channel"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "stable"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "dev"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 196
    :cond_0
    const-string v1, "signingProfile"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "production"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 197
    const-string v1, "patchVersion"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    if-lez v1, :cond_1

    .line 198
    const-string v1, "patchId"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "[A-Za-z0-9._-]{3,96}"

    invoke-virtual {v1, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 199
    const-string v1, "signature"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v1, 0x28

    if-le p0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    nop

    .line 194
    :goto_0
    return v0
.end method

.method static synthetic lambda$scheduleInjection$0(Landroid/app/Activity;Landroid/webkit/WebView;I)V
    .locals 0

    .line 55
    invoke-static {p0, p1}, Lcom/local/deepseekshell/HotPatchManager;->injectScript(Landroid/content/Context;Landroid/webkit/WebView;)V

    .line 56
    add-int/lit8 p2, p2, 0x1

    invoke-static {p0, p1, p2}, Lcom/local/deepseekshell/HotPatchManager;->scheduleInjection(Landroid/app/Activity;Landroid/webkit/WebView;I)V

    .line 57
    return-void
.end method

.method private static parseManifest(Landroid/content/Context;Ljava/io/File;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 161
    new-instance v0, Ljava/lang/String;

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 p1, 0x20000

    invoke-static {v1, p1}, Lcom/local/deepseekshell/HotPatchManager;->readAll(Ljava/io/InputStream;I)[B

    move-result-object p1

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 162
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 163
    const-string v0, "schema"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_8

    .line 164
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "packageName"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 165
    invoke-static {p1}, Lcom/local/deepseekshell/HotPatchManager;->isFormalManifest(Lorg/json/JSONObject;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 166
    invoke-static {p0}, Lcom/local/deepseekshell/HotPatchManager;->installedVersionCode(Landroid/content/Context;)J

    move-result-wide v2

    .line 167
    const-string p0, "minVersionCode"

    invoke-virtual {p1, p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    int-to-long v4, p0

    cmp-long p0, v4, v2

    if-gtz p0, :cond_5

    .line 168
    const-wide/16 v4, -0x1

    const-string p0, "versionCode"

    invoke-virtual {p1, p0, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    cmp-long v0, v4, v2

    if-nez v0, :cond_4

    .line 169
    invoke-virtual {p1, p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, -0x1

    invoke-virtual {p2, p0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    if-ne v0, p0, :cond_3

    .line 170
    const-string p0, "patchVersion"

    invoke-virtual {p1, p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p2, p0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    if-ne v0, p0, :cond_2

    .line 171
    const-string p0, "payloadSha256"

    const-string p2, ""

    invoke-virtual {p1, p0, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_1

    .line 172
    invoke-static {p1}, Lcom/local/deepseekshell/HotPatchManager;->verifyManifest(Lorg/json/JSONObject;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 173
    return-object p1

    .line 172
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u8865\u4e01\u7b7e\u540d\u6821\u9a8c\u5931\u8d25"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 171
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u8865\u4e01\u6e05\u5355\u7f3a\u5c11\u5185\u5bb9\u54c8\u5e0c"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 170
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u8865\u4e01\u5e8f\u53f7\u4e0e\u6e05\u5355\u4e0d\u4e00\u81f4"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 169
    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u8865\u4e01\u7248\u672c\u4e0e\u6e05\u5355\u4e0d\u4e00\u81f4"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 168
    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u8865\u4e01\u76ee\u6807\u5b89\u88c5\u5305\u7248\u672c\u4e0d\u5339\u914d"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 167
    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u8865\u4e01\u4e0d\u9002\u7528\u4e8e\u5f53\u524d\u7248\u672c"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 165
    :cond_6
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u8865\u4e01\u4e0d\u662f\u6b63\u5f0f\u7b7e\u540d\u7248\u672c"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 164
    :cond_7
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u8865\u4e01\u6e05\u5355\u5305\u540d\u4e0d\u5339\u914d"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 163
    :cond_8
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u8865\u4e01\u6e05\u5355\u7248\u672c\u4e0d\u652f\u6301"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static promptLimit(Landroid/content/Context;)I
    .locals 0

    .line 74
    const p0, 0x30d40

    return p0
.end method

.method private static readAll(Ljava/io/InputStream;I)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 258
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/16 v1, 0x2000

    :try_start_1
    new-array v1, v1, [B

    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    add-int/2addr v3, v2

    if-gt v3, p1, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v1, "\u6587\u4ef6\u8fc7\u5927"

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_2
    return-object p1

    :catchall_0
    move-exception p1

    :try_start_3
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz p0, :cond_3

    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    throw p1
.end method

.method private static readManifest(Landroid/content/Context;)Lorg/json/JSONObject;
    .locals 4

    .line 243
    sget-object v0, Lcom/local/deepseekshell/HotPatchManager;->cachedManifest:Lorg/json/JSONObject;

    if-eqz v0, :cond_0

    return-object v0

    .line 244
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/local/deepseekshell/HotPatchManager;->activeDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    const-string v1, "manifest.json"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 245
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    const/4 v1, 0x0

    if-nez p0, :cond_1

    return-object v1

    .line 246
    :cond_1
    :try_start_0
    new-instance p0, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 v0, 0x20000

    invoke-static {v3, v0}, Lcom/local/deepseekshell/HotPatchManager;->readAll(Ljava/io/InputStream;I)[B

    move-result-object v0

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {p0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    sput-object p0, Lcom/local/deepseekshell/HotPatchManager;->cachedManifest:Lorg/json/JSONObject;

    sget-object p0, Lcom/local/deepseekshell/HotPatchManager;->cachedManifest:Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 247
    :catch_0
    move-exception p0

    return-object v1
.end method

.method private static scheduleInjection(Landroid/app/Activity;Landroid/webkit/WebView;I)V
    .locals 3

    .line 53
    const/16 v0, 0x8

    if-le p2, v0, :cond_0

    return-void

    .line 54
    :cond_0
    new-instance v0, Lcom/local/deepseekshell/HotPatchManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1, p2}, Lcom/local/deepseekshell/HotPatchManager$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Landroid/webkit/WebView;I)V

    .line 57
    if-nez p2, :cond_1

    const-wide/16 v1, 0x2bc

    goto :goto_0

    :cond_1
    const-wide/16 v1, 0x384

    .line 54
    :goto_0
    invoke-virtual {p1, v0, v1, v2}, Landroid/webkit/WebView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 58
    return-void
.end method

.method private static sha256(Ljava/io/File;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 259
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/16 p0, 0x2000

    :try_start_0
    new-array p0, p0, [B

    :goto_0
    invoke-virtual {v1, p0}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    const/4 v4, 0x0

    if-eq v2, v3, :cond_0

    invoke-virtual {v0, p0, v4, v2}, Ljava/security/MessageDigest;->update([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    array-length v1, v0

    :goto_1
    if-ge v4, v1, :cond_1

    aget-byte v2, v0, v4

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    and-int/lit16 v2, v2, 0xff

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v5, "%02x"

    invoke-static {v3, v5, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
.end method

.method public static status(Landroid/content/Context;)Lorg/json/JSONObject;
    .locals 4

    .line 104
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 106
    :try_start_0
    invoke-static {p0}, Lcom/local/deepseekshell/HotPatchManager;->readManifest(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v1

    .line 107
    const-string v2, "active"

    invoke-static {v1}, Lcom/local/deepseekshell/HotPatchManager;->isFormalManifest(Lorg/json/JSONObject;)Z

    move-result v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 108
    invoke-static {v1}, Lcom/local/deepseekshell/HotPatchManager;->isFormalManifest(Lorg/json/JSONObject;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "manifest"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 109
    :cond_0
    const-string v1, "promptMaxLength"

    invoke-static {p0}, Lcom/local/deepseekshell/HotPatchManager;->promptLimit(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 110
    :catch_0
    move-exception p0

    :goto_0
    nop

    .line 111
    return-object v0
.end method

.method private static unzip(Ljava/io/File;Ljava/io/File;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 225
    new-instance v0, Ljava/util/zip/ZipInputStream;

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v1}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    .line 226
    const/4 p0, 0x0

    move v1, p0

    .line 227
    :goto_0
    :try_start_0
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 228
    add-int/lit8 v1, v1, 0x1

    .line 229
    const/4 v3, 0x4

    if-gt v1, v3, :cond_4

    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_4

    .line 230
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v2

    .line 231
    const-string v3, "manifest.json"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "payload.js"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u8865\u4e01\u5305\u542b\u672a\u5141\u8bb8\u7684\u6587\u4ef6"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 232
    :cond_1
    :goto_1
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 233
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 234
    const/16 v3, 0x2000

    :try_start_1
    new-array v3, v3, [B

    const-wide/16 v4, 0x0

    .line 235
    :goto_2
    invoke-virtual {v0, v3}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_3

    int-to-long v7, v6

    add-long/2addr v4, v7

    const-wide/32 v7, 0x400000

    cmp-long v7, v4, v7

    if-gtz v7, :cond_2

    invoke-virtual {v2, v3, p0, v6}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_2

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u8865\u4e01\u6587\u4ef6\u8fc7\u5927"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 236
    :cond_3
    :try_start_2
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    .line 237
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->closeEntry()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 238
    goto :goto_0

    .line 233
    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p0

    .line 229
    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u8865\u4e01\u6587\u4ef6\u6e05\u5355\u8fc7\u5927"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 239
    :cond_5
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->close()V

    .line 240
    return-void

    .line 225
    :catchall_2
    move-exception p0

    :try_start_5
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw p0
.end method

.method private static verifyManifest(Lorg/json/JSONObject;)Z
    .locals 5

    .line 178
    const-string v0, "|"

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "schema"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "channel"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "signingProfile"

    .line 179
    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "patchId"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "patchVersion"

    .line 180
    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "packageName"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "versionCode"

    .line 181
    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "minVersionCode"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "promptMaxLength"

    .line 182
    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "versionName"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "payloadSha256"

    .line 183
    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 184
    const-string v2, "MIIDHDCCAgSgAwIBAgIJALLM+BUGtcsHMA0GCSqGSIb3DQEBDAUAMDwxCzAJBgNVBAYTAkNOMQ4wDAYDVQQKEwVOaXhlcjEdMBsGA1UEAxMURGVlcFNlZWsgU2hlbGwgUGF0Y2gwHhcNMjYwOTI4MTUzMTUxWhcNMzYwOTI1MTUzMTUxWjA8MQswCQYDVQQGEwJDTjEOMAwGA1UEChMFTml4ZXIxHTAbBgNVBAMTFERlZXBTZWVrIFNoZWxsIFBhdGNoMIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAycVE5ssIiF/GjeUyQFvw55a8DhL7GpEEYMIMUZQjcljGJwfC6B0UABVMfWY2elW6w4SAeJ3p/y17Tt2Hq0VnHMfCtNzJqSjQVqFO+BiDXJjh34DRaBildYxtK0HD2VoeIx38caNHa+rX2eJfFANrQagv8lhf0Dyo2YF2ZrOLLNLG1NhTSQ4rC1zZb1jb0Ep6/r6lwdqq0xvt8SPP9EBhrN8m33x6ekwSG5ni6bwwE7/uQ2cl104l0X4o20mZZlFLCa0Xwv9sBk6TFvTc7RTj0YZj9Kyczwp9Qp+6K4VbGgClnGVASCHwUCrSLmA8ZqQclY5MjpkPrfdiULcJAZJ2IQIDAQABoyEwHzAdBgNVHQ4EFgQUVmLtnogyf5KTslUzODL2YqcjiaowDQYJKoZIhvcNAQEMBQADggEBAKOCP+f0vdyv5Xwi3uk+8TihseYlR5F03WIVaDc8gkqKfYKXjQ+Mhpi21zL/mHjvzvvQat3vdpMZtO/lIRvw9oMcURZxgCeTqY/+Wp7AEiTWdLpJHaTanbBOe8Uj217wbb6m5US44xRuevbTxkAO8z912XpqrKN/9Gfx2RE+8/GdO43sVxYWIFXWmd6AKuvMRsFOHIcihum7EgLus0oSChqEwio7LGkt1fE7fbDJ9GFGu48kWLQz26J8B766fV5H/0kasLfF9+6bFJ9F+h2uliPqblv0rwZJE+asntN2PuszsRW2Z59zwPwgmJhVsiXpKhhmsNbCsi/j+alczm2FTaU="

    invoke-static {v2, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v2

    .line 185
    const-string v3, "X.509"

    invoke-static {v3}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v3

    new-instance v4, Ljava/io/ByteArrayInputStream;

    invoke-direct {v4, v2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 186
    invoke-virtual {v3, v4}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object v2

    invoke-virtual {v2}, Ljava/security/cert/Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v2

    .line 187
    const-string v3, "SHA256withRSA"

    invoke-static {v3}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    move-result-object v3

    .line 188
    invoke-virtual {v3, v2}, Ljava/security/Signature;->initVerify(Ljava/security/PublicKey;)V

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/security/Signature;->update([B)V

    .line 189
    const-string v0, "signature"

    const-string v2, ""

    invoke-virtual {p0, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/security/Signature;->verify([B)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 190
    :catch_0
    move-exception p0

    return v1
.end method
