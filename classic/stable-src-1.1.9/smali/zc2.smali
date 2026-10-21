.class public abstract Lzc2;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# direct methods
.method public static a()V
    .locals 2

    .line 1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    if-ne v0, v1, :cond_0

    .line 14
    .line 15
    return-void

    .line 16
    :cond_0
    const-string v0, "Not on main thread!"

    .line 17
    .line 18
    invoke-static {v0}, Loy;->i(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    return-void
.end method

.method public static b(Landroid/os/Handler;Ljava/util/concurrent/Callable;)Ljava/lang/Object;
    .locals 8

    .line 1
    invoke-virtual {p0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    if-ne v0, v1, :cond_0

    .line 14
    .line 15
    :try_start_0
    invoke-interface {p1}, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 19
    return-object p0

    .line 20
    :catch_0
    move-exception v0

    .line 21
    move-object p0, v0

    .line 22
    invoke-static {p0}, Lky0;->f(Ljava/lang/Throwable;)V

    .line 23
    .line 24
    .line 25
    const/4 p0, 0x0

    .line 26
    return-object p0

    .line 27
    :cond_0
    new-instance v2, Ly31;

    .line 28
    .line 29
    const/4 v6, 0x0

    .line 30
    const/16 v0, 0x14

    .line 31
    .line 32
    invoke-direct {v2, v6, v0}, Ly31;-><init>(CI)V

    .line 33
    .line 34
    .line 35
    new-instance v4, Ly71;

    .line 36
    .line 37
    invoke-direct {v4, v0, v6}, Ly71;-><init>(IZ)V

    .line 38
    .line 39
    .line 40
    new-instance v5, Ljava/util/concurrent/CountDownLatch;

    .line 41
    .line 42
    const/4 v7, 0x1

    .line 43
    invoke-direct {v5, v7}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 44
    .line 45
    .line 46
    new-instance v0, Lqf;

    .line 47
    .line 48
    const/4 v1, 0x1

    .line 49
    move-object v3, p1

    .line 50
    invoke-direct/range {v0 .. v5}, Lqf;-><init>(ILjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 54
    .line 55
    .line 56
    move p0, v6

    .line 57
    :goto_0
    :try_start_1
    invoke-virtual {v5}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    .line 58
    .line 59
    .line 60
    if-eqz p0, :cond_1

    .line 61
    .line 62
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 63
    .line 64
    .line 65
    move-result-object p0

    .line 66
    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    .line 67
    .line 68
    .line 69
    :cond_1
    iget-object p0, v4, Ly71;->j:Ljava/lang/Object;

    .line 70
    .line 71
    check-cast p0, Ljava/lang/Exception;

    .line 72
    .line 73
    if-nez p0, :cond_2

    .line 74
    .line 75
    iget-object p0, v2, Ly31;->j:Ljava/lang/Object;

    .line 76
    .line 77
    return-object p0

    .line 78
    :cond_2
    new-instance p1, Ljava/lang/RuntimeException;

    .line 79
    .line 80
    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 81
    .line 82
    .line 83
    iget-object p0, v4, Ly71;->j:Ljava/lang/Object;

    .line 84
    .line 85
    check-cast p0, Ljava/lang/Exception;

    .line 86
    .line 87
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    .line 88
    .line 89
    .line 90
    move-result-object p0

    .line 91
    invoke-virtual {p1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    .line 92
    .line 93
    .line 94
    move-result-object v0

    .line 95
    array-length v1, p0

    .line 96
    array-length v2, v0

    .line 97
    add-int/2addr v1, v2

    .line 98
    new-array v1, v1, [Ljava/lang/StackTraceElement;

    .line 99
    .line 100
    array-length v2, p0

    .line 101
    invoke-static {p0, v6, v1, v6, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 102
    .line 103
    .line 104
    array-length p0, p0

    .line 105
    array-length v2, v0

    .line 106
    invoke-static {v0, v6, v1, p0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 107
    .line 108
    .line 109
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 110
    .line 111
    .line 112
    throw p1

    .line 113
    :catch_1
    move p0, v7

    .line 114
    goto :goto_0
.end method
