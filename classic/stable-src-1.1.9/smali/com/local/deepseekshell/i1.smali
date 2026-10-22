.class final Lcom/local/deepseekshell/i1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/local/deepseekshell/i1$a;
    }
.end annotation


# instance fields
.field private final c:Landroid/content/Context;

.field private final j:Lcom/local/deepseekshell/g1;

.field private final k:Lcom/local/deepseekshell/i1$a;

.field private final l:Ljava/net/ServerSocket;

.field private final m:Ljava/lang/Thread;

.field private final n:Ljava/util/concurrent/ThreadPoolExecutor;

.field private final o:Ljava/lang/String;

.field private volatile p:Z

.field private final q:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/net/Socket;",
            ">;"
        }
    .end annotation
.end field

.field final r:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/local/deepseekshell/g1;Lcom/local/deepseekshell/i1$a;)V
    .locals 9

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    iput-object v0, p0, Lcom/local/deepseekshell/i1;->q:Ljava/util/Set;

    .line 9
    .line 10
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    iput-object p1, p0, Lcom/local/deepseekshell/i1;->c:Landroid/content/Context;

    .line 15
    .line 16
    iput-object p2, p0, Lcom/local/deepseekshell/i1;->j:Lcom/local/deepseekshell/g1;

    .line 17
    .line 18
    iput-object p3, p0, Lcom/local/deepseekshell/i1;->k:Lcom/local/deepseekshell/i1$a;

    .line 19
    .line 20
    const/16 p1, 0x20

    .line 21
    .line 22
    new-array p1, p1, [B

    .line 23
    .line 24
    new-instance p2, Ljava/security/SecureRandom;

    .line 25
    .line 26
    invoke-direct {p2}, Ljava/security/SecureRandom;-><init>()V

    .line 27
    .line 28
    .line 29
    invoke-virtual {p2, p1}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 30
    .line 31
    .line 32
    invoke-static {}, Ljava/util/Base64;->getUrlEncoder()Ljava/util/Base64$Encoder;

    .line 33
    .line 34
    .line 35
    move-result-object p2

    .line 36
    invoke-virtual {p2}, Ljava/util/Base64$Encoder;->withoutPadding()Ljava/util/Base64$Encoder;

    .line 37
    .line 38
    .line 39
    move-result-object p2

    .line 40
    invoke-virtual {p2, p1}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    iput-object p1, p0, Lcom/local/deepseekshell/i1;->o:Ljava/lang/String;

    .line 45
    .line 46
    new-instance p1, Ljava/net/ServerSocket;

    .line 47
    .line 48
    invoke-direct {p1}, Ljava/net/ServerSocket;-><init>()V

    .line 49
    .line 50
    .line 51
    iput-object p1, p0, Lcom/local/deepseekshell/i1;->l:Ljava/net/ServerSocket;

    .line 52
    .line 53
    new-instance p2, Ljava/net/InetSocketAddress;

    .line 54
    .line 55
    const-string p3, "127.0.0.1"

    .line 56
    .line 57
    invoke-static {p3}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    .line 58
    .line 59
    .line 60
    move-result-object p3

    .line 61
    const/4 v0, 0x0

    .line 62
    invoke-direct {p2, p3, v0}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    .line 63
    .line 64
    .line 65
    const/16 p3, 0x8

    .line 66
    .line 67
    invoke-virtual {p1, p2, p3}, Ljava/net/ServerSocket;->bind(Ljava/net/SocketAddress;I)V

    .line 68
    .line 69
    .line 70
    new-instance p2, Ljava/lang/StringBuilder;

    .line 71
    .line 72
    const-string p3, "http://127.0.0.1:"

    .line 73
    .line 74
    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 75
    .line 76
    .line 77
    invoke-virtual {p1}, Ljava/net/ServerSocket;->getLocalPort()I

    .line 78
    .line 79
    .line 80
    move-result p1

    .line 81
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 82
    .line 83
    .line 84
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object p1

    .line 88
    iput-object p1, p0, Lcom/local/deepseekshell/i1;->r:Ljava/lang/String;

    .line 89
    .line 90
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 91
    .line 92
    new-instance v6, Ljava/util/concurrent/ArrayBlockingQueue;

    .line 93
    .line 94
    const/4 p1, 0x6

    .line 95
    invoke-direct {v6, p1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    .line 96
    .line 97
    .line 98
    new-instance v7, Lcom/local/deepseekshell/h1;

    .line 99
    .line 100
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 101
    .line 102
    .line 103
    new-instance v8, Ljava/util/concurrent/ThreadPoolExecutor$AbortPolicy;

    .line 104
    .line 105
    invoke-direct {v8}, Ljava/util/concurrent/ThreadPoolExecutor$AbortPolicy;-><init>()V

    .line 106
    .line 107
    .line 108
    const/4 v1, 0x2

    .line 109
    const/4 v2, 0x2

    .line 110
    const-wide/16 v3, 0x0

    .line 111
    .line 112
    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 113
    .line 114
    invoke-direct/range {v0 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;Ljava/util/concurrent/RejectedExecutionHandler;)V

    .line 115
    .line 116
    .line 117
    iput-object v0, p0, Lcom/local/deepseekshell/i1;->n:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 118
    .line 119
    new-instance p1, Ljava/lang/Thread;

    .line 120
    .line 121
    new-instance p2, Lcom/local/deepseekshell/d;

    .line 122
    .line 123
    const/4 p3, 0x2

    .line 124
    invoke-direct {p2, p0, p3}, Lcom/local/deepseekshell/d;-><init>(Ljava/lang/Object;I)V

    .line 125
    .line 126
    .line 127
    const-string p3, "shell-renderer-accept"

    .line 128
    .line 129
    invoke-direct {p1, p2, p3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 130
    .line 131
    .line 132
    iput-object p1, p0, Lcom/local/deepseekshell/i1;->m:Ljava/lang/Thread;

    .line 133
    .line 134
    const/4 p0, 0x1

    .line 135
    invoke-virtual {p1, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 136
    .line 137
    .line 138
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 139
    .line 140
    .line 141
    return-void
.end method

.method public static synthetic b(Lcom/local/deepseekshell/i1;Ljava/net/Socket;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/i1;->m(Ljava/net/Socket;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic c(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 0

    .line 1
    invoke-static {p0}, Lcom/local/deepseekshell/i1;->g(Ljava/lang/Runnable;)Ljava/lang/Thread;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic d(Lcom/local/deepseekshell/i1;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/local/deepseekshell/i1;->n()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic g(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/Thread;

    .line 2
    .line 3
    const-string v1, "shell-renderer"

    .line 4
    .line 5
    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    const/4 p0, 0x1

    .line 9
    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 10
    .line 11
    .line 12
    return-object v0
.end method

.method private synthetic m(Ljava/net/Socket;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/i1;->u(Ljava/net/Socket;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic n()V
    .locals 4

    .line 1
    :cond_0
    :goto_0
    iget-boolean v0, p0, Lcom/local/deepseekshell/i1;->p:Z

    .line 2
    .line 3
    if-nez v0, :cond_1

    .line 4
    .line 5
    :try_start_0
    iget-object v0, p0, Lcom/local/deepseekshell/i1;->l:Ljava/net/ServerSocket;

    .line 6
    .line 7
    invoke-virtual {v0}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    const/16 v1, 0x1388

    .line 12
    .line 13
    invoke-virtual {v0, v1}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 14
    .line 15
    .line 16
    iget-object v1, p0, Lcom/local/deepseekshell/i1;->q:Ljava/util/Set;

    .line 17
    .line 18
    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 19
    .line 20
    .line 21
    :try_start_1
    iget-object v1, p0, Lcom/local/deepseekshell/i1;->n:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 22
    .line 23
    new-instance v2, Lcom/local/deepseekshell/b0;

    .line 24
    .line 25
    const/4 v3, 0x2

    .line 26
    invoke-direct {v2, v3, p0, v0}, Lcom/local/deepseekshell/b0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {v1, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 30
    .line 31
    .line 32
    goto :goto_0

    .line 33
    :catch_0
    :try_start_2
    iget-object v1, p0, Lcom/local/deepseekshell/i1;->q:Ljava/util/Set;

    .line 34
    .line 35
    invoke-interface {v1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 36
    .line 37
    .line 38
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    .line 39
    .line 40
    .line 41
    goto :goto_0

    .line 42
    :catch_1
    iget-boolean v0, p0, Lcom/local/deepseekshell/i1;->p:Z

    .line 43
    .line 44
    if-nez v0, :cond_0

    .line 45
    .line 46
    invoke-virtual {p0}, Lcom/local/deepseekshell/i1;->close()V

    .line 47
    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_1
    return-void
.end method

.method private static o(Ljava/io/InputStream;I)Ljava/lang/String;
    .locals 5

    .line 1
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 v1, -0x1

    .line 7
    :goto_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    .line 8
    .line 9
    .line 10
    move-result v2

    .line 11
    const/4 v3, 0x0

    .line 12
    if-ge v2, p1, :cond_3

    .line 13
    .line 14
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    if-ltz v2, :cond_2

    .line 19
    .line 20
    const/16 v4, 0xa

    .line 21
    .line 22
    if-ne v2, v4, :cond_1

    .line 23
    .line 24
    const/16 p0, 0xd

    .line 25
    .line 26
    if-ne v1, p0, :cond_0

    .line 27
    .line 28
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    new-instance p1, Ljava/lang/String;

    .line 33
    .line 34
    array-length v0, p0

    .line 35
    add-int/lit8 v0, v0, -0x1

    .line 36
    .line 37
    sget-object v1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    .line 38
    .line 39
    const/4 v2, 0x0

    .line 40
    invoke-direct {p1, p0, v2, v0, v1}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 41
    .line 42
    .line 43
    return-object p1

    .line 44
    :cond_0
    const-string p0, "line"

    .line 45
    .line 46
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    return-object v3

    .line 50
    :cond_1
    invoke-virtual {v0, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 51
    .line 52
    .line 53
    move v1, v2

    .line 54
    goto :goto_0

    .line 55
    :cond_2
    invoke-static {}, Lw9;->a()V

    .line 56
    .line 57
    .line 58
    return-object v3

    .line 59
    :cond_3
    const-string p0, "header limit"

    .line 60
    .line 61
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    return-object v3
.end method

.method private r(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lcom/local/deepseekshell/i1;->r:Ljava/lang/String;

    .line 7
    .line 8
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    const-string p0, "/renderer"

    .line 12
    .line 13
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    const-string v0, "https://fe-static.deepseek.com"

    .line 21
    .line 22
    invoke-virtual {p1, v0, p0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    return-object p0
.end method

.method private t(Ljava/net/Socket;ILjava/lang/String;[B)V
    .locals 1

    .line 1
    iget-boolean p0, p0, Lcom/local/deepseekshell/i1;->p:Z

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    if-eqz p3, :cond_1

    .line 7
    .line 8
    const-string p0, "[a-zA-Z0-9.+/-]+"

    .line 9
    .line 10
    invoke-virtual {p3, p0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 11
    .line 12
    .line 13
    move-result p0

    .line 14
    if-eqz p0, :cond_1

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_1
    const-string p3, "application/octet-stream"

    .line 18
    .line 19
    :goto_0
    const-string p0, "HTTP/1.1 "

    .line 20
    .line 21
    const-string v0, " "

    .line 22
    .line 23
    invoke-static {p2, p0, v0}, Lyh;->n(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    const/16 v0, 0xc8

    .line 28
    .line 29
    if-ne p2, v0, :cond_2

    .line 30
    .line 31
    const-string p2, "OK"

    .line 32
    .line 33
    goto :goto_1

    .line 34
    :cond_2
    const-string p2, "Rejected"

    .line 35
    .line 36
    :goto_1
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    const-string p2, "\r\nContent-Type: "

    .line 40
    .line 41
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 42
    .line 43
    .line 44
    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    .line 46
    .line 47
    const-string p2, "text/"

    .line 48
    .line 49
    invoke-virtual {p3, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 50
    .line 51
    .line 52
    move-result p2

    .line 53
    if-nez p2, :cond_4

    .line 54
    .line 55
    const-string p2, "javascript"

    .line 56
    .line 57
    invoke-virtual {p3, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 58
    .line 59
    .line 60
    move-result p2

    .line 61
    if-eqz p2, :cond_3

    .line 62
    .line 63
    goto :goto_2

    .line 64
    :cond_3
    const-string p2, ""

    .line 65
    .line 66
    goto :goto_3

    .line 67
    :cond_4
    :goto_2
    const-string p2, "; charset=utf-8"

    .line 68
    .line 69
    :goto_3
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    const-string p2, "\r\nContent-Length: "

    .line 73
    .line 74
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    array-length p2, p4

    .line 78
    const-string p3, "\r\nConnection: close\r\nCache-Control: no-store\r\nX-Content-Type-Options: nosniff\r\nReferrer-Policy: no-referrer\r\nX-Frame-Options: DENY\r\n\r\n"

    .line 79
    .line 80
    invoke-static {p0, p2, p3}, Lyh;->k(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object p0

    .line 84
    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    .line 85
    .line 86
    .line 87
    move-result-object p1

    .line 88
    sget-object p2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    .line 89
    .line 90
    invoke-virtual {p0, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 91
    .line 92
    .line 93
    move-result-object p0

    .line 94
    invoke-virtual {p1, p0}, Ljava/io/OutputStream;->write([B)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {p1, p4}, Ljava/io/OutputStream;->write([B)V

    .line 98
    .line 99
    .line 100
    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    .line 101
    .line 102
    .line 103
    return-void
.end method

.method private u(Ljava/net/Socket;)V
    .locals 20

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v2, p1

    .line 4
    .line 5
    const-string v0, "token"

    .line 6
    .line 7
    const-string v3, "origin"

    .line 8
    .line 9
    const-string v4, "0"

    .line 10
    .line 11
    const-string v5, "/"

    .line 12
    .line 13
    const-string v6, "GET"

    .line 14
    .line 15
    const-string v7, ""

    .line 16
    .line 17
    :try_start_0
    new-instance v8, Ljava/io/BufferedInputStream;

    .line 18
    .line 19
    invoke-virtual {v2}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    .line 20
    .line 21
    .line 22
    move-result-object v9

    .line 23
    invoke-direct {v8, v9}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 24
    .line 25
    .line 26
    const/16 v9, 0x800

    .line 27
    .line 28
    invoke-static {v8, v9}, Lcom/local/deepseekshell/i1;->o(Ljava/io/InputStream;I)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v9

    .line 32
    const-string v10, " "

    .line 33
    .line 34
    const/4 v11, -0x1

    .line 35
    invoke-virtual {v9, v10, v11}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v10

    .line 39
    array-length v11, v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 40
    const/4 v12, 0x3

    .line 41
    const-string v14, "text/plain"

    .line 42
    .line 43
    const/4 v15, 0x0

    .line 44
    if-ne v11, v12, :cond_0

    .line 45
    .line 46
    :try_start_1
    aget-object v11, v10, v15

    .line 47
    .line 48
    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 49
    .line 50
    .line 51
    move-result v11

    .line 52
    if-eqz v11, :cond_0

    .line 53
    .line 54
    const/16 v16, 0x2

    .line 55
    .line 56
    aget-object v11, v10, v16

    .line 57
    .line 58
    const-string v13, "HTTP/1.1"

    .line 59
    .line 60
    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 61
    .line 62
    .line 63
    move-result v11

    .line 64
    if-eqz v11, :cond_0

    .line 65
    .line 66
    const/4 v11, 0x1

    .line 67
    aget-object v13, v10, v11

    .line 68
    .line 69
    invoke-virtual {v13, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 70
    .line 71
    .line 72
    move-result v13

    .line 73
    if-eqz v13, :cond_0

    .line 74
    .line 75
    aget-object v13, v10, v11

    .line 76
    .line 77
    const-string v12, "//"

    .line 78
    .line 79
    invoke-virtual {v13, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 80
    .line 81
    .line 82
    move-result v12

    .line 83
    if-eqz v12, :cond_1

    .line 84
    .line 85
    :cond_0
    move v11, v15

    .line 86
    goto/16 :goto_10

    .line 87
    .line 88
    :cond_1
    new-instance v12, Ljava/util/HashMap;

    .line 89
    .line 90
    invoke-direct {v12}, Ljava/util/HashMap;-><init>()V

    .line 91
    .line 92
    .line 93
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    .line 94
    .line 95
    .line 96
    move-result v9

    .line 97
    :goto_0
    rsub-int v13, v9, 0x2000

    .line 98
    .line 99
    invoke-static {v8, v13}, Lcom/local/deepseekshell/i1;->o(Ljava/io/InputStream;I)Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v13

    .line 103
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    .line 104
    .line 105
    .line 106
    move-result v18

    .line 107
    add-int/lit8 v18, v18, 0x2

    .line 108
    .line 109
    add-int v9, v18, v9

    .line 110
    .line 111
    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    .line 112
    .line 113
    .line 114
    move-result v18

    .line 115
    if-eqz v18, :cond_1a

    .line 116
    .line 117
    const-string v8, "host"

    .line 118
    .line 119
    invoke-virtual {v12, v8, v7}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 120
    .line 121
    .line 122
    move-result-object v8

    .line 123
    check-cast v8, Ljava/lang/String;

    .line 124
    .line 125
    iget-object v9, v1, Lcom/local/deepseekshell/i1;->r:Ljava/lang/String;

    .line 126
    .line 127
    const/4 v13, 0x7

    .line 128
    invoke-virtual {v9, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 129
    .line 130
    .line 131
    move-result-object v9

    .line 132
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 133
    .line 134
    .line 135
    move-result v8

    .line 136
    const/16 v9, 0x193

    .line 137
    .line 138
    if-eqz v8, :cond_19

    .line 139
    .line 140
    const-string v8, "transfer-encoding"

    .line 141
    .line 142
    invoke-virtual {v12, v8}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 143
    .line 144
    .line 145
    move-result v8

    .line 146
    if-nez v8, :cond_19

    .line 147
    .line 148
    const-string v8, "content-length"

    .line 149
    .line 150
    invoke-virtual {v12, v8, v4}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 151
    .line 152
    .line 153
    move-result-object v8

    .line 154
    check-cast v8, Ljava/lang/String;

    .line 155
    .line 156
    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 157
    .line 158
    .line 159
    move-result v4

    .line 160
    if-eqz v4, :cond_19

    .line 161
    .line 162
    invoke-virtual {v12, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 163
    .line 164
    .line 165
    move-result v4

    .line 166
    if-eqz v4, :cond_2

    .line 167
    .line 168
    iget-object v4, v1, Lcom/local/deepseekshell/i1;->r:Ljava/lang/String;

    .line 169
    .line 170
    invoke-virtual {v12, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 171
    .line 172
    .line 173
    move-result-object v3

    .line 174
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 175
    .line 176
    .line 177
    move-result v3

    .line 178
    if-nez v3, :cond_2

    .line 179
    .line 180
    goto/16 :goto_f

    .line 181
    .line 182
    :catchall_0
    move-exception v0

    .line 183
    move-object v3, v0

    .line 184
    goto/16 :goto_11

    .line 185
    .line 186
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    .line 187
    .line 188
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 189
    .line 190
    .line 191
    iget-object v4, v1, Lcom/local/deepseekshell/i1;->r:Ljava/lang/String;

    .line 192
    .line 193
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 194
    .line 195
    .line 196
    aget-object v4, v10, v11

    .line 197
    .line 198
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 199
    .line 200
    .line 201
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 202
    .line 203
    .line 204
    move-result-object v3

    .line 205
    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 206
    .line 207
    .line 208
    move-result-object v3

    .line 209
    invoke-virtual {v3}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    .line 210
    .line 211
    .line 212
    move-result-object v4

    .line 213
    if-eqz v4, :cond_18

    .line 214
    .line 215
    const-string v8, ".."

    .line 216
    .line 217
    invoke-virtual {v4, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 218
    .line 219
    .line 220
    move-result v8

    .line 221
    if-nez v8, :cond_18

    .line 222
    .line 223
    const-string v8, "\\"

    .line 224
    .line 225
    invoke-virtual {v4, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 226
    .line 227
    .line 228
    move-result v8

    .line 229
    if-nez v8, :cond_18

    .line 230
    .line 231
    invoke-virtual {v4, v15}, Ljava/lang/String;->indexOf(I)I

    .line 232
    .line 233
    .line 234
    move-result v8

    .line 235
    if-ltz v8, :cond_3

    .line 236
    .line 237
    goto/16 :goto_e

    .line 238
    .line 239
    :cond_3
    const-string v8, "/shell-file/[a-f0-9-]{36}"

    .line 240
    .line 241
    invoke-virtual {v4, v8}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 242
    .line 243
    .line 244
    move-result v8

    .line 245
    const/16 v10, 0xc8

    .line 246
    .line 247
    if-eqz v8, :cond_8

    .line 248
    .line 249
    invoke-virtual {v3, v0}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    .line 250
    .line 251
    .line 252
    move-result-object v5

    .line 253
    if-eqz v5, :cond_7

    .line 254
    .line 255
    invoke-virtual {v3, v0}, Landroid/net/Uri;->getQueryParameters(Ljava/lang/String;)Ljava/util/List;

    .line 256
    .line 257
    .line 258
    move-result-object v0

    .line 259
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 260
    .line 261
    .line 262
    move-result v0

    .line 263
    if-ne v0, v11, :cond_7

    .line 264
    .line 265
    iget-object v0, v1, Lcom/local/deepseekshell/i1;->o:Ljava/lang/String;

    .line 266
    .line 267
    sget-object v3, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    .line 268
    .line 269
    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 270
    .line 271
    .line 272
    move-result-object v0

    .line 273
    invoke-virtual {v5, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 274
    .line 275
    .line 276
    move-result-object v3

    .line 277
    invoke-static {v0, v3}, Ljava/security/MessageDigest;->isEqual([B[B)Z

    .line 278
    .line 279
    .line 280
    move-result v0

    .line 281
    if-nez v0, :cond_4

    .line 282
    .line 283
    goto :goto_4

    .line 284
    :cond_4
    iget-object v0, v1, Lcom/local/deepseekshell/i1;->k:Lcom/local/deepseekshell/i1$a;

    .line 285
    .line 286
    const/16 v3, 0xc

    .line 287
    .line 288
    invoke-virtual {v4, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 289
    .line 290
    .line 291
    move-result-object v3

    .line 292
    invoke-interface {v0, v3}, Lcom/local/deepseekshell/i1$a;->a(Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    .line 293
    .line 294
    .line 295
    move-result-object v0

    .line 296
    invoke-virtual {v0}, Landroid/webkit/WebResourceResponse;->getData()Ljava/io/InputStream;

    .line 297
    .line 298
    .line 299
    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 300
    :try_start_2
    invoke-virtual {v0}, Landroid/webkit/WebResourceResponse;->getMimeType()Ljava/lang/String;

    .line 301
    .line 302
    .line 303
    move-result-object v0

    .line 304
    const/high16 v4, 0xc00000

    .line 305
    .line 306
    invoke-static {v3, v4}, Lcom/local/deepseekshell/g1;->i(Ljava/io/InputStream;I)[B

    .line 307
    .line 308
    .line 309
    move-result-object v4

    .line 310
    invoke-direct {v1, v2, v10, v0, v4}, Lcom/local/deepseekshell/i1;->t(Ljava/net/Socket;ILjava/lang/String;[B)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 311
    .line 312
    .line 313
    if-eqz v3, :cond_5

    .line 314
    .line 315
    :try_start_3
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 316
    .line 317
    .line 318
    :cond_5
    :goto_1
    :try_start_4
    invoke-virtual {v2}, Ljava/net/Socket;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 319
    .line 320
    .line 321
    :catch_0
    :goto_2
    iget-object v0, v1, Lcom/local/deepseekshell/i1;->q:Ljava/util/Set;

    .line 322
    .line 323
    invoke-interface {v0, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 324
    .line 325
    .line 326
    return-void

    .line 327
    :catchall_1
    move-exception v0

    .line 328
    goto/16 :goto_13

    .line 329
    .line 330
    :catchall_2
    move-exception v0

    .line 331
    move-object v4, v0

    .line 332
    if-eqz v3, :cond_6

    .line 333
    .line 334
    :try_start_5
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 335
    .line 336
    .line 337
    goto :goto_3

    .line 338
    :catchall_3
    move-exception v0

    .line 339
    :try_start_6
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 340
    .line 341
    .line 342
    :cond_6
    :goto_3
    throw v4

    .line 343
    :cond_7
    :goto_4
    new-array v0, v15, [B

    .line 344
    .line 345
    invoke-direct {v1, v2, v9, v14, v0}, Lcom/local/deepseekshell/i1;->t(Ljava/net/Socket;ILjava/lang/String;[B)V

    .line 346
    .line 347
    .line 348
    goto :goto_1

    .line 349
    :cond_8
    invoke-virtual {v3}, Landroid/net/Uri;->getQuery()Ljava/lang/String;

    .line 350
    .line 351
    .line 352
    move-result-object v0

    .line 353
    const/16 v3, 0x194

    .line 354
    .line 355
    if-eqz v0, :cond_9

    .line 356
    .line 357
    new-array v0, v15, [B

    .line 358
    .line 359
    invoke-direct {v1, v2, v3, v14, v0}, Lcom/local/deepseekshell/i1;->t(Ljava/net/Socket;ILjava/lang/String;[B)V

    .line 360
    .line 361
    .line 362
    goto :goto_1

    .line 363
    :cond_9
    const-string v0, "/renderer/"

    .line 364
    .line 365
    invoke-virtual {v4, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 366
    .line 367
    .line 368
    move-result v0

    .line 369
    if-eqz v0, :cond_f

    .line 370
    .line 371
    new-instance v0, Ljava/lang/StringBuilder;

    .line 372
    .line 373
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 374
    .line 375
    .line 376
    const-string v5, "https://fe-static.deepseek.com"

    .line 377
    .line 378
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 379
    .line 380
    .line 381
    const/16 v5, 0x9

    .line 382
    .line 383
    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 384
    .line 385
    .line 386
    move-result-object v4

    .line 387
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 388
    .line 389
    .line 390
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 391
    .line 392
    .line 393
    move-result-object v0

    .line 394
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 395
    .line 396
    .line 397
    move-result-object v0

    .line 398
    iget-object v4, v1, Lcom/local/deepseekshell/i1;->j:Lcom/local/deepseekshell/g1;

    .line 399
    .line 400
    invoke-virtual {v4, v0, v6}, Lcom/local/deepseekshell/g1;->c(Landroid/net/Uri;Ljava/lang/String;)Z

    .line 401
    .line 402
    .line 403
    move-result v4

    .line 404
    if-nez v4, :cond_a

    .line 405
    .line 406
    new-array v0, v15, [B

    .line 407
    .line 408
    invoke-direct {v1, v2, v3, v14, v0}, Lcom/local/deepseekshell/i1;->t(Ljava/net/Socket;ILjava/lang/String;[B)V

    .line 409
    .line 410
    .line 411
    goto :goto_1

    .line 412
    :cond_a
    iget-object v3, v1, Lcom/local/deepseekshell/i1;->j:Lcom/local/deepseekshell/g1;

    .line 413
    .line 414
    invoke-virtual {v3, v0}, Lcom/local/deepseekshell/g1;->g(Landroid/net/Uri;)Landroid/webkit/WebResourceResponse;

    .line 415
    .line 416
    .line 417
    move-result-object v0

    .line 418
    invoke-virtual {v0}, Landroid/webkit/WebResourceResponse;->getData()Ljava/io/InputStream;

    .line 419
    .line 420
    .line 421
    move-result-object v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 422
    const/high16 v4, 0x800000

    .line 423
    .line 424
    :try_start_7
    invoke-static {v3, v4}, Lcom/local/deepseekshell/g1;->i(Ljava/io/InputStream;I)[B

    .line 425
    .line 426
    .line 427
    move-result-object v4
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 428
    if-eqz v3, :cond_b

    .line 429
    .line 430
    :try_start_8
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 431
    .line 432
    .line 433
    :cond_b
    invoke-virtual {v0}, Landroid/webkit/WebResourceResponse;->getMimeType()Ljava/lang/String;

    .line 434
    .line 435
    .line 436
    move-result-object v3

    .line 437
    const-string v5, "javascript"

    .line 438
    .line 439
    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 440
    .line 441
    .line 442
    move-result v3

    .line 443
    if-nez v3, :cond_c

    .line 444
    .line 445
    invoke-virtual {v0}, Landroid/webkit/WebResourceResponse;->getMimeType()Ljava/lang/String;

    .line 446
    .line 447
    .line 448
    move-result-object v3

    .line 449
    const-string v5, "text/css"

    .line 450
    .line 451
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 452
    .line 453
    .line 454
    move-result v3

    .line 455
    if-eqz v3, :cond_d

    .line 456
    .line 457
    :cond_c
    new-instance v3, Ljava/lang/String;

    .line 458
    .line 459
    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 460
    .line 461
    invoke-direct {v3, v4, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 462
    .line 463
    .line 464
    invoke-direct {v1, v3}, Lcom/local/deepseekshell/i1;->r(Ljava/lang/String;)Ljava/lang/String;

    .line 465
    .line 466
    .line 467
    move-result-object v3

    .line 468
    invoke-virtual {v3, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 469
    .line 470
    .line 471
    move-result-object v4

    .line 472
    :cond_d
    invoke-virtual {v0}, Landroid/webkit/WebResourceResponse;->getMimeType()Ljava/lang/String;

    .line 473
    .line 474
    .line 475
    move-result-object v0

    .line 476
    invoke-direct {v1, v2, v10, v0, v4}, Lcom/local/deepseekshell/i1;->t(Ljava/net/Socket;ILjava/lang/String;[B)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 477
    .line 478
    .line 479
    goto/16 :goto_1

    .line 480
    .line 481
    :catchall_4
    move-exception v0

    .line 482
    move-object v4, v0

    .line 483
    if-eqz v3, :cond_e

    .line 484
    .line 485
    :try_start_9
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    .line 486
    .line 487
    .line 488
    goto :goto_5

    .line 489
    :catchall_5
    move-exception v0

    .line 490
    :try_start_a
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 491
    .line 492
    .line 493
    :cond_e
    :goto_5
    throw v4

    .line 494
    :cond_f
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 495
    .line 496
    .line 497
    move-result v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 498
    const-string v5, "api.html"

    .line 499
    .line 500
    if-nez v0, :cond_11

    .line 501
    .line 502
    :try_start_b
    const-string v0, "/a/"

    .line 503
    .line 504
    invoke-virtual {v4, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 505
    .line 506
    .line 507
    move-result v0

    .line 508
    if-eqz v0, :cond_10

    .line 509
    .line 510
    goto :goto_6

    .line 511
    :cond_10
    invoke-virtual {v4, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 512
    .line 513
    .line 514
    move-result-object v0

    .line 515
    goto :goto_7

    .line 516
    :cond_11
    :goto_6
    move-object v0, v5

    .line 517
    :goto_7
    const-string v4, "bridge.js"

    .line 518
    .line 519
    const-string v6, "appearance.js"

    .line 520
    .line 521
    filled-new-array {v5, v4, v6}, [Ljava/lang/Object;

    .line 522
    .line 523
    .line 524
    move-result-object v4

    .line 525
    new-instance v6, Ljava/util/HashSet;

    .line 526
    .line 527
    const/4 v8, 0x3

    .line 528
    invoke-direct {v6, v8}, Ljava/util/HashSet;-><init>(I)V

    .line 529
    .line 530
    .line 531
    move v9, v15

    .line 532
    :goto_8
    if-ge v9, v8, :cond_13

    .line 533
    .line 534
    aget-object v11, v4, v9

    .line 535
    .line 536
    invoke-static {v11}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 537
    .line 538
    .line 539
    invoke-virtual {v6, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 540
    .line 541
    .line 542
    move-result v12

    .line 543
    if-eqz v12, :cond_12

    .line 544
    .line 545
    add-int/lit8 v9, v9, 0x1

    .line 546
    .line 547
    goto :goto_8

    .line 548
    :cond_12
    const-string v4, "duplicate element: "

    .line 549
    .line 550
    invoke-static {v11, v4}, Lqt0;->i(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    .line 551
    .line 552
    .line 553
    move-result-object v4

    .line 554
    invoke-static {v4}, Lw9;->i(Ljava/lang/String;)V

    .line 555
    .line 556
    .line 557
    const/4 v4, 0x0

    .line 558
    goto :goto_9

    .line 559
    :cond_13
    const-string v11, "protocol-guard.js"
    invoke-virtual {v6, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    const-string v11, "skill-runtime.js"
    invoke-virtual {v6, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    const-string v11, "oneshot-prompt.js"
    invoke-virtual {v6, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    invoke-static {v6}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    .line 560
    .line 561
    .line 562
    move-result-object v4

    .line 563
    :goto_9
    invoke-interface {v4, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 564
    .line 565
    .line 566
    move-result v4

    .line 567
    if-nez v4, :cond_14

    .line 568
    .line 569
    new-array v0, v15, [B

    .line 570
    .line 571
    invoke-direct {v1, v2, v3, v14, v0}, Lcom/local/deepseekshell/i1;->t(Ljava/net/Socket;ILjava/lang/String;[B)V

    .line 572
    .line 573
    .line 574
    goto/16 :goto_1

    .line 575
    .line 576
    :cond_14
    iget-object v3, v1, Lcom/local/deepseekshell/i1;->c:Landroid/content/Context;

    .line 577
    .line 578
    invoke-virtual {v3}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    .line 579
    .line 580
    .line 581
    move-result-object v3

    .line 582
    invoke-virtual {v3, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    .line 583
    .line 584
    .line 585
    move-result-object v3
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 586
    :try_start_c
    new-instance v4, Ljava/lang/String;

    .line 587
    .line 588
    const/high16 v6, 0x200000

    .line 589
    .line 590
    invoke-static {v3, v6}, Lcom/local/deepseekshell/g1;->i(Ljava/io/InputStream;I)[B

    .line 591
    .line 592
    .line 593
    move-result-object v6

    .line 594
    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 595
    .line 596
    invoke-direct {v4, v6, v8}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 597
    .line 598
    .line 599
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 600
    .line 601
    .line 602
    move-result v5

    .line 603
    if-eqz v5, :cond_15

    .line 604
    .line 605
    const-string v5, "<script src=\"/protocol.js\"></script>"

    .line 606
    .line 607
    invoke-virtual {v4, v5, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 608
    .line 609
    .line 610
    move-result-object v4

    .line 611
    const-string v5, "<script src=\"/adapter.js\"></script>"

    .line 612
    .line 613
    invoke-virtual {v4, v5, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 614
    .line 615
    .line 616
    move-result-object v4

    .line 617
    goto :goto_a

    .line 618
    :catchall_6
    move-exception v0

    .line 619
    move-object v4, v0

    .line 620
    goto :goto_c

    .line 621
    :cond_15
    :goto_a
    const-string v5, ".html"

    .line 622
    .line 623
    invoke-virtual {v0, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 624
    .line 625
    .line 626
    move-result v0

    .line 627
    if-eqz v0, :cond_16

    .line 628
    .line 629
    const-string v0, "text/html"

    .line 630
    .line 631
    goto :goto_b

    .line 632
    :cond_16
    const-string v0, "application/javascript"

    .line 633
    .line 634
    :goto_b
    invoke-direct {v1, v4}, Lcom/local/deepseekshell/i1;->r(Ljava/lang/String;)Ljava/lang/String;

    .line 635
    .line 636
    .line 637
    move-result-object v4

    .line 638
    invoke-virtual {v4, v8}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 639
    .line 640
    .line 641
    move-result-object v4

    .line 642
    invoke-direct {v1, v2, v10, v0, v4}, Lcom/local/deepseekshell/i1;->t(Ljava/net/Socket;ILjava/lang/String;[B)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .line 643
    .line 644
    .line 645
    if-eqz v3, :cond_5

    .line 646
    .line 647
    :try_start_d
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    .line 648
    .line 649
    .line 650
    goto/16 :goto_1

    .line 651
    .line 652
    :goto_c
    if-eqz v3, :cond_17

    .line 653
    .line 654
    :try_start_e
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_7

    .line 655
    .line 656
    .line 657
    goto :goto_d

    .line 658
    :catchall_7
    move-exception v0

    .line 659
    :try_start_f
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 660
    .line 661
    .line 662
    :cond_17
    :goto_d
    throw v4

    .line 663
    :cond_18
    :goto_e
    new-array v0, v15, [B

    .line 664
    .line 665
    const/16 v3, 0x190

    .line 666
    .line 667
    invoke-direct {v1, v2, v3, v14, v0}, Lcom/local/deepseekshell/i1;->t(Ljava/net/Socket;ILjava/lang/String;[B)V

    .line 668
    .line 669
    .line 670
    goto/16 :goto_1

    .line 671
    .line 672
    :cond_19
    :goto_f
    new-array v0, v15, [B

    .line 673
    .line 674
    invoke-direct {v1, v2, v9, v14, v0}, Lcom/local/deepseekshell/i1;->t(Ljava/net/Socket;ILjava/lang/String;[B)V

    .line 675
    .line 676
    .line 677
    goto/16 :goto_1

    .line 678
    .line 679
    :cond_1a
    const/16 v17, 0x3

    .line 680
    .line 681
    const/16 v15, 0x3a

    .line 682
    .line 683
    invoke-virtual {v13, v15}, Ljava/lang/String;->indexOf(I)I

    .line 684
    .line 685
    .line 686
    move-result v15

    .line 687
    if-lt v15, v11, :cond_1c

    .line 688
    .line 689
    move-object/from16 v19, v0

    .line 690
    .line 691
    const/4 v11, 0x0

    .line 692
    invoke-virtual {v13, v11, v15}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 693
    .line 694
    .line 695
    move-result-object v0

    .line 696
    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 697
    .line 698
    invoke-virtual {v0, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 699
    .line 700
    .line 701
    move-result-object v0

    .line 702
    add-int/lit8 v15, v15, 0x1

    .line 703
    .line 704
    invoke-virtual {v13, v15}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 705
    .line 706
    .line 707
    move-result-object v11

    .line 708
    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 709
    .line 710
    .line 711
    move-result-object v11

    .line 712
    invoke-virtual {v12, v0, v11}, Ljava/util/HashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 713
    .line 714
    .line 715
    move-result-object v0

    .line 716
    if-nez v0, :cond_1b

    .line 717
    .line 718
    move-object/from16 v0, v19

    .line 719
    .line 720
    const/4 v11, 0x1

    .line 721
    const/4 v15, 0x0

    .line 722
    goto/16 :goto_0

    .line 723
    .line 724
    :cond_1b
    new-instance v0, Ljava/io/IOException;

    .line 725
    .line 726
    const-string v3, "duplicate header"

    .line 727
    .line 728
    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 729
    .line 730
    .line 731
    throw v0

    .line 732
    :cond_1c
    new-instance v0, Ljava/io/IOException;

    .line 733
    .line 734
    const-string v3, "header"

    .line 735
    .line 736
    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 737
    .line 738
    .line 739
    throw v0

    .line 740
    :goto_10
    new-array v0, v11, [B

    .line 741
    .line 742
    const/16 v3, 0x190

    .line 743
    .line 744
    invoke-direct {v1, v2, v3, v14, v0}, Lcom/local/deepseekshell/i1;->t(Ljava/net/Socket;ILjava/lang/String;[B)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_0

    .line 745
    .line 746
    .line 747
    goto/16 :goto_1

    .line 748
    .line 749
    :goto_11
    if-eqz v2, :cond_1d

    .line 750
    .line 751
    :try_start_10
    invoke-virtual {v2}, Ljava/net/Socket;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_8

    .line 752
    .line 753
    .line 754
    goto :goto_12

    .line 755
    :catchall_8
    move-exception v0

    .line 756
    :try_start_11
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 757
    .line 758
    .line 759
    :cond_1d
    :goto_12
    throw v3
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_1
    .catchall {:try_start_11 .. :try_end_11} :catchall_1

    .line 760
    :catch_1
    :try_start_12
    invoke-virtual {v2}, Ljava/net/Socket;->close()V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_12} :catch_0
    .catchall {:try_start_12 .. :try_end_12} :catchall_1

    .line 761
    .line 762
    .line 763
    goto/16 :goto_2

    .line 764
    .line 765
    :goto_13
    iget-object v1, v1, Lcom/local/deepseekshell/i1;->q:Ljava/util/Set;

    .line 766
    .line 767
    invoke-interface {v1, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 768
    .line 769
    .line 770
    throw v0
.end method


# virtual methods
.method public close()V
    .locals 2

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lcom/local/deepseekshell/i1;->p:Z

    .line 3
    .line 4
    :try_start_0
    iget-object v0, p0, Lcom/local/deepseekshell/i1;->l:Ljava/net/ServerSocket;

    .line 5
    .line 6
    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 7
    .line 8
    .line 9
    :catch_0
    iget-object v0, p0, Lcom/local/deepseekshell/i1;->q:Ljava/util/Set;

    .line 10
    .line 11
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    :catch_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    if-eqz v1, :cond_0

    .line 20
    .line 21
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    check-cast v1, Ljava/net/Socket;

    .line 26
    .line 27
    :try_start_1
    invoke-virtual {v1}, Ljava/net/Socket;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 28
    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/i1;->q:Ljava/util/Set;

    .line 32
    .line 33
    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 34
    .line 35
    .line 36
    iget-object p0, p0, Lcom/local/deepseekshell/i1;->n:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 37
    .line 38
    invoke-virtual {p0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdownNow()Ljava/util/List;

    .line 39
    .line 40
    .line 41
    return-void
.end method

.method public p(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lcom/local/deepseekshell/i1;->r:Ljava/lang/String;

    .line 7
    .line 8
    const-string v2, "/shell-file/"

    .line 9
    .line 10
    const-string v3, "?token="

    .line 11
    .line 12
    invoke-static {v0, v1, v2, p1, v3}, Lj01;->r(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    iget-object p0, p0, Lcom/local/deepseekshell/i1;->o:Ljava/lang/String;

    .line 16
    .line 17
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    return-object p0
.end method
