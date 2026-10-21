.class public final synthetic La21;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Ljava/lang/Object;

.field public final synthetic k:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, La21;->c:I

    .line 2
    .line 3
    iput-object p2, p0, La21;->j:Ljava/lang/Object;

    .line 4
    .line 5
    iput-object p3, p0, La21;->k:Ljava/lang/Object;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 1
    iget v0, p0, La21;->c:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, La21;->j:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, Lqz0;

    .line 9
    .line 10
    iget-object p0, p0, La21;->k:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast p0, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 13
    .line 14
    monitor-enter v0

    .line 15
    :try_start_0
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    if-eqz p0, :cond_0

    .line 20
    .line 21
    iget-object p0, v0, Lqz0;->k:Ljava/lang/Object;

    .line 22
    .line 23
    check-cast p0, Landroid/os/PowerManager$WakeLock;

    .line 24
    .line 25
    if-eqz p0, :cond_0

    .line 26
    .line 27
    invoke-virtual {p0}, Landroid/os/PowerManager$WakeLock;->release()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 28
    .line 29
    .line 30
    goto :goto_0

    .line 31
    :catchall_0
    move-exception p0

    .line 32
    goto :goto_1

    .line 33
    :cond_0
    :goto_0
    monitor-exit v0

    .line 34
    return-void

    .line 35
    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 36
    throw p0

    .line 37
    :pswitch_0
    iget-object v0, p0, La21;->j:Ljava/lang/Object;

    .line 38
    .line 39
    check-cast v0, Lr31;

    .line 40
    .line 41
    iget-object p0, p0, La21;->k:Ljava/lang/Object;

    .line 42
    .line 43
    check-cast p0, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 44
    .line 45
    iget-object v0, v0, Lr31;->c:Ljava/lang/Object;

    .line 46
    .line 47
    check-cast v0, Lqz0;

    .line 48
    .line 49
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 50
    .line 51
    .line 52
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 53
    .line 54
    .line 55
    move-result v1

    .line 56
    if-eqz v1, :cond_1

    .line 57
    .line 58
    new-instance v1, Ljava/lang/Thread;

    .line 59
    .line 60
    new-instance v2, La21;

    .line 61
    .line 62
    const/4 v3, 0x2

    .line 63
    invoke-direct {v2, v3, v0, p0}, La21;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 64
    .line 65
    .line 66
    const-string p0, "ExoPlayer:WakeLockManager"

    .line 67
    .line 68
    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 69
    .line 70
    .line 71
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 72
    .line 73
    .line 74
    :cond_1
    return-void

    .line 75
    :pswitch_1
    iget-object v0, p0, La21;->j:Ljava/lang/Object;

    .line 76
    .line 77
    check-cast v0, Lqz0;

    .line 78
    .line 79
    iget-object p0, p0, La21;->k:Ljava/lang/Object;

    .line 80
    .line 81
    check-cast p0, Lhh;

    .line 82
    .line 83
    iget-object v0, v0, Lqz0;->k:Ljava/lang/Object;

    .line 84
    .line 85
    check-cast v0, Lb21;

    .line 86
    .line 87
    sget-object v1, Lb11;->a:Ljava/lang/String;

    .line 88
    .line 89
    check-cast v0, Llu;

    .line 90
    .line 91
    iget-object v0, v0, Llu;->c:Lqu;

    .line 92
    .line 93
    iget-object v0, v0, Lqu;->F:Lm5;

    .line 94
    .line 95
    invoke-static {v0, p0}, Lm5;->a(Lm5;Lhh;)V

    .line 96
    .line 97
    .line 98
    return-void

    .line 99
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
