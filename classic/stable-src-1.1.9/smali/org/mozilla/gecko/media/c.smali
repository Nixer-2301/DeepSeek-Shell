.class public final Lorg/mozilla/gecko/media/c;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# static fields
.field public static m:Lorg/mozilla/gecko/media/c;


# instance fields
.field public c:Ljava/util/LinkedList;

.field public j:Ljava/util/LinkedList;

.field public volatile k:Lp30;

.field public l:Lko0;


# direct methods
.method public static declared-synchronized a()Lorg/mozilla/gecko/media/c;
    .locals 3

    .line 1
    const-class v0, Lorg/mozilla/gecko/media/c;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/media/c;->m:Lorg/mozilla/gecko/media/c;

    .line 5
    .line 6
    if-nez v1, :cond_0

    .line 7
    .line 8
    new-instance v1, Lorg/mozilla/gecko/media/c;

    .line 9
    .line 10
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 11
    .line 12
    .line 13
    new-instance v2, Ljava/util/LinkedList;

    .line 14
    .line 15
    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    .line 16
    .line 17
    .line 18
    iput-object v2, v1, Lorg/mozilla/gecko/media/c;->c:Ljava/util/LinkedList;

    .line 19
    .line 20
    new-instance v2, Ljava/util/LinkedList;

    .line 21
    .line 22
    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    .line 23
    .line 24
    .line 25
    iput-object v2, v1, Lorg/mozilla/gecko/media/c;->j:Ljava/util/LinkedList;

    .line 26
    .line 27
    new-instance v2, Lko0;

    .line 28
    .line 29
    invoke-direct {v2, v1}, Lko0;-><init>(Lorg/mozilla/gecko/media/c;)V

    .line 30
    .line 31
    .line 32
    iput-object v2, v1, Lorg/mozilla/gecko/media/c;->l:Lko0;

    .line 33
    .line 34
    sput-object v1, Lorg/mozilla/gecko/media/c;->m:Lorg/mozilla/gecko/media/c;

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :catchall_0
    move-exception v1

    .line 38
    goto :goto_2

    .line 39
    :cond_0
    :goto_0
    sget-object v1, Lorg/mozilla/gecko/media/c;->m:Lorg/mozilla/gecko/media/c;

    .line 40
    .line 41
    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 42
    :try_start_1
    iget-object v2, v1, Lorg/mozilla/gecko/media/c;->k:Lp30;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 43
    .line 44
    if-eqz v2, :cond_1

    .line 45
    .line 46
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 47
    goto :goto_1

    .line 48
    :cond_1
    :try_start_3
    iget-object v2, v1, Lorg/mozilla/gecko/media/c;->l:Lko0;

    .line 49
    .line 50
    invoke-static {v2}, Lko0;->a(Lko0;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 51
    .line 52
    .line 53
    :try_start_4
    monitor-exit v1

    .line 54
    :goto_1
    sget-object v1, Lorg/mozilla/gecko/media/c;->m:Lorg/mozilla/gecko/media/c;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 55
    .line 56
    monitor-exit v0

    .line 57
    return-object v1

    .line 58
    :catchall_1
    move-exception v2

    .line 59
    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 60
    :try_start_6
    throw v2

    .line 61
    :goto_2
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 62
    throw v1
.end method


# virtual methods
.method public final b(Ll30;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/gecko/media/c;->j:Ljava/util/LinkedList;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->contains(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    const-string p0, "GeckoRemoteManager"

    .line 10
    .line 11
    new-instance v0, Ljava/lang/StringBuilder;

    .line 12
    .line 13
    const-string v1, "Try to release unknown remote MediaDrm bridge: "

    .line 14
    .line 15
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 26
    .line 27
    .line 28
    return-void

    .line 29
    :cond_0
    monitor-enter p0

    .line 30
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/c;->j:Ljava/util/LinkedList;

    .line 31
    .line 32
    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 36
    if-eqz p1, :cond_2

    .line 37
    .line 38
    :try_start_1
    iget-object p1, p0, Lorg/mozilla/gecko/media/c;->k:Lp30;

    .line 39
    .line 40
    invoke-interface {p1}, Lp30;->s()V

    .line 41
    .line 42
    .line 43
    iget-object p1, p0, Lorg/mozilla/gecko/media/c;->l:Lko0;

    .line 44
    .line 45
    iget-object v0, p0, Lorg/mozilla/gecko/media/c;->c:Ljava/util/LinkedList;

    .line 46
    .line 47
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 48
    .line 49
    .line 50
    move-result v0

    .line 51
    if-eqz v0, :cond_2

    .line 52
    .line 53
    iget-object v0, p0, Lorg/mozilla/gecko/media/c;->j:Ljava/util/LinkedList;

    .line 54
    .line 55
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 56
    .line 57
    .line 58
    move-result v0

    .line 59
    if-nez v0, :cond_1

    .line 60
    .line 61
    goto :goto_0

    .line 62
    :cond_1
    invoke-virtual {p1}, Lko0;->b()V

    .line 63
    .line 64
    .line 65
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    invoke-virtual {v0, p1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 70
    .line 71
    .line 72
    goto :goto_0

    .line 73
    :catchall_0
    move-exception p1

    .line 74
    goto :goto_1

    .line 75
    :catch_0
    :try_start_2
    const-string p1, "GeckoRemoteManager"

    .line 76
    .line 77
    const-string v0, "Fail to report remote DRM bridge disconnection"

    .line 78
    .line 79
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    .line 81
    .line 82
    :cond_2
    :goto_0
    monitor-exit p0

    .line 83
    return-void

    .line 84
    :goto_1
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 85
    throw p1
.end method

.method public final binderDied()V
    .locals 6

    .line 1
    const-string v0, "GeckoRemoteManager"

    .line 2
    .line 3
    const-string v1, "remote codec is dead"

    .line 4
    .line 5
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    .line 7
    .line 8
    monitor-enter p0

    .line 9
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/c;->l:Lko0;

    .line 10
    .line 11
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 12
    :catch_0
    :goto_0
    :try_start_1
    iget-object v1, v0, Lko0;->a:Lorg/mozilla/gecko/media/c;

    .line 13
    .line 14
    iget-object v1, v1, Lorg/mozilla/gecko/media/c;->k:Lp30;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 15
    .line 16
    if-eqz v1, :cond_0

    .line 17
    .line 18
    const-wide/16 v1, 0x3e8

    .line 19
    .line 20
    :try_start_2
    invoke-virtual {v0, v1, v2}, Ljava/lang/Object;->wait(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 21
    .line 22
    .line 23
    goto :goto_0

    .line 24
    :catchall_0
    move-exception v1

    .line 25
    goto/16 :goto_8

    .line 26
    .line 27
    :cond_0
    :try_start_3
    monitor-exit v0

    .line 28
    monitor-enter p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 29
    :try_start_4
    iget-object v0, p0, Lorg/mozilla/gecko/media/c;->k:Lp30;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 30
    .line 31
    const/4 v1, 0x1

    .line 32
    if-eqz v0, :cond_1

    .line 33
    .line 34
    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 35
    move v0, v1

    .line 36
    goto :goto_1

    .line 37
    :cond_1
    :try_start_6
    iget-object v0, p0, Lorg/mozilla/gecko/media/c;->l:Lko0;

    .line 38
    .line 39
    invoke-static {v0}, Lko0;->a(Lko0;)Z

    .line 40
    .line 41
    .line 42
    move-result v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 43
    :try_start_7
    monitor-exit p0

    .line 44
    :goto_1
    if-eqz v0, :cond_4

    .line 45
    .line 46
    monitor-enter p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 47
    const/4 v0, 0x0

    .line 48
    :try_start_8
    iget-object v2, p0, Lorg/mozilla/gecko/media/c;->c:Ljava/util/LinkedList;

    .line 49
    .line 50
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 51
    .line 52
    .line 53
    move-result-object v2

    .line 54
    move v3, v1

    .line 55
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 56
    .line 57
    .line 58
    move-result v4

    .line 59
    if-eqz v4, :cond_2

    .line 60
    .line 61
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object v4

    .line 65
    check-cast v4, Lorg/mozilla/gecko/media/CodecProxy;

    .line 66
    .line 67
    iget-object v5, p0, Lorg/mozilla/gecko/media/c;->k:Lp30;

    .line 68
    .line 69
    invoke-interface {v5}, Lp30;->n()Ly20;

    .line 70
    .line 71
    .line 72
    move-result-object v5

    .line 73
    invoke-virtual {v4, v5}, Lorg/mozilla/gecko/media/CodecProxy;->d(Ly20;)Z

    .line 74
    .line 75
    .line 76
    move-result v4
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_8} :catch_1
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 77
    and-int/2addr v3, v4

    .line 78
    goto :goto_2

    .line 79
    :catchall_1
    move-exception v0

    .line 80
    goto :goto_3

    .line 81
    :cond_2
    :try_start_9
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 82
    goto :goto_4

    .line 83
    :goto_3
    :try_start_a
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 84
    :try_start_b
    throw v0

    .line 85
    :catch_1
    monitor-exit p0

    .line 86
    move v3, v0

    .line 87
    :goto_4
    if-nez v3, :cond_3

    .line 88
    .line 89
    goto :goto_5

    .line 90
    :cond_3
    move v1, v0

    .line 91
    :cond_4
    :goto_5
    monitor-enter p0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 92
    :try_start_c
    iget-object v0, p0, Lorg/mozilla/gecko/media/c;->c:Ljava/util/LinkedList;

    .line 93
    .line 94
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 95
    .line 96
    .line 97
    move-result-object v0

    .line 98
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 99
    .line 100
    .line 101
    move-result v2

    .line 102
    if-eqz v2, :cond_5

    .line 103
    .line 104
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object v2

    .line 108
    check-cast v2, Lorg/mozilla/gecko/media/CodecProxy;

    .line 109
    .line 110
    iget-object v2, v2, Lorg/mozilla/gecko/media/CodecProxy;->f:Lorg/mozilla/gecko/media/a;

    .line 111
    .line 112
    sget v3, Lorg/mozilla/gecko/media/a;->l:I

    .line 113
    .line 114
    invoke-virtual {v2, v1}, Lorg/mozilla/gecko/media/a;->h(Z)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    .line 115
    .line 116
    .line 117
    goto :goto_6

    .line 118
    :catchall_2
    move-exception v0

    .line 119
    goto :goto_7

    .line 120
    :cond_5
    :try_start_d
    monitor-exit p0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    .line 121
    monitor-exit p0

    .line 122
    return-void

    .line 123
    :goto_7
    :try_start_e
    monitor-exit p0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_2

    .line 124
    :try_start_f
    throw v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    .line 125
    :catchall_3
    move-exception v0

    .line 126
    :try_start_10
    monitor-exit p0
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_3

    .line 127
    :try_start_11
    throw v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_4

    .line 128
    :goto_8
    :try_start_12
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_0

    .line 129
    :try_start_13
    throw v1

    .line 130
    :catchall_4
    move-exception v0

    .line 131
    monitor-exit p0
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_4

    .line 132
    throw v0
.end method

.method public final c(Lorg/mozilla/gecko/media/CodecProxy;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/gecko/media/c;->k:Lp30;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    goto :goto_2

    .line 6
    :cond_0
    :try_start_0
    iget-object v0, p1, Lorg/mozilla/gecko/media/CodecProxy;->a:Ly20;

    .line 7
    .line 8
    invoke-interface {v0}, Ly20;->stop()V

    .line 9
    .line 10
    .line 11
    iget-object v0, p1, Lorg/mozilla/gecko/media/CodecProxy;->a:Ly20;

    .line 12
    .line 13
    invoke-interface {v0}, Ly20;->a()V

    .line 14
    .line 15
    .line 16
    const/4 v0, 0x0

    .line 17
    iput-object v0, p1, Lorg/mozilla/gecko/media/CodecProxy;->a:Ly20;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :catch_0
    move-exception v0

    .line 21
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 22
    .line 23
    .line 24
    :goto_0
    monitor-enter p0

    .line 25
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/c;->c:Ljava/util/LinkedList;

    .line 26
    .line 27
    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 31
    if-eqz p1, :cond_2

    .line 32
    .line 33
    :try_start_2
    iget-object p1, p0, Lorg/mozilla/gecko/media/c;->k:Lp30;

    .line 34
    .line 35
    invoke-interface {p1}, Lp30;->s()V

    .line 36
    .line 37
    .line 38
    iget-object p1, p0, Lorg/mozilla/gecko/media/c;->l:Lko0;

    .line 39
    .line 40
    iget-object v0, p0, Lorg/mozilla/gecko/media/c;->c:Ljava/util/LinkedList;

    .line 41
    .line 42
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 43
    .line 44
    .line 45
    move-result v0

    .line 46
    if-eqz v0, :cond_2

    .line 47
    .line 48
    iget-object v0, p0, Lorg/mozilla/gecko/media/c;->j:Ljava/util/LinkedList;

    .line 49
    .line 50
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 51
    .line 52
    .line 53
    move-result v0

    .line 54
    if-nez v0, :cond_1

    .line 55
    .line 56
    goto :goto_1

    .line 57
    :cond_1
    invoke-virtual {p1}, Lko0;->b()V

    .line 58
    .line 59
    .line 60
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 61
    .line 62
    .line 63
    move-result-object v0

    .line 64
    invoke-virtual {v0, p1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 65
    .line 66
    .line 67
    goto :goto_1

    .line 68
    :catchall_0
    move-exception p1

    .line 69
    goto :goto_3

    .line 70
    :catch_1
    :try_start_3
    const-string p1, "GeckoRemoteManager"

    .line 71
    .line 72
    const-string v0, "fail to report remote codec disconnection"

    .line 73
    .line 74
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    .line 76
    .line 77
    :cond_2
    :goto_1
    monitor-exit p0

    .line 78
    :goto_2
    return-void

    .line 79
    :goto_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 80
    throw p1
.end method
