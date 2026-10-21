.class final Lcom/local/deepseekshell/v;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field private static final m:Ljava/util/concurrent/atomic/AtomicBoolean;


# instance fields
.field private final c:Landroid/content/Context;

.field private final j:Ljava/io/File;

.field private final k:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final l:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/local/deepseekshell/v;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 7
    .line 8
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 6

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/local/deepseekshell/v;->k:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 10
    .line 11
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    iput-object v0, p0, Lcom/local/deepseekshell/v;->l:Ljava/util/Set;

    .line 16
    .line 17
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    iput-object v0, p0, Lcom/local/deepseekshell/v;->c:Landroid/content/Context;

    .line 22
    .line 23
    new-instance v0, Ljava/io/File;

    .line 24
    .line 25
    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    const-string v1, "engine-file-selections"

    .line 30
    .line 31
    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    sget-object p1, Lcom/local/deepseekshell/v;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 35
    .line 36
    const/4 v1, 0x1

    .line 37
    const/4 v2, 0x0

    .line 38
    invoke-virtual {p1, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    .line 39
    .line 40
    .line 41
    move-result p1

    .line 42
    if-eqz p1, :cond_1

    .line 43
    .line 44
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    .line 45
    .line 46
    .line 47
    move-result-object p1

    .line 48
    if-eqz p1, :cond_1

    .line 49
    .line 50
    array-length v1, p1

    .line 51
    :goto_0
    if-ge v2, v1, :cond_1

    .line 52
    .line 53
    aget-object v3, p1, v2

    .line 54
    .line 55
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v4

    .line 59
    const-string v5, "[a-f0-9-]{36}"

    .line 60
    .line 61
    invoke-virtual {v4, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 62
    .line 63
    .line 64
    move-result v4

    .line 65
    if-eqz v4, :cond_0

    .line 66
    .line 67
    invoke-static {v0, v3}, Lcom/local/deepseekshell/v;->c(Ljava/io/File;Ljava/io/File;)V

    .line 68
    .line 69
    .line 70
    :cond_0
    add-int/lit8 v2, v2, 0x1

    .line 71
    .line 72
    goto :goto_0

    .line 73
    :cond_1
    new-instance p1, Ljava/io/File;

    .line 74
    .line 75
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    .line 76
    .line 77
    .line 78
    move-result-object v1

    .line 79
    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object v1

    .line 83
    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 84
    .line 85
    .line 86
    iput-object p1, p0, Lcom/local/deepseekshell/v;->j:Ljava/io/File;

    .line 87
    .line 88
    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    .line 89
    .line 90
    .line 91
    move-result p0

    .line 92
    if-eqz p0, :cond_2

    .line 93
    .line 94
    return-void

    .line 95
    :cond_2
    const-string p0, "\u9644\u4ef6\u6682\u5b58\u76ee\u5f55\u4e0d\u53ef\u7528"

    .line 96
    .line 97
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 98
    .line 99
    .line 100
    const/4 p0, 0x0

    .line 101
    throw p0
.end method

.method private b()V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/v;->k:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    if-nez p0, :cond_0

    .line 8
    .line 9
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    invoke-virtual {p0}, Ljava/lang/Thread;->isInterrupted()Z

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    if-nez p0, :cond_0

    .line 18
    .line 19
    return-void

    .line 20
    :cond_0
    const-string p0, "\u9644\u4ef6\u9009\u62e9\u5df2\u53d6\u6d88"

    .line 21
    .line 22
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method private static c(Ljava/io/File;Ljava/io/File;)V
    .locals 11

    .line 1
    const-string v0, "[a-f0-9-]{36}"

    .line 2
    .line 3
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    .line 4
    .line 5
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 13
    .line 14
    .line 15
    sget-object p0, Ljava/io/File;->separator:Ljava/lang/String;

    .line 16
    .line 17
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    invoke-virtual {v1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 29
    .line 30
    .line 31
    move-result p0

    .line 32
    if-eqz p0, :cond_6

    .line 33
    .line 34
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 39
    .line 40
    .line 41
    move-result p0

    .line 42
    if-nez p0, :cond_0

    .line 43
    .line 44
    goto :goto_3

    .line 45
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    if-eqz p0, :cond_5

    .line 50
    .line 51
    array-length v1, p0

    .line 52
    const/4 v2, 0x0

    .line 53
    move v3, v2

    .line 54
    :goto_0
    if-ge v3, v1, :cond_5

    .line 55
    .line 56
    aget-object v4, p0, v3

    .line 57
    .line 58
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object v5

    .line 62
    invoke-virtual {v5, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 63
    .line 64
    .line 65
    move-result v5

    .line 66
    if-eqz v5, :cond_4

    .line 67
    .line 68
    invoke-virtual {v4}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object v5

    .line 72
    new-instance v6, Ljava/lang/StringBuilder;

    .line 73
    .line 74
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 75
    .line 76
    .line 77
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v7

    .line 81
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    .line 83
    .line 84
    sget-object v7, Ljava/io/File;->separator:Ljava/lang/String;

    .line 85
    .line 86
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    .line 88
    .line 89
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v6

    .line 93
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 94
    .line 95
    .line 96
    move-result v5

    .line 97
    if-nez v5, :cond_1

    .line 98
    .line 99
    goto :goto_2

    .line 100
    :cond_1
    invoke-virtual {v4}, Ljava/io/File;->listFiles()[Ljava/io/File;

    .line 101
    .line 102
    .line 103
    move-result-object v5

    .line 104
    if-eqz v5, :cond_3

    .line 105
    .line 106
    array-length v6, v5

    .line 107
    move v7, v2

    .line 108
    :goto_1
    if-ge v7, v6, :cond_3

    .line 109
    .line 110
    aget-object v8, v5, v7

    .line 111
    .line 112
    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    .line 113
    .line 114
    .line 115
    move-result v9

    .line 116
    if-eqz v9, :cond_2

    .line 117
    .line 118
    invoke-virtual {v8}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    .line 119
    .line 120
    .line 121
    move-result-object v9

    .line 122
    invoke-virtual {v9}, Ljava/io/File;->getParentFile()Ljava/io/File;

    .line 123
    .line 124
    .line 125
    move-result-object v9

    .line 126
    invoke-virtual {v4}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    .line 127
    .line 128
    .line 129
    move-result-object v10

    .line 130
    invoke-virtual {v9, v10}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    .line 131
    .line 132
    .line 133
    move-result v9

    .line 134
    if-eqz v9, :cond_2

    .line 135
    .line 136
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    .line 137
    .line 138
    .line 139
    :cond_2
    add-int/lit8 v7, v7, 0x1

    .line 140
    .line 141
    goto :goto_1

    .line 142
    :cond_3
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 143
    .line 144
    .line 145
    :cond_4
    :goto_2
    add-int/lit8 v3, v3, 0x1

    .line 146
    .line 147
    goto :goto_0

    .line 148
    :cond_5
    invoke-virtual {p1}, Ljava/io/File;->delete()Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 149
    .line 150
    .line 151
    :catch_0
    :cond_6
    :goto_3
    return-void
.end method


# virtual methods
.method public close()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/v;->k:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Lcom/local/deepseekshell/v;->l:Ljava/util/Set;

    .line 8
    .line 9
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    :catch_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    if-eqz v1, :cond_0

    .line 18
    .line 19
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    check-cast v1, Ljava/io/InputStream;

    .line 24
    .line 25
    :try_start_0
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 26
    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/v;->l:Ljava/util/Set;

    .line 30
    .line 31
    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 32
    .line 33
    .line 34
    iget-object v0, p0, Lcom/local/deepseekshell/v;->j:Ljava/io/File;

    .line 35
    .line 36
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    iget-object p0, p0, Lcom/local/deepseekshell/v;->j:Ljava/io/File;

    .line 41
    .line 42
    invoke-static {v0, p0}, Lcom/local/deepseekshell/v;->c(Ljava/io/File;Ljava/io/File;)V

    .line 43
    .line 44
    .line 45
    return-void
.end method

.method public d([Landroid/net/Uri;Z)[Landroid/net/Uri;
    .locals 21

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v0, p1

    .line 4
    .line 5
    if-eqz v0, :cond_12

    .line 6
    .line 7
    array-length v2, v0

    .line 8
    if-eqz v2, :cond_12

    .line 9
    .line 10
    array-length v2, v0

    .line 11
    const/16 v3, 0x14

    .line 12
    .line 13
    if-gt v2, v3, :cond_12

    .line 14
    .line 15
    new-instance v2, Ljava/util/ArrayList;

    .line 16
    .line 17
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 18
    .line 19
    .line 20
    array-length v3, v0

    .line 21
    new-array v3, v3, [Landroid/net/Uri;

    .line 22
    .line 23
    const/4 v6, 0x0

    .line 24
    move v7, v6

    .line 25
    const-wide/16 v8, 0x0

    .line 26
    .line 27
    :goto_0
    :try_start_0
    array-length v10, v0

    .line 28
    if-ge v7, v10, :cond_f

    .line 29
    .line 30
    invoke-direct {v1}, Lcom/local/deepseekshell/v;->b()V

    .line 31
    .line 32
    .line 33
    aget-object v12, v0, v7

    .line 34
    .line 35
    if-eqz v12, :cond_e

    .line 36
    .line 37
    const-string v10, "content"

    .line 38
    .line 39
    invoke-virtual {v12}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v11

    .line 43
    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    move-result v10

    .line 47
    if-eqz v10, :cond_e

    .line 48
    .line 49
    iget-object v10, v1, Lcom/local/deepseekshell/v;->c:Landroid/content/Context;

    .line 50
    .line 51
    invoke-virtual {v10}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 52
    .line 53
    .line 54
    move-result-object v11

    .line 55
    const-string v10, "_display_name"

    .line 56
    .line 57
    filled-new-array {v10}, [Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v13

    .line 61
    const/4 v15, 0x0

    .line 62
    const/16 v16, 0x0

    .line 63
    .line 64
    const/4 v14, 0x0

    .line 65
    invoke-static/range {v11 .. v16}, Lcom/local/deepseekshell/AttachmentPicker;->safeQuery(Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    .line 66
    .line 67
    .line 68
    move-result-object v10
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 69
    const-string v11, "\u9644\u4ef6"

    .line 70
    .line 71
    if-eqz v10, :cond_0

    .line 72
    .line 73
    :try_start_1
    invoke-interface {v10}, Landroid/database/Cursor;->moveToFirst()Z

    .line 74
    .line 75
    .line 76
    move-result v13

    .line 77
    if-eqz v13, :cond_0

    .line 78
    .line 79
    invoke-interface {v10, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object v13

    .line 83
    if-eqz v13, :cond_0

    .line 84
    .line 85
    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    .line 86
    .line 87
    .line 88
    move-result v14
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 89
    if-nez v14, :cond_0

    .line 90
    .line 91
    goto :goto_2

    .line 92
    :catchall_0
    move-exception v0

    .line 93
    move-object v1, v0

    .line 94
    :try_start_2
    invoke-interface {v10}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 95
    .line 96
    .line 97
    goto :goto_1

    .line 98
    :catchall_1
    move-exception v0

    .line 99
    :try_start_3
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 100
    .line 101
    .line 102
    :goto_1
    throw v1

    .line 103
    :catch_0
    move-exception v0

    .line 104
    move v5, v6

    .line 105
    goto/16 :goto_f

    .line 106
    .line 107
    :cond_0
    move-object v13, v11

    .line 108
    :goto_2
    if-eqz v10, :cond_1

    .line 109
    .line 110
    invoke-interface {v10}, Landroid/database/Cursor;->close()V

    .line 111
    .line 112
    .line 113
    :cond_1
    const-string v10, "[\\\\/\\x00-\\x1f]"

    .line 114
    .line 115
    const-string v14, "_"

    .line 116
    .line 117
    invoke-virtual {v13, v10, v14}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object v10

    .line 121
    const-string v13, "."

    .line 122
    .line 123
    invoke-virtual {v10, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 124
    .line 125
    .line 126
    move-result v13

    .line 127
    if-nez v13, :cond_3

    .line 128
    .line 129
    const-string v13, ".."

    .line 130
    .line 131
    invoke-virtual {v10, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 132
    .line 133
    .line 134
    move-result v13

    .line 135
    if-eqz v13, :cond_2

    .line 136
    .line 137
    goto :goto_3

    .line 138
    :cond_2
    move-object v11, v10

    .line 139
    :cond_3
    :goto_3
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    .line 140
    .line 141
    .line 142
    move-result v10

    .line 143
    const/16 v13, 0xb4

    .line 144
    .line 145
    if-le v10, v13, :cond_4

    .line 146
    .line 147
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    .line 148
    .line 149
    .line 150
    move-result v10

    .line 151
    sub-int/2addr v10, v13

    .line 152
    invoke-virtual {v11, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 153
    .line 154
    .line 155
    move-result-object v11

    .line 156
    :cond_4
    new-instance v10, Ljava/io/File;

    .line 157
    .line 158
    iget-object v13, v1, Lcom/local/deepseekshell/v;->j:Ljava/io/File;

    .line 159
    .line 160
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    .line 161
    .line 162
    .line 163
    move-result-object v14

    .line 164
    invoke-virtual {v14}, Ljava/util/UUID;->toString()Ljava/lang/String;

    .line 165
    .line 166
    .line 167
    move-result-object v14

    .line 168
    invoke-direct {v10, v13, v14}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 169
    .line 170
    .line 171
    invoke-virtual {v10}, Ljava/io/File;->mkdir()Z

    .line 172
    .line 173
    .line 174
    move-result v13

    .line 175
    if-eqz v13, :cond_d

    .line 176
    .line 177
    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 178
    .line 179
    .line 180
    new-instance v13, Ljava/io/File;

    .line 181
    .line 182
    invoke-direct {v13, v10, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 183
    .line 184
    .line 185
    invoke-virtual {v2, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 186
    .line 187
    .line 188
    invoke-virtual {v13}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    .line 189
    .line 190
    .line 191
    move-result-object v10

    .line 192
    new-instance v11, Ljava/lang/StringBuilder;

    .line 193
    .line 194
    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    .line 195
    .line 196
    .line 197
    iget-object v14, v1, Lcom/local/deepseekshell/v;->j:Ljava/io/File;

    .line 198
    .line 199
    invoke-virtual {v14}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    .line 200
    .line 201
    .line 202
    move-result-object v14

    .line 203
    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 204
    .line 205
    .line 206
    sget-object v14, Ljava/io/File;->separator:Ljava/lang/String;

    .line 207
    .line 208
    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 209
    .line 210
    .line 211
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 212
    .line 213
    .line 214
    move-result-object v11

    .line 215
    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 216
    .line 217
    .line 218
    move-result v10

    .line 219
    if-eqz v10, :cond_c

    .line 220
    .line 221
    iget-object v10, v1, Lcom/local/deepseekshell/v;->c:Landroid/content/Context;

    .line 222
    .line 223
    invoke-virtual {v10}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 224
    .line 225
    .line 226
    move-result-object v10

    .line 227
    invoke-static {v10, v12}, Lcom/local/deepseekshell/AttachmentPicker;->openStream(Landroid/content/ContentResolver;Landroid/net/Uri;)Ljava/io/InputStream;

    .line 228
    .line 229
    .line 230
    move-result-object v10

    .line 231
    if-eqz v10, :cond_b

    .line 232
    .line 233
    iget-object v11, v1, Lcom/local/deepseekshell/v;->l:Ljava/util/Set;

    .line 234
    .line 235
    invoke-interface {v11, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 236
    .line 237
    .line 238
    :try_start_4
    new-instance v11, Ljava/io/FileOutputStream;

    .line 239
    .line 240
    invoke-direct {v11, v13}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_7

    .line 241
    .line 242
    .line 243
    const v12, 0x8000

    .line 244
    .line 245
    .line 246
    :try_start_5
    new-array v12, v12, [B

    .line 247
    .line 248
    const-wide/16 v14, 0x0

    .line 249
    .line 250
    const-wide/16 v16, 0x0

    .line 251
    .line 252
    :goto_4
    invoke-virtual {v10, v12}, Ljava/io/InputStream;->read([B)I

    .line 253
    .line 254
    .line 255
    move-result v4

    .line 256
    const/4 v5, -0x1

    .line 257
    if-eq v4, v5, :cond_9

    .line 258
    .line 259
    invoke-direct {v1}, Lcom/local/deepseekshell/v;->b()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 260
    .line 261
    .line 262
    move/from16 v18, v7

    .line 263
    .line 264
    int-to-long v6, v4

    .line 265
    add-long/2addr v14, v6

    .line 266
    add-long/2addr v8, v6

    .line 267
    if-eqz p2, :cond_5

    .line 268
    .line 269
    const-wide/16 v6, 0xa

    .line 270
    .line 271
    goto :goto_5

    .line 272
    :cond_5
    const-wide/16 v6, 0x64

    .line 273
    .line 274
    :goto_5
    const-wide/32 v19, 0x100000

    .line 275
    .line 276
    .line 277
    mul-long v6, v6, v19

    .line 278
    .line 279
    cmp-long v6, v14, v6

    .line 280
    .line 281
    if-gtz v6, :cond_6

    .line 282
    .line 283
    const-wide/32 v6, 0xc800000

    .line 284
    .line 285
    .line 286
    cmp-long v6, v8, v6

    .line 287
    .line 288
    if-lez v6, :cond_7

    .line 289
    .line 290
    :cond_6
    const/4 v5, 0x0

    .line 291
    goto :goto_7

    .line 292
    :cond_7
    const/4 v5, 0x0

    .line 293
    :try_start_6
    invoke-virtual {v11, v12, v5, v4}, Ljava/io/OutputStream;->write([BII)V

    .line 294
    .line 295
    .line 296
    move v6, v5

    .line 297
    move/from16 v7, v18

    .line 298
    .line 299
    goto :goto_4

    .line 300
    :catchall_2
    move-exception v0

    .line 301
    :goto_6
    move-object v3, v0

    .line 302
    goto :goto_a

    .line 303
    :goto_7
    new-instance v0, Ljava/io/IOException;

    .line 304
    .line 305
    if-eqz p2, :cond_8

    .line 306
    .line 307
    const-string v3, "\u5355\u4e2a\u9644\u4ef6\u4e0d\u80fd\u8d85\u8fc7 10 MB"

    .line 308
    .line 309
    goto :goto_8

    .line 310
    :cond_8
    const-string v3, "\u9644\u4ef6\u8fc7\u5927\uff0c\u8bf7\u5206\u6279\u9009\u62e9"

    .line 311
    .line 312
    :goto_8
    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 313
    .line 314
    .line 315
    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 316
    :catchall_3
    move-exception v0

    .line 317
    move v5, v6

    .line 318
    goto :goto_6

    .line 319
    :cond_9
    move v5, v6

    .line 320
    move/from16 v18, v7

    .line 321
    .line 322
    :try_start_7
    invoke-virtual {v11}, Ljava/io/OutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    .line 323
    .line 324
    .line 325
    :try_start_8
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 326
    .line 327
    .line 328
    :try_start_9
    iget-object v4, v1, Lcom/local/deepseekshell/v;->l:Ljava/util/Set;

    .line 329
    .line 330
    invoke-interface {v4, v10}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 331
    .line 332
    .line 333
    cmp-long v4, v14, v16

    .line 334
    .line 335
    if-eqz v4, :cond_a

    .line 336
    .line 337
    invoke-direct {v1}, Lcom/local/deepseekshell/v;->b()V

    .line 338
    .line 339
    .line 340
    invoke-static {v13}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    .line 341
    .line 342
    .line 343
    move-result-object v4

    .line 344
    aput-object v4, v3, v18

    .line 345
    .line 346
    add-int/lit8 v7, v18, 0x1

    .line 347
    .line 348
    move v6, v5

    .line 349
    goto/16 :goto_0

    .line 350
    .line 351
    :catch_1
    move-exception v0

    .line 352
    goto :goto_f

    .line 353
    :cond_a
    new-instance v0, Ljava/io/IOException;

    .line 354
    .line 355
    const-string v1, "\u4e0d\u80fd\u53d1\u9001\u7a7a\u9644\u4ef6"

    .line 356
    .line 357
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 358
    .line 359
    .line 360
    throw v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_1

    .line 361
    :catchall_4
    move-exception v0

    .line 362
    goto :goto_e

    .line 363
    :catchall_5
    move-exception v0

    .line 364
    :goto_9
    move-object v3, v0

    .line 365
    goto :goto_c

    .line 366
    :goto_a
    :try_start_a
    invoke-virtual {v11}, Ljava/io/OutputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    .line 367
    .line 368
    .line 369
    goto :goto_b

    .line 370
    :catchall_6
    move-exception v0

    .line 371
    :try_start_b
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 372
    .line 373
    .line 374
    :goto_b
    throw v3
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    .line 375
    :catchall_7
    move-exception v0

    .line 376
    move v5, v6

    .line 377
    goto :goto_9

    .line 378
    :goto_c
    :try_start_c
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    .line 379
    .line 380
    .line 381
    goto :goto_d

    .line 382
    :catchall_8
    move-exception v0

    .line 383
    :try_start_d
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 384
    .line 385
    .line 386
    :goto_d
    throw v3
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    .line 387
    :goto_e
    :try_start_e
    iget-object v1, v1, Lcom/local/deepseekshell/v;->l:Ljava/util/Set;

    .line 388
    .line 389
    invoke-interface {v1, v10}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 390
    .line 391
    .line 392
    throw v0

    .line 393
    :cond_b
    move v5, v6

    .line 394
    new-instance v0, Ljava/io/IOException;

    .line 395
    .line 396
    const-string v1, "\u9644\u4ef6\u4e0d\u53ef\u8bfb"

    .line 397
    .line 398
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 399
    .line 400
    .line 401
    throw v0

    .line 402
    :cond_c
    move v5, v6

    .line 403
    new-instance v0, Ljava/io/IOException;

    .line 404
    .line 405
    const-string v1, "\u9644\u4ef6\u8def\u5f84\u65e0\u6548"

    .line 406
    .line 407
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 408
    .line 409
    .line 410
    throw v0

    .line 411
    :cond_d
    move v5, v6

    .line 412
    new-instance v0, Ljava/io/IOException;

    .line 413
    .line 414
    const-string v1, "\u9644\u4ef6\u6682\u5b58\u5931\u8d25"

    .line 415
    .line 416
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 417
    .line 418
    .line 419
    throw v0

    .line 420
    :cond_e
    move v5, v6

    .line 421
    new-instance v0, Ljava/io/IOException;

    .line 422
    .line 423
    const-string v1, "\u8bf7\u9009\u62e9\u7cfb\u7edf\u6587\u4ef6\u9009\u62e9\u5668\u4e2d\u7684\u9644\u4ef6"

    .line 424
    .line 425
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 426
    .line 427
    .line 428
    throw v0
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_1

    .line 429
    :cond_f
    return-object v3

    .line 430
    :goto_f
    invoke-static {v2}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 431
    .line 432
    .line 433
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 434
    .line 435
    .line 436
    move-result v1

    .line 437
    move v6, v5

    .line 438
    :goto_10
    if-ge v6, v1, :cond_10

    .line 439
    .line 440
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 441
    .line 442
    .line 443
    move-result-object v3

    .line 444
    add-int/lit8 v6, v6, 0x1

    .line 445
    .line 446
    check-cast v3, Ljava/io/File;

    .line 447
    .line 448
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 449
    .line 450
    .line 451
    goto :goto_10

    .line 452
    :cond_10
    instance-of v1, v0, Ljava/io/IOException;

    .line 453
    .line 454
    if-eqz v1, :cond_11

    .line 455
    .line 456
    check-cast v0, Ljava/io/IOException;

    .line 457
    .line 458
    throw v0

    .line 459
    :cond_11
    new-instance v1, Ljava/io/IOException;

    .line 460
    .line 461
    const-string v2, "\u9644\u4ef6\u8bfb\u53d6\u5931\u8d25\uff0c\u539f\u6587\u4ef6\u672a\u66f4\u6539"

    .line 462
    .line 463
    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 464
    .line 465
    .line 466
    throw v1

    .line 467
    :cond_12
    const-string v0, "\u8bf7\u9009\u62e9 1\u201320 \u4e2a\u9644\u4ef6"

    .line 468
    .line 469
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 470
    .line 471
    .line 472
    const/4 v0, 0x0

    .line 473
    return-object v0
.end method
