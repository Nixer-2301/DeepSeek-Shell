.class public final Lg00;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/os/Handler$Callback;


# static fields
.field public static final w:Lcom/google/android/gms/common/api/Status;

.field public static final x:Lcom/google/android/gms/common/api/Status;

.field public static final y:Ljava/lang/Object;

.field public static z:Lg00;


# instance fields
.field public c:J

.field public j:Z

.field public k:Lbx0;

.field public l:Ljv;

.field public final m:Landroid/content/Context;

.field public final n:Lc00;

.field public final o:Lqz0;

.field public final p:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final q:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final r:Ljava/util/concurrent/ConcurrentHashMap;

.field public final s:Le7;

.field public final t:Le7;

.field public final u:Lt71;

.field public volatile v:Z


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    new-instance v0, Lcom/google/android/gms/common/api/Status;

    .line 2
    .line 3
    const/4 v1, 0x4

    .line 4
    const-string v2, "Sign-out occurred while this API call was in progress."

    .line 5
    .line 6
    const/4 v3, 0x0

    .line 7
    invoke-direct {v0, v1, v2, v3, v3}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Lyi;)V

    .line 8
    .line 9
    .line 10
    sput-object v0, Lg00;->w:Lcom/google/android/gms/common/api/Status;

    .line 11
    .line 12
    new-instance v0, Lcom/google/android/gms/common/api/Status;

    .line 13
    .line 14
    const-string v2, "The user must be signed in to make this API call."

    .line 15
    .line 16
    invoke-direct {v0, v1, v2, v3, v3}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Lyi;)V

    .line 17
    .line 18
    .line 19
    sput-object v0, Lg00;->x:Lcom/google/android/gms/common/api/Status;

    .line 20
    .line 21
    new-instance v0, Ljava/lang/Object;

    .line 22
    .line 23
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 24
    .line 25
    .line 26
    sput-object v0, Lg00;->y:Ljava/lang/Object;

    .line 27
    .line 28
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;)V
    .locals 6

    .line 1
    sget-object v0, Lc00;->d:Lc00;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    const-wide/16 v1, 0x2710

    .line 7
    .line 8
    iput-wide v1, p0, Lg00;->c:J

    .line 9
    .line 10
    const/4 v1, 0x0

    .line 11
    iput-boolean v1, p0, Lg00;->j:Z

    .line 12
    .line 13
    new-instance v2, Ljava/util/concurrent/atomic/AtomicInteger;

    .line 14
    .line 15
    const/4 v3, 0x1

    .line 16
    invoke-direct {v2, v3}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 17
    .line 18
    .line 19
    iput-object v2, p0, Lg00;->p:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 20
    .line 21
    new-instance v2, Ljava/util/concurrent/atomic/AtomicInteger;

    .line 22
    .line 23
    invoke-direct {v2, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 24
    .line 25
    .line 26
    iput-object v2, p0, Lg00;->q:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 27
    .line 28
    new-instance v2, Ljava/util/concurrent/ConcurrentHashMap;

    .line 29
    .line 30
    const/4 v4, 0x5

    .line 31
    const/high16 v5, 0x3f400000    # 0.75f

    .line 32
    .line 33
    invoke-direct {v2, v4, v5, v3}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(IFI)V

    .line 34
    .line 35
    .line 36
    iput-object v2, p0, Lg00;->r:Ljava/util/concurrent/ConcurrentHashMap;

    .line 37
    .line 38
    new-instance v2, Le7;

    .line 39
    .line 40
    invoke-direct {v2, v1}, Le7;-><init>(I)V

    .line 41
    .line 42
    .line 43
    iput-object v2, p0, Lg00;->s:Le7;

    .line 44
    .line 45
    new-instance v2, Le7;

    .line 46
    .line 47
    invoke-direct {v2, v1}, Le7;-><init>(I)V

    .line 48
    .line 49
    .line 50
    iput-object v2, p0, Lg00;->t:Le7;

    .line 51
    .line 52
    iput-boolean v3, p0, Lg00;->v:Z

    .line 53
    .line 54
    iput-object p1, p0, Lg00;->m:Landroid/content/Context;

    .line 55
    .line 56
    new-instance v2, Lt71;

    .line 57
    .line 58
    invoke-direct {v2, p2, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    .line 59
    .line 60
    .line 61
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 62
    .line 63
    .line 64
    iput-object v2, p0, Lg00;->u:Lt71;

    .line 65
    .line 66
    iput-object v0, p0, Lg00;->n:Lc00;

    .line 67
    .line 68
    new-instance p2, Lqz0;

    .line 69
    .line 70
    const/16 v0, 0x8

    .line 71
    .line 72
    invoke-direct {p2, v0}, Lqz0;-><init>(I)V

    .line 73
    .line 74
    .line 75
    iput-object p2, p0, Lg00;->o:Lqz0;

    .line 76
    .line 77
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 78
    .line 79
    .line 80
    move-result-object p1

    .line 81
    sget-object p2, Lc02;->d:Ljava/lang/Boolean;

    .line 82
    .line 83
    if-nez p2, :cond_0

    .line 84
    .line 85
    const-string p2, "android.hardware.type.automotive"

    .line 86
    .line 87
    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    .line 88
    .line 89
    .line 90
    move-result p1

    .line 91
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 92
    .line 93
    .line 94
    move-result-object p1

    .line 95
    sput-object p1, Lc02;->d:Ljava/lang/Boolean;

    .line 96
    .line 97
    :cond_0
    sget-object p1, Lc02;->d:Ljava/lang/Boolean;

    .line 98
    .line 99
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 100
    .line 101
    .line 102
    move-result p1

    .line 103
    if-eqz p1, :cond_1

    .line 104
    .line 105
    iput-boolean v1, p0, Lg00;->v:Z

    .line 106
    .line 107
    :cond_1
    const/4 p0, 0x6

    .line 108
    invoke-virtual {v2, p0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    .line 109
    .line 110
    .line 111
    move-result-object p0

    .line 112
    invoke-virtual {v2, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 113
    .line 114
    .line 115
    return-void
.end method

.method public static c(Ln4;Lyi;)Lcom/google/android/gms/common/api/Status;
    .locals 5

    .line 1
    new-instance v0, Lcom/google/android/gms/common/api/Status;

    .line 2
    .line 3
    iget-object p0, p0, Ln4;->b:Lm5;

    .line 4
    .line 5
    iget-object p0, p0, Lm5;->k:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Ljava/lang/String;

    .line 8
    .line 9
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 18
    .line 19
    .line 20
    move-result v2

    .line 21
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 22
    .line 23
    .line 24
    move-result v3

    .line 25
    new-instance v4, Ljava/lang/StringBuilder;

    .line 26
    .line 27
    add-int/lit8 v2, v2, 0x3f

    .line 28
    .line 29
    add-int/2addr v2, v3

    .line 30
    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 31
    .line 32
    .line 33
    const-string v2, "API: "

    .line 34
    .line 35
    const-string v3, " is not available on this device. Connection failed with: "

    .line 36
    .line 37
    invoke-static {v4, v2, p0, v3, v1}, Lyh;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    const/16 v1, 0x11

    .line 42
    .line 43
    iget-object v2, p1, Lyi;->k:Landroid/app/PendingIntent;

    .line 44
    .line 45
    invoke-direct {v0, v1, p0, v2, p1}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Lyi;)V

    .line 46
    .line 47
    .line 48
    return-object v0
.end method

.method public static d(Landroid/content/Context;)Lg00;
    .locals 5

    .line 1
    sget-object v0, Lg00;->y:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Lg00;->z:Lg00;

    .line 5
    .line 6
    if-nez v1, :cond_1

    .line 7
    .line 8
    sget-object v1, Lvr2;->g:Ljava/lang/Object;

    .line 9
    .line 10
    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 11
    :try_start_1
    sget-object v2, Lvr2;->i:Landroid/os/HandlerThread;

    .line 12
    .line 13
    if-eqz v2, :cond_0

    .line 14
    .line 15
    monitor-exit v1

    .line 16
    goto :goto_0

    .line 17
    :catchall_0
    move-exception p0

    .line 18
    goto :goto_1

    .line 19
    :cond_0
    new-instance v2, Landroid/os/HandlerThread;

    .line 20
    .line 21
    const-string v3, "GoogleApiHandler"

    .line 22
    .line 23
    const/16 v4, 0x9

    .line 24
    .line 25
    invoke-direct {v2, v3, v4}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 26
    .line 27
    .line 28
    sput-object v2, Lvr2;->i:Landroid/os/HandlerThread;

    .line 29
    .line 30
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 31
    .line 32
    .line 33
    sget-object v2, Lvr2;->i:Landroid/os/HandlerThread;

    .line 34
    .line 35
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 36
    :goto_0
    :try_start_2
    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    new-instance v2, Lg00;

    .line 41
    .line 42
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    sget-object v3, Lc00;->c:Ljava/lang/Object;

    .line 47
    .line 48
    invoke-direct {v2, p0, v1}, Lg00;-><init>(Landroid/content/Context;Landroid/os/Looper;)V

    .line 49
    .line 50
    .line 51
    sput-object v2, Lg00;->z:Lg00;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 52
    .line 53
    goto :goto_2

    .line 54
    :catchall_1
    move-exception p0

    .line 55
    goto :goto_3

    .line 56
    :goto_1
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 57
    :try_start_4
    throw p0

    .line 58
    :cond_1
    :goto_2
    sget-object p0, Lg00;->z:Lg00;

    .line 59
    .line 60
    monitor-exit v0

    .line 61
    return-object p0

    .line 62
    :goto_3
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 63
    throw p0
.end method


# virtual methods
.method public final a(Lb00;)Lr61;
    .locals 3

    .line 1
    iget-object v0, p1, Lb00;->f:Ln4;

    .line 2
    .line 3
    iget-object v1, p0, Lg00;->r:Ljava/util/concurrent/ConcurrentHashMap;

    .line 4
    .line 5
    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v2

    .line 9
    check-cast v2, Lr61;

    .line 10
    .line 11
    if-nez v2, :cond_0

    .line 12
    .line 13
    new-instance v2, Lr61;

    .line 14
    .line 15
    invoke-direct {v2, p0, p1}, Lr61;-><init>(Lg00;Lb00;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {v1, v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    :cond_0
    iget-object p1, v2, Lr61;->j:Lzz;

    .line 22
    .line 23
    invoke-virtual {p1}, Ltc;->n()Z

    .line 24
    .line 25
    .line 26
    move-result p1

    .line 27
    if-eqz p1, :cond_1

    .line 28
    .line 29
    iget-object p0, p0, Lg00;->t:Le7;

    .line 30
    .line 31
    invoke-virtual {p0, v0}, Le7;->add(Ljava/lang/Object;)Z

    .line 32
    .line 33
    .line 34
    :cond_1
    invoke-virtual {v2}, Lr61;->r()V

    .line 35
    .line 36
    .line 37
    return-object v2
.end method

.method public final b(Lyw0;ILb00;)V
    .locals 9

    .line 1
    if-eqz p2, :cond_6

    .line 2
    .line 3
    iget-object v3, p3, Lb00;->f:Ln4;

    .line 4
    .line 5
    invoke-virtual {p0}, Lg00;->e()Z

    .line 6
    .line 7
    .line 8
    move-result p3

    .line 9
    const/4 v8, 0x1

    .line 10
    if-nez p3, :cond_0

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_0
    invoke-static {}, Lup0;->A()Lup0;

    .line 14
    .line 15
    .line 16
    move-result-object p3

    .line 17
    iget-object p3, p3, Lup0;->j:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast p3, Lvp0;

    .line 20
    .line 21
    if-eqz p3, :cond_2

    .line 22
    .line 23
    iget-boolean v0, p3, Lvp0;->j:Z

    .line 24
    .line 25
    if-eqz v0, :cond_1

    .line 26
    .line 27
    iget-boolean p3, p3, Lvp0;->k:Z

    .line 28
    .line 29
    iget-object v0, p0, Lg00;->r:Ljava/util/concurrent/ConcurrentHashMap;

    .line 30
    .line 31
    invoke-virtual {v0, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    check-cast v0, Lr61;

    .line 36
    .line 37
    if-eqz v0, :cond_3

    .line 38
    .line 39
    iget-object v1, v0, Lr61;->j:Lzz;

    .line 40
    .line 41
    instance-of v2, v1, Ltc;

    .line 42
    .line 43
    if-eqz v2, :cond_1

    .line 44
    .line 45
    check-cast v1, Ltc;

    .line 46
    .line 47
    iget-object v2, v1, Ltc;->v:Lee2;

    .line 48
    .line 49
    if-eqz v2, :cond_3

    .line 50
    .line 51
    invoke-virtual {v1}, Ltc;->m()Z

    .line 52
    .line 53
    .line 54
    move-result v2

    .line 55
    if-nez v2, :cond_3

    .line 56
    .line 57
    invoke-static {v0, v1, p2}, Lw61;->a(Lr61;Ltc;I)Lzi;

    .line 58
    .line 59
    .line 60
    move-result-object p3

    .line 61
    if-eqz p3, :cond_1

    .line 62
    .line 63
    iget v1, v0, Lr61;->t:I

    .line 64
    .line 65
    add-int/2addr v1, v8

    .line 66
    iput v1, v0, Lr61;->t:I

    .line 67
    .line 68
    iget-boolean p3, p3, Lzi;->k:Z

    .line 69
    .line 70
    goto :goto_1

    .line 71
    :cond_1
    :goto_0
    const/4 p2, 0x0

    .line 72
    move-object v1, p0

    .line 73
    goto :goto_3

    .line 74
    :cond_2
    move p3, v8

    .line 75
    :cond_3
    :goto_1
    new-instance v0, Lw61;

    .line 76
    .line 77
    const-wide/16 v1, 0x0

    .line 78
    .line 79
    if-eqz p3, :cond_4

    .line 80
    .line 81
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 82
    .line 83
    .line 84
    move-result-wide v4

    .line 85
    goto :goto_2

    .line 86
    :cond_4
    move-wide v4, v1

    .line 87
    :goto_2
    if-eqz p3, :cond_5

    .line 88
    .line 89
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 90
    .line 91
    .line 92
    move-result-wide v1

    .line 93
    :cond_5
    move-wide v6, v1

    .line 94
    move-object v1, p0

    .line 95
    move v2, p2

    .line 96
    invoke-direct/range {v0 .. v7}, Lw61;-><init>(Lg00;ILn4;JJ)V

    .line 97
    .line 98
    .line 99
    move-object p2, v0

    .line 100
    :goto_3
    if-eqz p2, :cond_6

    .line 101
    .line 102
    iget-object p0, p1, Lyw0;->a:Lwz2;

    .line 103
    .line 104
    iget-object p1, v1, Lg00;->u:Lt71;

    .line 105
    .line 106
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    new-instance p3, Ldp0;

    .line 110
    .line 111
    invoke-direct {p3, p1, v8}, Ldp0;-><init>(Landroid/os/Handler;I)V

    .line 112
    .line 113
    .line 114
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 115
    .line 116
    .line 117
    new-instance p1, Ll92;

    .line 118
    .line 119
    invoke-direct {p1, p3, p2}, Ll92;-><init>(Ljava/util/concurrent/Executor;Lii0;)V

    .line 120
    .line 121
    .line 122
    iget-object p2, p0, Lwz2;->b:Ln7;

    .line 123
    .line 124
    invoke-virtual {p2, p1}, Ln7;->c(Ltr2;)V

    .line 125
    .line 126
    .line 127
    invoke-virtual {p0}, Lwz2;->m()V

    .line 128
    .line 129
    .line 130
    :cond_6
    return-void
.end method

.method public final e()Z
    .locals 2

    .line 1
    iget-boolean v0, p0, Lg00;->j:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    invoke-static {}, Lup0;->A()Lup0;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    iget-object v0, v0, Lup0;->j:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast v0, Lvp0;

    .line 13
    .line 14
    if-eqz v0, :cond_1

    .line 15
    .line 16
    iget-boolean v0, v0, Lvp0;->j:Z

    .line 17
    .line 18
    if-eqz v0, :cond_2

    .line 19
    .line 20
    :cond_1
    iget-object p0, p0, Lg00;->o:Lqz0;

    .line 21
    .line 22
    iget-object p0, p0, Lqz0;->j:Ljava/lang/Object;

    .line 23
    .line 24
    check-cast p0, Landroid/util/SparseIntArray;

    .line 25
    .line 26
    monitor-enter p0

    .line 27
    const/4 v0, -0x1

    .line 28
    const v1, 0xc1fa340

    .line 29
    .line 30
    .line 31
    :try_start_0
    invoke-virtual {p0, v1, v0}, Landroid/util/SparseIntArray;->get(II)I

    .line 32
    .line 33
    .line 34
    move-result v1

    .line 35
    monitor-exit p0

    .line 36
    if-eq v1, v0, :cond_3

    .line 37
    .line 38
    if-nez v1, :cond_2

    .line 39
    .line 40
    goto :goto_1

    .line 41
    :cond_2
    :goto_0
    const/4 p0, 0x0

    .line 42
    return p0

    .line 43
    :cond_3
    :goto_1
    const/4 p0, 0x1

    .line 44
    return p0

    .line 45
    :catchall_0
    move-exception v0

    .line 46
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 47
    throw v0
.end method

.method public final f(Lyi;I)Z
    .locals 6

    .line 1
    iget-object v0, p0, Lg00;->n:Lc00;

    .line 2
    .line 3
    iget-object p0, p0, Lg00;->m:Landroid/content/Context;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    const-class v1, Lm50;

    .line 9
    .line 10
    monitor-enter v1

    .line 11
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    sget-object v3, Lm50;->a:Landroid/content/Context;

    .line 16
    .line 17
    const/4 v4, 0x0

    .line 18
    if-eqz v3, :cond_1

    .line 19
    .line 20
    sget-object v5, Lm50;->b:Ljava/lang/Boolean;

    .line 21
    .line 22
    if-eqz v5, :cond_1

    .line 23
    .line 24
    if-eq v3, v2, :cond_0

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    .line 28
    .line 29
    .line 30
    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 31
    monitor-exit v1

    .line 32
    goto :goto_1

    .line 33
    :catchall_0
    move-exception p0

    .line 34
    goto :goto_6

    .line 35
    :cond_1
    :goto_0
    :try_start_1
    sput-object v4, Lm50;->b:Ljava/lang/Boolean;

    .line 36
    .line 37
    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 38
    .line 39
    .line 40
    move-result-object v3

    .line 41
    invoke-virtual {v3}, Landroid/content/pm/PackageManager;->isInstantApp()Z

    .line 42
    .line 43
    .line 44
    move-result v3

    .line 45
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 46
    .line 47
    .line 48
    move-result-object v5

    .line 49
    sput-object v5, Lm50;->b:Ljava/lang/Boolean;

    .line 50
    .line 51
    sput-object v2, Lm50;->a:Landroid/content/Context;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 52
    .line 53
    monitor-exit v1

    .line 54
    move v2, v3

    .line 55
    :goto_1
    const/4 v1, 0x0

    .line 56
    if-eqz v2, :cond_2

    .line 57
    .line 58
    goto :goto_5

    .line 59
    :cond_2
    iget v2, p1, Lyi;->j:I

    .line 60
    .line 61
    const/4 v3, 0x1

    .line 62
    if-eqz v2, :cond_3

    .line 63
    .line 64
    iget-object v5, p1, Lyi;->k:Landroid/app/PendingIntent;

    .line 65
    .line 66
    if-eqz v5, :cond_3

    .line 67
    .line 68
    move v5, v3

    .line 69
    goto :goto_2

    .line 70
    :cond_3
    move v5, v1

    .line 71
    :goto_2
    if-eqz v5, :cond_4

    .line 72
    .line 73
    iget-object v2, p1, Lyi;->k:Landroid/app/PendingIntent;

    .line 74
    .line 75
    goto :goto_4

    .line 76
    :cond_4
    invoke-virtual {v0, v2, p0, v4}, Ld00;->a(ILandroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    .line 77
    .line 78
    .line 79
    move-result-object v2

    .line 80
    if-nez v2, :cond_5

    .line 81
    .line 82
    goto :goto_3

    .line 83
    :cond_5
    const/high16 v4, 0xc000000

    .line 84
    .line 85
    invoke-static {p0, v1, v2, v4}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 86
    .line 87
    .line 88
    move-result-object v4

    .line 89
    :goto_3
    move-object v2, v4

    .line 90
    :goto_4
    if-eqz v2, :cond_6

    .line 91
    .line 92
    iget p1, p1, Lyi;->j:I

    .line 93
    .line 94
    sget v4, Lcom/google/android/gms/common/api/GoogleApiActivity;->j:I

    .line 95
    .line 96
    const-class v4, Lcom/google/android/gms/common/api/GoogleApiActivity;

    .line 97
    .line 98
    new-instance v5, Landroid/content/Intent;

    .line 99
    .line 100
    invoke-direct {v5, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 101
    .line 102
    .line 103
    const-string v4, "pending_intent"

    .line 104
    .line 105
    invoke-virtual {v5, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 106
    .line 107
    .line 108
    const-string v2, "failing_client_id"

    .line 109
    .line 110
    invoke-virtual {v5, v2, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 111
    .line 112
    .line 113
    const-string p2, "notify_manager"

    .line 114
    .line 115
    invoke-virtual {v5, p2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 116
    .line 117
    .line 118
    sget p2, Lp71;->a:I

    .line 119
    .line 120
    const/high16 v2, 0x8000000

    .line 121
    .line 122
    or-int/2addr p2, v2

    .line 123
    invoke-static {p0, v1, v5, p2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 124
    .line 125
    .line 126
    move-result-object p2

    .line 127
    invoke-virtual {v0, p0, p1, p2}, Lc00;->f(Landroid/content/Context;ILandroid/app/PendingIntent;)V

    .line 128
    .line 129
    .line 130
    return v3

    .line 131
    :cond_6
    :goto_5
    return v1

    .line 132
    :goto_6
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 133
    throw p0
.end method

.method public final g(Lyi;I)V
    .locals 2

    .line 1
    invoke-virtual {p0, p1, p2}, Lg00;->f(Lyi;I)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    const/4 v0, 0x5

    .line 8
    const/4 v1, 0x0

    .line 9
    iget-object p0, p0, Lg00;->u:Lt71;

    .line 10
    .line 11
    invoke-virtual {p0, v0, p2, v1, p1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 16
    .line 17
    .line 18
    :cond_0
    return-void
.end method

.method public final handleMessage(Landroid/os/Message;)Z
    .locals 11

    .line 1
    iget v0, p1, Landroid/os/Message;->what:I

    .line 2
    .line 3
    const-wide/32 v1, 0x493e0

    .line 4
    .line 5
    .line 6
    const/16 v3, 0x11

    .line 7
    .line 8
    const/4 v4, 0x0

    .line 9
    const/4 v5, 0x0

    .line 10
    const/4 v6, 0x1

    .line 11
    packed-switch v0, :pswitch_data_0

    .line 12
    .line 13
    .line 14
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 19
    .line 20
    .line 21
    move-result p0

    .line 22
    new-instance p1, Ljava/lang/StringBuilder;

    .line 23
    .line 24
    add-int/lit8 p0, p0, 0x14

    .line 25
    .line 26
    invoke-direct {p1, p0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 27
    .line 28
    .line 29
    const-string p0, "Unknown message id: "

    .line 30
    .line 31
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    .line 33
    .line 34
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 35
    .line 36
    .line 37
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    const-string p1, "GoogleApiManager"

    .line 42
    .line 43
    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    .line 45
    .line 46
    return v4

    .line 47
    :pswitch_0
    iput-boolean v4, p0, Lg00;->j:Z

    .line 48
    .line 49
    return v6

    .line 50
    :pswitch_1
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 51
    .line 52
    check-cast p1, Lx61;

    .line 53
    .line 54
    iget-wide v0, p1, Lx61;->c:J

    .line 55
    .line 56
    const-wide/16 v7, 0x0

    .line 57
    .line 58
    cmp-long v2, v0, v7

    .line 59
    .line 60
    if-nez v2, :cond_1

    .line 61
    .line 62
    new-instance v0, Lbx0;

    .line 63
    .line 64
    iget v1, p1, Lx61;->b:I

    .line 65
    .line 66
    iget-object p1, p1, Lx61;->a:Llf0;

    .line 67
    .line 68
    filled-new-array {p1}, [Llf0;

    .line 69
    .line 70
    .line 71
    move-result-object p1

    .line 72
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 73
    .line 74
    .line 75
    move-result-object p1

    .line 76
    invoke-direct {v0, p1, v1}, Lbx0;-><init>(Ljava/util/List;I)V

    .line 77
    .line 78
    .line 79
    iget-object p1, p0, Lg00;->l:Ljv;

    .line 80
    .line 81
    if-nez p1, :cond_0

    .line 82
    .line 83
    iget-object p1, p0, Lg00;->m:Landroid/content/Context;

    .line 84
    .line 85
    sget-object v1, Lcx0;->c:Lcx0;

    .line 86
    .line 87
    new-instance v2, Ljv;

    .line 88
    .line 89
    sget-object v3, Ljv;->l:Lm5;

    .line 90
    .line 91
    sget-object v4, La00;->c:La00;

    .line 92
    .line 93
    invoke-direct {v2, p1, v3, v1, v4}, Lb00;-><init>(Landroid/content/Context;Lm5;Lg4;La00;)V

    .line 94
    .line 95
    .line 96
    iput-object v2, p0, Lg00;->l:Ljv;

    .line 97
    .line 98
    :cond_0
    iget-object p0, p0, Lg00;->l:Ljv;

    .line 99
    .line 100
    invoke-virtual {p0, v0}, Ljv;->c(Lbx0;)Lwz2;

    .line 101
    .line 102
    .line 103
    return v6

    .line 104
    :cond_1
    iget-object v2, p0, Lg00;->k:Lbx0;

    .line 105
    .line 106
    if-eqz v2, :cond_8

    .line 107
    .line 108
    iget-object v4, v2, Lbx0;->j:Ljava/util/List;

    .line 109
    .line 110
    iget v2, v2, Lbx0;->c:I

    .line 111
    .line 112
    iget v7, p1, Lx61;->b:I

    .line 113
    .line 114
    if-ne v2, v7, :cond_4

    .line 115
    .line 116
    if-eqz v4, :cond_2

    .line 117
    .line 118
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 119
    .line 120
    .line 121
    move-result v2

    .line 122
    iget v4, p1, Lx61;->d:I

    .line 123
    .line 124
    if-lt v2, v4, :cond_2

    .line 125
    .line 126
    goto :goto_0

    .line 127
    :cond_2
    iget-object v2, p0, Lg00;->k:Lbx0;

    .line 128
    .line 129
    iget-object v4, p1, Lx61;->a:Llf0;

    .line 130
    .line 131
    iget-object v5, v2, Lbx0;->j:Ljava/util/List;

    .line 132
    .line 133
    if-nez v5, :cond_3

    .line 134
    .line 135
    new-instance v5, Ljava/util/ArrayList;

    .line 136
    .line 137
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 138
    .line 139
    .line 140
    iput-object v5, v2, Lbx0;->j:Ljava/util/List;

    .line 141
    .line 142
    :cond_3
    iget-object v2, v2, Lbx0;->j:Ljava/util/List;

    .line 143
    .line 144
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 145
    .line 146
    .line 147
    goto :goto_1

    .line 148
    :cond_4
    :goto_0
    iget-object v2, p0, Lg00;->u:Lt71;

    .line 149
    .line 150
    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeMessages(I)V

    .line 151
    .line 152
    .line 153
    iget-object v2, p0, Lg00;->k:Lbx0;

    .line 154
    .line 155
    if-eqz v2, :cond_8

    .line 156
    .line 157
    iget v4, v2, Lbx0;->c:I

    .line 158
    .line 159
    if-gtz v4, :cond_5

    .line 160
    .line 161
    invoke-virtual {p0}, Lg00;->e()Z

    .line 162
    .line 163
    .line 164
    move-result v4

    .line 165
    if-eqz v4, :cond_7

    .line 166
    .line 167
    :cond_5
    iget-object v4, p0, Lg00;->l:Ljv;

    .line 168
    .line 169
    if-nez v4, :cond_6

    .line 170
    .line 171
    iget-object v4, p0, Lg00;->m:Landroid/content/Context;

    .line 172
    .line 173
    sget-object v7, Lcx0;->c:Lcx0;

    .line 174
    .line 175
    new-instance v8, Ljv;

    .line 176
    .line 177
    sget-object v9, Ljv;->l:Lm5;

    .line 178
    .line 179
    sget-object v10, La00;->c:La00;

    .line 180
    .line 181
    invoke-direct {v8, v4, v9, v7, v10}, Lb00;-><init>(Landroid/content/Context;Lm5;Lg4;La00;)V

    .line 182
    .line 183
    .line 184
    iput-object v8, p0, Lg00;->l:Ljv;

    .line 185
    .line 186
    :cond_6
    iget-object v4, p0, Lg00;->l:Ljv;

    .line 187
    .line 188
    invoke-virtual {v4, v2}, Ljv;->c(Lbx0;)Lwz2;

    .line 189
    .line 190
    .line 191
    :cond_7
    iput-object v5, p0, Lg00;->k:Lbx0;

    .line 192
    .line 193
    :cond_8
    :goto_1
    iget-object v2, p0, Lg00;->k:Lbx0;

    .line 194
    .line 195
    if-nez v2, :cond_22

    .line 196
    .line 197
    new-instance v2, Ljava/util/ArrayList;

    .line 198
    .line 199
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 200
    .line 201
    .line 202
    iget-object v4, p1, Lx61;->a:Llf0;

    .line 203
    .line 204
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 205
    .line 206
    .line 207
    new-instance v4, Lbx0;

    .line 208
    .line 209
    iget p1, p1, Lx61;->b:I

    .line 210
    .line 211
    invoke-direct {v4, v2, p1}, Lbx0;-><init>(Ljava/util/List;I)V

    .line 212
    .line 213
    .line 214
    iput-object v4, p0, Lg00;->k:Lbx0;

    .line 215
    .line 216
    iget-object p0, p0, Lg00;->u:Lt71;

    .line 217
    .line 218
    invoke-virtual {p0, v3}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    .line 219
    .line 220
    .line 221
    move-result-object p1

    .line 222
    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 223
    .line 224
    .line 225
    return v6

    .line 226
    :pswitch_2
    iget-object p1, p0, Lg00;->k:Lbx0;

    .line 227
    .line 228
    if-eqz p1, :cond_22

    .line 229
    .line 230
    iget v0, p1, Lbx0;->c:I

    .line 231
    .line 232
    if-gtz v0, :cond_9

    .line 233
    .line 234
    invoke-virtual {p0}, Lg00;->e()Z

    .line 235
    .line 236
    .line 237
    move-result v0

    .line 238
    if-eqz v0, :cond_b

    .line 239
    .line 240
    :cond_9
    iget-object v0, p0, Lg00;->l:Ljv;

    .line 241
    .line 242
    if-nez v0, :cond_a

    .line 243
    .line 244
    iget-object v0, p0, Lg00;->m:Landroid/content/Context;

    .line 245
    .line 246
    sget-object v1, Lcx0;->c:Lcx0;

    .line 247
    .line 248
    new-instance v2, Ljv;

    .line 249
    .line 250
    sget-object v3, Ljv;->l:Lm5;

    .line 251
    .line 252
    sget-object v4, La00;->c:La00;

    .line 253
    .line 254
    invoke-direct {v2, v0, v3, v1, v4}, Lb00;-><init>(Landroid/content/Context;Lm5;Lg4;La00;)V

    .line 255
    .line 256
    .line 257
    iput-object v2, p0, Lg00;->l:Ljv;

    .line 258
    .line 259
    :cond_a
    iget-object v0, p0, Lg00;->l:Ljv;

    .line 260
    .line 261
    invoke-virtual {v0, p1}, Ljv;->c(Lbx0;)Lwz2;

    .line 262
    .line 263
    .line 264
    :cond_b
    iput-object v5, p0, Lg00;->k:Lbx0;

    .line 265
    .line 266
    return v6

    .line 267
    :pswitch_3
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 268
    .line 269
    check-cast p1, Ls61;

    .line 270
    .line 271
    iget-object p0, p0, Lg00;->r:Ljava/util/concurrent/ConcurrentHashMap;

    .line 272
    .line 273
    iget-object v0, p1, Ls61;->a:Ln4;

    .line 274
    .line 275
    invoke-virtual {p0, v0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    .line 276
    .line 277
    .line 278
    move-result v0

    .line 279
    if-eqz v0, :cond_22

    .line 280
    .line 281
    iget-object v0, p1, Ls61;->a:Ln4;

    .line 282
    .line 283
    invoke-virtual {p0, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 284
    .line 285
    .line 286
    move-result-object p0

    .line 287
    check-cast p0, Lr61;

    .line 288
    .line 289
    iget-object v0, p0, Lr61;->r:Ljava/util/ArrayList;

    .line 290
    .line 291
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 292
    .line 293
    .line 294
    move-result v0

    .line 295
    if-eqz v0, :cond_22

    .line 296
    .line 297
    iget-object v0, p0, Lr61;->u:Lg00;

    .line 298
    .line 299
    iget-object v1, v0, Lg00;->u:Lt71;

    .line 300
    .line 301
    const/16 v2, 0xf

    .line 302
    .line 303
    invoke-virtual {v1, v2, p1}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 304
    .line 305
    .line 306
    iget-object v0, v0, Lg00;->u:Lt71;

    .line 307
    .line 308
    const/16 v1, 0x10

    .line 309
    .line 310
    invoke-virtual {v0, v1, p1}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 311
    .line 312
    .line 313
    iget-object p1, p1, Ls61;->b:Lhv;

    .line 314
    .line 315
    iget-object v0, p0, Lr61;->c:Ljava/util/LinkedList;

    .line 316
    .line 317
    new-instance v1, Ljava/util/ArrayList;

    .line 318
    .line 319
    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    .line 320
    .line 321
    .line 322
    move-result v2

    .line 323
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 324
    .line 325
    .line 326
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 327
    .line 328
    .line 329
    move-result-object v2

    .line 330
    :cond_c
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 331
    .line 332
    .line 333
    move-result v3

    .line 334
    if-eqz v3, :cond_e

    .line 335
    .line 336
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 337
    .line 338
    .line 339
    move-result-object v3

    .line 340
    check-cast v3, La71;

    .line 341
    .line 342
    if-eqz v3, :cond_c

    .line 343
    .line 344
    invoke-virtual {v3, p0}, La71;->a(Lr61;)[Lhv;

    .line 345
    .line 346
    .line 347
    move-result-object v5

    .line 348
    if-eqz v5, :cond_c

    .line 349
    .line 350
    array-length v7, v5

    .line 351
    move v8, v4

    .line 352
    :goto_3
    if-ge v8, v7, :cond_c

    .line 353
    .line 354
    aget-object v9, v5, v8

    .line 355
    .line 356
    invoke-static {v9, p1}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 357
    .line 358
    .line 359
    move-result v9

    .line 360
    if-eqz v9, :cond_d

    .line 361
    .line 362
    if-ltz v8, :cond_c

    .line 363
    .line 364
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 365
    .line 366
    .line 367
    goto :goto_2

    .line 368
    :cond_d
    add-int/lit8 v8, v8, 0x1

    .line 369
    .line 370
    goto :goto_3

    .line 371
    :cond_e
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 372
    .line 373
    .line 374
    move-result p0

    .line 375
    :goto_4
    if-ge v4, p0, :cond_22

    .line 376
    .line 377
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 378
    .line 379
    .line 380
    move-result-object v2

    .line 381
    check-cast v2, La71;

    .line 382
    .line 383
    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    .line 384
    .line 385
    .line 386
    new-instance v3, Lt01;

    .line 387
    .line 388
    invoke-direct {v3, p1}, Lt01;-><init>(Lhv;)V

    .line 389
    .line 390
    .line 391
    invoke-virtual {v2, v3}, La71;->d(Ljava/lang/Exception;)V

    .line 392
    .line 393
    .line 394
    add-int/lit8 v4, v4, 0x1

    .line 395
    .line 396
    goto :goto_4

    .line 397
    :pswitch_4
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 398
    .line 399
    check-cast p1, Ls61;

    .line 400
    .line 401
    iget-object p0, p0, Lg00;->r:Ljava/util/concurrent/ConcurrentHashMap;

    .line 402
    .line 403
    iget-object v0, p1, Ls61;->a:Ln4;

    .line 404
    .line 405
    invoke-virtual {p0, v0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    .line 406
    .line 407
    .line 408
    move-result v0

    .line 409
    if-eqz v0, :cond_22

    .line 410
    .line 411
    iget-object v0, p1, Ls61;->a:Ln4;

    .line 412
    .line 413
    invoke-virtual {p0, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 414
    .line 415
    .line 416
    move-result-object p0

    .line 417
    check-cast p0, Lr61;

    .line 418
    .line 419
    iget-object v0, p0, Lr61;->r:Ljava/util/ArrayList;

    .line 420
    .line 421
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 422
    .line 423
    .line 424
    move-result p1

    .line 425
    if-nez p1, :cond_f

    .line 426
    .line 427
    goto/16 :goto_10

    .line 428
    .line 429
    :cond_f
    iget-boolean p1, p0, Lr61;->q:Z

    .line 430
    .line 431
    if-nez p1, :cond_22

    .line 432
    .line 433
    iget-object p1, p0, Lr61;->j:Lzz;

    .line 434
    .line 435
    check-cast p1, Ltc;

    .line 436
    .line 437
    invoke-virtual {p1}, Ltc;->l()Z

    .line 438
    .line 439
    .line 440
    move-result p1

    .line 441
    if-nez p1, :cond_10

    .line 442
    .line 443
    invoke-virtual {p0}, Lr61;->r()V

    .line 444
    .line 445
    .line 446
    return v6

    .line 447
    :cond_10
    invoke-virtual {p0}, Lr61;->d()V

    .line 448
    .line 449
    .line 450
    return v6

    .line 451
    :pswitch_5
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 452
    .line 453
    invoke-static {p0}, Lyh;->e(Ljava/lang/Object;)Ljava/lang/ClassCastException;

    .line 454
    .line 455
    .line 456
    move-result-object p0

    .line 457
    throw p0

    .line 458
    :pswitch_6
    iget-object p0, p0, Lg00;->r:Ljava/util/concurrent/ConcurrentHashMap;

    .line 459
    .line 460
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 461
    .line 462
    invoke-virtual {p0, v0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    .line 463
    .line 464
    .line 465
    move-result v0

    .line 466
    if-eqz v0, :cond_22

    .line 467
    .line 468
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 469
    .line 470
    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 471
    .line 472
    .line 473
    move-result-object p0

    .line 474
    check-cast p0, Lr61;

    .line 475
    .line 476
    iget-object p1, p0, Lr61;->u:Lg00;

    .line 477
    .line 478
    iget-object p1, p1, Lg00;->u:Lt71;

    .line 479
    .line 480
    invoke-static {p1}, Lxa2;->c(Landroid/os/Handler;)V

    .line 481
    .line 482
    .line 483
    iget-object p1, p0, Lr61;->j:Lzz;

    .line 484
    .line 485
    move-object v0, p1

    .line 486
    check-cast v0, Ltc;

    .line 487
    .line 488
    invoke-virtual {v0}, Ltc;->l()Z

    .line 489
    .line 490
    .line 491
    move-result v0

    .line 492
    if-eqz v0, :cond_13

    .line 493
    .line 494
    iget-object v0, p0, Lr61;->n:Ljava/util/HashMap;

    .line 495
    .line 496
    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    .line 497
    .line 498
    .line 499
    move-result v0

    .line 500
    if-eqz v0, :cond_13

    .line 501
    .line 502
    iget-object v0, p0, Lr61;->l:Lqz0;

    .line 503
    .line 504
    iget-object v1, v0, Lqz0;->j:Ljava/lang/Object;

    .line 505
    .line 506
    check-cast v1, Ljava/util/Map;

    .line 507
    .line 508
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    .line 509
    .line 510
    .line 511
    move-result v1

    .line 512
    if-eqz v1, :cond_12

    .line 513
    .line 514
    iget-object v0, v0, Lqz0;->k:Ljava/lang/Object;

    .line 515
    .line 516
    check-cast v0, Ljava/util/Map;

    .line 517
    .line 518
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    .line 519
    .line 520
    .line 521
    move-result v0

    .line 522
    if-nez v0, :cond_11

    .line 523
    .line 524
    goto :goto_5

    .line 525
    :cond_11
    const-string p0, "Timing out service connection."

    .line 526
    .line 527
    check-cast p1, Ltc;

    .line 528
    .line 529
    invoke-virtual {p1, p0}, Ltc;->c(Ljava/lang/String;)V

    .line 530
    .line 531
    .line 532
    return v6

    .line 533
    :cond_12
    :goto_5
    invoke-virtual {p0}, Lr61;->j()V

    .line 534
    .line 535
    .line 536
    :cond_13
    return v6

    .line 537
    :pswitch_7
    iget-object p0, p0, Lg00;->r:Ljava/util/concurrent/ConcurrentHashMap;

    .line 538
    .line 539
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 540
    .line 541
    invoke-virtual {p0, v0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    .line 542
    .line 543
    .line 544
    move-result v0

    .line 545
    if-eqz v0, :cond_22

    .line 546
    .line 547
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 548
    .line 549
    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 550
    .line 551
    .line 552
    move-result-object p0

    .line 553
    check-cast p0, Lr61;

    .line 554
    .line 555
    iget-object p1, p0, Lr61;->u:Lg00;

    .line 556
    .line 557
    iget-object v0, p1, Lg00;->u:Lt71;

    .line 558
    .line 559
    invoke-static {v0}, Lxa2;->c(Landroid/os/Handler;)V

    .line 560
    .line 561
    .line 562
    iget-boolean v0, p0, Lr61;->q:Z

    .line 563
    .line 564
    if-eqz v0, :cond_22

    .line 565
    .line 566
    if-eqz v0, :cond_14

    .line 567
    .line 568
    iget-object v0, p0, Lr61;->u:Lg00;

    .line 569
    .line 570
    iget-object v1, p0, Lr61;->k:Ln4;

    .line 571
    .line 572
    iget-object v2, v0, Lg00;->u:Lt71;

    .line 573
    .line 574
    const/16 v3, 0xb

    .line 575
    .line 576
    invoke-virtual {v2, v3, v1}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 577
    .line 578
    .line 579
    iget-object v0, v0, Lg00;->u:Lt71;

    .line 580
    .line 581
    const/16 v2, 0x9

    .line 582
    .line 583
    invoke-virtual {v0, v2, v1}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 584
    .line 585
    .line 586
    iput-boolean v4, p0, Lr61;->q:Z

    .line 587
    .line 588
    :cond_14
    iget-object v0, p1, Lg00;->m:Landroid/content/Context;

    .line 589
    .line 590
    iget-object p1, p1, Lg00;->n:Lc00;

    .line 591
    .line 592
    sget v1, Ld00;->a:I

    .line 593
    .line 594
    invoke-virtual {p1, v0, v1}, Ld00;->b(Landroid/content/Context;I)I

    .line 595
    .line 596
    .line 597
    move-result p1

    .line 598
    const/16 v0, 0x12

    .line 599
    .line 600
    if-ne p1, v0, :cond_15

    .line 601
    .line 602
    const-string p1, "Connection timed out waiting for Google Play services update to complete."

    .line 603
    .line 604
    new-instance v0, Lcom/google/android/gms/common/api/Status;

    .line 605
    .line 606
    const/16 v1, 0x15

    .line 607
    .line 608
    invoke-direct {v0, v1, p1, v5, v5}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Lyi;)V

    .line 609
    .line 610
    .line 611
    goto :goto_6

    .line 612
    :cond_15
    const-string p1, "API failed to connect while resuming due to an unknown error."

    .line 613
    .line 614
    new-instance v0, Lcom/google/android/gms/common/api/Status;

    .line 615
    .line 616
    const/16 v1, 0x16

    .line 617
    .line 618
    invoke-direct {v0, v1, p1, v5, v5}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Lyi;)V

    .line 619
    .line 620
    .line 621
    :goto_6
    invoke-virtual {p0, v0}, Lr61;->g(Lcom/google/android/gms/common/api/Status;)V

    .line 622
    .line 623
    .line 624
    iget-object p0, p0, Lr61;->j:Lzz;

    .line 625
    .line 626
    const-string p1, "Timing out connection while resuming."

    .line 627
    .line 628
    check-cast p0, Ltc;

    .line 629
    .line 630
    invoke-virtual {p0, p1}, Ltc;->c(Ljava/lang/String;)V

    .line 631
    .line 632
    .line 633
    return v6

    .line 634
    :pswitch_8
    iget-object p1, p0, Lg00;->t:Le7;

    .line 635
    .line 636
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 637
    .line 638
    .line 639
    new-instance v0, Lz6;

    .line 640
    .line 641
    invoke-direct {v0, p1}, Lz6;-><init>(Le7;)V

    .line 642
    .line 643
    .line 644
    :cond_16
    :goto_7
    invoke-virtual {v0}, Lz6;->hasNext()Z

    .line 645
    .line 646
    .line 647
    move-result v1

    .line 648
    if-eqz v1, :cond_17

    .line 649
    .line 650
    invoke-virtual {v0}, Lz6;->next()Ljava/lang/Object;

    .line 651
    .line 652
    .line 653
    move-result-object v1

    .line 654
    check-cast v1, Ln4;

    .line 655
    .line 656
    iget-object v2, p0, Lg00;->r:Ljava/util/concurrent/ConcurrentHashMap;

    .line 657
    .line 658
    invoke-virtual {v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 659
    .line 660
    .line 661
    move-result-object v1

    .line 662
    check-cast v1, Lr61;

    .line 663
    .line 664
    if-eqz v1, :cond_16

    .line 665
    .line 666
    invoke-virtual {v1}, Lr61;->q()V

    .line 667
    .line 668
    .line 669
    goto :goto_7

    .line 670
    :cond_17
    invoke-virtual {p1}, Le7;->clear()V

    .line 671
    .line 672
    .line 673
    return v6

    .line 674
    :pswitch_9
    iget-object p0, p0, Lg00;->r:Ljava/util/concurrent/ConcurrentHashMap;

    .line 675
    .line 676
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 677
    .line 678
    invoke-virtual {p0, v0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    .line 679
    .line 680
    .line 681
    move-result v0

    .line 682
    if-eqz v0, :cond_22

    .line 683
    .line 684
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 685
    .line 686
    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 687
    .line 688
    .line 689
    move-result-object p0

    .line 690
    check-cast p0, Lr61;

    .line 691
    .line 692
    iget-object p1, p0, Lr61;->u:Lg00;

    .line 693
    .line 694
    iget-object p1, p1, Lg00;->u:Lt71;

    .line 695
    .line 696
    invoke-static {p1}, Lxa2;->c(Landroid/os/Handler;)V

    .line 697
    .line 698
    .line 699
    iget-boolean p1, p0, Lr61;->q:Z

    .line 700
    .line 701
    if-eqz p1, :cond_22

    .line 702
    .line 703
    invoke-virtual {p0}, Lr61;->r()V

    .line 704
    .line 705
    .line 706
    return v6

    .line 707
    :pswitch_a
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 708
    .line 709
    check-cast p1, Lb00;

    .line 710
    .line 711
    invoke-virtual {p0, p1}, Lg00;->a(Lb00;)Lr61;

    .line 712
    .line 713
    .line 714
    return v6

    .line 715
    :pswitch_b
    iget-object p1, p0, Lg00;->m:Landroid/content/Context;

    .line 716
    .line 717
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 718
    .line 719
    .line 720
    move-result-object v0

    .line 721
    instance-of v0, v0, Landroid/app/Application;

    .line 722
    .line 723
    if-eqz v0, :cond_22

    .line 724
    .line 725
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 726
    .line 727
    .line 728
    move-result-object p1

    .line 729
    check-cast p1, Landroid/app/Application;

    .line 730
    .line 731
    sget-object v0, Lcc;->m:Lcc;

    .line 732
    .line 733
    monitor-enter v0

    .line 734
    :try_start_0
    iget-boolean v3, v0, Lcc;->l:Z

    .line 735
    .line 736
    if-nez v3, :cond_18

    .line 737
    .line 738
    invoke-virtual {p1, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 739
    .line 740
    .line 741
    invoke-virtual {p1, v0}, Landroid/app/Application;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    .line 742
    .line 743
    .line 744
    iput-boolean v6, v0, Lcc;->l:Z

    .line 745
    .line 746
    goto :goto_8

    .line 747
    :catchall_0
    move-exception p0

    .line 748
    goto :goto_b

    .line 749
    :cond_18
    :goto_8
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 750
    new-instance p1, Lq61;

    .line 751
    .line 752
    invoke-direct {p1, p0}, Lq61;-><init>(Lg00;)V

    .line 753
    .line 754
    .line 755
    monitor-enter v0

    .line 756
    :try_start_1
    iget-object v3, v0, Lcc;->k:Ljava/util/ArrayList;

    .line 757
    .line 758
    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 759
    .line 760
    .line 761
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 762
    iget-object p1, v0, Lcc;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 763
    .line 764
    iget-object v0, v0, Lcc;->j:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 765
    .line 766
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 767
    .line 768
    .line 769
    move-result v3

    .line 770
    if-nez v3, :cond_1a

    .line 771
    .line 772
    invoke-static {}, Lm4;->q()Z

    .line 773
    .line 774
    .line 775
    move-result v3

    .line 776
    if-nez v3, :cond_19

    .line 777
    .line 778
    new-instance v3, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 779
    .line 780
    invoke-direct {v3}, Landroid/app/ActivityManager$RunningAppProcessInfo;-><init>()V

    .line 781
    .line 782
    .line 783
    invoke-static {v3}, Landroid/app/ActivityManager;->getMyMemoryState(Landroid/app/ActivityManager$RunningAppProcessInfo;)V

    .line 784
    .line 785
    .line 786
    invoke-virtual {v0, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    .line 787
    .line 788
    .line 789
    move-result v0

    .line 790
    if-nez v0, :cond_1a

    .line 791
    .line 792
    iget v0, v3, Landroid/app/ActivityManager$RunningAppProcessInfo;->importance:I

    .line 793
    .line 794
    const/16 v3, 0x64

    .line 795
    .line 796
    if-le v0, v3, :cond_1a

    .line 797
    .line 798
    invoke-virtual {p1, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 799
    .line 800
    .line 801
    goto :goto_9

    .line 802
    :cond_19
    move p1, v6

    .line 803
    goto :goto_a

    .line 804
    :cond_1a
    :goto_9
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 805
    .line 806
    .line 807
    move-result p1

    .line 808
    :goto_a
    if-nez p1, :cond_22

    .line 809
    .line 810
    iput-wide v1, p0, Lg00;->c:J

    .line 811
    .line 812
    return v6

    .line 813
    :catchall_1
    move-exception p0

    .line 814
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 815
    throw p0

    .line 816
    :goto_b
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 817
    throw p0

    .line 818
    :pswitch_c
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 819
    .line 820
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 821
    .line 822
    check-cast p1, Lyi;

    .line 823
    .line 824
    iget-object v1, p0, Lg00;->r:Ljava/util/concurrent/ConcurrentHashMap;

    .line 825
    .line 826
    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    .line 827
    .line 828
    .line 829
    move-result-object v1

    .line 830
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 831
    .line 832
    .line 833
    move-result-object v1

    .line 834
    :cond_1b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 835
    .line 836
    .line 837
    move-result v2

    .line 838
    if-eqz v2, :cond_1c

    .line 839
    .line 840
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 841
    .line 842
    .line 843
    move-result-object v2

    .line 844
    check-cast v2, Lr61;

    .line 845
    .line 846
    iget v4, v2, Lr61;->o:I

    .line 847
    .line 848
    if-ne v4, v0, :cond_1b

    .line 849
    .line 850
    goto :goto_c

    .line 851
    :cond_1c
    move-object v2, v5

    .line 852
    :goto_c
    if-eqz v2, :cond_1e

    .line 853
    .line 854
    iget v0, p1, Lyi;->j:I

    .line 855
    .line 856
    const/16 v1, 0xd

    .line 857
    .line 858
    if-ne v0, v1, :cond_1d

    .line 859
    .line 860
    iget-object p0, p0, Lg00;->n:Lc00;

    .line 861
    .line 862
    new-instance v1, Lcom/google/android/gms/common/api/Status;

    .line 863
    .line 864
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 865
    .line 866
    .line 867
    sget p0, Lh00;->c:I

    .line 868
    .line 869
    invoke-static {v0}, Lyi;->a(I)Ljava/lang/String;

    .line 870
    .line 871
    .line 872
    move-result-object p0

    .line 873
    iget-object p1, p1, Lyi;->l:Ljava/lang/String;

    .line 874
    .line 875
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 876
    .line 877
    .line 878
    move-result v0

    .line 879
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 880
    .line 881
    .line 882
    move-result-object v4

    .line 883
    add-int/lit8 v0, v0, 0x45

    .line 884
    .line 885
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 886
    .line 887
    .line 888
    move-result v4

    .line 889
    new-instance v7, Ljava/lang/StringBuilder;

    .line 890
    .line 891
    add-int/2addr v0, v4

    .line 892
    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 893
    .line 894
    .line 895
    const-string v0, "Error resolution was canceled by the user, original error message: "

    .line 896
    .line 897
    const-string v4, ": "

    .line 898
    .line 899
    invoke-static {v7, v0, p0, v4, p1}, Lyh;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 900
    .line 901
    .line 902
    move-result-object p0

    .line 903
    invoke-direct {v1, v3, p0, v5, v5}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Lyi;)V

    .line 904
    .line 905
    .line 906
    invoke-virtual {v2, v1}, Lr61;->g(Lcom/google/android/gms/common/api/Status;)V

    .line 907
    .line 908
    .line 909
    return v6

    .line 910
    :cond_1d
    iget-object p0, v2, Lr61;->k:Ln4;

    .line 911
    .line 912
    invoke-static {p0, p1}, Lg00;->c(Ln4;Lyi;)Lcom/google/android/gms/common/api/Status;

    .line 913
    .line 914
    .line 915
    move-result-object p0

    .line 916
    invoke-virtual {v2, p0}, Lr61;->g(Lcom/google/android/gms/common/api/Status;)V

    .line 917
    .line 918
    .line 919
    return v6

    .line 920
    :cond_1e
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 921
    .line 922
    .line 923
    move-result-object p0

    .line 924
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 925
    .line 926
    .line 927
    move-result p0

    .line 928
    new-instance p1, Ljava/lang/StringBuilder;

    .line 929
    .line 930
    add-int/lit8 p0, p0, 0x41

    .line 931
    .line 932
    invoke-direct {p1, p0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 933
    .line 934
    .line 935
    const-string p0, "Could not find API instance "

    .line 936
    .line 937
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 938
    .line 939
    .line 940
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 941
    .line 942
    .line 943
    const-string p0, " while trying to fail enqueued calls."

    .line 944
    .line 945
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 946
    .line 947
    .line 948
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 949
    .line 950
    .line 951
    move-result-object p0

    .line 952
    new-instance p1, Ljava/lang/Exception;

    .line 953
    .line 954
    invoke-direct {p1}, Ljava/lang/Exception;-><init>()V

    .line 955
    .line 956
    .line 957
    const-string v0, "GoogleApiManager"

    .line 958
    .line 959
    invoke-static {v0, p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 960
    .line 961
    .line 962
    return v6

    .line 963
    :pswitch_d
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 964
    .line 965
    check-cast p1, Lb71;

    .line 966
    .line 967
    iget-object v0, p0, Lg00;->r:Ljava/util/concurrent/ConcurrentHashMap;

    .line 968
    .line 969
    iget-object v1, p1, Lb71;->c:Lb00;

    .line 970
    .line 971
    iget-object v2, v1, Lb00;->f:Ln4;

    .line 972
    .line 973
    invoke-virtual {v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 974
    .line 975
    .line 976
    move-result-object v0

    .line 977
    check-cast v0, Lr61;

    .line 978
    .line 979
    if-nez v0, :cond_1f

    .line 980
    .line 981
    invoke-virtual {p0, v1}, Lg00;->a(Lb00;)Lr61;

    .line 982
    .line 983
    .line 984
    move-result-object v0

    .line 985
    :cond_1f
    iget-object v1, v0, Lr61;->j:Lzz;

    .line 986
    .line 987
    invoke-virtual {v1}, Ltc;->n()Z

    .line 988
    .line 989
    .line 990
    move-result v1

    .line 991
    if-eqz v1, :cond_20

    .line 992
    .line 993
    iget-object p0, p0, Lg00;->q:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 994
    .line 995
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    .line 996
    .line 997
    .line 998
    move-result p0

    .line 999
    iget v1, p1, Lb71;->b:I

    .line 1000
    .line 1001
    if-eq p0, v1, :cond_20

    .line 1002
    .line 1003
    iget-object p0, p1, Lb71;->a:La71;

    .line 1004
    .line 1005
    sget-object p1, Lg00;->w:Lcom/google/android/gms/common/api/Status;

    .line 1006
    .line 1007
    invoke-virtual {p0, p1}, La71;->c(Lcom/google/android/gms/common/api/Status;)V

    .line 1008
    .line 1009
    .line 1010
    invoke-virtual {v0}, Lr61;->q()V

    .line 1011
    .line 1012
    .line 1013
    return v6

    .line 1014
    :cond_20
    iget-object p0, p1, Lb71;->a:La71;

    .line 1015
    .line 1016
    invoke-virtual {v0, p0}, Lr61;->p(La71;)V

    .line 1017
    .line 1018
    .line 1019
    return v6

    .line 1020
    :pswitch_e
    iget-object p0, p0, Lg00;->r:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1021
    .line 1022
    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    .line 1023
    .line 1024
    .line 1025
    move-result-object p0

    .line 1026
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 1027
    .line 1028
    .line 1029
    move-result-object p0

    .line 1030
    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 1031
    .line 1032
    .line 1033
    move-result p1

    .line 1034
    if-eqz p1, :cond_22

    .line 1035
    .line 1036
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1037
    .line 1038
    .line 1039
    move-result-object p1

    .line 1040
    check-cast p1, Lr61;

    .line 1041
    .line 1042
    iget-object v0, p1, Lr61;->u:Lg00;

    .line 1043
    .line 1044
    iget-object v0, v0, Lg00;->u:Lt71;

    .line 1045
    .line 1046
    invoke-static {v0}, Lxa2;->c(Landroid/os/Handler;)V

    .line 1047
    .line 1048
    .line 1049
    iput-object v5, p1, Lr61;->s:Lyi;

    .line 1050
    .line 1051
    invoke-virtual {p1}, Lr61;->r()V

    .line 1052
    .line 1053
    .line 1054
    goto :goto_d

    .line 1055
    :pswitch_f
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1056
    .line 1057
    invoke-static {p0}, Lyh;->e(Ljava/lang/Object;)Ljava/lang/ClassCastException;

    .line 1058
    .line 1059
    .line 1060
    move-result-object p0

    .line 1061
    throw p0

    .line 1062
    :pswitch_10
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1063
    .line 1064
    check-cast p1, Ljava/lang/Boolean;

    .line 1065
    .line 1066
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 1067
    .line 1068
    .line 1069
    move-result p1

    .line 1070
    if-eq v6, p1, :cond_21

    .line 1071
    .line 1072
    goto :goto_e

    .line 1073
    :cond_21
    const-wide/16 v1, 0x2710

    .line 1074
    .line 1075
    :goto_e
    iput-wide v1, p0, Lg00;->c:J

    .line 1076
    .line 1077
    iget-object p1, p0, Lg00;->u:Lt71;

    .line 1078
    .line 1079
    const/16 v0, 0xc

    .line 1080
    .line 1081
    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 1082
    .line 1083
    .line 1084
    iget-object v1, p0, Lg00;->r:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1085
    .line 1086
    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    .line 1087
    .line 1088
    .line 1089
    move-result-object v1

    .line 1090
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 1091
    .line 1092
    .line 1093
    move-result-object v1

    .line 1094
    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 1095
    .line 1096
    .line 1097
    move-result v2

    .line 1098
    if-eqz v2, :cond_22

    .line 1099
    .line 1100
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1101
    .line 1102
    .line 1103
    move-result-object v2

    .line 1104
    check-cast v2, Ln4;

    .line 1105
    .line 1106
    invoke-virtual {p1, v0, v2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    .line 1107
    .line 1108
    .line 1109
    move-result-object v2

    .line 1110
    iget-wide v3, p0, Lg00;->c:J

    .line 1111
    .line 1112
    invoke-virtual {p1, v2, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1113
    .line 1114
    .line 1115
    goto :goto_f

    .line 1116
    :cond_22
    :goto_10
    return v6

    .line 1117
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_d
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_d
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
