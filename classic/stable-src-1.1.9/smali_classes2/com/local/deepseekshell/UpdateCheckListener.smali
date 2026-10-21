.class public final Lcom/local/deepseekshell/UpdateCheckListener;
.super Ljava/lang/Object;
.source "UpdateCheckListener.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# static fields
.field private static final API_ROOT:Ljava/lang/String; = "https://shell.nixer.top/"

.field private static final ENTRY_CHECK:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static volatile lastEntryCheck:J


# instance fields
.field private final activity:Landroid/app/Activity;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 24
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Lcom/local/deepseekshell/UpdateCheckListener;->ENTRY_CHECK:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/UpdateCheckListener;->activity:Landroid/app/Activity;

    return-void
.end method

.method private check()Lorg/json/JSONObject;
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 54
    const-string v0, "patchId"

    const-string v1, "patchVersion"

    iget-object v2, p0, Lcom/local/deepseekshell/UpdateCheckListener;->activity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    iget-object v3, p0, Lcom/local/deepseekshell/UpdateCheckListener;->activity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    .line 55
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1c

    if-lt v3, v5, :cond_0

    invoke-virtual {v2}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v5

    goto :goto_0

    :cond_0
    iget v3, v2, Landroid/content/pm/PackageInfo;->versionCode:I

    int-to-long v5, v3

    .line 56
    :goto_0
    iget-object v3, v2, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    const-string v7, ""

    if-nez v3, :cond_1

    move-object v2, v7

    goto :goto_1

    :cond_1
    iget-object v2, v2, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 57
    :goto_1
    iget-object v3, p0, Lcom/local/deepseekshell/UpdateCheckListener;->activity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v8, ".dev"

    invoke-virtual {v3, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    .line 58
    if-eqz v3, :cond_2

    const-string v8, "dev"

    goto :goto_2

    :cond_2
    const-string v8, "stable"

    .line 59
    :goto_2
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "https://shell.nixer.top/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    if-eqz v3, :cond_3

    const-string v7, "dev/"

    :cond_3
    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "api/v1/updates/check"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 60
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "?channel="

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, "&packageName="

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v9, p0, Lcom/local/deepseekshell/UpdateCheckListener;->activity:Landroid/app/Activity;

    invoke-virtual {v9}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v9

    const-string v10, "UTF-8"

    invoke-static {v9, v10}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, "&versionCode="

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, "&versionName="

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 61
    invoke-static {v2, v10}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, "&hotPatch=1"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 63
    new-instance v9, Ljava/net/URL;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v9, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    check-cast v3, Ljava/net/HttpURLConnection;

    .line 64
    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 v7, 0x1f40

    invoke-virtual {v3, v7}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    invoke-virtual {v3, v7}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 65
    const-string v7, "Accept"

    const-string v9, "application/json"

    invoke-virtual {v3, v7, v9}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "DeepSeek-Shell-Free/"

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v7, "User-Agent"

    invoke-virtual {v3, v7, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    :try_start_0
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    const/16 v7, 0xc8

    if-ne v2, v7, :cond_12

    .line 68
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getContentType()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_11

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_11

    .line 69
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const-wide/32 v11, 0x10000

    cmp-long v2, v9, v11

    const-string v7, "\u54cd\u5e94\u8fc7\u5927"

    if-gtz v2, :cond_10

    .line 70
    :try_start_1
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/16 v10, 0x1000

    :try_start_2
    new-array v10, v10, [B

    :goto_3
    invoke-virtual {v9, v10}, Ljava/io/InputStream;->read([B)I

    move-result v11

    const/4 v12, -0x1

    if-eq v11, v12, :cond_5

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v12

    add-int/2addr v12, v11

    const/high16 v13, 0x10000

    if-gt v12, v13, :cond_4

    invoke-virtual {v2, v10, v4, v11}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_3

    :cond_4
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_5
    if-eqz v9, :cond_6

    :try_start_3
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V

    .line 71
    :cond_6
    new-instance v7, Lorg/json/JSONObject;

    new-instance v9, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    sget-object v10, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v9, v2, v10}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v7, v9}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 72
    const-string v2, "ok"

    invoke-virtual {v7, v2, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 73
    const-string v2, "update"

    invoke-virtual {v7, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 74
    const-string v7, "patch"

    const/4 v9, 0x0

    const-string v10, "artifactType"

    const-string v11, "versionCode"

    if-eqz v2, :cond_8

    :try_start_4
    const-string v13, "apk"

    invoke-virtual {v2, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_8

    .line 75
    const-wide/16 v13, -0x1

    invoke-virtual {v2, v11, v13, v14}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    cmp-long v13, v13, v5

    if-gtz v13, :cond_7

    .line 95
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 75
    return-object v9

    .line 76
    :cond_7
    :try_start_5
    iget-object v13, p0, Lcom/local/deepseekshell/UpdateCheckListener;->activity:Landroid/app/Activity;

    invoke-virtual {v13}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v13

    invoke-static {v2, v13, v5, v6}, Lcom/local/deepseekshell/ApkUpdatePolicy;->read(Lorg/json/JSONObject;Ljava/lang/String;J)Lcom/local/deepseekshell/ApkUpdatePolicy$Release;

    goto :goto_4

    .line 77
    :cond_8
    if-eqz v2, :cond_a

    invoke-virtual {v2, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v7, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_9

    goto :goto_4

    .line 78
    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "\u4e0d\u652f\u6301\u7684\u66f4\u65b0\u7c7b\u578b"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 80
    :cond_a
    :goto_4
    if-eqz v2, :cond_d

    invoke-virtual {v2, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_d

    .line 85
    const-string v7, "channel"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c

    const-string v7, "production"

    const-string v8, "signingProfile"

    .line 86
    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c

    .line 87
    invoke-virtual {v2, v1, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    const/4 v7, 0x1

    if-lt v4, v7, :cond_c

    .line 88
    invoke-virtual {v2, v11, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    int-to-long v7, v4

    cmp-long v4, v7, v5

    if-eqz v4, :cond_b

    goto :goto_5

    .line 89
    :cond_b
    iget-object v4, p0, Lcom/local/deepseekshell/UpdateCheckListener;->activity:Landroid/app/Activity;

    invoke-static {v4}, Lcom/local/deepseekshell/HotPatchManager;->status(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "manifest"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 90
    if-eqz v4, :cond_d

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 91
    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    if-ne v0, v5, :cond_d

    .line 92
    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    if-lt v0, v1, :cond_d

    .line 95
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 92
    return-object v9

    .line 88
    :cond_c
    :goto_5
    nop

    .line 95
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 88
    return-object v9

    .line 94
    :cond_d
    nop

    .line 95
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 94
    return-object v2

    .line 72
    :cond_e
    :try_start_6
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "error"

    const-string v2, "\u63a5\u53e3\u672a\u8fd4\u56de\u6709\u6548\u72b6\u6001"

    invoke-virtual {v7, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 70
    :catchall_0
    move-exception v0

    if-eqz v9, :cond_f

    :try_start_7
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_6

    :catchall_1
    move-exception v1

    :try_start_8
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_f
    :goto_6
    throw v0

    .line 69
    :cond_10
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 68
    :cond_11
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "\u8fd4\u56de\u7c7b\u578b\u4e0d\u662f JSON"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 67
    :cond_12
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HTTP "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 95
    :catchall_2
    move-exception v0

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    throw v0
.end method

.method public static checkOnEntry(Landroid/app/Activity;)V
    .locals 6

    .line 30
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 31
    sget-wide v2, Lcom/local/deepseekshell/UpdateCheckListener;->lastEntryCheck:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0x927c0

    cmp-long v2, v2, v4

    if-ltz v2, :cond_1

    sget-object v2, Lcom/local/deepseekshell/UpdateCheckListener;->ENTRY_CHECK:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 32
    :cond_0
    sput-wide v0, Lcom/local/deepseekshell/UpdateCheckListener;->lastEntryCheck:J

    .line 33
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/local/deepseekshell/UpdateCheckListener$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/local/deepseekshell/UpdateCheckListener$$ExternalSyntheticLambda6;-><init>(Landroid/app/Activity;)V

    const-string p0, "shell-update-entry-check"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 39
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 40
    return-void

    .line 31
    :cond_1
    :goto_0
    return-void
.end method

.method private download(Lorg/json/JSONObject;)V
    .locals 3

    .line 112
    new-instance v0, Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/local/deepseekshell/UpdateCheckListener;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    const-string v1, "\u6b63\u5728\u4e0b\u8f7d\u70ed\u8865\u4e01"

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    const-string v1, "\u6821\u9a8c\u5e76\u88c5\u5165\u4e2d\u2026"

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 113
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/local/deepseekshell/UpdateCheckListener$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, p1, v0}, Lcom/local/deepseekshell/UpdateCheckListener$$ExternalSyntheticLambda5;-><init>(Lcom/local/deepseekshell/UpdateCheckListener;Lorg/json/JSONObject;Landroid/app/ProgressDialog;)V

    const-string p1, "shell-patch-download"

    invoke-direct {v1, v2, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 114
    return-void
.end method

.method static synthetic lambda$checkOnEntry$0(Landroid/app/Activity;)V
    .locals 3

    .line 35
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Lcom/local/deepseekshell/UpdateCheckListener;

    invoke-direct {v1, p0}, Lcom/local/deepseekshell/UpdateCheckListener;-><init>(Landroid/app/Activity;)V

    invoke-direct {v1}, Lcom/local/deepseekshell/UpdateCheckListener;->check()Lorg/json/JSONObject;

    move-result-object v1

    .line 36
    if-eqz v1, :cond_0

    new-instance v2, Lcom/local/deepseekshell/UpdateCheckListener$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, v1}, Lcom/local/deepseekshell/UpdateCheckListener$$ExternalSyntheticLambda7;-><init>(Landroid/app/Activity;Lorg/json/JSONObject;)V

    invoke-virtual {p0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 38
    :catchall_0
    move-exception p0

    sget-object v1, Lcom/local/deepseekshell/UpdateCheckListener;->ENTRY_CHECK:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    throw p0

    .line 37
    :catch_0
    move-exception p0

    .line 38
    :cond_0
    :goto_0
    sget-object p0, Lcom/local/deepseekshell/UpdateCheckListener;->ENTRY_CHECK:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 39
    return-void
.end method

.method static synthetic lambda$checkOnEntry$1(Landroid/app/Activity;Lorg/json/JSONObject;)V
    .locals 1

    .line 36
    new-instance v0, Lcom/local/deepseekshell/UpdateCheckListener;

    invoke-direct {v0, p0}, Lcom/local/deepseekshell/UpdateCheckListener;-><init>(Landroid/app/Activity;)V

    invoke-direct {v0, p1}, Lcom/local/deepseekshell/UpdateCheckListener;->showUpdate(Lorg/json/JSONObject;)V

    return-void
.end method

.method private showMessage(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 116
    iget-object v0, p0, Lcom/local/deepseekshell/UpdateCheckListener;->activity:Landroid/app/Activity;

    new-instance v1, Lcom/local/deepseekshell/UpdateCheckListener$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/local/deepseekshell/UpdateCheckListener$$ExternalSyntheticLambda0;-><init>(Lcom/local/deepseekshell/UpdateCheckListener;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private showUpdate(Lorg/json/JSONObject;)V
    .locals 6

    .line 99
    iget-object v0, p0, Lcom/local/deepseekshell/UpdateCheckListener;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 100
    :cond_0
    if-nez p1, :cond_1

    const-string p1, "\u68c0\u67e5\u66f4\u65b0"

    const-string v0, "\u5f53\u524d\u5df2\u662f\u6700\u65b0\u7248\u672c\u3002"

    invoke-direct {p0, p1, v0}, Lcom/local/deepseekshell/UpdateCheckListener;->showMessage(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 101
    :cond_1
    const-string v0, "artifactType"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 102
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u53d1\u73b0\u65b0\u7248\u672c\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "versionName"

    const-string v4, "\u672a\u77e5\u7248\u672c"

    invoke-virtual {p1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\uff08"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "versionCode"

    const/4 v4, 0x0

    invoke-virtual {p1, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\uff09"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 103
    const-string v3, "releaseNotes"

    invoke-virtual {p1, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v5, 0x5dc

    if-le v3, v5, :cond_2

    invoke-virtual {v1, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 104
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "patch"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    const-string v5, "\u7c7b\u578b\uff1a\u70ed\u8865\u4e01\n"

    goto :goto_0

    :cond_3
    const-string v5, "\u7c7b\u578b\uff1a\u5b8c\u6574\u5b89\u88c5\u5305\n"

    :goto_0
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 105
    new-instance v3, Landroid/app/AlertDialog$Builder;

    iget-object v5, p0, Lcom/local/deepseekshell/UpdateCheckListener;->activity:Landroid/app/Activity;

    invoke-direct {v3, v5}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u7a0d\u540e"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 106
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Lcom/local/deepseekshell/UpdateCheckListener$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lcom/local/deepseekshell/UpdateCheckListener$$ExternalSyntheticLambda3;-><init>(Lcom/local/deepseekshell/UpdateCheckListener;Lorg/json/JSONObject;)V

    const-string p1, "\u4e0b\u8f7d\u5e76\u5b89\u88c5"

    invoke-virtual {v1, p1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_1

    .line 107
    :cond_4
    new-instance v0, Lcom/local/deepseekshell/UpdateCheckListener$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1}, Lcom/local/deepseekshell/UpdateCheckListener$$ExternalSyntheticLambda4;-><init>(Lcom/local/deepseekshell/UpdateCheckListener;Lorg/json/JSONObject;)V

    const-string p1, "\u4e0b\u8f7d\u5b8c\u6574\u5b89\u88c5\u5305"

    invoke-virtual {v1, p1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 108
    :goto_1
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-static {p1}, Lcom/local/deepseekshell/MiuiStyle;->applyDialog(Landroid/app/AlertDialog;)V

    .line 109
    return-void
.end method


# virtual methods
.method synthetic lambda$download$0$com-local-deepseekshell-UpdateCheckListener(Lorg/json/JSONObject;Landroid/app/ProgressDialog;)V
    .locals 2

    .line 113
    :try_start_0
    iget-object v0, p0, Lcom/local/deepseekshell/UpdateCheckListener;->activity:Landroid/app/Activity;

    invoke-static {v0, p1}, Lcom/local/deepseekshell/HotPatchManager;->downloadAndInstall(Landroid/app/Activity;Lorg/json/JSONObject;)V

    iget-object p1, p0, Lcom/local/deepseekshell/UpdateCheckListener;->activity:Landroid/app/Activity;

    new-instance v0, Lcom/local/deepseekshell/UpdateCheckListener$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0, p2}, Lcom/local/deepseekshell/UpdateCheckListener$$ExternalSyntheticLambda8;-><init>(Lcom/local/deepseekshell/UpdateCheckListener;Landroid/app/ProgressDialog;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    iget-object v0, p0, Lcom/local/deepseekshell/UpdateCheckListener;->activity:Landroid/app/Activity;

    new-instance v1, Lcom/local/deepseekshell/UpdateCheckListener$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p2, p1}, Lcom/local/deepseekshell/UpdateCheckListener$$ExternalSyntheticLambda9;-><init>(Lcom/local/deepseekshell/UpdateCheckListener;Landroid/app/ProgressDialog;Ljava/lang/Exception;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$download$1$com-local-deepseekshell-UpdateCheckListener(Landroid/app/ProgressDialog;)V
    .locals 2

    .line 113
    invoke-virtual {p1}, Landroid/app/ProgressDialog;->dismiss()V

    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/local/deepseekshell/UpdateCheckListener;->activity:Landroid/app/Activity;

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "\u70ed\u8865\u4e01\u5df2\u5b89\u88c5"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u8865\u4e01\u5df2\u5b89\u5168\u88c5\u5165\uff0c\u91cd\u542f\u5e94\u7528\u540e\u751f\u6548\u3002"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/local/deepseekshell/UpdateCheckListener$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0}, Lcom/local/deepseekshell/UpdateCheckListener$$ExternalSyntheticLambda10;-><init>(Lcom/local/deepseekshell/UpdateCheckListener;)V

    const-string v1, "\u7acb\u5373\u91cd\u542f"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u7a0d\u540e"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$download$2$com-local-deepseekshell-UpdateCheckListener(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 113
    iget-object p1, p0, Lcom/local/deepseekshell/UpdateCheckListener;->activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->recreate()V

    return-void
.end method

.method synthetic lambda$download$3$com-local-deepseekshell-UpdateCheckListener(Landroid/app/ProgressDialog;Ljava/lang/Exception;)V
    .locals 0

    .line 113
    invoke-virtual {p1}, Landroid/app/ProgressDialog;->dismiss()V

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    const-string p1, "\u8865\u4e01\u672a\u4fee\u6539\uff0c\u5e94\u7528\u4fdd\u6301\u539f\u72b6"

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    :goto_0
    const-string p2, "\u70ed\u8865\u4e01\u5b89\u88c5\u5931\u8d25"

    invoke-direct {p0, p2, p1}, Lcom/local/deepseekshell/UpdateCheckListener;->showMessage(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onClick$0$com-local-deepseekshell-UpdateCheckListener()V
    .locals 3

    .line 45
    :try_start_0
    invoke-direct {p0}, Lcom/local/deepseekshell/UpdateCheckListener;->check()Lorg/json/JSONObject;

    move-result-object v0

    .line 46
    iget-object v1, p0, Lcom/local/deepseekshell/UpdateCheckListener;->activity:Landroid/app/Activity;

    new-instance v2, Lcom/local/deepseekshell/UpdateCheckListener$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Lcom/local/deepseekshell/UpdateCheckListener$$ExternalSyntheticLambda1;-><init>(Lcom/local/deepseekshell/UpdateCheckListener;Lorg/json/JSONObject;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 49
    goto :goto_1

    .line 47
    :catch_0
    move-exception v0

    .line 48
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    const-string v0, "\u6682\u65f6\u65e0\u6cd5\u8fde\u63a5\u66f4\u65b0\u63a5\u53e3"

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    :goto_0
    const-string v1, "\u66f4\u65b0\u68c0\u67e5\u5931\u8d25"

    invoke-direct {p0, v1, v0}, Lcom/local/deepseekshell/UpdateCheckListener;->showMessage(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    :goto_1
    return-void
.end method

.method synthetic lambda$onClick$1$com-local-deepseekshell-UpdateCheckListener(Lorg/json/JSONObject;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/UpdateCheckListener;->showUpdate(Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$showMessage$0$com-local-deepseekshell-UpdateCheckListener(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 116
    iget-object v0, p0, Lcom/local/deepseekshell/UpdateCheckListener;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/local/deepseekshell/UpdateCheckListener;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "\u77e5\u9053\u4e86"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_0
    return-void
.end method

.method synthetic lambda$showUpdate$0$com-local-deepseekshell-UpdateCheckListener(Lorg/json/JSONObject;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 106
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/UpdateCheckListener;->download(Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$showUpdate$1$com-local-deepseekshell-UpdateCheckListener(Lorg/json/JSONObject;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 107
    iget-object p2, p0, Lcom/local/deepseekshell/UpdateCheckListener;->activity:Landroid/app/Activity;

    invoke-static {p2, p1}, Lcom/local/deepseekshell/ApkUpdateManager;->download(Landroid/app/Activity;Lorg/json/JSONObject;)V

    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 43
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lcom/local/deepseekshell/UpdateCheckListener$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0}, Lcom/local/deepseekshell/UpdateCheckListener$$ExternalSyntheticLambda2;-><init>(Lcom/local/deepseekshell/UpdateCheckListener;)V

    const-string v0, "shell-update-check"

    invoke-direct {p1, p2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 50
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 51
    return-void
.end method
