.class public final Lav0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:Ljava/lang/Object;

.field public final c:Ljava/lang/Object;

.field public final d:Ljava/lang/Object;

.field public final e:Ljava/lang/Object;

.field public final f:Ljava/lang/Object;

.field public final g:Ljava/lang/Object;

.field public final h:Ljava/lang/Object;

.field public final i:Ljava/lang/Object;

.field public j:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lc23;Ljk2;Ljava/util/concurrent/Executor;Lbd2;Lmp2;Ltm2;)V
    .locals 1

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lav0;->h:Ljava/lang/Object;

    .line 73
    new-instance v0, Lv13;

    invoke-direct {v0}, Lv13;-><init>()V

    .line 74
    iput-object v0, p0, Lav0;->i:Ljava/lang/Object;

    const/4 v0, 0x0

    iput-object v0, p0, Lav0;->j:Ljava/lang/Object;

    iput-object p1, p0, Lav0;->a:Ljava/lang/Object;

    .line 75
    invoke-static {p2}, Lnm2;->d(Lg23;)Lg23;

    move-result-object p1

    iput-object p1, p0, Lav0;->b:Ljava/lang/Object;

    iput-object p3, p0, Lav0;->c:Ljava/lang/Object;

    .line 76
    new-instance p1, Ll23;

    invoke-direct {p1, p4}, Ll23;-><init>(Ljava/util/concurrent/Executor;)V

    .line 77
    iput-object p1, p0, Lav0;->d:Ljava/lang/Object;

    iput-object p5, p0, Lav0;->e:Ljava/lang/Object;

    iput-object p6, p0, Lav0;->f:Ljava/lang/Object;

    iput-object p7, p0, Lav0;->g:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lqu;Llu;Lrw0;IIII)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lav0;->a:Ljava/lang/Object;

    .line 5
    .line 6
    iput-object p2, p0, Lav0;->c:Ljava/lang/Object;

    .line 7
    .line 8
    iput-object p3, p0, Lav0;->d:Ljava/lang/Object;

    .line 9
    .line 10
    new-instance p2, Lxx0;

    .line 11
    .line 12
    invoke-direct {p2}, Lxx0;-><init>()V

    .line 13
    .line 14
    .line 15
    iput-object p2, p0, Lav0;->e:Ljava/lang/Object;

    .line 16
    .line 17
    iget-object p2, p1, Lqu;->s:Landroid/os/Looper;

    .line 18
    .line 19
    new-instance v0, Lb80;

    .line 20
    .line 21
    const/4 v1, 0x1

    .line 22
    invoke-direct {v0, p0, v1}, Lb80;-><init>(Ljava/lang/Object;I)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {p3, p2, v0}, Lrw0;->a(Landroid/os/Looper;Landroid/os/Handler$Callback;)Ltw0;

    .line 26
    .line 27
    .line 28
    move-result-object p2

    .line 29
    iput-object p2, p0, Lav0;->f:Ljava/lang/Object;

    .line 30
    .line 31
    new-instance p2, Lwu0;

    .line 32
    .line 33
    invoke-direct {p2, p0, p4}, Lwu0;-><init>(Lav0;I)V

    .line 34
    .line 35
    .line 36
    iput-object p2, p0, Lav0;->g:Ljava/lang/Object;

    .line 37
    .line 38
    new-instance p2, Lxu0;

    .line 39
    .line 40
    invoke-direct {p2, p0, p5}, Lxu0;-><init>(Lav0;I)V

    .line 41
    .line 42
    .line 43
    iput-object p2, p0, Lav0;->h:Ljava/lang/Object;

    .line 44
    .line 45
    new-instance p2, Lyu0;

    .line 46
    .line 47
    invoke-direct {p2, p0, p6}, Lyu0;-><init>(Lav0;I)V

    .line 48
    .line 49
    .line 50
    iput-object p2, p0, Lav0;->i:Ljava/lang/Object;

    .line 51
    .line 52
    new-instance p2, Lzu0;

    .line 53
    .line 54
    invoke-direct {p2, p0, p7}, Lzu0;-><init>(Lav0;I)V

    .line 55
    .line 56
    .line 57
    iput-object p2, p0, Lav0;->j:Ljava/lang/Object;

    .line 58
    .line 59
    new-instance p2, Lvu0;

    .line 60
    .line 61
    invoke-direct {p2, p0}, Lvu0;-><init>(Lav0;)V

    .line 62
    .line 63
    .line 64
    iput-object p2, p0, Lav0;->b:Ljava/lang/Object;

    .line 65
    .line 66
    iget-object p0, p1, Lqu;->m:Lf80;

    .line 67
    .line 68
    invoke-virtual {p0, p2}, Lf80;->a(Ljava/lang/Object;)V

    .line 69
    .line 70
    .line 71
    return-void
.end method


# virtual methods
.method public a(Lh52;Ljava/util/concurrent/Executor;)Lg23;
    .locals 8

    .line 1
    iget-object v1, p0, Lav0;->h:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v1

    .line 4
    :try_start_0
    iget-object v0, p0, Lav0;->j:Ljava/lang/Object;

    .line 5
    .line 6
    check-cast v0, Lg23;

    .line 7
    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    invoke-interface {v0}, Ljava/util/concurrent/Future;->isDone()Z

    .line 11
    .line 12
    .line 13
    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 14
    if-eqz v0, :cond_0

    .line 15
    .line 16
    :try_start_1
    iget-object v0, p0, Lav0;->j:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast v0, Lg23;

    .line 19
    .line 20
    invoke-static {v0}, Lnm2;->e(Ljava/util/concurrent/Future;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 21
    .line 22
    .line 23
    goto :goto_0

    .line 24
    :catchall_0
    move-exception v0

    .line 25
    move-object p0, v0

    .line 26
    goto :goto_1

    .line 27
    :catch_0
    const/4 v0, 0x0

    .line 28
    :try_start_2
    iput-object v0, p0, Lav0;->j:Ljava/lang/Object;

    .line 29
    .line 30
    :cond_0
    :goto_0
    iget-object v0, p0, Lav0;->j:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast v0, Lg23;

    .line 33
    .line 34
    if-nez v0, :cond_1

    .line 35
    .line 36
    iget-object v0, p0, Lav0;->i:Ljava/lang/Object;

    .line 37
    .line 38
    check-cast v0, Lv13;

    .line 39
    .line 40
    new-instance v2, Lkx1;

    .line 41
    .line 42
    const/4 v3, 0x3

    .line 43
    invoke-direct {v2, p0, v3}, Lkx1;-><init>(Ljava/lang/Object;I)V

    .line 44
    .line 45
    .line 46
    invoke-static {v2}, Lco2;->a(Ln13;)Lqz0;

    .line 47
    .line 48
    .line 49
    move-result-object v2

    .line 50
    iget-object v3, p0, Lav0;->d:Ljava/lang/Object;

    .line 51
    .line 52
    check-cast v3, Ll23;

    .line 53
    .line 54
    invoke-virtual {v0, v2, v3}, Lv13;->a(Ln13;Ljava/util/concurrent/Executor;)Lg23;

    .line 55
    .line 56
    .line 57
    move-result-object v0

    .line 58
    invoke-static {v0}, Lnm2;->d(Lg23;)Lg23;

    .line 59
    .line 60
    .line 61
    move-result-object v0

    .line 62
    iput-object v0, p0, Lav0;->j:Ljava/lang/Object;

    .line 63
    .line 64
    :cond_1
    iget-object v0, p0, Lav0;->j:Ljava/lang/Object;

    .line 65
    .line 66
    move-object v5, v0

    .line 67
    check-cast v5, Lg23;

    .line 68
    .line 69
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 70
    iget-object v0, p0, Lav0;->i:Ljava/lang/Object;

    .line 71
    .line 72
    check-cast v0, Lv13;

    .line 73
    .line 74
    new-instance v2, Lk9;

    .line 75
    .line 76
    const/16 v3, 0x10

    .line 77
    .line 78
    move-object v4, p0

    .line 79
    move-object v6, p1

    .line 80
    move-object v7, p2

    .line 81
    invoke-direct/range {v2 .. v7}, Lk9;-><init>(ILjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 82
    .line 83
    .line 84
    invoke-static {v2}, Lco2;->a(Ln13;)Lqz0;

    .line 85
    .line 86
    .line 87
    move-result-object p0

    .line 88
    sget-object p1, Lr13;->c:Lr13;

    .line 89
    .line 90
    invoke-virtual {v0, p0, p1}, Lv13;->a(Ln13;Ljava/util/concurrent/Executor;)Lg23;

    .line 91
    .line 92
    .line 93
    move-result-object p0

    .line 94
    return-object p0

    .line 95
    :goto_1
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 96
    throw p0
.end method

.method public b(Landroid/net/Uri;)Lr23;
    .locals 6

    .line 1
    iget-object v0, p0, Lav0;->c:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljk2;

    .line 4
    .line 5
    iget-object v1, p0, Lav0;->a:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Ljava/lang/String;

    .line 8
    .line 9
    iget-object v2, p0, Lav0;->e:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v2, Lbd2;

    .line 12
    .line 13
    const-string v3, "Read "

    .line 14
    .line 15
    :try_start_0
    iget-object p0, p0, Lav0;->g:Ljava/lang/Object;

    .line 16
    .line 17
    check-cast p0, Ltm2;

    .line 18
    .line 19
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v4

    .line 23
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 24
    .line 25
    .line 26
    move-result v4

    .line 27
    add-int/lit8 v4, v4, 0x5

    .line 28
    .line 29
    new-instance v5, Ljava/lang/StringBuilder;

    .line 30
    .line 31
    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 35
    .line 36
    .line 37
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object v3

    .line 44
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 45
    .line 46
    .line 47
    invoke-static {v3}, Ltm2;->m(Ljava/lang/String;)Lvm2;

    .line 48
    .line 49
    .line 50
    move-result-object p0
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 51
    :try_start_1
    invoke-virtual {v2, p1}, Lbd2;->a(Landroid/net/Uri;)Luc2;

    .line 52
    .line 53
    .line 54
    move-result-object v3

    .line 55
    invoke-static {v3}, Loh2;->a(Luc2;)Ljava/io/InputStream;

    .line 56
    .line 57
    .line 58
    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 59
    :try_start_2
    iget-object v4, v0, Ljk2;->a:Lo32;

    .line 60
    .line 61
    const/4 v5, 0x7

    .line 62
    invoke-virtual {v4, v5}, Lcr1;->n(I)Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    move-result-object v4

    .line 66
    check-cast v4, Las1;

    .line 67
    .line 68
    iget-object v5, v0, Ljk2;->b:Ltq1;

    .line 69
    .line 70
    check-cast v4, Lbr1;

    .line 71
    .line 72
    invoke-virtual {v4, v3, v5}, Lbr1;->a(Ljava/io/InputStream;Ltq1;)Lcr1;

    .line 73
    .line 74
    .line 75
    move-result-object v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 76
    if-eqz v3, :cond_0

    .line 77
    .line 78
    :try_start_3
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 79
    .line 80
    .line 81
    goto :goto_0

    .line 82
    :catchall_0
    move-exception v3

    .line 83
    goto :goto_2

    .line 84
    :cond_0
    :goto_0
    :try_start_4
    invoke-virtual {p0}, Lvm2;->close()V
    :try_end_4
    .catch Ljava/io/FileNotFoundException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 85
    .line 86
    .line 87
    return-object v4

    .line 88
    :catch_0
    move-exception p0

    .line 89
    goto :goto_5

    .line 90
    :catch_1
    move-exception p0

    .line 91
    goto :goto_4

    .line 92
    :catchall_1
    move-exception v4

    .line 93
    if-eqz v3, :cond_1

    .line 94
    .line 95
    :try_start_5
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 96
    .line 97
    .line 98
    goto :goto_1

    .line 99
    :catchall_2
    move-exception v3

    .line 100
    :try_start_6
    invoke-virtual {v4, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 101
    .line 102
    .line 103
    :cond_1
    :goto_1
    throw v4
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 104
    :goto_2
    :try_start_7
    invoke-virtual {p0}, Lvm2;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 105
    .line 106
    .line 107
    goto :goto_3

    .line 108
    :catchall_3
    move-exception p0

    .line 109
    :try_start_8
    invoke-virtual {v3, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 110
    .line 111
    .line 112
    :goto_3
    throw v3
    :try_end_8
    .catch Ljava/io/FileNotFoundException; {:try_start_8 .. :try_end_8} :catch_1
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0

    .line 113
    :goto_4
    :try_start_9
    invoke-virtual {v2, p1}, Lbd2;->a(Landroid/net/Uri;)Luc2;

    .line 114
    .line 115
    .line 116
    move-result-object v3

    .line 117
    iget-object v4, v3, Luc2;->a:Lnf2;

    .line 118
    .line 119
    iget-object v3, v3, Luc2;->d:Landroid/net/Uri;

    .line 120
    .line 121
    invoke-interface {v4, v3}, Lnf2;->c(Landroid/net/Uri;)Z

    .line 122
    .line 123
    .line 124
    move-result v3

    .line 125
    if-nez v3, :cond_2

    .line 126
    .line 127
    iget-object p0, v0, Ljk2;->a:Lo32;

    .line 128
    .line 129
    return-object p0

    .line 130
    :cond_2
    throw p0
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_0

    .line 131
    :goto_5
    invoke-static {v2, p1, p0, v1}, Lqh2;->a(Lbd2;Landroid/net/Uri;Ljava/io/IOException;Ljava/lang/String;)Ljava/io/IOException;

    .line 132
    .line 133
    .line 134
    move-result-object p0

    .line 135
    throw p0
.end method

.method public c(Landroid/net/Uri;Ljava/lang/Object;)V
    .locals 7

    .line 1
    iget-object v0, p0, Lav0;->a:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/lang/String;

    .line 4
    .line 5
    iget-object v1, p0, Lav0;->e:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Lbd2;

    .line 8
    .line 9
    invoke-virtual {p1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    .line 10
    .line 11
    .line 12
    move-result-object v2

    .line 13
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v3

    .line 17
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v3

    .line 21
    const-string v4, ".tmp"

    .line 22
    .line 23
    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v3

    .line 27
    invoke-virtual {v2, v3}, Landroid/net/Uri$Builder;->path(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    invoke-virtual {v2}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    .line 32
    .line 33
    .line 34
    move-result-object v2

    .line 35
    const-string v3, "Write "

    .line 36
    .line 37
    :try_start_0
    iget-object p0, p0, Lav0;->g:Ljava/lang/Object;

    .line 38
    .line 39
    check-cast p0, Ltm2;

    .line 40
    .line 41
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v4

    .line 45
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 46
    .line 47
    .line 48
    move-result v4

    .line 49
    add-int/lit8 v4, v4, 0x6

    .line 50
    .line 51
    new-instance v5, Ljava/lang/StringBuilder;

    .line 52
    .line 53
    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 54
    .line 55
    .line 56
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    .line 61
    .line 62
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v3

    .line 66
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 67
    .line 68
    .line 69
    invoke-static {v3}, Ltm2;->m(Ljava/lang/String;)Lvm2;

    .line 70
    .line 71
    .line 72
    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 73
    :try_start_1
    new-instance v3, Lqz0;

    .line 74
    .line 75
    const/16 v4, 0x14

    .line 76
    .line 77
    const/4 v5, 0x0

    .line 78
    invoke-direct {v3, v4, v5}, Lqz0;-><init>(IZ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 79
    .line 80
    .line 81
    :try_start_2
    new-instance v4, Lor1;

    .line 82
    .line 83
    const/16 v6, 0x1d

    .line 84
    .line 85
    invoke-direct {v4, v6, v5}, Lor1;-><init>(IZ)V

    .line 86
    .line 87
    .line 88
    filled-new-array {v3}, [Lqz0;

    .line 89
    .line 90
    .line 91
    move-result-object v5

    .line 92
    iput-object v5, v4, Lor1;->j:Ljava/lang/Object;

    .line 93
    .line 94
    invoke-virtual {v1, v2}, Lbd2;->a(Landroid/net/Uri;)Luc2;

    .line 95
    .line 96
    .line 97
    move-result-object v5

    .line 98
    invoke-virtual {v4, v5}, Lor1;->a(Luc2;)Ljava/lang/Object;

    .line 99
    .line 100
    .line 101
    move-result-object v4

    .line 102
    check-cast v4, Ljava/io/OutputStream;
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 103
    .line 104
    :try_start_3
    check-cast p2, Lr23;

    .line 105
    .line 106
    invoke-virtual {p2, v4}, Lr23;->a(Ljava/io/OutputStream;)V

    .line 107
    .line 108
    .line 109
    iget-object p2, v3, Lqz0;->k:Ljava/lang/Object;

    .line 110
    .line 111
    check-cast p2, Lse2;

    .line 112
    .line 113
    if-eqz p2, :cond_1

    .line 114
    .line 115
    iget-object p2, v3, Lqz0;->j:Ljava/lang/Object;

    .line 116
    .line 117
    check-cast p2, Ljava/io/OutputStream;

    .line 118
    .line 119
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V

    .line 120
    .line 121
    .line 122
    iget-object p2, v3, Lqz0;->k:Ljava/lang/Object;

    .line 123
    .line 124
    check-cast p2, Lse2;

    .line 125
    .line 126
    iget-object p2, p2, Lse2;->c:Ljava/io/FileOutputStream;

    .line 127
    .line 128
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    .line 129
    .line 130
    .line 131
    move-result-object p2

    .line 132
    invoke-virtual {p2}, Ljava/io/FileDescriptor;->sync()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 133
    .line 134
    .line 135
    :try_start_4
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 136
    .line 137
    .line 138
    :try_start_5
    invoke-virtual {p0}, Lvm2;->close()V

    .line 139
    .line 140
    .line 141
    invoke-virtual {v1, v2}, Lbd2;->a(Landroid/net/Uri;)Luc2;

    .line 142
    .line 143
    .line 144
    move-result-object p0

    .line 145
    invoke-virtual {v1, p1}, Lbd2;->a(Landroid/net/Uri;)Luc2;

    .line 146
    .line 147
    .line 148
    move-result-object p1

    .line 149
    iget-object p2, p0, Luc2;->a:Lnf2;

    .line 150
    .line 151
    iget-object v0, p1, Luc2;->a:Lnf2;

    .line 152
    .line 153
    if-ne p2, v0, :cond_0

    .line 154
    .line 155
    iget-object p0, p0, Luc2;->d:Landroid/net/Uri;

    .line 156
    .line 157
    iget-object p1, p1, Luc2;->d:Landroid/net/Uri;

    .line 158
    .line 159
    invoke-interface {p2, p0, p1}, Lnf2;->f(Landroid/net/Uri;Landroid/net/Uri;)V

    .line 160
    .line 161
    .line 162
    return-void

    .line 163
    :cond_0
    new-instance p0, Lc20;

    .line 164
    .line 165
    const-string p1, "Cannot rename file across backends"

    .line 166
    .line 167
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 168
    .line 169
    .line 170
    throw p0
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    .line 171
    :catch_0
    move-exception p0

    .line 172
    goto :goto_4

    .line 173
    :catchall_0
    move-exception p1

    .line 174
    goto :goto_2

    .line 175
    :catch_1
    move-exception p2

    .line 176
    goto :goto_1

    .line 177
    :cond_1
    :try_start_6
    new-instance p2, Lc20;

    .line 178
    .line 179
    const-string v3, "Cannot sync underlying stream"

    .line 180
    .line 181
    invoke-direct {p2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 182
    .line 183
    .line 184
    throw p2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 185
    :catchall_1
    move-exception p2

    .line 186
    if-eqz v4, :cond_2

    .line 187
    .line 188
    :try_start_7
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 189
    .line 190
    .line 191
    goto :goto_0

    .line 192
    :catchall_2
    move-exception v3

    .line 193
    :try_start_8
    invoke-virtual {p2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 194
    .line 195
    .line 196
    :cond_2
    :goto_0
    throw p2
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_1
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 197
    :goto_1
    :try_start_9
    invoke-static {v1, p1, p2, v0}, Lqh2;->a(Lbd2;Landroid/net/Uri;Ljava/io/IOException;Ljava/lang/String;)Ljava/io/IOException;

    .line 198
    .line 199
    .line 200
    move-result-object p1

    .line 201
    throw p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 202
    :goto_2
    :try_start_a
    invoke-virtual {p0}, Lvm2;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 203
    .line 204
    .line 205
    goto :goto_3

    .line 206
    :catchall_3
    move-exception p0

    .line 207
    :try_start_b
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 208
    .line 209
    .line 210
    :goto_3
    throw p1
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_0

    .line 211
    :goto_4
    invoke-virtual {v1, v2}, Lbd2;->a(Landroid/net/Uri;)Luc2;

    .line 212
    .line 213
    .line 214
    move-result-object p1

    .line 215
    iget-object p2, p1, Luc2;->a:Lnf2;

    .line 216
    .line 217
    iget-object p1, p1, Luc2;->d:Landroid/net/Uri;

    .line 218
    .line 219
    invoke-interface {p2, p1}, Lnf2;->c(Landroid/net/Uri;)Z

    .line 220
    .line 221
    .line 222
    move-result p1

    .line 223
    if-eqz p1, :cond_3

    .line 224
    .line 225
    :try_start_c
    invoke-virtual {v1, v2}, Lbd2;->a(Landroid/net/Uri;)Luc2;

    .line 226
    .line 227
    .line 228
    move-result-object p1

    .line 229
    iget-object p2, p1, Luc2;->a:Lnf2;

    .line 230
    .line 231
    iget-object p1, p1, Luc2;->d:Landroid/net/Uri;

    .line 232
    .line 233
    invoke-interface {p2, p1}, Lnf2;->e(Landroid/net/Uri;)V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_2

    .line 234
    .line 235
    .line 236
    goto :goto_5

    .line 237
    :catch_2
    move-exception p1

    .line 238
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 239
    .line 240
    .line 241
    :cond_3
    :goto_5
    throw p0
.end method
