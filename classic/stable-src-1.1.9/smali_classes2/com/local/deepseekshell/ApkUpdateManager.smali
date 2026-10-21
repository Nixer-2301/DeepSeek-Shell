.class public final Lcom/local/deepseekshell/ApkUpdateManager;
.super Ljava/lang/Object;
.source "ApkUpdateManager.java"


# static fields
.field private static final DOWNLOADING:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 29
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Lcom/local/deepseekshell/ApkUpdateManager;->DOWNLOADING:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static code(Landroid/content/pm/PackageInfo;)J
    .locals 2

    .line 102
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I

    int-to-long v0, p0

    :goto_0
    return-wide v0
.end method

.method public static download(Landroid/app/Activity;Lorg/json/JSONObject;)V
    .locals 6

    .line 33
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 34
    :cond_0
    sget-object v0, Lcom/local/deepseekshell/ApkUpdateManager;->DOWNLOADING:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_1

    const-string p1, "\u6b63\u5728\u4e0b\u8f7d"

    const-string v0, "\u8bf7\u7b49\u5f85\u5f53\u524d\u4e0b\u8f7d\u5b8c\u6210\u3002"

    invoke-static {p0, p1, v0}, Lcom/local/deepseekshell/ApkUpdateManager;->message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 37
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 38
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0}, Lcom/local/deepseekshell/ApkUpdateManager;->code(Landroid/content/pm/PackageInfo;)J

    move-result-wide v4

    invoke-static {p1, v3, v4, v5}, Lcom/local/deepseekshell/ApkUpdatePolicy;->read(Lorg/json/JSONObject;Ljava/lang/String;J)Lcom/local/deepseekshell/ApkUpdatePolicy$Release;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 39
    nop

    .line 40
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    .line 41
    new-instance v3, Landroid/app/ProgressDialog;

    invoke-direct {v3, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    .line 42
    const-string v4, "\u6b63\u5728\u4e0b\u8f7d\u5b8c\u6574\u5b89\u88c5\u5305"

    invoke-virtual {v3, v4}, Landroid/app/ProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    const-string v4, "\u4e0b\u8f7d\u540e\u5c06\u6821\u9a8c\u5927\u5c0f\u3001SHA-256\u3001\u5305\u540d\u548c\u7b7e\u540d\u3002"

    invoke-virtual {v3, v4}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 43
    invoke-virtual {v3, v2}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    const/16 v2, 0x64

    invoke-virtual {v3, v2}, Landroid/app/ProgressDialog;->setMax(I)V

    invoke-virtual {v3, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 44
    new-instance v1, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda1;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;)V

    const/4 v2, -0x2

    const-string v4, "\u53d6\u6d88"

    invoke-virtual {v3, v2, v4, v1}, Landroid/app/ProgressDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 45
    invoke-virtual {v3}, Landroid/app/ProgressDialog;->show()V

    invoke-static {v3}, Lcom/local/deepseekshell/MiuiStyle;->applyDialog(Landroid/app/AlertDialog;)V

    .line 46
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, p1, v0, v3}, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;Lcom/local/deepseekshell/ApkUpdatePolicy$Release;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/ProgressDialog;)V

    const-string p0, "shell-apk-update-download"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 92
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 93
    return-void

    .line 39
    :catch_0
    move-exception p1

    sget-object v0, Lcom/local/deepseekshell/ApkUpdateManager;->DOWNLOADING:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const-string v0, "\u66f4\u65b0\u6821\u9a8c\u5931\u8d25"

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v0, p1}, Lcom/local/deepseekshell/ApkUpdateManager;->message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 33
    :cond_2
    :goto_0
    return-void
.end method

.method static synthetic lambda$download$0(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 44
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method static synthetic lambda$download$1(Landroid/app/Activity;Lcom/local/deepseekshell/ApkUpdatePolicy$Release;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/ProgressDialog;)V
    .locals 12

    .line 47
    nop

    .line 48
    nop

    .line 50
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "apk-updates"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 51
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v2, "\u65e0\u6cd5\u521b\u5efa\u4e0b\u8f7d\u76ee\u5f55"

    invoke-direct {p1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 52
    :cond_1
    :goto_0
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p1, Lcom/local/deepseekshell/ApkUpdatePolicy$Release;->sha256:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".apk"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 53
    invoke-static {v3, p1}, Lcom/local/deepseekshell/ApkUpdateManager;->validCached(Ljava/io/File;Lcom/local/deepseekshell/ApkUpdatePolicy$Release;)Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    const-string v5, "\u4e0b\u8f7d\u5df2\u53d6\u6d88"

    if-nez v4, :cond_a

    .line 54
    :try_start_1
    invoke-virtual {v2}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v6

    iget-wide v8, p1, Lcom/local/deepseekshell/ApkUpdatePolicy$Release;->size:J

    const-wide/32 v10, 0x2000000

    add-long/2addr v8, v10

    cmp-long v4, v6, v8

    if-ltz v4, :cond_9

    .line 55
    new-instance v4, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "download-"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ".part.apk"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v2, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    .line 56
    :try_start_2
    new-instance v2, Ljava/net/URL;

    iget-object v6, p1, Lcom/local/deepseekshell/ApkUpdatePolicy$Release;->url:Ljava/lang/String;

    invoke-direct {v2, v6}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_6

    .line 57
    :try_start_3
    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 v1, 0x2710

    invoke-virtual {v2, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x3a98

    invoke-virtual {v2, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 58
    const-string v1, "Accept-Encoding"

    const-string v6, "identity"

    invoke-virtual {v2, v1, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v6, 0xc8

    if-ne v1, v6, :cond_8

    .line 60
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v6

    .line 61
    const-wide/16 v8, 0x0

    cmp-long v1, v6, v8

    if-ltz v1, :cond_3

    iget-wide v8, p1, Lcom/local/deepseekshell/ApkUpdatePolicy$Release;->size:J

    cmp-long v1, v6, v8

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v1, "\u670d\u52a1\u5668\u6587\u4ef6\u5927\u5c0f\u4e0e\u66f4\u65b0\u4fe1\u606f\u4e0d\u4e00\u81f4"

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 62
    :cond_3
    :goto_1
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    :try_start_4
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 63
    :try_start_5
    new-instance v7, Lcom/local/deepseekshell/ApkUpdateManager$1;

    invoke-direct {v7, p2, p0, p1, p3}, Lcom/local/deepseekshell/ApkUpdateManager$1;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/Activity;Lcom/local/deepseekshell/ApkUpdatePolicy$Release;Landroid/app/ProgressDialog;)V

    invoke-static {v1, v6, p1, v7}, Lcom/local/deepseekshell/ApkUpdatePolicy;->copyVerified(Ljava/io/InputStream;Ljava/io/OutputStream;Lcom/local/deepseekshell/ApkUpdatePolicy$Release;Lcom/local/deepseekshell/ApkUpdatePolicy$Control;)V

    .line 73
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/FileDescriptor;->sync()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 74
    :try_start_6
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    if-eqz v1, :cond_4

    :try_start_7
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 75
    :cond_4
    invoke-static {p0, v4, p1}, Lcom/local/deepseekshell/ApkUpdateManager;->verifyIdentity(Landroid/app/Activity;Ljava/io/File;Lcom/local/deepseekshell/ApkUpdatePolicy$Release;)V

    .line 76
    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_6

    .line 77
    invoke-virtual {v4, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_5

    move-object v1, v2

    goto :goto_4

    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v1, "\u65e0\u6cd5\u4fdd\u5b58\u5df2\u9a8c\u8bc1\u5b89\u88c5\u5305"

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 76
    :cond_6
    new-instance p1, Ljava/lang/InterruptedException;

    invoke-direct {p1, v5}, Ljava/lang/InterruptedException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 62
    :catchall_0
    move-exception p1

    :try_start_8
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v3

    :try_start_9
    invoke-virtual {p1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz v1, :cond_7

    :try_start_a
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v1

    :try_start_b
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_3
    throw p1

    .line 59
    :cond_8
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5b89\u88c5\u5305\u4e0b\u8f7d HTTP "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_0
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 88
    :catchall_4
    move-exception p0

    move-object v1, v2

    goto :goto_7

    .line 82
    :catch_0
    move-exception p1

    move-object v1, v2

    goto :goto_5

    .line 54
    :cond_9
    :try_start_c
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v2, "\u4e0b\u8f7d\u7a7a\u95f4\u4e0d\u8db3"

    invoke-direct {p1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_2
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    .line 53
    :cond_a
    move-object v4, v1

    .line 79
    :goto_4
    :try_start_d
    invoke-static {p0, v3, p1}, Lcom/local/deepseekshell/ApkUpdateManager;->verifyIdentity(Landroid/app/Activity;Ljava/io/File;Lcom/local/deepseekshell/ApkUpdatePolicy$Release;)V

    .line 80
    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-nez v2, :cond_c

    .line 81
    new-instance v2, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda3;

    invoke-direct {v2, p3, p0, v3, p1}, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda3;-><init>(Landroid/app/ProgressDialog;Landroid/app/Activity;Ljava/io/File;Lcom/local/deepseekshell/ApkUpdatePolicy$Release;)V

    invoke-virtual {p0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_1
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    .line 88
    if-eqz v1, :cond_b

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 89
    :cond_b
    if-eqz v4, :cond_e

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_e

    goto :goto_6

    .line 80
    :cond_c
    :try_start_e
    new-instance p1, Ljava/lang/InterruptedException;

    invoke-direct {p1, v5}, Ljava/lang/InterruptedException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_1
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    .line 82
    :catch_1
    move-exception p1

    goto :goto_5

    .line 88
    :catchall_5
    move-exception p0

    move-object v4, v1

    goto :goto_7

    .line 82
    :catch_2
    move-exception p1

    move-object v4, v1

    .line 83
    :goto_5
    :try_start_f
    new-instance v2, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda4;

    invoke-direct {v2, p3, p2, p1, p0}, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda4;-><init>(Landroid/app/ProgressDialog;Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/lang/Exception;Landroid/app/Activity;)V

    invoke-virtual {p0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    .line 88
    if-eqz v1, :cond_d

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 89
    :cond_d
    if-eqz v4, :cond_e

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_e

    :goto_6
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 90
    :cond_e
    sget-object p0, Lcom/local/deepseekshell/ApkUpdateManager;->DOWNLOADING:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 91
    nop

    .line 92
    return-void

    .line 88
    :catchall_6
    move-exception p0

    :goto_7
    if-eqz v1, :cond_f

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 89
    :cond_f
    if-eqz v4, :cond_10

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_10

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 90
    :cond_10
    sget-object p1, Lcom/local/deepseekshell/ApkUpdateManager;->DOWNLOADING:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 91
    throw p0
.end method

.method static synthetic lambda$download$2(Landroid/app/ProgressDialog;Landroid/app/Activity;Ljava/io/File;Lcom/local/deepseekshell/ApkUpdatePolicy$Release;)V
    .locals 1

    .line 81
    invoke-virtual {p0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/app/ProgressDialog;->dismiss()V

    :cond_0
    invoke-static {p1, p2, p3}, Lcom/local/deepseekshell/ApkUpdateManager;->ready(Landroid/app/Activity;Ljava/io/File;Lcom/local/deepseekshell/ApkUpdatePolicy$Release;)V

    return-void
.end method

.method static synthetic lambda$download$3(Landroid/app/ProgressDialog;Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/lang/Exception;Landroid/app/Activity;)V
    .locals 1

    .line 84
    invoke-virtual {p0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 85
    :cond_0
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    if-nez p0, :cond_1

    instance-of p0, p2, Ljava/lang/InterruptedException;

    if-nez p0, :cond_1

    const-string p0, "\u5b89\u88c5\u5305\u4e0b\u8f7d\u5931\u8d25"

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p0, p1}, Lcom/local/deepseekshell/ApkUpdateManager;->message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    :cond_1
    return-void
.end method

.method static synthetic lambda$ready$0(Landroid/app/Activity;Ljava/io/File;Lcom/local/deepseekshell/ApkUpdatePolicy$Release;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 128
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result p3

    if-nez p3, :cond_0

    .line 129
    new-instance p3, Landroid/app/AlertDialog$Builder;

    invoke-direct {p3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p4, "\u5141\u8bb8\u5b89\u88c5\u5e94\u7528"

    invoke-virtual {p3, p4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    const-string p4, "\u8bf7\u5728\u7cfb\u7edf\u8bbe\u7f6e\u4e2d\u5141\u8bb8\u6b64\u5e94\u7528\u5b89\u88c5\u66f4\u65b0\u3002\u8fd4\u56de\u540e\u70b9\u51fb\u5b89\u88c5\u3002"

    .line 130
    invoke-virtual {p3, p4}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    const-string p4, "\u7a0d\u540e"

    .line 131
    const/4 v0, 0x0

    invoke-virtual {p3, p4, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    const-string p4, "\u6253\u5f00\u8bbe\u7f6e"

    new-instance v0, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p1, p2}, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda5;-><init>(Landroid/app/Activity;Ljava/io/File;Lcom/local/deepseekshell/ApkUpdatePolicy$Release;)V

    invoke-virtual {p3, p4, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 134
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    .line 129
    invoke-static {p1}, Lcom/local/deepseekshell/MiuiStyle;->applyDialog(Landroid/app/AlertDialog;)V

    .line 135
    return-void

    .line 139
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/local/deepseekshell/ApkUpdateManager;->verifyIdentity(Landroid/app/Activity;Ljava/io/File;Lcom/local/deepseekshell/ApkUpdatePolicy$Release;)V

    .line 140
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "content://"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ".apkupdate/"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 141
    new-instance p2, Landroid/content/Intent;

    const-string p3, "android.intent.action.VIEW"

    invoke-direct {p2, p3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string p3, "application/vnd.android.package-archive"

    invoke-virtual {p2, p1, p3}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    .line 142
    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 143
    const-string p3, "verified-apk"

    invoke-static {p3, p1}, Landroid/content/ClipData;->newRawUri(Ljava/lang/CharSequence;Landroid/net/Uri;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    .line 144
    invoke-virtual {p0, p2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 145
    goto :goto_0

    :catch_0
    move-exception p1

    const-string p1, "\u65e0\u6cd5\u6253\u5f00\u5b89\u88c5\u5668"

    const-string p2, "\u5b89\u88c5\u5305\u4fdd\u6301\u5b8c\u6574\u3002\u8bf7\u5141\u8bb8\u7cfb\u7edf\u5b89\u88c5\u5e94\u7528\u540e\u518d\u8bd5\u3002"

    invoke-static {p0, p1, p2}, Lcom/local/deepseekshell/ApkUpdateManager;->message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    :goto_0
    return-void
.end method

.method static synthetic lambda$ready$1(Landroid/app/Activity;Ljava/io/File;Lcom/local/deepseekshell/ApkUpdatePolicy$Release;Landroid/content/DialogInterface;I)V
    .locals 2

    .line 132
    :try_start_0
    new-instance p3, Landroid/content/Intent;

    const-string p4, "android.settings.MANAGE_UNKNOWN_APP_SOURCES"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "package:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p3, p4, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p3}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    invoke-static {p0, p1, p2}, Lcom/local/deepseekshell/ApkUpdateManager;->ready(Landroid/app/Activity;Ljava/io/File;Lcom/local/deepseekshell/ApkUpdatePolicy$Release;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 133
    goto :goto_0

    :catch_0
    move-exception p1

    const-string p1, "\u65e0\u6cd5\u6253\u5f00\u7cfb\u7edf\u8bbe\u7f6e"

    const-string p2, "\u8bf7\u5728\u7cfb\u7edf\u8bbe\u7f6e\u4e2d\u5141\u8bb8\u6b64\u5e94\u7528\u5b89\u88c5\u672a\u77e5\u6765\u6e90\u5e94\u7528\uff0c\u518d\u68c0\u67e5\u66f4\u65b0\u3002"

    invoke-static {p0, p1, p2}, Lcom/local/deepseekshell/ApkUpdateManager;->message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 134
    :goto_0
    return-void
.end method

.method private static message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 150
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 151
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    if-nez p2, :cond_0

    const-string p2, "\u5e94\u7528\u6570\u636e\u672a\u6539\u53d8\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5\u3002"

    :cond_0
    invoke-virtual {p0, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "\u77e5\u9053\u4e86"

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p0

    .line 150
    invoke-static {p0}, Lcom/local/deepseekshell/MiuiStyle;->applyDialog(Landroid/app/AlertDialog;)V

    .line 152
    :cond_1
    return-void
.end method

.method private static ready(Landroid/app/Activity;Ljava/io/File;Lcom/local/deepseekshell/ApkUpdatePolicy$Release;)V
    .locals 4

    .line 123
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 124
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u5b89\u88c5\u5305\u5df2\u6821\u9a8c"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p2, Lcom/local/deepseekshell/ApkUpdatePolicy$Release;->versionName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff08"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p2, Lcom/local/deepseekshell/ApkUpdatePolicy$Release;->versionCode:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff09\n\u7cfb\u7edf\u5b89\u88c5\u5c06\u4fdd\u7559\u672c\u5e94\u7528\u5df2\u6709\u6570\u636e\uff1b\u5b89\u88c5\u9700\u8981\u4f60\u786e\u8ba4\u3002"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 125
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 126
    const-string v1, "\u7a0d\u540e"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/local/deepseekshell/ApkUpdateManager$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Ljava/io/File;Lcom/local/deepseekshell/ApkUpdatePolicy$Release;)V

    const-string p0, "\u5b89\u88c5"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 146
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p0

    .line 124
    invoke-static {p0}, Lcom/local/deepseekshell/MiuiStyle;->applyDialog(Landroid/app/AlertDialog;)V

    .line 147
    return-void

    .line 123
    :cond_1
    :goto_0
    return-void
.end method

.method private static signers(Landroid/content/pm/PackageInfo;)Ljava/util/Set;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/PackageInfo;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 104
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    if-eqz v0, :cond_0

    .line 105
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    invoke-virtual {p0}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object p0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    .line 106
    :goto_0
    if-eqz p0, :cond_2

    array-length v0, p0

    if-eqz v0, :cond_2

    .line 107
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 108
    array-length v1, p0

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_1

    aget-object v3, p0, v2

    const-string v4, "SHA-256"

    invoke-static {v4}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v4

    invoke-virtual {v3}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v3

    invoke-static {v3}, Lcom/local/deepseekshell/ApkUpdatePolicy;->hex([B)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 109
    :cond_1
    return-object v0

    .line 106
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "\u65e0\u6cd5\u8bfb\u53d6\u5b89\u88c5\u5305\u7b7e\u540d"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static validCached(Ljava/io/File;Lcom/local/deepseekshell/ApkUpdatePolicy$Release;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 96
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v2

    iget-wide v4, p1, Lcom/local/deepseekshell/ApkUpdatePolicy$Release;->size:J

    cmp-long v0, v2, v4

    if-eqz v0, :cond_0

    goto :goto_2

    .line 97
    :cond_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 98
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const p0, 0x8000

    :try_start_0
    new-array p0, p0, [B

    :goto_0
    invoke-virtual {v2, p0}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_1

    invoke-virtual {v0, p0, v1, v3}, Ljava/security/MessageDigest;->update([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_1
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 99
    iget-object p0, p1, Lcom/local/deepseekshell/ApkUpdatePolicy$Release;->sha256:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p1

    invoke-static {p1}, Lcom/local/deepseekshell/ApkUpdatePolicy;->hex([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 98
    :catchall_0
    move-exception p0

    :try_start_1
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0

    .line 96
    :cond_2
    :goto_2
    return v1
.end method

.method private static verifyIdentity(Landroid/app/Activity;Ljava/io/File;Lcom/local/deepseekshell/ApkUpdatePolicy$Release;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 112
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    const/high16 v0, 0x8000000

    goto :goto_0

    :cond_0
    const/16 v0, 0x40

    .line 113
    :goto_0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 114
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 115
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    .line 116
    if-eqz p1, :cond_2

    iget-object v0, p2, Lcom/local/deepseekshell/ApkUpdatePolicy$Release;->packageName:Ljava/lang/String;

    iget-object v1, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 117
    invoke-static {p1}, Lcom/local/deepseekshell/ApkUpdateManager;->code(Landroid/content/pm/PackageInfo;)J

    move-result-wide v0

    iget-wide v2, p2, Lcom/local/deepseekshell/ApkUpdatePolicy$Release;->versionCode:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_2

    invoke-static {p1}, Lcom/local/deepseekshell/ApkUpdateManager;->code(Landroid/content/pm/PackageInfo;)J

    move-result-wide v0

    invoke-static {p0}, Lcom/local/deepseekshell/ApkUpdateManager;->code(Landroid/content/pm/PackageInfo;)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-lez v0, :cond_2

    iget-object p2, p2, Lcom/local/deepseekshell/ApkUpdatePolicy$Release;->versionName:Ljava/lang/String;

    iget-object v0, p1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 118
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 119
    invoke-static {p0}, Lcom/local/deepseekshell/ApkUpdateManager;->signers(Landroid/content/pm/PackageInfo;)Ljava/util/Set;

    move-result-object p0

    invoke-static {p1}, Lcom/local/deepseekshell/ApkUpdateManager;->signers(Landroid/content/pm/PackageInfo;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 120
    return-void

    .line 119
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u5b89\u88c5\u5305\u7b7e\u540d\u8bc1\u4e66\u4e0e\u5f53\u524d\u5e94\u7528\u4e0d\u4e00\u81f4"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 118
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u5b89\u88c5\u5305\u8eab\u4efd\u6216\u7248\u672c\u4e0d\u5339\u914d"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
