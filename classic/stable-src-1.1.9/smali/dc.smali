.class public abstract Ldc;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static a:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public static a(Lb61;Lb61;)Z
    .locals 8

    .line 1
    iget-object p0, p0, Lb61;->l:[Lln0;

    .line 2
    .line 3
    invoke-virtual {p0}, [Lln0;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, [Lln0;

    .line 8
    .line 9
    iget-object p1, p1, Lb61;->l:[Lln0;

    .line 10
    .line 11
    invoke-virtual {p1}, [Lln0;->clone()Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    check-cast p1, [Lln0;

    .line 16
    .line 17
    array-length v0, p0

    .line 18
    array-length v1, p1

    .line 19
    const/4 v2, 0x0

    .line 20
    if-eq v0, v1, :cond_0

    .line 21
    .line 22
    goto :goto_5

    .line 23
    :cond_0
    aget-object v0, p0, v2

    .line 24
    .line 25
    invoke-virtual {v0}, Lln0;->i()Lx7;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    const/4 v1, 0x1

    .line 30
    if-eqz v0, :cond_1

    .line 31
    .line 32
    aget-object v0, p1, v2

    .line 33
    .line 34
    invoke-virtual {v0}, Lln0;->i()Lx7;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    if-eqz v0, :cond_1

    .line 39
    .line 40
    aget-object v0, p0, v2

    .line 41
    .line 42
    invoke-virtual {v0}, Lln0;->i()Lx7;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    iget-object v0, v0, Lx7;->c:Lr;

    .line 47
    .line 48
    aget-object v3, p1, v2

    .line 49
    .line 50
    invoke-virtual {v3}, Lln0;->i()Lx7;

    .line 51
    .line 52
    .line 53
    move-result-object v3

    .line 54
    iget-object v3, v3, Lx7;->c:Lr;

    .line 55
    .line 56
    invoke-virtual {v0, v3}, Lv;->m(Lv;)Z

    .line 57
    .line 58
    .line 59
    move-result v0

    .line 60
    xor-int/2addr v0, v1

    .line 61
    goto :goto_0

    .line 62
    :cond_1
    move v0, v2

    .line 63
    :goto_0
    move v3, v2

    .line 64
    :goto_1
    array-length v4, p0

    .line 65
    if-eq v3, v4, :cond_6

    .line 66
    .line 67
    aget-object v4, p0, v3

    .line 68
    .line 69
    const/4 v5, 0x0

    .line 70
    if-eqz v0, :cond_3

    .line 71
    .line 72
    array-length v6, p1

    .line 73
    sub-int/2addr v6, v1

    .line 74
    :goto_2
    if-ltz v6, :cond_5

    .line 75
    .line 76
    aget-object v7, p1, v6

    .line 77
    .line 78
    if-eqz v7, :cond_2

    .line 79
    .line 80
    invoke-static {v4, v7}, Ldc;->c(Lln0;Lln0;)Z

    .line 81
    .line 82
    .line 83
    move-result v7

    .line 84
    if-eqz v7, :cond_2

    .line 85
    .line 86
    aput-object v5, p1, v6

    .line 87
    .line 88
    goto :goto_4

    .line 89
    :cond_2
    add-int/lit8 v6, v6, -0x1

    .line 90
    .line 91
    goto :goto_2

    .line 92
    :cond_3
    move v6, v2

    .line 93
    :goto_3
    array-length v7, p1

    .line 94
    if-eq v6, v7, :cond_5

    .line 95
    .line 96
    aget-object v7, p1, v6

    .line 97
    .line 98
    if-eqz v7, :cond_4

    .line 99
    .line 100
    invoke-static {v4, v7}, Ldc;->c(Lln0;Lln0;)Z

    .line 101
    .line 102
    .line 103
    move-result v7

    .line 104
    if-eqz v7, :cond_4

    .line 105
    .line 106
    aput-object v5, p1, v6

    .line 107
    .line 108
    :goto_4
    add-int/lit8 v3, v3, 0x1

    .line 109
    .line 110
    goto :goto_1

    .line 111
    :cond_4
    add-int/lit8 v6, v6, 0x1

    .line 112
    .line 113
    goto :goto_3

    .line 114
    :cond_5
    :goto_5
    return v2

    .line 115
    :cond_6
    return v1
.end method

.method public static declared-synchronized b()Ljava/util/concurrent/Executor;
    .locals 4

    .line 1
    const-class v0, Ldc;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Ldc;->a:Ljava/util/concurrent/ExecutorService;

    .line 5
    .line 6
    if-nez v1, :cond_0

    .line 7
    .line 8
    const-string v1, "ExoPlayer:BackgroundExecutor"

    .line 9
    .line 10
    sget-object v2, Lb11;->a:Ljava/lang/String;

    .line 11
    .line 12
    new-instance v2, Lvi;

    .line 13
    .line 14
    const/4 v3, 0x1

    .line 15
    invoke-direct {v2, v1, v3}, Lvi;-><init>(Ljava/lang/String;I)V

    .line 16
    .line 17
    .line 18
    invoke-static {v2}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    sput-object v1, Ldc;->a:Ljava/util/concurrent/ExecutorService;

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :catchall_0
    move-exception v1

    .line 26
    goto :goto_1

    .line 27
    :cond_0
    :goto_0
    sget-object v1, Ldc;->a:Ljava/util/concurrent/ExecutorService;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 28
    .line 29
    monitor-exit v0

    .line 30
    return-object v1

    .line 31
    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 32
    throw v1
.end method

.method public static c(Lln0;Lln0;)Z
    .locals 6

    .line 1
    iget-object v0, p0, Lln0;->c:Lz;

    .line 2
    .line 3
    iget-object v0, v0, Lz;->c:[Lh;

    .line 4
    .line 5
    array-length v0, v0

    .line 6
    iget-object v1, p1, Lln0;->c:Lz;

    .line 7
    .line 8
    iget-object v1, v1, Lz;->c:[Lh;

    .line 9
    .line 10
    array-length v1, v1

    .line 11
    const/4 v2, 0x0

    .line 12
    if-eq v0, v1, :cond_0

    .line 13
    .line 14
    goto :goto_2

    .line 15
    :cond_0
    invoke-virtual {p0}, Lln0;->j()[Lx7;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    invoke-virtual {p1}, Lln0;->j()[Lx7;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    array-length v0, p0

    .line 24
    array-length v1, p1

    .line 25
    if-eq v0, v1, :cond_1

    .line 26
    .line 27
    goto :goto_2

    .line 28
    :cond_1
    move v0, v2

    .line 29
    :goto_0
    array-length v1, p0

    .line 30
    if-eq v0, v1, :cond_7

    .line 31
    .line 32
    aget-object v1, p0, v0

    .line 33
    .line 34
    aget-object v3, p1, v0

    .line 35
    .line 36
    if-ne v1, v3, :cond_2

    .line 37
    .line 38
    goto :goto_1

    .line 39
    :cond_2
    if-eqz v1, :cond_6

    .line 40
    .line 41
    if-nez v3, :cond_3

    .line 42
    .line 43
    goto :goto_2

    .line 44
    :cond_3
    iget-object v4, v1, Lx7;->c:Lr;

    .line 45
    .line 46
    iget-object v5, v3, Lx7;->c:Lr;

    .line 47
    .line 48
    invoke-virtual {v4, v5}, Lv;->m(Lv;)Z

    .line 49
    .line 50
    .line 51
    move-result v4

    .line 52
    if-nez v4, :cond_4

    .line 53
    .line 54
    goto :goto_2

    .line 55
    :cond_4
    iget-object v1, v1, Lx7;->j:Lh;

    .line 56
    .line 57
    invoke-static {v1}, Ly12;->b(Lh;)Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v1

    .line 61
    iget-object v3, v3, Lx7;->j:Lh;

    .line 62
    .line 63
    invoke-static {v3}, Ly12;->b(Lh;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v3

    .line 67
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 68
    .line 69
    .line 70
    move-result v1

    .line 71
    if-nez v1, :cond_5

    .line 72
    .line 73
    goto :goto_2

    .line 74
    :cond_5
    :goto_1
    add-int/lit8 v0, v0, 0x1

    .line 75
    .line 76
    goto :goto_0

    .line 77
    :cond_6
    :goto_2
    return v2

    .line 78
    :cond_7
    const/4 p0, 0x1

    .line 79
    return p0
.end method
