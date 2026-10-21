.class public Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;
.super Landroid/print/PrintDocumentAdapter;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "GVPrintDocumentAdapter"

.field private static final PRINT_NAME_DEFAULT:Ljava/lang/String; = "Document"


# instance fields
.field private mDoDeleteTmpPdf:Ljava/lang/Boolean;

.field private mGeneratedPdfFile:Lorg/mozilla/geckoview/GeckoResult;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private mPdfFile:Ljava/io/File;

.field private mPrintDialogFinish:Lorg/mozilla/geckoview/GeckoResult;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private mPrintName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .locals 1

    .line 29
    invoke-direct {p0}, Landroid/print/PrintDocumentAdapter;-><init>()V

    .line 30
    const-string v0, "Document"

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPrintName:Ljava/lang/String;

    const/4 v0, 0x0

    .line 31
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPrintDialogFinish:Lorg/mozilla/geckoview/GeckoResult;

    .line 32
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPdfFile:Ljava/io/File;

    .line 33
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mDoDeleteTmpPdf:Ljava/lang/Boolean;

    .line 34
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPrintName:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Landroid/content/Context;)V
    .locals 1

    .line 24
    invoke-direct {p0}, Landroid/print/PrintDocumentAdapter;-><init>()V

    .line 25
    const-string v0, "Document"

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPrintName:Ljava/lang/String;

    const/4 v0, 0x0

    .line 26
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPrintDialogFinish:Lorg/mozilla/geckoview/GeckoResult;

    .line 27
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mDoDeleteTmpPdf:Ljava/lang/Boolean;

    .line 28
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->pdfInputStreamToFile(Ljava/io/InputStream;Landroid/content/Context;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mGeneratedPdfFile:Lorg/mozilla/geckoview/GeckoResult;

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Landroid/content/Context;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            "Landroid/content/Context;",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Landroid/print/PrintDocumentAdapter;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "Document"

    .line 5
    .line 6
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPrintName:Ljava/lang/String;

    .line 7
    .line 8
    const/4 v0, 0x0

    .line 9
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPrintDialogFinish:Lorg/mozilla/geckoview/GeckoResult;

    .line 10
    .line 11
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 12
    .line 13
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mDoDeleteTmpPdf:Ljava/lang/Boolean;

    .line 14
    .line 15
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->pdfInputStreamToFile(Ljava/io/InputStream;Landroid/content/Context;)Lorg/mozilla/geckoview/GeckoResult;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mGeneratedPdfFile:Lorg/mozilla/geckoview/GeckoResult;

    .line 20
    .line 21
    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPrintDialogFinish:Lorg/mozilla/geckoview/GeckoResult;

    .line 22
    .line 23
    return-void
.end method

.method public static synthetic a(Lorg/mozilla/geckoview/GeckoResult;Ljava/io/InputStream;Landroid/content/Context;)V
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->lambda$pdfInputStreamToFile$0(Lorg/mozilla/geckoview/GeckoResult;Ljava/io/InputStream;Landroid/content/Context;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic b(Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;Landroid/os/ParcelFileDescriptor;Landroid/print/PrintDocumentAdapter$WriteResultCallback;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->lambda$onWrite$2(Landroid/os/ParcelFileDescriptor;Landroid/print/PrintDocumentAdapter$WriteResultCallback;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic c(Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;Landroid/os/ParcelFileDescriptor;Landroid/print/PrintDocumentAdapter$WriteResultCallback;Ljava/io/File;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->lambda$onWrite$1(Landroid/os/ParcelFileDescriptor;Landroid/print/PrintDocumentAdapter$WriteResultCallback;Ljava/io/File;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic d(Ljava/io/File;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->lambda$deleteTempPdf$3(Ljava/io/File;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private deleteTempPdf()V
    .locals 2

    .line 1
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mDoDeleteTmpPdf:Ljava/lang/Boolean;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_1

    .line 8
    .line 9
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPdfFile:Ljava/io/File;

    .line 10
    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 14
    .line 15
    .line 16
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mGeneratedPdfFile:Lorg/mozilla/geckoview/GeckoResult;

    .line 17
    .line 18
    if-eqz p0, :cond_1

    .line 19
    .line 20
    new-instance v0, Loy;

    .line 21
    .line 22
    const/16 v1, 0xb

    .line 23
    .line 24
    invoke-direct {v0, v1}, Loy;-><init>(I)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;)Lorg/mozilla/geckoview/GeckoResult;
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 28
    .line 29
    .line 30
    :catch_0
    :cond_1
    return-void
.end method

.method private static synthetic lambda$deleteTempPdf$3(Ljava/io/File;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 2
    .line 3
    .line 4
    const/4 p0, 0x0

    .line 5
    return-object p0
.end method

.method private synthetic lambda$onWrite$1(Landroid/os/ParcelFileDescriptor;Landroid/print/PrintDocumentAdapter$WriteResultCallback;Ljava/io/File;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPrintName:Ljava/lang/String;

    .line 2
    .line 3
    const-string v1, "Document"

    .line 4
    .line 5
    if-ne v0, v1, :cond_0

    .line 6
    .line 7
    invoke-virtual {p3}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPrintName:Ljava/lang/String;

    .line 12
    .line 13
    :cond_0
    invoke-direct {p0, p3, p1, p2}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->onWritePdf(Ljava/io/File;Landroid/os/ParcelFileDescriptor;Landroid/print/PrintDocumentAdapter$WriteResultCallback;)V

    .line 14
    .line 15
    .line 16
    const/4 p0, 0x0

    .line 17
    return-object p0
.end method

.method private synthetic lambda$onWrite$2(Landroid/os/ParcelFileDescriptor;Landroid/print/PrintDocumentAdapter$WriteResultCallback;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mGeneratedPdfFile:Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    new-instance v1, Ljo;

    .line 6
    .line 7
    invoke-direct {v1, p0, p1, p2}, Ljo;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPdfFile:Ljava/io/File;

    .line 15
    .line 16
    invoke-direct {p0, v0, p1, p2}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->onWritePdf(Ljava/io/File;Landroid/os/ParcelFileDescriptor;Landroid/print/PrintDocumentAdapter$WriteResultCallback;)V

    .line 17
    .line 18
    .line 19
    return-void
.end method

.method private static synthetic lambda$pdfInputStreamToFile$0(Lorg/mozilla/geckoview/GeckoResult;Ljava/io/InputStream;Landroid/content/Context;)V
    .locals 0

    .line 1
    invoke-static {p1, p2}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->makeTempPdfFile(Ljava/io/InputStream;Landroid/content/Context;)Ljava/io/File;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public static makeTempPdfFile(Ljava/io/InputStream;Landroid/content/Context;)Ljava/io/File;
    .locals 5

    .line 1
    const-string v0, "GVPrintDocumentAdapter"

    .line 2
    .line 3
    :try_start_0
    const-string v1, "temp"

    .line 4
    .line 5
    const-string v2, ".pdf"

    .line 6
    .line 7
    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    invoke-static {v1, v2, p1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    .line 12
    .line 13
    .line 14
    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 15
    goto :goto_0

    .line 16
    :catch_0
    move-exception p1

    .line 17
    const-string v1, "Could not make a file in the cache dir: "

    .line 18
    .line 19
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 20
    .line 21
    .line 22
    const/4 p1, 0x0

    .line 23
    :goto_0
    const/16 v1, 0x2000

    .line 24
    .line 25
    new-array v1, v1, [B

    .line 26
    .line 27
    :try_start_1
    new-instance v2, Ljava/io/BufferedOutputStream;

    .line 28
    .line 29
    new-instance v3, Ljava/io/FileOutputStream;

    .line 30
    .line 31
    invoke-direct {v3, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 32
    .line 33
    .line 34
    invoke-direct {v2, v3}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 35
    .line 36
    .line 37
    :goto_1
    :try_start_2
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    .line 38
    .line 39
    .line 40
    move-result v3

    .line 41
    const/4 v4, -0x1

    .line 42
    if-eq v3, v4, :cond_0

    .line 43
    .line 44
    const/4 v4, 0x0

    .line 45
    invoke-virtual {v2, v1, v4, v3}, Ljava/io/OutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 46
    .line 47
    .line 48
    goto :goto_1

    .line 49
    :catchall_0
    move-exception p0

    .line 50
    goto :goto_2

    .line 51
    :cond_0
    :try_start_3
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    .line 52
    .line 53
    .line 54
    goto :goto_5

    .line 55
    :catch_1
    move-exception p0

    .line 56
    goto :goto_4

    .line 57
    :goto_2
    :try_start_4
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 58
    .line 59
    .line 60
    goto :goto_3

    .line 61
    :catchall_1
    move-exception v1

    .line 62
    :try_start_5
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 63
    .line 64
    .line 65
    :goto_3
    throw p0
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1

    .line 66
    :goto_4
    const-string v1, "Writing temporary PDF file failed: "

    .line 67
    .line 68
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 69
    .line 70
    .line 71
    :goto_5
    return-object p1
.end method

.method private onWritePdf(Ljava/io/File;Landroid/os/ParcelFileDescriptor;Landroid/print/PrintDocumentAdapter$WriteResultCallback;)V
    .locals 5

    .line 1
    const-string p0, "Could not close i/o stream: "

    .line 2
    .line 3
    const-string v0, "GVPrintDocumentAdapter"

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    :try_start_0
    new-instance v2, Ljava/io/FileInputStream;

    .line 7
    .line 8
    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 9
    .line 10
    .line 11
    :try_start_1
    new-instance p1, Ljava/io/FileOutputStream;

    .line 12
    .line 13
    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    .line 14
    .line 15
    .line 16
    move-result-object p2

    .line 17
    invoke-direct {p1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 18
    .line 19
    .line 20
    const/16 p2, 0x2000

    .line 21
    .line 22
    :try_start_2
    new-array p2, p2, [B

    .line 23
    .line 24
    :goto_0
    invoke-virtual {v2, p2}, Ljava/io/InputStream;->read([B)I

    .line 25
    .line 26
    .line 27
    move-result v3

    .line 28
    if-lez v3, :cond_0

    .line 29
    .line 30
    const/4 v4, 0x0

    .line 31
    invoke-virtual {p1, p2, v4, v3}, Ljava/io/OutputStream;->write([BII)V

    .line 32
    .line 33
    .line 34
    goto :goto_0

    .line 35
    :catchall_0
    move-exception p2

    .line 36
    :goto_1
    move-object v1, v2

    .line 37
    goto :goto_4

    .line 38
    :catch_0
    move-exception p2

    .line 39
    goto :goto_2

    .line 40
    :cond_0
    sget-object p2, Landroid/print/PageRange;->ALL_PAGES:Landroid/print/PageRange;

    .line 41
    .line 42
    filled-new-array {p2}, [Landroid/print/PageRange;

    .line 43
    .line 44
    .line 45
    move-result-object p2

    .line 46
    invoke-virtual {p3, p2}, Landroid/print/PrintDocumentAdapter$WriteResultCallback;->onWriteFinished([Landroid/print/PageRange;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 47
    .line 48
    .line 49
    :try_start_3
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 50
    .line 51
    .line 52
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 53
    .line 54
    .line 55
    return-void

    .line 56
    :catch_1
    move-exception p1

    .line 57
    invoke-static {v0, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 58
    .line 59
    .line 60
    goto :goto_3

    .line 61
    :catchall_1
    move-exception p2

    .line 62
    move-object p1, v1

    .line 63
    goto :goto_1

    .line 64
    :catch_2
    move-exception p2

    .line 65
    move-object p1, v1

    .line 66
    goto :goto_2

    .line 67
    :catchall_2
    move-exception p2

    .line 68
    move-object p1, v1

    .line 69
    goto :goto_4

    .line 70
    :catch_3
    move-exception p2

    .line 71
    move-object p1, v1

    .line 72
    move-object v2, p1

    .line 73
    :goto_2
    :try_start_4
    const-string v3, "Could not complete onWrite for printing: "

    .line 74
    .line 75
    invoke-static {v0, v3, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 76
    .line 77
    .line 78
    invoke-virtual {p3, v1}, Landroid/print/PrintDocumentAdapter$WriteResultCallback;->onWriteFailed(Ljava/lang/CharSequence;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 79
    .line 80
    .line 81
    :try_start_5
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 82
    .line 83
    .line 84
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    .line 85
    .line 86
    .line 87
    :goto_3
    return-void

    .line 88
    :goto_4
    :try_start_6
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 89
    .line 90
    .line 91
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4

    .line 92
    .line 93
    .line 94
    goto :goto_5

    .line 95
    :catch_4
    move-exception p1

    .line 96
    invoke-static {v0, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 97
    .line 98
    .line 99
    :goto_5
    throw p2
.end method

.method private pdfInputStreamToFile(Ljava/io/InputStream;Landroid/content/Context;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            "Landroid/content/Context;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance p0, Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v0, Ls9;

    .line 7
    .line 8
    const/4 v1, 0x7

    .line 9
    invoke-direct {v0, p0, p1, p2, v1}, Ls9;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 10
    .line 11
    .line 12
    invoke-static {v0}, Lux0;->e(Ljava/lang/Runnable;)V

    .line 13
    .line 14
    .line 15
    return-object p0
.end method


# virtual methods
.method public onFinish()V
    .locals 1

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->deleteTempPdf()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPrintDialogFinish:Lorg/mozilla/geckoview/GeckoResult;

    .line 5
    .line 6
    if-eqz p0, :cond_0

    .line 7
    .line 8
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 9
    .line 10
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    :cond_0
    return-void
.end method

.method public onLayout(Landroid/print/PrintAttributes;Landroid/print/PrintAttributes;Landroid/os/CancellationSignal;Landroid/print/PrintDocumentAdapter$LayoutResultCallback;Landroid/os/Bundle;)V
    .locals 0

    .line 1
    invoke-virtual {p3}, Landroid/os/CancellationSignal;->isCanceled()Z

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    invoke-virtual {p4}, Landroid/print/PrintDocumentAdapter$LayoutResultCallback;->onLayoutCancelled()V

    .line 8
    .line 9
    .line 10
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->deleteTempPdf()V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :cond_0
    new-instance p1, Landroid/print/PrintDocumentInfo$Builder;

    .line 15
    .line 16
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->mPrintName:Ljava/lang/String;

    .line 17
    .line 18
    invoke-direct {p1, p0}, Landroid/print/PrintDocumentInfo$Builder;-><init>(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    const/4 p0, 0x0

    .line 22
    invoke-virtual {p1, p0}, Landroid/print/PrintDocumentInfo$Builder;->setContentType(I)Landroid/print/PrintDocumentInfo$Builder;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    invoke-virtual {p0}, Landroid/print/PrintDocumentInfo$Builder;->build()Landroid/print/PrintDocumentInfo;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    const/4 p1, 0x1

    .line 31
    invoke-virtual {p4, p0, p1}, Landroid/print/PrintDocumentAdapter$LayoutResultCallback;->onLayoutFinished(Landroid/print/PrintDocumentInfo;Z)V

    .line 32
    .line 33
    .line 34
    return-void
.end method

.method public onWrite([Landroid/print/PageRange;Landroid/os/ParcelFileDescriptor;Landroid/os/CancellationSignal;Landroid/print/PrintDocumentAdapter$WriteResultCallback;)V
    .locals 0

    .line 1
    new-instance p1, Ls9;

    .line 2
    .line 3
    const/4 p3, 0x6

    .line 4
    invoke-direct {p1, p0, p2, p4, p3}, Ls9;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 5
    .line 6
    .line 7
    invoke-static {p1}, Lux0;->e(Ljava/lang/Runnable;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method
