.class public final Lqz0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ltr0;
.implements Llw0;
.implements Lnv0;
.implements Lio0;
.implements Lii0;
.implements Lzj;
.implements Lwp2;
.implements Ln13;


# instance fields
.field public final synthetic c:I

.field public j:Ljava/lang/Object;

.field public k:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .locals 1

    .line 1
    iput p1, p0, Lqz0;->c:I

    .line 2
    .line 3
    packed-switch p1, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    new-instance p1, Lij0;

    .line 10
    .line 11
    invoke-direct {p1}, Lij0;-><init>()V

    .line 12
    .line 13
    .line 14
    iput-object p1, p0, Lqz0;->j:Ljava/lang/Object;

    .line 15
    .line 16
    new-instance p1, Lg41;

    .line 17
    .line 18
    invoke-direct {p1}, Lg41;-><init>()V

    .line 19
    .line 20
    .line 21
    iput-object p1, p0, Lqz0;->k:Ljava/lang/Object;

    .line 22
    .line 23
    return-void

    .line 24
    :pswitch_0
    sget-object p1, Lc00;->d:Lc00;

    .line 25
    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    .line 28
    .line 29
    new-instance v0, Landroid/util/SparseIntArray;

    .line 30
    .line 31
    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    .line 32
    .line 33
    .line 34
    iput-object v0, p0, Lqz0;->j:Ljava/lang/Object;

    .line 35
    .line 36
    iput-object p1, p0, Lqz0;->k:Ljava/lang/Object;

    .line 37
    .line 38
    return-void

    .line 39
    :pswitch_1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    .line 41
    .line 42
    new-instance p1, Ljava/util/WeakHashMap;

    .line 43
    .line 44
    invoke-direct {p1}, Ljava/util/WeakHashMap;-><init>()V

    .line 45
    .line 46
    .line 47
    invoke-static {p1}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    .line 48
    .line 49
    .line 50
    move-result-object p1

    .line 51
    iput-object p1, p0, Lqz0;->j:Ljava/lang/Object;

    .line 52
    .line 53
    new-instance p1, Ljava/util/WeakHashMap;

    .line 54
    .line 55
    invoke-direct {p1}, Ljava/util/WeakHashMap;-><init>()V

    .line 56
    .line 57
    .line 58
    invoke-static {p1}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    .line 59
    .line 60
    .line 61
    move-result-object p1

    .line 62
    iput-object p1, p0, Lqz0;->k:Ljava/lang/Object;

    .line 63
    .line 64
    return-void

    .line 65
    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 76
    iput p1, p0, Lqz0;->c:I

    iput-object p2, p0, Lqz0;->j:Ljava/lang/Object;

    iput-object p3, p0, Lqz0;->k:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(IZ)V
    .locals 0

    .line 65
    iput p1, p0, Lqz0;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 3

    iput p2, p0, Lqz0;->c:I

    packed-switch p2, :pswitch_data_0

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    iput-object p1, p0, Lqz0;->j:Ljava/lang/Object;

    return-void

    .line 79
    :pswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p2, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v0, -0x1

    invoke-direct {p2, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object p2, p0, Lqz0;->k:Ljava/lang/Object;

    .line 80
    new-instance p2, Lcx0;

    const-string v0, "mlkit:vision"

    invoke-direct {p2, v0}, Lcx0;-><init>(Ljava/lang/String;)V

    .line 81
    new-instance v0, Ljv;

    .line 82
    sget-object v1, Ljv;->l:Lm5;

    sget-object v2, La00;->c:La00;

    invoke-direct {v0, p1, v1, p2, v2}, Lb00;-><init>(Landroid/content/Context;Lm5;Lg4;La00;)V

    .line 83
    iput-object v0, p0, Lqz0;->j:Ljava/lang/Object;

    return-void

    :pswitch_data_0
    .packed-switch 0x1b
        :pswitch_0
    .end packed-switch
.end method

.method public constructor <init>(Landroid/os/Handler;Llu;)V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, Lqz0;->c:I

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p2, :cond_0

    .line 85
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 86
    :goto_0
    iput-object p1, p0, Lqz0;->j:Ljava/lang/Object;

    .line 87
    iput-object p2, p0, Lqz0;->k:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lbh2;)V
    .locals 1

    const/16 v0, 0x15

    iput v0, p0, Lqz0;->c:I

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqz0;->k:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Liw1;)V
    .locals 1

    const/16 v0, 0x16

    iput v0, p0, Lqz0;->c:I

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lsi2;

    .line 70
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 71
    iput-object v0, p0, Lqz0;->k:Ljava/lang/Object;

    iput-object p1, p0, Lqz0;->j:Ljava/lang/Object;

    invoke-static {}, Ltm2;->n()V

    return-void
.end method

.method public constructor <init>(Lkx1;)V
    .locals 1

    const/16 v0, 0x10

    iput v0, p0, Lqz0;->c:I

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqz0;->k:Ljava/lang/Object;

    new-instance p1, Ljava/util/concurrent/atomic/AtomicReferenceArray;

    const/16 v0, 0x14

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceArray;-><init>(I)V

    iput-object p1, p0, Lqz0;->j:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lqz0;Lyw0;)V
    .locals 1

    const/16 v0, 0xb

    iput v0, p0, Lqz0;->c:I

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lqz0;->j:Ljava/lang/Object;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Lqz0;->k:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lrz0;)V
    .locals 2

    const/4 v0, 0x0

    iput v0, p0, Lqz0;->c:I

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqz0;->k:Ljava/lang/Object;

    .line 89
    new-instance p1, Lag;

    const/4 v0, 0x4

    new-array v1, v0, [B

    .line 90
    invoke-direct {p1, v1, v0}, Lag;-><init>([BI)V

    .line 91
    iput-object p1, p0, Lqz0;->j:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lua;Landroid/app/AlertDialog;)V
    .locals 1

    const/16 v0, 0x9

    iput v0, p0, Lqz0;->c:I

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput-object p2, p0, Lqz0;->j:Ljava/lang/Object;

    iput-object p1, p0, Lqz0;->k:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lv13;Lu13;Ln13;)V
    .locals 0

    const/16 p1, 0x1d

    iput p1, p0, Lqz0;->c:I

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lqz0;->j:Ljava/lang/Object;

    iput-object p3, p0, Lqz0;->k:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lv82;Lu92;)V
    .locals 1

    const/16 v0, 0x11

    iput v0, p0, Lqz0;->c:I

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Lqz0;->k:Ljava/lang/Object;

    iput-object p2, p0, Lqz0;->j:Ljava/lang/Object;

    return-void
.end method

.method public static a(Lqz0;ZZ)V
    .locals 4

    .line 1
    monitor-enter p0

    .line 2
    const/4 v0, 0x0

    .line 3
    const/4 v1, 0x1

    .line 4
    if-eqz p1, :cond_2

    .line 5
    .line 6
    :try_start_0
    iget-object v2, p0, Lqz0;->k:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v2, Landroid/os/PowerManager$WakeLock;

    .line 9
    .line 10
    if-nez v2, :cond_2

    .line 11
    .line 12
    iget-object v2, p0, Lqz0;->j:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast v2, Landroid/content/Context;

    .line 15
    .line 16
    const-string v3, "android.permission.WAKE_LOCK"

    .line 17
    .line 18
    invoke-virtual {v2, v3}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    .line 19
    .line 20
    .line 21
    move-result v2

    .line 22
    if-eqz v2, :cond_0

    .line 23
    .line 24
    const-string p1, "WakeLockManager"

    .line 25
    .line 26
    const-string p2, "WAKE_LOCK permission not granted, can\'t acquire wake lock for playback"

    .line 27
    .line 28
    invoke-static {p1, p2}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 29
    .line 30
    .line 31
    monitor-exit p0

    .line 32
    return-void

    .line 33
    :catchall_0
    move-exception p1

    .line 34
    goto :goto_1

    .line 35
    :cond_0
    :try_start_1
    iget-object v2, p0, Lqz0;->j:Ljava/lang/Object;

    .line 36
    .line 37
    check-cast v2, Landroid/content/Context;

    .line 38
    .line 39
    const-string v3, "power"

    .line 40
    .line 41
    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    move-result-object v2

    .line 45
    check-cast v2, Landroid/os/PowerManager;

    .line 46
    .line 47
    if-nez v2, :cond_1

    .line 48
    .line 49
    const-string p1, "WakeLockManager"

    .line 50
    .line 51
    const-string p2, "PowerManager is null, therefore not creating the WakeLock."

    .line 52
    .line 53
    invoke-static {p1, p2}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 54
    .line 55
    .line 56
    monitor-exit p0

    .line 57
    return-void

    .line 58
    :cond_1
    :try_start_2
    const-string v3, "ExoPlayer:WakeLockManager"

    .line 59
    .line 60
    invoke-virtual {v2, v1, v3}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    .line 61
    .line 62
    .line 63
    move-result-object v2

    .line 64
    iput-object v2, p0, Lqz0;->k:Ljava/lang/Object;

    .line 65
    .line 66
    invoke-virtual {v2, v0}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    .line 67
    .line 68
    .line 69
    :cond_2
    iget-object v2, p0, Lqz0;->k:Ljava/lang/Object;

    .line 70
    .line 71
    check-cast v2, Landroid/os/PowerManager$WakeLock;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 72
    .line 73
    if-nez v2, :cond_3

    .line 74
    .line 75
    monitor-exit p0

    .line 76
    return-void

    .line 77
    :cond_3
    if-eqz p1, :cond_4

    .line 78
    .line 79
    if-eqz p2, :cond_4

    .line 80
    .line 81
    move v0, v1

    .line 82
    :cond_4
    if-eqz v0, :cond_5

    .line 83
    .line 84
    :try_start_3
    invoke-virtual {v2}, Landroid/os/PowerManager$WakeLock;->acquire()V

    .line 85
    .line 86
    .line 87
    goto :goto_0

    .line 88
    :cond_5
    invoke-virtual {v2}, Landroid/os/PowerManager$WakeLock;->release()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 89
    .line 90
    .line 91
    :goto_0
    monitor-exit p0

    .line 92
    return-void

    .line 93
    :goto_1
    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 94
    throw p1
.end method


# virtual methods
.method public accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 6

    .line 1
    iget v0, p0, Lqz0;->c:I

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    const/4 v2, 0x1

    .line 5
    const/4 v3, 0x0

    .line 6
    sparse-switch v0, :sswitch_data_0

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lqz0;->j:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v0, Ljv;

    .line 12
    .line 13
    check-cast p2, Lyw0;

    .line 14
    .line 15
    check-cast p1, Lro2;

    .line 16
    .line 17
    new-instance v1, Lqg2;

    .line 18
    .line 19
    invoke-direct {v1, v0, p2, v3}, Lqg2;-><init>(Ljv;Lyw0;I)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p1}, Ltc;->h()Landroid/os/IInterface;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    check-cast p1, Lnt2;

    .line 27
    .line 28
    invoke-static {}, Lkg2;->a()Lo4;

    .line 29
    .line 30
    .line 31
    move-result-object p2

    .line 32
    iget-object p0, p0, Lqz0;->k:Ljava/lang/Object;

    .line 33
    .line 34
    check-cast p0, Ltd;

    .line 35
    .line 36
    invoke-virtual {p1}, Ll61;->l()Landroid/os/Parcel;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    sget-object v4, Lgx1;->a:Ljava/lang/ClassLoader;

    .line 41
    .line 42
    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {p0, v0, v3}, Ltd;->writeToParcel(Landroid/os/Parcel;I)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {p2, v0, v3}, Lo4;->writeToParcel(Landroid/os/Parcel;I)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {p1, v0, v2}, Ll61;->N(Landroid/os/Parcel;I)V

    .line 58
    .line 59
    .line 60
    return-void

    .line 61
    :sswitch_0
    iget-object v0, p0, Lqz0;->j:Ljava/lang/Object;

    .line 62
    .line 63
    check-cast v0, Ljv;

    .line 64
    .line 65
    check-cast p2, Lyw0;

    .line 66
    .line 67
    check-cast p1, Lro2;

    .line 68
    .line 69
    new-instance v1, Luv1;

    .line 70
    .line 71
    const/4 v4, 0x3

    .line 72
    invoke-direct {v1, v0, p2, v4}, Luv1;-><init>(Ljv;Lyw0;I)V

    .line 73
    .line 74
    .line 75
    invoke-virtual {p1}, Ltc;->h()Landroid/os/IInterface;

    .line 76
    .line 77
    .line 78
    move-result-object p1

    .line 79
    check-cast p1, Lnt2;

    .line 80
    .line 81
    invoke-static {}, Lkg2;->a()Lo4;

    .line 82
    .line 83
    .line 84
    move-result-object p2

    .line 85
    iget-object p0, p0, Lqz0;->k:Ljava/lang/Object;

    .line 86
    .line 87
    check-cast p0, Ljava/lang/String;

    .line 88
    .line 89
    invoke-virtual {p1}, Ll61;->l()Landroid/os/Parcel;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    sget-object v4, Lgx1;->a:Ljava/lang/ClassLoader;

    .line 94
    .line 95
    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 96
    .line 97
    .line 98
    invoke-virtual {v0, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 99
    .line 100
    .line 101
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 102
    .line 103
    .line 104
    invoke-virtual {p2, v0, v3}, Lo4;->writeToParcel(Landroid/os/Parcel;I)V

    .line 105
    .line 106
    .line 107
    const/4 p0, 0x4

    .line 108
    invoke-virtual {p1, v0, p0}, Ll61;->N(Landroid/os/Parcel;I)V

    .line 109
    .line 110
    .line 111
    return-void

    .line 112
    :sswitch_1
    iget-object v0, p0, Lqz0;->j:Ljava/lang/Object;

    .line 113
    .line 114
    check-cast v0, Ljv;

    .line 115
    .line 116
    check-cast p2, Lyw0;

    .line 117
    .line 118
    check-cast p1, Lro2;

    .line 119
    .line 120
    new-instance v4, Lqg2;

    .line 121
    .line 122
    invoke-direct {v4, v0, p2, v2}, Lqg2;-><init>(Ljv;Lyw0;I)V

    .line 123
    .line 124
    .line 125
    invoke-virtual {p1}, Ltc;->h()Landroid/os/IInterface;

    .line 126
    .line 127
    .line 128
    move-result-object p1

    .line 129
    check-cast p1, Lnt2;

    .line 130
    .line 131
    invoke-static {}, Lkg2;->a()Lo4;

    .line 132
    .line 133
    .line 134
    move-result-object p2

    .line 135
    iget-object p0, p0, Lqz0;->k:Ljava/lang/Object;

    .line 136
    .line 137
    check-cast p0, Lud;

    .line 138
    .line 139
    invoke-virtual {p1}, Ll61;->l()Landroid/os/Parcel;

    .line 140
    .line 141
    .line 142
    move-result-object v0

    .line 143
    sget-object v5, Lgx1;->a:Ljava/lang/ClassLoader;

    .line 144
    .line 145
    invoke-virtual {v0, v4}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 146
    .line 147
    .line 148
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 149
    .line 150
    .line 151
    invoke-virtual {p0, v0, v3}, Lud;->writeToParcel(Landroid/os/Parcel;I)V

    .line 152
    .line 153
    .line 154
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 155
    .line 156
    .line 157
    invoke-virtual {p2, v0, v3}, Lo4;->writeToParcel(Landroid/os/Parcel;I)V

    .line 158
    .line 159
    .line 160
    invoke-virtual {p1, v0, v1}, Ll61;->N(Landroid/os/Parcel;I)V

    .line 161
    .line 162
    .line 163
    return-void

    .line 164
    :sswitch_2
    iget-object v0, p0, Lqz0;->j:Ljava/lang/Object;

    .line 165
    .line 166
    check-cast v0, Ljv;

    .line 167
    .line 168
    check-cast p2, Lyw0;

    .line 169
    .line 170
    check-cast p1, Lz71;

    .line 171
    .line 172
    new-instance v2, Lq71;

    .line 173
    .line 174
    invoke-direct {v2, v0, p2}, Lq71;-><init>(Ljv;Lyw0;)V

    .line 175
    .line 176
    .line 177
    invoke-virtual {p1}, Ltc;->h()Landroid/os/IInterface;

    .line 178
    .line 179
    .line 180
    move-result-object p1

    .line 181
    check-cast p1, Lh71;

    .line 182
    .line 183
    iget-object p0, p0, Lqz0;->k:Ljava/lang/Object;

    .line 184
    .line 185
    check-cast p0, Ll4;

    .line 186
    .line 187
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 188
    .line 189
    .line 190
    move-result-object p2

    .line 191
    iget-object v0, p1, Ll61;->k:Ljava/lang/String;

    .line 192
    .line 193
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 194
    .line 195
    .line 196
    invoke-static {p2, v2}, Lz61;->c(Landroid/os/Parcel;Landroid/os/IInterface;)V

    .line 197
    .line 198
    .line 199
    invoke-static {p2, p0}, Lz61;->b(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    .line 200
    .line 201
    .line 202
    const/4 p0, 0x0

    .line 203
    invoke-virtual {p2, p0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 204
    .line 205
    .line 206
    invoke-virtual {p1, p2, v1}, Ll61;->h(Landroid/os/Parcel;I)V

    .line 207
    .line 208
    .line 209
    return-void

    .line 210
    nop

    .line 211
    :sswitch_data_0
    .sparse-switch
        0xa -> :sswitch_2
        0x19 -> :sswitch_1
        0x1a -> :sswitch_0
    .end sparse-switch
.end method

.method public b(Lij0;)V
    .locals 9

    .line 1
    iget-object v0, p0, Lqz0;->k:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lrz0;

    .line 4
    .line 5
    iget-object v1, v0, Lrz0;->g:Landroid/util/SparseArray;

    .line 6
    .line 7
    iget-object p0, p0, Lqz0;->j:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lag;

    .line 10
    .line 11
    invoke-virtual {p1}, Lij0;->t()I

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    if-eqz v2, :cond_0

    .line 16
    .line 17
    goto :goto_2

    .line 18
    :cond_0
    invoke-virtual {p1}, Lij0;->t()I

    .line 19
    .line 20
    .line 21
    move-result v2

    .line 22
    and-int/lit16 v2, v2, 0x80

    .line 23
    .line 24
    if-nez v2, :cond_1

    .line 25
    .line 26
    goto :goto_2

    .line 27
    :cond_1
    const/4 v2, 0x6

    .line 28
    invoke-virtual {p1, v2}, Lij0;->G(I)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {p1}, Lij0;->a()I

    .line 32
    .line 33
    .line 34
    move-result v2

    .line 35
    const/4 v3, 0x4

    .line 36
    div-int/2addr v2, v3

    .line 37
    const/4 v4, 0x0

    .line 38
    move v5, v4

    .line 39
    :goto_0
    if-ge v5, v2, :cond_4

    .line 40
    .line 41
    iget-object v6, p0, Lag;->a:[B

    .line 42
    .line 43
    invoke-virtual {p1, v6, v4, v3}, Lij0;->j([BII)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {p0, v4}, Lag;->m(I)V

    .line 47
    .line 48
    .line 49
    const/16 v6, 0x10

    .line 50
    .line 51
    invoke-virtual {p0, v6}, Lag;->g(I)I

    .line 52
    .line 53
    .line 54
    move-result v6

    .line 55
    const/4 v7, 0x3

    .line 56
    invoke-virtual {p0, v7}, Lag;->o(I)V

    .line 57
    .line 58
    .line 59
    const/16 v7, 0xd

    .line 60
    .line 61
    if-nez v6, :cond_2

    .line 62
    .line 63
    invoke-virtual {p0, v7}, Lag;->o(I)V

    .line 64
    .line 65
    .line 66
    goto :goto_1

    .line 67
    :cond_2
    invoke-virtual {p0, v7}, Lag;->g(I)I

    .line 68
    .line 69
    .line 70
    move-result v6

    .line 71
    invoke-virtual {v1, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object v7

    .line 75
    if-nez v7, :cond_3

    .line 76
    .line 77
    new-instance v7, Lur0;

    .line 78
    .line 79
    new-instance v8, Lk9;

    .line 80
    .line 81
    invoke-direct {v8, v0, v6}, Lk9;-><init>(Lrz0;I)V

    .line 82
    .line 83
    .line 84
    invoke-direct {v7, v8}, Lur0;-><init>(Ltr0;)V

    .line 85
    .line 86
    .line 87
    invoke-virtual {v1, v6, v7}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 88
    .line 89
    .line 90
    :cond_3
    :goto_1
    add-int/lit8 v5, v5, 0x1

    .line 91
    .line 92
    goto :goto_0

    .line 93
    :cond_4
    :goto_2
    return-void
.end method

.method public c(Lby0;Ldv;Ltz0;)V
    .locals 0

    .line 1
    return-void
.end method

.method public d(Lg21;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lqz0;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/os/Handler;

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    new-instance v1, Ll7;

    .line 8
    .line 9
    const/16 v2, 0x1c

    .line 10
    .line 11
    invoke-direct {v1, v2, p0, p1}, Ll7;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 15
    .line 16
    .line 17
    :cond_0
    return-void
.end method

.method public e(Lwz2;)Ljava/lang/Object;
    .locals 3

    .line 1
    invoke-virtual {p1}, Lwz2;->d()Ljava/lang/Exception;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    instance-of v0, v0, Lt01;

    .line 6
    .line 7
    iget-object v1, p0, Lqz0;->k:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v1, Llz1;

    .line 10
    .line 11
    iget-object p0, p0, Lqz0;->j:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast p0, Lnw1;

    .line 14
    .line 15
    if-eqz v0, :cond_0

    .line 16
    .line 17
    invoke-virtual {v1}, Llz1;->s()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    invoke-virtual {p0, p1}, Lnw1;->c(Ljava/lang/String;)Lwz2;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    return-object p0

    .line 26
    :cond_0
    invoke-virtual {p1}, Lwz2;->d()Ljava/lang/Exception;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    instance-of v0, v0, Lh4;

    .line 31
    .line 32
    if-eqz v0, :cond_1

    .line 33
    .line 34
    invoke-virtual {p1}, Lwz2;->d()Ljava/lang/Exception;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    check-cast v0, Lh4;

    .line 39
    .line 40
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 41
    .line 42
    .line 43
    iget-object v0, v0, Lh4;->c:Lcom/google/android/gms/common/api/Status;

    .line 44
    .line 45
    iget v0, v0, Lcom/google/android/gms/common/api/Status;->c:I

    .line 46
    .line 47
    const/16 v2, 0x734a

    .line 48
    .line 49
    if-ne v0, v2, :cond_1

    .line 50
    .line 51
    invoke-virtual {v1}, Llz1;->s()Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object p1

    .line 55
    invoke-virtual {p0, p1}, Lnw1;->c(Ljava/lang/String;)Lwz2;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    return-object p0

    .line 60
    :cond_1
    return-object p1
.end method

.method public f(Landroid/content/Context;Lzz;)I
    .locals 5

    .line 1
    invoke-static {p1}, Lxa2;->f(Ljava/lang/Object;)V

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Lxa2;->f(Ljava/lang/Object;)V

    .line 5
    .line 6
    .line 7
    invoke-virtual {p2}, Ltc;->f()I

    .line 8
    .line 9
    .line 10
    move-result p2

    .line 11
    iget-object v0, p0, Lqz0;->j:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v0, Landroid/util/SparseIntArray;

    .line 14
    .line 15
    monitor-enter v0

    .line 16
    const/4 v1, -0x1

    .line 17
    :try_start_0
    invoke-virtual {v0, p2, v1}, Landroid/util/SparseIntArray;->get(II)I

    .line 18
    .line 19
    .line 20
    move-result v2

    .line 21
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 22
    if-eq v2, v1, :cond_0

    .line 23
    .line 24
    return v2

    .line 25
    :cond_0
    iget-object v0, p0, Lqz0;->j:Ljava/lang/Object;

    .line 26
    .line 27
    move-object v2, v0

    .line 28
    check-cast v2, Landroid/util/SparseIntArray;

    .line 29
    .line 30
    monitor-enter v2

    .line 31
    const/4 v0, 0x0

    .line 32
    move v3, v0

    .line 33
    :goto_0
    :try_start_1
    invoke-virtual {v2}, Landroid/util/SparseIntArray;->size()I

    .line 34
    .line 35
    .line 36
    move-result v4

    .line 37
    if-ge v3, v4, :cond_2

    .line 38
    .line 39
    invoke-virtual {v2, v3}, Landroid/util/SparseIntArray;->keyAt(I)I

    .line 40
    .line 41
    .line 42
    move-result v4

    .line 43
    if-le v4, p2, :cond_1

    .line 44
    .line 45
    invoke-virtual {v2, v4}, Landroid/util/SparseIntArray;->get(I)I

    .line 46
    .line 47
    .line 48
    move-result v4

    .line 49
    if-nez v4, :cond_1

    .line 50
    .line 51
    goto :goto_1

    .line 52
    :catchall_0
    move-exception p0

    .line 53
    goto :goto_2

    .line 54
    :cond_1
    add-int/lit8 v3, v3, 0x1

    .line 55
    .line 56
    goto :goto_0

    .line 57
    :cond_2
    move v0, v1

    .line 58
    :goto_1
    if-ne v0, v1, :cond_3

    .line 59
    .line 60
    iget-object p0, p0, Lqz0;->k:Ljava/lang/Object;

    .line 61
    .line 62
    check-cast p0, Lc00;

    .line 63
    .line 64
    invoke-virtual {p0, p1, p2}, Ld00;->b(Landroid/content/Context;I)I

    .line 65
    .line 66
    .line 67
    move-result v0

    .line 68
    :cond_3
    invoke-virtual {v2, p2, v0}, Landroid/util/SparseIntArray;->put(II)V

    .line 69
    .line 70
    .line 71
    monitor-exit v2

    .line 72
    return v0

    .line 73
    :goto_2
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 74
    throw p0

    .line 75
    :catchall_1
    move-exception p0

    .line 76
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 77
    throw p0
.end method

.method public g()Ljava/lang/Object;
    .locals 9

    .line 1
    iget v0, p0, Lqz0;->c:I

    .line 2
    .line 3
    const-string v1, ""

    .line 4
    .line 5
    const-string v2, "shared"

    .line 6
    .line 7
    const/4 v3, 0x0

    .line 8
    const-string v4, "getFilesDir returned null twice."

    .line 9
    .line 10
    const-wide/16 v5, 0x64

    .line 11
    .line 12
    packed-switch v0, :pswitch_data_0

    .line 13
    .line 14
    .line 15
    :pswitch_0
    iget-object v0, p0, Lqz0;->j:Ljava/lang/Object;

    .line 16
    .line 17
    check-cast v0, Landroid/content/Context;

    .line 18
    .line 19
    sget-object v1, Lby1;->a:Ljava/lang/Boolean;

    .line 20
    .line 21
    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    if-nez v1, :cond_1

    .line 26
    .line 27
    invoke-static {v5, v6}, Landroid/os/SystemClock;->sleep(J)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    if-eqz v1, :cond_0

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_0
    invoke-static {v4}, Loy;->i(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    goto :goto_1

    .line 41
    :cond_1
    :goto_0
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    .line 46
    .line 47
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 48
    .line 49
    .line 50
    move-result v3

    .line 51
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v4

    .line 55
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 56
    .line 57
    .line 58
    move-result v4

    .line 59
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v5

    .line 63
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    .line 64
    .line 65
    .line 66
    move-result v5

    .line 67
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object v6

    .line 71
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    .line 72
    .line 73
    .line 74
    move-result v6

    .line 75
    add-int/2addr v3, v4

    .line 76
    new-instance v4, Ljava/lang/StringBuilder;

    .line 77
    .line 78
    add-int/lit8 v3, v3, 0x16

    .line 79
    .line 80
    add-int/2addr v3, v5

    .line 81
    iget-object p0, p0, Lqz0;->k:Ljava/lang/Object;

    .line 82
    .line 83
    check-cast p0, Ljava/lang/String;

    .line 84
    .line 85
    add-int/lit8 v3, v3, 0x6

    .line 86
    .line 87
    add-int/2addr v3, v6

    .line 88
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 89
    .line 90
    .line 91
    move-result v5

    .line 92
    add-int/2addr v5, v3

    .line 93
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 94
    .line 95
    .line 96
    const-string v3, "phenotype_storage_info"

    .line 97
    .line 98
    invoke-static {v4, v0, v1, v3, v1}, Lj01;->r(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    .line 100
    .line 101
    invoke-static {v4, v2, v1, p0}, Lqt0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 102
    .line 103
    .line 104
    move-result-object v3

    .line 105
    :goto_1
    return-object v3

    .line 106
    :pswitch_1
    iget-object v0, p0, Lqz0;->j:Ljava/lang/Object;

    .line 107
    .line 108
    check-cast v0, Lhy1;

    .line 109
    .line 110
    iget-object v0, v0, Lhy1;->b:Landroid/content/Context;

    .line 111
    .line 112
    sget-object v7, Lby1;->a:Ljava/lang/Boolean;

    .line 113
    .line 114
    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 115
    .line 116
    .line 117
    move-result-object v7

    .line 118
    if-nez v7, :cond_3

    .line 119
    .line 120
    invoke-static {v5, v6}, Landroid/os/SystemClock;->sleep(J)V

    .line 121
    .line 122
    .line 123
    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 124
    .line 125
    .line 126
    move-result-object v7

    .line 127
    if-eqz v7, :cond_2

    .line 128
    .line 129
    goto :goto_2

    .line 130
    :cond_2
    invoke-static {v4}, Loy;->i(Ljava/lang/String;)V

    .line 131
    .line 132
    .line 133
    goto :goto_3

    .line 134
    :cond_3
    :goto_2
    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 135
    .line 136
    .line 137
    move-result-object v0

    .line 138
    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    .line 139
    .line 140
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 141
    .line 142
    .line 143
    move-result v4

    .line 144
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 145
    .line 146
    .line 147
    move-result-object v5

    .line 148
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    .line 149
    .line 150
    .line 151
    move-result v5

    .line 152
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 153
    .line 154
    .line 155
    move-result-object v6

    .line 156
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    .line 157
    .line 158
    .line 159
    move-result v6

    .line 160
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 161
    .line 162
    .line 163
    move-result-object v7

    .line 164
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    .line 165
    .line 166
    .line 167
    move-result v7

    .line 168
    iget-object p0, p0, Lqz0;->k:Ljava/lang/Object;

    .line 169
    .line 170
    check-cast p0, Ljava/lang/String;

    .line 171
    .line 172
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 173
    .line 174
    .line 175
    move-result-object v8

    .line 176
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    .line 177
    .line 178
    .line 179
    move-result v8

    .line 180
    add-int/2addr v4, v5

    .line 181
    add-int/lit8 v4, v4, 0x9

    .line 182
    .line 183
    add-int/2addr v4, v6

    .line 184
    add-int/lit8 v4, v4, 0x6

    .line 185
    .line 186
    add-int/2addr v4, v7

    .line 187
    add-int/2addr v4, v8

    .line 188
    new-instance v5, Ljava/lang/StringBuilder;

    .line 189
    .line 190
    add-int/lit8 v4, v4, 0x3

    .line 191
    .line 192
    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 193
    .line 194
    .line 195
    const-string v4, "phenotype"

    .line 196
    .line 197
    invoke-static {v5, v0, v3, v4, v3}, Lj01;->r(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 198
    .line 199
    .line 200
    invoke-static {v5, v2, v3, v1, p0}, Lj01;->r(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 201
    .line 202
    .line 203
    const-string p0, ".pb"

    .line 204
    .line 205
    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 206
    .line 207
    .line 208
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 209
    .line 210
    .line 211
    move-result-object v3

    .line 212
    :goto_3
    return-object v3

    .line 213
    :pswitch_2
    iget-object v0, p0, Lqz0;->j:Ljava/lang/Object;

    .line 214
    .line 215
    check-cast v0, Liw1;

    .line 216
    .line 217
    iget-object p0, p0, Lqz0;->k:Ljava/lang/Object;

    .line 218
    .line 219
    check-cast p0, Lmq1;

    .line 220
    .line 221
    invoke-virtual {p0}, Lmq1;->m()[B

    .line 222
    .line 223
    .line 224
    move-result-object p0

    .line 225
    array-length v1, p0

    .line 226
    iget-object v0, v0, Liw1;->j:Ljava/lang/Object;

    .line 227
    .line 228
    check-cast v0, Lg03;

    .line 229
    .line 230
    invoke-virtual {v0, v1, p0}, Lh03;->c(I[B)Ljava/lang/String;

    .line 231
    .line 232
    .line 233
    move-result-object p0

    .line 234
    return-object p0

    .line 235
    :pswitch_3
    iget-object v0, p0, Lqz0;->j:Ljava/lang/Object;

    .line 236
    .line 237
    check-cast v0, Liw1;

    .line 238
    .line 239
    iget-object p0, p0, Lqz0;->k:Ljava/lang/Object;

    .line 240
    .line 241
    check-cast p0, Ljava/lang/String;

    .line 242
    .line 243
    sget v2, Lzz2;->a:I

    .line 244
    .line 245
    sget v2, Ld03;->c:I

    .line 246
    .line 247
    new-instance v2, Lc03;

    .line 248
    .line 249
    invoke-direct {v2}, Lc03;-><init>()V

    .line 250
    .line 251
    .line 252
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    .line 253
    .line 254
    .line 255
    move-result-object p0

    .line 256
    array-length v3, p0

    .line 257
    invoke-virtual {v2, v3, p0}, Lc03;->b(I[B)Lzj2;

    .line 258
    .line 259
    .line 260
    const/4 p0, 0x0

    .line 261
    iget-object v3, v2, Lc03;->a:Ljava/nio/ByteBuffer;

    .line 262
    .line 263
    invoke-virtual {v3, p0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 264
    .line 265
    .line 266
    invoke-virtual {v3}, Ljava/nio/Buffer;->remaining()I

    .line 267
    .line 268
    .line 269
    move-result p0

    .line 270
    const/16 v3, 0x8

    .line 271
    .line 272
    if-ge p0, v3, :cond_4

    .line 273
    .line 274
    invoke-virtual {v2}, Lc03;->e()V

    .line 275
    .line 276
    .line 277
    :cond_4
    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    .line 278
    .line 279
    .line 280
    move-result-object p0

    .line 281
    array-length v1, p0

    .line 282
    invoke-virtual {v2, v1, p0}, Lc03;->b(I[B)Lzj2;

    .line 283
    .line 284
    .line 285
    invoke-virtual {v2}, Lc03;->c()Luz2;

    .line 286
    .line 287
    .line 288
    move-result-object p0

    .line 289
    iget-object p0, p0, Luz2;->j:[B

    .line 290
    .line 291
    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    .line 292
    .line 293
    .line 294
    move-result-object p0

    .line 295
    check-cast p0, [B

    .line 296
    .line 297
    array-length v1, p0

    .line 298
    iget-object v0, v0, Liw1;->j:Ljava/lang/Object;

    .line 299
    .line 300
    check-cast v0, Lg03;

    .line 301
    .line 302
    invoke-virtual {v0, v1, p0}, Lh03;->c(I[B)Ljava/lang/String;

    .line 303
    .line 304
    .line 305
    move-result-object p0

    .line 306
    return-object p0

    .line 307
    :pswitch_data_0
    .packed-switch 0xe
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public h(ZLcom/google/android/gms/common/api/Status;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lqz0;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/util/Map;

    .line 4
    .line 5
    monitor-enter v0

    .line 6
    :try_start_0
    new-instance v1, Ljava/util/HashMap;

    .line 7
    .line 8
    invoke-direct {v1, v0}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 9
    .line 10
    .line 11
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 12
    iget-object p0, p0, Lqz0;->k:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast p0, Ljava/util/Map;

    .line 15
    .line 16
    monitor-enter p0

    .line 17
    :try_start_1
    new-instance v0, Ljava/util/HashMap;

    .line 18
    .line 19
    invoke-direct {v0, p0}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 20
    .line 21
    .line 22
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 23
    invoke-virtual {v1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 32
    .line 33
    .line 34
    move-result v1

    .line 35
    if-eqz v1, :cond_1

    .line 36
    .line 37
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    check-cast v1, Ljava/util/Map$Entry;

    .line 42
    .line 43
    if-nez p1, :cond_0

    .line 44
    .line 45
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    check-cast v2, Ljava/lang/Boolean;

    .line 50
    .line 51
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    .line 52
    .line 53
    .line 54
    move-result v2

    .line 55
    if-nez v2, :cond_0

    .line 56
    .line 57
    goto :goto_0

    .line 58
    :cond_0
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 63
    .line 64
    .line 65
    invoke-static {}, Lky0;->a()V

    .line 66
    .line 67
    .line 68
    return-void

    .line 69
    :cond_1
    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 70
    .line 71
    .line 72
    move-result-object p0

    .line 73
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 74
    .line 75
    .line 76
    move-result-object p0

    .line 77
    :cond_2
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 78
    .line 79
    .line 80
    move-result v0

    .line 81
    if-eqz v0, :cond_4

    .line 82
    .line 83
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    check-cast v0, Ljava/util/Map$Entry;

    .line 88
    .line 89
    if-nez p1, :cond_3

    .line 90
    .line 91
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 92
    .line 93
    .line 94
    move-result-object v1

    .line 95
    check-cast v1, Ljava/lang/Boolean;

    .line 96
    .line 97
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 98
    .line 99
    .line 100
    move-result v1

    .line 101
    if-eqz v1, :cond_2

    .line 102
    .line 103
    :cond_3
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    move-result-object v0

    .line 107
    check-cast v0, Lyw0;

    .line 108
    .line 109
    new-instance v1, Lh4;

    .line 110
    .line 111
    invoke-direct {v1, p2}, Lh4;-><init>(Lcom/google/android/gms/common/api/Status;)V

    .line 112
    .line 113
    .line 114
    invoke-virtual {v0, v1}, Lyw0;->c(Ljava/lang/Exception;)Z

    .line 115
    .line 116
    .line 117
    goto :goto_1

    .line 118
    :cond_4
    return-void

    .line 119
    :catchall_0
    move-exception p1

    .line 120
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 121
    throw p1

    .line 122
    :catchall_1
    move-exception p0

    .line 123
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 124
    throw p0
.end method

.method public i()Ljava/lang/Object;
    .locals 3

    .line 1
    iget-object v0, p0, Lqz0;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lgr;

    .line 4
    .line 5
    iget-object p0, p0, Lqz0;->k:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Lkb;

    .line 8
    .line 9
    iget-object v0, v0, Lgr;->k:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v0, Lfq0;

    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    new-instance v1, Lm5;

    .line 17
    .line 18
    const/16 v2, 0x1c

    .line 19
    .line 20
    invoke-direct {v1, v2, v0, p0}, Lm5;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {v0, v1}, Lfq0;->d(Ldq0;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    check-cast p0, Ljava/lang/Iterable;

    .line 28
    .line 29
    return-object p0
.end method

.method public l(Lwz2;)V
    .locals 0

    .line 1
    iget-object p1, p0, Lqz0;->k:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p1, Lqz0;

    .line 4
    .line 5
    iget-object p1, p1, Lqz0;->k:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p1, Ljava/util/Map;

    .line 8
    .line 9
    iget-object p0, p0, Lqz0;->j:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast p0, Lyw0;

    .line 12
    .line 13
    invoke-interface {p1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public t([BIILkj;)V
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move/from16 v1, p2

    .line 4
    .line 5
    iget-object v2, v0, Lqz0;->j:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v2, Lij0;

    .line 8
    .line 9
    add-int v3, v1, p3

    .line 10
    .line 11
    move-object/from16 v4, p1

    .line 12
    .line 13
    invoke-virtual {v2, v3, v4}, Lij0;->D(I[B)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {v2, v1}, Lij0;->F(I)V

    .line 17
    .line 18
    .line 19
    new-instance v1, Ljava/util/ArrayList;

    .line 20
    .line 21
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 22
    .line 23
    .line 24
    :try_start_0
    invoke-static {v2}, Lp41;->d(Lij0;)V
    :try_end_0
    .catch Lkj0; {:try_start_0 .. :try_end_0} :catch_0

    .line 25
    .line 26
    .line 27
    :goto_0
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 28
    .line 29
    invoke-virtual {v2, v3}, Lij0;->m(Ljava/nio/charset/Charset;)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v3

    .line 33
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 34
    .line 35
    .line 36
    move-result v3

    .line 37
    if-nez v3, :cond_0

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_0
    new-instance v3, Ljava/util/ArrayList;

    .line 41
    .line 42
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 43
    .line 44
    .line 45
    :cond_1
    :goto_1
    const/4 v4, 0x0

    .line 46
    const/4 v5, -0x1

    .line 47
    move v7, v4

    .line 48
    move v6, v5

    .line 49
    :goto_2
    const/4 v9, 0x1

    .line 50
    const/4 v10, 0x2

    .line 51
    if-ne v6, v5, :cond_5

    .line 52
    .line 53
    iget v7, v2, Lij0;->b:I

    .line 54
    .line 55
    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 56
    .line 57
    invoke-virtual {v2, v6}, Lij0;->m(Ljava/nio/charset/Charset;)Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v6

    .line 61
    if-nez v6, :cond_2

    .line 62
    .line 63
    move v6, v4

    .line 64
    goto :goto_2

    .line 65
    :cond_2
    const-string v11, "STYLE"

    .line 66
    .line 67
    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 68
    .line 69
    .line 70
    move-result v11

    .line 71
    if-eqz v11, :cond_3

    .line 72
    .line 73
    move v6, v10

    .line 74
    goto :goto_2

    .line 75
    :cond_3
    const-string v10, "NOTE"

    .line 76
    .line 77
    invoke-virtual {v6, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 78
    .line 79
    .line 80
    move-result v6

    .line 81
    if-eqz v6, :cond_4

    .line 82
    .line 83
    move v6, v9

    .line 84
    goto :goto_2

    .line 85
    :cond_4
    const/4 v6, 0x3

    .line 86
    goto :goto_2

    .line 87
    :cond_5
    invoke-virtual {v2, v7}, Lij0;->F(I)V

    .line 88
    .line 89
    .line 90
    if-eqz v6, :cond_3b

    .line 91
    .line 92
    if-ne v6, v9, :cond_6

    .line 93
    .line 94
    :goto_3
    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 95
    .line 96
    invoke-virtual {v2, v4}, Lij0;->m(Ljava/nio/charset/Charset;)Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object v4

    .line 100
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 101
    .line 102
    .line 103
    move-result v4

    .line 104
    if-nez v4, :cond_1

    .line 105
    .line 106
    goto :goto_3

    .line 107
    :cond_6
    const/4 v7, 0x0

    .line 108
    if-ne v6, v10, :cond_36

    .line 109
    .line 110
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    .line 111
    .line 112
    .line 113
    move-result v6

    .line 114
    if-eqz v6, :cond_35

    .line 115
    .line 116
    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 117
    .line 118
    invoke-virtual {v2, v6}, Lij0;->m(Ljava/nio/charset/Charset;)Ljava/lang/String;

    .line 119
    .line 120
    .line 121
    iget-object v6, v0, Lqz0;->k:Ljava/lang/Object;

    .line 122
    .line 123
    check-cast v6, Lg41;

    .line 124
    .line 125
    iget-object v11, v6, Lg41;->a:Lij0;

    .line 126
    .line 127
    iget-object v6, v6, Lg41;->b:Ljava/lang/StringBuilder;

    .line 128
    .line 129
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 130
    .line 131
    .line 132
    iget v12, v2, Lij0;->b:I

    .line 133
    .line 134
    :goto_4
    sget-object v13, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 135
    .line 136
    invoke-virtual {v2, v13}, Lij0;->m(Ljava/nio/charset/Charset;)Ljava/lang/String;

    .line 137
    .line 138
    .line 139
    move-result-object v13

    .line 140
    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 141
    .line 142
    .line 143
    move-result v13

    .line 144
    if-eqz v13, :cond_34

    .line 145
    .line 146
    iget-object v13, v2, Lij0;->a:[B

    .line 147
    .line 148
    iget v14, v2, Lij0;->b:I

    .line 149
    .line 150
    invoke-virtual {v11, v14, v13}, Lij0;->D(I[B)V

    .line 151
    .line 152
    .line 153
    invoke-virtual {v11, v12}, Lij0;->F(I)V

    .line 154
    .line 155
    .line 156
    new-instance v12, Ljava/util/ArrayList;

    .line 157
    .line 158
    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 159
    .line 160
    .line 161
    :goto_5
    invoke-static {v11}, Lg41;->c(Lij0;)V

    .line 162
    .line 163
    .line 164
    invoke-virtual {v11}, Lij0;->a()I

    .line 165
    .line 166
    .line 167
    move-result v13

    .line 168
    const-string v14, ""

    .line 169
    .line 170
    const-string v15, "{"

    .line 171
    .line 172
    const/4 v8, 0x5

    .line 173
    if-ge v13, v8, :cond_7

    .line 174
    .line 175
    :goto_6
    move-object v8, v7

    .line 176
    goto/16 :goto_a

    .line 177
    .line 178
    :cond_7
    sget-object v13, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 179
    .line 180
    invoke-virtual {v11, v8, v13}, Lij0;->r(ILjava/nio/charset/Charset;)Ljava/lang/String;

    .line 181
    .line 182
    .line 183
    move-result-object v8

    .line 184
    const-string v13, "::cue"

    .line 185
    .line 186
    invoke-virtual {v13, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 187
    .line 188
    .line 189
    move-result v8

    .line 190
    if-nez v8, :cond_8

    .line 191
    .line 192
    goto :goto_6

    .line 193
    :cond_8
    iget v8, v11, Lij0;->b:I

    .line 194
    .line 195
    invoke-static {v11, v6}, Lg41;->b(Lij0;Ljava/lang/StringBuilder;)Ljava/lang/String;

    .line 196
    .line 197
    .line 198
    move-result-object v13

    .line 199
    if-nez v13, :cond_9

    .line 200
    .line 201
    goto :goto_6

    .line 202
    :cond_9
    invoke-virtual {v15, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 203
    .line 204
    .line 205
    move-result v16

    .line 206
    if-eqz v16, :cond_a

    .line 207
    .line 208
    invoke-virtual {v11, v8}, Lij0;->F(I)V

    .line 209
    .line 210
    .line 211
    move-object v8, v14

    .line 212
    goto :goto_a

    .line 213
    :cond_a
    const-string v8, "("

    .line 214
    .line 215
    invoke-virtual {v8, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 216
    .line 217
    .line 218
    move-result v8

    .line 219
    if-eqz v8, :cond_d

    .line 220
    .line 221
    iget v8, v11, Lij0;->b:I

    .line 222
    .line 223
    iget v13, v11, Lij0;->c:I

    .line 224
    .line 225
    move/from16 v16, v4

    .line 226
    .line 227
    :goto_7
    if-ge v8, v13, :cond_c

    .line 228
    .line 229
    if-nez v16, :cond_c

    .line 230
    .line 231
    iget-object v10, v11, Lij0;->a:[B

    .line 232
    .line 233
    add-int/lit8 v16, v8, 0x1

    .line 234
    .line 235
    aget-byte v8, v10, v8

    .line 236
    .line 237
    int-to-char v8, v8

    .line 238
    const/16 v10, 0x29

    .line 239
    .line 240
    if-ne v8, v10, :cond_b

    .line 241
    .line 242
    move v8, v9

    .line 243
    goto :goto_8

    .line 244
    :cond_b
    move v8, v4

    .line 245
    :goto_8
    move/from16 v10, v16

    .line 246
    .line 247
    move/from16 v16, v8

    .line 248
    .line 249
    move v8, v10

    .line 250
    const/4 v10, 0x2

    .line 251
    goto :goto_7

    .line 252
    :cond_c
    add-int/lit8 v8, v8, -0x1

    .line 253
    .line 254
    iget v10, v11, Lij0;->b:I

    .line 255
    .line 256
    sub-int/2addr v8, v10

    .line 257
    sget-object v10, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 258
    .line 259
    invoke-virtual {v11, v8, v10}, Lij0;->r(ILjava/nio/charset/Charset;)Ljava/lang/String;

    .line 260
    .line 261
    .line 262
    move-result-object v8

    .line 263
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 264
    .line 265
    .line 266
    move-result-object v8

    .line 267
    goto :goto_9

    .line 268
    :cond_d
    move-object v8, v7

    .line 269
    :goto_9
    invoke-static {v11, v6}, Lg41;->b(Lij0;Ljava/lang/StringBuilder;)Ljava/lang/String;

    .line 270
    .line 271
    .line 272
    move-result-object v10

    .line 273
    const-string v13, ")"

    .line 274
    .line 275
    invoke-virtual {v13, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 276
    .line 277
    .line 278
    move-result v10

    .line 279
    if-nez v10, :cond_e

    .line 280
    .line 281
    goto :goto_6

    .line 282
    :cond_e
    :goto_a
    if-eqz v8, :cond_32

    .line 283
    .line 284
    invoke-static {v11, v6}, Lg41;->b(Lij0;Ljava/lang/StringBuilder;)Ljava/lang/String;

    .line 285
    .line 286
    .line 287
    move-result-object v10

    .line 288
    invoke-virtual {v15, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 289
    .line 290
    .line 291
    move-result v10

    .line 292
    if-nez v10, :cond_f

    .line 293
    .line 294
    goto/16 :goto_1d

    .line 295
    .line 296
    :cond_f
    new-instance v10, Lh41;

    .line 297
    .line 298
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 299
    .line 300
    .line 301
    iput-object v14, v10, Lh41;->a:Ljava/lang/String;

    .line 302
    .line 303
    iput-object v14, v10, Lh41;->b:Ljava/lang/String;

    .line 304
    .line 305
    sget-object v13, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    .line 306
    .line 307
    iput-object v13, v10, Lh41;->c:Ljava/util/Set;

    .line 308
    .line 309
    iput-object v14, v10, Lh41;->d:Ljava/lang/String;

    .line 310
    .line 311
    iput-object v7, v10, Lh41;->e:Ljava/lang/String;

    .line 312
    .line 313
    iput-boolean v4, v10, Lh41;->g:Z

    .line 314
    .line 315
    iput-boolean v4, v10, Lh41;->i:Z

    .line 316
    .line 317
    iput v5, v10, Lh41;->j:I

    .line 318
    .line 319
    iput v5, v10, Lh41;->k:I

    .line 320
    .line 321
    iput v5, v10, Lh41;->l:I

    .line 322
    .line 323
    iput v5, v10, Lh41;->m:I

    .line 324
    .line 325
    iput v5, v10, Lh41;->n:I

    .line 326
    .line 327
    iput v5, v10, Lh41;->p:I

    .line 328
    .line 329
    iput-boolean v4, v10, Lh41;->q:Z

    .line 330
    .line 331
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    .line 332
    .line 333
    .line 334
    move-result v13

    .line 335
    if-eqz v13, :cond_10

    .line 336
    .line 337
    goto :goto_d

    .line 338
    :cond_10
    const/16 v13, 0x5b

    .line 339
    .line 340
    invoke-virtual {v8, v13}, Ljava/lang/String;->indexOf(I)I

    .line 341
    .line 342
    .line 343
    move-result v13

    .line 344
    if-eq v13, v5, :cond_12

    .line 345
    .line 346
    sget-object v14, Lg41;->c:Ljava/util/regex/Pattern;

    .line 347
    .line 348
    invoke-virtual {v8, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 349
    .line 350
    .line 351
    move-result-object v15

    .line 352
    invoke-virtual {v14, v15}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 353
    .line 354
    .line 355
    move-result-object v14

    .line 356
    invoke-virtual {v14}, Ljava/util/regex/Matcher;->matches()Z

    .line 357
    .line 358
    .line 359
    move-result v15

    .line 360
    if-eqz v15, :cond_11

    .line 361
    .line 362
    invoke-virtual {v14, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 363
    .line 364
    .line 365
    move-result-object v14

    .line 366
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 367
    .line 368
    .line 369
    iput-object v14, v10, Lh41;->d:Ljava/lang/String;

    .line 370
    .line 371
    :cond_11
    invoke-virtual {v8, v4, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 372
    .line 373
    .line 374
    move-result-object v8

    .line 375
    :cond_12
    sget-object v13, Lb11;->a:Ljava/lang/String;

    .line 376
    .line 377
    const-string v13, "\\."

    .line 378
    .line 379
    invoke-virtual {v8, v13, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    .line 380
    .line 381
    .line 382
    move-result-object v8

    .line 383
    aget-object v13, v8, v4

    .line 384
    .line 385
    const/16 v14, 0x23

    .line 386
    .line 387
    invoke-virtual {v13, v14}, Ljava/lang/String;->indexOf(I)I

    .line 388
    .line 389
    .line 390
    move-result v14

    .line 391
    if-eq v14, v5, :cond_13

    .line 392
    .line 393
    invoke-virtual {v13, v4, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 394
    .line 395
    .line 396
    move-result-object v15

    .line 397
    iput-object v15, v10, Lh41;->b:Ljava/lang/String;

    .line 398
    .line 399
    add-int/lit8 v14, v14, 0x1

    .line 400
    .line 401
    invoke-virtual {v13, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 402
    .line 403
    .line 404
    move-result-object v13

    .line 405
    iput-object v13, v10, Lh41;->a:Ljava/lang/String;

    .line 406
    .line 407
    goto :goto_b

    .line 408
    :cond_13
    iput-object v13, v10, Lh41;->b:Ljava/lang/String;

    .line 409
    .line 410
    :goto_b
    array-length v13, v8

    .line 411
    if-le v13, v9, :cond_15

    .line 412
    .line 413
    array-length v13, v8

    .line 414
    array-length v14, v8

    .line 415
    if-gt v13, v14, :cond_14

    .line 416
    .line 417
    move v14, v9

    .line 418
    goto :goto_c

    .line 419
    :cond_14
    move v14, v4

    .line 420
    :goto_c
    invoke-static {v14}, Lza2;->f(Z)V

    .line 421
    .line 422
    .line 423
    invoke-static {v8, v9, v13}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;

    .line 424
    .line 425
    .line 426
    move-result-object v8

    .line 427
    check-cast v8, [Ljava/lang/String;

    .line 428
    .line 429
    new-instance v13, Ljava/util/HashSet;

    .line 430
    .line 431
    invoke-static {v8}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 432
    .line 433
    .line 434
    move-result-object v8

    .line 435
    invoke-direct {v13, v8}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 436
    .line 437
    .line 438
    iput-object v13, v10, Lh41;->c:Ljava/util/Set;

    .line 439
    .line 440
    :cond_15
    :goto_d
    move v8, v4

    .line 441
    move-object v13, v7

    .line 442
    :goto_e
    const-string v14, "}"

    .line 443
    .line 444
    if-nez v8, :cond_30

    .line 445
    .line 446
    iget v8, v11, Lij0;->b:I

    .line 447
    .line 448
    invoke-static {v11, v6}, Lg41;->b(Lij0;Ljava/lang/StringBuilder;)Ljava/lang/String;

    .line 449
    .line 450
    .line 451
    move-result-object v13

    .line 452
    if-eqz v13, :cond_17

    .line 453
    .line 454
    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 455
    .line 456
    .line 457
    move-result v15

    .line 458
    if-eqz v15, :cond_16

    .line 459
    .line 460
    goto :goto_f

    .line 461
    :cond_16
    move v15, v4

    .line 462
    goto :goto_10

    .line 463
    :cond_17
    :goto_f
    move v15, v9

    .line 464
    :goto_10
    if-nez v15, :cond_2f

    .line 465
    .line 466
    invoke-virtual {v11, v8}, Lij0;->F(I)V

    .line 467
    .line 468
    .line 469
    invoke-static {v11}, Lg41;->c(Lij0;)V

    .line 470
    .line 471
    .line 472
    invoke-static {v11, v6}, Lg41;->a(Lij0;Ljava/lang/StringBuilder;)Ljava/lang/String;

    .line 473
    .line 474
    .line 475
    move-result-object v8

    .line 476
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    .line 477
    .line 478
    .line 479
    move-result v16

    .line 480
    if-eqz v16, :cond_18

    .line 481
    .line 482
    goto/16 :goto_1b

    .line 483
    .line 484
    :cond_18
    const-string v4, ":"

    .line 485
    .line 486
    invoke-static {v11, v6}, Lg41;->b(Lij0;Ljava/lang/StringBuilder;)Ljava/lang/String;

    .line 487
    .line 488
    .line 489
    move-result-object v5

    .line 490
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 491
    .line 492
    .line 493
    move-result v4

    .line 494
    if-nez v4, :cond_19

    .line 495
    .line 496
    goto/16 :goto_1b

    .line 497
    .line 498
    :cond_19
    invoke-static {v11}, Lg41;->c(Lij0;)V

    .line 499
    .line 500
    .line 501
    new-instance v4, Ljava/lang/StringBuilder;

    .line 502
    .line 503
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 504
    .line 505
    .line 506
    const/4 v5, 0x0

    .line 507
    :goto_11
    const-string v7, ";"

    .line 508
    .line 509
    if-nez v5, :cond_1d

    .line 510
    .line 511
    iget v9, v11, Lij0;->b:I

    .line 512
    .line 513
    invoke-static {v11, v6}, Lg41;->b(Lij0;Ljava/lang/StringBuilder;)Ljava/lang/String;

    .line 514
    .line 515
    .line 516
    move-result-object v0

    .line 517
    if-nez v0, :cond_1a

    .line 518
    .line 519
    const/4 v0, 0x0

    .line 520
    goto :goto_14

    .line 521
    :cond_1a
    invoke-virtual {v14, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 522
    .line 523
    .line 524
    move-result v18

    .line 525
    if-nez v18, :cond_1c

    .line 526
    .line 527
    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 528
    .line 529
    .line 530
    move-result v7

    .line 531
    if-eqz v7, :cond_1b

    .line 532
    .line 533
    goto :goto_13

    .line 534
    :cond_1b
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 535
    .line 536
    .line 537
    :goto_12
    move-object/from16 v0, p0

    .line 538
    .line 539
    const/4 v9, 0x1

    .line 540
    goto :goto_11

    .line 541
    :cond_1c
    :goto_13
    invoke-virtual {v11, v9}, Lij0;->F(I)V

    .line 542
    .line 543
    .line 544
    const/4 v5, 0x1

    .line 545
    goto :goto_12

    .line 546
    :cond_1d
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 547
    .line 548
    .line 549
    move-result-object v0

    .line 550
    :goto_14
    if-eqz v0, :cond_2f

    .line 551
    .line 552
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 553
    .line 554
    .line 555
    move-result v4

    .line 556
    if-eqz v4, :cond_1e

    .line 557
    .line 558
    goto/16 :goto_1b

    .line 559
    .line 560
    :cond_1e
    iget v4, v11, Lij0;->b:I

    .line 561
    .line 562
    invoke-static {v11, v6}, Lg41;->b(Lij0;Ljava/lang/StringBuilder;)Ljava/lang/String;

    .line 563
    .line 564
    .line 565
    move-result-object v5

    .line 566
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 567
    .line 568
    .line 569
    move-result v7

    .line 570
    if-eqz v7, :cond_1f

    .line 571
    .line 572
    goto :goto_15

    .line 573
    :cond_1f
    invoke-virtual {v14, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 574
    .line 575
    .line 576
    move-result v5

    .line 577
    if-eqz v5, :cond_2f

    .line 578
    .line 579
    invoke-virtual {v11, v4}, Lij0;->F(I)V

    .line 580
    .line 581
    .line 582
    :goto_15
    const-string v4, "color"

    .line 583
    .line 584
    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 585
    .line 586
    .line 587
    move-result v4

    .line 588
    if-eqz v4, :cond_20

    .line 589
    .line 590
    const/4 v4, 0x1

    .line 591
    invoke-static {v0, v4}, Loh;->a(Ljava/lang/String;Z)I

    .line 592
    .line 593
    .line 594
    move-result v0

    .line 595
    iput v0, v10, Lh41;->f:I

    .line 596
    .line 597
    iput-boolean v4, v10, Lh41;->g:Z

    .line 598
    .line 599
    goto/16 :goto_1b

    .line 600
    .line 601
    :cond_20
    const/4 v4, 0x1

    .line 602
    const-string v5, "background-color"

    .line 603
    .line 604
    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 605
    .line 606
    .line 607
    move-result v5

    .line 608
    if-eqz v5, :cond_21

    .line 609
    .line 610
    invoke-static {v0, v4}, Loh;->a(Ljava/lang/String;Z)I

    .line 611
    .line 612
    .line 613
    move-result v0

    .line 614
    iput v0, v10, Lh41;->h:I

    .line 615
    .line 616
    iput-boolean v4, v10, Lh41;->i:Z

    .line 617
    .line 618
    goto/16 :goto_1b

    .line 619
    .line 620
    :cond_21
    const-string v5, "ruby-position"

    .line 621
    .line 622
    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 623
    .line 624
    .line 625
    move-result v5

    .line 626
    if-eqz v5, :cond_23

    .line 627
    .line 628
    const-string v5, "over"

    .line 629
    .line 630
    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 631
    .line 632
    .line 633
    move-result v5

    .line 634
    if-eqz v5, :cond_22

    .line 635
    .line 636
    iput v4, v10, Lh41;->p:I

    .line 637
    .line 638
    goto/16 :goto_1b

    .line 639
    .line 640
    :cond_22
    const-string v4, "under"

    .line 641
    .line 642
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 643
    .line 644
    .line 645
    move-result v0

    .line 646
    if-eqz v0, :cond_2f

    .line 647
    .line 648
    const/4 v0, 0x2

    .line 649
    iput v0, v10, Lh41;->p:I

    .line 650
    .line 651
    move v5, v0

    .line 652
    goto/16 :goto_1c

    .line 653
    .line 654
    :cond_23
    const-string v4, "text-combine-upright"

    .line 655
    .line 656
    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 657
    .line 658
    .line 659
    move-result v4

    .line 660
    if-eqz v4, :cond_26

    .line 661
    .line 662
    const-string v4, "all"

    .line 663
    .line 664
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 665
    .line 666
    .line 667
    move-result v4

    .line 668
    if-nez v4, :cond_25

    .line 669
    .line 670
    const-string v4, "digits"

    .line 671
    .line 672
    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 673
    .line 674
    .line 675
    move-result v0

    .line 676
    if-eqz v0, :cond_24

    .line 677
    .line 678
    goto :goto_16

    .line 679
    :cond_24
    const/4 v0, 0x0

    .line 680
    goto :goto_17

    .line 681
    :cond_25
    :goto_16
    const/4 v0, 0x1

    .line 682
    :goto_17
    iput-boolean v0, v10, Lh41;->q:Z

    .line 683
    .line 684
    goto/16 :goto_1b

    .line 685
    .line 686
    :cond_26
    const-string v4, "text-decoration"

    .line 687
    .line 688
    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 689
    .line 690
    .line 691
    move-result v4

    .line 692
    if-eqz v4, :cond_27

    .line 693
    .line 694
    const-string v4, "underline"

    .line 695
    .line 696
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 697
    .line 698
    .line 699
    move-result v0

    .line 700
    if-eqz v0, :cond_2f

    .line 701
    .line 702
    const/4 v4, 0x1

    .line 703
    iput v4, v10, Lh41;->k:I

    .line 704
    .line 705
    goto/16 :goto_1b

    .line 706
    .line 707
    :cond_27
    const-string v4, "font-family"

    .line 708
    .line 709
    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 710
    .line 711
    .line 712
    move-result v4

    .line 713
    if-eqz v4, :cond_28

    .line 714
    .line 715
    invoke-static {v0}, Lpw1;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 716
    .line 717
    .line 718
    move-result-object v0

    .line 719
    iput-object v0, v10, Lh41;->e:Ljava/lang/String;

    .line 720
    .line 721
    goto/16 :goto_1b

    .line 722
    .line 723
    :cond_28
    const-string v4, "font-weight"

    .line 724
    .line 725
    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 726
    .line 727
    .line 728
    move-result v4

    .line 729
    if-eqz v4, :cond_29

    .line 730
    .line 731
    const-string v4, "bold"

    .line 732
    .line 733
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 734
    .line 735
    .line 736
    move-result v0

    .line 737
    if-eqz v0, :cond_2f

    .line 738
    .line 739
    const/4 v4, 0x1

    .line 740
    iput v4, v10, Lh41;->l:I

    .line 741
    .line 742
    goto/16 :goto_1b

    .line 743
    .line 744
    :cond_29
    const/4 v4, 0x1

    .line 745
    const-string v5, "font-style"

    .line 746
    .line 747
    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 748
    .line 749
    .line 750
    move-result v5

    .line 751
    if-eqz v5, :cond_2a

    .line 752
    .line 753
    const-string v5, "italic"

    .line 754
    .line 755
    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 756
    .line 757
    .line 758
    move-result v0

    .line 759
    if-eqz v0, :cond_2f

    .line 760
    .line 761
    iput v4, v10, Lh41;->m:I

    .line 762
    .line 763
    goto/16 :goto_1b

    .line 764
    .line 765
    :cond_2a
    const-string v4, "font-size"

    .line 766
    .line 767
    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 768
    .line 769
    .line 770
    move-result v4

    .line 771
    if-eqz v4, :cond_2f

    .line 772
    .line 773
    sget-object v4, Lg41;->d:Ljava/util/regex/Pattern;

    .line 774
    .line 775
    invoke-static {v0}, Lpw1;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 776
    .line 777
    .line 778
    move-result-object v5

    .line 779
    invoke-virtual {v4, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 780
    .line 781
    .line 782
    move-result-object v4

    .line 783
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->matches()Z

    .line 784
    .line 785
    .line 786
    move-result v5

    .line 787
    if-nez v5, :cond_2b

    .line 788
    .line 789
    new-instance v4, Ljava/lang/StringBuilder;

    .line 790
    .line 791
    const-string v5, "Invalid font-size: \'"

    .line 792
    .line 793
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 794
    .line 795
    .line 796
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 797
    .line 798
    .line 799
    const-string v0, "\'."

    .line 800
    .line 801
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 802
    .line 803
    .line 804
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 805
    .line 806
    .line 807
    move-result-object v0

    .line 808
    const-string v4, "WebvttCssParser"

    .line 809
    .line 810
    invoke-static {v4, v0}, Lou1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 811
    .line 812
    .line 813
    goto :goto_1b

    .line 814
    :cond_2b
    const/4 v0, 0x2

    .line 815
    invoke-virtual {v4, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 816
    .line 817
    .line 818
    move-result-object v5

    .line 819
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 820
    .line 821
    .line 822
    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    .line 823
    .line 824
    .line 825
    move-result v0

    .line 826
    sparse-switch v0, :sswitch_data_0

    .line 827
    .line 828
    .line 829
    :goto_18
    const/4 v0, -0x1

    .line 830
    goto :goto_19

    .line 831
    :sswitch_0
    const-string v0, "px"

    .line 832
    .line 833
    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 834
    .line 835
    .line 836
    move-result v0

    .line 837
    if-nez v0, :cond_2c

    .line 838
    .line 839
    goto :goto_18

    .line 840
    :cond_2c
    const/4 v0, 0x2

    .line 841
    goto :goto_19

    .line 842
    :sswitch_1
    const-string v0, "em"

    .line 843
    .line 844
    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 845
    .line 846
    .line 847
    move-result v0

    .line 848
    if-nez v0, :cond_2d

    .line 849
    .line 850
    goto :goto_18

    .line 851
    :cond_2d
    const/4 v0, 0x1

    .line 852
    goto :goto_19

    .line 853
    :sswitch_2
    const-string v0, "%"

    .line 854
    .line 855
    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 856
    .line 857
    .line 858
    move-result v0

    .line 859
    if-nez v0, :cond_2e

    .line 860
    .line 861
    goto :goto_18

    .line 862
    :cond_2e
    const/4 v0, 0x0

    .line 863
    :goto_19
    packed-switch v0, :pswitch_data_0

    .line 864
    .line 865
    .line 866
    invoke-static {}, Lyf0;->n()V

    .line 867
    .line 868
    .line 869
    return-void

    .line 870
    :pswitch_0
    const/4 v0, 0x1

    .line 871
    iput v0, v10, Lh41;->n:I

    .line 872
    .line 873
    const/4 v5, 0x2

    .line 874
    goto :goto_1a

    .line 875
    :pswitch_1
    const/4 v0, 0x1

    .line 876
    const/4 v5, 0x2

    .line 877
    iput v5, v10, Lh41;->n:I

    .line 878
    .line 879
    goto :goto_1a

    .line 880
    :pswitch_2
    const/4 v0, 0x1

    .line 881
    const/4 v5, 0x2

    .line 882
    const/4 v7, 0x3

    .line 883
    iput v7, v10, Lh41;->n:I

    .line 884
    .line 885
    :goto_1a
    invoke-virtual {v4, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 886
    .line 887
    .line 888
    move-result-object v4

    .line 889
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 890
    .line 891
    .line 892
    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 893
    .line 894
    .line 895
    move-result v0

    .line 896
    iput v0, v10, Lh41;->o:F

    .line 897
    .line 898
    goto :goto_1c

    .line 899
    :cond_2f
    :goto_1b
    const/4 v5, 0x2

    .line 900
    :goto_1c
    move-object/from16 v0, p0

    .line 901
    .line 902
    move v8, v15

    .line 903
    const/4 v4, 0x0

    .line 904
    const/4 v5, -0x1

    .line 905
    const/4 v7, 0x0

    .line 906
    const/4 v9, 0x1

    .line 907
    goto/16 :goto_e

    .line 908
    .line 909
    :cond_30
    const/4 v5, 0x2

    .line 910
    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 911
    .line 912
    .line 913
    move-result v0

    .line 914
    if-eqz v0, :cond_31

    .line 915
    .line 916
    invoke-virtual {v12, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 917
    .line 918
    .line 919
    :cond_31
    move-object/from16 v0, p0

    .line 920
    .line 921
    move v10, v5

    .line 922
    const/4 v4, 0x0

    .line 923
    const/4 v5, -0x1

    .line 924
    const/4 v7, 0x0

    .line 925
    const/4 v9, 0x1

    .line 926
    goto/16 :goto_5

    .line 927
    .line 928
    :cond_32
    :goto_1d
    invoke-virtual {v1, v12}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 929
    .line 930
    .line 931
    :cond_33
    :goto_1e
    move-object/from16 v0, p0

    .line 932
    .line 933
    goto/16 :goto_1

    .line 934
    .line 935
    :cond_34
    move-object/from16 v0, p0

    .line 936
    .line 937
    goto/16 :goto_4

    .line 938
    .line 939
    :cond_35
    const-string v0, "A style block was found after the first cue."

    .line 940
    .line 941
    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    .line 942
    .line 943
    .line 944
    return-void

    .line 945
    :cond_36
    const/4 v7, 0x3

    .line 946
    if-ne v6, v7, :cond_33

    .line 947
    .line 948
    sget-object v0, Ln41;->a:Ljava/util/regex/Pattern;

    .line 949
    .line 950
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 951
    .line 952
    invoke-virtual {v2, v0}, Lij0;->m(Ljava/nio/charset/Charset;)Ljava/lang/String;

    .line 953
    .line 954
    .line 955
    move-result-object v4

    .line 956
    if-nez v4, :cond_37

    .line 957
    .line 958
    const/4 v7, 0x0

    .line 959
    goto :goto_1f

    .line 960
    :cond_37
    sget-object v5, Ln41;->a:Ljava/util/regex/Pattern;

    .line 961
    .line 962
    invoke-virtual {v5, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 963
    .line 964
    .line 965
    move-result-object v6

    .line 966
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->matches()Z

    .line 967
    .line 968
    .line 969
    move-result v7

    .line 970
    if-eqz v7, :cond_38

    .line 971
    .line 972
    const/4 v7, 0x0

    .line 973
    invoke-static {v7, v6, v2, v1}, Ln41;->d(Ljava/lang/String;Ljava/util/regex/Matcher;Lij0;Ljava/util/ArrayList;)Li41;

    .line 974
    .line 975
    .line 976
    move-result-object v7

    .line 977
    goto :goto_1f

    .line 978
    :cond_38
    const/4 v7, 0x0

    .line 979
    invoke-virtual {v2, v0}, Lij0;->m(Ljava/nio/charset/Charset;)Ljava/lang/String;

    .line 980
    .line 981
    .line 982
    move-result-object v0

    .line 983
    if-nez v0, :cond_39

    .line 984
    .line 985
    goto :goto_1f

    .line 986
    :cond_39
    invoke-virtual {v5, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 987
    .line 988
    .line 989
    move-result-object v0

    .line 990
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    .line 991
    .line 992
    .line 993
    move-result v5

    .line 994
    if-eqz v5, :cond_3a

    .line 995
    .line 996
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 997
    .line 998
    .line 999
    move-result-object v4

    .line 1000
    invoke-static {v4, v0, v2, v1}, Ln41;->d(Ljava/lang/String;Ljava/util/regex/Matcher;Lij0;Ljava/util/ArrayList;)Li41;

    .line 1001
    .line 1002
    .line 1003
    move-result-object v7

    .line 1004
    :cond_3a
    :goto_1f
    if-eqz v7, :cond_33

    .line 1005
    .line 1006
    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1007
    .line 1008
    .line 1009
    goto :goto_1e

    .line 1010
    :cond_3b
    new-instance v0, Lv6;

    .line 1011
    .line 1012
    invoke-direct {v0, v3}, Lv6;-><init>(Ljava/util/ArrayList;)V

    .line 1013
    .line 1014
    .line 1015
    const/4 v4, 0x0

    .line 1016
    :goto_20
    invoke-virtual {v0}, Lv6;->n()I

    .line 1017
    .line 1018
    .line 1019
    move-result v1

    .line 1020
    if-ge v4, v1, :cond_3f

    .line 1021
    .line 1022
    invoke-virtual {v0, v4}, Lv6;->e(I)J

    .line 1023
    .line 1024
    .line 1025
    move-result-wide v6

    .line 1026
    invoke-virtual {v0, v6, v7}, Lv6;->h(J)Ljava/util/List;

    .line 1027
    .line 1028
    .line 1029
    move-result-object v10

    .line 1030
    move-object v1, v10

    .line 1031
    check-cast v1, Ljava/util/ArrayList;

    .line 1032
    .line 1033
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 1034
    .line 1035
    .line 1036
    move-result v1

    .line 1037
    if-eqz v1, :cond_3d

    .line 1038
    .line 1039
    const/16 v17, 0x1

    .line 1040
    .line 1041
    :cond_3c
    move-object/from16 v1, p4

    .line 1042
    .line 1043
    goto :goto_21

    .line 1044
    :cond_3d
    invoke-virtual {v0}, Lv6;->n()I

    .line 1045
    .line 1046
    .line 1047
    move-result v1

    .line 1048
    const/16 v17, 0x1

    .line 1049
    .line 1050
    add-int/lit8 v1, v1, -0x1

    .line 1051
    .line 1052
    if-eq v4, v1, :cond_3e

    .line 1053
    .line 1054
    add-int/lit8 v1, v4, 0x1

    .line 1055
    .line 1056
    invoke-virtual {v0, v1}, Lv6;->e(I)J

    .line 1057
    .line 1058
    .line 1059
    move-result-wide v1

    .line 1060
    invoke-virtual {v0, v4}, Lv6;->e(I)J

    .line 1061
    .line 1062
    .line 1063
    move-result-wide v8

    .line 1064
    sub-long v8, v1, v8

    .line 1065
    .line 1066
    const-wide/16 v1, 0x0

    .line 1067
    .line 1068
    cmp-long v1, v8, v1

    .line 1069
    .line 1070
    if-lez v1, :cond_3c

    .line 1071
    .line 1072
    new-instance v5, Ljk;

    .line 1073
    .line 1074
    invoke-direct/range {v5 .. v10}, Ljk;-><init>(JJLjava/util/List;)V

    .line 1075
    .line 1076
    .line 1077
    move-object/from16 v1, p4

    .line 1078
    .line 1079
    invoke-interface {v1, v5}, Lkj;->accept(Ljava/lang/Object;)V

    .line 1080
    .line 1081
    .line 1082
    :goto_21
    add-int/lit8 v4, v4, 0x1

    .line 1083
    .line 1084
    goto :goto_20

    .line 1085
    :cond_3e
    invoke-static {}, Lyf0;->n()V

    .line 1086
    .line 1087
    .line 1088
    :cond_3f
    return-void

    .line 1089
    :catch_0
    move-exception v0

    .line 1090
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 1091
    .line 1092
    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    .line 1093
    .line 1094
    .line 1095
    throw v1

    .line 1096
    nop

    .line 1097
    :sswitch_data_0
    .sparse-switch
        0x25 -> :sswitch_2
        0xca8 -> :sswitch_1
        0xe08 -> :sswitch_0
    .end sparse-switch

    .line 1098
    .line 1099
    .line 1100
    .line 1101
    .line 1102
    .line 1103
    .line 1104
    .line 1105
    .line 1106
    .line 1107
    .line 1108
    .line 1109
    .line 1110
    .line 1111
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1
    iget v0, p0, Lqz0;->c:I

    .line 2
    .line 3
    sparse-switch v0, :sswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    return-object p0

    .line 11
    :sswitch_0
    iget-object p0, p0, Lqz0;->k:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast p0, Ln13;

    .line 14
    .line 15
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    return-object p0

    .line 20
    :sswitch_1
    iget-object p0, p0, Lqz0;->k:Ljava/lang/Object;

    .line 21
    .line 22
    check-cast p0, Ln13;

    .line 23
    .line 24
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    new-instance v1, Ljava/lang/StringBuilder;

    .line 33
    .line 34
    add-int/lit8 v0, v0, 0xe

    .line 35
    .line 36
    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 37
    .line 38
    .line 39
    const-string v0, "propagating=["

    .line 40
    .line 41
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 42
    .line 43
    .line 44
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 45
    .line 46
    .line 47
    const-string p0, "]"

    .line 48
    .line 49
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    return-object p0

    .line 57
    :sswitch_2
    new-instance v0, Ljava/lang/StringBuilder;

    .line 58
    .line 59
    const-string v1, "Bounds{lower="

    .line 60
    .line 61
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    iget-object v1, p0, Lqz0;->j:Ljava/lang/Object;

    .line 65
    .line 66
    check-cast v1, Ll50;

    .line 67
    .line 68
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 69
    .line 70
    .line 71
    const-string v1, " upper="

    .line 72
    .line 73
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    .line 75
    .line 76
    iget-object p0, p0, Lqz0;->k:Ljava/lang/Object;

    .line 77
    .line 78
    check-cast p0, Ll50;

    .line 79
    .line 80
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 81
    .line 82
    .line 83
    const-string p0, "}"

    .line 84
    .line 85
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    .line 87
    .line 88
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    return-object p0

    .line 93
    :sswitch_3
    iget-object v0, p0, Lqz0;->j:Ljava/lang/Object;

    .line 94
    .line 95
    check-cast v0, Lwq;

    .line 96
    .line 97
    iget-object p0, p0, Lqz0;->k:Ljava/lang/Object;

    .line 98
    .line 99
    check-cast p0, Ljava/util/HashMap;

    .line 100
    .line 101
    filled-new-array {v0, p0}, [Ljava/lang/Object;

    .line 102
    .line 103
    .line 104
    move-result-object p0

    .line 105
    const-string v0, "VersionTagsTuple<%s, %s>"

    .line 106
    .line 107
    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 108
    .line 109
    .line 110
    move-result-object p0

    .line 111
    return-object p0

    .line 112
    nop

    .line 113
    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_3
        0x6 -> :sswitch_2
        0x17 -> :sswitch_1
        0x1d -> :sswitch_0
    .end sparse-switch
.end method

.method public zza()Lg23;
    .locals 5

    .line 1
    iget v0, p0, Lqz0;->c:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    :pswitch_0
    iget-object v0, p0, Lqz0;->j:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, Lu13;

    .line 9
    .line 10
    sget-object v1, Ls13;->c:Ls13;

    .line 11
    .line 12
    sget-object v2, Ls13;->k:Ls13;

    .line 13
    .line 14
    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    if-nez v0, :cond_1

    .line 19
    .line 20
    sget-object p0, La23;->p:La23;

    .line 21
    .line 22
    if-eqz p0, :cond_0

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_0
    new-instance p0, La23;

    .line 26
    .line 27
    invoke-direct {p0}, La23;-><init>()V

    .line 28
    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_1
    iget-object p0, p0, Lqz0;->k:Ljava/lang/Object;

    .line 32
    .line 33
    check-cast p0, Ln13;

    .line 34
    .line 35
    invoke-interface {p0}, Ln13;->zza()Lg23;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    :goto_0
    return-object p0

    .line 40
    :pswitch_1
    iget-object v0, p0, Lqz0;->j:Ljava/lang/Object;

    .line 41
    .line 42
    check-cast v0, Lsn2;

    .line 43
    .line 44
    invoke-static {}, Lbm2;->c()Lpn2;

    .line 45
    .line 46
    .line 47
    move-result-object v1

    .line 48
    invoke-static {v1, v0}, Lbm2;->b(Lpn2;Lsn2;)Lsn2;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    iget-object p0, p0, Lqz0;->k:Ljava/lang/Object;

    .line 53
    .line 54
    check-cast p0, Ln13;

    .line 55
    .line 56
    :try_start_0
    invoke-interface {p0}, Ln13;->zza()Lg23;

    .line 57
    .line 58
    .line 59
    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 60
    invoke-static {v1, v0}, Lbm2;->b(Lpn2;Lsn2;)Lsn2;

    .line 61
    .line 62
    .line 63
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 64
    .line 65
    .line 66
    return-object p0

    .line 67
    :catchall_0
    move-exception p0

    .line 68
    :try_start_1
    invoke-static {p0}, Lul2;->a(Ljava/lang/Throwable;)V

    .line 69
    .line 70
    .line 71
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 72
    :catchall_1
    move-exception p0

    .line 73
    invoke-static {v1, v0}, Lbm2;->b(Lpn2;Lsn2;)Lsn2;

    .line 74
    .line 75
    .line 76
    throw p0

    .line 77
    :pswitch_2
    iget-object v0, p0, Lqz0;->k:Ljava/lang/Object;

    .line 78
    .line 79
    check-cast v0, Lbh2;

    .line 80
    .line 81
    iget-object v1, v0, Lbh2;->a:Ljava/lang/String;

    .line 82
    .line 83
    const-string v2, "Initialize "

    .line 84
    .line 85
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object v1

    .line 89
    iget-object v3, v0, Lbh2;->h:Ltm2;

    .line 90
    .line 91
    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object v1

    .line 95
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 96
    .line 97
    .line 98
    invoke-static {v1}, Ltm2;->m(Ljava/lang/String;)Lvm2;

    .line 99
    .line 100
    .line 101
    move-result-object v1

    .line 102
    :try_start_2
    iget-object v2, v0, Lbh2;->g:Ljava/lang/Object;

    .line 103
    .line 104
    monitor-enter v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 105
    :try_start_3
    iget-object v3, p0, Lqz0;->j:Ljava/lang/Object;

    .line 106
    .line 107
    check-cast v3, Ljava/util/List;

    .line 108
    .line 109
    if-nez v3, :cond_2

    .line 110
    .line 111
    iget-object v3, v0, Lbh2;->i:Ljava/util/List;

    .line 112
    .line 113
    iput-object v3, p0, Lqz0;->j:Ljava/lang/Object;

    .line 114
    .line 115
    sget-object v3, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 116
    .line 117
    iput-object v3, v0, Lbh2;->i:Ljava/util/List;

    .line 118
    .line 119
    goto :goto_1

    .line 120
    :catchall_2
    move-exception p0

    .line 121
    goto :goto_3

    .line 122
    :cond_2
    :goto_1
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 123
    :try_start_4
    new-instance v0, Ljava/util/ArrayList;

    .line 124
    .line 125
    iget-object v2, p0, Lqz0;->j:Ljava/lang/Object;

    .line 126
    .line 127
    check-cast v2, Ljava/util/List;

    .line 128
    .line 129
    invoke-interface {v2}, Ljava/util/List;->size()I

    .line 130
    .line 131
    .line 132
    move-result v2

    .line 133
    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 134
    .line 135
    .line 136
    new-instance v2, Llj2;

    .line 137
    .line 138
    iget-object v3, p0, Lqz0;->k:Ljava/lang/Object;

    .line 139
    .line 140
    check-cast v3, Lbh2;

    .line 141
    .line 142
    invoke-direct {v2, v3}, Llj2;-><init>(Lbh2;)V

    .line 143
    .line 144
    .line 145
    iget-object v3, p0, Lqz0;->j:Ljava/lang/Object;

    .line 146
    .line 147
    check-cast v3, Ljava/util/List;

    .line 148
    .line 149
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 150
    .line 151
    .line 152
    move-result-object v3

    .line 153
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 154
    .line 155
    .line 156
    move-result v4

    .line 157
    if-eqz v4, :cond_3

    .line 158
    .line 159
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 160
    .line 161
    .line 162
    move-result-object v4

    .line 163
    check-cast v4, Lo13;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 164
    .line 165
    :try_start_5
    invoke-interface {v4, v2}, Lo13;->a(Ljava/lang/Object;)Lg23;

    .line 166
    .line 167
    .line 168
    move-result-object v4

    .line 169
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 170
    .line 171
    .line 172
    goto :goto_2

    .line 173
    :catchall_3
    move-exception p0

    .line 174
    goto :goto_4

    .line 175
    :catch_0
    move-exception v2

    .line 176
    :try_start_6
    new-instance v3, Lb23;

    .line 177
    .line 178
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 179
    .line 180
    .line 181
    invoke-virtual {v3, v2}, Lx03;->e(Ljava/lang/Throwable;)Z

    .line 182
    .line 183
    .line 184
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 185
    .line 186
    .line 187
    :cond_3
    invoke-static {v0}, Lfr2;->j(Ljava/lang/Iterable;)Lfr2;

    .line 188
    .line 189
    .line 190
    move-result-object v0

    .line 191
    new-instance v2, Ltx0;

    .line 192
    .line 193
    const/4 v3, 0x1

    .line 194
    invoke-direct {v2, p0, v3}, Ltx0;-><init>(Ljava/lang/Object;I)V

    .line 195
    .line 196
    .line 197
    new-instance p0, Lq13;

    .line 198
    .line 199
    invoke-direct {p0, v0, v3}, Lq13;-><init>(Lwq2;Z)V

    .line 200
    .line 201
    .line 202
    new-instance v0, Lp13;

    .line 203
    .line 204
    invoke-direct {v0, p0, v2}, Lp13;-><init>(Lq13;Ljava/util/concurrent/Callable;)V

    .line 205
    .line 206
    .line 207
    iput-object v0, p0, Lq13;->v:Lp13;

    .line 208
    .line 209
    invoke-virtual {p0}, Lq13;->u()V

    .line 210
    .line 211
    .line 212
    invoke-virtual {v1, p0}, Lvm2;->b(Lx03;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 213
    .line 214
    .line 215
    invoke-virtual {v1}, Lvm2;->close()V

    .line 216
    .line 217
    .line 218
    return-object p0

    .line 219
    :goto_3
    :try_start_7
    monitor-exit v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 220
    :try_start_8
    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 221
    :goto_4
    :try_start_9
    invoke-virtual {v1}, Lvm2;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 222
    .line 223
    .line 224
    goto :goto_5

    .line 225
    :catchall_4
    move-exception v0

    .line 226
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 227
    .line 228
    .line 229
    :goto_5
    throw p0

    .line 230
    nop

    .line 231
    :pswitch_data_0
    .packed-switch 0x15
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
