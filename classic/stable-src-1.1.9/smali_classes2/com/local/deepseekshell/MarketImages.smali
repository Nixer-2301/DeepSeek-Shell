.class final Lcom/local/deepseekshell/MarketImages;
.super Ljava/lang/Object;
.source "MarketImages.java"


# instance fields
.field private final cache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private volatile closed:Z

.field private final main:Landroid/os/Handler;

.field private final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method constructor <init>()V
    .locals 2

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    const/4 v0, 0x2

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/local/deepseekshell/MarketImages;->worker:Ljava/util/concurrent/ExecutorService;

    .line 18
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/local/deepseekshell/MarketImages;->main:Landroid/os/Handler;

    .line 20
    new-instance v0, Lcom/local/deepseekshell/MarketImages$1;

    const/high16 v1, 0x400000

    invoke-direct {v0, p0, v1}, Lcom/local/deepseekshell/MarketImages$1;-><init>(Lcom/local/deepseekshell/MarketImages;I)V

    iput-object v0, p0, Lcom/local/deepseekshell/MarketImages;->cache:Landroid/util/LruCache;

    return-void
.end method


# virtual methods
.method close()V
    .locals 2

    .line 85
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/local/deepseekshell/MarketImages;->closed:Z

    .line 86
    iget-object v0, p0, Lcom/local/deepseekshell/MarketImages;->worker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 87
    iget-object v0, p0, Lcom/local/deepseekshell/MarketImages;->main:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 88
    iget-object v0, p0, Lcom/local/deepseekshell/MarketImages;->cache:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    .line 89
    return-void
.end method

.method synthetic lambda$load$0$com-local-deepseekshell-MarketImages(Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 8

    .line 44
    nop

    .line 46
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 47
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {v1, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 48
    const/16 v2, 0x2710

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 49
    const/16 v2, 0x2ee0

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 50
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/16 v3, 0xc8

    if-eq v2, v3, :cond_1

    .line 79
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 50
    :cond_0
    return-void

    .line 51
    :cond_1
    :try_start_2
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 52
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 53
    const/16 v4, 0x2000

    :try_start_3
    new-array v4, v4, [B

    .line 55
    :goto_0
    invoke-virtual {v3, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_6

    .line 56
    iget-boolean v6, p0, Lcom/local/deepseekshell/MarketImages;->closed:Z

    if-nez v6, :cond_3

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v6

    add-int/2addr v6, v5

    const/high16 v7, 0x200000

    if-le v6, v7, :cond_2

    goto :goto_1

    .line 57
    :cond_2
    invoke-virtual {v2, v4, v0, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    .line 59
    :cond_3
    :goto_1
    if-eqz v3, :cond_4

    :try_start_4
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 79
    :cond_4
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 56
    :cond_5
    return-void

    .line 59
    :cond_6
    if-eqz v3, :cond_7

    :try_start_5
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 60
    :cond_7
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    .line 61
    new-instance v3, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v3}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 62
    const/4 v4, 0x1

    iput-boolean v4, v3, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 63
    array-length v5, v2

    invoke-static {v2, v0, v5, v3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 64
    iget v5, v3, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lez v5, :cond_d

    iget v5, v3, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-gtz v5, :cond_8

    goto :goto_4

    .line 65
    :cond_8
    new-instance v5, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v5}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 66
    iput v4, v5, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 67
    :goto_2
    iget v4, v3, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v6, v3, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v4

    iget v6, v5, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    div-int/2addr v4, v6

    const/16 v6, 0x100

    if-le v4, v6, :cond_9

    .line 68
    iget v4, v5, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    mul-int/lit8 v4, v4, 0x2

    iput v4, v5, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    goto :goto_2

    .line 69
    :cond_9
    array-length v3, v2

    invoke-static {v2, v0, v3, v5}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 70
    if-eqz v0, :cond_b

    iget-boolean v2, p0, Lcom/local/deepseekshell/MarketImages;->closed:Z

    if-eqz v2, :cond_a

    goto :goto_3

    .line 71
    :cond_a
    iget-object v2, p0, Lcom/local/deepseekshell/MarketImages;->cache:Landroid/util/LruCache;

    invoke-virtual {v2, p1, v0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    iget-object p1, p0, Lcom/local/deepseekshell/MarketImages;->main:Landroid/os/Handler;

    new-instance v2, Lcom/local/deepseekshell/MarketImages$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p2, v0}, Lcom/local/deepseekshell/MarketImages$$ExternalSyntheticLambda1;-><init>(Lcom/local/deepseekshell/MarketImages;Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    invoke-virtual {p1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 79
    if-eqz v1, :cond_11

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_8

    :cond_b
    :goto_3
    if-eqz v1, :cond_c

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 70
    :cond_c
    return-void

    .line 79
    :cond_d
    :goto_4
    if-eqz v1, :cond_e

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 64
    :cond_e
    return-void

    .line 52
    :catchall_0
    move-exception p1

    if-eqz v3, :cond_f

    :try_start_6
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception p2

    :try_start_7
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_f
    :goto_5
    throw p1
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 79
    :catchall_2
    move-exception p1

    move-object v0, v1

    goto :goto_6

    .line 76
    :catch_0
    move-exception p1

    move-object v0, v1

    goto :goto_7

    .line 79
    :catchall_3
    move-exception p1

    :goto_6
    if-eqz v0, :cond_10

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 80
    :cond_10
    throw p1

    .line 76
    :catch_1
    move-exception p1

    .line 79
    :goto_7
    if-eqz v0, :cond_11

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 81
    :cond_11
    :goto_8
    return-void
.end method

.method synthetic lambda$load$1$com-local-deepseekshell-MarketImages(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 74
    iget-boolean v0, p0, Lcom/local/deepseekshell/MarketImages;->closed:Z

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/widget/ImageView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 75
    :cond_0
    return-void
.end method

.method load(Landroid/widget/ImageView;Ljava/lang/String;)V
    .locals 3

    .line 30
    :try_start_0
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 31
    const-string v1, "https"

    invoke-virtual {v0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "shell.nixer.top"

    .line 32
    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 33
    invoke-virtual {v0}, Ljava/net/URL;->getUserInfo()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 36
    :cond_0
    nop

    .line 37
    iget-object v0, p0, Lcom/local/deepseekshell/MarketImages;->cache:Landroid/util/LruCache;

    invoke-virtual {v0, p2}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 38
    if-eqz v0, :cond_1

    .line 39
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 40
    return-void

    .line 42
    :cond_1
    iget-object v0, p0, Lcom/local/deepseekshell/MarketImages;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/local/deepseekshell/MarketImages$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p2, p1}, Lcom/local/deepseekshell/MarketImages$$ExternalSyntheticLambda0;-><init>(Lcom/local/deepseekshell/MarketImages;Ljava/lang/String;Landroid/widget/ImageView;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 82
    return-void

    .line 33
    :cond_2
    :goto_0
    return-void

    .line 34
    :catch_0
    move-exception p1

    .line 35
    return-void
.end method
